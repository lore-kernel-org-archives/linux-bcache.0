Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795705293;
	b=bxdp9aFsGkRuQEC78zWnzwBCXnXE6672yAI7qpwTkz2LQgkt0fJiPE760f0PycMD90ms
	 vZOVa0867pFE0ggp11Fg5G3DBXIpPEp2U2IdFXKmtxAdb88LtiyroC7cE4EsCjuTBsbIa
	 uU0+ZXjdCmMwEYAYuR9ffOGgLOLxOZOeqY3eKOhc4bSI336gURXfPvwvMbPa9cyxhOWIP
	 xd6+fOE/JYDPFe8C68pCEc6pR9mJU0OUhaPPpfaXvriArtQE/DWAZJMia7Ikqgpj9xllG
	 kgAafe1meRHxTyOzuBGVzcQcgaCNOr9GRfmTNl04Mj0Hy7eN7/5I1FdVqQInY+By6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795705293;
	h=DMARC-Filter:DKIM-Signature:Message-Id:References:In-Reply-To:Cc:
	 X-Lms-Return-Path:Date:Content-Disposition:Content-Transfer-Encoding:
	 To:Subject:Mime-Version:X-Original-From:Content-Type:Received:From;
	bh=soPOLWt9r0l8BdjF1CIHm6qDt+J7MPqGJZS9dTsUVYU=;
	b=rBFbXnInL/m8MrGHEZKYtVs3eoAglAoNpRMHTy7Tr8RGtvvNrUwCMIklY6eXya9q+HNs
	 VH70WjxYrCJeRcQ4pPPGVQIBMvyZMnwPs3/6SevbsbX8N7T5SGRNxw9nSFZ7wt6AHlkSY
	 5CorLHpiJuHiHf+O9d8DBt409wvOTDpCyqdSDBjv60ubSwnL2fOESeHHqNOkS8DTYSybd
	 ewCFb78pYtFlsv12lz6hDS7P0C6abUh8nV+kaLP7LTD5lvl9isTQkF9Nv1QIxorlFrHOK
	 JIEKrSW8TqVd3MceZ8EdCvCPZZW5zcFNfPG6Aj/6I2ZodZQEeq27Q57wOCbYYOSADlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=MeH6OrnS;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FC4606A31C
	for <linux-bcache@vger.kernel.org>; Thu, 26 Nov 2026 15:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2FC4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=MeH6OrnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795705285;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=soPOLWt9r0l8BdjF1CIHm6qDt+J7MPqGJZS9dTsUVYU=;
 b=MeH6OrnSaG9fh3nLoUohUWn/k6cOJjjImS/R0H6NpB5f2/6NqX0Fi/TRHOIniIoJZMrYaX
 9mQFg9yL5noreFbA9MxPb99SPPO4V/iniBPaFlhAuesD42+hTNcn47dMMDdP9opLOyANJ9
 eFFWJ9YNq5McO8zVCqVb4TUzkDrUAWk6PPWF1DUT6f1bEWwvG1GcXNasHS9UKoqvtUuAHq
 zJHgEP8YtXLyz2hA6/P7rxepzcWvlTgyozkyQqnjKzoNa84izN4xcCN+OJMi/Lp1chiv3g
 MBJVdDtxrlYY/yzvBsVOwOWzQ9evgPafdYmBuGp8oBfIbfuAVr+xwYWl0gElug==
Message-Id: <awhJIgk3StNx84vj@studio.local>
References: <20261118070929.773487-1-dmantipov@yandex.ru>
In-Reply-To: <20261118070929.773487-1-dmantipov@yandex.ru>
Cc: "Jens Axboe" <axboe@kernel.dk>, 
	"Kent Overstreet" <kent.overstreet@linux.dev>, 
	<linux-bcache@vger.kernel.org>
X-Lms-Return-Path: <lba+26b0849c5+b7a166+vger.kernel.org+colyli@fygo.io>
Date: Thu, 26 Nov 2026 23:01:21 +0800
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Subject: Re: [PATCH] bcache: use uuid_parse() library function
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Coly Li <colyli@fygo.io>
Content-Type: text/plain; charset=UTF-8
Received: from studio.local ([120.245.64.140]) by smtp.larksuite.com with ESMTPS; Thu, 26 Nov 2026 15:01:23 +0000
From: "Coly Li" <colyli@fygo.io>

