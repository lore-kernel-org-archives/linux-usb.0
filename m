Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364829;
	b=PMAyfdQfZ3+u0wmhdSXJu0yTHqODzkBuui4UpdU13FXnXX6Pqw2Sy0vaf7W5UzjAQYYX
	 RR68n39x/YD8wiZpsaVTrdmirSbh1T6rFBIEBAlBnif1ZVbYhKrAcAK8weVEVWTqqjdL7
	 rVuebwbVYMl/ZwyUTD0tECP8YVviF4embz4BTIPr21PHHNo0c1IT6Oq/WKX7d8tiXo+eb
	 wThlEbfaR/Dx0YP5BIOd+w6CbPhmPIZNLXbHsc3mZ+b6ZBt5CFWQD5nGeGMzmD4tMH4H5
	 PpsXNcr69wjfVagai/PGh5BgSQr0Yaee2xurF2fgtgA49VA6Ax9jTk51tKyvfrNMPSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O1AmGL8F3bLSTpd+/BaOzpM3OcaJVvRvS/KioUSjtuo=;
	b=SQ/l/XqsUaWdYGXnFBKfm9PZwDsyISkF5x0rAw4UTbZkbot+nsXlMV4lrTN4iq7tW4Sf
	 Jl1Skbj+//mGdH3aSoYH1uD4wXE8/xaSPzd6gquFitRJ2JfoQLFauv7r1JACtOCIGBrkj
	 vMi66uU4WEurA9nj9P1cXspoK8pht0foUPnTj+vLvI4iJEmK49zWHeo6TAIli0LVLLOXO
	 FOaSYZq+/5sc/qpy6Cz9MBxjoUqdumPjtvzs82curPqbpq7kGiWeA9wvgayO9gYf8ygMP
	 dvWtnOFFQoNjexpL1jegKgZttsSjsyTeZ1OMdLnFb0CWk+VEd4+bixpPVl60sYAIHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKDFQkT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34469606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 09:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKDFQkT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1411F000D9;
	Sun, 27 Dec 2026 09:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798364828;
	bh=O1AmGL8F3bLSTpd+/BaOzpM3OcaJVvRvS/KioUSjtuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eKDFQkT+Rf7zKZ5qJouMxyaf1ZQ+ku98UiXj4pGjMiJyQ7HhcSMDx03DISNWITIbH
	 lL0yWVxUG5SiSxkK81oUtwmeiaTHwYQIfv4GjQ4HW+I5roolv7NtjG1tYvkq7bfx4S
	 j6zQJBsh4/K7NcHZq+W96CvYuRemmUp+XpbtaHIjR7Na40uP61CNZJwfHocjh04gxa
	 FN2p9X4Mm9VUhO2FnQHRnBeFYQ+Vd+VOGFQMePJppaCjfhyF5OVritIn0HcxsjoiIg
	 kK445kzBDzdmY2M8agyDvh2XTazOG5/G6kr3hig0cOy5nkuSqL8mq8hWhh4ROHP9iZ
	 YP/2r8Hsb2cGA==
Message-ID: <sashiko-outbox-289512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: kobil_sct: wait for write URB completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179836402887.4604.10131501095307658037@gmail.com>
References: <179836402887.4604.10131501095307658037@gmail.com>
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
Date: Sun, 27 Dec 2026 09:47:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] USB: serial: kobil_sct: unconditional sleeping in kobil_write()
- [High] USB: serial: kobil_sct: UAF and active mutex_destroy() in
  kobil_port_remove()
- [Medium] USB: serial: kobil_sct: close race and incomplete error
  filter restart URBs
- [Medium] USB: serial: kobil_sct: per-chunk uninterruptible timeout
  stalls kobil_write()
--

commit e70e362cdd92c90778562b695d7b992a58631b48
Author: Taiqi Ding <yinshibai114@gmail.com>

USB: serial: kobil_sct: wait for write URB completion

This patch serializes kobil_write() with a per-port mutex and waits for
each interrupt OUT URB to complete via a completion signaled from
kobil_write_int_callback().

> diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sc=
t.c
> index 4a622cf8e6aed..568039571b382 100644
> --- a/drivers/usb/serial/kobil_sct.c
> +++ b/drivers/usb/serial/kobil_sct.c

[ ... ]

> @@ -161,6 +168,7 @@ static void kobil_port_remove(struct usb_serial_port =
*port)
>  	struct kobil_private *priv;
> =20
>  	priv =3D usb_get_serial_port_data(port);
> +	mutex_destroy(&priv->write_lock);
>  	kfree(priv);
>  }

[Severity: High]
Can kobil_port_remove() destroy priv->write_lock and free priv while
kobil_write() is still running?

During tty_release(), tty_port_close() clears port->tty via
tty_port_tty_set(port, NULL) before tty_ldisc_release() detaches the
line discipline.  If an ldisc writer such as flush_to_ldisc() is inside
kobil_write() during that window, usb_serial_disconnect() sees
port->tty =3D=3D NULL in tty_port_tty_vhangup() and proceeds directly to
port removal without draining kobil_write():

CPU0                                CPU1
flush_to_ldisc()
  ... -> kobil_write()
    mutex_lock(&priv->write_lock)
    wait_for_completion_timeout(...)
                                    usb_serial_disconnect()
                                      tty_port_tty_vhangup()
                                      usb_serial_port_poison_urbs()
                                      device_del(&port->dev)
                                        kobil_port_remove()
                                          mutex_destroy(&priv->write_lock)
                                          kfree(priv)
    priv->filled =3D 0;  <-- use-after-free
    mutex_unlock(&priv->write_lock)

