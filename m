Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865349;
	b=vDvn0aj0LXLiP5sjd6I6yJHSgo0ZaRK49TNE8yeRe/j5c9b8PzPG9KuRZ7rLQnEnDyo5
	 D4y0IE4bF/brOjkUE7De+hvub6byA5adN/UdXrbiopEZtM8QcH157utNPmtJJlG2pQn6Z
	 x5rt5nvpzFk97lU5AoUMFheTaP4E+2PkEcwbzpS+pKcM1BDBrxOlgfhMlYftZsRyJIauo
	 P/z+QJbiipcwCcEyxJw9VQMesxl3OuA6Pa+Fn+rGmcoBg5S4bFL9QLMegoTQ2qSJR2U7B
	 EZt1P1LtRnZdRp2W0pw2tsnrsGa8ox4sTrPkX5ZwSJA+S/BbxI06akmB0p9TqbzDoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uVQziypTKqQbn422wvUKWDeNtjpcjE2WFc5O3qOTv9c=;
	b=XyPvV9Nf8sNKcjz4HFtwTlVcT1VA8BgV0Gn0GmW9x2ALuh7cWxg2G29W8Zyni8Lsv4fN
	 8SlAAw7sS2NJ7c+OtGCZtY/8xl44PaCDXEZTue3erFRcJ2zSWk0/hB21kkAY3Yb6A+zSn
	 y6WeMrSikp/37OWe6JwH4O8m1DTQJwO7r6Z67pQ5bDPLPJ4/ZdaEipt/MLZslP5gC1Bw9
	 Gfh8RMSYb2nIO5shwq33iVv3Y8X3IfN+V7uQ+MISJfSyb5buPu65/4pmD2JV39P+SM+92
	 PvYrczDaveORVVqdxQQAxgkiftUgs+NOHYsAslPNZECN7MlbMUHnEw98rKRnqJV0UWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeRPCbUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFC8606A336
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeRPCbUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E787F1F000DA;
	Mon, 21 Dec 2026 15:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865349;
	bh=uVQziypTKqQbn422wvUKWDeNtjpcjE2WFc5O3qOTv9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NeRPCbUlrgWuYXmHczLsORgLkLhUCqtcyH3LCi9rhFwuhVcAa/oUADwbrnra97Xvw
	 ZSq+BdJ4fxvxd0l/fvAHDyqdC5GhLHtK+bEE0q29BfU5K/uLL+VTrehH7lfoCyhArf
	 PfAXQaIEOwMJdqAIxHaTqIq3dteFoTLCjGv1+C+mOOqk7DtZpbxUAGVV48zbym+LTV
	 T2l/KazPyMz9lKPk3gcDyLMD47roYhSXIPO656A5ozUR0XeShR6sEsdsaUKs0j/Ody
	 Xyi2xnDTIliLntu4shu/Ig2wMkOmC5LX/8a+Y47/fXcgudbXPIs2G2OhJUuUOd/xg9
	 ZpAc4DBzhAKaA==
Message-ID: <sashiko-outbox-281851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH usb v6 2/2] usb: typec: tcpm: fix SOP' Soft Reset
 response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_C40B20D26911A5A375BD2D9E650A064E0A07@qq.com>
References: <tencent_210C2814C2409CD3CC4A40EB515BE8CBAF08@qq.com>
 <tencent_C40B20D26911A5A375BD2D9E650A064E0A07@qq.com>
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
Date: Mon, 21 Dec 2026 15:02:28 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: typec: tcpm: repeated SOP' Soft Reset stalls VDM
  discovery
- [Medium] usb: typec: tcpm: SOP' Soft Reset aborts active SOP VDM AMS
- [Medium] usb: typec: tcpm: vdm_soft_reset_retried not cleared on PD
  resets or swaps
- [Medium] usb: typec: tcpm: lock-drop race in SOP' Soft Reset clobbers
  concurrent AMS
- [Low] usb: typec: tcpm: SOP' Soft Reset RX omits negotiated_rev_prime
  clamping
- [Low] usb: typec: tcpm: stale vdo_data[0] bypasses
  vdm_soft_reset_retried cap
--

commit ef73ca0bae707393d7bf4d6590b6038b66555e3e
Author: Zhang Hewei <memoriaru@foxmail.com>

usb: typec: tcpm: fix SOP' Soft Reset response

