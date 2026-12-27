Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413169;
	b=TECK6nOHTuTHAvQ2gyklZlSeFPzZQzd0z7ICTciUfDl/VQk/jWOai3rWV6xsPMFDql34
	 StSu/kdO3ImfUCZxQ+SmyUlAvCXUixhWUvwGJrSqDskR7Aqj6ZstlvtQBkdz1fqxUMIPe
	 mu9a2O5Y4qf/2tW6BCADCo99Ebf83DOJ+qpvwPk10JgbrxP4/plwHeuzUFkk9YW9PeVbx
	 Kd3oFwAGefCBlgd/Z/CHK0PAHArr7WnS8onvDB6Gw0iZatgEf30e87iiVNaY8kFlnXERF
	 99/qfepYeqq9I6ORcACN78ybVC4cx7vo+rmLi3RZAbuXHmxvAHVDZymQWxHlioD9ZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0RyeiDYilJDm0XnMJVpe6jkvowEcFz+cL32cAk+MeGY=;
	b=Bq5Ei36kmkRO6Z6IgwazO/LjcGW3UYQNwC6h5asteLfW1IQYo5MbRa1P0hVQTkCIrAWb
	 0r3nMXmPQlM55BsBfxGatHxWeS+RmDcXgzp76PeTchhVwH0ouKRbREvSDvVafLdMCqqi/
	 7zgivZkSp8JOgMk/43jbpHqarIV2ZMLU2okuTJ7K/gwv6oNc5OF6U458YWcZlNxboOEyM
	 ciA4Rrza+S6eVcG6GMdqdLHLBKgFktkZe5WcWCsTK7S7n8IaVWxG5bnDSqISwkvry6aYJ
	 LMoJWdTU6tx34eLVyjBQPdiSlS+bsEsR/A/UrSWGEFYmuoXYDC2o2oKmOc1j8Q1DH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOAvSjby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EBE606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOAvSjby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57391F000D9;
	Sun, 27 Dec 2026 23:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798413168;
	bh=0RyeiDYilJDm0XnMJVpe6jkvowEcFz+cL32cAk+MeGY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oOAvSjbysQSOHCirp20IKoSY0yjds8fM7MrX8gkSmYLsSRIohcpeVc+xih7gKttZh
	 dCqzsi0SI8DtV23afxN+cwhyBa6GDwnPnDEA6R6++lAucAHqfdqpTxGQunm90J2jWB
	 Cf7FDdHyyUq8XB1UrhsoZK8YSkuRk5Ef94pfGH4vRb3xrjTSjzauik5p3VJah+5ype
	 tiFSHhmjrotCm2k5jKtftVcZYXn9t2dZq9frsCCK2E5eOt5bn6G0DS4zshqoxXgOMP
	 DbKk6tWQkUV2xwlJhS1QEWpEQcA3qxeR8UdMIbRYcJltnJZxtXJI29IVTDc3yOGj6l
	 eBZMMhypo0anQ==
Message-ID: <sashiko-outbox-289861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <179841219812.1023.11561203399248502083@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
 <179841219812.1023.11561203399248502083@gmail.com>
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
Date: Sun, 27 Dec 2026 23:12:48 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] usb: gadget: f_printer: dev->lock_reset mutex sleeps in atomic
  callbacks
- [High] usb: gadget: f_printer: dev->unbinding never cleared on
  configfs rebind
- [High] usb: gadget: f_printer: concurrent printer_read() overwrites
  current_rx_req
- [High] usb: gadget: f_printer: lock_printer_io drop deadlocks waiters
  and rx_wait
- [Medium] usb: gadget: f_printer: broken dev->reset_printer handling on
  SOFT_RESET
- [Medium] usb: gadget: f_printer: blocking printer_write() spuriously
  returns -EAGAIN
- [Medium] usb: gadget: f_printer: printer_read() samples interface_gen
  too late
- [Medium] usb: gadget: f_printer: unbind races usb_ep_disable() against
  usb_ep_queue()
- [Medium] usb: gadget: f_printer: 8 KB memcpy() runs under
  spin_lock_irqsave()
- [Medium] usb: gadget: f_printer: per-syscall 8 KB kmalloc and mutex
  churn in I/O paths
- [Medium] usb: gadget: f_printer: unconditional rx_wait wakeup on every
  printer_read()
