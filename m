Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294867;
	b=FjkaFWCjbLDNGqHXUuyJlg3J1+qjKdw7UbOoTjyYjF+tt9wJlcZnalRvj0FSDSuUcohi
	 UXPZ2XMFz938CBHDHJMAfHaH1A3e2mWvUwd5Rm+btfrdEsJ0/lxSxjcYS+Hwjpi5zhPSO
	 ai3Db48efa6rObpLxWDXhu03jBRKPm2JtI0VbVb0hAsO88zInv5tk9FYFRqToW2gEwjvj
	 Ih0LrFtsepZF2BdBEUKApFECK2zpsCcCXsDQCJukKnFlp3PWqbX2W6+rdTQi13HZsHVOI
	 ksBdPbghaJ+aduUHyAtndacvT+QwAvI38jgjtE/X2PrnxhL0Gb+DbDk3V7bixAaLUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R9stncbdZ2Ws0gfIIuo90dk5trg1eA+x01aJYmU3wQk=;
	b=Ytr307DmzW452ITbPC9fZKpdlqISaDCi7uixSMJPABvEtiWRNfqp0+5qqtc2w879iOq1
	 ++abt/rDwfgFrx/dsRBaeQlWYnrFtYS8oXuZRnAzLknl+dRwiCK/g7n6nO1Ws5dQBQFVD
	 CevfWYYnu2HCe5DN5V7iUnEeqPAw8uzvzXP0nv0x+4DscOisw09JomPylhyqW6+QOM0SU
	 vGIR+4/092ye9SPdedeVFae5Lqu74AKjo5wJlb8f3QNnjMxxm2zOpyMdkYWhQhC376244
	 Q/o+48Ya7RHxrc2IaagFr/beZtYcb8fIloc+MUIHWkwfkwguvB5OLw9VELJewn9NXlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4uzfTTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF78606A31A;
	Sat, 26 Dec 2026 14:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4uzfTTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1091F000D9;
	Sat, 26 Dec 2026 14:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294867;
	bh=R9stncbdZ2Ws0gfIIuo90dk5trg1eA+x01aJYmU3wQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b4uzfTThy5Gx5KhpZHrX7Bb/3U0J5aUvS876kQK/YRNnFs2/y5L1LovLgAHI5A5Jf
	 ispjW1z1t6v+Vr8cG9SJBVGZuZfzFwPPaBF9UjjAxWgpPzT6PR9aaVptVfNgp6gLIf
	 3qWVWAPep+y4ENz7ka9y3j0xMQu++BwOli/axUQrIDt4TAJvtTGh5VuhnuPS+LfgAU
	 ebhDX0RwPYjHimf7abxuEQ4AlgPvyKEHBhWMqIXbxMQUxGRbKao7DsFaIbVP5AJhhN
	 uP53Xbf3fKaqNxhKkdOz7JvM9AN0LM2SjTnxiMnAiv2hzaEh2yy9CTc1HKI+4er76g
	 8uR9ANkvmPYFA==
Message-ID: <sashiko-outbox-289027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 34/35] usb: typec: ucsi: glink: merge
 pmic_glink_altmode driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-34-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-34-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:21:06 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] usb: typec: ucsi: glink: missing cap->num_alt_modes update in
  get_capability
- [High] usb: typec: ucsi: glink: UAF on ucsi->connector in altmode
  handling
- [High] usb: typec: ucsi: glink: premature ALTMODE_PAN_ACK before
  mux/retimer setup
- [High] usb: typec: ucsi: glink: retimers and muxes stay unconfigured
  for USB3
- [Medium] usb: typec: ucsi: glink: unmasked UCSI_ENABLE_NTFY_ATTENTION
  on UCSI 2.0+ PPM
- [Medium] usb: typec: ucsi: glink: SOP_P altmodes forwarded without
  ppm_altmode_details
- [Medium] usb: typec: ucsi: glink: stale PAN fields in
  pmic_glink_ucsi_forget_partner()
- [Medium] usb: typec: ucsi: glink: unchecked CCI in status and
  capability helpers
- [Medium] usb: typec: ucsi: glink: change flags lost on non-event
  GET_CONNECTOR_STATUS
- [Medium] usb: typec: ucsi: glink: early PAN events dropped before
  partner registration
- [Medium] usb: typec: ucsi: glink: lost TBT3/USB4 replay before
  ucsi->ntfy is set
- [Medium] usb: typec: ucsi: glink: TOCTOU race in
  pmic_glink_ucsi_handle_altmode()
- [Medium] usb: typec: ucsi: glink: coalesced PDR bounce skips
  ALTMODE_PAN_EN
- [Medium] usb: typec: ucsi: glink: UAF on ucsi->connector in
  pmic_glink_ucsi_callback()
- [Medium] usb: typec: ucsi: glink: UAF on ucsi->connector in emulated
  UCSI handlers
- [Medium] usb: typec: ucsi: glink: 1s CAM_CHANGE stall and RPC overhead
  on PAN events
