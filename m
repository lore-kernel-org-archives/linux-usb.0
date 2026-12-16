Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436278;
	b=TXBmv1i71VD9nMi9lV0cYIxQNQnHgDz0D40ltKr5UJh1L/dMU9khiU1Vh0gtVaypZqmi
	 zvL19krKGO0KffxRkZd1qoYomszpiHbFuTA9T7inSpRvp3TQk8iBaoJE02q4CHl3uHFjg
	 +8qp3zJPSyR0cLgmdSJHevFUHrSA9WkZHlL5i5VhkXEQaQp3vKJ/vOZsLF4bMYssl4MeJ
	 dY2KccM052KPmqZLY635q9BEVvfK7dTQesfdp7qk4TtbM2U81yLffrZ46mj7rhVlGTp1W
	 toa8sCVWdeXhDhi/PWMAx94ycFgPP27VgB8GkZIFgGke0Jfv+lPj9jg1RP/c7KvxQ7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J4fRXfE86dwfI3kHK0kiEpDO6PkSEp4QHrzyphMCPYM=;
	b=zUAydRAkz9ZHbUbc8jyvL2VQ6HzkJLR7jyXA4iJbpBc/ND/PRL8Evc0F0RlZoQe6I96v
	 Q/dh/LHNs1MAw7m5mNydS2Fzui+5MZPePVf3jQm3Wy7jNIgqvoZV8yaWjumO8QFhFDIXA
	 5w8WIxa/1HOtH+AcXLJUi1yPP67CrVrqzSDGYlhiBN9ZhU/zHHwf32ZmCUbjYVBnAMqcF
	 aMLFsROD5IC5ZtQbCYv/f5VUXquzCTqjIL0HeDFd5yXAO8jfgMeikyhb8NiRf5yM7Mdws
	 5VfM25f75qgjJ6xOODST8X2wRgNua+RhQrziht/B89dLC2/p0OEgQykdHP3yRxY4DQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV6MBtsZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B15606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 15:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV6MBtsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C304A1F01565;
	Wed, 16 Dec 2026 15:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436277;
	bh=J4fRXfE86dwfI3kHK0kiEpDO6PkSEp4QHrzyphMCPYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LV6MBtsZZ7HBASv/OwwdG+dflzrCMDYSYbfglRFEd1WyMixmNwKK+SzVdFpiTTlRq
	 5Br2gCKGHqAxKyirZcVQceTM2FcWOm26Cw9/zUSgI7snuoAteYIhOLdt/5axsUgLEb
	 lDWjrO0zjBLXhP5dYRMbqNoQTI8V+OHcYoN9tZwwHYO0bW90ja0bqGpiVY7ioSVqeV
	 szRxBk0BpMMgYswVsqfxkaZhbWiq2w0uwIpH/cgncU62+oGUG6MkAXTXMu0OA+tykv
	 iAw3K8WgJw3DxgoLiGOB0aA2KknsppBUIAoxhDHgAE6Ck6W49dDDvhb8d3JOj9pc/P
	 VZGU0v7BRyvWQ==
Message-ID: <sashiko-outbox-273365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND PATCH usb v5 2/2] usb: typec: tcpm: exempt Soft Reset
 from the SOP' MessageID duplicate check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Hewei" <memoriaru@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_F229D6802EA6AF9404D699B6C89795183E09@qq.com>
References: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
 <tencent_F229D6802EA6AF9404D699B6C89795183E09@qq.com>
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
Date: Wed, 16 Dec 2026 15:51:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: typec: tcpm: RX work items race on rx_sop_type and
  pending SOFT_RESET
- [Medium] usb: typec: tcpm: SOP' SOFT_RESET clobbers PORT_RESET after
  TX lock drop
- [Medium] usb: typec: tcpm: SOP' Soft Reset aborts SOP transitions into
  ready state
- [Low] usb: typec: tcpm: tcpm_pd_rx_handler() skips ctrl check for SOP'
  Soft Reset
--

commit 96c5db734e9f658994833c97f6c6fa6c67e4e305
Author: Zhang Hewei <memoriaru@foxmail.com>

usb: typec: tcpm: exempt Soft Reset from the SOP' MessageID duplicate check