This destroys an actively held mutex and causes a use-after-free on priv
when kobil_write() wakes up and unlocks priv->write_lock.

[ ... ]

> @@ -280,9 +293,12 @@ static int kobil_write(struct tty_struct *tty, struc=
t usb_serial_port *port,
> =20
>  	priv =3D usb_get_serial_port_data(port);
> =20
> +	mutex_lock(&priv->write_lock);
> +
>  	if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
>  		dev_dbg(&port->dev, "%s - Error: write request bigger than buffer size=
\n", __func__);
> -		return -ENOMEM;
> +		result =3D -ENOMEM;
> +		goto out_unlock;
>  	}

[Severity: High]
Can kobil_write() safely take a mutex and sleep unconditionally?

tty_operations->write is documented in include/linux/tty_driver.h as not
allowed to sleep, and in-tree callers invoke it in atomic context (for
example gsmld_write() under spin_lock_irqsave() and ppp_async_push()
under spin_lock_bh()).  Although kobil_write() already had conditional
usb_kill_urb() and msleep(24) calls, taking priv->write_lock here (and
waiting in wait_for_completion_timeout() below) makes every non-zero
write sleep across all device models, triggering scheduling-while-atomic
warnings and lockdep wait-type violations.

When the port is used as a USB serial console via usb_console_write(),
any printk or dev_dbg() firing while priv->write_lock is held also
re-enters kobil_write() on the same CPU and self-deadlocks.

[ ... ]

> @@ -311,9 +327,27 @@ static int kobil_write(struct tty_struct *tty, struc=
t usb_serial_port *port,
>  			port->interrupt_out_urb->transfer_buffer_length =3D length;
> =20
>  			priv->cur_pos =3D priv->cur_pos + length;
> +			reinit_completion(&priv->write_done);
>  			result =3D usb_submit_urb(port->interrupt_out_urb,
>  					GFP_ATOMIC);
>  			dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, re=
sult);
> +			if (result) {
> +				err =3D result;
> +				break;
> +			}
> +			if (!wait_for_completion_timeout(&priv->write_done,
> +							 msecs_to_jiffies(KOBIL_TIMEOUT))) {
> +				usb_kill_urb(port->interrupt_out_urb);
> +				dev_dbg(&port->dev, "%s - Write URB timed out\n", __func__);
> +				err =3D -ETIMEDOUT;
> +				break;
> +			}

[Severity: Medium]
Should the timeout bound the entire APDU transfer rather than each chunk?

setup_port_interrupt_out() sets port->interrupt_out_size directly from
usb_endpoint_maxp() with no minimum size check.  With wMaxPacketSize of
1 and a full 300-byte APDU, applying KOBIL_TIMEOUT (500 ms) per chunk in
uninterruptible wait_for_completion_timeout() lets a slow device stall a
single kobil_write() for up to ~157 s while holding priv->write_lock and
tty->atomic_write_lock.  Any concurrent writer blocked on
priv->write_lock (such as flush_to_ldisc()) then sleeps continuously
past the 120 s hung-task threshold.

On normal 8-byte endpoints, waiting for URB completion before msleep(24)
also serializes the bInterval polling period with the 24 ms delay on
every chunk instead of overlapping them.

[ ... ]

> @@ -324,14 +358,19 @@ static int kobil_write(struct tty_struct *tty, stru=
ct usb_serial_port *port,
>  		priv->cur_pos =3D 0;
> =20
>  		/* start reading (except TWIN and KAAN SIM) */
> -		if (priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID ||
> -				priv->device_type =3D=3D KOBIL_ADAPTER_K_PRODUCT_ID) {
> +		if ((priv->device_type =3D=3D KOBIL_ADAPTER_B_PRODUCT_ID ||
> +		     priv->device_type =3D=3D KOBIL_ADAPTER_K_PRODUCT_ID) &&
> +		    err !=3D -ENOENT && err !=3D -ECONNRESET && err !=3D -ESHUTDOWN) {
>  			result =3D usb_submit_urb(port->interrupt_in_urb,
>  					GFP_ATOMIC);
>  			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, res=
ult);
>  		}
>  	}

[Severity: Medium]
Can port->interrupt_in_urb still be restarted after kobil_close() or
disconnect?

This filter misses -EPERM (returned by usb_submit_urb() while
urb->reject is set during usb_kill_urb() or after
usb_serial_port_poison_urbs()), -ENODEV, -EHOSTUNREACH, and -ETIMEDOUT
when a timeout races with unlink.  In addition, kobil_close() does not
synchronize with priv->write_lock or track closed state, so an ldisc
writer running during tty_release() before tty_ldisc_release() can race
with close:

CPU0                                CPU1
tty_release()
  serial_close() -> kobil_close()
    usb_kill_urb(interrupt_out_urb)
                                    kobil_write()
                                      usb_submit_urb(interrupt_out_urb)
                                        /* fails with -EPERM */
    usb_kill_urb(interrupt_in_urb)
  usb_autopm_put_interface(...)
                                      /* err =3D=3D -EPERM passes filter */
                                      usb_submit_urb(interrupt_in_urb)
                                        <-- active URB on closed port

The same post-close submission happens when a writer finishes with
err =3D=3D 0 or is queued on priv->write_lock while kobil_close() returns.
Because kobil_read_int_callback() continuously resubmits
port->interrupt_in_urb, it stays active without a runtime PM reference,
and the next kobil_open() on KOBIL_ADAPTER_B_PRODUCT_ID triggers the
active-URB warning in usb_submit_urb().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179836402887.4604.1=
0131501095307658037@gmail.com?part=3D1
