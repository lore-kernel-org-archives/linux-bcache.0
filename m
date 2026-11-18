Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1794985805;
	b=jquf8esl46HVIvkXpCRNLqOlS/27HTpWmOGcmbPeUL5gKdJvLyRdG9EPZwppwhv641SK
	 WBIybYFc8KAcDXT83DSiwDZyEN36d2HiJIyK0T5hbgUyc5NFM9hJRjWf2qflp+RF8EnDD
	 hh5at+zWW5rmqky3TCNvqe2axqhIyGymwfl3JFUpai4Ry5mUKo0nlyvW9Dmkc7rWlSL0D
	 5ikEClFGg4ade8OLdz/CBR7VpfJSI0caxaqEsctxKRtDDNap6d4bn733LdI73aXB3TI0R
	 Vpxs9TVwRiY2JEexj8Lzz5bDaMhwt0IrBJ2HCVn/PTyb+DKJom/VzHjfU7g0YAJXUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1794985805;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=us7ZvR+Gh55tbmw5kRq+v2Tko6eKrQls7sKpxnMj1Rk=;
	b=WXLIpJqDSl7V5K9BoeWydpoRi/5wW+RiZRzlMqUWvKF5c7WysDxOE3jwfS4xUDj9BTVZ
	 m1iwtRYFuFHXSbCre+ecj4axYG+kac0vRv2MEwMXtaavy1lTKpY8OLJbS8655XRroopyb
	 vYgNu+q8x6nHl6ZMg+jdLGfXf9m4dJit5ap93pA26ubt/lWxrg8SrIfe+E5TLBwecqIB6
	 oPN0K1it0kCGwdqn03tVkeB5m8ZDhU8vvOjKf2BaIULV36Fc0t6D4qtNLGIQO/1N/Jura
	 TzwUngZt81JedsVCPMF4DoTIqgxw3o2KjJhB2we1WtUElw03xouD5oYfuzp4z4yP2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=eZVsgrFQ;
	arc=none smtp.remote-ip=93.77.172.67
Received: from forward103e.mail.yandex.net (forward103e.mail.yandex.net [93.77.172.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEFC606A31C
	for <linux-bcache@vger.kernel.org>; Wed, 18 Nov 2026 07:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEFC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=eZVsgrFQ
Received: from mail-nwsmtp-smtp-production-main-68 (mail-nwsmtp-smtp-production-main-68.yp-c.yandex.net)
	by forward103e.mail.yandex.net (postfix) with ESMTPS id D0BA1C0306;
	Wed, 18 Nov 2026 10:09:52 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-68 with ESMTPSA id o9Ui7g73YW20-qtxBwCIS;
	Wed, 18 Nov 2026 10:09:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1794985792; bh=us7ZvR+Gh55tbmw5kRq+v2Tko6eKrQls7sKpxnMj1Rk=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=eZVsgrFQaEDdR6Dh8p0Ap95fWxMmUOLA+2zuFpvq93BBUcOmotGAAswQIwlLXzd+g
	 79CcW53z+edly4DTd/tmN4cak/9KckbIoUQOq391fN1le/KTpuuCIwPo5BN8E/R3Iv
	 BpNeQPBnNMZsqavUFhr6j/L96hJi9y7KNfg7ZdsA=
Authentication-Results: mail-nwsmtp-smtp-production-main-68; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Jens Axboe <axboe@kernel.dk>,
	Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] bcache: use uuid_parse() library function
Date: Wed, 18 Nov 2026 10:09:29 +0300
Message-ID: <20261118070929.773487-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Prefer uuid_parse() library function over custom bch_parse_uuid(),
drop the latter and adjust __cached_dev_store() accordingly.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/md/bcache/sysfs.c | 10 ++++++----
 drivers/md/bcache/util.c  | 29 -----------------------------
 drivers/md/bcache/util.h  |  1 -
 3 files changed, 6 insertions(+), 34 deletions(-)

diff --git a/drivers/md/bcache/sysfs.c b/drivers/md/bcache/sysfs.c
index cfac56caa804..562a761553ce 100644
--- a/drivers/md/bcache/sysfs.c
+++ b/drivers/md/bcache/sysfs.c
@@ -15,6 +15,7 @@
 
 #include <linux/blkdev.h>
 #include <linux/sort.h>
+#include <linux/uuid.h>
 #include <linux/sched/clock.h>
 
 extern bool bcache_is_reboot;
@@ -428,14 +429,15 @@ STORE(__cached_dev)
 	}
 
 	if (attr == &sysfs_attach) {
-		uint8_t		set_uuid[16];
+		uuid_t		set_uuid;
 
-		if (bch_parse_uuid(buf, set_uuid) < 16)
-			return -EINVAL;
+		v = uuid_parse(buf, &set_uuid);
+		if (v)
+			return v;
 
 		v = -ENOENT;
 		list_for_each_entry(c, &bch_cache_sets, list) {
-			v = bch_cached_dev_attach(dc, c, set_uuid);
+			v = bch_cached_dev_attach(dc, c, set_uuid.b);
 			if (!v)
 				return size;
 		}
diff --git a/drivers/md/bcache/util.c b/drivers/md/bcache/util.c
index 410d8cb49e50..f7b4b325e6c7 100644
--- a/drivers/md/bcache/util.c
+++ b/drivers/md/bcache/util.c
@@ -131,35 +131,6 @@ bool bch_is_zero(const char *p, size_t n)
 	return true;
 }
 
-int bch_parse_uuid(const char *s, char *uuid)
-{
-	size_t i, j, x;
-
-	memset(uuid, 0, 16);
-
-	for (i = 0, j = 0;
-	     i < strspn(s, "-0123456789:ABCDEFabcdef") && j < 32;
-	     i++) {
-		x = s[i] | 32;
-
-		switch (x) {
-		case '0'...'9':
-			x -= '0';
-			break;
-		case 'a'...'f':
-			x -= 'a' - 10;
-			break;
-		default:
-			continue;
-		}
-
-		if (!(j & 1))
-			x <<= 4;
-		uuid[j++ >> 1] |= x;
-	}
-	return i;
-}
-
 void bch_time_stats_update(struct time_stats *stats, uint64_t start_time)
 {
 	uint64_t now, duration, last;
diff --git a/drivers/md/bcache/util.h b/drivers/md/bcache/util.h
index f61ab1bada6c..50d7eac9da48 100644
--- a/drivers/md/bcache/util.h
+++ b/drivers/md/bcache/util.h
@@ -342,7 +342,6 @@ static inline int bch_strtoul_h(const char *cp, long *res)
 ssize_t bch_hprint(char *buf, int64_t v);
 
 bool bch_is_zero(const char *p, size_t n);
-int bch_parse_uuid(const char *s, char *uuid);
 
 struct time_stats {
 	spinlock_t	lock;
-- 
2.56.1

