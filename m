Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152396;
	b=pv3T4WyJGb6inNaYFffPfuGXAV0I3/79TJmfFWSsLVlj7XbAYpAHfmp3pjHXQSts4sYx
	 /f15O5ExEmAZAT/GtLjWOXGgQuEIWtb9+gy1SrcHfkzAWdtZQyQBUy+f4uAIH5RfDs5yT
	 zvRZutqqaBjkzuieluAu39vXin/Pd+QnsQYC0eTgj/uj1WC6sNjfZs5HC03ucw+twldlI
	 4LvEWmmTG8ym2NnXRxf8mDNbOXNEweAgEUOmNod8csdFdTWwBT6AHHewRxcAjqfPPMAhj
	 5deKpyooYmF8YrHXXNuyRfCqzByNAgwp0Tx0hFgHzA00UdEDI4ruyDTg3U8qB4SmNlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=akN6ekeJSFYPckZC/FJYS7GAGcnI508ZemzP1J6t9aI=;
	b=BpM8GWUO3W051hP0JA3dXvudP9C/Xa/Sr9vcQ5dGoyglIJ6MPV3gyUi5GVF8exZ7w/84
	 D/AERvPwSpw92Isnda/UUxvGD2fpRmqsFTLUIy6WuAXEDnqqNhyBN3o7YhQ4WIsq4QvZI
	 oP1eX6uaJqCagtranXUA/C2jT8K///sHRMx+NzKSb9IAplklOHGAj7O3peVhBoh8rhBTZ
	 wtnqNGEM5f3JGIkKzb3oLtVpFb1PoBzNg/z7bOSHiDsYOiiW5KdH1ldjHsaIh0olXYazm
	 81EaYpaqUwDLpdCDrgOTlAzvECreSJ8qwoejwmQCAo8PaEj/lZgYyG5nDpVBGyzZEAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgCV7lkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6076606A31D;
	Sun, 13 Dec 2026 08:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgCV7lkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26BE51F01563;
	Sun, 13 Dec 2026 08:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152396;
	bh=akN6ekeJSFYPckZC/FJYS7GAGcnI508ZemzP1J6t9aI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CgCV7lkvCji/VIAcA8Hnm1DV3QC6MrfWZ3JAldL/sOXS+YnlTX2UUbAV2AdrodmPa
	 YVhrj1+XpF/vuYpQsXHKsRtnu7AV4g3BYQyAYWcw7fPrPv1XAfRiBDC/LVRS6CkVPJ
	 qj1uMkvcgO4eSyQMyaj7B4bsza+UAOhnZ/GqaY4xb1R/EYxc8pUvpuSmoudMIFAagy
	 ebvb2p9eb3FV/JKwnjxQuN0oxL+CKs8Vdlu+KEWUs+OCGCPhlHQTMWXSBV70IggDVv
	 U7CrUMxSp7kGxUPHWX8o2RjWBLmPc6xe7BkleLbZ3iEXb6X01zGIFnHv2jRAPwY2ni
	 g7VrnXSLxhxmw==
Message-ID: <sashiko-outbox-266509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/11] dt-bindings: usb: Add MediaTek MT6375 Type-C port
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-3-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-3-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:59:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: usb: bespoke otg-vbus-supply duplicates
  connector vbus-supply
- [Low] dt-bindings: usb: mt6375-tcpc omits required interrupt-names for
  BC1.2
--

commit 2fad227e773ab91acf4ba000f2a40487d0f47557
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: usb: Add MediaTek MT6375 Type-C port controller

This commit adds the Devicetree binding schema for the MediaTek MT6375
SubPMIC USB Type-C and Power Delivery port controller, including its
interrupt, regulator, USB2 PHY, and connector properties.

> diff --git a/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.y=
aml b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
> new file mode 100644
> index 0000000000000..187f8c13874cd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml

[ ... ]

> +  otg-vbus-supply:
> +    description: Regulator sourcing VBUS when the port is a source.

[Severity: Medium]
Should otg-vbus-supply be dropped in favor of the standard vbus-supply
property on the required connector child node?

The connector node already inherits vbus-supply from usb-connector.yaml.
Existing bindings follow this convention: mediatek,mt6370.yaml places
vbus-supply under the connector node, and qcom,pmic-typec.yaml deprecated
its controller-level VBUS supply property in favor of it.

In commit "usb: typec: tcpci: Add MediaTek MT6375 driver", otg-vbus-supply
is added to avoid i2c-mt65xx matching a descendant vbus-supply via
of_get_child_regulator() and deferring on a regulator behind itself.

Encoding a Linux regulator-core workaround into Devicetree adds a
permanent, non-standard ABI property and leaves other bindings using
vbus-supply broken.  Fixing the lookup in i2c-mt65xx or of_regulator.c and
looking up vbus-supply on the connector node avoids this.

[ ... ]

> +dependentRequired:
> +  phys: [ phy-names ]
> +
> +required:
> +  - compatible
> +  - interrupts
> +  - connector

[Severity: Low]
Does the schema need to require interrupt-names when phys is present, or
unconditionally?

In commit "usb: typec: tcpci: Add MediaTek MT6375 driver",
mt6375_tcpc_probe() fetches the BC1.2 interrupt by name via
platform_get_irq_byname(pdev, "bc12-done") whenever phys is present.

The parent MFD cell in commit "mfd: Add MediaTek MT6375 SubPMIC" provides
no static IRQ resources.  As a result, a DT node that passes validation
with phys and unnamed interrupts (or only one interrupt) fails probe with
-ENXIO.

Either adding interrupt-names to required, or requiring interrupt-names
and both interrupt entries when phys is present, would keep the schema in
sync with the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D3
