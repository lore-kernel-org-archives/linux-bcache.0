Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626802;
	b=KR76rLic6gvYfXmhEQVzZGWF1YnBISqhPiry6sTE2Om5LVF8+w+Ogn9Yo+celhukYf62
	 Qdub7Qy0SxPWpJlkOZG3q8Wg5TZHtqz3Qvq4R77B5Qf3QXaCsHFHZK49+sIvrwzMfxCQv
	 Kd89I0Q23wz+Zh1sbVpIv6lA/Ge6bmfIFraCCwO/6h32Zv9g6reu8K6C1+0twMSxx0yma
	 jhQPBWgBFi6kmzj6EtadlUEbH5rhIVvuipL3KHhI9SsUHEp4imoVEiO3upi0K5H+xcbHV
	 bkm7AFYL9fiugUQBN+rSjk4tX7tjB/qJN4W/OP8Lx9a3qVYq7ftfkJLXiNGcxIqvpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626802;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r9bMooo4WsG438MXDeUTFPHZkbbB6pjvyPr9UlTMa64=;
	b=EBDFyfdPLUUonW8VPL8fcW/ylgpLlgrSgeRzMl+KU2zPfNhfdNaV7l7XmBBCbFkhZ871
	 GpbjeNfA4wQEfixniauk6MBz633OWAjNRBbL6D6mBEKCwSxZ2E2wr/x9oRu9ZUjFlxXBe
	 Lc79uUBJ1RXqwp7o4A3k1y5cdOpom45bmOw3vyn37XDMicMPgAbBrAfy4v7EfWDBKq0j8
	 ejaByfaDZTgODY++BYn04j07namPFI0upU6XbIWpxM9GNatws4j6ym6A+shulKZ19LjEB
	 RUzEkKlzBOcPYcjZTtZJEC9YkJyUMyq8ETl7eAG9DTShQpsp3yzUtOUDUq3EkUQmVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B164606A31D
	for <linux-bcache@vger.kernel.org>; Mon,  7 Dec 2026 06:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B164606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cd3b07e0f20b11f19a56ed5b684f684d-20261207
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:92d45814-9e9d-486e-a76f-3d21385da19a,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:92d45814-9e9d-486e-a76f-3d21385da19a,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:ef31d549668688f9f5c1803e2814fd06,BulkI
	D:261207145955NUVX4WL7,BulkQuantity:0,SF:10|38|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cd3b07e0f20b11f19a56ed5b684f684d-20261207
X-User: sangyao@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <sangyao@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1676276882; Mon, 07 Dec 2026 14:59:52 +0800
From: Yao Sang <sangyao@kylinos.cn>
To: colyli@fygo.io,
	kent.overstreet@linux.dev,
	axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	djbw@kernel.org,
	himanshu.madhani@oracle.com
Subject: [PATCH] bcache: avoid freeing resources after device initialization fails
Date: Mon,  7 Dec 2026 14:59:47 +0800
Message-Id: <20261207065947.1640042-1-sangyao@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

register_bdev() queues the normal release path even when
bcache_device_init() fails, so bcache_device_free() can dereference an
ERR_PTR left in d->disk or double-free stripe arrays the init error
path already freed. Clear d->disk when blk_alloc_disk() fails and skip
the uninitialized resources in bcache_device_free().

Fixes: 224b0683228c ("bcache: add proper error unwinding in bcache_device_init")
Fixes: 74fa8f9c553f ("block: pass a queue_limits argument to blk_alloc_disk")
Signed-off-by: Yao Sang <sangyao@kylinos.cn>
---
 drivers/md/bcache/super.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
index 97d9adb0bf96..713822afd6cb 100644
--- a/drivers/md/bcache/super.c
+++ b/drivers/md/bcache/super.c
@@ -872,25 +872,24 @@ static void bcache_device_free(struct bcache_device *d)
 
 	lockdep_assert_held(&bch_register_lock);
 
-	if (disk)
-		pr_info("%s stopped\n", disk->disk_name);
-	else
+	if (!disk) {
 		pr_err("bcache device (NULL gendisk) stopped\n");
+		goto out_destroy_closure;
+	}
+	pr_info("%s stopped\n", disk->disk_name);
 
 	if (d->c)
 		bcache_device_detach(d);
 
-	if (disk) {
-		ida_free(&bcache_device_idx,
-			 first_minor_to_idx(disk->first_minor));
-		put_disk(disk);
-	}
+	ida_free(&bcache_device_idx, first_minor_to_idx(disk->first_minor));
+	put_disk(disk);
 
 	bioset_exit(&d->bio_split);
 	bioset_exit(&d->bio_detached);
 	kvfree(d->full_dirty_stripes);
 	kvfree(d->stripe_sectors_dirty);
 
+out_destroy_closure:
 	closure_debug_destroy(&d->cl);
 }
 
@@ -969,8 +968,10 @@ static int bcache_device_init(struct bcache_device *d, unsigned int block_size,
 	}
 
 	d->disk = blk_alloc_disk(&lim, NUMA_NO_NODE);
-	if (IS_ERR(d->disk))
+	if (IS_ERR(d->disk)) {
+		d->disk = NULL;
 		goto out_bioset_detach_exit;
+	}
 
 	set_capacity(d->disk, sectors);
 	snprintf(d->disk->disk_name, DISK_NAME_LEN, "bcache%i", idx);
-- 
2.25.1