- [Low] usb: gadget: f_printer: commit message contradicts diff in
  write/soft_reset
- [Low] usb: gadget: f_printer: data race on dev->unbinding in
  printer_soft_reset()
--

commit 40c1ac05d244adf3bd952f85886756ec5248d4ed
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit reworks request lifetime and teardown synchronization in
f_printer by staging user copies through a kernel buffer with
lock_printer_io released, tracking in-flight read requests on a new
rx_copy list, adding dev->unbinding and dev->interface_gen, and
serializing interface teardown and reconfiguration with dev->lock_reset.

> Put the request back on tx_reqs before returning, and wake tx_wait so a
> poller that saw the free list empty is not left asleep.

[ ... ]

> printer_reset_interface() is called from the disable, from set_interface(=
),
> from printer_soft_reset() and from unbind, and the disable it performs ru=
ns
> outside dev->lock, because usb_ep_disable() completes the requests that a=
re
> queued on the endpoint and their completion takes that lock.

[Severity: Low]
Does the commit message match what the patch actually does?

In the diff, printer_write() stages data into kbuf before taking a request
from dev->tx_reqs, so it never puts a request back on tx_reqs on
out_disabled and never wakes tx_wait.  printer_soft_reset() disables the
endpoints directly rather than calling printer_reset_interface().  The
diff also drops the dev->reset_printer check in printer_write() without
mentioning that behavioral change.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 10eeeedb8bcba..d88f392ecd8c8 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -446,10 +454,25 @@ printer_read(struct file *fd, char __user *buf, siz=
e_t len, loff_t *ptr)
> =20
>  	DBG(dev, "printer_read trying to read %d bytes\n", (int)len);
> =20
> +	/*
> +	 * Stage the data in a kernel buffer and give it to the caller with
> +	 * lock_printer_io released.  printer_func_unbind() has to take that
> +	 * mutex, and this copy faults on the caller's page: a page that never
> +	 * faults in would hold the teardown for as long as the caller keeps it
> +	 * missing, underneath the locks that a UDC detach and configfs already
> +	 * hold.  The request the bytes came from stays on dev->rx_copy across
> +	 * the copy, so that a short copy can put the rest of it back; the
> +	 * teardown frees what it finds there instead of waiting for this call.
> +	 */
> +	kbuf =3D kmalloc(USB_BUFSIZE, GFP_KERNEL);
> +	if (!kbuf)
> +		return -ENOMEM;

[Severity: Medium]
Can this unconditional 8 KB kmalloc() per syscall cause unnecessary
allocation overhead and memory-pressure failures?

Both printer_read() and printer_write() now allocate an order-1
USB_BUFSIZE buffer on every call before checking dev->interface,
O_NONBLOCK emptiness, or len, and also double-copy each chunk while
unlocking and re-locking dev->lock_printer_io every 8 KB.  Non-blocking
polling loops allocate and free 8 KB on every -EAGAIN, and bulk transfers
incur extra memory bandwidth and mutex churn.  Sizing the buffer to
min_t(size_t, len, USB_BUFSIZE) or deferring allocation until I/O is
ready would avoid the worst of it.

[ ... ]

> @@ -479,6 +502,7 @@ printer_read(struct file *fd, char __user *buf, size_=
t len, loff_t *ptr)
>  	if ((current_rx_bytes =3D=3D 0) &&
>  			(likely(list_empty(&dev->rx_buffers)))) {
>  		/* Turn interrupts back on before sleeping. */
> +		gen =3D READ_ONCE(dev->interface_gen);
>  		spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Medium]
Is dev->interface_gen sampled too late in printer_read()?

Just above this, setup_rx_reqs() drops dev->lock around usb_ep_queue()
and breaks out on error:

CPU0                              CPU1
printer_read()
  setup_rx_reqs()
    spin_unlock(&dev->lock)
                                  set_interface()
                                    __printer_reset_interface()
                                      interface =3D -1; interface_gen++;
                                      usb_ep_disable(out_ep)
    usb_ep_queue(out_ep, ...)
      -> fails
                                    set_printer_interface()
                                    interface =3D number
    spin_lock(&dev->lock)
    break; (0 RX reqs queued)
  if (dev->interface < 0) -> false
  gen =3D READ_ONCE(interface_gen)
  wait_event_interruptible(...)   <-- hangs with no RX reqs queued

