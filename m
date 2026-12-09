Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832011;
	b=MIiGh24C4KNw+cucip2O/Fhq/neUJreCS71XnNCiYXJ7HcNpS0TY7cBII4jWLiZVp5oJ
	 VtXGHdLABegL+6+9eAiatQG8MS4sXU2SvGKpw8rVGCRywX451obrBTVIC6ybAYupSEglB
	 BZrMWguhaRbEdP08UTA47BAzF68o0cGWL+BtntL/SuBmdmRzda75tJWXP0B7nYmDzxX4p
	 g5BB91usRT/6YDX1nLQdPls9DIllzXBVdeA4QSNx4SBRAFXf3CaBzw9cWO3KhDs5ycaz5
	 CBbv0dW5CF9S6CmEISR/vk3IvCxXBIZbuBB801I9s6q8TPNIJXj916PHpGPFj2CaJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YceKt4VA2BUiqC6NUyIQ7DYea2BpoIkBw3odu0ztNbY=;
	b=B/WKop6S+i3PEI3Cyh5gvvfS9NUf7RKC3lWPolPrV8ewHp83BdlPZaK1P/BJnxKytbq+
	 +U4PQzw3Iybcx1Y0ete06kom8pNuZGkdhxNzehSlYaF+19XHMtg5kdeboIqaWiCUCabLL
	 yrUDygH2v/ZpHCXOs7Dlz5A4KWugG38CFHvhcpirfMjMLXXl0uTWVcqTMDjzYWp6a1xc5
	 1Yw0IIdmzs8RIMUo+7+/QDb8/Tt0igz7es/mmz4iguUzJsdrBMcis1SalClZVQQB1uGLd
	 zk53UVPT8cxQfHNHmCK+LiCyHRwi2QB7DI23dm3BIbRIs6Bx4nsHSXeyNdBUN6xm1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LG2WD5Z1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E7F606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 16:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LG2WD5Z1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D45C1F0092B;
	Wed,  9 Dec 2026 16:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832011;
	bh=YceKt4VA2BUiqC6NUyIQ7DYea2BpoIkBw3odu0ztNbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LG2WD5Z10SDRty2ZQnbsiNtccxAe8OKbPLSk5cenmOJlwXikpqsuffxJ4yLS9uRvD
	 lx3Dbj2eZhJnshrv2p7zJYCvCrTkTDPiuFnULycRoJFMMeOHzl9yAE1/snIM6husF2
	 AE8B5oiCRSPCnvm4bVeuO7ZgA0U06GumHuu1Co0AKM5yf0F7/pisgks6411Wtwmfj2
	 dTcrCR3M5DJloJsL5XSbe7cHaSkrbn0un7E490mbv664vQzHUGZ/cqL2JKdkSTmTbK
	 YPHCquguUF/+q42Y+Dhn9MzWvHJLqwO9cvP4GScovFkfD1WrHauN8XMCuPAbemLyua
	 zUOq5ZAmrIQoQ==
Message-ID: <sashiko-outbox-259118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/14] usb: dwc2: fix recovery after PM domain off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-9-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-9-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 16:00:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] usb: dwc2: unlocked dwc2_in_power_down() races with IRQ
  power-down exit
- [Medium] usb: dwc2: dwc2_hcd_restore() leaks USB PHY clock and
  regulator refs
- [Medium] usb: dwc2: device-mode resume error skips lost-state cleanup
- [Medium] usb: dwc2: dwc2_resume() leaves uphy suspended on
  host-to-device switch
- [Medium] usb: dwc2: missing DCTL_SFTDISCON in dwc2_hsotg_resume() on
  unbound DRD
- [Medium] usb: dwc2: deferred dwc2_clear_lost_state() exposes stale
  low-power state
- [Medium] usb: dwc2: TOCTOU race on live controller mode in
  dwc2_resume()
--

commit e8787e4535ca08362a183407589b37df6c40eb46
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix recovery after PM domain off

