Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005064;
	b=Q9GG5vx/aExMEYHAuwidLBp58CXcyxF7FcNzqdh9RqMOyjQVg5jTLLEF6hf32TT1qlRK
	 xyS/fKqKK9ruHVzpbfA2lXWKXDw7141gAhh1ybfdysyAHTdQfpXjEZwMo8hMEb5M+SdyO
	 Jf6JJIH04aPSCYCbOl79a7wdILHD80MmB4lk9/S2orap1MUTaUtRg2nY8wgWGTL9KRfx1
	 TcBHa7fOVqaksg0/pzGgW4naDDo2dvxeJe7mmBgMlBBGvWYT8VI9gkEl47StdUiR7/ZVE
	 r7Y8fZ1Qp5QY3eoqSH8D4GebHQl5WO2m0JA0oge8QKBtS0wqT/++iCk1xdFD1zZktFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005064;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=EFuHLE2f/ph70AD/RUFE5uQDAUUXrwxWptM5rMk9oWg=;
	b=bhdApd+d0RwGkqXiw1pyZVwvrT5HMT7xBY2EtK243S27qmh0rr/5lVLOI64w3vty1eYR
	 nH0q/n1lKjNWLJMVakb2fFN6vd5o6rl76kdfaywEceWrqS9r9d7fCciL00HXWIadC61xZ
	 WQXC7XHffGqWQ44jXOMhyfQvPHt1bzD15xTZhtsuudWyJqq8KfIogjzB+KaEctb6IWmhk
	 ZfB+kcBGFxBVxkIHl8DjbryLvN1btOE9X2aYl8dPV4ri7xPv3VrcbeFokEXGjU/MeI4X0
	 44/Z0LfJMvWN78nkVhIYpxpg9+DNH2TGF+rd4NgG2Lp5+x4+85lJtUAARTpmCzpLDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEESLDzu;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F5D606A325;
	Fri, 11 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F5D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MEESLDzu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EFuHLE2f/ph70AD/RUFE5uQDAUUXrwxWptM5rMk9oWg=; b=MEESLDzuJfj2iqFxcDhY0skxIJ
	kieTPtioF1CQUhGoMhcFuBeFA+Uu8dkGM9j+qxhquLPS3L71x9aKfY06Lu8iTepdedqC9UNkBOCic
	+jwy57dNkIg37+qhtdcw0F/68A35pjOf4QoRhFOtf1vSewvOeo79WN3rtZSeFbX6Dkh24fOTHXHQ6
	OHGAzfTgBacHxtR/9Z3gLURm6+bSUzTRQw0q/c4QvkSe5q0WMej1zg5BerKFcb5Ro2FnP9Iy2/37y
	1ufaML97zy/SnAofXqxH8jzBDcYX0qFg66S2ZMWYmFKk8xEnACL+gOk1fa2GRd6CrJxpz6HHJY36z
	wEvkI8tg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc36X-00000001Fi7-16xp;
	Fri, 11 Dec 2026 16:04:17 +0000
Date: Fri, 11 Dec 2026 08:04:17 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	linux-bcache@vger.kernel.org, linux-block@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <axwfAVYd3DMM483Z@infradead.org>
References: <179635128328.74470.8992894868872270442@163.com>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 04, 2026 at 10:28:03AM +0800, Pengpeng Hou wrote:
> @@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
>  	p->blocked_on = NULL; /* not blocked yet */
>  	p->blocked_donor = NULL; /* nobody is boosting p yet */
>  
> -#ifdef CONFIG_BCACHE
> +#if IS_ENABLED(CONFIG_BCACHE)
>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif

The real problem is the existence of these fields.  As seen by the
module-aware ifdef they are for a specific driver, and actually rather
broken, as they are used the calculate the I/O sequentiality, which is
always bound to a specific device and just a task - task can and often
do drive I/O to lots of different devices.

So the proper, although much more invasive, fix is to have a
[per-device, per-task] object to track this which would then need a
LRU infrastructure to time it out, etc.

Or just rip it out and see if the functionality is needed badly enough
that someone implements the above.

