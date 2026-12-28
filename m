Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466780;
	b=Il79i1/XI6XSMnIUXUBS+avJdv9GPrOgqxfrAly8eYEh3Gdh4u22HZO9JccEPxFUaT/n
	 38F3lWIvSwAtnsWjHBbCxBJtcTfxmqsmN2XZpL26REplTLGlgVvLNapytaSP3S+6D2GuB
	 0Fd0gfb5w3pNbOARSNROdNXiDJ8dxWgmLL+cF8JP2pNsAMmoMLzUUWi2P4/GmY4mW/YkU
	 L26L6b0WRlGAHrpzwOYt4HkTUkgxlJa8G1eVCxFsknIVf1Ejn2c8hBss5kH1+J9z1Uc6m
	 7TAFL/CL2B1LEkoHXYd1BhqoZGMuaHMsTL3ooAfnCrsGM1RqwMBIviBY3/vzEAR3rWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DxZEytESiz2c7cGL61TRff2xeO8NmW5eVlxgVew1D8w=;
	b=nTu4gF+5WX9w2Afn/bO9VyG0Ujw4N6Z9figB+MXYbxmgJahNj7yCZit3Q+mo30VADK8G
	 t3xyIV5/B+73BN7vuR/puRBqkSNcIR732v+iznFjmIzw8O+8T8tf00yXaT4ZjLWi6ei1J
	 Xt9yjw/hWG0LMUuJUzIl+9+H5EcBSb0ZOBscYwCUqONKfuA3OoTVAK6fMFScxfyKH+yMQ
	 UsHST4uZYOGZSSS6MPEw0PluSk4RWpL31K02CgiF1scYsNYeJZedeuXHMlaASmM5v5q/E
	 iRbFTRT1bs7KUwGhUUfDggZEGNqQLBRa1AZitFqH6bb6+R2POeJKF8mLCAQ884nWyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNcRV0Sq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1502606A31F;
	Mon, 28 Dec 2026 14:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNcRV0Sq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D92E1F000DA;
	Mon, 28 Dec 2026 14:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466779;
	bh=DxZEytESiz2c7cGL61TRff2xeO8NmW5eVlxgVew1D8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNcRV0Sqpj2rNIbHeUAd6btsQIp0RVD/I1wvnefGVUUwNUmVPh1YSm0k+JI6K5CSq
	 Uttag1sem9HTuHcehUFmeaBOfsLbxTdR1YHR3OQzIyEmPlSGZ2uEXG+G+8rbRvER+u
	 fhEWbGQ/v/J5IC9flTcXqSPkceTngQRTXr7V7Zj9WfQGfoAA3wQnZqOhk0ZgzAH357
	 NsDIG+RvR1ldVZZq2z/00yTU4MHPaUoqX1IyhYWl+nJAgf7UBl7Q4zSgDYrHR604iA
	 qW8eqQ/Po0uPkBF+xpm5NYKojm7Rfq6ERohETFfIhn9oGaN5XEmh4h5qkJcYcZn64D
	 0pWND8yUZ6Vqg==
Message-ID: <sashiko-outbox-290507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/6] usb: dwc3: qcom: Restore VBUS override after
 system resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-5-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:06:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: dwc3: qcom: dwc3_qcom_resume() skips QSCRATCH_GENERAL_CFG
  restore
- [Medium] usb: dwc3: qcom: incomplete mode check in
  dwc3_qcom_vbus_override_wanted()
--

commit 0ff4025fadf70302c9c844187c20917023e8ed16
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Restore VBUS override after system resume

