Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452602;
	b=12WtOvC9OJDnYkCwHZIXJ/mFry7AdPGPB59bcOYhIMFGchh3lrYZjpqVuLmSDJ93f3Ox
	 Ds7QoHdwg6n7z6HpQXaviy3o9Uw/jZS9VNAbkzThr5cV4UACaCevm+va4x30WWByz32aP
	 ojgtgPhEEk8VC/rP4520Udrg/lYxAFLCseM1Tni+0IA0EJCI6zS3aCwRgH/yk0QdRus7F
	 UBqRwqOgkr0B0kA5mX+WxmQDaWFTh9Z8zhhoM7OTe2nOu8K0XyStc8kpnp8oTcwuimT92
	 5Z0pjYgIDIsCwY0sTVm4meSNrnyimbSHc5/nhbKnmV6MDeHGcI/Sttdpdjbj0jmCWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
	b=awhnZTORLEA0qNAM0Aop+bmW5QTuibtS7RSfk/kQaI0LRVlccAIwyZ7lVi+BhSUxtYAi
	 rKhZcmKlK8u2Ou9rpYX0PtrA4OKfFaxxjoHYpB3gUGo8ydRSmm4zEKE6NNgT8cWlgb18j
	 OfCilsu6Uz+ywYCxH8N5VCZE9SboidNouW0XyixKtYFj2h30VEv3GOxv1mOJxYisQEy7i
	 VMqsZP5lUa/JKNJILSqdGjTUZTU3YWT7OwkPiMS4we5iUSxOpfGhO7lhn+FclKAPMachv
	 QWybIPDua/X17oZMFGHXamhn6feNyOEAUaEee16vkxbg/dvUD+ewS9pftJ2ybLmTFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="A/fIApG2";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BEE606A336
	for <linux-bcache@vger.kernel.org>; Wed, 16 Dec 2026 20:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BEE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=A/fIApG2
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-50a68a295c2so559778fac.1
        for <linux-bcache@vger.kernel.org>; Wed, 16 Dec 2026 12:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797452600; x=1798057400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
        b=A/fIApG2W7inDt0PCDlMR9kq0WTF3uoeeBQPhpRKpHoNenXsWdOztEi6vlVNxRR9lI
         fcHaD+TBTkkPrapwf3C7fghoLA8W1vdm7WAbiro0bkioIk/tL3zyEx19zbcq5lM005O9
         NKHJHoLhgGpLxL4hjTpYTeq5KpnFS/3GvkD16ocoiDfSjEvpti4izwzC8a7RKXrBaVqW
         CpsyQmggYXmVMnCh7nMbqQZMlsJx+QJ3AkoEbI+wx6wz7physyGx3AeFliBAFknK7NGQ
         JvuWpqm3xWD7DdT9IrttvHcJU8lZyK1rtlypeCbf3NOXwXWQ3YIYh7ghzVKN8MVcOsyA
         M9gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452600; x=1798057400;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7WPO3LqwYTX60A5NRkQFf2AfsneyU6HDlKIyIGq1qU=;
        b=O/tpwkk4FGEKgAmN+eVKKGn2z5Zhypyg9Zb0b2oTedHETBIgrLjYwfKFFtpe8IPwak
         CIBe+Wddog8lVTLymCErq5nspE8arS7GXi5AYb5Nz0NqUWyYKb3zo3BTxMZRyAp6TVL+
         I4ty/7RMmuhwxUc8ZwOQVqKnIED97flsYTaEAlcaKWb5SbYjIQBO6C1JFOkkKD614Nda
         xgNRjwvhEIJx78WcMAiyaNjDiNyDUnqz9KoZCA/g9wW8LDNg9KezesbZ/P52RokWngSq
         XdyGSGTHywl74oQgShCCvhRFhwFdFh+gFA/v/pgmk6SK2MCddDLxlpeCLyN+tYoKigWf
         eIXA==
X-Gm-Message-State: AB4q+uHTrJixdlcFC68LzQX0XljyMdlGWIKVEDBnu325q+Jao/W8njUT
	jczoNX2zyIOjkkeEND0sb15u0wIPWP4qG8+1IHUI0b6SncLIQ2MNFT3+7wPI2lF8W+L07pqePBX
	M3lGy7cI=
