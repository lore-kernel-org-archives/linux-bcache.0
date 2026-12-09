Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786521;
	b=xzcUZiZ50+QVtZwr9sDVLsTDwv5B7Vn76ST5ykfeZ2ioof0CfCpQqRK2V5zDE5A8YAEl
	 Lq3kK45j54qoyDAhtVjH7FSjpeyO7bmOWD+NDEJGsLauv3by/xQNDO6ybkjWr+h5L3qN9
	 pZd4+mgG5U4XanxzBXEd6YBup5fRz1BoYHy54FO/Z/IA4NpCHCm/Rux5LiBPMbLxlLU1h
	 8jaxl3sQG1wnsrXiJFiQ3+y+VsunPSPng4Abvtbo0EDoPPkvzvtS6WCnNfTv0ilbd4G4W
	 28QAXRd2ivo4eA1XeRNW9tzOVwaTFv2hsRE5k0VeuM2Fqop3fkkJtS+zvTwFXuCGvjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=pLOgC3djJl3oukpoatcKqk6nPuITEXwjttcIs6i93yU=;
	b=xQA+p36t8ED1gFPDFFM3pSPMN1Ij24n8aU0BGYpSC7EEBgGQftds8Fy+X8+3HT2lIj7X
	 XxgdyMXiOpyXF/zo7oZ4orioAnBoP87/Xr8vplt2d2B2bmizCP3eT2v0Q8n+waWHTxXbW
	 5/cCWdoFKcL9SqpBAzbATHW7MYkf4LyYpavNxAW0mrOuZFVqqRkQxvuEDDTbnvCk81grQ
	 nPBd5LDbS8VXrDwwW/SQzXGFXukYlJfRIHSJrpPFXxgYxQcyAO9tF78YclTdTG9J+g6ZH
	 U4kF6CdyE+QcivjAK3gsVzuDFOrXSvn4tHpoeUzzqD4m8L033cehGxxLFD2sYoo5RDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qwnqFRUE;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D2606A687
	for <linux-bcache@vger.kernel.org>; Wed,  9 Dec 2026 03:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qwnqFRUE
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so646078c88.0
        for <linux-bcache@vger.kernel.org>; Tue, 08 Dec 2026 19:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786521; x=1797391321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOgC3djJl3oukpoatcKqk6nPuITEXwjttcIs6i93yU=;
        b=qwnqFRUEYGkdCr6MDDWEpRoKgs+DsGt0Y988m9OdZSdaiMIcUDf2kKv+sQExVZUJz9
         bYBnS2faaCmvncbPjRvg9W2RrQGbZB+lTq2DywqJYf1vL1Kpx6tE/T6h11Jx3rwI9HB/
         HE5BXCnWPFVWeG5cbgB3ZAwJ6BMvkOZe9txvowTGXNZ7W+bh7MMkr8cWDqZukMsbRv8h
         vHakhlY5KjUc4ePPY9VJ78Y9pwgYf5Ms6Zhxec5Ko58Oe1JsIr6T1kw3sOwgZ7P1hoEQ
         2TZN1XQgh6p52JI0Zb9x1qjt+5PeddIrSu+Kb2SnqRG89Xn1xNq4DeJCxp2Wg8aOsfe/
         mjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786521; x=1797391321;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLOgC3djJl3oukpoatcKqk6nPuITEXwjttcIs6i93yU=;
        b=neONCGXTKTyHO2EwUXOR3HY1NFzkqHrz5Uj3o/3W1G5cR5w1LoQpYct8lWHNBSajZJ
         AHmMCAMqwxeFdrro/l46XKPyaMLA5G34ZKCTji3vRW6QgIJeGg5VlCgdFBz219y/IAsX
         3gq1jGcAVP32E2wU9G9GEGhAY7Zs5uU/6HAAj9WMyGIo+V42Q8hlUM8OZzUcPPkr99mX
         rtWsMQFUV7l9AgMu6eKVZ3NrCLGZF20q95CbAqPecH3bbI9IHtCdStLzoOMClr8rHrYg
         7c88FYrRUaGoKNW7X5NyxaucS88ZBVVgySNo0hA1sUYSDj3MOY3hCakoCa0VrjHHBdrw
         Lq+Q==
