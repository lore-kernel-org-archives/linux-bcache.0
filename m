Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118203;
	b=BiBCQXRSje8HozkCT3nsanPlCHbUr95vEeeo1YYNNydDAUCnArUNoSNaryYmt4rIqQ1v
	 7CH+Onx4T2qP46XDEUTh3/nw9mHb+zqLmo3rXPT7meD2fUzoBPCHsab3GcLz6hCKPC5wP
	 cxdK2nvNnoLN2JpcYq2D1OSLcMHlEcr0VR8zTYLFFs+Npi1x5zN1ySYfCAboIfn3aD3eE
	 Nf3YGeyowlQlFdas4sqO8TpoQZFWbX/CDefIzzl4YLjzD8rmSJV68/L6X4K4UIZJyfN9z
	 nzr6S6/KYCH9qCDDEOwCJlxPEaOeShvcDORRJq0CHWiE+NrLFD2fOLI2r9m5wMOzf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
	b=QRGO6rJttjlyTcbvBjUBMiCAvqLHuse9EiUc0NOuZkuLI/xEljNpahsIHzUKfI0qVN2K
	 +xQf7u616tDCTc3otDPtq1RobvUZVXyKqSDMM24IG8gmPT0AYr1/Omvg/+Ly1EtOVS1fv
	 ixPlWiMOzT733SCxRbfWrEkXS1MTejk0RdBChCEFUxtf9s3wPA0CaxgOihN319oL2VYYn
	 TXJe/uTtrmGlvgGZd9myciuryItHKiLYrdZ0RLxcQe4NF2lz+tGawByi/mhwAVl30JbMZ
	 Tv8xrTaijwmWhJkmftkGvOXtXXfPon8UuUGqcKjtOTurzDe1LoIQwii/WUAXJz693MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6jdEmoK;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A39606A329
	for <linux-bcache@vger.kernel.org>; Tue,  1 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A39606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6jdEmoK
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so5232529eec.1
        for <linux-bcache@vger.kernel.org>; Tue, 01 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118202; x=1796723002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
        b=n6jdEmoKU3tE0EDmEEPjBovCitzqUMeXZVMhimKE8k5d3OO8wrRNHkaO7T1dceiAqL
         6Dq6fiHQC/2ruM9/DPsjMjuH7Sj1lDRjGkH6PN9Ln7HI33TpwvhunoPaBz7rEtijbaPg
         TWpN87oBu7Nxy/nM/x/TKF2JZTpApRvYR48C9RH8pCuiaMlDjw8kgsTgpFmRpF7oMrmM
         o3Rc0fXRAWy7jsbrJCSCQfZmo1PPcYmOr4cJTWKkVhj79huqlB46vQhpvcP4ZHqDn3pC
         5oOeExChfLWEs4JoT9ftmc3VGRo8umffrYtp+Gj0NHrh8P3bNs33AYPG53oE5DCWPWws
         KhMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118202; x=1796723002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdVFfxe4Xq3EzAxLuIwVAzXUo/f/omufxD8gOmVxixM=;
        b=ePW5pMbsrfGJKuZqcyEGz07EJg2HxEDLc5YX0YKSIg8T6P0fxF88VUMXy+G9tBWqqY
         iolExiL15bUd8kPDWs2tk+t0nReKM9u4cnVKtCyGr8qSaxAWkJ6RY9F81lU/tl4Y+BQ7
         +FgsVXzYeEX8WhLh4ghOtbMpnGStL2+5+Z5mkaMCLdb1zH2tId62ot5CXcYF3usoEa84
         Aic+R21rDyZdJLLrJl2mYGvp8QmSF9L0oxCndsOC6eg5ugka9clp1pvPMi+QVbLuLXJ/
         QrHF/pm7Knnok/S5/EqfYXmZ/oV/PGxPuCSKvb6h0KcX5ur97+XUYqveF49fDm1vZ7Jn
         yPsg==
X-Gm-Message-State: APuU4Z/tRO3jxm4l87mlUvdBYabtwQbym6PyAa9PkG+2rmi6V41aJPNz
	wVTj2hwOt3G5RdU7pbXz5gKEKvXlQMGScw41py/1jPJzKRoM2cI9w9Yt
