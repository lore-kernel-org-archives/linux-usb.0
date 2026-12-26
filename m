Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293644;
	b=KKHZ41c/By9di/cM6ZGVv4G3Atzc9wGF9yeG85F7aluNJCdt+tEEB+jkSFkMi8IBmk6U
	 aXfeBqC3E/T7C4KrKO02oskKzouwXojFipLf7HF02mW0kxNw0Jxz3dP/WejfYVPqRaEQ4
	 RTDyaqKZlLf3c90Y3MwZvHztyJeXukaoLZKlW+MzFd4Ky+/Y+McyU5Ea0ddQm3t5ehhv5
	 3C8N3dPhw9VoAWpOcOlFBLV+zeitsRGgoWFxHdhvQJHbciOm/B7Z8ZWy4tSmrv4wNPri8
	 OS6ogZxV07K3r0S69BtYumPlKKi6UZ4S1D7DZ+G1znjpFB8uq4CqCEnxyPvFWEsCC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MIbcPj40h+80yaqdyiUOrd/vR0EkbMRJ5Yb3+92UrKk=;
	b=RFoOc/uystMlqo9uKaP85whta1sUHrlAkMHJ4/WUfqnV2Nznmbcs5dj70gfaEL8KRNwh
	 iQyk67PiTAWktWppK0RLlVF1job58SgvU0nHxX5nStdYE/sP1RX0pyQzfSR7I6t7vz+7G
	 Z092MxSnh+ZKSVOF9lDRie7WgDkMnWBrHjCbBwo9jcz7SahDtVJtsuI1e7ViclLvjmPXO
	 ibx92ETDrosc0/C8D7K4YU87CGgT1ot20P3m0MVIT5LJwY95EP+J3xBRlqYbNPz1Raqbc
	 bsVHk416yZWjCqmKb6sFRuQL5Yz5VtcCDeNhWNJPxIITgNDiY7WFYQROJwqZJSsNQqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCt74FxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A04606A31A;
	Sat, 26 Dec 2026 14:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCt74FxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB7B1F000D9;
	Sat, 26 Dec 2026 14:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293643;
	bh=MIbcPj40h+80yaqdyiUOrd/vR0EkbMRJ5Yb3+92UrKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RCt74FxP0h66AMGFv2zdOoM9Z3FkrXzgs6Ul4njw2JrjPGQ664wm5lH7WIuuU5O9S
	 J5HEzxujOzoPi5z5ki2zLPZMGbfgW5XXJIGziEPnhBJEXhPzPqhermwEjHW3/jc00T
	 kQCX+jstGF2dNuWQzWXxoFplFSnqcB3c3PxLnwGcpTcRuJ39Gp78Pp5mPOAHOnrU06
	 X1y4ai3KeSoCUpBNusr3M6jg1NXW3JDMQnhCs0XJnsjUj6X9fu1gvnSnHA2frD/wxL
	 h0nKZfAul/UJAJRosF6oi/iOhl/uJZpQnZ8KqmBH4AYQ4IMIarL5QJl/MLPW83mM5c
	 H2DM69kVcCuQQ==
Message-ID: <sashiko-outbox-289006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/35] usb: typec: ucsi: displayport: follow the PPM
 entering and exiting the mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-17-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-17-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:00:43 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] usb: typec: ucsi: missing ucsi_displayport_follow_ppm() on PPM
  entry
- [High] usb: typec: ucsi: PPM DP entry/re-entry ignored when
  dp->status_valid is false
- [High] usb: typec: ucsi: async CMD_EXIT_MODE races and reverts
  alt->active on re-entry
- [High] usb: typec: ucsi: unlocked VDM fields in
  ucsi_displayport_work() race with exit
- [Medium] usb: typec: ucsi: early return in
  ucsi_displayport_ppm_update() leaks exit state
- [Medium] usb: typec: ucsi: incomplete DP state reset in
  ucsi_displayport_ppm_update()
- [Medium] usb: typec: ucsi: unconditional attention after
  enter_deferred in DP handler
- [Medium] usb: typec: ucsi: TOCTOU race on attention_pending in
  ucsi_displayport_work()
- [Medium] usb: typec: ucsi: stale dp->header survives
  ucsi_displayport_remove_partner()
- [Medium] usb: typec: ucsi: PPM exit CMD_EXIT_MODE ACK dropped on
  dp_altmode -EBUSY
- [Medium] usb: typec: ucsi: VirtualLink Attention bypasses
  ucsi_displayport_attention()
- [Medium] usb: typec: ucsi: ucsi_handle_attention() leaks status_valid
  after disconnect
- [Medium] usb: typec: ucsi: premature module_put() before async
  CMD_EXIT_MODE VDM
