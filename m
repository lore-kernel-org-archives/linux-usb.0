Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832221;
	b=q/mwvenYIW7VDV8kPO9Op+SdRyk+smGRrG6A9v+Ibk/sBXrsRXCMyn/6D8hD7SBtxfEA
	 tK/3eR2saody2AyB7ALfc03s+yQdbj5aqe6k40n1nbxiCyE5LlQPg/KVYZMKucOfYTKI+
	 oa+MivWE6qbYq3Vbqd/bB1MNA9yafge5w0/O9uJUlEGrSoh21mmEl5lgCN5/L853S+iXT
	 cIYxTCA4v2lq+krVRgLEcNKD5V0cFCmDdzcTIsJDC+Fm8A6xAR/NpluYhEnN6r44g/8Xl
	 il9aoxlSX0P5VXgE2WOrZxot+LnEtnT55ge4Y+NIulOF8z2Se2l9Gzdqtp9a101zBxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=34dNbfQy4dZbQ3PP6AYxk6fZRuJyPGuuf04iVMCPzVc=;
	b=tNhhQ05Yf0946lr5rKkF4HgCPC5J2VZ5Y39WSG/k6rXTYX1yzduqJcOhYtcCbY451qQD
	 ISpEz44RuuufnZLSZjCqy25HtX+K/i1a8EkzR7ZLCnbpZJqnm8mxbotc9ENbRxifEnmIE
	 AXolZjkv/BY4APW7vrxHELMn/EfXVObYzMUzPucMUKJ2AOIsZ4+a8JYEeO1qsDtDZoI3e
	 z7sCOuMYDUF3paIbS74Gufrtp4FX0HWTGurH5I0KkTNv4CYBVA3GIWl3qAhDeI9P/V/EE
	 RX0dz5mr3WDQvDDUkANflff6ikvymo5TCilJTbiwsh20JWOT75qfdfOqc+XK5lryUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn9Anu3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A55606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 16:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn9Anu3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417A91F00A04;
	Wed,  9 Dec 2026 16:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832221;
	bh=34dNbfQy4dZbQ3PP6AYxk6fZRuJyPGuuf04iVMCPzVc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bn9Anu3u3sSrcm0rcg/+lg4j999/bns84aZOqauS5qP4a2FhkP4oq/GH826hwUr6Q
	 YjwxUschw+O2OnKzejdPOEnHp341su5SUOs4WITclt+BbeEh37qyWTbr0mgc187OR/
	 sPOY+prl3lG8+iyPr8/p2hyrcM1Qu1FkOikwn2Xu9JW0TBDV0GW3vCYVYKKLMJddJe
	 3VCnPk8ZDYlBW6haI6vLo5h/VisV4GhSmt0gegfeEJuXlgxCHwbak5ibwNVMJqMfFY
	 yENMd6SCig5b/n7m/eQGd5hp5IXBFf8iMSjLW7hsWjCbOZBZFT+bxiFavTboQx3xtv
	 qcw2AO7Ur2O8w==
Message-ID: <sashiko-outbox-259128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/14] usb: dwc2: clean up old role on mode change
 during suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-10-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-10-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 16:03:40 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: dwc2: dwc2_hsotg_ep_enable() never clears stale
  hs_ep->state_lost
- [Medium] usb: dwc2: dwc2_hcd_role_lost() leaves hsotg->uphy suspended
- [Medium] usb: dwc2: ep queue, dequeue, and sethalt ignore state_lost
  and op_state
- [Medium] usb: dwc2: live GINTSTS read in dwc2_suspend() during
  low-power states
- [Medium] usb: dwc2: unsynchronized repeated mode reads in
  dwc2_resume()
- [Medium] usb: dwc2: dwc2_hsotg_role_lost() skips EP0 cleanup when not
  connected
--

commit 382c25ec5f236de73941c4a97fea15e9e6e8daf6
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: clean up old role on mode change during suspend

Save the active mode at suspend and, when the OTG role changes during a
suspend that loses controller registers, tear down the old gadget or host
state before reinitializing the new role.