This commit exempts PD_CTRL_SOFT_RESET from the duplicate MessageID
check on the TCPC_TX_SOP_PRIME receive path in tcpm_pd_rx_handler(),
matching the existing SOP branch.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index 323db53a84ae1..b00e2af9e9f75 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c
> @@ -4234,7 +4234,8 @@ static void tcpm_pd_rx_handler(struct kthread_work =
*work)
>  		 */
>  		switch (rx_sop_type) {
>  		case TCPC_TX_SOP_PRIME:
> -			if (msgid =3D=3D port->rx_msgid_prime)
> +			if (msgid =3D=3D port->rx_msgid_prime &&
> +			    type !=3D PD_CTRL_SOFT_RESET)
>  				goto done;
>  			port->rx_msgid_prime =3D msgid;
>  			break;

[Severity: Low]
Can this exemption let duplicate non-control messages through on SOP'?

type =3D pd_header_type_le(msg->header) extracts only the 5-bit message
type, where value 13 is shared by PD_CTRL_SOFT_RESET,
PD_EXT_COUNTRY_INFO, and reserved data message type 13.  A retransmitted
SOP' extended or data message with type 13 and a duplicate MessageID
passes this check and reaches tcpm_pd_ext_msg_request() or
tcpm_pd_data_request(), aborting an active VDM AMS and sending a
duplicate response or triggering a reset.

The SOP branch right below has the same omission; gating the exemption on
!cnt && !(le16_to_cpu(msg->header) & PD_HEADER_EXT_HDR) &&
type =3D=3D PD_CTRL_SOFT_RESET would handle both channels.

[Severity: Medium]
Can back-to-back RX work items on port->wq clobber port->rx_sop_type or a
pending SOFT_RESET transition?

tcpm_pd_receive() queues each packet as its own work item on the FIFO
kthread_worker port->wq, while tcpm_pd_ctrl_request() stores the channel
in a single port->rx_sop_type field (added in commit "usb: typec: tcpm:
make responder Soft Reset channel-aware") and appends port->state_machine
to the tail of port->wq:

tcpm_pd_receive()              port->wq
queue RX1 (SOP' Soft Reset)
queue RX2 (SOP Soft Reset)
                               tcpm_pd_rx_handler() [RX1]
                                 port->rx_msgid_prime =3D 0
                                 port->rx_sop_type =3D TCPC_TX_SOP_PRIME
                                 tcpm_set_state(port, SOFT_RESET, 0)
                               tcpm_pd_rx_handler() [RX2]
                                 port->rx_sop_type =3D TCPC_TX_SOP
                                   <-- overwrites pending SOP' reset
                               tcpm_state_machine_work()
                                 SOFT_RESET runs for SOP only

The SOP' Soft Reset is silently dropped, no ACCEPT goes out on SOP', and
port->rx_msgid_prime stays 0 instead of -1, stalling cable communication.

If RX2 is instead a normal SOP message such as PD_CTRL_DR_SWAP,
tcpm_pd_handle_state() hits its default case while port->state is
SOFT_RESET and overwrites port->state with ready_state(port) or an SOP
soft reset, dropping the SOP' reset or tearing down the power contract.

[Severity: Medium]
Can the SOP' SOFT_RESET handler clobber a concurrent PORT_RESET while
tcpm_pd_transmit() drops port->lock?

Now that repeated SOP' Soft Resets reach the TCPC_TX_SOP_PRIME branch of
SOFT_RESET in run_state_machine(), tcpm_pd_send_control() releases
port->lock in tcpm_pd_transmit() while waiting for TX completion:

port->wq                         tcpci_irq()
run_state_machine() [SOFT_RESET]
  tcpm_pd_send_control(SOP')
    tcpm_pd_transmit()
      mutex_unlock(&port->lock)
                                 tcpm_tcpc_reset()
                                   mutex_lock(&port->lock)
                                   tcpm_init()
                                     tcpm_set_state(port, PORT_RESET, 0)
                                   mutex_unlock(&port->lock)
      mutex_lock(&port->lock)
  tcpm_ams_finish(port)
  tcpm_set_state(..., ready_state)
    <-- clobbers PORT_RESET

Unconditionally calling tcpm_ams_finish() and tcpm_set_state() overwrites
PORT_RESET with SRC_READY or SNK_READY and re-programs Source CC pull-ups
on a reset port, leaving TCPM out of sync with the TCPC.

Checking port->enter_state =3D=3D port->state before tcpm_ams_finish() and
using tcpm_set_state_cond(), as SOFT_RESET_SEND does, would avoid this.

[Severity: Medium]
Can an SOP' Soft Reset received during a non-ready SOP state abort an
active power or role transition?

tcpm_can_communicate_sop_prime() returns true during non-ready SOP states
such as SRC_TRANSITION_SUPPLY or DR_SWAP_SEND whenever the port is VCONN
Source.  When a cable sends PD_CTRL_SOFT_RESET in one of those states,
tcpm_pd_ctrl_request() transitions the main state machine to SOFT_RESET.

The TCPC_TX_SOP_PRIME branch of SOFT_RESET in run_state_machine() then
calls tcpm_ams_finish() and jumps unconditionally to ready_state(port).

That abandons the interrupted SOP transition, prematurely calls
tcpm_swap_complete(port, 0) and tcpm_typec_connect(port), and leaves the
port partner stalled until a Hard Reset timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DB8BADA6E57=
E06450A05209CE92D25EE7507@qq.com?part=3D2
