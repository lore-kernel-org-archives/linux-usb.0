Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412961;
	b=2eMPmx0UqGLbhShO2MqHEsrA6ITJAobeA/ZD61Vywk7odwdQRS+7IcbgVe5IebqVKB7f
	 5TDmMb4sKEbpo3yU9rpa+obdkp8MOFd/spBp4ekGTcrXuY8Hx1ELbR4NEJ5r8bDvUGN3i
	 ErGFyIlVzULMN8hOqmdkqqzbC5TzqHKXNFiC5bX2KBQVl8cEoJlPkrPzY2WDmWvMYUP+V
	 SGeDwOvApFSszc/9m5HCz15h0La4kEGSzpXnU/8end+C7yDEKbhxDVyZk4OcmmOHIbr/n
	 OxEghhvG/Ro90K5RcA6WtjmLUQOYh6NjJ+FQoDDw3OllQQkiB3U3bTLHcKGJCKggUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JI+2hgjkRdnp5HCai7RQrVO0w93YjNOS+5lqX6afF/Q=;
	b=SVUVmWgScLqcZ6fTX1aAV6PXfiHGGMPRn4Yfl5CcTQn27iRSgG+h6p9U/glC+2QPw6pn
	 wvi9qMVBgmsoi/I1qHgIyJN8WNK9MSNY5q/D7u3SeDX+t735k6e2PPhpfKc9v4ueopfZ5
	 hRx292Gnu63LXEsjR92pINldWx//TtyMb2HxBIE/kGLzNF+jnZm/l+kZtFADrA0RNgaq+
	 aiV3NXYGkW101Ybw3n+vlaa2lz/RS2i0Hz3/ZMsyjToKocv93o3adlyPIGtmKHQpZkeUx
	 3qWNe6t4CZn277B2Sik/G7OExlxOFUWp8dcgwQ1Cy7/4VHC8gL2AKpy8Lott5y/uPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRG+jnP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA0F606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRG+jnP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590D61F000D9;
	Sun, 27 Dec 2026 23:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798412961;
	bh=JI+2hgjkRdnp5HCai7RQrVO0w93YjNOS+5lqX6afF/Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FRG+jnP3lpiTz1G/9oa97eGS9FblYVfTXrdWCH5/TNPSJdzys/n0yE/M5rz/CiEZ0
	 XWDJ/i3TzTRVxAVJBXBFBdhhz1y3HlhGLWvga5rGHt7OgvorMKRkcpK2a9bgt0KRPa
	 O5hzc5U615qEm0bG7voFyVkYGmPJUVzGC6iZ9qdBSOCuceMdYtOf83OilDfxzpO8rP
	 w3FQsaBxNsZiCA3ejUeCQZMKUD9Mkmc0eKwp6CyhicyAbLBSQDfHM1fRCT4VUCXyD0
	 lvWg4rHBuD4qtgstbDDyQYVKxSrYpO4Sgsgl4BlInr50/fFoa0yu538nZ0tIsAPpqG
	 th9XFuZWL97Qw==
Message-ID: <sashiko-outbox-289856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 4/4] usb: gadget: f_printer: report the disconnect
 to pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <179841219813.1023.18292452997374925008@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
 <179841219813.1023.18292452997374925008@gmail.com>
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
Date: Sun, 27 Dec 2026 23:09:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] usb: gadget: f_printer: printer_read() deadlocks on
  lock_printer_io
- [High] usb: gadget: f_printer: dev->unbinding never cleared on rebind
- [High] usb: gadget: f_printer: sleeping lock_reset mutex in atomic
  callbacks
- [High] usb: gadget: f_printer: concurrent printer_read() leaks
  current_rx_req
- [Medium] usb: gadget: f_printer: printer_read() wakes all
  EPOLLEXCLUSIVE waiters
- [Medium] usb: gadget: f_printer: printer_poll() omits dev->unbinding
  checks
- [Medium] usb: gadget: f_printer: printer_read() leaks kbuf on
  interface disable
--

commit cfd28dd6d24c3689436e4ad870e357d4dddf7778
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: report the disconnect to pollers

