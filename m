Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182006;
	b=OQuGl0yc5SeNI2uIMz6TxdJ8KxyvdSTpeYr5jHk5vXtTLodps1NSvHZyTswxCevYJGd4
	 6fc7DJb5EO0nFxUzlNbvQ0e0A90Vfa/X1ZGtnOUwbtlLo95Ah3adkkZgA5fqHD/78NSYG
	 h8zUYYt2F2jsIEoAC5TtjFBymGySbvXMH8byxGJjVLC5Dqz0Y7Yqy2pfBioviipcRcmib
	 jHJS5PUL43CiXbw0wtN5g9cO8bUUt0sgm51PMMYjavux+2ZNy5l39wQNtBVSp4xoUsU2r
	 kCtJUJuRd2GIN2QEk1sBjB+yEoJEU0oo9YDoPK8RJ0k3yuX2MlEKvcsa/p/Q71IyNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VAWMYCSJT/3I/kPNFggvdx9fzjPNbRWxf6DyFBAw0jQ=;
	b=owa+auxzVS6tdHTtJn75WMxVBm7WP/HvhsiOpIxPH0D+CyiLEt/x3pdjeVBH+pyZJ5fP
	 vqEPTRa0dhZE1hC7HlbS09jgOVzvOY6Klr/ehvE5/ZRLsQ4kNjhuMTbG9Zao+QHprpP7i
	 o1UMiVo7WOm0UcO/yCbEV7Dng9Bg02SbwnCfaxlybGNLOHH5P+Mx8ZB/QLg77tzqOtKAV
	 +0xmvDqADouCJT0CXi7EF9K8F1XN1oE30qxUDgKO63ogWhvAcdBmot1AF9LBfMxv5Jn2Y
	 prd3/sDoVHSmH0407yLygW6AEV7vysYVkdDcoZAPjTAZTvI82XEe4ndG9VUXKiFjX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dp+hdFm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE10606A31D;
	Sun, 13 Dec 2026 17:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dp+hdFm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7997A1F00936;
	Sun, 13 Dec 2026 17:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182005;
	bh=VAWMYCSJT/3I/kPNFggvdx9fzjPNbRWxf6DyFBAw0jQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dp+hdFm8nGj41liKKJJ4fqeQmaCZt2lJ46asBk1JMsHEIrhc6B/x73Qpcq9vsJiTo
	 m4yYWxCeSLx6iEEttG6ucoidrhsHPHdS/IZaZJ962V1Gi8HdwrADdLVtpy0jMsetjK
	 UYmmcceK3D/f0JUQopM3+l9Ek0kpRKHYxdDIVtaWd1oosBc7BLFmkhp+LGODf8GJHl
	 82qritLHY++Id89pFNNzaAT9OoGZarp0Kp/Fs4SZc2QQ5mKZ84Rx3xdFpEpNqBZdBP
	 BYyRXLSt8gScU2YG1VSra2a5mkMGmGZTIhccif4mHSATP1DHvPwroFINkq1T4ISkKm
	 xdY9VrWvzZQdQ==
Message-ID: <sashiko-outbox-267048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/12] usb: typec: tcpm: Support BC1.2 charger
 detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-10-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-10-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:13:25 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] usb: typec: tcpm: deferred bc12_work breaks PD PR_SWAP,
  FR_SWAP, and DR_SWAP
- [Medium] usb: typec: tcpm: SNK_READY can requeue bc12_work during
  tcpm_unregister_port()
- [Medium] usb: typec: tcpm: tcpm_bc12_work() can stall PD negotiation
  on RT port->wq
- [Medium] usb: typec: tcpm: tcpm_finish_bc12() runs with VBUS off
  during Hard Reset
- [Medium] usb: typec: tcpm: tcpm_finish_bc12() strands USB_ROLE_NONE on
  transient CC open
- [Medium] usb: typec: tcpm: non-DCP port->bc12_type stays stale after
  PD takeover
- [Low] usb: typec: tcpm: unmarked port->registered write races with
  tcpm_snk_attach()
--

commit 09a576a611d093a3ec673c8e5b120e8eeb310a54
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: typec: tcpm: Support BC1.2 charger detection

This commit adds optional start_bc12 and stop_bc12 callbacks to struct
tcpc_dev so TCPM can run BC1.2 charger detection when attaching as a sink
with default Rp, holding off USB device data until detection completes or
PD takes over.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index b95946d421627..4fcd138496fba 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -5185,8 +5197,83 @@ static void tcpm_partner_source_caps_reset(struct =
tcpm_port *port)

[ ... ]

