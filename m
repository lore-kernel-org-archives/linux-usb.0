Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593803;
	b=jELbf/AWM9HrYCreKnDafBF/N8NHnF2k1yCDGyK5g3g3d5/3o4xDahhrl0VTTAZjA9Y4
	 hTj1jXhtDQ16gNqNFcR1rvFqfadvpLcGAv0HLu8YlIfsI4Kpp8n+HCLv/pnh550xlMpmz
	 cZEeW1p7a0W4SsmTppjjEWAIVXVan/foGvqccKr1gGnc+WMY8cj9C7nEm/L+bT7PEsx3L
	 fuzleYQMKS5LGRlACkSTr254EPBOFM+RXaXIrZ2gA890wsCKe6qZK3QI5KKbP1u7lEK4w
	 5m0lM31Qg/OnWzsiyWbOUtMZ8QYr+/NXSCtEmMWk2+5Ke8WBGuqGTKBG6Af9+PsH4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OjmXLYPQS598zKT0oONCz1+vQym42sEpPvPw96osFNU=;
	b=s3tOti0XdVu7/h4ImAsJZ9Bi4wPou0KsHoJFHiaZMxqPcBFf97a883Q3hr6O868/yknl
	 ZCav4HCsRz6z2wYI0LVXCYbH4Kd8zgR+6vfqhFUjK/1Mj6+kyxSN2u2mbP37btwdaUDzI
	 Lto9uTRVuJ9wTwfuPprnYTuz3lRkQOKozCueD/8s6nXm4jGqTZHvV3LIeE/KYFDeU1hxt
	 FVXLBc26/TNScqk1Ly9GXTGbZWYAkx2cqmrT2f75NWJrLkvRiXL8953wVTKEjYyvCZeVm
	 sLnc2g+aTsuklhpad04D0zUtqUrkmFg0ejDkZf4+3mMe+JuLoLPdYE+toxuvK9Am6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT1gWf48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A63606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT1gWf48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0BD1F000D9;
	Fri, 18 Dec 2026 11:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593803;
	bh=OjmXLYPQS598zKT0oONCz1+vQym42sEpPvPw96osFNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QT1gWf48c1ffAlgsj5HSxyip9NeDaXDpXmDZGyta5OM02eOfii551u+9H0U+O2rQG
	 GaVSuNgaWFye6VCQURkUWAjdCOserm/nQii1NSDigMbcdZ9sWs+GuJZmFBqu9Lt5Xv
	 JgkMVmuWD7BTLDy7E0v0hkNgHvg9XfHgpbftUPrjhLj8l181l/lVE4cki1shIOYUpV
	 /ab/dMOlwN7tlEQR4fg4UrDuU5TKa3IVXMotm1RqHJrrToJ1kiseR+aB2trXqXSo0q
	 GakLw+8O9fY4xzPJRmsxv6HyJ7OZmos+SQUZAoeF0pwYRdszf2gprrWenIrgNmea0/
	 RwXvhJ/2gs5Lg==
Message-ID: <sashiko-outbox-277456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/14] usb: dwc2: clean up old role on mode change
 during suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-11-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-11-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:36:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: gadget ep ops ignore state_lost and op_state in
  host mode
- [Medium] usb: dwc2: repeated unlatched GINTSTS mode reads in
  dwc2_resume()
- [Medium] usb: dwc2: missing role_sw_lock serialization in
  dwc2_suspend()
--

commit 68b59de2174d1d3b17e0308a454654c98df32b3a
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: clean up old role on mode change during suspend

Save the controller mode at suspend and, when PM domain power loss occurs
alongside an OTG role change, clean up the previous host or gadget state
before reinitializing the new role.  Mark non-control gadget endpoints as
having lost state so deferred endpoint disables can clean up software state
without touching device registers in host mode.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 9133df359a631..1d0f66850be4d 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c

[ ... ]

