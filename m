Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293531;
	b=ZyfL0QQw/pKD5qkV/+UWI55ffUgXJIm7SsJ4jlVfj8OX22IXxkt7zEQ42kInSTFSNL0I
	 nI2MuiuxLIWiuh/A8qddHu+EWPiX5wgIzlhErYFdqv07tnHxDxKfZd8pTRRjkQryzv+Qr
	 gHQgSgh2PNBPZb8e/ogiY+kpmP9FUquRmyIb6mL++43oM0MBdOnoDe4aI96fxkdQnHsSg
	 NuVtZpZ3JrbJWeAjrJeeWCvllSIbcrL3+47CFUDLUTuPAjdOuctJNYQ2xP6pq7u/7BTnE
	 wCItAHlCs1rI8Cbm2LCyj6iLsbDlzDDP7YzAaG7GcCbkd4VDd8L3M1Q3OX36U2UhFHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AIqdRz0GraVJw/idP+jLTk7v+dnTiscSXiquSLseYDM=;
	b=B1qP7Mxb8OFo/sFd69RiafIqVbYqptSTweVKDQr1ET2SSVbCSw4/zTuhkCxIBHWfZgEp
	 zTkWzzdM7a+SavhMPcIcnxg/9K8/NInTyE9r5x7lAwSv/+jgqbJOM7UCiwVbhl5IZRmqa
	 KY2T1JZypdD6ilin/o8Y/ZgjRISU30AmualWgW/gTaZcLQQSs0LKlDpqOINaYDPpojY6f
	 i65ixsSj7qMrttw6pPV4vjCdHBRECacO3eR8ty0+YSffnexsTv+EYcqrGP/ebput5ibAb
	 LcuPkjr7fRDpSQXuwO5oN+dQnV1Ur5MQpmnu6IwhC86bmD2EoHoFifkDagoF4V63URg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcklZ0wA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E70F606A32A;
	Sat, 26 Dec 2026 13:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcklZ0wA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8F021F000DC;
	Sat, 26 Dec 2026 13:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293531;
	bh=AIqdRz0GraVJw/idP+jLTk7v+dnTiscSXiquSLseYDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jcklZ0wAILPsrJYfBS9BGDPNf10hxdmVmubd4znmf7k/UetzQ4YKoPD0Lf2Q8Ake6
	 9wnPcGNuFtilYf3OlUIJ9KVwFLa76KTDMkCfSIevc6sE+JIGFI+tY96pvrtOimq1C8
	 Y5KKwJJg+/3Pv1DstOMbGDDoUzvI2/Al1Jm41nvaHtAMBnjOtzoNrbG3NVhg2GJAfE
	 eF4edC5z6mTepen8+/cdPPLCJAGTVhweN8eFoMnSs78PzCsXTU9y337ASmoDsfFgqS
	 fjE58g9BoyWMYdJl4rYdgFxWF+UjsNUmfeb7JccUrzE18Kn8mt6iUH67sBlscVw9zh
	 WK2eRICs+1tkg==
Message-ID: <sashiko-outbox-289000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/35] usb: typec: ucsi: displayport: follow the
 configuration chosen by the PPM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-16-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-16-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:58:50 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] usb: typec: ucsi: -EBUSY in ucsi_displayport_enter() leaves mux
  in safe state
- [High] usb: typec: ucsi: GET_CAM_CS fallback always fails
  DP_CMD_CONFIGURE
- [High] usb: typec: ucsi: ucsi_displayport_enter() stalls DP without
  GET_ATTENTION_VDO
- [High] usb: typec: ucsi: failed GET_CAM_CS rejects DP_CMD_CONFIGURE
  with -EOPNOTSUPP
- [High] usb: typec: ucsi: AB-BA deadlock in ucsi_handle_attention() for
  NVIDIA VLink
- [Medium] usb: typec: ucsi: ucsi_displayport_conf_mismatch() ignores
  DP_CONF_CURRENTLY
- [Medium] usb: typec: ucsi: mutating dp->alt->vdo breaks sysfs ABI and
  pin capabilities
