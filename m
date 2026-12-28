Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466913;
	b=15H3lS/co5HeavBHSmYxdJQj/zEV3TOYJcRuHgjAkZ9YKtW5Lp63HnsbqBGwdj88qoKg
	 tnuRhl3Kzdh4fER1UtFpfOFieYfnXxrvyt04ysdejs33Ss0mfrgJluQOQHKvkDsRSKMP9
	 VdqksiiS2dh3dK/MB9e7EudO5j6+WhYRnQjCi34HSB3CTvm+Xfiyhzy1QkWI3FtMVV79U
	 pL98CShjOzx0mEzxMOotwzRlKt0I1eqWhYAuRS5ccj6lHzZLxwp3qSEdehx93FH/m7M7Q
	 q6hhx2qdVEd8twZcaZms10VX6DV0G6ym2v9viuFAzlZPDr+Qgqa9E214GIAYQskccQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UfW17GzlcYdnfUyOHggChOtCFikB9RYEemgP6c4bpss=;
	b=4i3W73mGexe24UgYCssaZpg8R2WWDE1z4YJ3+V8yZzRUnxl6qP9SRNV4VUWharJwHFAN
	 89AimwdFBJMH0KN64KzQytR/OzewXfuxAycyg55f1PBw1JjYwt+QPt5g3Ak0UXDP+lyeE
	 7TCXu6SUDOLFMQKLm6q4zroI0/TeYI5kekTMnTx7aER9oV+xVgk4utkCXdu9p8OPLzygp
	 tyfUtQfZ911QNxLbbs9ZR9LFDSs2LZJxE/V/OogsALTFlekrsdijrQ+5X4hpcFilEe+Ty
	 QXeFfbe/eh7nAdzD+caO2agwDZqcUTl5B4TegaQWkDhD2tmpRQTxDllX3NsLkIsnEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuT6cQ0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4400F606A31F;
	Mon, 28 Dec 2026 14:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuT6cQ0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C0E1F000DA;
	Mon, 28 Dec 2026 14:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466913;
	bh=UfW17GzlcYdnfUyOHggChOtCFikB9RYEemgP6c4bpss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WuT6cQ0cvg5K9rTluWpuNcT7QtWotiCH0j5CtMZv1rxC+x8Db8UvyEnBjlFUSJjjg
	 Aw7UTGVQlrh5yxOHNzllq0UShmyQ/aw7EvQOUZ2sr5kABrOeJRL+2F9tyHvFDD2wdW
	 HCE4JAUTZpdmcHoXtXSdus8h7dbMyBVeUhBnHEtnODcHbQltzgaUyTl3LdJpIenAvU
	 Uhv0sBPDdopzWiHGrdA7SXhgVMd4QaEcHCviSUneYa6y6bTbNzHJKuLo2FachveG6S
	 L/7lCVfTcGJZ87mg/cS95Q0NACH6vgZUvnp8Uw3kYJFThwNbIW2YNghRlMY46/NSre
	 AkUPbITdmGnCw==
Message-ID: <sashiko-outbox-290510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe
 for default peripheral role
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:08:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: qcom: mode mismatch in
  dwc3_qcom_vbus_override_wanted()
- [Low] usb: dwc3: qcom: missing Fixes trailer for commit 21188e8d6d75
--

commit be8aadf30a9c433c75b360673ba5d22744b05f41
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

> usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
>
> When the controller is in OTG mode with usb-role-switch and the initial
> role is peripheral (role-switch-default-mode set to peripheral, or not
> set), the role notifier never sees a transition at probe, so the
> QSCRATCH VBUS override is not programmed until the gadget is started,
> and the device gets no session-valid indication before that.
>
> Enable the VBUS override once at probe, after the initial role has been
> determined, when that role is USB_ROLE_DEVICE and either dr_mode is
> "peripheral" or a usb-role-switch owns the role. This also covers the
> dr_mode =3D "peripheral" case, which previously programmed the override on
> its own, and shares the condition with the system resume restore. As
> with the restore, it is skipped when the core is built host-only
> (CONFIG_USB_DWC3_HOST), even for dr_mode =3D "peripheral". In OTG
> mode without a role switch, for example when the role comes from extcon,
> the real initial role is only known to the dwc3 core and this driver is
> not notified, so the override is left off at probe as before; it is set
> when the gadget starts.
>
> Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
> suspend/resume iterations completed with no failures.
>
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

[Severity: Low]
This fixes a regression introduced when dwc3_qcom_probe() stopped enabling
the VBUS override for non-host modes other than USB_DR_MODE_PERIPHERAL.
Should this include:

  Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facili=
tate runtime suspend")

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 91f4d638b0b09..1dc03be013794 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -1137,7 +1137,6 @@ static int dwc3_qcom_probe(struct platform_device *=
pdev)
>  		qcom->current_role =3D USB_ROLE_HOST;
>  	} else if (qcom->mode =3D=3D USB_DR_MODE_PERIPHERAL) {
>  		qcom->current_role =3D USB_ROLE_DEVICE;
> -		dwc3_qcom_vbus_override_enable(qcom, true);
>  	} else {
>  		if ((device_property_read_bool(dev, "usb-role-switch")) &&
>  		    (usb_get_role_switch_default_mode(dev) =3D=3D USB_DR_MODE_HOST))
> @@ -1146,6 +1145,15 @@ static int dwc3_qcom_probe(struct platform_device =
*pdev)
>  			qcom->current_role =3D USB_ROLE_DEVICE;
>  	}
> =20
> +	/*
> +	 * Force the VBUS valid indication to the PHYs in device mode. With
> +	 * extcon, the initial state is applied inside dwc3_core_probe()
> +	 * without notifying this driver, so in OTG mode the override is not
> +	 * set up here unless a role switch owns the role.
> +	 */
> +	if (dwc3_qcom_vbus_override_wanted(qcom))
> +		dwc3_qcom_vbus_override_enable(qcom, true);

[Severity: Medium]
Can dwc3_qcom_vbus_override_wanted() skip the VBUS override when the core
forces peripheral mode?

dwc3_qcom_vbus_override_wanted() handles CONFIG_USB_DWC3_HOST, but not
CONFIG_USB_DWC3_GADGET, and checks raw DT qcom->mode and qcom->current_role
before dwc3_core_probe() resolves dwc->dr_mode:

drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_vbus_override_wanted() {
	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
		return false;

	if (READ_ONCE(qcom->current_role) !=3D USB_ROLE_DEVICE)
		return false;

	return qcom->mode =3D=3D USB_DR_MODE_PERIPHERAL ||
	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
		device_property_read_bool(qcom->dev, "usb-role-switch"));
}

Under CONFIG_USB_DWC3_GADGET, dwc3_get_forced_role() forces dwc->dr_mode to
USB_DR_MODE_PERIPHERAL and Kconfig does not select USB_ROLE_SWITCH.  On DTs
with omitted or otg dr_mode, dwc3_qcom_vbus_override_wanted() returns false,
skipping the VBUS override at probe and on power-losing system resume.

The same mismatch occurs on DWC3 >=3D 3.30a, DWC_usb31, and DWC_usb32 witho=
ut
extcon or usb-role-switch, where dwc3_get_dr_mode() also forces omitted or
otg dr_mode to USB_DR_MODE_PERIPHERAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com?part=3D6