> @@ -5273,6 +5279,46 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bo=
ol lost)
>  	return 0;
>  }
> =20
> +static void dwc2_hsotg_invalidate_ep(struct dwc2_hsotg_ep *ep)
> +{
> +	if (!ep)
> +		return;
> +
> +	ep->state_lost =3D 1;
> +	ep->fifo_index =3D 0;
> +	ep->fifo_size =3D 0;
> +}
> +
> +/**
> + * dwc2_hsotg_role_lost - drop gadget state after a role change in suspe=
nd
> + * @hsotg: Programming view of the DWC_otg controller
> + *
> + * The core came back from register loss in host mode while the gadget w=
as
> + * active at suspend. Disconnect the gadget and clear stale software sta=
te
> + * without touching the endpoint registers, which are not usable in host=
 mode.
> + * Invalidate non-control endpoints before calling the gadget driver, wh=
ich
> + * may disable them later as well as from its disconnect callback.
> + */
> +void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg)
> +{
> +	unsigned long flags;
> +	int ep;
> +
> +	spin_lock_irqsave(&hsotg->lock, flags);
> +	hsotg->op_state =3D OTG_STATE_A_HOST;
> +	for (ep =3D 1; ep < hsotg->num_of_eps; ep++) {
> +		dwc2_hsotg_invalidate_ep(hsotg->eps_in[ep]);
> +		dwc2_hsotg_invalidate_ep(hsotg->eps_out[ep]);
> +	}
> +	dwc2_clear_fifo_map(hsotg);
> +	/* Not drained by the disconnect before SET_ADDRESS. */
> +	kill_all_requests(hsotg, hsotg->eps_out[0], -ESHUTDOWN);
> +	dwc2_hsotg_disconnect(hsotg);
> +	hsotg->gadget.speed =3D USB_SPEED_UNKNOWN;
> +	hsotg->lx_state =3D DWC2_L0;
> +	spin_unlock_irqrestore(&hsotg->lock, flags);
> +}

[Severity: Medium]
Can gadget endpoint ops other than dwc2_hsotg_ep_disable() still touch
device registers in host mode during the deferred-disable window?

dwc2_hsotg_role_lost() resets lx_state to DWC2_L0 and marks endpoints
state_lost with fifo_index zeroed, so a deferred-disable gadget driver such
as raw_gadget (which leaves endpoints enabled across disconnect until
userspace disables them) can still call usb_ep_queue() and usb_ep_dequeue().
dwc2_hsotg_ep_queue() only checks lx_state !=3D DWC2_L0, so it maps DMA,
queues the request, and writes device endpoint registers in host mode.  If
that request is later cancelled via dwc2_hsotg_ep_dequeue(),
dwc2_hsotg_ep_stop_xfr() busy-waits on device interrupts under hs->lock and
flushes TX FIFO 0 because fifo_index was zeroed, corrupting the active host
non-periodic TX FIFO.

For EP0, usb_ep_queue() also bypasses the !ep->enabled check and
dwc2_hsotg_udc_stop() does not drain eps_out[0], so a request queued after
dwc2_hsotg_role_lost() can stay linked across unbind and cause a
use-after-free when the gadget driver frees it.  Likewise,
dwc2_hsotg_ep_sethalt() and dwc2_hsotg_ep_enable() still access device
registers in host mode, and dwc2_hsotg_ep_enable() clears state_lost and
allocates from fifo_map.

[ ... ]

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 69a0ab9ce6723..974767a709c24 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -684,6 +684,7 @@ static int __maybe_unused dwc2_suspend(struct device =
*dev)
>  		is_device_mode =3D !(dwc2->gr_backup.gintsts & GINTSTS_CURMODE_HOST);
>  	else
>  		is_device_mode =3D dwc2_is_device_mode(dwc2);
> +	dwc2->suspended_in_device_mode =3D is_device_mode;
>  	if (is_device_mode)
>  		dwc2_hsotg_suspend(dwc2);

