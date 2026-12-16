Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398662;
	b=3/lJgg9Gj5SW1ruB8az/I4/w8SEAj5doIEnuGlBd0RR7LIT2VOrIn5vsW5iaokJED6/3
	 1CLqvwtTmlj8zJbhAKlL4zxF/CvEc5/mCBTX30mK92fXi3o+8PuMQvWA9Gk4nSEiv7dvH
	 CHbNriEEBYUhXgshAgLZ5ctipPZskhYVL5qPqu3yofxn4UHqpREclB9FeYmH9JkE0LO33
	 AswYCxfEJEq8qOJ+DscI/A6sWaxFUE2GN0eST6u/e6Z24lZNMNv5oNBsXA8qL50PAEjmk
	 mzO3doM5S9Esgc1G8+Q1Y97pUXW9+doYtsN1x0/J/9H4hEeGBhRemgJzpTAzx6rBkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398662;
	h=Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=zaBYglH12HRIao0gWWW1JZRwhZKUngj46edLqKlE27Y=;
	b=Iv4z4wnwLqylJx/lCAAalpAWaHumqEul3M8RAq9E9Hun8yH/liY8BIn2xhLvTXBpWOmT
	 SpQjZYgyV71pZTVb7F6wMWMG0vqPPeUoe2D+n9K1NWzSWIjyJgRPbI0ybDiSGr2VTHFPi
	 s33onPWf9rybWcoMXbqV8xU5HWGFeBYdJLvMB1Faf+4T+cAxzkCOgymZLylvDVcHrOXXm
	 zpCr5ki7sxHtd9iqHrKm3pRzzd6w1o2Vt/l9DURHMy5pWM2FzUsFPoxnFSYyNp/Z8eHGQ
	 g5Z8QR4Dx5Pzj/Oipn9wvGQUggxcW+pEqCmeA4xntcoC57Cd7H4nn5crtU3xKVGCKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC88606A31D;
	Wed, 16 Dec 2026 05:24:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628B81F01562;
	Wed, 16 Dec 2026 05:24:20 +0000 (UTC)
From: colyli@fygo.io
To: axboe@kernel.dk
Cc: linux-bcache@vger.kernel.org,
	linux-block@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	Coly Li <colyli@fygo.io>
Subject: [PATCH 7/9] bcache: fix kernel-doc warning on CLOSURE_CALLBACK
Date: Wed, 16 Dec 2026 13:23:35 +0800
Message-ID: <20261216052337.72729-8-colyli@fygo.io>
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

From: Rosen Penev <rosenp@gmail.com>

bch_data_insert() is defined through the CLOSURE_CALLBACK() macro, which
kernel-doc cannot see through, so the kernel-doc comment above it
produces:

  request.c:308 function parameter 'bch_data_insert' not described in 'CLOSURE_CALLBACK'
  request.c:308 expecting prototype for bch_data_insert(). Prototype was for CLOSURE_CALLBACK() instead

Turn it into a regular block comment, and drop the @cl line along
with the kernel-doc markup.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Coly Li <colyli@fygo.io>
---
 drivers/md/bcache/request.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/md/bcache/request.c b/drivers/md/bcache/request.c
index 3fa3b13a410f..e7f097346d64 100644
--- a/drivers/md/bcache/request.c
+++ b/drivers/md/bcache/request.c
@@ -283,13 +283,12 @@ static CLOSURE_CALLBACK(bch_data_insert_start)
 		else
 			closure_return(cl);
 	}
 }
 
-/**
+/*
  * bch_data_insert - stick some data in the cache
- * @cl: closure pointer.
  *
  * This is the starting point for any data to end up in a cache device; it could
  * be from a normal write, or a writeback write, or a write to a flash only
  * volume - it's also used by the moving garbage collector to compact data in
  * mostly empty buckets.
-- 
2.47.3

