Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383057;
	b=10X7MRgRBKLJgZlyEIej6lgobIxhBn2d0mSILGZ5k2qEDuqucfxjaBRnz2xsLWxO87hh
	 h1N1vadyshQamrsLbOH8SWuk5OgjuM/fCstA0ssX9lv+LbF1oOXaDuDYzkZTHeL7dsHQU
	 ywuYyrvSMB/NzvYJ2mQx+CTiCIuDxn87doFVFKYM3ZO8xLZa7X1e3hWthVGWS5J/mNMi/
	 Si7w/lWNGB8fHzmRMJDZIepixSToIe5AdPkfCMo5LZdkXskO434l7PZaWZrsA2M0kgWPQ
	 kXbY5A3tccKo5cqR2FG1XoXQRdgfRQ4IB5JnACsRREN8OeHSCFccwrYiw3vQALm1TLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bzu0qAMSAia4HVAzOCsKuWMizfW1FYqsiyRaj7TCY7k=;
	b=JqPvSTSwGT0O+ejz0OeYXxkr9thPb+YYFWhj56EIW90LGsWVWib+W2Ib+l0Zb1sEQ7HU
	 UJDUcGVk3yhcGqq2Eb3fELrRuZ7B3HXLz0YWvbPhW/+v620BWU7UiJays+qUEtrJYbOfo
	 DWgkjD7jd9fWOB7Qyy/zGEakfYbOTE2kRdV4CwGXpIo802T7X9of7/Ud86Lrq+T2IA4gL
	 VhHZzCDdRkympOVFRMrHo1OuEq0zwZ8FcItpERlRIJnEoTxPPBAOrAf8/nf4z+YZds4md
	 GnxJRHmYlE40kVEwMk/Yfc/sQRphm7a7TtCOmGnUuGLlVcVanO/BN+bwNSjUQfE4Hqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAdOtEdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF4606A326
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 01:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAdOtEdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9771F01562;
	Wed, 16 Dec 2026 01:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383057;
	bh=Bzu0qAMSAia4HVAzOCsKuWMizfW1FYqsiyRaj7TCY7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KAdOtEdnwR80ilqFwx910aClh6YPtfqOqmPWNUxdbi8YdLkYCGHKgQyh0nNU5Wpwh
	 EAhpsf1Myv9meQO7Q3dF7W5fm65SCcFYmmsrjgpvfCUAMwXFZk5K9egWfRhn+mSXbH
	 YcmTRR3fuGeWwXj53NCYEfzoMv/317hO3MOgjV+UqwiJq8Rb14Fq8gMgqI+qzzLZTG
	 I2G57ThEuW2NtAE/vN6zCouKzalHp2qt2HlA4gr25lVqIBYO1WkIro3/dgyXp4dNnX
	 qEmFepUVs96KfYYV+f24bCFvWGxnjVWwn/f+wLpsZCend9sDQUxgNxtJLtoP6spATt
	 w+9LPxy3v8qFw==
Message-ID: <sashiko-outbox-271759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: hub: power cycle SuperSpeed ports that a warm
 reset fails to recover
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-usb-hub-ss-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com>
References: <20261216-usb-hub-ss-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 01:04:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: hub: spurious power cycle on disconnect and hub removal
  in port_event()
- [Medium] usb: hub: port_event() skips power cycle on SS.Inactive
  -ENOTCONN reset
- [Medium] usb: hub: hub_port_power_cycle() allows ganged
  power-switching hubs
- [Medium] usb: hub: power_cycle_bits never cleared on disconnect,
  reset, or error
- [Medium] usb: hub: failed power-on in hub_port_power_cycle() leaves
  port unpowered
- [Medium] usb: hub: port_event() connect_change causes stale status and
  second cycle
--

commit 8127b7053b2771bdb493de2d42a94d82f033e7d7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: hub: power cycle SuperSpeed ports that a warm reset fails to recover

This commit adds hub_port_power_cycle() to cycle port power once when a
port-only warm reset fails on a SuperSpeed hub, and clears the per-port
tracking bit when hub_port_reset() succeeds.

