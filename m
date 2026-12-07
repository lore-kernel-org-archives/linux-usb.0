Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642754;
	b=lfsUytYonVdxIJk9YDvebBqZP5qoa/vSm9vLUNEr+MVJHX6VSkZ+bEoG8D8WIIzEv+vF
	 i0HEsOIqo9R+gWOX8qRrnjmsNudhOBvWnTaOHBhoXQIRhqg4jGW1X+LvCV7EV80e95hl3
	 iHAnGLcOfLX5jOnOxSrL9TsO3BoLfU/ViKgnr36ycYld7sOVnOqXZ8RvgZ+yf1264EEXp
	 DvFygM/DrQjvJg6OOXNnQbmz/jwbYs4UdBq0EI1pHLkQ5bMUs/DNeUf0B2gdAfc7hO4Hc
	 RA7Xh81ow0eDXYyemL6BknYWIoCHB39To0OXKU96hZB4wgg+rUNS+ph+4Ux/bbn2QwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KUg/Jo0Yw0VellSUbdeRu2cKiy38cgt+HmclvPKwTss=;
	b=K5Qm/6VFVqYEgkUOwBV+hGHewZShw0nXVwCcdUmxAoOMwIVtK9GvdTGqahjvR0yiZOG+
	 aFtZYNVow7KxhFYpu/JvauEXrmWQycPldtdIA0V7ZlB3/38i8XvGULVuy6laMeVN9tJMe
	 NfEVZBqJfqpKsNdovOj56lMeZjmFHNdjgp9AYCJ/LMoFrzlm+VBXxyCyPQ7rLbyEEne6h
	 Xa/FN8aZeDLINAqM/SxFFwWAb/FASqT9asTuFEqzewsVS3S25fD70EFkLGaZ4xS8IN8xt
	 6DFLArdJsPzULh3f8QwPRvuCqKx0zu2PVD1ekvjVgPU8mgK1Mx9MP2TQVVemlNG8LFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnDP+BsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E4B606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnDP+BsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A3B1F00936;
	Mon,  7 Dec 2026 11:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642753;
	bh=KUg/Jo0Yw0VellSUbdeRu2cKiy38cgt+HmclvPKwTss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SnDP+BsYhZUWv/f4PZdbOhGkN0cMnIvrOoje4xDUPIITLri4+mBUWU7AIB9HhcKn6
	 xuSuyIQ3CzQ/ANqfgc2Pi9ggbviuiwSj/wxBadu+BYnBQrbqAkT1vzxv9wqeuaPt68
	 pxVcZjOuo1HgOnX3sFN+reZfOZAMnTZMTYpybY7g7sX7wbYCosWD4eqDOOI6ZQQAW/
	 +lmPXa5sPBA2t/M1W4HJ0CQGIc7cJWxf5P0/w18t5EpoIaaO/elvP0DRzM071Zu2Yl
	 U4xTrAqZ2hE/uJlpX2bukv0WFBkyiVCskhdc4QgfXCclRghrhFBKTTnHn05j7b6JEy
	 OiRuwD65hOzxA==
Message-ID: <sashiko-outbox-253899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/12] usb: dwc2: clean up old role on mode change
 during suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-9-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-9-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:25:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc2: dwc2_hsotg_role_lost() breaks deferred
  usb_ep_disable() and FIFOs
- [Medium] usb: dwc2: dwc2_hcd_role_lost() leaves hsotg->uphy suspended
  on role change
- [Medium] usb: dwc2: unsynchronized repeated mode reads in
  dwc2_resume()
- [Medium] usb: dwc2: unreliable GINTSTS mode read in dwc2_suspend()
  during low power
--

commit 4b6c035a45f52f78670ae0d28af246dd160f88fe
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: clean up old role on mode change during suspend

This commit records whether the DWC2 controller was in device mode during
dwc2_suspend() and, on resume after register loss in OTG mode, cleans up the
previous gadget or host role via dwc2_hsotg_role_lost() or
dwc2_hcd_role_lost() before reinitializing the new mode.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 1938abb4164e8..02fe26f29b977 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c
> @@ -4341,6 +4341,9 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
>  	}
> =20
>  	if (hsotg->op_state !=3D OTG_STATE_B_PERIPHERAL) {
> +		/* After register loss, only software state needs cleanup. */
> +		if (hsotg->recovering_gadget)
> +			goto cleanup;
>  		dev_err(hsotg->dev, "%s: called in host mode?\n", __func__);
>  		return -EINVAL;
>  	}

[ ... ]

> @@ -5252,6 +5256,31 @@ int dwc2_hsotg_resume(struct dwc2_hsotg *hsotg, bo=
ol lost)
>  	return 0;
>  }
> =20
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
> + * The op_state is set to host first, so the gadget driver can't access =
them
> + * either from its disconnect callback (e.g. usb_ep_disable()).
> + */
> +void dwc2_hsotg_role_lost(struct dwc2_hsotg *hsotg)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&hsotg->lock, flags);
> +	hsotg->op_state =3D OTG_STATE_A_HOST;
> +	hsotg->recovering_gadget =3D 1;
> +	dwc2_hsotg_disconnect(hsotg);
> +	hsotg->recovering_gadget =3D 0;
> +	dwc2_clear_fifo_map(hsotg);
> +	hsotg->gadget.speed =3D USB_SPEED_UNKNOWN;
> +	dwc2_clear_lost_state(hsotg);
> +	spin_unlock_irqrestore(&hsotg->lock, flags);
> +}

