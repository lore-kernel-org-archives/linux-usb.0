Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293613;
	b=gNzwZyK0NyOh3LgMgHuorlqIjKnTvHgMAnEb+hLysjQkd/RW19m8NsKqkI5drKCHwcsq
	 /aOE1hfBgKaK3eQ7QvPbRIDllPvMD0MVrF6mWjJ4tvg1yevEVy+iodgTFiSPE55CyEYOx
	 Wms9dO+IqBGs+BCmqryGIXRIdapJoNqosF3fqh2gY8BGI59J4VzU8OPHc6YBQbwXdAMiT
	 M3OIREF4n2RoTF3vQZ+fAP5yQdP1V5g5vWKcnjNrEvhqgkMoYLx5MwUEOqQZaXSjVyiS7
	 ixHNYKF8wDz2h2eCkI4ONDP7Jrlp3xXXwi9nPNolxPvAqkYfMetyRecE5d4oFF55A4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5sXxlZkA6R9zOJG63Ogicoaqda5kA9LuuydUGa7h5Cw=;
	b=qv1TyLyWeXpwcc6C8ZohsvDVfa8PdL9AZw8Lym7Tn6CtD7E6oTg/203IY1ge9nvPNXXG
	 SAleJOW/Qfv4p4kPUYMKS8Pvn6BuL88zOa5lQxCGcuwzXkqafLyTrSr3VXC3ankDXnwvv
	 eCOBorCpLW8E0qa9VFjEHr7RxL1v/09KC+2cwIWXsWEHdbL9rnX11kC42hSmZRN8t00R8
	 ltsGYrzOR/VYU3XO1QgXaVf3GMaHKcFH7vsn7wRjPjic1tUnEj3C+aP/ylBv86uji/a/y
	 nkwdSMk+ZxTveojRdEJJ+GpVJkf9KCWG0WrXzVWHQwPVrSgDz+mwakOuN2421Af0UWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLi98ejP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63683606A321;
	Sat, 26 Dec 2026 14:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLi98ejP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBF31F000D9;
	Sat, 26 Dec 2026 14:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293612;
	bh=5sXxlZkA6R9zOJG63Ogicoaqda5kA9LuuydUGa7h5Cw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cLi98ejPPTqjooTrbRsyvPgukYGDtQY4iYwdnDt6mYkGjzvav0qjJmQrx3PIeL89c
	 JD6NfwRXP9CHtVmDOyGQF/EW6tTR7kFKNlBWhnytrhrgx87kPX3npRviMZedt8i+eF
	 u9Ii1C7w/F3+vk1g5ynOGkNMSmRQqZoEI/igx2Qph39BKrW2qwdmLjxTX0JYmbQfly
	 KIIa5yBfBUtm5aA+zdK/qPLiwQwOHXg5UW0IRb2LzHILh1/tGyZrzibkPyd0GwPJVQ
	 mQrBwYXbPZ/vQgxYHtYAes0hqF81TtDWRh9l6rA9tx3bnj+V2WOd60mYkt8pJnS6R/
	 +wwbhA1Jgt5SQ==
Message-ID: <sashiko-outbox-289005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/35] usb: typec: ucsi: displayport: let a rebound
 driver configure the mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-5-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-5-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:00:12 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: typec: ucsi: ucsi_displayport_enter() skips enter ACK
  when DP is active
- [Medium] usb: typec: ucsi: ucsi_displayport_enter() bypasses
  no-override check
- [Medium] usb: typec: ucsi: ucsi_displayport_enter() resets state
  before validation
- [Medium] usb: typec: ucsi: ucsi_displayport_vdm() rejects rebound
  driver if active
- [Medium] usb: typec: ucsi: TOCTOU on adev->active resets active DP
  mode state
--

commit 3a81a58864c70e45257ca65d2b4dd8cd3a2cb870
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: displayport: let a rebound driver configure the mode

This patch changes ucsi_displayport_enter() so that when alternate mode
overriding is unsupported and the port mode is already initialized, it
resets dp->initialized and dp->data.conf instead of returning -EOPNOTSUPP.

> diff --git a/drivers/usb/typec/ucsi/displayport.c b/drivers/usb/typec/ucs=
i/displayport.c
> index 2111c7f70a6f3..4f2fc9b07e6de 100644
> --- a/drivers/usb/typec/ucsi/displayport.c
> +++ b/drivers/usb/typec/ucsi/displayport.c
> @@ -57,13 +57,10 @@ static int ucsi_displayport_enter(struct typec_altmod=
e *alt, u32 *vdo)
>  	if (!ucsi_con_mutex_lock(dp->con))
>  		return -ENOTCONN;
> =20
> +	/* A newly bound alternate mode driver starts over */
>  	if (!dp->override && dp->initialized) {
> -		const struct typec_altmode *p =3D typec_altmode_get_partner(alt);
> -
> -		dev_warn(&p->dev,
> -			 "firmware doesn't support alternate mode overriding\n");
> -		ret =3D -EOPNOTSUPP;
> -		goto err_unlock;
> +		dp->initialized =3D false;
> +		dp->data.conf =3D 0;
>  	}
> =20
>  	command =3D UCSI_GET_CURRENT_CAM | UCSI_CONNECTOR_NUMBER(dp->con->num);