--

commit 34eac8edc8f05f6bbc9e27ae0bcce1e2fa720796
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: displayport: follow the PPM entering and exiting the mode

This commit notifies the DisplayPort port alternate mode driver when a
non-override PPM autonomously enters or exits DisplayPort mode.  On exit it
clears local state and schedules a synthetic CMD_EXIT_MODE acknowledgement,
and on entry it schedules delivery of any cached Attention status.

> diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucs=
i/displayport.c
> index 330373bd3cc7f..79f4408fedd19 100644
> --- a/drivers/usb/typec/ucsi/displayport.c
> +++ b/drivers/usb/typec/ucsi/displayport.c
> @@ -445,6 +445,48 @@ void ucsi_displayport_remove_partner(struct typec_al=
tmode *alt)
>  			FIELD_PREP(GENMASK(23, 16), dp->pin_assignments);
>  }
> =20
> +/* Called with the connector lock held */
> +void ucsi_displayport_ppm_update(struct typec_altmode *alt, bool active)
> +{
> +	struct ucsi_dp *dp;
> +	int svdm_version;
> +
> +	dp =3D typec_altmode_get_drvdata(alt);
> +	if (!dp || dp->override)
> +		return;
> +
> +	if (active) {
> +		if (!dp->initialized && dp->status_valid && !dp->attention_pending) {
> +			dp->attention_pending =3D true;
> +			schedule_work(&dp->work);
> +		}
> +		return;
> +	}

[Severity: High]
Should the active branch call ucsi_displayport_follow_ppm(dp) before
scheduling dp->work?

When an Attention arrives before GET_CURRENT_CAM switches to DisplayPort,
ucsi_displayport_follow_ppm() leaves dp->ppm_conf at 0 and restores
dp->alt->vdo to all pin assignments.  When ucsi_displayport_ppm_update()
later replays that Attention without refreshing dp->ppm_conf and
dp->alt->vdo, dp_altmode sends DP_CMD_CONFIGURE and ucsi_displayport_vdm()
rejects it with -EOPNOTSUPP via ucsi_displayport_conf_mismatch().

DisplayPort then stays unconfigured, dp->initialized remains false, and
DRM never receives the HPD connected notification.

[Severity: High]
What happens on PPM entry or re-entry when dp->status_valid is false?

ucsi_displayport_ppm_update() runs for all non-override PPMs, including
UCSI 1.x PPMs and UCSI 2.0+ PPMs without UCSI_CAP_GET_ATTENTION_VDO where
dp->status_valid is never set (as well as Attention-capable PPMs that
re-enter without sending a fresh Attention after exit cleared
dp->status_valid).

On exit, this function tears down dp_altmode with CMD_EXIT_MODE, and on
re-entry (or delayed initial entry after ucsi_displayport_enter() returns
-EBUSY on cur =3D=3D 0xff) the active branch does nothing.  Because dp_altm=
ode
is already bound and typec_altmode_update_active() does not notify it,
DisplayPort stays permanently unconfigured with HPD disconnected until the
device is physically replugged.

[Severity: Medium]
Can a stale dp->header survive ucsi_displayport_remove_partner() and fire
here for the next connected partner?

ucsi_displayport_remove_partner() cancels dp->work with cancel_work_sync()
without clearing dp->header, dp->vdo_data, or dp->vdo_size.  Previously
every schedule_work(&dp->work) caller overwrote dp->header, but this active
path schedules dp->work without touching dp->header, so a cancelled
CMD_EXIT_MODE ACK from a previous partner can be delivered to the new
partner as soon as it enters DisplayPort mode.

[Severity: Medium]
Can ucsi_handle_attention() latch a stale dp->status_valid after a partner
disconnects, which this branch then replays to the next partner?

In ucsi_handle_connector_change(), UCSI_CONSTAT_ATTENTION_CHANGE invokes
ucsi_handle_attention() without checking con->partner.  If disconnect and
Attention change bits arrive together (or Attention arrives while
disconnected), ucsi_displayport_attention() sets dp->status and
dp->status_valid =3D true after ucsi_displayport_remove_partner() cleared
them, and the next partner receives that stale status when the PPM enters
DisplayPort mode.

> +
> +	if (!dp->initialized)
> +		return;

[Severity: Medium]
Does returning early on !dp->initialized leak transient state if the PPM
exits DisplayPort mode mid-handshake?

dp->initialized only becomes true after DP_CMD_CONFIGURE succeeds, while
dp->enter_deferred (which can only ever be true while !dp->initialized),
dp->status_valid, dp->attention_pending, dp->attention_sent, dp->ppm_conf,
and dp->alt->vdo can already be set.  Skipping cleanup leaves queued
Attention work able to fire after exit, leaves dp->attention_sent set so
later ucsi_displayport_enter() calls fail with -EBUSY, and leaves
dp_altmode without a CMD_EXIT_MODE ACK.

[Severity: Medium]
Because this early return leaves dp->enter_deferred set, can
ucsi_displayport_attention() schedule Attention delivery on an inactive
mode?

If the PPM exits while dp->enter_deferred is true, a later
ucsi_displayport_attention() clears dp->enter_deferred, calls
ucsi_altmode_update_active() (which sets partner->active to false), and
then falls through without re-checking partner && partner->active,
scheduling dp->work to configure the mux and issue DP_CMD_CONFIGURE on an
inactive mode.

> +
> +	svdm_version =3D typec_altmode_get_svdm_version(alt);
> +	if (svdm_version < 0)
> +		return;
> +
> +	dp->data.conf =3D 0;
> +	dp->data.status =3D 0;
> +	dp->initialized =3D false;
> +	dp->status_valid =3D false;
> +	dp->enter_deferred =3D false;
> +	dp->attention_pending =3D false;
> +	dp->attention_sent =3D false;

[Severity: Medium]
Should the exit path also clear dp->status, dp->status_reported, and
dp->ppm_conf, and restore dp->alt->vdo to dp->pin_assignments as
ucsi_displayport_remove_partner() does?

Leaving dp->alt->vdo narrowed exposes stale pin-assignment capabilities in
sysfs after exit, and leaving dp->ppm_conf set allows an in-flight
DP_CMD_CONFIGURE to pass ucsi_displayport_conf_mismatch() against the
exited session's configuration.

[Severity: Medium]
Is there a TOCTOU race between clearing dp->attention_pending here and the
unlocked check in ucsi_displayport_work()?

CPU0 (kworker)                    CPU1
ucsi_displayport_work()
  if (!dp->attention_pending)
    // passes unlocked
  ucsi_con_mutex_lock(dp->con)
    // waits on con->lock
                                  ucsi_displayport_ppm_update(..., false)
                                    // holds con->lock
                                    dp->initialized =3D false
                                    dp->attention_pending =3D false
                                    dp->attention_sent =3D false
                                  mutex_unlock(&con->lock)
  // acquires con->lock
  // does not re-check attention_pending
  dp->attention_sent =3D true       <-- stuck true on exited mode
  typec_altmode_attention(..., dp->status)

Because ucsi_displayport_work() does not re-check dp->attention_pending
after acquiring con->lock, it delivers the stale pre-exit dp->status and
leaves dp->attention_sent set while dp->initialized is false, causing
subsequent ucsi_displayport_enter() calls to return -EBUSY.

> +
> +	dp->header =3D VDO(USB_TYPEC_DP_SID, 1, svdm_version, CMD_EXIT_MODE);
> +	dp->header |=3D VDO_OPOS(USB_TYPEC_DP_MODE);
> +	dp->header |=3D VDO_CMDT(CMDT_RSP_ACK);
> +	dp->vdo_data =3D NULL;
> +	dp->vdo_size =3D 1;
> +
> +	schedule_work(&dp->work);
> +}

