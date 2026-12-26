Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294177;
	b=kMKpkdQQlpQ1nOTPF35QEQeKIV0Tdp0pOvIjZqxGz9Ij1WD6Q8e3SapQ6MVCQt72stA6
	 bPsgO9QjznLvYVn1KK56pXRoSWn3Ua4V3FxsUtaZFJiZOi6mJIEJ/4ilYRPXtWcygKf6z
	 mPiKoewPim0zUCemLVQ6UrOwfA10kap/dZXBUZO3GsO6/WF8Y8fAy7JIkOfOwpYbuHB8Q
	 KefGqlYrYMXfnyjISqGSx8nZf8GzH6LGzQ8Iyyxa37+VKbNBNfHe2MY1J0ZqP7ZY7KlwX
	 5LqTXKRwI5jfNUsGXWOmhw5H5IBQjjjLaIcejgSOrsNZ/3Eb81py9X0VwJsPi9MbDgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BFm+h172eY/VzvPUGRMfKuOHuJ+DtiFqFHbRFEupt+c=;
	b=BtCYAACCgrpH+3sVuOnOw3ZCBLB8HFB2mJ0aAIp7RfiztsWuD1ckVKNvFfdHYn1dVv1r
	 k4A8B93Pj1gOGXZ8xbA98zJBjZRQJmqDjcKMchO5wlBO5yVw17MLW8EPTQ823KXOgaz9x
	 OgZ497UI4I4gO/vBgpSGH3e+d3L8xDGUE0kdOWylbP5MQjpdON7bUZVHMAoDEXsm7Cbha
	 /vYKbvNqyjOCqx13q81iHlFW0HYjzeiGKdLpJwJgCkU8x6vEXdNWKj/KJItNjRerevu9M
	 F576fcCSGq+g8jN2GdXAOhgaJGDOwnx1nk7vlgRl//vhDIt8BBI8BBACSwBQT3PCwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neyrzRN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F93606A321;
	Sat, 26 Dec 2026 14:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neyrzRN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9C71F000DA;
	Sat, 26 Dec 2026 14:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294176;
	bh=BFm+h172eY/VzvPUGRMfKuOHuJ+DtiFqFHbRFEupt+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=neyrzRN0+/tAufb5n0l3todhx58LcfPRGEX4zo3U0Z77fzIAVRbmIOJ0+CJ9gHKie
	 WekOa/y64vgL1l8ptZmN8VyGsPGxgE4JTECnZD83dAqGawzYIALODJCYMAh6kyeSci
	 ECw8hA5LZ5gnKd10fAR+Tv8NdE7dlX3WyC1uCaqitD2D4xNQU8k1m0Z1lmF36E9T1n
	 dko08FZ8xi2JzB4sJrvHd6cDoxmviNxY35/+dVoEwZnMdLQuwXZxVDUqKgOXKphJo2
	 O5RTUesekGyRxmy+ynXI8v79ipDSQQb/tYhkVl5Vo5j3UGe8gccACLr9UxgvkSV/go
	 ZIEAuP7Ke2xCg==
Message-ID: <sashiko-outbox-289021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/35] usb: typec: ucsi: thunderbolt: support PPMs
 without alternate mode override
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-22-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-22-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:09:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: ucsi: thunderbolt enter/exit switches to SAFE
  before failing
- [High] usb: typec: ucsi: race on tbt->header and tbt->sop in
  ucsi_thunderbolt_work()
--

commit de2eefef6b0cdc63e5d4c505cc7cde0d024c241a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: thunderbolt: support PPMs without alternate mode override

This commit registers ucsi_thunderbolt_ops and ucsi_thunderbolt_cable_ops
even when the PPM does not support alternate mode override, while rejecting
OS-initiated enter and exit requests with -EOPNOTSUPP.

> diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucs=
i/thunderbolt.c
> index 212ed421dc133..470e210c86b21 100644
> --- a/drivers/usb/typec/ucsi/thunderbolt.c
> +++ b/drivers/usb/typec/ucsi/thunderbolt.c

[ ... ]

