Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398655;
	b=AufNA7WhGwsV/d95YXRiEbn1ByordwbOUWGF6/DszRro76miiBZhz2sqQqU6tUQ8E2W8
	 FWTx+EY+ZtzRCkvG6TmNWXWaawu/dN0ICatTJbdWnS4EdfqSYLbz2Y7n1ovncoUhCQ50u
	 07q1CHdUTdpVzupPHRVwlKpYbWCwQu3SAUOWTJJwdv8IUeNDrw5hCRy7xg1CCJ/6HTHlW
	 bxa8y777yQ/B1nBqU2TObqbo9DxL55NxIY2usCNdahhJKgQ1UsrP5Sc5GIp4e3WLJSBjO
	 30JF7dS5RKVOJxp5QZS7CZXnKmP4Luz3NeeggJ4XcNs06Y/GhReil95lg1Rd4dLQkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398655;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=X+fTKd2R/l2VN7PZZyLIfKcRPEX32ayX7vi+BeZmU9A=;
	b=ECfaXIZsUX6Gc7GWac10EeW92lmhrmbk5bWXRv9gv7DSCQD19GHeS7fzRJumBFPal670
	 J5Aqx/Xd2IMyUrIDZ98LqQa+jn4oAZzMHCa7yrorOuXLJDA56W+2ORR01oNaBW2x5dQW9
	 Dfiqaw1QIk6PBhGsDsWV156O4y2p9B+KZ7XL6zcrmzo/4YvSq7wgghbbRU51Wd0SZR2XY
	 UqjAb/Jkdlsilit/eBKuZ9QKNTilreZ2ABMDegYp0z2gRKm7IeiTmpsJ3h9fFqS0WWyMF
	 d3txhxPOO45+qLwFL4pGlehN8j9d+lgMVRVlgEtAmiaoL6onRDa5IxNk5iAxVAiVD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115D7606A31D;
	Wed, 16 Dec 2026 05:24:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4491F01565;
	Wed, 16 Dec 2026 05:24:13 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Coly Li <colyli@fygo.io>,
	stable@vger.kernel.org
Subject: [PATCH 3/9] bcache: fix use-after-free when waiting for btree check threads
Date: Wed, 16 Dec 2026 13:23:31 +0800
Message-ID: <20261216052337.72729-4-colyli@fygo.io>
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

bch_btree_check() puts local variable check_state on the stack and waits
with:
  wait_event(check_state.wait, atomic_read(&check_state.started) == 0);

Each worker finishes with:
  if (atomic_dec_and_test(&check_state->started))
          wake_up(&check_state->wait);

wait_event() can take the unlocked fast path when the condition is
already true. Then a use-after-free window on the stack waitqueue may
happen:

  bch_btree_check                     bch_btree_check_thread (last)
  -----------------                   -----------------------------
  wait_event(... started == 0)
      /* not ready, may sleep */
                                      atomic_dec_and_test(started)
                                      /* started becomes 0 */
      /* fast path: sees started==0,
         returns without waiting */
  /* check_state leaves scope */
                                      wake_up(&check_state->wait)
                                      /* UAF on freed stack waitqueue */

The same lifetime hole exists even when counting is correct: after the
last dec_and_test(), the parent can leave before wake_up(). This path
also still increments started after kthread_run(), which is the ordering
bug previously fixed for dirty-init by Chen Fan.

Fix it by joining with a completion instead. Each launched worker calls
kthread_complete_and_exit(&check_state.done), and the parent waits once
per launched thread before reading results or unlocking the root.

This patch also moves data structures btree_check_state/btree_check_info
into btree.c so the completion stays out of the widely included btree.h.

Fixes: 8e7102273f59 ("bcache: make bch_btree_check() to be multithreaded")
Cc: <stable@vger.kernel.org> # 5.7+
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/btree.c | 65 +++++++++++++++++++++++----------------
 drivers/md/bcache/btree.h | 19 ------------
 2 files changed, 38 insertions(+), 46 deletions(-)

diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
index 27a129d47d0a..51d1b9ef2190 100644
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -28,10 +28,11 @@
 
 #include <linux/slab.h>
 #include <linux/bitops.h>
 #include <linux/hash.h>
 #include <linux/kthread.h>
+#include <linux/completion.h>
 #include <linux/prefetch.h>
 #include <linux/random.h>
 #include <linux/rcupdate.h>
 #include <linux/sched/clock.h>
 #include <linux/rculist.h>
@@ -1945,10 +1946,28 @@ static int bch_btree_check_recurse(struct btree *b, struct btree_op *op)
 
 	return ret;
 }
 
 
