Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592894;
	b=zHJ5ufMpwUapiAGD3hugOXJND94tHRT2G23F7UKlem1DwxCrMcWkeOqzplPPJxDuvQ5a
	 YHfZN6FHujUdWOCZfzuOUwghUwJUapGwjCiJG3RFjsx91bLnyH9uHbLw+TeqsKIk8aViq
	 u3mYApjbPHg32awOFskisX0zQDSjrObRXQGPnBVH0wJmZfww5gJi+BjUuuxBN6l3OyX5G
	 GUAlhm/mC/ExevJiTVRnEUUjL/VyLR+PSGnRq4xBnFprPlTEZDdZWkBZSeNtXTLrjZeDN
	 BAqWcdbW2BvUBNLeRJ6m+Qk4JIlurR1AgHFG5v728FrfscXrGwT8Lt1VORneZUTTRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sIoGWNeAnEKfXVCc/iC95tM3WlFyoo3jXTvEYPiOPDg=;
	b=FsY6Por99CzXNjxVPY+PujYU3ipq+qiL0AZLnqOkvbv3QbhDjW2PM0ETscaFjoun5NNw
	 Xb75WrRT9xpGr0q/nUJZ208ATULKpzv4zKMLUgXe0fJ0GBWdScai7Ugioz6YuBswKPc5R
	 O96IgqTqSdU6VlaAGUQbM9t14LGwannHr0slDe2UaLM5IOybmAZ3DxNGex0VHFd1QpGMm
	 CSCsxPX7hUF9zagQUe0rQfY9kFh2nvYFnyGybo4GtiDyAcEyg9q7G0FPgAQkiHhUXv0m9
	 A+d4JgJiDCknMlDzMzsvQfmAKbmpGgvCdKC2+m+r+V2iiF7KKOh/L0QsNPyihUeT2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+3YIp99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579E6606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+3YIp99
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5E81F000D9;
	Fri, 18 Dec 2026 11:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592894;
	bh=sIoGWNeAnEKfXVCc/iC95tM3WlFyoo3jXTvEYPiOPDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A+3YIp9947Z+tTEP59fy7VvIzOwHmRUSiB1DqTrs+jTLVBR9mESzsKGYc7eU42LL/
	 yXTvG0rTH5EbDhoey4aEVL36wqU+oCu6wtxms8J+DxjJI/a87dAOLilAISFQhZ92Kk
	 T4bJWuDLU8pIGYUrYSopXzPbdM/TAByIRdpE3+TSZayjhCkJ1895xrnZ5sk7LB/w6v
	 gSX2bMZCCejs43e/HIVDNbP7iJFoSPqPF9/s3mjJrlG1jRneloVazUaKDzQp/Q5wW7
	 xPo2pK+EomOTYPcV7ATT5zz+OLSxA4Jb83Z37hZXRniVwy2qcQWU6ojbf0lOqxwjW8
	 pAxPOELpsiYoQ==
Message-ID: <sashiko-outbox-277431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/14] usb: dwc2: fix resume with retained internal
 power-down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-8-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-8-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:21:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: dwc2_resume() enables clocks/PHY before
  disable_irq()
- [Medium] usb: dwc2: dwc2_suspend() re-enables IRQ before suspend
  finishes
- [Medium] usb: dwc2: dwc2_suspend()/resume() lack hsotg->lock and
  wq_otg sync
--

commit c8dafffb244e83a3ae00188bf11388b228882457
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix resume with retained internal power-down

This commit adds dwc2_in_power_down() and disables dwc2->irq around the
power-down checks in dwc2_suspend() and dwc2_resume() so retained
hibernation or partial power-down is left to the normal USB resume paths.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index c2c32815c24ea..89777cd4c5468 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -91,6 +92,18 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
>  	return 0;
>  }
> =20
> +static bool dwc2_in_power_down(struct dwc2_hsotg *hsotg)
> +{
> +	if (hsotg->hibernated &&
> +	    (dwc2_readl(hsotg, GPWRDN) &
> +	     (GPWRDN_PWRDNSWTCH | GPWRDN_PWRDNCLMP)))
> +		return true;
> +
> +	return hsotg->in_ppd &&
> +	       (dwc2_readl(hsotg, PCGCTL) &
> +		(PCGCTL_RSTPDWNMODULE | PCGCTL_PWRCLMP));
> +}

