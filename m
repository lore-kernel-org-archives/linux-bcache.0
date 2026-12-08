Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723035;
	b=2J+bOOXZ21n/niPcnWCSGo+ai3la1c+We8N0RDbEtQCAzRGDAza9ib+RoN9Qt+VdZYqo
	 j4VU1cbyOOAiylQtsFK8MQH1O9ZN+IZsek9C5rL/Fu+EoJOno0H0gD78wgPiX5kg9z4co
	 LjmPfv81nuP9I2BBY69gHTHReoJWA1fqixXGegQuqNQxcBbHhru78K8T/NkeZGp9mlPkg
	 TmjuRQsP5k98UkD/FU1kcmGmiQdgx73mRnkeGhLiuSTVnnoq4yPfpfe9LxcCPRUskrHpa
	 CYozL0xccueYPYTh54xkETVBRJV2bAMDchjk3TiKb5/1zWUSbq9ItxS6gWhtkcHM1Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723035;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Content-Type:From:
	 Mime-Version:Content-Disposition:Cc:Subject:Date:Received:
	 Content-Transfer-Encoding:To:Message-Id:References:X-Original-From:
	 X-Lms-Return-Path;
	bh=Yc4XNKi9vmgTps4Y1f32AgkhGfZCECDecUUMKauGhLo=;
	b=HGSUJg6cQ6CvmiY4tUjp1GmcGKwMXjkYD18Ie+bkg6yh8cZmPuvYPdGU6p2ErLphzykI
	 rEWmY85iM6A6JkFSoHAekbvNrbV+T9Ms6D8TObO4zbXeFe77Uw+N/2D+rWA8bZAu+599r
	 zYHPfQtRDQGGv8yqXov5wmuYaFN2cT8ZDevLJQ0ePa+zIWi9idf314QCv7iDZznnp9mJ6
	 5FSTDf1aQwalfkOeh6DAvxfe5e2+wGPKZYOy2Ws5RNtVW19CtSCeFyL2AHyjHowxFPyHS
	 Uqknh/BaJTUu+Y7nHfKZyARv435nMkzwzWUFxnEuRERT6qDuZUxUf3NM3czvuxUwqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=vs1AQEwE;
	arc=none smtp.remote-ip=209.127.231.53
Received: from va-2-53.ptr.blmpb.com (va-2-53.ptr.blmpb.com [209.127.231.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7787606A330
	for <linux-bcache@vger.kernel.org>; Tue,  8 Dec 2026 09:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7787606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=vs1AQEwE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796723028; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Yc4XNKi9vmgTps4Y1f32AgkhGfZCECDecUUMKauGhLo=;
 b=vs1AQEwEE9Gg4ybQmvonCkQSuw7+nWi7arZx8M/gGByMoCFeMLoTUnr9ujeKObNQf4YIUX
 a2H2tUEeEEelC/S2hU4w03r/zzhOj95uMRlD9Pu2D/8JeobY0zQQtie7te0RCCtfrGAuit
 gZd2yFuwLnfjdo9jrhM0juBg/AdkMdwbydE1WedEoWeHuUZd0dfB+uvucev3duvOy0F/Ak
 KbrFSb5yukTAGsagAj559+Cgn6gg57nJrQkG82PGcbrbN9Buw6d9F8cXoYQqIo2knGDeIM
 jM+h9B47h9/uEsruPaU13SsYsc9a6mo77L9yOeN0+ixbmSBCS75q/oHNMBomIQ==
In-Reply-To: <20261205063950.2525443-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=UTF-8
From: "Coly Li" <colyli@fygo.io>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Disposition: inline
Cc: "Kent Overstreet" <kent.overstreet@linux.dev>, <stable@vger.kernel.org>, 
	<linux-bcache@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] bcache: hold invalidate_lock while reading the superblock folio
Date: Tue, 8 Dec 2026 17:43:44 +0800
Received: from studio.local ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 09:43:47 +0000
Content-Transfer-Encoding: 7bit
To: "Praneeth Balasubramanian" <praneethb2002@gmail.com>
Message-Id: <axfPqHnbdf8gynkz@studio.local>
References: <20261205063950.2525443-1-praneethb2002@gmail.com>
X-Original-From: Coly Li <colyli@fygo.io>
X-Lms-Return-Path: <lba+26b17d153+b80ed7+vger.kernel.org+colyli@fygo.io>

On Fri, Dec 04, 2026 at 10:39:50PM +0800, Praneeth Balasubramanian wrote:
> read_super() reads the superblock folio with mapping_read_folio_gfp()
> without holding the mapping's invalidate_lock. That function documents
> the lock as a caller requirement. The read path allocates the folio using
> the mapping's minimum folio order and the block layer then fills it with
> buffers sized from the device block size. Both values must stay stable
> while the folio is allocated, inserted into the page cache and read.
> 
> A concurrent BLKBSZSET on the same block device reaches set_blocksize(),
> which under filemap_invalidate_lock() discards the page cache and installs
> a larger block size together with a larger mapping minimum folio order.
> If that runs between the folio allocation and the read on the bcache side,
> the reader keeps an order-0 folio while the block size has grown, buffer
> allocation for the folio fails, and create_empty_buffers() dereferences
> the missing buffer head. Both racing paths require CAP_SYS_ADMIN, so the
> impact is a local privileged kernel crash.
> 
> Take the shared variant of filemap_invalidate_lock() around the superblock
> folio read in read_super(). The page-cache read paths
> (filemap_create_folio, readahead) take it shared as well, so this matches
> them. The lock is dropped right after the read and the folio contents are
> parsed without it. Nothing else is locked on this path, and the lock is
> released long before register_bcache() takes any bcache lock.
> 
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
> 
> Fixes: 39107ccbc696 ("bcache: switch from pages to folios in read_super()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>

The patch looks good for me, I take it in my for-next.

Thanks.

Coly Li


> ---
> 
> Notes:
>     This was found by an LLM-based audit, part of research at UCSB SecLab.
>     An LLM turned a kernel comment into a rule, and three LLM votes checked
>     the code against it. The fix and changelog were drafted with GLM-5.3,
>     then checked against the source and partly rewritten with Claude Opus
>     5.5. I reviewed the patch and take responsibility for it.
>     
>     Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
>     clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
>     reproducer. I did not write a reproducer.
>     
>     Other in-kernel readers of block device page cache, for example
>     read_part_sector() in block/partitions, also call read_mapping_folio()
>     without invalidate_lock. This patch only changes bcache.
> 
>  drivers/md/bcache/super.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
> index 97d9adb0bf96..50b36067d639 100644
> --- a/drivers/md/bcache/super.c
> +++ b/drivers/md/bcache/super.c
> @@ -171,8 +171,10 @@ static const char *read_super(struct cache_sb *sb, struct block_device *bdev,
>  	struct folio *folio;
>  	unsigned int i;
>  
> +	filemap_invalidate_lock_shared(bdev->bd_mapping);
>  	folio = mapping_read_folio_gfp(bdev->bd_mapping,
>  			SB_OFFSET >> PAGE_SHIFT, GFP_KERNEL);
> +	filemap_invalidate_unlock_shared(bdev->bd_mapping);
>  	if (IS_ERR(folio))
>  		return "IO error";
>  	s = folio_address(folio) + offset_in_folio(folio, SB_OFFSET);
> 
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> -- 
> 2.25.1
