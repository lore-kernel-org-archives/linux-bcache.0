Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063118;
	b=XCfppMuKZfgbqfTrJjWfzafLwXkY0wrF9UpYokOFX9HNwokRd+BANafYIWT++mQY4hzr
	 POr8S8CF3/O6ZMQTAbYzzHxKylyoNbxGaG3cQncjIh4BZM01bLWpFEWesBxoOTZOxmoDW
	 rTVZLH2GOHezxpIsEQZq/3lYgaLpcbYEWYusf4L60xgfuUAPwiW8fRw8LqOV64tr0GKFa
	 rC5qXhEcT3SD6TDxZrE1PhTz5z5zKSSGXITzwnpp2879aAgalh3RjoPq+5eqxXRCSII9d
	 y7NKjMcz0Oqz0xbFp4ZIvXotVU3Ae9Hhj+Xkg6kdurLMtOx2gBNcuLpOyhoyNEs3Jxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
	b=X8YBXNr4AOFScikbbBZRc6Y22v77fN17VeLrWzF880xoSpbXvmYZCXYlwk3EXL9kgLVe
	 oeODHkKwZ10Se4kKhHYNMl4q8+Cw8jHMkbC9/krVvpK6jgRqMsP2hliahSHK8Q1khWWvo
	 khbJjoirIn8G3nfv4KbvV+RgzJ8kRfK4RhrkpFq/sK7J4HxZhsx2fqVcRN5GnYGARHyWo
	 kHrYu6TlwaUSU7zqz9KqKW0QrbwzclEvpe99xkalQUCpJZ8AR9C/PhzWQlR2XgXqLjWak
	 CL+2XpJHuQbIf8P0SsaLtDp7Us/0CIS0j/ij7VzxuxrhgpXNktQkUcCfgXZlcEV4fLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA2A606A325
	for <linux-bcache@vger.kernel.org>; Mon, 30 Nov 2026 18:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA2A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1QDNz+f
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4831528f8f.2
        for <linux-bcache@vger.kernel.org>; Mon, 30 Nov 2026 10:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063117; x=1796667917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=U1QDNz+fSPQlfydAdJ7g6HkbFp0g6r1y3ljg3tHNeuJs2oSFlIlC86s9g1scFsenDS
         FEk3HzEaG0XXe8ec5gUP3AieeDiHtMv9IXsusmSluIbM9rD88W3YiN1VORmlKWPjxyz3
         GPbmbBTMdekCkSREqKYpd5fmcVS5wxm4S4sYT5BIvL9t0m3k2TxXatUjrWW8lnZSFRwe
         oJ/zXDQLvXTMl81Pe5Dr3ZjZaTQCcRxdOIc+Qjz90KRJkdOTMQ9y8TQy2HXDwpoIhRPE
         T+m7hlBX6JuT5hBOFQa0NzlmurhEdzbk4+yzyTG+OBbeT8/VD1DJXKeAH1LkX0ZWc0Ic
         C4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063117; x=1796667917;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8z56EScf8D31Rr0fs3/tMo33+E/0HK1PY/TY+m14sVg=;
        b=ei1S2KAyCnpR+kUWx283+rfMpH/2u32BIMrj2Y46f6fMzhc+W7HfK5NTzmCWnGcDcA
         sLpLLLuleMW55Ho8ZHHWuKRvuyQlnRE3A0GWNLJBlo1P52bdOLmopRHAf/j1zA2sBJIU
         OX9akUCPbXJPRgxywBKgl6RQUfnYGqxwI2x8vrZFauCs5kIXcc1K13kTtL3U6UmhTHkh
         Yy6GArssBgMcNG7W2SKMcpl5U2Dj0IMblt9YsEvHrQkrWRuMX/F1tiosmyiRNFH4VXH1
         web+Sa7inBcDU6mvvPalDESRuW2PnBwAVyDeU1JK7x3kr04497gwPNu9ARbo50OcNq2C
         J99Q==
