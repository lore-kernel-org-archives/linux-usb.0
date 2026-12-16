Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412630;
	b=MfZ5f+kybo3/dM30JVLBs6fDdxh3/o5eTx1GAzaau2cc5emnUuZU/6z95UhpWj36TB/9
	 zJa6xcWxfrvz0WbA+OSFngBWmxeqv+7puWvuz0O6gfBQi7VgQErmg2obhGjiIegyYLmYY
	 ngDs2VTGdTXMsy2h+O2W5zVxGHZC5KGJDBpF7uHRXN68EQf8+nNev2p8gpUIRNzHkvTrZ
	 L59wSLVYHIx6Jec9FSGcJSFbOSXU0DE/LhMGWYKe1qM6IIZPn06A+qQ4F4yo6apzmxGgE
	 fv+68T7n1hOhbS8d+H8XoXbYm78rkOzsAYsJl/SJohP+J61s7O+vL0+jWdhVlu3LvWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B/u2SLSOGzPoXiDFYb9k5fXpqY5r+4rS5/7xUaqPqkg=;
	b=O5umpvCeh+HsOdnmX2FCUjiKVBxGis+uMnl4MOectVswuX+czmVgvIH2IcMj2fYGIKHH
	 bU1C1twAuwlN3V19U+ufc+6k0N1KW4JdsFQkUKM1OdiEwR5gnkYYwDVGk9WNReXFoQguy
	 jYC2WnA1GbZfH87lgA/0kMAq0UEegcVax4tcqFQRqDWKENEEVw0lmw62VUfjxIgSDBuYI
	 qZQoaRMM5bpJ6YTZ9ozfzEC2CNNoiMzqCCQnZ9YKd9Dm87V860+hFO6pMmo+4tF14IVZp
	 CPnGCvy/5PoHeZUpm41ralbbp6JvQAeEsZ1X/l0mh575san8w0jJdWudC1O7O/WNS8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXFounY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F464606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXFounY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502481F00936;
	Wed, 16 Dec 2026 09:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412630;
	bh=B/u2SLSOGzPoXiDFYb9k5fXpqY5r+4rS5/7xUaqPqkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cXFounY337Iwc5yXqSxbcE/17lYa/3bbHY0iXDFzRqGCb4iN3miVJhC3QuXBG9t0F
	 7ngruHbVjVDQBwQmG0L0CbU37owrMlO1hJ75fNy2Nsw6tVigDZ4VcdsawHIiPSbAqS
	 FXRy3TN/cO9nMt7kKZ7ru/gP/TRxk9wG5dCLplphSZWN2MJ6x7vQ9SmgZjry6qCZPF
	 5O+DGElPeo8VAnJFoKB47ac1T/KT1BVBinKGNc9ZOilwCMMzPs3jC4P07JyDNU3+1K
	 VOs7ghGaFaQtsjcflLiq+epXN0W0BmzMV15eOEc6IIvUdKBN+1LnjWiDVG8dTvLxbz
	 +xuvUuae+N8UQ==
Message-ID: <sashiko-outbox-272635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] USB: serial: mxuport: handle output flow control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Crescent Hsieh" <crescentcy.hsieh@moxa.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216170013.11132-5-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-5-crescentcy.hsieh@moxa.com>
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
Date: Wed, 16 Dec 2026 09:17:09 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] USB: serial: mxuport: mxport NULL deref/UAF on /dev/console
  disconnect
- [Medium] USB: serial: mxuport: mxuport_start() submits URBs without
  initialized check
- [Medium] USB: serial: mxuport: stop/start without send_xchar breaks
  TCIOFF/TCION
- [Medium] USB: serial: mxuport: mxuport_open() desyncs hold_reason on
  tty_reopen()
- [Medium] USB: serial: mxuport: console close leaves
  MX_WAIT_FOR_START_TX wedged
- [Medium] USB: serial: mxuport: mxuport_start() submits URBs after port
  close
