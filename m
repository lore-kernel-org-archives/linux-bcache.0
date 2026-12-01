Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118202;
	b=BPLFfsOGpGngrc8MBO/IWhW/LTUz2ZZ8J3LeufyA1g7NoEAD2BLAio21QmR/bgqoU14F
	 5NbIJtKzigyHUUC3Om3EGgG4ybrgjS8suUZsdxuxKlCYMPq0VHwCIte70dmzFOzXsCa6y
	 vAykPwHGr7Lw4ve02ymLzUEgbnUiTlfjYOV1/pf1AupQa37EUXL45FQgjmXI0P6UHv7Gh
	 2b7J6DwWpnPa/uoie+54GmK0iHy1cg8AFioF5wa0f+wxOVlw0mhd+rYqm3CnlhEEKL3sm
	 ZgY3j//nDP14sWOE+6AxYlDshIdeGSgCHgCMORK8O7Qg1gBR882rHZw62scp2342rpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
	b=jSir5XH8HH7uW+vgp7w5NbZoDwJhFS+mcTk/4Hmg7n9tGMFbKVivqSmi1yTJpc7WmGqk
	 5poeJFozZQIcAWIYEP+ucA+ZGDOHOujGQ8D6jt5CYcKxqfDP1Ey8+t2jMjWLlHjjNeOqG
	 K4miY2Qz60zaWlOVtuh68E07KPoLxloy3vH+cTe2ehOkgfvQqQoIWHtG2EwIkRt+5ibi2
	 nf5Yr+Y4Lnzg0df5IY30OAmISpmuUgAZiRofyDcfSvJE/lrUmGXfMKEXUKFbPvLDCWgBQ
	 Tb417JjiM+yzqj0UyUFclGAtzvnntuJW6h8rl2YH72Ws4doKIEuVWvPvg94Wuc82xgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FRjoT/mo";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A262B606A329
	for <linux-bcache@vger.kernel.org>; Tue,  1 Dec 2026 09:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A262B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRjoT/mo
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11341081eec.0
        for <linux-bcache@vger.kernel.org>; Tue, 01 Dec 2026 01:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118201; x=1796723001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
        b=FRjoT/molRDBGcGwVuGavScpgIQtHJbe7B3Hx+I4B4QEQArASg7a3sd/SC9fQPw1mJ
         ApoJfHBIejUbisq+IINlwB4C/fO14NPw7HSdFl+p7d7rQpYXC2IwfVxE+uhLMQUVgzT2
         9argd5fi4n3Z12O6A14/OguFEuJJaNNL5ymxXQrlyUuw4mom/R0DQliFp+SDkcleKiUJ
         aGqKKTGFyMldfnJPN+UCXSW4QxZ1DpkuemRrUrTw1zMuMKAam8I9jb/+wLPAtyg7/Q91
         FPaBllvkoseR/bXTrwyqf7a7YqDAg8tm/EJBRfL+3K0vL22C62hWCs3VNgaiFj0hZNUk
         DmNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118201; x=1796723001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OL8qo4FaP9nfItncclpYKKZ8IaoBx6sQtOxKFw77oQ=;
        b=adMY+aJPw45SIHDB31Ct2nyGUmu9wgHKsxXhtA70svzjzV6Cm8Fka3iadgHvkiuKEu
         CQ2D4HKjJuEIoLRQUKCriprQHgs7NpFTrxP7kUhj9xhWlaNpTqojhTHq+ZzWKRywtEBd
         uQGs2lMQXF+4nxpS2aFqu7uy9DCLlYCUPwPYy9g1/6q3wIbOBe3wLmIQAq1wSOAsaOqV
         RFbZw8l5x9Ye+rMeNwuWcNiZ97v3/s+p3OTrEKuNT79nBFklKYFPhPmB9ZojgPVIrgao
         g6qEBH7P33nyiTxzuheTJgven3UCQOFy/WZ+7dVTHhvJsFbnB1gJrjgj7Dniycax7ASP
         aSrg==
X-Gm-Message-State: APuU4Z/nt14lvPztH31jW8MJoJalSkYJbNQpzJkSV+wknI7D7tGnrykD
	oGKFo/KRNgpd7XOBlOFOI9T1ENtAbGpdMUawkubQl7ehSAgr2PStET5l
