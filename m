Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293970;
	b=5AsEBggmmZw/1anUD2nGIDwPPDPcWCKK92O9m+7bFFDF4sD46HKgNCPUyd+41zddjcOx
	 tVJZfTHumcf3GkVqhsVRqDOjxRXZKqnBbqQsHNS+ikb5V/KF5KVURQuAOToQDpmHQRFw1
	 zEhOS2JUiFG1loIFbaojDVU6ZUlSoDk8gckjco3OyPX8KqaZxD5KCedhgL3yDlYe5YHBJ
	 XhW2wJQ4aky77Rb4WlBHRBK/Is9z1yiaIzNAQYNAPegm02FUTkm97CBee1FpiIpQQH6eQ
	 KLgh3kUfaKR6MeNsft6FqlToqvBNQIBSletOa7+hNPB//hxLxyiqJcbeY/NR8wbI+Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J+2S4SYqy+JOGwkJ0DrMPOTxn3D85UaPTD++Tr1YZL8=;
	b=ZXO1DziEYxmG0JHhNnQ0xFd/RrhOgJlLOkenJjod2lTwTwy/jhvoFneaPxN50HirfvkU
	 OKB1Onh0hLyVW3hb3O4T4cLcjQaNXWHqre3zTVaqR8Y20ijvkqQqwT73bkOwg9WGiv8y0
	 VagnVofaijP1DIiqWMSeybze1xyn9zXVyPNxdfOWZItUDNKpu6TNWAEfsePEMO9nZd23d
	 M16kdsd+hUt97WRO9BDGtnNCmrtM22NftzUAIy93CvKfpQt2kTW+KVbWwEZlmBT+XAzx0
	 WD1CHcgIFAPiIb3i8WuCNvgkgX4B1ocMdd0sx1jlSu9ZuiCP31rjuQ8lkqI7WS95ccQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1bRpAU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E2A606A31A;
	Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1bRpAU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A933C1F000D9;
	Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293969;
	bh=J+2S4SYqy+JOGwkJ0DrMPOTxn3D85UaPTD++Tr1YZL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M1bRpAU0UwNeQhrZhuTnM0DMBZQipPyGq/lPs8IKX/2k4kXUQ/19jhwSrUhQwhMVB
	 /DCDDb58Xt3Wgu6lIdEZNIkeRHDd/ScM7Wo9pcEjfGNYT/FSMqEp862o1Ac3LkRr6o
	 JAKqGTePblF4VhCMX7ag2mJr7hwTp/aJF8p1MEWYrETBxghyDgg3FCoDJ7JIQNQalM
	 kCOw/EeebPJDSOqYOSz9OOH1Ltqs9V/xcnElanAHaKu1S5QjBCcetDoj08U0sr4/AT
	 C0epoh+vdzB2QUraXeYsTVEQFZfH8/Mr9MYPqbSrKpKlwAwCGJOPKb1kDrcLhyxIzh
	 SDMpFXMkkCBcQ==
Message-ID: <sashiko-outbox-289015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/35] usb: typec: altmodes/thunderbolt: set the mux
 for a mode that is already active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-4-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-4-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:06:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: typec: thunderbolt: ignored tbt_ready() failure sends
  zeroed VDOs
- [Medium] usb: typec: thunderbolt: ops published before unlocked init
  in probe
- [Medium] usb: typec: thunderbolt: exit in tbt_altmode_activate() races
  TBT_STATE_ENTERED
- [Medium] usb: typec: thunderbolt: TOCTOU race on alt->active in
  tbt_altmode_work()
--

commit ca372ac7dedf2961b05603e95de107f2cb89b93e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: altmodes/thunderbolt: set the mux for a mode that is already ac=
tive

This commit adds a TBT_STATE_ENTERED state so that tbt_altmode_probe()
configures the mux and retimer when a Thunderbolt alternate mode is
already active at probe time.

> diff --git a/drivers/usb/typec/altmodes/thunderbolt.c b/drivers/usb/typec=
/altmodes/thunderbolt.c
> index 0fb21c6fac589..2926024a31f17 100644
> --- a/drivers/usb/typec/altmodes/thunderbolt.c
> +++ b/drivers/usb/typec/altmodes/thunderbolt.c

[ ... ]

> @@ -72,6 +86,10 @@ static void tbt_altmode_work(struct work_struct *work)
>  			dev_dbg(&tbt->alt->dev, "failed to enter mode (%d)\n",
>  				ret);
>  		break;
> +	case TBT_STATE_ENTERED:
> +		if (tbt->alt->active)
> +			tbt_altmode_entered(tbt);
> +		break;
>  	case TBT_STATE_EXIT:
>  		typec_altmode_exit(tbt->alt);
>  		break;

[Severity: Medium]
Can tbt_altmode_activate() starting a mode exit race with
TBT_STATE_ENTERED and have the mux reprogrammed back to Thunderbolt?

