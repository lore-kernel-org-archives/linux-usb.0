Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412464;
	b=q3bEImVrWvuiFJGPggZ9Y5Nq+SmRyaOby/ybwUwC4kPG+bB7dLJTEQVbzlVKnaPQ52jD
	 S2H79wZ4BsULVku0TaMiXSZsLRgbUgTJyMVs14UbREp3Fg5Me221Jh6EeuFE+eV/DNp/K
	 csQze7HjgbZbekZR2lhI5c47qXDV33tYK5Zqfu6lFOB7Rq1drJFEfm9vGQbzwJPGiipn0
	 iUv+/z6E+ggFHRpYct0RR10i0dbouFmQ2bH5u2R1BK16s2NpEhYZ05cgZuy+c6RFWyWAB
	 jDQqIXOkTH6RFRLZFGv3mymiu2amtOCKC9xtW3fGtSrE4YrrPuBtxUbqm2AelestIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6EOTrqlml2Wjj4OOZ5zaWvHwKn/1TM7dFHedmquSzaA=;
	b=b0Zx8gwM1P61aiaP6R6rkelrbNxKjYtj7v7iMYVgko2JN+XfAXQXLglZhYi4zncc5lHA
	 9iSicINg9+Vg3fYU1jiHlrKEyqhUvkdBM1/Nhu6/8B9j3uK1nkfpAQTIehb8ozWoG36Iq
	 7uFWDcsg0parDwulq7AonhcVCfJtZRBdtdZBG8+O+a+0pEYeKjYEKKdnr0GzRbWHw3XII
	 v5zenZzP0Y92TfQTUZWbFK0EG8sqHqtvXqP0EQsq0KWCBsETizvw8gkODSfwZSdzQlQy1
	 qeAY1GZpPdG2lZVjUTTBB5H6RI/AT/gOBrxGKkESgKSL9S7CiSat9J3WYVBrY0Q+lvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuCaG0Lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BADA606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuCaG0Lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6E31F01565;
	Wed, 16 Dec 2026 09:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412464;
	bh=6EOTrqlml2Wjj4OOZ5zaWvHwKn/1TM7dFHedmquSzaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YuCaG0LbOV9b3F5+WgmwixnTOZtoZy2IhnoE1W8EmdSTXQOwxxhlbE3bLt5OL5AeU
	 rpmsl3jgjFynVqXAISacc2ttSd8V3mBv6WVJxlAGyGv2b4jj+NEDNtQ7//DsE+d731
	 oH7YVsRT1nH4GjYiMwDtM2N6U02yYwf5l9t7GwWdQWEsC1xihQid2jrJAMMfSEcPrZ
	 fpBNDlpl8HWr0LPx+5rhg+NzRqbEC93fpWiagkZlft8Oq2WwMRItZ/NLcb9KJuaAU5
	 nCb0ABWm1LIm7cgtMALe/j2Gvw3bSoTLihR7MD9h50UibZRPOm0qA0523vBjcAhFVJ
	 tEn6/S5GD3+yQ==
Message-ID: <sashiko-outbox-272632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/7] USB: serial: add stop and start callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-4-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-4-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:14:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: serial: serial_stop() and serial_start() lack
  disconnect/close guards
- [Low] usb: serial: document atomic tty->flow.lock context for stop()
  and start()
--

commit e9913c634d07301cea9807f2c094c26a832ed41a
Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>

USB: serial: add stop and start callbacks

This commit adds stop and start tty_operations callbacks to the USB serial
core and forwards them to optional stop and start callbacks in struct
usb_serial_driver.

> diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-ser=
ial.c
> index 4a19621f08ba2..73bb0cb0be6c4 100644
> --- a/drivers/usb/serial/usb-serial.c
> +++ b/drivers/usb/serial/usb-serial.c
> @@ -429,6 +429,22 @@ static void serial_unthrottle(struct tty_struct *tty)
>  		port->serial->type->unthrottle(tty);
>  }
> =20
> +static void serial_stop(struct tty_struct *tty)
> +{
> +	struct usb_serial_port *port =3D tty->driver_data;
> +
> +	if (port->serial->type->stop)
> +		port->serial->type->stop(tty);
> +}
> +
> +static void serial_start(struct tty_struct *tty)
> +{
> +	struct usb_serial_port *port =3D tty->driver_data;
> +
> +	if (port->serial->type->start)
> +		port->serial->type->start(tty);
> +}
> +
>  static int serial_get_serial(struct tty_struct *tty, struct serial_struc=
t *ss)
>  {
>  	struct usb_serial_port *port =3D tty->driver_data;

[Severity: High]
Can serial_stop() and serial_start() invoke subdriver callbacks after the
port has been closed or disconnected, causing a use-after-free or NULL
pointer dereference on port private data?

During final close, tty_port_close() shuts down the port and clears
port->tty before tty_release_struct() tears down the line discipline and
cancels port->buf.work.  A concurrent flush_to_ldisc() worker handling
IXON flow-control characters still sees an active line discipline.

If usb_serial_disconnect() runs in that window, tty_port_tty_vhangup()
sees port->tty =3D=3D NULL and skips tty_vhangup().  It then calls
device_del(&port->dev), which runs port_remove() and
device_unbind_cleanup() to free and clear port private data:

CPU0 (close / disconnect)            CPU1 (flush_to_ldisc)
tty_release() -> tty_port_close()
  tty_port_shutdown()
  tty_port_tty_set(port, NULL)
                                     flush_to_ldisc()
                                       ...
                                       stop_tty() -> serial_stop()
usb_serial_disconnect()
  tty_port_tty_vhangup() /* no-op */
  device_del(&port->dev)
    port_remove()
    device_unbind_cleanup()
                                         type->stop(tty) <-- use-after-free

Because serial_stop() and serial_start() run under tty->flow.lock with
IRQs disabled, they cannot take disc_mutex or tport->mutex and need a
non-sleeping guard synchronized with port shutdown and disconnect.

[ ... ]

> diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
> index 5866f19d3c7b8..633bdde530c5f 100644
> --- a/include/linux/usb/serial.h
> +++ b/include/linux/usb/serial.h
> @@ -285,6 +285,8 @@ struct usb_serial_driver {
>  	bool (*tx_empty)(struct usb_serial_port *port);
>  	void (*throttle)(struct tty_struct *tty);
>  	void (*unthrottle)(struct tty_struct *tty);
> +	void (*stop)(struct tty_struct *tty);
> +	void (*start)(struct tty_struct *tty);
>  	int  (*tiocmget)(struct tty_struct *tty);
>  	int  (*tiocmset)(struct tty_struct *tty,
>  			 unsigned int set, unsigned int clear);

[Severity: Low]
Should these callbacks document that they are called with tty->flow.lock
held and IRQs disabled?

The adjacent throttle and unthrottle callbacks run in sleepable context
and routinely perform synchronous USB control transfers.  By contrast,
stop and start are invoked from __stop_tty() and __start_tty() in atomic
context and must not sleep.

Other atomic callbacks in struct usb_serial_driver, such as write_ready
and write_rollback, document their locking requirements with a comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com?part=3D3
