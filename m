Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373822;
	b=LywFUBaRcBDd0Nu2sdeY8S/MEmkjml1PD8qWraeTYzra37tlX1GybeU1bs3tlpfkjU8E
	 prG3SZ6STGDaRpwtd+sR4sB0KMB+MP5nrKhVNBoyHGdbSD7qeQP52gbpRg2exXY0UovC6
	 i/egEWXYgNjCZNKsSfi4/TtAVxHjLFq6IMa9HM+omAW1NvUHGgcJX74+44E/VGYPp6+/6
	 5u//g5wTTFy0uFAhFvNS5b5YgFechVfQdnURpZ4nk8r1bCuXjWjl4YTxzSB/sfFwvoBbj
	 1ChacB8Xle9PLQOmhGPJREC+r/Nzc/1edC+5MOKSyRRh5o8YbA568Gea5CgS0ZA0Ymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
	b=OmBeRJx8RkkskgBka3yNvcZKpdHTieAptVI5XDqqnrmJyEpScXFe1ILJGzfNy6CZ7PwZ
	 10bd5ygAqUEYW6KPNnkpa+kREtHYDnhIFsFASz4ioMaU4a5Z+d4ygNloJs504OoXXVTQB
	 RRC7aKZwE2RswCa+hE3PM12Lcp0oS3t1+3QvokUgknBZCUFFs3UrQ7q89C4Mg9i0BD/N/
	 y2UuuFXVz1jxbA8F9SI4AFC2WE5gCCotfvHwt3IueXVo/X5/wiUHDvpKgRJuQlk0KSrTm
	 h8lri6YJICNoW2hMTuPIdGADbYmRlNVeT4GCwp1K6jT4UoPw2enp9uvSIyrfX11V9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2A41PjE;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77BA606A338
	for <linux-bcache@vger.kernel.org>; Fri,  4 Dec 2026 08:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77BA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2A41PjE
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so354065b3a.3
        for <linux-bcache@vger.kernel.org>; Fri, 04 Dec 2026 00:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373821; x=1796978621; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
        b=h2A41PjE2nLtzh19mraAwpoAgZFsxxGTIVn4oeoVNu109OOLkKTPaKqF1diZdShjbg
         UbY8wiQZX8g/BgHy712FmH1FzOK4yes16afJEwOKcqFQU8LveUmz2JY4pYFKVL3Ksk30
         IL6YgoUIGwIdIP3V/jecH5JhHpaRA4M/nl/1ZUwRHbTyz4uU2LL6m97+MR5MzVRpMbnf
         2HMV1N7P6W7wWlPMh8K1tj1CeS1PfvG507k+c1AcRLKFWTFiZ9vAi/oBB4J5qhORpjXB
         jvOAtCNTDV0NgZOIlKv715YM0PDaCU+eLlgDmiQbUoAIa4LImKcaOwCOVokW2wm3PcbC
         wknA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373821; x=1796978621;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTU3neA2AkEoEHlOJbmdMcrDNb787mFM/2LBwczZC5U=;
        b=fhEUWkTi10jOM/rMM1P6RFqBj5ZWq9VtATEq5/cIgkWsfrQ/zXWOXMLigy+AQCmjFX
         79hh9GccxDVSGfGhujuZHOWEjpsNNDqeOenruJpzI6t+MOBixqHzniNawFQ523Bqeou6
         VoNr6U//EvhEbprUtauT8hGMrhwRRQNei0Oqm7LFkO+g27ePChfF5edXc+tz5Gu85OI6
         7aQaKagaNa2gem6JOiBbVPFYQtFFEt9R6Oq3Rm+77N39KhE6BF6GblaWWfc8EjBsafLo
         gNzHj7A++kKh2MGxypX7ATLoSDwCF7ni3vXHZFTv2366CTPFwlP+C8B4LxsVIcrgKeAV
         ERcA==
