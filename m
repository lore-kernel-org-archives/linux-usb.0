Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962910;
	b=BTTXCbQ1vnscz1XmUBDIcl5SKgj2KNgXj/9v8xkn/sZ72Fyri+4VSwPvkw4fOcq2+vcY
	 CgGchh5N0BHQqZkd1i8gFn67cU1yQ2WVcw+coASZ/iHO19bkcv0NL0vWTPEYdqARjYXRJ
	 5hWS+bRbUbjTa1SJA7pwadBxkrzfyR37E0lahYagKzsHijepv8W9DCXhJScn1ldrg37GT
	 4SmAHuxjPHidJDzMWa/wEFvxdnqMouZKZRnggTkdr4kCgTG7BR9y4C8zxWcipEQuXCbYo
	 ed17ygVRfq3IMAdZtcPeRZfp9Sg9ZBVn7Y7Ky5Uwe/jNfxWPGfnVDPI7/EirXQL3wzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1bbbXp2fOLxXEThVwWVrpvxP88An+9NKqYjdwTKFIc=;
	b=C7/mnxzpxogMbE+La2a5l29vPpMBa4r/DcuYzgihPnX23fz+wUKDEuHW5RU8tP50yuvw
	 4/hWj3JD1Jwk/CRwNRpBblkgdkJ6Tth8wefIfkz7sl81jAZc/pzmQOnRfw37LG8/10VCg
	 Zx6UT+jjc23wBvaJISPHfbmbCKTeyWtu38oS+AhyVAyn+c06RNjmRrX0UDNOENA0Zh+kp
	 NI6XyWENh92/zdzKUZ4oc5Fh/6wvaK4iydgy2UYtDPEgNc98KcCkoql0zCjWUwmOYimIP
	 q16lf8D443vKA7/mbEhIHYdcLSvql/7FCo9vno0zoBks7u+FB4DzRqqPOFC9rCNszMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyfbjYX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA33606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyfbjYX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1574F1F000D9;
	Tue, 22 Dec 2026 18:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962910;
	bh=z1bbbXp2fOLxXEThVwWVrpvxP88An+9NKqYjdwTKFIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fyfbjYX1I1frQ5p+71BYGuBpM7M33c9aOS0qcTVmCHVQ1BEFyuOyXSKMFN7e9JkoH
	 Kor3TRMvUq++eIVUMnQsPRowiER/AkIQj7DwHrtwY3WrGi9zqNnU+XuCGCPEyK3qGl
	 qQ+Z8sL748R/Kc1SrgfLwQnGpOcOB+6CZM+tRce2Zm09xmbBt4MlDAlZJkhy8io7gf
	 mqLnk/eeBvwYCTf+4AQ1z5JziJUc/gOlcELHs6RI2wVTf8lpQwQW6wFBHGhwbfNXOr
	 P/4vglQ//39AvB03ppC5Upw+LF7dLEx6V8xJXuE6DTb37ruV+Ytzc0SCZpsxYJ8Hft
	 /EEv02IBr7vZg==
Message-ID: <sashiko-outbox-284777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] USB: serial: allow drivers to use more read urbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222175732.58496-6-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
 <20261222175732.58496-6-ms1qaz@gmail.com>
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
Date: Tue, 22 Dec 2026 18:08:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: serial: 30 wasted atomic RMWs in
  usb_serial_generic_submit_read_urbs()
- [Low] usb: serial: linear read_urbs scan and 4-cacheline split in
  generic RX path
--

commit 99a04c014b196bee4448986d7f3b7b046970aa0c
Author: Mateusz Sikora <ms1qaz@gmail.com>

USB: serial: allow drivers to use more read urbs

This commit adds a num_read_urbs field to struct usb_serial_driver and
expands the read_urbs and bulk_in_buffers arrays in struct
usb_serial_port to 32 entries so drivers can request more than the
default two bulk-in URBs per port.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 60da5fc838f37..91ea2eae4f6e7 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -888,19 +888,25 @@ static void find_endpoints(struct usb_serial *seria=
l,

[ ... ]

>  static int setup_port_bulk_in(struct usb_serial_port *port,
>  					struct usb_endpoint_descriptor *epd)
>  {
>  	struct usb_serial_driver *type =3D port->serial->type;
>  	struct usb_device *udev =3D port->serial->dev;
>  	int buffer_size;
> +	int num_urbs;
>  	int i;
> =20
>  	buffer_size =3D max_t(int, type->bulk_in_size, usb_endpoint_maxp(epd));
>  	port->bulk_in_size =3D buffer_size;
>  	port->bulk_in_endpointAddress =3D epd->bEndpointAddress;
> =20
> -	for (i =3D 0; i < ARRAY_SIZE(port->read_urbs); ++i) {
> +	num_urbs =3D type->num_read_urbs ?: USB_SERIAL_DEFAULT_READ_URBS;
> +
> +	for (i =3D 0; i < num_urbs; ++i) {
>  		set_bit(i, &port->read_urbs_free);

[Severity: Low]
Does usb_serial_generic_submit_read_urbs() now execute 30 wasted atomic
bitops per call for default two-URB drivers?

usb_serial_generic_submit_read_urbs() still loops over
ARRAY_SIZE(port->read_urbs) and calls
usb_serial_generic_submit_read_urb(), which runs test_and_clear_bit() on
port->read_urbs_free for every slot.

During usb_serial_generic_unthrottle(), those 30 extra atomic operations
on zero bits contend on the read_urbs_free cacheline with
usb_serial_generic_read_bulk_callback() in softirq.  Bounding the loop
to the allocated URB count (or breaking on NULL) would avoid this.

[ ... ]

> diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
> index 5866f19d3c7b8..4135519649c85 100644
> --- a/include/linux/usb/serial.h
> +++ b/include/linux/usb/serial.h

[ ... ]

> @@ -85,8 +89,8 @@ struct usb_serial_port {
>  	struct urb		*read_urb;
>  	__u8			bulk_in_endpointAddress;
> =20
> -	unsigned char		*bulk_in_buffers[2];
> -	struct urb		*read_urbs[2];
> +	unsigned char		*bulk_in_buffers[USB_SERIAL_MAX_READ_URBS];
> +	struct urb		*read_urbs[USB_SERIAL_MAX_READ_URBS];
>  	unsigned long		read_urbs_free;

[Severity: Low]
Does expanding read_urbs[] inline in front of read_urbs_free split them
across four cachelines on the RX completion path?

For default two-URB drivers, 240 bytes of permanently NULL slots now sit
between read_urbs[1] and read_urbs_free on 64-bit, separating fields
that are touched together on every bulk-in completion and submission.
Moving read_urbs_free immediately before read_urbs[] would avoid this
split.

For drivers that request 32 URBs, usb_serial_generic_read_bulk_callback()
also linearly scans port->read_urbs[] across up to four cachelines on
every softirq completion to find the URB index.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175732.5849=
6-1-ms1qaz@gmail.com?part=3D5
