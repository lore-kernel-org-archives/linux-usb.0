Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374040;
	b=QyUmZxTIQyG2NSSkctxaMnf8fMW1saAuwZZoK59JCEsGJ/HMGdPNywyZoxJITZrkngrV
	 p2oKpdiwYblir3/qFZkhtwrGh4aXk7C2obVqPAE8YpTSJ37//SIbYPftoZzUR2qZzZXVx
	 TOpKphIQ2exMSEed7Lgn54Gcj9OFzzDDa58sd8/bfLqB4F+xScAqdFUSZXP1dao9w4yAy
	 w+7CuFPPZwLMnuFBuayErGTcvjWOz3itOiMfrI0Cf4ObFt77GYm9j3HE9e30MyUOigBTg
	 hw1l8hLZ17rmB/E1ZsmYCXu/qkHolXo87KntVDwQG8Bbak3R04Xd1sE52k5RS2WSgGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N2WcwMeDCN4YIjR2qIbXK6SBjSjUahUEQCMwU8SZJhU=;
	b=4WjHOLg+A+1jyogdFW/TkpEIx2dBfGb/AGk1PgJ8KX8t0/gB1VDhI23MzJCgQW8KSE9E
	 ScLvLUATEHWtB9Zm0/VkUBU4zY967OeTHUaQ0TWk4emUJGWQfbVrnRnN+9m8bsrx9wIo/
	 SYnjwFhuTmJIG0vWxw+oXzPcJNu/XhLRCi0J7c1m+Rc1awa91NDcfZZUnoN6YgFRNZL+e
	 mCscSg/+3gg2N163mJkwWbtivOC2GB+7tXiBb0kWQ5htvFPAw0tcYb+O7L339g8KctYv4
	 zsNzy4DYEabUIw6ONVT+I8ELyT7pbNi8E2Hy9AmmWjNkJCyJiLR3NUH0O+h9fyVQqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJdD7j5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2AD606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 22:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJdD7j5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006471F00936;
	Tue, 15 Dec 2026 22:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374040;
	bh=N2WcwMeDCN4YIjR2qIbXK6SBjSjUahUEQCMwU8SZJhU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YJdD7j5OH6w0O8OVp7w66HNPc7gxj8C3ZjVub89L0Ma3KdBopDezMETg6yOGfRiHd
	 O7xzULriLeTjU+CkHC5zosRccUBnYVcLHLyaXKayVgysv0XhILPCibM3jdk2XPJdEr
	 lHZsQm9cf/Trce6s/ypNw9fsjb0bq1Zw4styBUjTQbz5TN9zwkpg6CrP0wH6ejNveV
	 +2vpUUew9KWAxKTNaTprjxXnKx5/KmVFHgus7BcOJwKzmnR9qN/aQOnd2WGB63x4WH
	 PkftJiZtvxLPF44AcPtK+kjEbCguds3PtjlBOS7rbRyIWxVrbrNt5nmSMz81vAfUbG
	 EuZVQuXPYueSQ==
Message-ID: <sashiko-outbox-271522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: cp210x: add Harley-Davidson Super Tuner ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Javi DCR" <jdcr977@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261215222937.570274-1-jdcr977@gmail.com>
References: <20261215222937.570274-1-jdcr977@gmail.com>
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
Date: Tue, 15 Dec 2026 22:33:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: serial: cp210x: new ID 0x125E:0x1802 appended out of order
  in id_table
--

commit 696927a80ae5287460b17e20421545935d208058
Author: Javi DCR <jdcr977@gmail.com>

USB: serial: cp210x: add Harley-Davidson Super Tuner ID

This commit adds the USB device ID 0x125E:0x1802 for the Harley-Davidson
Super Tuner to the cp210x driver's id_table.

> diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
> index 82dfdbd6bcd02..7151f850e7621 100644
> --- a/drivers/usb/serial/cp210x.c
> +++ b/drivers/usb/serial/cp210x.c
> @@ -257,6 +257,7 @@ static const struct usb_device_id id_table[] =3D {
>  	{ USB_DEVICE(0x3195, 0xF281) }, /* Link Instruments MSO-28 */
>  	{ USB_DEVICE(0x3923, 0x7A0B) }, /* National Instruments USB Serial Cons=
ole */
>  	{ USB_DEVICE(0x413C, 0x9500) }, /* DW700 GPS USB interface */
> +	{ USB_DEVICE(0x125E, 0x1802) }, /* Harley-Davidson Super Tuner */
>  	{ } /* Terminating Entry */
>  };

[Severity: Low]
Should this entry be inserted in numerical idVendor order instead of
appended at the end of id_table?

id_table is kept sorted by vendor and product ID, so 0x125E:0x1802
belongs between 0x11CA:0x0212 and 0x12B8:0xEC60.  Appending new entries
at the tail breaks the sort order and causes avoidable merge conflicts
when concurrent ID additions touch the terminating entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215222937.5702=
74-1-jdcr977@gmail.com?part=3D1