[Severity: High]
Can writing dp->header, dp->vdo_data, and dp->vdo_size here race with
ucsi_displayport_work() reading and clearing them without con->lock?

CPU0 (kworker)                    CPU1
ucsi_displayport_work()
  // no con->lock
  if (dp->header)                 // sees DP_CMD_STATUS_UPDATE
    // loads dp->vdo_size (2)
                                  ucsi_displayport_ppm_update(..., false)
                                    // holds con->lock
                                    dp->header =3D CMD_EXIT_MODE ...
                                    dp->vdo_data =3D NULL
                                    dp->vdo_size =3D 1
    typec_altmode_vdm(..., NULL, 2)
      dp_altmode_vdm()
        dp->data.status =3D *vdo    <-- NULL pointer dereference
    dp->header =3D 0                <-- drops CMD_EXIT_MODE ACK

On normal runtime transitions, CPU0 clearing dp->header after
typec_altmode_vdm() can silently drop the CMD_EXIT_MODE ACK and leave HPD
stuck asserted.  When racing with DP_CMD_STATUS_UPDATE (such as during a
driver rebind while dp->initialized is true), a torn read of vdo_size =3D=
=3D 2
with dp->vdo_data =3D=3D NULL dereferences NULL in dp_altmode_vdm().

[Severity: Medium]
What happens if dp_altmode_vdm() rejects this unsolicited CMD_EXIT_MODE ACK
with -EBUSY?

