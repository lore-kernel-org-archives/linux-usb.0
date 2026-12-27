Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377791;
	b=Ifo4RcBhnhURlMdZ8oK3rK2PqVg1hgYT2rw0DK6SvhO4d9vBw6hIyR2H6+sWPBrbT/HO
	 uQMVWiYesJFJBwSuzCl4PWe7C4cIhPlfpGIHdOmLUK7M2GBmgWg3pY45G7xPhF5K38SSK
	 DPLZPQr3MEUZ7bcHxa7NqQnL3Cyel3yXnqUd/WNejNkuNAJVMqkOfYFuWrjI6tINFQWSZ
	 geksYy1dfpxwnZN5csPMCfWTeBLeAxH6xN6PN0EL7NUcOdUMRX9HYDGD2dnoMcJk8mYa+
	 HV0U5Noq6ioeFGSkf0cVh8p/F7ns3YQ0cp5+Zatxo0/Oq28KumpOGiUUYg+jzxWUVPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1YpqRFjHwuk64sfrWNbDgbPr6C/9U4ns8NCYvrobClg=;
	b=Bp6hheG5Cexl6fM9OFy8UB45jtK0Ma8qv+/mqYk2aAGmWWhj0KGcMwRx4bHfkfRF1+Py
	 l6JcgCk/H+1y2nARYRssoPIOrXZxR+WUTOP/F8+IKEhiFIv0iuAx9Fiv90+Cm3DDi5L7w
	 2q+u6iZ44imuOIGsk65ssEW7bIvDl1Rn+9AL1r0mR2o2RjsCfoUzeWy1alxVcBf0fMxGJ
	 s1sxKENZhlb54X/KTC7dosY2rizODigAfc54DfdbQvdM5vYNU+zt8UY7KfEZXYVv7ox3X
	 vGleYEQmPIOihYvpxVkgXWdE6e4pTBmLBIrCAAGiE6RGiIbDnVlZ4rySImgvT78ixwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqmP5oVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3311A606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 13:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqmP5oVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAB7A1F000DA;
	Sun, 27 Dec 2026 13:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798377790;
	bh=1YpqRFjHwuk64sfrWNbDgbPr6C/9U4ns8NCYvrobClg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqmP5oVuO3W7TjNrPSu5FrkH6rx9l/GJIYej+9jSA8XP0o9lmq5SCnjEzGtfBZJP/
	 KwPuGWRssQgByIrxechrraKSvN0abKEQnsGJcwbsKb9Z15RRXmuD3HtYm8DX0fVI91
	 LyX1gFYmSTfzKS7n3WemN5mRkaTt5mAzQBeS8a/nj5AspVY7aivv1aJfLSIdHTxEnB
	 3Ey3HzaZLP0TCGC1qve/nKx7KrJ23wmCNGyIzhNdKELj2qHoN0X89qC7nZpQqTzq4I
	 FxmdgLojDLRNl/C8z4h/CHhZpjv3dSehe/Hsm/xB25Sxhbvd/LuJuNXr+4P+mOkI1W
	 7Dsmd+nbrzFmg==
Message-ID: <sashiko-outbox-289588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: serial: kobil_sct: serialize interrupt OUT
 writes asynchronously
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179837705111.4844.8443341294002002759@gmail.com>
References: <179837705111.4844.8443341294002002759@gmail.com>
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
Date: Sun, 27 Dec 2026 13:23:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] USB: serial: kobil_sct: missing chars_in_buffer breaks drain
  and drops writes
- [Medium] USB: serial: kobil_sct: missing suspend leaves write_work
  active on suspend
- [Medium] USB: serial: kobil_sct: UAF on usb_serial_port via softint on
  console unplug
--

commit 757cf46b7ea8358d441f946d78ea5ebff3add25e
Author: Taiqi Ding <yinshibai114@gmail.com>

USB: serial: kobil_sct: serialize interrupt OUT writes asynchronously

This commit replaces the synchronous msleep() write loop in kobil_write()
with a delayed_work state machine serialized by port->lock, and adds
teardown synchronization in kobil_close() and kobil_port_remove().

> diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sc=
t.c
> index 4a622cf8e6aed..1cb6a1a362b47 100644
> --- a/drivers/usb/serial/kobil_sct.c
> +++ b/drivers/usb/serial/kobil_sct.c

[ ... ]

> +static void kobil_finish_write(struct usb_serial_port *port,
> +			       struct kobil_private *priv, bool restart_read)
> +{
> +	unsigned long flags;
> +	int result;
> +
> +	if (restart_read) {
> +		result =3D usb_submit_urb(port->interrupt_in_urb, GFP_NOIO);
> +		dev_dbg(&port->dev, "%s - Send read URB returns: %i\n",
> +			__func__, result);
> +	}
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	priv->filled =3D 0;
> +	priv->cur_pos =3D 0;
> +	priv->write_busy =3D false;
> +	spin_unlock_irqrestore(&port->lock, flags);
> +
> +	usb_serial_port_softint(port);
> +}

