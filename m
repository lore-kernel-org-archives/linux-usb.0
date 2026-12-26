Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293731;
	b=QAZjsuApuEjoI398qmZ1XvdCVi4z5/88v3b3ElRrsge/c86ZVLhSjBjKUqp0JugfuIkm
	 88wz63Z01n/szgiIbNvKsvRb7hMcot1akRLzyesokS6Dam61p+ed0OsF9xdxOTx30kdyv
	 Ab4ssFMlN3gztId1tz1PUPKR/DwskU2Sxp5LOWTenwfluCvB/7qgLn8BIZPWCdfQk+iKa
	 v52dfkP0kPaaivhZjlNKttAJrgWwBxIHUzL7hYyIOlLcfnV24NN86wkm6zbxQ63UWfkP6
	 sqyy4uAbG6Wp9OhlozoQM1QcRsDGQsZLPQsgjTMxf9ZRF+B2qdjzhIRdn3uxlmxay7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N3n/N6gYzPnL7zL5wJOCARqSrvBdhcTCaHhMOB7yyN8=;
	b=PmEhjhBit16J9HnFnLsJvevlw2N5yZqNfaJHka6V+dOvVmDzIdAOFn4e13tCwHN1GFPG
	 E6uKLzPei40tHnk2sdtFuFQcqnKb4n8NF++rLrFeIn+sTQ/RJd5HL3MqRyG2HH1+ptPGR
	 iWklU0s4nwVxLrCVJs7BVFOX42bKQJd+PUgZJidvtPi0lzpWhbsDYTQ1H2dgbWVMqjd84
	 15TeIIFeo+LyLkR0Xe0QsmfGidOcH00mqpU1cTYIA+LQJg7f6IW70+t5yfF9E+hcab5Ak
	 50kbdCQbk2FI0dr0+/Bvc/8rBDK5MEFz4FWBm2cT1EIunvEwzWgJy1lOwPw8z2iJmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVs5n96o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4A0606A31A;
	Sat, 26 Dec 2026 14:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZVs5n96o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD991F000D9;
	Sat, 26 Dec 2026 14:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293731;
	bh=N3n/N6gYzPnL7zL5wJOCARqSrvBdhcTCaHhMOB7yyN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZVs5n96ocaqMhC0tPP9q0jF8Yz3r59CuK9jo/8bKsAHUjOWESVR7JtRsTgyubmkog
	 oN3C3iA16Xo+3W4OQ+COzgPqD46K4wT8lY3gcMI5vAH8kSJ+U1UPuBlmbw+wSxPKry
	 gNQom/lzQc0XabqtQ4YYiLpd3VvX0/uZcZrn0R1PrDmoe1eTgv9v4x1y4ln4whDyRY
	 Y2+2A2fZh7gycj1fWvDyIpyhJNjsghmoClQpsQ+7NG6pMWER8p5lxloVGDwQmipHkR
	 3LeR9X2FPKbRi269xkLFmXTRGup5pjD45m/3Mvj3eamWRxycRnblrMYDyM7lwdYLt4
	 kliWcCPdNPg5g==
Message-ID: <sashiko-outbox-289008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/35] usb: typec: Handle retimers in
 typec_set_mode()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-13-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-13-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:02:11 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: typec: ucsi_handle_connector_change() sets mode before
  orientation
- [Medium] usb: typec: ucsi_itepd retimer state desynced by
  typec_set_mode()
- [Medium] usb: typec: typec_set_mode() clobbers pmic_glink_altmode
  retimer state
- [Medium] usb: typec: typec_set_mode() races with
  typec_altmode_notify() on retimer
- [Medium] usb: typec: typec_set_mode() skips mux on retimer
  -EOPNOTSUPP/-EINVAL
- [Medium] usb: typec: disconnect paths set SAFE mode before resetting
  orientation
--

commit c445a770f12afd241a839956f996eb48ca725b7c
Author: Dmitry Baryshkov <lumag@kernel.org>

usb: typec: Handle retimers in typec_set_mode()

This commit updates typec_set_mode() to configure port->retimer via
typec_retimer_set() before calling typec_mux_set().

