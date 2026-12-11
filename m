Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006541;
	b=o+tRCyQQj86GqI9IhvF116iPHCmQ2N/Amig1i5AXbnPLcgOi9Sv4qLTGrBTEMJ6Q7SCs
	 VW/hT25NKyrDoAUppTv/kclWgxK3ST1I1mczzrRs1uYkGOo3Hk2Ibc7WFIJlLf0x1HrqH
	 dhEpWi0nrHODYNg/d699AFT7b/wrMqutoLCCkkwaqMZIfNEt1RCM2P1cKs19w7gMP/+uF
	 7XmQzm7pEJjvFclO2EbQ0T4kll0hLGrRY74mEmq1tsDsjmqDEHalklJeRYnhGHD5ZWiri
	 t2He666ybkbKfVc/5XKi2r30dTt47IVScybBEc0mcLwrPcIitv3uOEyprIkzjefL3/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+alRlRBxbinsPNEaTUGODgymfNxG8wndptJacxDWbsE=;
	b=bWLoLs7zbC+p0Gzq3z/hTrUIHTNQwXRSeOTssjqyX+lLbQrQVrVxByss0aZkVtA9kpTR
	 4qG3hCMAK9SPjHLc2l1zDSEEv8XUPEaXC68jDNe3bAdt3W7peGM2IwicqS2JfN/jt0+5K
	 Acz4hRuuh1p2qfclFjUGIXBwIvHdlpaxndlhgefNYxj51nh32tOZd5vTq6srbf/aEwY/W
	 OpXVYHpnFKR2wF2gEKyoEH7fSeB1J982Cfc+RnFuMIwiFELoqMnU9R07AjOpf54OuZGjh
	 7xCbXfGkRP/AjO4LygE2EPqdqUxWWWasUQeiYZzquysMyJ7WWRmM5fNY8SV/KY60FQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F19RJ1Kj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6B6606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F19RJ1Kj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77251F01568;
	Fri, 11 Dec 2026 16:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006540;
	bh=+alRlRBxbinsPNEaTUGODgymfNxG8wndptJacxDWbsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F19RJ1KjHPw9jjngbXDvTM3PJcExcaoMhLphUEXEBHgr7AAfK3o4H8U6xPRaaixn0
	 5hYgesSqTxrUK3d2Ymr6cYe7Ue7BbrJd2Yd/dQt2NykijguEk9mJU7wI3pETaKIUy0
	 IWaisp7TzOxROcOoyPmK15hOGrwqrNZUwXsD40rBDQq5vFR6BhN/jIALnzq8D4q+81
	 iq5NJuvAUiIEa7Cst5ru6JE7pgCnRMFexBj3MuuDp44MxdNoNlIJUWOkyBdn3DARCB
	 O7U6r5A+2bneMwFj5Zu5LxbyKWiIvsoifoC3lnAsg9G8atU9KbWZj7zAOn9zpqbUlr
	 aweC18HjFgA/g==
Message-ID: <sashiko-outbox-263956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] usb: xhci: Relax high-speed bulk max packet size
 rules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211160854.1094953-10-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
 <20261211160854.1094953-10-mathias.nyman@linux.intel.com>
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
Date: Fri, 11 Dec 2026 16:28:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: xhci: xhci_endpoint_init() passes 1024B HS bulk MPS with
  no fallback
--

commit b1561584ca3d3be209d3c9ecac4c572b6ffa1b5b
Author: Michal Pecio <michal.pecio@gmail.com>

usb: xhci: Relax high-speed bulk max packet size rules

This commit relaxes xhci_endpoint_init() so that non-Etron xHCI controllers
keep power-of-two high-speed bulk max packet sizes of at least 64 bytes
instead of forcing them to 512.

Link: https://lore.kernel.org/linux-usb/93d5aeb4-f1c7-9342-7bc5-4b277b4ec55=
e@veikia.lt/
Link: https://lore.kernel.org/alsa-devel/CAE-xCyPhrS6pgY0T9SG0TCubSi0CE2Yd5=
H=3DttOzBmvgrR8fTPA@mail.gmail.com/
Link: https://lore.kernel.org/linux-usb/348c50de-f922-8295-ef87-cf5cdea5c7f=
4@gmail.com/

> diff --git a/drivers/usb/host/xhci-mem.c b/drivers/usb/host/xhci-mem.c
> index d92d6a95264b0..2405af57e38d0 100644
> --- a/drivers/usb/host/xhci-mem.c
> +++ b/drivers/usb/host/xhci-mem.c
> @@ -1473,10 +1473,22 @@ int xhci_endpoint_init(struct xhci_hcd *xhci,
>  	/* Allow 3 retries for everything but isoc, set CErr =3D 3 */
>  	if (!usb_endpoint_xfer_isoc(&ep->desc))
>  		err_count =3D 3;
> -	/* HS bulk max packet should be 512, FS bulk supports 8, 16, 32 or 64 */
> +
>  	if (usb_endpoint_xfer_bulk(&ep->desc)) {
> -		if (udev->speed =3D=3D USB_SPEED_HIGH)
> -			max_packet =3D 512;
> +		/*
> +		 * HS MPS should be 512, but Windows lets devices use anything.
> +		 * Etron rejects MPS !=3D 512, many HCs dislike >512 and a few <8.
> +		 * Non power of 2 troubles Fresco, hopefully it means the device
> +		 * uses single-packet transfers only and 512 will work. Some 64B
> +		 * endpoints (shared FS / HS logic?) use multi-packet transfers,
> +		 * so MPS must be exact. 1KB EPs are unlikely to tolerate less.
> +		 */
> +		if (udev->speed =3D=3D USB_SPEED_HIGH) {
> +			if ((xhci->quirks & XHCI_ETRON_HOST) ||
> +			    !is_power_of_2(max_packet) || max_packet < 64)
> +				max_packet =3D 512;
> +		}

[Severity: Medium]
Can leaving max_packet =3D=3D 1024 uncapped regress devices on non-Etron
controllers that reject high-speed bulk max packet sizes above 512?

In drivers/usb/core/config.c, usb_parse_endpoint() clamps any high-speed
bulk wMaxPacketSize above 1024 down to 1024 (including non-power-of-two
values or 512-byte descriptors with stray upper bits).  Because 1024 is a
power of two, those descriptors bypass !is_power_of_2(max_packet).

On controllers that reject sizes above 512, Configure Endpoint fails with
COMP_PARAMETER_ERROR and xhci_configure_endpoint_result() returns -EINVAL
with no fallback to 512, breaking usb_set_configuration() where forcing
512 previously worked.  Should max_packet > 512 also be forced to 512?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211160854.1094=
953-1-mathias.nyman@linux.intel.com?part=3D9
