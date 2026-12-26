Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293587;
	b=GVLWI2V56LPO7Alh+HkxhQ3DnswznXZrA9rgbCHZlx28AuFz4yK4SWyri7YgQHLyf0eF
	 si3f/r8TEkxxvC+3af6SBbmopEd7VZJPz68bZVjGlfbAYavn43ePfGtRSzmlULrVF/ft1
	 Uq3MUVsPoVq1bJjOU5mVDihzsCu2P3e5T7HddLRKoHQx49D0Tz94h1sI+iF9IiiL1l1Kc
	 2OpL0B3ejhHVOovsxtaVCElTvwwACF/pTETMcl5hRk96qGlMxh5aKCRLhavVkbzYRCbfs
	 5Z4GPQPT8oTbWdG5XILg0v00NBZdyL1UHyYE3NNSZpzNZwFbZ+zY4mvu4skM9+hHo7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S6ZuJccrYIUKUgUN7ATE/yJOKV/u2kAcWa8CbaQYeqQ=;
	b=aHqYJ67XDbY/n8SaYpweVSIb+oYr46jjwTVTrmQJXWGYkVS/AgxS7E8w2e8uecIwDStv
	 n/+wnwdFxIZQnTJkG6d9y9miOG1rnbEhpNnINyhcFtHDyiF83sh+4PSi5pDOr7+kiU0cH
	 T9ijvcs0eBfQYQRNziI0pqMUem3FHBjKMkmL8fBPSlRxY3Ml22t77XYFLMNWtyN9ElzOU
	 Ham6u/Qx7HjLS12NUPvUZDK7LEPPFT7FxzYZ6wOlSSifWkH7vvHMYSmY4fwoddoTK3+gF
	 tbPHcWU2r+1RIPcYWHzE7zupQNuG7O9HOm8AnF3Ijz/vNHx1ZOdyMaqM3RUE0VsP2mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8WUb99s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97307606A322;
	Sat, 26 Dec 2026 13:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8WUb99s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24EA91F000DA;
	Sat, 26 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798293587;
	bh=S6ZuJccrYIUKUgUN7ATE/yJOKV/u2kAcWa8CbaQYeqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8WUb99s4GUa0oBIwXwHQ3oV/kS0PiHRW06uT1YbAR62fvrbZe+5tPuHhDyRjsbwQ
	 NZ+O5ay0ahrGoIvO66FL9mzh9i5Xi/9ldhxdjqcOx/OaRNUrqZ8O+utYckQ3FXIkgh
	 msvYX9lN0PNaiRTtJXF/dwzPg9UQfW7Dy4dLeavdi1dn4YVaZgU3whdxO4nqGiQbQ/
	 JcQb3Sse2ErZC/bZWW+dwvFDoxaOYeCvn9KBVf9MqS1r9VcKukllEPrdTd13ATT92a
	 aUuECWRazwtf1GQfSfJpkgo4YxsfdXhBlFBzwaEwbALzzr23DdTojn3nE2IX62OMPb
	 85fIJ5eHFJ9gw==
Message-ID: <sashiko-outbox-289004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/35] usb: typec: ucsi: gaokun: leave the USB and
 safe states to the UCSI core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-6-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-6-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 13:59:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: typec: ucsi: gaokun_ucsi_handle_usb_mode() leaves mux
  stuck in DP mode
- [Medium] usb: typec: ucsi: gaokun_ucsi_handle_usb_mode() mux race with
  UCSI core
--

commit d834ca33a8e0c33632e818f0215aa92632d4606f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: gaokun: leave the USB and safe states to the UCSI core

This commit restricts typec_mux_set() in gaokun_ucsi_handle_usb_mode() to
DisplayPort states, leaving plain USB and safe states to the UCSI core.

> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/ty=
pec/ucsi/ucsi_huawei_gaokun.c
> index 6a9d50c1c11fb..dfa57e78266a4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -322,9 +322,11 @@ static void gaokun_ucsi_handle_usb_mode(struct gaoku=
n_ucsi_port *port)
>  		return;
>  	}
> =20
> -	ret =3D typec_mux_set(port->typec_mux, &port->state);
> -	if (ret)
> -		dev_err(uec->dev, "failed to set mux %d\n", ret);
> +	if (port->svid =3D=3D USB_TYPEC_DP_SID) {
> +		ret =3D typec_mux_set(port->typec_mux, &port->state);
> +		if (ret)
> +			dev_err(uec->dev, "failed to set mux %d\n", ret);
> +	}

[Severity: Medium]
Can skipping typec_mux_set() for non-DP states leave the QMP combo PHY
stuck in QMPPHY_MODE_DP_ONLY with USB3 powered off?

When a connected dock drops 4-lane DisplayPort to plain USB
(USBC_MUX_USB_2L), this skips typec_mux_set().  ucsi_partner_change() only
sets TYPEC_STATE_USB on CONNECT_CHANGE or PARTNER_CHANGE with
PARTNER_FLAG_ALT_MODE clear, leaving the PHY in DP mode otherwise.

On unplug or exit, qmp_combo_typec_mux_set() also drops UCSI core's switch
and returns 0 if qmp->dp_powered_on is still true during DRM teardown, and
qmp_combo_dp_power_off() does not replay it.  Skipping typec_mux_set() on
later USBC_MUX_NONE or USBC_MUX_USB_2L events removes that recovery path.

Additionally, ucsi_register_port() never calls typec_set_mode() for
partners already connected at initial UCSI registration.

[Severity: Medium]
Does programming the same mux from both gaokun_ucsi_handle_usb_mode() and
UCSI core still race on disconnect and connect?

Both paths drive the same underlying QMP combo typec_mux_dev without a
shared lock: gaokun_ucsi_handle_usb_mode() holds uec->usb_lock while
ucsi_handle_connector_change() holds con->lock.

CPU0 (EC notifier / fallback)     CPU1 (con->work)
gaokun_ucsi_usb_event()
  mutex_lock(&uec->usb_lock)
  gaokun_ucsi_refresh()
    (sees USBC_MUX_DP_4L)
                                  ucsi_handle_connector_change()
                                    mutex_lock(&con->lock)
                                    ucsi_unregister_partner()
                                      typec_set_mode(..., TYPEC_STATE_SAFE)
                                    mutex_unlock(&con->lock)
  gaokun_ucsi_handle_usb_mode()
    typec_mux_set(..., DP)  <-- overwrites TYPEC_STATE_SAFE
  mutex_unlock(&uec->usb_lock)

Previously, the following disconnect EC_EVENT_USB (USBC_MUX_NONE) called
typec_mux_set() and restored TYPEC_STATE_SAFE.  With non-DP states
skipped, neither path reprograms the mux, leaving it stuck in DisplayPort
mode after unplug.

Conversely, an in-flight ucsi_partner_change() for an earlier USB-only
snapshot can call typec_set_mode(con->port, TYPEC_STATE_USB) after
gaokun_ucsi_handle_usb_mode() programs DisplayPort, clobbering DP mode
back to USB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D6
