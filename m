Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826869;
	b=J3kCaCz5QKQCuiVVRFrAZPG9I7bZoNha+Y/f/FhIPkMSte2FsGcaGX5wc6YV62G2lKB2
	 6iCOejuCS11MEiXs2d5z8FtWqQi5K37vsISZJX5BDrvl0j09fZBOz40fegj4WLiQyf0jV
	 G1XBeP/28eF/d7EvimuioxxHQ2eQhqp8qGbfR1tbTqJUxqq0L8/BNlduzxYgWEtLL+ae1
	 lqodabtwW0JZRFSe+qK7Jfq5p80WFU505YlLXlp4X5zgTarvxD6cShaVKd0/OctZcgsbB
	 2sf4Ekoi8S9hWfQh74SJIID2ejxaCrp4UMuOEIfy4T7Zq9OlWsMa6JOtqCtCe8qW+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RSUXN331UiISJABFqIJlIQrbgYrqHv6y0jZjZ8jdZI0=;
	b=4EKMhVl9hdfBsg5mK7BJaFsgDsJIoD90jVXPZ1C1JKap6CDePTE34kj+fekvL5SrJ7v4
	 Qos8hsHMYGtSdT/ITc4c8Y2XxmvVm3cpEm1uo5okh04mXH2xF9GqhO56H2kiE0hs7aMr9
	 grtHYtokYjALrWcAggXeDL6ffliJseAia2sGYpP/xbVnC853mhCh01iM6nM/DRXoRVEND
	 TFsK+PQOfDislkqjJMRyDgVs/+dkzMStHY+GCBfYOLYnPmW/Av2KfxmFo2EbpN41o0Clo
	 T/d/ul3WWLk4k1IO+52SaVEFti1MUGeB1MR4Z1DS+53R21Gb80WHkFMVRawcT3rzYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0SXFF30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2377606A31D;
	Wed,  9 Dec 2026 14:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0SXFF30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A971F0092B;
	Wed,  9 Dec 2026 14:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826869;
	bh=RSUXN331UiISJABFqIJlIQrbgYrqHv6y0jZjZ8jdZI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0SXFF30DxPg/R43nb88WQeADkqP172QAdbF6G5MI/QU5h2lgDAX/H3R80IwYlm5k
	 vXGPznU2xuUf4Z1mKq5z/hgkYs+Nz6DUrA4CztZ1q4zVt5qN8wjRvnSMOfVkWWO8mM
	 QXCo0t0LkjlDruXWaIGOZXqgX94dMXUVceCvlLW12kKq9qq1vUralki9xjjog/kjoe
	 54qZbHn0PByE9yDdRkyI/UITZEGpkN7R8njdMPAapm2QLHadQyftllsuYcTUqoBOW1
	 5FwHk6v1YjgsPo4xVBq9UwKmg0zkKlGAnmx2B5z7UJu+//lkq3yQYlpp10KTVOGEpw
	 PAtn5LvS4b6mw==
Message-ID: <sashiko-outbox-258924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] dt-bindings: usb: Add qcom,sa8255p-dwc3 for
 firmware-managed resources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:34:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: usb: sa8255p-dwc3 schema rejects USB2-only usb_2
  controller
- [Low] dt-bindings: usb: sa8255p-dwc3 example reg size excludes
  QSCRATCH region
--

commit d70760b580892aaf470b21cc4248f16d5529902a
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources

This commit adds a Device Tree binding schema for the Qualcomm SA8255P
USB3 controller where platform resources such as clocks and
interconnects are managed by firmware through two SCMI power domains.

> diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml=
 b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
> new file mode 100644
> index 0000000000000..50361fe97c7a4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
> @@ -0,0 +1,114 @@

[ ... ]

> +  interrupts:
> +    maxItems: 6
> +
> +  interrupt-names:
> +    items:
> +      - const: dwc_usb3
> +      - const: pwr_event
> +      - const: hs_phy_irq
> +      - const: dp_hs_phy_irq
> +      - const: dm_hs_phy_irq
> +      - const: ss_phy_irq

[ ... ]

> +  phys:
> +    maxItems: 2
> +
> +  phy-names:
> +    items:
> +      - const: usb2-phy
> +      - const: usb3-phy

[ ... ]

> +unevaluatedProperties: false

[Severity: Medium]
Will this schema reject the USB2-only usb_2 controller (usb@a400000) on
SA8255P during dtbs_check?

In arch/arm64/boot/dts/qcom/lemans.dtsi (included by
lemans-sa8255p-ride.dts via lemans-gearvm.dtsi), usb_2 has only 5
interrupts without ss_phy_irq, while omitting minItems: 5 on interrupts
and interrupt-names makes all 6 mandatory.

Likewise, phys and phy-names omit minItems: 1, which rejects single-PHY
configurations such as usb_2 (only usb2-phy in lemans-embedded.dtsi).

Finally, qcom,select-utmi-as-pipe-clk is used by usb_2 and read by
dwc3_qcom_probe(), but is defined neither here nor in
snps,dwc3-common.yaml, so unevaluatedProperties: false will reject it.

[ ... ]

> +    usb@a800000 {
> +        compatible =3D "qcom,sa8255p-dwc3";
> +        reg =3D <0x0a800000 0x10000>;

[Severity: Low]
Is the 0x10000 register size in this example too small for usb@a800000?

dwc3_qcom_probe() in drivers/usb/dwc3/dwc3-qcom.c maps the QSCRATCH
wrapper at offset 0xf8800 (size 0x400), which lies outside a 0x10000
window.  In arch/arm64/boot/dts/qcom/lemans.dtsi, usb_1 declares a
register size of 0xfc100.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D2
