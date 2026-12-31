Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692542;
	b=3lVHRkpucXp0YHDPtsQnpe7CXToAX4qQTjGEDodR7VUvC2hWXDdtn4Ood5E2EXhcKNvR
	 ypoc39i/VAMbgCMCq7ZqzzwHkCfqCeFqa/VKpXb0wUJ8cwHllpdufQKpHzh82eWiKfrSm
	 oA534QyWJfo6b5TR7iN/KR1uyL9UpxcLgvuWItNA8ciW1yU46UjpBJTPaR+D9B7dBbTlT
	 wdZTKJuVH7bkMcKFpbIRux0L3PA6e1zVZ9Syr+eGh2piZRxE0M443Od4raXL3NbaMrDbt
	 tI/8dvKLhspbiOpK7pyQbwtLKsm36RKADnn9g2Hz5Nj1OxynvFKNULFMI5oZFRfw/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xbSwKCd5asOH4yRE8WsfIUHMCGX8146pCwYJWeZvVRs=;
	b=1srVIrbSJIUVfsU1UROgS/wBz9Nbnfrz2Gp7LAEN69edH3hAhtO12iUqhE46BDeM21Hk
	 4gRy9Omjs/bZQGdPOWQgJYmIxp/99G+eVVIXqKoHOnjRLzuNHgDSC05HAiqhCTyIP/G+d
	 fuuy4nUIkyacUpBvNiXwOa23CFXr0Bj7ze7JBlt4namMKLOunLaugFU/gsxlRyj23/uTG
	 MqjGHQIpQNsH5oIrEA+XAzjPa9YKO0hVVs+HrO/KKCqJgPYtJHK/MB2SM6FYE7TMz05BI
	 6ogq9cQ+2p7xMXvEeXaZNJ+kUAePi+oc+iddxco/LaGvPDctAz9wv3xhQxYJ9rmzsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9aJjSSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED52B606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9aJjSSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A77A1F000DA;
	Thu, 31 Dec 2026 04:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692541;
	bh=xbSwKCd5asOH4yRE8WsfIUHMCGX8146pCwYJWeZvVRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9aJjSSjFEFg2YQmi5h5kaWbomKYLhaQ2aVOjc4w8LJIkdwSe2zoHwDZE/Cb9ZP99
	 Vg3h80Gj1N9ltJWtjQoPrXM/V9Ext3yqLMEoLvVPv2z0ZXBHJr0qrutGuoqNlQxo82
	 KLwO3qZGUUUZFv4zZKmvlkuniDxIDU9tod+BJDs88U9BhA7g3fLQYHbLv6lIou084L
	 XumDLihLTnoDvcTPkDwQ7Zcrlb0TEYiUbYl/CCpdMu2ttyp6nsdCFLsDk7jqugXMna
	 ZvHYO2sCSlxWMIxgeEVsulyjvkm6Nz5OKYhwCvzk2m+nNvLlT3lgIoOcVFLvNoe44B
	 tPk/S4XiHjzBw==
Message-ID: <sashiko-outbox-293588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] USB: serial: fix port use-after-free and probe races
 on tty open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231043653.471134-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231043653.471134-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 04:49:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: serial: racing open UAF with err_port_remove() after
  early publish
- [Medium] usb: serial: console init fails with -ENODEV under async
  probing
- [Low] usb: serial: data race on port->port.buf.flip_wq during probe
  and open
- [Low] usb: serial: comments contradict publish order in
  usb_serial_device_probe()
--

commit 0cadfc0cb2df81f67420318f8c53e8981327f131
Author: Yuanye Ma <yuanye.ma20@gmail.com>

USB: serial: fix port use-after-free and probe races on tty open

This commit switches serial_install() to tty_port_install() to avoid
reading a stale driver->ports[] slot, and defers publishing the port in
serial_minors from allocate_minors() until usb_serial_device_probe() is
about to register the tty device.

> diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
> index ea1fe5d1e4490..ee4f306c77d07 100644
> --- a/drivers/usb/serial/bus.c
> +++ b/drivers/usb/serial/bus.c
> @@ -50,9 +50,17 @@ static int usb_serial_device_probe(struct device *dev)
>  	}
> =20
>  	minor =3D port->minor;
> +
> +	/* Publish the port before creating the tty device node so that
> +	 * opens triggered by the KOBJ_ADD uevent find a fully functional
> +	 * port, and hide it again if registration fails (before
> +	 * port_remove() runs) so racing opens cannot reach it.
> +	 */
> +	usb_serial_port_publish(port);
>  	tty_dev =3D tty_port_register_device(&port->port, usb_serial_tty_driver,
>  					   minor, dev);
>  	if (IS_ERR(tty_dev)) {
> +		usb_serial_port_unpublish(port);
>  		retval =3D PTR_ERR(tty_dev);
>  		goto err_port_remove;
>  	}

[Severity: Medium]
Can a racing open still use-after-free the subdriver's port-private data
if tty_port_register_device() fails?