[Severity: Medium]
Can non-IRQ contexts race with dwc2_in_power_down() because
dwc2_suspend() and dwc2_resume() only call disable_irq(dwc2->irq) without
taking hsotg->lock or flushing hsotg->wq_otg?

hsotg->wq_otg is allocated without WQ_FREEZABLE, so
dwc2_conn_id_status_change() can still run during system suspend and
resume while holding only hsotg->lock:

CPU0 (dwc2_resume)                CPU1 (wq_otg)
disable_irq(dwc2->irq)
                                  dwc2_conn_id_status_change()
                                    dwc2_port_resume()
                                      spin_lock_irqsave(&hsotg->lock)
dwc2_in_power_down()
  reads hibernated / GPWRDN  <-- data race on bitfield & registers
                                      dwc2_exit_hibernation()
                                      spin_unlock_irqrestore(&hsotg->lock)

dwc2_hsotg_vbus_session() can likewise exit partial power-down under
hsotg->lock from non-IRQ context.  This creates a data race on the
hibernated/in_ppd bitfield word and can misclassify power-down state or
race with register recovery and clock/PHY teardown.

Later commit "usb: dwc2: fix recovery after PM domain off" adds
role_sw_lock in dwc2_resume() and removes
dwc2_restore_critical_registers(), but still does not protect
dwc2_in_power_down() with hsotg->lock or flush hsotg->wq_otg.

[ ... ]

> @@ -651,17 +664,33 @@ static int dwc2_driver_probe(struct platform_device=
 *dev)
