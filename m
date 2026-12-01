Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119294;
	b=nBr9GxLRfk68dCKHVbAxzca4pAjpbnWEMkuHqhA9vME3Wd2W9GJk3gnWaX2R5tDYitVZ
	 K6KgwvbsGeamGsvtrHCEnewVDtx3Xj5kIk3mfRCSpAFDFN7ymM4a8OczpjK7cDiGdh1YF
	 /EeZ6Jb7EwLiIEbhMr9rWh1n1JcCmZJiMSogAhzUib17Cv4OI7dyKD4RVab96/Cl4svc2
	 SYOSfQY/TSV4FFn0smitJ6bv5MXCV+R59JVYZvPnPi9QkmSwu4STBEfTX1ovvzRzW88Dm
	 WR15BwZFdZxQQdpx5o1hTWC9CW3UF39Y2IIQaz3q6FxXvKsI8qwIAOTGJj6dQXEcpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119294;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:X-Mailer:References:
	 Content-Transfer-Encoding:In-Reply-To:Subject:Mime-Version:
	 X-Lms-Return-Path:From:Content-Type:Received:To:Message-Id:
	 X-Original-From;
	bh=OGN49AimjI63mV5dJwFyD3HLpmXZIwD2hFy1x4DQwd0=;
	b=khG+m5eVB3AqAvjoqVjlBXjxrDDPDOLNaCCa+I/+xMuLqyG1HCK/uChqeD4Sb7wE7hy8
	 P3m7jNe430EDfss7igxYGSSAIXHr5Uhk9rJYKb533rr0eT5jPop4xvJ4dBI9+s5jBwymy
	 KItgN94irSjy9Gs1+XkI6diJAx3OtXCKCFVumsFwQkMjuE4SjDc00LUMTBzY3vGPZOyMm
	 LE3fAniEhR8ttYBhsYDO4ZaAS49Kgn0wRTJWNXVFe+85xG9jr6KMmb3YFFFWniIX4Kxja
	 2OJPKg3tLh8xRI+X/0WXV9ZBrr9G9aNz/ULZnDJK98cEBeNYBLWstH1lNGuJGTsMGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=id2wmA4Z;
	arc=none smtp.remote-ip=209.127.231.47