[Severity: Medium]
Does ucsi_displayport_enter() still leave the display off when the PPM
already has DisplayPort active?

When typec_displayport is unbound, typec_remove() moves the mux to
TYPEC_STATE_SAFE and clears adev->active without exiting the alternate
mode in the PPM.  On rebind, UCSI_GET_CURRENT_CAM still returns the
DisplayPort index, hitting the early return right below the diff:

drivers/usb/typec/ucsi/displayport.c:ucsi_displayport_enter() {
	...
	if (cur !=3D 0xff) {
		if (cur < UCSI_MAX_ALTMODES)
			ret =3D dp->con->port_altmode[cur] =3D=3D alt ? 0 : -EBUSY;
		else
			ret =3D -EINVAL;

		goto err_unlock;
	}
	...
}

Because this skips scheduling dp->work, dp_altmode_vdm() never receives
the CMD_ENTER_MODE ACK needed to mark the partner mode active and
configure the mux out of TYPEC_STATE_SAFE.  Even with the later commit
"usb: typec: ucsi: handle the Attention VDO", this remains broken on
UCSI < 2.0 or PPMs without GET_ATTENTION_VDO.

[Severity: Medium]
Can this regression bypass the -EOPNOTSUPP guard on PPMs without
alternate mode override?

An inactive partner mode with dp->initialized set does not only happen
on driver rebind: ucsi_altmode_update_active() clears
partner_altmode->active when firmware exits DisplayPort (cur =3D=3D 0xff)
while the driver remains bound.  Because typec_register_altmode()
exposes partner modeN/active as writable without a port->mode_control
check, writing 1 to modeN/active reaches ucsi_displayport_enter() via
active_store() -> dp_altmode_activate().

Instead of returning -EOPNOTSUPP, ucsi_displayport_enter() now clears
dp->initialized and fakes Enter, Status Update, and Configure ACKs,
switching the OS mux into DisplayPort mode while firmware is not in it.
The later commits "usb: typec: ucsi: displayport: follow the
configuration chosen by the PPM" and "usb: typec: ucsi: displayport:
follow the PPM entering and exiting the mode" only close this for
UCSI >=3D 2.0.

[Severity: Medium]
Should dp->initialized and dp->data.conf be cleared only after the
validation checks in ucsi_displayport_enter() succeed?

If UCSI_GET_CURRENT_CAM fails, cur !=3D 0xff returns early, or
typec_altmode_get_svdm_version() fails, the function jumps to err_unlock
with dp->initialized left false.  That disables the !dp->override &&
dp->initialized check in ucsi_displayport_vdm(), allowing a later
DP_CMD_CONFIGURE VDM to reconfigure the mux out of sync with firmware.

Moving the reset to just before scheduling dp->work would avoid
clobbering state on failed or early-returned enter attempts.

[Severity: Medium]
Will a rebound driver still fail with -EOPNOTSUPP if a UCSI event marks
the partner altmode active while unbound?

If a PARTNER_CHANGE or CAM_CHANGE event triggers
ucsi_altmode_update_active() before typec_displayport is rebound,
partner_altmode->active is set back to true while the mux stays in
TYPEC_STATE_SAFE.  On rebind, dp_altmode_probe() sees alt->active and
schedules DP_STATE_UPDATE directly, skipping ucsi_displayport_enter().

When dp_altmode_work() then sends DP_CMD_STATUS_UPDATE,
ucsi_displayport_vdm() still sees !dp->override && dp->initialized and
returns -EOPNOTSUPP, keeping the mux in TYPEC_STATE_SAFE.  Commit
"usb: typec: ucsi: displayport: follow the configuration chosen by the
PPM" only relaxes that check when GET_CAM_CS is supported, so UCSI < 2.0
remains affected.

[Severity: Medium]
Can a TOCTOU race on adev->active reset dp->initialized and dp->data.conf
on an already active DisplayPort mode?

active_store() and typec_altmode_enter() check adev->active without
synchronization, and ucsi_displayport_enter() does not re-check partner
active state after acquiring dp->con->lock.  If a write to partner
modeN/active races with initial DisplayPort bring-up:

CPU0                                CPU1
dp_altmode_work()
  typec_altmode_enter()
    ucsi_displayport_enter()
      schedule_work(&dp->work)
                                    active_store() /* modeN/active */
                                      /* adev->active is false */
                                      dp_altmode_activate()
                                        typec_altmode_enter()
                                          /* adev->active is false */
dp_altmode_vdm(CMD_ENTER_MODE)
  typec_altmode_update_active(true)
...
ucsi_displayport_vdm(CONFIGURE)
  dp->data.conf =3D *data
  dp->initialized =3D true
                                          ucsi_displayport_enter()
                                            ucsi_con_mutex_lock()
                                            dp->initialized =3D false
                                            dp->data.conf =3D 0
                                            <-- resets active mode

Before this patch, CPU1 returned -EOPNOTSUPP without modifying state.
Now CPU1 clears dp->initialized and dp->data.conf on the live mode,
allowing subsequent configuration writes to bypass the !dp->override
guard in ucsi_displayport_vdm() or scheduling a spurious CMD_ENTER_MODE
ACK if cur =3D=3D 0xff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D5