This commit drops the platform suspend register backups and resume
restoration in favor of reinitializing the core, HCD, or gadget state when
GUSBCFG.TOUTCAL indicates register loss after a PM domain power-off.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 522ed181d0f75..ef24ecaecd825 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -5214,26 +5214,47 @@ int dwc2_hsotg_suspend(struct dwc2_hsotg *hsotg)

[ ... ]

>  	if (hsotg->driver) {
>  		dwc2_hsotg_core_init_disconnected(hsotg, false);
>  		if (hsotg->enabled) {
>  			/* Enable ACG feature in device mode,if supported */
>  			dwc2_enable_acg(hsotg);
>  			dwc2_hsotg_core_connect(hsotg);
>  		}
> -		spin_unlock_irqrestore(&hsotg->lock, flags);
> +	} else if (lost && hsotg->dr_mode !=3D USB_DR_MODE_PERIPHERAL) {
> +		/*
> +		 * The gadget core init enables global interrupts when a
> +		 * driver is bound. Keep them enabled for driverless dual-role.
> +		 */
> +		dwc2_enable_global_interrupts(hsotg);
>  	}
> +	spin_unlock_irqrestore(&hsotg->lock, flags);

[Severity: Medium]
Should this branch call dwc2_hsotg_core_disconnect(hsotg) before enabling
global interrupts?

Previously dwc2_gadget_restore_critical_registers() restored DCTL with
DCTL_SFTDISCON set, whereas dwc2_core_init() does not touch DCTL and
dwc2_hsotg_core_init_disconnected() is skipped when no gadget driver is
bound.  On DWC2 2.xx cores such as BCM2835 (rev 2.80a), DCTL_SFTDISCON
resets to 0 after power loss, which is why dwc2_hsotg_init() sets it
explicitly after reset.  Leaving it cleared keeps the D+ pull-up asserted
with EP0 unconfigured, causing an attached host to fail enumeration.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index 27de0886d9284..e59edf55d5cdb 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -2338,6 +2338,58 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hso=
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
> +	clear_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
> +
> +	if (!IS_ERR_OR_NULL(hsotg->uphy))
> +		usb_phy_set_suspend(hsotg->uphy, false);

[Severity: Medium]
Can this unconditional usb_phy_set_suspend(hsotg->uphy, false) leak PHY
clock and regulator references?

_dwc2_hcd_suspend() skips usb_phy_set_suspend(hsotg->uphy, true) when no
device is connected (HPRT0_CONNSTS is clear) or bus_suspended is set.
Drivers such as phy-generic (nop_set_suspend()) do not track prior suspend
state and unconditionally call regulator_enable() and clk_prepare_enable()
on resume, so each suspend/resume cycle with register loss leaks a
reference and prevents the PHY clock and regulator from powering down.
The err path also does not roll back this call when dwc2_vbus_supply_init()
or dwc2_core_init() fails.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 832fea9eb6e55..c85069942a884 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -759,18 +734,6 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  	if (dwc2_in_power_down(dwc2))
>  		return 0;

[Severity: High]
Can dwc2_in_power_down() and the later GUSBCFG.TOUTCAL check race with an
IRQ-driven partial power-down or hibernation exit?

Device IRQs are already enabled before dwc2_resume() runs, and both
partial power-down exit and hibernation exit clear the clamp/reset bits
and busy-wait under hsotg->lock before restoring GUSBCFG:

CPU0                              CPU1
dwc2_resume()                     dwc2_handle_common_intr()
  __dwc2_lowlevel_hw_enable()       spin_lock(&hsotg->lock)
                                    dwc2_host_exit_partial_power_down()
                                      clear PCGCTL clamp/reset bits
  dwc2_in_power_down() -> false       udelay(100)
  read GUSBCFG -> TOUTCAL =3D=3D 0
  dwc2_hcd_restore()                dwc2_host_restore_critical_registers()
    <-- unlocked reinit races with register restore

Because dwc2_resume() checks dwc2_in_power_down() and GUSBCFG without
dwc2->lock, it can falsely detect register loss and run unlocked core or
HCD reinitialization concurrently with the IRQ handler's register restore,
corrupting controller registers and disconnecting resumed devices.
Serializing dwc2_in_power_down() and the GUSBCFG check under dwc2->lock
avoids observing that intermediate state.

