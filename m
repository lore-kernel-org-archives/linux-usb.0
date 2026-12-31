Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710665;
	b=e4H+Xz3uGwbubZRHky2QVnrhhudVtg32z/ESdJegConmXlpcHXzQCU47j7gDDTsrI9Wa
	 /x+3W3cK7Fq+XcswSOHn+zwv23HrJuJIWQU1zKarRgA34ibdJotAHPsPUDpg7HY/7pGLq
	 v8AHj5XrzqGHrVeuPFWtygvFxBKMRR7cjk4eooTZ5TSdG3Rq12TajenSvIWb2HR+G23Qd
	 I6clDxCPvIAAueJ6IakjtxRBa4ZZNWAxMw+CzK+xuCWK6Y2kvgMqL38+zNRPdEZC4fodm
	 wnx+FRv+VCvD5PJHmyxnTML/ufUOQnksgOJILNX9ki5a+OzUuO1rYvGGbLPMYkisYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/wTifDsFN1JAZdJwXlxt5MW2su+JzbawOLSX2Jt4yU4=;
	b=NbMLJPtXfm96FTswDfKbvxrCrATk2XvI/pO58KVsg8lIQAe8jcNb4W0cHxyI1UGG2KU2
	 RwmgaSgY2u+BLqwVdlKrB2VwL3gu36/bAezxliCDQ5El7qiiMwMv41e+5p68wo71EZGgR
	 Ne658vYa3DoY+WnZr18wNO+txq+EBK1KomPOOZtBSlMx8Yjqh60/B+JyDQYppEeZhSPx/
	 ddM+9gE54xIen8qEVCzgNxDXs7Rat/vz3x9dY+xklZzIBQ65AEtjjH0nQNn/XBhF3JcMc
	 hFRrIwWbZMqdn7xc5WRdcCgRQA93INDQwCftV9PGIC+RQasV8rPIRSK8xvwFL6MZpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBXPFp3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94522606A31F;
	Thu, 31 Dec 2026 09:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBXPFp3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3781F000DA;
	Thu, 31 Dec 2026 09:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710665;
	bh=/wTifDsFN1JAZdJwXlxt5MW2su+JzbawOLSX2Jt4yU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nBXPFp3fCSnmvb0+l2ypsiImwQrjuSIOpeAeEoSqfowXq2T5ZIHEvjbPie08yUcRn
	 vWlraz0eDj7rwjPfgpMeaJ8wmsy54SVl0GXRbK107KPB03o++9iXReUuVCaDj1Sb95
	 koOzlZI+lYeg3itoEpnL6ws+GTa3c2I4KFZMQVk/9uB1YFJ/ffhxaQb/HmK8XfIvw/
	 OI+COBslJ/PNlRUZ8vZiWmegjNgqkdxABFXzXqMwoYmFasENl0JXZj8o67xxxxfZQg
	 M0WW8BHjWbpLhpUXlt/laWSyoQN0bL+Lu1LiLsMJS6carr66rjlY5quz4U82dLkQWz
	 cm5BDUMhCADEQ==
Message-ID: <sashiko-outbox-293813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/13] arm64: dts: qcom: ipq5018: Add USB Super-Speed
 PHY node
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-9-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-9-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:51:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom-uniphy-28lp: PHY provider registered before USB3 mux
  setup
--

commit 16d18d31151f7324033a0da1a1d2e90de9b64c65
Author: George Moussalem <george.moussalem@outlook.com>

arm64: dts: qcom: ipq5018: Add USB Super-Speed PHY node

This commit adds the usbphy1 Super-Speed USB3 PHY node to the IPQ5018
device tree and wires it as a clock input to the GCC node.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5018.dtsi
> index 9f7dec08b63b8..6f58e6cd5cc0a 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
> @@ -179,6 +179,23 @@ usbphy0: phy@5b000 {
>  			status =3D "disabled";
>  		};
> =20
> +		usbphy1: phy@5d000 {
> +			compatible =3D "qcom,ipq5018-uniphy-usb3-phy";
> +			reg =3D <0x0005d000 0x800>;
> +
> +			clocks =3D <&gcc GCC_USB0_PIPE_CLK>,
> +				 <&gcc GCC_USB0_PHY_CFG_AHB_CLK>;
> +
> +			resets =3D <&gcc GCC_USB0_PHY_BCR>;
> +
> +			#clock-cells =3D <0>;
> +			#phy-cells =3D <0>;
> +
> +			qcom,phy-usb-mux-sel =3D <&tcsr 0x10540>;
> +
> +			status =3D "disabled";
> +		};

[Severity: Low]
Can a concurrently probing USB3 consumer acquire usbphy1 before the
TCSR USB3 mux is configured?

In commit "phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add support for USB3
PHY on IPQ5018", qcom_uniphy_pcie_usb3_probe() registers the OF PHY
provider before selecting the USB mux:

drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c:qcom_uniphy_pcie_usb3=
_probe() {
    ...
	phy_provider =3D devm_of_phy_provider_register(phy->dev,
						     of_phy_simple_xlate);
	if (IS_ERR(phy_provider))
		return PTR_ERR(phy_provider);

	if (PHY_IS_USB3(phy)) {
		ret =3D qcom_uniphy_usb_mux_select(phy, true);
		if (ret)
			return dev_err_probe(&pdev->dev, ret,
					     "failed to select usb mux\n");
	}
    ...
}

Since devm_of_phy_provider_register() immediately publishes the provider
on phy_provider_list, with fw_devlink=3Doff or fw_devlink=3Dpermissive dwc3
can acquire usbphy1 and reset the controller while the SuperSpeed pads
are still muxed away, leaving link training stuck in Rx.Detect.

Calling qcom_uniphy_usb_mux_select() before devm_of_phy_provider_register()
would close this window and avoid briefly exposing the provider on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D9
