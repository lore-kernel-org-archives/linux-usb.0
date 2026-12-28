Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484054;
	b=SuPpJ+rcS4hgvF3a/CD4Q2XPk9TG/cvPKbK32gGZgM7jnZO1fuNQ7NfeVYqhaOI+mMZo
	 bU3gLEAw9BsPTpkKIF8/P3JgzSOcd5FCdKifGYnlRp4We/ikJnL+U7pUa0h+jhHmYHuE/
	 qjfPUxBnq97Sl9WPPnLPRRDcyQmURJYU3bebkdyxigSS+8TNR3PiBxjyAPIvjHd5fnYvj
	 NgvW3LSljbNpgT3rXaqePnMeDCS9wW0meDENgSvXtXnIVkciEp2Hp8JKEvlsOJ7Vm3gfD
	 Bilb5gMRWxPSE+TqlAY3tsJsu1FliwRe84mXnmwt/RW38fc7fjjzAcmF/KrXGTdP5AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=apiQY2e0EPtxRcWGKCuBsnxdUl5J7nXHj67i/9ybanE=;
	b=xVx03SekJ0Tr5XOVpJyXcib33SGRcR3DVuU17mJrNvdj88b0YrmHQLuD9iR0qF4LCTUB
	 XtEQi4/JTjnleOv5HfmDu/IToY50d0ZK4V0LRVc4rlwoEZQ8h7k7VyOqrQQHse/iQ8FCF
	 l352XrNvXTkh8lHCo6gYe3ymU8b7Ghd8xFfRtLpntj7uOb+1xYYCyapO7KJiu9inUV8qs
	 0LRmIZ2MPhv6halaIq0HBKcn2xyC3K+43M4vt60PtvOVNT1UATmUd1anyT3TPJUOb4OjS
	 Oibo+N5BD7s0H89Aqw7NloKPHXQEURFVcb0BM5L+ucCJW0Wy7hDGwlRDiwuf0uNmLiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu1BCykZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C832606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eu1BCykZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463CD1F000D9;
	Mon, 28 Dec 2026 18:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484054;
	bh=apiQY2e0EPtxRcWGKCuBsnxdUl5J7nXHj67i/9ybanE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eu1BCykZ7nEDIHK+El61Je47ehXVHEwl9pmRSqFcARKUQDHNSXasi3wXBXC7kLEt/
	 yyHMvQkcqfZ5rhx0lsu6S0qTiX5oal4h8CJvulDFUF43tuGCjbtcoP6UVRLJY3TnfQ
	 oOFWz2k3e/L/krFVO/WTuAKlALYGvF6vsre3SAuy7Nr6KOETyZgsolxxH1gm9nBz9p
	 8ES7GdUzEUWKBTqwdk+ObTbJifilnLTJ4dYz+xJKtCydaSmLenweMKRqXPIcWridSn
	 gAnmuf/Sl1x3w15YhqnVT31wA2nVJiifVGG9zbxVdZ6c90jcCj3MJMGhIvaQQa4SKk
	 DNQCoGqwvMw9g==
Message-ID: <sashiko-outbox-290721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] USB: serial: xr: cache UART settings for
 reset-resume
Reply-To: sashiko-reviews@lists.linux.dev
To: Roxy.li <lee.lockhey@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228184031.1527560-2-lee.lockhey@gmail.com>
References: <20261228184031.1527560-1-lee.lockhey@gmail.com>
 <20261228184031.1527560-2-lee.lockhey@gmail.com>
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
Date: Mon, 28 Dec 2026 18:54:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: serial: xr: xr_close() clears cached tx_break without
  clearing hardware
- [Low] usb: serial: xr: xr_set_flow_mode() leaves flow/gpio cache stale
  on read error
--

commit b9544bb5668680e9d6a198848a89c376adf425fe
Author: Roxy.li <liluoxi.llx@alibaba-inc.com>

USB: serial: xr: cache UART settings for reset-resume

This commit caches UART line settings, flow control, GPIO mode, modem
control outputs, and break state in struct xr_data so they can be
restored after a USB reset.  It also serializes modem control register
updates with a new mutex.