[ ... ]

> @@ -803,8 +766,26 @@ static int __maybe_unused dwc2_resume(struct device =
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
> +		if (dwc2->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL)
> +			ret =3D dwc2_phy_init(dwc2, true);
> +		else if (dwc2_is_host_mode(dwc2))
> +			ret =3D dwc2_hcd_restore(dwc2);
> +		else
> +			ret =3D dwc2_core_init(dwc2, true);

[Severity: Medium]
Does deferring dwc2_clear_lost_state() until after these sleeping calls
expose stale low-power flags to concurrent callers?

Device IRQs and non-freezable workqueues are active during dpm_resume(),
so a concurrent role switch, VBUS session worker, or shared IRQ can
acquire dwc2->lock while initialization is in progress:

CPU0                              CPU1
dwc2_resume()
  lost =3D true
  dwc2_core_init() (sleeps)       usb_conn_detect_cable()
                                    dwc2_drd_role_sw_set()
                                      spin_lock_irqsave(&hsotg->lock)
                                      sees stale bus_suspended & DWC2_L2
                                      dwc2_gadget_exit_clock_gating()
                                        <-- writes PCGCTL, sets DWC2_L0

This allows concurrent PCGCTL or GPWRDN writes during core init, spurious
gadget resume callbacks, or reconnecting the gadget before core reinit.
Calling dwc2_clear_lost_state() under dwc2->lock right after detecting
lost closes this window.

> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
When dwc2_phy_init() or dwc2_core_init() fails in device mode, does this
early return leave stale low-power and gadget state uncleaned?

If the gadget was in DWC2_L2 before suspend, dwc2_hsotg_suspend() returned
early and left hibernated, in_ppd, bus_suspended, backup valid flags, and
endpoint state set.  Unlike dwc2_hcd_restore(), which cleans up on its err
path, returning here skips dwc2_hsotg_resume().  Because the PM core keeps
the driver bound after a resume error, later calls such as
dwc2_hsotg_pullup() or dwc2_driver_remove() will act on those stale flags
and try to restore stale register backups onto the reset controller.

>  	if (dwc2_is_device_mode(dwc2))
> -		ret =3D dwc2_hsotg_resume(dwc2);
> +		ret =3D dwc2_hsotg_resume(dwc2, lost);

[Severity: Medium]
Can a mode transition between dwc2_is_host_mode() and
dwc2_is_device_mode() leave global interrupts permanently disabled?

dwc2_core_init() can sleep and returns with GAHBCFG_GLBL_INTR_EN cleared
after register loss:

CPU0                              CPU1
dwc2_resume()
  dwc2_is_host_mode() -> false
  dwc2_core_init() (sleeps)       dwc2_drd_role_sw_set(USB_ROLE_HOST)
                                    dwc2_force_mode(hsotg, true)
                                      <-- GINTSTS_CURMODE_HOST flips to 1
  dwc2_is_device_mode() -> false
  return 0                          <-- GAHBCFG_GLBL_INTR_EN stays 0

Both dwc2_hcd_restore() and dwc2_hsotg_resume() are skipped, leaving
global interrupts masked so neither host interrupts nor CONIDSTSCHNG
role-switch interrupts can fire.  In the opposite host-to-device flip,
dwc2_hcd_restore() enables VBUS before dwc2_hsotg_resume() runs in device
mode without disabling it.

[Severity: Medium]
If the OTG role switches from host to device during suspend with register
loss, is hsotg->uphy left suspended?

When a device was attached before suspend, _dwc2_hcd_suspend() calls
usb_phy_set_suspend(hsotg->uphy, true) and sets lx_state to DWC2_L2.  On
resume in device mode with lost set, dwc2_resume() bypasses
dwc2_hcd_restore() and runs dwc2_core_init() and dwc2_hsotg_resume()
without calling usb_phy_set_suspend(hsotg->uphy, false).  A later
_dwc2_hcd_resume() returns early because the controller is in device mode
and lx_state is DWC2_L0, leaving legacy usb_phy clocks and regulators
disabled and breaking gadget operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D9
