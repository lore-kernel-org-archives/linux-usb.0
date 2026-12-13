Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154365;
	b=etZLZDi6/xNyIiy9sa2YUHPgqzSWW2UZcOuQbby8LFfgbiegK0F4up+IspYAiH6Bwkan
	 yTGu0SmSJhz+m5PymdbUhmbVTRauXDJ7CotrulLLaVKTvkUIidoI2fPCyM+lgn3swjdeW
	 vYPwH8Cf+3cbqpuCtZ16BQAPJfElYSQ1pzcuURNOSHO2DcuqQ7k+wZlp/XzhVo/CbZ9Tj
	 M0wpJP7r5pyelFHwgf7n5EGQG+y6n8jG/M7LhjsFc/RViucxtzw+E5B+nP/woGLqoZ/eX
	 NatYlUeIHH6npBJ85MAD7/jiHkJnzrdkNvL5KBpC5cjFpysBsrgvdESPoiLRmcpuYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154365;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R14yN6gXpDa2HPkLBRLUbemo1teG4W7a7MGixjgehkU=;
	b=4wrKr0QLgf3maZ/pZjxYIaK6AK5Fwn821m0iiYyLTBb5thYAnX9j1Sp3pj5X7mX5Uf8w
	 fvqKLDmhT5DFNyFTviiQjGIS3cLN6d5sGEBmqmHnTXtWroJlOvZGgxilP97tDHPT87UqU
	 hx8Z/9aWLUX8KWqEAWA+kbjIKF9QQo4XVD2hmZTGTgwOXnNLEFhCmraSoGLWbC9/hVIcV
	 PHWOD4qNo1eiLTjer4yAEcH8xkCDzA3lckZN6z8sLpdXE2LgdcVE+MSWRUdRcdVVcpMZ0
	 Soo+aFPrbu9Lvgeo4jvaZt8SjwjT76NN7bk5XDROgi+8Z20cbk/g5KILlDm/6Y3hqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPvkTsiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99B6606A31D;
	Sun, 13 Dec 2026 09:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPvkTsiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A951F00936;
	Sun, 13 Dec 2026 09:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154365;
	bh=R14yN6gXpDa2HPkLBRLUbemo1teG4W7a7MGixjgehkU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aPvkTsiWo6jrdUlueUjawg4BV7gUQ4XOoBO9O1DZo+93NP6gEm/0Ff9U1XU8TX0r0
	 B+NYBAJ6wy+mRsoiY3zd29ZO0cfwaKk6t/DiuazPgHS/D5MZl7wPebWymWTbH0YY9g
	 0SiGSsTMh+A7NhLXD1e7kuMNP9mzgFHrk4fhjeBw0I9uvkSLy+bzJhRDxG7eNjd63c
	 RnAKkDdIz+Z++SEY8kNAzeT1KYKZ62gYbg8EFTV6xjBUyFtQrhHqhec1Yj4UMwAIvx
	 0qfKfdtcpJLhWM2a4WK53Auzwt0oMfOZvKb6emCJfZvF8diwT3ogbNJ30Qz0TkDlvP
	 8jbTfSqISaTyg==
Message-ID: <sashiko-outbox-266570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] usb: typec: tcpm: Support BC1.2 charger detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-9-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-9-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:32:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: typec: tcpm: tcpm_finish_bc12() early return strands
  USB_ROLE_NONE
- [Medium] usb: typec: tcpm: tcpm_finish_bc12() leaves non-DCP bc12_type
  stale on PD
- [Medium] usb: typec: tcpm: stop_bc12() error/UNKNOWN forces 500 mA
  limit
- [Medium] usb: typec: tcpm: synchronous tcpm_finish_bc12() stalls PD
  Request response
- [Low] usb: typec: tcpm: tcpm_snk_attach() skips stop_bc12() on 0 ms
  return
- [Low] usb: typec: tcpm: unmarked data race on port->registered in
  tcpm_snk_attach()
--

