Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181332;
	b=wYHCvOhNXhczB+XBuGtq600b9SFiz4+pdSoU+K/RTv6HpKTBPreVvk3seOUI1dEjM7tY
	 pFwtj0WETjiSzt2PEJB5aNw2TNtGlVjlIHd6p//HCBo8156iLmF26f3EGXT3rberIp/D/
	 dFC34orvX2CZAE634CpO+/AkuyZ7OESODM3pjHiboblcBgeFHAsfTUPDHatXkP0aInKZg
	 QQfOLBNnAbHw5EN4S/1e9F0Y6P6TQuLKmPlS+8rpJW2AcrVM05pyoCdxh5Xc0twrYwV9o
	 ZpcKRAbO8rrBHw5RERCzAC+8yhvj2IMt8Uxq1UttLss3kpMoKUTEfLYbkiC+ksjr/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f1nSG3B2ODRhHdHoG/Oy/7A9ekCKWSweyQ5u+T5RRVU=;
	b=ElwDrCP9CRai3C2bKwpVY+YrTinU0qe8ioCzxT0cX3geAqgLYug2Wx/n+iPig3FivvVo
	 OmdQRvqZ43STgvHQ8mw48+ofebgnf3E2vbK3ha3r9liJ9geK+gk7SLYzmdIDTFjfpAYYJ
	 ySgzbltsZTw3hHhzAQX2OSKMfwLBvxdPZPW0FX4sSOXelu/5sddKOCg1hoCbYbTSSTv5k
	 cbZR16bF1ZnUA5qxF12uFFs2w+itVGSs40XX5aEq8s0iZWtpnT7NAQBgWs9epjkDfJqkp
	 VqjSaebITKJQAec4OwClGtRu7GNAxOej9Ksgb4oWOEcDw4Q5SZ6eMvvPP9eCEBQJs+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HApiJwO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD609606A31D;
	Sun, 13 Dec 2026 17:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HApiJwO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0902E1F01562;
	Sun, 13 Dec 2026 17:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181332;
	bh=f1nSG3B2ODRhHdHoG/Oy/7A9ekCKWSweyQ5u+T5RRVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HApiJwO2AqkqwJpFploSs4rLjrocccC1jUwSdI6Lg69t0hdgQVsrDrb8ajD/rnPgL
	 CtOW7OKEsSpVTJlMudMH6oRFa5GkOxFalW4diBFT0qPa1O/XtZXAsiEcw/S9LDDSjF
	 FoUq2Jj8YKEGIBZUZpCMGs+HFHkn6uZws6D0blCZeH+m5Syca3jxa4RnxDWIkI+NmD
	 YTaQe/alof9BMMtfnDxRKzpn+3o/kIKixYCZkbptQnNjiQ+L6R8JxwZQ0lOZmHis55
	 VmV7dgL8/nICmJLr2Gc3C0pQW6qnP/RWqEI3avLLtAD0fEsLaIfxwt0+U+N3cP9ZeX
	 8J2/8TCXOGyRg==
Message-ID: <sashiko-outbox-267017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/12] dt-bindings: power: supply: Add MediaTek
 MT6375 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-2-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-2-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:02:11 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dt-bindings: power: supply: shunt-resistor-micro-ohms depends
  on bootloader
- [Low] dt-bindings: power: supply: shunt-resistor-micro-ohms lacks
  minimum constraint
- [Low] dt-bindings: power: supply: NTC table uses non-standard 1/10
  Celsius units
- [Low] dt-bindings: power: supply: calibration-permille duplicates
  shunt-resistor
- [Low] dt-bindings: power: supply: thermistor-ground description
  contradicts driver
- [Low] dt-bindings: power: supply: nvmem properties placed after vendor
  property
--

commit dc3d01f1ed43fa6cd5e87b8c796ec687d6f030bc
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: power: supply: Add MediaTek MT6375 fuel gauge

