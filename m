Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231716;
	b=eEYtoTkGujefNiVsCeUTjlb4x4MrifAX9Dqo0eBil69C73Ln2DIHEArq87qcaTVLJg7t
	 dSVW9kBUzNsGMGvFoJE7Wt5gZPdhdlyRpC3vi1sFk+EdJ+IZST4mkrXOXlPQ8oJrMPZ9g
	 kjhI8aYHCaDLCeEF8KSxEvOd6jOLF2xcr+c5LSLkJsPmvh7TNzid//EhrkG/c7dJUtXT+
	 I2UqPCxW9mfH9WV306kCFd1xpaVj/eK0xxJ76Or+AouS+ifXP461+GgvuXcyxnIJZxr2D
	 izq77Vlw1zBzR/3jx4xuGAP95rajynVRXl2aN7s2FuhuwFP/ZCZsQdeezLmQEvtPoxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/VHsc0nAgho/g0l/zRv5g5WLvjBGnIbOmY8MQLfU3Sk=;
	b=VpSkfBAWIyIctXMNMYKCiGXvCekNIVj5xfDELmuXGMIXDDhTDCB3pfq8JPKbvIs46t7h
	 y0QvFkpL+d1JE/xCL1pLpjYUGs0/5dMWolKDiJ/a67oJMQVXl7ZiNYD8pUSZgwdEMlqvx
	 mgmB4MsO4fxLTkW1psFuMo2hUiNsu0UAzAQ4cTjm6onMGzgfisP+V+hLBRyJ0FMdXUTO+
	 Fg5Svm57RbUqp18p3GCuuKzjVcGiBYnRB1+VP9fQrAxcc7OZyB7wfcijcyL0m3a8avNCt
	 r2gFcXVin3/E1E0/+VQaTWE+mLhejJk9vZt5zVPJCXqDiEdhzkvMQQNRhmYp/TyTJDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNgCX4U1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E665C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNgCX4U1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2652E1F000D9;
	Fri, 25 Dec 2026 20:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231715;
	bh=/VHsc0nAgho/g0l/zRv5g5WLvjBGnIbOmY8MQLfU3Sk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNgCX4U1AFZkUAa2PE0JaAhv4qev4oiRqCAj4mr8vnefnX7K1OMBEegUBHs78KOov
	 dQx4X7UuKXVLYECMAnlr2JomUtxt4s/jZ372XOQntCej03xwlY7Q3z3rdZHIlQWpXc
	 eHwqSwSSCW6PURUQvzOola4nLBDBGooARmHp8tQn/9K40YL/IdGFFKzH91FhJbgdCG
	 EPHvTOpaU+z3V9ZJLm/CBbxOEJjKaJt7gKVfYN1K+6AbdkJ0ZIfa7Auq5lqozXzsBQ
	 i1Q06n9d7hMH6B1C1+GcuqKH7ZgvOUN0ew6Lb7YVsHIBeu7m3NQ+AM1l/fICb9c2uK
	 cZN04Ft3UPCSA==
Message-ID: <sashiko-outbox-288450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798230761.8915-2-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
 <1798230761.5755-1-zeroxjacks@gmail.com>
 <1798230761.8915-2-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:48:27 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: gadget: f_printer: unbind deadlocks on UDCs without pullup
- [High] usb: gadget: f_printer: set_interface() setup_rx_reqs() race
  corrupts RX lists
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Medium] usb: gadget: f_printer: printer_write() still fails on live
  SET_INTERFACE
- [Medium] usb: gadget: f_printer: unlocked set_interface() ordering
  causes -EAGAIN
- [Medium] usb: gadget: f_printer: failed set_interface() leaves waiters
  wedged
--

commit 3dd801be077b77c1d209214e735dc4dc82aa285f
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit returns in-flight TX requests to tx_reqs when the interface
disappears during copy_from_user(), serializes printer_func_unbind() with
lock_printer_io and dev->lock, and adds an interface_gone flag so blocked
readers and writers wake on disable without breaking on a live
SET_INTERFACE.  It also requeues RX requests in set_interface() after
re-enabling the endpoints.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..ffcd705629fda 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -629,9 +638,13 @@ printer_write(struct file *fd, const char __user *bu=
f, size_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		/* Sleep until a write buffer is available */
> +		/*
> +		 * Sleep until a write buffer is available or the interface is
> +		 * gone for good, for the same reason as the read side above.
> +		 */
>  		wait_event_interruptible(dev->tx_wait,
> -				(likely(!list_empty(&dev->tx_reqs))));
> +				(likely(!list_empty(&dev->tx_reqs)) ||
> +				 unlikely(READ_ONCE(dev->interface_gone))));
>  		spin_lock_irqsave(&dev->lock, flags);
>  		if (dev->interface < 0)
>  			goto out_disabled;

[Severity: Medium]
Can a blocking printer_write() still wake up and fail during a live
SET_INTERFACE despite testing dev->interface_gone?

printer_write() only sleeps here when dev->tx_reqs is empty, meaning all
TX requests are queued on dev->in_ep.  When set_interface() calls
printer_reset_interface(dev, false), usb_ep_disable(dev->in_ep) cancels
those requests and tx_complete() puts them straight back onto dev->tx_reqs
and wakes dev->tx_wait.

Because !list_empty(&dev->tx_reqs) is immediately true, printer_write()
wakes before set_interface() finishes and fails with -ENODEV (or -EAGAIN
if it reaches usb_ep_queue() on the disabled endpoint), contrary to the
comment and commit message.

[ ... ]

