Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644419;
	b=ruMPz7oaRMt66j3S+zXfofT0lpDdkrjbSsBO525hxNVuAeA68SUeWZdZbMWXIMT+7iw6
	 9VnLdqWOgBhM48ySvXfNaYjqkhILK8CNhczvLRJzTf7mjTLQ2+n2xtpaAJ2qVCHDWuyqW
	 2X/xSzqEfewDfZbemHqcNHR1tuJ5gX9aH8VVEAljpR7YKHR4jP6rJuopHGryjCaAnyOux
	 kIt03cnT1ryUvVbTgtiwPC5Jd9Gfp8wCBNjExg8K2Xyfsh9i8sfoV5q3ggoF+pxMF0iuh
	 3gSE0XYTHh2Is8UB3M4ESQAOSAj2U7ERHDH9WQmSS0ck+pTkyCGzNYjBSm5qtjgH8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SWCVw3gK1yWiS4TlmdJK95yHtPxEBjCGfgkyssMHF0I=;
	b=cX+wMDMAaW+DUrHECt21xoV82MR9CS5TKvAqIeAuFcBq9a6BbjLsy/uNlUlVgRJLHEer
	 fpY0iYAdqm4AuaRsgir21iR5LOLZY6gjy7By6QIgEPeuFcNI5VNX2Cr1zpaZZJqNXLux2
	 9yDoWOKu/QXl20FOG8NJxNZsh5MQ5DlF4o1GfXDjV1lyymozoznDwK70wqOby54tMfB8c
	 /MP4AtAwWVkEbGjicsfNOWwIYZdrUqERALqU24mraA8ExswJUeG0bzFZudXBObbBdqm9o
	 znJpI+j90lFgJccJaQJI7rzGuZyCvyMgGnn3856l7IHbvt1GXW9RCQpDgvzyO+hP8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTvBesmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25EE606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTvBesmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398761F00A07;
	Mon,  7 Dec 2026 11:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644419;
	bh=SWCVw3gK1yWiS4TlmdJK95yHtPxEBjCGfgkyssMHF0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CTvBesmhXLBPRuMG7fh88elUsOeqeL226XyDCo6TZK4o1ZdBSISaCJPiyTvGv9E68
	 ZXIqLDy+Eak0f2nB1fTwrfMYvoDmA3sZZu/xlQuKQdV79qNQss7pIZhK3KVp3I41SV
	 ocxiiM95SmExfhq+SvPmUyrUCXad17WJHZdR1gT+akw66TnqYngCMVeO3l+U6l60O3
	 DqszEDJ1oCI50Ai81KtNLah8dluKmkh51vlJv5KSyXw/YE6D35950FBZ8FTJboCP54
	 Y/5jFEb6sIfHsPCvPTUhDeaEqwAeKgkMLE+s/KgpGu0+eCkByughb73tp446MkPmow
	 33KcqTV5GVyVw==
Message-ID: <sashiko-outbox-253947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_printer: close the soft reset races
 with the data paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179664282351.999.17952148785051709278@gmail.com>
References: <179663633779.1169.4044301468421337171@gmail.com>
 <179664282351.999.17952148785051709278@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:53:38 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: f_printer: printer_fsync() holds lock_printer_io
  while sleeping
- [Medium] usb: gadget: f_printer: unlocked reset_printer write in
  printer_soft_reset()
- [Medium] usb: gadget: f_printer: use-after-free of req in
  printer_write()
- [Medium] usb: gadget: f_printer: req UAF in printer_write() before
  interface check
- [Low] usb: gadget: f_printer: duplicated subject line in commit
  message body
--

commit ed189fcfacd0d81cd9e56dc57f965b70da3276a1
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: close the soft reset races with the data paths

This commit changes printer_write() to link requests onto tx_reqs_active
after usb_ep_queue(), takes lock_printer_io in printer_fsync(), and
updates printer_soft_reset() to synchronize RX cleanup under dev->lock
while leaving active list draining to completion handlers.

> usb: gadget: f_printer: close the soft reset races with the data paths
>
> usb: gadget: f_printer: close the soft reset races with the data paths

