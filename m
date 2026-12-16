Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398658;
	b=oatqeJGSolJ/SmE0VAMcMjcUYTuKycKGluPJjuXvBzthXGwWZCUhvjuyPipMJFd29HuW
	 JwsN7SsaT3xZIL9bFzdYteH9gwl3o0m9edg4RFHebRCv0IJpKWjcw49zoDGItB5dqaFfK
	 mP1sCzzA3PbBy2foAA7Fg7Y4hPtXhgVQSfDJF76j13+Ngf7GFzkCf/jJSCOD0ti0g9LJo
	 zH1kAP5A7edou6yq00f2RGHotIKuRnSFAxnjQ59Rh66lWRisk+ta+AwG6jvLzBRyuItt9
	 P9Cc5Y9nRUicCh1z0W62vIXBpzRLa1YmPJdZbbgsHmKOrP+0wg7LehKM/8sCAjyPVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398658;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rfKwUgwvqHcCwxrg/fw5Naxn9c51FgXq5JaiZJOLr8A=;
	b=G4CcekigKbMZxPbFokejJDkEX7BmF9Xg7zd9Y/7eahHNgVUqG4bjixMATEeZ6uTanzBs
	 gN/1SCFlb496N1N1a2CK64UhvfppeiboNGy7u3n8KyjDWJVPQEiDn8Wwvt9jzg7Ra4NQE
	 Z4qN1adzKqP5UQ0VXLOjUlLn+ZHDs8/DefK+UncCOrc5Ckvt5RB2wntytJFfnLg9S4jz9
	 AEWnb5jnze/C3VQVfFZ6BDtFv5y2U6W2uW9S9bSMIHQGSbChAPtsc1z/4Lj3YvsPElFeL
	 /tAskfML9PQNGio2oldFT7EWMMwoGc6AeWPoMQZ4zaEct1eIS9WoBbHn9iezcG5UTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC46606A31F;
	Wed, 16 Dec 2026 05:24:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04361F01565;
	Wed, 16 Dec 2026 05:24:16 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 5/9] bcache: skip cannibalize spinlock on recursive acquire
Date: Wed, 16 Dec 2026 13:23:33 +0800
Message-ID: <20261216052337.72729-6-colyli@fygo.io>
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

From: Coly Li <colyli@fygo.io>

mca_cannibalize_lock() may be called again while the current task
already owns btree_cache_alloc_lock. Take a READ_ONCE fast path in
this case and avoid acquiring btree_cannibalize_lock.

Only the owner of btree_cache_alloc_lock can clear the pointer, so
observing current is a true recursive acquisition.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/btree.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
index 51d1b9ef2190..eb5dd1ed217d 100644
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -865,10 +865,17 @@ static struct btree *mca_find(struct cache_set *c, struct bkey *k)
 	return b;
 }
 
 static int mca_cannibalize_lock(struct cache_set *c, struct btree_op *op)
 {
+	/*
+	 * Ownership can only be cleared by the current owner.  If we observe
+	 * ourselves as owner, this is a recursive acquisition.
+	 */
+	if (likely(READ_ONCE(c->btree_cache_alloc_lock) == current))
+		return 0;
+
 	spin_lock(&c->btree_cannibalize_lock);
 	if (likely(c->btree_cache_alloc_lock == NULL)) {
 		c->btree_cache_alloc_lock = current;
 	} else if (c->btree_cache_alloc_lock != current) {
 		if (op)
-- 
2.47.3