> +	if (port->pd_capable) {
> +		port->bc12_type =3D POWER_SUPPLY_USB_TYPE_UNKNOWN;
> +	} else if (was_running) {
> +		/* Unknown or failed: keep the default Rp current handling */
> +		port->bc12_type =3D type > 0 ? type : POWER_SUPPLY_USB_TYPE_UNKNOWN;
> +		port->usb_type =3D type > 0 ? type : POWER_SUPPLY_USB_TYPE_C;
> +		if (port->vbus_charge) {
> +			ma =3D tcpm_get_current_limit(port);
> +			if (port->slow_charger_loop && port->state !=3D SNK_READY)
> +				ma =3D min_t(u32, ma, PD_P_SNK_STDBY_MW / 5);
> +			tcpm_set_current_limit(port, ma, 5000);
> +		} else {
> +			power_supply_changed(port->psy);
> +		}
> +	}

[Severity: Medium]
Can tcpm_finish_bc12() consume a BC1.2 result and set a 5 V current limit
while VBUS is off during a Hard Reset?

If a Sink Hard Reset happens before Source_Capabilities is received,
port->pd_capable is still false.  SNK_HARD_RESET_SINK_OFF only calls
tcpm_set_charge(port, false) when port->pd_capable is true, so
port->vbus_charge stays true while _tcpm_pd_vbus_off() drops
port->vbus_present to false and enters SNK_HARD_RESET_WAIT_VBUS.

When bc12_work fires in SNK_HARD_RESET_WAIT_VBUS, tcpm_finish_bc12() checks
neither port->vbus_present nor Hard Reset states.  It reads the unpowered
BC1.2 detector, sets a 5000 mV current limit, and enables USB_ROLE_DEVICE
while VBUS is at 0 V.

> +
> +	if (port->bc12_type =3D=3D POWER_SUPPLY_USB_TYPE_DCP || !port->attached=
 ||
> +	    port->pwr_role !=3D TYPEC_SINK || port->data_role !=3D TYPEC_DEVICE=
 ||
> +	    tcpm_port_is_disconnected(port))
> +		return;
> +
> +	ret =3D tcpm_mux_set(port, TYPEC_STATE_USB, USB_ROLE_DEVICE,
> +			   typec_get_orientation(port->typec_port));

[Severity: Medium]
Can a transient CC open leave USB data stuck at USB_ROLE_NONE for the rest
of the attachment?

tcpm_stop_bc12() clears port->bc12_running before tcpm_finish_bc12() checks
tcpm_port_is_disconnected(port).  If bc12_work runs while CC is transiently
open in SNK_DISCOVERY_DEBOUNCE, or while port->auto_vbus_discharge_enabled
is true in _tcpm_cc_change(), tcpm_finish_bc12() returns early without
calling tcpm_mux_set().

When CC recovers without detaching, nothing calls tcpm_set_roles() or
tcpm_mux_set() again, so USB_ROLE_DEVICE stays disabled until physical
unplug.

> +static void tcpm_bc12_work(struct kthread_work *work)
> +{
> +	struct tcpm_port *port =3D container_of(work, struct tcpm_port, bc12_wo=
rk.work);
> +
> +	guard(mutex)(&port->lock);
> +
> +	/*
> +	 * With a PD source, wait for the contract: switching the USB role can
> +	 * take longer than PD allows for a response. SNK_READY requeues this.
> +	 */
> +	if (port->pd_capable && port->state !=3D SNK_READY)
> +		return;
> +
> +	tcpm_finish_bc12(port);
> +}

[Severity: Medium]
Can tcpm_bc12_work() still stall PD negotiation on port->wq before
port->pd_capable is set?

When PD_DATA_SOURCE_CAP arrives in SNK_WAIT_CAPABILITIES,
tcpm_pd_data_request() transitions to SNK_NEGOTIATE_CAPABILITIES and queues
port->state_machine, but port->pd_capable is not set until
run_state_machine() runs SNK_NEGOTIATE_CAPABILITIES.

If bc12_work expires and queues ahead of port->state_machine (or fires
during SNK_WAIT_CAPABILITIES), tcpm_bc12_work() sees port->pd_capable as
false and runs stop_bc12() and usb_role_switch_set_role() synchronously
under port->lock on the single-threaded RT worker.  That can delay the PD
Request past the source's tSenderResponse timeout and trigger a Hard Reset,
while also taking the non-PD branch in tcpm_finish_bc12().

[ ... ]

