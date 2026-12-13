Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154180;
	b=kLb2+Pl2ei9CeDVmC9hMklC45fWpfT/m2iNiBY68liB19OmQwp4adJj4Ft4ySEWcOHDf
	 RAWwKGfER3Nimd6KUlcNi9dxonE1DCu0tB7pkGbl2XzAE9FiyTWWBm/B08NHVsyThNskh
	 T6VlMb6hQ1VYd4KZ2rujxHTF2Swe7azq6awG///15YCAoiWgO/EQBrfWLSHU0G76SB6Yb
	 /iSftXZgvW+RZZF2ASI+U9rvilaofmn1acUfaGPunBRa/I1PtHLVTMwIw6uyw0ihg0Y5F
	 f5hpsL2JnPBBTn7fG2sEcxT3O3dKEota5oBh59nHn7zB1s8Aw7/ezlu5asx8MLAhROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NvJjCYHVgobESxdX50atCFPKu+ExtlvIZNsnf5U3hN0=;
	b=eediuM6mzBfiy8kCUTU+speBk9cJ7zE58OXyHc5jNc5hXJuiKmzWVY+eBFoiMld2SCgE
	 gZZBTGsBCOed8wY8jvh3IY7oyRilAlNgUKpaZMU8TjyTOVMQDOwLfAaTPlwIEdGm70Ge6
	 VQWtSOfcWzGXQXZmXMbDY8+9pbu2MwOOkQxDqHdkd3D5+eiRQgwc4mX0lGw8GDyXWGJx+
	 dISUG3/a7QEYu4nZIElNsSSESIRFruj6gUwfymdYOEdLrMTEYoKSLJuhdV3gfkpLNGkpx
	 q/9JWjzE/IP/xSgBWcnsOL9v4ULaQCXkq3tm6a9uxuwdP2idCxd0xgVez6lI1O7FOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbcFmrhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B6E606A31D;
	Sun, 13 Dec 2026 09:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbcFmrhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E6A1F00936;
	Sun, 13 Dec 2026 09:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154179;
	bh=NvJjCYHVgobESxdX50atCFPKu+ExtlvIZNsnf5U3hN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UbcFmrhYfwh0AkNXl4ft2MXN8IOMmB+i7si2POFpIK2VkOWI4NKsMjUl/TOXtj7SA
	 0rH+VHZvVxn1mo86/tiA0pK4ZTwzJCg7Rt2pQ3GF1PdPSGiP+WjbFlLKi2q8MQYpg1
	 2AKk/N0VG3Zuk3mltXpIphUzfMeVAvAe86X0tUguKMYOnSq/Iwdc9YxHbrVYeuMai7
	 zJb9vH7EP28W1fX4nF0ShPctsc1Bw6PEeg/tva7I9gdoUJUtqIodB3r2t496+Epp0x
	 Ugg/J2xabejfFvQywJZ+GLwbi7KT5S7Og71/Q7vBE93Qxdf+StgGYBZQZwj/p5OIsS
	 G8ixQbVY6nSHQ==
Message-ID: <sashiko-outbox-266560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:29:38 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] usb: mtu3: ssusb_gadget_ip_sleep_check() breaks suspend for
  wired-VBUS boards
- [High] usb: mtu3: mtu3_gadget_stop_session() leaks pm_runtime
  usage_count on detach
- [High] usb: mtu3: synchronous ssusb_role_sw_set() races with
  suspend/resume
- [Medium] usb: mtu3: unlocked mtu3_stop() races on struct mtu3 bitfield
  flags
- [Medium] usb: mtu3: UAF between mtu3_gadget_stop_session() and
  gadget_unbind_driver()
- [Medium] usb: mtu3: mtu3_gadget_stop() skips state cleanup when
  !is_active
- [Low] usb: mtu3: ssusb_switch_role() skips clearing SOFT_CONN without
  role_sw_used
- [Low] usb: mtu3: mtu3_gadget_stop_session() races with
  soft_connect_store()
--

commit 5e29012e362efe08d4d41d590adb918a313ab241
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: mtu3: Support VBUS sensed outside the controller

