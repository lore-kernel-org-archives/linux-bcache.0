Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398666;
	b=f5nJkv8P9WtpXajqpFamIZli/y2XQ87QjKKNMzbreb76E/rMIHrw3NiJtUrIcn2H5Xm9
	 S17qVp5BxYSQEWfeVhTZs/9sQCVnfYzQx07Bde2zIBZcQMBP1oFy4okZVXGN7BX8zDKNc
	 OJIwfpK+AT1WaXo2UZ2vfBDJNazS5fRpMZq0p/GHUC+aha4bzDw1CsL736rOyebodtq9B
	 Td/eZY/K6ixyBCPt6ikzK8p2ccK8XMCysQvtCcH2mHC1kOH4U6eW+0znCbKLu0zr3DeMA
	 Gv2eV9e2wOTN4uBR6fcJ5yqHyywQG1dajpyqhQpEjRpuyopvb8/cuqfMcoKV34iIEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398666;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ZtdpYeNr6iQ23kXYT6cytaGB/kIo3M3u8sw3BEw2uQg=;
	b=uHo9Goa4OQZ8u9OR8gcQYNDl7+IkTDOMcxYJbmGRY/A1D+AAH63uDbvEJopfWBoCBEmS
	 VFMRyy5FiCYzbX/6m9D+vCHkCPZ2NDxb6dgGHUiwq7fG49aHJHoHmeX2t3wTvN+4Huo9K
	 WMQre3Z/QFwg8TZtLXfQKoZMDmHx1CTmhGhVC758mhWfKIJ8JMBV9Ifz/MTay4Eo3Y2NT
	 eTe4Lb1XgvQBkOBcHd4iRRvhUquJ5RdoHhcpuuTSsQsC62XTIaTIp96yrimsNPj/kKWtb
	 sor+LGAeGCuEWuLcyessqcH19GFVk9YDc6xfjzU9TxFXsarWJ6hUm60WuVKsrx9oJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762E9606A32C;
	Wed, 16 Dec 2026 05:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06EDB1F01565;
	Wed, 16 Dec 2026 05:24:24 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 9/9] md: bcache: fix typo "idel" in comment
Date: Wed, 16 Dec 2026 13:23:37 +0800
Message-ID: <20261216052337.72729-10-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216052337.72729-1-colyli@fygo.io>
References: <20261216052337.72729-1-colyli@fygo.io>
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

From: Hemanth Selam <hemanth.selam@gmail.com>

Correct "idel" to "idle", reported by scripts/checkpatch.pl using the
misspelling list in scripts/spelling.txt.  Only touches comments, no code
changes.

Signed-off-by: Hemanth Selam <hemanth.selam@gmail.com>
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/writeback.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
index 5fbad18372da..d745d5668fc4 100644
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -161,11 +161,11 @@ static void __update_writeback_rate(struct cached_dev *dc)
 static bool idle_counter_exceeded(struct cache_set *c)
 {
 	int counter, dev_nr;
 
 	/*
-	 * If c->idle_counter is overflow (idel for really long time),
+	 * If c->idle_counter is overflow (idle for really long time),
 	 * reset as 0 and not set maximum rate this time for code
 	 * simplicity.
 	 */
 	counter = atomic_inc_return(&c->idle_counter);
 	if (counter <= 0) {
-- 
2.47.3