This commit re-checks dev->interface under dev->lock after poll_wait() in
printer_poll() so an in-flight poll reports EPOLLERR | EPOLLHUP when the
interface goes away, and switches the waitqueue wakeups in printer_read()
and __printer_reset_interface() to wake_up_interruptible_all().

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 7c0b134ff64a9..62726eb44be0b 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -639,7 +639,7 @@ printer_read(struct file *fd, char __user *buf, size_=
t len, loff_t *ptr)
>  			 * The mutex is no longer held across the copy, so
>  			 * another call can be asleep for this data: wake it.
>  			 */
> -			wake_up_interruptible(&dev->rx_wait);
> +			wake_up_interruptible_all(&dev->rx_wait);
>  			spin_unlock_irqrestore(&dev->lock, flags);
>  			mutex_unlock(&dev->lock_printer_io);
>  			kfree(kbuf);
> @@ -667,7 +667,7 @@ printer_read(struct file *fd, char __user *buf, size_=
t len, loff_t *ptr)
>  	dev->current_rx_req =3D current_rx_req;
>  	dev->current_rx_bytes =3D current_rx_bytes;
>  	dev->current_rx_buf =3D current_rx_buf;
> -	wake_up_interruptible(&dev->rx_wait);
> +	wake_up_interruptible_all(&dev->rx_wait);
> =20
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  	mutex_unlock(&dev->lock_printer_io);

[Severity: Medium]
Should printer_read() keep wake_up_interruptible() instead of waking all
EPOLLEXCLUSIVE waiters on the data path?

Neither wakeup in printer_read() is a disconnect path: dev->unbinding and
dev->interface < 0 already exit with -ENODEV above, and the second call
runs unconditionally even when all unread data has been drained.  Because
EPOLLEXCLUSIVE uses WQ_FLAG_POLL_EXCLUSIVE, wake_up_interruptible()
already wakes all non-exclusive waiters plus one exclusive epoll instance.

Switching to wake_up_interruptible_all() wakes every EPOLLEXCLUSIVE epoll
instance while dev->lock is held with interrupts disabled, extending IRQ
latency linearly with the number of pollers and sending all of them to
contend on dev->lock_printer_io in printer_poll().  Only
__printer_reset_interface() should broadcast, while printer_read() should
only wake when current_rx_bytes or dev->rx_buffers still has unread data.

[Severity: High]
Can concurrent callers on the same open fd deadlock on dev->lock_printer_io
in printer_read(), introduced by commit "usb: gadget: f_printer: keep the
io requests reachable across disable"?

CPU0                              CPU1
printer_read()
  mutex_lock(&dev->lock_printer_io)
  pop only req from rx_buffers
  list_add(&req->list, &rx_copy)
  mutex_unlock(&dev->lock_printer_io)
  copy_to_user(...)
                                  printer_read()
                                    mutex_lock(&dev->lock_printer_io)
                                    rx_buffers is empty
                                    wait_event_interruptible(rx_wait, ...)
                                      (sleeps holding lock_printer_io)
  mutex_lock(&dev->lock_printer_io)  <-- blocks forever

CPU0 is stuck uninterruptibly waiting for lock_printer_io and can never
restore remaining unread bytes to dev->current_rx_bytes or return the
request to dev->rx_reqs, while CPU1 waits for that data (a concurrent
printer_write() sleeping on tx_wait while holding lock_printer_io hits the
same deadlock).

Separately, the wait_event_interruptible() condition in printer_read() only
checks !list_empty(&dev->rx_buffers) and ignores dev->current_rx_bytes, so
restoring unread bytes into dev->current_rx_bytes and waking dev->rx_wait
cannot wake a sleeping reader anyway.

[Severity: High]
Can two concurrent printer_read() calls leak a usb_request and its
USB_BUFSIZE buffer by overwriting dev->current_rx_req, also from commit
"usb: gadget: f_printer: keep the io requests reachable across disable"?

CPU0                              CPU1
printer_read()
  dequeue req1 from rx_buffers
  park req1 on rx_copy
  mutex_unlock(&lock_printer_io)
  copy_to_user(...)
                                  printer_read()
                                    dequeue req2 from rx_buffers
                                    park req2 on rx_copy
                                    copy_to_user(...) (short read)
                                    dev->current_rx_req =3D req2
  mutex_lock(&lock_printer_io)
  list_del_init(&req1->list)
  dev->current_rx_req =3D NULL  <-- req2 leaked

Once overwritten, req2 is on no list (neither rx_reqs, rx_buffers, nor
rx_copy), so its unread data is lost, the finite q_len RX pool drains until
RX stalls permanently, and printer_func_unbind() never frees it.

[Severity: Medium]
Does the dev->interface < 0 exit path just above this hunk in
printer_read() leak kbuf?

drivers/usb/gadget/function/f_printer.c:printer_read() {
    ...
	if (dev->interface < 0) {
		list_add(&current_rx_req->list, &dev->rx_reqs);
		spin_unlock_irqrestore(&dev->lock, flags);
		mutex_unlock(&dev->lock_printer_io);
		return -ENODEV;
	}
    ...
}