--

commit 6a559c891b1779ade5b1d8a8eb3a2527890131c7
Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>

USB: serial: mxuport: handle output flow control

This commit implements the USB serial stop and start callbacks for
mxuport, recording tty output flow-control stop state in hold_reason
and clearing it in mxuport_open().

> diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
> index 8191d49bde24e..fabf3ac2cafcb 100644
> --- a/drivers/usb/serial/mxuport.c
> +++ b/drivers/usb/serial/mxuport.c
> @@ -265,7 +265,32 @@ static bool mxuport_write_ready(struct usb_serial_po=
rt *port)
>  {
>  	struct mxuport_port *mxport =3D usb_get_serial_port_data(port);
> =20
> -	return !(mxport->hold_reason & MX_WAIT_FOR_SEND_NEXT);
> +	return !(mxport->hold_reason & (MX_WAIT_FOR_START_TX |
> +					MX_WAIT_FOR_SEND_NEXT));
> +}
> +
> +static void mxuport_stop(struct tty_struct *tty)
> +{
> +	struct usb_serial_port *port =3D tty->driver_data;
> +	struct mxuport_port *mxport =3D usb_get_serial_port_data(port);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	mxport->hold_reason |=3D MX_WAIT_FOR_START_TX;
> +	spin_unlock_irqrestore(&port->lock, flags);
> +}

[Severity: High]
Can mxuport_stop() and mxuport_start() dereference a NULL or freed mxport
pointer after a USB serial console disconnect?

mxuport_port_probe() allocates mxport with devm_kzalloc_obj(&port->dev, ...)
and stores it in port->dev.driver_data.  When an mxuport console device is
disconnected while /dev/console is open, __tty_hangup() keeps console_fops,
re-initializes N_TTY, and skips tty->ops->hangup().

usb_serial_disconnect() then calls device_del(&port->dev), freeing mxport
and clearing port->dev.driver_data to NULL while the open tty keeps port
alive.

A subsequent TCXONC ioctl on /dev/console reaches mxuport_stop() or
mxuport_start() and dereferences mxport->hold_reason, causing a NULL pointer
dereference, or a use-after-free if racing with device_del().

> +
> +static void mxuport_start(struct tty_struct *tty)
> +{
> +	struct usb_serial_port *port =3D tty->driver_data;
> +	struct mxuport_port *mxport =3D usb_get_serial_port_data(port);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	mxport->hold_reason &=3D ~MX_WAIT_FOR_START_TX;
> +	spin_unlock_irqrestore(&port->lock, flags);
> +
> +	usb_serial_generic_write_start(port, GFP_ATOMIC);
>  }

[Severity: Medium]
Should mxuport_start() check tty_port_initialized(&port->port) before
calling usb_serial_generic_write_start(), as mxuport_resume() and
mxuport_process_read_urb_demux_event() do?

CPU0                                CPU1
tty_port_close()
  tty_port_close_start()
    tty_ldisc_flush()
                                    mxuport_process_read_urb_data()
                                      tty_flip_buffer_push() (XON)
  tty_port_shutdown()
    tty_port_set_initialized(...)
    serial_port_shutdown()
      mxuport_close()
      usb_autopm_put_interface()
                                    flush_to_ldisc()
                                      start_tty()
                                        mxuport_start()
                                          usb_serial_generic_write_start()
                                            <-- submits URB on closed port

If an XON arrives after tty_ldisc_flush() and before tty_port_shutdown()
clears TTY_PORT_INITIALIZED, flush_to_ldisc() can invoke mxuport_start()
after serial_port_shutdown() has closed the port and released runtime PM,
submitting bulk-out URBs on a shut-down or autosuspending port.

[Severity: Medium]
Can mxuport_start() still submit bulk-out URBs from port->write_fifo after
hardware close and runtime PM release?

