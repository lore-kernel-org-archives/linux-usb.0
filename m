Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052026;
	b=xKvx59uq1CNQS1ZrbhRlFweL3lmSQIrHWpEYXT+A9onPBwURBzJvgGyobAi8F/K86pHG
	 xnjlPuq5uGbl4EZMcvuXRPd/pseWo+sflzWo1FXGC4W4o0X8p95tegVULXoBuNUy6a2go
	 SibAebpq+pI4/dri3ko+8rUbOrAKNYvX2J29LssTQ+vnYDFRHApq6dhx+Ka6eg7g9kxVC
	 G2MVvXgmnTI9eHSFI0RPz64Zj/I/76yMhS87k1j6h9bTfi1L7mf6f/DkaXZRFBKm13fyg
	 o4TcPlMcckddalTzse9sM19TVbx+sDxGJlm6uFrKuK1IQM743CdrdkN4IhycWrSdd3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1JVsdjl+8pJc+58P5vFNhuAdaPy6+qn0fcOPDjts6VY=;
	b=S7giWzlJKjbP6zTWD9OF9JS3YxXvEpurI7v2Pmq/G1teasRz/HHgiFZFYwps3NZ/BEJs
	 gRnvcXByJuf/Y5E2M1yV7JHdWc2AP2hiqHfC9RSxhcJBYq40CKV1zzPiabAdP8up+9kHc
	 Umr/IwH5xtVPS7AYsjMb6U/g/hVZyL6/aBb6gudOKWfNsc3VJAZo+0eaUJhP9Q9Nk07G+
	 D+PvaWTHkuEr7nA4kgJNJ2PFUYvauJ1NePQdWCLWNo1k7HbKAHWTyT9oH8Z7w42xWt1Sv
	 8W80qFP0KT7iQu4twlGotOphyha44M5S/d3AryTE9F8qYuhMXPH4RxtKGp4dp8tYMCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaiZZLRJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E53606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaiZZLRJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3F21F00936;
	Sat, 12 Dec 2026 05:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052026;
	bh=1JVsdjl+8pJc+58P5vFNhuAdaPy6+qn0fcOPDjts6VY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HaiZZLRJPkQT5lQGEQNAactPOIvWHtSfXOfqPxaHoVeu9YViRCZCS61tu/41zb+q9
	 GKLvcfks8vcYAHeYeaq052mT2eoqyNznFmccgE3HwxaLn6CyNb5FOerRGh+8y3vPOW
	 sNltMyt9jQJh+IINkqYT7R6I7GxBy5QkIVb3MEqoYOle68YT5hqv6hb9PikXFEYLuY
	 ZfdwtyV9opxrvsDM2YyXv4GupwdopYXc53QL9uqXRmRQJueVPgvYWffRMt+bJ1pwO1
	 s/JwteA9o2gX7bHOASbjftaUp9cGq9yaFPU3il2PyxYnJo79XD96tkVKcsm5qz30zw
	 IkHTllrKVcT+w==
Message-ID: <sashiko-outbox-265047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] usbip: check unsigned actual_length bounds in
 usbip_recv_xbuff()
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179702178326.2144882.7624358141648509609@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
 <179702178326.2144882.7624358141648509609@proton.me>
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
Date: Sat, 12 Dec 2026 05:07:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Low] usbip: inaccurate Fixes trailer citing commit f55a3f02ab41
--

commit bc25e9570f697d7281ee8f929cdc1ab2b86972f8
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
>
> struct urb stores transfer_buffer_length and actual_length as u32,
> while usbip_recv_xbuff() copies them into a signed int before checking
> bounds.
>
> When a USB/IP server replies to an IN URB with status 0 and a negative
> 32-bit wire actual_length (such as -1, unpacked as 0xffffffffU), size
> becomes negative and !(size > 0) returns 0 before comparing against
> transfer_buffer_length. Because usbip_recv_xbuff() returns 0,
> vhci_recv_ret_submit() skips its error path and hands back a completed
> URB with status 0 and actual_length >=3D 2 GiB on a small buffer. On OUT
> completions, usb_pipeout() also returns 0 before any actual_length
> check.
>
> Compare actual_length and transfer_buffer_length against INT_MAX and
> against each other as u32 before narrowing to int or returning early on
> OUT URBs, and clear urb->actual_length on the error path.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: b348d7dddb6c ("USB: usbip: fix potential out-of-bounds write")
> Fixes: f55a3f02ab41 ("usbip: clear actual_length after a failed receive")

[Severity: High]
This patch is missing a Signed-off-by trailer.  Per the Linux Developer
Certificate of Origin in Documentation/process/submitting-patches.rst, a
commit cannot be merged without a valid Signed-off-by line from a known
contributor taking responsibility for it.

[Severity: Low]
Does commit f55a3f02ab41 ("usbip: clear actual_length after a failed
receive") belong in the Fixes tags?

That commit only cleared urb->actual_length in vhci_recv_ret_submit()
and did not touch usbip_recv_xbuff().  Citing it can mislead stable
backport selection.

The defects in usbip_recv_xbuff() originated in 05a1f28e879e ("Staging:
USB/IP: add common functions needed") and remained incomplete after
b348d7dddb6c ("USB: usbip: fix potential out-of-bounds write").
Consider dropping the second Fixes tag or replacing it with:

  Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179702178325.214488=
2.12541772547559263173@proton.me?part=3D1
