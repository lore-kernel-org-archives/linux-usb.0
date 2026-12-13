Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181934;
	b=Hr5+7tR60dPeRsCA0MdpA6xFYU4hQGX+F42tp9tgVEaFIco51UtVkGRsDnCj7vPBcbc4
	 NuFiXfTjEvmvEV6EIG4lHnDGaOhpMGBHpEOM9jvwM+mFAcb9qQJ7LRqIX0e/57uUyA8zN
	 uXjh6Ak2axfcCP74nK3DeBS3mquCOO+yqCBdQPWkl/kEI/fGGBPrWhCDeM9/TObur1eBS
	 pRjyBzjeVCrm+nN6H3U283S09BYeEvIpFwA0hrrUqF0VETdqOh4H857No6IBGbiqmDQ39
	 vGAoejKkVJ7M6utR3gNBWtKmhlU0MaaXVURCXSQkYf8L1ZZu4SF28Cy0N4dgZtXSxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jAYZmnyaCOOD/SGIk0tlQfN3gKmE+X3qDwlSEYBcL8M=;
	b=DZxOZvkqMoQr1D2vEKuNzYVpACWDtq2RbZurnj1TveD/A1n1ErpFDL9k5M+tt9nZEPV9
	 Q9Q6wZPVqJGsKTdcVErkvF1s3FZiiPTldRBZNMaRtvkgIdG3EXkazbRoLWPgW7j/SBi/f
	 leRQzjl6xsQs/b1byXADxLTL7ZctIOSujEJldgIYRxQwdH/MlTN0xpWWJ/LMvDhcy3AP1
	 rfZ4eYK7+G+dOHp7E3hlgEl/3cikRyQCWFO8a/3KL6cLc0sJY1mghDaJqOPHEonEz/Xj7
	 AnjxWQl9UEaOZCayQKAiQZu0z22LHtZHLPcW5xW4tjhoJABwkS2qMKdz+j/LYZK2RXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTSZFuj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCA9606A32C;
	Sun, 13 Dec 2026 17:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTSZFuj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50ED1F00936;
	Sun, 13 Dec 2026 17:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181934;
	bh=jAYZmnyaCOOD/SGIk0tlQfN3gKmE+X3qDwlSEYBcL8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MTSZFuj7CglZeNXn5tJNaV9z0euyikR3qPLy9zB9UHpbVWAIo2dSAwHJb6s79S2FX
	 Qto1/0VkoRNtHBZ5ExNs2AwoZM+9JI7jec5FuCGxcOl2s0DOaQkzjPlxWy6Dk7g5Fw
	 qX8C4genFsE+BBI+oF2Eb3eZ+4lvVA/7Amokt2qqlLhBSYE39/kbUFaRP5HgbkIur1
	 +0vPrDY5s8U5reXtMfl9TAmV39zVr9nRM1y26IR4WzBMO8LCV9ydMje5/r2CwQx5G9
	 BpRm+c0oJXp6sX07frkIde+8jSvu0r2/NmkoaZL7hPCjCdzOBoqAR0n5m1fnJI7DlT
	 /0i+C44Nf5TBg==
Message-ID: <sashiko-outbox-267044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/12] phy: mediatek: xsphy: Add a BC1.2 detection
 submode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-9-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-9-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:12:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] phy: PHY_USB_DEVICE_BC12 submode lacks release and misbehaves
  on other PHYs
- [Medium] phy: mediatek: xsphy: mtk_phy_power_on() calibrates with
  BC11_SW_EN set
- [Low] phy: mediatek: xsphy: mtk_phy_set_mode() clears BC11_SW_EN on
  no-role modes
--

commit f312702946e7a635322a5efbdeabf39ac72b69f8
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

phy: mediatek: xsphy: Add a BC1.2 detection submode

This commit adds a PHY_USB_DEVICE_BC12 submode to PHY_MODE_USB_DEVICE
and implements it in the MediaTek XS-PHY driver by toggling
P2A6_RG_BC11_SW_EN to route D+/D- to an external BC1.2 detector.

> diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/=
phy-mtk-xsphy.c
> index 4c2db497a8f80..d9407fdce0e20 100644
> --- a/drivers/phy/mediatek/phy-mtk-xsphy.c
> +++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
> @@ -471,6 +471,15 @@ static int mtk_phy_set_mode(struct phy *phy, enum ph=
y_mode mode, int submode)
>  	struct mtk_xsphy *xsphy =3D dev_get_drvdata(phy->dev.parent);
>  	int ret;
> =20
> +	if (mode =3D=3D PHY_MODE_USB_DEVICE && submode =3D=3D PHY_USB_DEVICE_BC=
12) {
> +		if (inst->type !=3D PHY_TYPE_USB2)
> +			return -EINVAL;
> +
> +		mtk_phy_set_bits(inst->port_base + XSP_USBPHYACR6,
> +				 P2A6_RG_BC11_SW_EN);
> +		return 0;
> +	}

[Severity: Medium]
Can mtk_phy_power_on() now run u2_phy_slew_rate_calibrate() while
P2A6_RG_BC11_SW_EN is set?

Previously u2_phy_instance_init() cleared P2A6_RG_BC11_SW_EN and nothing
set it again.  Now a BC1.2 consumer that calls phy_init() and
phy_set_mode_ext(..., PHY_USB_DEVICE_BC12) leaves it set when
mtk_musb_init() or mtu3_resume_common() calls phy_power_on() first.

Sibling MediaTek USB2 PHY IP in an7581_usb_phy_u2_init() explicitly
clears BC11_SW_EN around slew-rate calibration; calibrating with it set
risks timing out the frequency meter and falling back to the uncalibrated
default, or disturbing D+/D- while the BC1.2 detector is attached.

[ ... ]

> @@ -478,6 +487,13 @@ static int mtk_phy_set_mode(struct phy *phy, enum ph=
y_mode mode, int submode)
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * D+/D- stay with the BC1.2 detector until a role needs them, without
> +	 * one (OTG mode) there is no data path to give them back to.
> +	 */
> +	if (mode !=3D PHY_MODE_USB_OTG)
> +		mtk_phy_clear_bits(inst->port_base + XSP_USBPHYACR6,
> +				   P2A6_RG_BC11_SW_EN);
>  	u2_phy_instance_set_mode(xsphy, inst, mode);
> =20
>  	return 0;

[Severity: Low]
Should P2A6_RG_BC11_SW_EN only be cleared for PHY_MODE_USB_HOST and
PHY_MODE_USB_DEVICE instead of every mode other than PHY_MODE_USB_OTG?

u2_phy_instance_set_mode() ignores any other mode, so passing
PHY_MODE_INVALID (as musb_gadget_stop() does when no role is active)
disconnects D+/D- from the BC1.2 detector without activating a data role.

Also, an unrecognized non-zero submode with PHY_MODE_USB_DEVICE falls
through to normal device mode instead of returning -EINVAL.

> diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
> index 8de60875a481a..1c576c4e761df 100644
> --- a/include/linux/phy/phy.h
> +++ b/include/linux/phy/phy.h
> @@ -51,6 +51,9 @@ enum phy_mode {
>  	PHY_MODE_TBT,
>  };
> =20
> +/* Submode of PHY_MODE_USB_DEVICE that routes D+/D- to the BC1.2 detecto=
r. */
> +#define PHY_USB_DEVICE_BC12	1

[Severity: High]
Does overloading PHY_MODE_USB_DEVICE with PHY_USB_DEVICE_BC12 break both
other USB2 PHY drivers and controllers that do not call phy_set_mode()?

Existing USB2 PHY drivers (such as
drivers/phy/mediatek/phy-mtk-tphy.c:mtk_phy_set_mode()) ignore submode,
force USB device mode instead of routing D+/D- to the BC1.2 detector,
and return 0, so callers cannot detect an unsupported PHY.

In addition, there is no symmetric way for the BC1.2 consumer to release
P2A6_RG_BC11_SW_EN without modifying role signals, and phy_exit() does
not re-run u2_phy_instance_init() while the controller holds phy_init().

On drivers/usb/mtu3/ (which switches roles via IPPC registers in
ssusb_mode_sw_work() and never calls phy_set_mode()) or fixed-peripheral
mtk-musb, P2A6_RG_BC11_SW_EN stays permanently enabled after BC1.2
detection and breaks USB2 data transfers.

Finally, phy_set_mode_ext() updates phy->attrs.mode to
PHY_MODE_USB_DEVICE on success even though the PHY did not enter device
mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D9
