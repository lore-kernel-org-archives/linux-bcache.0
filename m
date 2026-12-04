Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352806;
	b=fN4Qz8O3DJe25BI5hEYZSupmhq25Dta6ZXQZW4v+WvRxDoFarFLNNYHHYKjctmR3KaOJ
	 2sBaoR/JrdI05vbgNABNjm6XTa3/up3xkqyA5Dw/nGJEqAsfuvXcbDZ5W55asYBiXimVq
	 eSTVU+ZbAjzTFerVgawe4OzeQUmMCuD4tscihPR/ECKXcbl2o+jqquT0GLDFsDX+pPylR
	 fGOByde9Q/qinrleYghnPi5UlV+EDOjqI2u9BgrSkrZN++yDOGdhL5ubm70oi3oV0T1Dm
	 cq5Pa2bQNRF4fpg+lLNtboBxJewSxrZSO52gUiVs+NPxkB7K2KTyXk4JUKeM5Y6W7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352806;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wW3U/kpH0y+9MlgSOlvK1vE2P6HJpRpWkjDOXR/0uxQ=;
	b=q/0071cHD/BnKr9Eolr2rCPH0JkIgdsq5NpMpo6ft4+xHvRq/WOE77DIOWUuTDJpbVjE
	 0U9kSFe74RbR3Z3fLcRYlq/jy37Mq0kPqr7q9ubOQ9Z9pw6xwGPlfA2uMMaytzobw0XJP
	 05p1WHBkcRbYp4bwbaRDSKUz75LAtL1S+RYkykNkZVQdFu5G6pLd+yBPZYMegrOC675Gr
	 9K57j7Paop8Mhr2a2oFg87TZGraSYqfpewJkXw8iNbf8aRFrzdqtPNMdUVRtn5qWAyEtB
	 nHx+hiMtmVtrg+/CDK9Y2is6bH1XQer4lqM9XnM77oFriHKwQnY/yZV4baPvlVELx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IPcl3hLg;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1C9606A322;
	Fri,  4 Dec 2026 02:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1C9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IPcl3hLg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=wW3U/kpH0y+9MlgSOlvK1vE2P6HJpRpWkjDOXR/0uxQ=; b=IPcl3hLgo5Tojp3yJ/NGU4YNNv
	pwXAjDLeoq/CV15idnGD6H5yVd6FNIhZNLLhcaC775XJJqVKf/cM0faNxpYnTsY7C36nn2xTxEqG5
	5SRQnbroWujvDiYHzVn+PfYk22TD0lmmscOAkKTY8q4zLQXqHEXDW0PtqLQy86Drsp696Ywuwm2Yj
	4dtrFixE/hu9F1aGwm4ysEyOx+KnnJ2wVw8vZhtTSyb1wa3cB6JPYncFo1vHWro5vKMv2kVMrH4d2
	Fm8cHPzb56xWFhPjtpVaGqbFb8JCIGinAAqCiLKAVKChRJq3+oyvJ2yE9S6kEhZCmtzBmlJexwfS1
	NApLyA+A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJQ6-0000000GSkP-2RIm;
	Fri, 04 Dec 2026 02:53:12 +0000
Date: Thu, 3 Dec 2026 21:53:07 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>, 
	Kent Overstreet <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <ktchozzy4adew3ru6yget52esvnq5itdajpeovikqmfhhxwvu4@hakpkzmvfm4w>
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

On 26/12/04 10:28AM, Pengpeng Hou wrote:
> When bcache is modular, fork copies the parent's sequential I/O counters
> but skips the code that resets them for the child. On a miss in the
> recent-I/O table, bcache folds the inherited count into the average
> before updating the current count. The average is used to decide whether
> to bypass the cache.
> 
> Reset both counters for modular bcache as well as for built-in bcache.
> Leave the bypass algorithm unchanged.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: cafe56359144 ("bcache: A block layer cache")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
> runtime or hardware test was performed.
> 
>  kernel/fork.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/fork.c b/kernel/fork.c
> index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
>  	p->blocked_on = NULL; /* not blocked yet */
>  	p->blocked_donor = NULL; /* nobody is boosting p yet */
>  
> -#ifdef CONFIG_BCACHE
> +#if IS_ENABLED(CONFIG_BCACHE)
>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
