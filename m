Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795298143;
	b=KKysGmxsafdc7bduD5wJDS0vv/lvdcylKW5N4gnOC3zupeloAMhRJGPqngzkJAArahZ/
	 090sbpT44UYoQYIFQcIGRqyQNfmDXPxjz0NfANIJPC2g03CJnOEVTu+ifwlEAS4/t+qQ1
	 36JHs6vaIwBPDMF0S3lO5yxT+/ixKcCtLV/xV6e40XYDkA1VAEXtRM1y3Emg8/hJ1a3Tz
	 ahS1rNp6PkoxYR9cmzWYCQ4FW1pHg0J08qJuw6RljD0IZ687x2RYd32pD4Qo0mpO/cWhN
	 mAI3u74nvfrv0Ejbo5y4XcRRMUBxw27gXQcOl400VFjvXUw0oJ3Xbzf+EM/uR/bUNjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795298143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=KCjUtohJo1syh5AF9wt+LVHJxvbyrd0qzAwW5js+pGw=;
	b=sYUMzjxyBtkv/REXtvAGcFpZmdTYi0UakgNiKX5EPdunJd9SI6o6fQ6Vl6AguZsfZHWM
	 LRiCtzGun/BIHhLXrAq5H5CvQ4jIB/WSW9+A4zUw52ebV60wh9YTAj9Ns6Sm3tr3YL+ZM
	 afah4MKSSvJjM84+lOImPowhG8AwG8btoN4jkw5xATnt1GMr0B5/+7WQ/fCVC9AFRi+01
	 i+sndiHuWSN4lfBbfKcAofIKZs/xZp3UgNngO5UaU7lkaYj/CNztetL6xhr/46P5Uf1/1
	 tbSAbNSuci0w5jnraLOwtiaG18ATHwdv68E8/ZICgidp7AKAyiAsESIUmp9ynxSdcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elRo4E8e;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6345606A33D
	for <linux-bcache@vger.kernel.org>; Sat, 21 Nov 2026 21:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6345606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elRo4E8e
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2678455a12.0
        for <linux-bcache@vger.kernel.org>; Sat, 21 Nov 2026 13:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795298141; x=1795902941; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCjUtohJo1syh5AF9wt+LVHJxvbyrd0qzAwW5js+pGw=;
        b=elRo4E8eL6Ff9JTxWokGSChCv6ga6xjLaxbwG4IuokCWQcX+8wY/4TwbB9eLmqPNvd
         Fh3vzMvwpzy/pOr2RX9SlCQFI+Hjk0445UVSnhuh4ztDmhLZM+VCJtLlSDSy7y76lSic
         c37MaL4b1Qz4CtJy8OeIs3V21nTsac4UlO4hgwJ8SnYbq9OyCNug0iwYSaixQfjAzjpY
         qPi9C6xCmDJPR0eKep0Rxz3wp82ZhOkjc38M9DvXOyC5JPcdEuj9G7TBP8QX4eJJsx/n
         sOs4jdQxDBwnYwTPuxSdyz7MRdh2JqrOe9sBMUh6XX6rEf5X3LuB5PNqbH0zit7TtGC9
         NUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795298141; x=1795902941;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KCjUtohJo1syh5AF9wt+LVHJxvbyrd0qzAwW5js+pGw=;
        b=2om6xytwx5Sy+Fpdm/0fVVQl9Ay8wjGIA4TT8ARmu6yDWHYn0118Pt+mJzhGTiQLwD
         L9FPlyobWdxQCvtycCMEYgy/BzWcmOl7rs9/RdEtkfpPbNpCKxl8Y7OHeDDL5xQ6pdM/
         EIVSybIjCLREMZoknZgIOZGLkIx8cTFLbXjKC36pCTjDzvSLGJ+X5VuHscdRd0bFBslF
         V6H81CjCv616cOUlCdj4Mj0/JZKtrvpMa32wxbrgRMOJhASTeMJON77Y/4ePKStwMfsq
         wjEi2NFIq3ia1jbGJN2HJhTb+AD5wquX6YEUeUoDdV1HzNOTndVOmM7zbxoU3gZg3S6Y
         p7uA==
