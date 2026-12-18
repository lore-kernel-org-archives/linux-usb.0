Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593504;
	b=mOU80uBVtHJ3w7v5JrcI7S06VTOnhr1ljadw6oJ+2IvphsVbs8g/JtUO+4JbwOqde7xo
	 ARKeFrZSJdByEsx7fQSFFyerWY4eRFyBLRCxTL9IbFHhWcjJ+44Fg7TVjM7AipC3b6Ued
	 T5iTmDonPpZdm8A/saEqUwM5CsHo9kZD9v8Z9bQ0JMpQ37U5cgE0BVLfF4Mue7BwwlR0R
	 TehUJnL5Ykp+PbMky87nD+xwdO1Qn/eWgCynsg48rsZdTLLczb325JOC21nMDTwaWemiM
	 /UmEHk6n1kXgxoLnJblhV+7TVM8zcWBanFTvIFxuQme4yq0fW9opUAOXR63Pzl1wuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sc1rWPW9IivI2BROCzubzQisqv56lyOOWftRs9g1d0M=;
	b=3N+CjMiPBC5/HRBVBoR6ACPqGBuQzJw4Vblv2CWixl36WC9NelzCBNelQJwTV8hdBYdG
	 NsGdYnEeR8Rej3zvdluSMKp/Tefbfw0Llij0Ny3+UEsCC0pBPcuRVh0HR16ZLOyBmEGj8
	 b/FTesZdrw6cqD8NIrQ2Wt/8rXdblYotczbq8GUUvS+K9/s+cJsHNyrfg4L2xSMBfJcX5
	 pzdx//WwigGms1yrQdYxubgNfV6fsLfMnw5nYm2Kd3adxLThXZ/xsuG0IhEwP+ZVfHDPH
	 5iMB9l3XME39XE1mEFq0Ru+jBU7tB2tgAGsG1BTOEn1k4szLji4X+Bo1eHExHJaN8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jylTbamT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF62606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jylTbamT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD3E1F000D9;
	Fri, 18 Dec 2026 11:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593504;
	bh=Sc1rWPW9IivI2BROCzubzQisqv56lyOOWftRs9g1d0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jylTbamTdRKGtZDsdxGbHQbwr+ZjPL0HfdcVwbMUy8vS4mcgFHwYNacwBAQFRBN+G
	 sMnHh+JyfdZ7hXBYSk7P4COm0G2BQwbI6okuJUo8nuDHwr7JD/g+pN+1At7/7Dyqqy
	 Zz10M1Lrw8rawuFisb39AYQkAPoP20122qdOqkiSpKeR4/NaRkoM5RLwRtWylYipgy
	 QN2sv1R9u+DF1Le1iIjJdXwk6+L8M4wu1PFQOriI542adytJNSd0iQX8YI5LjiMmrS
	 zGnB8CJXIKg+AJnkIDwY3hNX0Ox4F8crXyTvQJo1eAe3MEWEcGu1jG1m7cgGdfvBY1
	 AxSz9ocPoShHw==
Message-ID: <sashiko-outbox-277448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/14] usb: dwc2: fix recovery after PM domain off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-10-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-10-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:31:43 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: dwc2: live GINTSTS mode TOCTOU in dwc2_resume()
- [Medium] usb: dwc2: device-mode resume error skips gadget teardown
- [Medium] usb: dwc2: dwc2_resume() holds disable_irq() across sleeps
- [Medium] usb: dwc2: race between dwc2_conn_id_status_change() and
  dwc2_resume()
- [Medium] usb: dwc2: dwc2_resume() forces mode before resuming legacy
  USB PHY
- [Low] usb: dwc2: dwc2_hcd_restore() mixes guard(mutex) with goto error
  handling
--

commit b2d589214a1daf24e77b3ed839f305d861df2211
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix recovery after PM domain off

This commit replaces register backup and restore across PM domain power-off=
 in
dwc2_suspend() and dwc2_resume() with full core and role-specific
reinitialization.  It also holds role_sw_lock across mode restoration and
recovery, and clears stale low-power state as soon as register loss is
detected.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index 1aed3d082100f..927f3c6418683 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -2342,6 +2342,56 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hso=
tg)
>  	dwc2_core_host_init(hsotg);
>  }
> =20
> +/**
> + * dwc2_hcd_restore - reinitialize host state after register loss
> + * @hsotg: Programming view of the DWC_otg controller
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
> +{
> +	struct usb_hcd *hcd =3D dwc2_hsotg_to_hcd(hsotg);
> +	unsigned long flags;
> +	int ret;
> +
> +	/* Keep HPRT0_PWR set by dwc2_hcd_reinit() in sync with VBUS. */
> +	guard(mutex)(&hsotg->vbus_supply_lock);
> +
> +	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
> +
> +	ret =3D dwc2_vbus_supply_init(hsotg);
> +	if (ret)
> +		goto err;
> +
> +	ret =3D dwc2_core_init(hsotg, true);
> +	if (ret) {
> +		dwc2_vbus_supply_exit(hsotg);
> +		goto err;
> +	}

