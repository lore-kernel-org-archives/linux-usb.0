Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652714;
	b=ROjc0Om3ZEcRK2LsqWACl4pm3QlEGeWMko83cghcIBQ6MUJPzKFEneEYEugy8+uHTark
	 uKIyIVOzahTTumfQZ9SGvQdamNKYPxX1AqwnQKa6Ul5+CgW2o8j/TFx60hvE/AX02+AS8
	 Z5gpXeAoAiFzoXlSwOm9wAnDruzbjuV9FeEebJkLLpDvyBMl3Gtk4dTxFd6sqPZonpgN7
	 qQgeuQ1+BRMTkFk+FsbRjDqEzKxPq1JjeQKGOhxOBtMYdDDnFrUGbdnk5jQO2UaF+UAaY
	 IdWidWsx5fWYyHc3c66oSeIh1Hmmo4fncI6wcjRpoyVi4qUb1IHZ4ZpXPb8cavCDnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7KqQzJKxZJXH4wiH6+DVIGsvtq0fxkzs5ZwJs3FInsU=;
	b=l9LhSxSzExkXjDfXOp9+Cux37eSub8dGx2HyCTV4gLyx9ouYGOhObE+lqawH9ZsrtOJr
	 WmGUA1PCMVi9A6Ozpr9T/CF01mvZjWaktzKLmh59qv6bAc7Ncw7ISBe4VnrPHMm9Xt4hS
	 DRzVaxly6fEScrNA5LYqpCqOn+0iHHkhpqVH5Ioq8AFiDw41BTD/bmEemqk+FDUx/VEdD
	 zHiGzQ+fK6KllAcq6si3fNdmKCUrWM9ueA5m34D11rJ0Ow/WPcqc+ZWmf4IHZ4NGdo1H8
	 17gW0gYUYDGVSt5Nzk2i7ZshLAmt+oXcJffdRr+S9/9kb7Zgidrywz2R9jkGMVM8ICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijhq3bNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7622606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijhq3bNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B5D1F00A10;
	Mon,  7 Dec 2026 14:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652714;
	bh=7KqQzJKxZJXH4wiH6+DVIGsvtq0fxkzs5ZwJs3FInsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ijhq3bNicS7bHTXaRxzssEOFfk3Zwx2GJ2SDQM7QcngLrW5fx9lDJuiEq7dCAENRR
	 0v8d8Jsv0sSQFTOmBUU2h+OabPtHcJZShHVa2tKIJAvdmvdAuH549X9+G+VbmZopNd
	 x2OrpKV5+2JOgEGLQ+dNn7fEjLJT7vtL80n1GNuxpNkVRKgW/gkHKkTv8P9zXsVqVq
	 LI4VmLVTRzUx5388bzC77zeSF3Rqc+26IpZ6Tgc3Y9IW7qD+UMZn9AUZvsKeNyObv5
	 V13zsntXANWWJ3aqmbO5pUHIba5z4pT7XPuMdrDWgAEDO051Jl74kat/RVtJID4wxo
	 z/qOD6jB//r/A==
Message-ID: <sashiko-outbox-254207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_printer: close the soft reset races
 with the data paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179665041689.952.4635177218870169882@gmail.com>
References: <179663633779.1169.4044301468421337171@gmail.com>
 <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:11:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_printer: uninterruptible mutex_lock() in
  printer_fsync()
- [Low] usb: gadget: f_printer: duplicate subject and incomplete commit
  message
- [Low] usb: f_printer: printer_write() skips tx_reqs_active tracking on
  set_interface
--

commit ca5772c80c5ccf34722f7bbc371b8f8bc3190723
Author: Ibrahim Zain <zeroxjacks@gmail.com>

> usb: gadget: f_printer: close the soft reset races with the data paths
>
> usb: gadget: f_printer: close the soft reset races with the data paths
>
> printer_soft_reset() runs from the control request context. It disables
> both endpoints and moves requests between the free and active lists while
> printer_write(), printer_read() and the completion handlers use the same
> requests from the file operations and completion context.
>
> printer_write() queued a request to the endpoint after dropping dev->lock.
> A reset in that gap returned the request to tx_reqs, the write queued it
> anyway, and the next write overwrote its buffer during the transfer. It n=
ow
> queues first and links the request onto tx_reqs_active under dev->lock if
> it is still unlinked.
>
> The reset also drained rx_reqs_active and tx_reqs_active. usb_ep_disable()
> completes queued requests but does not wait for handlers already running,
> so a handler could move its request after the reset had already moved it,
> and rx_complete() could then hand rx_buffers a buffer that setup_rx_reqs()
> had queued for DMA again. The reset no longer drains those lists; the
> handlers empty them.
>
> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

[Severity: Low]
The subject line is duplicated as the first line of the commit message
body.  The changelog also omits two locking changes from the diff: taking
dev->lock_printer_io in printer_fsync(), and locking dev->lock around the
RX state reset, rx_buffers drain, and dual dev->reset_printer updates in
printer_soft_reset().

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 29c8150a7d0ab..eeabbaf1fd7e9 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -687,20 +687,29 @@ printer_write(struct file *fd, const char __user *b=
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
> +		 * Check the interface first: if the gadget was unbound while the
> +		 * lock was dropped, req may already have been freed with the rest
> +		 * of the printer, so its list node must not be touched.  Only a
> +		 * request that reached the endpoint belongs on the active list,
> +		 * and it may have been completed and returned to the free list
> +		 * already.
> +		 */
>  		if (dev->interface < 0)
>  			goto out_disabled;
> +		if (list_empty(&req->list))
> +			list_add(&req->list, &dev->tx_reqs_active);
>  	}
> =20
>  	spin_unlock_irqrestore(&dev->lock, flags);

[Severity: Low]
Can printer_write() leave a queued request off dev->tx_reqs_active during
a concurrent set_interface()?

CPU0                                CPU1
printer_write()                     set_interface()
  dev->interface >=3D 0                 printer_reset_interface()
  spin_unlock(&dev->lock)               dev->interface =3D -1
                                      set_printer_interface()
                                        usb_ep_enable(dev->in_ep)
  usb_ep_queue(dev->in_ep, req) =3D=3D 0
  spin_lock(&dev->lock)
  dev->interface < 0 -> out_disabled  <-- req not added to tx_reqs_active
                                      dev->interface =3D number

Once set_interface() sets dev->interface =3D number, req is still in flight
on dev->in_ep while dev->tx_reqs_active is empty, so a subsequent
printer_fsync() can return 0 before the transfer completes.

> @@ -728,10 +737,12 @@ printer_fsync(struct file *fd, loff_t start, loff_t=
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

[Severity: High]
Can mutex_lock(&dev->lock_printer_io) wedge printer_fsync() in
uninterruptible sleep while holding inode_lock(inode)?

printer_read() holds dev->lock_printer_io across
wait_event_interruptible(dev->rx_wait, ...) waiting for host data.  In a
bidirectional daemon sharing one fd, an idle reader leaves a concurrent
fsync() unkillable while holding inode->i_rwsem.

Tracking active and submitting TX requests with a counter under dev->lock
would let printer_fsync() check for in-flight transfers without acquiring
dev->lock_printer_io.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179665041689.952.46=
35177218870169882@gmail.com?part=3D1
