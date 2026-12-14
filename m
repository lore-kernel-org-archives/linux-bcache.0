Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270583;
	b=uQgUOHGKkfhYFe1Jy/Z2j7ygDPu2ISepMQ9vvxW41NdCcxSXrI/RrO99gp9Gk3UEh0de
	 azcKs7CYfWh1aZvbUsRuBg8rttnS53mCppkfOuOgrAUIOal43ONNwVtuq0K1XWJm5mxBZ
	 iJfNyBlR7kwmw59R5Vn95jwwwKGucqTgE/QtIrQZF/AhaWYV+8hMZP2PKZH//BcQDYsN3
	 LBF1CX7irD9jKgUGAr0SDJ7fXWYka4NC77UTX2IXWA7HyHeybwqhmv08oUQjlmFkBCKLv
	 UOIcmqpn5IrlveSRAdgdk/r2pfaLWB+Mi8SUetblvhyJqH2TPJnnhin9FEs2m2mW6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
	b=OPyDAgiqoJbdd914xfWsinOz2pOrs4F7tbVAM0zObEBT15loKxiB6LSkAQRbramAD8SE
	 iREOghvN9gan6efOllsRFRb9DgLWzJ96J3/ZrSfjv8RP8/JbugRblj7HWGLctKKqvRlLX
	 w1YGyJsrQDR01tSA1Ab74m7FvP8U5/1qDKOz5UlpU4i8ezDHU4z2G0OYhth6SXok0zSn5
	 QNGhkZg7B7jInnlgCHs+9Sq+tc88LMQY0aRgGiKc0Ks8prTfF7DLAaJSawV6GDPtw00NN
	 /HPHnqqJcsZ9l28NFs8JsFLr2e2poYKw5c5T9KtDIQY2mGTSSPnFHVybO//Do4/e00g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNpCk+8w;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B1E606A324
	for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 17:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B1E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNpCk+8w
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55b2b09e44so551201066b.0
        for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 09:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270582; x=1797875382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
        b=dNpCk+8wuLFZc9bv1+vHgUnxqtc9O69L3iQedl54WwvifwAhH3Tf5RoOm0gQoGQlMD
         Xg3vWWBPUkIAfhdoSU7fnTYm+cZyUidYV8eysepw+ky80WOl0ZKP/qT/KP8rtdCq9xKW
         T8u4KTlhJy7ZNXe6L5KiVVF76nHCeQFMI818p0O1cLsxgU6xC7Qan/nxKRD+ln8rFTNj
         stH/npXE0xG3c8B36TaBEitoVR+vHSRXCKZzL0/CoEtzHxJ89CarE4XwCvI47KEiiESs
         QlOe5/AWzVcPjJhOm1BHe2FxqQzsjg8bFc8k79ZmdfjAFP/8Nd2pIw9c/UnlYHJYqCrm
         67cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270582; x=1797875382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
        b=zgjwzONFDiPf9Uh6GqcQMM6PMN3VKoJEa/2MuG69yFplSPYs96iBgQmegEMWKNlomW
         qQHs9XNAPNvPssR7fogadnPy9YB3prOEIByHiT90r0b3ySawVhfu6VUJSFJMOaMykm7Q
         9BbGQTwuYFh61GI3wKvGECDTY3jWuVSwDXyJph6BP2vTbNlLq2wmuyH9zBZqLgSpxYQR
         DcZ8QIHNtScdhlnosKTahf+3oxGjiBpAgDahOrBaJOsIz/AJySDcRG5Fe0eSWw+dWfb5
         er1ejU8TN75FNzs4wCZsQ/nwObprZPiWqFL2sVieakgBvy3wP+7qgmnIr/vsygOzhH+/
         /EGA==
X-Forwarded-Encrypted: i=1; AL+hErGQTTkYjoWwhYfSU/hr7q8IxVuNkS4XoUv5mhquTqTcWjrGeA3MGJK5QqBAjOTngh9mjMDODE0CWU/I9Sw=@vger.kernel.org
X-Gm-Message-State: APuU4Z91YH1aXXQ3uKz/ELzMbyQr6gShYZBcGLDYH4OaT5rdENxcEzA7
	G71Aum4dUbZnMKgzlQdmD04CjEHGh/uzoCorZw458E+6WyCFT3OeNc7l
