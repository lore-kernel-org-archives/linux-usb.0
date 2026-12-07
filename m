Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641455;
	b=NObD9lc98RLOfgfNPKXXabmSQtZzm72JCBl17390WtuvIrV+Cr98x9v79SIW1Hwp+ViZ
	 5BQCrLSpo1MzzkD6bG7V32/TRvLmLwUCPGOk+dEJu/NpN+8Un6KOPDRX0a2MDFDS9NHxS
	 muzzgw7OqA/eRgakD2nQCYUjPlTYFkEgW0nZWB5VBGzCwXeup+QZJJPEls7TEsoNK6vDu
	 qIo1mKgEZZTIFhCnL0sQ2zeam+nyQcWy0u9bpMV5SEGKAlyjzzsqgVz+UclN+pJhODgbi
	 Pax5kAkkCTsBll+GTumjsCdr2Ou4hOBU2AR/gO9Z6j2v3ChsqxfNkqrD+vt74l6+bzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=19CDV3kNpim5jaLdzx6Z6F4ERCViEhNwYjnXuSAViKs=;
	b=aazxi7BqcIMJ7B1JGAMMv6aALoFFC2rlLuLjoXD4l6zQZz310hvxOClCij1WaG8+2G2/
	 d4p0PE0sgaMyf/QEd9IVuOGi8AgA0ba34ffAF4LizsYcezwpxBoFCK1icFkpqM7h9cklx
	 mOfaOxBK+cw699F5k1mLaDSkOXOpqLQnpLksaavkHVaOgep9o4uQm39KJIxeHd9B69LuD
	 r6l5UXTYxPH8NisqtHAmulLYVX9eCRCxQZbNEN4D9RINit82qK/Jq3g534c612rq5IHgx
	 yZv89VKyOjM+k8w1aKPPcDVtJ77qISZxpmMDGj08KvF5WJyng7400HjTudroLwqaYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBqbxFee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD464606A31D;
	Mon,  7 Dec 2026 11:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBqbxFee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BFC1F00936;
	Mon,  7 Dec 2026 11:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641455;
	bh=19CDV3kNpim5jaLdzx6Z6F4ERCViEhNwYjnXuSAViKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBqbxFee66jFArBhHXogMf2mp3a0XhoW/xr7Mg5mQbK51tIPjZ6T5Eqi0LuFjCj1S
	 SjYw9/O0upIafPYNO1+plU/uilWYmpd48DvbDFuhTTPYUIF8dUwtZiSdHnhqKDHjrA
	 qRtYewMoGGBzdsz4s82J5EncRL+7c56P/3OANRolb7kbcaGjm4GcMJzx0QldP4qQkD
	 NdWF5L4soAfkOzjYw3vlUpo00ZBgk34wouEAu2IlL4YiekgaCT0fjEhywlpi7aNvEk
	 YV5+zheWTXfuZzK+Out2/7hXDrYq0E4vZaeCXVio42P2J9s58w24ab0wPC3iMJU1D3
	 NCcDIHHHrCXNg==
Message-ID: <sashiko-outbox-253845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dt-bindings: usb: qcom,snps-dwc3: Add IPQ9650
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-ctrl-v3-1-eec6c12cae2c@oss.qualcomm.com>
References: <20261207-ctrl-v3-1-eec6c12cae2c@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:04:14 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: usb: ipq9650-dwc3 uses qusb2_phy IRQ despite
  SNPS Femto V2 PHY
--

commit cc9bfa8005830a2d3b46080efb5ce42fe56208cd
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

dt-bindings: usb: qcom,snps-dwc3: Add IPQ9650 compatible

This commit adds the qcom,ipq9650-dwc3 compatible string along with its
clock and interrupt constraints to the Qualcomm Synopsys DWC3 binding.

> diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/=
Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> index b77c02c64d45a..dcc60562c5854 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml

[ ... ]

> @@ -529,6 +531,7 @@ allOf:
>                - qcom,ipq5210-dwc3
>                - qcom,ipq5424-dwc3
>                - qcom,ipq9574-dwc3
> +              - qcom,ipq9650-dwc3
>      then:
>        properties:
>          interrupts:

[Severity: Medium]
Should qcom,ipq9650-dwc3 be in the qusb2_phy interrupt constraint block
instead of the hs_phy_irq block?

This block mandates five interrupts including qusb2_phy, which is for
QUSB2 PHYs configured via QUSB2PHY_INTR_CTRL.  IPQ9650 uses the Synopsys
Femto V2 HS PHY (qcom,ipq9650-usb-hs-phy in qcom,usb-snps-femto-v2.yaml
and phy-qcom-snps-femto-v2.c), not a QUSB2 PHY.

In dwc3-qcom.c, dwc3_qcom_setup_port_irq() requests qusb2_phy and
dwc3_qcom_enable_port_interrupts() arms it as a suspend wakeup source
alongside dp_hs_phy_irq and dm_hs_phy_irq, whereas hs_phy_irq is
intentionally ignored.

Requiring qusb2_phy forces IPQ9650 DTS nodes to arm an unconfigured
non-QUSB2 wakeup source on suspend, and capping interrupts at five
prevents describing an optional ss_phy_irq on the SuperSpeed controller.

Moving qcom,ipq9650-dwc3 to the hs_phy_irq constraint block (with
optional ss_phy_irq) would match the other Synopsys Femto V2 targets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-ctrl-v3-1-=
eec6c12cae2c@oss.qualcomm.com?part=3D1
