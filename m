Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798432584;
	b=mGyTcVKZMK5WcEC70jLr0PLBvAHOmeG22lKV6x+J9xjvDPV4YaUyfjBwfFiSs5ok2s90
	 8JByN+L/9j39VremjN/RmRZs/GPmoshZg9liBeof3hcO45iJf6/Vr+mYD/cXgKBqMBl5c
	 Dy4NOfaet9ut1LO/yWqwVWoCZ2qamqYLE+IIHEIzDBOkJLQST6Bo/6QsRMr4ynJEvuYjg
	 5uzIftCUer2K+XsG49cHX3155Ac+Pn0v3M9+gCi5Hh9y5Ydl5nMBJKkVixdwmv0WoRP3z
	 5AISicgEDlzOyiMFgYl7whs0tEWGk5AjTC2pKuLxoxMNYInEFHcJsFt2/5QOXD2MRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798432584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AbPUpFVOz5U7eao0w7JCQNiDMlbspwj9SAQH/BwzKvs=;
	b=u9CCn+Qs6d/3zw+Pg9wYouWElbEGi8LGwIf5Zr83NYePWjt+ZlbVaudO0xvuoJPF91ug
	 kdf483os2i8944aMvFI12iVc+9iAnxI105/R1Xo6qhDAISJ73MjfYWG87QTeY9XKoCWTk
	 KDD0+hdnbRCx+rox6XfvWiCXXLY8UKFr7U+aqaRMF7fODMEhOpjZm7ZOS3Vsk+R7PmQuR
	 lWUojG2n9A4N04ccpaab74bgJekF93nsftBzPD78qYjwg0w4TwqcIPILabHCYygAU+nTl
	 KHbrPUklbYWyB53Nev9P7XMjPDb1Sgg1hiOMU6HQ4zh6uWNqdLNAomFbAVgAiTgzyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhgUrwhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE4606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhgUrwhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8145E1F000D9;
	Mon, 28 Dec 2026 04:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432583;
	bh=AbPUpFVOz5U7eao0w7JCQNiDMlbspwj9SAQH/BwzKvs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fhgUrwhKahHBm6ULHPD9WnOogiTQQAROSvWAEsh4MS0I9GVR/bTvANnvjy+QV6JNQ
	 PYPRQnOMPTnPMWvkojvfeenlohbr0WARCqdxWyQQy2uMz0WIh8e6G19FRgJ9K/ucQE
	 MFBpgmyjnedbdQEgwjsDDagnpriEx/w9M1E/XLkusa3JWNSFWUUYji/nTT/xHsPtK1
	 dB9UrJQ22yQZF9cm8jsi4YWQBUUNxc5KFmuj2J6Wxa9Ia4Htbmm+Y0morMIC3Vfp77
	 88gfs8makHteIFuoHVA0yXC1Ucn6z/QKZH7D8Tqj9kvKkwY41vAsj1+Bmip10DG6ci
	 /Gf5Ih+v1A8yw==
Message-ID: <sashiko-outbox-289970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] USB: quirks: re-read descriptors for ShanWan
 pads and Xbox 360 clones
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228042558.2838408-3-tomas.prochazka1884@seznam.cz>
References: <20261228042558.2838408-1-tomas.prochazka1884@seznam.cz>
 <20261228042558.2838408-3-tomas.prochazka1884@seznam.cz>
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
Date: Mon, 28 Dec 2026 04:36:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: usb_reread_descriptors() ignores
  USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE
--

commit dda595df5e3eb5b0c6590cc6f18de73ad21cab40
Author: Tom=C3=A1=C5=A1 Proch=C3=A1zka <tomas.prochazka1884@seznam.cz>

USB: quirks: re-read descriptors for ShanWan pads and Xbox 360 clones

This commit adds USB_QUIRK_REREAD_DESCRIPTORS to the existing 2563:0575
ShanWan Wireless Gamepad entry and adds a new entry for 045e:028e
(bcdDevice 0x0110) Xbox 360 controller clones.

> diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
> index 85db950eed1ea..d4b21dba1f5c8 100644
> --- a/drivers/usb/core/quirks.c
> +++ b/drivers/usb/core/quirks.c

[ ... ]

> @@ -637,7 +641,9 @@ static const struct usb_device_id usb_quirk_list[] =
=3D {
>  	{ USB_DEVICE(0x2386, 0x350e), .driver_info =3D USB_QUIRK_NO_LPM },
> =20
>  	/* ShanWan Wireless Gamepad */
> -	{ USB_DEVICE(0x2563, 0x0575), .driver_info =3D USB_QUIRK_WINDOWS_CONFIG=
_REQ_SIZE },
> +	{ USB_DEVICE(0x2563, 0x0575), .driver_info =3D
> +			USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE |
> +			USB_QUIRK_REREAD_DESCRIPTORS },
> =20
>  	/* UGREEN 35871 - BOS descriptor fetch hangs at SuperSpeed Plus */
>  	{ USB_DEVICE(0x2b89, 0x5871), .driver_info =3D USB_QUIRK_NO_BOS },

[Severity: Medium]
Can combining USB_QUIRK_REREAD_DESCRIPTORS with
USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE regress the 2563:0575 wireless dongle?

Commit f3988e68fc08 ("usb: quirks: Add ShanWan gamepad to quirk list")
added USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE because that dongle crashes with
-EPROTO on a 9-byte configuration descriptor request.  However,
usb_reread_descriptors() ignores that quirk and sends a 9-byte request:

drivers/usb/core/hub.c:usb_reread_descriptors() {
    ...
	ret =3D usb_get_descriptor(udev, USB_DT_DEVICE, 0, buf,
				 USB_DT_DEVICE_SIZE);
	if (ret >=3D 0)
		ret =3D usb_get_descriptor(udev, USB_DT_CONFIG, 0, buf,
					 USB_DT_CONFIG_SIZE);
	if (ret >=3D 0)
		ret =3D usb_get_descriptor(udev, USB_DT_CONFIG, 0, buf, len);
    ...
}

On hardware that rejects a 9-byte request during usb_enumerate_device(),
this can fail with -EPROTO or skip the full-length configuration read.

Should usb_reread_descriptors() honor USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE
by sizing buf to at least 255 bytes and requesting 255 bytes instead of
USB_DT_CONFIG_SIZE, matching usb_get_configuration()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228042558.2838=
408-1-tomas.prochazka1884@seznam.cz?part=3D2
