Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177048;
	b=NRPz/ekKFXbWn+r2ij6mgoOkNchXDDMjfZNR/lZI2N3jxC3Fg8vWh4eOXMgjVtVWfDd1
	 3wlTwxfGzp+XdrD1mvNdznGtu4PsPYWGGHVxfLw6ozzlimgqYFYtIekorfoPVXWxBzKHU
	 qjPKNoI+HiKDXa0mEIY6MOoBATdBRfMvC+AyyPGTvCj2XfS5q8+kjedCuXKH3Vdqpq9GP
	 TOPArJtLxWp4EPVZmOYwT+Bd8u2B+RuvrW6ZNbxLeAVkCukMLjR88MYjq38sldabLWtAy
	 0MlWx8Y+R1IfeEnJF5w5yUEkX+FRio+s5gqMLab671ick3/pIjiUM1OiaRaEpbAqJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
	b=uxBYdHAnNOPMEc3H9mp3L9Sb6dTSIuBleo9O7oWLL3KahgheCluK48vc6nTu0xeCwfen
	 adXVVR24Wy4kwAn3bkqWiTSdzi+f99bwvY/cdpT/dI5Zxx8owJsXXZzPIznFZT09JbfkK
	 X9D0ljTv5ym1YM1isnpjMINT21fOtT0SS0mUq+7beB8CwZeZ9I8NEkLnDiRo57IGIyZnK
	 EC95A8lO6BRfMM/e3e6NCvVLKSgeKtYxr/Ao8j3a+jPkafAUs30zkyNBIvUNNDii6Wvtp
	 z9bOhEqTtyIPxuYCa7EdqIaktii6RzH2edwXYneEVc6/Tozv5fwmWYqErFVu3g1DweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4634D606A329
	for <linux-bcache@vger.kernel.org>; Sun, 13 Dec 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4634D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so3262869c88.0
        for <linux-bcache@vger.kernel.org>; Sun, 13 Dec 2026 07:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177047; x=1797781847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=ZrJp9mWK1rwhlacWgTuGlT2RQKVmf2OZa56afuyOrR4MXBP0d4dogsBlOGtNOuHnEe
         7Xjgd9ut9Gv0bQJpDuHf+MWm0KtjV9A57K2wr7Ha/HpOcDmSrKj0DPCCxhuOTiIE0TcI
         716wW/531BHFTq+S/1HgQSqhO/D0e6rVOsOHYpuSq+ySM5BciGsKSoSQtU6+iwWhhyRS
         7BuUeU8zJNTKf4vuMngOF9Rib+z6xjwO6V4u73HQ6gugv15CptUH8AhSreFV+7DnMFPt
         c2yJoVo6i+Vxev3PldOROFkuqXMUt9acUWCaKhW8S6+tsgV9zDz4QypXc15+4KUYPkbF
         uvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177047; x=1797781847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=RRg7sKZvarqJZsoY50syNBJlxT1zHPlzYfBMEJe1L0sdo7kNCMfgaxBs48Ad2rEklU
         mY61b2wMPWbAd+ln9IAqBKd0pR5NyUbd154yVU4mmSlfxvF9w0BlGAsc0Tm6a08DyMwT
         teDrWEssacQTmXhvjPwFAokhi7tqRSt1RUWh9Yy+LmdTK/5dXHGyfCXTfJtNvq6hFAay
         wpcpl4mmuEfFVYLrYSZIGAGLHshh5QwrA3C9x81oTXdwK0Vxrlzvmpfazs80QbSSLOZO
         idCTSOTnAMo/4yL80X5jUh34eA1Y2fTQEDhzAA9MVfKxl7lsJP0xw63i/yqP3CY+AN1q
         qrBA==
X-Gm-Message-State: AB4q+uEdYPSsZBlNsitN++/d8umoVmcfnOwkKDu15X6pM+u7f8drqdLW
	kQhgu9r8om681EuZqtB0/8liKMR5Km/IUEozQ7q2d1r9/GHIBF2iMSMz
