Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270581;
	b=i5/clcc2qWi89RAvjPCuXv8Y6WkYrL5Dst2+Fcp2td8ot6u0t54Vh6F8DjObJZ83RK2+
	 gB+Xw4VsYdaIlQxYp0rx24OwwDSFSBeKHLY7ohw7FqpzY9ENEcOVg9naA3kkqzXhJGs9K
	 MmZOMHjRgqoep4XKg6itbPKpblmINS6HKhLDKcbwDWmEz1YNb8TmUaRLN/m8Mj7lZaz3b
	 /uUECo9Rd+kPiPf0/Exv+ztHcxG0U9y+87DSSh/J8JO2kTvHse5kEnWLIruV9Aj02VOPb
	 jNeELqcqsYrRv20ZrO70HBBaPihT4iwNBl5E6dooZuwPCSquZFn6LezsWie5l6nnZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wQ35EzfU4vHOmLyDALP4otuG5kDPr9zGgAmXPleBrVg=;
	b=o9WDDkG4zFwZ52xsUhQMjQ0I1fCKSn6pXgi7P1abW/4H7P2UDZ1QmC8nYf/75RYc1R4p
	 cgWchUfa27zHAGoK85WV4zAPUAfoXnThj+yKIMU+u/bIbByvJtWRZ9jB+wFw1FuakPjSK
	 rtt2FurkDHI1XIwv/f+pDuyJv/yrmgsJMEKBu72TyDWkojrrubjNcp2tukxaapV2LUsNw
	 RoM3RbKjxmvJ+Vps8Ugi0LsT3WTKMg5XYtRuqKihGM+diHcWeqAvFO2v5YXWr92UVsgMm
	 ariMScYjsoo5uLozMlH4b1XN8n3qiKYBQSL3Lwnn240e72M16QP/Zb4GlGyq8lhS8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci1IvRp;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72653606A31F
	for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 17:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72653606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci1IvRp
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55abbe80d3so651201366b.3
        for <linux-bcache@vger.kernel.org>; Mon, 14 Dec 2026 09:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270579; x=1797875379; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQ35EzfU4vHOmLyDALP4otuG5kDPr9zGgAmXPleBrVg=;
        b=sci1IvRpbwDlL5LDwdtxkvrWHcRnB5NzwBBKfw+IPfzlCLvbpax82aX7U1ZUSTWOOJ
         93TAmwB+RGMZByuYwzgIiPR2UAH5fJrS9xRvd1avvihXitvrpaDGpRMoNB7r1VDCWcuI
         fXY/Z2KHUA5B/tL6+Cbi0m6uevE2DsP9Fw38/P07qpkdDrLMxRkcloq4L98JjJMfsjDO
         zvmSjHy5t5NMZCafNpJH62fBJJ4Y8Fdeov5YMhSoK1zQEeiYFyhbboNt1V2coQKo7Yx1
         AlO+Z3NJKVREH4lo4Y4j3nQPimVEdfGBBVQxFeGGC4JOOMcCfC3HMuGS+U9hNLls0KA9
         Tbjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270579; x=1797875379;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wQ35EzfU4vHOmLyDALP4otuG5kDPr9zGgAmXPleBrVg=;
        b=avevZ+f4JxGn+lVqS2/F6654lqmVjU3vOrgpM5Bdhy0TfZlE3s309i/QlCOt5ASdgD
         m5S/Hw+yTsiaL2Wlkactcez0IUoYdxYuTFa8arT7KedV9Z5hVtv0fceiRskQNLclF4J9
         TzdzAPUsAmNXsZta/40ze3Q+f60aI6SKOMNhXSXyFdQUP0CAmXln5XAcxtZMEiILBXC0
         hjurP73lc1qDa2Nh1FWiFQLIWDzUbpz4A6mguxGzcK+7ZDmmeT5r20Pi8kKap2BLY7Cb
         bVkO7E4VnjS5fZQ5mt3NyO3Vin8FA15mIRDfLGcAPUxJty5AtqyBugrPNClpmLFI4Whf
         74Lg==
X-Forwarded-Encrypted: i=1; AL+hErFHGya/2yCKbPGew/sq9eD4Gt7G97JUX0SPiSFQOLHUqTrmPywMBl+nu5b5tBS4AUlELEiq+YgrhH0u1C0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//IXu5SnxcvQVPj4vRynAxns1rTeYSIMnEfBoNJs/KuvqX1U7N
	XPC+R4pNcsgkpV1C9rrXWJoB2v1H9qLWRYvhhEA1CmOezVCcZM6srGhC