X-Gm-Gg: AZFdTZcoTQZz65M0uo4XxuKUKnNBBi2LSsRwDdQM/UKRe8xDz63uRI3i5NTij7m5ueD
	/82hhakfaPnx2DBQSeELVJ/6l9BZu0nf9hkUaoa8v0LEKtjFtzQoDpNnCrOHw45wccJCWIvHkmh
	JicBIdQMJ+UYmDoNi7X3ScaaR0kyapoehiEtcGWIvp7nN4RaeDgd42LP/e8YHwP+p/ThpXEGA8x
	XY1BIgCClvYaOb2izwbA4lV2CUQPSufEFEUqS6d676SwcuiMhjLjIdogjHGa27z9x4hSQddIhHa
	CJx1N/5wp2RK8ygZG9wPSQ3vBCVPFKpLyqH1hLsdhOo0CrXT6Ks9FBZtxb6g2UFbrpHR8NasiBC
	r6TWZt3CCwPc7cCj+t0gOJwG7h3T7qIX8j670HnKesPsw0uduIbKvrAfHQk783gqg6Yzbh6TbRT
	e2cVw6qQPxx8H6rkPVmOM6aH0hzUD8FRr/i4Cy7NtHnieQwxxZ3papV5HXWjhXkBKAmiINWr8BT
	4I/n260ip7QgCUAhTqCeoudR4SWtgCKZA5Tl7cLi9DWuCpUnLQdXPRW3ur3pIcj4WUTO1ZILg0e
	LSXlKChUHWRayhT69ShJlIViLhSUHeQ/Sqj63pxLphuBKHlAjL2+H4qie+djtbOpw8mQGt6/0Bh
	c/vI+K9Q5adOfANF0u3QW2caiLtYGWCH0IsCz4PV/othXy/RaG7BkwgrILInPQyTqImFo
X-Received: by 2002:a05:6870:d108:b0:459:2c03:6302 with SMTP id 586e51a60fabf-509265595c0mr3252768fac.11.1797452600099;
        Wed, 16 Dec 2026 12:23:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb3186d6sm6087959fac.9.2026.12.16.12.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:23:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: colyli@fygo.io
Cc: linux-bcache@vger.kernel.org, linux-block@vger.kernel.org
In-Reply-To: <20261216052337.72729-1-colyli@fygo.io>
References: <20261216052337.72729-1-colyli@fygo.io>
Subject: Re: [PATCH 0/9] bcache fixes for Linux v7.5 (1st wave)
Message-Id: <179745259926.374878.4366238991673110602.b4-ty@b4>
Date: Wed, 16 Dec 2026 13:23:19 -0700
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 13:23:28 +0800, colyli@fygo.io wrote:
> This is the first wave of bcache fixes for Linux v7.5. This patch set
> comes late because some of these fixes are posted quite close to the
> v7.5 merge window.
> 
> It seems people start to use LLM to analyze bcache code, there are much
> more patches posted out recently. After I review and test the new ones,
> I will submit to you the next wave of bcache fixes.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/9] bcache: fix out-of-bounds write in bch_data_verify()
      commit: 5d97c1299af9a4fa74cb12644aca7c7d26a457d0
[2/9] bcache: fix use-after-free when waiting for dirty-init threads
      commit: d860c412be77565e0d64d09716df35c7d254a1ad
[3/9] bcache: fix use-after-free when waiting for btree check threads
      commit: 9cbc48180492cd3e85ad86d1d9aef7b133dc874f
[4/9] bcache: move dirty-init state private to writeback.c
      commit: 9baf468103f8c8d22b086aa01177aa92fa323506
[5/9] bcache: skip cannibalize spinlock on recursive acquire
      commit: 92237f5a7012e1aa57519fa046612878cb8ac778
[6/9] bcache: hold invalidate_lock while reading the superblock folio
      commit: c65423e09a6a1ce9b075d005a5771277b5dd2177
[7/9] bcache: fix kernel-doc warning on CLOSURE_CALLBACK
      commit: 546f451621f373411c0d9c0a716836508a0cfdd4
[8/9] bcache: reserve a bucket generation for btree node freeing
      commit: c56680e43526ff1b35614550dc9f574bfd36c66f
[9/9] md: bcache: fix typo "idel" in comment
      commit: 8abf26b41484b40d02faae52b4b38d97e2632bf3

Best regards,
-- 
Jens Axboe