X-Forwarded-Encrypted: i=1; AL+hErEfLsTyKnIcQXN3IqgGR0bawbQvKf8SpCjVvaixxx9TjQsQX0HrciY+vgUQuroxSjJg3OWBQJMi+QdFvN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z5JyDi+l9dWjv10YBEDa9/JY+Y3odJB378rgb3E7CKppL0s9r
	klh+As3gTOmL+Dvp671yPUy2QZCw5RpU4zl1M1PXb3S+eccuMRZ3ZXlSyWryx0F8
X-Gm-Gg: AZFdTZe7aQufJcnQwE8KdIQfpXi7X18xXk/23H5MwwXU6B7FAmMMatW/XAcWwAKCCNc
	C24O7NY/HruVKiMb2zRkTAcHZjv+IhyaB056RN2SPlyKiZJk32LYFKTjb6VZx2WBWksYerDoN7k
	4pri3BYS/soToFgVCUYQp6Y53SXy2wCJdJzhTD4rDbj2uQ7lGbIYxDjRo/4PPrKuskNc4zRGXaO
	w/VcqtQEqCgCX7nMb4KKio3eWUFT+4KavfTHhtjM2OAOUcejopt4Pjeqa6pFIFWcTMLJjvpTW+z
	2yDNs/an0MbElUUz7SzZEHXOJJLnntiDwoFhKr/Q5sa5BY9MMo9LiMcpDnInPiK7Sq/jZXUhZ5k
	w6Im+oDY52s8c4VeZVHK1DNaSKuWHqTDCvA3dpvDswFR02TDKFbkZGJxrTzb1HlZrScwym/JoHF
	ZiSud4UJLxs0InkbPYZyQTD1FdLr0XUTyoTIMG6cpo05hbJ1ve8ylIVge1BOpsiRSwQyh4M3JBe
	Rh1zTHkRO7vcdSJgg/o5022q9/z+G+hH+YqpowCEvLmXWz9ESd8dqe2fUlyl5SUysk/6S+CCh3T
	uO1Fla9PlEA6AZDiBUKJ1vCpJeGKcPCeXA==
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr961215a91.33.1796373820892;
        Fri, 04 Dec 2026 00:43:40 -0800 (PST)
Received: from smtpclient.apple ([103.124.106.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm2769301a91.9.2026.12.04.00.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:40 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Alan Huang <mmpgouride@gmail.com>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH] bcache: wait for RCU grace period before rehashing btree node
Date: Fri, 4 Dec 2026 16:43:27 +0800
Message-Id: <31F313B9-BB63-4ACF-A4A5-58474E550A76@gmail.com>
References: <179634506403.33844.7693480372006052259@126.com>
Cc: Li Coly <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>,
 linux-bcache@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179634506403.33844.7693480372006052259@126.com>
To: Bilal Hashim <AeeSec@126.com>
X-Mailer: iPhone Mail (24A437)

Hi Bilal,

If the find doesn=E2=80=99t find a node that actually exists in the hlist(du=
e to move), it will re-find under bucket lock.

If the find does find one node, the key will be re-validated under b->lock.

Thanks,
Alan

> =E5=9C=A8 2026=E5=B9=B412=E6=9C=884=E6=97=A5=EF=BC=8C08:44=EF=BC=8CBilal H=
ashim <AeeSec@126.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> =EF=BB=BFHi Coly,
>=20
> I'm a real person, sorry for the overly formal patch wording =E2=80=94 I'm=
 still
> getting used to kernel mailing list conventions.
>=20
> I ran into the hlist_del_init_rcu() / hlist_add_head_rcu() reuse in
> mca_alloc() while reading through the btree cache path and tested the
> change in QEMU with lockdep enabled. If synchronize_rcu() here isn't
> acceptable due to latency or if there's a better way to handle this
> in bcache, I'm happy to look into an alternative approach or drop it
> based on your feedback.
>=20
> Thanks,
> Bilal
>=20
>=20
