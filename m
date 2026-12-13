Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153571;
	b=uvc+VDmPkdUaoAUOUJdw2wxMQVMc4pxO1gTWg09kLHG94+DuDlrsetdZWKsQf14dBp79
	 js2NUGs5rUfEMKUvXpIEXilTtW0dlz6DKHh2z0uEPsNO/J0yet37XgV/KCtlcoStBOPC0
	 Y2C3pN2x19OnnMS8EtthPY+xKZd4SeatTyhr+4HalilH8HvUquJqJnHnki2K3leRnqZ0E
	 jmScadnv0INe41g2SwJebKOneW4S9L3P/70xTBc7JyQsMpxHgr54j4iJdCCP9oz2zEPQ6
	 jPRfHOBhXhYD6GAAbw8VQuKmiYFSs8IQFbsueKGQMFkMFkjNyEpIBdHqTmXqIAmlZTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=StOmZGAxXHmt8jKop1pI6eVfusqNibX3Y5asdy8ATYI=;
	b=BguuR4w4XPY/j3gdtjJU4i9s8SiD5bhsfwvfMFQumywSerQcgOIDbAPeCteO3cTZs3MG
	 KmdNKSIrs2vyKYIKmQlB/VHrHlyiDVqv+q419knIA679Fm8vpgpqPEuLs2wXPAUKZ0VwB
	 DFQR1ZxeU+GwrbRXQXUcDyB5okPBDqjXea2wZN037EwL9GY8lXCkn1C+w5xlJ0uZSr75m
	 VLY60WHw79NPpzEM9I+ev7WH4hnxD87QL53xNo/ZdyQYLdMmicvZ4Pktaw7pc+tYzcjpf
	 v1BprciNCR35UR5mZKYMIo2lSphT8q6ytVakCZPjqNlth92kuYu9D2KHhAwOL7VvTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyM+Rtzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A4F606A338;
	Sun, 13 Dec 2026 09:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyM+Rtzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23401F00936;
	Sun, 13 Dec 2026 09:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153571;
	bh=StOmZGAxXHmt8jKop1pI6eVfusqNibX3Y5asdy8ATYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyM+RtzdPHPOkNntU7TrUzqjbaY6KgrK91mb6HEaX20uth13Atwc7qJPMk+74zD2T
	 SHmXcUmR0E2wp5vpT3gU1pCNaI1qy0PEFYkJfgFn4Be84i4BlYtdKvPq/70aOfWnns
	 CQc4Cs5gj+lWqVNyu4RUD94Hb74DtgdFLKBivQ1M6EmdRxCeaMrgKLZrmT05E87xBI
	 w00EET2FhivNRrJrlxvCQ6DR0aFFSQV1xB9IpC7L7Q+OYrpRDeAW85UVy1KqcOsVig
	 q9QbS6FciTyjxRRh6wrugJbOhtdWeoTSe3HT5QNH2qC27cVKXc6/dbtPFqxOMUrmOH
	 4mfGT5t7o4dDA==
Message-ID: <sashiko-outbox-266536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/11] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-4-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-4-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:19:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: mfd: mediatek,mt6375 requires board-wired child
  nodes
- [Low] dt-bindings: power: supply: mt6375-gauge pullup/pulldown-ohm
  lack uint32 type
--

commit 455c513545860b61e919f241499c36898d22ea3b
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: mfd: Add MediaTek MT6375 SubPMIC

This commit adds the Device Tree binding schema for the MediaTek MT6375
SubPMIC MFD and a header defining its ADC channel indices.

> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml b=
/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> new file mode 100644
> index 0000000000000..cdc0e4ed5a338
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> @@ -0,0 +1,152 @@

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"
> +  - adc
> +  - charger
> +  - gauge
> +  - tcpc

[Severity: Low]
Should adc, charger, gauge, and tcpc be listed under required here?

The referenced child bindings mandate board-level hardware:
mediatek,mt6375-charger.yaml requires monitored-battery,
mediatek,mt6375-gauge.yaml requires monitored-battery and
shunt-resistor-micro-ohms, and mediatek,mt6375-tcpc.yaml requires connector.

Requiring all of these children prevents a board that omits one of those
functions (for example, using an external TCPC) from passing dtbs_check
without fabricating nonexistent nodes.  Keeping only the parent MFD
properties in required, as in mediatek,mt6360.yaml, avoids this constraint.

[ ... ]

> +            gauge {
> +                compatible =3D "mediatek,mt6375-gauge";
> +                io-channels =3D <&mt6375_adc MT6375_ADC_VBAT>,
> +                              <&mt6375_adc MT6375_ADC_BATON>,
> +                              <&mt6375_adc MT6375_ADC_BIF_VREF>;
> +                io-channel-names =3D "vbat", "baton", "bif-vref";
> +                monitored-battery =3D <&battery>;
> +                shunt-resistor-micro-ohms =3D <2000>;
> +                pullup-ohm =3D <12000>;
> +                pulldown-ohm =3D <24000>;

[Severity: Low]
Do pullup-ohm and pulldown-ohm in mediatek,mt6375-gauge.yaml need an
explicit uint32 type?

In commit "dt-bindings: power: supply: Add MediaTek MT6375 fuel gauge",
both properties lack a $ref.  Because property-units.yaml covers -ohms
rather than singular -ohm, they remain untyped in JSON Schema and allow
malformed non-uint32 values to pass validation unchecked.

Adding "$ref: /schemas/types.yaml#/definitions/uint32" to both properties,
as in ntc-thermistor.yaml, enforces the expected type.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D4
