Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163764;
	b=RhZxeP+C17Q62QoXRJaEOhe8NMbTbbDvnQw4ZbMt+7eB74WjNxwV0AWOl1iBWPDhDgQP
	 1Jkys2nsnySsPjX/cWbUq+D838wvxVJYfGWV6nq1tuM8RLr86l37D9xsiwQRRhl/jlbsv
	 m9ZzTvmrWypmTcHrIU7jP2C0kq3/9NodxZDYuL4ma0qKfdQ9njA9LtPCQ2ds1yuG4ZCA8
	 rpr9DUYlzUmjmxwY2CicxXKzcFeXawt9RSe8pdrkoBfIKAPS5j9Rg6hQllkURuEPLcVuW
	 oHOTVcYvC9w0liPLtjH1/XueTGhj4C/LyEynYm/LuGNrZcbOSu8aDM1m8cKjQSuF7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V3VrdxKCdYTW7zZ6Mn3WNLu09H9K30qcPoZYFWSqfOg=;
	b=DOJwWDylDNPrNCDCDuQjY/Yq0ShF7uNOe9RK3R0njFCB4h0DNhVQcTl6KvjZUeZ2cAkr
	 OHRoDKA2zQDmr64gbME0QxWy+5ywla3ujEojPcnFuhCy8NFHRiuvAC8Tn8j+taN4jp07h
	 jojYZoKGSIksc8FfJ74n3MkSXpHlDn2sZF0qhRVuE6A/Foc8MXZv5U6oapPN3WAbS15ky
	 DYk4eFGLdt2lWlu9Md1ipAfhEbrxV/5ZQkCzSGMjyO1dsNwQuuCy0obY9o3MKrJkrlUMH
	 OD3do/0DshZ7ozRYBilw8/8v3wYyGrt+DtHMjitYWOQ8I5MP1XAT+6tpkZwWnn2pf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyBuNXqY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0253F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyBuNXqY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBABD1F000D9;
	Fri, 25 Dec 2026 01:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163763;
	bh=V3VrdxKCdYTW7zZ6Mn3WNLu09H9K30qcPoZYFWSqfOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nyBuNXqY+2xHLHvtLexBifwoPr0OIMLD8k6itod96Bsq6iBRTCFHQ5QkLeNSC41+/
	 +k5elAAIvG/bN/ko5FMXlbFwz9qEXaRr4hyIDKmuxSy6q7HTvGllv9YqPjURC9MUoz
	 qZxesTgkQkgz1mx+aNM0k3zPIDQ8An9o0+R7ZEXgE+7KTBOa/UEoDwXFeHcxVoh9p4
	 aJapEOUiZckjRwmZtTzGNeEHhc7c7NulR+UuLMXtREBzMx1K2e50W5HRflxfJiDK87
	 5rXKQZfxdZ+idJSVXw+psbDJjsu9q+Y7plvhBOebF1cCNZInaWHsfuhHY0YlEizawn
	 sFfDGTrWOwkuw==
Message-ID: <sashiko-outbox-287837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 3/5] usb: gadget: gadgetfs: NAK new setups while ep0
 buffer is in use
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-gadgetfs-ep0-v12-3-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
 <20261225-gadgetfs-ep0-v12-3-91590e57938d@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: gadgetfs: missing ep0_zlp_queued checks allow req
  reuse
- [Medium] usb: gadget: gadgetfs: ep0 dequeue in queue_ep0_req() stalls
  new setup
- [Medium] usb: gadget: gadgetfs: dq < 0 clears ep0_zlp_queued on
  non-dequeue UDCs
- [Medium] usb: gadget: gadgetfs: ep0_complete() replay deadlocks on
  cdns2 lock
- [Low] usb: gadget: gadgetfs: unbind stalls 1s on delayed-status UDCs
--

commit 7e40e33ef93ba904106ea4f7088a806dc828f478
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: NAK new setups while ep0 buffer is in use

This commit saves newly arriving SETUP packets in dev->pending_setup while
ep0 is busy or userspace is copying to or from dev->rbuf, and replays them
via ep0_replay_pending_setup() once ep0 becomes idle.  It also dequeues
zero-length requests when a new SETUP arrives during submission and updates
ep0_read(), ep0_write(), and ep0_poll() for the new state tracking.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index 531c85f815c86..15e27bf45ac63 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -999,12 +1009,18 @@ static void ep0_complete (struct usb_ep *ep, struc=
t usb_request *req)
>  	dev->ep0_zlp_queued =3D 0;
>  	if (dev->setup_out_pending) {
>  		dev->setup_out_error =3D (req->status !=3D 0);
> +		if (dev->setup_out_error)
> +			dev->setup_out_len =3D 0;
> +		else
> +			dev->setup_out_len =3D min_t(unsigned int, req->actual,
> +						   sizeof(dev->rbuf));
>  		dev->setup_out_pending =3D 0;
>  		dev->setup_out_ready =3D 1;
>  		ep0_readable (dev);
>  	} else if (dev->state =3D=3D STATE_DEV_UNBOUND) {
>  		wake_up(&dev->wait);
>  	}
> +	ep0_replay_pending_setup(dev, &flags);
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  }

