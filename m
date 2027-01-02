Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884280;
	b=L3CRDwnqp1Kbwqbd0MqCJQSWeoZx8jvTb2qYlo1f7yfNeJLlXhukZfs4I4hA1xWsf4R/
	 FBfPo7Qu3TVGceWkYSEirNIbCy7hZjtPZJp8JtzJo38xbY8Mpt7VQnxE7fUAucjTg9etD
	 Qv9N+g35XHeBoANRGip3hIWZbfMU5TEsR8RIdYwIe9gWJjFMhVkI+NW0s3vr/1d/v085E
	 IdIycUbmfIooCrdPyHLvGhZLbfb08/TGIrn7X5IRe90nI/BWH1CYvnDsapiSUOp/PT0Fb
	 6L6RbIphuq6S1IZV5gApeVW1L/MJP8ykCkw+A0kQ9iZPhO+chlHMrwtPDCVlew9jBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aO4mbPByHss2kZp5/ulsmp8+LLGs24M6fTaKx/sdos4=;
	b=SFs1KsWuw4mHvyMtqPsv+REnvIDLniY5W+gu8/oYReeliZdHEKwM+9GkILPC4W4LSOrT
	 Sgy402fe0X65eEAExVocMF28FyQm4PCNtjpRh9yNyOzr+JyBr/y5uSFi9teWwaYOdHAxR
	 xL8r2GesDnZmtQF6xpX+Syt3Sodxt2lIm37rsuqK8n1734Ye/Uh6oQOuDIqSPg/jCD/RE
	 EOPnqkrUVFE2Rre2BRZiSItVkikIM2dU2Ucphje7RHJmaKYId5NiH72nFVPGLihDvFTNt
	 AJOpnh8iS50sKpT8X/AKdu7WXswUnSu1P4F7W9MeRUNLdEfFE/c5xw7OkEXzKg2myOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXOuE6v9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD44606A31F;
	Sat,  2 Jan 2027 10:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXOuE6v9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98A41F000C4;
	Sat,  2 Jan 2027 10:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884280;
	bh=aO4mbPByHss2kZp5/ulsmp8+LLGs24M6fTaKx/sdos4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FXOuE6v9sJQeN5g3xfykiUzZTKE09qngtK5Fs/jkkAqomC27PDIexURJ2uYiVHkrj
	 1kPdTBH5wWOFbhjwkgFyUaJxNXcnQEHiLwZpH7xA2ZKEU2lOhNE0RFv3Ax/j3SIum3
	 zVIYmRHtdZdSvfJcKhAsZxOgzBgE0nHz6w46T2qxHLcNoMWn6YNACyloSsaI0MHZvn
	 mUH00UmBjr2hyrxzISEduldlRJp03NHGjNnZg2hPtTPBMQ7Yf9a5KNwqQ1fySW45JN
	 3nF22fjQ9n3hRklw0mekVWqyE59nSdp8qqshuYiN5w9opjk+T6qOS7YeP0ueREcjn9
	 tj1QZlmqBny3Q==
Message-ID: <sashiko-outbox-295299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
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
Date: Sat, 02 Jan 2027 10:04:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: zte: swapped otg and utmi clocks in hsic node
- [Medium] ARM: dts: zte: swapped otg and utmi clocks in usb node
--

commit c3daa78081c3446876e65709b95614bf0dea4715
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

ARM: dts: zte: Declare the HSIC controller node

This commit adds the disabled hsic (usb@1600000) dwc2 controller node to
zx297520v3.dtsi.

> diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zt=
e/zx297520v3.dtsi
> index 16c6e0dfb0623..b7a3f978cee38 100644
> --- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
> +++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
> @@ -201,5 +201,28 @@ usb: usb@1500000 {
> =20
>  			status =3D "disabled";
>  		};

[Severity: Medium]
Are the "otg" and "utmi" clocks swapped in usb@1500000, added earlier in
this series in commit "ARM: dts: zte: Declare nodes to enable the board's
dwc2 controller"?

In drivers/clk/zte/clk-zx297520v3.c, ZX297520V3_USB_PCLK is the AHB bus
interface clock and ZX297520V3_USB_WCLK is the 24 MHz MPLL-derived clock,
whereas dwc2 expects "otg" to be the bus clock (hsotg->clk) and "utmi" to
be the optional PHY/UTMI clock.

If a board enables usb-role-switch on usb@1500000, dwc2_drd_role_sw_set()
enables only hsotg->clk before accessing GOTGCTL and GUSBCFG when
ll_hw_enabled is false.  With ZX297520V3_USB_PCLK still gated, those MMIO
accesses return 0 or hang the bus, and this also sets an inverted DT ABI.

Listing ZX297520V3_USB_PCLK first (for "otg") and ZX297520V3_USB_WCLK
second (for "utmi") would match the dwc2 binding.

[ ... ]

> +		hsic: usb@1600000 {
> +			compatible =3D "zte,zx297520v3-usb", "snps,dwc2";
> +			reg =3D <0x01600000 0x40000>;
> +			interrupts =3D <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_P=
CLK>;
> +			clock-names =3D "otg", "utmi";

[Severity: Medium]
Are the "otg" and "utmi" clocks also swapped here in hsic?

ZX297520V3_HSIC_PCLK is the AHB bus clock and ZX297520V3_HSIC_WCLK is the
480 MHz UPLL clock in drivers/clk/zte/clk-zx297520v3.c.  If a board enables
hsic with usb-role-switch, dwc2_drd_role_sw_set() only enables hsotg->clk
("otg") before accessing GOTGCTL and GUSBCFG when ll_hw_enabled is false.

With ZX297520V3_HSIC_PCLK still gated, those MMIO reads return 0 or hang
the bus.  Listing ZX297520V3_HSIC_PCLK first (for "otg") and
ZX297520V3_HSIC_WCLK second (for "utmi") would match the dwc2 binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-zx29usb-v3=
-0-2faf7ef5fd8f@gmail.com?part=3D6