This commit adds the Devicetree binding schema for the MediaTek MT6375
SubPMIC fuel gauge, describing its ADC channels, current-sense shunt
resistor, NTC thermistor parameters, and optional NVMEM cell for state of
charge persistence.

> diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt63=
75-gauge.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6=
375-gauge.yaml
> new file mode 100644
> index 0000000000000..b7f2f1adea7ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gaug=
e.yaml
> @@ -0,0 +1,106 @@

[ ... ]

> +  shunt-resistor-micro-ohms:
> +    description:
> +      Resistance of the battery current sense resistor, when it differs =
from
> +      the one the bootloader set the gauge gain for.
> +    maximum: 100000

[Severity: Medium]
Should shunt-resistor-micro-ohms describe the mounted sense resistor
unconditionally rather than depending on bootloader state?

If a board DTS omits this property because a vendor bootloader programs the
gauge gain register, booting the same DTB with another bootloader or after a
PMIC reset will mis-scale current and coulomb counting.

Making the property required or defining an explicit hardware default would
keep the DTB independent of bootloader state.

[Severity: Low]
Does shunt-resistor-micro-ohms need a minimum: 1 constraint?

Properties with the -micro-ohms suffix allow 0 unless bounded, whereas the
other resistance properties in this schema enforce minimum: 1 and the
driver rejects a zero shunt value.

> +
> +  mediatek,current-calibration-permille:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description:
> +      Board specific scaling of the measured battery current, in units of
> +      1/1000.
> +    minimum: 500
> +    maximum: 1500
> +    default: 1000

[Severity: Low]
Is mediatek,current-calibration-permille redundant with
shunt-resistor-micro-ohms?

Neither value is written to hardware; mt6375_gauge_scale() combines both
into one linear scaling ratio.  shunt-resistor-micro-ohms already offers
finer board-level scaling with a standard unit, and any per-unit factory
calibration belongs in NVMEM rather than static board DT.

> +
> +  nvmem-cells:
> +    maxItems: 1
> +    description:
> +      Battery state of charge in percent, kept across reboots in memory =
that
> +      survives them.
> +
> +  nvmem-cell-names:
> +    const: state-of-charge

[Severity: Low]
Per Documentation/devicetree/bindings/dts-coding-style.rst, standard
properties go before vendor-specific ones.  Moving nvmem-cells and
nvmem-cell-names above mediatek,current-calibration-permille would group
all standard properties ahead of the mediatek,* ones.

[ ... ]

> +  mediatek,thermistor-ground-micro-ohms:
> +    description:
> +      Resistance of the ground return between the NTC and the gauge, whi=
ch
> +      the gauge subtracts from the measured NTC resistance.

[Severity: Low]
Does this description contradict what the driver computes?

mt6375_gauge_read_temp() does not subtract this resistance from the NTC
resistance; it multiplies battery current by thermistor_ground_uohms to
subtract the shared ground-return IR voltage offset from the baton ADC
reading before deriving the NTC resistance.

Clarifying that this is the shared battery-current ground-return impedance,
and whether mediatek,thermistor-parallel-ohms sits on the battery-pack side
of that ground offset, would prevent board DTS misconfiguration.

> +
> +  mediatek,thermistor-resistance-table:
> +    $ref: /schemas/types.yaml#/definitions/int32-matrix
> +    description:
> +      Battery NTC resistance curve, as pairs of a temperature in 1/10 de=
gree
> +      Celsius and the NTC resistance in ohms at that temperature, in
> +      ascending order of temperature.
> +    minItems: 2
> +    items:
> +      items:
> +        - description: temperature in 1/10 degree Celsius
> +        - description: resistance in ohms
> +          minimum: 1

[Severity: Low]
Can mediatek,thermistor-resistance-table use standard DT temperature units
(degrees Celsius or milliCelsius) instead of 1/10 degree Celsius?

Tenths of a degree Celsius reflect Linux power_supply sysfs rather than
standard Devicetree units, which existing bindings such as battery.yaml and
generic-adc-thermal.yaml use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D2
