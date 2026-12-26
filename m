Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285021;
	b=Va5G7uGXCmgYTmJRu/zc18CYlhZ2yyXEBwAaGdhLYGZKYP9st2RRYMJ4xsQMbVCZSLib
	 XNSz6HZwVywN/ImU85OueLcI9CyH7d9cZyDIoBYwGx+zRB7LekXo03KyHLMclpVYye5ta
	 ypVjTs6MA8LYbsXgzP0/5nraGbVon6AYEYyOX5wSrRQ/8pO15kKiA3xkxv8L8VADjjjXB
	 9+jeJnXUqHbYkNLiAqjfZvaNU3hfgi1RhczzKOQxedQ+3DFcX6aJcMuj2QaWYq3nU76sW
	 RcXDGaBg5mknoGfnOstnGPRLnY7jOEqpWiBjlH/cQWygGE/HNgwArSD3bHrS2dBQVuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e5UF2R0tO3llhS3RZspFlXYJQ2x1z4rJ0OUsTxV64YM=;
	b=DNUBOd9O1mftWXT8XI9mlOfPPQWhqvpxTyRsOso9EDXyecsQjWlivkEWReImeeb42T7S
	 3b16baXtoIS6GErXvw7oh2pX+HmKl/1PowBQkMgeBd3/IT9RbICGsFgq9vp+TWbk929Pt
	 Ox0YYNdbtBjadr7LpPCVBDzbxUvc6wogRgOxLULqEGFAyzQW7AP/8Th1olpeZhSyaUNMc
	 7v8D5iD4L4oNzev5CRlvszCWDvwrA0zzYS6OG/vlrz6UzA2sxiuaB2iNHIqqZMGGlHmRV
	 rryFw99ykh+eZwEj3vD/8Lzw/eVbcvq4veirWHujHhrFsEz6ssbH3vGTYxdMoefKrmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/WUh6G7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57763606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/WUh6G7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ABAA1F000D9;
	Sat, 26 Dec 2026 11:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285021;
	bh=e5UF2R0tO3llhS3RZspFlXYJQ2x1z4rJ0OUsTxV64YM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/WUh6G7Fo3k9el292qX5yW5WUpFJBTcQdhmBH5xFTv9jM33VlKUQfKPBHIv8/k8/
	 eoJ4EEEbU79UVrX+1O5WlM5VyztJVldHX+7beo1QvqzEqS2aMbdc9MsCJRQpzvfpe+
	 p/d8ow+4LcTuMWfC92AS4seNYKWpj1j4fTEqq3+iPJR7eW876hM48zc80iEy1Drw6X
	 aQNZ0DG1HjdfWJjqv5FPLjDOBHXZ8JFyFkMNMlsJyv1FkPMo4wnvLz3NqXIl92zNN4
	 3jcDK/YBr729k02UJEThaLaj+hkHDck/iAC/kQnheWuQl4vxfpszQ7RUMrlyWrRV8X
	 1ayXVjDyi9o3A==
Message-ID: <sashiko-outbox-288847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/4] usb: gadget: f_printer: return the read request
 to the free list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798284044.9794-3-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
 <1798284044.9794-3-zeroxjacks@gmail.com>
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
Date: Sat, 26 Dec 2026 11:37:00 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: f_printer: set_interface() fails to compile
- [High] usb: gadget: f_printer: unbind omits reset causing deadlock and
  leak
- [High] usb: gadget: f_printer: ignored wait return causes signal
  livelock
- [High] usb: gadget: f_printer: set_interface() setup_rx_reqs() list
  corruption
- [High] usb: gadget: f_printer: set_interface() build failure and
  dev->interface race
--

commit ae798e5488b8d2e00e3f88c9b37ae193b70b390d
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the read request to the free list on disable