When tbt_altmode_activate(alt, 0) runs before tbt_altmode_work(), it
calls typec_altmode_exit() without clearing tbt->state.  Port drivers
such as ucsi_thunderbolt_exit() perform the exit asynchronously, so
alt->active stays true after typec_altmode_exit() switches the port to
TYPEC_STATE_SAFE:

CPU0                              CPU1
tbt_altmode_probe()
  tbt->state =3D TBT_STATE_ENTERED
  schedule_work(&tbt->work)
tbt_altmode_activate(alt, 0)
  mutex_lock(&tbt->lock)
  typec_altmode_exit(alt)
    set state TYPEC_STATE_SAFE
    ucsi_thunderbolt_exit()
  mutex_unlock(&tbt->lock)
                                  tbt_altmode_work()
                                    mutex_lock(&tbt->lock)
                                    if (tbt->alt->active)
                                      tbt_altmode_entered()
                                        <-- sets TYPEC_STATE_MODAL

In addition, if the asynchronous CMD_EXIT_MODE ACK reaches
tbt_altmode_vdm() before tbt_altmode_work() resets tbt->state to
TBT_STATE_IDLE, tbt_altmode_vdm() returns -EBUSY and drops the ACK,
skipping cable plug exit.

[Severity: Medium]
Is checking tbt->alt->active here sufficient to prevent clobbering the
mux after a concurrent mode exit by the port driver?

typec_altmode_update_active() and port drivers do not hold tbt->lock.
For example, cros_typec_configure_mux() switches the retimer and mux to
USB, DisplayPort, or SAFE mode before clearing active:

CPU0                              CPU1
tbt_altmode_work()                cros_typec_configure_mux()
  mutex_lock(&tbt->lock)
  if (tbt->alt->active)             cros_typec_retimer_set(USB)
                                    typec_mux_set(USB)
                                    typec_altmode_update_active(false)
    tbt_altmode_entered()
      typec_altmode_notify()  <-- overwrites mux back to Thunderbolt

This can leave the retimer and mux stuck in Thunderbolt mode after the
port has already switched away.

[ ... ]

> @@ -290,7 +300,11 @@ static int tbt_altmode_probe(struct typec_altmode *a=
lt)
> =20
>  	typec_altmode_set_ops(alt, &tbt_altmode_ops);
> =20
> -	if (!alt->mode_selection && tbt_ready(alt)) {
> +	if (alt->active) {
> +		tbt_ready(alt);
> +		tbt->state =3D TBT_STATE_ENTERED;
> +		schedule_work(&tbt->work);
> +	} else if (!alt->mode_selection && tbt_ready(alt)) {
>  		if (tbt->plug[TYPEC_PLUG_SOP_P])
>  			tbt->state =3D TBT_STATE_SOP_P_ENTER;
>  		else if (tbt->plug[TYPEC_PLUG_SOP_PP])

[Severity: Medium]
Does publishing ops with typec_altmode_set_ops() before calling
tbt_ready() and setting tbt->state race with concurrent altmode callers?

Callers such as mode selection's activate_altmode() and
typec_altmode_vdm() do not hold device_lock(&alt->dev).  Because the new
alt->active branch runs tbt_ready() and writes tbt->state without
tbt->lock even when alt->mode_selection is set, probe can interleave
with them:

CPU0                              CPU1
tbt_altmode_probe()
  typec_altmode_set_ops()
  if (alt->active)
    tbt_ready()
      if (tbt->cable) /* NULL */
                                  activate_altmode()
                                    tbt_altmode_activate()
                                      mutex_lock(&tbt->lock)
                                      tbt_ready()
                                        tbt->cable =3D typec_cable_get()
                                        tbt->plug[...] =3D ...
      tbt->cable =3D typec_cable_get()  <-- leaks previous cable/plug refs

A concurrent tbt_altmode_activate() can also observe tbt->cable set
before tbt->plug[] and tbt->enter_vdo are populated, or a CMD_EXIT_MODE
ACK in tbt_altmode_vdm() can have its plug-exit state overwritten with
TBT_STATE_ENTERED.  Running tbt_ready() and setting the initial state
under tbt->lock (or before typec_altmode_set_ops()) avoids this.

[Severity: Medium]
Should this check the return value of tbt_ready(alt) before scheduling
TBT_STATE_ENTERED?

If no typec_cable is registered for the port (for example on a UCSI PPM
without UCSI_CAP_CABLE_DETAILS), tbt_ready() returns false before
populating tbt->plug[] and tbt->enter_vdo.  tbt_altmode_entered() then
notifies mux and retimer drivers with enter_vdo and cable_mode both 0,
misconfiguring hardware such as intel_pmc_mux (which programs cable
speed 0 and clears cable capability flags).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D4