Because gen is read after setup_rx_reqs(), wait_event_interruptible()
misses the reconfiguration and sleeps indefinitely while holding
dev->lock_printer_io with zero RX requests queued on out_ep.  Sampling
gen before setup_rx_reqs() and retrying if interface_gen changed would
close this window.

[ ... ]

> @@ -516,28 +570,51 @@ printer_read(struct file *fd, char __user *buf, siz=
e_t len, loff_t *ptr)
>  			}
>  		}
> =20
> -		/* Don't leave irqs off while doing memory copies */
> -		spin_unlock_irqrestore(&dev->lock, flags);
> -
>  		if (len > current_rx_bytes)
>  			size =3D current_rx_bytes;
>  		else
>  			size =3D len;
> =20
> -		not_copied =3D copy_to_user(buf, current_rx_buf, size);
> +		/*
> +		 * Take the bytes while the request is still ours and the lock
> +		 * is held, then park the request on the copy list: from here
> +		 * the copy below reads only kbuf, and the teardown either
> +		 * finds this request on the copy list or waits for this call
> +		 * to release lock_printer_io.
> +		 */
> +		memcpy(kbuf, current_rx_buf, size);
> +		list_add(&current_rx_req->list, &dev->rx_copy);
> +
> +		/* Don't leave irqs off while doing memory copies */
> +		spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Medium]
Why does this 8 KB memcpy() run while spin_lock_irqsave(&dev->lock,
flags) is held?

Both this copy and memcpy(req->buf, kbuf, size) in printer_write() now
copy up to USB_BUFSIZE bytes with local IRQs disabled, directly
contending with hardirq rx_complete() and tx_complete() on every bulk
chunk.  Because dev->lock_printer_io is held and the request is already
detached from the shared lists, dev->lock does not need to be held
across the copy.

> +		mutex_unlock(&dev->lock_printer_io);
> +
> +		not_copied =3D copy_to_user(buf, kbuf, size);
>  		copied =3D size - not_copied;
> =20
> +		mutex_lock(&dev->lock_printer_io);

[Severity: High]
Can dropping dev->lock_printer_io here deadlock against another thread
sleeping in wait_event_interruptible() while holding lock_printer_io?

Both printer_read() and printer_write() still hold dev->lock_printer_io
across wait_event_interruptible():

CPU0                              CPU1
printer_read()
  list_add(&req1->list, rx_copy)
  mutex_unlock(&lock_printer_io)
                                  printer_read()
                                    mutex_lock(&lock_printer_io)
                                    wait_event_interruptible(rx_wait, ...)
  copy_to_user(...)
  mutex_lock(&lock_printer_io)    <-- blocks in D-state

When q_len is 1 (or all RX requests are parked on dev->rx_copy), no
request can be queued on out_ep to wake CPU1, leaving both threads
deadlocked.  The same cross-blocking happens between printer_write()
dropping lock_printer_io for copy_from_user() and a concurrent
printer_read() sleeping on rx_wait.

In addition, the new wake_up_interruptible(&dev->rx_wait) calls cannot
wake a reader waiting for data saved in dev->current_rx_req because the
wait condition in printer_read() does not check dev->current_rx_bytes.

[ ... ]

> @@ -574,9 +657,11 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  	dev->current_rx_req =3D current_rx_req;
>  	dev->current_rx_bytes =3D current_rx_bytes;
>  	dev->current_rx_buf =3D current_rx_buf;

[Severity: High]
Can concurrent readers overwrite dev->current_rx_req and permanently
leak a usb_request?

With dev->lock_printer_io dropped across copy_to_user(), two threads
sharing the open file descriptor can overlap inside printer_read():

CPU0                              CPU1
printer_read() (holding req1)
  mutex_unlock(&lock_printer_io)
  copy_to_user(...)
                                  printer_read() (pops req2)
                                    partial read / fault
                                    dev->current_rx_req =3D req2
                                    mutex_unlock(&lock_printer_io)
  mutex_lock(&lock_printer_io)
  dev->current_rx_req =3D NULL      <-- overwrites req2, leaking it

The same overwrite happens on the !copied error path.  Once req2 is
overwritten, it is off every list and pointer, leaking both the
usb_request and its 8 KB buffer even across printer_func_unbind() and
dropping its unread bytes.

