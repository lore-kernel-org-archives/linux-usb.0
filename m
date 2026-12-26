Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293843;
	b=h0weFBjFU6tMaLEe/NooIa+Hjd2hYc7d2vyqT3UEKapVI9L7IHONh361/Iy5CR8djGyj
	 3elJI7wRK7AXX5eKRr/NmNd2+9DFb7TJg9qoN9BFqZeTQ9BjfJ2CcjnqCILeFcUqPsOKT
	 uCtRTcA7dlLWaqkqUP4B53/qy9tV7w6YMJESLZ93PvXTrnDb0UbHSiL7su9WWT7445ofW
	 5fhK0ahuO232+hxbC7i+13Ljy2BbmF30djZcD+KGoFsOiJE1pcqk/54ju3yqHLTYXDJf+
	 L8C1dQeQs7RtXKc4FGuk/QP9owItRs5Mi9wEz85eZbwY4LVdz937Vx3QJVq+a06FqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=elewUopHDgbkq9aAXb1XEVnJU4U8yWSnd3Az9jBRQO8=;
	b=JmIsEOkazhCEY8l2QeAgYXpB7JeBeegpaZ9LH/rvflC7HwvYjwRkA+hI8FuZzTntbDue
	 7iX4gVtcNG0GgQwTrL752tjxqPgkES8zjDbqAZhNNgHuVp49c8KSXj51/Tc+srGwGePey
	 QP4vgTeiiT9yZ2U5ENtL9saRTrZosi6e7AegO8/c8146HX0Em0umYfKG6lCI5esJbfD2N
	 syfLU7CS7bS2HkUQIky7AnPRKfrWiDx4wciFG5Y7YCNE9rNQpDXRszlyp1KSLK00R57Ff
	 MUwoQYeecqOb8udOTo698IAXyw7yokJrHwNRDUEa75v9Vr2v5THcADaM0pzVOIQyCCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgaz+Aqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2B6606A31A;
	Sat, 26 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgaz+Aqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920D21F000D9;
	Sat, 26 Dec 2026 14:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293843;
	bh=elewUopHDgbkq9aAXb1XEVnJU4U8yWSnd3Az9jBRQO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgaz+Aqk+aepCS5sAPN9p4liRNHq5WmxWhTBUqe4jbTGrcaXc0DpYefCnUyFqngoB
	 26CnDoQTnOFsdaRgVKjjrduoXivPlYo9QSB1IdOYhQV42j9URiquvyn2OK/DY8lWUL
	 taAhzfQSqeNzU7A+KohTfhl4dRfnysrIqdHDZ+uB39VAnt+Ulz5bUR6VUjj45IlhXX
	 nDXzF/nNOxTbojnk73lmxen4wxiJwRljUBp4aKXR9GqLrdPT9/a9E0H+S0D7e/92l0
	 eXGdpX+Pjl6aKuEecIPsfOgvnLuQk9/fke+20BKvIfVJ9Tu2JBpNqQZnt73NWMZbuV
	 Z1g5BOLA8iLQg==
Message-ID: <sashiko-outbox-289011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/35] usb: typec: ucsi: handle the Attention VDO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-15-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-15-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:04:03 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] usb: typec: ucsi: lockless VDM field race in
  ucsi_displayport_work()
- [High] usb: typec: ucsi: VirtualLink miss and deadlock in
  ucsi_handle_attention()
- [Medium] usb: typec: ucsi: ucsi_displayport_exit() leaves stale DP
  attention state
- [Medium] usb: typec: ucsi: stale attention_sent stalls
  ucsi_displayport_enter()
- [Medium] usb: typec: ucsi: ucsi_displayport_attention() dispatches
  mid-handshake
- [Medium] usb: typec: ucsi: stale VDM fields kept on DP partner removal
- [Medium] usb: typec: ucsi: TOCTOU race on attention_pending in
  ucsi_displayport_work()
- [Medium] usb: typec: ucsi: DP IRQ_HPD and status changes dropped or
  overwritten
- [Medium] usb: typec: ucsi: GET_ATTENTION_VDO never queried on boot or
  resume
- [Medium] usb: typec: ucsi: Attention handling conflicts with
  ucsi_itepd DP control
- [Medium] usb: typec: ucsi: stale DP status persists across disconnect
--

commit 7087acf15475c8eb097d0c2ae81a537ad8634ebe
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: handle the Attention VDO

This patch reads GET_ATTENTION_VDO on UCSI 2.0+ Attention change events and
forwards the status to port alternate modes, using the reported DP status in
place of the guessed one in the UCSI DisplayPort driver.

> diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucs=
i/displayport.c
> index 4f2fc9b07e6de..424677b176bb2 100644
> --- a/drivers/usb/typec/ucsi/displayport.c
> +++ b/drivers/usb/typec/ucsi/displayport.c

