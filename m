Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116582;
	b=ZNRLdSlunEpD3V/TAk+Jqcb6xddDTJ14KF7xA3qvBZD4esrYJ/WEJlea2H/gUJOMCoWX
	 orGF34xSvil2OxZfG1ozALhDno01PiFl5FODje48pADm3z+k8+nF3GRZ8I+IaoDA7DFAf
	 t68m/vvRMOxRViGYtOyJLNkrx2gePDcyRsTnrgBKkPJsOcPApTCIsHGUU0zY687JQ/avk
	 9P3twDlRX2cyCD9dNLC8/sUeQxkMwJvjci7dyj/dJzgmM5lkJbClNHrCKD+9JY7E7y+I6
	 WtifBp7nlazezR7k0PYNcmQ0Kc7wcyl0QX4T96kRdTdEi/fuhv97VikeOv5RZpOZbNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116582;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=D0dpUx6vDT/OelfUY4jm3A/MzYDbXPGa7qA+5Juk+HA=;
	b=HP0c2c5ETyk6CAxsDeGbNG3qWbR4DLUE0Nza33EDMEPsZUzoKUK5Dc4Drp8dYWDiagPF
	 vX42iWkEnd2yL84hhLm0Z80RBk+Or2pOeXB0dCCplVzgd7LxgJQKeeMXyMy/gVknsMrrD
	 a2aEMJfoFQnofz0Sl2x5fuK472sTtnBNbigu/WjhG/2mW4Cl0gsd07wT9VLs7A/Zs8rei
	 yeLwPVkRBWIKXQB6ASxDCAHZ/87pEB0vdmwUFDVPJHgytmAg6/UMZPD/59rUHmycm7tnc
	 i85NpDYnZlAvmwbVxXM8YMFyoZnGJLcFWmZ7jRWU9ARx43+RXG+8VhWIEjsY3UlvvOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=easystack.cn;
	spf=pass smtp.mailfrom=easystack.cn;
	dkim=pass header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=SuAZY1xt;
	arc=none smtp.remote-ip=103.209.128.134
