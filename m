Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396578;
	b=WuCgwVEvavZh323f7w+B9uWGa9bmUAKy7xLd/oVa7HTbjnUAd9EolmP9o2gv9oRUxiPU
	 66i2bYlFXW3qs/fNILrw5GLph5Ti1cKFtCndUSzfYXJPUiHMyzYG+axxItpfCPXSlScTM
	 FLXw9DgJU96BFWX7jQpwXyX72wALZlLO0a1AYa73NiNDc6qo6YHprLKT6WYsq5b+CF5dF
	 pKkva1RbbiUzd2K00CHch9pUsMpCx7/KusiQSZJ+s5iomKD7MrPxh3jT+NCRZopMHaB7C
	 1bXMZicPXXvKgrug9DglLHZaLEdnn6Qfiv2r+YEYPiIgqAym2JRD0dIJwgXtzQSxjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396578;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=7jjHz2tlEZjJjOAA7TIJs6TOCy5e3qcalbmb6ByA5+M=;
	b=TLVlunBSb2H2a6BNB8cETjbER2bw+75+ospIQqo9vHHKzK+YR2S0rsgkGXnrytXasM58
	 9Gzh8bH4lIFuJuHwPnKmSU0s/4wQW5u643DW1CTEcobaPXDvrowu1G5uNgZ06XoveJSEP
	 dULw+OrZJ0jbYk2pSqn/7NQxLxs6COpy0loIjJwDdVDyUumUfMRm25EcU84ALJWzNCryQ
	 nnvf8iLH0rFmbzBHmzcrur6HVoLe64bZedQGtJjmxINYbRiylu8f2FYavnYxtZI0SSaw0
	 5azIqyhDOQFvzKbUTAAWKZvftvQeoAOnzQU5bF5BBlXfvQaZVASZQi9OPM3YF1nsM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="kq/2i5Ny";
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF8D606A32C;
	Fri,  4 Dec 2026 15:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF8D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=kq/2i5Ny
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3DE1A1C3896;
	Fri,  4 Dec 2026 15:02:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id B1DDC1B;
	Fri,  4 Dec 2026 15:02:46 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:02:45 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri
 Lelli <juri.lelli@redhat.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Coly Li <colyli@fygo.io>, Kent Overstreet
 <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org
Subject: Re: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing
 sequential_io
Message-ID: <20261204100245.32b842cb@gandalf.local.home>
In-Reply-To: <179635128328.74470.8992894868872270442@163.com>
References: <179635128328.74470.8992894868872270442@163.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: B1DDC1B
X-Stat-Signature: ny57w9emaacsxixnw5wi88n3n419oykk
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19yUEXUkSvLyukhEJdGnj7BsqxvXTPi/Fk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=7jjHz2tlEZjJjOAA7TIJs6TOCy5e3qcalbmb6ByA5+M=; b=kq/2i5NyQuFr6CwrLjeLmoMnozZpBE3be/IStFFho+swruWinAGeyRqyFMOH+V+nU0ZJextv2TbIFFjn2lfKjRsBGec2ooKf5BCC9NlQpgdCJMCWADXDKBi3Tgn2OKc4HZBHQ5UZKKe4EhGNLdC/3fVLNBau1g9LEEbAb3U4s9I=
X-HE-Tag: 1796396566-992789
X-HE-Meta: U2FsdGVkX1/tGJzrLBbfy8DJ/5VpAY0WCRuva4UBE7yxtfYUeDWyyYk/6gT1x615tRYp/tGwLa3t5bzTNdMijrWnIjqNS/ILCn62fBNdmYc2UlElVkO3rzhlaS64gJ/gJgbho3gY2CsItr6wlktJf/A3ZkPMWtfx3J341zU6VJmqW091z/8PKJJ+lHBDHixd/95SNbTrhXTxRak+9Hh6o8AtFV5Bc3XTR6gceWM3A2POpo7xrEiwFx0Jh/LOJ4kR7hhh3zPyfn4f2BxmCtXzaCc7UOvZxMCyKyeh4z5PF4QFpARfWUtcqIKsoquDBgLe9F6Uuul3RQKRQmS3BaRPfbkuuVgQDfH7j/M9WOT6zd0u9foGWj06hw==

On Fri,  4 Dec 2026 10:28:03 +0800
Pengpeng Hou <hppiscas@163.com> wrote:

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

I would feel more comfortable with using the same line that is in sched.h
here. Either change sched.h to be IS_ENABLED() or use what's in sched.h.

>  	p->sequential_io	= 0;
>  	p->sequential_io_avg	= 0;
>  #endif
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

In sched.h we have:

#if defined(CONFIG_BCACHE) || defined(CONFIG_BCACHE_MODULE)
        unsigned int                    sequential_io;
        unsigned int                    sequential_io_avg;
#endif

-- Steve
