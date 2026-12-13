Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151871;
	b=GQSblBF2wRF+Dj8joOavz/gh++FaAYVJPDndjlZbv61caO2vs5QnlmKoQC6mDM4dNvoY
	 NwFVm673mIW3zSqWCkXnMATNXNCE5up3EUZhfcFiJbJjsh2cC4ZG6pX95p1sQT1ebHyAf
	 WhOSEMNUvqcSfWXKrqNS4cNIXJTw4fw+pbx7XsMt0CQNtCEA0Tha7mDjaPtU3jq0mzlP3
	 k6ODPFdJjRBxypXVsgsOMCSZG5KlSvnDo6uqVVP3k/lDjMbbF/1UzooCb5R+l6eKXKyS8
	 Ur4GtaU5YyAAruZrqjmfGOZAltWwtO2niy4Frb54mV5HO6HIks1kWVUaWP2RTq1yHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=207EFmP42Q//QtsZii9XYDqTIyAzEMvCj46Ef5oiwy0=;
	b=QOq+NMxjL1n7oRo/msu+35uzEfOVNkCZca76tQ/hi9KFaeNAmNkKYqQE9qP/bYaSjbEK
	 v2EuW3dTUChe1jLQT4UR99bTsm8TyBu88xMBOpvde8oFnAz88K6TzTESO4tpmAOx1lyJJ
	 9QHC01ya+Frq+y/i6W34dnr/h8u7QKDdOfBQJlQumuRR92T16mt0B0nuaeaCprhni+m0Y
	 ddDz0QH+0Ya7SsAbdmyxtSKLaANYbuf12ngPRTL2OAy3vd4G2fevjJY3OnF3femIi4n+W
	 BCGeug10wFEeKqow2Cyohqv2heGR8KlORXjOifkzfauUEXnv5lyrOpRfLGZUL6iISDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOaUc7jD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82DC606A31D;
	Sun, 13 Dec 2026 08:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOaUc7jD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82081F00936;
	Sun, 13 Dec 2026 08:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151870;
	bh=207EFmP42Q//QtsZii9XYDqTIyAzEMvCj46Ef5oiwy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KOaUc7jDL8jKCpQ+uCSpvgK/LbRvsjTaxuoQgODlQiKhBQd6KmcyuOsp9oH5fucUo
	 FzJsRrp4LMn+KLpGAnL449T89fimkcbm+Ex2XeUEnn80O9+NxGCQP+Lo0kuqU5qNdI
	 jeZZgBW1pkHSvKsHwW/NbY2+0KfR/8iesU56ZYWisi72gNvMjBdaj5dVS8KuYfM/l8
	 sRPAKR1eQDVI1EnBwz/aGG6ACNm7krK8evNQyHKtn+AuYc/syegfEZeYhZah2LLjrF
	 /aXSH/S3Djq3LbXEWTDW/JY6Df7DaKv80VpngXHCeATApiOW0CaR3yjSxaGWwo/SCz
	 /ZS/Nb6l83Edg==
Message-ID: <sashiko-outbox-266486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/11] dt-bindings: power: supply: Add MediaTek MT6375
 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-2-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-2-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:51:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: power: supply: missing type $ref on pullup-ohm
  and pulldown-ohm
- [Medium] dt-bindings: power: supply: pulldown-ohm conflicts with
  ntc-thermistor.yaml
- [Low] dt-bindings: power: supply: missing dependentRequired for nvmem
  and NTC props
- [Low] dt-bindings: power: supply: nvmem properties placed after vendor
  properties
--

commit e3c7fb2071516af30caa2f8b43af955ff69740ba
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: power: supply: Add MediaTek MT6375 fuel gauge

This commit adds the Devicetree binding schema for the MediaTek MT6375
SubPMIC fuel gauge, describing its ADC channels, shunt resistor, NTC
thermistor parameters, and optional NVMEM cell.

> diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt63=
75-gauge.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6=
375-gauge.yaml
> new file mode 100644
> index 0000000000000..8e854c116d9a2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gaug=
e.yaml

[ ... ]

> +  pullup-ohm:
> +    description: Pull-up resistor from the reference voltage to the NTC.
> +
> +  pulldown-ohm:
> +    description: Resistor in parallel with the NTC.

[Severity: Medium]
Are pullup-ohm and pulldown-ohm missing type definitions?

Standard resistance suffixes in dtschema property-units.yaml are plural
(-ohms, -milli-ohms, -micro-ohms), not singular -ohm, and neither
power-supply.yaml nor any common schema defines these properties.  Without
an explicit $ref to /schemas/types.yaml#/definitions/uint32 (or renaming
to standard -ohms properties), make dt_binding_check fails on this schema.

[Severity: Medium]
Does unprefixed pulldown-ohm conflict with ntc-thermistor.yaml?

Documentation/devicetree/bindings/hwmon/ntc-thermistor.yaml already
defines pulldown-ohm as a series resistor between the NTC and ground,
whereas here it is a resistor in parallel with the NTC.  Also, pullup-ohm
omits minimum: 1 even though a zero value is rejected by the driver.

Using vendor-prefixed -ohms properties (such as
mediatek,thermistor-pullup-ohms with minimum: 1 and
mediatek,thermistor-parallel-ohms) would avoid redefining the generic
property and inherit the uint32 type automatically.

[ ... ]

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
Should nvmem-cells and nvmem-cell-names be moved above the vendor-specific
mediatek,* properties?  Per dts-coding-style.rst, standard properties
without vendor prefixes come before vendor-specific ones.

[ ... ]

> +dependentRequired:
> +  mediatek,thermistor-resistance-table: [ pullup-ohm ]

[Severity: Low]
Should dependentRequired also require nvmem-cell-names when nvmem-cells is
present?

nvmem-consumer.yaml only enforces nvmem-cell-names -> nvmem-cells, not the
reverse.  Because the driver looks up the cell by name ("state-of-charge"),
a node with nvmem-cells alone passes dtbs_check while silently disabling
NVMEM persistence.

Similarly, pullup-ohm, pulldown-ohm, and
mediatek,thermistor-ground-micro-ohms do not require
mediatek,thermistor-resistance-table, so a node can specify them without
the table and have them silently ignored.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D2