commit 49704156eb36684c543c5a7d22b9b723e580e97e
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: typec: tcpm: Support BC1.2 charger detection

This commit adds optional start_bc12 and stop_bc12 callbacks to struct
tcpc_dev so TCPM can run BC1.2 charger detection when attaching as a sink
with default Rp, holding off the USB device role until detection finishes
or PD takes over.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index b95946d421627..8802d8f25008f 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -5185,8 +5197,68 @@ static void tcpm_partner_source_caps_reset(struct =
tcpm_port *port)
>  	port->spr_avs_data.active =3D false;
>  }
> =20
> +static int tcpm_stop_bc12(struct tcpm_port *port)
> +{
> +	if (!port->bc12_running)
> +		return 0;
> +
> +	port->bc12_running =3D false;
> +
> +	return port->tcpc->stop_bc12(port->tcpc);
> +}
> +
> +static void tcpm_finish_bc12(struct tcpm_port *port, bool use_result)
> +{
> +	int type, ret;
> +	u32 ma;
> +
> +	if (!port->bc12_running &&
> +	    (use_result || port->bc12_type !=3D POWER_SUPPLY_USB_TYPE_DCP))
> +		return;

[Severity: Medium]
Can this early return leave port->bc12_type stale when PD takes over
after BC1.2 finishes with a non-DCP result?

If tcpm_bc12_work() completes with CDP or SDP before Source_Capabilities
arrive, SNK_NEGOTIATE_CAPABILITIES calls tcpm_finish_bc12(port, false)
with port->bc12_running already false.  Because port->bc12_type is not
POWER_SUPPLY_USB_TYPE_DCP, this returns before clearing port->bc12_type
to POWER_SUPPLY_USB_TYPE_UNKNOWN.

On a later PD hard reset (SNK_HARD_RESET_SINK_ON) or power role swap
back to sink (SNK_DISCOVERY), tcpm_get_current_limit() then reads the
stale port->bc12_type and returns 1500 mA or 500 mA instead of falling
back to default Rp handling.

> +
> +	type =3D tcpm_stop_bc12(port);
> +	if (!port->attached || !port->vbus_present ||
> +	    port->pwr_role !=3D TYPEC_SINK || port->data_role !=3D TYPEC_DEVICE=
 ||
> +	    tcpm_port_is_disconnected(port))
> +		return;

[Severity: Medium]
Can returning early on !port->vbus_present or tcpm_port_is_disconnected()
after tcpm_stop_bc12() leave the USB role permanently stuck at
USB_ROLE_NONE?

During a sink hard reset, _tcpm_pd_vbus_off() clears port->vbus_present
without detaching the port.  If tcpm_bc12_work() fires during
SNK_HARD_RESET_WAIT_VBUS, tcpm_stop_bc12() clears port->bc12_running and
this returns before calling tcpm_mux_set() with USB_ROLE_DEVICE.

When VBUS returns, the recovery path through SNK_HARD_RESET_SINK_ON and
SNK_STARTUP does not call tcpm_set_roles() or tcpm_mux_set(), and a
later tcpm_finish_bc12(port, false) returns early since bc12_running is
already false, stranding USB data until cable unplug.

Similarly, if Source_Capabilities arrive without VBUS after DCP was
detected, this early return leaves port->bc12_type stuck at DCP.  And if
VBUS collapses and recovers during a hard reset before bc12_work expires,
BC1.2 detection is never aborted across the VBUS drop.

> +
> +	if (use_result && !port->pd_capable) {
> +		port->bc12_type =3D type > 0 ? type : POWER_SUPPLY_USB_TYPE_C;
> +		port->usb_type =3D port->bc12_type;

[Severity: Medium]
Does storing POWER_SUPPLY_USB_TYPE_C in port->bc12_type when stop_bc12()
returns UNKNOWN or a negative error force a 500 mA current limit?

In tcpm_get_current_limit(), any port->bc12_type other than
POWER_SUPPLY_USB_TYPE_UNKNOWN returns 500 mA, which bypasses
port->tcpc->get_current_limit() and the 0 mA fallback for default Rp.
Negative errors from stop_bc12() are also silently ignored before
tcpm_mux_set() enables USB_ROLE_DEVICE.

Leaving port->bc12_type as POWER_SUPPLY_USB_TYPE_UNKNOWN when type <=3D 0
while still setting port->usb_type to POWER_SUPPLY_USB_TYPE_C would
preserve the fallback path.

[ ... ]

> @@ -5266,10 +5341,23 @@ static int tcpm_snk_attach(struct tcpm_port *port)
> =20
>  	tcpm_enable_auto_vbus_discharge(port, true);
> =20
> -	ret =3D tcpm_set_roles(port, true, TYPEC_STATE_USB,
> -			     TYPEC_SINK, tcpm_data_role_for_sink(port));
> -	if (ret < 0)
> +	cc =3D port->polarity =3D=3D TYPEC_POLARITY_CC1 ? port->cc1 : port->cc2;
> +	if (port->registered && port->tcpc->start_bc12 &&
> +	    data =3D=3D TYPEC_DEVICE && cc =3D=3D TYPEC_CC_RP_DEF) {
> +		bc12_ms =3D port->tcpc->start_bc12(port->tcpc);
> +		port->bc12_running =3D bc12_ms > 0;
> +	}

[Severity: Low]
Should this check bc12_ms >=3D 0 to match the @start_bc12 contract in
include/linux/usb/tcpm.h?

The kernel-doc states that start_bc12() returns the wait time in ms or a
negative error, so a driver returning 0 would leave port->bc12_running
false and never have stop_bc12() called to read the result or restore
the USB data path.  If 0 is meant to indicate that detection was not
started, the @start_bc12 comment should document that.

[ ... ]

> @@ -5925,6 +6013,7 @@ static void run_state_machine(struct tcpm_port *por=
t)
>  				       port->timings.sink_wait_cap_time);
>  		break;
>  	case SNK_NEGOTIATE_CAPABILITIES:
> +		tcpm_finish_bc12(port, false);
>  		port->pd_capable =3D true;
>  		tcpm_set_partner_usb_comm_capable(port,
>  						  !!(port->source_caps[0] & PDO_FIXED_USB_COMM));

[Severity: Medium]
Can calling tcpm_finish_bc12() synchronously here stall the PD Request
past the USB PD response deadline?

tcpm_finish_bc12() runs stop_bc12() and tcpm_mux_set() under port->lock
on the single-threaded SCHED_FIFO port->wq, and tcpm_bc12_work() does
the same while blocking tcpm_pd_rx_handler().  usb_role_switch_set_role()
can sleep for tens to hundreds of milliseconds (for example
intel_xhci_usb_set_role() polls for hundreds of milliseconds), which
exceeds the 15 ms tReceiverResponse / 24-30 ms tSenderResponse budget
and causes PD sources to trigger hard resets.

Since BC1.2 uses D+/D- while PD uses CC, stopping BC1.2 and reconnecting
the USB role switch could be deferred to SNK_READY or offloaded from the
PD response path.

[ ... ]

> @@ -9048,6 +9142,10 @@ void tcpm_unregister_port(struct tcpm_port *port)
>  	int i;
> =20
>  	port->registered =3D false;
> +	mutex_lock(&port->lock);
> +	tcpm_stop_bc12(port);
> +	mutex_unlock(&port->lock);
> +	kthread_cancel_delayed_work_sync(&port->bc12_work);

[Severity: Low]
Does the new read of port->registered in tcpm_snk_attach() introduce a
data race with port->registered =3D false here?

tcpm_snk_attach() reads port->registered under port->lock, while
tcpm_unregister_port() clears it as a plain store right before acquiring
port->lock.  Moving the store inside port->lock (and pairing with
WRITE_ONCE()/READ_ONCE() for the timer handlers) would avoid the
unmarked data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D9