This commit adds a dwc3_qcom_vbus_override_wanted() helper to restore the
Qscratch VBUS valid override in dwc3_qcom_resume() after a controller reset
on power loss, and writes qcom->current_role with WRITE_ONCE() in
dwc3_qcom_set_role_notifier().

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index e310d6c9a3a46..a3437d44299dd 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c
> @@ -140,6 +140,26 @@ static void dwc3_qcom_vbus_override_enable(struct dw=
c3_qcom *qcom, bool enable)
>  	}
>  }
> =20
> +/*
> + * Whether the VBUS valid override is to be forced on while this driver
> + * owns the role. In OTG mode only do so when a role switch owns the rol=
e.
> + * Roles set by other sources (e.g. extcon) are not tracked here, as the
> + * initial state is applied by the core without notifying this driver. N=
ever
> + * do so when the core is built host-only.
> + */
> +static bool dwc3_qcom_vbus_override_wanted(struct dwc3_qcom *qcom)
> +{
> +	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
> +		return false;
> +
> +	if (READ_ONCE(qcom->current_role) !=3D USB_ROLE_DEVICE)
> +		return false;
> +
> +	return qcom->mode =3D=3D USB_DR_MODE_PERIPHERAL ||
> +	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
> +		device_property_read_bool(qcom->dev, "usb-role-switch"));
> +}

[Severity: Medium]
Can checking the raw DT qcom->mode here disagree with the core-resolved
dwc->dr_mode and miss restoring the VBUS override on resume?

dwc3_get_dr_mode() and dwc3_get_forced_role() can force dwc->dr_mode to
USB_DR_MODE_PERIPHERAL (for example under CONFIG_USB_DWC3_GADGET, which does
not select USB_ROLE_SWITCH, or on DWC3 >=3D 3.30a without extcon or
usb-role-switch) while qcom->mode stays USB_DR_MODE_OTG or
USB_DR_MODE_UNKNOWN.  In that case dwc3_qcom_vbus_override_wanted() returns
false and leaves the VBUS valid override cleared until a gadget restart.

Conversely, on DWC3_GHWPARAMS0_MODE_HOST hardware with
CONFIG_USB_DWC3_DUAL_ROLE and a DT setting peripheral or usb-role-switch,
dwc3_get_forced_role() forces host mode while this helper still returns true
and asserts the VBUS override.

Also, extcon (dwc3_drd_notifier()) and hardware OTG (dwc3_otg_update()) do
notify dwc3_qcom_set_role_notifier() and enable the VBUS override in device
mode, so gating OTG mode on usb-role-switch drops that override after a
reset.

Since dwc3_core_probe() has already resolved qcom->dwc.dr_mode by resume
time, could this check qcom->dwc.dr_mode instead of raw qcom->mode?

[ ... ]

> @@ -498,6 +518,13 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, =
pm_message_t msg)
>  				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
>  	}
> =20
> +	/*
> +	 * The reset above returned Qscratch to its power-on defaults, so
> +	 * restore the VBUS valid override set up for device mode.
> +	 */
> +	if (qcom->state_lost && dwc3_qcom_vbus_override_wanted(qcom))
> +		dwc3_qcom_vbus_override_enable(qcom, true);
> +
>  	qcom->state_lost =3D false;
>  	qcom->is_suspended =3D false;

[Severity: High]
Does dwc3_qcom_resume() also need to restore QSCRATCH_GENERAL_CFG via
dwc3_qcom_select_utmi_clk() when qcom->state_lost is set?

dwc3_qcom_probe() calls dwc3_qcom_select_utmi_clk() when
qcom,select-utmi-as-pipe-clk is present, which is required on HS-only
controllers without a usb3-phy (such as SA8255P).  The reset above clears
PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW back to defaults, and
dwc3_qcom_pm_resume() then runs dwc3_pm_resume() ->
dwc3_core_init_for_resume() -> dwc3_core_init() -> dwc3_core_soft_reset(),
which can fail or time out without a SuperSpeed PIPE clock.

Caching the property in struct dwc3_qcom and re-running
dwc3_qcom_select_utmi_clk() on state_lost before clearing it would restore
QSCRATCH_GENERAL_CFG prior to core reinitialization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com?part=3D4