[Severity: Low]
This isn't a bug, but the subject line is duplicated as the first line of
the commit message body.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 29c8150a7d0ab..477311a89caa5 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -687,18 +687,24 @@ printer_write(struct file *fd, const char __user *b=
uf, size_t len, loff_t *ptr)
>  		if (dev->interface < 0)
>  			goto out_disabled;
> =20
> -		list_add(&req->list, &dev->tx_reqs_active);
> -
>  		/* here, we unlock, and only unlock, to avoid deadlock. */
>  		spin_unlock(&dev->lock);
>  		value =3D usb_ep_queue(dev->in_ep, req, GFP_ATOMIC);
>  		spin_lock(&dev->lock);
>  		if (value) {
> -			list_move(&req->list, &dev->tx_reqs);
> +			list_add(&req->list, &dev->tx_reqs);
>  			spin_unlock_irqrestore(&dev->lock, flags);
>  			mutex_unlock(&dev->lock_printer_io);
>  			return -EAGAIN;
>  		}
> +
> +		/*
> +		 * Only a request that reached the endpoint belongs on the
> +		 * active list, and the request may already have been completed
> +		 * and returned to the free list while the lock was dropped.
> +		 */
> +		if (list_empty(&req->list))
> +			list_add(&req->list, &dev->tx_reqs_active);
>  		if (dev->interface < 0)
>  			goto out_disabled;
>  	}

[Severity: Medium]
Can checking list_empty(&req->list) before dev->interface < 0 cause a
use-after-free of req during gadget unbind?

CPU0                                 CPU1
printer_write()
  spin_unlock(&dev->lock)
  usb_ep_queue(dev->in_ep, req, ...)
                                     gadget_unbind_driver()
                                       ... -> printer_reset_interface()
                                         usb_ep_disable(dev->in_ep)
                                           tx_complete() -> req on tx_reqs
                                         spin_lock_irqsave(&dev->lock, ...)
                                         dev->interface =3D -1
                                         spin_unlock_irqrestore(&dev->lock)
                                       ... -> printer_func_unbind()
                                         printer_req_free(dev->in_ep, req)
  spin_lock(&dev->lock)
  if (list_empty(&req->list))  <-- use-after-free

printer_func_unbind() runs without taking dev->lock or
dev->lock_printer_io, and cdev_del() does not wait for open file
descriptors, so it frees every request on dev->tx_reqs while
printer_write() is still active.  Before this patch, a successful
usb_ep_queue() jumped straight to checking dev->interface < 0 without
touching req again.

Checking dev->interface < 0 before touching req->list closes this
regression because printer_reset_interface() sets dev->interface =3D -1
under dev->lock before printer_func_unbind() frees the requests.

> @@ -728,10 +734,12 @@ printer_fsync(struct file *fd, loff_t start, loff_t=
 end, int datasync)
>  	int			tx_list_empty;
> =20
>  	inode_lock(inode);
> +	mutex_lock(&dev->lock_printer_io);
>  	spin_lock_irqsave(&dev->lock, flags);
> =20
>  	if (dev->interface < 0) {
>  		spin_unlock_irqrestore(&dev->lock, flags);
> +		mutex_unlock(&dev->lock_printer_io);
>  		inode_unlock(inode);
>  		return -ENODEV;
>  	}
> @@ -744,6 +752,7 @@ printer_fsync(struct file *fd, loff_t start, loff_t e=
nd, int datasync)
>  		wait_event_interruptible(dev->tx_flush_wait,
>  				(likely(list_empty(&dev->tx_reqs_active))));
>  	}
> +	mutex_unlock(&dev->lock_printer_io);
>  	inode_unlock(inode);
> =20
>  	return 0;

[Severity: High]
Can holding dev->lock_printer_io across wait_event_interruptible() in
printer_fsync() stall concurrent I/O and leave fsync() in an unkillable
D-state hang?

Both printer_read() and printer_write() hold dev->lock_printer_io across
unbounded waits for the USB host, so a concurrent printer_fsync() that
acquires inode_lock(inode) and calls mutex_lock(&dev->lock_printer_io)
blocks uninterruptibly while holding inode->i_rwsem.

Conversely, while printer_fsync() sleeps waiting for tx_reqs_active to
drain, concurrent printer_poll(), printer_read() (including O_NONBLOCK),
and printer_write() calls all block on dev->lock_printer_io.  Note that
printer_poll() only holds dev->lock_printer_io around setup_rx_reqs() and
drops it before waiting.

