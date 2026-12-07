Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624554;
	b=wl8/L0UtLD1vK42BecqwcvQklUOXyGcBJogPESit8ZlHcDAVatZwe+Z8KFkHQI1yCW8V
	 prVj215U5wqdpzTBK5xl56ENQYl/U/nPvijk7yu3R4wgKHKMpoeJbwMV+b32ghZs1QQ3s
	 kSof1Yms1haKvg2GT2N0bonJOP0aQ6DE8lPIasNej0E9UHMU2ubUTkDzKyLbTAEIbn+G7
	 2oCpD3+xZTdrYkctEIBLVddtAEUONdl4DIK/198ccMbn3OPpgwiu2kyKXtgcUCYMrQBJ4
	 0WGPFEb41i52wByOyGW95bck4oxCl2pkOz3EOTW93nshbZE5ux9JomisngAT8gmSL1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DHYNAcm+v6/UlR7cy9m/XjK6f0dp0GhIZ5iFbyKCI9c=;
	b=iHCcDC5ZnFqHNhNsvw/JT0pBdvEKQialSR+ORN8gY3Aj0KIY/2SJ5TN3NgcR33IAueNa
	 v3cX396us5SypzsrdzuF3VrVhWe1VTF/6haWxoyF53/srAnRu/wEYxNvOdghnjj37hnGV
	 B2rVh4/qjd+rHZPXFg6BBFKpAOzEwGKjWtOSWwEV1yw68CoV+GwVd3f5jPn6iwqRZnLnY
	 aJ7p9SGgYZsSpcMMJozdDDge4CjAHPrSQn6qWQn5eGS/j4727WNrjFX5l9wYbfILh7oSK
	 yZXeb440PTrUg9UL8FUNk0EFzzfpIPfiOjaHTzPft7XJolfQO6tIDYj6K5nLpK5c5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPTxw6oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42620606A32F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPTxw6oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88E11F00936;
	Mon,  7 Dec 2026 06:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624553;
	bh=DHYNAcm+v6/UlR7cy9m/XjK6f0dp0GhIZ5iFbyKCI9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPTxw6oaa431SirpYMTXPicPGADYD5qM6M8TEs/4BWM7mqE8utjq9bDfJBS07KZHc
	 y3ApdJ0q083Hf+8lGpCldOgUdczoyiNHY8UGEZb/QFyOEdE1d1qBHX+EM3JPuQJ1qQ
	 seFj7IERTSc3T+1Wm7ukehsuEv13WcjO36ZQBBZ85hobMQStRrFZn1duud+O5FAPPJ
	 PseUBf9FJj209JDmz8Z8orxMA7VQJ8JUK/R7GgTJ2+0gRzMRevZH4gvlDCMh5TcmbV
	 lWmtQxyNYQgmSAyuZQFdbnwKKGvbjMB7sP3aXnWDeuv2vQsELUfDOzzKsDBja//t6s
	 Si16Xtx3kd8vA==
Message-ID: <sashiko-outbox-253393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is
 used
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chen-Yu Yeh" <chenyou910331@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207060320.56248-1-chenyou910331@gmail.com>
References: <20261207060320.56248-1-chenyou910331@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:22:33 +0000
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
- [High] usb: dwc2: dwc2_hcd_init() leaves PHY in device mode under
  host-only dr_mode
--

commit da28289c8f71c26d05e3a4ace3d0b3b407f22991
Author: Chen-Yu Yeh <chenyou910331@gmail.com>

usb: dwc2: Skip HCD PHY setup when a role switch is used

This commit sets hcd->skip_phy_initialization in dwc2_hcd_init() when a USB
role switch is registered and a generic PHY is present, so usb_add_hcd() do=
es
not override the PHY mode configured by dwc2_drd_init().

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index b2ad1313dbc7d..805d8338c8e63 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -5334,6 +5334,16 @@ int dwc2_hcd_init(struct dwc2_hsotg *hsotg)
>  	if (!IS_ERR_OR_NULL(hsotg->uphy))
>  		otg_set_host(hsotg->uphy->otg, &hcd->self);
> =20
> +	/*
> +	 * With a role switch, the PHY mode is set by the dwc2 DRD code
> +	 * according to the role. Without this flag, usb_add_hcd() would
> +	 * set the PHY to host mode and override the role chosen at boot.
> +	 * Skipping is safe because dwc2_lowlevel_hw_enable() already
> +	 * initializes and powers on the PHY.
> +	 */
> +	if (hsotg->role_sw && hsotg->phy)
> +		hcd->skip_phy_initialization =3D 1;

[Severity: High]
Can this leave the generic PHY in device mode when hsotg->dr_mode is
USB_DR_MODE_HOST?

With CONFIG_USB_DWC2_HOST=3Dy on a board with usb-role-switch and
role-switch-default-mode =3D "peripheral", dwc2_get_dr_mode() sets
hsotg->dr_mode to USB_DR_MODE_HOST, but dwc2_drd_init() checks
role_sw_default_mode first and sets the PHY to device mode:

drivers/usb/dwc2/drd.c:dwc2_drd_init() {
    ...
	if (hsotg->role_sw_default_mode !=3D USB_DR_MODE_UNKNOWN)
		is_host =3D hsotg->role_sw_default_mode =3D=3D USB_DR_MODE_HOST;
	else
		is_host =3D hsotg->dr_mode =3D=3D USB_DR_MODE_HOST;

	ret =3D phy_set_mode(hsotg->phy,
			   is_host ? PHY_MODE_USB_HOST : PHY_MODE_USB_DEVICE);
    ...
}

dwc2_ovr_init() instead gives hsotg->dr_mode =3D=3D USB_DR_MODE_HOST preced=
ence
and forces the controller into host mode.  Previously usb_add_hcd() restored
the PHY to host mode, so skipping it here leaves the PHY in device mode and
breaks USB host enumeration at boot.

Checking hsotg->dr_mode !=3D USB_DR_MODE_HOST here, or giving
hsotg->dr_mode =3D=3D USB_DR_MODE_HOST precedence in dwc2_drd_init(), would=
 avoid
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060320.5624=
8-1-chenyou910331@gmail.com?part=3D1