[ ... ]

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index ef24ecaecd825..9180a1434170b 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -4341,6 +4341,9 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
>  	}
> =20
>  	if (hsotg->op_state !=3D OTG_STATE_B_PERIPHERAL) {
> +		/* After register loss, only software state needs cleanup. */
> +		if (hs_ep->state_lost)
> +			goto cleanup;
>  		dev_err(hsotg->dev, "%s: called in host mode?\n", __func__);
>  		return -EINVAL;
>  	}

[Severity: Medium]
Can a gadget driver that defers usb_ep_disable() still call
dwc2_hsotg_ep_queue(), dwc2_hsotg_ep_dequeue(), or dwc2_hsotg_ep_sethalt()
while the controller is in host mode?

dwc2_hsotg_role_lost() resets hsotg->lx_state to DWC2_L0 and zeroes
fifo_index, and a driver such as raw_gadget leaves ep->enabled set after
disconnect until userspace disables the endpoint.  dwc2_hsotg_ep_queue()
only checks lx_state !=3D DWC2_L0, and neither dwc2_hsotg_ep_dequeue() nor
dwc2_hsotg_ep_sethalt() checks state_lost or op_state.

A queued request then programs device endpoint registers in host mode, and
a subsequent dequeue calls dwc2_hsotg_ep_stop_xfr(), busy-waiting with
hsotg->lock held and IRQs disabled before flushing TX FIFO 0 while host
mode is active.

[ ... ]

> @@ -5259,6 +5264,45 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bo=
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
[ ... ]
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

[Severity: Medium]
Can stale state_lost flags persist into future device-mode sessions?

dwc2_hsotg_role_lost() sets state_lost on every non-control endpoint,
including endpoints that are already disabled and will never enter
dwc2_hsotg_ep_disable() because usb_ep_disable() returns early when
!ep->enabled.  When the controller later returns to device mode and
enables those endpoints, dwc2_hsotg_ep_enable() resets isochronous,
periodic, halted, and wedged, but never clears state_lost.

If dwc2_hsotg_ep_disable() is later called while op_state is not
OTG_STATE_B_PERIPHERAL (such as in OTG_STATE_A_PERIPHERAL), the stale
state_lost flag skips hardware teardown and interrupt masking on an
active endpoint.  Clearing hs_ep->state_lost in dwc2_hsotg_ep_enable()
would prevent this.

> +	dwc2_clear_fifo_map(hsotg);
> +	dwc2_hsotg_disconnect(hsotg);
> +	hsotg->gadget.speed =3D USB_SPEED_UNKNOWN;
> +	dwc2_clear_lost_state(hsotg);
> +	hsotg->lx_state =3D DWC2_L0;
> +	spin_unlock_irqrestore(&hsotg->lock, flags);
> +}

[Severity: Medium]
Does dwc2_hsotg_role_lost() leave pending EP0 requests stranded when
hsotg->connected is 0?

hsotg->connected is only set on USB_REQ_SET_ADDRESS, so an EP0 request
queued for an earlier GET_DESCRIPTOR stays on eps_out[0]->queue because
dwc2_hsotg_disconnect() returns early when !hsotg->connected.  Unlike
dwc2_hsotg_resume(), dwc2_hsotg_role_lost() does not drain eps_out[0].

If the gadget driver is unbound while in host mode, composite_dev_cleanup()
dequeues that active EP0 request and calls dwc2_hsotg_ep_stop_xfr() in host
mode, while drivers like dbgp_unbind() free the request without dequeuing
it, leaving a dangling pointer on eps_out[0]->queue.  Calling
kill_all_requests(hsotg, hsotg->eps_out[0], -ESHUTDOWN) here would avoid
stranding EP0 requests.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index e59edf55d5cdb..953f34c44d2d2 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -2390,6 +2390,29 @@ int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
>  	return ret;
>  }
> =20
> +/**
> + * dwc2_hcd_role_lost - drop host state after a role change in suspend
> + * @hsotg: Programming view of the DWC_otg controller
> + *
> + * The core came back from register loss in device mode while the host w=
as
> + * active at suspend. Fail pending URBs, release VBUS and clear stale so=
ftware
> + * state so the host can be started again on the next role switch.
> + */
> +void dwc2_hcd_role_lost(struct dwc2_hsotg *hsotg)
> +{
> +	struct usb_hcd *hcd =3D dwc2_hsotg_to_hcd(hsotg);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&hsotg->lock, flags);
> +	dwc2_hcd_disconnect(hsotg, true);
> +	dwc2_clear_lost_state(hsotg);
> +	hsotg->lx_state =3D DWC2_L0;
> +	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
> +	spin_unlock_irqrestore(&hsotg->lock, flags);
> +
> +	dwc2_vbus_supply_exit(hsotg);
> +}

