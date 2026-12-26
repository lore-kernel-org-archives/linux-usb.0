Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293644;
	b=En0GzSH8fziod1saslMxZQd93jlSAp5KEQs8Uz/+v8Iba6tfpHNpUZaK1VYUgk4yToON
	 X+X6AD39jMy7mWf36B9/ZaKQjlYHJ9HuqwS3H9GPR/soTNk5qYLRLellx6fz2FNQjjicU
	 VZj1RkGpI7WqqL8l8+fdim9v7HMFxtJLF7//FJyiEMSEM5ibgPiXqYF7ZRkUaZlByz8mL
	 G0C3KQeCpWDJTEcj/7GRUi0tbUa6Z07d6uKZQDq0W4z1nQLUwTnKOJzCgEGK5EwRkcnV8
	 NRi4MoUnZZv3xYUGLF/zqM9CvLJ9+RcKnXq0ifrBHLwo08oaSDjkuz28Fc5MO1fOLSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vj3qrJbXjEHHVe49foVlUMeJMoHP4CQCIX5hn8QcdLE=;
	b=kGlkUShIejucFIi5ntcLGoDMToEif2zCy3WK7S+QGpfvF/733z4722ExTBuxXZb0QOjM
	 Q0eu0uVBl3ZGoC2qCZK0oby9cV0bvRa3IlIrMOSS68d3DkJyBmiJAc7Axk9fnCNhz9bHv
	 MT8rC3SaiWu7BVGOoTU8dULBDLr1V4nEcSwaqtz1Qgx66lRUdn85DxrMqRFNTdRF86aoF
	 8fS6G9OsA5DKbF/CcSRh6YwUVqy/DZRGOBtP53gyadbLqobmeoL4T+GNyuUM3dZDuQjLV
	 2frBzIHD2RcTSthfW0kMMwD/THdf3iDR6NIVxzK6JQJ/5L0SQJOULOMo4UWaaLNZiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muscIrpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9573F606A31F;
	Sat, 26 Dec 2026 14:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muscIrpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C28D1F000DA;
	Sat, 26 Dec 2026 14:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293644;
	bh=Vj3qrJbXjEHHVe49foVlUMeJMoHP4CQCIX5hn8QcdLE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=muscIrpzvf8H2aBIRjXafNJ/LL9O7Dw+jy453/edr/cscWdJZq+OLSSaNs7oYufla
	 uMdES58S5jCJ5wI+Dy4CujDyNBem5TSZrCgfOwhA8S1/j8IZlz+e4J7Wc9JdlLWZjw
	 RlKtI7wxPHN+OMI2ONuah8x+ksrVYBgidlD9CAR7LZrzQQj5JEZt/3GOYtfLYr1bcF
	 8W7fKYHBkA0fL1bl16o1lP/f9LCQQQYFmu4CYDbkZt7q66lCzx4t3CGIqJQTzZmJ2J
	 TB3kyZtkYJSEmkT1VpVUdqI4tgbiPM6db63avUptFfh8G9llNNw5ma0GBAKzuRKXvY
	 LSu1YmS+eyMGQ==
Message-ID: <sashiko-outbox-289007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/35] usb: typec: ucsi: return to USB once the PPM
 exits the alternate mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-19-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-19-1f61ceb72f8f@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: typec: ucsi: typec_set_mode() runs before async DP exit
  drops HPD
- [Medium] usb: typec: ucsi: check cur =3D=3D 0xff instead of !altmode
  before USB switch
- [Medium] usb: typec: ucsi: exited check misses USB restore if
  alt->active is false
- [Medium] usb: typec: ucsi: unlocked race on dp->header/vdo_data in
  displayport work
- [Medium] usb: typec: ucsi: skip of TYPEC_STATE_SAFE leaves mux stuck
  on altmode exit
- [Medium] usb: typec: ucsi: race between typec_set_mode() and altmode
  mux updates
--

commit 0a7f87ce2d531194cc15314beebe6ba78229dbc8
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: return to USB once the PPM exits the alternate mode

This commit switches a Type-C port back to TYPEC_STATE_USB in
ucsi_altmode_update_active() when the PPM exits the last active alternate
mode and the partner supports USB.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 2cca1eab97928..f76a2c8c2d4be 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c

[ ... ]

