Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270582;
	b=LA0A47owhAvr/4dqkM1+HrI2qh/eSYCkfmFmvWkGoVtShH7bUXR1EvNjPiTJdKzvBNF0
	 3mtLnU9/b7r4ocsyg5lEpOp1N+vOA3U1GqjG/wy/6xndncOYPsIKmdvRG9noNPcgo0Ojp
	 fC3qfq2FWhjid//SdJveadW6YsiTuS2U7Q6ifWNAPjbK4+3GADBIF0MQAwrH3viwgTe8B
	 BM2HhPuva7z7YBziCpxglnlEXaDALIReF9zUvg44lnX91zsFDalbQO8V7T3iCIVpRu9qv
	 UJYk7ARMlOLcQUIHcdJsWX1n/bg2ztMbPzLqBa3Fb6wByg76zaZ3+64shvduDSuuVlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aT+WHJMuX2T74zTVjsOtN99jWGyZY3Z4/GCQkdOfWTY=;
	b=p+/OZjkjmM2kXhvN1vQXsBgJMJQ95FK4bluIYeIOh3u5QYghzM3SOQTHju6zwfFIlW9a
	 iCbR5JJ1rvgoLYMMLbK0b58Njt4wqnrJAZ/YGAKfNea/84l+owPbOF0pSiuM7MmOXr62L
	 287RNgZfcrOTYdSWMZib67ndVjfw46FE5FrJISjVa7IflenAq7Taf+g4Sdh49MlfC/vpQ
	 NjrvuGKu1zstIsNckWEDoWB1RTgcKJ5TQ9GR2gIDM9bh6zmKiRTC6TUExez1mhKlH3C86
	 fQ7ONslc/I5UTsrh7egurvavffL+u+7GaNTZqYpBESqii4Nbiu/c4ilax6IiQsM70bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyOcgs3F;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72558606A321
	for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 17:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72558606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyOcgs3F
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55410acdb0so489073666b.1
        for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 09:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270581; x=1797875381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aT+WHJMuX2T74zTVjsOtN99jWGyZY3Z4/GCQkdOfWTY=;
        b=vyOcgs3FgsW6gWvFWmPTN/yLq8P59+M/7s83u+4mJJcbMLgbZTLEmfKv4idFFLFEVZ
         OL2iohCTvHJG9YYI0OgMkrBxogI3XB7T2+oCO7aCX07nzT2saWuZdyGdI3GPkDXijS/o
         /XOUHRvcHqQ3x0WwimewAlhB6fQ84edRgWcdyE6HTMIJJnQEkENRFsEA8gScYb8FIsRv
         QwHQUafemfHkVVdm+52wHbtO0f2mOGFa1a+KsQd4r2xzHzylQ2f1QaUxy5XemapJqU5p
         qwzMjZQXKctWYbkFzWgEe0Ll8kEvp9c3AEwH6wrRLNsAxdoEht1puy6MDjxSDAvGNQx1
         1WdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270581; x=1797875381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aT+WHJMuX2T74zTVjsOtN99jWGyZY3Z4/GCQkdOfWTY=;
        b=HlTmiyNXLZ6ht0oiHC3D2MrTnrwsnwVDWivB4PsKOH6P47rps8aJpTLI5b2Xcor9H+
         6loWEMKnjBgWxmlUuCUOnOs2HmtjvD8pbPxd2LFtMXFgY3OizeWXEv1oBZzyg0TUURR+
         qEPbzjwCMAbXaAVeWecoW7JRku8trdLrJmGGVw4aKCYmA45XewZ12vvsFz/V36HqSKty
         0Z+k4Da9C2HurUf4kRVFlt19BThMtmFhmna3fduKPKnH4bgN3UGOhyNc+4tAodLks+ae
         0CAIGJC2sNKBdb+0PNrmKmPqYRv14GFaM7/3lMbTPyyl4pAnDsc8h3nzlS7gOll12ves
         GjwA==
