Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294176;
	b=KJRD4oLfqxZmaO4lNgV9H1HPddJJu1fEegZC9FVEA9cmGmgkT20Lm0IHveD1/NwlvWoL
	 HMFzTb9IlojJ7TEVhm8JhMpaiGQNPUZc49Wst8gk9gtrr0kOZKp2UEnCuGlBp6JZsicxa
	 xAfRGKCM4gKxrqoFuZdmqs9GrUdD8byjFNuaLr7d1mb4VuMvo9XwOmcCcB3FMVnNdKXNs
	 +24vPmrOBjx7R+WOjzB7gY8bq8vkrm7emF2eLI8rl2x3tGPj1y3cDLGcSMrcMH4H0fJMd
	 zSwV1O0lguy9J8OfcmPYmgySLZmZqsnTZA9RCV8nvM8lv2xZC8yLP3z9ElR2VoDCQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xujqYPnr4Qba1QuuPwWBUklEE4yxqkVnn08Ywn3VOGI=;
	b=B57Rui6C1FP4A6sj+AEVcct/vmlyO1QmHFqjceAAyEO/LNb/IwiwxDHooIE9eGjBMAVG
	 hIbv2T61fgWbya1cn2skRTaoqIfEVeypsupZh6zGlaq3RuveDNnrEGIzi0bWg4Fm/BKsT
	 wXaAxz4abhAFowXFTv64hq3U7qLHiQ1zN87dzZF2c6jhZRcTxJVBU5EFODRzYxq05Tl+o
	 SDJ1CyOgP7/XIIj63xih9fVf/S+9jNCA2+XXe66+smYImXxoFFeQd6XuwH9qLxv6rmg2w
	 C7blXARG38JW4gy30jmYjwI2HcerEXFhu+lDQfMMgdp834cqqEOdgVysRo6X6sjS0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDWgROJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD179606A31A;
	Sat, 26 Dec 2026 14:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDWgROJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D981F000D9;
	Sat, 26 Dec 2026 14:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294176;
	bh=xujqYPnr4Qba1QuuPwWBUklEE4yxqkVnn08Ywn3VOGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDWgROJ5kXMRQogOQA1HOwvbP0LShchJiCxWhyqtyFpZtofC5MG2PtgPTe7N7H5KE
	 I5ohZjhQHbnoaRWyqGvLThvml4gPYaH5HgWWl43x4E+568FTuDQtKNOwxyjpbogFVI
	 I1XRhG588nV/r6ltNzXFSgntP6rDrIz0YoqGx97wsbimUW2bmCUopVswcI91zBDv42
	 Wqy76igJgOefWzO/YCjJQyouIAcLPfW8o6su8yL0BbCNxaOcSMe9ohUOXaQVunSjKY
	 uAIKDDaPU2PlQbcnGWErtTw9Q21TRl81MMNc+te+H8PrYdo5cjq2R3JvrLMbHWbUo3
	 YsbURB8G3/HaA==
Message-ID: <sashiko-outbox-289020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 32/35] usb: typec: ucsi: add a quirk for the
 alternate mode status below UCSI 2.0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-32-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-32-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:09:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: typec: ucsi: wrong SVID check causes deadlock in
  ucsi_handle_attention()
- [Medium] usb: typec: ucsi: non-atomic alt->vdo update in
  ucsi_displayport_follow_ppm()
--

commit abf0fd076fa4d3229ba52a5b46f426b9fa4c83a6
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

usb: typec: ucsi: add a quirk for the alternate mode status below UCSI 2.0

This commit adds the UCSI_ALTMODE_STATUS quirk so ucsi_cam_cs_supported()
and ucsi_attention_supported() can enable GET_CAM_CS and GET_ATTENTION_VDO
on PPMs reporting a version below UCSI 2.0.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 73c36766114f8..2b92258756691 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -1632,7 +1632,7 @@ bool ucsi_cam_cs_supported(struct ucsi *ucsi)
>  	if (!(ucsi->cap.features & UCSI_CAP_ALT_MODE_DETAILS))
>  		return false;
> =20
> -	return ucsi->version >=3D UCSI_VERSION_2_0;
> +	return ucsi->version >=3D UCSI_VERSION_2_0 || (ucsi->quirks & UCSI_ALTM=
ODE_STATUS);
>  }

[Severity: Medium]
Can enabling GET_CAM_CS expose a data race on dp->alt->vdo in
ucsi_displayport_follow_ppm()?

ucsi_displayport_follow_ppm() runs under con->lock only (and
ucsi_displayport_remove_partner() does the same), updating dp->alt->vdo in
two separate non-atomic read-modify-write statements that first clear bits
23:8 and then OR in the pin assignments.  Concurrent readers in
drivers/usb/typec/altmodes/displayport.c read port->vdo without con->lock:

CPU0                                  CPU1
ucsi_displayport_follow_ppm()
  dp->alt->vdo &=3D ~GENMASK(23, 8);
                                      dp_altmode_probe()
                                        reads port->vdo  <-- bits 23:8 are 0
                                        returns -ENODEV
  dp->alt->vdo |=3D FIELD_PREP(...);

A concurrent dp_altmode_pin_assignments() call can similarly observe zeroed
pin-assignment bits and fail configuration with -EINVAL.  Computing the new
VDO in a local variable and publishing it with WRITE_ONCE() paired with
READ_ONCE() in the readers avoids the intermediate zero-pin state and the
data race.

>  static bool ucsi_attention_supported(struct ucsi *ucsi)
> @@ -1640,7 +1640,7 @@ static bool ucsi_attention_supported(struct ucsi *u=
csi)
>  	if (!(ucsi->cap.features & UCSI_CAP_GET_ATTENTION_VDO))
>  		return false;
> =20
> -	return ucsi->version >=3D UCSI_VERSION_2_0;
> +	return ucsi->version >=3D UCSI_VERSION_2_0 || (ucsi->quirks & UCSI_ALTM=
ODE_STATUS);
>  }

[Severity: High]
Can enabling GET_ATTENTION_VDO trigger an ABBA deadlock for NVIDIA
VirtualLink altmodes in ucsi_handle_attention()?

ucsi_register_altmode() registers non-debug USB_TYPEC_NVIDIA_VLINK_SID
altmodes through ucsi_register_displayport(), and nvidia_altmode_probe()
binds the partner altmode to dp_altmode_ops.  Because
ucsi_handle_attention() checks alt->svid =3D=3D USB_TYPEC_DP_SID instead of
ucsi_altmode_is_displayport(alt), a VirtualLink Attention VDO calls
typec_altmode_attention() directly while con->lock is held:

CPU0                                  CPU1
----                                  ----
lock(&con->lock)
                                      lock(&dp->lock)
lock(&dp->lock)
                                      lock(&con->lock)

 *** DEADLOCK ***

CPU0: ucsi_handle_connector_change() -> ucsi_handle_attention()
      -> typec_altmode_attention() -> dp_altmode_attention()
CPU1: dp_altmode_work() -> typec_altmode_enter()
      -> ucsi_displayport_enter() -> ucsi_con_mutex_lock()

Because ucsi_con_mutex_lock() spins on con->lock while UCSI_CONSTAT_CONNECT=
ED
is set, both threads wedge permanently, blocking connector event handling a=
nd
port unregistration.  Bypassing ucsi_displayport_attention() also skips
DisplayPort status and deferred-enter tracking for those altmodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D32