- [Medium] usb: typec: ucsi: glink: forced ORIENTATION_NONE on
  MUX_CTRL_STATE_NO_CONN
- [Low] usb: typec: ucsi: glink: UCSI_USB4_PARTNER_FLAGS enabled on
  non-USB4 qcm6490
- [Low] usb: typec: ucsi: glink: unratelimited WARN_ON() on raw firmware
  orientation
- [Low] usb: typec: ucsi: glink: shared ucsi->lock held across 5s PAN
  ACK wait
--

commit c38f535dbee6bfbd772d6aaca68aea76818af296
Author: Dmitry Baryshkov <lumag@kernel.org>

usb: typec: ucsi: glink: merge pmic_glink_altmode driver

This commit removes the standalone pmic_glink_altmode driver and moves
handling of PMIC GLINK PAN altmode notifications into ucsi_glink,
emulating UCSI alternate mode, cable, and attention commands so the UCSI
core and altmode drivers configure the Type-C muxes, retimers, and HPD
state.

> diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi=
/ucsi_glink.c
> index 03a525f3792f5..8ab5d5e89c647 100644
> --- a/drivers/usb/typec/ucsi/ucsi_glink.c
> +++ b/drivers/usb/typec/ucsi/ucsi_glink.c

[ ... ]

> @@ -194,37 +330,571 @@ static int pmic_glink_ucsi_async_control(struct uc=
si *__ucsi, u64 command)
>  	return ret;
>  }
> =20
> +static bool pmic_glink_ucsi_port_dp_active(struct pmic_glink_ucsi_port *=
port)
> +{
> +	return port->svid =3D=3D USB_TYPEC_DP_SID &&
> +		port->mux_ctrl !=3D MUX_CTRL_STATE_NO_CONN &&
> +		port->mode < DP_PIN_ASSIGN_MAX;
> +}
> +
> +static bool pmic_glink_ucsi_port_tbt_active(struct pmic_glink_ucsi_port =
*port)
> +{
> +	return port->svid =3D=3D USB_TYPEC_TBT_SID &&
> +		port->mux_ctrl =3D=3D MUX_CTRL_STATE_TUNNELING;
> +}
> +
> +/* The PPM doesn't track the alternate modes, answer from the last USBC_=
PAN */
> +static int pmic_glink_ucsi_get_current_cam(struct pmic_glink_ucsi *ucsi,=
 u64 command,
> +					   u32 *cci, void *data, size_t size)
> +{
> +	unsigned int con_num =3D UCSI_DEFAULT_GET_CONNECTOR_NUMBER(command);
> +	struct pmic_glink_ucsi_port *port;
> +	struct ucsi_connector *con;
> +	unsigned long flags;
> +	u16 svid =3D 0;
> +	u8 cur =3D 0xff;
> +	int i;
> +
> +	if (!con_num || con_num > PMIC_GLINK_MAX_PORTS ||
> +	    con_num > ucsi->ucsi->cap.num_connectors || !ucsi->ucsi->connector)
> +		return -EINVAL;
> +
> +	port =3D &ucsi->ports[con_num - 1];
> +	con =3D &ucsi->ucsi->connector[con_num - 1];
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	if (pmic_glink_ucsi_port_dp_active(port))
> +		svid =3D USB_TYPEC_DP_SID;
> +	else if (pmic_glink_ucsi_port_tbt_active(port))
> +		svid =3D USB_TYPEC_TBT_SID;
> +	spin_unlock_irqrestore(&port->lock, flags);
> +
> +	for (i =3D 0; svid && i < UCSI_MAX_ALTMODES && con->port_altmode[i]; i+=
+) {
> +		if (con->port_altmode[i]->svid =3D=3D svid) {
> +			cur =3D i;
> +			break;
> +		}
> +	}

[ ... ]

> +static struct pmic_glink_ucsi_port *pmic_glink_ucsi_cmd_port(struct pmic=
_glink_ucsi *ucsi,
> +							     unsigned int con_num)
> +{
> +	if (!con_num || con_num > PMIC_GLINK_MAX_PORTS ||
> +	    con_num > ucsi->ucsi->cap.num_connectors || !ucsi->ucsi->connector)
> +		return NULL;
> +
> +	return &ucsi->ports[con_num - 1];
> +}

[Severity: Medium]
Can pmic_glink_ucsi_get_current_cam(), pmic_glink_ucsi_get_attention_vdo(),
and pmic_glink_ucsi_get_cam_cs() use-after-free ucsi->ucsi->connector and
con->port_altmode[]?

On PDR down, ucsi_unregister() calls kfree(ucsi->connector) without
clearing ucsi->connector or ucsi->cap.num_connectors.  On PDR up,
ucsi_register() exposes debugfs synchronously while ucsi_init() runs
asynchronously, so a debugfs ucsi_cmd() call can dereference the freed
connector array before ucsi_init() replaces it:

CPU0                              CPU1
pmic_glink_ucsi_register()
  ucsi_unregister()
    kfree(ucsi->connector)
  ... PDR up ...
  ucsi_register()
    ucsi_debugfs_register()
    queue_work(ucsi->work)
                                  ucsi_cmd() (debugfs)
                                    ucsi_send_command()
                                      pmic_glink_ucsi_get_current_cam()
                                        con->port_altmode[i]->svid  <-- UAF

The same use-after-free can also happen if ucsi_init() fails
UCSI_SET_NOTIFICATION_ENABLE and frees port_altmode[] and connector in
err_unregister without holding ucsi->ppm_lock.

> +/* The alternate mode details are emulated from the USBC_PAN notificatio=
ns */
> +static int pmic_glink_ucsi_get_capability(struct pmic_glink_ucsi *ucsi, =
u64 command,
> +					  u32 *cci, void *data, size_t size,
> +					  void *msg_out, size_t msg_out_size)
> +{
> +	struct ucsi_capability *cap =3D data;
> +	int ret;
> +
> +	ret =3D ucsi_sync_control_common(ucsi->ucsi, command, cci, data, size,
> +				       msg_out, msg_out_size);
> +	if (ret || !cap || size < sizeof(*cap))
> +		return ret;
> +
> +	ucsi->ppm_altmode_details =3D cap->features & UCSI_CAP_ALT_MODE_DETAILS;
> +	ucsi->ppm_cable_details =3D cap->features & UCSI_CAP_CABLE_DETAILS;
> +	cap->features |=3D UCSI_CAP_ALT_MODE_DETAILS | UCSI_CAP_GET_ATTENTION_V=
DO |
> +			 UCSI_CAP_CABLE_DETAILS;
> +
> +	return 0;
> +}

[Severity: High]
Does pmic_glink_ucsi_get_capability() forget to populate cap->num_alt_modes
when !ucsi->ppm_altmode_details?

Per the UCSI specification, a PPM without UCSI_CAP_ALT_MODE_DETAILS reports
cap->num_alt_modes as 0.  In ucsi_register_altmodes(), port alternate mode
registration loops for (i =3D 0; i < con->ucsi->cap.num_alt_modes;), so when
num_alt_modes is 0 no port altmodes are registered and DisplayPort,
Thunderbolt 3, GET_CURRENT_CAM, GET_ATTENTION_VDO, and GET_CAM_CS all break.
Setting cap->num_alt_modes =3D ucsi->tbt_port ? 2 : 1 when
!ucsi->ppm_altmode_details would avoid this.

> +static int pmic_glink_ucsi_get_connector_status(struct pmic_glink_ucsi *=
ucsi, u64 command,
> +						u32 *cci, void *data, size_t size,
> +						void *msg_out, size_t msg_out_size)
> +{
> +	struct pmic_glink_ucsi_port *port;
> +	unsigned long flags;
> +	u8 *status =3D data;
> +	int ret;
> +
> +	ret =3D ucsi_sync_control_common(ucsi->ucsi, command, cci, data, size,
> +				       msg_out, msg_out_size);
> +	if (ret || !status || size < 2)
> +		return ret;

[Severity: Medium]
Should pmic_glink_ucsi_get_connector_status() and
pmic_glink_ucsi_get_capability() check *cci before consuming pending flags
or reading cap->features?

ucsi_sync_control_common() returns 0 even when *cci indicates BUSY, ERROR,
or NOT_SUPPORTED, and skips read_message_in() when UCSI_CCI_COMMAND_COMPLETE
is not set.  On such a response, ucsi_run_command() aborts with an error,
but get_connector_status() has already cleared port->cam_pending and
port->partner_pending and set port->attention_signalled, permanently losing
those events, while get_capability() overwrites ppm_altmode_details and
ppm_cable_details from unread or invalid buffer contents.

> +	port =3D pmic_glink_ucsi_cmd_port(ucsi, UCSI_DEFAULT_GET_CONNECTOR_NUMB=
ER(command));
> +	if (!port)
> +		return 0;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	if (port->cam_pending) {
> +		status[1] |=3D UCSI_CONSTAT_CAM_CHANGE >> 8;
> +		port->cam_pending =3D false;
> +	}
> +	if (port->partner_pending) {
> +		status[1] |=3D UCSI_CONSTAT_PARTNER_CHANGE >> 8;
> +		port->partner_pending =3D false;
> +	}
> +	/* The USB4 Gen3 partner flag */
> +	if (port->usb4 && size > 2)
> +		status[2] |=3D BIT(7);
> +	if (port->attention_pending) {
> +		status[0] |=3D UCSI_CONSTAT_ATTENTION_CHANGE;
> +		port->attention_signalled =3D true;
> +	}
> +	spin_unlock_irqrestore(&port->lock, flags);

[Severity: Medium]
Can non-event GET_CONNECTOR_STATUS callers silently consume and drop
port->cam_pending, port->partner_pending, and coalesced
port->attention_pending events?

ucsi_check_connection() (scheduled 1 second after every connect and on
every resume) calls ucsi_get_connector_status(con, false) and returns early
when still connected without inspecting change bits or sending
UCSI_ACK_CONNECTOR_CHANGE.  If it runs ahead of
ucsi_handle_connector_change(), it clears cam_pending and partner_pending
and sets attention_signalled, leaving altmodes or HPD unconfigured until
replug:

CPU0                              CPU1
pmic_glink_ucsi_handle_altmode()
  port->cam_pending =3D true
  ucsi_connector_change()
                                  ucsi_check_connection()
                                    ucsi_get_connector_status(con, false)
                                      port->cam_pending =3D false  <-- lost
                                    return 0
ucsi_handle_connector_change()
  ucsi_get_connector_status()     (CAM_CHANGE is now 0)

Retaining the pending change bits until UCSI_ACK_CONNECTOR_CHANGE (as a
spec-compliant PPM does) would prevent this.

[ ... ]

> +static int pmic_glink_ucsi_get_alternate_modes(struct pmic_glink_ucsi *u=
csi, u64 command,
> +					       u32 *cci, void *data, size_t size,
> +					       void *msg_out, size_t msg_out_size)
> +{
> +	unsigned int recipient =3D UCSI_ALTMODE_RECIPIENT(command);
> +	unsigned int con_num =3D UCSI_GET_ALTMODE_GET_CONNECTOR_NUMBER(command);
> +	unsigned int offset =3D UCSI_ALTMODE_OFFSET(command);
> +	struct ucsi_altmode modes[2] =3D {};
> +	struct pmic_glink_ucsi_port *port;
> +	unsigned long flags;
> +	unsigned int num =3D 0;
> +	size_t len =3D 0;
> +	u8 partner_modes;
> +
> +	if ((recipient =3D=3D UCSI_RECIPIENT_CON && ucsi->ppm_altmode_details) =
||
> +	    (recipient =3D=3D UCSI_RECIPIENT_SOP_P && ucsi->ppm_cable_details))
> +		return ucsi_sync_control_common(ucsi->ucsi, command, cci, data, size,
> +						msg_out, msg_out_size);

[Severity: Medium]
Should the UCSI_RECIPIENT_SOP_P passthrough also require
ucsi->ppm_altmode_details?

Per the UCSI specification, GET_ALTERNATE_MODES for any recipient including
SOP' requires UCSI_CAP_ALT_MODE_DETAILS.  On a PPM that advertises
UCSI_CAP_CABLE_DETAILS without UCSI_CAP_ALT_MODE_DETAILS, forwarding
GET_ALTERNATE_MODES(SOP_P) causes the PPM to reject the command and
ucsi_check_cable() to return early before calling ucsi_enter_usb4().

[ ... ]

> +	/* The PPM doesn't report the CAM changes itself */
> +	if (UCSI_COMMAND(command) =3D=3D UCSI_SET_NOTIFICATION_ENABLE && !ucsi-=
>ppm_altmode_details)
> +		command &=3D ~UCSI_ENABLE_NTFY_CAM_CHANGE;

[Severity: Medium]
Should UCSI_ENABLE_NTFY_ATTENTION also be masked here when the underlying
PPM does not advertise UCSI_CAP_GET_ATTENTION_VDO?

pmic_glink_ucsi_get_capability() unconditionally sets
UCSI_CAP_GET_ATTENTION_VDO, so on UCSI 2.0+ platforms such as Glymur
ucsi_get_supported_notifications() adds UCSI_ENABLE_NTFY_ATTENTION.  A
spec-compliant PPM that lacks UCSI_CAP_GET_ATTENTION_VDO will reject
SET_NOTIFICATION_ENABLE with UCSI_CCI_ERROR, aborting ucsi_init() and
leaving all Type-C ports unregistered.

[ ... ]

> +static int pmic_glink_altmode_request(struct pmic_glink_ucsi *ucsi, u32 =
cmd, u32 arg)
> +{
> +	struct usbc_write_req_msg req =3D {};
> +	unsigned long left;
> +	int ret;
> +
> +	/*
> +	 * The USBC_CMD_WRITE_REQ ack doesn't identify the request, so wait for
> +	 * one ack at a time.
> +	 */
> +	mutex_lock(&ucsi->lock);
> +
> +	req.hdr.owner =3D cpu_to_le32(ucsi->altmode_id);
> +	req.hdr.type =3D cpu_to_le32(PMIC_GLINK_REQ_RESP);
> +	req.hdr.opcode =3D cpu_to_le32(USBC_CMD_WRITE_REQ);
> +	req.cmd =3D cpu_to_le32(cmd);
> +	req.arg =3D cpu_to_le32(arg);
> +
> +	reinit_completion(&ucsi->pan_ack);
> +	ret =3D pmic_glink_send(ucsi->altmode_client, &req, sizeof(req));
> +	if (ret) {
> +		dev_err(ucsi->dev, "failed to send altmode request: %#x (%d)\n", cmd, =
ret);
> +		goto out_unlock;
> +	}
> +
> +	left =3D wait_for_completion_timeout(&ucsi->pan_ack, 5 * HZ);
> +	if (!left) {
> +		dev_err(ucsi->dev, "timeout waiting for altmode request ack for: %#x\n=
", cmd);
> +		ret =3D -ETIMEDOUT;
> +	}
> +
> +out_unlock:
> +	mutex_unlock(&ucsi->lock);
> +	return ret;
> +}

[Severity: Low]
Could pmic_glink_altmode_request() use a dedicated mutex instead of
ucsi->lock?

USBC_CMD_WRITE_REQ has its own completion (pan_ack) and does not touch
ucsi->read_buf.  Holding the shared ucsi->lock across the 5-second wait
contends with the UCSI connector-change RPCs triggered right before
ALTMODE_PAN_ACK in pmic_glink_ucsi_handle_altmode(), and stalls all UCSI
I/O across all ports for up to 5 seconds if a PAN ack is delayed or lost.

[ ... ]

> +static void pmic_glink_ucsi_forget_partner(struct pmic_glink_ucsi_port *=
port)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	port->partner_modes =3D 0;
> +	port->cam_svid =3D 0;
> +	port->cable_vdo =3D 0;
> +	port->usb4 =3D false;
> +	port->partner_pending =3D false;
> +	port->cam_pending =3D false;
> +	port->attention_pending =3D false;
> +	port->attention_signalled =3D false;
> +	spin_unlock_irqrestore(&port->lock, flags);
> +}

[Severity: Medium]
Should pmic_glink_ucsi_forget_partner() also reset the raw PAN fields
(mux_ctrl, svid, mode, hpd_state, hpd_irq, orientation, and tbt_data)?

If a cable is disconnected while the remote processor is down across a PDR
restart, pmic_glink_ucsi_registered() checks port->mux_ctrl !=3D
MUX_CTRL_STATE_NO_CONN, sees the stale value, and queues
port->altmode_work, replaying the old orientation and altmode state.  The
same stale fields can also be read by pmic_glink_ucsi_set_orientation() or
the emulated CAM/Attention handlers if a UCSI disconnect races ahead of a
PAN NO_CONN message.

[ ... ]

> +static enum typec_orientation pmic_glink_altmode_orientation(unsigned in=
t orientation)
> +{
> +	if (orientation =3D=3D USBC_ORIENTATION_NORMAL)
> +		return TYPEC_ORIENTATION_NORMAL;
> +	else if (orientation =3D=3D USBC_ORIENTATION_REVERSE)
> +		return TYPEC_ORIENTATION_REVERSE;
> +
> +	WARN_ON(orientation !=3D USBC_ORIENTATION_NONE);
> +	return TYPEC_ORIENTATION_NONE;
> +}

[Severity: Low]
Should this WARN_ON() be replaced with dev_warn_ratelimited() or
dev_err_ratelimited()?

orientation comes directly from a raw 8-bit firmware field in the
IRQ-disabled RPMSG callback while holding pg->client_lock and port->lock.
An unexpected firmware value would trigger unratelimited stack traces in
atomic context or a kernel panic under panic_on_warn=3D1, unlike the other
field checks in these handlers which use dev_err_ratelimited().

[ ... ]

> +static void pmic_glink_ucsi_handle_altmode(struct pmic_glink_ucsi_port *=
port)
> +{
> +	struct pmic_glink_ucsi *ucsi =3D port->ucsi;
> +	struct ucsi_connector *con;
> +	bool ack, dp_active, tbt_active, usb4;
> +	bool change =3D false;
> +	unsigned long flags;
> +	int idx =3D port->idx;
> +	u32 cable_vdo =3D 0;
> +	u8 mux_ctrl;
> +	u16 svid;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	ack =3D port->ack_pending;
> +	port->ack_pending =3D false;
> +	dp_active =3D pmic_glink_ucsi_port_dp_active(port);
> +	tbt_active =3D pmic_glink_ucsi_port_tbt_active(port);
> +	mux_ctrl =3D port->mux_ctrl;
> +	if (mux_ctrl =3D=3D MUX_CTRL_STATE_TUNNELING)
> +		cable_vdo =3D pmic_glink_ucsi_tbt_cable_vdo(&port->tbt_data);
> +	usb4 =3D mux_ctrl =3D=3D MUX_CTRL_STATE_TUNNELING && !tbt_active;
> +	spin_unlock_irqrestore(&port->lock, flags);

[Severity: Medium]
Can dropping port->lock here before acquiring register_lock and con->lock
resurrect stale partner state and overwrite orientation on disconnect?

If a cable disconnect runs while pmic_glink_ucsi_handle_altmode() is
waiting on con->lock, pmic_glink_ucsi_connector_status() clears orientation
and partner state, and handle_altmode() then applies its stale snapshot:

CPU0                              CPU1
pmic_glink_ucsi_handle_altmode()
  snapshot mux_ctrl, dp_active...
  spin_unlock(&port->lock)
  mutex_lock(&con->lock) (waits)
                                  ucsi_handle_connector_change()
                                    pmic_glink_ucsi_connector_status()
                                      typec_set_orientation(NONE)
                                      pmic_glink_ucsi_forget_partner()
                                    mutex_unlock(&con->lock)
  pmic_glink_ucsi_set_orientation()  <-- overwrites NONE
  port->partner_modes |=3D ...         <-- resurrects cleared state

Because handle_altmode() only bitwise-ORs port->partner_modes, a later PAN
NO_CONN does not clear the resurrected bits, which persist into the next
partner connection.

> +	mutex_lock(&ucsi->register_lock);
> +
> +	if (!ucsi->ucsi_registered || !ucsi->ucsi->connector ||
> +	    idx >=3D ucsi->ucsi->cap.num_connectors)
> +		goto out;
> +
> +	con =3D &ucsi->ucsi->connector[idx];
> +
> +	mutex_lock(&con->lock);
> +
> +	if (!con->port) {
> +		mutex_unlock(&con->lock);
> +		goto out;
> +	}

[Severity: High]
Can pmic_glink_ucsi_handle_altmode() use-after-free ucsi->ucsi->connector
and con->port across a PDR down/up cycle or a ucsi_init() error unwind?

ucsi_unregister() frees ucsi->connector without clearing ucsi->connector or
ucsi->cap.num_connectors.  On PDR up, pmic_glink_ucsi_register() sends
ALTMODE_PAN_EN (immediately triggering PAN notifications) and sets
ucsi_registered =3D true before async ucsi_init() replaces the dangling
connector pointer:

CPU0                              CPU1
pmic_glink_ucsi_register()
  ucsi_unregister()
    kfree(ucsi->connector)
  ... PDR up ...
  pmic_glink_altmode_request(PAN_EN)
  ucsi_register() (async ucsi_init)
  ucsi->ucsi_registered =3D true
  mutex_unlock(&register_lock)
                                  pmic_glink_ucsi_handle_altmode()
                                    mutex_lock(&register_lock)
                                    con =3D &ucsi->ucsi->connector[idx]
                                    mutex_lock(&con->lock)  <-- UAF

On initial boot, ucsi_init() also runs without register_lock, so if
UCSI_SET_NOTIFICATION_ENABLE fails, err_unregister can free con->port and
connector concurrently with handle_altmode() locking con->lock or calling
typec_set_orientation(con->port).

> +	pmic_glink_ucsi_set_orientation(con, port,
> +					mux_ctrl !=3D MUX_CTRL_STATE_NO_CONN);
> +
> +	mutex_unlock(&con->lock);

[Severity: Medium]
Should pmic_glink_ucsi_set_orientation() check physical cable attachment
rather than mux_ctrl !=3D MUX_CTRL_STATE_NO_CONN?

When firmware sends MUX_CTRL_STATE_NO_CONN while a cable remains attached
(for example during safe-mode DP exit or USB2-only charging), passing
connected =3D false forces TYPEC_ORIENTATION_NONE.  On reversed cables this
clears CONN_STATUS_0_ORIENTATION_REVERSED in ps883x_sw_set(), causing
TYPEC_STATE_SAFE to assert an unintended hardware reset, and flips lane
polarity in nb7vpq904m and fsa4480.

> +	if (dp_active)
> +		svid =3D USB_TYPEC_DP_SID;
> +	else if (tbt_active)
> +		svid =3D USB_TYPEC_TBT_SID;
> +	else
> +		svid =3D 0;

[Severity: High]
Does deleting pmic_glink_altmode leave Type-C retimers and muxes
unconfigured for USB3 and audio/debug accessories?

For devices already connected at boot or after a PDR restart,
ucsi_register_port() never calls ucsi_partner_change() or typec_set_mode(),
and when pmic_glink_ucsi_registered() replays altmode_work for
MUX_CTRL_STATE_USB3_ONLY, svid, cable_vdo, usb4, and dp_active are all
zero/false so change stays false.  On hotplug, ucsi_partner_change() also
skips typec_set_mode(con->port, TYPEC_STATE_USB) whenever
PARTNER_FLAG_ALT_MODE is set even if no altmode is entered.  Without a
typec_set_mode() call, retimers like ps883x stay in hardware reset (where
ps883x_sw_set() returns early) and ptn36502 stays in deep power-saving OFF
mode, breaking USB3 SuperSpeed links.

> +	spin_lock_irqsave(&port->lock, flags);
> +	if (dp_active)
> +		port->partner_modes |=3D PMIC_GLINK_UCSI_PARTNER_DP;
> +	if (tbt_active)
> +		port->partner_modes |=3D PMIC_GLINK_UCSI_PARTNER_TBT;
> +	if (port->cam_svid !=3D svid || port->cable_vdo !=3D cable_vdo) {
> +		port->cam_svid =3D svid;
> +		port->cable_vdo =3D cable_vdo;
> +		port->cam_pending =3D true;
> +		change =3D true;
> +	}

[Severity: Medium]
Are early PAN notifications permanently dropped if they arrive before the
UCSI PPM reports CONNECTED=3D1 or registers con->partner?

PAN messages arrive on an independent PMIC GLINK channel.  If
handle_altmode() triggers ucsi_connector_change() before the PPM reports
CONNECTED=3D1, pmic_glink_ucsi_connector_status() calls
pmic_glink_ucsi_forget_partner() and wipes the PAN state:

CPU0                              CPU1
pmic_glink_ucsi_handle_altmode()
  port->cam_pending =3D true
  ucsi_connector_change()
  pmic_glink_altmode_request(ACK)
                                  ucsi_handle_connector_change()
                                    get_connector_status() (CONNECTED=3D0)
                                      port->cam_pending =3D false
                                    pmic_glink_ucsi_connector_status()
                                      pmic_glink_ucsi_forget_partner()  <--=
 wiped

Even if CONNECTED=3D1 is set without CONNECT_CHANGE (leaving con->partner
NULL), ucsi_handle_connector_change() skips PARTNER_CHANGE and
ucsi_partner_task() drops CAM_CHANGE, leaving altmodes unconfigured until
replug.

> +	if (port->usb4 !=3D usb4) {
> +		port->usb4 =3D usb4;
> +		port->partner_pending =3D true;
> +		change =3D true;
> +	}
> +	if (dp_active) {
> +		port->attention_pending =3D true;
> +		change =3D true;
> +	}
> +	spin_unlock_irqrestore(&port->lock, flags);

[Severity: Medium]
Can a Thunderbolt 3 or USB4 device connected at boot miss its
ucsi_connector_change() replay when handle_altmode() runs before ucsi->ntfy
is set?

In ucsi_init(), ucsi->connector is published before the blocking
UCSI_SET_NOTIFICATION_ENABLE IPC, while ucsi->ntfy is assigned only after
it returns:

CPU0                              CPU1
ucsi_init()
  ucsi->connector =3D connector
  ucsi_send_command(SET_NTFY...)
                                  pmic_glink_ucsi_handle_altmode()
                                    port->cam_svid =3D svid
                                    port->cam_pending =3D true
                                    ucsi_connector_change()
                                      !(ucsi->ntfy & CONN_CHANGE)  <-- drop=
ped
  ucsi->ntfy =3D ntfy
  pmic_glink_ucsi_registered()
    queue_work(altmode_work)
                                  pmic_glink_ucsi_handle_altmode()
                                    cam_svid =3D=3D svid, !dp_active  <-- s=
kipped

Because the replay only checks state deltas and dp_active rather than
already-pending cam_pending or partner_pending flags, a TBT3 or USB4 device
remains unconfigured until replug.

> +	if (change)
> +		ucsi_connector_change(ucsi->ucsi, idx + 1);

[Severity: Medium]
Does routing PAN altmode and HPD notifications through
ucsi_connector_change() introduce an unconditional 1-second delay and 4
synchronous GLINK RPCs per event?

ucsi_handle_connector_change() first runs ucsi_get_connector_status() (4
synchronous PMIC GLINK round-trips) and then handles CAM_CHANGE via
ucsi_partner_task(con, ucsi_check_altmodes, 1, HZ), deferring partner
altmode registration by 1 second.  On initial DP hotplug and boot replay,
ucsi_displayport_attention() returns early until ucsi_check_altmodes()
fires 1 second later, delaying mux/retimer setup and HPD delivery compared
to the deleted pmic_glink_altmode driver.

> +out:
> +	mutex_unlock(&ucsi->register_lock);
> +
> +	if (ack)
> +		pmic_glink_altmode_request(ucsi, ALTMODE_PAN_ACK, idx);
> +}

[Severity: High]
Does sending ALTMODE_PAN_ACK here acknowledge mode-switch completion to
firmware before any mux, retimer, or HPD configuration has actually run?

ucsi_connector_change() only schedules con->work asynchronously, which in
turn defers ucsi_check_altmodes() by 1 second before configuring retimers
such as ps883x (which requires register programming plus a 30ms settling
delay).  Acknowledging immediately races with firmware DP/TBT3/USB4 link
training and allows firmware to send the next PAN notification immediately,
overwriting single-slot port->mode, hpd_state, and hpd_irq before
GET_ATTENTION_VDO or GET_CAM_CS consumes them (silently dropping short
hpd_irq pulses).

[ ... ]

>  	if (!ucsi->ucsi_registered && pd_running) {
> +		u32 val =3D 0;
> +		int ret;
> +
> +		/* Set OS to installer for now to restrict USB4/TBT negotiation */
> +		if (device_is_compatible(ucsi->dev, "qcom,glymur-pmic-glink")) {
> +			val =3D FIELD_PREP(PAN_EN_VERSION, 1) |
> +			      FIELD_PREP(PAN_EN_OS_TYPE, PAN_EN_OS_INSTALLER);
> +		}
> +
> +		ret =3D pmic_glink_altmode_request(ucsi, ALTMODE_PAN_EN, val);
> +		if (ret)
> +			dev_err(ucsi->dev, "failed to request altmode notification: %d\n", re=
t);
> +
>  		ucsi_register(ucsi->ucsi);
>  		ucsi->ucsi_registered =3D true;

[Severity: Medium]
Can a fast PDR DOWN-to-UP bounce skip re-sending ALTMODE_PAN_EN to the
restarted firmware?

pmic_glink_ucsi_pdr_notify() overwrites the single boolean ucsi->pd_running
and schedules register_work:

CPU0                              CPU1
pmic_glink_ucsi_pdr_notify(DOWN)
  ucsi->pd_running =3D false
  schedule_work(register_work)
pmic_glink_ucsi_pdr_notify(UP)
  ucsi->pd_running =3D true
                                  pmic_glink_ucsi_register()
                                    ucsi_registered && pd_running  <-- no-op

Unlike the deleted pmic_glink_altmode driver, which scheduled enable_work
on every SERVREG_SERVICE_STATE_UP, both branches of
pmic_glink_ucsi_register() are skipped and PAN notifications remain
permanently disabled on the restarted firmware.

[ ... ]

> -static unsigned long quirk_sc8180x =3D UCSI_NO_PARTNER_PDOS;
> -static unsigned long quirk_sc8280xp =3D UCSI_NO_PARTNER_PDOS | UCSI_DELA=
Y_DEVICE_PDOS;
> -static unsigned long quirk_sm8450 =3D UCSI_DELAY_DEVICE_PDOS;
> +static unsigned long quirk_glymur =3D UCSI_DELAY_DEVICE_PDOS;
> +static unsigned long quirk_sc8180x =3D UCSI_NO_PARTNER_PDOS | UCSI_ALTMO=
DE_STATUS;
> +static unsigned long quirk_sc8280xp =3D UCSI_NO_PARTNER_PDOS | UCSI_DELA=
Y_DEVICE_PDOS |
> +				      UCSI_ALTMODE_STATUS | UCSI_USB4_PARTNER_FLAGS;
> +static unsigned long quirk_sm8450 =3D UCSI_DELAY_DEVICE_PDOS | UCSI_ALTM=
ODE_STATUS;
>  static unsigned long quirk_x1e80100 =3D UCSI_DELAY_DEVICE_PDOS | UCSI_US=
B4_IMPLIES_USB |
> -				      UCSI_USB4_PARTNER_FLAGS;
> +				      UCSI_USB4_PARTNER_FLAGS | UCSI_ALTMODE_STATUS;
> =20
>  static const struct of_device_id pmic_glink_ucsi_of_quirks[] =3D {
> -	{ .compatible =3D "qcom,glymur-pmic-glink", .data =3D &quirk_sm8450, },
> +	{ .compatible =3D "qcom,glymur-pmic-glink", .data =3D &quirk_glymur, },
>  	{ .compatible =3D "qcom,kaanapali-pmic-glink", .data =3D &quirk_sm8450,=
 },
>  	{ .compatible =3D "qcom,qcm6490-pmic-glink", .data =3D &quirk_sc8280xp,=
 },

[Severity: Low]
Should qcom,qcm6490-pmic-glink use a separate quirk mask without
UCSI_USB4_PARTNER_FLAGS?

The commit message states that UCSI_USB4_PARTNER_FLAGS is set only on SoCs
supporting USB4, but adding it to quirk_sc8280xp also enables it on
qcom,qcm6490-pmic-glink, which has no USB4 hardware and will inspect
reserved UCSI 1.2 partner flag bits.

[ ... ]

> @@ -516,10 +1495,13 @@ static int pmic_glink_ucsi_probe(struct auxiliary_=
device *adev,
>  static void pmic_glink_ucsi_remove(struct auxiliary_device *adev)
>  {
>  	struct pmic_glink_ucsi *ucsi =3D dev_get_drvdata(&adev->dev);
> +	int i;
> =20
>  	/* Callbacks can queue work until devres releases the client */
>  	disable_work_sync(&ucsi->notify_work);
>  	disable_work_sync(&ucsi->register_work);
> +	for (i =3D 0; i < PMIC_GLINK_MAX_PORTS; i++)
> +		disable_work_sync(&ucsi->ports[i].altmode_work);
> =20
>  	/* register_work may have unregistered the instance already */
>  	if (ucsi->ucsi_registered) {

[Severity: Medium]
Can pmic_glink_ucsi_callback() use-after-free ucsi->ucsi->connector after
ucsi_unregister() runs here or on PDR down?

On non-sc8180x platforms, pmic_glink_ucsi_notify_ind() invokes
ucsi_notify_common() synchronously from the RPMSG callback rather than via
notify_work.  Because ucsi_unregister() frees ucsi->connector without
clearing ucsi->connector, ucsi->ntfy, or ucsi->cap.num_connectors, and
devres only releases ucsi->client after pmic_glink_ucsi_remove() returns,
an in-flight UC_UCSI_USBC_NOTIFY_IND can schedule work on freed slab
memory:

CPU0                              CPU1
pmic_glink_ucsi_remove()
  disable_work_sync(...)
  ucsi_unregister()
    kfree(ucsi->connector)
                                  pmic_glink_ucsi_callback()
                                    pmic_glink_ucsi_notify_ind()
                                      ucsi_notify_common()
                                        ucsi_connector_change()
                                          schedule_work(&con->work)  <-- UAF
  devres releases ucsi->client

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D34
