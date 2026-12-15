Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297035;
	b=ztFtyDb7HhoeoG1rEdpo1u/UkCFVo5H9MQZLPUIMQzn3X2owQVcIx4l2gcvwAbHU6G+v
	 lzGPMa/fEAG3LCtl1UdwOBQBkQWPtLB4zpydO7x6Wy8Pyz+NeflHHKntr+h6l0e5/ThQ2
	 D2329o5WXz/owOST7CZdIZPhu1OtCo5Pbh55bsceu9Q3f65H8LjxZpid+D3xEyLz9ICs2
	 LLXX+PlW3tT+WdeyGs6cVhWxg/ViXlLdTOo1peiQAxj+LdYICnq5yox8+jrQQP96udXsq
	 k8mNz4+6I70cteP95XgBJiMtMWIIc2p1E2W/Q/5asrXokc/xqJlypPmJtpqhoDgNHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3IKbLjNDaVU35OJ3XctS6w42uQn3brRE/IgIFV5RQ7w=;
	b=i4ZVKew1FQJVyqu3I4/R59aCQ5/eyJc58m/d10kFJBPe+rRiLXzhOu4k4SKGLNH5FkzP
	 ODznQ2TeU8OkGxbDgb9FYF6HPZETq9AokHnocXk5xKcaKErnetTDGZOISlAZMGrBO7mdR
	 uC4oWgkcDYY3vsUuYq2vhMa7FjqLG3cnoQq6DStDTDxPISrq4yu76bBsspoubyFbqIaci
	 4CPhVtpUebbLbTOmuRY7WFLnd1bJcWJEUtboNtfcNdtp34bMsqH9OSl1WFM7hhNzIj8r7
	 NevRiU2UVok6HfMIi6GV0Ok5HIxWh1AZAfiE1hV/1NjyufMlcXjLvpT3I7jIE1qbaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S74Tpf0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC28606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S74Tpf0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E341F00936;
	Tue, 15 Dec 2026 01:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297034;
	bh=3IKbLjNDaVU35OJ3XctS6w42uQn3brRE/IgIFV5RQ7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S74Tpf0bEudMtyGm+ldER3qijh0Bxrn96Mdy2WUpP4Pcg6XMzOGDvw6/xCmbuRf/d
	 DK/+kn7ZVL9y61UyqDcIMSJVuAklVDW1tJ941ataTuU+XRGuuUKSXJVg0Z1VfSYs2h
	 +Wj5CDHhhn8rktOmdqUUiJlh9wpD7EBnd8Q+j05ged+j+HyLkkShQwioGaNDhGO1iF
	 gYR9bJR+RG14fAx7ezuzWP8A/DXgUfEOU0sKO8Lk+eW2ZZ7rJWohxF8VRcVnt8fCgN
	 Hm2KzaOPNml4Az0xvW196mWEicmb86j9cNEwfUZNZgA0jzB0hmwUOSbRR/zc2r+His
	 6O2nvc7jxwoEQ==
Message-ID: <sashiko-outbox-269742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215005556.1027675-2-rdbabiera@google.com>
References: <20261215005556.1027675-2-rdbabiera@google.com>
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
Date: Tue, 15 Dec 2026 01:10:34 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] usb: typec: tcpm: unreset tx_sop_type in run_state_machine()
  misroutes Soft_Reset [1]
--

commit c94144741eb75dedb07fbe1b0baa7a4bc102224e
Author: RD Babiera <rdbabiera@google.com>

usb: typec: tcpm: stop VDM state machine and skip CC updates on detach

This commit adds tcpm_reset_vdm_state_machine() to cancel the VDM timer and
clear VDM state on port reset and hard reset.  It also guards VDM execution
on port->attached and tcpm_can_send_vdm(port->state), and skips source CC
updates in tcpm_ams_finish() when detached.

> diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
> index d839695f6f349..9bac681eb34af 100644
> --- a/drivers/usb/typec/tcpm/tcpm.c
> +++ b/drivers/usb/typec/tcpm/tcpm.c

[ ... ]

> @@ -1763,6 +1765,17 @@ static void mod_vdm_delayed_work(struct tcpm_port =
*port, unsigned int delay_ms)
>  	}
>  }
> =20
> +static void tcpm_reset_vdm_state_machine(struct tcpm_port *port)
> +{
> +	hrtimer_cancel(&port->vdm_state_machine_timer);
> +	port->vdm_state =3D VDM_STATE_DONE;
> +	port->vdm_retries =3D 0;
> +	port->vdo_data[0] =3D 0;
> +	port->vdo_count =3D 0;
> +	port->vdo_retry =3D 0;
> +	port->vdm_sm_running =3D false;
> +}

[Severity: High]
This problem wasn't introduced by this patch, but should
tcpm_reset_vdm_state_machine() (or SOP Soft_Reset initiation) also reset
port->tx_sop_type [1] to TCPC_TX_SOP?

When tcpm_queue_vdm() sends an SOP' VDM, port->tx_sop_type is set to
TCPC_TX_SOP_PRIME and is never reset back to TCPC_TX_SOP on completion, port
reset, or before an SOP Soft_Reset:

drivers/usb/typec/tcpm/tcpm.c:run_state_machine() {
	...
	case SOFT_RESET_SEND:
		if (port->tx_sop_type =3D=3D TCPC_TX_SOP_PRIME) {
			port->message_id_prime =3D 0;
			port->rx_msgid_prime =3D -1;
			tcpm_pd_send_control(port, PD_CTRL_SOFT_RESET, TCPC_TX_SOP_PRIME);
			tcpm_set_state_cond(port, ready_state(port),
					    port->timings.sender_response_time);
	...
}

If a later SOP protocol error enters SOFT_RESET_SEND, run_state_machine()
takes the SOP' branch and sends PD_CTRL_SOFT_RESET to the cable plug instead
of the port partner.  The partner's SOP message IDs and partner_source_caps
remain unreset, and timeout returns to ready_state() instead of hard reset.

[1] https://sashiko.dev/#/bug/linux-c216e00d-980f-424b-b0a5-9b35c75c21e6

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215005556.1027=
675-2-rdbabiera@google.com?part=3D1
