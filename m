Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643022;
	b=ilwtdU1zYKzv6YUHMsCmHe4IFieVGlZY2wb9ZHkev8m0kwwGtCncDyURc6degIJ1JO4t
	 nnwPrlGN+5I7o1NHAeEmE1LxYUNFLa2UWZuWsFxs7Qpps/DTpEIgN5vo54IqIHbfZ1gSW
	 06PCDvEen31YyfliSaKFGSv/EBN7SauSJR0GfpH42MasXgIMwpsHevl855lm6+BrPSwCN
	 AkpMNmgLwtoM5XDNc/gELIwWkdVSG54Xb2kUqgLiXC1ESmG2I4jjdLZ/ri3GlWuFyogTr
	 jihf4MjPVuSnMp2/Ws4OlKxRwGh9e2Lpoudt8cYokqc2RgVN/awcrhJjD7hQE9X7RbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=n5IEP/fc+EPoRH9OuuhKOh6ZLZgZe2neqslvsjXTnkk=;
	b=UXMwiR1GccN/jvljHNF9INTzmjVfmELG5QVlUjhaK5kqBszERwHltRhYk5Esm2Xb+Ndm
	 iZf8mEa3BXVFJLSp0Z3L0xT8RIQ7c0gmYpQgg5SvxZqM4f+eMXvPSJ2Q2ciPseqG3UYrt
	 b/+wGc+bDpsMJ4PBd7ZuP9aSqFwDVYp9Z+UY6cJ4gobyY741tuKlVzZ5gZmLpql95yjp7
	 Xk/r9Xy07tXcH+cZI/vnUvGa3SrXNRPSh+dmZuy70Bkf1bCStozC2ssjjMYFsIXmpUoo6
	 pKFsI2UusmLPuVfFKgNPd3EpKzphb6EL4DgqLiXBF9CZdpYCH9/Cm7ImxWobBfYqCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaE0NVOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C627606A322
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaE0NVOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474301F00936;
	Mon,  7 Dec 2026 11:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643022;
	bh=n5IEP/fc+EPoRH9OuuhKOh6ZLZgZe2neqslvsjXTnkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LaE0NVOsvTlRCD5BedPdaBveYmEWD9A7G0w58oBRcMOT28HVYYdsBXhnhNMQecQqQ
	 4SNULp9/y/p7/Gv4fXVxZ+8NTuEg3nUCJj5+8WcUpbtXHMMCav+miPFpqnLOglMVF6
	 RuSeQqpJ/M/Km7k3/7Nf0Is4ZlKU/WKiqgXzaCeiuermku2WVI4Z9SCl9q0aPRmZrX
	 bc/cnyFCfOWfmVt1LjE3yf8lsDS6fShs2CkLLv4qmWmPJri9Dl5Sl8E8OAVnuGk6DD
	 47LhuUesyFX/4FJz/r++3NYIXuFj+cYUicUqKA53lrFC0Mwb2IgaBVW2Ser0cZcTV8
	 j7JwdSWsdmsZA==
Message-ID: <sashiko-outbox-253906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/12] usb: dwc2: platform: fix stm32mp15 detection
 logic power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-11-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-11-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:30:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: __dwc2_lowlevel_hw_enable() clobbers role-switch
  GOTGCTL overrides
- [Medium] usb: dwc2: early return in __dwc2_lowlevel_hw_disable() leaks
  resources
- [Low] usb: dwc2: dwc2_stm32_hw_disable() rollback skips
  dwc2_resume_mode()
--

commit bd3eb38d2cebeb22e749d42650fbe57dbe81535f
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: platform: fix stm32mp15 detection logic power management

This commit moves STM32 ID/VBUS detection enable and disable handling into
dedicated helpers called from __dwc2_lowlevel_hw_enable() and
__dwc2_lowlevel_hw_disable(), and tracks the detection state with
stm32_id_vb_detection_enabled.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 77aa74cab644e..e2b0225a7742e 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -91,6 +91,95 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)

[ ... ]