[Severity: Medium]
Can this usb_serial_port_softint() call cause a use-after-free of struct
usb_serial_port when a console port is disconnected?

When a KOBIL port is opened as a USB serial console,
usb_serial_console_disconnect() tears it down without calling kobil_close(),
and port->port.tty is NULL so tty_port_tty_vhangup() skips kobil_close() as
well.  priv->open stays true through usb_serial_port_poison_urbs() and
cancel_work_sync(&port->work):

CPU0                              CPU1
usb_serial_disconnect()
  usb_serial_console_disconnect()
  tty_port_tty_vhangup()
  usb_serial_port_poison_urbs()
                                  kobil_write_int_callback(-ENOENT)
                                    schedule_delayed_work(&priv->write_work)
  cancel_work_sync(&port->work)
                                  kobil_write_work()
                                    kobil_finish_write()
                                      usb_serial_port_softint(port)
  device_del(&port->dev)
    kobil_port_remove()
      cancel_delayed_work_sync(...)
  usb_serial_put(serial)
    ... -> kfree(port)
                                  usb_serial_port_work()
                                    tty_port_tty_wakeup(&port->port)
                                      <-- use-after-free

kobil_finish_write() does not check priv->open before calling
usb_serial_port_softint(), and kobil_port_remove() does not cancel
port->work after cancel_delayed_work_sync(&priv->write_work), so port->work
can run after usb_serial_port_release() frees port.  Cancelling
priv->write_work in a .disconnect callback or calling
cancel_work_sync(&port->work) after cancel_delayed_work_sync() in
kobil_port_remove() would prevent this.

[ ... ]

> +static void kobil_write_int_callback(struct urb *urb)
> +{
> +	struct usb_serial_port *port =3D urb->context;
> +	struct kobil_private *priv;
> +	unsigned long flags;
> +	unsigned long delay;
> +	int status =3D urb->status;
> +
> +	spin_lock_irqsave(&port->lock, flags);
> +	priv =3D usb_get_serial_port_data(port);
> +	if (!priv || !priv->open || !priv->write_busy) {
> +		spin_unlock_irqrestore(&port->lock, flags);
> +		return;
> +	}
> +
> +	if (status) {
> +		priv->cur_pos =3D priv->filled;
> +		if (status =3D=3D -ENOENT || status =3D=3D -ECONNRESET ||
> +		    status =3D=3D -ESHUTDOWN || status =3D=3D -EPERM ||
> +		    status =3D=3D -ENODEV || status =3D=3D -EHOSTUNREACH)
> +			priv->read_paused =3D false;
> +		delay =3D 0;
> +	} else if (priv->cur_pos < priv->filled) {
> +		delay =3D msecs_to_jiffies(24);
> +	} else {
> +		delay =3D 0;
> +	}
> +
> +	schedule_delayed_work(&priv->write_work, delay);
> +	spin_unlock_irqrestore(&port->lock, flags);
> +}

[Severity: Medium]
Could priv->write_work remain scheduled or run after usb_serial_suspend()
returns?

kobil_device does not define a .suspend callback, so usb_serial_suspend()
only calls usb_serial_port_poison_urbs() and returns 0.  If an interrupt-out
URB is in flight during suspend, poisoning it completes
kobil_write_int_callback() with -ENOENT while priv->open and
priv->write_busy are still true, which reschedules priv->write_work; an
already queued 24 ms delayed work item also stays armed across suspend.

kobil_write_work() can then run against a suspended interface and schedule
port->work via usb_serial_port_softint(), or fire after resume and send
trailing chunks of a stale pre-suspend APDU.  Adding a .suspend callback to
quiesce and cancel priv->write_work before usb_serial_suspend() returns
would keep the driver idle while suspended.

[ ... ]

> +			priv->cur_pos =3D 0;
> +			priv->write_busy =3D true;
> +			schedule_delayed_work(&priv->write_work, 0);
> +		}
> +		spin_unlock_irqrestore(&port->lock, flags);
> +	}

[ ... ]

> +	usb_serial_debug_data(&port->dev, __func__, count, buf);
>  	return count;
>  }

[Severity: High]
Does omitting .chars_in_buffer on kobil_device cause close() and tcdrain()
to return early and drop pending APDU writes?

kobil_write() now returns count immediately while priv->write_work sends the
APDU chunks asynchronously.  Because kobil_device has no .chars_in_buffer
callback, usb_serial_operations_init() installs
usb_serial_generic_chars_in_buffer(), which always returns 0 here since this
driver uses an interrupt-out endpoint and priv->buf rather than
port->bulk_out_size or port->write_fifo.

As a result, tty_wait_until_sent() sees 0 bytes pending and returns
immediately on tcdrain() and close(), allowing kobil_close() to poison
port->interrupt_out_urb, cancel priv->write_work, and silently discard an
APDU that write() already accepted.  Implementing .chars_in_buffer to report
remaining buffered bytes while priv->write_busy is true (and 0 while idle so
incomplete APDU fragments do not stall close) would fix this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179837705111.4844.8=
443341294002002759@gmail.com?part=3D1
