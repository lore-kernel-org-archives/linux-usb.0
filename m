Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832414;
	b=ugQeiA72Nz/KwfujsBGcFRi5TjA0Kb74oQ8DpjsMQKL9o0UCGhRkxOpheokBSCcFsy9J
	 OaDvNny9d8dCa1gF4Ol/ZDbETYFHK4lv+Zx+PHJiRbFmOG6MD3P3bW5t2a+DvrDIutdTi
	 +s6Nk3gyNblCSdCZC4KFPYHl/6Bs419ORwRtFNHLC8cAaQRKkWViGjOETAJfwMAeU0YCM
	 wc8Ndpec1L1wqzOO+pYaPW7fyr9Hz8xfdVz5eJ1oqs7xCrysoUFoRtVWnqwp/evjWGrpu
	 PCsN0FN3A4heRBtO70l6ur0n0ZnMDy681aIp8j8lz6SNNypCI0/FLBGFq/luNQzWGmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jyZqnvvPTLmjGtyuZ0x+hDUDmZsSZ1L5sp3A98HVZeI=;
	b=LVB1wfs9jguz2v6pIo0otpVVYGdyHxQl4nyGEeUpu7FKSacDMYZ+mO7rqxvAL0ECh1JI
	 5ksKiCta9ZwakpUG1C7E1PR4yqbDDnCNnduapPy4YxUvOMXT7DEWEgrWxKHPyyg0ydr8n
	 C2aXx/arXu34GAKpSThD190mGSv+9aRuHqrldAlqWDs18DerRhUhmT9B1WpJS2+tBJT96
	 ibvOTAAYN2/2VsN3duRQydCLyhoFmfKant2fGKtUpPhGtW00X1RWm4xhGnZvK9TSsUjgu
	 cEnjvdsjwqJJ3BSMSSYEX6jus9JeeAtQuceTDLHlJIExMPex4IyZMAsGIeAizuuVcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Xx0vi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C12606A688
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 16:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Xx0vi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA1C1F00A04;
	Wed,  9 Dec 2026 16:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832413;
	bh=jyZqnvvPTLmjGtyuZ0x+hDUDmZsSZ1L5sp3A98HVZeI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5Xx0vi7J97RqWHtHQxS6a76DKtKDPxQwhI5ACgKjm2SzKgx7FGzodv8zWwGT+EUE
	 52IRac//qd+BGd2qOnojAZtRBSC2i3Z8WzokSQ3GFGfOiER+CKblNrzWuJSiycz/5d
	 QcGYksvymgEK+DKzFkd6dbQL/nYi4sDcCn2VVnxmUVsKXKKgDzGUMUxQqm5QEeNO0h
	 h2iRAeJVqfulap0CvyoT/0UfRwv0i/3Sk7YRgYGEwra2T8+dU3bQpJvpYoTQDr/X0V
	 pyGp0YhUtP4O2fdrGzgIcJNZ4o+mj/2Idwm2fDeA37gn2XOaQ1kqBMLG8kH7HXyvjm
	 YqgqEDBs2VyYA==
Message-ID: <sashiko-outbox-259139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/14] usb: dwc2: restore peripheral mode on
 low-level enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-12-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-12-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 16:06:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: TOCTOU race between dwc2_drd_resume() and role
  switch updates
- [Medium] usb: dwc2: dwc2_resume() skips mode restore if
  phy_off_for_suspend is false
- [Medium] usb: dwc2: unlocked dwc2_in_power_down() check races IRQ
  power-down exit
--

commit b83a1fee272acb0ee526c3c6d692465bb9efae46
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: restore peripheral mode on low-level enable

This commit factors mode and role-switch session restoration into
dwc2_resume_mode(), calls it from __dwc2_lowlevel_hw_enable() in
peripheral mode when not in internal power-down, and skips the
peripheral-mode call in dwc2_resume().

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index c08a531ef693b..a719dfce3adc2 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -141,6 +150,16 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hso=
tg *hsotg)
>  	if (ret)
>  		goto err_dis_clk;
> =20
> +	if (hsotg->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL &&
> +	    !dwc2_in_power_down(hsotg)) {
> +		/*
> +		 * Gadget code manages low-level hardware on its own. Restore
> +		 * the mode and role switch session after register loss while
> +		 * it was disabled.
> +		 */
> +		dwc2_resume_mode(hsotg);
> +	}

[Severity: Medium]
Can calling dwc2_drd_resume() from __dwc2_lowlevel_hw_enable() race with
a concurrent usb_role_switch_set_role() and overwrite GOTGCTL with a
stale role?

