Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339049;
	b=U5QsBe256nxAlGYhAOdjv81hCsCH8fd5SJGQIHy9Bd8jdZjA1zcTHm1PrGQ04RN79g5q
	 knQvVcL4fwUvPJn4WtBxW1+9iFwja2PKTyYLf7SGwBcW3pU4EagZjY98ehCe+WlmidW+G
	 ZCFJuGU96hUhjoii0LQvCvPDFrw81Of0OGzWIQU3iWiAWN1FYa8A9bs8Va+wnWxBJ9Tc7
	 XB2TlaHqnszqwC6zVkCK2ZXelHLG0TZY0s4oodf7GpUJjomrIlOTwaIKIvKh6y3r2PT+Y
	 rcueTzlbnR+Q3ktuFUlrFC6d1UZCyhySFnzIF2klUiIK6fb47943ABuyxV3srpjaaAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
	b=ERPVzNKSVdVlVz14aMq7PcWxdClYaruJ3F+Pnw0odga6+u1WNLzyU4es+Cgi+EVBhHCn
	 +udJu6qQSe3V0sE65vCPYmwByfyycx1+E7NGTfbTe5F65NLOzG2kvaENqXghnBhSlib/M
	 5kd/tGVjwlcB3pMOqYeFGU4eMEZkM76HbEi2mBoA/r60nrdunDYN1WraLmAJDEXDLPPYA
	 I0wAYaijjaK6MR1SFxC/6lktptQrUraIj+WDNpXf8U7NRt3Ck2hB7tsHkQKBmdrQx8zXc
	 iopoB38AijSRRajqH2WhNyyUL8gt1oX9kHwuEWx1R2CvpJl6WvUn1CpWk0KNfR7utdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QfqCSsV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C31606A32C
	for <linux-bcache@vger.kernel.org>; Thu,  3 Dec 2026 23:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QfqCSsV/
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so72261cf.0
        for <linux-bcache@vger.kernel.org>; Thu, 03 Dec 2026 15:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339048; cv=none;
        d=google.com; s=arc-20260327;
        b=nnPpjV4bvcIPeCoTBMbGl5bYva/DBW6T2rtIRSPPHKD8/uduL1u033PSlAdpU5SZRO
         qjPGX39LzeOIaKPbuAczOyQUhDLm7mAkzW97rlG2DC+D5ZFQf89XLR7S01G5392PwQXI
         +2sJBOFKY7Pw28VKywRM3MndTCddjVmIlXA8BPqBqd1t4Eevfo5Og56a6CMgFC4CEOTO
         Z5vy/PP1G8alDmY+Ybvt9IUAUtEBPan4/9cQFirb8Td0y/HU9xGvbckfPaXaYBh/1r87
         F2WiM2PSLQu1qbUc+l2SqTjO4BwVYHGkY55r9Ob5iNUqsaeHrb97QRvy7K6str8gMtai
         ZpfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        fh=XiHIarGwdrlHyk8qYXxUAbbaIIEWT5QsVuLF4ydUVbs=;
        b=DnrAtIeYS01JJa3xVg1hDCHVvQkgJWqRVhJFxQuAHj8p/4p5wCnXMaofVgI9Ps4N1U
         1T7j6IcZUfe5drcJddzrwypV/+6+nW9R/M5y3XD4lZup6PYofK14Es1OsDaqKXzp5QXq
         //ap2Tccx/gCC8bXoDeaEMe+2yJUPI4aHxMnrnFCMd3zrM4toaZ/Dlxv9Am/Hef9GxSr
         2Zj+nzM9/tLrGqHWakUdznv0/kphxJXvScnRoTlqkdTEdZ+foO317F+fUPuicX2nAQKp
         3Ez1lu7pEmrirrkpw/Z+IMxT9swv6qUZtPXzZISP7zKO8SS2r3Pyk93DdWXxJT8L9ml6
         VHuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796339048; x=1796943848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        b=QfqCSsV/tW9qEG3kBGbVqh6Dfl+BbpL7kigE0LTBUMKbaLIGtrYf0zk3+pJPFVficJ
         +w8er39wvQrdA+HhkhQWExWukLmZn03RWwlBwOAMyBXZtj/9yG2QuqW+PGPY5RrRNWkY
         1pKP0xLIbccsHvhdNgYl9NTERD1kuZ9SzQtvUItrCjVapvKhm+/KkJU1lrXX3Hhwcw+K
         s1z24ztMXPqwro8WMN+tyWmg8GZMU5UBYt7LXZVFc0IVaKMxiZ+T5cIhFxY8yyyUZiWC
         j61PXP6U7YeY4vFIXU515gPENXBNf5BGF3/CwUrsDpQltMlkCxU8bxXwM/kKlx4EcppE
         VBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339048; x=1796943848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        b=RdW8PTlNFziBPztHq6ZiT26gIWs3lj7hknmaG/ngHf97qlSr7+SUTFVE5lZ5jey9wf
         ftXDeCpqpwgDkPKdvc17Mj5IxNBGuZUH3woL/O3lhbtppZnhPFmiImVFffTcbrW/ZQdF
         H35iE1zCH54pEx53EJzfE4vzMHGKPGzd7p8zWJ/tK3PYJrYSyKMF406w9dUCz7tVebYi
         GkRJzAa/95HfzdO69Q4JdwGvzZfdAAtgFU5oMqNV6mo4YzBAe9b0S/aR8U6vYg5sutb3
         nbUumMwMLcL4AHWS5Hklw99uI3OnRlQyKFcLq/QnejexcA1pg+YQx09EC2CSNoxqREuY
         gXCQ==
