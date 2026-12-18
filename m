Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593716;
	b=WjtqPl2zY8kMbfLn6GTGF8UHkExxk5OweDMKIh+U7KhMxYaHdh6hl9dhN5klzcw2REri
	 5YgJUBbXvpENIqZphCZjI/aLHWH0qo0whvYi0Dm59oGqymNO9KV7GoIgc+un8qE3TY+gW
	 B9CZwafTzsO+uxG4bdcaVWgRIVir4DLzLGPCDM5g/h/59zSud7ObcOsVc8JODMv4Vr5Nz
	 nSO5AS+5RW9GhDjODxeqqxJLvigNONZWO0U5gMAeTlbWYhaRX2YcnZskEmH5eoWCZIB70
	 XspcqJPt0X+dI/aTwXkEiU/0sbR3BWx+oqJhKN76oSXvOvsUXXPxjLM9l0IOYYGULWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tu2gGpnRPWIK42AZbJAREz1vzFhDwGPIDDteWtBKsLI=;
	b=TFHzNawwjUfUmvsis/7g3YQdWz1F/jQK1ctj8Ir8EbEDHpEC+Gk+L0w5dWM8cQtwpWjs
	 fwYH7MEZHTzA1pnFpAWYIdxpGPq0oLapMQSUd4rx0tdSxAwBFWaQTGQyq6Kcp13IFQC9P
	 ErVFuSelZ2yMZPehwxz1/amB6PUSyM0FbWEXcSXqR8Kbb+h5cEgxhqcbkPBf9WSBiM8u1
	 1eJoSouURstKGCnNMsPPMtvq+EVS9FiSxxVMkAyqv9wv9mY9xEUdN1eM156MMX9wD3azO
	 X3P9a7BpnJsFyWoNca7S2TTkvf1jWg/J/ur9Aov5l+K3/Jc/j41Ynr/u3sAVPMOkitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ9M7TmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A606606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ9M7TmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15BC1F000D9;
	Fri, 18 Dec 2026 11:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593715;
	bh=Tu2gGpnRPWIK42AZbJAREz1vzFhDwGPIDDteWtBKsLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJ9M7TmOOPNylhtePWFzS/9ezmFUoWm2rDIEBDVrSwGg7HUMJAFXEQJgT858Blf0E
	 e1u3WHpF2aWgbu+SVJz7C5i3/T1Wu97kFBzizH9dII9N8bOsG1w8Ka95zzm6SugP+8
	 KRIwRC7qhsk6DQPNO3laLQQ5FAZWZn0+JAmWgjCthyEyxWyl9qxz6/YCWHAPYl/GEC
	 RPhBpNmutDLyh0kWERgNbtcRa4lUCSrkj8pWne3sEMajgFhDW9QHSNtWwPqRBIZ5E6
	 YgHkXbsSFTVSkHdBBjejOWRj4NbNZNwjEPhb6hmX9BJcMUrjPxRAUPlXH6pBD50a9f
	 dOv4fOl0lFhTg==
Message-ID: <sashiko-outbox-277453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/14] usb: dwc2: platform: fix stm32mp15 detection
 logic power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-13-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-13-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:35:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: dwc2: dwc2_resume() enables STM32 detection before lock
  and disable_irq()
- [Medium] usb: dwc2: ignoring dwc2_stm32_hw_disable() error leaks
  usb33d and skips restore
- [Medium] usb: dwc2: host wakeup suspend skips usb33d disable and GGPIO
  loss recovery
- [Medium] usb: dwc2: __dwc2_lowlevel_hw_disable() lacks STM32 rollback
  on PHY error
- [Medium] usb: dwc2: dwc2_stm32_hw_disable() races on mode read and
  lacks role_sw_lock
- [Low] usb: dwc2: dwc2_stm32_hw_disable() rollback clobbers role-switch
  overrides
--

commit ba55862f716fbbcbc8dfe1dc7f4d6c63babdf2ac
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: platform: fix stm32mp15 detection logic power management

