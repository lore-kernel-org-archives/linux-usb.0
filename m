Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642840;
	b=dYr2Y4aaqL7uSzru35/OBgUFGk9vcToGnaCGrM19d3TXypqGyt3Ur3nHsICjyWUcrujU
	 ZxItvPj5N1UrFkBAYNpMPE7Hx8MtqdTfBepKCxHDY6zvCu41aCRypoqywS0IeMw3uP2gu
	 Xm0o4tC6iqPL9yEYssG41cRdmRYRJHer9qqx8F703UxpfdhKUMiw6ppkXWWOjssdET1mc
	 xD8REdKLBXBh1i5nDY5DvxYHNaRWbvuccNQhjjs74Xk4iH3Jca2N+KvgZ+GkeN5rBdVD3
	 XEPDJgQogowRaw9e3u3StB1F87m8UxP/DHufUiwACBDnmOI9gHENBimKik0KYO+MHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SbJRv++IozpsFBkHawGfbUOqJiMXhcyV9/5FhgV5T3Q=;
	b=C5dfU3AhH4g68UknCqzi2qEuZja6YnQS50O1EyTk3LeR8REaHRzmCq+6R17lIsl6hlLU
	 OvX6srpnjcna32VBFmHauuoU6XE2oCaJCdbXwmAbj5PQzp7OSjEcBgnBJdvPFiYkXVnHR
	 vI038g1YzF2mQlNURdV8i4JvtCfAXtzs0C3iB+4W79NNbxPvB9FWR+BJQ3u13G/IPaKig
	 LjqZyRK1OvVlAze3kY94vfkr9bQq6XxJPj9bseC2kA173HviGYv5A0O2b8LBnhp91FZkO
	 IW81Y6IXeDUsm8Lgd9YTiP5apHZjj5n92mQeP5ETffEbzGbJzl4SDE0G1f3pYBRvKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8G+zG2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA77606A322
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8G+zG2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68281F00A10;
	Mon,  7 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642840;
	bh=SbJRv++IozpsFBkHawGfbUOqJiMXhcyV9/5FhgV5T3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l8G+zG2I4vG07PMmSVw5+APPqjvGa0tUe+9q8d1tcxJNl+gB+7Ejr+Z8rCFQOVtIC
	 t4q/nRRGe03NAq5ohsuDeIceAuuBCnV6R1/d3+wyKgGK1qGFfhY4mr+ytj8fWEWv9h
	 CoxlULYOTF4Ryl/zptXE2gjPukGso+ZxRTt62kmnG3ZFClCsOtaXAFrHyfeJy3Bw7S
	 AkvGsA0PSSFkUD9/bkyKwg2LQWNadJbSe5ID1lczsbHFLrbLyTgSMr4eO2kRhoraKY
	 qh6/I6N2SsMQ4G6jO60mE3Q9zxz84tsI+HEz5mch68OQiJobB9QHJSJXKojvxVd1Iy
	 pX5l0tWisx8Sg==
Message-ID: <sashiko-outbox-253901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/12] usb: dwc2: fix recovery after PM domain off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-8-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-8-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:27:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] usb: dwc2: sleep in atomic context during peripheral resume
  after PM off
- [High] usb: dwc2: dwc2_resume() misdetects hibernation/PPD as register
  loss
- [Medium] usb: dwc2: dwc2_hcd_restore() error paths skip lost-state
  cleanup
- [Medium] usb: dwc2: DCTL_SFTDISCON left clear on unbound gadget resume
  after PM off
- [Medium] usb: dwc2: dwc2_hcd_restore() leaks USB PHY clock and
  regulator refs
- [Medium] usb: dwc2: deferred dwc2_clear_lost_state() exposes stale
  low-power state
- [Medium] usb: dwc2: dwc2_resume() leaves uphy suspended on
  host-to-device switch
- [Medium] usb: dwc2: dwc2_resume() calls dwc2_hcd_restore() without
  hcd_enabled check
- [Medium] usb: dwc2: unlocked GAHBCFG RMW in dwc2_resume() after
  enabling IRQs
- [Low] usb: dwc2: orphaned write-only gr_backup.gintsts field and MMIO
  read
--

commit 5bd48fb9308d195ecb563da225d253ed99ebb081
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix recovery after PM domain off