[Severity: Medium]
Should dwc2_suspend() hold dwc2->role_sw_lock while snapshotting the mode
and tearing down the hardware?

dwc2_drd_role_sw_set() and dwc2_resume() both synchronize with
role_sw_lock, but dwc2_suspend() does not.  A role-switch callback from a
non-freezable workqueue or threaded IRQ can flip the role right after
suspended_in_device_mode is saved:

CPU0                                  CPU1
dwc2_suspend()
  is_device_mode =3D dwc2_is_device_mode()
  suspended_in_device_mode =3D ...
                                      dwc2_drd_role_sw_set()
                                        guard(mutex)(&hsotg->role_sw_lock)
                                        dwc2_force_mode() (host mode)
  dwc2_hsotg_suspend()  <-- writes device regs in host mode
  dwc2_drd_suspend()    <-- clears/masks GINTSTS_CONIDSTSCHNG
  __dwc2_lowlevel_hw_disable()  <-- gates clocks while CPU1 polls

On clock-gated SoCs, disabling clocks and the PHY while dwc2_force_mode()
is still polling GUSBCFG/GINTSTS risks a bus error or hang, and clearing
GINTSTS_CONIDSTSCHNG in dwc2_drd_suspend() drops the role switch on a
retained-register resume.  Taking guard(mutex)(&dwc2->role_sw_lock) in
dwc2_suspend() would serialize the snapshot, teardown, and hardware disable
against dwc2_drd_role_sw_set().

[ ... ]

> @@ -806,6 +807,8 @@ static int __maybe_unused dwc2_resume(struct device *=
dev)
>  	 * controller must be reinitialized.
>  	 */
>  	lost =3D !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
> +	role_changed =3D lost && dwc2->dr_mode =3D=3D USB_DR_MODE_OTG &&
> +		       dwc2->suspended_in_device_mode !=3D dwc2_is_device_mode(dwc2);
>  	if (lost) {
>  		/* Drop stale low-power state before any sleeping recovery step. */
>  		scoped_guard(spinlock_irqsave, &dwc2->lock)
> @@ -814,6 +817,14 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  		/* The PHY may have been suspended in host or device mode. */
>  		dwc2_uphy_set_suspend(dwc2, false);
> =20
> +		if (role_changed) {
> +			/* Clean up the old role before initializing the new one. */
> +			if (dwc2->suspended_in_device_mode)
> +				dwc2_hsotg_role_lost(dwc2);
> +			else
> +				dwc2_hcd_role_lost(dwc2);
> +		}
> +
>  		if (dwc2->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL)
>  			ret =3D dwc2_phy_init(dwc2, true);
>  		else if (dwc2_is_host_mode(dwc2))

[Severity: Medium]
Can a hardware mode change between the three live GINTSTS.CURMODE reads in
dwc2_resume() leave role cleanup, core init, and gadget resume out of sync?

In OTG mode without role_sw, a physical ID pin transition or legacy PHY
settling during dwc2_uphy_set_suspend() or the sleeping recovery steps can
flip GINTSTS.CURMODE between the check for role_changed, the
dwc2_is_host_mode() check, and the final dwc2_is_device_mode() check after
enable_irq().  Both dwc2_core_init() and dwc2_hsotg_core_init_disconnected()
write 0xffffffff to GINTSTS, discarding any GINTSTS_CONIDSTSCHNG event from
that window.

For example, if the mode flips from device to host between the
dwc2_is_host_mode() check and the dwc2_is_device_mode() check after
enable_irq(), dwc2_core_init() runs without setting GAHBCFG_GLBL_INTR_EN
and dwc2_hsotg_resume() is skipped, leaving global interrupts permanently
disabled.  A flip between the first and second reads can likewise skip
dwc2_hcd_role_lost() or dwc2_hsotg_role_lost(), leaving VBUS enabled in
device mode or stale gadget state in host mode.  Sampling the mode once
after dwc2_uphy_set_suspend() and reusing it across all three branches
would keep them consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D11
