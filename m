Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831347;
	b=o9oe0klm0/B9VhVEB9LM37rrcsQlk3V9dWsJy/Bm0MlCAnwPQHUKuojfLtZ3I1x14Qvh
	 CVi+ve7Vw2yv1O9lqfVowV6o1J8Mjlcj/2gV8YWva2e+T9SohY1do3Eg+1nfepph7ecSG
	 G74L9otF9o0Z3sBD7HOmPKTc9NvYc3Zp6k2oGEV3UAjrxCBLdfTVeQPseGomxIHp63iq5
	 MLM32HcFJHweaofFZbOYucLtfmS6qY6hF+Y856G8S+ntUqg6vyFGbvoqGQ+tC4O5QfQAZ
	 3/vjN0S5qeIvfffrocEDTt6t8FQy99+qzKdhulCsJHNGJkjGJ+/7GcDihE4y95CDBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JvaiaBTfm6WKNMASWWky7LeYlcRKNnl22LSVdYejrL4=;
	b=XI6QPuvSKvPEYZRPTFkl88zn6Z2XpUOuaI/NT9PwzXhAhJ3ZHkFTW3FAGwSvv1xH4HFK
	 Zv6JELf6luxKHdrsCUQPRRuX4fNB/eSXW9B/rtBG6revziFzRdvanTvkLghjcbhFkRE+E
	 nTAli3Fz619KevlNjkaZ5asrPxLXx6q5O4n1TEQSPu04FBM7/q7qopPH1ParqMG6qjegP
	 /UClWkx2fICBw/O9dFHw3JTV3CEZ5KEgCo+Dy3on5EdhVePBIkhefF/9fULZLi+bHhPWn
	 WiGiipIbTW4r34tt0kdU5RSI1/Q74sgf1ZHgFj2W2WTa2fV7Xj7CyqCpvSLXnxTufEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLo43WP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859B0606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLo43WP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D481F0092B;
	Wed,  9 Dec 2026 15:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831347;
	bh=JvaiaBTfm6WKNMASWWky7LeYlcRKNnl22LSVdYejrL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLo43WP8fBSkUWidm0bdUuuHJvbI2r7FSfTaaJriulm4lCMCMiiFRPtKQ9HLVFQF4
	 EKaOh5KBeWDKsiNRAuna+OFNOUcMP0cgFuw96Jiqbmx7EKwlscmswPDcGg6hTXNqrM
	 5aD+zyaojjr9MDlHpjcZOB7z/awSDZMKsLSXx+Sm4hfVGmQdowpZeGHLa02pdVTJBl
	 OD70vEoqaOVCP3roJmMiw9N96Alry7whoone3aphD3ddDnL7ADrgLHmDdDf58thgSQ
	 wm4hiN+3Iswn5irlDPA5DY0wSsfpYQiRRNfu1LRrmcweKOtX8zqiH1BaGvsXvagK2K
	 9aX34NlicKrbQ==
Message-ID: <sashiko-outbox-259096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/14] usb: dwc2: fix resume with retained internal
 power-down
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-8-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-8-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 15:49:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: dwc2: missing dwc2_in_power_down() check in dwc2_suspend()
- [Medium] usb: dwc2: unlocked power-down check in dwc2_resume() races
  with IRQ handler
- [Medium] usb: dwc2: unpaired dwc2_drd_suspend() on retained power-down
  resume
--

commit d699eb9976360b952d96e9a3225dbaaa7b10fc1d
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix resume with retained internal power-down

This commit adds dwc2_in_power_down() to check whether the controller is
still in hibernation or partial power-down and returns early in
dwc2_resume() before the GUSBCFG TOUTCAL canary check.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 1476dcdf259d5..832fea9eb6e55 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -91,6 +91,18 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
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
> +
>  static int __dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
>  {
>  	struct platform_device *pdev =3D to_platform_device(hsotg->dev);

[ ... ]

> @@ -743,6 +755,10 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  	}
>  	dwc2->phy_off_for_suspend =3D false;
> =20
> +	/* Leave retained power-down state to the normal USB resume paths. */
> +	if (dwc2_in_power_down(dwc2))
> +		return 0;
> +
>  	/*
>  	 * During suspend it's possible that the power domain for the
>  	 * DWC2 controller is disabled and all register values get lost.

[Severity: Medium]
Can dwc2_in_power_down() and the following GUSBCFG recovery in dwc2_resume()
race with dwc2_handle_common_intr() because dwc2->lock is not held?

Device interrupts are already enabled when dwc2_resume() runs, and normal
partial power-down and hibernation transitions run under hsotg->lock.  When
a USB wakeup interrupt fires during resume, the IRQ handler clears the clamp
bits before waiting 100 us to restore GUSBCFG:

CPU0 (dwc2_resume)                CPU1 (<hardirq>)
                                  dwc2_handle_common_intr()
                                    spin_lock(&hsotg->lock)
                                    ...
                                    dwc2_host_exit_partial_power_down()
                                      clear PCGCTL_PWRCLMP,
                                        PCGCTL_RSTPDWNMODULE
                                      udelay(100)
dwc2_in_power_down() -> false
read GUSBCFG (TOUTCAL =3D=3D 0)
dwc2_restore_critical_registers()
  gr->valid =3D false  <-- concurrent MMIO
                                      dwc2_host_restore_critical_registers()
                                        !gr->valid -> -EINVAL  <-- aborts
                                    spin_unlock(&hsotg->lock)

dwc2_restore_critical_registers() races on MMIO and consumes the one-shot
gr->valid flag, so the IRQ exit path fails with -EINVAL and leaves in_ppd
and lx_state stuck.  The same window exists in dwc2_hib_restore_common() and
when dwc2_handle_usb_suspend_intr() clamps the core after the check.

Holding dwc2->lock across dwc2_in_power_down(), the GUSBCFG check, and
dwc2_restore_critical_registers() (or synchronizing the IRQ around resume
recovery) would close this race.

[Severity: High]
Does dwc2_suspend() also need a dwc2_in_power_down() check before calling
dwc2_is_device_mode()?

During system suspend, _dwc2_hcd_suspend() runs first and can already put a
host controller into hibernation or partial power-down.  If GINTSTS reads as
zero there, dwc2_is_device_mode() returns true and short-circuits
dwc2_host_can_poweroff_phy(), shutting down the PHY even for wakeup devices.

After commit "usb: dwc2: clean up old role on mode change during suspend",
saving that misdetected mode in suspended_in_device_mode also skips
dwc2_hcd_role_lost() on a host-to-device change across PM domain off,
leaving external VBUS enabled.

When dwc2_in_power_down() is true in dwc2_suspend(), checking
gr_backup.gotgctl & GOTGCTL_CURMODE_HOST (as dwc2_driver_remove() does)
would determine the mode without reading GINTSTS on a powered-down core.

[Severity: Medium]
Does returning early on dwc2_in_power_down() leave dwc2_drd_suspend()
unpaired and break subsequent USB role switching?

dwc2_suspend() unconditionally calls dwc2_drd_suspend(), masking
GINTSTS_CONIDSTSCHNG in GINTMSK when role_sw is set and external_id_pin_ctl
is false.  Skipping dwc2_drd_resume() on retained power-down leaves that
interrupt masked, so dwc2_drd_role_sw_set() stalls on role changes.

That persists even after dwc2_hsotg_vbus_session() exits partial power-down
on VBUS disconnect with restore set to false, since GINTMSK is not restored.
Guarding dwc2_drd_suspend() with !dwc2_in_power_down() in dwc2_suspend()
would keep suspend and resume symmetric.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D8
