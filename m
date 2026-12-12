Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045953;
	b=ocbNJWqtl2hXFSrdpUL1f/BGYfGugS4QanOrrChKEV/sdgZzWVi8z9SPOL5H8C7DFW5L
	 K9Zg5PI1qO9gFQriONlf1orK2acbLRdabElSUL3VvLARL8qhmZyOIHwLBfwe5+usXCQgm
	 VpeNb7+nZmR87zgSuz6uO46+eb3dBF9Q/N+/997jAv5x44bo6Gdjji8atWzaAasqrNTiU
	 JWs4q47l8ev2qt0yQFGMcuBbiqHjtxfd8CpRIjA1BS4tyRVum16IrgxkVS3Mn8IGyjMgh
	 fPa58CUp9JWKt+6XO1sWO6Me945VQUOfb5+8Bq7vkqEqB9cejHSyfZHQjaScIzjl0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y9/QIS2QHlLynFwQXPuQ4GGo3c19hcOP+i1XQ6WlC6Q=;
	b=fm7eYbgnV8+yRe1NAXtfpeMXD7cd/TWEaESqvxPPf5H7b9qxet+zHMHYsBa7mYugaRLh
	 upjU12tQjPTkxd6b1wqVPOYZmqQq3HuzW0hBrwsTlriP+Qrk2nD5FDVl0oSgrNZ8D1n4f
	 264qBORTY8I1/1a0YqgsDYyNJFE6AIGdUsWRMEox+1eJEkMDzotlYkTllAHLUT8qGyAYd
	 inhEyp/uYJB6WNy0n5JoXJTPU78lD8JAeKX9PEbawTGG2xhJMHIzbcLFqjHMeCik58rc4
	 W2hwhlM0V/RptZneDePtj/zpYat/IDsMUtOb/caVnk32HPpKl2ly18wKjQk5DV1VcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dow1qY5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4F8606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dow1qY5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7FED1F00936;
	Sat, 12 Dec 2026 03:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045953;
	bh=Y9/QIS2QHlLynFwQXPuQ4GGo3c19hcOP+i1XQ6WlC6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dow1qY5nDUdseaauVb4ZapTV99xBRKpWACuv+pobrCSMQvw0unaLf/ocmXOsGzaWN
	 3ilC82G4kqJP31yJJ7EAfwG/uDQFHJZRODWxZLXPD34ODrvsc/jIV1ejF7xkyNLq5e
	 ji1uckDamj9Oj5g9jdBbUyU+E5d6+XkxsLtw6fvIV1LbKfPMo8fskYY2msjg3k2PZK
	 m6UKUHLpKtnK2cOl7EWR82m2gtyEmJtWlllBwqeL6ytfnZrrr4YfWmav8Jy4v4LZm0
	 i0EhggL6D7klSGKskB0rdfvJDQDReEA+8lzyBdpW9mXWB/7UAN+c3/zAMyopIHOdE2
	 sFhm1cdCP1cCw==
Message-ID: <sashiko-outbox-264934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: dwc3: Don't overwrite the user's system wakeup
 setting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <a49b172103c6a830e00ffc8fbfae0ff66cf4c1b5.1797044467.git.Thinh.Nguyen@synopsys.com>
References: <cover.1797044467.git.Thinh.Nguyen@synopsys.com>
 <a49b172103c6a830e00ffc8fbfae0ff66cf4c1b5.1797044467.git.Thinh.Nguyen@synopsys.com>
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
Date: Sat, 12 Dec 2026 03:25:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: dwc3: returning 0 in dwc3_pm_prepare() causes dwc3-pci
  suspend race
- [Medium] usb: dwc3: pm_prepare/complete() destroy wakeup_source and
  ignore errors
- [Medium] usb: dwc3: dwc3_pm_prepare() omits OTG mode device and host
  wakeup handling
- [Medium] usb: dwc3: dwc3_pm_prepare() races with __dwc3_set_mode()
  during hibernation
- [Medium] usb: dwc3: unlocked bitfield RMW on wakeup_masked races with
  dwc->lock
- [Low] usb: dwc3: missing Fixes trailer for commit f9aa41130ac6
--

commit 0a88bea609891d6da67bad9376b491c736d93ede
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

> usb: dwc3: Don't overwrite the user's system wakeup setting
>
> To avoid unwanted wakeup when no gadget driver is bound, commit
> f9aa41130ac6 ("usb: dwc3: Properly set system wakeup") toggles the
> sysdev's power/wakeup on gadget bind/unbind and role switch. This
> overwrites the user's setting.
>
> Instead, only mask the wakeup during system suspend. Disable it in
> pm_prepare() when in device mode with no gadget driver bound, and
> restore it in pm_complete(). If the sysdev is the parent (e.g. PCI on
> Steam Deck), return 0 so the parent doesn't stay runtime suspended and
> sees the masked wakeup at suspend.
>
> With this, sys_wakeup is no longer needed and is removed.
>
> Reported-by: Peter Chen <peter.chen@oss.qualcomm.com>
> Closes: https://lore.kernel.org/linux-usb/axfCYColv0KJx9YJ@hu-petche-lv.q=
ualcomm.com/
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

