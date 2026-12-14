Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211173;
	b=d4gtOBQ412xaTWh0GMlm0BsrhaR/ZkUDqmRwZxO26G718h2DisrTBiSyOOTqv1TPLxG7
	 maIyLMbbN927sUYomnfE1UzjrkX8kt0Xp8Hv9jsAUZZ3JpvxwzbktFnMiT5mHjetIDCbH
	 W8qjYgCaUBCMqguAmEbUVesj04eLRAAebIaeSX3So/5jAPaw+IYBoHP6bKuBppMT/njB8
	 ThRkkza09vzdfqnvh7n8jDuJavoaGwUqpjWM7K8INhz/pJ8L/f+epDo8g4fLFhjxjwfg6
	 5n2gVqaKy1Xj3M8bbqWUENqDZ6CniRvQNrZUQe/63leD2GfqtPem2pBun39OfZZrnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7hmb7kULV0LZBWzUGW3YhKPmwAZEOEFAN1cwaqoxtCU=;
	b=0PDV9mQIsmXVAgjSYIL4jp4raJnRJiyhnuMMceIuOMUVfTAjyPQA8Go8/QM5p5clEo2r
	 SRyKHaP/V52hd5Mw1eAOShqm8t0sCIy1n3CnisA77FE/8jHJa/v/pfF3xol94UIqSpOTr
	 CD0oLVXH75HELwoptfrmnDG12Uq4CIU1siRPl+xoknmDg1wM/H15b488wIUHMPo9iDUMQ
	 erv6uEBFlTrjAlKLI+Ksy8en9AoV0pP1NLNjgP5MHB5RC9ZHxn52/M6P2IE6nzPbSi/jx
	 Ie0DUi6n/Rck7Vlh3nbAflV75XIwWpucs3ehc8MnqH+tgtKbr0vpSX6cMjKsume8ZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5GLX19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDC7606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5GLX19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C2401F00936;
	Mon, 14 Dec 2026 01:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211172;
	bh=7hmb7kULV0LZBWzUGW3YhKPmwAZEOEFAN1cwaqoxtCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qw5GLX19ZeroDpyjRCSM89jKkmQ/yxP3yhMAhJMmIk+DWXGnFsjJ72DL8N2Zztbrh
	 j7BQk6lLfdTMURZ67pVgN1lwy7uwKWgp0Ku11BSpXTSiQl1ExjXV2h83Hf+8n4YCep
	 cYYiSJi44ZUdxyidc4vXU6Xc1e+JE20Kz8VgVoUS5qvykL6POVYyAy2LwCGS7EcH3L
	 p9MeWVzlvyhG8tUqTy4q6Gi//dwFoljIznb7C29ajoT2vJO0sgIKBc5EuyU1Otr73G
	 AGh7tM2q7Gj/pYtLl/vZC+bP+IlafdgKJJ/zuDHU6SHs8mFMWhrcBalV9Ntj4+6r9E
	 l5fW98s0DnTKA==
Message-ID: <sashiko-outbox-267560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
 <20261214011221.850592-2-tomas.prochazka1884@seznam.cz>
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
Date: Mon, 14 Dec 2026 01:19:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: core: descriptors_changed() ignores
  USB_QUIRK_STRINGS_BEFORE_CONFIG
--

commit dfb60de22e5335c777adea8721d3d4b086d3d626
Author: Tom=C3=A1=C5=A1 Proch=C3=A1zka <tomas.prochazka1884@seznam.cz>

USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG

This commit adds the USB_QUIRK_STRINGS_BEFORE_CONFIG quirk so
usb_enumerate_device() reads the standard string descriptors before the
configuration descriptors, and exposes it as flag 's' in usbcore.quirks.

> diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
> index a435912c2c606..d048665dd7861 100644
> --- a/drivers/usb/core/hub.c
> +++ b/drivers/usb/core/hub.c

[ ... ]

> @@ -2533,9 +2542,13 @@ static int usb_enumerate_device_otg(struct usb_dev=
ice *udev)
>   */
>  static int usb_enumerate_device(struct usb_device *udev)
>  {
> +	bool strings_first =3D udev->quirks & USB_QUIRK_STRINGS_BEFORE_CONFIG;
>  	int err;
>  	struct usb_hcd *hcd =3D bus_to_hcd(udev->bus);
> =20
> +	if (strings_first)
> +		usb_cache_device_strings(udev);
> +
>  	if (udev->config =3D=3D NULL) {
>  		err =3D usb_get_configuration(udev);
>  		if (err < 0) {
> @@ -2546,11 +2559,8 @@ static int usb_enumerate_device(struct usb_device =
*udev)
>  		}
>  	}
> =20
> -	/* read the standard strings and cache them if present */
> -	udev->product =3D usb_cache_string(udev, udev->descriptor.iProduct);
> -	udev->manufacturer =3D usb_cache_string(udev,
> -					      udev->descriptor.iManufacturer);
> -	udev->serial =3D usb_cache_string(udev, udev->descriptor.iSerialNumber);
> +	if (!strings_first)
> +		usb_cache_device_strings(udev);

[Severity: Medium]
Should descriptors_changed() also honor USB_QUIRK_STRINGS_BEFORE_CONFIG?

On a USB port reset or reset-resume, usb_reset_and_verify_device() calls
descriptors_changed() right before sending USB_REQ_SET_CONFIGURATION.
descriptors_changed() reads all USB_DT_CONFIG descriptors first and then
calls usb_string() for iSerialNumber whenever udev->serial is set.

For a device with this quirk and a serial string, that leaves a string
descriptor as the last descriptor read before SET_CONFIGURATION.  The
firmware can then switch into the wrong operating mode while
usb_reset_and_verify_device() keeps the previous drivers bound.

Since buf in descriptors_changed() is already sized for both the serial
string and the config descriptors, reading the serial string first when
the quirk is set would preserve the ordering across resets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011221.8505=
92-1-tomas.prochazka1884@seznam.cz?part=3D1
