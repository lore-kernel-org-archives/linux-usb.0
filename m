Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436326;
	b=nGYh9g23R1dLMtLMaxsgOHEcQKeyUm5naC3IhoA6lo+3EB76W3IKrc1IhLOBTblSvxdq
	 KW/k/tzSROGMkpaRdmndVxBOYZ7aHtCvtezjv4eKoib+XGd+dNvguqCw7eAgp2LKyBOQj
	 ClbcO4mb2t6C25CPqtkPbGIqJN8BR5o5GKfNVuLroIaqiEPIRoCc5tH+sBfMe7gQIuSzN
	 b0m6DCzBwKFomNAgL/Hlv7/gCaPbu6TKkeUU2c1wBAEmbxofeAUePQNcALrKPKBp4FFfp
	 z1+EExSen5/mOqBoRXSNLE4/fosjjpG6Mo6eR7PE0LyQEGsGqMTg4PRxVMlSgCUu3og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436326;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JLbJEmlUm0IO09QNMOo+TUdbLj38NYxLLITvHNV8qVA=;
	b=1jAueKB7zCptf8/qCLG1SJnIJnV/stGMrIbYC9WAsZ4I0phkoxpja9TkpA2+dALtdExy
	 j/tqvH8OQi/fdDG5s8IrXaD/HTGXVpuAZ8Q5nHlRg8R7ytrejmB+nGWLma3BgQJzhSp+x
	 W0izpA61cXWo533EaDbw0SIdAJt0m98sksOVCCnh3I3thptMr8/x5rqZX4WrJUhtrJR8Y
	 hvhEt06q261E8p5kVYuynMJgDKhAv6iMeX0f4YpN41gEWNtEtu2WDbGvAY5MiOdb9rpNd
	 1NZs+9KUmZhqnQGVu5+5maetBmKtuMTYJqyGxi8ZQRYcZ40NfSDwCiOKxDdiMt+Bo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXnKmvru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30831606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 15:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXnKmvru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C240D1F00936;
	Wed, 16 Dec 2026 15:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436325;
	bh=JLbJEmlUm0IO09QNMOo+TUdbLj38NYxLLITvHNV8qVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YXnKmvru4Wa2uiL1fT6eTbo33zqz3dUEqdZA08+J2xlpvrowOCcc7FHbu/44UPLv4
	 mQKNJjGgTR1DP/nAQOqpDIZZq9ApQbmaroUwJcySJOJVGCIkC3rgZgQxD5tTKxpict
	 dc+tB8HHwygwuiZSJ/htb/+00MiSJ4dOKKx021Vi3bWjH8qVb6j/yATtzMYRSKf/p5
	 xMhxjgTW3VF67TmduqMB9neSQ9T4bQYvvYZ4mN0p0UFQuPU10soNV1AeaAc0nihivQ
	 R3G7356u/euGdt/9aqO8csMdr9oA85HTVActuTXBwUEOitwOkJ8Um+11/tCtVo0cqg
	 PG/gPkl/FRl6g==
Message-ID: <sashiko-outbox-273370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND PATCH usb v5 1/2] usb: typec: tcpm: make responder Soft
 Reset channel-aware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_55C4749592F8FACB56C472190302C51C5006@qq.com>
References: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
 <tencent_55C4749592F8FACB56C472190302C51C5006@qq.com>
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
Date: Wed, 16 Dec 2026 15:52:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: typec: tcpm: SOP' Soft Reset hijacks non-ready SOP
  states
- [Medium] usb: typec: tcpm: scalar rx_sop_type drops concurrent
  SOP/SOP' Soft Resets
- [Medium] usb: typec: tcpm: SOFT_RESET SOP' branch clobbers concurrent
  PORT_RESET
- [Low] usb: typec: tcpm: commit message misattributes bug to
  tcpm_pd_handle_msg()
--

commit b5be3bc830cc5c78bf07f760f38160e9e52f2e36
Author: Zhang Hewei <memoriaru@foxmail.com>

usb: typec: tcpm: make responder Soft Reset channel-aware

This patch records the receive SOP* channel of an incoming PD_CTRL_SOFT_RES=
ET
in struct tcpm_port so that the SOFT_RESET state resets the prime message ID
counters, answers on TCPC_TX_SOP_PRIME, and returns to the ready state
without tearing down the SOP power contract.

> The responder side does not honor this. tcpm_pd_handle_msg() has no
> SOP* type parameter, so the SOFT_RESET state cannot tell which channel
> the reset arrived on:

