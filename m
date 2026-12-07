Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645276;
	b=v3zgSNHbEnZbBdkmkYquQvVKmn/GHNVEMThXi1DfFzFwX3v4hd9YkWz5OkIzxNBwYQOH
	 jtFf3lwcqY9T5sRfff77UQWh3bhbCkPGZ8yZlE7RKZgUimZcISgMRO0sXNVqFGPGLdVds
	 6eeKf+nld/uy2pjrHQ/LtxHleqV+7O/AHMfCG10AnZgpzwDIzb0XbTWmpHKwIF3/pGeCS
	 WJ1Vh4je21dGjOP6zGEMWVN9ENCD2VV45t+X8TbdGf8Ji1HiUwrFexDsoUXmbZ8SoOgza
	 yqAYS0xu2UvoGbl8F69tltKEKq52VcUbDdcVGCsdImXnqlh4TG5m89CV1P8NYxUWYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QgWBKJ8PQ8gqmujH8CxPjxsmaMK0VHq2+zwtn6GNW1o=;
	b=Yp2TnT9mtdTT3sQPvhHhFlhyje53t1u1kvRbeSk8SL20+apdo1J8xSCvyTVsDzjluVNr
	 hwjW9Kf1YRhIaVwM+YYnPjKSIwUe35+4RTX5AaHzQz4nPMunyQTFUd8zI1yO78kyAxuQZ
	 oDJL0UG7dBQREihlGjmdOlFjfJDSxiNy6HFt1z9uAeSSAstV8ZhpNJsvO7x68FFXYMGvN
	 HO5xW9WHAHfsdFe9GqH0Gcq5U/4FvHdZR3JmYN/F5E6gqnrVJv9Kk0+74Dzfjv6vUKk9T
	 a0QgDV78mqBsZxXZ5R/BMB4dgsUxjnuYm7ibrihUnC9fPW0j02bmexgoAtdpJrKVnSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaJheGum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D9A606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaJheGum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612D01F00936;
	Mon,  7 Dec 2026 12:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645276;
	bh=QgWBKJ8PQ8gqmujH8CxPjxsmaMK0VHq2+zwtn6GNW1o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NaJheGumewf+ROE8Vmdqkze7TwVzsFukypfbTk3YZH4jVXMbhc4tqPDmYd1Y1APFr
	 luiOagCvmOevEz4LPtUCwp2Pl38WOeE122I2tM1ZL7Ec6nsLxes9n857LLnJ1FDnU0
	 xSdq0B4yEJMyWR6MNTCakc6hNb7Xm+LVpsTZXJD2fWTXvqJAb3urvSq1hWcXO/Hidj
	 qgBVPNUR/RvqSaVnI59AL9YHDaZeEU+lDXt6GSHDV+HqjYgaSerDkYlrPSjlqWFngO
	 34DRuTznkYCzvPuaiZHJ1fIKF5QCbmiWDmfNNVfQNNY2/CM3G98H5QfqevlzBqrOjn
	 anrmrTEbm4aEA==
Message-ID: <sashiko-outbox-253985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at
 1.5 Mbps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charles Yeh" <charlesyeh522@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261207115609.384-1-charlesyeh522@gmail.com>
References: <20261207115609.384-1-charlesyeh522@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:07:56 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] USB: serial: pl2303: B0 clears bulk_out_60 in
  pl2303_encode_baud_rate()
- [Medium] USB: serial: pl2303: bulk_out_60 updated before
  pl2303_set_line_request()
- [Medium] USB: serial: pl2303: 60-byte URB clamp degrades 1.5 Mbps TX
  throughput
- [Low] USB: serial: pl2303: accidental executable mode change on
  pl2303.c
- [Low] USB: serial: pl2303: inaccurate commit message and missing
  workaround rationale
--

commit 49900a85ba3d31d814efeedba04d7702cda91ec8
Author: Charles Yeh <charlesyeh522@gmail.com>

> USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
>
> Prolific PL2303 HXN devices use USB 1.1 with a bulk-out packet
> size of 64 bytes.
>
> When the baud rate is configured to 1.5 Mbps, the bulk-out
> transfer size needs to be limited to 60 bytes instead of the
> original 64 bytes.
>
> Add a per-port flag to identify TYPE_HXN devices operating at
> 1500000 baud and implement a custom prepare_write_buffer callback
> to limit the bulk-out transfer size to 60 bytes.
>
> For all other baud rates, retain the original 64-byte bulk-out
> packet size. The change does not affect other PL2303 device types.
>
> Signed-off-by: Charles Yeh <charlesyeh522@gmail.com>

[Severity: Low]
Is the commit message accurate about the transfer size, USB version, and
reason for this workaround?

pl2303_device sets bulk_out_size to 256, which setup_port_bulk_out() uses
instead of the 64-byte endpoint wMaxPacketSize, so unaffected baud rates
submit 256-byte URBs rather than 64-byte transfers.  In addition,
pl2303_detect_type() only matches TYPE_HXN under bcdUSB 0x200 (USB 2.0
full-speed), not USB 1.1.

The message also does not explain what hardware or firmware failure
requires the 60-byte cap, or why only 1500000 baud is affected when
TYPE_HXN supports up to 12 Mbps.

