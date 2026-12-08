Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690220;
	b=dbdPG/aRxHTcZ9v3XkyhS3Vg3VkMQtBXrE56S29LCO53Kd+IUzUn7G/jJvTydTfABqgv
	 7d4FC2+bI7nzqAnnNEads8y2temH/iWgTGW2nUOlt3BqztinWu7g+wTEV79YoaisZUhvc
	 aVvzKyyBKntSKlRJnkXTY0mOf7Y9J0thezlgFeA0rEU+fRt+h15kDnwpwSx1gZqVkhQ+X
	 JojWjX3WHGxMxpsac8ZjVJdIZzxDu6/HaTSQcDwoEf4GpRF6FPc0ME/I3f1Z8dis/ECxg
	 Tv1I5v154mSx0LBY0LDQ4OT9S7apj3f9aWrAjKXuH8/+dOnHptyEUTNccyGHNLe+Ezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5+4AjGkCmJzLgQQu9gsmCHi+JkADLXf4m8eVclP85ck=;
	b=W7dkL3OwICe96I31vn2SId2g45BmuxHrGjObMkQ6Ufkms3HPZWW6U1/SAfH/BOh2CKSt
	 OlEVSSFR7v6KvyPo1KpLJc4I3ZyJhJ1t/vwI2JnVa2f8nGPqSXxSL0vJEf9jboqTn65al
	 iF9ay6/wqtnuwm7pGazqI9wJt1HrtLPeFQzZsUT64zdxVPwKBfdif27EsyGx1ZAdw8435
	 2tGW9vDNNfIp0/0TaZ29A6ueVz9ehq7eRi7+VislLBljuGtfT1uUodK0TszwNJ8ohqt6z
	 fOUxblb2W//7ZyhSxrl9RaydGBKG8Z10pHIhds3aUYg1dqWOCmrFWRRgAX5HgwSB06Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfcjWAVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F99E606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 00:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfcjWAVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60BA1F0092B;
	Tue,  8 Dec 2026 00:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690219;
	bh=5+4AjGkCmJzLgQQu9gsmCHi+JkADLXf4m8eVclP85ck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MfcjWAVs/Ti1ACHnDGrJRV0KHqPAGWHj0XopKcetSFNsy9L2u1hvI39MdM79Zbi7s
	 InkGbnvoQOdQWjTqxg7X3C8S2pfNeG+wC3rzECKGWgP+g1Qxlc2gW+OpGN+9WRiyUf
	 dTTVq27t2Y9/uatp3AZPArFI+9EN1Y6r0YNg3ui8O2dcrBeh5K8QlcWsM98HzHxgRN
	 T3nXgG2d9MkwJ2k9upMZRE9Y4hBG8mxSjbW2HqRPh7kwxZUJvngqU+4ifD8nJ2K7Ts
	 RQD8k5DFPxHyFUZNGpPQFXcylfmiXriuknufg4XYmL/G7AlGV8qyXlY7E+6uo6RgMH
	 polbjxPuyv4/g==
Message-ID: <sashiko-outbox-255471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179668897404.24219.9430274615838262356@gmail.com>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
 <2026120820-overlabor-plentiful-8e1d@gregkh>
 <179668897404.24219.9430274615838262356@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:36:59 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_printer: reset_printer race across
  usb_ep_disable() in reset
- [Low] usb: gadget: f_printer: raw email replies and duplicate headers
  in commit log
--

commit c3df2e1d6c0a632c6566796381f5614c323d9bfe
Author: Ibrahim Zain <zeroxjacks@gmail.com>

> usb: gadget: f_printer: leave in-flight requests to the completion handle=
rs
>
> On Tue, Dec 08, 2026 at 08:58:21AM +0900, Greg Kroah-Hartman wrote:
> > As much fun as this is, are you actually testing this with a real
> > device?
>
> No.  I do not have printer hardware.  I ran the driver against dummy_hcd =
in
> QEMU with KASAN and DEBUG_LIST on, and it never reached the window this
> change is about, so I am not presenting that as a reproduction.  The
> analysis below comes from the code.
>
> > WTF?  We don't do work on 6.12.y, we work off of the latest development
> > tree.  Please fix your development process.
>
> You are right.  This version is generated against 36727e33dc6a (master,
> 7.4.0-rc6) and built there.  Nothing in it comes from a stable tree.
>
> > Using an atomic is not a good idea.  Please do this properly as this
> > should all be handled under an existing lock, IF it's really needed to
> > do this in a locked fashion.  Otherwise be sure to verify that this is
> > doing what you think it is doing (i.e. does it need to be atomic as how
> > would it ever not be?)
>
> The atomic is gone, and the counter it protected is gone with it.  Every
> access to that counter was already under dev->lock, so it bought nothing.
> It existed because the previous version moved the link onto tx_reqs_active
> from before the unlock to after usb_ep_queue(), and then needed a count to
> cover the hole that opened in printer_fsync().  printer_write() already
> links the request before it drops dev->lock, so that list cannot miss a
> queued request.
>
> What corrupts the request is printer_soft_reset().  It moves everything on
> rx_reqs_active and tx_reqs_active to the free lists.  usb_ep_disable()
> completes the queued requests, but it does not wait for a completion hand=
ler
> that has already started, and printer_write() can be between queueing and
> returning.  A request that one of them still owns ends up on a free list,
> and the next read or write reuses its buffer.  This version leaves the
> active lists to the handlers and takes dev->lock for the state the reset
> does own.
>
> Two small hunks follow from that: a failed usb_ep_queue() empties the act=
ive
> list without waking tx_flush_wait, which parks printer_fsync(), and the f=
sync
> wait condition now reads the list with dev->lock held instead of without =
it.
>
> Build: Build: x86_64_defconfig with CONFIG_USB_CONFIGFS_F_PRINTER=3Dy, f_=
printer.o clean at W=3D1.
>
> From: Ibrahim Zain <zeroxjacks@gmail.com>
> Subject: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to t=
he completion handlers
>
> printer_soft_reset() runs from the control request path.  It disables both
> endpoints and then moves every request on rx_reqs_active and tx_reqs_acti=
ve
> back to the free lists.
>
> usb_ep_disable() completes the requests that are still queued, with
> -ESHUTDOWN, and the completion handlers put them back on the free lists
> under dev->lock.  It does not wait for a completion handler that has alre=
ady
> started running.  A request that such a handler still owns, or that
> printer_write() is between queueing and returning, is moved to a free list
> while it is still in use.  The next read or write takes it and reuses the
> buffer.
>
> Leave the active lists to the completion handlers.  The state the reset d=
oes
> own, the reader's current buffer and the completed buffers that no one has
> read yet, is moved back under dev->lock, and reset_printer is set under t=
he
> same lock before the endpoints are disabled.
>
> printer_write() puts a request back on the free list when usb_ep_queue()
> fails.  Wake tx_flush_wait when that empties the active list, so a waiting
> printer_fsync() does not sleep until some later transfer completes.
>
> printer_fsync() now evaluates its wait condition with dev->lock held inst=
ead
> of reading the list without it.
>
> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

