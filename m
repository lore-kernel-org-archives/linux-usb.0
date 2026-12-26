Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294305;
	b=PF//PB3OHSD28LSBp5q3HDQWZL4x02ajlNYZqUHq2v315NVyv5E56S71R7vAcmkmI6rJ
	 IF5zvysG/1KUS5moPjZjVLhnqxZEz38bn+sp5RtH8lZuCAyft6g4dFnPQ2UFOqISKy+iH
	 Z6pc4sNMedj325J83NklHeyJ2FMvAtrH6pvywqRP5KWdajfnRAHDIJ3N+SOF/H/aqipiZ
	 AxM9FRe73BFYXX8zr2uV9gyCq4gMUt5v2Q+/ShV4/hIBhVxmcmzvwIw3wVMSshZFzfAYJ
	 akRxWxG2QctSq3FqEnNoDLnatbqzAODcfpqvpAccpJ1kVHdDFKNk8TFdM+N7XForfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aq+2MPnegSY02AZ5ogk0sfUQORi5oeqyY8Twsx5Iy4M=;
	b=ss2gXLohsNh7EM4b2FPAzHEp4S3m/qo8pI71Uob2XYcGfF48I0eFRgJM6iVeWAXV93j1
	 REh66IzRtwN6NeOj8QRoWy45uXnpclucr/VOtJIpm0uFLFQUmOEhjuUcwMknBQ82XKcfH
	 WvOcUQ5Df7JRYIemlLASWZYvOwfdwo8wn+LbEwD9ii3Ze5sLy5o6IobxsWmYYIviJwd7p
	 yWAotYgiDX/HmxZrZDg9crz61zRF1y8Q055JWqu32Vs0NpRRKFxaO0IkzIbuGFlxP1zi+
	 +wh3UY/Fk5d4BrwZc9/mKCzX1i0xsKRZwa5o/RTpSpiclmoUr68oseTKX0oHunuSsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iv8sVeOT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4987F606A31A;
	Sat, 26 Dec 2026 14:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iv8sVeOT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0750C1F000D9;
	Sat, 26 Dec 2026 14:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798294305;
	bh=aq+2MPnegSY02AZ5ogk0sfUQORi5oeqyY8Twsx5Iy4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iv8sVeOTLUUk7pPA7qkwAXFjZ9H4jfm6BM63+BdsIVNXleiX3d+UTdLNseQDYLZqN
	 H3VrUcSHb86GfBptrbuYMqtmI9GvEWMtc2odgoWj55TngCz3XfNo0Piaq50D88rD3U
	 N3S0JIQPtJ2+MEtaR3ja7Ji87aicQ6dC9STAxtlunPmeMofmJTvP3FvnkSDbU9UECs
	 KuwRz45FLczbsXt1K2WWTbqMb+TeeTt0wK0nL0qClH9Vycf+HsILRAAA9ifbKnZ+ON
	 hj0mKk09lRttz/VH29FxghhVj3nbr4subwNlLI9dTISRfLHlx0EveuGfwkuwmOgD4b
	 MT9c5MmsjuW2w==
Message-ID: <sashiko-outbox-289025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/35] platform/chrome: cros_ec_typec: use
 typec_enter_usb() for USB4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226-ucsi-glink-altmode-v2-26-1f61ceb72f8f@oss.qualcomm.com>
References: <20261226-ucsi-glink-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com>
 <20261226-ucsi-glink-altmode-v2-26-1f61ceb72f8f@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 14:11:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/chrome: cros_ec_typec: port vs local mux handle
  mismatch for USB4
--

commit 379d891169df882387fa57589707f3dd7ed2f226
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

platform/chrome: cros_ec_typec: use typec_enter_usb() for USB4

This commit switches cros_typec_enable_usb4() from calling
typec_mux_set() directly to calling typec_enter_usb(), so both the mux
and retimer are configured with the Enter_USB data.

> diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/c=
hrome/cros_ec_typec.c
> index 4e2c6a1fdf714..b97c18a14e5db 100644
> --- a/drivers/platform/chrome/cros_ec_typec.c
> +++ b/drivers/platform/chrome/cros_ec_typec.c
> @@ -772,10 +772,10 @@ static int cros_typec_enable_usb4(struct cros_typec=
_data *typec,
>  				       USB_PD_CTRL_ACTIVE_LINK_UNIDIR);
> =20
>  	port->state.alt =3D NULL;
> -	port->state.data =3D &data;
> +	port->state.data =3D NULL;
>  	port->state.mode =3D TYPEC_MODE_USB4;
> =20
> -	return typec_mux_set(port->mux, &port->state);
> +	return typec_enter_usb(port->port, &data);
>  }

[Severity: Low]
Can mixing port->port handles here with the driver-local port->mux and
port->retimer handles elsewhere leave the hardware stuck in USB4 mode?

In cros_typec_init_ports(), typec_register_port() populates
port->port->mux and port->port->retimer, then
cros_typec_get_switch_handles() separately acquires the driver-local
handles and ignores errors other than -EPROBE_DEFER.

If fwnode_typec_mux_get() fails with -ENOMEM, port->mux and port->retimer
stay NULL or ERR_PTR(-ENOMEM) while port->port keeps live handles.
typec_enter_usb() then programs the hardware into USB4 mode, while
cros_typec_usb_disconnect_state() silently no-ops and never resets it.

Should cros_typec_init_ports() fail probe on any error from
cros_typec_get_switch_handles(), or should the other mode and disconnect
paths also use the typec_port helpers?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ucsi-glink=
-altmode-v2-0-1f61ceb72f8f@oss.qualcomm.com?part=3D26