X-Gm-Gg: AZFdTZdzLm/CRNWCHJD5xo8eVTSq+omjwqETu2BfvJ/mVpi3gFhozfBGICAkIWJZN3J
	HeMkaGSxp48kw7ul0ArhKESuPw/jUun4QH2yr4ZVLEpfYlssN74B9l0TGlWnrEGjDIMNmz0Ygyq
	70Y6R3aTXWPYVk5gfPc46ZmczJ3U5lb8xiwVYBEGgicOKWm8OSI1/RAaHANItqge9Qzwlmyogfa
	brJf+FqR2hCkYDxr1bJn13oYhLuA36mg4KGiEZVG2Pcr2zoTrYmyxiS+TiAkryU2KUbqYlXnky5
	vcuUKgih8pECfmeGs6rGzqa+NhLdCVAQTC3UJCSmaxelUM3mtwzUf9oZ65GFlpp8z7Ra9QL1eYQ
	gSAKW9fStSuOrD7XSl8q1YhWgAuVaWnNKdv1vFrzlapCcPXErY3M7C8p8E77FifyVfbTfLtu4ax
	2MLxIf8WScqPP07umwgkEQ/Yx5LedYJcMNhTXpRMkqP2RZIFU3QD4wOO765CKsIUJFgVQockaiN
	4yhjDXhMxrMm8uIKUrV+IMhFyCDDOPkxcZFvzBhsOw7ehI2WR2FLI/eHMRpku9F7PSRSithlHNq
	+kd2dBkPVydCJNcdskqL/PF/sP1qRFXtbbchFn38UibhMwbBljK4FrwtNoUbfblJHYYDH+0q9nN
	VLXqwsKKdJLGPn164pLMneveru6N6
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id 5a478bee46e88-386b9500827mr25107368eec.38.1796118200881;
        Tue, 01 Dec 2026 01:43:20 -0800 (PST)
Received: from localhost.localdomain ([2601:646:4300:d042:f49c:45c4:c676:a80f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm49142650eec.2.2026.12.01.01.43.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 01:43:20 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	Ozgun Kultekin <ozgunkultekin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] bcache: check the btree node size before reading it
Date: Tue,  1 Dec 2026 01:43:15 -0800
Message-ID: <f18691b28b1b51b8add180e6f80cd79ec710eb89.1796081695.git.ozgunkultekin@gmail.com>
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

bch_btree_node_read() sets the bio size to KEY_SIZE(&b->key) << 9 and
maps it onto the node buffer, which holds PAGE_SECTORS <<
b->keys.page_order sectors.  The bio itself has meta_bucket_pages()
bvecs.  Nothing checks that the key fits in either of them.

page_order comes from btree_order(), which is ilog2() of the key size in
pages and so rounds down.  A key whose size is not a power of two pages
is up to twice the size of the buffer.  __bch_btree_ptr_invalid() only
limits KEY_SIZE() to the bucket size for pointers with a device index
below MAX_CACHES_PER_SET, while the read always goes to c->cache.  So a
bad size in the btree root key in the journal, or in a pointer in a
parent node, makes the read run past the node buffer, and
bch_bio_map() can run past the bvecs of the bbio.  This happens before
the node checksum is checked.

Fail the read with a cache set error if the key is larger than the node
buffer or the bio.  Nodes that bcache writes are c->btree_pages pages,
which always fits both, so they are not affected.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 drivers/md/bcache/btree.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/md/bcache/btree.c b/drivers/md/bcache/btree.c
index 27a129d47d0a..86bf08b3e6de 100644
--- a/drivers/md/bcache/btree.c
+++ b/drivers/md/bcache/btree.c
@@ -248,6 +248,19 @@ static void bch_btree_node_read(struct btree *b)
 
 	trace_bcache_btree_read(b);
 
+	/*
+	 * KEY_SIZE() comes from disk.  Don't read more than the node buffer
+	 * or the bio can hold.
+	 */
+	if (KEY_SIZE(&b->key) > PAGE_SECTORS << b->keys.page_order ||
+	    KEY_SIZE(&b->key) > meta_bucket_pages(&b->c->cache->sb) * PAGE_SECTORS) {
+		set_btree_node_io_error(b);
+		bch_cache_set_error(b->c, "btree node too big at bucket %zu: %llu sectors",
+				    PTR_BUCKET_NR(b->c, &b->key, 0),
+				    KEY_SIZE(&b->key));
+		return;
+	}
+
 	closure_init_stack(&cl);
 
 	bio = bch_bbio_alloc(b->c);
-- 
2.39.5

