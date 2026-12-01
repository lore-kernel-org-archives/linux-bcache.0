Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119686;
	b=g2uW8JFQLkbf22VHfmQY4MgphdA+fJploufoANXfRl74Y7zqYgztSB6zXkchc3HMPl/5
	 F+AyBfBjzYe07/mtyKbyBp5m/dPamlG10lkX4hkjfoBntAzgH2eTUhomNHDv7roRlWU3L
	 yxZxIezdnEPUU8SQy9S7J9zHKIVzIgYiNl0YaJISEhX0vimvd95Puh9gA7Sw55R0C4w/E
	 lds0EGqlX/4wxYmtWk5kMQgz57W0Tm+xmhJv+K49tG7NFTXVF5J4kMNWDXE+QG3Mk8d/q
	 F+60uJgs+xkHrChsWfZHst/MFLVN/ybvBflI4Hhz2F5DFvoGRoVAVCbmPuWL1gV2c5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119686;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:From:Mime-Version:
	 Content-Type:Received:To:Cc:X-Lms-Return-Path:References:Subject:
	 Message-Id:In-Reply-To:Date:X-Mailer:Content-Transfer-Encoding;
	bh=aN2J8v+YsYdjj4MA7cqj2qT6Mt3uPEXqOTB0q535pG4=;
	b=BGtS+5LbUu41BqGwDoK4KxYcrebjbsXM2l/9VAcWKXJ+jVsTZDudLW3/zQL4n4JFsygW
	 ndWQ1VCf0nmYGT7mqoVbAoVpdhVuS+6Vna1Kg+AOHYE89ZSTMnak4lHkyPoD65o0NUM9T
	 FFDm8v76GF15scHtet2c5LcRnc6q7KW7c4lqHkEu12smFojutD21K7PgEosx/CSrvd7HN
	 yDORXQl47qDTvEwYAqEfx5FwbGcBHmKq3HhR1o1/dQIVdVjLBsPcPLRqMX3urI+sB6DaE
	 OddemamnaAa/58a4kVbm9Q470TJOIRQy2pMMKXaMo+Hmvxvl2kJPvPojy4bEQC6bdRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=DG+l+vG1;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31933606A320
	for <linux-bcache@vger.kernel.org>; Tue,  1 Dec 2026 10:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31933606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=DG+l+vG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796119675;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=aN2J8v+YsYdjj4MA7cqj2qT6Mt3uPEXqOTB0q535pG4=;
 b=DG+l+vG1bdQa2KtErvuBvliw9ffZkhF7IPHJkwVPA6CNWvuTJZKbjzLjc7+TAPj1xT4uJj
 sKITHQJia22uZSkhqUU6ASqonbiJJZuzFTu2+KUUKfuB565bu/j2sLdd+/Lk3pfB/SWaWW
 GlQy8RymJ7OK0NNDdvNJPABJFRtDVTuwyYf0frL6xqITMldBzlYqKANxkMoVV3XTSRaEzU
 qRCcqAZosjIl5mcSw713WxTA2uVRxSncXj4KzOs/vahG4r3oJBlNuNcGkzFdyAKJTlDS2/
 We2oWfcSoU+b7nxuSEOtbBbWQVD7LSwYyLx3fXbWdCjgO/G4xJLVhVqqTbNDUg==
X-Original-From: Coly Li <colyli@fygo.io>
From: "Coly Li" <colyli@fygo.io>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Received: from smtpclient.apple ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 01 Dec 2026 10:07:53 +0000
To: "Ozgun Kultekin" <ozgunkultekin@gmail.com>
Cc: "Kent Overstreet" <kent.overstreet@linux.dev>, 
	<linux-bcache@vger.kernel.org>
X-Lms-Return-Path: <lba+26b0e9c7a+e036d4+vger.kernel.org+colyli@fygo.io>
References: <20261128033609.42213-1-ozgunkultekin@gmail.com> <cover.1796081695.git.ozgunkultekin@gmail.com>
Subject: Re: [PATCH v2 0/2] bcache: bound the btree node and uuid reads by their buffers
Message-Id: <D04BB10E-180A-4515-8C64-4B013CE02DBB@fygo.io>
In-Reply-To: <cover.1796081695.git.ozgunkultekin@gmail.com>
Date: Tue, 1 Dec 2026 18:07:41 +0800
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Content-Transfer-Encoding: quoted-printable

Hi Ozgun,

> 2026=E5=B9=B412=E6=9C=881=E6=97=A5 17:43=EF=BC=8COzgun Kultekin <ozgunkul=
tekin@gmail.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> bch_btree_node_read() and uuid_io() read KEY_SIZE() sectors of a key
> that comes from the journal into buffers of a fixed size, and nothing
> checks that the key fits.  These two patches add that check on the read
> side, one patch per read path.
>=20
> Coly, about your question on v1: bcache never writes such a key itself.
> Btree nodes are always written with c->btree_pages pages and the uuid
> bucket with meta_bucket_pages() pages, so a cache device that only this
> code has written is fine.  The bad size has to come from the disk, with
> a jset checksum that matches, so it is a device whose metadata was not

How can a corrupted jset with a match checksum?

> written by bcache or was changed later.  The jset checksum is a crc64
> that catches media errors, but it does not mean the fields are sane,
> and the kernel already validates these keys with
> __bch_btree_ptr_invalid() before it uses them.  That check just does
> not compare the size with the buffer the read goes into.
>=20

You don=E2=80=99t explain how can such condition happen in real life withou=
t
deliberately composed checksum with broken key size.

Thanks.

Coly Li


> With such a device, registration today reads past the node buffer
> (KASAN: slab-out-of-bounds in bch_bio_map() for the PTR_DEV >=3D 8 case).
> With these patches it fails with "btree node too big" or "bad uuid
> pointer" and nothing else changes.  Tested on v7.4-rc5 with KASAN in
> QEMU, with a normal cache device and with modified ones.  I can send
> the small script that makes the test images if that helps.
>=20
> Changes since v1:
> - Split into two patches, one for the btree node read and one for the
>  uuid read.
> - Dropped the __bch_btree_ptr_invalid() change in extents.c.  That
>  function also validates every btree pointer through
>  bch_btree_ptr_invalid(), so the change reached further than needed.
>  The checks in the read paths bound each read by its actual buffer and
>  bio, which also covers pointers with a device index >=3D
>  MAX_CACHES_PER_SET.
>=20
> v1: https://lore.kernel.org/linux-bcache/20261128033609.42213-1-ozgunkult=
ekin@gmail.com/
>=20
> Ozgun Kultekin (2):
>  bcache: check the btree node size before reading it
>  bcache: check the uuid bucket size before reading it
>=20
> drivers/md/bcache/btree.c | 13 +++++++++++++
> drivers/md/bcache/super.c |  4 +++-
> 2 files changed, 16 insertions(+), 1 deletion(-)
>=20
> --=20
> 2.39.5
>