This commit drops the platform suspend/resume register backup and restore
paths and instead reinitializes the DWC2 core, HCD, and gadget state on
resume when GUSBCFG.TOUTCAL reads zero.  It also clears stale low-power
and backup-valid software state and enables global interrupts after
recovery.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 522ed181d0f75..1938abb4164e8 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -5214,26 +5214,40 @@ int dwc2_hsotg_suspend(struct dwc2_hsotg *hsotg)

[ ... ]

> -		spin_lock_irqsave(&hsotg->lock, flags);
> +	spin_lock_irqsave(&hsotg->lock, flags);
> +	if (lost) {
> +		/* Host likely saw a disconnect: drop stale gadget state */
> +		dwc2_hsotg_disconnect(hsotg);
> +		for (ep =3D 1; ep < hsotg->num_of_eps; ep++) {
> +			if (hsotg->eps_in[ep])
> +				dwc2_hsotg_ep_disable(&hsotg->eps_in[ep]->ep);
> +			if (hsotg->eps_out[ep])
> +				dwc2_hsotg_ep_disable(&hsotg->eps_out[ep]->ep);
> +		}
> +		hsotg->gadget.speed =3D USB_SPEED_UNKNOWN;
> +		dwc2_clear_lost_state(hsotg);
> +	}

[Severity: Medium]
Can deferring dwc2_clear_lost_state() until after disconnect and endpoint
teardown expose stale low-power state to concurrent role-switch or VBUS
handlers?

Both dwc2_hsotg_disconnect() and dwc2_hsotg_ep_disable() temporarily drop
hsotg->lock while completing requests or calling the gadget disconnect
callback.  In host and dual-role modes, dwc2_resume() and
dwc2_hcd_restore() also leave the stale flags set across unlocked sleeping
calls and on early error returns.

CPU0 (dpm_resume)                 CPU1 (system_power_efficient_wq)
dwc2_hsotg_resume(hsotg, true)
  spin_lock_irqsave(&hsotg->lock)
  dwc2_hsotg_disconnect(hsotg)
    spin_unlock(&hsotg->lock)
                                  dwc2_drd_role_sw_set()
                                    spin_lock_irqsave(&hsotg->lock)
                                    sees lx_state =3D=3D DWC2_L2,
                                      bus_suspended =3D=3D true
                                    dwc2_gadget_exit_clock_gating()
                                      call_gadget(hsotg, resume)
                                      lx_state =3D DWC2_L0  <-- stale state
                                    dwc2_hsotg_core_connect()

Because gadget.speed is not reset to USB_SPEED_UNKNOWN yet, the concurrent
handler delivers a spurious gadget resume, defeats the lx_state !=3D DWC2_L0
guard in dwc2_hsotg_ep_queue() during remaining completions, and can
connect the gadget before core reinitialization.  Clearing the stale flags
under hsotg->lock as soon as register loss is detected (and holding
lx_state at DWC2_L3 until reinit finishes) avoids this window.

> +	if (hsotg->driver) {
>  		dwc2_hsotg_core_init_disconnected(hsotg, false);
>  		if (hsotg->enabled) {
>  			/* Enable ACG feature in device mode,if supported */
>  			dwc2_enable_acg(hsotg);
>  			dwc2_hsotg_core_connect(hsotg);
>  		}
> -		spin_unlock_irqrestore(&hsotg->lock, flags);
>  	}
> +	spin_unlock_irqrestore(&hsotg->lock, flags);

[Severity: Medium]
When lost is true in device mode with no gadget driver bound, is
DCTL_SFTDISCON left clear?

Previously, dwc2_restore_critical_registers() restored DCTL across PM
domain power-off.  Now, when hsotg->driver is NULL,
dwc2_hsotg_core_init_disconnected() is skipped, dwc2_core_init() does not
set DCTL_SFTDISCON, and dwc2_resume() enables global interrupts with
DCTL_SFTDISCON at its power-on default of 0.  If a host is connected, the
D+ pull-up remains asserted and the host tries to enumerate an unconfigured
gadget.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index fdd2221df19c7..bb061aa52bb98 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -2338,6 +2338,45 @@ static void dwc2_hcd_reinit(struct dwc2_hsotg *hso=
tg)

[ ... ]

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
Does this unconditional usb_phy_set_suspend(hsotg->uphy, false) leak PHY
clock and regulator enable counts?