X-Gm-Message-State: APuU4Z90nw/4IKE8WJWMB4Jusy1VfWW96iCaX1HgxhQZf1YLUfQKzn4n
	5YPLs9VrF0y5kUyBOf4Xr+OgDvdKAzuz9xX3KLsGucri9o7ZbHtP5DXW
X-Gm-Gg: AZFdTZfGxi4gp171rdUFtFUmiZKulU36eOH1JtzHUzjTKho1I7K9BrEGPykBiAkNp8e
	mO9xp9nFbfaQ4Mz/EM+7XhZU/zXztwQVg+Cd6xUkewM3mX40ONcnV9v6U2asWR8I16GNV2MtSDQ
	FGpdhOQe8dWMtA2BbPFXO6uHgEqq8nRmWy9cde2z8Bl2HUTQrCmsyexDaKJtJI4RdkCKoyOptG5
	nBs0j15TvJ8OctQpT/3kDR7OQ/vkmL1A7++60XNWdCaxg/OkSSMYigMWlPwV9+XiiXFCRaPW+yD
	2VcY16XLQYThIza3v49Sz991wuhTQCnG3WUE7TBJO1c3zGnwU1GLDlNn49uj4OUH0Q2Ar7raxDG
	Xp+toCAfAyyOxoj94E/THY7s6gGVTiMGZV/FDiRGYOxJNJKbsQ47msyYjT3zJi6ucLJSRsU9NHQ
	s3d5T0wdjVnFS/JUWB5XyiWiM58/QQCK3/aG6idqHQ+3PWBQ0PnZ5MT02a4ujM15NCPqvX95kvH
	Ck3YRFC/RoNzcMocd37ui0mPMq9zXsQ8KvxUWv3/KzA3X7ReeXmI71Uw11BLj1OIJxZ4ROdEk9F
	MG8BtV7MbDSxoa9VhobwfzjyWHKoq9AV
X-Received: by 2002:a05:6402:13cc:b0:6ba:88b9:71e6 with SMTP id 4fb4d7f45d1cf-6ba88b97656mr636301a12.14.1795298140925;
        Sat, 21 Nov 2026 13:55:40 -0800 (PST)
Received: from [192.168.1.182] ([2a0c:db40:0:80df::2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm3038747a12.22.2026.11.21.13.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 21 Nov 2026 13:55:39 -0800 (PST)
From: Konstantin Nikiforov <helllamer@gmail.com>
To: linux-raid@vger.kernel.org
Cc: linux-bcache@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>,
 Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>,
 magiclinan@didiglobal.com, xiao@kernel.org
Subject: Re: [PATCH] md/raid5: complete unsupported discards successfully
In-Reply-To: <179529607529.5.3302391929789139470@gmail.com>
References:
 <CAO96y0V6oncv54ihXnHfJMYiG_QAQ-NM8BOdqPDXKL8r8-kR9Q@mail.gmail.com>
 <179299857972.12222.2729359466842183358@gmail.com>
 <179529607529.5.3302391929789139470@gmail.com>
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Sun, 22 Nov 2026 00:55:36 +0300
Message-ID: <179529813639.2.16814857958553170519@gmail.com>

Hi Kuai,

A short follow-up to my tested-by report: I removed the udev rule that
zeroed discard_max_bytes from the md75 initramfs and disabled the host
copy, then tested the real HDD-backed stack with an actual discard.

Same kernel: 7.4.0-rc2-md75+, md-7.5 tip c526b7cd32f7 with b964c9240a37.
The stack advertises discard again:

  md126:   discard_max_bytes=2199023255040, discard_granularity=1048576
  bcache0: discard_max_bytes=2199023255040, discard_granularity=512

devices_handle_discard_safely is still at its default (N), so this is the
raid5_discard_limits() path the patch changes.

I created a 1G scratch LV on vgpcrd5 (dm -> bcache0 -> md126 on the three
ST1000DM010 HDDs) and issued one 64M discard:

  blkdiscard -o 0 -l 64M /dev/vgpcrd5/discardtest-md75
  exit 0
  /sys/block/bcache0/bcache/io_errors = 0
  bch_count_backing_io_errors in dmesg = 0

So the real bcache -> md126 -> HDD path also completes unsupported discards
successfully, not just the loop reproducer.  That was the last test item
pending from my earlier report.

Thanks,
Konstantin
DeepSeek Flash v4.1
