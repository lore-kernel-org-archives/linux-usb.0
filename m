Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052241;
	b=G/rhzBlTJ0SdJrgBSW2bgqB1tZZUe6EcS1jKn3w5TrFmzzTulLXEQ+YlgEKXDZCzGjwQ
	 e+GYFj1Qn1Oumde2r+9cSoRF/XaXp4hP2QVsrbL2dtgb7epnW4RvFF13gktpoS0YJsLa4
	 b2TvdRWYy22gRoTmyC2elLKHLxaUS2XySVujzyksCKRIP4DU2DsmNHC4PsLWNjMD0eiQ/
	 zOVUGFBjVB6ug/LaeNFFlpHqEP7SOX03iQPlKq70s7DYVKYLtgZPaMNZLauyoLaBeQJYr
	 5e1TP2rfRvAjHNlzeNB47+t2a9OoR2zobTKlHEbpuxpu0FqyOez43xGH9Rs2lRcmpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XgGppN2Ku2sHO4MW5FU4c7Mvvl2R1ABkZNjwI2tcTYA=;
	b=wBiMGEja5f+nSbDFSe/2MSk3pjWWTHBl77jNX06vPb8OUIk3vA4npwQa7jy03Np9LBKa
	 CKtEzhkTyuORk5Sokoix5t+bULFqE1Pc0oQ5GkonUzYoXZGpNirmmmbktD0vnk+zl8CmZ
	 B1nJVFLCoC3aoVEcPuKmk9pVTtjBvny0D1ZnsvZE+Q7D1SHsb8MN+DEcFgNDtNr+cjYot
	 xvV0V/Gh0h5XKD8wP+0UhqC56lbOM7dhgoVvEK3Zhm2Vdl4s6r81NOuoKiVM0i+xM1nWV
	 5JFCwsrWczfy0Tloap/Jfu8E3IOJXzVbxfFlxg52i0B6nFrtYqiHTfXAiogTRaRkQVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9Ad5Uag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7A0606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9Ad5Uag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4C01F01562;
	Sat, 12 Dec 2026 05:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052241;
	bh=XgGppN2Ku2sHO4MW5FU4c7Mvvl2R1ABkZNjwI2tcTYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9Ad5Uagi2tfpuYjZ/TAZN8Q7Bo0QzuDHlCS576Af7SKNy/LClFYNq5dsRMViHI2q
	 IKdtosgz6PpMM47Am7svulWYDvGuNWh6UvUDi49CsLIIytsHJ9Eoc7Jr4yIO9AqXY9
	 koq51rb5JK+cAU1SBQyKd9s2LmXBY0ZehbzGDNIJJ4il7YOE70FsmaRLqlYkU1jraf
	 CUUdyYGpJ58om0I4xxbEsFCDnsWc+hUQ2GzX545Qe4iLn+abvQyGCJF5acYAb1IG8F
	 BAX7fG4p5GFzHOWM34oII/gHWj/2qdHAJ5ATvpgyP8AlOonlRoI765pB91wjvcKejV
	 JIYSryb8WTKLA==
Message-ID: <sashiko-outbox-265052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] usbip: stub_rx: reject negative lengths and SG
 on control or ISO pipes
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179702178326.2144882.5048274601340289637@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
 <179702178326.2144882.5048274601340289637@proton.me>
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
Date: Sat, 12 Dec 2026 05:10:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Low] usbip: inaccurate Fixes trailer citing commit c6688ef9f297
--

commit 268ac34769f441b173fc30915cd76dc2db310065
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: stub_rx: reject negative lengths and SG on control or ISO pipes
>
> stub_recv_cmd_submit() trusts two peer-controlled CMD_SUBMIT properties:
>
> 1. transfer_buffer_length is a signed 32-bit wire field cast to unsigned
>    long long. A negative value becomes a multi-exabyte allocation
>    request and triggers WARN_ON_ONCE(order > MAX_PAGE_ORDER) in the page
>    allocator.
> 2. USBIP_URB_DMA_MAP_SG is accepted for every endpoint type, whereas the
>    USB core supports scatterlists only for bulk and interrupt pipes. On
>    isochronous pipes usb_hcd_map_urb_for_dma() hits WARN_ON(1), and on a
>    host controller without SG support the SG-split fallback allocates
>    URBs with zero ISO descriptors before usbip_recv_iso() writes
>    number_of_packets descriptors past the end of urb->iso_frame_desc[].
>    On control pipes xhci_queue_ctrl_tx() ignores urb->sg and programs
>    the data stage with the uninitialized urb->transfer_dma (0).
>
> Reject negative buffer lengths and non-bulk/interrupt scatterlists
> before allocating stub_priv, and pass __GFP_NOWARN for the peer-sized
> buffer allocations whose failures are already handled.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: c6688ef9f297 ("usbip: fix stub_rx: harden CMD_SUBMIT path to handl=
e malicious input")

[Severity: Low]
Did commit c6688ef9f297 ("usbip: fix stub_rx: harden CMD_SUBMIT path to
handle malicious input") introduce either bug fixed here?

Before and after that commit, stub_recv_cmd_submit() guarded kzalloc()
with transfer_buffer_length > 0, so negative lengths never reached the
allocator.  Both the cast to unsigned long long and the unvalidated
scatterlist path were introduced in ea44d190764b ("usbip: Implement SG
support to vhci-hcd and stub driver"), which is already cited below.

Should this Fixes: tag be dropped, or replaced with 4d7b5c7f8ad4
("Staging: USB/IP: add host driver") if tracking the missing __GFP_NOWARN
on large positive lengths?

> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")

[Severity: High]
This commit is missing a Signed-off-by: trailer.  Kernel patches require
a valid Signed-off-by: line from a known contributor identity attesting to
the Developer Certificate of Origin before they can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179702178325.214488=
2.12541772547559263173@proton.me?part=3D4
