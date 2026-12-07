Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637645;
	b=ET3FwAjldmQalPST3PUf+o5nlEUmSLLXN5Yaiasyh+lpcVt/V9lIrcvp+H8f1vXi9RBX
	 xm3TLkH00nDalCZ3ksHqiiDR4QpXa1gtoTI41u0CAdp7NBeoSq9mF4W8Fi2H0faFWKBHY
	 6gU26+vzrF3h7p8qK5ivR1nYjW229zBM+KlG/yT0Xc3ftokHS6G7mS6QDdbzOYAQ1RWGQ
	 FeDVFINXSlYf8dTJi2CYcvJGSTYtuuZYreRFR4BQMcuG3c7jmGR3bwUvbNcc1fRsvG5sq
	 1fqhWMdt4f8KPBHNlryRQ96IfuMd8yI32miW3uQuLH2rh1c+8TtdTVhcXnpeA/hL0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jDTgeMVBaR39i/xDcaDMGPRQcPdYQIq8eY0kPDfWnPs=;
	b=YE5/c+K6LHLwdpBNZxNC+y0Y2q6bqmJAhXxjRZR2nIeGJAGa3G1MdacHgnaljQpHZ0vG
	 mPGBBjuHS3GpuSGucLvqLHPi+qC4cxgI8Ow6vkEPHTHbx15yye8eBo6umGgjsetoU28lJ
	 DcUxMtkC4mZGwhQ/LzXQaKk+1pP2yOAcaFv5wIP0C9ISoactEFy8z2dLcA6upp055McqN
	 LCtulkoXozshaLkh1268KFerBcZUJ2EB4FXGALMyy2meWDm4ZhjlW5XmBPjjueMvtJJo9
	 tIJWdGR2rT5SwnEreFtME9Rnp81RIs9lDRDNF+qDNBW1U1V4KRGDUev3NpABeA+ZZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk5bzYQg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B1F606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 10:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk5bzYQg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18BB1F00A10;
	Mon,  7 Dec 2026 10:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637644;
	bh=jDTgeMVBaR39i/xDcaDMGPRQcPdYQIq8eY0kPDfWnPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dk5bzYQgIPm3ju1+gtvlHyYPp6lbjd1N8PCoKs/popRly+Ga73zd1mNtPtwqFlCYa
	 UqwcCmnWxXEPlNvi6fL/9igWWEkfRwycDcFtJmo1hijr0WziIFhQMCZ1Q7jRryaTrB
	 RIfFs3nDo67f3C5n2W+wLpbklWklKsefe2gyQGdJ/wCczA6czIKyGNhkYMlo+U2Ly2
	 6mAo5mqu5MPj/8UM4VfhkkQXnGoX59Bi91/m6TZvASUNNw+FeqYIMInJskB/BB+BUD
	 kuHFCwKLLJ9FT46ycLIOHsaDTjcMFxFeTRpLxI41lJcXcnEnFljDh/Vhd7WDRo7cgs
	 ajLrRpw4wRj0g==
Message-ID: <sashiko-outbox-253749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: take dev->lock around the soft
 reset list rewiring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179663633779.1169.4044301468421337171@gmail.com>
References: <179663633779.1169.4044301468421337171@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:00:44 +0000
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
- [High] usb: gadget: f_printer: printer_soft_reset() still races with
  printer_write()
- [High] usb: gadget: f_printer: soft reset draining races with
  completion callbacks
--

commit 5b4b90e2ad2c32aaa75a5dc3b98e3a0b2989529f
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: take dev->lock around the soft reset list rewiring