[Severity: Medium]
Can calling ep0_replay_pending_setup() synchronously from ep0_complete()
self-deadlock on the UDC lock?

On cdns2, queueing a zero-length status request finishes the status stage
on the wire immediately and defers request->complete() to
pending_status_wq.  If a new SETUP arrives while dev->ep0_submitting is
still set, cdns2_thread_usb_irq_handler() invokes gadgetfs_setup() without
draining the pending status completion, leaving replay to ep0_complete().
cdns2_pending_setup_status_handler() holds pdev->lock across
request->complete(), which then re-enters the UDC:

cdns2_pending_setup_status_handler()
  spin_lock_irqsave(&pdev->lock)
  __pending_setup_status_handler()
    ep0_complete()
      ep0_replay_pending_setup()
        gadgetfs_do_setup()
          queue_ep0_req()
            cdns2_gadget_ep0_queue()
              spin_lock_irqsave(&pdev->lock)  <-- deadlocks

halt_ep0() -> cdns2_gadget_ep0_set_halt() hits the same recursive lock on
pdev->lock, and cdns3_pending_setup_status_handler() similarly holds
priv_dev->lock across request->complete().

[ ... ]

> @@ -1052,6 +1068,21 @@ static int queue_ep0_req(struct dev_data *dev, uns=
igned long *flags)
>  	ret =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> =20
>  	spin_lock_irqsave(&dev->lock, *flags);
> +	if (ret =3D=3D 0 && dev->ep0_zlp_queued && dev->setup_pending) {
> +		int dq;
> +
> +		/*
> +		 * A new SETUP arrived while a 0-length request was being
> +		 * submitted.  Dequeue it if the UDC actually queued it; if
> +		 * not (e.g. delayed-status UDCs that never call complete()),
> +		 * clear ep0_zlp_queued so pending_setup can replay now.
> +		 */
> +		spin_unlock_irqrestore(&dev->lock, *flags);
> +		dq =3D usb_ep_dequeue(ep, req);
> +		spin_lock_irqsave(&dev->lock, *flags);

[Severity: Medium]
Does calling usb_ep_dequeue() on ep0 here stall and abort the newly
arrived SETUP on UDCs that reset ep0 on dequeue?

On dwc3, dwc3_gadget_ep_dequeue() on ep0 calls dwc3_ep0_reset_state() ->
dwc3_ep0_stall_and_restart(), stalling ep0 in hardware and resetting
ep0state to EP0_SETUP_PHASE; renesas_usbf and aspeed-vhub do the same.
Because ep0_complete() clears dev->ep0_zlp_queued during the dequeue,
queue_ep0_req() then replays dev->pending_setup for a control transfer
whose hardware transaction was already stalled and reset.

> +		if (dq < 0)
> +			dev->ep0_zlp_queued =3D 0;
> +	}
>  	dev->ep0_submitting =3D 0;
>  	--dev->udc_usage;
>  	if (ret < 0) {
> @@ -1061,6 +1092,8 @@ static int queue_ep0_req(struct dev_data *dev, unsi=
gned long *flags)
>  		if (dev->state =3D=3D STATE_DEV_UNBOUND)
>  			wake_up(&dev->wait);
>  	}
> +	if (!dev->ep0_req_queued && !dev->ep0_zlp_queued)
> +		ep0_replay_pending_setup(dev, flags);
>  	return ret;
>  }

[Severity: Medium]
Can clearing dev->ep0_zlp_queued on any negative dq lose track of a still
queued dev->req on UDCs that do not implement ep0 dequeue?

mtu3_ep0_dequeue() and musb_g_ep0_dequeue() unconditionally return -EINVAL
even when req is still linked on the ep0 request list (for example when a
new SETUP with wLength > 0 arrives before usb_ep_queue() runs).  Clearing
dev->ep0_zlp_queued then lets ep0_replay_pending_setup() overwrite dev->req
while it is still queued, and lets gadgetfs_unbind() skip waiting and free
dev->req while still linked on the UDC queue, causing a use-after-free.