> @@ -396,10 +397,15 @@ void ucsi_altmode_update_active(struct ucsi_connect=
or *con)
>  		bool active =3D alt->active;
> =20
>  		typec_altmode_update_active(alt, alt =3D=3D altmode);
> -		if (alt->active !=3D active)
> +		if (alt->active !=3D active) {
>  			ucsi_altmode_ppm_update(alt);

[Severity: Medium]
Can ucsi_altmode_ppm_update() race with ucsi_displayport_work() over
dp->header, dp->vdo_data, and dp->vdo_size?

ucsi_displayport_ppm_update() overwrites those fields under con->lock and
schedules dp->work, while ucsi_displayport_work() reads and clears them
without holding con->lock:

CPU0                                CPU1
ucsi_displayport_work()
  reads dp->header (STATUS_UPDATE)
  reads dp->vdo_size (2)
                                    ucsi_altmode_update_active()
                                      ucsi_displayport_ppm_update()
                                        dp->vdo_data =3D NULL;
  reads dp->vdo_data (NULL)
  typec_altmode_vdm(..., NULL, 2)
    dp_altmode_vdm()
      dp->data.status =3D *vdo;  <-- NULL pointer dereference

A wider race also drops the exit notification: if ucsi_displayport_work()
is inside typec_altmode_vdm() for an earlier VDM when
ucsi_displayport_ppm_update() writes CMD_EXIT_MODE, ucsi_displayport_work()
clears dp->header to 0 upon returning and leaves HPD asserted.

> +			exited |=3D active;
> +		}
>  	}
> =20
> +	if (exited && !altmode && UCSI_CONSTAT(con, PARTNER_FLAG_USB))
> +		typec_set_mode(con->port, TYPEC_STATE_USB);

[Severity: High]
Does typec_set_mode() here run before DisplayPort exit has dropped HPD?

ucsi_altmode_ppm_update() calls ucsi_displayport_ppm_update(), which only
schedules dp->work to deliver the synthetic CMD_EXIT_MODE ACK to
dp_altmode_vdm().  Because typec_set_mode(con->port, TYPEC_STATE_USB) runs
synchronously right after the loop, it executes before dp->work calls
drm_connector_oob_hotplug_event() and before DRM powers off the DP PHY.

On Qualcomm QMP combo PHY platforms, qmp_combo_typec_mux_set() returns 0
without reconfiguring the PHY or saving the new mode while
qmp->dp_powered_on is still true, and qmp_combo_dp_power_off() never
retries the switch.  That leaves a 4-lane DP port stuck in
QMPPHY_MODE_DP_ONLY with USB3 broken.  On discrete muxes and SBU switches,
this also tears down AUX and SuperSpeed lanes while DRM still considers
HPD asserted.

[Severity: Medium]
Should this check cur =3D=3D 0xff instead of !altmode?

altmode is NULL not only when GET_CURRENT_CAM returns 0xff, but also when
con->port_altmode[cur] has no paired partner altmode yet.

If a partner reports a new alternate mode and switches to it with both
UCSI_CONSTAT_PARTNER_CHANGE and UCSI_CONSTAT_CAM_CHANGE set,
ucsi_handle_connector_change() runs ucsi_altmode_update_active() before
the delayed ucsi_check_altmodes() registers the new partner altmode.

In that window, exited is true for the old mode and altmode is NULL, so
typec_set_mode() switches the mux to USB while the PPM is in the new
alternate mode.

[Severity: Medium]
Can gating typec_set_mode() on exited miss restoring USB when alt->active
was already cleared?

In override mode, typec_altmode_exit() moves the mux to TYPEC_STATE_SAFE
and ucsi_displayport_exit() schedules dp->work, where dp_altmode_vdm()
clears alt->active without restoring TYPEC_STATE_USB.

When the PPM's UCSI_CONSTAT_CAM_CHANGE later runs
ucsi_altmode_update_active() after the HZ delay, active is already false,
so exited stays false and the port remains stuck in TYPEC_STATE_SAFE until
reconnect.

[Severity: Medium]
Does jumping straight to TYPEC_STATE_USB without TYPEC_STATE_SAFE leave
muxes stuck in the exited alternate mode?

In drivers/usb/typec/mux/intel_pmc_mux.c, pmc_usb_mux_set() handles
TYPEC_STATE_USB via pmc_usb_connect(port, port->role), which returns 0
while IOM_PORT_STATUS_CONNECTED is set and port->role is unchanged.  Since
TYPEC_STATE_SAFE is skipped, the Intel PMC mux stays in the exited mode.

For a partner without PARTNER_FLAG_USB, such as a DisplayPort-only
monitor, typec_set_mode() is skipped altogether, leaving the port
configured in the exited mode instead of moving to TYPEC_STATE_SAFE.

[Severity: Medium]
Can an in-flight altmode work item overwrite TYPEC_STATE_USB after
typec_set_mode() returns?

typec_set_mode() and typec_altmode_notify() program the same port retimer
and mux with no shared lock, and ucsi_displayport_work() releases
con->lock before calling typec_altmode_attention():

CPU0                                CPU1
ucsi_displayport_work()
  ucsi_con_mutex_unlock(dp->con)
                                    ucsi_altmode_update_active()
                                      ucsi_displayport_ppm_update()
                                      typec_set_mode(..., TYPEC_STATE_USB)
  typec_altmode_attention()
    dp_altmode_notify()
      typec_altmode_notify()  <-- overwrites USB with stale DP config

When the queued CMD_EXIT_MODE ACK later runs in dp_altmode_vdm(), it does
not reprogram the mux or retimer, leaving USB broken until disconnect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D19
