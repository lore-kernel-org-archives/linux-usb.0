Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641684;
	b=4RFBVRnXVTGZzeOIYBs4uLGiQkEuBhNnfizFhQxGUphlI3VKEU0FQTzXFJ7xH7xOw9F/
	 uzXs6NqZSHZOp38/1gUM/9kToV91N0PGp8Wj0z30doTxVNcK7vT2OGe/1tnj8j+nJpTPS
	 Jed9Sf2VKcgK95a8TuonY8cp+FGt7noxPaYxpadLIN1TTCzri7jBgD4IJ81g5nAlCz/Fc
	 S1F3tREXUq13MOAoQ/QbPLs8V+1K0bkYtZZVvU5O8rRU77p0KJ9WFvcRpI2/pQzyr8UFj
	 5wGpV4D2E275QPic3Khh0nUXsZ400bK+YsC5Ye4yzR/zB/62eghPiqdjGH6niQ+Vp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641684;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HsPyuTMq20hSfJumtUv7Td3HcoZjGzPWQZ6K8ldhA2M=;
	b=of8sPe3Tl6vXf/MKadhAd8fqe8oZ1XEoecud004xcoRuh0SYdKPoU2BRisKgA6UJcujI
	 ZVodaaEV2r5fUALoXroaLm72U6PW/nRX8hVMTgxlRCQNiG2A9XtXx0i65rcaGiLCedqWk
	 E+e03nFjPmv1FWRAX9ZJ/AOvl1xDkjfg6GZJc+sbfT1NViCUcWYMWx/uYh0LeYlZtPtk3
	 P29EQKgHlfyz2mqqwrmoNkugvF4qZanCFxH9SFwvBamhuqU688ZtgVYHCHRaHKUSa+RHZ
	 3T9Kdi1cwMfOZ20uFqBehjeej0LhQY+IVHLnqXp2D3R6ugAr5qq/cNFz89mCrrUooUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oq/Om/lI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2D9606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq/Om/lI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44301F00936;
	Mon,  7 Dec 2026 11:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641683;
	bh=HsPyuTMq20hSfJumtUv7Td3HcoZjGzPWQZ6K8ldhA2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oq/Om/lIbfd7KAIdtuVvnH82oBJI6thjLIbWckIbyACYkluwEBufJvh5Ssb9t08nI
	 N/DwwLiRw2TbOxUy+m7eEOflkcrdTOrMNyb88tgwj25zHldhdotff+uV831+gRZoSl
	 +I/R83PuMgi34hXT9Vzf7iChTly8TZ+Guf7Xn7X8GM/AiWG8FELbL1fT3OahBi0eHu
	 S5PEbXzULP4estpfvyBKdA4bbILDaOY9juWv6UngWrNQgHw7cuT5zxTp+4t4dSa8Ba
	 9IgKWvL1lPmWjM/Hy60XQsbdkTgSPAKihGzIC/s4w5ZI7fh+voz5DwnHo5+6wvlevD
	 4zGtl2/2aIN4A==
Message-ID: <sashiko-outbox-253855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/12] usb: dwc2: hcd: fix possible successive vbus
 supply enables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-5-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-5-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:08:03 +0000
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
- [Medium] usb: dwc2: hub_control() race can re-enable VBUS in
  peripheral mode
--

commit 6977ad7d7b623eb4665c7d7828703f5543b10c0e
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: hcd: fix possible successive vbus supply enables

This commit tracks external VBUS supply state with a mutex-protected
vbus_supply_enabled flag in dwc2_vbus_supply_init() and
dwc2_vbus_supply_exit(), and removes the HPRT0_PWR checks around those
calls in dwc2_hcd_hub_control() and _dwc2_hcd_stop().

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index fc5eaff5b6eb6..1820ffbd7c991 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -133,18 +133,32 @@ static void dwc2_gusbcfg_init(struct dwc2_hsotg *hs=
otg)
> =20
>  static int dwc2_vbus_supply_init(struct dwc2_hsotg *hsotg)
>  {
> -	if (hsotg->vbus_supply)
> -		return regulator_enable(hsotg->vbus_supply);
> +	int ret =3D 0;
> =20
> -	return 0;
> +	scoped_guard(mutex, &hsotg->vbus_supply_lock) {
> +		if (hsotg->vbus_supply && !hsotg->vbus_supply_enabled) {
> +			ret =3D regulator_enable(hsotg->vbus_supply);
> +			if (!ret)
> +				hsotg->vbus_supply_enabled =3D true;
> +		}
> +	}
> +
> +	return ret;
>  }

[ ... ]

> @@ -3656,11 +3667,9 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg =
*hsotg, u16 typereq,
>  			dev_dbg(hsotg->dev,
>  				"SetPortFeature - USB_PORT_FEAT_POWER\n");
>  			hprt0 =3D dwc2_read_hprt0(hsotg);
> -			pwr =3D hprt0 & HPRT0_PWR;
>  			hprt0 |=3D HPRT0_PWR;
>  			dwc2_writel(hsotg, hprt0, HPRT0);
> -			if (!pwr)
> -				dwc2_vbus_supply_init(hsotg);
> +			dwc2_vbus_supply_init(hsotg);
>  			break;
> =20
>  		case USB_PORT_FEAT_RESET:

[ ... ]

> @@ -3709,8 +3717,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *=
hsotg, u16 typereq,
>  				dev_dbg(hsotg->dev,
>  					"In host mode, hprt0=3D%08x\n", hprt0);
>  				dwc2_writel(hsotg, hprt0, HPRT0);
> -				if (!pwr)
> -					dwc2_vbus_supply_init(hsotg);
> +				dwc2_vbus_supply_init(hsotg);
>  			}

[Severity: Medium]
Can removing the HPRT0_PWR check here allow a concurrent role switch to
leave hsotg->vbus_supply enabled in peripheral mode?

Before this patch, an in-flight USB_PORT_FEAT_RESET or USB_PORT_FEAT_POWER
request saw HPRT0_PWR still set and skipped dwc2_vbus_supply_init().  Now
it calls dwc2_vbus_supply_init() unconditionally, which can race with
dwc2_conn_id_status_change() on hsotg->wq_otg:

CPU0 (hub_control)                  CPU1 (wq_otg)
dwc2_hcd_hub_control()
  SetPortFeature(RESET)
  dwc2_is_device_mode() =3D=3D false
                                    dwc2_conn_id_status_change()
                                      GOTGCTL_CONID_B set
                                      dwc2_vbus_supply_exit()
                                        vbus_supply_enabled =3D false
                                      while (!dwc2_is_device_mode())
                                        msleep(20)
  dwc2_writel(hprt0, HPRT0)
  dwc2_vbus_supply_init()
    !vbus_supply_enabled -> enable  <-- VBUS re-enabled
                                      op_state =3D OTG_STATE_B_PERIPHERAL

Because dwc2_conn_id_status_change() does not disable VBUS again after
entering OTG_STATE_B_PERIPHERAL, the external 5V VBUS supply stays on in
device mode, risking VBUS contention or back-powering against an external
USB host.

Checking host mode or GOTGCTL_CONID_B under vbus_supply_lock would avoid
this regression.

Separately, because vbus_supply_lock does not span the HPRT0_PWR updates,
a concurrent ClearPortFeature(POWER) racing with SetPortFeature(POWER) or
_dwc2_hcd_start() can apply the regulator transitions in the opposite
order, leaving HPRT0_PWR and vbus_supply out of sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D5