CPU0                                CPU1
usb_serial_device_probe()
  usb_serial_port_publish(port)
  tty_port_register_device(...)
                                    tty_kopen() / open(2)
                                      serial_install()
                                        usb_serial_port_get_by_minor()
    (fails)
  usb_serial_port_unpublish(port)
  err_port_remove:
    driver->port_remove(port)
      kfree(priv)
                                      serial_open()
                                        serial_port_activate()
                                          driver->open(tty, port)
                                            <-- use-after-free of priv

usb_serial_port_unpublish() only clears the serial_minors entry under
table_lock.  It does not synchronize with serial->disc_mutex or hang up a
tty that already completed serial_install() during the publish window.

Because serial->disconnected remains 0 on a port probe failure,
serial_port_activate() proceeds to driver->open() concurrently with or
after driver->port_remove() frees port-private data (for example in
ch341_port_remove()).  Calling tty_port_tty_vhangup(&port->port) or
serializing teardown against active opens before driver->port_remove()
would close this window.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..201feed6d6d14 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -89,7 +89,13 @@ static int allocate_minors(struct usb_serial *serial, =
int num_ports)
>  	mutex_lock(&table_lock);
>  	for (i =3D 0; i < num_ports; ++i) {
>  		port =3D serial->port[i];
> -		minor =3D idr_alloc(&serial_minors, port, 0,
> +		/* Reserve the minor with a NULL entry: the port is only
> +		 * published (usb_serial_port_publish()) once its port
> +		 * device has been fully probed and registered with the
> +		 * tty layer, so failed and in-flight probes stay
> +		 * invisible to usb_serial_port_get_by_minor().
> +		 */
> +		minor =3D idr_alloc(&serial_minors, NULL, 0,
>  					USB_SERIAL_TTY_MINORS, GFP_KERNEL);
>  		if (minor < 0)
>  			goto error;

[Severity: Medium]
Does deferring publication until usb_serial_device_probe() break
usb_serial_console_init() when asynchronous probing is enabled?

When driver_async_probe or module async_probe=3D1 is active,
device_add(&port->dev) in usb_serial_probe() schedules
usb_serial_device_probe() asynchronously and returns before
usb_serial_port_publish() runs.

usb_serial_probe() then immediately calls usb_serial_console_init() ->
register_console() -> usb_console_setup(), which sees NULL from
usb_serial_port_get_by_minor() and fails permanently with -ENODEV because
console init is never retried from usb_serial_device_probe().

> @@ -107,6 +113,31 @@ static int allocate_minors(struct usb_serial *serial=
, int num_ports)
>  	return minor;
>  }
> =20
> +/**
> + * usb_serial_port_publish - expose a port to usb_serial_port_get_by_min=
or()
> + * @port: port to publish
> + *
> + * The port's minor table entry is reserved with a NULL value by
> + * allocate_minors() and is only linked to the port here, once the port
> + * device has been fully probed and registered with the tty layer by
> + * usb_serial_device_probe().  In-flight and failed probes therefore stay
> + * invisible to opens.
> + */
> +void usb_serial_port_publish(struct usb_serial_port *port)

[Severity: Low]
This kernel-doc comment, the inline comment in allocate_minors(), and the
commit message state that the port is only published after registration
with the tty layer and that in-flight probes stay invisible to
usb_serial_port_get_by_minor().

usb_serial_device_probe() now calls usb_serial_port_publish() before
tty_port_register_device(), so the port is visible while tty registration
is in flight.

[ ... ]

> @@ -226,7 +257,12 @@ static int serial_install(struct tty_driver *driver,=
 struct tty_struct *tty)
> =20
>  	init_termios =3D (driver->termios[idx] =3D=3D NULL);
> =20
> -	retval =3D tty_standard_install(driver, tty);
> +	/*
> +	 * tty_port_install() sets tty->port to the port whose serial
> +	 * reference we hold above and links the driver's flip workqueue.
> +	 * Neither rely on the stale driver->ports[] slot.
> +	 */
> +	retval =3D tty_port_install(&port->port, driver, tty);
>  	if (retval)
>  		goto err_put_module;

[Severity: Low]
Does calling tty_port_install() here introduce a data race on
port->port.buf.flip_wq with tty_port_register_device()?

CPU0                                CPU1
usb_serial_device_probe()
  usb_serial_port_publish(port)
  tty_port_register_device_attr()
                                    serial_install()
                                      tty_port_install()
    tty_port_link_driver_wq()           tty_port_link_driver_wq()
      if (!port->buf.flip_wq)             if (!port->buf.flip_wq)
        port->buf.flip_wq =3D ...             port->buf.flip_wq =3D ...
                                            <-- data race

tty_port_register_device_attr() runs under device_lock(&port->dev), while
serial_install() runs under tty_mutex and serial->disc_mutex.  Because
usb_serial_port_publish() exposes the port before
tty_port_register_device(), both paths can concurrently execute the
unlocked plain read and write to port->port.buf.flip_wq in
tty_port_link_driver_wq() -> tty_port_link_wq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231043653.4711=
34-1-yuanye.ma20@gmail.com?part=3D1
