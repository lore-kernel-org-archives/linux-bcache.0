Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270585;
	b=lZrbHrYmrbwsWOo/g0p+AUFYF7OCoPSOTSg5mZmckhg1UWarPmyapz0jcEDL7MSpqj4a
	 axWi2b/yvioiROETX9Ogkdbon9uuPL4mw6wxrZLuKYxJU1x9Q1+XaDAlHC0mNs9Jk4tb/
	 wS3WZPxa4CTwZAO9GpBOZ8iBvEUs9uUAEYLzx5/9w05DQX/xJ5PPEK6dC6/fDtTwfYY9H
	 egYCe4gRb0fTs82Z6Pkx3hVZGONcrkEK9nqd1BigA7+qr+edXa9OKuKN0xFjSSWeth1Nq
	 L5UVmcgnNs3z3C9yIFZjTa+I9r+nTIP8IwhaNzCnzcklqvH1aWMhumqzD5QkXpyF47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
	b=JuC/RRSfpX23nfaE9ALIOD9/vo/VsXrYfIUuFTcuU85UKA+J6nmD8itpUvhFpmEUvM47
	 BetWJMcet9MC0See2Jk+zVjrtKtMKCoHCopzmt1NSQ/vyqD8RWNUIigF8iYGyW6B9mpSq
	 jgseO2NYXRNwsbWazUWtpe4GeT5t3spJWRBG6HLPRIEGieguk+0WF3E5mo3KWU1evWKgJ
	 M6jAMla9JdCaoPBF0sbrfsUkghFj8ykSEJCDZLnHXNTUikZ/FUGp5kv7oaOIYT4Z9qkqL
	 pDljtU8SZW9Vmm9h/XzqR0djXb0t32vGI4sI6B+KwnKkdgZKtXC0shpONPe5CeC5kHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQlru9qU;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ED7606A31D
	for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 17:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81ED7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQlru9qU
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aa3so492574066b.3
        for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 09:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270584; x=1797875384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
        b=BQlru9qUdzjyTYOWULybKK+1+u4e5slSNuqdmNCilPFgOZDS6iznhdVQW8OR/db2ST
         VZeGCQECPOqCMBBn5EeuPlbfkndVcqNEjNlUZ0AVNpk24e3XDj+u87RjHlqDLAkTTNCQ
         AdXyI6IeqVLxWt/WiMWtULxxLwMBEZPEf5/Yq1HWILBy2E2p5LuJvoTwN/jL1Ga6vUMQ
         GtmkpmcDVm0o4Lq52fuVVx9wDTaWZmbbw4rCz7m/m0TbEzxR3EG/jdf3yXqnHnDKnRKY
         JkZn7d4W1hq3P7GMlNlbULUeRvP/X7xnfhzOdq8d6JtJfgOKhKx4of/fr+z3d5z/uDsW
         Sm9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270584; x=1797875384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/HwEqTjR+sD5AFW4h8McxTBoUqqMldRtrxKwRKg/go=;
        b=FElwd+W/fjfK36zEKQeVo1Cegz9lHOKPsn2lEhA9IZ/ZidqZfGLFM4gei2nV56HmUW
         3nLfWbLzo29XoGiH1DWyQm4UQvBCZ/3DjX6Q3n+38iIIbTRCmkNpKIbJV8Esxbh9P+ZO
         nWL/wF85qsaAhMEbeSGDOmTH0A5Tfd4/xCfhUDDnKDVGL6/pp/D7Mcbl2wzCoRDgecul
         Xx0HGy9DtopjUvaM6+mqduSbFqttJdPm55e5/SutbB6Hgx/QWrAu6Dtn5xGiWEcv0Li1
         7LH8MqrJNeQLXPUJHMzmbwpsvLVD9vAy0oSHbOK8WT5ONIKrzqCAH1e76SGNHzgTUM2U
         Gs/A==
X-Forwarded-Encrypted: i=1; AL+hErEnTB+33Zp3//vNuKDIrtQxqQtwf3x+JPNsNGVc7nufXh8cVUoOfMA2wKrrnJO81aE7YnfSijMfG4O7mRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qm3+qoQNWuJhF9ILZS8140Mao4EasbGwmvolxlIEZP2TQnMIK
	WEEWDKcK9F9GxvNPv6Z3qJCH2odRsXxJjhbpz6mWN5Xr6/OyCVMvGvyP
X-Gm-Gg: AZFdTZefkmPzLjdNic0ywSPBPOPS9cOfdQjZQT7t1anG6A7ujUobcxt5OeZDRwdlKef
	Bl0/1swG+74Fm16UMVzmRH6OhCQIyMmMjLl4WvecTRsAezbCwFhnEkCBF900QuEh4eJpXnxrURH
	rjPW6WslNrOtphORhFyy5C8PaRJGsQPu3XjtKNqi9V/485MWrApRpIhahrmmt+mOFObBWOCd2Sr
	FsLLsC/QD0vYwNIl4SnKAW1JHc8240FC5BLU3f0Nh4GvzG2t4SJvv83g9CupymJsO6+2ngYhyJ9
	lhB4zrgG9EaMP/Vfwc+jZiLGuzePoeof0rp8dCFMwwtOd5XEbB+iR1wa0Ob8LV31+0zr4YVrvsc
	YfADbkaWCX/AjOD1/8Tx66xNZHg3q/fRdMmN0Vap0/E0gDnli3KY3+n4uY6oSx3h9hSWFeeZ+iB
	hFvA1DtkXdSbij+z6Z9qmfUd5gFyQaMinnHjdgSl36eD7RS7/Z0OwxbwdmylFPh05XvTzsOYTFJ
	fGC5dIiVswMJ5BgxHKxkaVBHLjQZl72bGWNHT8SGLh0Z8asPvBk3/2fGImKrr2dbSHmMmb3t7KM
	H6+mvM2cgyxCR4OFrt0ZUDWF7IW0cGA4nGY+
