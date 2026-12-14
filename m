Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211471;
	b=eEEGD3SDJ9Q6HOE5JX9tbLavBepbQxRixkumIPsp3FtRDxz0Z2HoLQs/hV7kxGGN+bQO
	 8xsraDCO8bMxxik2btA+Zj3NTbJ/NJaIrokCMY7EHEB6sMTXnESAh3q23Gu4hMdqqvmZb
	 uzBqHfO56y8kJ1Buu0GEFQHufMWi75i0ww0rPb3k+0cC24fLtjrjW/xHglhsadMHxiRFg
	 ZZA7RCQkvg5gYwgFCWLYQyIZ5OzCm7JlBaJOB72dkBX5R03Hm+CF//Y+LcqAWUHuCBOjC
	 VMZFNvCyhH49E5oGZ45e0QG/mPB2mdErVmGpHHt3pS5CdYXXmn3h26Zsa29MgwFuoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4whGM2in9YF1jxB4M0F1k6AiBzBZqW+PViI1LKS9YvQ=;
	b=bG2fzT1dEaXY7ANn/kXA9u8wjNm5znPnQjYylxsN+b/HtUkZwPYiKDcg2VUsMmeFBRIB
	 42pks0geghBweNrma8Rp2WuonerDMHHl6gAgyVQ+Q4q0B08MEJo0Y/YcVrxGGHo/Y5d4o
	 TQeJUuyAeguJVs/10biOp72pqgWzKGtaXHZ0I7PIHq9VDCoD6mLrimr35/eA5gGCSnN3z
	 x60mpxGy5GuSl3FKNndvHz/MrANQEijv6+aa4HTxTpBJyHyroKYSnxmSgqRo9ha5HEglU
	 Vt1Q46+rBFjibQwiTXijlavRj1j7ZkwSoDO+4DgoNEkNgWjlslI8nvnlqJqr057Ov0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8q21yuV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B477E606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8q21yuV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE681F00936;
	Mon, 14 Dec 2026 01:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211471;
	bh=4whGM2in9YF1jxB4M0F1k6AiBzBZqW+PViI1LKS9YvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8q21yuVhKoY7Ua3DUI+5j0x3cy+Ncm4LO2FiDWKXs99iNEkka9qKf6yNPaULEDjw
	 GCytVuNFC6uvJ29dpi99vEvFVZ6lIQFOPNvmx1h/hkdvWPCPEVoRAWtT9nP3qVoLbx
	 GHy/aA7FYMHU2u9oiexOGTew/cQUZ/rSJYXxpVJ0ClFnmEL1tl0V1NZ+i840Cp6wZi
	 hrwOs1xwSZ/RgimcdfpWO/SAxlchZ+urGllL967N4NI3TRt6TVvPcVf2VEX3BW0o4S
	 zhqdzqBrPJpgO5kObzS6TAEboKlsT96DNrQd84knW6cKNdQZMsTHhRIkVECh/iZZwQ
	 G9dNVaiM8N0mQ==
Message-ID: <sashiko-outbox-267562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] USB: quirks: read strings first for ShanWan pads
 and Xbox 360 clones
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214011221.850592-3-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
 <20261214011221.850592-3-tomas.prochazka1884@seznam.cz>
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
Date: Mon, 14 Dec 2026 01:24:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: descriptors_changed() ignores
  USB_QUIRK_STRINGS_BEFORE_CONFIG on reset
--

commit 142be8fc8ab8841e730f3205ec576a4957acb208
Author: Tom=C3=A1=C5=A1 Proch=C3=A1zka <tomas.prochazka1884@seznam.cz>

USB: quirks: read strings first for ShanWan pads and Xbox 360 clones

This commit enables USB_QUIRK_STRINGS_BEFORE_CONFIG for Xbox 360
controller clones (045e:028e, bcdDevice 1.10) and the ShanWan Wireless
Gamepad (2563:0575).

> diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
> index 8f4aba9b191e8..e04ffca58d9e2 100644
> --- a/drivers/usb/core/quirks.c
> +++ b/drivers/usb/core/quirks.c
> @@ -229,6 +229,10 @@ static const struct usb_device_id usb_quirk_list[] =
=3D {
>  	/* Microsoft Wireless Laser Mouse 6000 Receiver */
>  	{ USB_DEVICE(0x045e, 0x00e1), .driver_info =3D USB_QUIRK_RESET_RESUME },
> =20
> +	/* Xbox 360 controller clones, such as ShanWan pads in XInput mode */
> +	{ USB_DEVICE_VER(0x045e, 0x028e, 0x0110, 0x0110),
> +	  .driver_info =3D USB_QUIRK_STRINGS_BEFORE_CONFIG },
> +
>  	/* Microsoft LifeCam-VX700 v2.0 */
>  	{ USB_DEVICE(0x045e, 0x0770), .driver_info =3D USB_QUIRK_RESET_RESUME },
> =20
> @@ -604,7 +608,9 @@ static const struct usb_device_id usb_quirk_list[] =
=3D {
>  	{ USB_DEVICE(0x2386, 0x350e), .driver_info =3D USB_QUIRK_NO_LPM },
> =20
>  	/* ShanWan Wireless Gamepad */
> -	{ USB_DEVICE(0x2563, 0x0575), .driver_info =3D USB_QUIRK_WINDOWS_CONFIG=
_REQ_SIZE },
> +	{ USB_DEVICE(0x2563, 0x0575), .driver_info =3D
> +			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE |
> +			USB_QUIRK_STRINGS_BEFORE_CONFIG },
> =20
>  	/* UGREEN 35871 - BOS descriptor fetch hangs at SuperSpeed Plus */
>  	{ USB_DEVICE(0x2b89, 0x5871), .driver_info =3D USB_QUIRK_NO_BOS },

[Severity: Medium]
Does descriptors_changed() in drivers/usb/core/hub.c still read the
serial number string descriptor after the configuration descriptors on
port reset or reset-resume?

Commit "USB: core: add USB_QUIRK_STRINGS_BEFORE_CONFIG" only reorders
usb_enumerate_device().  On reset-resume (finish_port_resume() ->
usb_reset_and_verify_device()), descriptors_changed() reads the config
descriptors and then iSerialNumber before USB_REQ_SET_CONFIGURATION.

For a quirked pad with an iSerialNumber string, this sends a string
descriptor request last before SET_CONFIGURATION and drops the
controller back into HID-only mode (2563:0526) without rumble.

Since buf is already sized to max(serial_len, old_length),
descriptors_changed() could check iSerialNumber before the configuration
descriptors when USB_QUIRK_STRINGS_BEFORE_CONFIG is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214011221.8505=
92-1-tomas.prochazka1884@seznam.cz?part=3D2