Unlike out_disabled and the other return paths, this branch (added in
commit "usb: gadget: f_printer: return the read request to the free list on
disable") returns without calling kfree(kbuf), leaking a USB_BUFSIZE buffer
whenever an interface disable races with copy_to_user().

> @@ -910,12 +910,27 @@ printer_poll(struct file *fd, poll_table *wait)
> =20
>  	spin_lock_irqsave(&dev->lock, flags);
> =20
> -	if (likely(!list_empty(&dev->tx_reqs)))
> -		status |=3D EPOLLOUT | EPOLLWRNORM;
> +	/*
> +	 * The interface can go away between the test above and this point,
> +	 * with dev->lock dropped, so the status built here can describe a
> +	 * device that is gone.  Test it again and report the disconnect the
> +	 * way the test above does.  A caller that is already asleep in
> +	 * poll(2) is not helped by this: the endpoint disable completes the
> +	 * queued requests with -ESHUTDOWN, rx_complete() wakes the queue, and
> +	 * its next call catches the disconnect at the first test.  What this
> +	 * changes is the status of the call that was running when the
> +	 * interface went away.
> +	 */
> +	if (READ_ONCE(dev->interface) < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;
> +	} else {
> +		if (likely(!list_empty(&dev->tx_reqs)))
> +			status |=3D EPOLLOUT | EPOLLWRNORM;
> =20
> -	if (likely(dev->current_rx_bytes) ||
> -			likely(!list_empty(&dev->rx_buffers)))
> -		status |=3D EPOLLIN | EPOLLRDNORM;
> +		if (likely(dev->current_rx_bytes) ||
> +				likely(!list_empty(&dev->rx_buffers)))
> +			status |=3D EPOLLIN | EPOLLRDNORM;
> +	}
> =20
>  	spin_unlock_irqrestore(&dev->lock, flags);
> =20

[Severity: Medium]
Should printer_poll() also check READ_ONCE(dev->unbinding) here and in the
first check before setup_rx_reqs()?

printer_func_unbind() sets dev->unbinding =3D true before calling
printer_reset_interface(), which must acquire dev->lock_reset before
setting dev->interface =3D -1.  During that window, printer_poll() still
submits RX requests and reports EPOLLIN or EPOLLOUT while printer_read()
and printer_write() already fail with -ENODEV on READ_ONCE(dev->unbinding).

> @@ -1063,9 +1078,13 @@ static void __printer_reset_interface(struct print=
er_dev *dev)
>  	 * run.  Wake them even when the interface was already down: a
>  	 * SET_INTERFACE that could not bring it back leaves it down with a
>  	 * waiter asleep, and that waiter still has to leave.
> +	 *
> +	 * The fd can be in more than one epoll instance registered with
> +	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after
> +	 * the first exclusive waiter, so wake every waiter.
>  	 */
> -	wake_up_interruptible(&dev->rx_wait);
> -	wake_up_interruptible(&dev->tx_wait);
> +	wake_up_interruptible_all(&dev->rx_wait);
> +	wake_up_interruptible_all(&dev->tx_wait);
>  }
> =20
>  static void printer_reset_interface(struct printer_dev *dev)

[Severity: High]
Can printer_reset_interface(), set_interface(), and printer_soft_reset()
sleep in atomic context by acquiring dev->lock_reset, introduced by commit
"usb: gadget: f_printer: keep the io requests reachable across disable"?

The composite core invokes these callbacks with cdev->lock held or in ep0
interrupt context:

  __composite_disconnect() [cdev->lock, irqs off]
    -> reset_config() -> printer_func_disable()
    -> printer_reset_interface() -> mutex_lock(&dev->lock_reset)

  composite_setup() [cdev->lock]
    -> printer_func_set_alt() -> set_interface()
    -> mutex_lock(&dev->lock_reset)

  composite_setup() [ep0 hardirq]
    -> printer_func_setup() -> printer_soft_reset()
    -> mutex_lock(&dev->lock_reset)

This triggers sleeping-in-atomic warnings on every enumeration, disconnect,
or reset, and deadlocks or panics if printer_func_unbind() is holding
dev->lock_reset when a USB setup or disconnect interrupt arrives.

[Severity: High]
Also from commit "usb: gadget: f_printer: keep the io requests reachable
across disable", does printer_func_bind() leave dev->unbinding set to true
after a configfs unbind and rebind cycle?

On configfs unbind, purge_configs_funcs() calls printer_func_unbind()
(which sets dev->unbinding =3D true) but preserves the struct usb_function
and struct printer_dev on cfg->func_list.  When configfs_composite_bind()
rebinds the gadget and calls printer_func_bind(), dev->unbinding is never
cleared, so every later SET_CONFIGURATION, SET_INTERFACE, read(), and
write() permanently fails with -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179841219812.1023.1=
0450969136779101254@gmail.com?part=3D4