X-Forwarded-Encrypted: i=1; AL+hErEp/ibUm+UbDIIz2kAEfe49tZH0NMhUN7VWTxYKo9QK0PuObQb78vovBbVk9R1S/FZ/xtixMaSaUIVis2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hPrrWGwPMw9JWE99tt0arEC+ufrwB8fytjP/oBD7UWsv9GBMT
	ULg8rxhB480Y/o9pCbFwj1JEpDq5ByRBbNObt/5/cZkAMK/5EHv2Q8Dm4AHNFGkABDWc338UKn1
	aNvPb8hJWiBdEVzfrV3yex10RKWUs2/XZoLUcBblN
X-Gm-Gg: AZFdTZeI275R4z+0X/Qf0vmHsdSsH3v2kkOpOODtvwZ2hOwe7BQWuPKeFMoxOvzBEky
	SKZFfKg6k1C5zAj4oZGKp3uzQOByjgYX16c+nTnptw4IJYE0MxM5GKQ1TJNmKhnfv+tNHTV4lYm
	ZQkf/fmf4YkZdy6F8+5QpGtXuuH17lw8xE7IigLVDjRUDvj53j7zCY5QKNsOELxxS2Ifjc5KN+1
	Fm2E5H2bMsAwkoXBAPDskXBse1nUIizuesjDKlcb2JPt8iaNoAcZ2Qskl2aC9PsSTpMS+W2VgdE
	gnqVkg2oCqmj6bpLp1cUgd3SlcinF+xXC86FmAT/m+dR0lT4ZQzrsF5kkaLAz9b1N/J+Bt1YakE
	BjOXaTgbAIMhNerJz1VEP8UdRH/sFQjAhX11YmD7xTkNv+d7naJ4SpqrTDTOPqJHHihPD
X-Received: by 2002:a05:622a:c09:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e36f7ef33mr1462731cf.30.1796339047645; Thu, 03 Dec 2026
 15:04:07 -0800 (PST)
X-Mailing-List: linux-bcache@vger.kernel.org
List-Id: <linux-bcache.vger.kernel.org>
List-Post: <mailto:linux-bcache@vger.kernel.org>
List-Help: <mailto:linux-bcache+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcache+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcache+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcache+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103070407.1211071-1-robertpang@google.com> <axGGeIf7cRdA8eAT@studio.local>
In-Reply-To: <axGGeIf7cRdA8eAT@studio.local>
From: Robert Pang <robertpang@google.com>
Date: Thu, 3 Dec 2026 15:03:56 -0800
X-Gm-Features: Aa3M54rk6LaH7D64k2iRXlVFnZtcgTM0ZvagILSTIbJN2qCAl-A4JMDx189py38
Message-ID: <CAJhEC04w6tODJ4ddVSmvHijkrkzFQ9_o2GFqeWaqLpkqUauq6g@mail.gmail.com>
Subject: Re: [PATCH] bcache: fix available bucket accounting in bucket allocation
To: Coly Li <colyli@fygo.io>
Cc: kent.overstreet@linux.dev, linux-bcache@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Coly