[Severity: Low]
This fixes a regression introduced by commit f9aa41130ac6 ("usb: dwc3:
Properly set system wakeup").  Should it include:

  Fixes: f9aa41130ac6 ("usb: dwc3: Properly set system wakeup")

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index d52dd1b65ede7..a4903c0f48e22 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c

[ ... ]

> @@ -2923,6 +2921,11 @@ void dwc3_pm_complete(struct dwc3 *dwc)
>  		reg |=3D DWC3_GUCTL3_SPLITDISABLE;
>  		dwc3_writel(dwc, DWC3_GUCTL3, reg);
>  	}
> +
> +	if (dwc->wakeup_masked) {
> +		device_wakeup_enable(dwc->sysdev);
> +		dwc->wakeup_masked =3D false;
> +	}
>  }
>  EXPORT_SYMBOL_GPL(dwc3_pm_complete);
> =20
> @@ -2930,6 +2933,23 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
>  {
>  	struct device *dev =3D dwc->dev;
> =20
> +	/*
> +	 * Prevent unwanted system wakeup from connection detection when no
> +	 * gadget driver is bound.
> +	 */
> +	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_DEVICE &&
> +	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
> +		device_wakeup_disable(dwc->sysdev);
> +		dwc->wakeup_masked =3D true;

[Severity: Medium]
Can device_wakeup_disable() and device_wakeup_enable() be called during
system suspend and resume like this?

device_wakeup_disable() destroys dwc->sysdev's wakeup_source instead of
masking it.  This wipes wakeup stats, recreates /sys/class/wakeup/wakeupN
with uevents, relaxes active wakeup events, and blocks on
synchronize_srcu(&wakeup_srcu) in the serial dpm_prepare() loop.

On resume, dpm_complete() runs while pm_sleep_transition_in_progress() is
still true, so device_wakeup_enable() triggers the PM core's "Suspicious
device_wakeup_enable() during system transition!" check.

dwc3_pm_complete() also ignores the return value of
device_wakeup_enable() and clears dwc->wakeup_masked anyway.  If
wakeup_source_register() fails with -ENOMEM (such as on hibernation thaw
while pm_restrict_gfp_mask() is active), wakeup stays disabled.

> +
> +		/*
> +		 * Don't let the parent sysdev (e.g. PCI) stay runtime
> +		 * suspended so it sees the masked wakeup at suspend.
> +		 */
> +		if (dwc->sysdev !=3D dev)
> +			return 0;
> +	}

[Severity: High]
Can returning 0 here race dwc3_core_init_for_resume() against
dwc3_pci_suspend() putting the PCI parent into D3?

When dwc3 and its dwc3-pci parent are runtime-suspended in device mode
with no gadget driver bound, returning 0 clears direct_complete on
dwc->dev.  Because direct_complete is skipped, runtime PM stays enabled
on dwc->dev until device_suspend_late(), and pci_pm_suspend() resumes the
PCI parent (dwc3-pci does not set DPM_FLAG_SMART_SUSPEND):

dpm_suspend()                       pm_wq
device_suspend(dwc->dev)
  dwc3_plat_suspend() (skips shutdown; RPM stays enabled)
device_suspend(&pci->dev)
  pci_pm_suspend()
    pm_runtime_resume(&pci->dev)
      dwc3_pci_runtime_resume()
        queue_work(pm_wq, ...)
  dwc3_pci_suspend() (D3)           dwc3_pci_resume_work()
                                      pm_runtime_get_sync(&dwc3->dev)
                                        dwc3_core_init_for_resume()
                                          <-- races with D3 power-down

Because pm_wq is not WQ_FREEZABLE and dwc3_pci_suspend() does not flush
wakeup_work, dwc3_core_init_for_resume() can access MMIO while the PCI
device enters D3.

Because device_prepare() holds a runtime PM reference until
device_complete(), dwc3 stays RPM_ACTIVE across sleep without a
dwc3_core_exit().  dwc3_pm_resume() then runs dwc3_core_init_for_resume()
a second time, double-enabling clocks, resets, and PHYs.

