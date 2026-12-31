Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690968;
	b=SzM5Tp9F8TJ8WvsXBQhugHHjMSB/84JEfcr/HlS8IidEbdVeEIlyTm1+wlrs969aeFJr
	 Vm6CIsXxz7hmcZPnh74kjNlsCEmSjt4TSAG1/K3xnxCTRBAIybRiowXGIpv566tABEKaP
	 mO15y8/csQszfMkeK0T9NUpXbYYkXSABr1c2NDS5z6Iw65z0d4AUb7dwE7t8V3hTgZwLw
	 Yf0tw79TqkXsJAbWfkc7bofNyULPQZwRLLuIvlRTFBvU1rsHE174UDQbe/nj2xVi/PXSb
	 0MCSgPKizXxvlnPsvBURtlETrQPEtP68Hx8f+nBCaHj7V3nq+7ytlDZj5xH4a9cLuCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6lF1yBqCpsET5bWZQFFaTI9lQ/2+4ViP2y2ajFQU09I=;
	b=5jrhKCtDIpnbECS3m8APC0CCIQ7zVS39rr0f55xJl/LKj0Pn8ktfAJK++5tDTyJjpEcV
	 xfagmOZ40itHj/hJIhZ0djyntdg+uxJEBulFo+pzGX2oo7EpAP1PeVXQEpYBk9zbIdYP7
	 W75OmIBqurqYo/P7ttQ6nBrRPRFN6qSNBoawSUeYScrvHL0prFbNAHowMxAoWRTEnF91g
	 K5hsDZdh4z+ZgscBecvaBF8S5YFbSiNXQu6M+2RRUB3x/070KS1K6qlYqcF5hVJu8WLCY
	 9Nl6OX5OoCXYLCHCiPyqDXwtUUUOO0VJUWy9CoWjpeY2uYsSGgiJ+CTQ0yABFUxaOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivlN4ASp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC563606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivlN4ASp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5943B1F000DA;
	Thu, 31 Dec 2026 04:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798690968;
	bh=6lF1yBqCpsET5bWZQFFaTI9lQ/2+4ViP2y2ajFQU09I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivlN4ASpHiFNPCvWDJiHrZmc+tmszKLWPSYnJprOTvRJ1VeBdQAWIG5/Dqh+sr2p7
	 HqFbsTO9vsIrhJp5Lm1Z7Lz+oWbG4pBJTMCsnvDNYzOcv8vByATuSCom25FFgDeG8r
	 CynycnbwQoDhVdAVj87onCGjEB7/x3w4CwfcvNMY0sY8jA4q/Y9LFsbClFyC1q5reL
	 PtwDmc++IRMGPzHTIhTsinGYObZBDFg0snUpg9CcsrFbLt1Ar8UcIt+RildyrCbB8c
	 gD8DWM8AhLbUgMESY5dBmaVxQvSG+pOPkgQnAXDmrP1rqumfmH8g/fGTpXiewupNZR
	 O5mUVlxHNAHgw==
Message-ID: <sashiko-outbox-293565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] USB: serial: fix port use-after-free and probe races
 on tty open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231041312.463943-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231041312.463943-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 04:22:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: serial: unlocked idr_replace() in
  usb_serial_port_publish()
- [Medium] usb: serial: usb_serial_port_publish() runs after
  tty_port_register_device()
--

commit c70b71f09fca8baac03e88923acf9e53f3621d84
Author: Yuanye Ma <yuanye.ma20@gmail.com>

USB: serial: fix port use-after-free and probe races on tty open

This commit switches serial_install() to tty_port_install() so tty->port
is set from the referenced port rather than driver->ports[], and defers
publishing the port pointer in serial_minors from allocate_minors() to
usb_serial_device_probe().

> diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
> index ea1fe5d1e4490..a956e9ebdd092 100644
> --- a/drivers/usb/serial/bus.c
> +++ b/drivers/usb/serial/bus.c
> @@ -57,6 +57,8 @@ static int usb_serial_device_probe(struct device *dev)
>  		goto err_port_remove;
>  	}
> =20
> +	usb_serial_port_publish(port);

[Severity: Medium]
Can publishing the port after tty_port_register_device() cause spurious
-ENODEV errors when userspace opens the new tty device?

tty_port_register_device() -> tty_register_device_attr() registers the
device, adds the character device, and emits KOBJ_ADD before returning.
A hotplug listener such as udev or ModemManager reacting to KOBJ_ADD can
open /dev/ttyUSB<minor> before usb_serial_port_publish() runs:

CPU0                                CPU1
usb_serial_device_probe()
  tty_port_register_device()
    tty_cdev_add()
    kobject_uevent(..., KOBJ_ADD)
                                    open(/dev/ttyUSB<minor>)
                                      serial_install()
                                        usb_serial_port_get_by_minor()
                                          -> NULL (-ENODEV)
  usb_serial_port_publish()

Moving usb_serial_port_publish() before tty_port_register_device() would
also need to unpublish the minor on the err_port_remove path and
synchronize driver->port_remove() against a racing open.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 8d5c98f37b70e..3bb145d248d56 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c

[ ... ]

> @@ -107,6 +113,21 @@ static int allocate_minors(struct usb_serial *serial=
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
> +{
> +	idr_replace(&serial_minors, port, port->minor);
> +}

[Severity: High]
Does calling idr_replace() on serial_minors without holding table_lock
race with concurrent allocate_minors() and release_minors() on other
USB serial devices?

idr_replace() calls __radix_tree_replace(), which requires the tree to be
write-locked across lookup and replacement and invokes delete_node() ->
radix_tree_shrink().  When another device allocates minor 64,
allocate_minors() extends the tree and can sleep in
radix_tree_node_alloc(GFP_KERNEL), allowing the unlocked shrink to free
the new root node underneath it:

CPU0                                CPU1
allocate_minors()
  mutex_lock(&table_lock)
  idr_alloc(&serial_minors, ...)
    radix_tree_extend()
      root->xa_head =3D P (count=3D1)
    radix_tree_node_alloc(GFP_KERNEL)
      (sleeps)
                                    usb_serial_port_publish()
                                      idr_replace(&serial_minors, ...)
                                        __radix_tree_replace()
                                          delete_node()
                                            radix_tree_shrink()
                                              root->xa_head =3D N0
                                              radix_tree_node_free(P)
    P->slots[1] =3D N1  <-- use-after-free

Without table_lock or rcu_read_lock(), the radix-tree traversal in
idr_replace() can also hit a use-after-free if a concurrent
release_minors() shrinks and RCU-frees an upper node.  In addition, if
radix_tree_tag_get() hits RADIX_TREE_RETRY during a concurrent update,
idr_replace() returns ERR_PTR(-ENOENT) without storing port, and because
the return value is ignored every open of that port fails with -ENODEV.

Serializing idr_replace() with table_lock avoids all of these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231041312.4639=
43-1-yuanye.ma20@gmail.com?part=3D1
