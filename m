Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398651;
	b=JY5iEK6antK/tYEHDSJSLEyVWpz1bS/mHgveMabCMmI+wDwBq75wZikWxB7T4L349bRh
	 4SjDqNoxM0NpBaiTGDwPEa85MnwnF3spRj64OesiqdeSudtIi2GxBxpAM/NG6pjP8var7
	 +uTqWigJuX5YH6lum+MZ7pYfE3ulAaO1gWbG/qOq9b/6jgS3/1yiSmMVFvcHiFR9vyU2E
	 cZ/xWm1038ydEmSqVGFNs/Mz97Stqpd8FnQaoBFiCSM5OCQQesTgNhrcKVTH/9PdYa8uj
	 4buMdYdl0MLEZ3FH9Xw6VIMbFQcKlP57xXIhvrd0OMkuJrPHxOb3x/oIzfSffOPLgJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398651;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=J0RU1pf19yjcAP+9I4S8lOlvONQfMwMgOiv1rvCMHu4=;
	b=tbkpPRKeNYy0eVybrJ4zupYkgD0F14AEynTj/QB+bOPddXnIDsO/YqwwWRMExrvvfnuO
	 JEvTzZQPNgfOHtpPVTeRToKikFV/LDhPNArrZL0s1MEncXDhOnwWdV4XuzXCmipAdbzt8
	 Qzykle2dcddOTuVgWOKsCmDuNNhJqNpGg/4HZOyrra1XAPxwYGqc72gh1877O2qVbMV4K
	 EgU/T0H9UjpGO5QOFptAsgtafph2nhX0g6JFv/0+fTB75gle/KcXA9U97fdzbBjsj8h0l
	 e6UObNZ6AH6ymGCzTGsnDCIX+DWrgkSZjPGL4QaGZ5DL2Q98eElD4S2tkt3YcEIHVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC644606A321;
	Wed, 16 Dec 2026 05:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C3D41F01562;
	Wed, 16 Dec 2026 05:24:08 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Hyeonjun Hong <hyeonjunhong330@gmail.com>,
	Seojin An <love09010224@uos.ac.kr>,
	GEONWOO HAN <gunwoo9643@uos.ac.kr>,
	stable@vger.kernel.org,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 1/9] bcache: fix out-of-bounds write in bch_data_verify()
Date: Wed, 16 Dec 2026 13:23:29 +0800
Message-ID: <20261216052337.72729-2-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216052337.72729-1-colyli@fygo.io>
References: <20261216052337.72729-1-colyli@fygo.io>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Hyeonjun Hong <hyeonjunhong330@gmail.com>

bch_data_verify() sizes its check bio from bio_segments() of the original
read bio, which is an unsigned int.  bio_kmalloc() takes an unsigned short,
so the count is truncated before bio_kmalloc() compares it against
BIO_MAX_INLINE_VECS.  A read bio with 65536 segments is truncated to zero,
passes the limit check and gets a bio with no bio_vec space.  bch_bio_map()
then fills in bio_vecs from bi_size without looking at bi_max_vecs and
writes far beyond the allocation.

A single read bio of this size reaches bcache through an io_uring
registered buffer, which the block layer attaches to the bio without
splitting.  Reading 256 MiB from a cached device with verify enabled on a
KASAN/KFENCE kernel gives:

  BUG: KFENCE: out-of-bounds write in bch_bio_map+0x132/0x420
  Out-of-bounds write at 0x00000000cb5c6057 (132B right of kfence-#252):
   bch_bio_map+0x132/0x420
   bch_data_verify+0x3d2/0xc40
   cached_dev_read_done+0x6d4/0x890
   process_one_work+0xafd/0x1ee0
  kfence-#252: 0x000000008ee01c90-0x000000001f8e8fd6, size=120, cache=kmalloc-128
  allocated by task 12 on cpu 0 at 63.371786s (0.000577s ago):
   bio_kmalloc+0x45/0x80
   bch_data_verify+0x2be/0xc40

followed by a general protection fault and panic.  A 255 MiB read is not
affected because its truncated count still exceeds BIO_MAX_INLINE_VECS and
bio_kmalloc() returns NULL.

The verify path needs CONFIG_BCACHE_DEBUG and the verify attribute to be
set through sysfs.

Check the segment count before it is narrowed and skip verification of
bios that are too large, which is what already happens for every other
count above BIO_MAX_INLINE_VECS.

AI tools assisted the source audit, reproducer construction and patch
drafting.

Fixes: 0f2e6ab851ae ("block: turn the nr_iovecs argument to bio_alloc* into an unsigned short")
Reported-by: Seojin An <love09010224@uos.ac.kr>
Reported-by: GEONWOO HAN <gunwoo9643@uos.ac.kr>
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/debug.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/md/bcache/debug.c b/drivers/md/bcache/debug.c
index 2691a5da3368..fa665b4628b1 100644
--- a/drivers/md/bcache/debug.c
+++ b/drivers/md/bcache/debug.c
@@ -110,10 +110,18 @@ void bch_data_verify(struct cached_dev *dc, struct bio *bio)
 	unsigned int nr_segs = bio_segments(bio);
 	struct bio *check;
 	struct bio_vec bv, cbv;
 	struct bvec_iter iter, citer = { 0 };
 
+	/*
+	 * bio_kmalloc() takes an unsigned short, so a larger segment count
+	 * would be truncated before its own limit check.  Skip verification
+	 * of bios which cannot be represented.
+	 */
+	if (nr_segs > BIO_MAX_INLINE_VECS)
+		return;
+
 	check = bio_kmalloc(nr_segs, GFP_NOIO);
 	if (!check)
 		return;
 	bio_init_inline(check, bio->bi_bdev, nr_segs, REQ_OP_READ);
 	check->bi_iter.bi_sector = bio->bi_iter.bi_sector;
-- 
2.47.3

