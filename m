Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309497;
	b=nTOnuL6QRd0LaXfGlgAo/OcMM2LnQ/SnHO0LaHaGPn5cd7fCDNPwxhIOAIlhaDzmFrid
	 5NBw+wz4NvAxsMCc1ivyR9egWSGUN1JZ+GYU1jK7Rzx6zbXnLevD0OdFyWwDBDXD9Px7P
	 HEx7DbpkKvCU2IMyo09cng2/frqzkpGyHFCCOb4zfTVpEg2Iwn7oDde3cbtIFajSljWgA
	 lAE0pnlXmx0j1fR1rxdl3HtrUpS9KwsjoaleulXU081OjwbgshR73f7USfgrEKBY+M8o4
	 MX08mOkjs0Ko0u213+oPPT6uceQgBAqr898IPSszY9tbvFvtjW+VaCVrmIfP97bkllQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ukLoRhgMr5vUB55GpEqjwd7WpKWT1t445hXEVflBJv0=;
	b=nKaW6L7gUsoEOgo/N5fVHvpTG9EeQbI2LsomMyWvaLY/pw+kWvKGJJCSgYu/xGXguzv4
	 96xhYLwCvgSS2DVWUNoNsVPcvZJYduLtnng0RNocdcHqHMekCcGeOH83nzkeuZi8E19ki
	 y20OEuknFIoCOoS2svVA6dbuuHxboGwBAzKdvvFrsLa2ye21dtvAD5rKkvQn1/1ooZL6a
	 hIutZjZ8iiMZfKA1JlEQm8owCi4v8oho76nTWfu8xZPtgFuzNUoZXD2WI/oTZVTvox6qx
	 irfqxn0jcvJ1F865AgEV7HTcKbx9jG24+2DnXAB34Bgn4rQaQAN9hyXoGCkJtgo3QnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fslBL05h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1526606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 18:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fslBL05h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF101F000D9;
	Sat, 26 Dec 2026 18:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309496;
	bh=ukLoRhgMr5vUB55GpEqjwd7WpKWT1t445hXEVflBJv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fslBL05hLn8JBzL17dfQzH0YUwP7c9+hUIITDGXVInvQQtARWJhts+VOtrQj9Xx9D
	 YOWH61ud4IN5WYtEaZ75Vd3uehZag1nmPC3fYWPTWm/qYu2vribkdOQ50fVc0dVVPS
	 pVDrDJcxrYYkXOOGWucTpXz+jWv+anJ2a4vKK0u0UUaOAsoIbXzf+u8vqU8uEUFdyS
	 BKTwBHbdJDbO9mDQ+4fiIBoHpK9cZV5U3XOCjBOLtJrxdlIIMTZMcsmJeuamImjCMU
	 XdQDCZq5EOjkOM4kOmglcMT7lD5vrkbu2qzIQfuxcBuNRqfkxgCkPZEZn4V/Ia7L2Z
	 uervDieJeNv/g==
Message-ID: <sashiko-outbox-289163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798308650.1449-1@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <1798308650.1449-1@gmail.com>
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
Date: Sat, 26 Dec 2026 18:24:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: gadget: f_printer: printer_reset_interface() early
  return races teardown
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Medium] usb: gadget: f_printer: SET_INTERFACE and SOFT_RESET race
  with unbind
- [Low] usb: gadget: f_printer: plain increment of interface_gen races
  with READ_ONCE
--

