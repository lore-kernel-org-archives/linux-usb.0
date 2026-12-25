Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219361;
	b=X4TXtBLhz5iGm3B9tK5O6PIdBnLASldJErgm8RRe2glmHsqnWY8OCUVEU4splxKEz6XN
	 c+exB4QI511ssBWtZ6+X288Qsmd3CYyIay4B58qdIhbpUfeaCF1MV7e9CVTSeLSwNDf3F
	 cXkKBlhWwUjS4y0uNIQhM4LaP49oGH5ULwB1rYQcfvWIBSCiVd2GIcd7OcdRTrJBr5/QI
	 ComhXSiiYeoggPvTsEdWNF9BMz7ltIaILIE142UzAuV32lJEfy/GCDvEubS+BKSQC4geQ
	 DGn3tVAjErxSlEZ7ufowhyku77p2AGCNEhGJ6obtBhuCBxsFCdjJvDBscLekuRq/tng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2+jxfIyY6odSu7n/ngOBVNOIoT54jiFAcZFXh6QcvAw=;
	b=CZ9YjrmMMeUqMUrJT+E9YNno/eIymFU+KHzR9sGYmmScYLTDNsWpVQjRQzUhn30+g2oR
	 xCmCDYqytaEWz86mEUWmwT1HuX7lxvTCVVzjYo6GfxqOiEXzVS90fJgwhkDy59dCaV2E1
	 NPaC/v69aPBA8A8PjQf3uJjXgUKfOtkPaRYdSCkp6qS5y5bDPLY+B3+xFbfZT2S08bpm7
	 +AJa99knbVe6CwG0FJFgeG3aDYt5nU4L6eWhP/giIZjU5Y4DnJeY3N7tUPcu2cj7XaCOG
	 a5okxRQX+nd4wNbB9ImKSg9eP5bjKGbkRzwtjwnqvP85rNzC2J4KXdyoLXHXEYYMZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSJ336FU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A73D606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSJ336FU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6B31F000D9;
	Fri, 25 Dec 2026 17:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798219361;
	bh=2+jxfIyY6odSu7n/ngOBVNOIoT54jiFAcZFXh6QcvAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSJ336FU2+ZAXfvcBtx2heOrV4449VFU6IG45DaKD2PliFn2rXOPlnLEmdStAdKdA
	 a6N7OODXdJvUjK6415MI98D7lvql39Kkhcv+80qQmNfowE4jry5LohN9GkTPPHn1gA
	 iM4hQ1e3dSnMHVCtPsAQLLedcSMD1nJD2PveB5IA8qytURKKh1auiDlApdddZ571aw
	 fsJ3yzinhkrbrOGu+uZqO8BWoUVFLzbgLBuwJLSqllxLPOqcS+mK9Vckm2QU6OMEd+
	 rlOXc6SzA8nI1TWfPJthETycq8ozrp6SQOqKht6gIBkA2PYgkfVnqqse8C+h+yVrD2
	 B/b4ZjaqD6Vgw==
Message-ID: <sashiko-outbox-288367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] usb: gadget: f_printer: keep the io requests
 reachable across disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225170335.1019-2-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
 <20261225170335.1019-2-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 17:22:40 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: gadget: f_printer: unbind blocks on user faults via
  lock_printer_io
- [Low] usb: gadget: f_printer: data race on dev->interface in
  read/write wait paths
- [Low] usb: gadget: f_printer: disconnect wakes only one EPOLLEXCLUSIVE
  poller
- [Low] usb: gadget: f_printer: lock mismatch between unbind and
  printer_poll()
--

commit 2487043986930fa2bc6789fdeb93a03c474877be
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: keep the io requests reachable across disable

This commit returns the in-progress TX request to dev->tx_reqs when
printer_write() sees dev->interface < 0 after copy_from_user(), holds
dev->lock_printer_io across printer_func_unbind(), and checks
dev->interface < 0 in the read/write wait loops while waking both wait
queues in printer_reset_interface().

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..cafad1d7c0769 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -492,7 +492,8 @@ printer_read(struct file *fd, char __user *buf, size_=
t len, loff_t *ptr)
> =20
>  		/* Sleep until data is available */
>  		wait_event_interruptible(dev->rx_wait,
> -				(likely(!list_empty(&dev->rx_buffers))));
> +				(likely(!list_empty(&dev->rx_buffers)) ||
> +				 unlikely(dev->interface < 0)));
>  		spin_lock_irqsave(&dev->lock, flags);
>  		if (dev->interface < 0)
>  			goto out_disabled;