X-Gm-Gg: AZFdTZf5a+EsOOSI1RCPzHwRzmGf9Xusqz8gvfT/0HzCutsf+X0t5OpDXb1/EnYaE34
	gSiBt9zCVIbXHQHc3LIUTtd+2XiYJK39vF2yLP/vFTFcNUS52m4mgENDKi//0bygIMWGHiHidRh
	UrpqMsPgQRhencb8K5tLi8tdFQZgZFvqLmXlbw+f8OqqpbdxQZfbn7x/FAintRYXyJIdyNV0oq/
	u4jlj7cIJESaMTyCClMELBM47GukVdJXxvpTm7hWZ8id+gGw5qkMmReMXKcZ3WKPHI0hPaZt4OA
	fdYQRYxMrn6DPT3CXb7CScSb3ImSwT3lfVq6wECFGiPQEzAwcclvE2swJKB0THVXYmTiiYGGvSj
	NRF51NXdyGpRS3WYSuUmq7XemoNQd0t81Z0LdoOzWIA8RyLLCu9TXKvYFGj3nNjMMqBWN+Z+4Cr
	v+cbnl8Nd49thQsj0hF6dMdOVfPaiikhvvkQpXRkxbi5N2xIzEpBZhiWNVI/6nc7WOhfArziu0W
	CGFmi2a7d+B2TQZFY0jgRs75LUC3vqDAhlf7VLSoGLff/02NngpXOqv/p3vKGn7TnUVYXkMVRPQ
	ugxOnESu1C+jKJ4WChupPitBK4QtoxT6GSPG
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id a640c23a62f3a-c55f3bf0a9fmr448334366b.41.1797270581780;
        Mon, 14 Dec 2026 09:49:41 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:41 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:27 +0100
Subject: [PATCH 2/4] bcache: do not wrap a large writeback rate to the
 minimum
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
Message-Id: <20261214-bcache-fixes-v1-2-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, Zhou Jifeng <zhoujifeng@kylinos.com.cn>, 
 stable@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1887;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=aYHIzkuhQlgovj24tuI7KI83nOMnjHz0BxjgZMh5gpc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QF82grWvNcvQn6SVMuBfJZ6BlUYZwv0+CSqpb4bm7QC1wy3u5B8a+3f1Cv9y1ylR3fL5r6SO3mV
 /IHZJknIicwM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

__update_writeback_rate() clamps the sum of two int64_t terms as
int32_t.

A sum above INT32_MAX wraps to a negative value. The clamp then gives
writeback_rate_minimum, so more dirty data can make writeback slower:

  sum = 2^31      -> (int32_t) -2^31  -> rate = minimum
  sum = 2^32 + 5  -> (int32_t) 5      -> rate = minimum
  wanted                                 rate = NSEC_PER_SEC

The sum can pass INT32_MAX with a small writeback_rate_p_term_inverse
or a large writeback_rate_fp_term_high. sysfs allows both.

Coly Li found the same overflow in review of a patch that sets the
fragment term to INT_MAX.

Clamp as int64_t. The result still fits the uint32_t new_rate.

Fixes: e41166c5c44e ("bcache: writeback rate shouldn't artifically clamp")
Link: https://lore.kernel.org/all/dwxgw72rv3tehln3yj3f66wg3gl664obbxkvmirh7l5bbw4sgq@62mtjzuxftdi/
Cc: Zhou Jifeng <zhoujifeng@kylinos.com.cn>
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/writeback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
index 4b237074f453..5d264251b267 100644
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -146,8 +146,8 @@ static void __update_writeback_rate(struct cached_dev *dc)
 	integral_scaled = div_s64(dc->writeback_rate_integral,
 			dc->writeback_rate_i_term_inverse);
 
-	new_rate = clamp_t(int32_t, (proportional_scaled + integral_scaled),
-			dc->writeback_rate_minimum, NSEC_PER_SEC);
+	new_rate = clamp_t(int64_t, (proportional_scaled + integral_scaled),
+			   dc->writeback_rate_minimum, NSEC_PER_SEC);
 
 	dc->writeback_rate_proportional = proportional_scaled;
 	dc->writeback_rate_integral_scaled = integral_scaled;

-- 
2.53.0