[Severity: Low]
This isn't a bug, but dwc2_hcd_restore() mixes guard(mutex) with goto-based
error handling in the same function.  Using explicit mutex_lock()/mutex_unl=
ock()
with the goto path, or factoring out the error cleanup to avoid goto, would
follow the cleanup API conventions.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 41e65363bb851..69a0ab9ce6723 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -777,6 +749,9 @@ static int __maybe_unused dwc2_resume(struct device *=
dev)
>  	}
>  	dwc2->phy_off_for_suspend =3D false;
> =20
> +	/* Keep the mode stable until the core and role state are recovered. */
> +	guard(mutex)(&dwc2->role_sw_lock);
> +

[Severity: Medium]
Can dwc2_conn_id_status_change() still race with dwc2_resume() and
dwc2_hsotg_resume() despite holding role_sw_lock?

hsotg->wq_otg is allocated without WQ_FREEZABLE, is not flushed in
dwc2_suspend(), and dwc2_conn_id_status_change() never acquires role_sw_loc=
k.
Because enable_irq(dwc2->irq) runs after dwc2_hcd_restore() enables global
interrupts and before dwc2_is_device_mode() / dwc2_hsotg_resume(), a
CONIDSTSCHNG interrupt (or a wf_otg work item already queued before suspend)
can run concurrently with resume:

CPU0                                  CPU1 (wq_otg)
dwc2_resume()
  guard(mutex)(&dwc2->role_sw_lock)
  dwc2_hcd_restore()
    dwc2_enable_global_interrupts()
  enable_irq(dwc2->irq)
  <hardirq: CONIDSTSCHNG>
    queue_work(wq_otg, &wf_otg)
                                      dwc2_conn_id_status_change()
  dwc2_is_device_mode() =3D=3D true         op_state =3D OTG_STATE_B_PERIPH=
ERAL
  dwc2_hsotg_resume(dwc2, true)         dwc2_core_init(hsotg, false)
    dwc2_hsotg_core_init_disconnected()   dwc2_core_reset() <-- races

This concurrent core soft reset and unlocked register access can corrupt
controller state or leave the controller wedged after resume.

[ ... ]

> @@ -790,26 +765,15 @@ static int __maybe_unused dwc2_resume(struct device=
 *dev)