During gadget bind, dwc2_hsotg_udc_start() calls dwc2_lowlevel_hw_enable()
without holding sw->lock or hsotg->lock.  Inside dwc2_drd_resume(),
usb_role_switch_get_role() drops sw->lock before returning, leaving a
window before hsotg->lock is acquired:

CPU0                              CPU1
dwc2_hsotg_udc_start()
  dwc2_lowlevel_hw_enable()
    dwc2_drd_resume()
      usb_role_switch_get_role()
        role =3D USB_ROLE_NONE
        mutex_unlock(&sw->lock)
                                  usb_role_switch_set_role(...)
                                    mutex_lock(&sw->lock)
                                    dwc2_drd_role_sw_set()
                                      dwc2_ovr_bvalid(...)
                                    sw->role =3D USB_ROLE_DEVICE
                                    mutex_unlock(&sw->lock)
      spin_lock_irqsave(&hsotg->lock)
      dwc2_ovr_session_none()     <-- clobbers B-session override
      spin_unlock_irqrestore(...)

When gadget pullup later runs dwc2_hsotg_core_connect(), GOTGCTL_BSESVLD
reads 0 so DCTL_SFTDISCON is never cleared and the gadget fails to
connect until another role change occurs.  In the reverse transition,
B-session valid stays asserted after unplug.

[Severity: Medium]
Is checking dwc2_in_power_down() and calling dwc2_resume_mode() without
hsotg->lock safe once clocks and the PHY are re-enabled during
dwc2_resume()?

When a bound gadget retains partial power-down or hibernation across
system suspend, resume_device_irqs() has already re-enabled hsotg->irq
before dwc2_resume() runs.  Once __dwc2_lowlevel_hw_enable() turns clocks
and the PHY back on, a host wakeup or reset interrupt can clear the
clamp and switch bits before restoring GUSBCFG:

CPU0                              CPU1 (<hardirq>)
dwc2_resume()
  __dwc2_lowlevel_hw_enable()
    [clocks and PHY enabled]
                                  dwc2_hsotg_irq()
                                    spin_lock(&hsotg->lock)
                                    dwc2_gadget_exit_partial_power_down()
                                      clear PCGCTL_PWRCLMP | RSTPDWNMODULE
                                      udelay(100)
    dwc2_in_power_down() -> false
    dwc2_force_mode()
      gusbcfg =3D readl(GUSBCFG)
                                      dwc2_restore_global_registers()
                                        writel(gr->gusbcfg, GUSBCFG)
      writel(gusbcfg | ...,
             GUSBCFG)             <-- clobbers restored GUSBCFG
                                    spin_unlock(&hsotg->lock)

Writing back pre-restore defaults clobbers gr->gusbcfg and leaves
TOUTCAL zero, so dwc2_resume() falsely detects register loss via
GUSBCFG_TOUTCAL_MASK and disconnects the resumed gadget.

The same race occurs during hibernation exit in dwc2_hib_restore_common(),
where GPWRDN clamp and switch bits are cleared while the core is still in
reset.  When role_sw is used, dwc2_drd_resume() also performs unlocked
GINTSTS and GINTMSK writes alongside active interrupts.

[ ... ]

> @@ -760,12 +779,8 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  		spin_unlock_irqrestore(&dwc2->lock, flags);
>  	}
> =20
> -	if (!dwc2->role_sw) {
> -		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
> -		dwc2_force_dr_mode(dwc2);
> -	} else {
> -		dwc2_drd_resume(dwc2);
> -	}
> +	if (dwc2->dr_mode !=3D USB_DR_MODE_PERIPHERAL)
> +		dwc2_resume_mode(dwc2);

[Severity: Medium]
Can dwc2_resume() skip mode restoration altogether in peripheral mode
when dwc2->phy_off_for_suspend is false?

In dwc2_resume(), __dwc2_lowlevel_hw_enable() only runs when
phy_off_for_suspend is true, yet this check skips dwc2_resume_mode()
unconditionally for USB_DR_MODE_PERIPHERAL.

In dwc2_suspend(), phy_off_for_suspend is set only when is_device_mode
or dwc2_host_can_poweroff_phy() is true.  Under
CONFIG_USB_DWC2_PERIPHERAL=3Dy, dwc2_host_can_poweroff_phy() always
returns false and is_device_mode reads live GINTSTS.

If a bound gadget entered hibernation or partial power-down before
system suspend on hardware where reading clamped GINTSTS returns
GINTSTS_CURMODE_HOST set, phy_off_for_suspend remains false.

If the power domain then loses register state during suspend, neither
path restores FORCEDEVMODE or role-switch session overrides, leaving
the gadget non-functional until rebind.  Skipping dwc2_resume_mode()
only when __dwc2_lowlevel_hw_enable() ran would avoid this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D12
