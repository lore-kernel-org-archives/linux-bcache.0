Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308407;
	b=Sc7PldcefooepKgUhWR25TcXb2BcL/oG7A3JOth+otLrHT2QCHg+QCl059UbfkUZXGw6
	 EO7AKm4YSCxBA4rt8dz72a2bx64LlWW6lzd9LWJ9TGgWEHtz1Khnp6E1pwBS5ZDXHwkZs
	 JShNS+KCE395Ypa1puCXnHXyu26lqS+u61kCgA7mHPdpW35pTakZhR46NFPKShy4D0wbA
	 J9CltNhTmHuGSkW46M/VU8g0GXCW+sLy/Hr5vFi5Zkak+yGpzNEmCn1xgEomT2wEwUZ23
	 gg/yDiFbQ1THmVSZVaK1itfQh8Kd23MatpG5XQTwrq6CuNvd/8z6rfNcKPfuNoKSY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308407;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Received:Subject:
	 Mime-Version:Content-Type:X-Mailer:To:Message-Id:Date:From:
	 Content-Transfer-Encoding:X-Original-From:X-Lms-Return-Path:
	 References:Cc;
	bh=l3uX7L08OMpbavdD7lvDfrKHQT6qXnYsY62QagGAlCM=;
	b=iMuHw4jsDbOBredZDNp88lmhGZ7UQ1sTD21CZ3BFk8sQL9QxZcWuFFDmfADO+AcqW3LP
	 NDHAdBu0FyVNOJkwbICUFA4rWqsffr1PDc8WFdGpeIexpuQxkauEuODuZsr9J4zYJvQcG
	 YaFyJUklH8rjYftt9KJuPOWV6uCb0VKME7DW+jhDat/JYs1sJ2d1pqH+Hle+VK13WF0jE
	 E+G1ruWBS7tnUhaPgISJUykbsDb70lG3S9Lj/+3uZqIl+i+hGtrKFmaaNKb/mtGpDoHeA
	 O6brTX/YktXL1UlsKjhlalAcc+ZC0MM0xzdQd9CrCLClU5tCCCeMSeOY+GhJN2io86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=FLzQNG0b;
	arc=none smtp.remote-ip=209.127.231.54
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F54606A31F
	for <linux-bcache@vger.kernel.org>; Tue, 15 Dec 2026 04:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=FLzQNG0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797308402; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=l3uX7L08OMpbavdD7lvDfrKHQT6qXnYsY62QagGAlCM=;
 b=FLzQNG0bjXxWW44LzML/PEG201KB7QEog19LuIZHylcEsYs08OE1hNe+Uq5KCW76Z8T4v7
 O2eti05qBtKIPNT0SSkmehQz75uhDlVgSTi8GnB7euFw1uyfm+KsuXZQ8zfkdZ8qJwRWPn
 3b4yH+G4TEcIgSmNMHtK3CVzTe4NTlHOqkMfB594rY/A4EU/s8d3M4/fk73Q1M7ld+T5B5
 lFV6sJrANx2MoYF6KRsnrt5Am6vYmOpAi9KFFdD1kgrPLgo+VyL6ed0XU6t1VGGl95k5/i
 wmoj72Rjgm8x/5Aw3fhvf4eylGZs2kenidliU5J+/GJZ99n4BdekfxnOLzGQDQ==
In-Reply-To: <20261214-bcache-fixes-v1-4-03ff58036674@gmail.com>
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 15 Dec 2026 04:20:00 +0000
Subject: Re: [PATCH 4/4] bcache: keep the congestion times in 64 bits
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Apple Mail (2.3901.200.71.1.16)
To: "Torstein Eide" <torsteine+linux@gmail.com>
Message-Id: <77F2B8D6-9A8A-447B-AE32-916F7FB9B0A1@fygo.io>
Date: Tue, 15 Dec 2026 12:19:47 +0800
From: "Coly Li" <colyli@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Original-From: Coly Li <colyli@fygo.io>
X-Lms-Return-Path: <lba+26b20bff1+475a51+vger.kernel.org+colyli@fygo.io>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com> <20261214-bcache-fixes-v1-4-03ff58036674@gmail.com>
Cc: "Kent Overstreet" <kent.overstreet@linux.dev>, 
	"Jens Axboe" <axboe@kernel.dk>, "Michael Lyle" <mlyle@lyle.org>, 
	<linux-bcache@vger.kernel.org>, <stable@vger.kernel.org>

Hi folks,

Patches received, let me finish the current testing batch, then take a look=
 on the new ones.