> @@ -5266,10 +5356,26 @@ static int tcpm_snk_attach(struct tcpm_port *port)
> =20
>  	tcpm_enable_auto_vbus_discharge(port, true);
> =20
> -	ret =3D tcpm_set_roles(port, true, TYPEC_STATE_USB,
> -			     TYPEC_SINK, tcpm_data_role_for_sink(port));
> -	if (ret < 0)
> +	cc =3D port->polarity =3D=3D TYPEC_POLARITY_CC1 ? port->cc1 : port->cc2;
> +	if (READ_ONCE(port->registered) && port->tcpc->start_bc12 &&
> +	    data =3D=3D TYPEC_DEVICE && cc =3D=3D TYPEC_CC_RP_DEF) {

[Severity: Low]
Does READ_ONCE(port->registered) here form a data race with the plain
port->registered =3D false store in tcpm_unregister_port()?

tcpm_snk_attach() runs under port->lock, while tcpm_unregister_port()
clears port->registered outside port->lock.  Using
WRITE_ONCE(port->registered, false) in tcpm_unregister_port() would avoid
a KCSAN data race.

[ ... ]

> @@ -6040,6 +6146,11 @@ static void run_state_machine(struct tcpm_port *po=
rt)
>  		if (port->pd_capable && port->source_caps[0] & PDO_FIXED_DUAL_ROLE)
>  			mod_enable_frs_delayed_work(port, 0);
>  		tcpm_aug_supply_req_complete(port, port->aug_supply_req_status);
> +		/* BC1.2 detection waits for the end of a PD negotiation */
> +		if (port->pd_capable &&
> +		    (port->bc12_running ||
> +		     port->bc12_type =3D=3D POWER_SUPPLY_USB_TYPE_DCP))
> +			kthread_mod_delayed_work(port->wq, &port->bc12_work, 0);

[Severity: Medium]
What happens if a PD PR_SWAP, FR_SWAP, or DR_SWAP moves port->state out of
SNK_READY before the deferred bc12_work runs?

kthread_mod_delayed_work() appends bc12_work to the tail of port->wq, so
port->upcoming_state (processed immediately below in SNK_READY) or an
already-queued swap message can leave SNK_READY first.  When
tcpm_bc12_work() then runs, it returns early because port->state is no
longer SNK_READY.

On a sink-to-source PR_SWAP or FR_SWAP, neither tcpm_set_pwr_role() nor
SRC_READY stops BC1.2 or restores USB_ROLE_DEVICE, leaving BC1.2 active on
the data lines and a DRD port stuck at USB_ROLE_NONE until detach.

On a device-to-host DR_SWAP, DR_SWAP_CHANGE_DR calls tcpm_set_roles() with
TYPEC_HOST while port->bc12_running is still true.  tcpm_set_roles() only
masks USB_ROLE_DEVICE, so USB_ROLE_HOST is enabled while BC1.2 still owns
D+/D-, and a later stop_bc12() in SNK_READY skips tcpm_mux_set() because
port->data_role is no longer TYPEC_DEVICE.

[Severity: Medium]
Does a non-DCP port->bc12_type stay stale after PD takes over?

If BC1.2 finishes with POWER_SUPPLY_USB_TYPE_CDP or
POWER_SUPPLY_USB_TYPE_SDP before Source_Capabilities arrives,
port->bc12_running is already false.  Both this check in SNK_READY and the
data_off check in tcpm_finish_bc12() only cover bc12_running or DCP, so
port->bc12_type is never cleared to POWER_SUPPLY_USB_TYPE_UNKNOWN.

On a later transition that calls tcpm_get_current_limit() without
tcpm_reset_port(), such as SNK_HARD_RESET_SINK_ON or SNK_DISCOVERY after a
PR_SWAP, TYPEC_CC_RP_DEF will return the stale 1500 mA or 500 mA BC1.2
limit instead of default Rp handling.

[ ... ]

> @@ -9048,6 +9164,10 @@ void tcpm_unregister_port(struct tcpm_port *port)
>  	int i;
> =20
>  	port->registered =3D false;
> +	mutex_lock(&port->lock);
> +	tcpm_stop_bc12(port);
> +	mutex_unlock(&port->lock);
> +	kthread_cancel_delayed_work_sync(&port->bc12_work);

[Severity: Medium]
Can a queued SNK_READY transition requeue bc12_work during
kthread_destroy_worker()?

If BC1.2 already completed as POWER_SUPPLY_USB_TYPE_DCP, tcpm_stop_bc12()
is a no-op and leaves port->bc12_type set to DCP.  SNK_READY does not check
port->registered, so an already-queued state_machine work can requeue
bc12_work behind kthread_flush_worker()'s barrier:

tcpm_unregister_port()          port->wq
----------------------          --------
port->registered =3D false
tcpm_stop_bc12()  /* no-op */
kthread_cancel_delayed_work_sync(...)
kthread_destroy_worker()
  kthread_flush_worker()
                                tcpm_state_machine_work()
                                  SNK_READY:
                                    kthread_mod_delayed_work(&bc12_work, 0)
                                      /* queued behind flush barrier */
  kthread_stop()
  WARN_ON(!list_empty(...))       <-- bc12_work still linked
  kfree(worker)                   <-- dangling link in bc12_work

Clearing port->bc12_type under port->lock here and checking
READ_ONCE(port->registered) before queuing bc12_work in SNK_READY would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D10