> +	ret =3D regulator_disable(hsotg->usb33d);
> +	if (ret) {
> +		dwc2_stm32_hw_activate_id_vb_detection(hsotg);
> +		dwc2_force_dr_mode(hsotg);
> +		return ret;
> +	}

[Severity: Low]
Should this rollback call dwc2_resume_mode(hsotg) instead of
dwc2_force_dr_mode(hsotg)?

On st,stm32mp15-fsotg, dwc2_set_stm32mp15_fsotg_params() sets
activate_stm_id_vb_detection unconditionally even when usb-role-switch is
used.  After dwc2_stm32_hw_activate_id_vb_detection() clears the GOTGCTL
session overrides, dwc2_force_dr_mode() skips dwc2_drd_resume(), leaving
the role-switch overrides and forced mode unrestored (and clearing the
force-mode bits in OTG mode).

[ ... ]

> @@ -147,8 +236,22 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hso=
tg *hsotg)
>  		dwc2_resume_mode(hsotg);
>  	}
> =20
> +	ret =3D dwc2_stm32_hw_enable(hsotg);
> +	if (ret)
> +		goto err_dis_phy;

[Severity: Medium]
Does calling dwc2_stm32_hw_enable() after dwc2_resume_mode() clobber the
role-switch GOTGCTL overrides?

On st,stm32mp15-fsotg with dr_mode set to peripheral and usb-role-switch
enabled, dwc2_resume_mode() calls dwc2_drd_resume() to restore the GOTGCTL
session overrides, and dwc2_stm32_hw_activate_id_vb_detection() immediately
clears GOTGCTL_DBNCE_FLTR_BYPASS, GOTGCTL_BVALOEN, GOTGCTL_AVALOEN,
GOTGCTL_BVALOVAL, and GOTGCTL_AVALOVAL.  This leaves GOTGCTL
half-overridden so dwc2_hsotg_core_connect() sees GOTGCTL_BSESVLD cleared
and refuses to clear DCTL_SFTDISCON.

Also, if regulator_enable(hsotg->usb33d) fails on any STM32MP15 peripheral
setup, dwc2_resume_mode() has already modified GUSBCFG, GOTGCTL, and
GINTMSK before err_dis_phy tears down the PHY.  Calling
dwc2_stm32_hw_enable() before dwc2_resume_mode() matches
dwc2_driver_probe() and non-peripheral dwc2_resume() and fixes both issues.

[ ... ]

> @@ -184,6 +287,10 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hs=
otg *hsotg)
>  	struct platform_device *pdev =3D to_platform_device(hsotg->dev);
>  	int ret =3D 0;
> =20
> +	ret =3D dwc2_stm32_hw_disable(hsotg);
> +	if (ret)
> +		return ret;
> +
>  	if (hsotg->uphy) {
>  		usb_phy_shutdown(hsotg->uphy);
>  	} else if (hsotg->plat && hsotg->plat->phy_exit) {

[Severity: Medium]
Can returning early here leak the PHY, clocks, and bulk supplies if
regulator_disable(hsotg->usb33d) fails?

Every caller of dwc2_lowlevel_hw_disable(), including dwc2_driver_remove(),
dwc2_driver_probe(), and dwc2_hsotg_udc_stop(), ignores its return value.
Returning early leaves those resources enabled and hsotg->ll_hw_enabled
set, leaking them on remove or probe error and causing a later
dwc2_hsotg_udc_start() in peripheral mode to double-enable them.

Conversely, if dwc2_stm32_hw_disable() succeeds and phy_power_off() or
phy_exit() later fails, __dwc2_lowlevel_hw_disable() returns without
rolling back dwc2_stm32_hw_disable(), leaving STM32 ID/VBUS detection
disabled with forced mode and GOTGCTL overrides active when dwc2_suspend()
aborts.

In addition, dwc2_suspend() sets dwc2->phy_off_for_suspend =3D true even wh=
en
__dwc2_lowlevel_hw_disable() fails; because the PM core skips dwc2_resume()
after a failed suspend, a subsequent host-mode suspend that keeps the PHY
on can cause dwc2_resume() to double-enable the low-level hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D11
