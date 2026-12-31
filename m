Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687601;
	b=tRxK1CXKllvZTPy/bX/4p5ycQbjw9PnZjSOAcem2//sH+n065K2vNS3lro/C1L9ySBSK
	 EI9geeOwOjyi0DPF1EApXi1MpVPVyFhVX9cw0QLbKq83TQ1KoUEeYGK7mbYEcDrHmRRI9
	 zZ8RZpf/1VmOPKDoPBjXFV9SE5wohSRsuRNYNLa6wewl/eko82+a148kYVIA15PHS3FYY
	 hNzVz+1O6TTBY4cVJ1r8Bkzi0VOd/ih8zt6B955rpw8qUmFjMUcLm46Llv6jo3PDH4Fve
	 FatblfQ61J8fW+U5InKYkjQelNojTtzTFCUmpkOilB2HU+pCr/E1yCzdACvkKkU0mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EjsCdxlCfppYqHQk/Wuuc9tKfL4dJbvdzuGXZO85qa8=;
	b=Y+uvbSQyIUEPME8QgHeocMOC1QaE5xsn42HGjh5aJyCKt1lDp7zoerKmfu8z1YdaJ8HY
	 UziW6nv1oaRQV4P5B3V+LSC9dZxOZ08bNOZf0JohGdHxOEZcOYhDMmeSPXa9ay7B3gD7M
	 39/YmqtmcBqc59E40BHNe41Z81OIgKlpKIOW9VUzQ3UbWUZQND6ZkaDfsuSLSGA5ygFDO
	 ORnwDjOXwXxLhs5HV68NY28ZxmbpzKYtbDqeGMONhPpDu8jrpePpJ8uN6k3kYv/EZ6Gt6
	 i/XYYxd7vmZsb9Ycrge4LZ8uvsZFuLFeZGXpKmK0voE9JzUlQG/pskHWoNvX9mmp7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2J1VcrC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE44606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2J1VcrC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868EC1F000DA;
	Thu, 31 Dec 2026 03:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687601;
	bh=EjsCdxlCfppYqHQk/Wuuc9tKfL4dJbvdzuGXZO85qa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i2J1VcrC4S2oPx2GyYJbEDu7jdmtaoGuL8D2VCZDVJfZNPKKPPONVPSGRyczn9ZDv
	 wqilgI8fzOI2mSpBm9LL3BWdBcepu6+XocLyX0KzqYGgRWsq/rsNfibZszsV/JBvSZ
	 3GDx12Su++m58Q8qZTGwZutszD2GsZ6szAXCm3JQSdf+ogm5gnbeEc5meTfotLTKPI
	 lJZIoz3IxVOb3JxO7ZirndwJN7bcSXfJC7f8pLKTqzeO6Dkb7VwABzEGThLiMxvZGz
	 MWuMO+uTvZ9d3bHQN6CIT3DJOOscI5J/dwB61fcQNjW5PeSMkJKECEpbAX26YG+LY8
	 b/c/YOLZQrNxQ==
Message-ID: <sashiko-outbox-293535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: fix tty->port use-after-free on
 disconnect/replug race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231031655.448757-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 03:26:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: serial: incomplete fix leaves probe/open race in
  serial_install()
- [Medium] usb: serial: serial_install() bypasses tty_port_install() and
  flip_wq link
- [Low] usb: serial: missing Fixes trailer for commit 79ef51894a8d
--

commit 40cde3d7a353ccdd0f040d9dbf60d77f2b6c4722
Author: Yuanye Ma <yuanye.ma20@gmail.com>

> USB: serial: fix tty->port use-after-free on disconnect/replug race
>
> serial_install() looks up the port by minor number while holding the
> parent serial structure's disc_mutex, verifies the port is not
> disconnected and takes a reference on it.  It does not, however, set
> tty->port, so tty_init_dev() falls back to reading
> tty->driver->ports[idx], a raw pointer usb-serial installs on
> registration (via tty_port_link_device()) and never clears on
> disconnect.
>
> During an unplug/replug cycle the minor number is reused: after the old
> port has been released, driver->ports[idx] keeps pointing at the freed
> port until a newly probed port overwrites the slot.  An open racing
> that window loads the stale pointer into tty->port, and the subsequent
>
>         tty->port->itty =3D tty;
>
> in tty_init_dev() writes into released memory, as reported by KASAN.
>
> Set tty->port from the port whose serial reference serial_install()
> already holds, so the write always targets a live port instead of the
> stale driver->ports[] slot.
>
> Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0888f44b321fa5de2e05
> Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>

[Severity: Low]
This fixes the reliance on driver->ports[idx] introduced when usb-serial
switched from tty_port_install() to tty_port_register_device().  Should
this include:

  Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..d4ee4d5c15f77 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -237,6 +237,7 @@ static int serial_install(struct tty_driver *driver, =
struct tty_struct *tty)
>  		serial->type->init_termios(tty);
> =20
>  	tty->driver_data =3D port;
> +	tty->port =3D &port->port;
> =20
>  	return retval;

[Severity: High]
Does setting tty->port here still leave open() racing against an unprobed
or failed usb_serial_port?

usb_serial_probe() publishes every port into serial_minors via
allocate_minors() before device_add() runs usb_serial_device_probe(), and
leaves the minor published if device_add() or usb_serial_device_probe()
fails.  With tty->port set, tty_init_dev() now succeeds in that window and
immediately calls serial_open():

CPU0                                CPU1
usb_serial_probe()
  allocate_minors()
                                    tty_open()
                                      serial_install()
                                        usb_serial_port_get_by_minor()
                                        tty->port =3D &port->port
                                      serial_open()
                                        ftdi_open()
                                          priv->channel  <-- NULL deref
  device_add(&port->dev)
    usb_serial_device_probe()
      driver->port_probe(port)
      tty_port_register_device()

Subdrivers allocate per-port private data in port_probe() and dereference
usb_get_serial_port_data(port) unconditionally in open().  If port_probe()
fails after usb_set_serial_port_data() (such as in ch341_port_probe()) or
tty_port_register_device() fails and port_remove() frees the private data,
a racing or subsequent open hits a use-after-free instead of a NULL
pointer dereference.

In the same window, usb_serial_tty_driver has
TTY_DRIVER_RESET_SAVED_TERMIOS set, so tty_register_device_attr() frees
driver->termios[index] without tty_mutex while serial_install() and
release_tty() access it through tty_init_termios() and tty_save_termios(),
causing a use-after-free on struct ktermios.

Preventing usb_serial_port_get_by_minor() from returning a port until
usb_serial_device_probe() has succeeded (and hiding failed port probes)
would close these races as well as the driver->ports[] UAF.

[Severity: Medium]
Can serial_install() use tty_port_install(&port->port, driver, tty)
instead of open-coding tty->port =3D &port->port after
tty_standard_install()?

tty_port_install() also calls tty_port_link_driver_wq() to attach
usb_serial_tty_driver->flip_wq.  If serial_install() runs before
tty_port_register_device(), port->port.buf.flip_wq is still NULL, so RX
work is queued on system_dfl_wq and the plain store in tty_port_link_wq()
data-races with READ_ONCE(buf->flip_wq) in tty_buffer_queue_work().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031655.4487=
57-1-yuanye.ma20@gmail.com?part=3D1
