Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360309;
	b=zJH26iEN6eaw+OGTPxEXRgjYlaLvhzIe8HDxPIQ/WA+1WUvf++7LZrOSh6GALuYgtoAD
	 VRrTCGhJf/sAnlk5NBNDL1mqWOuQyt6C+GtdcRCwsFnks7nLovyaVnsiTqK4MDNdXMigJ
	 apqnsB54kPw1Q7faGbIsBKidKi3Eq8uWrWrxh+1BzBfb/gXasoTKyyR33rR+mRf2xKGHg
	 Lj3zJfU8ei64mtKzfsjKGYcJvfgh/7/f+xE/4OhVwdxysQy2Rq2DZJ3VODe2TA9O9UA92
	 167kc53cgbhNRoib/E/VfkXEdjhxTE4lIYTd+Z6T2HP3SIqYHfrcSSeygUwyX/uhfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dFo4aiqi9QhcbVePZsNi2dA5iF6bwOIkDL4bkaqfFqA=;
	b=AGlJfKe/SLDEx0JsQrzQednnW4fap5CgOgMnxW35D8+8919Gg3Gw249jmkZiLqwn3CGK
	 y9DVkaRywTPzh3PJy1yxwsZ35/X7+zVQsULSg2g9v21jEQnWXlO/ep2K8pczomP6oBzr7
	 PRUQNz6rFV12DaekQ4SL8T92vZH2N9M9WWgdJi6D5eULBCGgBHKGcxNvV4UKoQgIRzqOa
	 +49TKEnlDjwi6kni20W00gDXSKsVCIOLfeIRd8DvnOxAOLuqOp54zQCjGnHcociD5BJP+
	 r9uUE08j3VQ5RCDQBBccCuABW9I0Em7wmhQ+iFPY+zv+j8LV8uCkR25oPCHPM1EPdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1C7OQDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D74606A31D;
	Tue, 15 Dec 2026 18:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1C7OQDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8311F00936;
	Tue, 15 Dec 2026 18:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360309;
	bh=dFo4aiqi9QhcbVePZsNi2dA5iF6bwOIkDL4bkaqfFqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D1C7OQDXHT4Hnijsacf416z2P1zjQyYICjEeB8hg103w+MScFYuiNRsEvBQ3p3OxW
	 ifdIHL3P0ZD+XLdKMWFQERGct5ueBdcIlTU1jCaqJMVOwzYOASWxeTBBRFG6Q4sSc/
	 GUxSA8gmJu5YbCP5KHVXFCQ+cwpNuIazAmOXf32x9vmvuC+RV6mksKt9Gr2fUfXWQm
	 kgVIwJv2egfcVIT/1CzrOaKROBOPMmr4pnxA7Cx4bYWVSwLwcRNPTTAKR78crhBECk
	 YdWxGskOFEjjZgxBZg3oyvGWZyzIzH6SqgyBNunBU3TIxobSYjodC7PtxT6E6WeMJF
	 UoOa7j3M7g2rQ==
Message-ID: <sashiko-outbox-271250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] usb: dwc3: dwc3-generic-plat: Add Renesas R-Car
 Gen5 DWC3 xHCI USB controller glue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261215183457.326518-1-marek.vasut+renesas@mailbox.org>
References: <20261215183457.326518-1-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 18:45:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc3: R-Car Gen5 USB2 glue init not restored on
  suspend/runtime resume
- [Low] usb: dwc3: USB_SPEED_LOW mismatch in
  dwc3_renesas_rcar_gen5_init()
- [Low] usb: dwc3: dwc3_renesas_rcar_gen5_init() discards devm glue MMIO
  mapping
--

commit f9b2532ac20e59beee5e131b723d2d08d31de8c0
Author: Thanh Quan <thanh.quan.xn@renesas.com>

usb: dwc3: dwc3-generic-plat: Add Renesas R-Car Gen5 DWC3 xHCI USB controll=
er glue

This commit adds Renesas R-Car Gen5 platform support to dwc3-generic-plat
with a glue initialization callback for USB 2.0-only controller instances.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index 506e208742782..9bef06efe387e 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -80,6 +80,51 @@ static int dwc3_eic7700_init(struct dwc3_generic *dwc3=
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

[Severity: Low]
Should this check exclude USB_SPEED_LOW to match the DWC3 core?

dwc3_check_params() in drivers/usb/dwc3/core.c only accepts USB_SPEED_FULL
and USB_SPEED_HIGH for USB 2.0 speeds.  With maximum-speed =3D "low-speed"
on a USB 3-capable controller, this sets up the glue for USB 2.0-only
while the core rejects USB_SPEED_LOW and falls back to SuperSpeed.

Checking speed =3D=3D USB_SPEED_FULL || speed =3D=3D USB_SPEED_HIGH keeps t=
he glue
and core aligned.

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

[Severity: Medium]
Does this glue register setup need to be re-applied on system or runtime
resume?

R-Car Gen5 DWC3 instances require a power domain that can power off during
suspend or runtime suspend and lose the glue register state.  On resume,
dwc3_generic_resume() and dwc3_generic_runtime_resume() re-initialize the
DWC3 core without restoring the glue, leaving USB 2.0-only ports broken.

Saving the glue mapping in struct dwc3_generic and restoring these
registers on resume would avoid losing the configuration across PM cycles.

> +
> +	return 0;
> +}

[Severity: Low]
If the glue initialization is only meant to run once at probe, does
returning here leave an unreachable devm mapping allocated until unbind?

devm_platform_ioremap_resource_byname() retains the MMIO mapping, region
reservation, and devres metadata for the device lifetime even though the
local glue pointer is discarded.  If the mapping is not saved for resume,
unmapping and releasing it before returning avoids holding it unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215183457.3265=
18-1-marek.vasut+renesas@mailbox.org?part=3D1