[Severity: Low]
Does reading dev->interface here (and in the matching wait in
printer_write()) without dev->lock or READ_ONCE() introduce a data race?

printer_reset_interface() writes dev->interface =3D -1 and set_interface()
writes dev->interface =3D number without WRITE_ONCE(), and set_interface()
does so without holding dev->lock.  Using READ_ONCE()/WRITE_ONCE() on
dev->interface (and taking dev->lock around the store in set_interface())
would avoid the data race.

[ ... ]

> @@ -894,6 +905,10 @@ static void printer_reset_interface(struct printer_d=
ev *dev)
>  	dev->out_ep->desc =3D NULL;
>  	dev->interface =3D -1;
>  	spin_unlock_irqrestore(&dev->lock, flags);
> +
> +	/* release a reader or a writer that is waiting on the interface */
> +	wake_up_interruptible(&dev->rx_wait);
> +	wake_up_interruptible(&dev->tx_wait);
>  }

[Severity: Low]
Should these use wake_up_interruptible_all() instead of
wake_up_interruptible()?

When a dup'd /dev/g_printerN fd is added to multiple epoll instances with
EPOLLEXCLUSIVE, wake_up_interruptible() passes nr_exclusive =3D 1 and
key =3D NULL, so __wake_up_common() stops after waking the first
EPOLLEXCLUSIVE poller.  The remaining pollers stay asleep in epoll_wait()
instead of waking to observe EPOLLERR | EPOLLHUP on disconnect.

[ ... ]

> @@ -1452,6 +1467,15 @@ static void printer_func_unbind(struct usb_configu=
ration *c,
> =20
>  	dev =3D func_to_printer(f);
> =20
> +	/*
> +	 * printer_write() can hold one of these requests off the free
> +	 * list, with dev->lock dropped, for as long as copy_from_user()
> +	 * takes.  It puts the request back before it drops
> +	 * lock_printer_io, so wait for that here and keep new writers
> +	 * out until the requests are gone.
> +	 */
> +	mutex_lock(&dev->lock_printer_io);

[Severity: Medium]
Can taking dev->lock_printer_io uninterruptibly here allow a stalled user
page fault to hang UDC and configfs teardown in D-state?

printer_write() and printer_read() hold dev->lock_printer_io across
copy_from_user() and copy_to_user(), which can block indefinitely on a
user-controlled fault such as a FUSE mapping or userfaultfd.  Because
/dev/g_printerN is single-open, a stalled fault previously only blocked
that open fd, whereas printer_func_unbind() runs with gi->lock and
device_lock(&gadget->dev) held.

Copying through a bounce buffer before taking a usb_request off tx_reqs
would avoid holding a detached request across copy_from_user() so unbind
does not need to wait on user faults.

[ ... ]

> @@ -1486,6 +1510,8 @@ static void printer_func_unbind(struct usb_configur=
ation *c,
>  		printer_req_free(dev->out_ep, req);
>  	}
>  	usb_free_all_descriptors(f);
> +
> +	mutex_unlock(&dev->lock_printer_io);
>  }

[Severity: Low]
Does holding only dev->lock_printer_io in printer_func_unbind() actually
serialize list teardown against printer_poll()?

The commit message states that printer_poll() holds lock_printer_io while
using these lists, but it drops lock_printer_io before poll_wait() and
then inspects the lists under dev->lock only (without rechecking
dev->interface < 0):

drivers/usb/gadget/function/f_printer.c:printer_poll() {
    ...
	mutex_unlock(&dev->lock_printer_io);

	poll_wait(fd, &dev->rx_wait, wait);
	poll_wait(fd, &dev->tx_wait, wait);

	spin_lock_irqsave(&dev->lock, flags);
	if (likely(!list_empty(&dev->tx_reqs)))
		status |=3D EPOLLOUT | EPOLLWRNORM;

	if (likely(dev->current_rx_bytes) ||
			likely(!list_empty(&dev->rx_buffers)))
		status |=3D EPOLLIN | EPOLLRDNORM;

	spin_unlock_irqrestore(&dev->lock, flags);
}

Because printer_func_unbind() drains dev->tx_reqs and dev->rx_buffers
without dev->lock, a concurrent printer_poll() can observe partially
drained lists and return spurious EPOLLOUT or EPOLLIN readiness during
unbind.  Splicing the lists under dev->lock in printer_func_unbind() and
rechecking dev->interface < 0 under dev->lock in printer_poll() would
keep both paths synchronized, and the commit message description of
printer_poll() should be updated to match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225170335.1019=
-1-zeroxjacks@gmail.com?part=3D1