X-Received: by 2002:a17:907:d25:b0:c55:9198:a0ea with SMTP id a640c23a62f3a-c55edb1a8a2mr498133566b.12.1797270583831;
        Mon, 14 Dec 2026 09:49:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:43 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:29 +0100
Subject: [PATCH 4/4] bcache: keep the congestion times in 64 bits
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
Message-Id: <20261214-bcache-fixes-v1-4-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, stable@vger.kernel.org, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=3427;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=m9aNG0dH0UoX04Eu1YFEPN+MXvr/ADlvQUOaaz/5tw4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDb1789ONkbeUd9yMLyCCzqPJWiqNTHwoJJ7CrNqCE9ib2BOLlxNixE9m3RzDaZhYYNW0cVYPH2
 kJM+NLYQDQgA=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

local_clock_us() returns local_clock() >> 10 as an unsigned int. It
wraps every 2^42 ns, about 73 minutes.

congested_last_us and the bbio submit_time_us keep this 32-bit value.
One wrap after a slow I/O, bch_get_congested() sees that I/O as
recent and reports congestion:

  t = 0          slow I/O, congested_last_us = 0
  t = 73.3 min   idle, no slow I/O
  t + 0.2 s      age = 0.2 s, not 73 min -> congested

Keep the times as u64. Compute the age as s64 and clamp it to
INT_MAX.

A congested_last_us up to 1023 us after "now" (the clock is behind
on this CPU) now gives an age of 0. Before, it wrapped to a large age.

In bch_bbio_count_io_errors() the I/O time is s64. A negative time is
never slow.

struct bbio stays 152 bytes, because the u64 uses a 4-byte hole.
struct cache_set grows by 8 bytes.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/bcache.h  | 4 ++--
 drivers/md/bcache/io.c      | 8 ++++----
 drivers/md/bcache/request.c | 3 ++-
 drivers/md/bcache/util.h    | 2 +-
 4 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/md/bcache/bcache.h b/drivers/md/bcache/bcache.h
index ec9ff9715081..c5f6c12d8ec1 100644
--- a/drivers/md/bcache/bcache.h
+++ b/drivers/md/bcache/bcache.h
@@ -702,7 +702,7 @@ struct cache_set {
 	struct journal		journal;
 
 #define CONGESTED_MAX		1024
-	unsigned int		congested_last_us;
+	u64			congested_last_us;
 	atomic_t		congested;
 
 	/* The rest of this all shows up in sysfs */
@@ -743,7 +743,7 @@ struct cache_set {
 };
 
 struct bbio {
-	unsigned int		submit_time_us;
+	u64			submit_time_us;
 	union {
 		struct bkey	key;
 		uint64_t	_pad[3];
diff --git a/drivers/md/bcache/io.c b/drivers/md/bcache/io.c
index 01b61488759e..314d91defe32 100644
--- a/drivers/md/bcache/io.c
+++ b/drivers/md/bcache/io.c
@@ -145,12 +145,12 @@ void bch_bbio_count_io_errors(struct cache_set *c, struct bio *bio,
 		: c->congested_read_threshold_us;
 
 	if (threshold) {
-		unsigned int t = local_clock_us();
-		int us = t - b->submit_time_us;
+		u64 t = local_clock_us();
+		s64 us = t - b->submit_time_us;
 		int congested = atomic_read(&c->congested);
 
-		if (us > 0 && (unsigned int)us > threshold) {
-			int ms = us / 1024;
+		if (us > threshold) {
+			int ms = div_s64(us, 1024);
 
 			c->congested_last_us = t;
 
diff --git a/drivers/md/bcache/request.c b/drivers/md/bcache/request.c
index 3fa3b13a410f..7150a5ba15f9 100644
--- a/drivers/md/bcache/request.c
+++ b/drivers/md/bcache/request.c
@@ -329,7 +329,8 @@ unsigned int bch_get_congested(const struct cache_set *c)
 	    !c->congested_write_threshold_us)
 		return 0;
 
-	i = (local_clock_us() - c->congested_last_us) / 1024;
+	i = min_t(s64, div_s64(local_clock_us() - c->congested_last_us, 1024),
+		  INT_MAX);
 	if (i < 0)
 		return 0;
 
diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
index a0fcb7b91427..f7fbb1770db0 100644
--- a/drivers/md/bcache/util.h
+++ b/drivers/md/bcache/util.h
@@ -358,7 +358,7 @@ struct time_stats {
 
 void bch_time_stats_update(struct time_stats *stats, uint64_t time);
 
-static inline unsigned int local_clock_us(void)
+static inline u64 local_clock_us(void)
 {
 	return local_clock() >> 10;
 }

-- 
2.53.0

