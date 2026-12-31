Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710818;
	b=IUiys2vXkPQw89AodulvNC2Q6Q7pIq0JvhPONFH5qhTQDJ3uORFtTM1zJE9zwvm/rP4Q
	 dz6aXIZaxnAeCZRdzZ8ct1/7zslNSeeKBDxQvSmIjVhLvmlJnjcad3aNood/XREjh3Brh
	 P8h+4LbrfvtQFum1sj26XIsH0gLvE3iXYrAbu1D0LI+6KoHY/HpNoCfTIctCrrX3P7ohM
	 gKLQCmuD1C77IzrKZ03pE5zhQo9AjZbcZMBuOld9c0B+cFP1dlioBAs8RHYVmN+Tzu3L0
	 rFxB96xRTO5Sb8EdXVsHJorTZQTfW5GvdK2V9AFAL44q7uucDXPcs6+iikb8csNs68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWvg8GZvpJGDwaTaRCwmL/1ckGbQw2zp06Ay0mGPg68=;
	b=xnAsDBtm7GN+dFxk10C4ublgT5JMnDbqY3r9YDvnVnR/Hackyy7xNjcRH5RD8Gm6DIqw
	 lJ6nML3zUh+xcT79rdkCcZ/IEKGmJr8IFUzvwVpA+JRaZiL6rp3QOTEcpUpHVKSsojGTC
	 P19SzVLMZnwCcCXaWTSW9H/eQt8iTBoYkj/6Eh9FEg8HTgVDzXQqVZcILSVBRo+3I2Rdd
	 02WixPEJ2dlA1Oirl83qZ73CHSgdk/zgUPzGGpJum2oNeONBxdxxNES385aONm7erfSnL
	 gA4erobB7hmDK9c4Wv/YeEsAW1c4QZ5CgHFkhsDcyP0A65XCbMC3BH6vUkjSBFuIDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXQAbNl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005B1606A31F;
	Thu, 31 Dec 2026 09:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXQAbNl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9591F000DA;
	Thu, 31 Dec 2026 09:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710817;
	bh=VWvg8GZvpJGDwaTaRCwmL/1ckGbQw2zp06Ay0mGPg68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hXQAbNl8vCp46gtE/B4U0F+KePV/dImgl8REYl9XIRUUZjxOMq6WPQnUL1bTPTR4a
	 nKBKHMhwCP8meg3JViubMPCqtI58nAGBRci8JcyW6+iWuIynOq6OsLqe0S5hw3s9GS
	 ggKWnktEm5sZdDXJQfNJaf+Mw/jZXtbNW5Hj9BfdYEkOUjRDr2qLmN4xqswW984R34
	 QUPc2aH7ZSgYo0E1i1PFBuWGZwxd+vlyNLu0sl6u1vr3k4Cz1amnPq/u546Zux83E8
	 LRofNZ0gjKXuOcIYELZgfh1XE65pAOMYUpYK41TE9rgtiD37VNOA5BS0IzvrvTe9Pk
	 mVP0UAVmDoGVA==
Message-ID: <sashiko-outbox-293821@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/13] arm64: dts: qcom: ipq5018-rdp432-c2: Enable
 USB Super-Speed PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:53:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: ipq5018-rdp432-c2: missing vdd-supply on
  usbphy0
--

commit 5957e876a28dcba0d093e650ae3da1cc985db296
Author: George Moussalem <george.moussalem@outlook.com>

arm64: dts: qcom: ipq5018-rdp432-c2: Enable USB Super-Speed PHY

This commit adds a GPIO-controlled 5V fixed regulator and enables the USB
Super-Speed PHY (usbphy1) on the IPQ5018 RDP432-C2 board.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts b/arch/arm64/=
boot/dts/qcom/ipq5018-rdp432-c2.dts
> index 1c1006ec50cae..451a07031d638 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
> +++ b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
> @@ -22,6 +22,14 @@ aliases {
>  	chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> +
> +	regulator_fixed_5p0: regulator-s0500 {
> +		compatible =3D "regulator-fixed";
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "fixed_5p0";
> +		gpios =3D <&tlmm 24 GPIO_ACTIVE_LOW>;
> +	};
>  };
> =20
>  &blsp1_uart1 {
> @@ -129,6 +137,12 @@ &usbphy0 {
>  	status =3D "okay";
>  };
> =20
> +&usbphy1 {
> +	vdd-supply =3D <&regulator_fixed_5p0>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Should usbphy0 also specify vdd-supply =3D <&regulator_fixed_5p0>?

Because regulator_fixed_5p0 has no regulator-boot-on property,
reg_fixed_voltage_probe() drives GPIO 24 inactive at boot until a consumer
enables it. Without vdd-supply on usbphy0, m31usb_phy_probe() falls back to
a dummy regulator instead of sharing regulator_fixed_5p0 with usbphy1.

In dwc3_phy_power_on(), usbphy0 is powered on before usbphy1, so
m31usb_phy_init() runs while the 5V supply is still off. On teardown,
dwc3_phy_power_off() turns off usbphy1 first before m31usb_phy_shutdown()
runs, and if usbphy1 is disabled or fails, usbphy0 never gets 5V power.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D13
