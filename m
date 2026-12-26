Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284853;
	b=vSmDexdLF3rC7qubt3e7OQdC5qk014tGjP7grbPU9twuYw5KGbYx4teje4ipW9aadYTF
	 0B2JwELt4WgjVVNCqRZeyn73L/UbNtjlEGkomjalJKnnoI2u4mt4v2M5CmJIql7CmTYMr
	 Vtgch8VMVIunux7w2AC4f6ZCZJojITVUaUZM7Bp062Eu8LMT48WAbANSx5XK4zEpOdVyA
	 8FvP3HJWH3zIcvjl6OoxM3SxIFTzxiPNzqq3ZqDuLDsKnkCSz2mBAhTIupKSctvvt8dzN
	 NDGNJc90XYOVIE9polxoFFmcRk615FunyDVc7o9JA3m2GUibIkLtRplkimvlmuyHw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tShToJlPL6KPaAc2NlOX2HzfIL/eFzAJQZkaYni4iRM=;
	b=O1Lb0KyLed64BagtfgzMGWdEcdTw2BVHJHcTOXF0Ve2/VugNoQlSMF+AUwsbV7VsjyyH
	 i6XxR8HucdI0TsBFt3VrKnID+LxSClA+4QLyxQVXqwzHHqapqQ/dqrNZIDLCYzHaLjLks
	 CXQInLS37ET5LIexZvXtQx3i4+/fbW35i4eXX78apV8oLoT/TpvB/EZnOK+k7etfU4Mof
	 q/pW5sbeHsAf9hKAymB9lXIdnsDuCEmWJJlbbwTLW7PVfxyIJQAPIUal3S2tMhjCoW1dv
	 bctBUGK3vnTg6dcKFK3PaA5IowhK6OhtYL1B4dK6un8U39sTFS0VndLcTxjHIN0pnaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GL/7lra6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3114B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL/7lra6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6191F000D9;
	Sat, 26 Dec 2026 11:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798284852;
	bh=tShToJlPL6KPaAc2NlOX2HzfIL/eFzAJQZkaYni4iRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GL/7lra63GiZVs0Yy8gR+qVDLgexWGIlDS1ds30uqOFxEkJY24Gbi0LG939QNv9YN
	 52sdePj4mItBQrHkyJxC3HHOHk/tBNZt5XVnDIPjHr33DtugzkLqI9aScQ1o/fBdyp
	 Re5+QkHizCajqgDzZUoH5m7Bg5L2rQWMHhayG403qFVvoe/wm+WiwZA1hCedQWJBWM
	 76AxjH4+CqYQ18iYfajB4HSad0GFxZREzR3pAQ8oR9H3xc8fhoItpZU0TM2eoSdDPf
	 hPjUEJOGW478c+avUA/6tQS0xOInLoXfeAcRzbw+eyifY1nJZLPYoNeacRokaQYy1m
	 KUShCh/ggbv3A==
Message-ID: <sashiko-outbox-288845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798284044.7046-2-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
 <1798284044.7046-2-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 11:34:12 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] usb: gadget: f_printer: build errors in set_interface()
- [High] usb: gadget: f_printer: missing reset in printer_func_unbind()
  deadlocks
- [High] usb: gadget: f_printer: signal busy-spin livelock in read/write
  retry loops
- [High] usb: gadget: f_printer: racy setup_rx_reqs() in set_interface()
  corrupts lists
- [High] usb: gadget: f_printer: unbind omits interface reset before
  lock_printer_io
- [Medium] usb: gadget: f_printer: unlocked dev->interface store in
  set_interface()
- [Medium] usb: gadget: f_printer: early return in
  printer_reset_interface() races disable
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Medium] usb: gadget: f_printer: SET_INTERFACE and SOFT_RESET race
  with unbind
--

commit 8ac8c996abb003af2466c75c1a804561d501178e
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit requeues the TX request when the interface goes away during
copy_from_user() in printer_write(), serializes printer_func_unbind() with
dev->lock_printer_io, and wakes sleeping readers and writers when
dev->interface becomes negative.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..31e3469243205 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -449,6 +449,7 @@ printer_read(struct file *fd, char __user *buf, size_=
t len, loff_t *ptr)
>  	mutex_lock(&dev->lock_printer_io);
>  	spin_lock_irqsave(&dev->lock, flags);
> =20
> +retry:
>  	if (dev->interface < 0)
>  		goto out_disabled;
> =20
> @@ -490,12 +491,28 @@ printer_read(struct file *fd, char __user *buf, siz=
e_t len, loff_t *ptr)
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
> +
> +		/*
> +		 * A live SET_INTERFACE ends the wait and comes back with the
> +		 * receive requests on rx_reqs, because the reset returned them
> +		 * there and only setup_rx_reqs() queues them again.  Start over
> +		 * from there instead of returning -EAGAIN with the interface up.
> +		 */
> +		if (list_empty(&dev->rx_buffers))
> +			goto retry;
>  	}
> =20
>  	/* We have data to return then copy it to the caller's buffer.*/

[Severity: High]
Can this retry loop livelock when a signal interrupts
wait_event_interruptible()?