X-Gm-Message-State: APuU4Z/CQLWp8yxQeX9CShZs7e4UqDY2wb7I/4EzqOjR6EVu9nFyXtDz
	Eif7h2S2TMrWVZiJUbqB3r/KLZhYR9tKP5mu/yFz//IVfnzfp8D1tc34sg5w16sBaPVwDTvo/Mp
	6L2qQFvw=
X-Gm-Gg: AZFdTZfvU/tIPHsAcwIJsOCk2eUmhbmIpfQbqz3E9gljkY7BKFzLqpln4zdnivlJw0M
	Nb1Q9+S2PdpSH8ciLZBdGZxdDOKeKzrd2o2+K07FLvPvnLMqp1+3/oZkWhjb7V1hTi+RSNheR1a
	DYmvJ1luismlJkxmAKLoBhGlC2rn6s6/vQio+g5DruZy6rlQbBSg3VxwCOkP3AfRTBfE48nmHhe
	6HORs+5Kv00zn9SVjz39RP5jtRjMWTI5G1E4FB35dyKL5pVxvXg6wBbIS/mdVWiZStzTlrs6lTO
	eKQeZDEyiVbQ5WMGGJjKZF7CkbOHu8V/7N13jEjpC3AVat2ZmpHkEVsnTAiHNFKI5/rEx1plRwH
	XKzgMVp9kMII9OoYa277m6EYeBL4HoNCY0WkcrTyIhR4pGQnvz0CkbjUuyxu2ij2u1t1oSDgNRm
	UPsRUGXvyYLoBISB1Qq9hs4BQzCuXRDphpemhYlx8qSYfSlJr5O/+INjFgnas6Lxm1okBJ76c5F
	D4mPC9q3EeJzXbkIjBY5aeHx0vqTgITT5KQYhitRp0R6bPjIUk54MZ8Nhu4x4S0DUltB/TiCk4l
	T314kKqebrhNAwqTNU8umgWE22Hbg69+ecNd29iiFTBOX5dJYNhIk79MzCNtRh+d5fm0wVHK4Ow
	Z57L1sixMNckyZsyQG3UnFi75v9KGy9fR1P97jyXqZ/o+2D0u
X-Received: by 2002:a05:7022:ea54:b0:1b5:22d1:1eb5 with SMTP id a92af1059eb24-1b5fe884bd6mr967496c88.37.1796786520549;
        Tue, 08 Dec 2026 19:22:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:21:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: colyli@fygo.io, kent.overstreet@linux.dev, 
 Yao Sang <sangyao@kylinos.cn>
Cc: linux-bcache@vger.kernel.org, djbw@kernel.org, 
 himanshu.madhani@oracle.com
In-Reply-To: <20261208130348.2373340-1-sangyao@kylinos.cn>
References: <20261208130348.2373340-1-sangyao@kylinos.cn>
Subject: Re: [PATCH v2] bcache: avoid freeing resources after device
 initialization fails
Message-Id: <179678651972.15559.10618166508242066347.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:21:59 -0700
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


On Tue, 08 Dec 2026 21:03:48 +0800, Yao Sang wrote:
> register_bdev() queues the normal release path even when
> bcache_device_init() fails, so bcache_device_free() can dereference an
> ERR_PTR left in d->disk or double-free stripe arrays the init error
> path already freed. Use IS_ERR_OR_NULL() in bcache_device_free() to
> skip resources already released by the init error path.
> 
> 
> [...]

Applied, thanks!

[1/1] bcache: avoid freeing resources after device initialization fails
      commit: 9176a511ac729b0883ea031c78d236474bf4d51a

Best regards,
-- 
Jens Axboe