[Severity: Low]
Does the commit message point to the right function here?  PD_CTRL_SOFT_RES=
ET
does not go through tcpm_pd_handle_msg(); it is handled directly in
tcpm_pd_ctrl_request(), which already takes rx_sop_type and transitions via
tcpm_set_state().

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f349..323db53a84ae1 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -684,6 +684,12 @@ struct tcpm_port {
>  	 * the tx_sop_type is set accordingly.
>  	 */
>  	enum tcpm_transmit_type tx_sop_type;
> +	/*
> +	 * rx_sop_type records which SOP* channel a received Soft Reset is
> +	 * targeted at, so the responder can mirror the per-channel
> +	 * handling of SOFT_RESET_SEND.
> +	 */
> +	enum tcpm_transmit_type rx_sop_type;
>  	/*
>  	 * Prior to discovering the port partner's Specification Revision, the
>  	 * Vconn source and cable plug will use the lower of their two revision=
s.

[Severity: Medium]
Can a single rx_sop_type field drop a concurrent Soft Reset when SOP and
SOP' resets arrive back to back?

tcpm_pd_receive() queues each message as its own work item on port->wq.
If SOP and SOP' PD_CTRL_SOFT_RESET arrive while port->wq is busy (such as
in tcpm_pd_transmit()), the first tcpm_pd_rx_handler() queues
port->state_machine behind the second RX work item.

The second tcpm_pd_rx_handler() then runs before SOFT_RESET and overwrites
port->rx_sop_type.  When SOP' overwrites SOP, the port partner never gets
PD_CTRL_ACCEPT, its message IDs and capabilities stay stale, and it times
out into a Hard Reset.

[ ... ]

> @@ -4017,6 +4023,7 @@ static void tcpm_pd_ctrl_request(struct tcpm_port *=
port,
>  		break;
>  	case PD_CTRL_SOFT_RESET:
>  		port->ams =3D SOFT_RESET_AMS;
> +		port->rx_sop_type =3D rx_sop_type;
>  		tcpm_set_state(port, SOFT_RESET, 0);
>  		break;
>  	case PD_CTRL_DR_SWAP:

[Severity: Medium]
Can an SOP' Soft Reset hijack an in-progress SOP state transition when it
routes through SOFT_RESET?

tcpm_can_communicate_sop_prime() does not check port->state, so SOP'
messages are admitted in non-ready SOP states whenever the port is VCONN
source.  Entering SOFT_RESET overwrites port->ams, cancels any pending
port->delayed_state, calls tcpm_ams_finish(), and jumps to ready_state().

For example, during PR_SWAP_SRC_SNK_TRANSITION_OFF (VBUS off, pwr_role
still TYPEC_SOURCE), an SOP' Soft Reset aborts the swap, re-applies CC Rp
via tcpm_ams_finish(), and enters SRC_READY with VBUS off, falsely
reporting swap success via tcpm_swap_complete(port, 0).

Earlier in tcpm_pd_ctrl_request(), an incoming SOP' Soft Reset also aborts
any active SOP VDM AMS.  Answering SOP' Soft Reset directly without
entering SOFT_RESET or touching port->ams would leave the SOP state
machine untouched.

[ ... ]

> @@ -6218,6 +6225,21 @@ static void run_state_machine(struct tcpm_port *po=
rt)
> =20
>  	/* Soft_Reset states */
>  	case SOFT_RESET:
> +		if (port->rx_sop_type =3D=3D TCPC_TX_SOP_PRIME) {
> +			/*
> +			 * PD 6.3.13: a Soft Reset on SOP' targets the cable
> +			 * plug only. Reset the plug's MessageID counters and
> +			 * answer on SOP'; the power contract with the port
> +			 * partner is unaffected.
> +			 */
> +			port->message_id_prime =3D 0;
> +			port->rx_msgid_prime =3D -1;
> +			tcpm_pd_send_control(port, PD_CTRL_ACCEPT,
> +					     TCPC_TX_SOP_PRIME);
> +			tcpm_ams_finish(port);
> +			tcpm_set_state(port, ready_state(port), 0);
> +			break;
> +		}
>  		port->message_id =3D 0;
>  		port->rx_msgid =3D -1;
>  		/* remove existing capabilities */

[Severity: Medium]
Can this tcpm_set_state() clobber a concurrent PORT_RESET after
tcpm_pd_send_control() drops port->lock?

port->wq                            tcpci_irq()
run_state_machine() [SOFT_RESET]
  tcpm_pd_send_control(...)
    tcpm_pd_transmit()
      mutex_unlock(&port->lock)
      wait_for_completion_timeout()
                                    tcpm_tcpc_reset()
                                      mutex_lock(&port->lock)
                                      tcpm_init()
                                        tcpm_reset_port()
                                        tcpm_set_state(..., PORT_RESET, 0)
                                      mutex_unlock(&port->lock)
      mutex_lock(&port->lock)
  tcpm_ams_finish(port)
  tcpm_set_state(..., ready_state(port), 0)  <-- clobbers PORT_RESET

Because port->state_machine_running stays true across the lock drop,
tcpm_tcpc_reset() (or tcpm_port_type_set()) sets port->state to PORT_RESET
without re-queuing port->state_machine.  Once tcpm_pd_send_control()
returns, tcpm_ams_finish() and tcpm_set_state() overwrite PORT_RESET.

tcpm_state_machine_work() then runs SRC_READY or SNK_READY instead of
PORT_RESET, registering a phantom partner via tcpm_typec_connect() on a
reset port.  Guarding on port->enter_state =3D=3D port->state and using
tcpm_set_state_cond() would preserve the concurrent transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DB8BADA6E57=
E06450A05209CE92D25EE7507@qq.com?part=3D1
