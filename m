Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293928;
	b=yhlIzXdeNtei7Jd2NW9AGKJuVtbOjwCJlqUCNIqDNH03PGYYRkk8+BewOCPEQZbZYDph
	 ZEFyqN+FbQ5Ok7Uo9sZ1SM0QVnB2klTQ36XmpX0Ql4zyQONKtWKxrt6iBODYAmxAe+jJW
	 72vnGRRb7QpT9fhMQ66inS/KFsN4CCkDIDQq/mypjO7sHtiYkLajl/tl4WW8kslQ5jJW2
	 Jrp/Yj8pFC7NGTqihlxD1DR8KgrkMYHwYYpYCDm7tvGamXTijc0yQnhC/KYRGpybD37RC
	 kYoXd5d5lHD4z/XCRvmFpZKe8zMY9hnbxAX6O9XertPst1mDTV+t5B8Qe1Otaaisdjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kmGNHH5zu9mcY/XF1rgtcbmLGL3ixpvR2q/pIs+cGmU=;
	b=yedjeu9+UKORyfuIGiH/eeNGin1PbGu0XcBvAYxSxUmcB/RL5VKlCFyq0lDHM5bnAMMv
	 qcXmJ3CWOyEaVT8WnrTijj7aHf84EyHzhi4cdi8SSrZzy0vqCa15h1V6HomtDPKHzjs9O
	 06IE3pMJmYQ0r0Hbas9PiZOlST/u6WYLncrE7El6s072INlgjNwuXQAZfS0twwfx7s3n1
	 6rE0kmibPzp7trYGBZS9dDhTKJ1QDtPd8JIXolAEKDRgaSC8dGeCZBixr2x9CwaGB2vOw
	 fcYhrFG3CYwbsPkGrfgWD8IWiKE4VCfc4h5HtdDnL9ycLY2k258YurTAh6/xBYzYAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMc6EGJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AD0606A31F;
	Sat, 26 Dec 2026 14:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMc6EGJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90BA1F000D9;
	Sat, 26 Dec 2026 14:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293927;
	bh=kmGNHH5zu9mcY/XF1rgtcbmLGL3ixpvR2q/pIs+cGmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KMc6EGJdADNJbKbGQE/yNglvEhflxSd0kTwKVtgjf4yRJsueywrgpjfTJTfdUW/6Y
	 loPSxsligBGoa7lByl7q929fqVEC+UKUH3vaPc374DZ4TtOkdoT17r/HmXbKnCPq/z
	 aze+ZGqFT8+j8xeSgV9Lv01XBdoAvLTZGfidF6wKwyO+sdU58rGbDRH5eNH9BK4KG2
	 NCuIky+nD3vFLeauKYdnkr/QixZ9doAFs37BPRmXmlb5bFYZ168FUF/R/8oVG0oXUP
	 95jrbG0XIxelHEo07MS5xewgwRcZ0IzP0W1w3y5v9anWrGZJstFyVTQHcthpMheGeM
	 4MmWTJ3zpURJQ==
Message-ID: <sashiko-outbox-289014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/35] usb: typec: ucsi: thunderbolt: follow the PPM
 entering and exiting the mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-23-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-23-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:05:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: typec: ucsi: thunderbolt: rapid exit-reenter skips
  CMD_ENTER_MODE ACK
- [Medium] usb: typec: ucsi: thunderbolt: unsolicited enter ACK uses
  zeroed cable VDOs
- [Medium] usb: typec: ucsi: stale ppm_work and tbt->entered desync in
  thunderbolt enter
- [Medium] usb: typec: ucsi: unsynchronized tbt->ppm_cmd and
  cancel_delayed_work() race
- [Low] usb: typec: ucsi: thunderbolt: CMD_EXIT_MODE ACK from PPM update
  is a no-op
--

commit a955e1446fdbbd305ed47cc49a0cd7af2739998a
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: thunderbolt: follow the PPM entering and exiting the mode

This commit tracks whether Thunderbolt alternate mode entry has been
acknowledged to the alternate mode driver and schedules delayed work to
send Enter Mode or Exit Mode ACKs when the PPM enters or exits the mode
on its own.

