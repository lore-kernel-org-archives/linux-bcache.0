Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727804;
	b=Mhlpvx8Y/8x8BVuo+AmwPhhO/kioMJdDTn3N3YY3LFPryGkrJRnkhYyeYOKeebT/K3ds
	 AGtnqZu90xAws90y4eCFVqwqmCo/uQVwjSFtyF4dJKl3yw8kmEFfAS0ZqL67DnyHsK0/V
	 pIBUNcMRWwoIZacCmETrIEpzyWYps8DZKCcToEwTSuN37UmBO9auzc9MbJItO/0UIz62v
	 V5yPQ422tTCr+uxRGnUf8VOLe0LwdWRyVqPKXmdhFYrF9PPbvbJZYeAZgAxwKU9rKBcQc
	 O809H0OHK5npdpByvOmsjgntVLWgR0+k4E5E1O0OeDY1IpINT4AFM7COK83Da+a+3BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727804;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Received:Cc:Message-Id:
	 Content-Disposition:Content-Type:X-Original-From:From:Date:References:
	 X-Lms-Return-Path:In-Reply-To:Content-Transfer-Encoding:To:Subject;
	bh=avAwxayds6qTooex+Y844Rli7VFcaWsA457Xe3MfZyM=;
	b=NtPBIH5JegBJmMQDPH/J8W2+qaSCQCbGU9dSoMtXhT49GYlaIYzgin+b/DlrW2CzVVtI
	 P9UKF8HGR14D+4W/4kG3dLYopT7lTY0JgLysJWc8iuiPyBMt5RsQpE6sfm7SSZCaYlxi9
	 8d5D0neAq6oOSLimii+uEWNL/ZEUcybOI/NBU0l4zMTVVtwYdOmg6+YjetJ/3jW2LxMpq
	 P1B364D3yEnfMMTmMdEpxWHTUCLI2gLWIn0UVuse458pp0tkeGJRSZLocJZrYiK9FaLO0
	 Yl0Z9Jajs06PZLvLR1zUNjYSbaEP2VoppFsygV6OpR3FemWvGhuQiEXP8v6O5s4g5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=bLKkG5q1;
	arc=none smtp.remote-ip=209.127.231.59
Received: from va-2-59.ptr.blmpb.com (va-2-59.ptr.blmpb.com [209.127.231.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D6C606A31D
	for <linux-bcache@vger.kernel.org>; Tue,  8 Dec 2026 11:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28D6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=bLKkG5q1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796727797; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=avAwxayds6qTooex+Y844Rli7VFcaWsA457Xe3MfZyM=;
 b=bLKkG5q1m0WIslisPHwWpc8356oGVTcreXFGSA7YRhiR2H6aYPh7tdhS+b0jLObELCLOZc
 BpcmICZ7o6y54otlR3NFc71TspHjJhOCPVdDMYQR+G4+Jwp59X43ForGso+apHM5zi1RlB
 dDfnmkgQleYxkNJ1+PHzSPSymKWfh+I/dl+XlcK+BCp47brehsslBq0RZnnClG+elDvV+7
 kGk+LpBlVXGq/5EuTLV6fUMh8V3MIL5frw5PU4mZ/B5QPDuTairMbOyB2uZpbKlAX0pL5S
 /sdn49rM4rUhJVbcGt9giiH9qB9PxK0E+DcB2GKeTUAzzfO4hOIRPOZR9L/9jw==
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from studio.local ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 11:03:16 +0000
Cc: <kent.overstreet@linux.dev>, <axboe@kernel.dk>, 
	<linux-bcache@vger.kernel.org>, <djbw@kernel.org>, 
	<himanshu.madhani@oracle.com>
Message-Id: <axfjRkx9u7T30Ujl@studio.local>
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8
X-Original-From: Coly Li <colyli@fygo.io>
From: "Coly Li" <colyli@fygo.io>
Date: Tue, 8 Dec 2026 19:03:14 +0800
References: <20261207065947.1640042-1-sangyao@kylinos.cn>
X-Lms-Return-Path: <lba+26b17e3f5+280a7d+vger.kernel.org+colyli@fygo.io>
In-Reply-To: <20261207065947.1640042-1-sangyao@kylinos.cn>
Content-Transfer-Encoding: 7bit
To: "Yao Sang" <sangyao@kylinos.cn>
Subject: Re: [PATCH] bcache: avoid freeing resources after device initialization fails

Hi Yao,

Thanks for the fix up, nice catch!

This patch can be a bit simpler, I add my commnets in line.

On Mon, Dec 07, 2026 at 02:59:47PM +0800, Yao Sang wrote:
> register_bdev() queues the normal release path even when
> bcache_device_init() fails, so bcache_device_free() can dereference an
> ERR_PTR left in d->disk or double-free stripe arrays the init error
> path already freed. Clear d->disk when blk_alloc_disk() fails and skip
> the uninitialized resources in bcache_device_free().
> 
> Fixes: 224b0683228c ("bcache: add proper error unwinding in bcache_device_init")
> Fixes: 74fa8f9c553f ("block: pass a queue_limits argument to blk_alloc_disk")
> Signed-off-by: Yao Sang <sangyao@kylinos.cn>
> ---
>  drivers/md/bcache/super.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
> index 97d9adb0bf96..713822afd6cb 100644
> --- a/drivers/md/bcache/super.c
> +++ b/drivers/md/bcache/super.c
> @@ -872,25 +872,24 @@ static void bcache_device_free(struct bcache_device *d)
>  
>  	lockdep_assert_held(&bch_register_lock);
>  
> -	if (disk)
> -		pr_info("%s stopped\n", disk->disk_name);
> -	else
> +	if (!disk) {
        ^^^^^^^^^^
	 if (IS_ERR_OR_NULL(disk)) {

If you use the above line, maybe you don't need to change bcache_device_init().

>  		pr_err("bcache device (NULL gendisk) stopped\n");
> +		goto out_destroy_closure;
> +	}
> +	pr_info("%s stopped\n", disk->disk_name);
>  
>  	if (d->c)
>  		bcache_device_detach(d);
>  
> -	if (disk) {
> -		ida_free(&bcache_device_idx,
> -			 first_minor_to_idx(disk->first_minor));
> -		put_disk(disk);
> -	}
> +	ida_free(&bcache_device_idx, first_minor_to_idx(disk->first_minor));
> +	put_disk(disk);
>  

The above change is good.


>  	bioset_exit(&d->bio_split);
>  	bioset_exit(&d->bio_detached);
>  	kvfree(d->full_dirty_stripes);
>  	kvfree(d->stripe_sectors_dirty);
>  
> +out_destroy_closure:
>  	closure_debug_destroy(&d->cl);
>  }
>  
> @@ -969,8 +968,10 @@ static int bcache_device_init(struct bcache_device *d, unsigned int block_size,
>  	}
>  
>  	d->disk = blk_alloc_disk(&lim, NUMA_NO_NODE);
> -	if (IS_ERR(d->disk))
> +	if (IS_ERR(d->disk)) {
> +		d->disk = NULL;
>  		goto out_bioset_detach_exit;
> +	}
>  

Then you don't need to add the above change.

Thanks.

Coly Li

>  	set_capacity(d->disk, sectors);
>  	snprintf(d->disk->disk_name, DISK_NAME_LEN, "bcache%i", idx);
> -- 
> 2.25.1