+#define BCH_BTR_CHKTHREAD_MAX	12
+
+struct btree_check_state;
+struct btree_check_info {
+	struct btree_check_state	*state;
+	int				result;
+};
+
+struct btree_check_state {
+	struct cache_set		*c;
+	int				total_threads;
+	int				key_idx;
+	spinlock_t			idx_lock;
+	atomic_t			enough;
+	struct completion		done;
+	struct btree_check_info		infos[BCH_BTR_CHKTHREAD_MAX];
+};
+
 static int bch_btree_check_thread(void *arg)
 {
 	int ret;
 	struct btree_check_info *info = arg;
 	struct btree_check_state *check_state = info->state;
@@ -2025,16 +2044,11 @@ static int bch_btree_check_thread(void *arg)
 		cond_resched();
 	}
 
 out:
 	info->result = ret;
-	/* update check_state->started among all CPUs */
-	smp_mb__before_atomic();
-	if (atomic_dec_and_test(&check_state->started))
-		wake_up(&check_state->wait);
-
-	return ret;
+	kthread_complete_and_exit(&check_state->done, 0);
 }
 
 
 
 static int bch_btree_chkthread_nr(void)
@@ -2050,12 +2064,13 @@ static int bch_btree_chkthread_nr(void)
 }
 
 int bch_btree_check(struct cache_set *c)
 {
 	int ret = 0;
-	int i;
+	int i, launched = 0;
 	struct bkey *k = NULL;
+	struct task_struct *thread;
 	struct btree_iter_stack iter;
 	struct btree_check_state check_state;
 
 	/* check and mark root node keys */
 	for_each_key_filter(&c->root->keys, k, &iter, bch_ptr_invalid)
@@ -2069,13 +2084,12 @@ int bch_btree_check(struct cache_set *c)
 	memset(&check_state, 0, sizeof(struct btree_check_state));
 	check_state.c = c;
 	check_state.total_threads = bch_btree_chkthread_nr();
 	check_state.key_idx = 0;
 	spin_lock_init(&check_state.idx_lock);
-	atomic_set(&check_state.started, 0);
 	atomic_set(&check_state.enough, 0);
-	init_waitqueue_head(&check_state.wait);
+	init_completion(&check_state.done);
 
 	rw_lock(0, c->root, c->root->level);
 	/*
 	 * Run multiple threads to check btree nodes in parallel,
 	 * if check_state.enough is non-zero, it means current
@@ -2089,37 +2103,34 @@ int bch_btree_check(struct cache_set *c)
 			break;
 
 		check_state.infos[i].result = 0;
 		check_state.infos[i].state = &check_state;
 
-		check_state.infos[i].thread =
-			kthread_run(bch_btree_check_thread,
-				    &check_state.infos[i],
-				    "bch_btrchk[%d]", i);
-		if (IS_ERR(check_state.infos[i].thread)) {
+		thread = kthread_run(bch_btree_check_thread,
+				     &check_state.infos[i],
+				     "bch_btrchk[%d]", i);
+		if (IS_ERR(thread)) {
 			pr_err("fails to run thread bch_btrchk[%d]\n", i);
-			for (--i; i >= 0; i--)
-				kthread_stop(check_state.infos[i].thread);
 			ret = -ENOMEM;
-			goto out;
+			break;
 		}
-		atomic_inc(&check_state.started);
+		launched++;
 	}
 
-	/*
-	 * Must wait for all threads to stop.
-	 */
-	wait_event(check_state.wait, atomic_read(&check_state.started) == 0);
+	/* Wait for all threads to finish accessing check_state. */
+	for (i = 0; i < launched; i++)
+		wait_for_completion(&check_state.done);
 
-	for (i = 0; i < check_state.total_threads; i++) {
-		if (check_state.infos[i].result) {
-			ret = check_state.infos[i].result;
-			goto out;
+	if (!ret) {
+		for (i = 0; i < launched; i++) {
+			if (check_state.infos[i].result) {
+				ret = check_state.infos[i].result;
+				break;
+			}
 		}
 	}
 
-out:
 	rw_unlock(0, c->root);
 	return ret;
 }
 
 void bch_initial_gc_finish(struct cache_set *c)
diff --git a/drivers/md/bcache/btree.h b/drivers/md/bcache/btree.h
index 45d64b54115a..65c96610c4ef 100644
--- a/drivers/md/bcache/btree.h
+++ b/drivers/md/bcache/btree.h
@@ -217,29 +217,10 @@ struct btree_op {
 	short			lock;
 
 	unsigned int		insert_collision:1;
 };
 
-struct btree_check_state;
-struct btree_check_info {
-	struct btree_check_state	*state;
-	struct task_struct		*thread;
-	int				result;
-};
-
-#define BCH_BTR_CHKTHREAD_MAX	12
-struct btree_check_state {
-	struct cache_set		*c;
-	int				total_threads;
-	int				key_idx;
-	spinlock_t			idx_lock;
-	atomic_t			started;
-	atomic_t			enough;
-	wait_queue_head_t		wait;
-	struct btree_check_info		infos[BCH_BTR_CHKTHREAD_MAX];
-};
-
 static inline void bch_btree_op_init(struct btree_op *op, int write_lock_level)
 {
 	memset(op, 0, sizeof(struct btree_op));
 	init_wait(&op->wait);
 	op->lock = write_lock_level;
-- 
2.47.3