dp_altmode_vdm() returns -EBUSY whenever dp->state !=3D DP_STATE_IDLE (for
example, when DP_STATE_EXIT or DP_STATE_CONFIGURE is queued), and
ucsi_displayport_work() logs the error and clears dp->header without
retrying.  When a queued DP_STATE_EXIT then runs, typec_altmode_exit()
returns 0 immediately because alt->active is already false, leaving
dp->data.conf non-zero and HPD stuck asserted.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 45200f027080e..df6f6653481fb 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -352,6 +352,22 @@ static int ucsi_partner_task(struct ucsi_connector *=
con,
> =20
>  /* ---------------------------------------------------------------------=
----- */
> =20
> +static bool ucsi_altmode_is_displayport(const struct typec_altmode *alt)
> +{
> +	return alt->svid =3D=3D USB_TYPEC_DP_SID ||
> +	       (alt->svid =3D=3D USB_TYPEC_NVIDIA_VLINK_SID &&
> +		alt->vdo !=3D USB_TYPEC_NVIDIA_VLINK_DBG_VDO);
> +}

[Severity: Medium]
Should ucsi_handle_attention() use ucsi_altmode_is_displayport(alt) instead
of checking only alt->svid =3D=3D USB_TYPEC_DP_SID?

Because ucsi_handle_attention() only checks USB_TYPEC_DP_SID, Attention
VDOs for NVIDIA VirtualLink DisplayPort altmodes bypass
ucsi_displayport_attention() and never set dp->status_valid, so PPM mode
re-entry fails to trigger DisplayPort configuration.
ucsi_unregister_altmodes() also open-codes this exact predicate and could
reuse ucsi_altmode_is_displayport().

[ ... ]

> @@ -375,9 +391,14 @@ void ucsi_altmode_update_active(struct ucsi_connecto=
r *con)
>  	if (cur < UCSI_MAX_ALTMODES)
>  		altmode =3D typec_altmode_get_partner(con->port_altmode[cur]);
> =20
> -	for (i =3D 0; con->partner_altmode[i]; i++)
> -		typec_altmode_update_active(con->partner_altmode[i],
> -					    con->partner_altmode[i] =3D=3D altmode);
> +	for (i =3D 0; con->partner_altmode[i]; i++) {
> +		struct typec_altmode *alt =3D con->partner_altmode[i];
> +		bool active =3D alt->active;
> +
> +		typec_altmode_update_active(alt, alt =3D=3D altmode);
> +		if (alt->active !=3D active)
> +			ucsi_altmode_ppm_update(alt);
> +	}

[Severity: High]
Can the asynchronous CMD_EXIT_MODE ACK race with PPM re-entry and revert
alt->active, or race with typec_altmode_update_active() itself?

CPU0                              CPU1 (kworker)
ucsi_altmode_update_active()
  typec_altmode_update_active(alt, false)
  ucsi_displayport_ppm_update(..., false)
    dp->header =3D CMD_EXIT_MODE ...
    schedule_work(&dp->work)
// PPM re-enters DP mode
ucsi_altmode_update_active()
  typec_altmode_update_active(alt, true)
  ucsi_displayport_ppm_update(..., true)
    // leaves dp->header set
                                  ucsi_displayport_work()
                                    dp_altmode_vdm()
                                      typec_altmode_update_active(
                                        alt, false)  <-- reverts active

Because ucsi_displayport_ppm_update(..., true) does not clear a pending
CMD_EXIT_MODE in dp->header, the delayed worker reverts alt->active to
false and tears down DP state while the PPM is active.  In addition,
typec_altmode_update_active() has no internal locking, so concurrent calls
here under con->lock and in dp_altmode_vdm() under dp_altmode->lock race on
adev->active and altmode->active_owner, risking a double module_put() or a
leaked module reference.

[Severity: Medium]
Does calling typec_altmode_update_active(alt, false) before
ucsi_altmode_ppm_update(alt) drop the typec_displayport module reference
too early?

CPU0                         CPU1                   CPU2 (kworker)
ucsi_altmode_update_active()
  typec_altmode_update_active(
    alt, false)
    module_put(active_owner)
  ucsi_displayport_ppm_update(
    ..., false)
    schedule_work(&dp->work)
                             rmmod typec_displayport
                               typec_remove()
                                 dp_altmode_remove()
                                                    ucsi_displayport_work()
                                                      pdev->ops->vdm()
                                                        <-- use-after-free
                                 adev->ops =3D NULL

Once module_put(altmode->active_owner) drops the reference, a concurrent
rmmod or sysfs unbind can run dp_altmode_remove() (which does not drain
ucsi_dp->work and runs before adev->ops is cleared), leading to a
use-after-free on struct dp_altmode or unmapped module text when
ucsi_displayport_work() calls pdev->ops->vdm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D17