X-Gm-Gg: AZFdTZcf7xkYtnBoBZxecevJzC3XQaY6qOuaddtpyPJBG7bW8hhgJXlhnZxFy3GaRzw
	4mnIrHqYCMj5dM+AKt5n59Erj0EPm85SOsPhUGgLAojyYYGY4qyna5snC92fjg+/pOhtCLxdYlx
	lvXUb57DStFBcGKM048iBoLw/O9m/j4BPwfPc9a6aBRN9aeSGlnd3C2dyI/JdTMS9s+Se0I4wS5
	s8+rKG/mC69I4jXx2dY8U2EKp/xJznaBJbcc4BbfACfNG3HvlbsT8YOASSnYLLYokGs4/KLi1Qe
	Oz8oB39Ej7drHwuz4u7p6vquyWi7rntvSjHHu7k/Mr21rzRCkRTOpN7pjbesDGuFamto4+C58Q2
	DAl+IWYD7IIMEe5s0gjolh3ZjEjQNnPZiV67P1l0oDcAqceQjeU3dJx1LPcNtuHX8K6HapasqXw
	T33nRPzdnQnXKB7oeJxDtHs4/D3B0FMq0idMUNSAO3Q1TgOmUeVljM8Tpy9MsqL4SE69tcAupN7
	2slqBlbM3qF+cjvq2zayJaO5BhI4QO4dmCocNSIRJ2cIrOtXO89/VYEtE4BjKnrz9tbZ3X4elj4
	utsoMor6McfpoP2I2xWelGk2pZ1ajjTRDnbRwWYTKQd8RuFTarhhW4z5Gpho81AsF71krImw3h8
	gLr4G9PNHKkxhB6OdNgTdjmrigEf2
X-Received: by 2002:a05:7301:4284:b0:382:1aea:c21d with SMTP id 5a478bee46e88-3857191bcf7mr36550239eec.41.1796118201829;
        Tue, 01 Dec 2026 01:43:21 -0800 (PST)
Received: from localhost.localdomain ([2601:646:4300:d042:f49c:45c4:c676:a80f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm49142650eec.2.2026.12.01.01.43.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 01:43:21 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	Ozgun Kultekin <ozgunkultekin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] bcache: check the uuid bucket size before reading it
Date: Tue,  1 Dec 2026 01:43:16 -0800
Message-ID: <480f2f8de127b45f60c7baa1fcafce2f7656259a.1796081695.git.ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796081695.git.ozgunkultekin@gmail.com>
References: <20261128033609.42213-1-ozgunkultekin@gmail.com> <cover.1796081695.git.ozgunkultekin@gmail.com>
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

uuid_io() sets the bio size to KEY_SIZE(k) << 9 and maps it onto
c->uuids, which is meta_bucket_pages() pages.  The bio has the same
number of bvecs.

On read, the key is jset->uuid_bucket from the journal, and uuid_read()
only checks it with __bch_btree_ptr_invalid().  That limits KEY_SIZE()
to the bucket size, which can be larger than a meta bucket, and only
for pointers with a device index below MAX_CACHES_PER_SET.  A larger
key makes the read run past c->uuids, and bch_bio_map() past the bvecs
of the bbio.

Reject a uuid pointer larger than a meta bucket in uuid_read().  The
uuid key that __uuid_write() writes is exactly meta_bucket_pages() *
PAGE_SECTORS sectors, so it is not affected.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 drivers/md/bcache/super.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/super.c b/drivers/md/bcache/super.c
index 97d9adb0bf96..166e4f8fa7b8 100644
--- a/drivers/md/bcache/super.c
+++ b/drivers/md/bcache/super.c
@@ -458,7 +458,9 @@ static char *uuid_read(struct cache_set *c, struct jset *j, struct closure *cl)
 {
 	struct bkey *k = &j->uuid_bucket;
 
-	if (__bch_btree_ptr_invalid(c, k))
+	/* c->uuids and the bio hold one meta bucket */
+	if (__bch_btree_ptr_invalid(c, k) ||
+	    KEY_SIZE(k) > meta_bucket_pages(&c->cache->sb) * PAGE_SECTORS)
 		return "bad uuid pointer";
 
 	bkey_copy(&c->uuid_bucket, k);
-- 
2.39.5

