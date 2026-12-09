Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791254;
	b=r73o4gQcs9x/k/ZdKOWbI0uoRJx+vTzQ59syZbzvxjOL3x5AuTfmu/IR5i+BvJ2Dp2sT
	 cIs2bR8mW8/5ia7UJm9XU8M+4TVd1SFgnbIGcedSyeGiYkRdSk2QAIUb8cCJ04fa0MEys
	 7XEKALyLcqG636AqLiqzDKbi6dkdopViTjRYxN6hJ/iGcz8jUmsFDGEMMyipJZynFjhcr
	 Qxib/Bs1qmskk1QDi0WQ4Y87VmQHZYpJZPh9v2B2+8wM63WFVjs86atHALtLCdGWWvFA3
	 RR+eMqV/wS9eflZ2/mfbA5eMhchK/emy+WtYzDHWJSpUSsci0TJD7kIx/n8g04/iZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791254;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:In-Reply-To:Received:
	 Cc:References:X-Original-From:Content-Type:Subject:X-Mailer:To:From:
	 Date:Message-Id:Mime-Version:Content-Transfer-Encoding;
	bh=o546NydJ8l2YiHyZiNX3DgHt25xT4mnogGa1a2AghAE=;
	b=KdKFiBjv1R/5iej1Io0A9/j1QwX1WHBsv7wc/fUH3Z+nX8ULXKCVuBUC/JWx7F1BFpS/
	 vm2CxGj48yMX3oE55By+As1iqJPjCDIdidT5lLCmOu0WsI0JIjhPFCRm4DJFvziqw1scI
	 odd3bzqXnkwQU1i1HycnBE0SRYQZ2wDtDwPO4MMHKoC8hvihEoHAZD2aa7peIdA/VOTFa
	 4xQqgN+v9FVja5BKo1BtexDb2pL5xqqymmqDV1kb2xlgihOlNW/q8qTGJdidBJyqLa+EG
	 g3yovGi2XU/ENjvhgxs86rv8oIb017zNADiTWuXWY+ztCg1s5LtqYiUn839TI0PLsKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=Oe066fBH;
	arc=none smtp.remote-ip=209.127.231.42
Received: from va-2-42.ptr.blmpb.com (va-2-42.ptr.blmpb.com [209.127.231.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FCB606A31D
	for <linux-bcache@vger.kernel.org>; Wed,  9 Dec 2026 04:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=Oe066fBH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796791248; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=o546NydJ8l2YiHyZiNX3DgHt25xT4mnogGa1a2AghAE=;
 b=Oe066fBHuUE9mkMwymKe8eC3ZhMmVAQXHq3SnPPjAq1zrlyHoAVxq7Nb6yxj0CtuXcJOaC
 yEIy4jukayQfYKionFODLLJMaB1D8TWS53r9n2tSltFPSAwlmoNBzOFM/bamMKw433rsWF
 YPbO5agIR5vYKqyuNesXoNKfX3sqGwRNW2XKrk0RiVAXsVB9cjwYiapAIgY7pfC9+59md+
 RZxHStp6AZ1bx07CZ6qqA0b849MpKKakwMxjz1MPWlku2EelUD01RaRCewYUDj3J9eIs/x
 sNDg4sj++Ug5c7W3PVDIP+WkQOSSXi44c/tWsV3iOuCoP0KqL/O+VQUOV6IU+Q==
X-Lms-Return-Path: <lba+26b18dbcf+c79f14+vger.kernel.org+colyli@fygo.io>
In-Reply-To: <179678651972.15559.10618166508242066347.b4-ty@b4>
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Wed, 09 Dec 2026 04:40:46 +0000
Cc: <kent.overstreet@linux.dev>, "Yao Sang" <sangyao@kylinos.cn>, 
	<linux-bcache@vger.kernel.org>, <djbw@kernel.org>, 
	<himanshu.madhani@oracle.com>
References: <20261208130348.2373340-1-sangyao@kylinos.cn> <179678651972.15559.10618166508242066347.b4-ty@b4>
X-Original-From: Coly Li <colyli@fygo.io>
Content-Type: text/plain; charset=UTF-8
Subject: Re: [PATCH v2] bcache: avoid freeing resources after device initialization fails
X-Mailer: Apple Mail (2.3901.200.71.1.16)
To: "Jens Axboe" <axboe@kernel.dk>
From: "Coly Li" <colyli@fygo.io>
Date: Wed, 9 Dec 2026 12:40:34 +0800
Message-Id: <D293A88D-1326-48D6-BC86-3E13FA114BCA@fygo.io>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi Jens,

Thanks for taking this fix.



> 2026=E5=B9=B412=E6=9C=889=E6=97=A5 11:21=EF=BC=8CJens Axboe <axboe@kernel=
.dk> =E5=86=99=E9=81=93=EF=BC=9A
>=20
>=20
> On Tue, 08 Dec 2026 21:03:48 +0800, Yao Sang wrote:
>> register_bdev() queues the normal release path even when
>> bcache_device_init() fails, so bcache_device_free() can dereference an
>> ERR_PTR left in d->disk or double-free stripe arrays the init error
>> path already freed. Use IS_ERR_OR_NULL() in bcache_device_free() to
>> skip resources already released by the init error path.
>>=20
>>=20
>> [...]
>=20
> Applied, thanks!

[snipped]

There are some more fixes posting lately, and still under my basic testing.=
 I will submit to you a bit late.
No feature, all are fixes and code cleanup.

Best regards,

Coly Li