_dwc2_hcd_suspend() skips usb_phy_set_suspend(hsotg->uphy, true) when no
device is attached to the root port or when hsotg->bus_suspended is
already set.  With legacy usb_phy drivers such as phy-generic
(nop_set_suspend()), every unmatched resume call increments the clock and
regulator enable counts, preventing PHY power-down and causing teardown
warnings.  On dwc2_vbus_supply_init() or dwc2_core_init() failure, the
call is also not rolled back before _dwc2_hcd_resume() calls it a second
time.

> +	ret =3D dwc2_vbus_supply_init(hsotg);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D dwc2_core_init(hsotg, true);
> +	if (ret) {
> +		dwc2_vbus_supply_exit(hsotg);
> +		return ret;
> +	}

[Severity: Medium]
On these error returns, do the skipped dwc2_clear_lost_state(),
dwc2_hcd_disconnect(), and missing usb_hc_died() leave _dwc2_hcd_resume()
to act on stale low-power state?

The PM core still resumes the child root hub even if dwc2_resume() returns
an error, and hcd_bus_resume() only skips resuming when HCD_DEAD(hcd) is
set.  _dwc2_hcd_resume() does not check HCD_HW_ACCESSIBLE, so seeing stale
lx_state =3D=3D DWC2_L2 it runs the partial-power-down or hibernation exit
path, restoring stale host DMA registers and setting
HCD_FLAG_HW_ACCESSIBLE back to 1 on uninitialized hardware.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 1476dcdf259d5..96c4dbc0f491e 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -710,27 +702,10 @@ static int __maybe_unused dwc2_suspend(struct devic=
e *dev)

[ ... ]

> -static int dwc2_restore_critical_registers(struct dwc2_hsotg *hsotg)
> -{
> -	struct dwc2_gregs_backup *gr;
> -
> -	gr =3D &hsotg->gr_backup;
> -
> -	if (!gr->valid) {
> -		dev_err(hsotg->dev, "No valid register backup, failed to restore\n");
> -		return -EINVAL;
> -	}
> -
> -	if (gr->gintsts & GINTSTS_CURMODE_HOST)
> -		return dwc2_host_restore_critical_registers(hsotg);
> -
> -	return dwc2_gadget_restore_critical_registers(hsotg, DWC2_RESTORE_DCTL |
> -						      DWC2_RESTORE_DCFG);
> -}

[Severity: Low]
Removing dwc2_restore_critical_registers() drops the only reader of
gr_backup.gintsts, which was added by ba6e518d136b ("usb: dwc2: Implement
recovery after PM domain off").  Should the field in struct
dwc2_gregs_backup and the unused GINTSTS MMIO read in
dwc2_backup_global_registers() be removed as well?

> @@ -787,8 +750,28 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)

[ ... ]

> +	lost =3D !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);

[Severity: High]
Can this check misdetect internal hibernation or partial power down as PM
domain register loss?

When the SoC USB power domain stays on during suspend (such as s2idle or
wakeup-enabled ports), _dwc2_hcd_suspend() or USB bus suspend puts the
core into internal hibernation (GPWRDN_PWRDNCLMP / GPWRDN_PWRDNSWTCH) or
partial power down (PCGCTL_PWRCLMP / PCGCTL_RSTPDWNMODULE).  GUSBCFG and
GINTSTS live in the powered-off or clamped core domain, so reading GUSBCFG
returns 0 for GUSBCFG_TOUTCAL_MASK and sets lost =3D true, while live
GINTSTS reads 0 and misidentifies a hibernated host as device mode.

dwc2_resume() then runs recovery against the still-clamped core without
releasing the GPWRDN or PCGCTL clamps, and dwc2_clear_lost_state() wipes
hibernated, in_ppd, and lx_state.  When _dwc2_hcd_resume() runs next, it
sees lx_state !=3D DWC2_L2 and returns early without exiting hibernation or
partial power down, leaving the controller wedged.