[Severity: Medium]
Does dwc2_hcd_role_lost() leave hsotg->uphy suspended?

During host root-hub suspend, _dwc2_hcd_suspend() calls
usb_phy_set_suspend(hsotg->uphy, true).  Unlike dwc2_hcd_restore() right
above, dwc2_hcd_role_lost() does not call usb_phy_set_suspend(hsotg->uphy,
false), and _dwc2_hcd_resume() will return early in device mode (and with
lx_state set to DWC2_L0).

On platforms using a legacy usb_phy whose set_suspend() manages refcounted
clocks or regulators (such as phy-generic), hsotg->uphy stays suspended
and unbalanced, breaking device mode after resume.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index c85069942a884..c08a531ef693b 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -669,6 +669,7 @@ static int __maybe_unused dwc2_suspend(struct device =
*dev)
>  		return 0;
> =20
>  	is_device_mode =3D dwc2_is_device_mode(dwc2);
> +	dwc2->suspended_in_device_mode =3D is_device_mode;
>  	if (is_device_mode)
>  		dwc2_hsotg_suspend(dwc2);

[Severity: Medium]
Is dwc2_is_device_mode() reliable here when the core is already in
hibernation or partial power-down?

When a host device is attached, _dwc2_hcd_suspend() runs before
dwc2_suspend() and can put the core into hibernation or partial
power-down, clamping or removing core power so GINTSTS reads back as 0.
dwc2_is_device_mode() then returns true and saves suspended_in_device_mode
as 1 even though the controller suspended in host mode.

After PM domain register loss, a host-to-device switch then skips
dwc2_hcd_role_lost() (leaving VBUS enabled and HCD_FLAG_HW_ACCESSIBLE
cleared), while a host-to-host resume spuriously runs
dwc2_hsotg_role_lost().  When hibernated or in_ppd is set, checking
gr_backup.gotgctl & GOTGCTL_CURMODE_HOST instead of live GINTSTS would
match dwc2_exit_partial_power_down().

[ ... ]

> @@ -773,7 +774,17 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  	 * controller must be reinitialized.
>  	 */
>  	lost =3D !(dwc2_readl(dwc2, GUSBCFG) & GUSBCFG_TOUTCAL_MASK);
> +	role_changed =3D lost && dwc2->dr_mode =3D=3D USB_DR_MODE_OTG &&
> +		       dwc2->suspended_in_device_mode !=3D dwc2_is_device_mode(dwc2);
>  	if (lost) {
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
Should dwc2_resume() sample the hardware mode once instead of re-reading
GINTSTS three times across sleeping calls?

dwc2_resume() calls dwc2_is_device_mode() to compute role_changed, then
dwc2_is_host_mode() to choose between dwc2_hcd_restore() and
dwc2_core_init(), and then dwc2_is_device_mode() again for
dwc2_hsotg_resume().  Between those checks, regulator and PHY operations
can sleep while global interrupts are still disabled, and both
dwc2_enable_common_interrupts() and dwc2_hsotg_core_init_disconnected()
clear GINTSTS with 0xffffffff, discarding any GINTSTS_CONIDSTSCHNG event.

If the OTG ID pin or role switch flips from host to device between the
first and second check, role_changed is false so dwc2_hcd_role_lost() is
skipped while device mode is initialized, leaving VBUS enabled and host
URBs unfailed.  Sampling is_device_mode once, as in dwc2_suspend(), keeps
cleanup and reinitialization consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D10