This commit handles received SOP' Soft Reset messages directly in
tcpm_pd_ctrl_request() by resetting the SOP' MessageID counters and
replying with Accept on SOP', instead of entering the SOP SOFT_RESET
state.  When a VDM AMS is interrupted, it fails the VDM in
SRC_VDM_IDENTITY_REQUEST or queues a one-shot discovery retry in
SRC_READY or SNK_READY.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index 3fec577d1212d..0b296ff95837f 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -3781,12 +3787,13 @@ static void tcpm_pd_ctrl_request(struct tcpm_port=
 *port,
>  	enum pd_ctrl_msg_type type =3D pd_header_type_le(msg->header);
>  	enum tcpm_state next_state;
>  	unsigned int rev =3D pd_header_rev_le(msg->header);
> +	bool vdm_ams =3D tcpm_vdm_ams(port);
> =20
>  	/*
>  	 * Stop VDM state machine if interrupted by other Messages while NOT_SU=
PP is allowed in
>  	 * VDM AMS if waiting for VDM responses and will be handled later.
>  	 */
> -	if (tcpm_vdm_ams(port) && type !=3D PD_CTRL_NOT_SUPP && type !=3D PD_CT=
RL_GOOD_CRC) {
> +	if (vdm_ams && type !=3D PD_CTRL_NOT_SUPP && type !=3D PD_CTRL_GOOD_CRC=
) {
>  		port->vdm_state =3D VDM_STATE_ERR_BUSY;
>  		tcpm_ams_finish(port);
>  		mod_vdm_delayed_work(port, 0);

[Severity: Medium]
Can a Soft Reset arriving on TCPC_TX_SOP_PRIME abort an unrelated SOP VDM
AMS with the port partner?

vdm_ams does not check whether the active VDM AMS targets TCPC_TX_SOP_PRIME
rather than TCPC_TX_SOP.  On a PD 3.0 Source, calling tcpm_ams_finish()
here switches CC Rp to SINK_TX_OK while the SOP VDM exchange is still in
flight.  Later in the PD_CTRL_SOFT_RESET handler, a post-discovery SOP
altmode VDM is also dropped because tcpm_vdm_discovery_work() exits
immediately on VDM_DISCOVERY_COMPLETE, while port->vdm_soft_reset_retried
is left set.

[ ... ]

> @@ -4016,6 +4023,46 @@ static void tcpm_pd_ctrl_request(struct tcpm_port =
*port,
>  		}
>  		break;
>  	case PD_CTRL_SOFT_RESET:
> +		/*
> +		 * A Soft Reset on SOP' targets the cable plug only (Power
> +		 * Delivery 3.0 Section 6.3.13): reset the plug's MessageID
> +		 * counters and answer on SOP' without entering SOFT_RESET,
> +		 * which acts on the SOP counters, the contract with the port
> +		 * partner and the state the port is in.
> +		 */
> +		if (rx_sop_type =3D=3D TCPC_TX_SOP_PRIME) {
> +			bool in_ams =3D port->in_ams;
> +
> +			port->message_id_prime =3D 0;
> +			port->rx_msgid_prime =3D -1;
> +			tcpm_pd_send_control(port, PD_CTRL_ACCEPT,
> +					     TCPC_TX_SOP_PRIME);

[Severity: Low]
Should port->negotiated_rev_prime be clamped to rev before sending
PD_CTRL_ACCEPT on SOP', as the initiator-side SOP' PD_CTRL_ACCEPT path
does?

If a PD 2.0 cable plug sends PD_CTRL_SOFT_RESET while
port->negotiated_rev_prime is still PD_REV30, tcpci_pd_transmit() programs
the PD 3.0 retry count instead of PD 2.0, and subsequent SOP' VDMs keep
using PD 3.0 headers.

> +			/* The Accept on SOP' does not start an AMS on SOP. */
> +			if (!in_ams)
> +				port->in_ams =3D false;
> +			/*
> +			 * The VDM exchange in flight has been stopped
> +			 * above and will not complete. In
> +			 * SRC_VDM_IDENTITY_REQUEST fail the VDM, so that
> +			 * the VDM state machine continues with
> +			 * Source_Capabilities. In a ready state repeat
> +			 * the interrupted step, but at most once until
> +			 * the plug sends a Data Message. The port may
> +			 * have been reset while port->lock was dropped
> +			 * in tcpm_pd_transmit() above.
> +			 */
> +			if (vdm_ams && port->attached) {
> +				if (port->state =3D=3D SRC_VDM_IDENTITY_REQUEST) {
> +					port->vdm_state =3D VDM_STATE_ERR_SEND;
> +				} else if (!port->vdm_soft_reset_retried &&
> +					   (port->state =3D=3D SRC_READY ||
> +					    port->state =3D=3D SNK_READY)) {
> +					port->vdm_soft_reset_retried =3D true;
> +					mod_vdm_discovery_delayed_work(port, 0);
> +				}
> +			}

[Severity: Medium]
If the cable plug answers the retried SOP' VDM with a second
PD_CTRL_SOFT_RESET in SRC_READY or SNK_READY, does VDM discovery stall
permanently?

With port->vdm_soft_reset_retried already true, this block leaves
port->vdm_state at VDM_STATE_ERR_BUSY, which vdm_state_machine_work()
treats as a no-op without running the SOP' failure fallbacks from
VDM_STATE_ERR_SEND.  Partner SVID discovery is then never started after an
interrupted SOP' Discover Identity, or partner alternate modes whose
registration tcpm_handle_discover_mode() deferred until cable discovery
finishes remain unregistered for the life of the connection.

[Severity: Low]
Can stale data in port->vdo_data[0] bypass the one-shot
port->vdm_soft_reset_retried cap?

On a PD 3.0 Source in SRC_READY, VDM_STATE_READY delays CMD_DISCOVER_IDENT
by PD_T_SINK_TX before VDM_STATE_SEND_MESSAGE transmits and clears
port->vdo_data[0].  If an SOP' Soft Reset arrives during that window,
VDM_STATE_ERR_BUSY leaves CMD_DISCOVER_IDENT in port->vdo_data[0]; when
tcpm_vdm_discovery_work() retries via tcpm_queue_vdm(), tcpm_queue_vdm()
sees the stale header and arms a 100 ms vdm_discovery_timer that fires even
after port->vdm_soft_reset_retried is set.

[Severity: Medium]
Can dropping port->lock inside tcpm_pd_transmit() allow a concurrent AMS to
be clobbered when queueing vdm_discovery_work?

port->wq (tcpm_pd_rx_handler)           CPU1 (tcpm_dr_set)
tcpm_pd_ctrl_request()
  tcpm_ams_finish()
    ams =3D NONE_AMS, in_ams =3D false
    cc_req =3D SINK_TX_OK
  tcpm_pd_send_control(ACCEPT, SOP')
    tcpm_pd_transmit()
      mutex_unlock(&port->lock)
                                        mutex_lock(&port->lock)
                                        upcoming_state =3D DR_SWAP_SEND
                                        tcpm_ams_start(DATA_ROLE_SWAP)
                                          delayed_state =3D AMS_START
                                          /* state still SRC_READY */
                                        mutex_unlock(&port->lock)
      mutex_lock(&port->lock)
  in_ams =3D false
  state =3D=3D SRC_READY
  mod_vdm_discovery_delayed_work(0)     <-- queues VDM over pending AMS

After tcpm_pd_transmit() reacquires port->lock, this check tests only
port->attached and port->state without verifying port->ams =3D=3D NONE_AMS =
or
port->delayed_state =3D=3D INVALID_STATE.  Because tcpm_ams_start() for an
external caller like tcpm_dr_set() delays AMS_START into
port->delayed_state while leaving port->state at SRC_READY and port->in_ams
false, tcpm_vdm_discovery_work() runs before the AMS_START timer fires and
overwrites port->ams with a VDM AMS.  When AMS_START then enters
DR_SWAP_SEND, a VDM is interleaved mid-swap and the partner's
PD_CTRL_ACCEPT prematurely calls tcpm_ams_finish().

[ ... ]

> @@ -5202,6 +5256,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
>  	port->in_ams =3D false;
>  	port->ams =3D NONE_AMS;
>  	port->vdm_sm_running =3D false;
> +	port->vdm_soft_reset_retried =3D false;
>  	tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
>  	mod_vdm_discovery_cancel_delayed_work(port);
>  	tcpm_unregister_altmodes(port);

[Severity: Medium]
Does port->vdm_soft_reset_retried also need to be cleared on PD resets and
role swaps that restart discovery without calling tcpm_reset_port()?

HARD_RESET_START power-cycles VCONN and resets vdm_discovery_state to
VDM_DISCOVERY_UNKNOWN, DR_SWAP_CHANGE_DR restarts discovery, and
initiator-side SOP' SOFT_RESET_SEND resets SOP' state after a VCONN swap,
all leaving a stale port->vdm_soft_reset_retried =3D true that suppresses t=
he
single intended retry during the new discovery cycle.  In addition,
tcpm_pd_ctrl_request() latches port->vdm_soft_reset_retried =3D true even
when vdm_discovery_state is already VDM_DISCOVERY_COMPLETE and no discovery
retry runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_210C2814C24=
09CD3CC4A40EB515BE8CBAF08@qq.com?part=3D2