> @@ -30,6 +31,7 @@ struct ucsi_tbt {
>  	struct ucsi_connector *con;
>  	struct typec_altmode *alt;
>  	struct work_struct work;
> +	bool override;
>  	int cam;
>  	u32 header;
>  	int sop;

[Severity: High]
Can ucsi_thunderbolt_work() race with ucsi_thunderbolt_ack_sop() and
ucsi_thunderbolt_vdm() on tbt->header and tbt->sop?

ucsi_thunderbolt_ack_sop() and ucsi_thunderbolt_vdm() write tbt->header and
tbt->sop under con->lock and schedule tbt->work, while ucsi_thunderbolt_wor=
k()
reads both fields and clears tbt->header =3D 0 without any lock.  During no=
rmal
hotplug with an eMarked cable, the cable plug ACK and partner Enter Mode ACK
can interleave:

CPU0                              CPU1
tbt_altmode_work()
  ucsi_thunderbolt_cable_enter()
    tbt->header =3D ...; tbt->sop =3D 0
    schedule_work(&tbt->work)
                                  ucsi_thunderbolt_work()
                                    typec_cable_altmode_vdm(...)
                                      /* queues TBT_STATE_ENTER */
tbt_altmode_work()
  ucsi_thunderbolt_enter()
    tbt->header =3D ...; tbt->sop =3D -1
    schedule_work(&tbt->work)
                                    tbt->header =3D 0;  <-- clobbers ACK

The re-queued work item then sends header 0, so tbt_altmode_entered() is ne=
ver
called and the Thunderbolt mux and retimer stay unconfigured.

Also, ucsi_thunderbolt_work() checks tbt->sop >=3D 0 and reloads tbt->sop w=
hen
calling typec_cable_altmode_vdm(); if a concurrent callback sets tbt->sop =
=3D -1
in between, typec_cable_altmode_vdm() indexes altmode->plug[sop] out of
bounds.

Snapshotting tbt->header and tbt->sop under a lock before calling the VDM
helpers would avoid both races.

[ ... ]

> @@ -122,6 +124,11 @@ static int ucsi_thunderbolt_enter(struct typec_altmo=
de *alt, u32 *vdo)
>  		goto err_unlock;
>  	}
> =20
> +	if (!tbt->override) {
> +		ret =3D -EOPNOTSUPP;
> +		goto err_unlock;
> +	}
> +
>  	ret =3D ucsi_thunderbolt_set_altmode(tbt, true, *vdo);
>  	ucsi_altmode_update_active(tbt->con);
> =20
> @@ -136,6 +143,9 @@ static int ucsi_thunderbolt_exit(struct typec_altmode=
 *alt)
>  	struct ucsi_tbt *tbt =3D typec_altmode_get_drvdata(alt);
>  	int ret;
> =20
> +	if (!tbt->override)
> +		return -EOPNOTSUPP;
> +
>  	if (!ucsi_con_mutex_lock(tbt->con))
>  		return -ENOTCONN;

[Severity: High]
Does installing ucsi_thunderbolt_ops without override leave the port mux and
retimer stuck in TYPEC_STATE_SAFE when enter or exit fails?

Before this change, alt->ops was NULL when !override, so typec_altmode_ente=
r()
and typec_altmode_exit() returned -EOPNOTSUPP before touching hardware.  Wi=
th
ops installed, both helpers switch the port to TYPEC_STATE_SAFE first with =
no
rollback on error:

drivers/usb/typec/bus.c:typec_altmode_enter() {
    ...
	/* Moving to USB Safe State */
	ret =3D typec_altmode_set_state(adev, TYPEC_STATE_SAFE, NULL);
	if (ret)
		return ret;

	/* Enter Mode */
	return pdev->ops->enter(pdev, vdo);
}

On a non-override PPM, mode_selection is false, so tbt_altmode_probe()
automatically runs typec_altmode_enter() whenever a Thunderbolt-capable
partner connects.  If the PPM stays in USB mode or enters DisplayPort inste=
ad,
ucsi_thunderbolt_enter() returns -EOPNOTSUPP or -EBUSY after active USB3 or
DisplayPort lanes have already been torn down into TYPEC_STATE_SAFE.

Likewise, writing 0 to the port altmode active sysfs attribute while
Thunderbolt is active runs typec_altmode_exit(), which moves the port to
TYPEC_STATE_SAFE before ucsi_thunderbolt_exit() returns -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D22