[Severity: Low]
This isn't a bug, but the commit log starts with raw mailing-list replies,
a doubled "Build: Build:" line, and embedded From:/Subject: headers without
a scissors line (-- >8 --).  Placing the review replies below the ---
separator or adding a scissors line keeps them out of git history.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..08695bb18c7c2 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -919,19 +917,39 @@ static int set_interface(struct printer_dev *dev, u=
nsigned number)
>  static void printer_soft_reset(struct printer_dev *dev)
>  {
>  	struct usb_request	*req;
> +	unsigned long		flags;
> +
> +	/*
> +	 * Set the flag before the endpoints are disabled, so a reader or a
> +	 * writer that is between two locked sections gives up instead of
> +	 * carrying on with a buffer that the reset is about to reclaim.
> +	 */
> +	spin_lock_irqsave(&dev->lock, flags);
> +	dev->reset_printer =3D 1;
> +	spin_unlock_irqrestore(&dev->lock, flags);
> =20
>  	if (usb_ep_disable(dev->in_ep))
>  		DBG(dev, "Failed to disable USB in_ep\n");
>  	if (usb_ep_disable(dev->out_ep))
>  		DBG(dev, "Failed to disable USB out_ep\n");
> =20
> +	/*
> +	 * usb_ep_disable() completes the requests that are still queued, and
> +	 * the completion handlers return them to the free lists under
> +	 * dev->lock.  It does not wait for a completion handler that has
> +	 * already started, so the active lists are left alone here: a request
> +	 * on one of them may still be owned by the endpoint or by a handler
> +	 * that has not returned yet, and moving it to a free list would let
> +	 * the next read or write reuse a buffer that is still in use.
> +	 */
> +	spin_lock_irqsave(&dev->lock, flags);
> +
>  	if (dev->current_rx_req !=3D NULL) {
>  		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
>  		dev->current_rx_req =3D NULL;
>  	}
>  	dev->current_rx_bytes =3D 0;
>  	dev->current_rx_buf =3D NULL;
> -	dev->reset_printer =3D 1;

[Severity: Medium]
Can a concurrent printer_read() or printer_write() miss the reset if it
enters while printer_soft_reset() is inside usb_ep_disable()?

CPU0                              CPU1
printer_soft_reset()
  spin_lock_irqsave(&dev->lock)
  dev->reset_printer =3D 1
  spin_unlock_irqrestore(...)
  usb_ep_disable(dev->in_ep)
                                  printer_read()
                                    spin_lock_irqsave(&dev->lock)
                                    dev->reset_printer =3D 0
                                    /* detaches pre-reset rx buffer */
                                    spin_unlock_irqrestore(...)
                                    copy_to_user(...)
  usb_ep_disable(dev->out_ep)
  spin_lock_irqsave(&dev->lock)
  /* drains remaining rx_buffers;
   * reset_printer stays 0 */
  spin_unlock_irqrestore(...)
  usb_ep_enable(...)
                                    spin_lock_irqsave(&dev->lock)
                                    if (dev->reset_printer) <-- false
                                    dev->current_rx_req =3D ...

Because dev->reset_printer is no longer set in the post-disable critical
section, printer_read() sees dev->reset_printer =3D=3D 0 after copy_to_user=
(),
returns stale pre-reset bytes to userspace, and on a partial read stores
the unread tail back into dev->current_rx_req.  Symmetrically, a concurrent
printer_write() entering during usb_ep_disable() clears dev->reset_printer
and can queue pre-reset data onto dev->in_ep after the endpoints are
re-enabled.

Setting dev->reset_printer =3D 1 in both the pre-disable and post-disable
dev->lock critical sections (or using a reset generation counter) would
close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179668897404.24219.=
9430274615838262356@gmail.com?part=3D1