> diff --git a/drivers/usb/serial/xr_serial.c b/drivers/usb/serial/xr_seria=
l.c
> index c08f4aa14a3d9..1d5fc72ff1fe1 100644
> --- a/drivers/usb/serial/xr_serial.c
> +++ b/drivers/usb/serial/xr_serial.c

[ ... ]

>  static void xr_set_flow_mode(struct tty_struct *tty,
>  		             struct usb_serial_port *port,
>  		             const struct ktermios *old_termios)
>  {
>  	struct xr_data *data =3D usb_get_serial_port_data(port);
>  	const struct xr_type *type =3D data->type;
> -	u16 flow, gpio_mode;
> +	u16 gpio_mode;
>  	bool rs485_enabled;
>  	int ret;
> =20
> @@ -662,23 +718,19 @@ static void xr_set_flow_mode(struct tty_struct *tty,
>  	if (C_CRTSCTS(tty) && C_BAUD(tty) !=3D B0 && !rs485_enabled) {
>  		dev_dbg(&port->dev, "Enabling hardware flow ctrl\n");
>  		gpio_mode |=3D XR_GPIO_MODE_SEL_RTS_CTS;
> -		flow =3D XR_UART_FLOW_MODE_HW;
> +		data->flow =3D XR_UART_FLOW_MODE_HW;
>  	} else if (I_IXON(tty)) {
> -		u8 start_char =3D START_CHAR(tty);
> -		u8 stop_char =3D STOP_CHAR(tty);
> -
>  		dev_dbg(&port->dev, "Enabling sw flow ctrl\n");
> -		flow =3D XR_UART_FLOW_MODE_SW;
> -
> -		xr_set_reg_uart(port, type->xon_char, start_char);
> -		xr_set_reg_uart(port, type->xoff_char, stop_char);
> +		data->flow =3D XR_UART_FLOW_MODE_SW;
> +		data->xon =3D START_CHAR(tty);
> +		data->xoff =3D STOP_CHAR(tty);
>  	} else {
>  		dev_dbg(&port->dev, "Disabling flow ctrl\n");
> -		flow =3D XR_UART_FLOW_MODE_NONE;
> +		data->flow =3D XR_UART_FLOW_MODE_NONE;
>  	}
> =20
> -	xr_set_reg_uart(port, type->flow_control, flow);
> -	xr_set_reg_uart(port, type->gpio_mode, gpio_mode);
> +	data->gpio_mode =3D gpio_mode;
> +	xr_write_flow_mode(port);

[Severity: Low]
Can xr_set_flow_mode() leave data->flow, data->xon, data->xoff and
data->gpio_mode stale if the leading xr_get_reg_uart() of
type->gpio_mode fails?

If that read fails transiently during xr_set_termios() or
xr_set_rs485_config(), the early return skips updating the cached flow
and GPIO mode fields, so a later reset-resume would restore stale
flow-control and RS-485 settings.

Since xr_port_probe() initializes all persistent bits of
data->gpio_mode and no other path modifies type->gpio_mode, starting
from gpio_mode =3D data->gpio_mode avoids both the stale cache and an
extra USB control transfer.

[ ... ]

> @@ -939,9 +996,12 @@ static int xr_open(struct tty_struct *tty, struct us=
b_serial_port *port)
> =20
>  static void xr_close(struct usb_serial_port *port)
>  {
> +	struct xr_data *data =3D usb_get_serial_port_data(port);
> +
>  	usb_serial_generic_close(port);
> =20
>  	xr_uart_disable(port);
> +	data->tx_break =3D 0;
>  }

[Severity: Medium]
Does xr_close() desynchronize data->tx_break from hardware by zeroing
the cache without clearing type->tx_break?

Userspace can assert break with TIOCSBRK and close the port without
TIOCCBRK; the TTY core never clears break on close.  Since neither
xr_uart_disable() nor xr_open() clears type->tx_break, TX stays stuck
in break across reopen while data->tx_break is 0.

Clearing type->tx_break in hardware before zeroing data->tx_break in
xr_close() would keep the hardware and cached state in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228184031.1527=
560-1-lee.lockhey@gmail.com?part=3D1