Received: from mail-m128134.netease.com (mail-m128134.netease.com [103.209.128.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CF1606A329;
	Tue,  1 Dec 2026 09:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86CF1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=easystack.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=easystack.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=SuAZY1xt
Received: from chenfan-ThinkPad-P1-Gen-4i.. (unknown [218.94.118.90])
	by smtp.qiye.163.com (Hmail) with ESMTP id 265414dfe;
	Tue, 1 Dec 2026 17:16:09 +0800 (GMT+08:00)
From: Chen Fan <fan.chen@easystack.cn>
To: colyli@fygo.io
Cc: linux-bcache@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chen Fan <fan.chen@easystack.cn>
Subject: [PATCH v2 1/1] bcache: fix use-after-free when waiting for dirty-init threads
Date: Tue,  1 Dec 2026 17:16:02 +0800
Message-ID: <20261201091602.3003132-1-fan.chen@easystack.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa230e3dd920229kunmea96aaba26084f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFJQjdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRlLVhlNQkxIH0JNQ0JJTlYVFA
	kWGhdVGRETFhoSFyQUDg9ZV1kYEgtZQVlJSkNVQk9VSkpDVUJLWVdZFhoPEhUdFFlBWU9LSFVKS0
	lPT09IVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SuAZY1xtwH47OsJv2jey+TrgvKMsP/4XwbPZxOBKBStp5CQudvWUFfa3w7BR7JorDE86Hy4CXK30woEL/vgGlxWc99Zn5xqMvs7wKfEa7FfgXUYN5YOXKsCGNpqzKSUzlkiWizjFJ2bzWvQsr/CpZCOgppjHUD9q5EAZNam8Qr8=; s=default; c=relaxed/relaxed; d=easystack.cn; v=1;
	bh=D0dpUx6vDT/OelfUY4jm3A/MzYDbXPGa7qA+5Juk+HA=;
	h=date:mime-version:subject:message-id:from;

We use multiple threads to count dirty sectors in parallel (read-only).
bch_sectors_dirty_init() waits for the last dirty-init thread to set
state.started to 0.

However, after the last thread sets state.started to 0 but before it calls
wake_up(&state->wait), bch_sectors_dirty_init() may observe started == 0,
return from wait_event() directly, and free local variable state.
The subsequent wake_up(&state->wait) then accesses freed memory, because
bch_sectors_dirty_init() has already exited.

Fix this by using a completion to wait for all dirty-init threads, so that
no dirty-init thread can still access state after the wait completes.

This issue was triggered in our environment with the following stack:
------------[ cut here ]------------
[30433.391386] Internal error: Oops: 0000000096000047 [#1] SMP
[30433.585804] CPU: 54 PID: 48242 Comm: bch_dirtcnt[1] Kdump: loaded Tainted: G  6.6.0-98.0.0.90.aarch64 #1
[30433.718972] Call trace:
[30433.722722]  native_queued_spin_lock_slowpath+0x33c/0x420
[30433.729401]  __wake_up_common_lock+0xbc/0x118
[30433.735050]  __wake_up+0x20/0x38
[30433.739575]  bch_dirty_init_thread+0x1c0/0x1f8 [bcache]
[30433.746169]  kthread+0xf0/0x108
[30433.750583]  ret_from_fork+0x10/0x20
[30433.755425] Code: 91002020 8b040284 f862d8a5 aa0403e2 (f8256841)
      ---[ end trace ]---

Signed-off-by: Chen Fan <fan.chen@easystack.cn>
---
 drivers/md/bcache/writeback.c | 38 +++++++++++++----------------------
 drivers/md/bcache/writeback.h | 10 +--------
 2 files changed, 15 insertions(+), 33 deletions(-)

diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
index 4b237074f453..450685115670 100644
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -12,6 +12,7 @@
 #include "debug.h"
 #include "writeback.h"
 
+#include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/kthread.h>
 #include <linux/sched/clock.h>
@@ -904,8 +905,7 @@ static int bch_root_node_dirty_init(struct cache_set *c,
 
 static int bch_dirty_init_thread(void *arg)
 {
-	struct dirty_init_thrd_info *info = arg;
-	struct bch_dirty_init_state *state = info->state;
+	struct bch_dirty_init_state *state = arg;
 	struct cache_set *c = state->c;
 	struct btree_iter_stack iter;
 	struct bkey *k, *p;
@@ -953,12 +953,7 @@ static int bch_dirty_init_thread(void *arg)
 	}
 
 out:
-	/* In order to wake up state->wait in time */
-	smp_mb__before_atomic();
-	if (atomic_dec_and_test(&state->started))
-		wake_up(&state->wait);
-
-	return 0;
+	kthread_complete_and_exit(&state->done, 0);
 }
 
 static int bch_btre_dirty_init_thread_nr(void)
@@ -975,8 +970,9 @@ static int bch_btre_dirty_init_thread_nr(void)
 
 void bch_sectors_dirty_init(struct bcache_device *d)
 {
-	int i;
+	int i, launched = 0;
 	struct btree *b = NULL;
+	struct task_struct *thread;
 	struct bkey *k = NULL;
 	struct btree_iter_stack iter;
 	struct sectors_dirty_init op;
@@ -1014,9 +1010,8 @@ void bch_sectors_dirty_init(struct bcache_device *d)
 	state.total_threads = bch_btre_dirty_init_thread_nr();
 	state.key_idx = 0;
 	spin_lock_init(&state.idx_lock);
-	atomic_set(&state.started, 0);
 	atomic_set(&state.enough, 0);
-	init_waitqueue_head(&state.wait);
+	init_completion(&state.done);
 
 	for (i = 0; i < state.total_threads; i++) {
 		/* Fetch latest state.enough earlier */
@@ -1024,23 +1019,18 @@ void bch_sectors_dirty_init(struct bcache_device *d)
 		if (atomic_read(&state.enough))
 			break;
 
-		atomic_inc(&state.started);
-		state.infos[i].state = &state;
-		state.infos[i].thread =
-			kthread_run(bch_dirty_init_thread, &state.infos[i],
-				    "bch_dirtcnt[%d]", i);
-		if (IS_ERR(state.infos[i].thread)) {
+		thread = kthread_run(bch_dirty_init_thread, &state,
+				     "bch_dirtcnt[%d]", i);
+		if (IS_ERR(thread)) {
 			pr_err("fails to run thread bch_dirty_init[%d]\n", i);
-			atomic_dec(&state.started);
-			for (--i; i >= 0; i--)
-				kthread_stop(state.infos[i].thread);
-			goto out;
+			break;
 		}
+		launched++;
 	}
 
-out:
-	/* Must wait for all threads to stop. */
-	wait_event(state.wait, atomic_read(&state.started) == 0);
+	/* Wait for all threads to finish accessing state. */
+	for (i = 0; i < launched; i++)
+		wait_for_completion(&state.done);
 	rw_unlock(0, b);
 }
 
diff --git a/drivers/md/bcache/writeback.h b/drivers/md/bcache/writeback.h
index 31df716951f6..1ebd7e26ed25 100644
--- a/drivers/md/bcache/writeback.h
+++ b/drivers/md/bcache/writeback.h
@@ -28,22 +28,14 @@
  */
 #define WRITEBACK_SHARE_SHIFT   14
 
-struct bch_dirty_init_state;
-struct dirty_init_thrd_info {
-	struct bch_dirty_init_state	*state;
-	struct task_struct		*thread;
-};
-
 struct bch_dirty_init_state {
 	struct cache_set		*c;
 	struct bcache_device		*d;
 	int				total_threads;
 	int				key_idx;
 	spinlock_t			idx_lock;
-	atomic_t			started;
 	atomic_t			enough;
-	wait_queue_head_t		wait;
-	struct dirty_init_thrd_info	infos[BCH_DIRTY_INIT_THRD_MAX];
+	struct completion		done;
 };
 
 static inline uint64_t bcache_dev_sectors_dirty(struct bcache_device *d)
-- 
2.43.0

