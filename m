Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116983;
	b=P8wjTG1DmIuwlXX97CimuWp4AXe0a0m/MQB58gcoAHwZLRqUmr9Bunk6ERbnpQKZv5LY
	 X3JosAlke1q9ZzmYY3Ljc/sj6wFschy7u7pSTn44C0lc+ixvut0hRfQfJqzAz4MJM7OsT
	 WXYg79aOzL+oQKKLxC5uewmlHd/IcyYYpiyEtrQmTZoG1AeU1ABXp88lf7+Go1NWBdKKM
	 58NSEamfw+92s7SagoS9ZyBLd0ZNk9ZdfKusyi0CPqLurTRyilHaYbjs03AwkveEZXWie
	 cbnyh3bor4QM2bzz/3QpL4n7+rfBr0F7kVuKvYBxyHRrpRJbLkZMFratBRQ3gzjh+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116983;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=gQPdjZPvteu+dTW/WYaXOUlv8ifKxgPucS1gk8tBFso=;
	b=aNieH6Z4pzgcr1M8YaEY2pr5fWPx6b/FU0QLsVPPUpFTrP5mOi95xMXYASY3lWGTuxAc
	 7SEphok/FlRpE1YVQBj5iGg+7F/6zO7mjB+eu3DrNeJrzOujz3DCHG2QhuIXY2Ym/Ullk
	 /4jLnLVQ0sHfhF1xLr/EbxYyiyhfMqF7JG7yocX3hHdTXKuRBaM5WraEw1gPyutwUEVmz
	 y6SmBSjIAHrijBmPLA4BQrCyRcBMA8Qs1BRU+BXgbjmWJ/YvEylIGagA0/aghkSP3qspt
	 xkPwy/LUifdIzrPhdhtJE23Hw7TENOgQ/15Rt7s2cUbN+ApsGmV9wxpy91pZ/II/ySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=easystack.cn;
	spf=pass smtp.mailfrom=easystack.cn;
	dkim=pass header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=XgeWw2C3;
	arc=none smtp.remote-ip=154.81.10.43
