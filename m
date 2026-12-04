Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351395;
	b=ef1UPt0VsDDub+6ZwsPvLGE0CQ2eFdTDGIILm6qsK7VnsUT26nekXtSWM/TgMOvbCfTz
	 kVeeHGGhlP5q2gw4W7mlPpntZm5tX6wGsKbfy5BfMKluER9WEp1/ce6X3hiTfg87nZKrD
	 NijBbTUm0xOePXVwDclS2Nz03fcpVUo46PDc8yhHoZnr8zzSIDTfHI8IsMthxnzTEyM7x
	 JA1OuXWEknqL/MvSFOsQI4LlXlcmF9lTnPIUZEL8pWoRAUKw3aW5fOTxaoIvGVc6EYc5G
	 eyrl3m+LqMbhZBDwZI7plkZJlUOqzV0fNr9NmJwFkOXgT59uthKXRmaVi5gLJCpvddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351395;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+cLktvH4NE7ji3KBo4+1im1UKXGlPcPRKdOxEL42OPg=;
	b=oEcS8V3KAa2QNLvhD7zfHRdIO5jLDUBL4UE0cbk58i4rNEa5q1yj3N/ToTpusmPvbcKP
	 OhlMfY/44VTA6pP5NuVkL1AddRqjV0liL3BYOmexD1fPkcxFzreNEcS2iok6HAcnJoRsR
	 UuWaupVitFia6eLwfv3GOWrLGXuu2CB5KX2EW+jxMIpqG/ykNYlI6t7UIkVLSx2/VsdpZ
	 46DBgdbZOssHcYgC8DzywJscYLs1inFINrsGMxm1jtip9mVejHCBJDRlZ98bWE07u/DhY
	 X4boQSiraBzleQ/X3USk+tFspOb62yFi3V17wztJN7U4OaCAQ3WfEgUuzlRXpk0Iugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="P/5na4W7";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFD9606A322;
	Fri,  4 Dec 2026 02:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFD9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P/5na4W7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+c
	LktvH4NE7ji3KBo4+1im1UKXGlPcPRKdOxEL42OPg=; b=P/5na4W75mCOJrape6
	5cbeckHeGx6euz87W3z9amlb9JxLvoDVMZwnyCkdL8FAesDDxW6W9Dx+BR9XmoQS
	1bR5wDegDn2pcwwSzkcEy663kPZpMr+EHw5eUbDr+DIEVPAODY/ppBp/MlHdZ2IX
	EEcRFkpeiu8VN/eNLPKCioe5Y=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBXMio1JRJrhzaVJw--.8693S2;
	Fri, 04 Dec 2026 10:28:06 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Kees Cook <kees@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	linux-bcache@vger.kernel.org
Subject: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing sequential_io
Date: Fri,  4 Dec 2026 10:28:03 +0800
Message-ID: <179635128328.74470.8992894868872270442@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgBXMio1JRJrhzaVJw--.8693S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4UWr4ktry8Kw1kGw18AFb_yoW8Gw4kpr
	Z3Ka43G3ykW3WDZ3ZrJanakry8C39xXa43KF4DKF4xurWYqr4xXw4akF1YyF1Sqr4ftF4Y
	qF42939IvFWUZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEq2NNUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7ha1fmsSJTamwgAA39

When bcache is modular, fork copies the parent's sequential I/O counters
but skips the code that resets them for the child. On a miss in the
recent-I/O table, bcache folds the inherited count into the average
before updating the current count. The average is used to decide whether
to bypass the cache.

Reset both counters for modular bcache as well as for built-in bcache.
Leave the bypass algorithm unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: cafe56359144 ("bcache: A block layer cache")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
runtime or hardware test was performed.

 kernel/fork.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
 	p->blocked_on = NULL; /* not blocked yet */
 	p->blocked_donor = NULL; /* nobody is boosting p yet */
 
-#ifdef CONFIG_BCACHE
+#if IS_ENABLED(CONFIG_BCACHE)
 	p->sequential_io	= 0;
 	p->sequential_io_avg	= 0;
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