Because the return value of wait_event_interruptible() is discarded, a
pending signal makes it return -ERESTARTSYS immediately without sleeping.
With dev->interface >=3D 0 and dev->rx_buffers empty, execution jumps back =
to
retry: in an unkillable busy-loop while holding dev->lock_printer_io and
repeatedly taking spin_lock_irqsave(&dev->lock, flags).

printer_write() has the same retry: loop around wait_event_interruptible().
Checking the return value and returning -ERESTARTSYS after releasing
dev->lock_printer_io avoids the livelock.

[ ... ]

> @@ -880,8 +924,24 @@ static void printer_reset_interface(struct printer_d=
ev *dev)
>  {
>  	unsigned long	flags;
> =20
> -	if (dev->interface < 0)
> -		return;
> +	/*
> +	 * Mark the interface down before the endpoints are disabled:
> +	 * usb_ep_disable() completes the requests that are queued on them,
> +	 * and their completion takes dev->lock and wakes both queues; with
> +	 * dev->interface still up, the poller that wakes there returns the
> +	 * readiness of a device that is going away.
> +	 *
> +	 * Test and store in one dev->lock section, so that one caller takes
> +	 * the interface down and a second one leaves the endpoints to it.
> +	 * This runs from the disable, from set_interface() and from unbind,
> +	 * and nothing else serialises them.
> +	 */
> +	spin_lock_irqsave(&dev->lock, flags);
> +	if (READ_ONCE(dev->interface) < 0)
> +		goto out;
> +
> +	WRITE_ONCE(dev->interface, -1);
> +	spin_unlock_irqrestore(&dev->lock, flags);
> =20
>  	if (dev->in_ep->desc)
>  		usb_ep_disable(dev->in_ep);
> @@ -892,23 +952,47 @@ static void printer_reset_interface(struct printer_=
dev *dev)
>  	spin_lock_irqsave(&dev->lock, flags);
>  	dev->in_ep->desc =3D NULL;
>  	dev->out_ep->desc =3D NULL;
> -	dev->interface =3D -1;
> +out:
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Medium]
Can jumping to out: when dev->interface < 0 let a second caller proceed
before usb_ep_disable() finishes?

On legacy g_printer with a UDC lacking udc_async_callbacks and gadget->irq
(such as max3420_udc), usb_remove_function() invokes f->disable() and
f->unbind() without cdev->lock while host control or reset callbacks can
still run:

CPU0                              CPU1
                                  printer_reset_interface()
                                    WRITE_ONCE(dev->interface, -1)
                                    usb_ep_disable(dev->in_ep)
usb_remove_function()
  printer_func_disable()
    printer_reset_interface()
      dev->interface < 0 -> out:
  printer_func_unbind()
    WARN_ON(!list_empty(...))
    free tx_reqs / rx_reqs
    kfree(dev)
                                    tx_complete() / rx_complete()
                                      list_add(...)  <-- use-after-free

Similarly, a concurrent set_interface() that takes the early out: path can
re-enable endpoints while CPU1 is still disabling them and about to clear
in_ep->desc and out_ep->desc to NULL.

> +
> +	/*
> +	 * printer_read() and printer_write() sleep on these queues with
> +	 * lock_printer_io held, and printer_func_unbind() takes that mutex,
> +	 * so both have to see the interface go away before the teardown can
> +	 * run.  Wake them even when the interface was already down: a
> +	 * SET_INTERFACE that could not bring it back leaves it down with a
> +	 * waiter asleep, and that waiter still has to leave.
> +	 */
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
> -	printer_reset_interface(dev);
> +	printer_reset_interface(dev, false);
> =20
>  	result =3D set_printer_interface(dev);
> -	if (result)
> -		printer_reset_interface(dev);
> -	else
> -		dev->interface =3D number;
> +	if (result) {
> +		printer_reset_interface(dev, false);
> +	} else {
> +		WRITE_ONCE(dev->interface, number);
> +		WRITE_ONCE(dev->interface_gone, false);
> +
> +		/*
> +		 * The reset above disabled the endpoints, so the receive
> +		 * requests that were queued are back on rx_reqs and nothing
> +		 * has queued them again.  Do it here, or a reader that is
> +		 * waiting for data waits forever.
> +		 */
> +		spin_lock_irqsave(&dev->lock, flags);
> +		setup_rx_reqs(dev);
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +	}

[Severity: High]
Does this compile?

printer_reset_interface() takes only one argument, and struct printer_dev
has no interface_gone field, so both calls and the WRITE_ONCE() on
dev->interface_gone fail to build.

[Severity: Medium]
Should WRITE_ONCE(dev->interface, number) be inside the dev->lock critical
section here?

The commit message says set_interface() stores dev->interface with
dev->lock held, but the store runs before spin_lock_irqsave(&dev->lock,
flags).  Without dev->lock, endpoint setup from set_printer_interface()
(such as dev->in_ep->maxpacket) is not ordered before dev->interface >=3D 0
becomes visible to printer_write() on weakly ordered CPUs, and a concurrent
printer_reset_interface() can race between the store and setup_rx_reqs(),
which does not recheck dev->interface < 0.

