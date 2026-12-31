Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701343;
	b=fuoBOI+GNrwKnbctq+7OmuPgIY0R9cLmH8rtz4YysODkZDd2iHCs3TSXXW/JaQLvBJMV
	 ygslQxCukL0110GTde7Utnzw8i3tCBy1reIoeJ5r12PBmwzt94l0lgiJDmGyrWqpjTdD5
	 /G0I4PcMfOCSzgRekJTqN4frXdkKgwd2WgM0hZPmAE0LNEawhCGVA6fh7MIjShFxMupYR
	 4/J7ucq0ay11HtBgD2JMrHiOt+/zzlnE+0HCu5G8OJYHPjSoK8I+pvB6N1D5QohSxLKCs
	 M1WteRi8STma7hWfREId65ARLc+NFf+w4DWlJg6MjSD6gp4Ggh+Jye/J1QM6nGX2UQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ufMHigSunaXLhy2fVGzLjCsv8ekg5ZbPuYE3SVJ6CWQ=;
	b=O+9HX9RpWqc7br7TyvY2SXigZwkvDX1PsQNz0102pe+uETk1T1dyBbVK4qfT52Dcp2QD
	 DU1pG+m+B4wOQVzr9jF+RzF+baNplPuCaryvpva+D0q4weMiqKlQ0OG8ZZmbZhk0wp8wz
	 dLUdIxdB51t8QTuXlTpODp4jD6wvtLpEaiccpQeAhRrc0NyexJgDm+iOSpOt81Ir8dEni
	 d6WbNrPGj4mOQ40kG5M1rfm0oaB2VFH1ayvRXh9Y3RID7/Etdu39+NFf/LW1S3nysw59F
	 ZPRfhizzjXrNPRic0/yod2Qo+neO80wVyXx0hLXvIwZWSvPncfK6Sk+/uo9fS9YpxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm2nv7P3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92273606A684
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pm2nv7P3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8611F000DB;
	Thu, 31 Dec 2026 07:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798701343;
	bh=ufMHigSunaXLhy2fVGzLjCsv8ekg5ZbPuYE3SVJ6CWQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pm2nv7P3tY1IXuDP7UQls0JG7zvo6BvQpIV2Ti2Hn3xB/5s5Dm7lJRNulMQyfVaw/
	 kSHizhMP8PoLcyA4SSVvMGsm1L3wBs97UkSV98P1DzQRuLeUnUyhIez/hFVprWiDT3
	 2fCrJQZTQ1yMjucfDHd0H9aiziZeM7+u7z2UbXLvi4R7FRrO+hbh82WlKu+HiqnlJu
	 B7/2bsVdpJG3F/0wzQIg7SxUhAS8kbgo431tiD3PB2ehsq4s+SBX4YCVkNPCtV/k11
	 7ONnXc1AZkDh2Q8wKn6WmiF4tvRYqk6SGxgw9CUlUSScaIrZlDUIXIonXqf/xJw4Sr
	 0qNbZR1X1RahA==
Message-ID: <sashiko-outbox-293660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] USB: serial: fix port use-after-free and probe races
 on tty open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231070328.508403-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231070328.508403-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 07:15:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] USB: serial: setting tty_registered after tty registration
  causes -ENODEV
- [Medium] USB: serial: tty_registered gate breaks console init under
  async probe
- [Low] USB: serial: missing kernel-doc for tty_registered in
  usb_serial_port
--

commit e4a75d41b2a8903957460fa4bab8cd7316c915c1
Author: Yuanye Ma <yuanye.ma20@gmail.com>

USB: serial: fix port use-after-free and probe races on tty open

This commit switches serial_install() to tty_port_install() so tty->port
is set from the referenced port rather than driver->ports[], and adds a
per-port tty_registered flag so usb_serial_port_get_by_minor() rejects
ports whose device probe has not completed or has begun removal.

> diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
> index ea1fe5d1e4490..050e12c023c5d 100644
> --- a/drivers/usb/serial/bus.c
> +++ b/drivers/usb/serial/bus.c
> @@ -57,6 +57,9 @@ static int usb_serial_device_probe(struct device *dev)
>  		goto err_port_remove;
>  	}
> =20
> +	/* Pairs with the smp_load_acquire() in usb_serial_port_get_by_minor().=
 */
> +	smp_store_release(&port->tty_registered, true);
> +
>  	usb_autopm_put_interface(port->serial->interface);
> =20
>  	dev_info(&port->serial->dev->dev,

[Severity: Medium]
Can setting port->tty_registered after tty_port_register_device() cause
spurious -ENODEV failures on open()?

tty_port_register_device() -> tty_register_device_attr() creates the
devtmpfs node, activates the cdev via tty_cdev_add(), and emits KOBJ_ADD
before returning.  A userspace consumer reacting immediately to the node
or uevent can race ahead of smp_store_release():

CPU0                                CPU1
usb_serial_device_probe()
  tty_port_register_device()
    tty_register_device_attr()
      tty_cdev_add()
      kobject_uevent(..., KOBJ_ADD)
                                    open("/dev/ttyUSB0")
                                      serial_install()
                                        usb_serial_port_get_by_minor()
                                          !port->tty_registered <-- -ENODEV
  port->tty_registered =3D true

Hotplug services that open the announced tty without retrying will fail
to initialize the port.  Simply moving smp_store_release() before
tty_port_register_device() would race with tty_register_device_attr()
freeing driver->termios[index] and with err_port_remove.

[ ... ]

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..54cbe68cbe89b 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -65,6 +65,16 @@ struct usb_serial_port *usb_serial_port_get_by_minor(u=
nsigned minor)
>  	if (!port)
>  		goto exit;
> =20
> +	/*
> +	 * Refuse ports whose port device probe has not completed (or
> +	 * failed); pairs with the smp_store_release() in
> +	 * usb_serial_device_probe().
> +	 */
> +	if (!smp_load_acquire(&port->tty_registered)) {
> +		port =3D NULL;
> +		goto exit;
> +	}
> +
>  	serial =3D port->serial;
>  	mutex_lock(&serial->disc_mutex);
>  	if (serial->disconnected) {

[Severity: Medium]
Does rejecting ports until tty_registered is set break USB serial console
initialization when asynchronous probing is enabled?

usb_serial_register() leaves driver->driver.probe_type at
PROBE_DEFAULT_STRATEGY.  With CONFIG_USB_SERIAL_CONSOLE and a boot or
module parameter such as driver_async_probe=3D* or module.async_probe=3D1,
device_add(&port->dev) in usb_serial_probe() defers
usb_serial_device_probe() to async_wq:

CPU0                                kworker
usb_serial_probe()
  device_add(&port->dev)
    __device_attach()
      async_schedule_dev_nocall()
  usb_serial_console_init()
    usb_console_setup()
      usb_serial_port_get_by_minor()
        !port->tty_registered       <-- -ENODEV
                                    __device_attach_async_helper()
                                      usb_serial_device_probe()
                                        port->tty_registered =3D true

Because usb_serial_console_init() is never retried after port probing
finishes, console registration on that device fails permanently.  Setting
driver->driver.probe_type =3D PROBE_FORCE_SYNCHRONOUS in
usb_serial_register() would keep port probing synchronous with
usb_serial_probe().

[ ... ]

> diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
> index 85003b847794d..41b797d39d516 100644
> --- a/include/linux/usb/serial.h
> +++ b/include/linux/usb/serial.h
> @@ -70,6 +70,7 @@ struct usb_serial_port {
>  	spinlock_t		lock;
>  	u32			minor;
>  	u8			port_number;
> +	bool			tty_registered;
> =20
>  	unsigned char		*interrupt_in_buffer;
>  	struct urb		*interrupt_in_urb;

[Severity: Low]
struct usb_serial_port has a kernel-doc comment above it, so adding
tty_registered without a matching @tty_registered entry introduces a W=3D1
scripts/kernel-doc warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231070328.5084=
03-1-yuanye.ma20@gmail.com?part=3D1
