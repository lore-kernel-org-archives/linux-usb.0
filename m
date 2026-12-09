Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827805;
	b=NZCoXm2iwsmrlYahC3GwcccN9dBQOBCjhDYL6Aaea1k4Qo5YMgPSSN47JWu0jiHYtwUX
	 63bTtYy/fPN0fyLS/uDiqu+uRDqCMvcC2uegeCJQR7SSSnAwJwMvNLTn2xsCB/FFpVedj
	 yOWmP7EguSRQJnWSoMH1i23EGfjxI0vOXAdUmUZtBn+z1NNBmX6c2l6ShSyoo6Zv6rwo2
	 oAQRrhuSUezNZg8PWFIsDlJ4w5kZrNcajf2JjY+lx3RM34Vv/VzeZwJDx/6OgZf0+mjA7
	 3baNG1EUvJTBNyg9ltFdI4RGiAkQjN9AzGkHnI/uvCNwaV+Tr3/gpgqWpqvh+Ej5JLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0DtpbWHBqmuKm4pNPgQMoeoR+XyFr9LEA1qV03xv/2E=;
	b=Ij6zeEI23IuWeJluzKKnM7XgElRYEZAbi5jgWW1GM8r0m4yDM+Xff810ENF31Hdgvn6o
	 ChpIhlGd4qtFPBYsqHHFu2oNodahHXBj5DHzYXH7pLdLiQVP95mLpo221azjklOr+XOlk
	 NKk6kPvmvMBWcvx9AACqGgt+JA2z4d2xFmbN71oHzi2OmqDw0JUmJGW/qD1mJoAJTPswZ
	 zmb1DpMYnnbcoKAWrOxueAOCTZihb5fyPVwowwS6Fvv9qdJt3P/yxLvWrBZyOj2vOSi0y
	 gvlBUVyAMYbQEwZoOuwhDBndFvIY0Jx+C5jib5iwvXmUYZ5Df9oEG+Wd6sc5ml6wbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INbMtBHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2803E606A33F;
	Wed,  9 Dec 2026 14:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INbMtBHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721891F00A10;
	Wed,  9 Dec 2026 14:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827804;
	bh=0DtpbWHBqmuKm4pNPgQMoeoR+XyFr9LEA1qV03xv/2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INbMtBHD6nni3/IjfGBe9Q8yilnbSXD5L2f1vG4VzcZm9/v8fe99cYy30IpXFv1B3
	 MZd314ZuLnsd5WfJiYdEnEFJmAVsGG3kjApMfJWKsxcuKVbifFY+mneXxr/4OqDKaf
	 o0gsprvzAY07To+I+DvV2AATJ1k8rrCqQ2Fc9A+5Hq8bnRV+r0GjfR+oz511JDk/b+
	 uU5gFPyvvYPJpyprR0YjgUP52w88MFkzWv7Pa3kqD/CKpRbofe39sRAH8E0uv4o02h
	 mc7XkftORkYwV6FHiHNGfsMxhqigUPBwxR4hXzK2RtUOtqAevsrdwd+ss2uyUkMURH
	 Ine+RLq8PormA==
Message-ID: <sashiko-outbox-258968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] usb: dwc3: qcom: Enable VBUS override at probe
 for default peripheral role
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:50:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: qcom: dwc3_qcom_resume() restores VBUS override in
  USB_ROLE_NONE
- [Low] usb: dwc3: qcom: missing Fixes trailer for commit 21188e8d6d75
--

commit 09220f0fa87c52914376fd5ac6b871f988669e41
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

> usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
>
> When the controller is in OTG mode with usb-role-switch and
> role-switch-default-mode set to peripheral, the role notifier never sees
> a transition at probe, so the QSCRATCH VBUS override is not programmed
> and the device never gets a session-valid indication.
>
> Enable the VBUS override once at probe, after the initial role has been
> determined, whenever that role is USB_ROLE_DEVICE. This also covers the
> dr_mode =3D "peripheral" case, which previously programmed the override on
> its own.
>
> Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
> suspend/resume iterations completed with no failures.
>
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

[Severity: Low]
This fixes the probe-time VBUS override regression introduced when
qcom->current_role tracking was added.  Should this include:

  Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facili=
tate runtime suspend")

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index fa4a410ab7e7d..61fd2eaaceeff 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -1037,7 +1037,6 @@ static int dwc3_qcom_probe(struct platform_device *=
pdev)
>  		qcom->current_role =3D USB_ROLE_HOST;
>  	} else if (qcom->mode =3D=3D USB_DR_MODE_PERIPHERAL) {
>  		qcom->current_role =3D USB_ROLE_DEVICE;
> -		dwc3_qcom_vbus_override_enable(qcom, true);
>  	} else {
>  		if ((device_property_read_bool(dev, "usb-role-switch")) &&
>  		    (usb_get_role_switch_default_mode(dev) =3D=3D USB_DR_MODE_HOST))
> @@ -1046,6 +1045,10 @@ static int dwc3_qcom_probe(struct platform_device =
*pdev)
>  			qcom->current_role =3D USB_ROLE_DEVICE;
>  	}
> =20
> +	/* Force the VBUS valid indication to the PHYs in device mode */
> +	if (qcom->current_role =3D=3D USB_ROLE_DEVICE)
> +		dwc3_qcom_vbus_override_enable(qcom, true);

[Severity: Medium]
Should dwc3_qcom_resume() also check qcom->current_role =3D=3D USB_ROLE_DEV=
ICE
instead of !dwc3_qcom_is_host(qcom)?

drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_resume() {
    ...
	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
	    !dwc3_qcom_is_host(qcom))
		dwc3_qcom_vbus_override_enable(qcom, true);
    ...
}

When a controller with power_lost_in_suspend set is disconnected in OTG
mode with usb-role-switch and peripheral default mode,
dwc3_qcom_set_role_notifier() clears the VBUS override and sets
qcom->current_role to USB_ROLE_NONE while qcom->dwc.xhci remains NULL.

Because dwc3_qcom_is_host() only checks qcom->dwc.xhci, a subsequent
system resume re-asserts the QSCRATCH VBUS valid override with no host
attached, which interferes with the disconnected state and runtime
suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D7