> diff --git a/drivers/usb/serial/pl2303.c b/drivers/usb/serial/pl2303.c
> old mode 100644
> new mode 100755
> index bf42a545c20f2..903439d0e8bd6
> --- a/drivers/usb/serial/pl2303.c
> +++ b/drivers/usb/serial/pl2303.c

[Severity: Low]
This patch unintentionally changes drivers/usb/serial/pl2303.c from mode
100644 to 100755.  C source files should keep mode 100644.

[ ... ]

> @@ -794,11 +797,17 @@ static void pl2303_encode_baud_rate(struct tty_stru=
ct *tty,
>  {
>  	struct usb_serial *serial =3D port->serial;
>  	struct pl2303_serial_private *spriv =3D usb_get_serial_data(serial);
> +	struct pl2303_private *priv =3D usb_get_serial_port_data(port);
>  	speed_t	baud_sup;
>  	speed_t baud;
> =20
>  	baud =3D tty_get_baud_rate(tty);
>  	dev_dbg(&port->dev, "baud requested =3D %u\n", baud);
> +
> +	WRITE_ONCE(priv->bulk_out_60,
> +		   spriv->type =3D=3D &pl2303_type_data[TYPE_HXN] &&
> +		   baud =3D=3D 1500000);
> +
>  	if (!baud)
>  		return;

[Severity: Medium]
Can setting B0 clear priv->bulk_out_60 while the device stays at 1500000
baud?

When userspace configures B0 to drop DTR/RTS on a TYPE_HXN port already
running at 1500000 baud, pl2303_set_termios() reads the active 1500000
baud rate via pl2303_get_line_request() and leaves buf[0..3] unchanged
because pl2303_encode_baud_rate() returns early on !baud.  Updating
priv->bulk_out_60 before that early return clears the flag even though the
hardware stays at 1500000 baud, so draining or subsequent writes bypass
the 60-byte cap.

[Severity: Medium]
Can updating priv->bulk_out_60 before pl2303_set_line_request() race with
concurrent writes or leave the flag out of sync on error?

pl2303_set_termios() calls pl2303_encode_baud_rate() before issuing the
blocking USB control transfer in pl2303_set_line_request().  Because
serial_write() and usb_serial_generic_write_bulk_callback() do not hold
tport->mutex or tty->termios_rwsem, switching away from 1500000 baud can
allow 256-byte URBs while the device is still clocked at 1500000 baud:

CPU0                              CPU1
pl2303_set_termios()
  pl2303_encode_baud_rate()
    priv->bulk_out_60 =3D false
                                  serial_write()
                                    ...
                                    pl2303_prepare_write_buffer()
                                      READ_ONCE(bulk_out_60)
                                        <-- 256-byte URB at 1.5 Mbps
  pl2303_set_line_request()

If pl2303_set_line_request() fails, pl2303_set_termios() skips updating
priv->line_settings, but priv->bulk_out_60 is not rolled back and stays
out of sync with the hardware.  Enabling priv->bulk_out_60 before
pl2303_set_line_request() (with rollback on failure) when entering 1500000
baud, and clearing it only after pl2303_set_line_request() succeeds when
leaving 1500000 baud, would avoid both issues.

[ ... ]

> @@ -1362,6 +1371,18 @@ static void pl2303_process_read_urb(struct urb *ur=
b)
>  	tty_flip_buffer_push(&port->port);
>  }
> =20
> +/* write URB to 60 bytes for the affected HXN/1500000-baud port. */
> +static int pl2303_prepare_write_buffer(struct usb_serial_port *port,
> +				       void *dest, size_t size)
> +{
> +	struct pl2303_private *priv =3D usb_get_serial_port_data(port);
> +
> +	if (READ_ONCE(priv->bulk_out_60))
> +		size =3D min_t(size_t, size, 60);
> +
> +	return kfifo_out_locked(&port->write_fifo, dest, size, &port->lock);
> +}
> +
>  static struct usb_serial_driver pl2303_device =3D {
>  	.driver =3D {
>  		.name =3D		"pl2303",
> @@ -1372,6 +1393,7 @@ static struct usb_serial_driver pl2303_device =3D {
>  	.num_interrupt_in =3D	0,	/* see pl2303_calc_num_ports */
>  	.bulk_in_size =3D		256,
>  	.bulk_out_size =3D	256,
> +	.prepare_write_buffer =3D	pl2303_prepare_write_buffer,

[Severity: Medium]
Does clamping each bulk-out URB to 60 bytes degrade 1.5 Mbps TX throughput
and increase URB overhead?

With bulk_out_size set to 256 and two write_urbs[2], the driver normally
keeps up to 512 bytes in flight.  Limiting each URB to 60 bytes reduces
in-flight TX buffering to 120 bytes (less than one 1 ms USB full-speed
frame of 150 bytes at 1.5 Mbps) and multiplies URB submission and
completion rate more than fourfold.  As commit 3efeaff62982 ("USB: pl2303:
increase the bulk-out buffer size to 256 byte") showed, 64-byte bulk-out
URBs throttled TX throughput and raised CPU usage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115609.384-=
1-charlesyeh522@gmail.com?part=3D1