Received: from mail-m1043.netease.com (mail-m1043.netease.com [154.81.10.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD22606A31A;
	Tue,  1 Dec 2026 09:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=easystack.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=easystack.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=easystack.cn header.i=@easystack.cn header.a=rsa-sha256 header.s=default header.b=XgeWw2C3
Received: from [192.168.1.100] (unknown [218.94.118.90])
	by smtp.qiye.163.com (Hmail) with ESMTP id 26542c14e;
	Tue, 1 Dec 2026 17:22:51 +0800 (GMT+08:00)
Message-ID: <3126316d-0f5b-406f-acc1-3f28f2fbf49d@easystack.cn>
Date: Tue, 1 Dec 2026 17:22:51 +0800
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] bcache: fix use-after-free when waiting for
 dirty-init threads
To: Coly Li <colyli@fygo.io>
Cc: kent.overstreet@linux.dev, linux-bcache@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261105131954.1195428-1-fan.chen@easystack.cn>
 <A7BF631D-A5E8-47D0-B265-73C220200424@fygo.io>
From: chenfan <fan.chen@easystack.cn>
In-Reply-To: <A7BF631D-A5E8-47D0-B265-73C220200424@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa230e9fff20229kunm35485fbf261128
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFJQjdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQxkZVk8dQx1LT0JCQ00ZTlYVFA
	kWGhdVGRETFhoSFyQUDg9ZV1kYEgtZQVlJSkNVQk9VSkpDVUJLWVdZFhoPEhUdFFlBWU9LSFVKS0
	lPT09IVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=XgeWw2C3PbRMjnuR+W3S9MPK48jZFRuKnLsJJ1TqteDXQLOUuUQIXhNi9NOt1Di59ijtTo5t/g+Oa8aQp4WWJ3z5hMnXYM4uu98Tx5idbtjTynESvaifUT7qRm0Dxp96oUD4ihwZZKq9nxV/XdVxnJ9N2f6p8e1DXwqZ0iUx8co=; s=default; c=relaxed/relaxed; d=easystack.cn; v=1;
	bh=gQPdjZPvteu+dTW/WYaXOUlv8ifKxgPucS1gk8tBFso=;
	h=date:mime-version:subject:message-id:from;

Hi Coly,

please see inline.

在 2026/11/26 19:35, Coly Li 写道:
> Hi Chen Fan,
>
> Nice catch!
>
>> 2026年11月5日 21:19，Chen Fan <fan.chen@easystack.cn> 写道：
>>
>> We use multiple threads to count dirty sectors in parallel (read-only).
>> bch_sectors_dirty_init() waits for the last dirty-init thread to set
>> state.started to 0.
>>
>> However, after the last thread sets state.started to 0 but before it calls
>> wake_up(&state->wait), bch_sectors_dirty_init() may observe started == 0,
>> return from wait_event() directly, and free local variable state.
>> The subsequent wake_up(&state->wait) then accesses freed memory, because
>> bch_sectors_dirty_init() has already exited.
>>
>> Fix this by using a completion to wait for all dirty-init threads, so that
>> no dirty-init thread can still access state after the wait completes.
>>
>> This issue was triggered in our environment with the following stack:
>> ------------[ cut here ]------------
>> [30433.391386] Internal error: Oops: 0000000096000047 [#1] SMP
>> [30433.585804] CPU: 54 PID: 48242 Comm: bch_dirtcnt[1] Kdump: loaded Tainted: G  6.6.0-98.0.0.90.aarch64 #1
>> [30433.718972] Call trace:
>> [30433.722722]  native_queued_spin_lock_slowpath+0x33c/0x420
>> [30433.729401]  __wake_up_common_lock+0xbc/0x118
>> [30433.735050]  __wake_up+0x20/0x38
>> [30433.739575]  bch_dirty_init_thread+0x1c0/0x1f8 [bcache]
>> [30433.746169]  kthread+0xf0/0x108
>> [30433.750583]  ret_from_fork+0x10/0x20
>> [30433.755425] Code: 91002020 8b040284 f862d8a5 aa0403e2 (f8256841)
>>       ---[ end trace ]---
>>
>> Signed-off-by: Chen Fan <fan.chen@easystack.cn>
>> ---
>> drivers/md/bcache/writeback.c | 31 ++++++++++++-------------------
>> drivers/md/bcache/writeback.h |  4 +---
>> 2 files changed, 13 insertions(+), 22 deletions(-)
>>
>> diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
>> index 4b237074f453..e74457a8c952 100644
>> --- a/drivers/md/bcache/writeback.c
>> +++ b/drivers/md/bcache/writeback.c
> [snipped]
>
>> diff --git a/drivers/md/bcache/writeback.h b/drivers/md/bcache/writeback.h
>> index 31df716951f6..e6c74be20fc6 100644
>> --- a/drivers/md/bcache/writeback.h
>> +++ b/drivers/md/bcache/writeback.h
>> @@ -31,7 +31,6 @@
>> struct bch_dirty_init_state;
>> struct dirty_init_thrd_info {
>> struct bch_dirty_init_state *state;
>> - struct task_struct *thread;
>> };
>>
> After this change, struct dirty_init_thrd_info has only one member state,
> I feel you can totally remove struct dirty_init_thrd_info, and move state
> directly into struct bch_dirty_init_stat.
>
>
>> struct bch_dirty_init_state {
>> @@ -40,9 +39,8 @@ struct bch_dirty_init_state {
>> int total_threads;
>> int key_idx;
>> spinlock_t idx_lock;
>> - atomic_t started;
>> atomic_t enough;
>> - wait_queue_head_t wait;
>> + struct completion done;
>> struct dirty_init_thrd_info infos[BCH_DIRTY_INIT_THRD_MAX];
> You may think of changing the above line into
> struct bch_dirty_init_state state[BCH_DIRTY_INIT_THRD_MAX];

I notice that in bch_dirty_init_thread, where the wrapper only care 
`state`, so I think we can remove it too.

thanks


>
>
> Thanks.
>
> Coly Li