> @@ -876,39 +901,67 @@ set_printer_interface(struct printer_dev *dev)

[ ... ]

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

[Severity: Medium]
Does calling printer_reset_interface(dev, false) here leave sleeping
readers wedged when set_printer_interface() fails?

The earlier printer_reset_interface(dev, false) already disabled both
endpoints and set dev->interface to -1, so this second call with
gone =3D=3D false returns without doing anything.  composite_setup() does n=
ot
call f->disable() when f->set_alt() fails during SET_INTERFACE, leaving
dev->interface_gone false with both endpoints disabled.

Any printer_read() asleep on dev->rx_wait then stays blocked holding
dev->lock_printer_io until a signal or disconnect.  Passing true here
would set dev->interface_gone and wake rx_wait and tx_wait.

> +	} else {
> +		WRITE_ONCE(dev->interface, number);
> +		WRITE_ONCE(dev->interface_gone, false);

[Severity: Medium]
Can publishing dev->interface before clearing dev->interface_gone outside
dev->lock cause a blocking read() or write() to return -EAGAIN on
reconnect?

CPU0                                CPU1
set_interface()                     printer_read()
  WRITE_ONCE(dev->interface, n)
                                      spin_lock_irqsave(&dev->lock)
                                      if (dev->interface < 0) // false
                                      spin_unlock_irqrestore(&dev->lock)
                                      wait_event_interruptible(...)
                                        READ_ONCE(dev->interface_gone)
                                        // still true <-- exits wait
  WRITE_ONCE(dev->interface_gone,
             false)
                                      spin_lock_irqsave(&dev->lock)
                                      if (dev->interface < 0) // false
                                      // rx_buffers empty -> -EAGAIN

Writing dev->interface outside dev->lock also causes a data race against
the plain reads of dev->interface under dev->lock in the file operations.
Moving both updates inside the spin_lock_irqsave(&dev->lock, flags) block
below (clearing interface_gone first) avoids both issues.

Separately, because printer_read() and printer_write() do not loop around
wait_event_interruptible(), a waiter woken by printer_func_disable() that
reacquires dev->lock after a reconnect can still observe dev->interface >=
=3D 0
with empty lists and return -EAGAIN.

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
Can calling setup_rx_reqs() from set_interface() without lock_printer_io
corrupt dev->rx_reqs_active and dev->rx_reqs?

setup_rx_reqs() drops dev->lock around usb_ep_queue() and relies on
list_empty(&req->list) afterwards to decide whether rx_complete() has run.
Previously, every caller held lock_printer_io, which stopped printer_read()
from dequeuing completed requests during that window.

CPU0                                CPU1
set_interface()                     printer_read()
  setup_rx_reqs()
    list_del_init(&req->list)
    spin_unlock(&dev->lock)
    usb_ep_queue(out_ep, req)
    <rx_complete() adds req to
     dev->rx_buffers, wakes rx_wait>
                                      spin_lock_irqsave(&dev->lock)
                                      list_del_init(&req->list)
                                      current_rx_req =3D req
                                      spin_unlock_irqrestore(&dev->lock)
                                      copy_to_user(...)
    spin_lock(&dev->lock)
    if (list_empty(&req->list)) // true
      list_add(&req->list,
               &dev->rx_reqs_active)
                                      spin_lock_irqsave(&dev->lock)
                                      list_add(&current_rx_req->list,
                                               &dev->rx_reqs)
                                      // <-- double list_add, corrupts lists

Because printer_read() clears req->list with list_del_init(), CPU0 sees an
empty list and links req onto dev->rx_reqs_active while printer_read() owns
it.  That corrupts both lists on requeue, or leaves req linked on
dev->rx_reqs_active after a partial read.

A concurrent setup_rx_reqs() from printer_read() or printer_poll() can hit
the same double list_add() if rx_complete() returns req to dev->rx_reqs
before CPU0 reacquires dev->lock.

[ ... ]

> @@ -1448,10 +1501,28 @@ static void printer_func_unbind(struct usb_config=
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
Does taking dev->lock_printer_io here deadlock gadget unbind on UDCs that
do not implement gadget->ops->pullup?

During unbind, usb_gadget_disconnect_locked() returns -EOPNOTSUPP without
calling driver->disconnect() when !gadget->ops->pullup (such as
max3420_udc).  purge_configs_funcs() then calls f->unbind() without
f->disable(), so printer_func_disable() never runs.

With dev->interface_gone still false and UDC async callbacks disabled, a
blocking printer_read() or printer_write() holding dev->lock_printer_io
sleeps forever on rx_wait or tx_wait.  printer_func_unbind() then
deadlocks while holding gi->lock and device_lock(&gadget->dev).

Calling printer_reset_interface(dev, true) before taking
dev->lock_printer_io would wake those waiters first.

[Severity: Medium]
Does waiting on dev->lock_printer_io here let a stalled user page fault
wedge configfs management and UDC removal?

printer_read() and printer_write() hold dev->lock_printer_io across
copy_to_user() and copy_from_user().  A page fault stalled by userfaultfd
or FUSE ignores rx_wait/tx_wait wakeups, leaving printer_func_unbind()
hung in D-state under gi->lock and device_lock(&gadget->dev).

Because printer_open() enforces single-open, a stalled fault previously
affected only that file descriptor, not gadget teardown or UDC detach.
Decoupling user copies from UDC request ownership (for example via a
bounce buffer or request refcounting) would avoid blocking unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798230761.5755-1-z=
eroxjacks@gmail.com?part=3D1