Hi Dmitry,

NACK.

The way bcache treats uuid is different from uuid_parse().

Your change may require more restricted UUID string format for the
sysfs interface, which may break exisitng user space applications.

Bcache UUID format is not only the one uuid_parse() accepted, if
you do more testing you will find out.

Thanks.

Coly Li

On Wed, Nov 18, 2026 at 10:09:29AM +0800, Dmitry Antipov wrote:
> Prefer uuid_parse() library function over custom bch_parse_uuid(),
> drop the latter and adjust __cached_dev_store() accordingly.
> 
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
> ---
>  drivers/md/bcache/sysfs.c | 10 ++++++----
>  drivers/md/bcache/util.c  | 29 -----------------------------
>  drivers/md/bcache/util.h  |  1 -
>  3 files changed, 6 insertions(+), 34 deletions(-)
> 
> diff --git a/drivers/md/bcache/sysfs.c b/drivers/md/bcache/sysfs.c
> index cfac56caa804..562a761553ce 100644
> --- a/drivers/md/bcache/sysfs.c
> +++ b/drivers/md/bcache/sysfs.c
> @@ -15,6 +15,7 @@
>  
>  #include <linux/blkdev.h>
>  #include <linux/sort.h>
> +#include <linux/uuid.h>
>  #include <linux/sched/clock.h>
>  
>  extern bool bcache_is_reboot;
> @@ -428,14 +429,15 @@ STORE(__cached_dev)
>  	}
>  
>  	if (attr == &sysfs_attach) {
> -		uint8_t		set_uuid[16];
> +		uuid_t		set_uuid;
>  
> -		if (bch_parse_uuid(buf, set_uuid) < 16)
> -			return -EINVAL;
> +		v = uuid_parse(buf, &set_uuid);
> +		if (v)
> +			return v;
>  
>  		v = -ENOENT;
>  		list_for_each_entry(c, &bch_cache_sets, list) {
> -			v = bch_cached_dev_attach(dc, c, set_uuid);
> +			v = bch_cached_dev_attach(dc, c, set_uuid.b);
>  			if (!v)
>  				return size;
>  		}
> diff --git a/drivers/md/bcache/util.c b/drivers/md/bcache/util.c
> index 410d8cb49e50..f7b4b325e6c7 100644
> --- a/drivers/md/bcache/util.c
> +++ b/drivers/md/bcache/util.c
> @@ -131,35 +131,6 @@ bool bch_is_zero(const char *p, size_t n)
>  	return true;
>  }
>  
> -int bch_parse_uuid(const char *s, char *uuid)
> -{
> -	size_t i, j, x;
> -
> -	memset(uuid, 0, 16);
> -
> -	for (i = 0, j = 0;
> -	     i < strspn(s, "-0123456789:ABCDEFabcdef") && j < 32;
> -	     i++) {
> -		x = s[i] | 32;
> -
> -		switch (x) {
> -		case '0'...'9':
> -			x -= '0';
> -			break;
> -		case 'a'...'f':
> -			x -= 'a' - 10;
> -			break;
> -		default:
> -			continue;
> -		}
> -
> -		if (!(j & 1))
> -			x <<= 4;
> -		uuid[j++ >> 1] |= x;
> -	}
> -	return i;
> -}
> -
>  void bch_time_stats_update(struct time_stats *stats, uint64_t start_time)
>  {
>  	uint64_t now, duration, last;
> diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
> index f61ab1bada6c..50d7eac9da48 100644
> --- a/drivers/md/bcache/util.h
> +++ b/drivers/md/bcache/util.h
> @@ -342,7 +342,6 @@ static inline int bch_strtoul_h(const char *cp, long *res)
>  ssize_t bch_hprint(char *buf, int64_t v);
>  
>  bool bch_is_zero(const char *p, size_t n);
> -int bch_parse_uuid(const char *s, char *uuid);
>  
>  struct time_stats {
>  	spinlock_t	lock;
> -- 
> 2.56.1
