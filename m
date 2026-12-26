Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247503;
	b=22JSMNcrNqJASIPpnBCOr9ZckPRZ1cZRSwc33QPY1Ypdxyh3OKTAN4yX9nO27V1sBMuV
	 aHgQUJ6mFIgGTamLVh+NXS6aRFsNerO5ES6W21V8Qi4QL6zY4gVbP1z6H8EZwZMBHNvCm
	 be0REREP5pWgGVUE59GpxRy+9GvdVQpFOXegYDU0omzrfcEQvDfJ4nIxSS3X7iCm8B6HV
	 vrBQRG646FA+c+T3iikP05oMIc7vTRApORFY5586/LLHJV6yTlgb2hudMYdrbwGCDcUZs
	 OxsQ1CfKKmDFnwB08LB7daDqJ5U9cXAn4Awh49fGF87iafzt6SIHPMf+PIr/C/oGeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZEj21zoPTLzu9efYlMyxNU5Le+w9HAqwPFaSIbua52g=;
	b=xrjyRp+eRX6lngRW6YnXZouxps1MZR/aHezbMI3sJS8Zkv3eh6/lYTq1MapkJpajPNpa
	 w6avMcdrJk3p11yC0jsG7VAIasq7yZ241MLB/gOhNUeFsK3rxJdsVbb+y6NLGf6/8EQt5
	 Uo3ica/NWOl9D7XzfnoH4dkhBfPUaSzGjEUHcVa2+JZ/f9EWu0amX6LrDWHCL6p4HxfOa
	 8i3ciaslhj2ilayVNs1BLRJvwZiMDw1eLgE4C2bO/m8c6riAeN3R+rr0aY708Ec9hXrlB
	 YYQdmC3HjXSiluPNvP3RTEqx6R85A8dDCzEhPcdSArqXxQNoH2Hcq6VRtnvscDkaUnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzxCQ2Ig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD2E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzxCQ2Ig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B601F000DA;
	Sat, 26 Dec 2026 01:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798247503;
	bh=ZEj21zoPTLzu9efYlMyxNU5Le+w9HAqwPFaSIbua52g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bzxCQ2IgScIn4Hk6Qt1rL7DbtDLQyhkFaKtJmbNBg77zckMAFgoDd1Od1ReEsUW/P
	 rAOuSlzCKq12jh4sset3EGNe1KutXSjbXxXrSkYHILB3t2tVj4Nk43RW2XDvYRNU2Q
	 XBjtZJHOwVp4gtHP/mp/DWwf19FugIJzMapHNp1UwzUupRDKWF/Px7X5LhHekF+IH5
	 b6VxrBZqR2nrSChXohw184ny6Msik+nrm+dF6MuAVemJu/1CMW3GjgvJC0MTMm/lgb
	 stE7ycothZglxS9gP/4jz09az0bCk9/WmOOva2D6aEyEgrv5YY3nZeoVPNGyZGWjnZ
	 PKUJuzaG8Lzhg==
Message-ID: <sashiko-outbox-288581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798246576.7008-2-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
 <1798246576.7008-2-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 01:11:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: gadget: f_printer: wait_event race with set_interface()
  causes -EAGAIN/hang
- [Medium] usb: gadget: f_printer: usb_ep_disable() races with
  usb_ep_queue() on unbind
- [Medium] usb: gadget: f_printer: SET_INTERFACE races with
  printer_func_unbind()
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
--

commit 9981ddb65164164677b5e05f62747105efbe8342
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit requeues in-flight TX requests when the interface goes down
during printer_write(), serializes printer_func_unbind() with
lock_printer_io and dev->lock, and wakes sleeping readers and writers
when dev->interface becomes negative.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..4dabd29834bd8 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -490,9 +490,16 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		/* Sleep until data is available */
> +		/*
> +		 * Sleep until data is available or the interface goes away.
> +		 * printer_func_unbind() takes lock_printer_io, which this call
> +		 * holds for its whole duration, and it takes the interface down
> +		 * before it does, so a wait that only data could end would
> +		 * deadlock the teardown.
> +		 */
>  		wait_event_interruptible(dev->rx_wait,
> -				(likely(!list_empty(&dev->rx_buffers))));
> +				(likely(!list_empty(&dev->rx_buffers)) ||
> +				 unlikely(READ_ONCE(dev->interface) < 0)));
>  		spin_lock_irqsave(&dev->lock, flags);
>  		if (dev->interface < 0)
>  			goto out_disabled;

