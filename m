Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398656;
	b=Ac+PACagQLKQ5PtKFLfPmEqgBfYSHAF92EFygv5NmLTgpcJsl6pqNi8MAWz8EywrEQrt
	 RDkZA+QrLbylUP6CqpIEvQqGWpHh0qWUqK5zAWtOmBiIxZvNX9AbWNsC/ifJeh01qXk18
	 SmJQAD31H0fIrYNNOB9vIUYaYaL+kHWh9ruYJywh3zHFdx70ImEAAUVS3up6doqDQQlyh
	 zmwiuUi/PM/LfK7oF826ah21GjubmY82waSw4mf1Fq09Hrs4Z+fwjsL1T7dYeupJmDHnl
	 cV/c6RBRyMCF/zz8TCRab/0RsrLzWvu1dk6e9t+5F50zbvMO/O5CILFChH0A0pr+B7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398656;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IFD+oiwbE7J+WrhXeu7qLjykWWFeHU24gBpt8ceOE5Y=;
	b=W7tTEC3gBlVTvbL8r2leR3JEWsUIaNmaDUEeh3QPYw6frPMWxPU4rU8E0QDDRt+3E0xD
	 rzGox01P1ZlRLpU2KIjt57ULxr7V9pzKa8o/UOXKxTqIUps5+sZkqBY7q+plUyQhPxksn
	 h5DC6azN40Ex6MvOjLW674usj/qDlub9Pk32yAyP2sNwLe8gW3LA8Y2vj+2ZU86NidJzS
	 ygY8Cbldg5O++/wsv7qKFXwyQynzr+xmnwIYyl1vig8WzFNo/yH9Qzr3IFXYStczNAAG/
	 itWQcrRe0m8X5W7an4L1Sjstx2E+WSGvGRJFYQwDMawdfhZghvgkftB/U5YJI7mn90A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3A1606A31D;
	Wed, 16 Dec 2026 05:24:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF161F01562;
	Wed, 16 Dec 2026 05:24:14 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 4/9] bcache: move dirty-init state private to writeback.c
Date: Wed, 16 Dec 2026 13:23:32 +0800
Message-ID: <20261216052337.72729-5-colyli@fygo.io>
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

struct bch_dirty_init_state is now only used inside writeback.c.
Move this struct and BCH_DIRTY_INIT_THRD_MAX into writeback.c so
they are not exposed unnecessarily to all files that include
writeback.h.

Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/writeback.c | 12 ++++++++++++
 drivers/md/bcache/writeback.h | 11 -----------
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
index 450685115670..5fbad18372da 100644
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -901,10 +901,22 @@ static int bch_root_node_dirty_init(struct cache_set *c,
 	finish_wait(&c->btree_cache_wait, &(&op.op)->wait);
 
 	return ret;
 }
 
+#define BCH_DIRTY_INIT_THRD_MAX	12
+
+struct bch_dirty_init_state {
+	struct cache_set		*c;
+	struct bcache_device		*d;
+	int				total_threads;
+	int				key_idx;
+	spinlock_t			idx_lock;
+	atomic_t			enough;
+	struct completion		done;
+};
+
 static int bch_dirty_init_thread(void *arg)
 {
 	struct bch_dirty_init_state *state = arg;
 	struct cache_set *c = state->c;
 	struct btree_iter_stack iter;
diff --git a/drivers/md/bcache/writeback.h b/drivers/md/bcache/writeback.h
index 1ebd7e26ed25..4df14add7bbe 100644
--- a/drivers/md/bcache/writeback.h
+++ b/drivers/md/bcache/writeback.h
@@ -18,28 +18,17 @@
 
 #define BCH_WRITEBACK_FRAGMENT_THRESHOLD_LOW 50
 #define BCH_WRITEBACK_FRAGMENT_THRESHOLD_MID 57
 #define BCH_WRITEBACK_FRAGMENT_THRESHOLD_HIGH 64
 
-#define BCH_DIRTY_INIT_THRD_MAX	12
 /*
  * 14 (16384ths) is chosen here as something that each backing device
  * should be a reasonable fraction of the share, and not to blow up
  * until individual backing devices are a petabyte.
  */
 #define WRITEBACK_SHARE_SHIFT   14
 
-struct bch_dirty_init_state {
-	struct cache_set		*c;
-	struct bcache_device		*d;
-	int				total_threads;
-	int				key_idx;
-	spinlock_t			idx_lock;
-	atomic_t			enough;
-	struct completion		done;
-};
-
 static inline uint64_t bcache_dev_sectors_dirty(struct bcache_device *d)
 {
 	uint64_t i, ret = 0;
 
 	for (i = 0; i < d->nr_stripes; i++)
-- 
2.47.3