X-Gm-Gg: AZFdTZffZNmzYeXQVtoM5WQGJxM4NPIWXDrPrxZ0NspvOnBv2H8X13lxOSQnzLwQWDz
	nokyuw7jj4t9d4MF05HYJiKhKHxOvYlSF0sYrTcN2K1PXDv4ut3fekwZxKpXUo/Lse20Okl9itd
	/7WBQ4IaQPn9gMAovNDA4kizqbLCLTvsRRD8y7pNs4KR95UTB6v+KFWPOqksfuXmxcVVkysUlpv
	1UMB+NUfOqldVz7Lue/lQmThCrX4UVp3FnMn42Wb+pFMm9oOo/Id8Y1ae/4YGhS6T3TwziLwqLn
	zHGoqQ/oNGme20HecTKj8p8Qb0uAi2u3N/r1oXjkTZJkueXeIt32k3zFyu4U7cwQUaKIDf5gJly
	su7zVbZpydAlKGdqp0pT4xQNrziNpdC3dkkQnFhwvkLE/lUHldCCAhWGlAc6zFF15MnF37sb4Lk
	oUwf+2sI/3Ahr4ern3/JIBwOwtqF8HANmLL1lPdXMsScCs42DP9/zdIXoY8wZjAWKYzFBAe8xrk
	b7BoadXgvZPI382ZjPU7adffa64TJaIf1vxK7LqU4Os+93ZO/cvyk+enARIT9FGBoCPyjLkHPvx
	/2UeVnq5k3cbtj0dXyWVbd+rvpet0Qm4ruz5
X-Received: by 2002:a17:907:eb0e:b0:c55:f461:21f0 with SMTP id a640c23a62f3a-c55f4612bd6mr326497766b.30.1797270578733;
        Mon, 14 Dec 2026 09:49:38 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:38 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH 0/4] bcache: fix integer wraps in the congestion and
 writeback rate code
Date: Mon, 14 Dec 2026 18:49:25 +0100
Message-Id: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBBEf6Xs2WATgg3+inhItttmBVPZbUUo/
 XcTPb6ZebODkjApXLsdhN6svJQK9tQB5lhmMjxWBte7i3XWm4QRM5mJP6TGTd6HEMZ+GBCq8hL
 6FdW43f+sW3oQru2jLVJUMkliwdyiRXjmcn5GXUngOL48vHVhkAAAAA==
X-Change-ID: 20261214-bcache-fixes-2f44888d077c
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>, 
 Zhou Jifeng <zhoujifeng@kylinos.com.cn>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1535;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=D47DjdNVZR6MIaVMKiFbpLqwpFsj2l941IyVwbo2x7s=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBEOayoYlLfmT/NWJ4xcTyepWbNp6lh1hbmePx0dCSz3TtRtz70Yf3GMsi5O80r5IkdfxG1D8tk
 VPdpXdTe/tg0=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Four small fixes in the congestion and writeback rate code. Each one
applies alone. Patches 2-4 are for stable.

1. The fract_exp_two() comment gives the wrong maximum. Comment only.

2. A writeback rate sum above INT32_MAX wraps to a negative value, and
   the clamp gives the minimum rate. Coly found this overflow in review
   of the 2025 "low rate at the tail end of dirty data writeback" patch.

3. A congestion threshold above INT_MAX, which sysfs accepts, becomes
   negative after an (int) cast. Each cache I/O then counts as slow.

4. local_clock_us() is 32 bits and wraps every 73.3 minutes. One wrap
   after a slow I/O, bch_get_congested() sees that I/O as recent.
   Keep the times as u64. struct bbio stays 152 bytes.

Tested in QEMU on v7.4-rc7, also upgrading a bcache made on v7.4-rc7
and going back.

---
Torstein Eide (4):
      bcache: fix typo in the fract_exp_two() comment
      bcache: do not wrap a large writeback rate to the minimum
      bcache: compare the congestion threshold as unsigned
      bcache: keep the congestion times in 64 bits

 drivers/md/bcache/bcache.h    | 4 ++--
 drivers/md/bcache/io.c        | 8 ++++----
 drivers/md/bcache/request.c   | 3 ++-
 drivers/md/bcache/util.h      | 8 ++++----
 drivers/md/bcache/writeback.c | 4 ++--
 5 files changed, 14 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-bcache-fixes-2f44888d077c

Best regards,
--  
Torstein Eide <torsteine+linux@gmail.com>