[ ... ]

> @@ -76,9 +85,25 @@ static int ucsi_displayport_enter(struct typec_altmode=
 *alt, u32 *vdo)
>  		else
>  			ret =3D -EINVAL;
> =20
> -		goto err_unlock;
> +		if (ret)
> +			goto err_unlock;
> +
> +		/* Entered by the PPM, ACK it once there is a status to report */
> +		if (!dp->status_valid) {
> +			dp->enter_deferred =3D true;
> +			goto err_unlock;
> +		}
> +
> +		/* The Attention already sent configures the mode */
> +		if (dp->attention_sent) {
> +			ret =3D -EBUSY;
> +			goto err_unlock;
> +		}
>  	}

[Severity: Medium]
Can a stale dp->attention_sent permanently stall ucsi_displayport_enter()
after a driver unbind/rebind or a failed configure?

ucsi_displayport_work() sets dp->attention_sent whenever it runs while
!dp->initialized, even if no partner driver is bound yet, and
ucsi_displayport_vdm() never clears it once DP_CMD_CONFIGURE succeeds.
ucsi_displayport_enter() only clears dp->attention_sent under
!dp->override && dp->initialized.

On an override-capable PPM (or a non-override PPM where the driver is
unbound before dp->initialized becomes true), rebinding typec_displayport
while the PPM stays in the DP CAM hits this -EBUSY return.  dp_altmode_work=
()
ignores -EBUSY and goes idle, leaving DisplayPort unconfigured until
disconnect.

[ ... ]

