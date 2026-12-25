Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163764;
	b=RfYP0WQmbh5fpsfK3xTwZPPSi806bseZDPbCImxgim1YVeQXAQJS4HDmX93gxqKCnYJO
	 wkKE55XgnwZG8Wu909WhsIc3+KZu2OvSZDOKmtOlrtSUOce67llnjYFdtrgR7DS359Fff
	 tAYdJWWFH4LtZ97ZblR87/D9ym4+XrI0LzKUkrjGEIcI1zJ6UrsOXGy46FHFkVT6db6ch
	 mxTg+XjyWQF5rMe07TDmhNvSt6Kaet5uzynEgiJMum6wkt4lsMJ5ZRW1wo38ESYn166i8
	 2XVwbtT2grWu3ZQ0tMViJANE9qDxB9deKTaC3L1kPrBcVKoBBvRSWL/TEabZwN2XYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rn3yLfqUA/NHxpTt73E/253uhQMhWWe3C0MZDRpgxUw=;
	b=bBm23RrU3LjLvIXIGSVxlZ7BZr7Uhc8WlRr/7RtaK3BkqVQhO3IPsuvPsqIRPJrVsQfY
	 1Z+9xziwskNQ8AXIMLEmgxKUEncNa6Y/M2qESRfkA6qCYbPLk8ANE/iBuNkSLZaouBT3W
	 O6RbpBrrIp6cYdYhkWoOC9GdxGHDloPHSRe83Sv+Yq9DsMFvV1cGg+Mcw5Nvl09lULuuP
	 Cx3DH8jsiRGTbBZTlWiahBaXt1YU2TFxZ+mxo6S8o0pRplGYBujYZuIVdeWeiu8tPpggp
	 XiyPg2276GjL6Q6wW4crtb03tDMNNbsjXTiA5soDePFiZz0zg64Q+M+7u9LZFVJaxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVuLfmit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8350606A324
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVuLfmit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B201F000D9;
	Fri, 25 Dec 2026 01:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163764;
	bh=rn3yLfqUA/NHxpTt73E/253uhQMhWWe3C0MZDRpgxUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cVuLfmitNtOhnsJuBgsZM9RfJivLxZ0Vtd8oQznTG3kO4a5X5o1SyyTaIfpVJl50o
	 NCs7D4ft+8U8YduGPL+Xs3Tu1OFKFQYNjM4Rv68+2AJUTLKFCgk7XGjPyfRZzTgmIW
	 EECeCJwxF6Cczxc+mVi4UYBjq0ZVvyrE2e/0REfoaki6OtW/3+8fWKjFAAPfXxYenY
	 VIfxxJ4W+DEqx5+I2S2bg+/mXVHga1xUJgatkiFHZFDtl+v+oyIPeg0HUXHCex5KAV
	 hUnlbikrM0DwVcIRfa/d+MJ5Hwt7mF0PBk7lmn9qLfNEkychH2mfzfy2GY7f+kRWQF
	 of+C1AI0FM/Tw==
Message-ID: <sashiko-outbox-287838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-gadgetfs-ep0-v12-1-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
 <20261225-gadgetfs-ep0-v12-1-91590e57938d@gmail.com>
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
Date: Fri, 25 Dec 2026 01:56:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: gadgetfs: unchecked ep0_zlp_queued causes
  double-queue and UAF
- [Medium] usb: gadget: gadgetfs: unbind stalls 1s when ep0 dequeue
  fails on stale ZLP
- [Medium] usb: gadget: gadgetfs: gadgetfs_setup() silently drops SETUP
  when ep0 busy
--

commit 14eecf152fcaf506fb4576db21779d12541b515a
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: fix ep0 request lifetime on unbind