- [Medium] usb: typec: ucsi: unsynchronized two-step update of
  dp->alt->vdo races readers
--

commit 12d8c139f8160e575803218c23eaa0e75a5d82b0
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: displayport: follow the configuration chosen by the PPM

This commit uses UCSI 2.0 GET_CAM_CS on PPMs without alternate mode
override to restrict the port DisplayPort altmode VDO to the pin
assignment chosen by the PPM, reject mismatched Configure commands, and
wait for the PPM to enter the mode.

> diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucs=
i/displayport.c
> index 424677b176bb2..330373bd3cc7f 100644
> --- a/drivers/usb/typec/ucsi/displayport.c
> +++ b/drivers/usb/typec/ucsi/displayport.c

[ ... ]

> @@ -51,6 +54,64 @@ struct ucsi_dp {
>   * -EOPNOTSUPP.
>   */
> =20
> +static bool ucsi_displayport_follows_ppm(struct ucsi_dp *dp)
> +{
> +	return !dp->override && ucsi_cam_cs_supported(dp->con->ucsi);
> +}
> +
> +static void ucsi_displayport_follow_ppm(struct ucsi_dp *dp)
> +{
> +	struct ucsi_connector *con =3D dp->con;
> +	struct ucsi_cam_cs cs =3D {};
> +	u8 pins =3D 0;
> +	u64 command;
> +	u8 cur;
> +	int ret;
> +
> +	if (!ucsi_displayport_follows_ppm(dp))
> +		return;
> +
> +	dp->ppm_conf =3D 0;
> +
> +	command =3D UCSI_GET_CURRENT_CAM | UCSI_CONNECTOR_NUMBER(con->num);
> +	ret =3D ucsi_send_command(con->ucsi, command, &cur, sizeof(cur));
> +	if (ret < 0 || cur >=3D UCSI_MAX_ALTMODES || con->port_altmode[cur] !=
=3D dp->alt)
> +		goto out;
> +
> +	command =3D UCSI_GET_CAM_CS | UCSI_CONNECTOR_NUMBER(con->num) |
> +		  FIELD_PREP(UCSI_GET_CAM_CS_OFFSET_MASK, cur);
> +	ret =3D ucsi_send_command(con->ucsi, command, &cs, sizeof(cs));
> +	if (ret < 0) {
> +		dev_err(&dp->alt->dev, "GET_CAM_CS failed (%d)\n", ret);
> +		goto out;
> +	}
> +
> +	if (ret < offsetof(struct ucsi_cam_cs, vdo[1]) || cs.cur !=3D cur || !c=
s.num_vdos)
> +		goto out;
> +
> +	dp->ppm_conf =3D cs.vdo[0];
> +	pins =3D DP_CONF_GET_PIN_ASSIGN(dp->ppm_conf) & dp->pin_assignments;
> +
> +out:
> +	if (!pins)
> +		pins =3D dp->pin_assignments;

[Severity: High]
When this fallback path runs, does every subsequent DP_CMD_CONFIGURE fail
with -EOPNOTSUPP?

If GET_CAM_CS fails or returns no usable configuration VDO, dp->ppm_conf
stays 0 while dp->alt->vdo advertises all pin assignments so dp_altmode
can pick one.  In ucsi_displayport_vdm(), ucsi_displayport_follows_ppm()
remains true and ucsi_displayport_conf_mismatch() compares the chosen
non-zero pin assignment against DP_CONF_GET_PIN_ASSIGN(dp->ppm_conf)
(0), rejecting initial configuration before dp->initialized is even set.

As a result, the mux is never configured for DisplayPort and pending HPD
events are never delivered.  Falling back to the non-override
dp->initialized check when dp->ppm_conf has no valid pin assignment
would let the fallback work.

> +	/* Make the alternate mode driver pick the pin assignment the PPM uses =
*/
> +	dp->alt->vdo &=3D ~GENMASK(23, 8);
> +	dp->alt->vdo |=3D FIELD_PREP(GENMASK(15, 8), pins) |
> +			FIELD_PREP(GENMASK(23, 16), pins);
> +}

[Severity: Medium]
Does mutating dp->alt->vdo in place break the /sys/bus/typec/.../vdo ABI
and discard port pin capabilities?

vdo_show() exposes dp->alt->vdo directly as the static Discover Modes
VDO for the port altmode, so overwriting bits 23..8 turns it into the
active partner pin mask.  It also replaces any firmware-advertised pin
assignments outside C/D/E with hardcoded dp->pin_assignments, and leaves
dp->alt->vdo narrowed if the PPM exits DisplayPort mode while the
partner stays connected, since it is only restored in
ucsi_displayport_remove_partner().

[Severity: Medium]
Can this two-step update of dp->alt->vdo race with readers that do not
hold con->lock?

dp->alt->vdo is cleared and rewritten in two plain statements under
con->lock (here and in ucsi_displayport_remove_partner()), briefly
leaving bits 23..8 zeroed while dp_altmode_pin_assignments(),
dp_altmode_probe(), and sysfs vdo_show() read it without con->lock:

CPU0                                CPU1
ucsi_displayport_work()             ucsi_handle_connector_change()
  typec_altmode_attention()           mutex_lock(&con->lock)
    dp_altmode_attention()            ucsi_displayport_attention()
      mutex_lock(&dp->lock)             ucsi_displayport_follow_ppm()
      dp_altmode_status_update()          dp->alt->vdo &=3D ~GENMASK(23, 8);
        dp_altmode_pin_assignments()
          read dp->port->vdo  <-- sees zeroed bits 23..8
                                          dp->alt->vdo |=3D ...;

Seeing zeroed pin bits causes dp_altmode_status_update() to fail
dp_altmode_configure() with -EINVAL and drop HPD notifications, or
causes a concurrent dp_altmode_probe() to fail permanently with -ENODEV.
Writing the new value in a single WRITE_ONCE() (or avoiding mutating
dp->alt->vdo) would at least eliminate the intermediate-zero window.

> +/* Only the pin assignment chosen by the PPM can be configured */
> +static bool ucsi_displayport_conf_mismatch(struct ucsi_dp *dp, int cmd,
> +					   const u32 *data, int count)
> +{
> +	if (cmd !=3D DP_CMD_CONFIGURE || count < 2)
> +		return false;
> +
> +	return DP_CONF_GET_PIN_ASSIGN(data[0]) !=3D DP_CONF_GET_PIN_ASSIGN(dp->=
ppm_conf);
> +}

[Severity: Medium]
Should ucsi_displayport_conf_mismatch() also check DP_CONF_CURRENTLY
(bits 1:0) rather than only the pin assignment bits?

In ucsi_displayport_vdm(), this check replaces the !dp->override &&
dp->initialized guard.  Writing to sysfs displayport/configuration runs
configuration_store(), which changes DP_CONF_CURRENTLY while keeping
bits 15:8 intact, so ucsi_displayport_conf_mismatch() returns false and
the write silently succeeds as a no-op instead of returning -EOPNOTSUPP.
That commits a bogus dp->data.conf and notifies the mux with a mode the
PPM never entered.

[ ... ]

> @@ -79,6 +140,12 @@ static int ucsi_displayport_enter(struct typec_altmod=
e *alt, u32 *vdo)
>  			goto err_unlock;
>  	}
> =20
> +	/* The PPM enters the mode on its own, wait for it */
> +	if (cur =3D=3D 0xff && ucsi_displayport_follows_ppm(dp)) {
> +		ret =3D -EBUSY;
> +		goto err_unlock;
> +	}
> +