> +
>  	/* Let xhci follow the controller's wakeup setting */
>  	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
>  		device_set_wakeup_enable(&dwc->xhci->dev,

[Severity: Medium]
Does dwc3_pm_prepare() miss controllers running with current_dr_role set
to DWC3_GCTL_PRTCAP_OTG?

On hardware OTG controllers without usb-role-switch or extcon,
dwc3_drd_init() leaves current_dr_role as DWC3_GCTL_PRTCAP_OTG and
dwc3_otg_update() switches between gadget and xHCI using
dwc->current_otg_role.

Because dwc3_pm_prepare() only checks PRTCAP_DEVICE and PRTCAP_HOST,
DWC3_OTG_ROLE_DEVICE with no gadget driver bound will no longer mask
sysdev wakeup during suspend, reintroducing unwanted wakeups now that
dwc3_gadget_init() and dwc3_gadget_stop() no longer disable it.

Likewise, DWC3_OTG_ROLE_HOST skips syncing device_may_wakeup(dwc->sysdev)
to &dwc->xhci->dev, breaking host wakeup after commit "usb: dwc3: Sync
xhci wakeup setting in pm_prepare()".

[Severity: Medium]
Can dwc3_pm_prepare() race with __dwc3_set_mode() during hibernation
because it reads current_dr_role, gadget_driver, and xhci without holding
dwc->mutex?

hibernation_snapshot() calls dpm_prepare(PMSG_FREEZE) before
freeze_kernel_threads(), so system_freezable_wq is still running and
__dwc3_set_mode() (which locks dwc->mutex, not device_lock(dwc->dev)) can
switch roles concurrently:

hibernation_snapshot()              system_freezable_wq
                                    __dwc3_set_mode() (DEVICE -> HOST)
                                      mutex_lock(&dwc->mutex)
                                      dwc3_gadget_exit()
                                        dwc->gadget_driver =3D NULL
                                      msleep(100)
dpm_prepare(PMSG_FREEZE)
  dwc3_pm_prepare()
    sees PRTCAP_DEVICE &&
         !dwc->gadget_driver
    device_wakeup_disable(sysdev)   <-- masks wakeup for incoming host
    dwc->wakeup_masked =3D true
                                      dwc3_set_prtcap(..., PRTCAP_HOST)
                                      dwc3_host_init()
                                      mutex_unlock(&dwc->mutex)

This leaves sysdev wakeup masked after switching to host mode, causing
dwc3_suspend_common() to tear down the host core instead of keeping
wakeup enabled.

In the opposite direction, dwc3_host_exit() calls
platform_device_unregister(dwc->xhci) before clearing dwc->xhci, exposing
the adjacent device_set_wakeup_enable(&dwc->xhci->dev, ...) to a
use-after-free.

Taking dwc->mutex in dwc3_pm_prepare() would serialize these checks
against __dwc3_set_mode().

> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 75715b7e85cce..e332a8857c20d 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h

[ ... ]

> @@ -1452,7 +1452,7 @@ struct dwc3 {
>  	);
>  	unsigned		enable_usb2_transceiver_delay:1;
>  	unsigned		async_callbacks:1;
> -	unsigned		sys_wakeup:1;
> +	unsigned		wakeup_masked:1;
>  	unsigned		wakeup_configured:1;
>  	unsigned		suspended:1;
>  	unsigned		susphy_state:1;

[Severity: Medium]
Can unlocked writes to wakeup_masked race with dwc->lock-protected
bitfields in the same 32-bit word?

wakeup_masked replaces probe-only sys_wakeup in the same unsigned
bitfield word as async_callbacks, wakeup_configured, and suspended, all
of which are modified under dwc->lock.  Both dwc3_pm_prepare() and
dwc3_pm_complete() write wakeup_masked without dwc->lock.

During hibernation, __dwc3_set_mode() can run dwc3_gadget_stop()
concurrently with dpm_prepare(PMSG_FREEZE).  dwc3_gadget_stop() clears
dwc->gadget_driver before free_irq() drains an in-flight
dwc3_thread_interrupt() (dwc->gadget->irq is unset):

hibernation_snapshot()              dwc3_thread_interrupt()
                                      spin_lock_irqsave(&dwc->lock)
dpm_prepare(PMSG_FREEZE)
  dwc3_pm_prepare()
    (dwc->gadget_driver =3D=3D NULL
     while free_irq() waits)
    dwc->wakeup_masked =3D true       dwc->suspended =3D false
      <-- unlocked RMW on same 32-bit bitfield word
                                      spin_unlock_irqrestore(&dwc->lock)

A lost update here either drops wakeup_masked =3D true (leaving system
wakeup permanently disabled after resume) or corrupts sibling gadget
state bits.  Making wakeup_masked a separate bool outside this bitfield
word would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797044467.gi=
t.Thinh.Nguyen@synopsys.com?part=3D2
