Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293990;
	b=RrdXuc0rkr1T+4k2/KKW1XlewWBzwSwg7YYch413kYjuJSbZOo7RGULNSU3VgIESlMZt
	 VBPIY/93Mlexm26YM9fgX/5rWXDcphdeTzcFNtA6G878fA6u1k/5HSfVR6zxKPhAV6c4F
	 HvmI30LNNUmB7A9Rg7jZi7Uw9nPEe4qtbOqS3nimv/CD/AmWO/rV6avvJi4CB7qmzwfUC
	 cNB5qsGaKpycx5twwXsTLLXOqLDcJqW6bGzT/Im1W/PKQF6RAebKlyZAZsl3rKBTxP93O
	 JdhmRiR56LFybvgt+kjiJB8wIfyQe8LJk9lmdpv9tpPrCBFhUoQL1F8f+6ihUooPajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MXI9I+3wsP0jdxq6kERQH8R4edBi7kL7+BKAOQd2oD0=;
	b=atJvasBaAxcEw1RV2umoEmYFhlm+eS+7gE2fibDv641CHWsJpg2LmxFOn6KY/gOPJe4n
	 Q5RSOFWuqSzlBHtwNaonMFrzTs+a1c0cakLeeom1yrXMfo1LEaQlQ9n0Z6aTKmk1AUVdp
	 MSdf2c8e74OLoRdpAAA8E+V+LlIqlSWMY4Fky7vKGIlRpo6uhI0SJvub1MjcW2bze9vq2
	 FeaK4M9YCiZptUgu6m277s1dBX5AbXZ0x7XRUUDcLzvA53bW5Rgnfz/X7VfvLvzm/K1/f
	 lJSw3DbswsUSfk3o8iTQIXAlg0USiBupF2om4oJNOc4JtTQsEThXen5Fk2R2YCE3ifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N05RpySf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB99606A31A;
	Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N05RpySf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B771F000D9;
	Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293990;
	bh=MXI9I+3wsP0jdxq6kERQH8R4edBi7kL7+BKAOQd2oD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N05RpySf6ZH5QGfFsecrw7lRDs4hZgSlDEt0Jucjz0QCwFcD8JUTW5xfx29jfKocK
	 b7uqLaordUUjNJCYO9kJro6Z46nIrUQeoHjHsHoH/HMKBBrauDEm+mzs+tvDa31fwj
	 aKM+D7dkdUUi1sg0tcMCiwv5ysa6JfiEnDyobq3Izchs1XIsv14Wv1GB895jbeQ6OV
	 j0o59f3wcLyyFqHON8RI5UBob76bXXdDjb8r2jpxKU21bCQicmr8o9EtX08uSEvJNS
	 jnaUuQcdw7pM8BLg05lG7FGkQpKpMrd34PZzmx1krmXh9iJebWZ3NuLADPiCaclili
	 j0u3NNs99fKkw==
Message-ID: <sashiko-outbox-289016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/35] usb: typec: altmodes/displayport: don't enter
 a mode that is already active
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-2-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-2-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:06:29 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: typec: displayport: DP_STATE_UPDATE regresses
  cros_ec_typec and anx7411
- [Medium] usb: typec: displayport: alt->active check bypasses
  alt->mode_selection
- [Medium] usb: typec: displayport: skipping DP_STATE_ENTER_PRIME leaves
  plug_prime raw
- [Medium] usb: typec: displayport: unlocked TOCTOU race on alt->active
  in probe/work
- [Medium] usb: typec: displayport: unlocked dp->state write after
  typec_altmode_set_ops
- [Medium] usb: typec: dp_altmode_probe() disrupts active UCSI DP
  configuration
--

commit e8b79b8284f9f9b7388c69f7fcddb971ff80d8e8
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: altmodes/displayport: don't enter a mode that is already active

This commit changes dp_altmode_probe() so that when the partner DisplayPort
alternate mode is already active, it starts the state machine in
DP_STATE_UPDATE instead of entering the mode again.

