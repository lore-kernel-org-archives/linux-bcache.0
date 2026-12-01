Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141779;
	b=PPzY9t93SjMWHAUbtcXwwEuiDJyHph2pMyufLdLe3y6FYdZmW3JgAefuaw3WLgNoS2zg
	 0T2U3/AtFZC+uo69VEzhEHVeT2N2pKaRgfxKxdy7kbMtZz93ahioDh9/s9vmuafLAtO/q
	 8LKWx4Rl6R9MPJglnN7wOtDhDXBQkzDkEYAfB0u7Sg7p96d0mpaXX3dt9X3jzy4ohmthj
	 XsLEcHQOs1Jvv31RPvYLzhFcQLZQccfDUeoXsP+Fg8NwcqG86XFRe89G83QKGIE/K5+dH
	 hf7lEYcbfDG7+2SWPZnc8JBgSRfoVVaWUHI/eKo0zjp7qZF2PLfE89zZ8WqGlXlCpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141779;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:To:Cc:From:Date:Mime-Version:
	 X-Lms-Return-Path:X-Original-From:References:In-Reply-To:Subject:
	 Message-Id:Content-Type:Content-Transfer-Encoding:Received;
	bh=+HpboHqytKUTSt3pYWxhI3FprhVGt1DQazUjPZIiVco=;
	b=KLhm/1CBWP6ujrCE8Av5i+DiejgpXrox0leoUZa/a9yeLfSNbWtODEvMfJFOAWfyPw5z
	 FlTx7ECzjJy+rGiymPOwJENL9qsIk7LlD3dnwDKq64s1XsiC3ix26xnjA/Evaz8zEcJ/4
	 PbgK8/p7gujAnPtgVsJzchx/eOujywLtNy4hNFzdBLQNTIyTjGGA/4FtupewbPmYNbNXD
	 totwgThI+NmK37FvceNNjbqNNpZxRlOGmO5uUVIoRKuwSo4gtluhGuGr73myp+xcIv+Tl
	 edoMyuvyM6uNElWeWaDNvMheO8FnCfCUSp4IIu2lClaFPI2SriyxYjFbd8+gx/0dbww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=lKudF77j;
	arc=none smtp.remote-ip=209.127.231.47
