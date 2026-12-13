Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153695;
	b=bjp48DyutZH7gslfe5uiaWp+2Xs2tUzwlG2t9Kxmq9JYPcofAfPHm+mmhz/ozsFNm2BY
	 07BLsHHqIk4csF8+fg2MA4R51omudoVoDwdThknoXQJVWOew+qroAeHVWD/jajfvgQN+M
	 FP3CB769AYcZjAT0HYXGIWIJzkj1MWW7s1xSj8h6MXTl2vhBseSNwD0PH787CD8RQVpex
	 kjuLtuFGWxELLPt2h4x3/SBZbS4RZjsf61CJagiBNrD0Cp/PbUvGkFKCvLm5gUOcVv0/a
	 hYv7bsukhOq8AMRpTeifX6XDwEOSOh0zvLxb4isyTGylIjxp8gCNB9RPqA0bxe5kRwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Bccg1Sq4FPtjaw/JRClc/DtHKj/uhl63ze3sqYqIGBg=;
	b=wKhV+XSYBzr/+bg4l1j+kDVnD0zhm2UBM+JNnsY1yZFcjkcJBorVv/zPCTshovOGxgk6
	 l0Vmfpokpiblye0P74+RW5YoT4NWjLaMej2CY9zz/o7y/jM9hf3kuE9xuLoHBhd2Xx51j
	 H0M6rd694VMGt1EMhN+OnL1sXhyyuJMJZdCSdD9eWYZxr0DK6qwpu/B1Lqvf8zVUgasCR
	 +DD40wjmP+B0hFcmEBTYD5fKvCOMvjdYpAEHyZQ1h/slTkOAEHpl8qNtB42ca/WhPbAHB
	 p0wd4Al1K0cbr0exM3FTQIDdA9suVC/QeLOOJUKT1BdxfMaJaRRr1CwIrfYJTHUTMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=TD1Ib+wG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QpDbykgr;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80984606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 09:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80984606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=TD1Ib+wG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QpDbykgr
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id CE3F71D00228
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:21:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sun, 13 Dec 2026 04:21:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797153693; x=1797240093; bh=Bccg1Sq4FP
	tjaw/JRClc/DtHKj/uhl63ze3sqYqIGBg=; b=TD1Ib+wGtKQPRNNkaB/kDqRMy3
	FwoQCqMzXW5Lm+bHJCWrw7vnYRTdM71ks1MdTNQOvOFOSFEpuGe6VgsdyaLyP//c
	ky87qWf+nDlURWmADuRT3CfePSWQmB+gp3lDM06tR2Kx0n6KT6ggT/1OGNBlo19d
	p3DFuYQxfozoINX+Mreza1wFUvV6PK1m8Qwa7Qb/yHDtez2+nMVFRvXeVnBQTx3/
	1V//yU+WVqCaurF9hBPNPdBWvUhJLjICIPim61ZEW6+50XGPsKLhR7Chqd9AzYv/
	6rNxqFlaKalnQOTgHuSRHUuOV8iI4ftjzsQp68mKrEY8eYSvZM1FfCX9sAXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797153693; x=1797240093; bh=Bccg1Sq4FPtjaw/JRClc/DtHKj/uhl63ze3
	sqYqIGBg=; b=QpDbykgreJaToYJA7EeM/bqCKJhtklFU6ygDA4eGM3KtXkDZiqy
	sOVSi61G2NEH7nSPX9hjvaL6UK4fIVVZsCapF2ITrji8LXVklUS+7mhbAfG8iJtP
	zB6bJMlJ5OMSVsodTYhQ6VFZJbu9V7mULRF8OPTQBrvDLS1WSZYI6YXxtbVXJGE2
	pR0Oq0Y3OkdHhbA9wFrCUafGJ7KWHagnPB8IP4EE0kwejTj1gPbJ0RjD6bVSlVKm
	iSDsIaPPHqxOWwzaun+XdhudaXN+Q/xYTeZlARVuLJCtNUQvKUxWOqoFcN1DhoKX
	bjUmlnXefYlhaB/8OHqFavM+8JKqlaU4/Uw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797153693; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DKInXL54UkZX3utBczpB3r6wxFSsvAOgO1jKBzQm/bU/z4g
	zSys8rC/nwwQLbDdLz7JzXzLBgTt6qYu28kYQ89ScCHURVxO+kpp8vaVC+YNER3R
	A1aMCGT4z68wNcdftlihmwuiQsQI3LJftXZlFBRivIUrfuXY0IKJnJ6zHzD4ejo5
	EXBoawCXzK1MZvGFAOqxpeWhzCZtUR5PaNQSE7ujh4xyd+oDoRGsX/QvbR0mVpUR
	dfHqgM5xIPj9KvWBVMz1laWtymFNLQkiISkbY6/suuiv1J+DBQyd3EyaB4zo2Eu0
	wNu/KuTxKeRAC1cjEASpnggsUc+TGe44XXvtbTA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SpqW0wtgMEkBvEA8wCq/CguDxpGi32v4JcHDK8yU8Y8=:KV8CFlDwmkJ4yrYRDZTC+iHUmRHiYW0dTWb2pi5JpFg=;
