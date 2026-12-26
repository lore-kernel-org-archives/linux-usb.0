Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284822;
	b=Fj3G5eVGhiHenf0A1n1QLlj1N0CxwyI+k+Ka7J13WmaFmGg9AziyiGJk3uBiXAn7a6G4
	 5nia7jD+wIgYPJMS/0iBR4bjUgJbvsMKNl26aVD2Frw6II6fdUpDeKJ1cJ62w9TmMpawh
	 CYogVY+SWpiJyobbRaW67Ymyz9+1x+vll2C1PIFFcBP9LtljgKWiorX699huDlUdEPmK+
	 2NhV13ltG3rlKOKylug5GxkSzoFcBL8tRyk7OpRCn+AvXBQRqm/cDmP3S/3Sf1YSGVEqd
	 knJ7WTYKvRwWfv/+TiVMJgsJ6L03VxMhQ4EOR1INf4vv1loU/kuP96DLH4AIFFJvzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YnJpVQ8r3trci9T1/n6DzvA3H59JEXQIxcBEH8z3ZpA=;
	b=Kxv5uItNw7IPNZLgNSMzgAxya7BDzJojca/+F9FxJ+FaMGpuZKYifULY5/+7CV/ty5xO
	 EpUEI5blKM/xQsxWfA6OPWjSLnl0S7apo63n7a9EKgt2GOIs+gCfqKJ2JmNLeaP5f1b92
	 Fuyg4VxDtw+C71+rvTLX9/zVhRHe6lg5blV/UCJZUK52WM0vjyrGjjsrSrzYnj1xi8kAI
	 8CbCS8eY2IGhitCpu1/PMVHFfHhsAfxllEeadY9KNHSYr4/FnT9SAxOffb+LPwSI2fLti
	 z5UDkHOIs4foHTYBjDCm1iR++dSZJp+j3gc/U2OE+WqgEksw+DqM0hluZv6NX98BbOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9eyZjGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84569606A321
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9eyZjGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1648E1F000D9;
	Sat, 26 Dec 2026 11:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798284822;
	bh=YnJpVQ8r3trci9T1/n6DzvA3H59JEXQIxcBEH8z3ZpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9eyZjGcBvaXt5JmPsJ6QLBARBz2E1SPyYCgxnqqF0j3KWhKl8qIZi3bo+7qKKeAK
	 KkXZpgBBnApRtIeMQaNftgu8Ben+dVeNGJGvARQwDcZbbi5GoVDGBkbSDNdQCsaGaS
	 LjUNrByqRVBAcSEVVpFcbON5Oq7rXtgx3ID4a0n59FKf7V1nsN0zGRXl8SDvaqjz5t
	 DcEpDu5spQzqmU8mnINIMXAWYtVcxJJaqF+DBfYQA5rOqA1cVKqikeYLCDhHm/MJuA
	 tpOMMe4G2M72yYIBGzVnuQ1IKRywI81tM1888xxy12ZN8Wvv0g2dDDjxV4P0CixvHI
	 cQrINHD+t5PlQ==
Message-ID: <sashiko-outbox-288844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] usb: gadget: f_printer: report the disconnect to
 pollers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798284044.6424-5-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
 <1798284044.6424-5-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 11:33:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: gadget: f_printer: build failure in set_interface()
- [High] usb: gadget: f_printer: signal busy-loop in printer_read() and
  printer_write()
- [High] usb: gadget: f_printer: missing interface reset in
  printer_func_unbind()
- [High] usb: gadget: f_printer: RX list race from setup_rx_reqs() in
  set_interface()
--

commit c237f3e5958fee2f34ab6c12ad4c97ccd6f88615
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: report the disconnect to pollers

This commit rechecks dev->interface under dev->lock in printer_poll()
before building the readiness mask so a concurrent disconnect reports
EPOLLERR | EPOLLHUP.  It also switches printer_reset_interface() to
wake_up_interruptible_all() so every EPOLLEXCLUSIVE waiter is woken.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 5278cc59ed76a..302f84639b3e2 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -827,12 +827,23 @@ printer_poll(struct file *fd, poll_table *wait)
>  	poll_wait(fd, &dev->tx_wait, wait);
> =20
>  	spin_lock_irqsave(&dev->lock, flags);
> -	if (likely(!list_empty(&dev->tx_reqs)))
> -		status |=3D EPOLLOUT | EPOLLWRNORM;
> =20
> -	if (likely(dev->current_rx_bytes) ||
> -			likely(!list_empty(&dev->rx_buffers)))
> -		status |=3D EPOLLIN | EPOLLRDNORM;
> +	/*
> +	 * The interface can go away between the check above and this point,
> +	 * with dev->lock dropped, so the status built here can describe a
> +	 * device that is gone.  Test dev->interface again before returning
> +	 * it, and report the disconnect the way the check above does.
> +	 */
> +	if (READ_ONCE(dev->interface) < 0) {
> +		status =3D EPOLLERR | EPOLLHUP;
> +	} else {
> +		if (likely(!list_empty(&dev->tx_reqs)))
> +			status |=3D EPOLLOUT | EPOLLWRNORM;
> +
> +		if (likely(dev->current_rx_bytes) ||
> +				likely(!list_empty(&dev->rx_buffers)))
> +			status |=3D EPOLLIN | EPOLLRDNORM;
> +	}
> =20
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: High]
Does printer_func_unbind() ever reset dev->interface before taking
dev->lock_printer_io?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" added mutex_lock(&dev->lock_printer_io) to
printer_func_unbind(), and the comments in printer_read() and
printer_reset_interface() assume unbind takes the interface down first,
but printer_func_unbind() never calls printer_reset_interface(dev).