> diff --git a/drivers/usb/typec/class.c b/drivers/usb/typec/class.c
> index f95418d020b58..ee7eca8a1a5ae 100644
> --- a/drivers/usb/typec/class.c
> +++ b/drivers/usb/typec/class.c
> @@ -2500,14 +2500,21 @@ EXPORT_SYMBOL_GPL(typec_get_orientation);
>   * @mode: Accessory Mode, USB Operation or Safe State
>   *
>   * Configure @port for Accessory Mode @mode. This function will configur=
e the
> - * muxes needed for @mode.
> + * muxes and retimers needed for @mode.
>   */
>  int typec_set_mode(struct typec_port *port, int mode)
>  {
> +	struct typec_retimer_state retimer_state =3D { };
>  	struct typec_mux_state state =3D { };
> +	int ret;
> =20
> +	retimer_state.mode =3D mode;
>  	state.mode =3D mode;
> =20
> +	ret =3D typec_retimer_set(port->retimer, &retimer_state);

[Severity: High]
Does calling typec_retimer_set() here break reversed-orientation USB3
detection on UCSI v2.0+ ports with a ps883x retimer?

In ucsi_handle_connector_change(), ucsi_partner_change() calls
typec_set_mode(con->port, TYPEC_STATE_USB) before ucsi_orientation()
updates the cable orientation.  ps883x_set() then brings the retimer out
of reset in normal orientation and clears retimer->in_reset.  When
ucsi_orientation() runs next, ps883x_sw_set() only toggles
CONN_STATUS_0_ORIENTATION_REVERSED in place without going through the
disconnected state and 30ms settling period.

Calling ucsi_orientation() before ucsi_partner_change() in
ucsi_handle_connector_change() would avoid configuring the retimer with a
stale orientation.

[Severity: Medium]
Can disconnect paths that call typec_set_mode(..., TYPEC_STATE_SAFE)
before resetting orientation leave a ps883x retimer powered on?

ps883x_set() only asserts reset and disables regulators on
TYPEC_STATE_SAFE when retimer->orientation =3D=3D TYPEC_ORIENTATION_NONE.
However, husb320_disconnect() and cd321x_update_work() set
TYPEC_STATE_SAFE before resetting orientation to TYPEC_ORIENTATION_NONE,
and ucsi_check_connection() calls ucsi_unregister_partner() without
calling ucsi_orientation().

This leaves the retimer powered with retimer->in_reset false, causing
continuous idle power draw and skipping the disconnect-clear sequence on
the next plug-in.

[Severity: Medium]
Will this desynchronize ucsi_itepd's cached retimer state?

itepd_ports_init() and ucsi_register_port() acquire the same retimer
handle for each connector.  In ucsi_handle_connector_change(),
ucsi_itepd_connector_status() runs first and calls
itepd_port_set_state(port, TYPEC_STATE_USB, NULL) for any non-altmode
partner, caching port->mode =3D TYPEC_STATE_USB.

For Debug or Audio accessories, ucsi_partner_change() then calls
typec_set_mode() with TYPEC_MODE_DEBUG or TYPEC_MODE_AUDIO, putting the
retimer into reset or safe state behind ucsi_itepd's back.  Because
itepd_port_set_state() returns early when !dp_data && mode =3D=3D port->mod=
e,
a later transition back to TYPEC_STATE_USB (such as entering a non-DP
altmode) skips reprogramming and leaves the retimer disabled.  On normal
USB attach and disconnect, both drivers also program the retimer
back-to-back.

[Severity: Medium]
Could this break USB4 and race with pmic_glink_altmode on Qualcomm
platforms until the separate altmode driver is removed?

At this commit, pmic_glink_add_aux_device() still gives pmic_glink.ucsi
and pmic_glink.altmode the same connector fwnodes, so both acquire the
same retimer handle.  On USB4 connections (where PARTNER_FLAG_ALT_MODE is
unset), ucsi_partner_change() now calls
typec_set_mode(con->port, TYPEC_STATE_USB), overwriting the USB4 state
programmed by pmic_glink_altmode_enable_usb4() back to USB 3.1, and
ucsi_handle_connector_change() races with pmic_glink_altmode_worker() on
the shared retimer.

This is resolved later in the series by commits "usb: typec: ucsi:
configure the port for USB4", "usb: typec: ucsi: glink: merge
pmic_glink_altmode driver", and "soc: qcom: pmic-glink: drop separate
altmode driver support", but it breaks bisectability across the
intermediate commits.

[Severity: Medium]
Can typec_set_mode() race with typec_altmode_notify() and leave the
retimer and its downstream PHY mux in conflicting modes?

typec_register_port() and typec_port_register_altmode() bind the same
retimer handle, and there is no shared port-level lock between con->wq
and altmode workers on system_wq.  On disconnect,
ucsi_unregister_partner() calls typec_set_mode(con->port, TYPEC_STATE_SAFE)
before ucsi_unregister_altmodes() cancels active DP or TBT work, while
ps883x_retimer_set(), nb7vpq904m_retimer_set(), and ptn36502_retimer_set()
all release their internal mutex before calling typec_mux_set():

CPU0 (system_wq)                  CPU1 (con->wq)
ucsi_displayport_work()
  typec_altmode_notify()
    ps883x_retimer_set(DP)
      lock(&retimer->lock)
      ps883x_set(DP)
      unlock(&retimer->lock)
                                  ucsi_unregister_partner()
                                    typec_set_mode(SAFE)
                                      ps883x_retimer_set(SAFE)
                                        lock(&retimer->lock)
                                        ps883x_set(SAFE)
                                        unlock(&retimer->lock)
                                        typec_mux_set(SAFE)
      typec_mux_set(DP)           <-- PHY mux left in DP, retimer in SAFE

This leaves the retimer in safe state while the downstream PHY mux is
configured for DP, breaking port operation until replug.

> +	if (ret)
> +		return ret;
> +
>  	return typec_mux_set(port->mux, &state);

[Severity: Medium]
Should an unsupported mode from port->retimer prevent typec_mux_set()
from configuring port->mux?

Unlike typec_mux_set(), which ignores -EOPNOTSUPP so one switch does not
block other switches on the port, typec_retimer_set() propagates all
errors directly.  Callers like tusb320_typec_irq_handler() pass
TYPEC_MODE_USB2 (and anx7411_set_mux() passes TYPEC_MODE_USB3) with
alt =3D=3D NULL, which causes nb7vpq904m_set() and ptn36502_set() to return
-EINVAL, while ps883x_set() returns -EOPNOTSUPP for TYPEC_MODE_USB4 when
disable_usb4 is set.

On ports combining a retimer and a mux (such as nb7vpq904m with fsa4480),
typec_set_mode() now aborts before configuring port->mux.  Ignoring
-EOPNOTSUPP in typec_retimer_set() (matching typec_mux_set()) and
returning -EOPNOTSUPP or handling TYPEC_MODE_USB2/USB3 in the retimer
drivers would preserve mux configuration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D13