[Severity: High]
Does returning -EBUSY here leave the Type-C mux and retimer stuck in
TYPEC_STATE_SAFE?

Before invoking ops->enter(), typec_altmode_enter() unconditionally
transitions the port to safe state:

drivers/usb/typec/bus.c:typec_altmode_enter() {
	/* Moving to USB Safe State */
	ret =3D typec_altmode_set_state(adev, TYPEC_STATE_SAFE, NULL);
	if (ret)
		return ret;

	/* Enter Mode */
	return pdev->ops->enter(pdev, vdo);
}

When a DisplayPort-capable USB-C hub or dock connects and the PPM keeps
the port in USB mode (cur =3D=3D 0xff), ucsi_partner_change() sets
TYPEC_STATE_USB, then dp_altmode_work() calls typec_altmode_enter() and
silently ignores -EBUSY.  Neither typec_altmode_enter() nor
dp_altmode_work() restores TYPEC_STATE_USB, leaving USB3 SuperSpeed
disconnected.

[ ... ]

> @@ -383,6 +458,8 @@ void ucsi_displayport_attention(struct typec_altmode =
*alt, u32 status)
>  	dp->status =3D status;
>  	dp->status_valid =3D true;
> =20
> +	ucsi_displayport_follow_ppm(dp);
> +

