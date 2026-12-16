Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398660;
	b=OjZLy1kGcXyozneXhHWh4Yb/BYIua5lpF8gTU7vr+4uyEMXd7Ck1+qt8G+GC0zzjN/Bz
	 3gl0ot3s+Dwr8aRqckGZWY/2tv4AG/tFvQ7NtW0MWM02G4yUQcNiLJwrWx26hMHKsWStz
	 r5TOcoka2Jm4sxzPigRdHiVCQ5v9sKvI+d/7CZ1f7YshW/rWX0djGlHgoYqYXuB3FuFE+
	 oj0/J4oyjXh7klgylrbAhNIWPzSHSfCcflKPv9B/jRbiXj0EWIM4rrHRzhC47UfewaqEC
	 tid3KlSRjpYP/mnIpF5ew8De5ESVZasHaCsWEwZm7MJ2Jq+Yi9bQBuRjuaXA20e8hbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398660;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hP+1spNgwp7zN0kljKPTsfkkWdMjTRr6bTocbG24Kgw=;
	b=on3HWpHcYD+M3vV84PPfEnlKwzl7C7lmtJCo+VaTX0vGzxzdL+OQlvZSFpD2ZE5gi4uB
	 o+bS3967NK/KnylA7r/69dNXyvomqqs4vMlvp7Cd1JeDHkWb3MWL4kO1cxc4kIdNUlqO7
	 qEGFDvdQqB8CvV3GRn0EMuM2eDA7cSYsr6xML0FuRKoMIOF0G82gZgUNEj9B3zsENR+Q+
	 BWuRLEQF7SKADzISqD0xI1GWfuZ4wKS99fJVdU0JpRKh3Bo7P3x13QL+WDPccfFE0llik
	 EQ11FFLM5uxnbMK3UNpWcu/nR633hRuKeNFZmefWLF/Z8XG80UTSdZ35vLXRTvgZj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452AB606A321;
	Wed, 16 Dec 2026 05:24:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6115C1F01562;
	Wed, 16 Dec 2026 05:24:18 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 6/9] bcache: hold invalidate_lock while reading the superblock folio
Date: Wed, 16 Dec 2026 13:23:34 +0800
Message-ID: <20261216052337.72729-7-colyli@fygo.io>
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

From: Praneeth Balasubramanian <praneethb2002@gmail.com>

read_super() reads the superblock folio with mapping_read_folio_gfp()
without holding the mapping's invalidate_lock. That function documents
the lock as a caller requirement. The read path allocates the folio using
the mapping's minimum folio order and the block layer then fills it with
buffers sized from the device block size. Both values must stay stable
while the folio is allocated, inserted into the page cache and read.

A concurrent BLKBSZSET on the same block device reaches set_blocksize(),
which under filemap_invalidate_lock() discards the page cache and installs
a larger block size together with a larger mapping minimum folio order.
If that runs between the folio allocation and the read on the bcache side,
the reader keeps an order-0 folio while the block size has grown, buffer
allocation for the folio fails, and create_empty_buffers() dereferences
the missing buffer head. Both racing paths require CAP_SYS_ADMIN, so the
impact is a local privileged kernel crash.

Take the shared variant of filemap_invalidate_lock() around the superblock
folio read in read_super(). The page-cache read paths
(filemap_create_folio, readahead) take it shared as well, so this matches
them. The lock is dropped right after the read and the folio contents are
parsed without it. Nothing else is locked on this path, and the lock is
released long before register_bcache() takes any bcache lock.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 39107ccbc696 ("bcache: switch from pages to folios in read_super()")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
index 97d9adb0bf96..50b36067d639 100644
--- a/drivers/md/bcache/super.c
+++ b/drivers/md/bcache/super.c
@@ -169,12 +169,14 @@ static const char *read_super(struct cache_sb *sb, struct block_device *bdev,
 	const char *err;
 	struct cache_sb_disk *s;
 	struct folio *folio;
 	unsigned int i;
 
+	filemap_invalidate_lock_shared(bdev->bd_mapping);
 	folio = mapping_read_folio_gfp(bdev->bd_mapping,
 			SB_OFFSET >> PAGE_SHIFT, GFP_KERNEL);
+	filemap_invalidate_unlock_shared(bdev->bd_mapping);
 	if (IS_ERR(folio))
 		return "IO error";
 	s = folio_address(folio) + offset_in_folio(folio, SB_OFFSET);
 
 	sb->offset		= le64_to_cpu(s->offset);
-- 
2.47.3

