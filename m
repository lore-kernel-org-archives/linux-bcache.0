Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1794498793;
	b=hY9pb/yzoGMwi0nuXgwxaXkgwnpKnQWKnfzVTxCSp1a4LAa266Nc9WYJpP88py99a131
	 dBmddxbygW6FHtmGCajSlBWbk7ndei9wCBLMHf69zvwtUIG417r46+dcjfD8qZDPlpE6e
	 XAWmitgF0dvcBibJ1ofa6V8Pg8q2gpinOPncVTJrLPidHAS0qOSI0of27Bp1H4IkpxPOs
	 sHBe67cpLSMdszCDtJzJEY8n9MiB6lPBxL+sNYnahJaKdPPBqOjFSL5ENzlk+f/hIWJl1
	 55ze7Cv9OQlgA5AJYxQeY4399L6XSNQR7J91sx9C3pojV0Pj8GDEo4TEH5o066Whsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1794498793;
	h=DMARC-Filter:DKIM-Signature:To:From:Received:X-Original-From:
	 Content-Transfer-Encoding:In-Reply-To:Date:Content-Type:Cc:
	 Mime-Version:X-Lms-Return-Path:X-Mailer:References:Subject:
	 Message-Id;
	bh=K06gDojWKv8kBAvBJxxG/GcVlghtU9ORU6nDXVfY6I8=;
	b=xlme55IfTXLU4mzk3zT1N8IqePTZ2Rz9xP4mYOUiXLNah0dwPOBypMOBqQSoqpPJmjQP
	 917bkphGzXH19GoTunBj7GKp6IOA9xf+iaAQknYn26aKn1nhdFiLfpmXYbXAeCg8ZTFAx
	 9hpZGsQCvfsaK1VtmYm1pgqwgmaJUCVVP2n4Jg1UlPmMDK14+bNco9aAMNe0m2uDFgUPO
	 DqImKe9Nqj+xaYQS3y9HnU9g8DxnFArtZcksl+kq+rcVf/38ouD9IN+xvbDwZHEnPV8iC
	 P+9/krnFs6cq56mu9hlBBcJCYe+Y/erePYfqgBqTo+VUDWqYz6XhaxTicdZg/MLJllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=VTWXN3z9;
	arc=none smtp.remote-ip=209.127.231.20
Received: from va-2-20.ptr.blmpb.com (va-2-20.ptr.blmpb.com [209.127.231.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3E7606A323
	for <linux-bcache@vger.kernel.org>; Thu, 12 Nov 2026 15:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3E7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=VTWXN3z9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1794498786;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=K06gDojWKv8kBAvBJxxG/GcVlghtU9ORU6nDXVfY6I8=;
 b=VTWXN3z99V84dXz4X2YnvQJBl2bivIy6UCL3sKIFP5K8tzZUXHgMkR7doTzOW4h2a459jd
 i6yOXd4BvlvfYxVSJ2dol0taxI1v75LxX2UYwAZBJCoXdccRjztsytik+/d99tITogWrwu
 I+iMvwk7K83iIbKLpv0VjAJo0cr93zkOTjk+1mOAh3TdKduKp4KJiDwUAo6JdykdxAfND4
 Mk1wyidcorL8mWSr9vYr+xJM5HZ6jk/LHkpMv7V5XjjGyZbqjgH4CkVy4KLwVp7/EOMKRO
 foDP5p8YO3I0EoAZ7mDHwXYW7SbOWT8QqXirVewzOxD/8gzVoIougXjw9TxW5A==
To: "Chen Fan" <fan.chen@easystack.cn>
From: "Coly Li" <colyli@fygo.io>
Received: from smtpclient.apple ([120.245.65.72]) by smtp.larksuite.com with ESMTPS; Thu, 12 Nov 2026 15:53:05 +0000
X-Original-From: Coly Li <colyli@fygo.io>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261105131954.1195428-1-fan.chen@easystack.cn>
Date: Thu, 12 Nov 2026 23:52:52 +0800
Content-Type: text/plain; charset=UTF-8
Cc: <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26af5e0e2+dd5749+vger.kernel.org+colyli@fygo.io>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
References: <20261105131954.1195428-1-fan.chen@easystack.cn>
Subject: Re: [PATCH 1/1] bcache: fix use-after-free when waiting for dirty-init threads
Message-Id: <9E1C5618-2488-4291-9DDA-83143B4FD3BC@fygo.io>

Hi Chen Fan,

Thanks for the patch.=20

> 2026=E5=B9=B411=E6=9C=885=E6=97=A5 21:19=EF=BC=8CChen Fan <fan.chen@easys=
tack.cn> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> We use multiple threads to count dirty sectors in parallel (read-only).
> bch_sectors_dirty_init() waits for the last dirty-init thread to set
> state.started to 0.
>=20
> However, after the last thread sets state.started to 0 but before it call=
s
> wake_up(&state->wait), bch_sectors_dirty_init() may observe started =3D=
=3D 0,
> return from wait_event() directly, and free local variable state.
> The subsequent wake_up(&state->wait) then accesses freed memory, because
> bch_sectors_dirty_init() has already exited.
>=20
> Fix this by using a completion to wait for all dirty-init threads, so tha=
t
> no dirty-init thread can still access state after the wait completes.
>=20
> This issue was triggered in our environment with the following stack:
> ------------[ cut here ]------------
> [30433.391386] Internal error: Oops: 0000000096000047 [#1] SMP
> [30433.585804] CPU: 54 PID: 48242 Comm: bch_dirtcnt[1] Kdump: loaded Tain=
ted: G  6.6.0-98.0.0.90.aarch64 #1
> [30433.718972] Call trace:
> [30433.722722]  native_queued_spin_lock_slowpath+0x33c/0x420
> [30433.729401]  __wake_up_common_lock+0xbc/0x118
> [30433.735050]  __wake_up+0x20/0x38
> [30433.739575]  bch_dirty_init_thread+0x1c0/0x1f8 [bcache]
> [30433.746169]  kthread+0xf0/0x108
> [30433.750583]  ret_from_fork+0x10/0x20
> [30433.755425] Code: 91002020 8b040284 f862d8a5 aa0403e2 (f8256841)
>      ---[ end trace ]---
>=20
> Signed-off-by: Chen Fan <fan.chen@easystack.cn>


Recently I am overwhelmed by the CVE flood, let me respond you (and other p=
atches) next week.

Best regards,

Coly Li