> +	wake_up_interruptible(&dev->rx_wait);

[Severity: Medium]
Should this wake_up_interruptible(&dev->rx_wait) be gated on unread
data remaining?

Calling it unconditionally on every normal return wakes poll/epoll
waiters even when current_rx_bytes is 0 and dev->rx_buffers is empty.
Because wake_up_interruptible() passes a NULL key, ep_poll_callback()
bypasses event filtering and triggers a redundant printer_poll() cycle
or spurious thread wakeup on every draining read.

[ ... ]

> @@ -644,10 +769,29 @@ printer_write(struct file *fd, const char __user *b=
uf, size_t len, loff_t *ptr)
>  		else
>  			size =3D len;
> =20
> +		/* Read the caller's data with no lock held. */
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +		mutex_unlock(&dev->lock_printer_io);
> +
> +		if (copy_from_user(kbuf, buf, size)) {
> +			kfree(kbuf);
> +			return bytes_copied;
> +		}
> +
> +		mutex_lock(&dev->lock_printer_io);
> +		spin_lock_irqsave(&dev->lock, flags);
> +
> +		if (dev->interface < 0 || READ_ONCE(dev->unbinding))
> +			goto out_disabled;
> +
> +		if (list_empty(&dev->tx_reqs))
> +			continue;

[Severity: Medium]
Can a blocking printer_write() spuriously return -EAGAIN here?

If a concurrent writer sharing the fd drains dev->tx_reqs while
dev->lock_printer_io is released for copy_from_user(), this continue
immediately exits the while (!list_empty(&dev->tx_reqs) && len) loop.
When that happens on the first chunk (bytes_copied =3D=3D 0),
printer_write() returns -EAGAIN even though O_NONBLOCK is not set.

[ ... ]

> -		/* We've disconnected or reset so return. */
> -		if (dev->reset_printer) {
> -			list_add(&req->list, &dev->tx_reqs);
> -			spin_unlock_irqrestore(&dev->lock, flags);
> -			mutex_unlock(&dev->lock_printer_io);
> -			return -EAGAIN;
> -		}

[Severity: Medium]
Why was the dev->reset_printer check removed from printer_write()?

If the host sends a USB SOFT_RESET while printer_write() is sleeping on
tx_wait or copying in copy_from_user(), printer_write() now ignores
dev->reset_printer and queues stale pre-reset data onto dev->in_ep
instead of returning -EAGAIN.

Meanwhile, printer_write() still clears dev->reset_printer =3D 0 at entry,
so a concurrent printer_write() or printer_read() can wipe the flag
while an in-flight printer_read() is in copy_to_user() with
lock_printer_io dropped, causing that reader to miss the SOFT_RESET and
return stale pre-reset RX data.

[ ... ]

> +static void printer_reset_interface(struct printer_dev *dev)
> +{
> +	mutex_lock(&dev->lock_reset);
> +	__printer_reset_interface(dev);
> +	mutex_unlock(&dev->lock_reset);
> +}

[Severity: High]
Can dev->lock_reset be a mutex when printer_reset_interface(),
set_interface(), and printer_soft_reset() are called from atomic
context?

All three paths run under spinlocks or UDC interrupt context:

- configfs_composite_disconnect() / __composite_disconnect() (holding
  gi->spinlock with IRQs disabled and cdev->lock) -> reset_config() ->
  printer_func_disable() -> printer_reset_interface()
- configfs_composite_setup() / composite_setup() (holding gi->spinlock
  and cdev->lock) -> printer_func_set_alt() -> set_interface()
- configfs_composite_setup() / composite_setup() (EP0 IRQ/softirq
  context, holding gi->spinlock) -> printer_func_setup() ->
  printer_soft_reset()

Acquiring a sleeping mutex in these callbacks triggers
sleeping-in-atomic-context bugs on normal USB enumeration, altsetting
changes, soft reset, or disconnect, and will panic or self-deadlock
when dev->lock_reset is contended.

[ ... ]