>  static int __maybe_unused dwc2_suspend(struct device *dev)
>  {
>  	struct dwc2_hsotg *dwc2 =3D dev_get_drvdata(dev);
> -	bool is_device_mode;
> +	bool is_device_mode, power_down;
>  	int ret =3D 0;
> =20
>  	if (!dwc2->ll_hw_enabled)
>  		return 0;
> =20
> -	is_device_mode =3D dwc2_is_device_mode(dwc2);
> +	/*
> +	 * Keep IRQ-driven power-down transitions out of the checks below.
> +	 * Re-enable the IRQ before the clocks are turned off, so a pending
> +	 * interrupt can still be handled.
> +	 */
> +	disable_irq(dwc2->irq);
> +
> +	power_down =3D dwc2_in_power_down(dwc2);
> +	if (power_down)
> +		/* GINTSTS is not reliable in hibernation, use the saved mode. */
> +		is_device_mode =3D !(dwc2->gr_backup.gintsts & GINTSTS_CURMODE_HOST);
> +	else
> +		is_device_mode =3D dwc2_is_device_mode(dwc2);
>  	if (is_device_mode)
>  		dwc2_hsotg_suspend(dwc2);
> =20
> -	dwc2_drd_suspend(dwc2);
> +	/* dwc2_resume() skips dwc2_drd_resume() in retained power-down. */
> +	if (!power_down)
> +		dwc2_drd_suspend(dwc2);
> +
> +	enable_irq(dwc2->irq);
> =20
>  	if (dwc2->params.activate_stm_id_vb_detection) {
>  		unsigned long flags;
> @@ -694,13 +723,16 @@ static int __maybe_unused dwc2_suspend(struct devic=
e *dev)
>  		regulator_disable(dwc2->usb33d);
>  	}
> =20
> -	if (is_device_mode)
> -		ret =3D dwc2_gadget_backup_critical_registers(dwc2);
> -	else
> -		ret =3D dwc2_host_backup_critical_registers(dwc2);
> +	/* Keep the backup taken when entering power-down. */
> +	if (!power_down) {
> +		if (is_device_mode)
> +			ret =3D dwc2_gadget_backup_critical_registers(dwc2);
> +		else
> +			ret =3D dwc2_host_backup_critical_registers(dwc2);
> =20
> -	if (ret)
> -		return ret;
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	if (dwc2->ll_hw_enabled &&
>  	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {

[Severity: Medium]
Can an IRQ firing right after enable_irq(dwc2->irq) invalidate the cached
power_down state before dwc2_suspend() finishes?

If power_down was true, dwc2_hsotg_suspend() returns early and
dwc2_drd_suspend() is skipped.  A pending wakeup IRQ can then exit
power-down before suspend completes:

dwc2_suspend()
  disable_irq(dwc2->irq)
  power_down =3D true;           /* skips dwc2_drd_suspend() */
  enable_irq(dwc2->irq)
  <hardirq>
    dwc2_exit_hibernation()    /* clears gr_backup.valid, sets DWC2_L0 */
  if (!power_down)             <-- stale: skips register backup
  __dwc2_lowlevel_hw_disable() <-- clocks/PHY off while active in DWC2_L0

If the PM domain then powers off, dwc2_restore_critical_registers() fails
with -EINVAL because gr_backup.valid was cleared, and clocks/PHY are
turned off while the gadget is active in DWC2_L0.

In the opposite direction, if power_down was false in DWC2_L1, a pending
GINTSTS_USBSUSP IRQ can enter power-down after enable_irq(), causing
dwc2_suspend() to overwrite the power-down backup and leaving
GINTSTS_CONIDSTSCHNG masked when dwc2_resume() returns early.

Later commit "usb: dwc2: fix recovery after PM domain off" removes the
register backup block here, but enable_irq(dwc2->irq) still runs before
__dwc2_lowlevel_hw_disable(), leaving the unpaired suspend and
active-DWC2_L0 power-off race.

[ ... ]

> @@ -744,17 +776,31 @@ static int __maybe_unused dwc2_resume(struct device=
 *dev)
>  	}
>  	dwc2->phy_off_for_suspend =3D false;
> =20
> +	/*
> +	 * Keep IRQ-driven power-down transitions out of the checks below.
> +	 * Re-enable the IRQ once the register state is recovered, so pending
> +	 * interrupts (e.g. a role change) are handled before resuming.
> +	 */
> +	disable_irq(dwc2->irq);
> +
> +	/* Leave retained power-down state to the normal USB resume paths. */
> +	if (dwc2_in_power_down(dwc2)) {
> +		enable_irq(dwc2->irq);
> +		return 0;
> +	}
> +
>  	/*
>  	 * During suspend it's possible that the power domain for the
>  	 * DWC2 controller is disabled and all register values get lost.
>  	 * In case the GUSBCFG register is not initialized, it's clear the
>  	 * registers must be restored.
>  	 */
> -	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK)) {
> +	if (!(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK))
>  		ret =3D dwc2_restore_critical_registers(dwc2);
> -		if (ret)
> -			return ret;
> -	}
> +
> +	enable_irq(dwc2->irq);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does calling __dwc2_lowlevel_hw_enable() before disable_irq(dwc2->irq)
let a wakeup IRQ exit power-down before dwc2_in_power_down() runs?

resume_device_irqs() has already re-enabled dwc2->irq before
dwc2_resume() runs.  Once clocks and PHY are turned back on, a pending
wakeup interrupt can exit power-down and resume the gadget before
disable_irq() is reached:

dwc2_resume()
  __dwc2_lowlevel_hw_enable()
  <hardirq>
    dwc2_handle_wakeup_detected_intr()
      dwc2_exit_partial_power_down() /* in_ppd =3D 0, lx_state =3D DWC2_L0 =
*/
      call_gadget(hsotg, resume)
  disable_irq(dwc2->irq)
  dwc2_in_power_down()               /* false: skips early return */
  ...
  dwc2_hsotg_resume()                <-- reinitializes active gadget

Because lx_state is now DWC2_L0 instead of DWC2_L2, dwc2_hsotg_resume()
no longer returns early and tears down the already-resumed gadget session
via dwc2_hsotg_core_init_disconnected().  If the power domain was off
during suspend, IRQs can also run against unrecovered registers before
dwc2_restore_critical_registers() executes.

Calling disable_irq(dwc2->irq) before __dwc2_lowlevel_hw_enable() would
close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D8
