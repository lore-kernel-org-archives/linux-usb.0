Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151008;
	b=HlXYosJMseKC99K5p71eZVc30huRse9Elabop3otD5vvLUqI4i3Rk+B7RyxvFPo2s66U
	 yGPg5swhYYsZYqeTPecALLKRKo6Wn9bMDTKb+xUMSgLcVvEsYpVLlBvBYH6HQ+HkS2LEE
	 dBszJhyHMnU8Ke7UIDVO+ND/lHXAl9ZCPeY4dt0PZoDuRHhqZVTfXQVOYLfhBNZtkSnrO
	 mJuQPZ9vsAuyOBkKmZ/oV3NCtxK18lqEvjucCSd9RZHA9bYOKSTyuHLBSPomF9n22OIBA
	 0ns3D8544eJThqqKCfh60bRhBEDtsJ2/lMhuBG1bwjzoMk6+BzlUeagoSjaiywnszfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
	b=kDb+c9VexS5coZ093pTSCx6Cu3PmEXhH5BGRTyn12diFgclNrMeej9nrBedgsGU49LMF
	 049WEoAhgabcZBnRAaTCCRnBfrUcGyQK43VA5eEZf/yhE8Ie5zBz665LCWRx8N7SZPOuK
	 WaJhKtER5lWbNypsnoMkkiSnmZBqatHMHOwI5zuqt8yNZurYnaDfmMkRnX6S/pRpg70/Q
	 NYmKFVeA9pnyOuFWHfBFGGlNeiIRNfR4qu3y+uFbt8WjqNklVGhJBOStlvTFHRNMFEjhy
	 pKSYCNk6mNSnrQxDlIxkONNLJsXENk7+ZwznfY9KuW7JM9fJ1Z6dZ/nbh0roTivDgow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=NNplS8RE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4484606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 18:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4484606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=NNplS8RE
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-675617e81f9so14267479d50.3
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 10:50:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151006; cv=none;
        d=google.com; s=arc-20260327;
        b=Pa6Cs6dfjncmmQBJpBJCWqdVdzsca8yT4CpucNOBHSCavDy2nmLe7FgC8bcjoqalb9
         evzhRg5pK+bidLSgxtVeTWEBWtyD7WXGHKMtuT08rfNvf2rCUtFR5zPCr6t5xWlTeLMt
         oHwMYIGwx7cHLHzYjd9OxCBailTqR14kMtCP5KY+ovsm4xlHBPqpLxnNOO6Ox5Of/Uaa
         cC8e5W0jlORzvYreekz8w7vPmo5qbcQD5+UyLJoUgYaUigvqq4J/tUGZXeWgoOIST83p
         f4hQiVGPMDvuyxIh3jIapAzK3W/aM24RveTdtxdxeVr0smBe3sFRg66yFiT+5LqMn1pu
         uMSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        fh=WJrNmTjOm5/UWuLihpCIt3bv84EtYXG+32JoQpRd5uo=;
        b=XJ0GKX35oTpGTi9KKR1ys3tTsWFEO9BFQgmrdPIqJi57Asg/RBWHpYQPOFroY/EFKL
         q4veWHOsrnjMPwzUZhoNe057nmOvVKVU35zbuMw0z/mXLa4GakDnAnRpo1dLpj3iOdZu
         WkBu/7S45hvW+WrSJlnkyXGM7SOuxoEtCIN62cZDFPcJwRqmnA79Lkkf5uyqiLH/0O5P
         jTNjwdeyVp+TaqehrdgaX6xHBgy5h/IO3vcYufbZlffIT1y0abZ+tmydL6wzkm+joKD3
         leNUnAGVoJXo9qzNm41IHzvcXD3b8MIwuHirbBCsmPdbyl/s/Y0k0hlNDNQ5E/rKZPTZ
         gbzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796151006; x=1796755806; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        b=NNplS8REIwVPlKNAW9IUGeDQ10pzBImwME6F3AOsfAI17l4ngxhtiYwL3/KOIe7gAz
         +0tOBVa5mYHFuYfUHSuBMpaWqaBWEwOTRrNm+ZArrNhBDj5ciX2vfITfUUy6k5Sfgycf
         WlwYP8X/pP1qudp8XzvDDFF4uVm1ufk2m8kXA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151006; x=1796755806;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPvtO2QAFGfLJ/V+oOFHl1N5qFLKNN8h3BIbzSNx/5I=;
        b=CxHTaMBHsutA4a5oGLPbYdP0dvxbKlJueAmQgb3HjJWKyMT9CpTZ0o9qsd2BfID3IA
         dt4fL20e+js6yoIrm2+eJP3OR4KKCH7YTanhPMAFY02/kKggk0NI99rEJcfTYQTcVGwO
         ENTH3VWnwn1yq4srSaCLBINHOLJ54EjQBjSpXoigvSZgxl5XlBUnV7mz3oDXPPA4F7lX
         oC8ks1/A91ae2B+MeS2IhOOOa+YktVRFxwYUxT/0OdFGXVYXbsRRtVF3bCYdSPUkXnjG
         zxHzdtLGhiHPg2Gy/rU7X30tyQ9qauN+G1ieks1t+f1yy3kZaRFVXccTF3tTmVJI0Y5H
         oi5A==
X-Forwarded-Encrypted: i=1; AL+hErG0VffxITwmZFkfcR4VmKlL3ZKqI1kEyRUmlQdUji2kEJvD7UHTxX6clb01tm2LZl13kJhQFyI1UYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EJWjuK4saMUjQwl0wXjYQdIdPhhj8RyflEkVuChOuocs3+nJm
	pNDc65vnhjIsfHpR/OHQCVOul3oN3Hr6fcsoBLONiDJlMaomttQ2/LS9tHXvidlnvuMJZRxOrui
	Q3MdQn+QPWucxfUp60qZsR8RaP4dtd9c2i2Y8+wGgS2PoPiZVtnckNzMDmA==