>  		return 0;
>  	}
> =20
> -	/*
> -	 * During suspend it's possible that the power domain for the
> -	 * DWC2 controller is disabled and all register values get lost.
> -	 * In case the GUSBCFG register is not initialized, it's clear the
> -	 * registers must be restored.
> -	 */
> -	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK))
> -		ret =3D dwc2_restore_critical_registers(dwc2);
> -
> -	enable_irq(dwc2->irq);
> -	if (ret)
> -		return ret;
> -
>  	if (dwc2->params.activate_stm_id_vb_detection) {
>  		unsigned long flags;
>  		u32 ggpio, gotgctl;
> =20
>  		ret =3D regulator_enable(dwc2->usb33d);
> -		if (ret)
> +		if (ret) {
> +			enable_irq(dwc2->irq);
>  			return ret;
> +		}

[Severity: Medium]
Does holding disable_irq(dwc2->irq) across regulator_enable(),
dwc2_force_dr_mode(), dwc2_drd_resume(), dwc2_uphy_set_suspend(), and
dwc2_hcd_restore() risk a deadlock or long stalls when dwc2->irq is shared?

All DWC2 IRQ handlers register with IRQF_SHARED (for example, dwc2_pci_prob=
e()
passes legacy shared pci->irq).  If the regulator or PHY control bus shares
this IRQ line and needs its completion interrupt during regulator_enable()
(such as vbus_supply in dwc2_hcd_restore()), masking the line at the interr=
upt
controller can deadlock or time out; on other shared-IRQ setups, the 50-110=
 ms
sleeps in dwc2_force_dr_mode() stall sibling devices during parallel resume.

Later commit "usb: dwc2: platform: fix stm32mp15 detection logic power
management" moves the usb33d regulator enable before disable_irq(), but the
mode-restoration and recovery sleeps remain inside the disabled-IRQ window.

[ ... ]

> @@ -835,8 +799,35 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  		dwc2_drd_resume(dwc2);
>  	}
> =20
> +	/*
> +	 * During suspend it's possible that the power domain for the
> +	 * DWC2 controller is disabled and all register values get lost.
> +	 * In case the GUSBCFG register is not initialized, it's clear the
> +	 * controller must be reinitialized.
> +	 */
> +	lost =3D !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
> +	if (lost) {
> +		/* Drop stale low-power state before any sleeping recovery step. */
> +		scoped_guard(spinlock_irqsave, &dwc2->lock)
> +			dwc2_clear_lost_state(dwc2);
> +
> +		/* The PHY may have been suspended in host or device mode. */
> +		dwc2_uphy_set_suspend(dwc2, false);

[Severity: Medium]
Can dwc2_force_dr_mode() and dwc2_drd_resume() time out waiting for host mo=
de
when hsotg->uphy is still suspended?

During host suspend, _dwc2_hcd_suspend() calls dwc2_uphy_set_suspend(hsotg,
true), which disables the PHY clock and supply in drivers such as phy-gener=
ic.
When a wakeup-enabled USB descendant is attached, dwc2_host_can_poweroff_ph=
y()
returns false, so dwc2_suspend() skips __dwc2_lowlevel_hw_disable() and
dwc2_resume() skips __dwc2_lowlevel_hw_enable(), leaving hsotg->uphy suspen=
ded
when dwc2_force_dr_mode() or dwc2_drd_resume() polls GINTSTS_CURMODE_HOST.

With the PHY clock stopped, mode switching can time out with the controller
still reporting reset-default device mode, causing dwc2_is_host_mode() to s=
kip
dwc2_hcd_restore() and break host mode after resume.  Checking lost and
calling dwc2_uphy_set_suspend(dwc2, false) before mode restoration would av=
oid
forcing mode with a suspended PHY.

> +
> +		if (dwc2->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL)
> +			ret =3D dwc2_phy_init(dwc2, true);
> +		else if (dwc2_is_host_mode(dwc2))
> +			ret =3D dwc2_hcd_restore(dwc2);
> +		else
> +			ret =3D dwc2_core_init(dwc2, true);
> +	}
> +
> +	enable_irq(dwc2->irq);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does this early return leave gadget state and queued requests stuck when
dwc2_phy_init() or dwc2_core_init() fails after register loss?

A bus-suspended gadget in DWC2_L2 returns early from dwc2_hsotg_suspend()
without disconnecting or disabling endpoints.  Unlike the error path in
dwc2_hcd_restore(), returning here skips dwc2_hsotg_resume(dwc2, lost), so
queued usb_requests remain pending and DMA-mapped, the gadget driver is nev=
er
notified of disconnect, and hsotg->lx_state stays stuck at DWC2_L2 (blocking
subsequent dwc2_hsotg_ep_queue() calls).

> +
>  	if (dwc2_is_device_mode(dwc2))
> -		ret =3D dwc2_hsotg_resume(dwc2);
> +		ret =3D dwc2_hsotg_resume(dwc2, lost);

[Severity: Medium]
Can a live OTG ID-pin change between dwc2_is_host_mode() and
dwc2_is_device_mode() leave global interrupts permanently disabled or run b=
oth
host and gadget recovery?

In USB_DR_MODE_OTG without role_sw, dwc2_force_dr_mode() clears
FORCEHOSTMODE and FORCEDEVMODE, so GINTSTS_CURMODE_HOST tracks the physical=
 ID
pin outside role_sw_lock.  If the ID pin flips from device to host while
dwc2_core_init(dwc2, true) sleeps, dwc2_is_device_mode() returns false and
skips dwc2_hsotg_resume(), leaving GAHBCFG_GLBL_INTR_EN at its reset value =
of
0 with dwc2_hcd_restore() never run so neither host nor CONIDSTSCHNG
interrupts can fire.

Conversely, a host-to-device flip between the two checks runs
dwc2_hcd_restore() (enabling vbus_supply and setting op_state to
OTG_STATE_A_HOST) and then enters dwc2_hsotg_resume(dwc2, true), where every
dwc2_hsotg_ep_disable() fails with -EINVAL while vbus_supply remains enable=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D10