X-Forwarded-Encrypted: i=1; AL+hErFHagDr9NJSEav+qJSioAAxURfU3ANRv9jZKYFRMAOPD3JsHWYcilakDs7C1rK1gtb8DhtEIBD0egph8WU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/64Xl8tG76F9No81DeDq8NF+UCiFAPA0lxn/CUysQ34OSMZ5Lg
	sqCyIlua1nvUMyB0Z+4qdFcRqIcR/QGuB8N2bhyKxd+jjF6dupFVkGwX
X-Gm-Gg: AZFdTZeMhK8ozK0QrwjR04wes4d9jhMDVmdPmqH1RC+YREb7voNww9n81GAQUtJd6JI
	DcGnyM2PMHc7WtsjoR0/Lymkb3JGeSTpvr9Dd4YEO8wHILxcsg1sMn/16dWTZlheB4rOzT6RBWH
	wjGNRCdFUhg87WcHFBMU3ivgovqgMeJfE31UWSmcGOJQ1hSh/VmWADW3A3fZ4mQNcXNYKE7GoWI
	e9CUKIWtK6uI2zKp0KaBB1hZx2zN/t6cA5JCUtLzYJAyDqhKZATbtvvp4MU+O9uHkvmGK00mL4J
	s//nt2gXn7wdtDxSIX4MlzPAU2ZcqXfSopnOKRvquXlk95NLd8ccvO+lsR+PELvN3LTZ4VF7GYw
	W844KMjMeM038B3Q4o/IxG5pom/JQfV6DpUQQZLOab9XtkSC5MuguyfHVUau5YxN0Gxl6QJALbp
	wwY3h+0W6CtQPXP6Qzo6xrfPcKA5ApcpSbSdBAJVAB74MJZKSNwoC97D0jiRFSwj+uFlpWZZ6uP
	OtNxVZGydTyo95Ur0bLeQHiH0oyrhdxmRU+JWXUrmQeQPClpPN36YhlwT0R9jlKv6JdQouqyYUR
	0psihSyay6qoFKJHkuhJsBi75ac8ddY5P+D2ZRlHy47W8SaacP1EVfjo3NTjLgc99mfgUspwRdZ
	t1mmrL2MICXQ=
X-Received: by 2002:a05:6000:2c13:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4abab02d26emr63453627f8f.1.1796063116573;
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm82655485f8f.21.2026.11.30.10.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:25:16 -0800 (PST)
Date: Mon, 30 Nov 2026 18:25:15 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Coly Li" <colyli@fygo.io>
Cc: "Wentao Liang" <vulab@iscas.ac.cn>, "Kent Overstreet"
 <kent.overstreet@linux.dev>, <linux-bcache@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH 4/4] bcache: Release the cache kobject when
 cache_alloc() fails
Message-ID: <20261130182515.5a196fe3@pumpkin>
In-Reply-To: <aw1tfczkIurBvyEr@studio.local>
References: <20261103094627.1289665-1-vulab@iscas.ac.cn>
	<aw1tfczkIurBvyEr@studio.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 23:08:20 +0800
"Coly Li" <colyli@fygo.io> wrote:

> >  	kfree(ca->prio_buckets);
> >  	vfree(ca->buckets);  
> 
> For the above 2 lines, also kfree() and vfree() checks NULL inside,
> normally I would suggest to check the following checks,
> 	if (ca->prio_buckets)
> 		kfree(ca->prio_buckets);
> 	if (ca->buckets)
> 		vfree(ca->buckets);
> Then the extra function jumps to kfree() and vfree() can be avoided.

I'd only do that if the common path has NULL pointers.
Otherwise you are optimising for something that doesn't happen and
stand a moderate chance of a mispredicted branch (and likely() may not
help) - that might actually cost 40 clocks.
With luck (and a following wind) the test inside kfree() will be
predicted for 'not NULL' - so you only get the penalty in a (usually)
error path that passes NULL (you might get a mispredict on the next
non-NULL call, but that is really part of the penalty for the NULL).

David