This commit acquires dev->lock with spin_lock_irqsave() around the
current_rx_req cleanup and the request list draining loops in
printer_soft_reset(), leaving usb_ep_disable() and usb_ep_enable() outside
the lock.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 29c8150a7d0ab..fcba7fb8103f2 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -918,12 +918,15 @@ static int set_interface(struct printer_dev *dev, u=
nsigned number)
>  static void printer_soft_reset(struct printer_dev *dev)
>  {
>  	struct usb_request	*req;
> +	unsigned long		flags;
>
>  	if (usb_ep_disable(dev->in_ep))
>  		DBG(dev, "Failed to disable USB in_ep\n");
>  	if (usb_ep_disable(dev->out_ep))
>  		DBG(dev, "Failed to disable USB out_ep\n");
>
> +	spin_lock_irqsave(&dev->lock, flags);
> +
>  	if (dev->current_rx_req !=3D NULL) {
>  		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
>  		dev->current_rx_req =3D NULL;
> @@ -953,6 +956,8 @@ static void printer_soft_reset(struct printer_dev *de=
v)
>  		list_add(&req->list, &dev->tx_reqs);
>  	}
>
> +	spin_unlock_irqrestore(&dev->lock, flags);
> +
>  	if (usb_ep_enable(dev->in_ep))
>  		DBG(dev, "Failed to enable USB in_ep\n");
>  	if (usb_ep_enable(dev->out_ep))

[Severity: High]
Does taking dev->lock only around the draining loops still leave
printer_soft_reset() racing with printer_write() over requests on
dev->tx_reqs_active?

printer_write() links req onto dev->tx_reqs_active under dev->lock, drops
dev->lock, and then calls usb_ep_queue().  A concurrent soft reset can run
in that unlocked window, drain req back to dev->tx_reqs, and re-enable
dev->in_ep before printer_write() submits req:

CPU0                              CPU1
printer_write()
  spin_lock_irqsave(&dev->lock, ...)
  list_add(&req->list,
           &dev->tx_reqs_active)
  spin_unlock(&dev->lock)
                                  printer_soft_reset()
                                    usb_ep_disable(dev->in_ep)
                                    spin_lock_irqsave(&dev->lock, ...)
                                    list_del_init(&req->list)
                                    list_add(&req->list, &dev->tx_reqs)
                                    dev->reset_printer =3D 1
                                    spin_unlock_irqrestore(&dev->lock, ...)
                                    usb_ep_enable(dev->in_ep)
  usb_ep_queue(dev->in_ep, req)   <-- req is both in flight and on tx_reqs

After usb_ep_queue() succeeds, printer_write() does not recheck
dev->reset_printer.  The next write pops the same in-flight req from
dev->tx_reqs, overwriting its DMA buffer via copy_from_user() and causing
list corruption when tx_complete() runs concurrently.

Keeping req off dev->tx_reqs_active until usb_ep_queue() returns (matching
setup_rx_reqs()) or fencing endpoint submission across the reset would
close this window.

[Severity: High]
Can the active-list draining loops in printer_soft_reset() also steal
requests from in-progress rx_complete() or tx_complete() callbacks?

Per usb_ep_disable() in drivers/usb/gadget/udc/core.c, disabling an
endpoint completes pending requests before returning, but does not wait
for completion handlers that have already started running (for example,
dummy_giveback() drops dum->lock before usb_gadget_giveback_request()).

CPU0                              CPU1
rx_complete(ep, req)
  /* before acquiring dev->lock */
                                  printer_soft_reset()
                                    usb_ep_disable(dev->out_ep)
                                    spin_lock_irqsave(&dev->lock, ...)
                                    list_del_init(&req->list)
                                    list_add(&req->list, &dev->rx_reqs)
                                    spin_unlock_irqrestore(&dev->lock, ...)
                                    usb_ep_enable(dev->out_ep)
                                  setup_rx_reqs()
                                    /* pops req, queues to out_ep */
  spin_lock_irqsave(&dev->lock, ...)
  list_del_init(&req->list)
  list_add_tail(&req->list,
                &dev->rx_buffers) <-- active DMA req exposed to reader

Because printer_soft_reset() returns req to dev->rx_reqs while
rx_complete() still owns it, setup_rx_reqs() can re-queue req for DMA
before the delayed rx_complete() moves it onto dev->rx_buffers, exposing
active DMA memory to copy_to_user() and corrupting the request lists.

The same race applies on the TX side between tx_complete() and
printer_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179663633779.1169.4=
044301468421337171@gmail.com?part=3D1