When dev->interface goes negative while printer_read() drops dev->lock for
copy_to_user(), this commit returns current_rx_req to dev->rx_reqs before
returning -ENODEV instead of jumping to out_disabled.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 31e3469243205..8febe73c09ebf 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -558,8 +558,17 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> -			goto out_disabled;
> +		/*
> +		 * The interface went away while the lock was dropped for the
> +		 * copy, so current_rx_req is on no list.  Hand it back for
> +		 * unbind to free, the way printer_write() does.
> +		 */
> +		if (dev->interface < 0) {
> +			list_add(&current_rx_req->list, &dev->rx_reqs);
> +			spin_unlock_irqrestore(&dev->lock, flags);
> +			mutex_unlock(&dev->lock_printer_io);
> +			return -ENODEV;
> +		}
> =20
>  		if (!copied) {
>  			dev->current_rx_req =3D current_rx_req;

[Severity: High]
Can list_add(&current_rx_req->list, &dev->rx_reqs) corrupt dev->rx_reqs
and dev->rx_reqs_active when racing with set_interface()?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" calls setup_rx_reqs() from set_interface() without
holding dev->lock_printer_io.  Because setup_rx_reqs() drops dev->lock
across usb_ep_queue() and then links req onto dev->rx_reqs_active if
list_empty(&req->list) is true, a concurrent printer_read() can pop the
completed request off dev->rx_buffers before setup_rx_reqs() reacquires
dev->lock:

CPU0 (set_interface)             CPU1 (printer_read)
setup_rx_reqs()
  list_del_init(&req->list)
  spin_unlock(&dev->lock)
  usb_ep_queue(out_ep, req, ...)
  <rx_complete() adds req to rx_buffers>
                                 spin_lock_irqsave(&dev->lock, ...)
                                 list_del_init(&req->list)
                                 current_rx_req =3D req
                                 spin_unlock_irqrestore(&dev->lock, ...)
                                 copy_to_user(...)
  spin_lock(&dev->lock)
  if (list_empty(&req->list))
    list_add(&req->list,
             &rx_reqs_active)
                                 spin_lock_irqsave(&dev->lock, ...)
                                 list_add(&current_rx_req->list,
                                          &dev->rx_reqs)  <-- corrupts lists

Adding current_rx_req to dev->rx_reqs while it is already linked on
dev->rx_reqs_active cross-links both lists (the same happens on reset or
normal completion, and partial copies alias dev->current_rx_req with
dev->rx_reqs_active).

[Severity: High]
Can printer_func_unbind() deadlock on dev->lock_printer_io and leak active
requests when unbind runs without a prior disable?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" added mutex_lock(&dev->lock_printer_io) to
printer_func_unbind(), and comments in printer_read() and
printer_reset_interface() assume unbind takes the interface down first,
but printer_func_unbind() never calls printer_reset_interface(dev).

On a UDC without gadget->ops->pullup (or when !gadget->connected),
usb_gadget_disconnect_locked() returns without calling
driver->disconnect(), so gadget_unbind_driver() invokes
printer_func_unbind() directly while dev->interface is still >=3D 0.  If a
reader or writer is sleeping in wait_event_interruptible() holding
dev->lock_printer_io, rx_wait and tx_wait are never woken and unbind
deadlocks permanently.

Even with no sleeping I/O, the endpoints remain enabled with active
requests still queued, tripping WARN_ON(!list_empty(...)) on
tx_reqs_active and rx_reqs_active and leaking those requests.  Calling
printer_reset_interface(dev) before mutex_lock(&dev->lock_printer_io)
would avoid both.

[Severity: High]
Does ignoring the return value of wait_event_interruptible() in
printer_read() and printer_write() cause an unkillable busy-loop on
signals?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" added a retry jump when dev->rx_buffers or dev->tx_reqs
is still empty after waking:

drivers/usb/gadget/function/f_printer.c:printer_read() {
    ...
		wait_event_interruptible(dev->rx_wait,
				(likely(!list_empty(&dev->rx_buffers)) ||
				 unlikely(READ_ONCE(dev->interface) < 0)));
		spin_lock_irqsave(&dev->lock, flags);
		if (dev->interface < 0)
			goto out_disabled;

		if (list_empty(&dev->rx_buffers))
			goto retry;
    ...
}

When any signal (including SIGKILL) arrives while dev->interface >=3D 0 and
no buffer is ready, wait_event_interruptible() returns -ERESTARTSYS
immediately without sleeping, and the retry path spins forever while
holding dev->lock_printer_io, blocking other I/O and unbind.  Both
callers should check the wait return value and return -ERESTARTSYS after
dropping dev->lock_printer_io.

[Severity: High]
Does f_printer.c fail to compile in set_interface()?

Earlier commit "usb: gadget: f_printer: keep the io requests reachable
across disable" changed printer_reset_interface() to take a single
argument and removed interface_gone from struct printer_dev, but
set_interface() still references both:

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

This breaks compilation unconditionally whenever CONFIG_USB_F_PRINTER is
enabled.  In addition, WRITE_ONCE(dev->interface, number) runs outside
dev->lock, contradicting the commit message's statement that
dev->interface is stored with dev->lock held.

[Severity: High]
Can set_interface() race with printer_reset_interface() and leave
endpoints enabled or submit RX requests to a disabled endpoint?

usb_remove_function() invokes f->disable() -> printer_reset_interface()
without cdev->lock while composite_setup() runs set_interface() under
cdev->lock.  Because set_interface() enables the endpoints while
dev->interface is still -1 and later writes dev->interface outside
dev->lock before calling setup_rx_reqs():

CPU0 (set_interface)             CPU1 (usb_remove_function)
set_printer_interface(dev)
  usb_ep_enable(in_ep / out_ep)
                                 printer_func_disable()
                                   printer_reset_interface(dev)
                                     spin_lock_irqsave(&dev->lock, ...)
                                     READ_ONCE(dev->interface) < 0
                                     spin_unlock_irqrestore(...)
                                     /* skips usb_ep_disable() */
WRITE_ONCE(dev->interface, num)
spin_lock_irqsave(&dev->lock, ...)
setup_rx_reqs(dev)               <-- endpoints stay enabled, reqs queued

Conversely, if printer_reset_interface() runs between
WRITE_ONCE(dev->interface, number) and spin_lock_irqsave(&dev->lock,
flags), it disables the endpoints and sets dev->interface =3D -1, and
set_interface() then calls setup_rx_reqs() without rechecking
dev->interface < 0, submitting requests to a disabled endpoint.  (As
noted above, the stale printer_reset_interface(dev, false) calls and
dev->interface_gone write in this same block also fail to compile.)

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798284044.7704-1-z=
eroxjacks@gmail.com?part=3D2
