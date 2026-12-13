Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160166;
	b=tBKOIVH+PwJZMUdzKUMUZ0dCeZd8AfUqUr3z06t4aOljaNimvvpq9aIY1OcF9zx5xx6m
	 veEYIoFT8gl3K6cjoq2VHw61MueIBNsZjGEupmLzTAJ0VFTUIEW629d3SQebKFcY0UPXt
	 RdjQU/trpdfw2pZ8d1lPdNYFI7oZU3KFNq3d2KknT/EgQdvfax8Pov4zpqMlFjbXz3TRA
	 xQKboiqxBZe3Czt+rPb+52Kp9b0tAALNp1zt2yhDPrX3AWTb6Wb2yJ+Ny+rEn3Tz1Yg61
	 hRX6Lr2zHJwPfobkoyDo9JELd+Sg4Nz4uaFPHSvDQgXwKnyByfc8XwyDBh49bn4UU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3fqNYrvSbCWy+AYmhrBOU9+UZ7aMji8t/29JPcQ37g=;
	b=U6S55im8ewfn2V44cKIXVNJc0QTBNLAPAMKdhcsEoRor8EaL8nV79nJB/6XebatKj5M2
	 fxLVHDTp2G4r/Y2WhFfUgmOyjGuFEn0DsKny1OfrNEjMRqKFLwxCF/z6tCOkHWAWYclH8
	 b/8ynGYn0CHFbZhmu4yzNu6JoDSp/SaJcQlP8XBVCT1yvYIdlSyheKy3UFjYD+cAMo8Wx
	 mZPv4isDn9CDEGf8IGS7jJ/F+19fF1Y1v4iq6Jsg5UF3A/qjh5C0sjaQFHTq8Kgsyu6mx
	 IHKpXwKwzqsBcp8uBUkcNz1z3TGeCIFTzzsHDij+ZrPSb/zyX6tB1Amu+JsbcXNmiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9JBgjdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400D5606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9JBgjdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E761F00936;
	Sun, 13 Dec 2026 11:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160165;
	bh=F3fqNYrvSbCWy+AYmhrBOU9+UZ7aMji8t/29JPcQ37g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9JBgjdDv9/A4nNqLJ8fhyVVo863yMvbPhMGQUCZ3+3uZjh+kqIGXf1MIZpXFK8CA
	 0R/mSScGKSCYukW7/nynOnrTgEUNXU0zIu15hUygRu+Opo7vCzvNsikkJFn8wlmFxJ
	 LoiVn8J1QjClKfBOhG9ZGmwKPjpGve4fh4+hJ8A+loTeu+VUbjlNbSEm5KSdVjvW5L
	 Afy8PdN/ilgJsRLlUVmD0+lQdVUhVPbg9QF6XxTykYBx40yUXB6wMAYio+9Th11fl0
	 ip5ZNQL2WoxHVyFHsZHlMf9z9I+hcgvv8bvbuX9PqXZFFrqnTUa357bWQ/Ns20tlxU
	 bqSlPGsYc3+Hg==
Message-ID: <sashiko-outbox-266665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: ucsi: gaokun: Forward HPD low on
 physical detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Youngjoon" <getfeus@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213085321.1636-1-getfeus@gmail.com>
References: <20261213085321.1636-1-getfeus@gmail.com>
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
Date: Sun, 13 Dec 2026 11:09:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: typec: ucsi: gaokun_ucsi_handle_usb_mode() drops DP-exit
  HPD low
--

commit e86b2938cd3d194fc6ceb76adb5a82e5d3371001
Author: Lee Youngjoon <getfeus@gmail.com>

usb: typec: ucsi: gaokun: Forward HPD low on physical detach

This commit tracks the last HPD state reported to each bridge in
port->hpd_connected and forwards a disconnect notification in
gaokun_ucsi_handle_usb_mode() when a physical detach clears both CC
orientation and mux alongside HPD.

> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/ty=
pec/ucsi/ucsi_huawei_gaokun.c
> index 6a9d50c1c11fb..1fe3a18a5311e 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c

[ ... ]

> @@ -326,12 +327,17 @@ static void gaokun_ucsi_handle_usb_mode(struct gaok=
un_ucsi_port *port)
>  	if (ret)
>  		dev_err(uec->dev, "failed to set mux %d\n", ret);
> =20
> -	/* UCSI callback .connector_status() have set orientation */
> -	if (port->bridge && port->svid =3D=3D USB_TYPEC_DP_SID)
> +	/* A physical detach can clear the DP SVID together with HPD. */
> +	if (port->bridge &&
> +	    (port->svid =3D=3D USB_TYPEC_DP_SID ||
> +	     (port->hpd_connected && port->ccx =3D=3D USBC_CCX_NONE &&
> +	      port->mux =3D=3D USBC_MUX_NONE && !port->hpd_state))) {
> +		port->hpd_connected =3D port->hpd_state;
>  		drm_aux_hpd_bridge_notify(&port->bridge->dev,
>  					  port->hpd_state ?
>  					  connector_status_connected :
>  					  connector_status_disconnected);
> +	}

[Severity: Medium]
Can this condition still drop the HPD disconnect notification when a port
exits DisplayPort Alt Mode without a clean physical detach?

When a USB-C dock or monitor switches from DP Alt Mode back to USB-only
mode (USBC_MUX_USB_2L), gaokun_ucsi_port_update() sets port->svid to
USB_SID_PD while port->ccx stays attached.  The fallback check then fails,
leaving port->hpd_connected true and skipping drm_aux_hpd_bridge_notify().

Without that notification, msm_dp_bridge_hpd_notify() never tears down
the DP link or powers off the DP PHY.  DRM keeps a stale display, and
qmp_combo_typec_mux_set() delays switching to QMPPHY_MODE_USB3_ONLY while
qmp->dp_powered_on stays true, blocking USB3 SuperSpeed on that port.

Whenever port->svid !=3D USB_TYPEC_DP_SID and port->hpd_connected is true,
clearing port->hpd_connected and notifying connector_status_disconnected
unconditionally would cover all DP Alt Mode exits (including cases where
port->hpd_state is stale) while still avoiding duplicate disconnects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213085321.1636=
-1-getfeus@gmail.com?part=3D1
