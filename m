Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398648;
	b=FPiq7C6uFqDmsEvwuia92YBoiGeRit5MpYL53DcI3IBZspOjAWA8Jnp5pHBXoJKOdo4z
	 GRUWJLn78Ybd3rwXbRW/jOzMC3BWLhQBDijyoDX/T4Us9N0mlbzZVNfO1UuwNNaS4ShB9
	 FJXJ75Fu8dNMYjFkSvyZGjLvB0mWIkDf2F9e2aHqBSKuS22vhQJNuxeQrEL/Txz1fz7TV
	 6KStYy7IXHqWaRX17sv37QncqNUaE/2CkzXjLhtoveNmz8F3rbs7a2EHDFsoEamjNV28S
	 7jCBZ+sRGvQn1PEPQNpvETrbHxIGADafmGAGrVYqFnDYBgnsmMwMChWlTCtmxH0HnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398648;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pkYtf54xqLaJm6x0FSFhjpZ3K+QISa00tojhXQHHtxg=;
	b=TUtin0IFHjWvxsVozlBNW7mL26AJT3da0zlwpuuLRAWVQrIMDaYC2b6V641lqFSS/jmm
	 iGlnUSicHRYmTs9RljULkfLqN3CZNcej0RD4JsOgoTvzrQWW4kvwDfYlwsnX3SEsf3MKt
	 P1JRsqBHxSIPL2U3k9XoxdEFQ9nNZVdab2El9EnJK69h4LqStWIknX+i29nZA43onbdD9
	 aIz5WbnibRdLnzo9hy0cSJ2HsJGLuXH/0JCTtTJpvX/PnsMN6pIHDRbj5lQMWbVvGoWu+
	 /LglcM9TGq9JqQn7kSKQvahT9x0CRW4T0olFrTarwXkj/2BAn4xXgDbpzPpwUQbgLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF17606A31D;
	Wed, 16 Dec 2026 05:24:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB5C1F01565;
	Wed, 16 Dec 2026 05:24:06 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 0/9] bcache fixes for Linux v7.5 (1st wave) 
Date: Wed, 16 Dec 2026 13:23:28 +0800
Message-ID: <20261216052337.72729-1-colyli@fygo.io>
X-Mailer: git-send-email 2.47.3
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

From: Coly Li <colyli@fygo.io>

Hi Jens,

This is the first wave of bcache fixes for Linux v7.5. This patch set
comes late because some of these fixes are posted quite close to the
v7.5 merge window.

It seems people start to use LLM to analyze bcache code, there are much
more patches posted out recently. After I review and test the new ones,
I will submit to you the next wave of bcache fixes.

In this series,
- Chen Fan fixes an important use-after-free issue in bcache
  initialization time for counting the dirty sectors, his fix inspires
  me to do a similar use-after-free issue in btree checking in bcache
  initialization time.
- Wale Zhang contributes a valuable fix for a very rare to reproduce
  deadlock-like issue, the issue is real and his fix is solid.
- Hyeonjun Hong and Praneeth Balasubramanian contribute 2 important and
  easy to review fixes.
- Hemanth Selam contributes a typo fix, and I want to have this in.
- The rested two fixes from me, one is to simply return and avoid
  unnecessary spinlock cost if current process already holds cannibalize
  lock. Another patch is a code cleanup change.

Please consider to take these fixes. Thanks in advance.

Best regards,

Coly Li
---

Chen Fan (1):
  bcache: fix use-after-free when waiting for dirty-init threads

Coly Li (3):
  bcache: fix use-after-free when waiting for btree check threads
  bcache: move dirty-init state private to writeback.c
  bcache: skip cannibalize spinlock on recursive acquire

Hemanth Selam (1):
  md: bcache: fix typo "idel" in comment

Hyeonjun Hong (1):
  bcache: fix out-of-bounds write in bch_data_verify()

Praneeth Balasubramanian (1):
  bcache: hold invalidate_lock while reading the superblock folio

Rosen Penev (1):
  bcache: fix kernel-doc warning on CLOSURE_CALLBACK

Wale Zhang (1):
  bcache: reserve a bucket generation for btree node freeing

 drivers/md/bcache/alloc.c     |  7 +++-
 drivers/md/bcache/btree.c     | 72 ++++++++++++++++++++++-------------
 drivers/md/bcache/btree.h     | 19 ---------
 drivers/md/bcache/debug.c     |  8 ++++
 drivers/md/bcache/request.c   |  3 +-
 drivers/md/bcache/super.c     |  2 +
 drivers/md/bcache/writeback.c | 52 +++++++++++++------------
 drivers/md/bcache/writeback.h | 19 ---------
 8 files changed, 89 insertions(+), 93 deletions(-)

-- 
2.47.3