[Severity: High]
Does ucsi_handle_attention() (added in commit "usb: typec: ucsi: handle
the Attention VDO") deadlock on NVIDIA VirtualLink altmodes and skip
this ucsi_displayport_follow_ppm() call?

ucsi_register_altmodes() registers non-debug USB_TYPEC_NVIDIA_VLINK_SID
port altmodes via ucsi_register_displayport(), and nvidia_altmode_probe()
binds dp_altmode_ops on the partner side.  Because ucsi_handle_attention()
only checks alt->svid =3D=3D USB_TYPEC_DP_SID, it calls
typec_altmode_attention() directly under con->lock for VirtualLink,
inverting the lock order against dp_altmode_work():

CPU0                              CPU1
----                              ----
lock(&con->lock)
                                  lock(&dp->lock)
lock(&dp->lock)
                                  lock(&con->lock)

 *** DEADLOCK ***

CPU0: ucsi_handle_connector_change() -> ucsi_handle_attention() ->
      typec_altmode_attention() -> dp_altmode_attention()
CPU1: dp_altmode_work() -> typec_altmode_enter() ->
      ucsi_displayport_enter() -> ucsi_con_mutex_lock()

This permanently wedges connector event handling (including disconnect)
on that port, and also bypasses ucsi_displayport_follow_ppm() on
Attention events for VirtualLink.

[ ... ]

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index a18234311333f..45200f027080e 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1465,6 +1465,14 @@ static int ucsi_check_cable(struct ucsi_connector =
*con)
>  	return 0;
>  }
> =20
> +bool ucsi_cam_cs_supported(struct ucsi *ucsi)
> +{
> +	if (!(ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS))
> +		return false;
> +
> +	return ucsi->version >=3D UCSI_VERSION_2_0;
> +}
> +

[Severity: High]
Can DisplayPort activation stall permanently on UCSI 2.0+ PPMs that lack
UCSI_CAP_GET_ATTENTION_VDO?

ucsi_cam_cs_supported() does not check UCSI_CAP_GET_ATTENTION_VDO, so
ucsi_displayport_follows_ppm() returns true even when
ucsi_attention_supported() is false.  If the partner connects before the
PPM enters DisplayPort mode (cur =3D=3D 0xff), ucsi_displayport_enter()
returns -EBUSY without setting dp->enter_deferred, dp_altmode_work()
drops back to DP_STATE_IDLE, and no Attention VDO can ever arrive to
wake it once the PPM enters the mode.

[Severity: High]
What happens on a UCSI 2.0+ PPM that does not implement the optional
GET_CAM_CS command?

GET_CAM_CS has no dedicated feature bit in ucsi_capability.features, so
a PPM that does not implement it responds with UCSI_CCI_NOT_SUPPORTED
(-EOPNOTSUPP).  Because ucsi_cam_cs_supported() keeps returning true,
ucsi_displayport_follow_ppm() logs an error and leaves dp->ppm_conf at
0, causing ucsi_displayport_conf_mismatch() to reject every
DP_CMD_CONFIGURE with -EOPNOTSUPP and ucsi_displayport_enter() to keep
returning -EBUSY on cur =3D=3D 0xff, permanently breaking DisplayPort on
those systems.  Disabling GET_CAM_CS usage on -EOPNOTSUPP would avoid
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D16
