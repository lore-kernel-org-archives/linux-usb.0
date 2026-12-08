Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760277;
	b=UCVeLoqebQ9D9K4JTW2YvoFhiLxamSxOwdkZcLjqg2tBxTv51vjgMO6ZmG0FFWAMpkEq
	 V64WXAw985Fb7MWpBFLazB+XJ0BfhBD/IBHhYrOBlyLNMn1ajpx8IJ0YOxgmaSGV4ioVQ
	 tqn9VtKT6lI/Dpht81WUZcJPzAc8VtjJX4wwjrov8o9+/sGLWhXYPBThH7hHfvAhWPxi5
	 m2jLSwsvFkVeDc0xhrRHaT2JUDiXV34hEzqc8EgFbncBIE62krpzR/TtnAovOD5G2sZoZ
	 4QmIqY7yR/kgwcG6M9Qpd/uijulBdpBGDSVxcGWBTAJdZObo20DwBaBVsvmnXzFfUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fXVLegEupOYO7MRyRv+ICo7OK4yDO/A8eoRNIuc0KZc=;
	b=493cYi5yWbZGg7OgPM00fkMH1+uATa9dvvz+l6788Hxe3a0WzgK/Q+OcGIYQjfAzaSrn
	 42a4MWfo/HQOjWe4ZgD9Xcg6WnePGsjXXQMvvO/fy0JQA5AkBZ62wcvDGaRZJW1N/g0Zy
	 X1gc6FZ9sWyPANspsARW+Z8DySprH6dU66cpWXh5ifHnU2swpYBhyn/8H4qbaDZuidNbn
	 vvUS97PPBAXZX3Be1tYBcD6MzyhBhEIrIroZW1PCbfpBcQDyLFprOlqUxyjGaPdQBU8mF
	 kYBuLD/pCx7m+eKg13shaiwnETeH0CrtQUNHcurs7jwxfdF4GJ6P7sKDwDj3y0HGX+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aErGugQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E7E606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aErGugQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8011F0092B;
	Tue,  8 Dec 2026 20:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760276;
	bh=fXVLegEupOYO7MRyRv+ICo7OK4yDO/A8eoRNIuc0KZc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aErGugQBrIlkyT+f17jf6nI9bdMqjAoXzPttTmHFA2HjGREPfXIweVQdnq4e/h2VA
	 8IaAevz8qARETql4rV0IIGNWkzfACjJoMQ5zlK4Qj/y/S0Gtw+QkQzucSNfpcBY8u1
	 zoT/qH/QNkgGtaC1oM6kUhSZelm8RwIH4mQGy2cxnAhKNapfIFLbK8egvuiOEYdthk
	 xqEhvhL2GQxnn6IkQU0ACB1a7tv5bYpj0n1U0P6Ih79tpuQEuWiwiYRrnawmJcVoqC
	 OXxN9rGriIoUV9hq7pECnWMSLGzcyYTNoZnKQCupaw9UhENgWu5meT0o+l8MCFfxbM
	 SoSrWe4NZMamA==
Message-ID: <sashiko-outbox-257380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] USB: sisusbvga: fail probe on early init error
 and drop open retry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Yaduvanshi" <ayush37735@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208193549.463204-3-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208193549.463204-1-ayush37735@gmail.com>
 <20261208193549.463204-3-ayush37735@gmail.com>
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
Date: Tue, 08 Dec 2026 20:04:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: sisusbvga: race initializing sisusb->minor after
  usb_register_dev()
- [Medium] USB: sisusbvga: missing usb_kill_urb() on usb_register_dev()
  failure
--

commit 7433dd3330819b9d4109a9de6888918f94d18bf0
Author: Ayush Yaduvanshi <ayush37735@gmail.com>

USB: sisusbvga: fail probe on early init error and drop open retry

This commit moves early graphics-device initialization ahead of
usb_register_dev() in sisusb_probe(), rejects unsupported USB speeds at
probe time, and removes the initialization retry path from sisusb_open().

> diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/si=
susbvga/sisusbvga.c
> index 9acc9717f1cf5..3d5a11ed75e51 100644
> --- a/drivers/usb/misc/sisusbvga/sisusbvga.c
> +++ b/drivers/usb/misc/sisusbvga/sisusbvga.c

[ ... ]

> @@ -2917,27 +2900,41 @@ static int sisusb_probe(struct usb_interface *int=
f,

[ ... ]

> +	if (sisusb_init_gfxdevice(sisusb, 1)) {
> +		dev_err(&sisusb->sisusb_dev->dev,
> +			"Failed to early initialize device\n");
> +		sisusb->present =3D 0;
> +		usb_kill_urb(sisusb->sisurbin);
> +		for (i =3D 0; i < sisusb->numobufs; i++)
> +			usb_kill_urb(sisusb->sisurbout[i]);
> +		retval =3D -EIO;
> +		goto error_3;
> +	}
> =20
> +	usb_set_intfdata(intf, sisusb);
> +	usb_get_dev(sisusb->sisusb_dev);
>  	sisusb->ready =3D 1;
> =20
> +	/* Register device */
> +	retval =3D usb_register_dev(intf, &usb_sisusb_class);
> +	if (retval) {
> +		dev_err(&sisusb->sisusb_dev->dev,
> +			"Failed to get a minor for device %d\n",
> +			dev->devnum);
> +		sisusb->present =3D 0;
> +		sisusb->ready =3D 0;
> +		usb_set_intfdata(intf, NULL);
> +		usb_put_dev(sisusb->sisusb_dev);
> +		retval =3D -ENODEV;
> +		goto error_3;
> +	}

[Severity: Medium]
Can this error path free sisusb while an URB completion handler from
sisusb_init_gfxdevice() is still running?

sisusb_bulk_completeout() and sisusb_bulk_completein() clear SU_URB_BUSY
or set sisusb->completein before calling wake_up(&sisusb->wait_q).
wait_event_timeout() in sisusb_bulkout_msg() or sisusb_bulkin_msg() can
return as soon as that flag changes, before the completion handler exits:

CPU0                              CPU1
sisusb_probe()
  sisusb_init_gfxdevice()
                                  sisusb_bulk_completeout()
                                    urbstatus[i] &=3D ~SU_URB_BUSY
  usb_register_dev() -> err
  goto error_3
  sisusb_free_urbs()
  kfree(sisusb)
                                    wake_up(&sisusb->wait_q)
                                      <-- use-after-free

usb_free_urb() does not wait for urb->use_count to reach zero, so
wake_up() can touch sisusb->wait_q.lock in freed memory.  Moving the
usb_kill_urb() calls into error_3 before sisusb_free_urbs() would cover
both failure paths.

> +
> +	sisusb->minor =3D intf->minor;

[Severity: Medium]
Can sisusb_ioctl() race with this store to sisusb->minor and return 0 to
userspace?

sisusb->ready is now set before usb_register_dev(), which publishes the
device node and releases minor_rwsem before returning.  A concurrent open
can succeed and issue SISUSB_GET_CONFIG before sisusb->minor is written:

CPU0                              CPU1
sisusb_probe()
  sisusb->ready =3D 1
  usb_register_dev()
    up_write(&minor_rwsem)
                                  sisusb_open()
                                  sisusb_ioctl(SISUSB_GET_CONFIG)
                                    mutex_lock(&sisusb->lock)
                                    x.sisusb_minor =3D sisusb->minor
  sisusb->minor =3D intf->minor       <-- data race

This is a data race between the unlocked store in sisusb_probe() and the
locked read in sisusb_ioctl(), and userspace can observe sisusb_minor as
0 instead of the assigned minor.  Setting sisusb->minor and sisusb->ready
under sisusb->lock after usb_register_dev() succeeds would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208193549.4632=
04-1-ayush37735@gmail.com?part=3D2
