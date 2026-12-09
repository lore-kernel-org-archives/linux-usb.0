Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831358;
	b=1Eqq2C6rvs10rx0ZKTtI9vxKPmS5eQW5RcKiXlnpwKxlQnEs25cLPHZlW0otJcTaEtjU
	 /xJjt7FnLJpTYgr+lA50QEr4ZwvwePp1Udr+gUNNOSdZhIXjjl5+uy9xUaxH8a9KaLh1Z
	 HMitT97rNtbdN8YyQ2c2K3u18ew1z9/ewKPfX/PpDFu8GxagDl/Lo07IGDaaz2gfOjK95
	 HmSaJj0WxcQY5sr5dka655xonGCbl/Lu0yF3kmGkONeBMJ9q/ic55u6Xnv3tCl7fkSESt
	 jElfg/RC5u3NceU3vcoXp1GJNXH3RLc1fd0uhPGUq80OGBCovtJjx7puK/sJR8g+ijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GXLfBpj1FSH/F5WTXqr+yPMjfQtG9etSX8dqw3FHkTw=;
	b=N4BJrJhgkX6adxiouB1ewenI6tK7AAKTYtTpHrpYwupGLKw8kD4OJcs19oRxFXZ9Z61y
	 co1F/ZRRr3gK4G6aITLJCv7QXU2GNveEimdHvR30/gpHiKSLPi3LNDjWm2nlLqTje5JbR
	 IJDKZQ+FNbn363zyzVm9FrfpEH8fcLIC+9VLPflbQF0FEm1uveMav0DooXqzIJjzYMhrn
	 u68ygMkQfbfUcSFtjB1IX8wsVpVEztp9+OWy9G+jYtRVdh/Ckbk3N6Cpl2UIvlyUO4yq1
	 Sr3ly6cL6BC5GjvLKZjrEfmWiZLuFu9BkIJUyy3OSMdNbUOgsJ2AjvQwK5cbIcllZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ueOrjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C680A606A335
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8ueOrjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92A591F00936;
	Wed,  9 Dec 2026 15:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831358;
	bh=GXLfBpj1FSH/F5WTXqr+yPMjfQtG9etSX8dqw3FHkTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G8ueOrjrYwQJ9oEh3mjAt8/9A26F+xLcOVK7jvKN3gayEZsJ1vIGWWp911L78z4yb
	 W+Gkv/y3A9OPOqr0UCNn2+RRnEyyWGmyVvK7u6U4s0whmSD4MuAx99B4A/Q5jYoSsX
	 VFesoKiS9c9bXjhRwrCaq22kP8l4hXRMnx2erD2C9HfBf3ZqU0Fqj8Z+KHyc9SBiJc
	 R9eUQeme57EvqJda6bYhiI6EqFlY8ZezHCmr+jMr5+BgeSu7K0nSKZosCGHY47GMQ1
	 5rzxBpVoXbJiriyV97pTqr2vd1SJY25cRdGv5zy/VhVFapJFgvG6gvoV2zW5OdlVC9
	 2wH2BD8EzXHYA==
Message-ID: <sashiko-outbox-259097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/14] usb: dwc2: hcd: fix possible successive vbus
 supply enables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-5-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-5-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 15:49:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: VBUS/HPRT0_PWR desync race in
  dwc2_hcd_hub_control()
--

commit 17fa0ac296968452f7f62da076f8078eb4f1b049
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: hcd: fix possible successive vbus supply enables

This commit adds a mutex-protected vbus_supply_enabled flag to
dwc2_vbus_supply_init() and dwc2_vbus_supply_exit() to keep external VBUS
regulator calls balanced, and removes the HPRT0_PWR checks before
dwc2_vbus_supply_exit() in dwc2_hcd_hub_control() and _dwc2_hcd_stop().

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index fc5eaff5b6eb6..1d4990fc2b53e 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c

[ ... ]

> @@ -3448,11 +3462,9 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg =
*hsotg, u16 typereq,
>  			dev_dbg(hsotg->dev,
>  				"ClearPortFeature USB_PORT_FEAT_POWER\n");
>  			hprt0 =3D dwc2_read_hprt0(hsotg);
> -			pwr =3D hprt0 & HPRT0_PWR;
>  			hprt0 &=3D ~HPRT0_PWR;
>  			dwc2_writel(hsotg, hprt0, HPRT0);
> -			if (pwr)
> -				dwc2_vbus_supply_exit(hsotg);
> +			dwc2_vbus_supply_exit(hsotg);
>  			break;
> =20
>  		case USB_PORT_FEAT_INDICATOR:

[Severity: Medium]
Can removing the if (pwr) guard here and replacing the regulator enable
count with vbus_supply_enabled leave HPRT0_PWR and the external VBUS supply
permanently out of sync?

Because vbus_supply_lock only covers the regulator call and not the HPRT0
update, ClearPortFeature(USB_PORT_FEAT_POWER) can race with host-mode
startup on hsotg->wq_otg when HPRT0_PWR is initially clear:

CPU0 (hub_control)                  CPU1 (wq_otg)
ClearPortFeature(POWER)
  hprt0 =3D dwc2_read_hprt0()
  hprt0 &=3D ~HPRT0_PWR
  dwc2_writel(..., HPRT0)
                                    dwc2_hcd_start_func()
                                      ...
                                        _dwc2_hcd_start()
                                          dwc2_hcd_reinit()
                                            /* sets HPRT0_PWR =3D 1 */
                                          dwc2_vbus_supply_init()
                                            /* enables VBUS */
  dwc2_vbus_supply_exit()  <-- disables VBUS while HPRT0_PWR =3D=3D 1

That leaves HPRT0_PWR set in hardware while vbus_supply_enabled is false.
Because SetPortFeature(USB_PORT_FEAT_POWER) and USB_PORT_FEAT_RESET still
gate dwc2_vbus_supply_init() on if (!pwr), later power-on or reset requests
skip re-enabling VBUS, leaving attached host-mode devices unpowered.

The same desync happens when HPRT0_PWR starts set: a concurrent
dwc2_vbus_supply_init() sees vbus_supply_enabled still true and becomes a
no-op instead of bumping the regulator count, so the delayed
dwc2_vbus_supply_exit() still disables VBUS.

The reverse ordering can also leave VBUS stuck enabled while HPRT0_PWR is
clear or after switching to peripheral mode.  Serializing the HPRT0_PWR
update with the VBUS supply transition would keep them in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D5