[Severity: Medium]
Can this non-looping wait_event_interruptible() race with set_interface()
and return a spurious -EAGAIN to a blocking reader?

During a live SET_INTERFACE, set_interface() transiently sets
dev->interface to -1 in printer_reset_interface(), wakes rx_wait, then
re-enables the endpoints and restores dev->interface to a non-negative
value:

CPU0                              CPU1
printer_read()
  wait_event_interruptible(...)
                                  set_interface()
                                    printer_reset_interface()
                                      dev->interface =3D -1
                                      wake_up_interruptible(&dev->rx_wait)
  observes dev->interface < 0
  exits wait_event_interruptible()
                                    set_printer_interface()
                                    dev->interface =3D number
  spin_lock_irqsave(&dev->lock)
  if (dev->interface < 0) // false
  rx_buffers empty, skips copy
  return -EAGAIN                  <-- spurious -EAGAIN on blocking read

printer_write() has the same fallthrough to -EAGAIN when dev->tx_reqs is
empty (for example with q_len =3D=3D 0).

Conversely, because set_interface() runs in atomic EP0 setup context and
restores dev->interface quickly, it can finish before the woken reader
re-evaluates the wait condition.  The reader then goes back to sleep
holding lock_printer_io with no RX requests queued on out_ep, hanging
indefinitely rather than returning -ENODEV.

[ ... ]

> @@ -880,35 +903,55 @@ static void printer_reset_interface(struct printer_=
dev *dev)
>  {
>  	unsigned long	flags;
> =20
> -	if (dev->interface < 0)
> -		return;
> +	if (READ_ONCE(dev->interface) >=3D 0) {
> +		if (dev->in_ep->desc)
> +			usb_ep_disable(dev->in_ep);
> =20
> -	if (dev->in_ep->desc)
> -		usb_ep_disable(dev->in_ep);
> +		if (dev->out_ep->desc)
> +			usb_ep_disable(dev->out_ep);
> =20
> -	if (dev->out_ep->desc)
> -		usb_ep_disable(dev->out_ep);
> +		spin_lock_irqsave(&dev->lock, flags);
> +		dev->in_ep->desc =3D NULL;
> +		dev->out_ep->desc =3D NULL;
> +		WRITE_ONCE(dev->interface, -1);
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +	}

[Severity: Medium]
Can calling usb_ep_disable() while dev->interface is still non-negative
race with usb_ep_queue() during printer_func_unbind() and leave requests
stranded on a disabled endpoint?

printer_func_unbind() calls printer_reset_interface() before acquiring
lock_printer_io, and usb_ep_disable() only clears ep->enabled after
ep->ops->disable() returns:

CPU0                              CPU1
printer_func_unbind()
  printer_reset_interface()
    usb_ep_disable(dev->in_ep)
      ep->ops->disable()
        nuke queued requests
                                  printer_write()
                                    if (dev->interface < 0) // false
                                    list_add(&req->list, &tx_reqs_active)
                                    usb_ep_queue(dev->in_ep, req, ...)
                                      // ep->enabled still true
                                      ep->ops->queue()  <-- stranded on ep
      ep->enabled =3D false
    dev->interface =3D -1
  mutex_lock(&dev->lock_printer_io)
  WARN_ON(!list_empty(&tx_reqs_active))

On UDCs such as max3420_udc or dummy_hcd, the racing request is appended
after the disable nuke, hits WARN_ON(!list_empty(...)) during unbind, is
leaked, and triggers a use-after-free when usb_gadget_udc_stop_locked()
later nukes the endpoint and invokes req->complete().  Even when a UDC
rejects ->queue() during disable, tx_complete() wakes tx_wait while
dev->interface is still non-negative, letting a woken writer enter
copy_from_user() or fail with -EAGAIN.

Setting dev->interface to -1 and waking waiters before taking
lock_printer_io, then calling usb_ep_disable() only once lock_printer_io
is held, would prevent concurrent usb_ep_queue() calls during disable.

[ ... ]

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
> +		/*
> +		 * Publish the new number with dev->lock held, so that a file
> +		 * operation that takes the lock sees it after the endpoints
> +		 * are enabled, and so that the store does not race with the
> +		 * reads of dev->interface in the file operations.
> +		 */
> +		spin_lock_irqsave(&dev->lock, flags);
> +		WRITE_ONCE(dev->interface, number);
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +	}

