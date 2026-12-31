Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710671;
	b=qmwzQRu2+hbUhYqvDV1vDUFqV64Hhae6AT4+/BB5lzCX3KAxSQTEkuRwGILrXnATo7tI
	 r85KlUOe6ea9GXOC4NXWl1YX5YfyhJ6jlhLFg1vv2b0ffKTcMpqRhJT1q9ge+xh2sAVrd
	 OrPBuEXvpHqaIhVMGpP12gPdtPnPt84qC/ept1w98GOCmWx2YihigL3GTEshheD/YGcA8
	 s8mbk1C5f3rclMo5b0XHiYFLYwsEgLQPn7AGge9n8DpIOam9VRsYC5zzKh2f3ibNOrfV3
	 2Z0z/+uSUR/aMiY7dINxzGPJO90Zaoa3S+FcvB9s0SU+45k23BZMdiaKNN+7gPEmi6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iePCgFXSogxpkC1wViwGYHzXx7+NVbSpLOdWb6vK6rA=;
	b=EYNMvjLZeJ7HszoRwJeD0Uya4kv/U/M1l2+bwkvNxk17EB0Ek9uQWeAPYnuAYIItHtaI
	 TjJMJbjKNBzxbEzpt9tBhMF5npvd9tgJWw4WlOiVNzJmXrn3mttZph0yZ9AhTsdZk+eTW
	 7kNnCN+e8pqd2J5fpFR5kOl/ueeXXIHLtJVJPYFTZmc14CELEtA9MX8zmuwJFR5xQp9Rl
	 9RUe+peS0IcuojVVcgU6KxhiiB3tfRuzqLFkGvutvQbmQtEAElSJwz46JXy7d6j8nY4qk
	 k1m4FrwWJyD+DgI9ZzmtBQnIbJgCCmnCvwwsA7QB2rvAuv3Jvph4yRQz2iI6GAwagRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W0Cs/b5k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DEB606A31F;
	Thu, 31 Dec 2026 09:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0Cs/b5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D5B1F000DB;
	Thu, 31 Dec 2026 09:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710671;
	bh=iePCgFXSogxpkC1wViwGYHzXx7+NVbSpLOdWb6vK6rA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W0Cs/b5kqD5bekTmfCDM6wxe/FzIwF/R1tkNcKi5D6jEPo7UWuQneMnBjVFoqMdPR
	 iI0ngKZf/OElvp+koDZBtTe6XHDqQxlPvRsxsvj4e8XiqTwxQiG/WK5FwXnQIGzlUx
	 fUMx3b8cAJhQ6P1lFzIpD9S42CJoF8+H2TcPRn6+lAk7aDnuWci53a4gKgv3BZi6Wo
	 V1gPYWH25h9lEx5IZtNKh9Wjc4UES6tUQStUFjbCZjl2ydRsjuijMeUU+oP24bQPzo
	 T+yHte/LC7MaSdrFwSv3XS3KL+Lq8Ao0WyfGuLkKBasW9PZ57XI+qi7XFs1rKMYqJw
	 BYz1mMsOGFjRA==
Message-ID: <sashiko-outbox-293814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/13] dt-bindings: phy: qcom,ipq5332-uniphy-pcie:
 Document the IPQ5018 USB3 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-1-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-1-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:51:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: phy: qcom,phy-usb-mux-sel encodes policy and
  omits PCIe mux
- [Medium] dt-bindings: phy: vdd-supply mismodels 5V USB rail as 28nm
  PHY digital VDD
- [Low] dt-bindings: phy: allOf fails to forbid mutually exclusive
  PCIe/USB3 props
--

commit 700ed868bc3bbc5da1687671c09159a8b8b282ba
Author: George Moussalem <george.moussalem@outlook.com>

dt-bindings: phy: qcom,ipq5332-uniphy-pcie: Document the IPQ5018 USB3 PHY

This commit adds the qcom,ipq5018-uniphy-usb3-phy compatible string along
with its clocks, resets, vdd-supply, and qcom,phy-usb-mux-sel properties
to the Qualcomm UNIPHY binding.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pc=
ie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pci=
e-phy.yaml
> index 6e9df81441e94..f59fa4e888664 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.=
yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,ipq5332-uniphy-pcie-phy.=
yaml

[ ... ]

> @@ -27,9 +28,24 @@ properties:
>      maxItems: 2
> =20
>    resets:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 3
> =20
> +  vdd-supply:
> +    description:
> +      Phandle to 5V regulator supply to PHY digital circuit.

[Severity: Medium]
Does vdd-supply mismodel a board-level 5V USB VBUS rail as the 28nm PHY
digital core supply?

A 28LP PHY digital circuit operates on a low-voltage rail (around 1V, as
in Documentation/devicetree/bindings/phy/qcom,usb-ss.yaml), not 5V, and
the same UNIPHY block in PCIe mode does not need a 5V supply.

Requiring a 5V vdd-supply on the USB3 PHY node bakes the wrong power
topology into the DT ABI and forces boards with always-on VBUS to attach a
dummy regulator.  Should a 5V VBUS switch be modeled as vbus-supply on the
USB connector or controller instead?

> +
> +  qcom,phy-usb-mux-sel:
> +    description:
> +      TCSR register address for mux selection control for PCIe / USB3 mo=
de.
> +      If the property is set, the driver will configure USB3 mux selecti=
on.
> +      If not set, the setting defaults to PCIe mux selection (BIT(0) =3D=
 0).
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: phandle to TCSR syscon
> +          - description: offset of PHY mux selection register

[Severity: Medium]
Should qcom,phy-usb-mux-sel describe the TCSR mux neutrally instead of
encoding driver policy and using property presence to select USB3 mode?

The operating mode is already given by the compatible string.  Relying on
omitting this property for PCIe mode leaves PCIe PHY nodes without a TCSR
reference to clear BIT(0) if the bootloader leaves the mux in USB3 mode,
which would break PCIe initialization.

Modeling the mux neutrally (for example with qcom,tcsr-reg or standard
mux-states/mux-controls) lets both modes reference the register and lets
the driver choose the mux setting from the compatible.

[ ... ]

> @@ -67,6 +82,27 @@ allOf:
>            items:
>              - description: phy reset
>              - description: cfg reset
> +      required:
> +        - num-lanes
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,ipq5018-uniphy-usb3-phy
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: usb3 pipe clock
> +            - description: usb3 cfg ahb clock
> +        resets:
> +          items:
> +            - description: usb3 phy reset
> +      required:
> +        - vdd-supply
> +        - qcom,phy-usb-mux-sel
> =20
>    - if:
>        properties:
> @@ -85,6 +121,8 @@ allOf:
>              - description: phy reset
>              - description: ahb reset
>              - description: cfg reset
> +      required:
> +        - num-lanes

[Severity: Low]
Should the allOf branches explicitly disallow the mutually exclusive
properties?

Because additionalProperties: false only rejects keys absent from
top-level properties, dtbs_check still accepts num-lanes on
qcom,ipq5018-uniphy-usb3-phy and accepts vdd-supply or
qcom,phy-usb-mux-sel on the PCIe compatibles (including IPQ5332).

Setting num-lanes: false in the USB3 branch and vdd-supply: false and
qcom,phy-usb-mux-sel: false in the PCIe branches would reject those
contradictory nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D1