Received: from va-2-47.ptr.blmpb.com (va-2-47.ptr.blmpb.com [209.127.231.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4702606A322
	for <linux-bcache@vger.kernel.org>; Tue,  1 Dec 2026 16:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4702606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=lKudF77j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796141773;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=+HpboHqytKUTSt3pYWxhI3FprhVGt1DQazUjPZIiVco=;
 b=lKudF77jFOhxgqPbSb+4qqd+TjFPtt/dXP8M9M+Zk4Py2QU+Qxb0CosP5fZNOoHroDd9tC
 JsmHvytW1J+cRRq6gHviQrmrH1J/sxztaBOmjGpRHji4vOt0/Cw4uYhpwTNcq/nZWEoYGl
 E3KaW9gH2J24wyxBfh1HrwdiVCbeA9x+nEl3VaVhLJOC+39/s6nLtTuJUcDmqkcnDX/cSE
 D3qCiu2kC6NeLfNC2yUq5o6Bnq2HyL/JSt8tbUfA/dzlA/VHHFVVSTCwkRcAgTvE/HHhrT
 uDAy2vUuHIjaBfdTPAI1Ia36tSvJwOM+x2bUftESmOugJ4w0r52MSfGmFpdgRw==
X-Mailer: Apple Mail (2.3901.200.71.1.16)
To: "David Laight" <david.laight.linux@gmail.com>
Cc: "Wentao Liang" <vulab@iscas.ac.cn>, 
	"Kent Overstreet" <kent.overstreet@linux.dev>, 
	<linux-bcache@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
From: "Coly Li" <colyli@fygo.io>
Date: Wed, 2 Dec 2026 00:15:59 +0800
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0ef2cd+7d0381+vger.kernel.org+colyli@fygo.io>
X-Original-From: Coly Li <colyli@fygo.io>
References: <20261103094627.1289665-1-vulab@iscas.ac.cn> <aw1tfczkIurBvyEr@studio.local> <20261130182515.5a196fe3@pumpkin> <aw5FNwRfcGa0PI1u@studio.local> <20261201082602.1fcb676d@pumpkin>
In-Reply-To: <20261201082602.1fcb676d@pumpkin>
Subject: Re: [PATCH 4/4] bcache: Release the cache kobject when cache_alloc() fails
Message-Id: <BF79A557-2A9A-4E17-B931-351F90B0A5BB@fygo.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 01 Dec 2026 16:16:12 +0000

> 2026=E5=B9=B412=E6=9C=881=E6=97=A5 16:26=EF=BC=8CDavid Laight <david.laig=
ht.linux@gmail.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> On Tue, 1 Dec 2026 12:23:48 +0800
> "Coly Li" <colyli@fygo.io> wrote:
>=20
>> On Mon, Nov 30, 2026 at 06:25:15PM +0800, David Laight wrote:
>>> On Mon, 30 Nov 2026 23:08:20 +0800
>>> "Coly Li" <colyli@fygo.io> wrote:
>>>=20
>>>>> kfree(ca->prio_buckets);
>>>>> vfree(ca->buckets);   =20
>>>>=20
>>>> For the above 2 lines, also kfree() and vfree() checks NULL inside,
>>>> normally I would suggest to check the following checks,
>>>> if (ca->prio_buckets)
>>>> kfree(ca->prio_buckets);
>>>> if (ca->buckets)
>>>> vfree(ca->buckets);
>>>> Then the extra function jumps to kfree() and vfree() can be avoided. =
=20
>>>=20
>>> I'd only do that if the common path has NULL pointers. =20
>>=20
>> This is not a common path, it is on failure handling or cache stop
>> code path. So it should be executed once for days or months, even for
>> frequent failures, it is once for several seconds. The code path is
>> definitely cold, and branch prediction contributes little here.
>>=20
>>> Otherwise you are optimising for something that doesn't happen and
>>> stand a moderate chance of a mispredicted branch (and likely() may not
>>> help) - that might actually cost 40 clocks. =20
>>=20
>> Yes, I see the cost of mispredict. But I doubt it may happen here.
>> This is a very cold code path, for this specific condition, considering
>> kfree() and vfree() will be prefetched while the if-check, so extra cost
>> of the extra if-check can be almostly ignorable (0~3 cpu cycles).
>>=20
>>> With luck (and a following wind) the test inside kfree() will be
>>> predicted for 'not NULL' - so you only get the penalty in a (usually)
>>> error path that passes NULL (you might get a mispredict on the next
>>> non-NULL call, but that is really part of the penalty for the NULL). =
=20
>>=20
>> In such cold code path, if ca->prio_buckets is NULL, the cost of branch
>> mispredict is just short jmp and prefetch kfree().
>> if (ca->prio_buckets)
>> kfree(ca->prio_buckets);
>> Without the above if-check, directly call kfree() for a NULL pointer
>> ca->prio_buckets, will do a long jump into kfree() then a long jump back
>> with a false if-check for the NULL pointer inside kfree(). This is more
>> expensive IMHO. I guess x2 or x3 more.
>>=20
>> In common cases, your opinion works well. But this is very cold code pat=
h,
>> the pipeline of speculated execution is quite short for branch predictio=
n.
>> False condition in if-check doesn't have so much penalty as hot code pat=
h
>> does.
>=20
> Right, so code size wins and you don't have the extra conditional.

Yeah, I agree this point.
So I don=E2=80=99t strongly suggest to check the pointer before calling kfr=
ee()/vfree().

Thanks of the suggestion.

Coly Li