This commit tracks in-flight ep0 requests through a shared queue_ep0_req()
helper and ep0_complete() callback so that gadgetfs_unbind() can dequeue
and wait for any active ep0 request before freeing dev->req.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index cc059a6ee2629..d172517fa0614 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1023,30 +1012,76 @@ static int setup_req (struct usb_ep *ep, struct u=
sb_request *req, u16 len)
>  {
>  	struct dev_data	*dev =3D ep->driver_data;
> =20
> -	if (dev->setup_out_ready) {
> +	if (dev->setup_out_ready || dev->ep0_req_queued ||
> +	    dev->ep0_submitting) {
>  		DBG (dev, "ep0 request busy!\n");
>  		return -EBUSY;
>  	}
> -	if (len > sizeof (dev->rbuf))
> -		req->buf =3D kmalloc(len, GFP_ATOMIC);
> -	if (req->buf =3D=3D NULL) {
> -		req->buf =3D dev->rbuf;
> -		return -ENOMEM;
> -	}
> -	req->complete =3D ep0_complete;
> +	if (len > sizeof(dev->rbuf))
> +		return -EINVAL;
> +	req->buf =3D dev->rbuf;
>  	req->length =3D len;
>  	req->zero =3D 0;
>  	return 0;
>  }
> =20
> +/* Called with dev->lock held. */
> +static int queue_ep0_req(struct dev_data *dev, unsigned long *flags)
> +{
> +	struct usb_ep		*ep =3D dev->gadget->ep0;
> +	struct usb_request	*req =3D dev->req;
> +	bool			is_zlp =3D (req->length =3D=3D 0);
> +	int			ret;
> +
> +	++dev->udc_usage;
> +	dev->ep0_submitting =3D 1;
> +	if (is_zlp) {
> +		/*
> +		 * Some UDC drivers never invoke req->complete() for 0-length
> +		 * delayed-status requests, so do not leave ep0_req_queued set;
> +		 * track them in ep0_zlp_queued so unbind can still dequeue.
> +		 */
> +		dev->ep0_req_queued =3D 0;
> +		dev->ep0_zlp_queued =3D 1;
> +	} else {
> +		dev->ep0_req_queued =3D 1;
> +		dev->ep0_zlp_queued =3D 0;
> +	}
> +	spin_unlock_irqrestore(&dev->lock, *flags);
> +
> +	ret =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> +
> +	spin_lock_irqsave(&dev->lock, *flags);
> +	dev->ep0_submitting =3D 0;
> +	--dev->udc_usage;
> +	if (ret < 0) {
> +		dev->setup_out_pending =3D 0;
> +		dev->ep0_req_queued =3D 0;
> +		dev->ep0_zlp_queued =3D 0;
> +		if (dev->state =3D=3D STATE_DEV_UNBOUND)
> +			wake_up(&dev->wait);
> +	}
> +	return ret;
> +}

[Severity: High]
Can leaving ep0_zlp_queued unchecked in setup_req() and gadgetfs_setup()
cause dev->req to be double-queued and freed while still linked on ep0?

UDC drivers such as dummy_hcd and dwc3 enqueue 0-length ep0 requests and
complete them asynchronously.  Once queue_ep0_req() clears ep0_submitting,
dev->req is still active on the endpoint with ep0_zlp_queued set and
ep0_req_queued clear.  A new SETUP packet then bypasses the busy checks,
overwrites dev->req fields in setup_req(), and attempts to re-queue it:

CPU0                              CPU1
ep0_read() (0-byte ACK)
  queue_ep0_req()
    ep0_zlp_queued =3D 1
    usb_ep_queue(ep0, req)
    ep0_submitting =3D 0
                                  gadgetfs_setup()
                                    setup_req() // mutates live req
                                    queue_ep0_req()
                                      usb_ep_queue() -> -EINVAL / -EBUSY
                                      ep0_zlp_queued =3D 0
gadgetfs_unbind()
  ep0_req_queued =3D=3D 0 &&
  ep0_zlp_queued =3D=3D 0
  usb_ep_free_request(ep0, req)   <-- use-after-free on queued req

Because queue_ep0_req()'s error path clears ep0_zlp_queued even though the
original 0-length request remains queued in the UDC, gadgetfs_unbind()
skips usb_ep_dequeue() and frees the live request, reintroducing the
WARN_ON in dummy_free_request() and use-after-free in dummy_udc_stop().

[ ... ]

> @@ -1464,12 +1524,34 @@ static int
>  gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest =
*ctrl)
>  {
>  	struct dev_data			*dev =3D get_gadget_data (gadget);
> -	struct usb_request		*req =3D dev->req;
> +	struct usb_request		*req;
>  	int				value =3D -EOPNOTSUPP;
>  	struct usb_gadgetfs_event	*event;
> +	unsigned long			flags;
>  	u16				w_value =3D le16_to_cpu(ctrl->wValue);
>  	u16				w_length =3D le16_to_cpu(ctrl->wLength);
> =20
> +	spin_lock_irqsave(&dev->lock, flags);
> +	if (dev->state =3D=3D STATE_DEV_UNBOUND || !dev->req) {
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +		return -ESHUTDOWN;
> +	}
> +	if (dev->ep0_req_queued || dev->ep0_submitting ||
> +	    (dev->setup_out_ready && !dev->setup_out_error)) {
> +		/*
> +		 * An earlier ep0 request is still active or a completed
> +		 * control-OUT payload has not yet been read; leave ep0
> +		 * unqueued so the controller NAKs rather than reusing
> +		 * dev->req or halting the endpoint.
> +		 */
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +		return w_length =3D=3D 0 ? USB_GADGET_DELAYED_STATUS : 0;
> +	}

[Severity: Medium]
Does this early return silently drop valid back-to-back SETUP packets and
wedge ep0?

After a delegated control-OUT transfer finishes on the bus, ep0_complete()
sets setup_out_ready before userspace executes the ep0_read() that drains
the payload.  If the host sends the next SETUP in that window,
gadgetfs_setup() discards it without saving or posting an event while
returning 0 or USB_GADGET_DELAYED_STATUS.

Userspace then reads the first payload and waits for the next event, so no
ep0 request is ever queued for the second SETUP and controllers such as
dwc3 and dummy_hcd stay stuck NAKing until the host times out and resets
the device.  Although commit "usb: gadget: gadgetfs: NAK new setups while
ep0 buffer is in use" later adds replay handling, this intermediate state
breaks bisection and any standalone stable backport of this patch.

[ ... ]

> @@ -1784,12 +1875,36 @@ gadgetfs_unbind (struct usb_gadget *gadget)
>  	spin_unlock_irq (&dev->lock);
> =20
>  	destroy_ep_files (dev);
> +
> +	spin_lock_irq(&dev->lock);
> +	req =3D dev->req;
> +	dev->req =3D NULL;
> +	if (req) {
> +		if (dev->ep0_req_queued || dev->ep0_zlp_queued) {
> +			spin_unlock_irq(&dev->lock);
> +			usb_ep_dequeue(gadget->ep0, req);
> +			spin_lock_irq(&dev->lock);
> +			/*
> +			 * usb_ep_dequeue() may return before the completion
> +			 * routine runs; wait until completion finishes, with
> +			 * a timeout for UDCs that do not support ep0 dequeue
> +			 * or do not complete 0-length status requests.
> +			 */
> +			wait_event_lock_irq_timeout(dev->wait,
> +				!dev->ep0_req_queued && !dev->ep0_zlp_queued,
> +				dev->lock, HZ);
> +		}
> +		dev->ep0_req_queued =3D 0;
> +		dev->ep0_zlp_queued =3D 0;
> +	}
> +	spin_unlock_irq(&dev->lock);
> +
> +	if (req)
> +		usb_ep_free_request(gadget->ep0, req);

[Severity: Medium]
Should gadgetfs_unbind() check the return value of usb_ep_dequeue() before
waiting for completion?

UDCs such as mtu3 and bdc handle 0-length delayed-status requests by
returning 0 from ep0_queue() without queueing the request or invoking
req->complete(), leaving ep0_zlp_queued set until teardown.  On unbind,
usb_ep_dequeue() immediately returns -EINVAL, which guarantees no
completion callback will fire.

Ignoring that error causes every normal close/unbind on those controllers
to stall in TASK_UNINTERRUPTIBLE for the full 1-second timeout while
holding the gadget device lock.  Skipping wait_event_lock_irq_timeout()
when usb_ep_dequeue() returns a negative error avoids this stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-gadgetfs-e=
p0-v12-0-91590e57938d@gmail.com?part=3D1