Thanks.

Coly Li

> 2026=E5=B9=B412=E6=9C=8815=E6=97=A5 01:49=EF=BC=8CTorstein Eide <torstein=
e+linux@gmail.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> local_clock_us() returns local_clock() >> 10 as an unsigned int. It
> wraps every 2^42 ns, about 73 minutes.
>=20
> congested_last_us and the bbio submit_time_us keep this 32-bit value.
> One wrap after a slow I/O, bch_get_congested() sees that I/O as
> recent and reports congestion:
>=20
>  t =3D 0          slow I/O, congested_last_us =3D 0
>  t =3D 73.3 min   idle, no slow I/O
>  t + 0.2 s      age =3D 0.2 s, not 73 min -> congested
>=20
> Keep the times as u64. Compute the age as s64 and clamp it to
> INT_MAX.
>=20
> A congested_last_us up to 1023 us after "now" (the clock is behind
> on this CPU) now gives an age of 0. Before, it wrapped to a large age.
>=20
> In bch_bbio_count_io_errors() the I/O time is s64. A negative time is
> never slow.
>=20
> struct bbio stays 152 bytes, because the u64 uses a 4-byte hole.
> struct cache_set grows by 8 bytes.
>=20
> Fixes: cafe56359144 ("bcache: A block layer cache")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
> drivers/md/bcache/bcache.h  | 4 ++--
> drivers/md/bcache/io.c      | 8 ++++----
> drivers/md/bcache/request.c | 3 ++-
> drivers/md/bcache/util.h    | 2 +-
> 4 files changed, 9 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/md/bcache/bcache.h b/drivers/md/bcache/bcache.h
> index ec9ff9715081..c5f6c12d8ec1 100644
> --- a/drivers/md/bcache/bcache.h
> +++ b/drivers/md/bcache/bcache.h
> @@ -702,7 +702,7 @@ struct cache_set {
> struct journal journal;
>=20
> #define CONGESTED_MAX 1024
> - unsigned int congested_last_us;
> + u64 congested_last_us;
> atomic_t congested;
>=20
> /* The rest of this all shows up in sysfs */
> @@ -743,7 +743,7 @@ struct cache_set {
> };
>=20
> struct bbio {
> - unsigned int submit_time_us;
> + u64 submit_time_us;
> union {
> struct bkey key;
> uint64_t _pad[3];
> diff --git a/drivers/md/bcache/io.c b/drivers/md/bcache/io.c
> index 01b61488759e..314d91defe32 100644
> --- a/drivers/md/bcache/io.c
> +++ b/drivers/md/bcache/io.c
> @@ -145,12 +145,12 @@ void bch_bbio_count_io_errors(struct cache_set *c, =
struct bio *bio,
> : c->congested_read_threshold_us;
>=20
> if (threshold) {
> - unsigned int t =3D local_clock_us();
> - int us =3D t - b->submit_time_us;
> + u64 t =3D local_clock_us();
> + s64 us =3D t - b->submit_time_us;
> int congested =3D atomic_read(&c->congested);
>=20
> - if (us > 0 && (unsigned int)us > threshold) {
> - int ms =3D us / 1024;
> + if (us > threshold) {
> + int ms =3D div_s64(us, 1024);
>=20
> c->congested_last_us =3D t;
>=20
> diff --git a/drivers/md/bcache/request.c b/drivers/md/bcache/request.c
> index 3fa3b13a410f..7150a5ba15f9 100644
> --- a/drivers/md/bcache/request.c
> +++ b/drivers/md/bcache/request.c
> @@ -329,7 +329,8 @@ unsigned int bch_get_congested(const struct cache_set=
 *c)
>    !c->congested_write_threshold_us)
> return 0;
>=20
> - i =3D (local_clock_us() - c->congested_last_us) / 1024;
> + i =3D min_t(s64, div_s64(local_clock_us() - c->congested_last_us, 1024)=
,
> +  INT_MAX);
> if (i < 0)
> return 0;
>=20
> diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
> index a0fcb7b91427..f7fbb1770db0 100644
> --- a/drivers/md/bcache/util.h
> +++ b/drivers/md/bcache/util.h
> @@ -358,7 +358,7 @@ struct time_stats {
>=20
> void bch_time_stats_update(struct time_stats *stats, uint64_t time);
>=20
> -static inline unsigned int local_clock_us(void)
> +static inline u64 local_clock_us(void)
> {
> return local_clock() >> 10;
> }
>=20
> --=20
> 2.53.0
>