> @@ -152,31 +177,40 @@ static int ucsi_displayport_exit(struct typec_altmo=
de *alt)
>  }
> =20
>  /*
> - * We do not actually have access to the Status Update VDO, so we have t=
o guess
> - * things.
> + * Unless the PPM reported the partner's status with an Attention, we do=
 not
> + * have access to the Status Update VDO, so we have to guess things.
>   */
> -static int ucsi_displayport_status_update(struct ucsi_dp *dp)
> +static u32 ucsi_displayport_get_status(struct ucsi_dp *dp)
>  {
>  	u32 cap =3D dp->alt->vdo;
> +	u32 status =3D DP_STATUS_ENABLED;
> =20
> -	dp->data.status =3D DP_STATUS_ENABLED;
> +	if (dp->status_valid)
> +		return dp->status & ~DP_STATUS_IRQ_HPD;

[Severity: Medium]
Should ucsi_displayport_exit() reset dp->initialized, dp->status_valid,
dp->status, and the other Attention state fields?

When dp->override is set and a partner Attention with DP_STATUS_EXIT_DP_MODE
triggers ucsi_displayport_exit(), dp->status keeps DP_STATUS_EXIT_DP_MODE
and dp->status_valid stays true.  On re-entry, ucsi_displayport_get_status()
returns that stale status, causing dp_altmode_status_update() to immediately
exit the mode again.

Leaving dp->initialized true after exit also lets ucsi_displayport_attentio=
n()
deliver Attentions to the inactive altmode driver while the mode is exited.

[ ... ]

> @@ -252,6 +286,10 @@ static int ucsi_displayport_vdm(struct typec_altmode=
 *alt,
>  					ucsi_altmode_update_active(dp->con);
>  				else
>  					dp->initialized =3D true;
> +
> +				if (dp->status_valid &&
> +				    (dp->status ^ dp->status_reported) & DP_STATUS_HPD_STATE)
> +					dp->attention_pending =3D true;
>  			}
>  			break;

[Severity: Medium]
Does this drop DP_STATUS_IRQ_HPD and non-HPD_STATE status transitions?

ucsi_displayport_get_status() masks out DP_STATUS_IRQ_HPD without clearing
it in dp->status, and this check only compares DP_STATUS_HPD_STATE against
dp->status_reported.  An IRQ_HPD (or another status bit change such as
DP_STATUS_EXIT_DP_MODE) present before Configure is never delivered and
stays stale in dp->status.

Similarly, ucsi_displayport_attention() unconditionally overwrites
dp->status =3D status, so a second Attention arriving before
ucsi_displayport_work() runs silently discards a pending DP_STATUS_IRQ_HPD
pulse.

[ ... ]

> @@ -279,16 +317,33 @@ static const struct typec_altmode_ops ucsi_displayp=
ort_ops =3D {
>  static void ucsi_displayport_work(struct work_struct *work)
>  {
>  	struct ucsi_dp *dp =3D container_of(work, struct ucsi_dp, work);
> +	u32 status;
>  	int ret;
> =20
> -	ret =3D typec_altmode_vdm(dp->alt, dp->header,
> -				dp->vdo_data, dp->vdo_size);
> -	if (ret)
> -		dev_err(&dp->alt->dev, "VDM 0x%x failed\n", dp->header);
> +	if (dp->header) {
> +		ret =3D typec_altmode_vdm(dp->alt, dp->header,
> +					dp->vdo_data, dp->vdo_size);
> +		if (ret)
> +			dev_err(&dp->alt->dev, "VDM 0x%x failed\n", dp->header);
> =20
> -	dp->vdo_data =3D NULL;
> -	dp->vdo_size =3D 0;
> -	dp->header =3D 0;
> +		dp->vdo_data =3D NULL;
> +		dp->vdo_size =3D 0;
> +		dp->header =3D 0;
> +	}

[Severity: High]
Is there a data race on dp->header, dp->vdo_data, and dp->vdo_size now that
ucsi_displayport_attention() schedules dp->work asynchronously?

All writers modify these fields under con->lock, while
ucsi_displayport_work() reads and zeroes them without holding con->lock.  In
ucsi_displayport_vdm(), dp->header is written before
ucsi_displayport_configure() sleeps in ucsi_send_command():

CPU0                                CPU1
ucsi_displayport_vdm()
  ucsi_con_mutex_lock(dp->con)
  dp->header =3D VDO(...)
  ucsi_displayport_configure()
    /* sleeps in SET_NEW_CAM */
                                    ucsi_displayport_work()
                                      if (dp->header)
                                        typec_altmode_vdm(...) <-- partial
                                        dp->header =3D 0;
  dp->header |=3D VDO_CMDT(ACK) <-- corrupted header (SVID=3D0, CMD=3D0)

Without locking, a torn read during DP_CMD_STATUS_UPDATE can also pass
dp->vdo_size =3D=3D 2 with dp->vdo_data =3D=3D NULL into dp_altmode_vdm(), =
causing
a NULL pointer dereference at *vdo.  Snapshotting and clearing the VDM
fields under ucsi_con_mutex_lock() before calling typec_altmode_vdm() would
close both races.

> +
> +	if (!dp->attention_pending || !ucsi_con_mutex_lock(dp->con))
> +		return;
> +
> +	dp->attention_pending =3D false;
> +	if (!dp->initialized)
> +		dp->attention_sent =3D true;

[Severity: Medium]
Should dp->attention_pending be re-checked after acquiring con->lock?

dp->attention_pending is tested before ucsi_con_mutex_lock(dp->con), so
ucsi_displayport_enter() can clear it under con->lock while this worker
waits for the lock:

CPU0                                CPU1
ucsi_displayport_enter()
  ucsi_con_mutex_lock(dp->con)
                                    ucsi_displayport_work()
                                      if (!dp->attention_pending) /* false =
*/
                                      ucsi_con_mutex_lock() /* waits */
  dp->attention_pending =3D false;
  ucsi_con_mutex_unlock(dp->con)
                                      dp->attention_pending =3D false;
                                      dp->attention_sent =3D true;
                                      typec_altmode_attention() <-- spurious

This delivers a suppressed Attention alongside CMD_ENTER_MODE ACK and
spuriously sets dp->attention_sent.

[ ... ]

> @@ -307,6 +362,43 @@ void ucsi_displayport_remove_partner(struct typec_al=
tmode *alt)
>  	dp->data.conf =3D 0;
>  	dp->data.status =3D 0;
>  	dp->initialized =3D false;
> +	dp->status_valid =3D false;
> +	dp->enter_deferred =3D false;
> +	dp->attention_pending =3D false;
> +	dp->attention_sent =3D false;
> +	dp->status =3D 0;
> +	dp->status_reported =3D 0;
> +}

[Severity: Medium]
Can canceling dp->work here leave stale dp->header, dp->vdo_data, and
dp->vdo_size for the next connected partner?

When a partner disconnects while dp->work is queued for a VDM reply,
cancel_work_sync(&dp->work) skips the cleanup in ucsi_displayport_work().
Because ucsi_displayport_attention() now schedules dp->work without writing
dp->header, the next partner can receive the previous partner's leftover VDM
reply (such as CMD_EXIT_MODE ACK) via typec_altmode_vdm().

[ ... ]

> +	partner =3D typec_altmode_get_partner(alt);
> +	if (!dp->initialized && !dp->enter_deferred &&
> +	    !(partner && partner->active))
> +		return;

[Severity: Medium]
Can checking partner->active here dispatch an Attention mid-handshake before
DP_CMD_CONFIGURE completes?

When ucsi_displayport_enter() queues CMD_ENTER_MODE ACK, dp_altmode_vdm()
sets partner->active =3D true immediately and moves dp->state to
DP_STATE_UPDATE while dp->initialized is still false.  An Attention arriving
before DP_CMD_CONFIGURE then passes this guard and causes
ucsi_displayport_work() to call typec_altmode_attention() while dp_altmode
is still in DP_STATE_UPDATE or DP_STATE_CONFIGURE.

This triggers "ATTENTION while processing state" warnings in
dp_altmode_attention() and runs mux/retimer and OOB HPD notifications
before DP_CMD_CONFIGURE finishes.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index ef9b1c9ce73f1..a18234311333f 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> +	if (alt->svid =3D=3D USB_TYPEC_DP_SID)
> +		ucsi_displayport_attention(alt, att.vdo);
> +	else
> +		typec_altmode_attention(alt, att.vdo);
> +}

[Severity: High]
Does this miss NVIDIA VirtualLink DisplayPort altmodes and cause an ABBA
deadlock by calling typec_altmode_attention() under con->lock?

ucsi_register_altmode() registers non-debug USB_TYPEC_NVIDIA_VLINK_SID
altmodes via ucsi_register_displayport(), and nvidia_altmode_probe() binds
them to dp_altmode_ops.  Falling into the else branch here bypasses
ucsi_displayport_attention() (leaving dp->status_valid false and any
dp->enter_deferred stuck) and invokes dp_altmode_attention() synchronously
while ucsi_handle_connector_change() holds con->lock:

CPU0                              CPU1
----                              ----
lock(&con->lock)
                                  lock(&dp->lock)
lock(&dp->lock)
                                  ucsi_con_mutex_lock(&con->lock)

 *** DEADLOCK ***

CPU0: ucsi_handle_connector_change() -> ucsi_handle_attention() ->
      typec_altmode_attention() -> dp_altmode_attention()
CPU1: dp_altmode_work() -> ucsi_displayport_enter() ->
      ucsi_con_mutex_lock()

Because con->work stays wedged holding con->lock, disconnect events cannot
run to clear UCSI_CONSTAT_CONNECTED and break the ucsi_con_mutex_lock()
loop.  More generally, any partner altmode driver that takes its own lock in
its attention callback faces the same inversion when called under con->lock.

[ ... ]

> @@ -1552,6 +1590,9 @@ static void ucsi_handle_connector_change(struct wor=
k_struct *work)
>  	if (change & UCSI_CONSTAT_CAM_CHANGE)
>  		ucsi_partner_task(con, ucsi_check_altmodes, 1, HZ);
> =20
> +	if ((change & UCSI_CONSTAT_ATTENTION_CHANGE) && ucsi_attention_supporte=
d(con->ucsi))
> +		ucsi_handle_attention(con);
> +

[Severity: Medium]
Can a stale dp->status persist across disconnect and leak to the next
DisplayPort partner?

Unlike UCSI_CONSTAT_PARTNER_CHANGE above, this call runs without checking
con->partner or UCSI_CONSTAT(con, CONNECTED), even after
ucsi_unregister_partner(con) has run on disconnect.
ucsi_displayport_attention() then sets dp->status and dp->status_valid =3D =
true
on the port-lifetime struct ucsi_dp before checking partner.  The same leak
happens if an Attention arrives before delayed ucsi_check_altmodes()
populates con->partner_altmode[] and the partner disconnects early, since
ucsi_unregister_altmodes() only cleans up registered partner altmodes.

When the next DisplayPort partner connects, ucsi_displayport_get_status()
returns the previous partner's stale status instead of waiting for the new
partner's Attention.

[Severity: Medium]
Is GET_ATTENTION_VDO ever queried for a DisplayPort partner already
connected at boot or across suspend/resume?

ucsi_handle_connector_change() is the only caller of
ucsi_handle_attention().  During ucsi_init(), ucsi_reset_ppm() clears
pending change bits and ucsi_register_port() runs ucsi_check_altmodes()
without querying GET_ATTENTION_VDO; ucsi_resume_work() ->
ucsi_check_connection() skips it as well.

If the PPM already entered DisplayPort mode before boot, dp->status_valid
stays false and ucsi_displayport_enter() defers indefinitely until a replug
or a new Attention event arrives.

[Severity: Medium]
Does calling ucsi_handle_attention() unconditionally conflict with glue
drivers such as ucsi_itepd that already manage GET_ATTENTION_VDO and DP
mux/retimer/HPD control?

In ucsi_handle_connector_change(), ucsi->ops->connector_status(con) calls
itepd_handle_dp_altmode(), which already queries GET_ATTENTION_VDO and
drives the connector fwnode's mux, retimer, and HPD bridge.  Running
ucsi_handle_attention() right after sends a duplicate GET_ATTENTION_VDO and
wakes dp_altmode, whose dp_altmode_configure_vdm() drives the same mux and
retimer into TYPEC_STATE_SAFE and reprograms them asynchronously alongside
ucsi_itepd, disrupting active DisplayPort links and duplicating HPD events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D15