Thank you for your review. Please see my comments and question below.

On Thu, Dec 3, 2026 at 7:15=E2=80=AFAM Coly Li <colyli@fygo.io> wrote:
>
> Hi Robert,
>
> NACK this patch. Let me explain inline.
>
> On Mon, Nov 02, 2026 at 11:04:06PM +0800, Robert Pang wrote:
> > In bch_bucket_alloc(), a cache set's avail_nbuckets is decremented when=
ever a
> > bucket is allocated, assuming that the bucket becomes unavailable once
> > allocated. However, when a bucket is allocated but the GC mark is unset=
 or
> > reclaimable, it is available still. This false counter decrement leads =
to an
> > inflated in-use measurement, which triggers cache bypasses once CUTOFF_=
CACHE_ADD
> > is reached, persisting until the next garbage collection cycle.
> >
> > Fix this by ensuring avail_nbuckets is only decremented when the alloca=
ted
> > bucket is already marked and not in the GC_MARK_RECLAIMABLE state.
> >
> > Signed-off-by: Robert Pang <robertpang@google.com>
> > ---
> >  drivers/md/bcache/alloc.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/md/bcache/alloc.c b/drivers/md/bcache/alloc.c
> > index 3ec240ec685d..2d0cb9b414ac 100644
> > --- a/drivers/md/bcache/alloc.c
> > +++ b/drivers/md/bcache/alloc.c
> > @@ -446,7 +446,8 @@ long bch_bucket_alloc(struct cache *ca, unsigned in=
t reserve, bool wait)
> >               b->prio =3D INITIAL_PRIO;
> >       }
> >
> > -     if (ca->set->avail_nbuckets > 0) {
> > +     if (ca->set->avail_nbuckets > 0 &&
> > +         GC_MARK(b) && GC_MARK(b) !=3D GC_MARK_RECLAIMABLE) {
>               ca->set->avail_nbuckets--;
>               bch_update_bucket_in_use(ca->set, &ca->set->gc_stats);
>       }
>
> An allocated bucket can still have GC_MARK(b) as GC_MARK_RECLAIMABLE.
> Because current bcache code permits a bucket to be reused (if b->pin
> is 0) before gc thread finishes whole garbage collection procedure.
> In this case, the condition
>         'GC_MARK(b) && GC_MARK(b) !=3D GC_MARK_RECLAIMABLE)'
> will be false, so a bucket allocated but avail_nbuckets counter isn't
> decreased.

I've been digging into the bcache allocation path and noticed we don't
have any explicit documentation on avail_nbuckets in bcache.h.

To map out its actual behavior, I traced how the field is handled
across different functions. Below, I see it is reset and rebuilt like
this:

bch_btree_gc_finish():

c->avail_nbuckets =3D 0;
for_each_bucket(b, ca) {
  if (atomic_read(&b->pin))
    continue;

  BUG_ON(!GC_MARK(b) && GC_SECTORS_USED(b));
  if (!GC_MARK(b) || GC_MARK(b) =3D=3D GC_MARK_RECLAIMABLE)
    c->avail_nbuckets++;
}

And below, it is used to calculate dirty buckets:

__update_writeback_rate():

int64_t dirty_buckets =3D c->nbuckets - c->avail_nbuckets;

Looking at these two pieces together, my takeaway is that
avail_nbuckets is meant to track buckets that are materially
available=E2=80=94meaning both completely free buckets (!GC_MARK) and those
that are allocated but reclaimable (not dirty and not holding
metadata).

The issue I'm seeing is that the way we decrement avail_nbuckets in
bch_bucket_alloc() can drift and get out of sync with this definition.
I wanted to run my analysis by you. Does this interpretation of
avail_nbuckets and therefore the proposed patch match its intent?

> >               ca->set->avail_nbuckets--;
> >               bch_update_bucket_in_use(ca->set, &ca->set->gc_stats);
> >       }

Best regards
Robert Pang