X-ME-Sender: <xms:nWMea8rMB6d8-D1rdERF01PY1xrLFedSow32MTUC5yal50wJqc0ttg>
    <xme:nWMea_AtaFchvQyF5sZwUnCkGmDUR4ShMDBjWRQdcXvps6i3UfuhrMVEeWFLDq2zF
    B9s-DWGB1CrJ9KrnK1uzHwb3IqFtaYOSiGMyCN2guxBxCo89L8>
X-ME-Received: <xmr:nWMea1rAnIyO6-I1VVjC2h5_a-tCQnadVoJRlHbVC1PRFIsiJU4O88PwmRPc9OjvS312tMwGM2sSY0tyFweeOLCa>
X-ME-Proxy-Cause: dmFkZTGrlvZ8d1du1EuPn8B5n3oFcO5uDLRN5S2eSE0mBly3YJB2m3WVxuYo+V7+amG7mD
    IIBgsw8MH5Lx/j8zzdQchYleD+aG1Z1ijbBamIMZjYXTUQSd5EDf2402pjADRqLx29BVDl
    jGnHYXAyyOJ4IByxw8kVkUMe0OM2YBXQvkouTxwGjxHqldRTx0Q7lnrspTslgBmtmHhgzd
    Osj6/SeEzCbXMmh231XY/KyWWQOXjHlvxsRIMC+73s/pdAAUv7h6iiC661OMADh1jwii/Q
    qeM7cmcmuHhlKMs7ZIr822kibSnhdxavhVOUf/5w5iQ1K4LiB6LfNYtTWBTCL0/RJiBlI9
    ZzqCTjARq4ZiACEJo9Yv3vOaLxV2bdgBnDnpsNxRzxmJFtdPhMMcnhhk23zSwtyn2QV/C+
    dvRdaOhWSqw6+TTZe676U/2dNwoDyDSYCOpA7ZEcDBhEwW2A+wNDkNHUNhoPK/IyRuRkpf
    k/j1m0iVXV9VxM4fRCR5YOCKa4+fSvYYUATq1a+FNLr9M4GHV2a+mcpaeB6oE0pDplTr44
    0f5/IPdEimuOikdTKcK745i+g06m1WH6WvYMejTsWrSM+50vFOhguAWH8Y9LVjMG6IHBPO
    q7YKy8v2RrwPbxmlU3bhIVj66vtqmAJDAEn+NWFd01N+FPiWhzbnLv7UYocw
X-ME-Proxy: <xmx:nWMeayDXu5kbosDq61USF0EBoPOIbl2ia085IMyzukydMWhhEAd12w>
    <xmx:nWMea4X4h_byWdoQBpak8ly09wkoxT4b5ja4ovsnfIzropQ3Brl4SA>
    <xmx:nWMea8ByL61n7Mz_W6oMeAUoebVUAroZlK1e3I-AK9Y_ud37yhG2ng>
    <xmx:nWMea9dgdzt3XeIJYXTNNjBpDVKuGPVsDwelK30szQ1ac5tzaBJ4WQ>
    <xmx:nWMea9FIOL8hfvyLVJx_qx0cDpg-M-95NpnDmwIXP5DdkWfB7YLEFObF>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 04:21:32 -0500 (EST)
Date: Sun, 13 Dec 2026 10:21:27 +0100
From: Greg KH <greg@kroah.com>
To: esky-sh service <service.esky.sh@gmail.com>
Cc: linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, b-liu@ti.com,
	samuel@sholland.org, jernej.skrabec@gmail.com, wens@kernel.org
Subject: Re: Allwinner V3s USB gadget DMA support and implementation guidance
Message-ID: <2026121304-likeness-jester-8562@gregkh>
References: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>

On Sun, Dec 13, 2026 at 10:55:50AM +0800, esky-sh service wrote:
> Hello,
> 
> I am working on USB gadget performance on an Allwinner V3s board.
> With a Linux 5.2-based kernel and a FunctionFS application, I
> currently measure about 10 MB/s. My target is at least 20 MB/s.

Please note, 5.2.y is a very old and obsolete kernel and full of
thousands of known vulnerabilites.  Please use a newer kernel tree if
you wish to get help from the kernel community, otherwise please work
with the company that provides you with this kernel version as you are
paying for support from them.

good luck!

greg k-h