X-Gm-Gg: AZFdTZf2KhNYcxJLdVyUH9pGkfQVOawxsSPU8kiCqmhcwlwS7GNhYyBEL1odltutFgg
	jsBElVVH4FMW9t4cnjLgwQIRIMjQ7xh9su1UevbkH5Siz7YDKsgyRbC9kWe9iK2j41oUeO1Q58r
	L6Mw0P6CzWRYJ3b9eZCIi4yGxcb3JTWXG2gGzzU3ee8+exN3YgzWkO19+rdZBcwB/ZXH0EICId0
	BBzSEIIllLk2gsp482Fu62qewU5Kw0MnmUlhgWPRwmvs1Y0cDtJjXOpkrzHMQvOTMHNZHTMMAdc
	1i5xqcYib0DoDdknUnkc+w2iBlaNBbfE4sukiaaTiiQzUkP0voIaDgoZPoZxofbC1EZyGDu6vxk
	70YTTmeQqTBRdPMBquc+kdtNG43HKxm2aAo5jid0+rcBGtDQkjA1F56G1e3UOlmCT8Wn3sRh33x
	PRVLER9diZm9JA1pMz2eeFOTCRK8sfNT7UiYJEB+OQa8fY1k1jQvitaz/5WwP37MTgvi8lcLb4B
	uQuS4ePIsg77DdsRCDK3TvUjVkTqSdnVMmdAW3VrbPGHIFED7/dd7/KAKvKled6bYqT2Z5NQA5S
	RhC403CyML6YAGr/wkI2Mr1HmsHPyijtB4eBjALM5dLUApnB3qprQ9ctaA7KHp5m1exmyTo1b2y
	ZNA==
X-Received: by 2002:a05:7300:1899:b0:387:4b48:637c with SMTP id 5a478bee46e88-389f6372657mr5303501eec.8.1797177047041;
        Sun, 13 Dec 2026 07:50:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18822834eec.22.2026.12.13.07.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:50:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] bcache: cap allocated extents to KEY_SIZE
Date: Sun, 13 Dec 2026 07:50:37 -0800
Message-ID: <20261213155036.3258809-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bch_alloc_sectors() stores sectors in the 16-bit KEY_SIZE field but limits
the allocation only to the bucket's free space. With 32 MiB buckets, a
64 MiB O_DIRECT pwrite() to a flash-only volume allocates 65536 sectors,
truncates KEY_SIZE(k) to zero while advancing KEY_OFFSET(k) by 65536, and
passes 0 to bio_next_split(), whose ERR_PTR(-EINVAL) return is
dereferenced:

  Oops: general protection fault, probably for non-canonical address
  RIP: 0010:bch_data_insert_start (drivers/md/bcache/request.c:229)
  Call Trace:
   flash_dev_submit_bio (drivers/md/bcache/request.c:1314)
   __submit_bio (block/blk-core.c:680)
   submit_bio_noacct_nocheck (block/blk-core.c:723)
   blkdev_direct_IO (block/fops.c:275)
   blkdev_write_iter (block/fops.c:707)
   vfs_write (fs/read_write.c:575)
   ksys_pwrite64 (fs/read_write.c:774)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap allocations to the largest cache-block-aligned value representable by
KEY_SIZE, leaving the insertion loop to allocate the remainder as another
extent.


Fixes: ffa470327572 ("bcache: add bucket_size_hi into struct cache_sb_disk for large bucket")
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reported-by: Xiang Mei <xmei5@asu.edu>
Cc: stable@vger.kernel.org
---
 drivers/md/bcache/alloc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/alloc.c b/drivers/md/bcache/alloc.c
index 3ec240ec685d..6f911011b746 100644
--- a/drivers/md/bcache/alloc.c
+++ b/drivers/md/bcache/alloc.c
@@ -637,7 +637,9 @@ bool bch_alloc_sectors(struct cache_set *c,
 	for (i = 0; i < KEY_PTRS(&b->key); i++)
 		k->ptr[i] = b->key.ptr[i];
 
-	sectors = min(sectors, b->sectors_free);
+	sectors = min3(sectors, b->sectors_free,
+		       round_down((1U << KEY_SIZE_BITS) - 1,
+				  c->cache->sb.block_size));
 
 	SET_KEY_OFFSET(k, KEY_OFFSET(k) + sectors);
 	SET_KEY_SIZE(k, sectors);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.56.1

