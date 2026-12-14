Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270584;
	b=3hKD+D5igyna91lvrku06m9k7aL/t62MwHdCMk3ttQVFSMGFildx+wFkgju3S1SwAmXt
	 AT0IIc7OG1bt2Li/PNk9agP4lX4z1fzNYVaZouetjfrZRK+a3+PTblC306BJRQnOYAfP8
	 1swekm2iYkFeMiOTtGUzLXb5OaenfgN/t9pIP+NatMTdkwksfeWv1PBV3FZ2NSo3qHG0l
	 r5FBKxyXRdLkGCT4mcjOynpxYKXuQc0WHqcUO1n95nnTZRVjz+1Op6/XI2Kg7cDQR0ax4
	 D+NmcQ0MRlKLCWGRTlgd7UIM2b/KzckUr8+25BjexfiruXbP6C4Nvn1LKeoalB616EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
	b=xTzNTf67MTAaGnFBFnUpz9tgg2E4L57OE+Y/XonE+MDeupeO7Wk8yVgMcQr7ne/UErwX
	 1TITIByLegl+mXeSYtc60MxZn3EK0KNBtF/WmC30JeSnDMIPE8XyYZKnLTgKFab6wqDgo
	 lU/UUAo4uQsXr2G8m0AO0tfvO2UzNfS8ZcTDuVWUgrikGFd992Inh1Fpcsa++T/gFkF1z
	 Tk16BzJw+oV6BgKJ8U1rFB1skVGU5Mc0/QQQL7vrRWxFkrm3ZSwn+NCuHzCZUnwPbQhze
	 J2K9E4cIw8hhr5zkscwTR5HfMuMUYIFstMx6EDYnpO1Xhe3RE46donZ/z18D2nz+G3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyYYWDBV;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920F0606A321
	for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 17:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920F0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyYYWDBV
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559e9bf774so547895466b.2
        for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 09:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270583; x=1797875383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
        b=cyYYWDBVDxvm92EaSqS9CNpkkiLnJKQ5oWJzLa5XRv5jvrT4u3Lu5dehX0HVI3zNtH
         9QVrN09henuK+SRJR9cgZkY2/jmzx4zDi8nieGOB/S62LSR7WGo4QLpCRMdGNinH22G3
         JzabLOs1k/gTJBsJ2BGg/PucM3495fnjGbRKMorhnOMdw7BbbuFXzWuEJnMpFRzLJGQ+
         OL1u10xtoelzMbhrBXIpN1PodUEps2pzTZGHjpS0A9Nli8NUb5IUuYpDo+1m2/RDJOB6
         E26XNPmpdl4n88wLpGdqfyfBEn5/2nsQrZxVX3kIUfCwwYDkax26m3q26jcEoMTG2sKK
         mmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270583; x=1797875383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
        b=g0aFG2LFi1ifrOJcV27lvlvpFFvkTzyHltGfty3Lgqyb2T0pIBNVNGESRMcc8uWsbS
         YKMsU03n5zpJic5RQrtQED/s47rUrU48AxbcPaUVM/cFes8XvHHdAipMMtGwsqxCYzL+
         la4fqavhQYR2kaSF0+dXimUaNo8SK3kT07OZqsB58VWEC3Z7hrg8BOIFPBDpCf9oW1SL
         0HlRvrRFqdg6n6xyOHmwYnOQXoj1ERMCOVCiemo+p2LlSTYCyrL4zPzGl02ssROthRAd
         svB98LHMe+faY5wIbW3MbJJLB/w6xKhqjnKb5jY739NTol3zIqJjakM0nkW61gA0mYdT
         EX3A==
X-Forwarded-Encrypted: i=1; AL+hErHzRGLN5oxlH+Ix+kolxdZ6GK0v4VoQgUibp+0lFNcIitepN8Ptc/im+JrDUKDJDywk1i/fAfz3kpn5Kno=@vger.kernel.org
X-Gm-Message-State: AB4q+uH74clxgEQaJKtg8z1rXeQ2QzNmxaSeWacJvDWK3zybqVcr1Y0l
	XHSGRPWjeTFKjYRcHoH7M+MgkixkGssK3WDUTuKgWDKs6wmwPEteLjtfdMSQb+Cp
X-Gm-Gg: AZFdTZd7MYu1/jcdD5etJSyDkGr8A6t5XF1EBSSt6XT//KcV3SOLh+UjBh5Qak5GCE2
	wVJDkoIHJ1NiDApkA1GOSqzvmtbvvPI5PLMd4liqvZiXpHKorKyBsD/b1vkLaJQvPHfOWhOQEx/
	tmfTqBXivR5oye/L5jds3V7K9NMyIQLiJJgwIS1L3wCV2vYL3Irx8zxrCrxfSSYvn8Fnd3UIZzB
	d4pjx6tqW2Yfmvn9CHkUXvbVCfHTGSgrtd3m3EmIeosFsdWmLQCIm0nRMiySWhfmI/ij1T9qxVp
	Dx6KxSz8wKwqfiOPXu55q9Dty0FY2HeEk5CZIE6B+O+xy/2BnCWWCX+tDyVm4JDbZh1KAPhc/7D
	L4VcTqN1pWSebDQR9GeGkzNmQo4e3kRoT1zQXwwvCWRiQmnEmVit8dYDSSUPsZEf58Z526rieZd
	UrXMiMLLGJUzuQakmd67H2AEp3VTO+AbFQh6fOWThgeAMkswcUuVEp/wyicE/0wC212p+76IZ2G
	kGigrVdReoRejzcP44aYuwE8/L5tsPIPZSxIBRCOBEcAVMWtY3D6LFNUilhqtLHHsjCKG8NqID9
	hcUWqg6PHpcYFzbnNbpbny40EtNNkhwHVJDt
X-Received: by 2002:a17:907:d046:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c55f39aaf48mr457692666b.35.1797270582771;
        Mon, 14 Dec 2026 09:49:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:42 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:28 +0100
Subject: [PATCH 3/4] bcache: compare the congestion threshold as unsigned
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
Message-Id: <20261214-bcache-fixes-v1-3-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, stable@vger.kernel.org, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1281;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=B2GoHxSiuYuIRGtrE44HAdtE2xrQXcDf83zbEt0kvYo=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLW1RSYIBhnLo3qDj58tpoDJwRD77qz/+UivVMuQOuzwT250v/iuQKi7PwiP3GO7vv9b1QnS+vQ
 EAnzh7BSm3gM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

bch_bbio_count_io_errors() compares the I/O time with
"us > (int) threshold".

Commit f54478c6e226
("bcache: fix input integer overflow of congested threshold") lets
sysfs accept the congestion thresholds up to UINT_MAX.

A threshold above INT_MAX becomes negative after the cast.

Each cache I/O then counts as slow, and the cache set stays
congested. That is the opposite of what a large threshold asks for.

Compare as unsigned. A negative time (the clock is behind on the
completing CPU) is never slow.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/bcache/io.c b/drivers/md/bcache/io.c
index 2386d08bf4e4..01b61488759e 100644
--- a/drivers/md/bcache/io.c
+++ b/drivers/md/bcache/io.c
@@ -149,7 +149,7 @@ void bch_bbio_count_io_errors(struct cache_set *c, struct bio *bio,
 		int us = t - b->submit_time_us;
 		int congested = atomic_read(&c->congested);
 
-		if (us > (int) threshold) {
+		if (us > 0 && (unsigned int)us > threshold) {
 			int ms = us / 1024;
 
 			c->congested_last_us = t;

-- 
2.53.0