[ ... ]

> +static int
> +gadgetfs_setup(struct usb_gadget *gadget, const struct usb_ctrlrequest *=
ctrl)
> +{
> +	struct dev_data		*dev =3D get_gadget_data(gadget);
> +	unsigned long		flags;
> +	u16			w_length =3D le16_to_cpu(ctrl->wLength);
> +	int			value;
> +
> +	spin_lock_irqsave(&dev->lock, flags);
> +	if (dev->state =3D=3D STATE_DEV_UNBOUND || !dev->req) {
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +		return -ESHUTDOWN;
> +	}
> +	/*
> +	 * Do not clobber an active ep0 request, an in-progress userspace
> +	 * copy on dev->rbuf, or a completed control-OUT payload waiting to
> +	 * be read.  Save the SETUP packet and leave ep0 unqueued so the
> +	 * controller NAKs until ep0 is idle and we can replay it.
> +	 */
> +	if (dev->ep0_setup_active || dev->ep0_req_queued ||
> +	    dev->ep0_submitting || dev->ep0_copying ||
> +	    (dev->setup_out_ready && !dev->setup_out_error)) {
> +		dev->pending_setup =3D *ctrl;
> +		dev->setup_pending =3D 1;
> +		spin_unlock_irqrestore(&dev->lock, flags);
> +		return w_length =3D=3D 0 ? USB_GADGET_DELAYED_STATUS : 0;
> +	}

[Severity: High]
Does omitting dev->ep0_zlp_queued here (and in setup_req() and the
ep0_replay_pending_setup() loop condition) allow dev->req to be reused
while a zero-length request is still in flight?

queue_ep0_req() clears dev->ep0_req_queued for zero-length requests and
tracks them only in dev->ep0_zlp_queued.  On UDCs with asynchronous status
completion such as cdns3, the status stage finishes on the bus before
pending_status_wq runs ep0_complete():

CPU0 (IRQ / SETUP)                 CPU1 (pending_status_wq)
------------------                 ------------------------
queue_ep0_req() (ZLP)
  ep0_req_queued =3D 0
  ep0_zlp_queued =3D 1
  cdns3_gadget_ep0_queue()
    status stage sent on bus
    queue_work(pending_status_wq)
  ep0_submitting =3D 0

gadgetfs_setup() (next OUT)
  !ep0_req_queued -> not deferred
  setup_req() -> overwrites dev->req
  setup_out_pending =3D 1
  ep0_req_queued =3D 1
  usb_ep_queue() (OUT DMA active)
                                   cdns3_pending_status_wq()
                                     ep0_complete() (stale ZLP)
                                       ep0_req_queued =3D 0
                                       setup_out_ready =3D 1  <-- DMA still
                                                                active

The stale ZLP completion clears dev->ep0_req_queued and marks the new OUT
transfer ready while hardware DMA into dev->rbuf is still running, leaving
dev->req unprotected against reuse or freeing on unbind.  On completing
UDCs such as dummy_hcd or dwc3, a SETUP arriving before the ZLP completes
similarly mutates and double-queues dev->req.

[ ... ]

> @@ -1907,6 +2025,10 @@ gadgetfs_unbind (struct usb_gadget *gadget)
>  	dev->setup_out_pending =3D 0;
>  	dev->setup_out_ready =3D 0;
>  	dev->setup_out_error =3D 0;
> +	dev->setup_out_len =3D 0;
> +	dev->setup_pending =3D 0;
> +	if (dev->ep0_copying)
> +		dev->ep0_copy_aborted =3D 1;
>  	ep0_discard_event(dev, GADGETFS_SETUP);
>  	wake_up(&dev->wait);
>  	while (dev->udc_usage > 0) {

[Severity: Low]
Will gadgetfs_unbind() stall for a full second on every clean teardown on
non-completing delayed-status UDCs?

After a normal SET_CONFIGURATION acknowledgment via ep0_read() ->
queue_ep0_req(), bdc and mtu3 complete the delayed status stage without
calling req->complete(), leaving dev->ep0_zlp_queued set until unbind.
Because commit "usb: gadget: gadgetfs: fix ep0 request lifetime on unbind"
waits up to HZ when dev->ep0_zlp_queued is set and ignores the -EINVAL
returned by usb_ep_dequeue(), every clean unbind sleeps for 1 second (and
logs a spurious dev_err() on bdc).  Tracking delayed-status acks separately
from queued zero-length requests would avoid the stall without making
unbind unsafe on mtu3 or musb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-gadgetfs-e=
p0-v12-0-91590e57938d@gmail.com?part=3D3