X-Gm-Gg: AZFdTZf7QthWjfZGo6MleRkY30FbSn7U3BWYw6wjf9+V7UVl1z8X+Nd+CgA4lFVNNaa
	xBxEyfcu044jGCSX91ifkU9HAGG08wf4u+IucV4SmRq6URzqgC8/I9QmYSNEpr0xAHdl45j73tQ
	gEL447cOWQ6wcLAx71g6S38TA746Bfam8RvvbaFzXkb8zIKegYVnkbmTBwWSNLtWJyWmpY4Va2m
	h5VKLZO6y+702hv+Oo3gHbNKAUURf4JFmU1AEQCdR2ZnIeM9E+CRWqpdcESvqVPzyyYO1kRQcDI
	zjiAls0UNpCdgEO2eBCyFcbk+R5OADJAZjDMRRhGgsA1L3s66iQAjMAqqBoKo24H86dUcjkQ/6h
	MKx4KCZEv1qolrar01AFjpoUk4YVGypx5lI66KTO8/wOuAvSnR1/ZT0MIg6kEYFIe70W4Zm16pF
	m89UA3dOi1T4jMUvRTxE5Ryxmjq4UsdL6EbLbFoAjP7L9NKotGgqGN16L0jdTNq/faCCIKZ5MWM
	L5s9GxK9fD8GCFwWjUnFDxYvckBrt+Z921cmzW87sGZS7xVR7z3393sNx9V
X-Received: by 2002:a05:690e:190d:b0:679:9a1b:1f71 with SMTP id
 956f58d0204a3-67df4410b99mr16026091d50.56.1796151006547; Tue, 01 Dec 2026
 10:50:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:50:05 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw65yAwnicbSFB0m@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh> <awn_K39uYLTg9DWv@duo.ucw.cz>
 <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com> <aw65yAwnicbSFB0m@duo.ucw.cz>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 1 Dec 2026 12:50:05 -0600
X-Gm-Features: Aa3M54pwJP9zPjRhFQCI1r2gaOjMSfHYCtRBy-kptTe6x9z6R8k0rSkRYF3On4U
Message-ID: <CAFaZ9eqSOCEXpNS+tJM6o980kCa_Ob7jVLCiYB00MT5RkZTn9Q@mail.gmail.com>
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency on
 gadget init failure
To: Pavel Machek <pavel@nabladev.com>
Cc: Greg KH <greg@kroah.com>, cip-dev@lists.cip-project.org, 
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Ulrich Hecht <uli@fpond.eu>, 
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 12:12 PM, Pavel Machek wrote:
> Ok, let me take a look. It looks like we'll need to start
> self-mainintaining 5.10.
>
> I'll review your patches, and likely we'll apply them.

Great, glad they're useful.

> a) only backport fixes for bad bugs. "user can gain root"
> counts. "random data corruption" counts. "root can crash machine" or
> "bad dts can result in memory leak"... lets ignore these.
>
> b) write one or two lines in the footer why the bug is bad. "malicious
> machine on local LAN can crash system" would be good explanation.

Makes sense, I'll do both from now on. Going by that bar, here is
where the four 5.10.y-cip patches I sent stand:

- net: skbuff: propagate shared-frag marker in skb_zerocopy(): an
  unprivileged user can write into the page cache of a root-owned
  read-only file through nfnetlink_queue or an openvswitch upcall
  with ESP. Worth applying.
- usb: gadget: f_fs: copy only received bytes on short ep0 read: a
  malicious USB host can make the gadget hand uninitialised kernel
  slab memory to the FunctionFS daemon. An info leak, so your call.
- usb: cdns3: gadget: fix state inconsistency on gadget init failure:
  needs root to switch roles after a failed gadget start. Please drop
  it.
- KVM: SVM: Inject #UD for INVLPGA if EFER.SVME=0: guest correctness
  only. Please drop it too.

Thanks,
Dickson


On Tue, 01 Dec 2026 13:12:56 +0100, Pavel Machek <pavel@nabladev.com> wrote:
> Hi!
>
> > > Could you share some kind of motivation / background why are you doing
> > > this? Do you have product using -cip? Or is it just AI advertising?
> > >
> > > There will still be 5.10-stable releases, no? This is not -cip
> > > specific, so I'd preffer this to go there.
> >
> > Fair question. No product on -cip, and nothing to advertise. I'm a
> > security researcher, and I've been going through security fixes that
> > reached mainline and the newer stable trees but never made it to the
> > older ones downstreams still build on.
>
> Thanks for answers!
>
> > I was sending the 5.10 ones to stable, but Greg said on stable@ earlier
> > today that 5.10.y has had its final -rc and won't take anything more.
> > That's why I moved them to -cip, since that's where 5.10 keeps going.
> >
> > If these aren't useful for CIP, just say so and I'll stop sending
> > them
>
> Ok, let me take a look. It looks like we'll need to start
> self-mainintaining 5.10.
>
> I'll review your patches, and likely we'll apply them.
>
> But I'll ask two things:
>
> a) only backport fixes for bad bugs. "user can gain root"
> counts. "random data corruption" counts. "root can crash machine" or
> "bad dts can result in memory leak"... lets ignore these.
>
> b) write one or two lines in the footer why the bug is bad. "malicious
> machine on local LAN can crash system" would be good explanation.
>
> Thanks and best regards,
> 								Pavel