Tracking in-flight or submitting TX requests with a counter under
dev->lock (or at least releasing dev->lock_printer_io before sleeping and
using mutex_lock_interruptible()) avoids both regressions.

> @@ -918,19 +927,31 @@ static int set_interface(struct printer_dev *dev, u=
nsigned number)
>  static void printer_soft_reset(struct printer_dev *dev)
>  {
>  	struct usb_request	*req;
> +	unsigned long		flags;
> +
> +	dev->reset_printer =3D 1;
> =20
> +	/*
> +	 * usb_ep_disable() completes every request still queued to the
> +	 * endpoint before it returns, so the active lists are emptied by the
> +	 * completion handlers themselves.  The reset must not move those
> +	 * requests: a handler that was already entered runs after this and
> +	 * still owns its request, and setup_rx_reqs() or printer_write() may
> +	 * have queued it again by then.
> +	 */
>  	if (usb_ep_disable(dev->in_ep))
>  		DBG(dev, "Failed to disable USB in_ep\n");
>  	if (usb_ep_disable(dev->out_ep))
>  		DBG(dev, "Failed to disable USB out_ep\n");
> =20
> +	spin_lock_irqsave(&dev->lock, flags);
> +
>  	if (dev->current_rx_req !=3D NULL) {
>  		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
>  		dev->current_rx_req =3D NULL;
>  	}
>  	dev->current_rx_bytes =3D 0;
>  	dev->current_rx_buf =3D NULL;
> -	dev->reset_printer =3D 1;
> =20
>  	while (likely(!(list_empty(&dev->rx_buffers)))) {
>  		req =3D container_of(dev->rx_buffers.next, struct usb_request,
> @@ -939,19 +960,7 @@ static void printer_soft_reset(struct printer_dev *d=
ev)
>  		list_add(&req->list, &dev->rx_reqs);
>  	}
> =20
> -	while (likely(!(list_empty(&dev->rx_reqs_active)))) {
> -		req =3D list_first_entry(&dev->rx_reqs_active,
> -				       struct usb_request, list);
> -		list_del_init(&req->list);
> -		list_add(&req->list, &dev->rx_reqs);
> -	}
> -
> -	while (likely(!(list_empty(&dev->tx_reqs_active)))) {
> -		req =3D container_of(dev->tx_reqs_active.next,
> -				struct usb_request, list);
> -		list_del_init(&req->list);
> -		list_add(&req->list, &dev->tx_reqs);
> -	}
> +	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Medium]
Can moving dev->reset_printer =3D 1 outside dev->lock and ahead of
usb_ep_disable() cause a data race and let printer_read() or
printer_write() miss a soft reset?

CPU0                                 CPU1
                                     printer_soft_reset()
                                       dev->reset_printer =3D 1
                                       usb_ep_disable(dev->in_ep)
printer_read()
  spin_lock_irqsave(&dev->lock, ...)
  dev->reset_printer =3D 0
  /* pops pre-reset rx_buffers */
  spin_unlock_irqrestore(&dev->lock)
  copy_to_user(...)
                                       usb_ep_disable(dev->out_ep)
                                       spin_lock_irqsave(&dev->lock, ...)
                                       /* drains rx_buffers, no reset set */
                                       spin_unlock_irqrestore(&dev->lock)
                                       usb_ep_enable(...)
  spin_lock_irqsave(&dev->lock, ...)
  if (dev->reset_printer)  /* 0! */  <-- reset missed

Every other access to dev->reset_printer is under dev->lock.  When
printer_read() clears dev->reset_printer while printer_soft_reset() is
inside usb_ep_disable(), it returns stale pre-reset bytes and saves any
unread remainder back into dev->current_rx_req after the reset finishes;
printer_write() can similarly submit pre-reset TX data instead of
returning -EAGAIN.

Setting dev->reset_printer =3D 1 under dev->lock both before
usb_ep_disable() and again inside the post-disable dev->lock section (or
using a reset generation counter under dev->lock) closes both the data
race and the lost-reset window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179664282351.999.17=
952148785051709278@gmail.com?part=3D1
