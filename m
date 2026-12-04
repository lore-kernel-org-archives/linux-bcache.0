Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370129;
	b=4VTzEW6cvZEN2Y0IVqyIPqhg+M2Zm70yBboAZnYEzpgnpHNQ1cehkYIKhOsCl11dGTdS
	 woh95+wELptzH3DrGe15Nr1Qo7FXYF/QvHS0LQlOGleyhS+7684ukrdWw09JNr31cczQj
	 CUWOg/dlTiCsJ29MoluCM7LhGbzlqku2F5aMblwtYslaM9NnRZyecnOPglZdi7YIjhy7Y
	 O0rgLa7Lv5rb49URAerypWsxGaAhhhpw7vtWDJ+sOQLNLYPINW5FdLuXVcPFU0oRPhnfz
	 TpvTzE10Y8hQpGbWZMHLPj7XDm6rAKeoEFGvv2x7NeNCCKCJtos/lKNJGiTPq5kMNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370129;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vrg9/QwS7CJwPYKrHVKYtqYe6wm1glqP/mylrHYtgfE=;
	b=Km+k3tQ12MFEQ45TbHo8Lz1GcI6o8uZvqs9EdU9wWA64R3Vj7lno/sUHNimu+UN7DD/S
	 TPalcCwmSz7ykbrmjG0ETxGQhXZGFqYg/zCWBirNFERyXBB28FUA89pnl3ALIB3x7wQ+i
	 GlZa36rdPt79M4xJCiNDWthozXt/d7sR9P7TUrCUKmmChyNKuUTh75nVdQwTWrgk2eGP7
	 c3L21f3jfvpdoS/aBPBzHWSUJd1mDBAvVXHQsT1/rojiUK7ifuk2FL9z4FnrXaR5nBuUv
	 5b7FH6Qz4m5Y0X6HnbLA2Au/NBc4jenf+JR7GBXTsMmTbchwhFQKHWYaAySrBK8R3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xm9Gy211;
	arc=none smtp.remote-ip=95.215.58.149
Received: from mta1.migadu.com (out-149.mta1.migadu.com [95.215.58.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD40A606A322
	for <linux-bcache@vger.kernel.org>; Fri,  4 Dec 2026 07:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD40A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xm9Gy211
X-Envelope-To: linux-bcache@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0IyJxmWrGXsJYBtn51vQievnvlfZbVrQOCmpGBJp5h4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370126; v=1; x=1796974926;
 b=Xm9Gy211ImoNceKGz8fZga5pEAlJqwjagawNHlfVF4BL7vRPcP17nzj5JM/JEN5GtO56LyrP
 nGlqqUDeXCJwmSiHfjI6RH27aNqRZ/XlYB98tNMoNx7t0Ai5f6X0CBbWuonkAV/o9dbmi5ZADfz
 W5tnB5bu9ZyyklqYzULv3ILg=
X-Envelope-To: linux-bcache@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b98425db5bd32279;
	Fri, 04 Dec 2026 07:42:06 +0000
X-Mizu-Trace-ID: b98425db5bd32279
X-Migadu-Flow: FLOW_OUT
Date: Fri, 04 Dec 2026 07:42:07 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: hppiscas@163.com
CC: bsegall@google.com, colyli@fygo.io, david@kernel.org,
 dietmar.eggemann@arm.com, juri.lelli@redhat.com, kees@kernel.org,
 kent.overstreet@linux.dev, kprateek.nayak@amd.com, liam@infradead.org,
 linux-bcache@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, mgorman@suse.de, mhocko@suse.com, mingo@redhat.com,
 peterz@infradead.org, rostedt@goodmis.org, rppt@kernel.org,
 vbabka@kernel.org, vincent.guittot@linaro.org, vschneid@redhat.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_fork=3A_use_IS=5FENABLED=28CONFIG?=
 =?US-ASCII?Q?=5FBCACHE=29_when_initializing_sequential=5Fio?=
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
Message-ID: <1E3AAF9F-466E-46FA-9155-C885BBB81775@linux.dev>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 4 December 2026 02:28:03 GMT, Pengpeng Hou <hppiscas@163.com> wrote:
>When bcache is modular, fork copies the parent's sequential I/O counters
>but skips the code that resets them for the child. On a miss in the
>recent-I/O table, bcache folds the inherited count into the average
>before updating the current count. The average is used to decide whether
>to bypass the cache.
>
>Reset both counters for modular bcache as well as for built-in bcache.
>Leave the bypass algorithm unchanged.
>
>The issue was found by our static-analysis tool and manually reviewed.
>
>Fixes: cafe56359144 ("bcache: A block layer cache")

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>


>Signed-off-by: Pengpeng Hou <hppiscas@163.com>
>---
>The original patch was prepared with Gemini. Codex assisted with this
>review and revision (Assisted-by: gpt 5).
>Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
>runtime or hardware test was performed.
>
> kernel/fork.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/kernel/fork.c b/kernel/fork.c
>index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
>--- a/kernel/fork.c
>+++ b/kernel/fork.c
>@@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
> 	p->blocked_on = NULL; /* not blocked yet */
> 	p->blocked_donor = NULL; /* nobody is boosting p yet */
> 
>-#ifdef CONFIG_BCACHE
>+#if IS_ENABLED(CONFIG_BCACHE)
> 	p->sequential_io	= 0;
> 	p->sequential_io_avg	= 0;
> #endif
>
>base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
>
>
>

--- Thanks!