> diff --git a/drivers/usb/typec/ucsi/thunderbolt.c b/drivers/usb/typec/ucs=
i/thunderbolt.c
> index 470e210c86b21..3976f651929f6 100644
> --- a/drivers/usb/typec/ucsi/thunderbolt.c
> +++ b/drivers/usb/typec/ucsi/thunderbolt.c

[ ... ]

> @@ -120,6 +126,7 @@ static int ucsi_thunderbolt_enter(struct typec_altmod=
e *alt, u32 *vdo)
>  		}
> =20
>  		ret =3D ucsi_thunderbolt_ack(tbt, CMD_ENTER_MODE);
> +		tbt->entered =3D !ret;
>  		ucsi_altmode_update_active(con);
>  		goto err_unlock;
>  	}

[Severity: Medium]
Can setting tbt->entered before ucsi_altmode_update_active() leave a stale
tbt->ppm_work pending?

Because tbt->entered is already true when ucsi_altmode_update_active() calls
ucsi_thunderbolt_ppm_update(), the early tbt->entered =3D=3D active check s=
kips
cancel_delayed_work(&tbt->ppm_work).  If a prior CMD_EXIT_MODE work item is
still queued or retrying on -EBUSY, it later runs while alt->active is true
and causes tbt_altmode_vdm() to trigger spurious cable plug exits.

Similarly, if tbt_altmode_work() races into ucsi_thunderbolt_enter() right
after ucsi_check_altmodes() queues CMD_ENTER_MODE in tbt->ppm_work, both
tbt->work and tbt->ppm_work deliver CMD_ENTER_MODE ACKs.  Also, if
ucsi_altmode_update_active() fails UCSI_GET_CURRENT_CAM or sees the mode
exited, alt->active stays false while tbt->entered stays true, permanently
suppressing future PPM entry notifications.

[ ... ]

> @@ -195,6 +202,51 @@ static int ucsi_thunderbolt_vdm(struct typec_altmode=
 *alt,
>  	return 0;
>  }
> =20
> +static void ucsi_thunderbolt_ppm_work(struct work_struct *work)
> +{
> +	struct ucsi_tbt *tbt =3D container_of(work, struct ucsi_tbt, ppm_work.w=
ork);
> +	int svdm_version;
> +	u32 header;
> +	int ret;
> +
> +	svdm_version =3D typec_altmode_get_svdm_version(tbt->alt);
> +	if (svdm_version < 0)
> +		return;
> +
> +	header =3D VDO(USB_TYPEC_TBT_SID, 1, svdm_version, tbt->ppm_cmd);
> +	header |=3D VDO_OPOS(TYPEC_TBT_MODE);
> +	header |=3D VDO_CMDT(CMDT_RSP_ACK);
> +
> +	ret =3D typec_altmode_vdm(tbt->alt, header, NULL, 0);

[Severity: Medium]
Can delivering an unsolicited CMD_ENTER_MODE ACK here leave the Thunderbolt
driver with zeroed enter_vdo and cable_mode?

In ucsi_check_altmodes(), ucsi_register_altmodes() probes tbt_altmode_probe=
()
while alt->active is still false.  If con->cable has not been registered yet
(for example, ucsi_check_cable() failed transiently or cable details are
unsupported), tbt_ready() returns false and leaves tbt->enter_vdo and
tbt->plug[] unset.

When ucsi_thunderbolt_ppm_work() later injects CMD_ENTER_MODE,
tbt_altmode_vdm() calls tbt_altmode_entered() directly without calling
tbt_ready(), so mux and retimer drivers such as ps883x_set() and
pmc_usb_mux_tbt() receive zeroed enter_vdo and cable_mode and misconfigure
active cable and link-training settings.  The later commit "usb: typec: ucs=
i:
read the cable again on a Supported CAM change" calls ucsi_check_cable()
before ucsi_register_altmodes(), but ignores its return value and does not
make tbt_altmode_vdm() call tbt_ready(), so this remains reachable.

> +	/* The driver is in the middle of its own mode transition */
> +	if (ret =3D=3D -EBUSY)
> +		schedule_delayed_work(&tbt->ppm_work, msecs_to_jiffies(10));
> +	/* Without a driver there is nobody to tell, it checks the mode once bo=
und */
> +	else if (ret && ret !=3D -EOPNOTSUPP)
> +		dev_err(&tbt->alt->dev, "VDM 0x%x failed\n", header);
> +}

