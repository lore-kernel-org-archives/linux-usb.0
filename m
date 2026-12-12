Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097925;
	b=ApF6Je8/3fMhcTVy4aQKhFuVGhg2i8ojdPeouUkEJvWe2kqECqPzzqMi02V2i9HX6lH7
	 a8aBtGTgaEqMY+R6nm4PRuhfNKIWIK/0XB0HuKXLEMDR2Ov4e05uACF9fQOjOP5ZHuy9n
	 5KsNTgW0Ooo+wD9XJSpkVpyvEWEJ7Dxy5FKGa0fW7ZPgC1goLNy0wq++NBCjH+RME0fb2
	 GHkjmWFH8LUHEmwfYwDGUyvaB/DyAC9bzAdGWyX2cBmieVSFWYj3Wu6dM3VRrDA1piNGw
	 8sKXUjRnO1wuSKgkHEjFYaUAWrbFKwPUZp/lR0yVJ49ATTtJZWAyiCEAftm4Jz4E2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bmDfvKGCHGDxqrcWVKw2B2WX12PXheFG+M2mWIpyCR8=;
	b=spa5Alb0HtbuuQiCan6lJPJn+/IcuJkXZM91VSNvXQMuMYx9hT1x+5dAvC+Wy7poRnR5
	 hWggVhvgOZ9R/pvFQ504vy17h+8Jspw2Gu9jsFbS5Cb878YB2hZ9vLm6JBgSYP1oCxUxg
	 xrxylDL+xMnFN4PxOn5FVSeh1HUX+IWxGsRMccnZMOtCaj40nMgufDAsmosQVGTybVhCs
	 m1hiDFzFx9unwtkPeN82C17yIInApmwVEBpIdORct+h4AdJ8GrvHrYOiTFXk7CcnVCVMQ
	 m+ibBTRvwE64MNWX6Kjmr/bQsv8EGqqKTN2ww+4CIUoEgw4PEdz9mz/HWIRCgBjUbYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjlmbIwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398BB606A31A;
	Sat, 12 Dec 2026 17:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjlmbIwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887D51F01562;
	Sat, 12 Dec 2026 17:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797097924;
	bh=bmDfvKGCHGDxqrcWVKw2B2WX12PXheFG+M2mWIpyCR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjlmbIwTRzzUbEwKwtT1uOK2HHRNl7KCeGp2/f33/CkyI5YYe/89CEGpghK0TA2Zs
	 rH5TMHB3hxveYeLlqKBMsJiIMatQt8etUm4LR6JVH+syzfiJynHGuFWdsWzcoMPWeI
	 4MPNqCFNKmflhYn8kTrar/UvaTxQEydaKwiEdib16ll6Hx0LxOE3s6nX3cZjQ+gXrH
	 cunywrg+P81MFkNDmgFmzRkzH1/y1E1HNsmgb11tVK4TiY7PIMOqlCi5motNRgepL4
	 HCNQPomCwEbnEL+0JneTDua8ABg9K8HKyBAFavNXARRJmKzHUCF3JhHKisS5GsUNub
	 vdFWlA5p/Djaw==
Message-ID: <sashiko-outbox-265847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] usb: dwc3: dwc3-generic-plat: Add Renesas R-Car
 Gen5 DWC3 xHCI USB controller glue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261212174244.158893-2-marek.vasut+renesas@mailbox.org>
References: <20261212174244.158893-1-marek.vasut+renesas@mailbox.org>
 <20261212174244.158893-2-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 12 Dec 2026 17:52:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: R-Car Gen5 USB2 glue init not restored on resume
--

commit ad780a3c6ab257ed70f51ee1956aeb9808abd695
Author: Thanh Quan <thanh.quan.xn@renesas.com>

usb: dwc3: dwc3-generic-plat: Add Renesas R-Car Gen5 DWC3 xHCI USB controll=
er glue

This commit adds Renesas R-Car Gen5 support to dwc3-generic-plat, performing
additional glue register programming during probe for USB 2.0-only
controller instances.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index ad09065825057..da5c3efcab2b1 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -72,6 +72,51 @@ static int dwc3_eic7700_init(struct dwc3_generic *dwc3=
g)
>  	return 0;
>  }
> =20
> +static int dwc3_renesas_rcar_gen5_init(struct dwc3_generic *dwc3g)
> +{
> +	struct device *dev =3D dwc3g->dev;
> +	struct platform_device *pdev =3D to_platform_device(dev);
> +	enum usb_device_speed speed =3D usb_get_maximum_speed(dev);
> +	bool usb2only =3D false;
> +	void __iomem *glue;
> +
> +	/* No USB 3 PHY in DT means this is surely USB 2 controller */
> +	if (device_property_match_string(dev, "phy-names", "usb3-phy") < 0)
> +		usb2only =3D true;
> +
> +	if (speed >=3D USB_SPEED_LOW && speed <=3D USB_SPEED_HIGH)
> +		usb2only =3D true;
> +
> +	/* USB2 does need additional register programming. */
> +	if (!usb2only)
> +		return 0;
> +
> +	glue =3D devm_platform_ioremap_resource_byname(pdev, "glue");
> +	if (IS_ERR(glue))
> +		return PTR_ERR(glue);
> +
> +	/*
> +	 * The datasheet describes initialization procedure without full
> +	 * information about the registers. Therefore, the source code is
> +	 * based on the bare metal code shared by the board team.
> +	 */
> +	writew(0x201, glue + 0x26);
> +
> +	writew(0x11, glue + 0x81c);
> +	writew(0x0, glue + 0x81a);
> +	writew(0x1, glue + 0x802);
> +
> +	usleep_range(10000, 20000);
> +
> +	writew(0x0, glue + 0x802);
> +	writew(0x1, glue + 0x2a);
> +	writew(0x1, glue + 0x81a);
> +
> +	usleep_range(10000, 20000);
> +
> +	return 0;
> +}

[Severity: Medium]
Should the R-Car Gen5 USB 2.0 glue register programming also be restored
on resume?

dwc3_renesas_rcar_gen5_init() runs only once during probe and discards
both the glue MMIO mapping and the usb2only flag.  During system suspend,
dwc3_generic_suspend() calls dwc3_pm_suspend() and disables clocks, which
allows the controller's power domain to power off and lose glue state.

On resume, dwc3_generic_resume() re-enables clocks and calls
dwc3_pm_resume() without any platform hook, and
dwc3_generic_runtime_resume() only calls dwc3_runtime_resume().  A USB
2.0-only controller would then resume without its glue initialization.

Saving the glue mapping and usb2only flag in struct dwc3_generic and
re-running the register sequence from a platform resume hook (similar to
dwc3_google_resume() in dwc3-google.c) would restore the glue state after
resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212174244.1588=
93-1-marek.vasut+renesas@mailbox.org?part=3D2