[Severity: Medium]
Can deferred usb_ep_disable() calls fail and leave per-endpoint FIFO state
stale after dwc2_hsotg_role_lost() clears recovering_gadget?

When the USB bus is already suspended at system suspend, dwc2_hsotg_suspend=
()
returns early with non-EP0 endpoints still enabled.  Gadget drivers such as
raw_gadget only queue a disconnect event in gadget_disconnect() and call
usb_ep_disable() later from userspace, after recovering_gadget is back to 0.

That deferred dwc2_hsotg_ep_disable() then returns -EINVAL because op_state
is OTG_STATE_A_HOST, so usb_ep_disable() in the UDC core leaves ep->enabled
set.  After switching back to device mode, subsequent usb_ep_enable() calls
return 0 early without enabling the hardware endpoint.

dwc2_clear_fifo_map() also zeroes hsotg->fifo_map without resetting each
endpoint's fifo_index and fifo_size.  A later dwc2_hsotg_ep_disable() on a
stale endpoint can clear another active IN endpoint's bit in fifo_map and
flush its TX FIFO.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index bb061aa52bb98..da0fc9aaacc72 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c
> @@ -2377,6 +2377,28 @@ int dwc2_hcd_restore(struct dwc2_hsotg *hsotg)
>  	return 0;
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
> +	set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
> +	spin_unlock_irqrestore(&hsotg->lock, flags);
> +
> +	dwc2_vbus_supply_exit(hsotg);
> +}

[Severity: Medium]
Does dwc2_hcd_role_lost() leave hsotg->uphy suspended after a host-to-device
role change?

_dwc2_hcd_suspend() suspends hsotg->uphy with usb_phy_set_suspend(uphy, tru=
e)
before system suspend, and dwc2_hcd_restore() pairs that with
usb_phy_set_suspend(hsotg->uphy, false).  None of dwc2_hcd_role_lost(),
dwc2_core_init(), or dwc2_hsotg_resume() unsuspends hsotg->uphy.

When _dwc2_hcd_resume() runs afterward, it returns early in device mode,
leaving the legacy USB PHY suspended and breaking gadget operation.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 96c4dbc0f491e..425d801a95e69 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -657,6 +657,7 @@ static int __maybe_unused dwc2_suspend(struct device =
*dev)
>  		return 0;
> =20
>  	is_device_mode =3D dwc2_is_device_mode(dwc2);
> +	dwc2->suspended_in_device_mode =3D is_device_mode;
>  	if (is_device_mode)
>  		dwc2_hsotg_suspend(dwc2);

[Severity: Medium]
Is dwc2_is_device_mode() safe to read here if the core already entered
hibernation or partial power down?

During system suspend in host mode, _dwc2_hcd_suspend() runs before
dwc2_suspend() and may power off or clamp the core, setting hibernated or
in_ppd.  Reading GINTSTS from an unpowered or clamped core returns 0, so
dwc2->suspended_in_device_mode is recorded as true despite host mode.

On register-loss resume, a host-to-device transition then skips
dwc2_hcd_role_lost() (leaving pending URBs unfailed and VBUS enabled),
while staying in host mode spuriously runs dwc2_hsotg_role_lost().  When
hibernated or in_ppd is set, gr_backup holds the saved mode safely.

[ ... ]

> @@ -757,7 +758,17 @@ static int __maybe_unused dwc2_resume(struct device =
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
>  		if (dwc2_is_host_mode(dwc2))
>  			ret =3D dwc2_hcd_restore(dwc2);
>  		else if (dwc2->dr_mode !=3D USB_DR_MODE_PERIPHERAL)

[Severity: Medium]
Can repeated live mode reads in dwc2_resume() take inconsistent branches if
the OTG mode flips while recovery sleeps?

dwc2_resume() reads GINTSTS three times (dwc2_is_device_mode() for
role_changed, dwc2_is_host_mode() for host/core init, and
dwc2_is_device_mode() for dwc2_hsotg_resume()) while global interrupts stay
disabled and sleeping regulator or PHY calls run in between:

CPU0 (dwc2_resume)                ID pin / dwc2_drd_role_sw_set()
dwc2_is_device_mode() -> false
dwc2_is_host_mode() -> true
  dwc2_hcd_restore()
    dwc2_vbus_supply_init()       (sleeps; enables VBUS)
                                  mode flips host -> device
    dwc2_core_init()              <-- clears GINTSTS_CONIDSTSCHNG
    dwc2_hcd_reinit()             (sets op_state =3D OTG_STATE_A_HOST)
dwc2_is_device_mode() -> true
  dwc2_hsotg_resume(dwc2, true)   <-- runs with VBUS on and A_HOST state

dwc2_enable_common_interrupts() clears GINTSTS with 0xffffffff before
interrupts are enabled, so the mode change interrupt is lost.  This runs
dwc2_hsotg_resume() with VBUS on and op_state in A_HOST (failing every
dwc2_hsotg_ep_disable() with -EINVAL); an earlier flip skips role cleanup.

Sampling the resumed mode once into a local variable (as dwc2_suspend()
does with is_device_mode) would keep all three checks consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D9