This commit moves STM32 ID/VBUS detection enable and disable handling into
dwc2_stm32_hw_enable() and dwc2_stm32_hw_disable() called from
__dwc2_lowlevel_hw_enable() and __dwc2_lowlevel_hw_disable(), and tracks
enablement state in stm32_id_vb_detection_enabled.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 93e1f604dff1e..d66d0da4a0931 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -92,6 +92,95 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
>  	return 0;
>  }
> =20
> +static void dwc2_stm32_hw_activate_id_vb_detection(struct dwc2_hsotg *hs=
otg)
> +{

[ ... ]

> +static int dwc2_stm32_hw_disable(struct dwc2_hsotg *hsotg)
> +{
> +	unsigned long flags;
> +	u32 ggpio, gotgctl;
> +	int ret;
> +
> +	if (!hsotg->stm32_id_vb_detection_enabled)
> +		return 0;
> +
> +	/*
> +	 * Need to force the mode to the current mode to avoid Mode
> +	 * Mismatch Interrupt when ID detection will be disabled.
> +	 */
> +	dwc2_force_mode(hsotg, !dwc2_is_device_mode(hsotg));
> +
> +	spin_lock_irqsave(&hsotg->lock, flags);
> +	gotgctl =3D dwc2_readl(hsotg, GOTGCTL);
> +	/* bypass debounce filter, enable overrides */
> +	gotgctl |=3D GOTGCTL_DBNCE_FLTR_BYPASS;
> +	gotgctl |=3D GOTGCTL_BVALOEN | GOTGCTL_AVALOEN;
> +	/* Force A / B session if needed */
> +	if (gotgctl & GOTGCTL_ASESVLD)
> +		gotgctl |=3D GOTGCTL_AVALOVAL;
> +	if (gotgctl & GOTGCTL_BSESVLD)
> +		gotgctl |=3D GOTGCTL_BVALOVAL;
> +	dwc2_writel(hsotg, gotgctl, GOTGCTL);
> +	spin_unlock_irqrestore(&hsotg->lock, flags);

[Severity: Medium]
Can re-reading dwc2_is_device_mode() here race with an OTG ID change after
dwc2_suspend() re-enables dwc2->irq?

Previously dwc2_suspend() passed its captured is_device_mode to
dwc2_force_mode().  Now dwc2_suspend() records suspended_in_device_mode,
runs dwc2_hsotg_suspend() conditionally, and calls enable_irq(dwc2->irq)
before __dwc2_lowlevel_hw_disable() reaches dwc2_stm32_hw_disable().  If
the ID pin flips in that window, GUSBCFG is forced to the opposite mode
from suspended_in_device_mode.

In addition, on st,stm32mp15-fsotg where dwc2_set_stm32mp15_fsotg_params()
sets activate_stm_id_vb_detection unconditionally even with usb-role-switch,
these GUSBCFG and GOTGCTL updates run without holding hsotg->role_sw_lock
and can race with concurrent dwc2_drd_role_sw_set() calls.

> +	ggpio =3D dwc2_readl(hsotg, GGPIO);
> +	ggpio &=3D ~GGPIO_STM32_OTG_GCCFG_IDEN;
> +	ggpio &=3D ~GGPIO_STM32_OTG_GCCFG_VBDEN;
> +	dwc2_writel(hsotg, ggpio, GGPIO);
> +
> +	ret =3D regulator_disable(hsotg->usb33d);
> +	if (ret) {
> +		dwc2_stm32_hw_activate_id_vb_detection(hsotg);
> +		dwc2_force_dr_mode(hsotg);
> +		return ret;
> +	}

[Severity: Low]
Does this rollback clobber active role-switch overrides on
st,stm32mp15-fsotg when usb-role-switch is configured?

On regulator_disable() failure, dwc2_stm32_hw_activate_id_vb_detection()
clears the GOTGCTL session override bits and dwc2_force_dr_mode() clears
the forced mode instead of restoring the role via dwc2_resume_mode() under
hsotg->role_sw_lock.  Restoring through dwc2_resume_mode() would also
require clearing hsotg->role_sw to NULL in dwc2_drd_exit(), which runs
before dwc2_lowlevel_hw_disable() during remove and probe unwind.

[ ... ]

> @@ -203,6 +306,9 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hso=
tg *hsotg)
>  	struct platform_device *pdev =3D to_platform_device(hsotg->dev);
>  	int ret =3D 0;
> =20
> +	if (dwc2_stm32_hw_disable(hsotg))
> +		dev_warn(hsotg->dev, "failed to disable ID/VBUS detection\n");
> +

[Severity: Medium]
Does ignoring the error from dwc2_stm32_hw_disable() leak the usb33d
regulator enable count and break GGPIO restore after standby?

When regulator_disable(hsotg->usb33d) fails, dwc2_stm32_hw_disable() rolls
back GGPIO and GOTGCTL and leaves stm32_id_vb_detection_enabled true while
usb33d stays enabled, yet __dwc2_lowlevel_hw_disable() powers off the PHY,
clocks, and supplies and returns 0.  After standby register loss, the next
dwc2_stm32_hw_enable() returns early because stm32_id_vb_detection_enabled
is still true, leaving GGPIO ID/VBUS detection disabled until rebind or
reboot.

Because __dwc2_lowlevel_hw_disable() returns 0, dwc2_lowlevel_hw_disable()
also clears ll_hw_enabled to false.  On a later dwc2_driver_remove(),
dwc2_lowlevel_hw_disable() is skipped and devres hits
WARN_ON(regulator->enable_count) in _regulator_put().

>  	if (hsotg->uphy) {
>  		dwc2_uphy_set_suspend(hsotg, false);
>  		usb_phy_shutdown(hsotg->uphy);

[Severity: Medium]
If phy_power_off(), phy_exit(), or plat->phy_exit() returns an error later
in __dwc2_lowlevel_hw_disable(), should dwc2_stm32_hw_disable() be rolled
back?

Returning early on a PHY teardown failure leaves usb33d disabled, GGPIO
detection cleared, GOTGCTL session overrides enabled, and GUSBCFG mode
forced while clocks, supplies, and ll_hw_enabled stay active (or while
dwc2_suspend() aborts system suspend and leaves the controller running).

[ ... ]

> @@ -718,37 +808,6 @@ static int __maybe_unused dwc2_suspend(struct device=
 *dev)
> =20
>  	enable_irq(dwc2->irq);
> =20
> -	if (dwc2->params.activate_stm_id_vb_detection) {
> -		unsigned long flags;
> -		u32 ggpio, gotgctl;
> -
> -		/*
> -		 * Need to force the mode to the current mode to avoid Mode
> -		 * Mismatch Interrupt when ID detection will be disabled.
> -		 */
> -		dwc2_force_mode(dwc2, !is_device_mode);
> -
> -		spin_lock_irqsave(&dwc2->lock, flags);
> -		gotgctl =3D dwc2_readl(dwc2, GOTGCTL);
> -		/* bypass debounce filter, enable overrides */
> -		gotgctl |=3D GOTGCTL_DBNCE_FLTR_BYPASS;
> -		gotgctl |=3D GOTGCTL_BVALOEN | GOTGCTL_AVALOEN;
> -		/* Force A / B session if needed */
> -		if (gotgctl & GOTGCTL_ASESVLD)
> -			gotgctl |=3D GOTGCTL_AVALOVAL;
> -		if (gotgctl & GOTGCTL_BSESVLD)
> -			gotgctl |=3D GOTGCTL_BVALOVAL;
> -		dwc2_writel(dwc2, gotgctl, GOTGCTL);
> -		spin_unlock_irqrestore(&dwc2->lock, flags);
> -
> -		ggpio =3D dwc2_readl(dwc2, GGPIO);
> -		ggpio &=3D ~GGPIO_STM32_OTG_GCCFG_IDEN;
> -		ggpio &=3D ~GGPIO_STM32_OTG_GCCFG_VBDEN;
> -		dwc2_writel(dwc2, ggpio, GGPIO);
> -
> -		regulator_disable(dwc2->usb33d);
> -	}
> -
>  	if (dwc2->ll_hw_enabled &&
>  	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
>  		ret =3D __dwc2_lowlevel_hw_disable(dwc2);

[Severity: Medium]
Can host-mode wakeup suspend now leave usb33d enabled across suspend and
skip GGPIO restoration if registers are lost?

Gating STM32 detection teardown on is_device_mode ||
dwc2_host_can_poweroff_phy(dwc2) keeps usb33d and ID/VBUS detection powered
when a wakeup-enabled USB descendant is attached in host mode, which is not
documented in the commit message itself.  If the controller loses register
state while phy_off_for_suspend is false, dwc2_resume() skips
__dwc2_lowlevel_hw_enable() and its register-loss recovery never re-enables
GGPIO_STM32_OTG_GCCFG_IDEN or GGPIO_STM32_OTG_GCCFG_VBDEN, leaving
detection disabled.

> @@ -790,33 +849,6 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  		return 0;
>  	}
> =20
> -	if (dwc2->params.activate_stm_id_vb_detection) {
> -		unsigned long flags;
> -		u32 ggpio, gotgctl;
> -
> -		ret =3D regulator_enable(dwc2->usb33d);
> -		if (ret) {
> -			enable_irq(dwc2->irq);
> -			return ret;
> -		}
> -
> -		ggpio =3D dwc2_readl(dwc2, GGPIO);
> -		ggpio |=3D GGPIO_STM32_OTG_GCCFG_IDEN;
> -		ggpio |=3D GGPIO_STM32_OTG_GCCFG_VBDEN;
> -		dwc2_writel(dwc2, ggpio, GGPIO);
> -
> -		/* ID/VBUS detection startup time */
> -		usleep_range(5000, 7000);
> -
> -		spin_lock_irqsave(&dwc2->lock, flags);
> -		gotgctl =3D dwc2_readl(dwc2, GOTGCTL);
> -		gotgctl &=3D ~GOTGCTL_DBNCE_FLTR_BYPASS;
> -		gotgctl &=3D ~(GOTGCTL_BVALOEN | GOTGCTL_AVALOEN |
> -			     GOTGCTL_BVALOVAL | GOTGCTL_AVALOVAL);
> -		dwc2_writel(dwc2, gotgctl, GOTGCTL);
> -		spin_unlock_irqrestore(&dwc2->lock, flags);
> -	}
> -
>  	dwc2_resume_mode(dwc2);

[Severity: High]
Can re-enabling STM32 detection in __dwc2_lowlevel_hw_enable() trigger
premature interrupts and race with dwc2_resume()?

Previously dwc2_resume() enabled usb33d and cleared the GOTGCTL overrides
only after acquiring dwc2->role_sw_lock and calling disable_irq(dwc2->irq).
Now __dwc2_lowlevel_hw_enable() clears the overrides before either of those
and before dwc2_resume_mode() clears the suspend-forced mode in GUSBCFG:

CPU0 (dwc2_resume)                CPU1 (hardirq / wq_otg)
__dwc2_lowlevel_hw_enable()
  dwc2_stm32_hw_activate_id_vb_detection()
    clear GOTGCTL overrides
                                  dwc2_handle_common_intr()
                                    dwc2_handle_conn_id_status_change_intr()
                                      queue_work(wq_otg, &wf_otg)
guard(mutex)(&role_sw_lock)
disable_irq(dwc2->irq)
dwc2_resume_mode()                dwc2_conn_id_status_change()
  ...                               dwc2_core_init()  <-- races with resume

When registers are retained across suspend (such as STM32MP15 Stop mode),
wq_otg is not WQ_FREEZABLE, so disable_irq() does not stop an already
queued dwc2_conn_id_status_change() from running concurrently with
dwc2_resume() recovery.  In the same IRQ-enabled window,
GINTSTS_SESSREQINT or GINTSTS_OTGINT can also run against the stale forced
mode in GUSBCFG (driving HPRT0_PWR and dwc2_hcd_connect(), or changing
lx_state and disconnecting the gadget before dwc2_hsotg_resume()).

On st,stm32mp15-fsotg with usb-role-switch, clearing GOTGCTL overrides
outside role_sw_lock also races with dwc2_drd_role_sw_set().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D13