This patch adds support for the mediatek,force-vbus property so MTU3 can
force VBUS valid in device mode and start or stop the gadget session
synchronously on USB role switch requests.

[ ... ]

> diff --git a/drivers/usb/mtu3/mtu3_core.c b/drivers/usb/mtu3/mtu3_core.c
> index f8ba8fa7736a5..07247af2d4c50 100644
> --- a/drivers/usb/mtu3/mtu3_core.c
> +++ b/drivers/usb/mtu3/mtu3_core.c

[ ... ]

> @@ -1020,11 +1031,11 @@ bool ssusb_gadget_ip_sleep_check(struct ssusb_mtk=
 *ssusb)
>  	struct mtu3 *mtu =3D ssusb->u3d;
> =20
>  	/* host only, should wait for ip sleep */
> -	if (!mtu)
> +	if (!mtu || !mtu->is_active)
>  		return true;
> =20
>  	/* device is started and pullup D+, ip can sleep */
> -	if (mtu->is_active && mtu->pullup)
> +	if (mtu->pullup)
>  		return true;

[Severity: High]
Does returning true unconditionally when !mtu->is_active break suspend on
wired-VBUS peripheral-mode boards when no gadget driver is bound?

In USB_DR_MODE_PERIPHERAL, ssusb_gadget_init() and mtu3_gadget_stop() call
mtu3_stop(), leaving mtu->is_active and mtu->pullup cleared.  As shown on
MT8173 in 8114445c46f5 ("usb: mtu3: fix system suspend in gadget mode after
soft disconnect"), wired-VBUS hardware cannot assert SSUSB_IP_SLEEP_STS whi=
le
VBUS is present and D+ is not pulled up, so wait_for_ip_sleep() will now po=
ll
for 100 ms, log "ip sleep failed!!!", and abort suspend with -EBUSY.

Should the !mtu->is_active check be gated on ssusb->force_vbus, and the
comment above it updated?

[ ... ]

> diff --git a/drivers/usb/mtu3/mtu3_dr.c b/drivers/usb/mtu3/mtu3_dr.c
> index 262922057b13b..2a257ba4f895a 100644
> --- a/drivers/usb/mtu3/mtu3_dr.c
> +++ b/drivers/usb/mtu3/mtu3_dr.c

[ ... ]

>  	case USB_ROLE_DEVICE:
> -		ssusb_set_force_mode(ssusb, MTU3_DR_FORCE_DEVICE);
> -		ssusb->is_host =3D false;
> -		ssusb_set_vbus(otg_sx, 0);
> -		switch_port_to_device(ssusb);
> -		mtu3_start(mtu);
> -		break;
>  	case USB_ROLE_NONE:
> +		if (current_role =3D=3D USB_ROLE_HOST) {
> +			ssusb_set_force_mode(ssusb, MTU3_DR_FORCE_DEVICE);
> +			ssusb->is_host =3D false;
> +			ssusb_set_vbus(otg_sx, 0);
> +			if (external_vbus)
> +				mtu3_clrbits(ssusb->mac_base, U3D_POWER_MANAGEMENT,
> +					     SOFT_CONN);

[Severity: Low]
Should this clear SOFT_CONN whenever ssusb->force_vbus is set rather than
gating on external_vbus?

mtu3_dev_power_on() forces VBUS valid whenever ssusb->force_vbus is true,
even without usb-role-switch.  On an OTG board using mediatek,force-vbus wi=
th
extcon or enable-manual-drd, switching from USB_ROLE_HOST to USB_ROLE_DEVICE
with no gadget bound leaves SOFT_CONN set from toggle_opstate(), prematurely
asserting D+ pullup while mtu->softconnect and mtu->pullup are still 0.

> +			switch_port_to_device(ssusb);
> +			if (desired_role =3D=3D USB_ROLE_NONE)
> +				mtu3_stop(mtu);

[Severity: Medium]
Can this unlocked mtu3_stop() call race with gadget callbacks on the shared
bitfield word in struct mtu3?

is_active, pullup, softconnect, and async_callbacks share one unsigned
bitfield word in struct mtu3.  mtu3_stop() writes mtu->is_active =3D 0 with=
out
holding mtu->lock:

CPU0                              CPU1
ssusb_switch_role()
  mtu3_stop()
    load bitfield word
                                  mtu3_gadget_async_callbacks()
                                    spin_lock_irqsave(&mtu->lock)
                                    mtu->async_callbacks =3D 1
                                    spin_unlock_irqrestore(&mtu->lock)
    mtu->is_active =3D 0  <-- clobbers async_callbacks back to 0

Holding mtu->lock around mtu3_stop() here (matching mtu3_gadget_stop_sessio=
n())
would prevent losing concurrent updates to async_callbacks or softconnect.

[ ... ]

> @@ -263,6 +296,10 @@ static int ssusb_role_sw_set(struct usb_role_switch =
*sw, enum usb_role role)
>  	struct ssusb_mtk *ssusb =3D usb_role_switch_get_drvdata(sw);
>  	struct otg_switch_mtk *otg_sx =3D &ssusb->otg_switch;
> =20
> +	/* Finish detaching the gadget before TCPM uses the connector again. */
> +	if (ssusb->force_vbus)
> +		return ssusb_switch_role(ssusb, role);
> +
>  	ssusb_set_mode(otg_sx, role);

[Severity: High]
Can calling ssusb_switch_role() synchronously here race with system suspend
and resume?

TCPM invokes usb_role_switch_set_role() from a non-freezable kthread worker,
so bypassing system_freezable_wq lets ssusb_switch_role() run while
mtu3_suspend() or mtu3_resume() is in progress.  Because mtu3_probe() calls
pm_runtime_forbid(), runtime_status remains RPM_ACTIVE across mtu3_suspend()
until dpm_suspend_late() disables runtime PM (and again after
dpm_resume_early() before mtu3_resume()):

CPU0                              CPU1 (TCPM kthread)
mtu3_suspend()
  mtu3_suspend_common()
    ssusb_phy_power_off()
    clk_bulk_disable_unprepare()
                                  ssusb_role_sw_set()
                                    ssusb_switch_role()
                                      pm_runtime_resume_and_get() -> 0
                                      mtu3_readl/writel(...) <-- unclocked =
MMIO

Besides unclocked MMIO to ippc_base/mac_base and unsynchronized access to
ssusb->is_host and mtu->is_active, a role switch between dpm_suspend_late()
and dpm_resume_early() gets -EACCES from pm_runtime_resume_and_get() and
drops the transition instead of deferring it until resume.

[ ... ]

> diff --git a/drivers/usb/mtu3/mtu3_gadget.c b/drivers/usb/mtu3/mtu3_gadge=
t.c
> index 8ac244d40afd4..4c008ad13d172 100644
> --- a/drivers/usb/mtu3/mtu3_gadget.c
> +++ b/drivers/usb/mtu3/mtu3_gadget.c
> @@ -590,7 +590,9 @@ static int mtu3_gadget_stop(struct usb_gadget *g)
> =20
>  	spin_lock_irqsave(&mtu->lock, flags);
> =20
> -	stop_activity(mtu);
> +	if (mtu->is_active)
> +		stop_activity(mtu);
> +	mtu->softconnect =3D 0;
>  	mtu->gadget_driver =3D NULL;

[Severity: Medium]
Does guarding stop_activity() on mtu->is_active skip state cleanup when a
gadget is stopped in host mode on non-force_vbus OTG boards?

When external_vbus is false, switching from USB_ROLE_DEVICE to USB_ROLE_HOST
calls mtu3_stop() directly, setting mtu->is_active =3D 0 without resetting
mtu->g.speed or nuking mtu->ep0->req_list.  If soft_connect_store("disconne=
ct")
then calls mtu3_gadget_stop() in host mode, stop_activity() is skipped and =
any
pending EP0 request stays linked on mtu->ep0->req_list; because
mtu3_ep0_dequeue() returns -EINVAL, a subsequent unbind frees cdev->req whi=
le
it is still queued, causing a use-after-free in ep0_read_setup() on the next
SETUP packet.

Skipping stop_activity() also leaves mtu->g.speed stale across unbind/rebin=
d,
causing mtu3_gadget_reset() to issue a spurious mtu3_gadget_disconnect() on
the first bus reset of the next device session.

[ ... ]

> +void mtu3_gadget_stop_session(struct mtu3 *mtu)
> +{
> +	unsigned long flags;
> +
> +	/* Gadget functions may disable endpoints in their disconnect callback.=
 */
> +	disable_irq(mtu->irq);
> +	usb_udc_vbus_handler_sync(&mtu->g, false);
> +
> +	spin_lock_irqsave(&mtu->lock, flags);
> +	mtu->connected =3D false;
> +	mtu->g.speed =3D USB_SPEED_UNKNOWN;
> +	stop_activity(mtu);
> +	mtu3_state_reset(mtu);
> +	usb_gadget_set_state(&mtu->g, USB_STATE_NOTATTACHED);
> +	mtu3_stop(mtu);
> +	spin_unlock_irqrestore(&mtu->lock, flags);
> +
> +	enable_irq(mtu->irq);
> +}

[Severity: High]
Does mtu3_gadget_stop_session() leak a runtime PM reference on mtu->dev
whenever a host was connected?

mtu3_link_isr() calls pm_runtime_get(mtu->dev) when the link comes up and is
the only place that calls pm_runtime_put(mtu->dev) on a USB_SPEED_UNKNOWN
link-down interrupt.  Here disable_irq() blocks the ISR, mtu->connected is
cleared without calling pm_runtime_put(mtu->dev), and mtu3_stop() clears
U3D_DEV_LINK_INTR before enable_irq(), so every connected detach leaks +1 on
usage_count and permanently blocks mtu3_runtime_suspend().

[Severity: Medium]
Can mtu3_gadget_stop_session() use-after-free a pending EP0 request and
usb_composite_dev if gadget_unbind_driver() runs concurrently?

usb_udc_vbus_handler_sync() drops udc->connect_lock before stop_activity()
runs in non-IRQ context, so gadget_unbind_driver()'s synchronize_irq() does
not wait for it, and mtu3_ep0_dequeue() returns -EINVAL without unlinking
cdev->req:

CPU0                              CPU1
mtu3_gadget_stop_session()
  usb_udc_vbus_handler_sync()
    mutex_unlock(&connect_lock)
                                  gadget_unbind_driver()
                                    synchronize_irq(gadget->irq)
                                    composite_unbind()
                                      composite_dev_cleanup()
                                        mtu3_ep0_dequeue() -> -EINVAL
                                        kfree(cdev->req)
                                      kfree(cdev)
  stop_activity()
    nuke(mtu->ep0, -ESHUTDOWN)
      mtu3_req_complete()
        list_del(&mreq->list)     <-- use-after-free
        composite_setup_complete()

Both list_del() on the freed mtu3_request and the write to
cdev->setup_pending in composite_setup_complete() touch freed memory.

[Severity: Low]
Can a concurrent write of "connect" to sysfs soft_connect race with
mtu3_gadget_stop_session() and leave D+ pullup disabled on the next attach?

usb_gadget_connect_locked() does not check udc->vbus, so it can run after
usb_udc_vbus_handler_sync() drops udc->connect_lock while mtu->is_active is
still 1:

CPU0                              CPU1
mtu3_gadget_stop_session()
  usb_udc_vbus_handler_sync()
    mutex_unlock(&connect_lock)
                                  soft_connect_store("connect")
                                    usb_gadget_connect_locked()
                                      gadget->connected =3D 1
                                      mtu->softconnect =3D 1
  spin_lock_irqsave(&mtu->lock)
  stop_activity()
    mtu->softconnect =3D 0
  mtu3_stop()

Because stop_activity() clears mtu->softconnect without clearing
gadget->connected, the next mtu3_gadget_start_session() hits the early
return on gadget->connected in usb_gadget_connect_locked() and skips pulling
up D+.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v1-0-6760cea7bdb0@yahoo.com?part=3D6
