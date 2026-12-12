Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052287;
	b=LCo+B0ciAaVEvCcuw2n9yZz90b6fjjL3p0QFnxbaStqylN/IeakvleE6nIhKnZU5GFUz
	 7I1NmIdMrvcMHgMqRQ/AZaRDUiCkII6Uswt22QA8FeCUSnaAW1ZenBNNzFMXmd/DIHYB3
	 05qNr8QJ1qMQpfwUvE3ccMw5eF+FNUpH48QBVNmkfi+U7dIVsqUXZXRQbPapsgxb3FoOX
	 sxYAl1MIHplHzFI6daJrFoDmblXF/uZzyUUHrJ5lcak6Cs2PztO9W3zHLtUPAND+nrY1C
	 tG/Ag41ygXRzbSZRA6c6d+UZjIkSKgoCgNeYjkSrfbrqFJxsTywnKMUhXT8AyIhU4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G3Nb2WWNgC5/BCtYGPU6XWs/B/8WJIIapunk1A7ehe0=;
	b=WfxP1RQSZ05OXPwFfRzaADCabncLqvo2PXRd2zkmX2jwx1HzXNcxiYhk6aZGq9HuTrfV
	 a/Kui9+D7Qdh92HEhks2dxel18XskFnvH89Eqa9qqW6SI8XWng5DvhoxUV66t2FIjeyKa
	 kN/0gnVqOfq2h/fP0YoggY6ssIclwObMPcoSg2VL2+a7gxRO/mpAgr7oKvTYcX7rzLDh9
	 qO0v/7uMVEQkpv4Pj0IxxviUZsoF1WygOzsjX2Uer0wSYrEMQjVoYI9zw3K6XmSNsxpCv
	 Rk/BVRZWGbI0I5KTL3x1byPiIp8pbtWV+bXIhkeriL8SjcSBKytYvcpne8191otJ/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS9qefPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851D606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS9qefPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC71A1F00936;
	Sat, 12 Dec 2026 05:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052287;
	bh=G3Nb2WWNgC5/BCtYGPU6XWs/B/8WJIIapunk1A7ehe0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BS9qefPBUA6I6Z6nfXb9LUVjUNmbR/YBXEu6rtoHu+H09iXwEAYdL3DG2DT1jzorw
	 WXn2yZSlh3bcoExXYOYKhVC7TZe4sr+vc8vDMNqnnHl2YC0+W6THtWD4rz+F19eizu
	 +7/Ls8EOX3uOjg2Frnh5gtTY1nNyanJkxvxWJZ9/1zHRG7QpDYhk419tJMVe0Ter5V
	 LJHmT0xE2J68Y4Ig788jWXPNjvpFFo0PF10RddmUrLcDBZB6c8ivzoYUE05AvxfFUI
	 be6gVDAkZJbuW0HZHWzaBvHt5MLvbHfDk2r8QLFFsM+Z1q2i/z+svm6albrOTLC3+l
	 kNUAFuevJRhiw==
Message-ID: <sashiko-outbox-265053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/4] usbip: strip URB_NO_TRANSFER_DMA_MAP and
 URB_FREE_BUFFER on receive
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179702178326.2144882.2991073342265574680@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
 <179702178326.2144882.2991073342265574680@proton.me>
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
Date: Sat, 12 Dec 2026 05:11:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Low] usbip: inaccurate Fixes trailer citing 8f36b3b4e1b5 instead of
  05a1f28e879e
--

commit 1e49570ab7299f84a035f26d45af305f859598e0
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
> Fixes: b7a937e90c36 ("Staging: usbip: Filtering illegal flags from remote=
 driver")
> Fixes: 8f36b3b4e1b5 ("usbip: add USBIP_URB_* URB transfer flags")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer's Certificate of Origin before a patch can be merged.  Someone
with a known identity will need to adopt the patch and add a valid
Signed-off-by line before it can be applied.

[Severity: Low]
Should the second Fixes tag cite 05a1f28e879e ("Staging: USB/IP: add
common functions needed") instead of 8f36b3b4e1b5 ("usbip: add
USBIP_URB_* URB transfer flags")?

Before that refactoring, usbip_pack_cmd_submit() already copied
spdu->transfer_flags directly into urb->transfer_flags without stripping
URB_NO_TRANSFER_DMA_MAP or URB_FREE_BUFFER.  Pointing to the 2022 commit
can mislead automated stable backporting tools:

  Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179702178325.214488=
2.12541772547559263173@proton.me?part=3D3
