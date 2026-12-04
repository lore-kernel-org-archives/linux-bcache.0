Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345089;
	b=AHtqTCHmSGgrqa5XyHLdSj1F++0F6FFOH38ToegScI8dS9NY+iMDE0/usBxPY6bFL+Dl
	 vE4BpcIyj1NLpQRqyVzG6OhsgzBl81gAWg+yeaDDf/ux8bFDpPBRFZd5tWY7V6wcBAkgy
	 HjytUAF2FIA1z5ghhx98RHlG00eE4eF1Rc1FAVCYgwjtGyQUyk4qUb2T3q7Mvw4LaTJuF
	 okZy+C29vfvUe454V3wuEt5CG7R8lVjgdNCEt2wLyjBZYgF3D1QMuIoeFwyZW9hzxGLB0
	 3Oktdqs/9c1rn9TiiM/SKhcMIzdUyt0UXpNQCbgew6zPoiKbAHBKhTKcHWRBW5wNRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345089;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:Date:X-CM-SenderInfo;
	bh=YxemN5h8+Djt/+LeZmtv3ja+kQ2oGIxbj2kWEd2ssC4=;
	b=wHTXHlD9MXIIkq9mo0nYdboLywRqXnyPu7cbBpHmH1ghZLgLjtyK2gDyOFdNNOelUZcS
	 SNsBA5vU4Vx7Z/qUYY7XfdIrfWQI49vm/TPtVkn/GkTvXM+gKyQxPg00/wD3FAoYWZAto
	 5EL6Arf9wqepaZHIvab3O68MhLN/TU/lxAXILZodxv/ZSJmPejxnvSV3Nw82Gue4NArfp
	 FQjDUNCSK8eo1NeVxZgyCRqktNztQUTp/SzD/BkBiKudgZvtmt/4THLYfhWzSSHFEYqTx
	 HzT09oAXadNHtDxg5MQe331Worp8Ocd0bxGd5acyhNB3TIQjAad8kdF84+4y9AfqoGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=N5gbErK2;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568D1606A322;
	Fri,  4 Dec 2026 00:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 568D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=N5gbErK2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Message-ID:Content-Type:
	MIME-Version:Date; bh=YxemN5h8+Djt/+LeZmtv3ja+kQ2oGIxbj2kWEd2ssC
	4=; b=N5gbErK2s+BtlERFO9SI9i3VHXdIUoVJ/j0hJ3GgOJfgrSkjotVu1b8pQp
	wOGvP93qNKsJ75QdL8zGFG8eus8ElvLr38591QIaA94kKrG27kzGCrnqmF9fIf2s
	mhPTv2vApdDhDBQXBeo+rDKVZ7YwgmC6eXlvTB1lB5etYBkds=
From: Bilal Hashim <AeeSec@126.com>
To: Coly Li <colyli@fygo.io>
Cc: Kent Overstreet <kent.overstreet@linux.dev>, linux-bcache@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] bcache: wait for RCU grace period before rehashing btree node
In-Reply-To: <axGJjXXl8-OvB5P9@studio.local>
References: <179614284577.19856.1541329382006666124@126.com>
 <axGJjXXl8-OvB5P9@studio.local>
Message-ID: <179634506403.33844.7693480372006052259@126.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3BznoDBJrripeEg--.32073S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RtwIDUUUUU
Date: Fri, 4 Dec 2026 08:44:25 +0800 (CST)
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQmcN2sSDOn0-QAA3a

Hi Coly,

I'm a real person, sorry for the overly formal patch wording — I'm still
getting used to kernel mailing list conventions.

I ran into the hlist_del_init_rcu() / hlist_add_head_rcu() reuse in
mca_alloc() while reading through the btree cache path and tested the
change in QEMU with lockdep enabled. If synchronize_rcu() here isn't
acceptable due to latency or if there's a better way to handle this
in bcache, I'm happy to look into an alternative approach or drop it
based on your feedback.

Thanks,
Bilal