Calling setup_rx_reqs(dev) here also contradicts the commit message and the
new comment in printer_read(), both of which state that receive requests
are not re-queued on reconfiguration.

[Severity: High]
Can calling setup_rx_reqs() from set_interface() without lock_printer_io
corrupt dev->rx_reqs_active and dev->rx_reqs?

setup_rx_reqs() was previously only called under dev->lock_printer_io, but
set_interface() runs in atomic EP0 context without that mutex.
setup_rx_reqs() drops dev->lock around usb_ep_queue() and relies on
list_empty(&req->list) afterward to infer that rx_complete() has not run:

CPU0                              CPU1
set_interface()
  setup_rx_reqs()
    list_del_init(&req->list)
    spin_unlock(&dev->lock)
    usb_ep_queue(out_ep, req)
      rx_complete()
        list_add_tail(&req->list,
                      &rx_buffers)
                                  printer_read()
                                    spin_lock_irqsave(&dev->lock)
                                    list_del_init(&req->list)
                                    spin_unlock_irqrestore(...)
                                    copy_to_user(...)
    spin_lock(&dev->lock)
    list_empty(&req->list) =3D=3D true
    list_add(&req->list,
             &rx_reqs_active)
                                    list_add(&req->list,
                                             &rx_reqs)  <-- list corruption

The same corruption happens if rx_complete() returns req to rx_reqs and a
concurrent setup_rx_reqs() pops it with list_del_init() before CPU0
reacquires dev->lock.

[ ... ]

> @@ -1448,10 +1532,28 @@ static void printer_func_unbind(struct usb_config=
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
> +	 */
> +	mutex_lock(&dev->lock_printer_io);

[Severity: High]
Is a printer_reset_interface(dev) call missing before
mutex_lock(&dev->lock_printer_io)?

The commit message and the new comments in printer_read() and
printer_reset_interface() state that printer_func_unbind() takes the
interface down before acquiring lock_printer_io, but the call is absent.
On a UDC without ->pullup (such as max3420_udc),
usb_gadget_disconnect_locked() returns -EOPNOTSUPP without calling
driver->disconnect(), so printer_func_disable() never runs; any reader or
writer asleep in wait_event_interruptible() holding lock_printer_io is
never woken and unbind deadlocks permanently.

Even with no thread asleep, endpoints remain enabled with active requests
queued across unbind, hitting WARN_ON on tx_reqs_active/rx_reqs_active and
risking late completion use-after-free when usb_gadget_udc_stop_locked()
runs afterward.

[Severity: High]
Does omitting printer_reset_interface(dev) here also deadlock configfs
unbind on pullup-less UDCs?

purge_configs_funcs() in drivers/usb/gadget/configfs.c calls f->unbind()
directly without calling f->disable().  When usb_gadget_disconnect_locked()
skips driver->disconnect() because !gadget->ops->pullup, dev->interface
stays non-negative and endpoints stay enabled when printer_func_unbind()
blocks on mutex_lock(&dev->lock_printer_io), wedging teardown whenever a
reader or writer is sleeping on rx_wait or tx_wait.

[Severity: Medium]
Is it safe for printer_func_unbind() to block uninterruptibly on
dev->lock_printer_io while printer_read() and printer_write() hold it
across user copies?

Waking rx_wait and tx_wait cannot unblock a task stalled in a user page
fault inside copy_to_user() or copy_from_user() (for example via
userfaultfd or FUSE).  Unlike other file operations on the device,
printer_func_unbind() runs while holding system-wide teardown locks such as
gi->lock in gadget_dev_desc_UDC_store(), device_lock(&gadget->dev) in
gadget_unbind_driver(), and dwc->mutex plus a runtime PM reference in
__dwc3_set_mode(), so a stalled fault can wedge UDC detach, dual-role
switching, or shutdown indefinitely.

[Severity: Medium]
Can host SET_INTERFACE or SOFT_RESET race with printer_func_unbind() while
it waits on dev->lock_printer_io?

On legacy g_printer with a UDC implementing neither ->pullup nor
->udc_async_callbacks (such as max3420_udc), gadget_unbind_driver() calls
udc->driver->unbind() before usb_gadget_udc_stop_locked(), and
composite_setup() has no unbind guard:

CPU0                              CPU1
printer_func_unbind()
  mutex_lock(&dev->lock_printer_io)
                                  composite_setup()
                                    printer_func_set_alt()
                                      set_interface()
                                        set_printer_interface()
                                        dev->interface =3D number
                                        setup_rx_reqs()
                                  printer_read()
                                    mutex_lock(&dev->lock_printer_io)
                                    wait_event_interruptible(...)
  <-- deadlocked in mutex_lock

If SET_INTERFACE or printer_soft_reset() arrives after unbind acquires
lock_printer_io, it can also re-enable endpoints and queue requests while
unbind is freeing the request pools and descriptors.  Recording an
unbinding flag checked by set_interface() and printer_soft_reset() would
prevent re-enabling during teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798284044.7704-1-z=
eroxjacks@gmail.com?part=3D1