Received: from va-2-47.ptr.blmpb.com (va-2-47.ptr.blmpb.com [209.127.231.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4799E606A31A
	for <linux-bcache@vger.kernel.org>; Tue,  1 Dec 2026 10:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4799E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=id2wmA4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796119287;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=OGN49AimjI63mV5dJwFyD3HLpmXZIwD2hFy1x4DQwd0=;
 b=id2wmA4ZLaTk5sdCxqPhcmRgTMz3L2+ninB4f4SJxgaASCbrfu85DseSqUxTFOu8wNYQ8t
 zzmU860GxuHmU7EDpQNaToiMSJUloSymd2VxYW6PDZUNflmGfcHjS632wu4m2wzvYqhSky
 qyhgU7MqLzOzAlikM+NWjCkMH4RH99sQalR+hLgJwXJvbyZaTSfliJWKY9rpEveVKmcNv9
 0JsxgnU0N7QBzw+7ZrOlu0fYIY4siBXy7j2XYxoR9u4VJh+fIxrVZPfVxCwIUgU1Imf1ky
 tRriN2WLcBNc7LiEuGD/eVdf5lSYtjPTvlj23aLKiE6hITlXDKiKFhYZkvmV0A==
Cc: <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Date: Tue, 1 Dec 2026 18:00:28 +0800
X-Mailer: Apple Mail (2.3901.200.71.1.16)
References: <20261105131954.1195428-1-fan.chen@easystack.cn> <A7BF631D-A5E8-47D0-B265-73C220200424@fygo.io> <3126316d-0f5b-406f-acc1-3f28f2fbf49d@easystack.cn>
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <3126316d-0f5b-406f-acc1-3f28f2fbf49d@easystack.cn>
Subject: Re: [PATCH 1/1] bcache: fix use-after-free when waiting for dirty-init threads
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0e9aca+1640ef+vger.kernel.org+colyli@fygo.io>
From: "Coly Li" <colyli@fygo.io>
Content-Type: text/plain; charset=UTF-8
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 01 Dec 2026 10:00:41 +0000
To: "chenfan" <fan.chen@easystack.cn>
Message-Id: <A8A08E76-D26C-4916-8BF4-373F07F3754F@fygo.io>
X-Original-From: Coly Li <colyli@fygo.io>

> 2026=E5=B9=B412=E6=9C=881=E6=97=A5 17:22=EF=BC=8Cchenfan <fan.chen@easyst=
ack.cn> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Hi Coly,
>=20
> please see inline.
>=20
> =E5=9C=A8 2026/11/26 19:35, Coly Li =E5=86=99=E9=81=93:
>> Hi Chen Fan,
>>=20
>> Nice catch!
>>=20
>>> 2026=E5=B9=B411=E6=9C=885=E6=97=A5 21:19=EF=BC=8CChen Fan <fan.chen@eas=
ystack.cn> =E5=86=99=E9=81=93=EF=BC=9A
>>>=20
>>> We use multiple threads to count dirty sectors in parallel (read-only).
>>> bch_sectors_dirty_init() waits for the last dirty-init thread to set
>>> state.started to 0.
>>>=20
>>> However, after the last thread sets state.started to 0 but before it ca=
lls
>>> wake_up(&state->wait), bch_sectors_dirty_init() may observe started =3D=
=3D 0,
>>> return from wait_event() directly, and free local variable state.
>>> The subsequent wake_up(&state->wait) then accesses freed memory, becaus=
e
>>> bch_sectors_dirty_init() has already exited.
>>>=20
>>> Fix this by using a completion to wait for all dirty-init threads, so t=
hat
>>> no dirty-init thread can still access state after the wait completes.
>>>=20
>>> This issue was triggered in our environment with the following stack:
>>> ------------[ cut here ]------------
>>> [30433.391386] Internal error: Oops: 0000000096000047 [#1] SMP
>>> [30433.585804] CPU: 54 PID: 48242 Comm: bch_dirtcnt[1] Kdump: loaded Ta=
inted: G  6.6.0-98.0.0.90.aarch64 #1
>>> [30433.718972] Call trace:
>>> [30433.722722]  native_queued_spin_lock_slowpath+0x33c/0x420
>>> [30433.729401]  __wake_up_common_lock+0xbc/0x118
>>> [30433.735050]  __wake_up+0x20/0x38
>>> [30433.739575]  bch_dirty_init_thread+0x1c0/0x1f8 [bcache]
>>> [30433.746169]  kthread+0xf0/0x108
>>> [30433.750583]  ret_from_fork+0x10/0x20
>>> [30433.755425] Code: 91002020 8b040284 f862d8a5 aa0403e2 (f8256841)
>>>      ---[ end trace ]---
>>>=20
>>> Signed-off-by: Chen Fan <fan.chen@easystack.cn>
>>> ---
>>> drivers/md/bcache/writeback.c | 31 ++++++++++++-------------------
>>> drivers/md/bcache/writeback.h |  4 +---
>>> 2 files changed, 13 insertions(+), 22 deletions(-)
>>>=20
>>> diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writebac=
k.c
>>> index 4b237074f453..e74457a8c952 100644
>>> --- a/drivers/md/bcache/writeback.c
>>> +++ b/drivers/md/bcache/writeback.c
>> [snipped]
>>=20
>>> diff --git a/drivers/md/bcache/writeback.h b/drivers/md/bcache/writebac=
k.h
>>> index 31df716951f6..e6c74be20fc6 100644
>>> --- a/drivers/md/bcache/writeback.h
>>> +++ b/drivers/md/bcache/writeback.h
>>> @@ -31,7 +31,6 @@
>>> struct bch_dirty_init_state;
>>> struct dirty_init_thrd_info {
>>> struct bch_dirty_init_state *state;
>>> - struct task_struct *thread;
>>> };
>>>=20
>> After this change, struct dirty_init_thrd_info has only one member state=
,
>> I feel you can totally remove struct dirty_init_thrd_info, and move stat=
e
>> directly into struct bch_dirty_init_stat.
>>=20
>>=20
>>> struct bch_dirty_init_state {
>>> @@ -40,9 +39,8 @@ struct bch_dirty_init_state {
>>> int total_threads;
>>> int key_idx;
>>> spinlock_t idx_lock;
>>> - atomic_t started;
>>> atomic_t enough;
>>> - wait_queue_head_t wait;
>>> + struct completion done;
>>> struct dirty_init_thrd_info infos[BCH_DIRTY_INIT_THRD_MAX];
>> You may think of changing the above line into
>> struct bch_dirty_init_state state[BCH_DIRTY_INIT_THRD_MAX];
>=20
> I notice that in bch_dirty_init_thread, where the wrapper only care `stat=
e`, so I think we can remove it too.

Can you describe the idea with more explicit details?

Thanks.

Coly Li