[Severity: Medium]
Can a host SET_INTERFACE race with printer_func_unbind() on a pullup-less
UDC and deadlock unbind on lock_printer_io?

On legacy g_printer gadgets bound to a UDC that implements neither
->pullup nor ->udc_async_callbacks (such as max3420_udc),
gadget_unbind_driver() does not stop EP0 setup callbacks until after
udc->driver->unbind() returns, and __composite_unbind() has no unbind
guard to block composite_setup():

CPU0                              CPU1
printer_func_unbind()
  printer_reset_interface()
  mutex_lock(&dev->lock_printer_io)
    // blocked on active reader
                                  composite_setup()
                                    f->set_alt() -> set_interface()
                                      set_printer_interface()
                                      dev->interface =3D number
  (reader sees dev->interface >=3D 0
   and sleeps in rx_wait holding
   lock_printer_io)               <-- unbind deadlocked forever

If set_interface() instead runs while printer_func_unbind() is draining
the request lists, the endpoints are left enabled and dev->interface stays
non-negative after the requests and descriptors are freed.  Recording an
unbinding flag before printer_reset_interface() and rejecting
set_interface() once it is set would close this race.

[ ... ]

> @@ -1448,10 +1491,38 @@ static void printer_func_unbind(struct usb_config=
uration *c,
>  		struct usb_function *f)
>  {
>  	struct printer_dev	*dev;
> -	struct usb_request	*req;
> +	struct usb_request	*req, *next;
> +	unsigned long		flags;
> +	LIST_HEAD(tx_reqs);
> +	LIST_HEAD(rx_reqs);
> =20
>  	dev =3D func_to_printer(f);
> =20
> +	/*
> +	 * printer_write() and printer_read() can hold one of these requests
> +	 * off its list, with dev->lock dropped, for as long as
> +	 * copy_from_user() or copy_to_user() takes.  Both take
> +	 * lock_printer_io for the whole file operation and put the request
> +	 * back before they drop it, so this waits for them and keeps new
> +	 * ones out.  The wait is on a copy that the caller of the file
> +	 * operation controls: a page that never faults in stalls this
> +	 * teardown as well.  That is the price of not freeing a request that
> +	 * is still being written to, and such a page already stalls every
> +	 * other operation on the device, because they all take the same
> +	 * mutex.
> +	 *
> +	 * Take the interface down before taking the mutex.  A file operation
> +	 * that is asleep on rx_wait or tx_wait holds lock_printer_io, and
> +	 * what ends that sleep is the interface going away.  A UDC that does
> +	 * not implement ->pullup is unbound without the function being
> +	 * disabled first, so nothing else would end it here, and this call
> +	 * would wait for a waiter that has no reason to leave.  The disable
> +	 * also returns the requests that are still queued on the endpoints to
> +	 * the free lists, so the drain below frees them.
> +	 */
> +	printer_reset_interface(dev);
> +	mutex_lock(&dev->lock_printer_io);

[Severity: Medium]
Does taking lock_printer_io uninterruptibly in printer_func_unbind() allow
a stalled userspace page fault to wedge gadget teardown and UDC detach?

printer_read() and printer_write() hold lock_printer_io across
copy_to_user() and copy_from_user().  Previously, a stalled fault (for
example via userfaultfd or FUSE) only blocked that single open file
descriptor; now it stalls printer_func_unbind() in uninterruptible sleep
while higher-level locks are held: gi->lock in
gadget_dev_desc_UDC_store(), device_lock(&gadget->dev) in
gadget_unbind_driver(), and dwc->mutex with a runtime PM reference in
__dwc3_set_mode().

This blocks sibling function teardown, UDC removal, and USB role
switching, and can trigger hung-task warnings or stall shutdown.
Decoupling user copies from UDC request ownership (for example with a
bounce buffer outside lock_printer_io or refcounted in-flight requests)
would avoid tying device teardown to arbitrary userspace faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798246576.2665-1-z=
eroxjacks@gmail.com?part=3D1