> diff --git a/drivers/usb/core/hub.c b/drivers/usb/core/hub.c
> index a435912c2c606..0ba11a044a4fb 100644
> --- a/drivers/usb/core/hub.c
> +++ b/drivers/usb/core/hub.c
> @@ -3168,6 +3168,8 @@ static int hub_port_reset(struct usb_hub *hub, int =
port1,
> =20
>  done:
>  	if (status =3D=3D 0) {
> +		clear_bit(port1, hub->power_cycle_bits);

[Severity: Medium]
Should hub->power_cycle_bits also be cleared on disconnect, hub
reset/resume, and when powering the port off fails?

This is the only place clearing the bit.  If a failing device triggers a
power cycle and is then unplugged, power-cycle recovery stays disabled on
that port for newly attached devices until one resets cleanly on its own.

hub_port_power_cycle() also sets the bit before
usb_hub_set_port_power(..., false) succeeds and leaves it set on failure.
Clearing the bit on power-off failure and alongside hub->removed_bits in
hub_port_connect() and hub_activate() would avoid stranding the port.

[ ... ]

> @@ -5772,6 +5774,32 @@ static void port_over_current_notify(struct usb_po=
rt *port_dev)
>  	kfree(port_dev_path);
>  }
> =20
> +/*
> + * Cycling the port power takes the link through SS.Disabled back to RxD=
etect,
> + * recovering ports that a warm reset fails to bring out of SS.Inactive.=
 Do it
> + * once until the port resets successfully, not to keep cycling a broken=
 device.
> + */
> +static bool hub_port_power_cycle(struct usb_hub *hub, int port1)
> +{
> +	struct usb_port *port_dev =3D hub->ports[port1 - 1];
> +
> +	if (!hub_is_port_power_switchable(hub) ||
> +	    test_and_set_bit(port1, hub->power_cycle_bits))
> +		return false;

[Severity: Medium]
Does hub_is_port_power_switchable() also allow ganged power-switching hubs?

It tests (le16_to_cpu(hcs) & HUB_CHAR_LPSM) < HUB_CHAR_NO_LPSM, which is
true for both HUB_CHAR_COMMON_LPSM and HUB_CHAR_INDV_PORT_LPSM.  On a ganged
hub, clearing USB_PORT_FEAT_POWER can cut VBUS to active sibling ports while
only clearing port1 in hub->power_bits.

Checking for HUB_CHAR_INDV_PORT_LPSM explicitly would match the commit
message and avoid disturbing sibling ports.

> +
> +	dev_info(&port_dev->dev, "warm reset failed, cycling port power\n");
> +
> +	if (usb_hub_set_port_power(hub->hdev, hub, port1, false))
> +		return false;
> +	msleep(2 * hub_power_on_good_delay(hub));
> +
> +	if (usb_hub_set_port_power(hub->hdev, hub, port1, true))
> +		return false;

[Severity: Medium]
Can a transient failure in usb_hub_set_port_power(..., true) leave the port
permanently unpowered?

The earlier power-off call clears port1 in hub->power_bits, and a failed
power-on returns before setting it back.  Because port_dev->dev stays
runtime-PM active while hub->power_bits is 0, subsequent hub_power_on()
calls actively clear USB_PORT_FEAT_POWER and keep the port dead.

[ ... ]

> @@ -5880,10 +5908,16 @@ static void port_event(struct usb_hub *hub, int p=
ort1)
>  			dev_dbg(&port_dev->dev, "do warm reset, port only\n");
>  			err =3D hub_port_reset(hub, port1, NULL,
>  					     HUB_BH_RESET_TIME, true);
> -			if (!udev && err =3D=3D -ENOTCONN)
> +			if (!udev && err =3D=3D -ENOTCONN) {
>  				connect_change =3D 0;

[Severity: Medium]
Does this skip hub_port_power_cycle() when a warm reset finishes back in
SS.Inactive or Compliance Mode?

In hub_port_wait_reset(), hub_port_warm_reset_required() returns -ENOTCONN
just like a physical disconnect.  When !udev, hub_port_reset() exhausts its
retries and returns -ENOTCONN, hitting this branch and leaving the port
unrecovered instead of power cycling it.

> -			else if (err < 0)
> -				hub_port_disable(hub, port1, 1);
> +			} else if (err < 0) {
> +				if (hub_port_power_cycle(hub, port1) &&

[Severity: Medium]
Can a normal disconnect or hub removal fall into hub_port_power_cycle()?

When an enumerated SuperSpeed device is unplugged while runtime-suspended,
usb_port_runtime_resume() sets hub->warm_reset_bits while udev is still
non-NULL.  hub_port_reset() then returns -ENOTCONN on the empty port, which
misses (!udev && err =3D=3D -ENOTCONN) and spuriously power cycles the port.

That stalls hub_event() for 3 * hub_power_on_good_delay(hub) per
disconnected port under usb_lock_device(hdev) and latches
hub->power_cycle_bits.  Similarly, err =3D=3D -ENODEV when the hub itself is
removed also falls through to hub_port_power_cycle().

> +				    !usb_hub_port_status(hub, port1, &portstatus,
> +							 &portchange))
> +					connect_change =3D 1;
> +				else
> +					hub_port_disable(hub, port1, 1);
> +			}

[Severity: Medium]
Can setting connect_change =3D 1 here, and leaving it set on the else branc=
h,
bypass the once-per-port power-cycle limit or pass stale port status?

For a broken port whose warm reset fails with -EBUSY, connect_change =3D 1
enters hub_port_connect(), which holds hcd->address0_mutex across
PORT_INIT_TRIES retries and runs a second power cycle halfway through
without checking hub->power_cycle_bits.

On the else branch, connect_change is not cleared: if usb_hub_port_status()
fails while connect_change is 1, hub_port_connect_change() gets stale
pre-power-cycle status, and if power_cycle_bits was already set it still
reaches hub_port_connect()'s second power cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-hub-ss=
-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com?part=3D1
