Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695913;
	b=0+pRGHRs7En4CrovsA9MCjFpQ8+70Bh8leb5Mi4BB4q8xaRTmbqsJKmnw6twv+wIac57
	 3rUNFDwkVpEQPdexelM/1FAdeVkyJdkaSc71NDkkAsB1Ve5RoBXSalbetsn0r3PuApXwP
	 a5VeJOaCAal5q4fF0sqlVhh/QdRPM7GcUCb8F27P5H2AFruBG6JCoEEizU2iFPsDaJ9Ip
	 5nbS0A3UTY/oc57mVyEJk0Av8uKzhDO0SFuUCQGBxAVttPJmiKb5kS6kKZApAhlmFcPu0
	 7CXDZv7Kcg5NJm3LJ4K9DOwEuy2YVhwNKb7HftPpgUvawzHddLTLR+6KzPrRL8bXE+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bc2ohh29by4pjQDyHyWOnha8NyaFKARiBrDfos20Y8c=;
	b=Aq9oEEBK2QC4mVCgX9qn1E0wugBDlIssxnPZ1RK9+l4SSWJ8aRqbzzERSiTR8uOHui4O
	 BPHLn+f/O4b1wVUsxYevctoEMGN4+iVOd7C5kD8HiHSo5BPd3H5qNWW8hV0Jf2Ar/YRgl
	 X8KdOkTd6gTG3VVRHKQuU1lYCOizyFMnE0xeOdVIcl+WlcU1DcZE11dLkOxNHdIjsi32n
	 IIdt07jelBE/G8Yh3JRo80cBp+6VYUr4rqQk+4gR+82ir78+xhrQVQtVQkHVBd9vhXBNI
	 B9g0I2P2mfnnFUcrp3ehNq9gJbuhd4yEEkcnNE7RbMK+W9AfOBrEZqHXe5pxSUUW45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWH5Y1sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C395E606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 05:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWH5Y1sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F93C1F000DA;
	Thu, 31 Dec 2026 05:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695913;
	bh=Bc2ohh29by4pjQDyHyWOnha8NyaFKARiBrDfos20Y8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWH5Y1sFvi16A3IfqgYIFohTFbXWmB3zT/ZKC2NJkh6z80l0YYpt1DAui/zuC39sT
	 ZInQh1fpPRgZaC57JtulNm26mg9MBdy2Kn4dxc70OED3rt2lGaGBRwPrcs1NrH+ml/
	 RS/5vkGq2adRMypluz9k/KAMaHK+ZSvu9xe06p+p5eB6iiL6Fb+Irlk+pf9HLoO5Y0
	 XkQw0mapumYr+83WZj8Gdt0NQK5gv7rJTG5FKpjl+BeD4NXw6LgvdVn/zxeOIj05Xy
	 3uptwC0/ms2ijf/EwzI1JIG4hcSsQcVdViTe2V2TDKnRVAzPKSc2498nITcHb3SYZo
	 WiRaSufrW+EsA==
Message-ID: <sashiko-outbox-293616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] USB: serial: fix port use-after-free and probe races
 on tty open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231053143.485464-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231053143.485464-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 05:45:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] USB: serial: async probe console init races with
  usb_serial_disconnect()
- [Medium] USB: serial: port published after tty_port_register_device()
  causes -ENODEV
- [Medium] usb: serial: per-port console init breaks non-zero console
  minors
- [Medium] usb: serial: missing unpublish and console exit in
  usb_serial_device_remove()
--

commit b21f793e1b7771996c5727858390b1a47d1bda27
Author: Yuanye Ma <yuanye.ma20@gmail.com>

USB: serial: fix port use-after-free and probe races on tty open

This commit switches serial_install() to tty_port_install() and defers
publishing ports in serial_minors and initializing the USB serial console
until usb_serial_device_probe() finishes registering the tty device.

> diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
> index ea1fe5d1e4490..def4087c66ec5 100644
> --- a/drivers/usb/serial/bus.c
> +++ b/drivers/usb/serial/bus.c
> @@ -57,6 +57,16 @@ static int usb_serial_device_probe(struct device *dev)
>  		goto err_port_remove;
>  	}
> =20
> +	/*
> +	 * The port is published to usb_serial_port_get_by_minor() only
> +	 * once the subdriver probe and the tty device registration have
> +	 * both succeeded, so opens cannot reach a port whose private
> +	 * data is missing or being torn down.  The console also sets up
> +	 * against the fully functional port.
> +	 */
> +	usb_serial_port_publish(port);