> @@ -919,6 +1120,17 @@ static void printer_soft_reset(struct printer_dev *=
dev)
>  {
>  	struct usb_request	*req;
> =20
> +	/*
> +	 * Serialised with the teardown for the same reason as set_interface():
> +	 * this enables both endpoints at the end, and it must not do that to a
> +	 * function that is being unbound.
> +	 */
> +	mutex_lock(&dev->lock_reset);
> +	if (READ_ONCE(dev->unbinding)) {
> +		mutex_unlock(&dev->lock_reset);
> +		return;
> +	}

[Severity: Low]
Does this READ_ONCE(dev->unbinding) have a data race with
printer_func_unbind()?

printer_soft_reset() reads dev->unbinding holding only dev->lock_reset,
whereas printer_func_unbind() writes dev->unbinding =3D true as a plain
store holding only dev->lock.  Using WRITE_ONCE() in
printer_func_unbind() (or taking dev->lock here as set_interface() does)
would avoid a KCSAN data race.

[ ... ]

> @@ -1447,10 +1661,44 @@ static void printer_func_unbind(struct usb_config=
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
> +	 * Record that the function is going away before anything else: from
> +	 * here on printer_func_set_alt() and printer_soft_reset() must not
> +	 * bring the endpoints back up, and a file operation that finds the
> +	 * interface down must not put its request back on a list that this
> +	 * function is about to drain.
> +	 */
> +	spin_lock_irqsave(&dev->lock, flags);
> +	dev->unbinding =3D true;
> +	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: High]
Does setting dev->unbinding permanently break configfs rebind?

Configfs keeps and reuses the same struct printer_dev across unbind and
rebind (purge_configs_funcs() -> configfs_composite_bind() ->
printer_func_bind()), and dev->unbinding is never cleared.  After the
first unbind/rebind cycle, every SET_CONFIGURATION, SET_INTERFACE,
printer_read(), and printer_write() fails with -ENODEV, and
printer_soft_reset() returns early.

Note that simply clearing dev->unbinding =3D false in printer_func_bind()
would introduce a use-after-free in printer_read() if a reader stalled
in copy_to_user() across unbind and rebind later saw dev->unbinding =3D=3D
false and called list_del_init(&current_rx_req->list) on a freed
request; a monotonic bind generation counter would handle both cases.

> +	/*
> +	 * Take the interface down first.  printer_read() and printer_write()
> +	 * sleep on rx_wait and tx_wait with lock_printer_io held, and only the
> +	 * interface going away ends that sleep, so the mutex below would wait
> +	 * for a waiter that nothing wakes on the paths that unbind without a
> +	 * disconnect first: a UDC without ->pullup, and configfs, which calls
> +	 * ->unbind() without ->disable().
> +	 */
> +	printer_reset_interface(dev);
> +
> +	/*
> +	 * The file operations release this mutex only for the copy to or from
> +	 * the caller's buffer, so this waits for one that is between its steps
> +	 * but not for one that is stalled on a user page.  A read that is
> +	 * inside that copy has its request on dev->rx_copy, which is spliced
> +	 * below, so the request is freed here rather than left behind for a
> +	 * call that is about to find the interface down.
> +	 */
> +	mutex_lock(&dev->lock_printer_io);

[Severity: Medium]
Can printer_reset_interface() here race usb_ep_disable() against an
in-flight usb_ep_queue() from printer_write() or setup_rx_reqs()?

Because printer_reset_interface() runs before mutex_lock(&dev->lock_printer=
_io),
a caller that already passed the dev->interface / dev->unbinding check
and dropped dev->lock can still be inside usb_ep_queue():

CPU0                              CPU1
printer_write() (holds lock_printer_io)
  spin_unlock(&dev->lock)
  usb_ep_queue(in_ep, req, ...)
    passes ep->enabled/ep->desc
                                  printer_func_unbind()
                                    printer_reset_interface()
                                      usb_ep_disable(in_ep)
                                    mutex_lock(&lock_printer_io) (waits)
    dummy_queue() acquires dum->lock
    list_add_tail(&req->queue, ...)
  goto out_disabled
  mutex_unlock(&lock_printer_io)
                                  WARN_ON(!list_empty(&tx_reqs_active))
                                  returns with req still queued on UDC

In UDC drivers like dummy_hcd that test ep->desc before taking their
spinlock, the concurrent usb_ep_queue() succeeds after usb_ep_disable()
returns, leaving req on tx_reqs_active (or rx_reqs_active) and queued on
the disabled endpoint across unbind, leaking it and risking a
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179841219812.1023.1=
0450969136779101254@gmail.com?part=3D1
