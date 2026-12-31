Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689436;
	b=sCv+J6veKhGmPppXZ0nFGGogUdPVREPf9MKD7X2ImM7g4pxMHgRXgrHAKJDsvaDK6ULs
	 /FaCfFEsPxSlSZoCdHKjk4ixlLA+TQsxqmq0HiLIipkm8hA54Wplx5d93UL/91tM8+7v1
	 Reqx0Mf2IxAiMpZuNGEoBy83Zh6/uV8g42R0+RaQFI6MKQ+34Q1mg8fqZGjrWXZV9zIxQ
	 VyEk45LQlqLxrcxKkiABipJu/dKBNV3UcnYttaapENo7YOWuDUZdgEeIJaxOqZkBOWOF7
	 kFRF/yZJf/gELKW8n0sHKAq19+WpZVHKZwza7ryUeANH/2X+9qC8W3JPeQcNRE7oWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZQaJrCxc8H43lvsqndJ2UZUnq9QtfIAIFcSVTk+TOV4=;
	b=ll7G2lx8rTPqCuW85aY+3usBoL6ckc8KVypZQPVLeTXq2WbCwOgtUYqNJKVCgpMB4J6V
	 Lc7ku/DqcYNR38U8qihP995cqXj+8mkPb5q5BDUC8WgjfEEOflCl+ctYdGEZmIKc68Jzb
	 kdLEv/cIaiH5UpN13dSDmu5whWSiOITgRr1zjE/dtj3asEZLGgC3ks1mfyzdpK0t/zOGA
	 JAtPAZbyA4sWVVIO+Swd6Ij0gACgTLtuPpgSv3fsxcCWiTAAxdwCVHSivCC+1b/A7FBH9
	 lQZoq/8iJwC5fxUY2Dmckf7Z4nZ0USuJu+pP/xWhDacILfldNjvxXw9DhWBxz+n3wQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4DsURhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1988C606A687
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 03:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4DsURhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982231F000DD;
	Thu, 31 Dec 2026 03:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689435;
	bh=ZQaJrCxc8H43lvsqndJ2UZUnq9QtfIAIFcSVTk+TOV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f4DsURhe0tgKh0QBi9LegEYfM/V4JXQd7QCqFTf4YgCMemoRq+4IdJ4RupDEXw9Dv
	 qQykV6JKFYi+uCZ8dgHQ/AhvwkZZybkmO5ErMS0PepOV5ppYDqtR11nFduBNa+cQut
	 zeAIPftyV+DwZyScG86/pTvxHK7fcv3rbl3DUZmVwm98WOl/8rSMOyDRFwlTyNMnbc
	 YBH4N5uwYd/SHG47KKzevA57p3QOpSRT+Mzdwaya0p4lVLq6sgBNGhnQjn9MMWw/bW
	 gFSZAKraHmdKm+I+oxnNwgGDK6Lh/Nmi3ujaewMMgcUmS/PDt0oxlAeZzJj02T+qyI
	 xe1om50un9s3Q==
Message-ID: <sashiko-outbox-293555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: serial: fix port use-after-free and probe races
 on tty open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231034832.456459-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231034832.456459-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 03:57:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: serial: missing port =3D NULL in
  usb_serial_port_get_by_minor()
- [Medium] usb: serial: driver->ports check bypassed by ABA reuse and
  probe failure
- [Medium] usb: serial: unsynchronized data race on driver->ports[minor]
- [Low] usb: serial: inaccurate flip_wq and probe linkage claims in
  commit message
--

commit c9af667aa45a1b9c955c49e751e42ffb7afda349
Author: Yuanye Ma <yuanye.ma20@gmail.com>

USB: serial: fix port use-after-free and probe races on tty open

This commit switches serial_install() to tty_port_install() so tty->port
is populated from the referenced port rather than driver->ports[], and
adds a driver->ports[minor] check in usb_serial_port_get_by_minor() to
skip unprobed ports.