[Severity: Medium]
Can userspace hit a spurious -ENODEV when opening the newly created
ttyUSB node?

tty_port_register_device() creates the devtmpfs node, adds the cdev via
tty_cdev_add(), and emits KOBJ_ADD before returning.  Until
usb_serial_port_publish() populates serial_minors[minor], a hotplug
daemon or udev rule reacting to KOBJ_ADD will reach serial_install() ->
usb_serial_port_get_by_minor(), observe NULL, and fail with -ENODEV.

> +	usb_serial_console_init(minor);

[Severity: Medium]
Can calling usb_serial_console_init() here race with
usb_serial_disconnect() when asynchronous probing is enabled?

Previously usb_serial_console_init() ran in usb_serial_probe() under
device_lock(&interface->dev), serializing it with usb_serial_disconnect().
With async probing, __device_attach_async_helper() only locks port->dev
since port->dev.type is NULL, allowing the two paths to race:

CPU0 (async probe)               CPU1 (usb_serial_disconnect)
usb_serial_device_probe()
                                 usb_serial_console_disconnect()
                                   usbcons_info.port =3D=3D NULL
  usb_serial_port_publish()
  usb_serial_console_init(0)
    usb_console_setup()
      kref_get(&serial->kref)
      info->port =3D port
                                 serial->disconnected =3D 1
                                 device_del(&port->dev)
                                   driver->port_remove(port)
                                 dev_info(...)
                                   usb_console_write()
                                     serial->type->write()
                                       <-- use-after-free

Because usbcons keeps the serial kref, destroy_serial() and
release_minors() never run, leaking serial and minor 0.  On non-physical
disconnects such as sysfs unbind or rmmod, subsequent printk() calls
reach serial->type->write() after driver->port_remove() has freed port
private data.

If usb_serial_console_disconnect() instead sees info->port before a
failing serial->type->open() clears it and puts serial,
usb_serial_console_exit() wakes from unregister_console(), dereferences
the NULL usbcons_info.port, and calls a second usb_serial_put().

[Severity: Medium]
Does usb_serial_device_remove() also need to unpublish the port and tear
down the console when really_probe() unwinds a failed probe?

After usb_serial_device_probe() returns 0, really_probe() calls
device_add_groups(dev, drv->dev_groups) (used by drivers such as
ftdi_sio).  If that fails, really_probe() invokes
usb_serial_device_remove() while serial->disconnected is still 0.

usb_serial_device_remove() calls driver->port_remove(port) to free port
private data and immediately calls dev_info().  With usbcons registered
on minor 0, printk() calls usb_console_write() ->
ftdi_prepare_write_buffer(), causing a use-after-free on the freed data.

Leaving serial_minors[minor] populated also allows a racing tty open or
a /dev/console open to reach driver->open() with freed private data.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..97c1523f5c5c6 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c

[ ... ]

> @@ -1203,8 +1234,6 @@ static int usb_serial_probe(struct usb_interface *i=
nterface,
>  			dev_err(ddev, "Error registering port device, continuing\n");
>  	}
> =20
> -	if (num_ports > 0)
> -		usb_serial_console_init(serial->port[0]->minor);
>  exit:
>  	kfree(epds);
>  	module_put(type->driver.owner);

[Severity: Medium]
Does removing this post-loop usb_serial_console_init() call break
console=3DttyUSB<N> for N > 0 on multi-port adapters?

During the device_add() loop, port 0 probes first, publishes only minor
0, and triggers usb_serial_console_init(0) -> register_console(&usbcons).
usb_console_setup() then looks up co->index (N) while serial_minors[N]
is still NULL and fails with -ENODEV.

When port N is probed later, usb_serial_console_init(N) does nothing
because it only registers the console for minor =3D=3D 0.  If port 0 fails
to probe, console registration is also skipped entirely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231053143.4854=
64-1-yuanye.ma20@gmail.com?part=3D1