On a UDC without ops->pullup, usb_gadget_disconnect_locked() returns
-EOPNOTSUPP without invoking driver->disconnect(), and configfs
purge_configs_funcs() calls f->unbind() directly without f->disable().
In that path dev->interface stays non-negative, so printer_poll() does
not report EPOLLERR | EPOLLHUP and a blocked printer_read() or
printer_write() holding dev->lock_printer_io deadlocks
printer_func_unbind() permanently.

Without a blocked reader or writer, the endpoints stay enabled, hitting
the WARN_ON checks on tx_reqs_active and rx_reqs_active, leaking
in-flight requests, and risking a use-after-free when they complete.
Calling printer_reset_interface(dev) at the start of
printer_func_unbind() before locking dev->lock_printer_io would close
this gap.

[ ... ]

> @@ -971,9 +982,13 @@ static void printer_reset_interface(struct printer_d=
ev *dev)
>  	 * run.  Wake them even when the interface was already down: a
>  	 * SET_INTERFACE that could not bring it back leaves it down with a
>  	 * waiter asleep, and that waiter still has to leave.
> +	 *
> +	 * The fd can be in more than one epoll instance registered with
> +	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after the
> +	 * first exclusive waiter, so wake every waiter.
>  	 */
> -	wake_up_interruptible(&dev->rx_wait);
> -	wake_up_interruptible(&dev->tx_wait);
> +	wake_up_interruptible_all(&dev->rx_wait);
> +	wake_up_interruptible_all(&dev->tx_wait);

[Severity: High]
Can a pending signal put printer_read() and printer_write() into an
unkillable busy-loop?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" added retry loops after wait_event_interruptible() in
both functions without checking its return value:

drivers/usb/gadget/function/f_printer.c:printer_read() {
	...
		wait_event_interruptible(dev->rx_wait,
				(likely(!list_empty(&dev->rx_buffers)) ||
				 unlikely(READ_ONCE(dev->interface) < 0)));
		spin_lock_irqsave(&dev->lock, flags);
		if (dev->interface < 0)
			goto out_disabled;
		...
		if (list_empty(&dev->rx_buffers))
			goto retry;
}

When any signal (even SIGKILL) arrives while dev->rx_buffers is empty
and dev->interface >=3D 0, wait_event_interruptible() immediately returns
-ERESTARTSYS without sleeping and the code jumps back to retry forever
while holding dev->lock_printer_io, which also blocks printer_poll()
and printer_func_unbind().  printer_write() has the same loop on
dev->tx_wait and dev->tx_reqs; checking for -ERESTARTSYS before
retrying would fix both.

>  }
> =20
>  /* Change our operational Interface. */

[Severity: High]
Does set_interface() still compile with CONFIG_USB_F_PRINTER enabled?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" left calls to a two-argument printer_reset_interface()
and a write to a nonexistent dev->interface_gone field in
set_interface():

drivers/usb/gadget/function/f_printer.c:set_interface() {
	...
	printer_reset_interface(dev, false);

	result =3D set_printer_interface(dev);
	if (result) {
		printer_reset_interface(dev, false);
	} else {
		WRITE_ONCE(dev->interface, number);
		WRITE_ONCE(dev->interface_gone, false);
	...
}

printer_reset_interface() takes only struct printer_dev *dev and
struct printer_dev has no interface_gone member, so building
f_printer.c fails unconditionally.

[Severity: High]
Can calling setup_rx_reqs() from set_interface() without
dev->lock_printer_io corrupt dev->rx_reqs_active and dev->rx_reqs?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" added setup_rx_reqs(dev) to set_interface() after
exposing dev->interface >=3D 0.  Because setup_rx_reqs() drops dev->lock
across usb_ep_queue() and relies on list_empty(&req->list) afterward to
decide whether the request already completed, a concurrent
printer_read() can dequeue the completed request before setup_rx_reqs()
re-acquires dev->lock:

CPU0 (set_interface)            CPU1 (printer_read)
setup_rx_reqs()
  list_del_init(&req->list)
  spin_unlock(&dev->lock)
  usb_ep_queue(dev->out_ep, ...)
  <rx_complete -> rx_buffers>
                                spin_lock_irqsave(&dev->lock)
                                pop req from rx_buffers
                                list_del_init(&req->list)
                                current_rx_req =3D req
                                spin_unlock_irqrestore(&dev->lock)
  spin_lock(&dev->lock)
  list_empty(&req->list) true
  list_add(&req->list,
           &dev->rx_reqs_active)
                                copy_to_user(...)
                                spin_lock_irqsave(&dev->lock)
                                list_add(&req->list,
                                         &dev->rx_reqs) <-- corrupts lists

When printer_read() returns current_rx_req to dev->rx_reqs without
unlinking it from dev->rx_reqs_active, the double list_add corrupts
both lists and can lead to a use-after-free when printer_func_unbind()
frees the requests.  A concurrent setup_rx_reqs() from printer_read()
or printer_poll() can similarly re-pop a zero-length or failed request
from dev->rx_reqs and submit it a second time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798284044.7704-1-z=
eroxjacks@gmail.com?part=3D4
