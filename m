Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722376;
	b=R68Bdm5tHvogNpvU8YMvUQ2/Il1xg10k/K5Y41Qmmx335kodW+zIcHTqul0r41CChQmX
	 60gF1jVsZbPAuL7nzPsSG3o+/SzTkLjPLTbfVUUpvPjiukau8zHBFV3I4eA3yVr1C8Sdo
	 OzmQvLK4OTu6Iv2lC51+d1v1NT+qt8G+gdNAB/ZhGSFUEnCdUfQ51uSigWJq1xF4fBhC0
	 ANQZ4TSrjYWPMozG8QfknIr8R6NCs3CGSxrJc+1sL8H7S+bba13tynwIp5SX5pTInEwj6
	 Goh64mWOA5bklTmRqBbES/UQGbXCELRq1s2XfsWcE41abERVzvqm2If1gmEFkVuOEvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7+YFaM3/XAHthunMocSMv+oeG5azSQjFkjJG0v2ABs=;
	b=vTmPePLgBBf7MD6xedHaTH1gkKL5R/wugrt+0BZ7ZVkw2fZCR9iYbkTjrTPLgGE1P5oX
	 alU74yKn1GAh+dQQSewb6kBqA+Qncb/mn+Z41Q3XQ6o6B1f/OCCwQ+U3XQqeIY9bnZfZo
	 FgFyGbmljZOldLzdlq7cS9m16DGIe68cxb10nbs9v3KGq0iofoqi2JWPdSd89tkAvDCdL
	 v8CfM7tr3HSgOIiZOlY87YsT0Xj/WpkZ7do1NypDbdeuBI9+6tcNfaVJMSLAZCq1uZ7vF
	 QQSGUBT82P3hWe9kQe0TvC1VEUMe68bf6T6SnfOXhp4DBWLG5MOuTC5/Kg+9Sre5shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+mUfzaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CBB606A687;
	Tue,  8 Dec 2026 09:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+mUfzaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26F341F0092B;
	Tue,  8 Dec 2026 09:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722376;
	bh=y7+YFaM3/XAHthunMocSMv+oeG5azSQjFkjJG0v2ABs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+mUfzajqc9DF/L0fPyemkqUlG+iNl4t9H42lYbr0PqDKp0wjldrh3UzflaKqQyIi
	 aKssh+eQfmvcIAA1EMrmxnjvv6EbMEpxbAHiNE6sZEADNCTZ9BE1JB5Rxx0Rebz2eD
	 sKwm6UqgsxePVwTfrjlRG8pbrf05o3io86QoQg7OP7Y5hZb/Jrs5IDep6grA2HLXys
	 LFGgZPwZxLS1ZRKsVH+ZrSdDEcxOGi4LyH2s/r2kpGAeJd3mVME5wDm4P/G/Tk5Y/a
	 0imQycU7K2hlfXw7+I+BOLlfNAb3ksavGtQqS4dR0sIBjszlBM5FuaXDp5llzVAApg
	 Nb9fnh5Cc5FUQ==
Message-ID: <sashiko-outbox-256088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744:
 increase reset-us time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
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
Date: Tue, 08 Dec 2026 09:32:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: onboard_usb_dev: missing USB5734 IDs in
  onboard_dev_id_table
- [Medium] usb: onboard_usb_dev: onboard_dev_probe() skips SMBus init
  for USB5734
- [Low] dt-bindings: usb: microchip,usb5744: missing usb5734 in allOf
  check
--

commit ed2d4aa8adc5f3fc22464885630ff919cc4b2be9
Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>

usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time

This series adds Microchip USB5734 support to the microchip,usb5744
binding and onboard_usb_dev driver, and increases the USB5734/USB5744
reset pulse width to 10 us.

> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml=
 b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da33998..6991bf5c540fd 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml

[ ... ]

> @@ -22,6 +22,9 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - usb424,2734
> +      - usb424,5734
> +      - microchip,usb5734
>        - usb424,2744
>        - usb424,5744
>        - microchip,usb5744

[Severity: Low]
Does the allOf conditional in microchip,usb5744.yaml also need to match
microchip,usb5734?

It currently checks only "const: microchip,usb5744", so an I2C node with
compatible =3D "microchip,usb5734" falls into the else branch referencing
usb-device.yaml and fails dtbs_check, while also allowing USB-only
properties like reset-gpios and i2c-bus.

> diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboar=
d_usb_dev.h
> index ab99bf28649e0..695a60a1f37ef 100644
> --- a/drivers/usb/misc/onboard_usb_dev.h
> +++ b/drivers/usb/misc/onboard_usb_dev.h

[ ... ]

> @@ -176,8 +176,10 @@ static const struct of_device_id onboard_dev_match[]=
 =3D {
>  	{ .compatible =3D "usb424,2422", .data =3D &microchip_usb424_data, },
>  	{ .compatible =3D "usb424,2514", .data =3D &microchip_usb2514_data, },
>  	{ .compatible =3D "usb424,2517", .data =3D &microchip_usb424_data, },
> +	{ .compatible =3D "usb424,2734", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,2744", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,4604", .data =3D &microchip_usb4604_data, },
> +	{ .compatible =3D "usb424,5734", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,5744", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb451,8025", .data =3D &ti_tusb8020b_data, },
>  	{ .compatible =3D "usb451,8027", .data =3D &ti_tusb8020b_data, },

[Severity: Medium]
Are product IDs 0x2734 and 0x5734 missing from onboard_dev_id_table in
drivers/usb/misc/onboard_usb_dev.c?

Because onboard_dev_usbdev_driver sets both id_table and match,
usb_driver_applicable() requires an id_table match before binding.
Without those entries, onboard_dev->udev_list stays empty for USB5734
hubs, so onboard_dev_suspend() powers off and resets the hub even when
downstream devices have remote wakeup enabled.

[Severity: Medium]
Should the i2c-bus compatible check in onboard_dev_probe() also match
usb424,2734 and usb424,5734?

In drivers/usb/misc/onboard_usb_dev.c, onboard_dev_probe() only calls
onboard_dev_5744_i2c_init() and sets always_powered_in_suspend for
usb424,2744 and usb424,5744.  On USB5734 boards using SMBus
configuration via i2c-bus, initialization is silently skipped and the
hub never receives the USB attach command to enumerate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208091821.1454=
137-1-alexander.stein@ew.tq-group.com?part=3D3
