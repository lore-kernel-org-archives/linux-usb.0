Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074525;
	b=CyTlD+fGshBk+SZSMChaCg31K1U8tG8vtCROUbZ8xW0dMXCz9Kv5AKT/EWph1s1pd53j
	 2f2EWrU9ceGr+naeiMAoBoFR2HorJquhM+cLAFQuvKY4evJHROqKZpmiM+WIQwhkXgwzZ
	 B0tzyw0lbYqr6daaHHIIcOwvnZxUf8rXPPgHdTmtYsw0h1HADXjD9anyPRIlE00TvtE5/
	 Yvnl/UYCMh3YX6WGFae17LY+3C2wu5oqJTxIe6ovTUSGV3bkaxcmeOb0tGBw3fkTT9PcT
	 Rvo+egpIwRYfxI17QLksQ5jXzF5+LC1y7NRSlodWmDzfEwlOQmstV/XHEOxPfJsjKhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IuukP5iTZYNyVra/JcQBAwYF6purnLZ9aZs4zrX6d54=;
	b=BLPl1YLzL9/8ha+QLZ6FPhzdxHpcdBjLrBeKf+uQeJbfRPCgu3RSsTjboVw36OV7/bGh
	 qdQAvEVMRhYhrgbnmKQW79tuLfnOKYgF6Y88BNA9SWkamBbQH62LcID8CSAkxxwbsewZh
	 6E+fJ5dqWRY6O1DYKPDJ1KmDvsewVWLwLC5eOiEixl58Pvwu40k/tsYtW+P9oS00SjVQK
	 5FXAi3Vz3nTAn+P1v4EL9XksxeMoFNNm8yGUszT5iWqyhQBnwR0lSqkVfxfMCzpGIu6Em
	 SL/4kW3oIqb5b9Wcf6i5Ge/7VJ6iX25RGQ/yHGlO0s1rL15WbboODFlhrYlBJ/ocCxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEmrar+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1E0606A31A;
	Sat, 12 Dec 2026 11:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEmrar+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BB21F00936;
	Sat, 12 Dec 2026 11:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074524;
	bh=IuukP5iTZYNyVra/JcQBAwYF6purnLZ9aZs4zrX6d54=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEmrar+cpBacCWVDVwHiW+jAa1yYRzIgtEkJWKH3qDJgWxArnm42NkNcOjItqo0f9
	 I7185ZJw4sAyX1JhHfzywwUzvUYKH8K4SfAK/QUqCxowNtrShfk56wFch8HrB0ux62
	 JPXBqxO8ZhHleKRUJyjCgUvAd51geeLW4O7EPtnNgQo+r9vOgYcJ+sMhO0sBxfQKFx
	 sINY87bhqV1nv9vM6JP4Pdo0Vx5Y7WBWlbX6Zz35zUdpmid0eN1MdMDcMRn72D/Fhc
	 q0iS/89FeQKeMT6P3cnqP2dIIxCegLpmMZ/rQOcylfGb14eXJvE+FDkx647tD3YaZL
	 Lb3NVEb2UUUIw==
Message-ID: <sashiko-outbox-265475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-6-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-6-tanure@linux.com>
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
Date: Sat, 12 Dec 2026 11:22:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: t7 USB nodes use edge-rising instead of
  level-high IRQs
--

commit 86c937f5f800f23008824996df2a06e134d88c17
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the USB controllers

This commit adds the usb0 and usb1 controller nodes and their USB 2.0
PHY nodes to the Amlogic T7 device tree.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca20..28c98ce13526d 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -247,6 +247,32 @@ soc {
>  		#size-cells =3D <2>;
>  		ranges;
> =20
> +		usb1: usb@fdd00000 {
> +			compatible =3D "amlogic,t7-usb";
> +			reg =3D <0x0 0xfdd00000 0x0 0x8000>;
> +			clocks =3D <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts =3D <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
> +			power-domains =3D <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets =3D <&reset RESET_USB>, <&reset RESET_U2DRD>;
> +			phys =3D <&usb2_phy1>;
> +			phy-names =3D "usb2-phy";
> +			usb2-lpm-disable;
> +			status =3D "disabled";
> +		};
> +
> +		usb0: usb@fde00000 {
> +			compatible =3D "amlogic,t7-usb";
> +			reg =3D <0x0 0xfde00000 0x0 0x8000>;
> +			clocks =3D <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts =3D <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
> +			power-domains =3D <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets =3D <&reset RESET_USB>, <&reset RESET_U3DRD>;
> +			phys =3D <&usb2_phy0>;
> +			phy-names =3D "usb2-phy";
> +			usb2-lpm-disable;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should the usb0 and usb1 interrupts use IRQ_TYPE_LEVEL_HIGH instead of
IRQ_TYPE_EDGE_RISING?

Both nodes bind to xhci-plat, which requests the IRQ with IRQF_SHARED
and no edge-retrigger handling, while gic_configure_irq() programs the
GIC-400 SPI as edge-triggered.  Other Amlogic SoCs (such as
meson-g12-common.dtsi) use IRQ_TYPE_LEVEL_HIGH for their USB nodes.

If SPI 130 and 131 are level-sensitive in T7 silicon, a line already
asserted before request_irq() (for example across a warm reboot) will
not produce a rising edge, leading to missed interrupts and stalled USB
event rings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103055.1708=
62-1-tanure@linux.com?part=3D5