[Severity: Medium]
Do tbt->ppm_cmd and this -EBUSY retry race with
ucsi_thunderbolt_ppm_update()?

ucsi_thunderbolt_ppm_update() writes tbt->ppm_cmd under con->lock, while
ucsi_thunderbolt_ppm_work() reads it without any lock.  Because
cancel_delayed_work() does not wait for a running worker, an in-flight
CMD_ENTER_MODE retry can re-arm itself after an exit and re-entry and
deliver an inverted CMD_EXIT_MODE ACK:

CPU0                                CPU1
                                    ucsi_thunderbolt_ppm_work()
                                      typec_altmode_vdm(..., ENTER) -> -EBU=
SY
ucsi_thunderbolt_ppm_update(false)
  cancel_delayed_work() -> false
  tbt->ppm_cmd =3D CMD_EXIT_MODE
  schedule_delayed_work(..., 0)
ucsi_thunderbolt_ppm_update(true)
  tbt->entered =3D true
  cancel_delayed_work() -> true
  return
                                      schedule_delayed_work(..., 10ms)
                                    ...
                                    ucsi_thunderbolt_ppm_work()
                                      reads CMD_EXIT_MODE  <-- wrong ACK

The driver then receives a CMD_EXIT_MODE ACK while tbt->entered is true and
the PPM is in Thunderbolt mode.  A concurrent write to tbt->ppm_cmd before
typec_altmode_vdm() is also a data race and can deliver duplicate exit ACKs
while dropping the enter ACK.

> +
> +/*
> + * The driver never enters a mode entered by the PPM, acknowledge the en=
try and
> + * the exit to it instead. Called with the connector lock held.
> + */
> +void ucsi_thunderbolt_ppm_update(struct typec_altmode *alt, bool active)
> +{
> +	struct ucsi_tbt *tbt =3D typec_altmode_get_drvdata(alt);
> +
> +	if (!tbt || tbt->override || tbt->entered =3D=3D active)
> +		return;
> +
> +	tbt->entered =3D active;
> +
> +	/* The driver hasn't seen the opposite transition yet */
> +	if (cancel_delayed_work(&tbt->ppm_work))
> +		return;

[Severity: Medium]
Can returning early here drop CMD_ENTER_MODE after the port mux was already
reset to USB mode?

When the PPM exits Thunderbolt mode, ucsi_altmode_update_active() calls
ucsi_thunderbolt_ppm_update(port, false) to queue CMD_EXIT_MODE and then
immediately switches the port back to TYPEC_STATE_USB via typec_set_mode().

If the PPM re-enters Thunderbolt mode before tbt->ppm_work runs,
cancel_delayed_work(&tbt->ppm_work) returns true and suppresses
CMD_ENTER_MODE.  Because tbt_altmode_vdm() only calls tbt_altmode_entered()
on a CMD_ENTER_MODE ACK, the mux and retimer stay stuck in USB mode while
the PPM is in Thunderbolt mode.

> +
> +	tbt->ppm_cmd =3D active ? CMD_ENTER_MODE : CMD_EXIT_MODE;
> +	schedule_delayed_work(&tbt->ppm_work, 0);
> +}

[Severity: Low]
Does queueing a CMD_EXIT_MODE ACK have any effect in the Thunderbolt
alternate mode driver?

ucsi_altmode_update_active() calls typec_altmode_update_active(alt, false)
before ucsi_altmode_ppm_update(), so alt->active is already false when
tbt->ppm_work runs.  In drivers/usb/typec/altmodes/thunderbolt.c,
tbt_altmode_vdm() handles CMD_EXIT_MODE only by scheduling
typec_cable_altmode_exit(), which returns early when !adev->active.

Dropping the CMD_EXIT_MODE path and simply clearing tbt->entered and
cancelling pending enter work on exit would avoid the no-op work and remove
tbt->ppm_cmd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D23
