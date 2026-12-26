Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248586;
	b=qICxKXeCAi/vK9PYTDSeZI2FOflkuRYxEu+vIhmDdssPIf7s/01t1epK7hldD/WiKm39
	 Zm8yLz9NAZYsEFJXkwZKCvMyX6rX1btnZ3razpeNnZ1juAG4r5IiyHf6YVaXvWfqissKR
	 BbNRB/8sABrC+04yynH1P7jhCMnp/QVRCh1zwHZeS+dPVWjakRAfdW1cfxKPPykEL5drl
	 MEp5hkwziZfsJkTandRVVtDIpmUSpIk+A89RUT+QIIGHxyQuBGrodirgycL7ZnnN4jDUl
	 zNjX9/zDQruRK3n7ZgOSNWUuCBrayzKIxYtvvAglJybvR7O6N/N/OOdRgU6CLkAQlKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E4i4va3lPbyMqG9WMhr+DlcMKqAKwaiLEEgaZmozh6s=;
	b=dZZii9OuNx/1Cb/tlEZaR5xZVKdoQrvsAdmFXLxJWQdGsThaHX6r41+5pqJh+hdL3Ccv
	 tqTQZQEmNP1EI33r/33h+Ic4aSp9GUkHvG3ylBkr6G/I9ErxzSDoZoHGUKpKIJvrZI2xE
	 1L9BM72sNTVmTpw2GhboIpxtI3Sc8P2bTNapFB9VHnGiING9lDuL1YWt4psbos38ip9qY
	 NNjR7aFFhTbEzWsIC8u6y0Aadw/xzAakHcig8AbGGlw7r6XBHE1lCQWPkxctv+vP7n3lB
	 uN54B86B5xN20HS5e42he+klA5Ma4eozpiOXnJdOZOO8r9tIka1Y/lrNTHZUTejKPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHU66hvv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2058F606A326
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHU66hvv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910D41F000D9;
	Sat, 26 Dec 2026 01:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798248585;
	bh=E4i4va3lPbyMqG9WMhr+DlcMKqAKwaiLEEgaZmozh6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FHU66hvvkYF5rSEjSEURm5bCwcTbMfWuWMRhpqLtP1O5hpJsjHDpQXrPfYUbom189
	 y8Uf9qBHAEdWJLHFx8ozjnUDpU+BIjqrIZzZj0B9QKyGmw15/UfHv1hUNfk37NB98m
	 VWg3fNqGKPh71CUMVelrMeAyZwwWfSCgf0NQxL2dy84PR5ms8Xg8cXXWFov/jRij2O
	 TksXxNywQXJG5AhUIaaqG/3ca/rUgRlbhKaM4lnDYlX59t0kTClvNWjgfjEXTEhhOv
	 wB/8UDB0mo19F7HDEAJOjvyNy/nguAFms7Zca1MvNL6y39CjhySbSz0E+6Cg5AAVFq
	 1nyZDvM57xpBg==
Message-ID: <sashiko-outbox-288588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798247453.1265-2-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
 <1798247453.1265-2-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 01:29:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Medium] usb: gadget: f_printer: set_interface() wait race causes
  -EAGAIN or hang
- [Medium] usb: gadget: f_printer: usb_ep_disable() races with
  usb_ep_queue() on unbind
- [Medium] usb: gadget: f_printer: SET_INTERFACE and SOFT_RESET race
  with unbind
- [Medium] usb: gadget: f_printer: race in printer_reset_interface() on
  legacy unbind
--

commit 4b23d1db944ac4947dfeaac6be5767871bcc065f
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit requeues in-flight TX requests on interface disable, wakes
blocked read and write waiters when dev->interface goes negative, and
serializes printer_func_unbind() with dev->lock_printer_io and dev->lock.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..3d703d6efb6ea 100644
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
Can a live USB_REQ_SET_INTERFACE cause a blocking read() to return a
spurious -EAGAIN or stay asleep indefinitely?

CPU0 (printer_read)               CPU1 (set_interface)
wait_event_interruptible()        printer_reset_interface()
  ...                               dev->interface =3D -1
                                    usb_ep_disable()
                                    wake_up_interruptible(&dev->rx_wait)
  sees dev->interface < 0, exits
                                  set_printer_interface()
                                  dev->interface =3D number