X-Forwarded-Encrypted: i=1; AL+hErHBWOLTacHhvRrKUuWHtDF+PSHbbOxclzlQdr6GJdRaSyUzdQvvO3r8Er3mwFl20oCMpFXi3On7EdC9wd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OqbsDqI2hdHlauGRM/XLMbq41bAc0d+PTK7XOU0m2RIYfk2lf
	o1od0HSPq+KCR0bZ0Xd6pEFmU3lA+QoRzdAiObidz/IrLyL2xQbzp+PV
X-Gm-Gg: AZFdTZcUa+WbrnQIxIe+u3dAXteAWlsEFuI66d88Q9USQuWPUub+Ms8adBmN0ZdAToj
	WEhFGR1NUNdQONB4R7WQS4j80pzyDeX3+zrRGqgZPWbwKC1rv3FveUiGDvK1+g+qu23VJz395cT
	69UnIZO22ajFNOxTYtTg7NMZq/bKrssdhQ7Iatehoh62+zFbG++x8ogZKfuJXj6v31Mr3a4uf9s
	catzP71djYYm3Jt6NMp1/BEeI6OiKzEzuIXbJCFD55IefDkez6enIMVJXsh/YhUqBi+k3n5MuM2
	CX7lRRkbYAuFfrQB+HgDsyy7qVj5NzuIxbffXTD5wQnTm+BjteRIgSBVppRFRYA1qt8ArPXooT1
	fNeggZW32TGmYz0hXcMHmh3i2pJ/19/eXtTiHxVF17osSk8YXbR0ldwIu97FeQsQz6S1B2BBS5H
	nAMY9lzU92V8wivE+u4Mu32u2zsHkccr6kAYXMO2v/TcL3W5jYZvZy/VcZ6uzMqKW+l5Prfk0Dz
	FCbJOrPsIgOTnxlhVTwZvxURUwIGHkkM2CkVDxiUxQq3We+4kpN3HjVbVfHC0bJxCBsJ4sSfvtf
	hax6YT2gD4oQ9BXLARkDQ2z3WF/5hZoxixxx
X-Received: by 2002:a17:907:86a0:b0:c55:9ab9:970a with SMTP id a640c23a62f3a-c55f3a7bde1mr482751866b.16.1797270580733;
        Mon, 14 Dec 2026 09:49:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:39 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:26 +0100
Subject: [PATCH 1/4] bcache: fix typo in the fract_exp_two() comment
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
Message-Id: <20261214-bcache-fixes-v1-1-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1373;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=N4/bXhlBD5ju8DOJHC1O4No3HOotHQA2bdpaaaIBho0=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QCRClNY0gQC0mXC6P8g2UI5rsdyu1dFO7alC53LTPHkSSKZR3CTd28RtJbi6UzFbBJvokFEM1rS
 rCKsIc8ypGAo=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

The comment gives exponent 16, maximum 0x1fc00 and intermediate
0x7f0000. The correct values are 15, 0xfe00 and 0x3f8000.

Fixes: 3a3947271cd6 ("bcache: Clean up bch_get_congested()")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/util.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
index f61ab1bada6c..a0fcb7b91427 100644
--- a/drivers/md/bcache/util.h
+++ b/drivers/md/bcache/util.h
@@ -541,8 +541,8 @@ static inline uint64_t bch_crc64(const void *p, size_t len)
  * The return value is 1.mantissa * 2^exponent.
  *
  * The way this is used, fract_bits is 6 and the largest possible
- * input is CONGESTED_MAX-1 = 1023 (exponent 16, mantissa 0x1.fc),
- * so the maximum output is 0x1fc00.
+ * input is CONGESTED_MAX-1 = 1023 (exponent 15, mantissa 0x1.fc),
+ * so the maximum output is 0xfe00.
  */
 static inline unsigned int fract_exp_two(unsigned int x,
 					 unsigned int fract_bits)
@@ -551,7 +551,7 @@ static inline unsigned int fract_exp_two(unsigned int x,
 
 	mantissa += x & (mantissa - 1);
 	x >>= fract_bits;	/* The exponent */
-	/* Largest intermediate value 0x7f0000 */
+	/* Largest intermediate value 0x3f8000 */
 	return mantissa << x >> fract_bits;
 }
 

-- 
2.53.0

