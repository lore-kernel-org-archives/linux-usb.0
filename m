Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181391;
	b=EblfUQwfJO9M6WKval8WFVmMG7i5z2hpAREppAB15MN3Ra+c9bY5LyY1LNKUbwQDLM+3
	 578I9m2dBi902bWAsUshyhIZLrGdwk8vVh8bjQAkm1G2f+oHWQzG4OmZDsPezo5Y6KjAl
	 d3C1vS6DBw+cRzsaZL++FuoU13nXwwOZZ+x4yccvk1bK6Mz+SzNEom8fNtSmMC60hKHOP
	 nI6btilZo4Vyr/sf9eZjRPqb8TL2TnUSian0BGmdKTNGOJ3gwPAntBk/T8emPaH5Kep0H
	 Q4L3C3Cf30DzSruHf6++byfl03dqdx326hC9asnS080pmvALNouCUsfW4inVnvUi/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jCzGwVvQGpf2lsQomqgvWfjKRBGeuOw2yA1BilP3aLY=;
	b=otxpppFHNuBMw9UArbJMpquxTmiHVur/vn77MrVoDENsTETGSuIUAVOrF5QO//FA/Jcc
	 STx2nqQhdauj7kPecVu2svg0yxbB5fAbJhOWg8eaKKp5Fb0/eezoPpS7yIReumw0RR+Yv
	 T1nCaYotMCgtTbOws9L3sLz33RFJ4vIOmavA8lBOBkpda9jhuyWn0X3OYlucF4FoTea1r
	 9sLsohUlK6mwgzjuDbCIFTce9pZ9QTaTtMbpFoyZYRvDTbT5z5MW7kEBRPe+8stb+vhdQ
	 hgWZgqFzL7AGOlB8/dxasIKJjl5xiRecTF4iZ/Pi7ErO+lKBuPIOPMiMP0XY8aShzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RS9dTGfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC14606A31D;
	Sun, 13 Dec 2026 17:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RS9dTGfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299351F01562;
	Sun, 13 Dec 2026 17:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181390;
	bh=jCzGwVvQGpf2lsQomqgvWfjKRBGeuOw2yA1BilP3aLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RS9dTGfGgSslFcXSiCgvrraMMKjS0zk70HEyykjIOOouABFHyp33lqgCYKCpQAfZm
	 8Ea9MBFNMJI7x5vTBguO6w5vGk9ciX25dHUqHfoNRSWeeMkWgDJF6N1Nz8CsRoSc1r
	 CUNPmkVr5EIZHWXOPFhko2NIeYAAETtUjRQ4dYF00Iv1GDafeh+6Mg6UqYBXjMVqQD
	 1a1yU3KdIHY0JvtWwbRGqGBYIyDc5Mt+omnHzt+gWDi6OzyQ+ZnK3YreygNxqFXCdH
	 ovHGynszAIAEHk0r0KWgWqU/rAvbgkbPg++EadsWu2riRfFxoGtBeOnC5Y3xvao9mh
	 dF6tHRG9JfgBQ==
Message-ID: <sashiko-outbox-267021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] phy: mediatek: xsphy: Force the session on ports
 without VBUS and ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v2-4-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-4-0ed499698d2f@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:03:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: mediatek: xsphy: mtk_phy_set_mode() ignores
  PHY_MODE_USB_HOST_SS
--

commit decabdcf05919aade81575754c32585aad1267cc
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

phy: mediatek: xsphy: Force the session on ports without VBUS and ID

This commit adds support for the mediatek,force-vbus property on USB2
ports without VBUS and ID inputs, deriving the forced session signals
from the PHY mode and reapplying them on power-on.

> diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/=
phy-mtk-xsphy.c
> index 4c2db497a8f80..09d5c8df20720 100644
> --- a/drivers/phy/mediatek/phy-mtk-xsphy.c
> +++ b/drivers/phy/mediatek/phy-mtk-xsphy.c

[ ... ]

> @@ -252,9 +238,61 @@ static void u2_phy_instance_set_mode(struct mtk_xsph=
y *xsphy,
>  	default:
>  		return;
>  	}
> +	inst->mode =3D mode;
> +
> +	/*
> +	 * Without VBUS and ID inputs, the mode is the only source of a session:
> +	 * report a valid one in host and device modes, and an ended one in OTG
> +	 * mode, which the controller sees as VBUS going away.
> +	 */
> +	if (inst->force_vbus) {
> +		tmp &=3D ~P2D_RG_SESSION;
> +		tmp |=3D P2D_FORCE_SESSION | P2D_RG_IDPULLUP;
> +		if (mode =3D=3D PHY_MODE_USB_OTG)
> +			tmp |=3D P2D_RG_SESSEND;
> +		else
> +			tmp |=3D P2D_RG_VBUSVALID | P2D_RG_BVALID | P2D_RG_AVALID;
> +	}
>  	writel(tmp, inst->port_base + XSP_U2PHYDTM1);
>  }
> =20
> +static void u2_phy_instance_power_on(struct mtk_xsphy *xsphy,
> +				     struct xsphy_instance *inst)
> +{
> +	void __iomem *pbase =3D inst->port_base;
> +	u32 index =3D inst->index;
> +
> +	mtk_phy_set_bits(pbase + XSP_USBPHYACR6, P2A6_RG_OTG_VBUSCMP_EN);
> +
> +	/* Forced session signals follow the mode, not the power state */
> +	if (inst->force_vbus)
> +		u2_phy_instance_set_mode(xsphy, inst, inst->mode);

[Severity: Medium]
Can a standalone xhci-mtk host port with mediatek,force-vbus stay stuck
in PHY_MODE_USB_OTG with an ended session?

xhci_mtk_probe() -> usb_add_hcd() tries PHY_MODE_USB_HOST_SS first and
only falls back to PHY_MODE_USB_HOST when set_mode returns an error:

drivers/usb/core/hcd.c:usb_add_hcd() {
	...
	retval =3D usb_phy_roothub_set_mode(hcd->phy_roothub,
					  PHY_MODE_USB_HOST_SS);
	if (retval)
		retval =3D usb_phy_roothub_set_mode(hcd->phy_roothub,
						  PHY_MODE_USB_HOST);
	...
}

u2_phy_instance_set_mode() ignores PHY_MODE_USB_HOST_SS via its default
return without updating inst->mode, and mtk_phy_set_mode() still returns
0.  That suppresses the fallback to PHY_MODE_USB_HOST, so
u2_phy_instance_power_on() replays the initial PHY_MODE_USB_OTG and
forces P2D_RG_SESSEND with VBUSVALID, BVALID and AVALID cleared,
breaking USB2 host mode.

Returning -EINVAL for unhandled modes from u2_phy_instance_set_mode()
and propagating it from mtk_phy_set_mode() (or handling
PHY_MODE_USB_HOST_SS as host mode) would let usb_add_hcd() establish a
valid host session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v2-0-0ed499698d2f@yahoo.com?part=3D4
