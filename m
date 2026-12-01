Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142887;
	b=Se+3p1hXV5CnBbIheAQrmqJQNxaaLVpGUxVJ5+bc/EPkqlVCQ7d+C4YUKtHc/Y79td6A
	 u7NiQVskxWKCMzoq6HGGIdi4/4R8PnrVv5TsbhU/TUs3HY0LpO1bLl1XpfVoeuSrrFHe2
	 JbRPAtpEYALxMCbuGjkAfDbtDWnK0J21KDJeEUlH7wycaZytX3cdDx2kSwO59xFddrsNk
	 9C8gN2ghEGE7sjCOku1e6iu7yCsqCCqavaJO7Q3NAbQG5gs11g/E7laF3GSj6m7kWRDi8
	 L43EtCtPFsm3qPNWB29eLcs2AhlL6CwlN2u43ltQp9fG4FJjlk9dSN6+HsxS0OS/A2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142887;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CWJVlclWRQUiXfHkO8XMDAKVKyeHwlrGXA93vbm88Pw=;
	b=XHW8bf2JJkeA51HKydpwhLI2jrGx/XwNdZaYgwrNenYzqvom/uQNxAL3F42TYgwSdHrP
	 wQ2EQ4K58UVOltskN2UWyxHhjNXmSUQdmLiZvkmXPoEHio7lIavrYS17L3NZpKPE/bKLy
	 EhueG+B1rnajdD7e7Z6xjOzQaJuIq+Mbu54T/q7u858oaNkinzgdtHrn9VRTH8gLD7DhC
	 OkGI+b2EodNBQmZVOaYQIZ7nx+FJUxcjSpmElXcYJ4KtEjppGkeV6zw1bFFf4cxS3FWLh
	 1SZkWMeE6vu8tUnmAKiaOIPRv15PtreaqRbH3mdz9FMRMl9g5htI0ACqGonX2Pa9D6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="cGz9qjB/";
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0488606A31A;
	Tue,  1 Dec 2026 16:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0488606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=cGz9qjB/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CWJVlclWRQUiXfHkO8XMDAKVKyeHwlrGXA93vbm88Pw=;
	b=cGz9qjB/GdoZY2B5hJGiLarr+jQz2mQk5juzVPD199sSyMP90gZBlAboHZMJaC
	QsjShVbcRGh+QeB+wolXfEhTzakIrdGfv3iA6m/vogs8xbtd/HHsD0apVWjBPmLh
	WTL84tlHiH4ac18dvSmEWdhmA9P9wpGevCq5LL285q4kc=
From: Bilal Hashim <AeeSec@126.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] bcache: wait for RCU grace period before rehashing btree node
Date: Wed, 02 Dec 2026 00:34:05 +0800
Message-ID: <179614284577.19856.1541329382006666124@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3F98A9w5rqzmUEQ--.2240S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrW5XFW8WryUAr13ZrW5KFg_yoW5WF1DpF
	W2g34DAw18XF48C3Z3Ar4I9FyfA3y5ZFW7Jas8W34xZF4qvw1SvFyIv3W8ZF15ArZ3WF4a
	vr40gw1DuF42yFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UyVbkUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQpe+GsO9wqvhwAA3x

In mca_alloc(), when a cached struct btree node is reused from
c->btree_cache_freeable, c->btree_cache_freed, or cannibalized from
c->btree_cache via mca_cannibalize(), b->hash is unlinked with
hlist_del_init_rcu() (either earlier in mca_bucket_free() or at the
out: label in mca_alloc()) and immediately re-inserted into
c->bucket_hash[] with hlist_add_head_rcu(&b->hash, mca_hash(c, k))
without waiting for an RCU grace period. In addition, bkey_copy(&b->key, k)
overwrites b->key before b->hash is unlinked.

Meanwhile, bch_btree_node_get() looks up nodes via mca_find() under
rcu_read_lock() without holding c->bucket_lock, traversing
c->bucket_hash[] with hlist_for_each_entry_rcu() and comparing
PTR_HASH(c, &b->key).

Reusing an hlist_node without a grace period overwrites b->hash.next
while concurrent RCU readers may still be traversing the old hash bucket.
This can cause mca_find() to jump into a different hash bucket (missing
valid cached nodes) or loop indefinitely inside an RCU read-side critical
section (RCU stall / soft lockup).

For reused btree nodes in mca_alloc(), unlink b->hash with
hlist_del_init_rcu() and wait for an RCU grace period with
synchronize_rcu() before overwriting b->key and inserting b->hash into
the new bucket. Freshly allocated nodes from mca_bucket_alloc() were
never hashed and skip the grace period.

Found by manual code inspection. Verified in a 4-vCPU QEMU guest with
CONFIG_BCACHE=y, CONFIG_PROVE_LOCKING=y, and CONFIG_DEBUG_ATOMIC_SLEEP=y
under concurrent writeback I/O and drop_caches shrinker pressure without
lockdep, RCU, or sleeping-in-atomic warnings.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/md/bcache/btree.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
index 27a129d..7d4a11c 100644
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -923,6 +923,7 @@ static struct btree *mca_alloc(struct cache_set *c, struct btree_op *op,
 			       struct bkey *k, int level)
 {
 	struct btree *b;
+	bool reused = true;
 
 	BUG_ON(current->bio_list);
 
@@ -957,12 +958,17 @@ static struct btree *mca_alloc(struct cache_set *c, struct btree_op *op,
 	BUG_ON(!down_write_trylock(&b->lock));
 	if (!b->keys.set->data)
 		goto err;
+	reused = false;
 out:
 	BUG_ON(b->io_mutex.count != 1);
 
+	if (reused) {
+		hlist_del_init_rcu(&b->hash);
+		synchronize_rcu();
+	}
+
 	bkey_copy(&b->key, k);
 	list_move(&b->list, &c->btree_cache);
-	hlist_del_init_rcu(&b->hash);
 	hlist_add_head_rcu(&b->hash, mca_hash(c, k));
 
 	lock_set_subclass(&b->lock.dep_map, level + 1, _THIS_IP_);

