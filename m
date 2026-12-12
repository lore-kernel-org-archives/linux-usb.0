Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084159;
	b=UdyUfEQt7COvXaRpZP00yZjmTFlGqeSNJTN3NhlidpC73pEAzHXH0UdFghvOkyur6mnY
	 /Cgumnighl6pUwowypAB6JMsKJX6YX9ySDJs/c4XCHbMzYwAxQG3jS31KLCa+NVaMNwhF
	 6+V77fH1sea3JuFfYgoqFbVCunceq6MioX0Nts1ep7D63XAL4Z4Lc8NV08BWYD+qpZqFP
	 oR0okGMDuhhwm14dLzqgRpHAASKsQtE8+ZLihDEx7IjemCauVHVM8/HVJdhsiAGqkeAwz
	 De7kgxbxb741pxiYpyySHx38M3j7RLQGNT6hmC4KdkKJmoingcgtk4Rz5ZSQvnt4F6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PE6pg4YKP4+7c3NWZB243RHmQLW3Nv+iwpzcDZjXPPM=;
	b=258BiUmPOq8PgWo570cp7HWUPmEz62AHsxSLi8180wlQbzHQAjbChpb+NDT9h42ztjni
	 YZPMWphwND6+u4onRC2icPHLtEp3ajiOYsSb1K55mMyBbDxB4Ey3u2tDCPWY6KFLkunmX
	 JUYrBgXImwTmcISJB6oHu8xfGPatCsE6f++rE7JtDrksr8oMkhUoF29OqgltXVsDT3BMa
	 MKZ8My25/y3avCiNzW9jq3Urh4vLovpbUL296yGB48XwdvL5fU3YJGjCcoMvaiPmSMb6P
	 pZkJ16nWK0DCfv2VIxffStO/gym4kMrPJbvll1fp3doKewMexXLdSy7Z9xw1PAAjizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TO/wNAkq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3670606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO/wNAkq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD1B1F00936;
	Sat, 12 Dec 2026 14:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084159;
	bh=PE6pg4YKP4+7c3NWZB243RHmQLW3Nv+iwpzcDZjXPPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TO/wNAkqRK4RixAWQZqyV3R1QIDExtvdHXi1l6aZRtff3Ai9RygI6pNtlibExJFUY
	 6IUXttK/MSwlM26BOVbi5aNPGG9zxU7tb29u+bJn3L7bBhtgWHwyieZRybRsXdGTts
	 TfRNeZuS+ArIcZ3u50sUzfOuYz+/zMJFFJCHBk6/p1Nf0FPFYZekkk1wO6Vjx8UOP3
	 Yh4NV7/23g1EQal29w325lrVGE13OxIlNyGF7WQd94+YreQ/ng+i4u1CZ29rditfjp
	 qgRU66aERUm6asA7VZZlTMAkKpw2+rpXj8h+/1iIIx6cGUybhicl2fSfiDYRf5xZlH
	 s75ssONQDFmhw==
Message-ID: <sashiko-outbox-265622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/4] usbip: strip URB_NO_TRANSFER_DMA_MAP and
 URB_FREE_BUFFER on receive
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179705376184.2692759.1152091524370514308@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
 <179705376184.2692759.1152091524370514308@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:02:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
--

commit aa509525264a7ee00f6ddf2a04484cb440bfa5e7
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: strip URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER on receive
>
> usbip_pack_cmd_submit() translates every USBIP_URB_* bit of a received
> CMD_SUBMIT into the matching URB_* flag, and masking_bogus_flags() in
> stub_rx.c keeps URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER.
>
> vhci_hcd strips URB_NO_TRANSFER_DMA_MAP before sending, but a peer that
> crafts the PDU directly can set USBIP_URB_NO_TRANSFER_DMA_MAP. The stub
> and vudc drivers allocate their own transfer buffers and leave
> urb->transfer_dma at 0, so honouring URB_NO_TRANSFER_DMA_MAP causes
> usb_hcd_map_urb_for_dma() to skip DMA mapping and lets the host
> controller transfer to or from bus address 0. Honouring URB_FREE_BUFFER
> on the non-SG fallback path in stub_rx.c makes urb_destroy() kfree() a
> page owned by priv->sgl.
>
> Strip both flags when unpacking CMD_SUBMIT and remove them from the
> stub_rx allowed mask.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
> Fixes: b7a937e90c36 ("Staging: usbip: Filtering illegal flags from remote=
 driver")

[Severity: High]
This commit is missing the mandatory Signed-off-by trailer required by the
Linux kernel Developer's Certificate of Origin and cannot be merged as
submitted.  Before it can be applied, a contributor or maintainer with a
known identity must take it over and add a valid Signed-off-by trailer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179705376184.269275=
9.3157093445238577862@proton.me?part=3D3
