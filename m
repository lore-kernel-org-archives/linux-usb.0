Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494802;
	b=dMntPJF6QhtMv1GYTDMWR/DmoYRlTF7ixm2VWS/Zw6EfmTdXvXVJkjkJ9eD8f4R2RHGu
	 DMh5f1+OfXw8/6jNUMneMrE1KqzzzmPhJsb98ENfXEKCrtJv3qmCL5TKQbj+sYZmeHK7T
	 eozsx3b4Unh1ONbhr4VNPPGbkmeFYKi7nPfH4Wpj8e2nrwlcoqdDRLt/s0mc4XZDwvt6o
	 0SzO6+hida84lxvKRgt+zTnQL25sUMfHsk6vacZJSGobZkHpQt0564o94fJHmkPK/hklL
	 EEmUJ+1dpYdO87ktDEwayjq4rtUNyTpcylfAZKqEnzQfaPLGXnv9lDRK6KVynisLLWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nwW2xe4z9sfM8BCwPPhiRi0jl2PrEj1gk0r9E0pFP6c=;
	b=3JMag4tOR6f9GWnTMqtEp1tkcE9EqkXJ3TA5Lvm/juekRykdsnVJ+wCcgl91KgbelOVh
	 QaJL1wSQSIdkEvHonaORCwCWnnYr7V4lTJCEWDZT1KOnCepd/A6aFOwUfE/XY5zU0JySg
	 W1EqfaX3OYLD/CCpxYvrvnN3PdGIFVq/TvIYuiYK9k1cxLh0NW+vAlygv6LFgCvbamMjb
	 oU0qRCNOIT//RnjaUSyGcHRHj6/BUyhAfu+/uabzPSQYqrpf4DFTU8Z9KDyEIKESbQG0N
	 M44/DHsKfIJhobRUZqk2CevCmEz/yDmGur+TPQyhlGG2/pwiYtGR1oQ/td08axhvyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJMnnbMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273F1606A31D;
	Thu, 17 Dec 2026 08:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJMnnbMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2E31F00936;
	Thu, 17 Dec 2026 08:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494801;
	bh=nwW2xe4z9sfM8BCwPPhiRi0jl2PrEj1gk0r9E0pFP6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bJMnnbMwhDvb29SVpATIOj54dzGNZdeu77w8xWnNGY4TuxrOLMg9+AJsx2U3xGhZn
	 Kj1lR4rkALKFbNzFu/tdsV1y2i97JcyGxF2pOGvduQfCV9APINjt5iradr/oOvlYt+
	 D7Ka5MySP/9IW94ox8DCu77awCYxVfweT9LTEdWXd+FLkehvkOVXMAEub7SEoiNCdi
	 IvYmTZeIqnTIB5OpFDRHQEDFzArDCJXzMphzMhHqvBUWj7NBKrIiGSVEffJwmFJp9Y
	 7SSYn5/9UkOnt5aMtwmA3TWgapQKtuH2uSTYbOgr+d8Zlb20CKPg0jEpGiq2zBEysJ
	 XHi6hGPbIAnow==
Message-ID: <sashiko-outbox-274750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] usb: misc: onboard_usb_dev: Add support for
 Microchip USB5734
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217075706.3505976-3-alexander.stein@ew.tq-group.com>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
 <20261217075706.3505976-3-alexander.stein@ew.tq-group.com>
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
Date: Thu, 17 Dec 2026 08:06:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: onboard_usb_dev: commit message cites wrong models USB5735
  and USB5745
- [Low] usb: onboard_usb_dev: Kconfig USB_ONBOARD_DEV_USB5744 omits
  USB5734 support
--

commit 99ae75c4345dbc65f0d1bc8bd33738eed636cfe5
Author: Markus Niebel <Markus.Niebel@ew.tq-group.com>

usb: misc: onboard_usb_dev: Add support for Microchip USB5734

This commit adds DT compatibles, USB device IDs, and SMBus initialization
checks for the Microchip USB5734 hub in the onboard_usb_dev driver.

> USB5735 and USB5745 are almost identical, add it as a compatible. The IDs
> need to be checked as well when initializing using the SMBus.
> Support for dynamically reversing direction of upstream and first downstr=
eam
> port can be added when needed. Both models share the same annotation
> note AN1903 for configuration.

[Severity: Low]
Should "USB5735 and USB5745" be "USB5734 and USB5744" to match the subject
line and the device IDs added in the diff?  Also, "annotation note AN1903"
looks like a typo for "application note AN1903".

> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboar=
d_usb_dev.c
> index 20ae3fbbf6f9b..3979b28b179b5 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -496,7 +496,9 @@ static int onboard_dev_probe(struct platform_device *=
pdev)
>  			goto err_power_off;
>  		}
> =20
> -		if (of_device_is_compatible(pdev->dev.of_node, "usb424,2744") ||
> +		if (of_device_is_compatible(pdev->dev.of_node, "usb424,2734") ||
> +		    of_device_is_compatible(pdev->dev.of_node, "usb424,2744") ||
> +		    of_device_is_compatible(pdev->dev.of_node, "usb424,5734") ||
>  		    of_device_is_compatible(pdev->dev.of_node, "usb424,5744")) {
>  			err =3D onboard_dev_5744_i2c_init(client);
>  			onboard_dev->always_powered_in_suspend =3D true;

[Severity: Low]
Should the prompt and help text for USB_ONBOARD_DEV_USB5744 in
drivers/usb/misc/Kconfig also mention USB5734?

Both of_find_i2c_device_by_node() and onboard_dev_5744_i2c_init() are gated
by CONFIG_USB_ONBOARD_DEV_USB5744, which defaults to n.  Someone configuring
a kernel for a USB5734 hub with an i2c-bus property has no indication in
Kconfig that this option must be enabled for SMBus initialization to work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217075706.3505=
976-1-alexander.stein@ew.tq-group.com?part=3D2