> 1. serial_install() now uses tty_port_install(&port->port, driver,
>    tty), which sets tty->port from the port whose serial reference was
>    just acquired and links the driver's flip workqueue, instead of
>    relying on tty_standard_install() plus the stale
>    driver->ports[idx] slot (the flip workqueue link was lost when the
>    driver moved away from tty_port_install() in 79ef51894a8d).
>
> 2. usb_serial_port_get_by_minor() no longer returns ports that have
>    not completed usb_serial_device_probe(): the port is published to
>    the minor table by allocate_minors() before its port device is
>    added, and stays published when the probe fails, so a racing or
>    subsequent open could reach the subdriver's open with private data
>    not yet allocated (or already freed).  The lookup now requires the
>    port to be the one linked into the tty driver, which only happens
>    after a successful probe.

[Severity: Low]
Are the flip_wq and probe-linkage claims here (and in the new comments in
usb_serial_port_get_by_minor() and serial_install()) accurate?

Per-driver flip workqueues were added in commit eb3b0d92c9c3 ("tty:
tty_port: add workqueue to flip TTY buffer"), well after commit
79ef51894a8d ("USB: serial: use tty_port_register_device()"), and
tty_port_register_device_attr() already calls tty_port_link_driver_wq()
during probe, making the call inside tty_port_install() a no-op once set.

Also, tty_port_register_device_attr() calls tty_port_link_device() before
tty_register_device_attr() runs, so the port is linked into driver->ports[]
before probe succeeds and remains linked if registration fails.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..924f0dd98801e 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -65,6 +65,17 @@ struct usb_serial_port *usb_serial_port_get_by_minor(u=
nsigned minor)
>  	if (!port)
>  		goto exit;
> =20
> +	/*
> +	 * The port is published to the minor table by allocate_minors()
> +	 * before its port device is even added, and is only linked into
> +	 * the tty driver at the end of a successful
> +	 * usb_serial_device_probe().  Skip ports whose probe has not
> +	 * succeeded (or has failed): their subdriver private data may
> +	 * still be missing and their tty device node does not exist.
> +	 */
> +	if (usb_serial_tty_driver->ports[minor] !=3D &port->port)
> +		goto exit;
> +
>  	serial =3D port->serial;
>  	mutex_lock(&serial->disc_mutex);
>  	if (serial->disconnected) {

[Severity: High]
Does jumping to exit without setting port =3D NULL return a non-NULL port
without locking serial->disc_mutex or taking serial->kref?

Callers such as serial_proc_show() and serial_install() expect a non-NULL
return to hold both.  On an unprobed or failed-probe port, they drop an
unacquired serial->kref (triggering a premature destroy_serial()
use-after-free) and unlock an unheld serial->disc_mutex.

[Severity: Medium]
Even with port =3D NULL fixed, can driver->ports[minor] =3D=3D &port->port =
still
match an unprobed or failed-probe port?

tty_unregister_device() never clears driver->ports[minor], leaving a
dangling pointer after usb_serial_port_release() frees the old port.  On
replug, slab address reuse with the same minor makes the pointer match
before driver->port_probe() runs or after it fails.

Similarly, tty_port_register_device_attr() sets driver->ports[minor] before
tty_register_device_attr() and leaves it set on error, even after
usb_serial_device_probe() calls driver->port_remove().  In both cases, an
open can reach driver->open() with missing or freed subdriver private data.

[Severity: Medium]
Is this read of usb_serial_tty_driver->ports[minor] synchronized with
tty_port_link_device() in usb_serial_device_probe()?

CPU0                              CPU1
usb_serial_device_probe()
  driver->port_probe(port)
  tty_port_register_device()
    tty_port_link_device()
      driver->ports[minor] =3D port
                                  serial_install()
                                    usb_serial_port_get_by_minor()
                                      ports[minor] !=3D &port->port  <-- ra=
ce
                                  serial_open()
                                    driver->open()

usb_serial_device_probe() writes driver->ports[minor] without table_lock,
serial->disc_mutex, or release ordering, while
usb_serial_port_get_by_minor() reads it with a plain load under table_lock.

On weakly ordered SMP systems, CPU1 can see the port pointer before writes
from driver->port_probe() are visible, hitting NULL or uninitialized
private data in driver->open().

Because tty_port_link_device() runs before tty_register_device_attr(), a
racing open can also run concurrently with err_port_remove calling
driver->port_remove() without serial->disc_mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231034832.4564=
59-1-yuanye.ma20@gmail.com?part=3D1