> +	if (lost) {
> +		if (dwc2_is_host_mode(dwc2))
> +			ret =3D dwc2_hcd_restore(dwc2);

[Severity: Medium]
Can dwc2_hcd_restore() dereference a NULL hcd pointer here when
CONFIG_USB_DWC2_DUAL_ROLE is enabled with dr_mode =3D peripheral?

In peripheral mode, dwc2_driver_probe() skips dwc2_hcd_init(), leaving
dwc2->hcd_enabled =3D=3D 0 and dwc2->priv =3D=3D NULL.  If the ID pin reads=
 host
after register loss and dwc2_wait_for_mode() times out (or
dwc2_drd_resume() maps USB_ROLE_NONE to host and hits the WARN_ON in
dwc2_force_mode()), GINTSTS_CURMODE_HOST remains set and
dwc2_hcd_restore() immediately dereferences hcd->flags in clear_bit().
Guarding this call with dwc2->hcd_enabled avoids the NULL pointer
dereference.

> +		else if (dwc2->dr_mode !=3D USB_DR_MODE_PERIPHERAL)
> +			ret =3D dwc2_core_init(dwc2, true);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Does skipping dwc2_core_init() when dr_mode =3D=3D USB_DR_MODE_PERIPHERAL
trigger a sleep in atomic context during dwc2_hsotg_resume()?

Without dwc2_core_init() (or the removed register restore), GUSBCFG PHY
bits stay at their reset defaults.  When configured PHY parameters differ
from those defaults, dwc2_hsotg_resume() holds hsotg->lock with IRQs
disabled across:

  dwc2_hsotg_core_init_disconnected()
    -> dwc2_phy_init(hsotg, true)
      -> dwc2_hs_phy_init() / dwc2_fs_phy_init()
        -> dwc2_core_reset(hsotg, false)
          -> dwc2_wait_for_mode(hsotg, true)
            -> usleep_range(1000, 2000)

On an OTG-capable core with IDDIG filtering enabled and GOTGCTL_CONID_B
low, dwc2_core_reset() sets wait_for_host_mode without checking
GUSBCFG_FORCEDEVMODE, so dwc2_wait_for_mode() sleeps for up to 110 ms
while holding hsotg->lock with interrupts disabled.

>  	if (dwc2_is_device_mode(dwc2))
> -		ret =3D dwc2_hsotg_resume(dwc2);
> +		ret =3D dwc2_hsotg_resume(dwc2, lost);

[Severity: Medium]
On a host-to-device role switch during suspend with register loss, is
hsotg->uphy left suspended?

If a device was attached in host mode at suspend, _dwc2_hcd_suspend()
called usb_phy_set_suspend(hsotg->uphy, true).  When the OTG ID pin
switches to device mode during suspend (and phy_off_for_suspend is false),
dwc2_resume() skips dwc2_hcd_restore() and reinitializes the gadget
without calling usb_phy_set_suspend(hsotg->uphy, false), and
_dwc2_hcd_resume() later bails out because the core is now in device mode.
This leaves the PHY clocks and regulators disabled, breaking gadget
operation.  (Note that commit "usb: dwc2: clean up old role on mode change
during suspend" adds dwc2_hcd_role_lost() but still omits resuming uphy.)

> +	/* Enable interrupts only after recovery has cleared stale state. */
> +	if (lost)
> +		dwc2_enable_global_interrupts(dwc2);

[Severity: Medium]
Can this unlocked dwc2_enable_global_interrupts() race with concurrent
GAHBCFG updates or clock gating after dwc2_hsotg_resume() has already
enabled interrupts?

When hsotg->driver is bound, dwc2_hsotg_core_init_disconnected() already
sets GAHBCFG_GLBL_INTR_EN and unmasks GINTSTS_CONIDSTSCHNG, and
dwc2_hsotg_resume() drops hsotg->lock before returning here.

CPU0 (dwc2_resume)                CPU1 (wq_otg)
dwc2_hsotg_resume(dwc2, true)
  GAHBCFG |=3D GAHBCFG_GLBL_INTR_EN
  spin_unlock_irqrestore(&lock)
                                  [GINTSTS_CONIDSTSCHNG irq]
                                  dwc2_conn_id_status_change()
                                    dwc2_core_init(hsotg, false)
                                      dwc2_core_reset() /* GAHBCFG =3D 0 */
dwc2_enable_global_interrupts()
  ahbcfg =3D readl(GAHBCFG) /* 0 */
                                      dwc2_gahbcfg_init() /* sets DMA_EN */
  writel(ahbcfg | GLBL_INTR_EN)  <-- clobbers GAHBCFG_DMA_EN

If dwc2_resume() is preempted instead and the host enumerates and suspends
the bus, this write can also hit GAHBCFG after clock gating.  Enabling
global interrupts under hsotg->lock inside dwc2_hcd_restore() and inside
the !hsotg->driver branch of dwc2_hsotg_resume() avoids this unlocked
read-modify-write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D8
