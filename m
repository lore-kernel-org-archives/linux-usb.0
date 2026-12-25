Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204648;
	b=WJSWKvdMAC6eeqIjes3dc+FV0lNrP/b0O61Iq0TJn1Pl5EBbfXnGPfzUyVCewJD6a1FZ
	 NW7QYNDK4LxkjofQGZDyagM8DeVMFgu3DjJ8Wyjj2zbtBt2V7qA/j4YOMUT995OUB0qDU
	 E2Un06l3S5OdUF6plQY0GmWW6BY4553HG9LBqwokpDQmN9vsrYAtBGMEw8HZl5+SvSGaC
	 WZ/pe8wRCFPIbbEXTSpCWfLtNw1Uvnu7d4B0wvAfLLpipevZ2pGXoo1UHzQjobmKsnMv4
	 CZXFUUCiDWDObPhJziinJSmRFttZsJzA40fvGvi9/PF3N71KC+PE53a3dbCja9zl62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SRRQa7AErBiPLEYLBaDcqeeFkZIsEStKGLTrqG+a79U=;
	b=fZz6Z0g4ol33jZQCwxnAj4WodxeEOfWrQHOwt2/xpO5x7U31X8Byjb+SyNswG4O1Qva6
	 w8SHlGcmrqhq9xndhyxuDCgoQy7Aq1ul+7cCCt1/ZsLa9SxahWAIP7zqFqHucx9nvrD4J
	 wcwduQlELk3Ix36ovOqjW7adpQFUW506kaJ9XhlPaBiwA6pNwC6elqt0DpsmOWIrkASOv
	 Yocwad2JBAGX6jqYlrekQ2ykLaGpCQd3XijgKFtIdO3MVGB1rzjL4S5JHLSRyojwMvVsx
	 K53rLSNtkiqsvjPt1KPTl1LjkbZgP+KgXWi79CAGRijlEKnJQuxKJYRoHxExwjbI3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KROyEgFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7E3606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 13:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KROyEgFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D847E1F000D9;
	Fri, 25 Dec 2026 13:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798204648;
	bh=SRRQa7AErBiPLEYLBaDcqeeFkZIsEStKGLTrqG+a79U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KROyEgFKtERbj578rR/pfE31B7v60RmXY+ZdBB0TPXF26yIY2WiQEI+27QEGv+3zK
	 z7nm+EzgxKDp7MTbr6cfxjkUe+3dUYzfRguiRFLDljfXCw7r/MnYUjhgqlKcXt5xJ2
	 Ar/qcG2aYrGP1uPT6njyIeyfbsxhEa5tLhXS0apIUrqwgvc6CwLlhT1G/IBZnGiVdW
	 qfQqSEBELEd2RD49mElcCYvAkGdqQUR7IMv5amBDpID3VrHrkR3wYqMs3aEw72nBKX
	 3wfsm232BtYd/czuV9d5r3WnRoiC6XMDxmMIn3sHf7F3skeX5fQFUOckjZmQMMcG6J
	 zvj+zRj70qfFw==
Message-ID: <sashiko-outbox-288268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-acm: Add DISABLE_ECHO quirk for Cypress
 CY7C65215
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Gerasiov" <gerasiov@avride.ai>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225130922.1325638-1-gerasiov@avride.ai>
References: <20261225130922.1325638-1-gerasiov@avride.ai>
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
Date: Fri, 25 Dec 2026 13:17:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: cdc-acm: DISABLE_ECHO on CY7C65215 breaks ECHO UAPI and
  misses TX hang
--

commit ae0e2f5f63b3ff548593035a5ea6e654ffe272d7
Author: Alexander Gerasiov <gerasiov@avride.ai>

USB: cdc-acm: Add DISABLE_ECHO quirk for Cypress CY7C65215

This commit adds DISABLE_ECHO quirk entries to acm_ids[] for the Cypress
CY7C65215 USB-UART bridge product IDs 04b4:0005 and 04b4:0007, matched on
USB_CLASS_COMM interfaces.

> diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
> index 86e43d322ddf6..9ae153c98ed6d 100644
> --- a/drivers/usb/class/cdc-acm.c
> +++ b/drivers/usb/class/cdc-acm.c
> @@ -1804,6 +1804,11 @@ static const struct usb_device_id acm_ids[] =3D {
>  	/* quirky and broken devices */
>  	{ USB_DEVICE(0x0424, 0x274e), /* Microchip Technology, Inc. (formerly S=
MSC) */
>  	  .driver_info =3D DISABLE_ECHO, }, /* DISABLE ECHO in termios flag */
> +	/* Cypress CY7C65215, TX hangs if line coding changes right after outpu=
t */
> +	{ USB_DEVICE_INTERFACE_CLASS(0x04b4, 0x0005, USB_CLASS_COMM),
> +	  .driver_info =3D DISABLE_ECHO, },
> +	{ USB_DEVICE_INTERFACE_CLASS(0x04b4, 0x0007, USB_CLASS_COMM),
> +	  .driver_info =3D DISABLE_ECHO, },

[Severity: Medium]
Should DISABLE_ECHO be applied to the generic Cypress CY7C65215 VID/PIDs
(04b4:0005 and 04b4:0007), given that it breaks standard tty ECHO semantics
and saved termios persistence across opens?

Unlike existing DISABLE_ECHO entries for fixed-function devices, CY7C65215 =
is
a general-purpose USB-to-UART bridge whose default IDs are shared across
unrelated boards and adapters.

Because acm_init() uses TTY_DRIVER_RESET_SAVED_TERMIOS, tty_init_termios()
restores saved termios on reopen and acm_tty_install() then unconditionally
clears ECHO.  Both default ECHO and saved settings such as "stty -F
/dev/ttyACM0 echo" are silently discarded on every fresh open.

This also leaves the underlying TX hang unresolved in acm_tty_set_termios(),
where acm_set_line() is still issued immediately after bulk OUT, so any
application that writes data and then changes line coding still hangs TX
until a USB reset.

Handling the SET_LINE_CODING-after-TX timing hazard directly in the line
coding path with a targeted quirk would fix the hang for all workloads with=
out
breaking tty ECHO behavior on generic CY7C65215 bridges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130922.1325=
638-1-gerasiov@avride.ai?part=3D1