spin_lock_irqsave(&dev->lock)
if (dev->interface < 0) // false
while (...) // rx_buffers empty
return -EAGAIN;  <-- spurious on blocking fd

Because wait_event_interruptible() is not in a retry loop and
set_interface() restores dev->interface >=3D 0 right after
printer_reset_interface(), a blocking reader waking on the transient -1
can see dev->interface >=3D 0 after taking dev->lock and fall through to
return -EAGAIN.  The same fallthrough happens in printer_write() when
dev->tx_reqs is empty (such as when q_len is 0).

Conversely, if set_interface() restores dev->interface >=3D 0 before the
woken reader re-evaluates the wait condition, the reader sleeps again
holding dev->lock_printer_io with no RX requests queued on dev->out_ep
because set_printer_interface() does not call setup_rx_reqs().

[ ... ]

> @@ -880,35 +903,65 @@ static void printer_reset_interface(struct printer_=
dev *dev)
>  {
>  	unsigned long	flags;
> =20
> -	if (dev->interface < 0)
> -		return;
> +	if (READ_ONCE(dev->interface) >=3D 0) {
> +		/*
> +		 * Mark the interface down before the endpoints are disabled.
> +		 * usb_ep_disable() completes the requests that are queued on
> +		 * them, and their completion takes dev->lock and wakes both
> +		 * queues; with dev->interface still up, the poller that wakes
> +		 * here returns the readiness of a device that is going away.
> +		 */
> +		spin_lock_irqsave(&dev->lock, flags);
> +		WRITE_ONCE(dev->interface, -1);
> +		spin_unlock_irqrestore(&dev->lock, flags);
> =20
> -	if (dev->in_ep->desc)
> -		usb_ep_disable(dev->in_ep);
> +		if (dev->in_ep->desc)
> +			usb_ep_disable(dev->in_ep);
> =20
> -	if (dev->out_ep->desc)
> -		usb_ep_disable(dev->out_ep);
> +		if (dev->out_ep->desc)
> +			usb_ep_disable(dev->out_ep);
> =20
> -	spin_lock_irqsave(&dev->lock, flags);
> -	dev->in_ep->desc =3D NULL;
> -	dev->out_ep->desc =3D NULL;
> -	dev->interface =3D -1;
> -	spin_unlock_irqrestore(&dev->lock, flags);
> +		spin_lock_irqsave(&dev->lock, flags);
> +		dev->in_ep->desc =3D NULL;
> +		dev->out_ep->desc =3D NULL;
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +	}

[Severity: Medium]
Can setting dev->interface to -1 before usb_ep_disable() cause
printer_func_unbind() on legacy g_printer to skip endpoint disable while
completions are still running?

CPU0 (composite_unbind)           CPU1 (composite_reset)
                                  printer_func_disable()
                                    printer_reset_interface()
                                      dev->interface =3D -1
                                      usb_ep_disable(in_ep)
usb_remove_function()                   tx_complete() ...
  printer_func_disable()
    printer_reset_interface()
      dev->interface < 0 -> skip
  printer_func_unbind()
    printer_reset_interface()
      dev->interface < 0 -> skip
    mutex_lock(&lock_printer_io)
    WARN_ON(!list_empty(...))     <-- active reqs still completing
    free lists, kfree(dev)        <-- use-after-free in completion

On legacy g_printer with a UDC lacking both ->udc_async_callbacks and
gadget->irq (such as max3420_udc or fsl_qe_udc), gadget_unbind_driver()
does not quiesce UDC callbacks before udc->driver->unbind(), and
usb_remove_function() runs without cdev->lock.  If a concurrent reset or
set_interface() sets dev->interface to -1 first, unbind skips
usb_ep_disable(), frees the request lists while completions are still
adding to them, and can free printer_dev under the completion handler.

Also, because READ_ONCE(dev->interface) >=3D 0 is tested outside dev->lock,
two concurrent callers can both enter the block, run usb_ep_disable() in
parallel, and clear ep->desc while the other is still disabling endpoints.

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
Can a host SET_INTERFACE or class SOFT_RESET re-enable the endpoints and
restore dev->interface >=3D 0 while printer_func_unbind() is waiting for
dev->lock_printer_io?

CPU0 (printer_func_unbind)        CPU1 (composite_setup)
printer_reset_interface()
  dev->interface =3D -1
mutex_lock(&lock_printer_io)
  [waits on active reader]        printer_func_set_alt()
                                    set_interface()
                                      set_printer_interface()
                                      dev->interface =3D number
                                  [next reader acquires lock_printer_io
                                   and sleeps on rx_wait]
  <-- deadlocked in D-state

On legacy g_printer with a pullup-less UDC lacking ->udc_async_callbacks
(such as max3420_udc), EP0 setup callbacks remain active until
usb_gadget_udc_stop_locked() runs after driver->unbind(), and
usb_remove_function() does not clear cdev->config->interface[intf] before
calling f->unbind().  Without an unbinding state checked by
set_interface() and printer_soft_reset(), a host request can re-enable the
endpoints and publish dev->interface >=3D 0 while unbind waits for
dev->lock_printer_io, letting a new reader or writer sleep on
rx_wait/tx_wait forever because printer_reset_interface() will not run
again (or leaving endpoints enabled after unbind frees requests and
descriptors).

[ ... ]

> @@ -1448,10 +1501,38 @@ static void printer_func_unbind(struct usb_config=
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
Does taking dev->lock_printer_io uninterruptibly in printer_func_unbind()
allow a stalled userspace page fault to wedge gadget and UDC teardown
indefinitely?

printer_read() and printer_write() hold dev->lock_printer_io across
copy_to_user() and copy_from_user(), and printer_reset_interface() does
not unblock a task stalled in a user page fault (such as userfaultfd or
FUSE).  Because printer_func_unbind() runs while higher-level locks are
held -- gi->lock in gadget_dev_desc_UDC_store(),
device_lock(&gadget->dev) in gadget_unbind_driver(), and dwc->mutex plus
a runtime PM reference in __dwc3_set_mode() -- this escalates a fault on
one file descriptor into an indefinite TASK_UNINTERRUPTIBLE stall of
configfs management, sibling USB functions, and dual-role switching.

Decoupling user copies from UDC usb_request ownership (for instance with
a bounce buffer copied outside dev->lock_printer_io or refcounted
detached requests) would avoid tying device teardown to user faults.

[Severity: Medium]
Can calling printer_reset_interface() before acquiring
dev->lock_printer_io allow concurrent usb_ep_queue() calls to strand
requests on a disabled endpoint?

CPU0 (printer_func_unbind)        CPU1 (printer_write / setup_rx_reqs)
                                  mutex_lock(&lock_printer_io)
                                  dev->interface >=3D 0
                                  spin_unlock(&dev->lock)
printer_reset_interface()
  dev->interface =3D -1
  usb_ep_disable(ep)
    ep->ops->disable(ep) // nukes
                                  usb_ep_queue(ep, req, GFP_ATOMIC)
                                    // ep->enabled still true
                                    // appends req to ep->queue
    ep->enabled =3D false
                                  dev->interface < 0 -> return -ENODEV
                                  mutex_unlock(&lock_printer_io)
mutex_lock(&lock_printer_io)
WARN_ON(!list_empty(...))         <-- req leaked on ep->queue

usb_ep_disable() clears ep->enabled only after ep->ops->disable() returns,
and UDCs such as max3420_udc and dummy_hcd can still append to ep->queue
after their disable nuke has run.  In addition, setup_rx_reqs() drops
dev->lock around usb_ep_queue() without rechecking dev->interface between
iterations, so it can keep queueing requests after dev->interface becomes
-1.  Because printer_func_unbind() does not re-disable endpoints after
acquiring dev->lock_printer_io, the stranded request triggers
WARN_ON(!list_empty(...)), leaks, and can cause a use-after-free when
usb_gadget_udc_stop_locked() later completes it on an unbound or freed
printer_dev.

Setting dev->interface to -1 and waking waiters before taking
dev->lock_printer_io, then calling usb_ep_disable() after the mutex is
held, would prevent requests from being queued after disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798247453.2630-1-z=
eroxjacks@gmail.com?part=3D1
