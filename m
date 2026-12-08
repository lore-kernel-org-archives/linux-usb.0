Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722068;
	b=huCmZIlce+bj/488kMieUpJCD6YoaKx8J6P1Z/RBmU9cfW/lD8nwhC/wzAYNUTrPLX/Q
	 PQF25en5EfKXkMmqNLevXc/c+rbDnYeQ45X8WPb/wE10AbENOGJlXnG2l3TyW9A5UseO0
	 oSr4TycvnaBSgznrkU/HgjeqFfVf/tNrfvJbsL1Zw8UBIJX5RNPRFeQXaw62slK+T34oB
	 8cc5X3GsAbuiTBmDgf8BblWyQkcWO7U9ZkmAUfZmKUyVVQFMdYy1j4/ODEhOCZ50ZHIp/
	 ol2Puui7dk8xOWxVj7T+/FuTsOt08qUdW0Gl9cy4Y4s7dW0EZOHfyVlssNtyC1HgsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mrkmqQfdIFh1Q2clRFFhyAf+hHlZQRTO7Ytt6m/q+zc=;
	b=HyQ+1WlvwSDPEYYRiqMhRQ07di3evz0WVaJB6styMeLIk1YjNm3fR+5sVGg32VhwMfYP
	 yuI7CnK4SK89s3gb0vdrKK2TPKwPPXfSZW7tRoTeKkZv9Dkii9fqmjkYXvhKYPXbwWaCa
	 BAxF5rGAIvQsPxNEx/XOIAYvPhpgH1xgZamh7hW5Dkw7zzegDlU/3jQyU/Sz38DDv+v6Q
	 HfGkhGcNI6uQWIPeoV+O+HGbRhYm/T9Lgoommb2hhuy9EiEKzEswYPQ92BFp/truZ+PU8
	 LHRfSsxvMvAyCTZYyEwmu55YRO1vMkMFdWRFVtvGUNo+cOHaxg9NnntWiQxKO9DZPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlPReO8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8904F606A31D;
	Tue,  8 Dec 2026 09:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlPReO8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDB01F0092B;
	Tue,  8 Dec 2026 09:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722068;
	bh=mrkmqQfdIFh1Q2clRFFhyAf+hHlZQRTO7Ytt6m/q+zc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlPReO8hVs/4Wogfua53bok3VebgWdl0my4sS+ZG1GE7gOt+e7v1YVNYR82XDk2Sw
	 qKeOXs5bd5nhq/DNhdT9eaXgZVOCoLxqwYO4URokXu/03Q/u/43VaQ0NU8ar6KAIfz
	 1CPNEhih5EjNHbWlsl7qDkSeLRkieQnaMUJmAL5unIta8yeDw4tyWkeziTAGZrz9G9
	 GrGjGYylowmgyc2bs6GXgNMB+4/VcC1OSUq2tsuhhroMpP6B6uyNdF6Ftj7VFrG0FA
	 XUlOdEc9UzS7Ov4PT0mDl47ty1XbjpYWBQXrE0G6YS6+ulnRugcCFdHKU25iz/irbf
	 zj/j9PKmhOXhA==
Message-ID: <sashiko-outbox-256079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] usb: misc: onboard_usb_dev: Add support for
 Microchip USB5734
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208091821.1454137-3-alexander.stein@ew.tq-group.com>
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-3-alexander.stein@ew.tq-group.com>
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
Date: Tue, 08 Dec 2026 09:27:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: onboard_usb_dev: missing USB5734 IDs in
  onboard_dev_id_table
- [High] usb: onboard_usb_dev: skipped SMBus init for USB5734 in
  onboard_dev_probe()
- [Medium] dt-bindings: usb: microchip,usb5744: microchip,usb5734
  omitted from allOf
--

commit e5bfa8e23aae3bd2d135b061b0555c7b76138024
Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>

usb: misc: onboard_usb_dev: Add support for Microchip USB5734

This commit adds the Microchip USB5734 USB 2.0 and USB 3.0 hub compatible
strings to onboard_dev_match, reusing microchip_usb5744_data.

> diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboar=
d_usb_dev.h
> index ab99bf28649e0..e34a8955c8897 100644
> --- a/drivers/usb/misc/onboard_usb_dev.h
> +++ b/drivers/usb/misc/onboard_usb_dev.h
> @@ -176,8 +176,10 @@ static const struct of_device_id onboard_dev_match[]=
 =3D {
>  	{ .compatible =3D "usb424,2422", .data =3D &microchip_usb424_data, },
>  	{ .compatible =3D "usb424,2514", .data =3D &microchip_usb2514_data, },
>  	{ .compatible =3D "usb424,2517", .data =3D &microchip_usb424_data, },
> +	{ .compatible =3D "usb424,2734", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,2744", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,4604", .data =3D &microchip_usb4604_data, },
> +	{ .compatible =3D "usb424,5734", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb424,5744", .data =3D &microchip_usb5744_data, },
>  	{ .compatible =3D "usb451,8025", .data =3D &ti_tusb8020b_data, },
>  	{ .compatible =3D "usb451,8027", .data =3D &ti_tusb8020b_data, },

[Severity: High]
Should onboard_dev_id_table in drivers/usb/misc/onboard_usb_dev.c also list
USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2734) and
USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5734)?

onboard_dev_usbdev_driver sets both .id_table and .match, so
usb_driver_applicable() requires an id_table match to bind.  Without those
IDs, onboard_dev->udev_list stays empty and onboard_dev_suspend() powers off
and resets the hub even when downstream devices have remote wakeup enabled.

[Severity: High]
Does onboard_dev_probe() in drivers/usb/misc/onboard_usb_dev.c also need to
match usb424,2734 and usb424,5734 when an i2c-bus phandle is present?

onboard_dev_probe() currently checks only usb424,2744 and usb424,5744 before
calling onboard_dev_5744_i2c_init() and setting always_powered_in_suspend.
On a USB5734 strapped for SMBus configuration, probe returns 0 without
sending the SMBus attach command, leaving the hub unable to enumerate.

[Severity: Medium]
In commit "dt-bindings: usb: microchip,usb5744: add support for USB5734 hub=
",
does the allOf conditional in
Documentation/devicetree/bindings/usb/microchip,usb5744.yaml also need to
match microchip,usb5734?

It currently matches only const: microchip,usb5744, so any I2C node with
compatible =3D "microchip,usb5734" falls into the else branch referencing
usb-device.yaml.  That schema requires the usbVID,PID pattern, which makes
dtbs_check fail for microchip,usb5734 nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208091821.1454=
137-1-alexander.stein@ew.tq-group.com?part=3D2
