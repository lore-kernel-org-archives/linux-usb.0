Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884120;
	b=JMUEsoNYmtA2y6AfUn2ip4plzVxXCJgG20YdelbloF3HRMWLNFz/BSVitnpsCj0rPDPB
	 Yl1gIEf8C0BuKNTx2Uyz0128n2a7ohcE2PRX7ibGTLrEKy9RCMuMq4Z36x9Y3iBymE2Om
	 xSwuzKhvTGJeyw9L/1cn1s4+2BvISkjdSCfcbsbasOgpRYPIdWN3NffSGYCWyAQ5Czytv
	 paaTTAQKOT5b+cIPDpOCiSSXSnViuYMAY353v7YFHg2EC17yQKvc8Q01nz0tkMM7w95H0
	 PPMqKMl7Vlg/Spbr2prbkM+qKA/AxquGthPXwXj46JO0iaOfDzgCsLhKzeQNUFwRGCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ar45w+VEtlBZEjctg0Ly98zVpfMOuJO4i2QoFnWjf4=;
	b=rKHBxkhRCNFtfM0y0C1LfH5I161N4xTwcAsd+zElVtD9SPWYetKxOEqC/sCPmXZge1E9
	 3rAhBJZPAqnzF9nMmkUgRkzpPvctIwxhol+FoeBgQTs+chZs2PX29OLDH6/h2wyDAaUyz
	 WvnI6lKbIGXyxFbw1m4C9oELtdAg03qFv0G30CvDXPhQOFMzrNWnVTgkPtKkrdxQNl1Z+
	 ELoHdywoP5QoeSYPBREyesX3A6x9eDDPAW7ARx17ABaGqx5z2q7OunwtxF3vJeYRZ3Zk8
	 vcgYig9jw89KnONIVZakfhW8GPgzom4T83aTe9DbW9iwm6x9iWRTcMxxeAYX4UhlMSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LA1zxdjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378B6606A31F;
	Sat,  2 Jan 2027 10:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LA1zxdjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413F31F000C4;
	Sat,  2 Jan 2027 10:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884119;
	bh=3ar45w+VEtlBZEjctg0Ly98zVpfMOuJO4i2QoFnWjf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LA1zxdjX4uf/+09/bmjKiyq4kDEso3PIHwUloJ9iCESCZqxbjVj95djcCIGYt62ck
	 FRcEfHumNJ10F0sKGvWEAQR1yhp76fDou7aRqORIG9H8BSAoEkRx9CvZeaoxyEOpRw
	 OB3XeRlKrmjq32Du09Wyk5n0EhVrx6dKx3bJIPZMwt29OLaG1PYqud0hNO+xh6VIuT
	 lDemdczGRQ1/+bvXtnQdg8NeU22zrlfLTl4w6obsP/0m/+V3s4cNAZo3YdVxStv/3O
	 CDpMNO7xqaE5TKncakX36EmeFrJmDwml8kAi8TnPa1lh8fJZJcgCj8ZgFbIL2AxvX8
	 qeKReYo04Unug==
Message-ID: <sashiko-outbox-295295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] ARM: dts: zte: Declare nodes to enable the
 board's dwc2 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-5-2faf7ef5fd8f@gmail.com>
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
Date: Sat, 02 Jan 2027 10:01:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: zte: inverted otg and utmi clocks in usb@1500000
--

commit ab5bd5119f51dc95243a838e46e12fd677acd209
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

ARM: dts: zte: Declare nodes to enable the board's dwc2 controller

This commit adds the socsys syscon and dwc2 USB controller nodes to the
zx297520v3 SoC device tree, and enables USB on the D-Link DWR-932M board.

> diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zt=
e/zx297520v3.dtsi
> index ebac3cd137df4..16c6e0dfb0623 100644
> --- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
> +++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi

[ ... ]

> @@ -176,5 +185,21 @@ uart2: serial@140d000 {
> =20
>  			status =3D "disabled";
>  		};
> +
> +		usb: usb@1500000 {
> +			compatible =3D "zte,zx297520v3-usb", "snps,dwc2";
> +			reg =3D <0x01500000 0x40000>;
> +			interrupts =3D <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCL=
K>;
> +			clock-names =3D "otg", "utmi";

[Severity: Medium]
Are the "otg" and "utmi" clocks swapped here?

In drivers/clk/zte/clk-zx297520v3.c, ZX_CLK_USB_PCLK is the AHB bus clock
for USB register access, while ZX_CLK_USB_WCLK is the 24 MHz functional
clock.  The dwc2 binding and driver expect "otg" to be the bus clock and
"utmi" to be the functional clock.

Paths like dwc2_drd_role_sw_set() enable only the "otg" clock before
accessing registers when ll_hw_enabled is false, which would leave the AHB
bus clock gated.  Listing ZX297520V3_USB_PCLK as "otg" and
ZX297520V3_USB_WCLK as "utmi" would match dwc2's expectations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-zx29usb-v3=
-0-2faf7ef5fd8f@gmail.com?part=3D5