> diff --git a/drivers/usb/typec/altmodes/displayport.c b/drivers/usb/typec=
/altmodes/displayport.c
> index 7708a3dddd289..0e05df9424ecc 100644
> --- a/drivers/usb/typec/altmodes/displayport.c
> +++ b/drivers/usb/typec/altmodes/displayport.c
> @@ -844,7 +844,10 @@ int dp_altmode_probe(struct typec_altmode *alt)
>  		return 0;
> =20
>  	typec_altmode_set_ops(alt, &dp_altmode_ops);
> -	if (!alt->mode_selection) {
> +	if (alt->active) {
> +		dp->state =3D DP_STATE_UPDATE;
> +		schedule_work(&dp->work);
> +	} else if (!alt->mode_selection) {
>  		dp->state =3D plug ? DP_STATE_ENTER_PRIME : DP_STATE_ENTER;
>  		schedule_work(&dp->work);
>  	}

[Severity: Medium]
Can scheduling DP_STATE_UPDATE unconditionally for active modes regress
cros_ec_typec and anx7411?

On cros_ec_typec when the EC manages alternate modes autonomously,
cros_typec_configure_mux() marks the partner mode active while
adata->ap_mode_entry is false.  cros_typec_altmode_vdm() then rejects
DP_CMD_STATUS_UPDATE with -EOPNOTSUPP, causing dp_altmode_work() to log a
spurious "unable to send Status Update command (-95)" error instead of
returning silently as typec_altmode_enter() did before.

Even when ap_driven_altmode is enabled on cros_ec_typec,
cros_typec_displayport_vdm() only sets pending_status_update and waits for a
later EC mux event that has already occurred before probe.  anx7411 also
marks the partner mode active on port altmodes with NULL ops, hitting the
same -EOPNOTSUPP error log in typec_altmode_vdm().

[Severity: Medium]
Does checking alt->active outside !alt->mode_selection break the
mode_selection contract from commit be727d400066 ("usb: typec: Introduce
mode_selection bit")?

On cros_ec_ucsi, ucsi_register_altmodes() sets mode_selection while
ucsi_check_altmodes() still marks a firmware-entered mode active.

When a partner also supports a higher-priority mode such as Thunderbolt,
mode_selection_work_fn() tries to exit DisplayPort while dp_altmode_probe()
concurrently drives DP_STATE_UPDATE and DP_STATE_CONFIGURE, racing mux and
HPD updates against mode exit.

[Severity: Medium]
What happens to dp->plug_prime when DP_STATE_ENTER_PRIME is skipped for an
already-active mode?

On UCSI with an active cable, ucsi_check_cable() registers the SOP' plug
altmode before ucsi_check_altmodes() marks the partner mode active, leaving
dp->plug_prime non-NULL without cable_ops.  Normally DP_STATE_ENTER_PRIME
fails with -EOPNOTSUPP and clears dp->plug_prime via disable_prime.

With that step skipped, dp_altmode_configure() masks pin assignments against
dp->plug_prime->vdo (and can fail with -EINVAL), and
dp_altmode_status_update() transitions to DP_STATE_CONFIGURE_PRIME, logging
"unable to send Configure command (-95)".

On cable_ops-capable drivers such as tcpm, this also sends DP_CMD_CONFIGURE
over SOP' without first entering SOP' altmode.

[Severity: Medium]
Can an unlocked read of alt->active race with typec_altmode_update_active()
between dp_altmode_probe() and dp_altmode_work()?

CPU0                              CPU1
dp_altmode_probe()
  if (alt->active) // true
  dp->state =3D DP_STATE_UPDATE
  schedule_work(&dp->work)
                                  typec_altmode_update_active(alt, false)
                                    adev->active =3D false
dp_altmode_work()
  case DP_STATE_UPDATE:
    typec_altmode_vdm(...)  <-- sent on inactive mode

Because DP_STATE_UPDATE does not re-check dp->alt->active, a concurrent mode
exit leaves dp_altmode_work() sending DP_CMD_STATUS_UPDATE on an inactive
mode.  On UCSI, ucsi_displayport_vdm() still synthesizes an ACK and drives
DP_STATE_CONFIGURE, setting up the mux and HPD for an exited mode.

Conversely, if alt->active flips from false to true between probe and work,
DP_STATE_ENTER hits the early return in typec_altmode_enter() and drops the
Status Update and mux configuration.

[Severity: Medium]
Is writing dp->state without dp->lock after typec_altmode_set_ops() a data
race on an already-active mode?

CPU0                              CPU1
dp_altmode_probe()
  typec_altmode_set_ops(...)
    alt->ops =3D &dp_altmode_ops
    sysfs_update_group(...)
                                  dp_altmode_attention()
                                    mutex_lock(&dp->lock)
                                    dp->state =3D DP_STATE_CONFIGURE
                                    schedule_work(&dp->work)
                                    mutex_unlock(&dp->lock)
  dp->state =3D DP_STATE_UPDATE  <-- clobbers state without dp->lock

Once alt->ops is published on an active mode, concurrent Attention or VDM
callbacks can mutate dp->state under dp->lock while sysfs_update_group() is
running.  The unlocked write in probe can clobber DP_STATE_CONFIGURE or
DP_STATE_EXIT, or be overwritten with DP_STATE_IDLE by dp_altmode_work().

Initializing dp->state under dp->lock (or before typec_altmode_set_ops())
would avoid the race.

[Severity: Medium]
Can sending DP_STATE_UPDATE on an already-active UCSI mode disrupt a live
DisplayPort link when UCSI_CAP_ALT_MODE_OVERRIDE is set?

When dp->override is true, ucsi_displayport_status_update() synthesizes
DP_STATUS_PREFER_MULTI_FUNC because ucsi_register_displayport() always
advertises Pin D.  dp_altmode_configure() then picks 2-lane Pin D even if
firmware negotiated 4-lane Pin C.

dp_altmode_configure_vdm() then transitions any OS-managed mux and retimer
to TYPEC_STATE_SAFE, and ucsi_displayport_configure() issues
UCSI_CMD_SET_NEW_CAM with enter=3D1 on the active CAM.

If the PPM accepts, the live link is reconfigured to the guessed pin
assignment.  If the PPM rejects it with NAK, dp_altmode_vdm() zeroes
dp->data.conf and switches the mux to TYPEC_STATE_USB while hardware remains
in DisplayPort mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D2