Even while tty->closing is set, n_tty_receive_char_closing() still processes
XON and IXANY bytes via port->itty because the line discipline is not torn
down until tty_release_struct().

Since mxuport_close() sends RQ_VENDOR_SET_OPEN=3D0 without flushing
port->write_fifo and serial_port_shutdown() drops runtime PM, a late
start_tty() can submit URBs to a closed port whose URBs may already be
poisoned by autosuspend.

[ ... ]

> @@ -1474,7 +1499,7 @@ static int mxuport_open(struct tty_struct *tty, str=
uct usb_serial_port *port)
> =20
>  	spin_lock_irqsave(&port->lock, flags);
>  	mxport->sent_payload =3D 0;
> -	mxport->hold_reason &=3D ~MX_WAIT_FOR_SEND_NEXT;
> +	mxport->hold_reason &=3D ~(MX_WAIT_FOR_START_TX | MX_WAIT_FOR_SEND_NEXT=
);
>  	spin_unlock_irqrestore(&port->lock, flags);

[Severity: Medium]
Does unconditionally clearing MX_WAIT_FOR_START_TX here desynchronize
hold_reason from tty->flow.stopped on tty_reopen()?

If a port is hung up while an old hung-up file descriptor keeps
tty->count > 0, tty_reopen() reuses the existing tty_struct with
tty->flow.stopped still true.  Clearing MX_WAIT_FOR_START_TX in
mxuport_open() lets writes transmit while the tty is stopped.

Subsequent stop_tty() or TCOOFF calls then return early in __stop_tty()
because tty->flow.stopped is already true, breaking output flow control
until start_tty() clears it.  Syncing MX_WAIT_FOR_START_TX with
tty->flow.stopped under tty->flow.lock when tty is non-NULL would fix this.

[Severity: Medium]
Does relying on mxuport_open() to clear MX_WAIT_FOR_START_TX leave a USB
serial console port permanently wedged if closed while stopped?

When a port is registered as a console, tty_port_shutdown_locked() returns
early on close without clearing TTY_PORT_INITIALIZED or calling
mxuport_close(), and nothing calls start_tty().  If userspace stops output
with TCOOFF or XOFF and closes the tty, MX_WAIT_FOR_START_TX remains set.

All later usb_console_write() calls stay blocked in mxuport_write_ready().
Reopening the tty does not recover it either: tty_port_open() skips
mxuport_open() while TTY_PORT_INITIALIZED is set, and the new tty_struct has
tty->flow.stopped false so start_tty() is a no-op.

[ ... ]

> @@ -1573,6 +1598,8 @@ static struct usb_serial_driver mxuport_device =3D {
>  	.get_icount		=3D usb_serial_generic_get_icount,
>  	.throttle		=3D mxuport_throttle,
>  	.unthrottle		=3D mxuport_unthrottle,
> +	.stop			=3D mxuport_stop,
> +	.start			=3D mxuport_start,
>  	.tiocmget		=3D mxuport_tiocmget,
>  	.tiocmset		=3D mxuport_tiocmset,
>  	.dtr_rts		=3D mxuport_dtr_rts,

[Severity: Medium]
Does wiring .stop and .start without .send_xchar in serial_ops break
tcflow() TCIOFF and TCION?

Without .send_xchar, tty_send_xchar() falls back to start_tty(),
tty->ops->write(), and stop_tty().  Under TCOOFF, __start_tty() returns
early while tty->flow.tco_stopped is true, leaving MX_WAIT_FOR_START_TX set
so the flow-control byte sits stuck in port->write_fifo.

When output is stopped by XOFF with queued data in port->write_fifo,
start_tty() calls mxuport_start() before the write, flushing stopped regular
output ahead of the flow-control character and potentially trapping the
xchar behind MX_WAIT_FOR_SEND_NEXT once stop_tty() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216170013.1113=
2-1-crescentcy.hsieh@moxa.com?part=3D4