commit ac416c18c6b1b2a5786b5263a1b3a9f7b6dea235
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit requeues in-progress TX requests on interface teardown,
serializes printer_func_unbind() with read/write via lock_printer_io,
marks dev->interface down before disabling endpoints, and wakes waiting
readers and writers using a generation counter.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..89fd850dd0a5d 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -880,8 +950,25 @@ static void printer_reset_interface(struct printer_d=
ev *dev)
>  {
>  	unsigned long	flags;
> =20
> -	if (dev->interface < 0)
> -		return;

[ ... ]

> +	spin_lock_irqsave(&dev->lock, flags);
> +	if (READ_ONCE(dev->interface) < 0)
> +		goto out;
> +
> +	WRITE_ONCE(dev->interface, -1);
> +	dev->interface_gen++;

[Severity: Low]
Should this use WRITE_ONCE(dev->interface_gen, dev->interface_gen + 1)?
printer_read() and printer_write() read dev->interface_gen locklessly
with READ_ONCE() in their wait_event_interruptible() conditions, so this
plain increment is a data race under KCSAN.

> +	spin_unlock_irqrestore(&dev->lock, flags);
> =20
>  	if (dev->in_ep->desc)
>  		usb_ep_disable(dev->in_ep);
> @@ -892,23 +979,45 @@ static void printer_reset_interface(struct printer_=
dev *dev)
>  	spin_lock_irqsave(&dev->lock, flags);
>  	dev->in_ep->desc =3D NULL;
>  	dev->out_ep->desc =3D NULL;
> -	dev->interface =3D -1;
> +out:
>  	spin_unlock_irqrestore(&dev->lock, flags);

[ ... ]

> +	wake_up_interruptible(&dev->rx_wait);
> +	wake_up_interruptible(&dev->tx_wait);
>  }
> =20
>  /* Change our operational Interface. */
>  static int set_interface(struct printer_dev *dev, unsigned number)
>  {
>  	int			result =3D 0;
> +	unsigned long		flags;
> =20
>  	/* Free the current interface */
>  	printer_reset_interface(dev);
> =20
>  	result =3D set_printer_interface(dev);
> -	if (result)
> +	if (result) {
>  		printer_reset_interface(dev);
> -	else
> -		dev->interface =3D number;
> +	} else {

[ ... ]

> +		spin_lock_irqsave(&dev->lock, flags);
> +		WRITE_ONCE(dev->interface, number);
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +	}

[Severity: Medium]
Does returning early from printer_reset_interface() once dev->interface
is -1 break the guarantee that endpoints are disabled and active requests
have completed when it returns?

On UDCs that do not quiesce callbacks before udc->driver->unbind() (those
without ->pullup, ->udc_async_callbacks, or gadget->irq),
printer_func_unbind() can race with printer_func_disable() or
set_interface():

CPU0                              CPU1
printer_func_disable()
  printer_reset_interface()
    WRITE_ONCE(dev->interface, -1)
    spin_unlock_irqrestore(...)
                                  printer_func_unbind()
                                    printer_reset_interface()
                                      interface < 0 -> returns early
                                    WARN_ON(!list_empty(..._active))
                                    frees idle reqs & descriptors
                                    gprinter_free() -> kfree(dev)
  usb_ep_disable(dev->in_ep)      <-- use-after-free

The same window causes two more regressions with set_interface().  First,
set_printer_interface() enables both endpoints while dev->interface is
still -1, so a racing printer_reset_interface() from unbind skips
usb_ep_disable() and set_interface() then sets dev->interface to number
on an unbound function.  Second, if set_interface() returns early from
printer_reset_interface() before a racing reset calls usb_ep_disable(),
usb_ep_enable() returns 0 as a no-op while ep->enabled is still set, and
the racing reset then disables the endpoints and clears ep->desc while
dev->interface is left active.

[ ... ]

> @@ -1448,10 +1557,37 @@ static void printer_func_unbind(struct usb_config=
uration *c,
>  		struct usb_function *f)
>  {

[ ... ]

> +	printer_reset_interface(dev);
> +
> +	mutex_lock(&dev->lock_printer_io);

[Severity: Medium]
Can taking dev->lock_printer_io uninterruptibly in printer_func_unbind()
stall gadget teardown and USB dual-role switching on a userspace page
fault?

printer_read() and printer_write() hold dev->lock_printer_io across
copy_to_user() and copy_from_user(), and waking rx_wait and tx_wait does
not unblock a task stalled in a fault (such as via userfaultfd or FUSE).
Unlike normal device I/O, printer_func_unbind() runs under higher-level
locks such as gi->lock in gadget_dev_desc_UDC_store(),
device_lock(&gadget->dev) in gadget_unbind_driver(), and dwc->mutex with
a runtime PM reference in __dwc3_set_mode(), so a stuck reader or writer
can leave configfs, UDC detach, or role switching hung in uninterruptible
sleep.

Copying via a separate bounce buffer or detaching only the payload buffer
instead of holding a UDC usb_request across user copies would avoid
blocking teardown on user faults.

[Severity: Medium]
Can a host SET_INTERFACE or SOFT_RESET arriving during
printer_func_unbind() re-enable the endpoints and deadlock unbind on
dev->lock_printer_io?

On legacy g_printer bound to a UDC with neither ->pullup nor
->udc_async_callbacks (such as max3420_udc), gadget_unbind_driver() does
not stop the UDC until after udc->driver->unbind() returns, and
composite_setup() can still invoke printer_func_set_alt() or
printer_soft_reset() during usb_remove_function():

CPU0 (unbind)             CPU1 (read)           CPU2 (setup)
printer_reset_interface()
  dev->interface =3D -1
  wakes rx_wait
                                                set_interface()
                                                  set_printer_interface()
                                                  dev->interface =3D number
                          wakes from rx_wait
                          interface >=3D 0 -> retry
                          sleeps on rx_wait
mutex_lock(&lock_printer_io) <-- deadlocks

Because printer_func_unbind() does not record an unbinding state for
set_interface() or printer_soft_reset() to check, the woken reader or
writer still holding lock_printer_io takes the new retry path back into
wait_event_interruptible(), leaving unbind blocked forever and preventing
usb_gadget_udc_stop_locked() from running.  If SET_INTERFACE or
SOFT_RESET arrives after unbind acquires lock_printer_io, it re-enables
the hardware endpoints while requests and descriptors are being freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798308650.3353-0-c=
over@gmail.com?part=3D1
