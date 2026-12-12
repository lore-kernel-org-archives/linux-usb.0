Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087897;
	b=SHDWx8opsb5ZLii2eoorMb01BmZUa3bDaIhTup8/WTtltUKFvvmbNFNPYYIDSo6VEqpY
	 /baIi8nh+FWbe9e3b4i4kJr/m68c64sc5T9E/8Yrpo6uOYmm6qHBn1Hp/F1VAoNlIShjW
	 ralHfsi1EPb5JDEnRr07lyZV2Wq3dxi6pzK/ZmuxNwe4A3EpK7oJULQH0SFIz5Ke/TNwr
	 kH3ALuYS3SVsyOGHj0vUwJNlbtbNAuPP8LGKGhsKLVce11qXApnJZCgOGQCb2DA0k3jVo
	 AIu7Blfy1OGuOGVyAJFGex39YdPxAmSItpaRYMbLJ5G2m4bu1PvjzySVZ0Lq1xs8xmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FQiAgHo0ovGeqnzu/FyZFnDnLHWg2Kjr0jIVXd3utYc=;
	b=GotsqZpH+TvyACaVowrwnfVY/ty+1RLBpNyivxZWEICCGzgcSkjqkLDsX0oOGym5jmqc
	 Rk+sRbsjXxNCtQ5yLsWtRLXFge810n0AqujIHK4v5Qvst3OCLDQC6On1EGYbDaGpMNPQx
	 tHC8cNu99kt2nNZJGx4NPI2d1waRl9SszD0bNPkyi2/9QKIORqc7YqDC6gNEp9uAU9dpC
	 1KrhNhJbBr5vb2QBqaDmo1AzbV46errQ+5yN2dnFc4W/CSGmtCFroydsyjtvIUH0Eyokv
	 x9oYdtjXZeJqbhCRVQ0qfbtQ1EwWmVOFdXCZBZv0BgU4iKOkAJ0pzzJroeTMqbnEpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpePhlOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EE8606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpePhlOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2213C1F00936;
	Sat, 12 Dec 2026 15:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087897;
	bh=FQiAgHo0ovGeqnzu/FyZFnDnLHWg2Kjr0jIVXd3utYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SpePhlOwpytISXYWX1V+Kf13s6kXeHpDDN+fobtlrKlgnUdtpAvVcQJV5b51/0eUZ
	 hzchweUty/+r1BPK4EsOW7YBsiIoe6ngY3BfsFEca3WNCOohMuYZp5qJSkO8xNw64z
	 Z3vqgRkS24mynmsbeQgCJBPXcgSEd1VP+KTJAdEvMbl0rw229wFdS/+jAIRG0TwWmc
	 2Da/wAbmHdslgwjyuAHp3Wgz2BhDdZPPKDe4QTKe6XqpxJJOf/iuD3jFMuxZ0K/xD8
	 y1hm6BT1Yf77nFDKxk2KhTB9zzEtOLGMemh3lhdg1c3Ig6RvrM7Od4BytW5+PqAV8M
	 YHUoGiB7IpT1Q==
Message-ID: <sashiko-outbox-265697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/6] usb: gadget: gadgetfs: NAK new setups until
 control-OUT data is read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-4-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-4-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:04:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: gadget: gadgetfs: ep0_process_pending_setup() drops SETUP
  in SETUP state
- [Medium] usb: gadget: gadgetfs: replay halts ep0 without checking
  setup_pending
- [Medium] usb: gadget: gadgetfs: gadgetfs_setup() races with
  ep0_process_pending_setup()
- [Medium] usb: gadget: gadgetfs: gadgetfs_disconnect() leaks
  setup_pending when idle
- [Medium] usb: gadget: gadgetfs: queue_ep0_req() race causes duplicate
  setup replay
- [Medium] usb: gadget: gadgetfs: missing wakeup and event purge in
  gadgetfs_unbind()
--

commit 0b18499638a06a0152c96bbbdd0c283964ffb31a
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: NAK new setups until control-OUT data is read

This commit defers incoming ep0 setup packets in dev->pending_setup while
an ep0 request is queued or a completed control-OUT payload has not yet
been copied to userspace, and replays the pending setup once ep0 is idle.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index daeb3bb7b0fc4..11a15040ea2f6 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1024,6 +1037,7 @@ static void ep0_complete (struct usb_ep *ep, struct=
 usb_request *req)
>  	}
>  	dev->ep0_req_queued =3D 0;
>  	wake_up(&dev->wait);
> +	ep0_process_pending_setup(dev, false);
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  }

[Severity: Medium]
Can ep0_process_pending_setup() replay a setup packet that the UDC already
satisfied using the previous request?

CPU0 (ep0_write/ep0_read)         CPU1 (UDC irq)
queue_ep0_req()  /* SETUP #1 */
  dev->ep0_req_queued =3D 1
  spin_unlock_irq(&dev->lock)
                                  /* SETUP #2 arrives; ep0 queue empty */
                                  gadgetfs_setup()
                                    dev->pending_setup =3D SETUP #2
                                    dev->setup_pending =3D 1
                                    return 0 / USB_GADGET_DELAYED_STATUS
  usb_ep_queue(ep, req)  /* UDC consumes req for SETUP #2 */
                                  ep0_complete()
                                    dev->ep0_req_queued =3D 0
                                    ep0_process_pending_setup()  <-- replays

Because queue_ep0_req() drops dev->lock before calling usb_ep_queue(), a
superseding SETUP #2 can arrive while the UDC's ep0 queue is still empty.
gadgetfs_setup() defers SETUP #2 in dev->pending_setup and returns 0 or
USB_GADGET_DELAYED_STATUS, so when SETUP #1's delayed usb_ep_queue() runs,
the UDC (such as dwc3, dummy_hcd, or net2280) consumes SETUP #1's request
as SETUP #2's DATA or STATUS stage.

When that request completes, ep0_complete() unconditionally replays
SETUP #2, delivering wrong data for SETUP #2 and then queueing a duplicate
ep0 request, posting a spurious GADGETFS_SETUP event, or halting ep0 out
of phase (wedging subsequent control transfers on controllers like dwc3).

[ ... ]

> @@ -1093,6 +1109,54 @@ static bool ep0_check_abort(struct dev_data *dev)
>  	return true;
>  }
> =20
> +static int gadgetfs_do_setup(struct dev_data *dev,
> +			     const struct usb_ctrlrequest *ctrl,
> +			     bool process_ctx);
> +
> +/*
> + * Replay a SETUP packet that was NAKed while an earlier ep0 request was
> + * queued or while userspace had not yet read a completed control-OUT da=
ta
> + * stage.  Called with dev->lock held.
> + */
> +static void ep0_process_pending_setup(struct dev_data *dev, bool process=
_ctx)
> +{
> +	if (dev->ep0_replaying)
> +		return;
> +
> +	dev->ep0_replaying =3D 1;
> +	while (dev->setup_pending && !dev->ep0_req_queued &&
> +	       !(dev->setup_out_ready && !dev->setup_out_error) &&
> +	       !dev->setup_out_copying) {
> +		struct usb_ctrlrequest	ctrl =3D dev->pending_setup;
> +		unsigned int		expected_gen;
> +		int			status;
> +
> +		dev->setup_pending =3D 0;
> +		if (dev->state !=3D STATE_DEV_CONNECTED &&
> +		    dev->state !=3D STATE_DEV_UNCONNECTED)
> +			break;

[Severity: High]
Does this drop dev->pending_setup permanently when a delegated control-OUT
transfer is aborted after userspace has entered STATE_DEV_SETUP?

If userspace collects GADGETFS_SETUP in ep0_read() (moving dev->state to
STATE_DEV_SETUP) before the OUT data-stage request finishes, a new SETUP
arriving in the meantime is saved in dev->pending_setup.  When the UDC
aborts the old OUT request with a non-zero status, ep0_complete() sets
dev->setup_out_error =3D 1 and calls ep0_process_pending_setup().

Here the loop enters because dev->setup_out_error is set, clears
dev->setup_pending, and immediately breaks because dev->state is
STATE_DEV_SETUP.  That discards the deferred SETUP instead of letting
gadgetfs_do_setup() abort the old transfer, leaving ep0 NAKing until the
host times out (and the dev->setup_out_error branch in ep0_read() does not
replay it either).

> +		expected_gen =3D dev->setup_generation + 1;
> +		status =3D gadgetfs_do_setup(dev, &ctrl, process_ctx);
> +		if (status < 0 && dev->setup_generation =3D=3D expected_gen &&
> +		    (dev->state =3D=3D STATE_DEV_CONNECTED ||
> +		     dev->state =3D=3D STATE_DEV_UNCONNECTED)) {
> +			++dev->udc_usage;
> +			if (process_ctx)
> +				spin_unlock_irq(&dev->lock);
> +			else
> +				spin_unlock(&dev->lock);
> +			(void)usb_ep_set_halt(dev->gadget->ep0);
> +			if (process_ctx)
> +				spin_lock_irq(&dev->lock);
> +			else
> +				spin_lock(&dev->lock);
> +			--dev->udc_usage;
> +		}
> +	}
> +	dev->ep0_replaying =3D 0;
> +}

[Severity: Medium]
Should this check !dev->setup_pending before calling usb_ep_set_halt()?

CPU0 (ep0_process_pending_setup)  CPU1 (UDC irq)
dev->ep0_replaying =3D 1
gadgetfs_do_setup()  /* SETUP #2 */
  dev->setup_generation++
  queue_ep0_req()
    dev->ep0_req_queued =3D 1
    spin_unlock(&dev->lock)
                                  gadgetfs_setup()  /* SETUP #3 */
                                    dev->pending_setup =3D SETUP #3
                                    dev->setup_pending =3D 1
    usb_ep_queue() -> ret < 0
    spin_lock(&dev->lock)
    ep0_process_pending_setup()  /* returns: ep0_replaying =3D=3D 1 */
/* status < 0, gen =3D=3D expected_gen */
usb_ep_set_halt(ep0)  <-- stalls SETUP #3

When gadgetfs_setup() defers SETUP #3 while queue_ep0_req() has dropped
dev->lock, it sets dev->setup_pending =3D 1 without incrementing
dev->setup_generation.  Because the nested ep0_process_pending_setup() in
queue_ep0_req() returns early while dev->ep0_replaying is set, the outer
loop still sees dev->setup_generation =3D=3D expected_gen, stalls ep0 for t=
he
superseded SETUP #2, and then replays SETUP #3 onto the halted endpoint.

[ ... ]

> +static int
> +gadgetfs_setup(struct usb_gadget *gadget, const struct usb_ctrlrequest *=
ctrl)
> +{
> +	struct dev_data		*dev =3D get_gadget_data(gadget);
> +	u16			w_length =3D le16_to_cpu(ctrl->wLength);
> +	int			value;
> +
> +	spin_lock(&dev->lock);
> +	/*
> +	 * A properly completed control-OUT transfer has already been
> +	 * acknowledged to the host; do not let a new SETUP erase it
> +	 * before userspace reads the payload.  Likewise, defer a new
> +	 * SETUP while an earlier ep0 request is still queued.  Leave ep0
> +	 * without a queued request so the controller NAKs the new
> +	 * transfer until dev->req is idle and any completed OUT data
> +	 * has been collected.
> +	 */
> +	if (dev->ep0_req_queued ||
> +	    (dev->setup_out_ready && !dev->setup_out_error) ||
> +	    dev->setup_out_copying) {
> +		dev->pending_setup =3D *ctrl;
> +		dev->setup_pending =3D 1;
> +		spin_unlock(&dev->lock);
> +		return w_length =3D=3D 0 ? USB_GADGET_DELAYED_STATUS : 0;
> +	}
> +	dev->setup_pending =3D 0;
> +	value =3D gadgetfs_do_setup(dev, ctrl, false);
> +	spin_unlock(&dev->lock);
>  	return value;
>  }

[Severity: Medium]
Can gadgetfs_setup() race with ep0_process_pending_setup() because
dev->ep0_replaying is not checked here?

CPU0 (ep0_read -> replay)         CPU1 (UDC irq)
ep0_process_pending_setup()
  dev->ep0_replaying =3D 1
  gadgetfs_do_setup() -> -EOPNOTSUPP
  spin_unlock_irq(&dev->lock)
                                  gadgetfs_setup()  /* new SETUP */
                                    /* ep0_req_queued =3D=3D 0 */
                                    gadgetfs_do_setup()
                                      queue_ep0_req()
  usb_ep_set_halt(ep0)  <-- stalls new SETUP

When ep0_process_pending_setup() drops dev->lock around usb_ep_set_halt(),
dev->ep0_req_queued, dev->setup_out_ready, and dev->setup_out_copying are
all clear.  A new SETUP arriving on another CPU (or via an IRQ on the same
CPU after spin_unlock_irq()) enters gadgetfs_do_setup() immediately, and
the first thread then halts ep0 on top of the new control transfer.
Checking dev->ep0_replaying in the deferral condition would keep the new
SETUP serialized behind the replay.

[ ... ]

> @@ -1873,6 +1989,12 @@ gadgetfs_unbind (struct usb_gadget *gadget)
> =20
>  	spin_lock_irq (&dev->lock);
>  	dev->state =3D STATE_DEV_UNBOUND;
> +	dev->setup_generation++;
> +	dev->setup_out_pending =3D 0;
> +	dev->setup_out_ready =3D 0;
> +	dev->setup_out_error =3D 0;
> +	dev->setup_out_len =3D 0;
> +	dev->setup_pending =3D 0;
>  	while (dev->udc_usage > 0) {

[Severity: Medium]
Does gadgetfs_unbind() need to call wake_up(&dev->wait) and discard queued
GADGETFS_SETUP events?

On UDC drivers without gadget->ops->pullup (such as fsl_qe_udc or
goku_udc), gadget_unbind_driver() skips gadgetfs_disconnect() before
calling gadgetfs_unbind().  Because gadgetfs_unbind() leaves
GADGETFS_SETUP in dev->event[] and ep0_read() only rejects
dev->state <=3D STATE_DEV_OPENED, a subsequent ep0_read() in
STATE_DEV_UNBOUND can deliver that event and move dev->state back to
STATE_DEV_SETUP.

For a control-OUT setup, the following ep0_read() then blocks forever in
wait_event_interruptible() because dev->setup_out_ready was cleared and no
further callbacks will run; for a control-IN or zero-length setup,
ep0_write() or ep0_read() calls setup_req() with dev->req =3D=3D NULL and
ep->driver_data =3D=3D NULL, causing a NULL pointer dereference.

In addition, clearing dev->setup_out_ready here without wake_up(&dev->wait)
leaves any waiter entering ep0_read()'s lockless wait_event_interruptible()
(or ep0_poll()) unawakened across unbind.

[ ... ]

> @@ -1968,6 +2092,12 @@ gadgetfs_disconnect (struct usb_gadget *gadget)
>  		goto exit;
> =20
>  	INFO (dev, "disconnected\n");
> +	dev->setup_generation++;
> +	dev->setup_out_pending =3D 0;
> +	dev->setup_out_ready =3D 0;
> +	dev->setup_out_error =3D 0;
> +	dev->setup_out_len =3D 0;
> +	dev->setup_pending =3D 0;
>  	next_event (dev, GADGETFS_DISCONNECT);
>  	dev->state =3D STATE_DEV_UNCONNECTED;
>  	ep0_readable (dev);

[Severity: Medium]
Can dev->setup_pending survive a reset or disconnect when dev->state is
already STATE_DEV_UNCONNECTED?

gadgetfs_disconnect() (also used as .reset) jumps to exit when dev->state
is STATE_DEV_UNCONNECTED, before clearing dev->setup_pending.  If a first
reset moves dev->state to STATE_DEV_UNCONNECTED while ep0_read() is
sleeping in copy_to_user() with dev->setup_out_copying set, a SETUP
arriving before the copy finishes is saved in dev->pending_setup without
leaving STATE_DEV_UNCONNECTED.

A second reset or disconnect then takes the early exit and leaves
dev->setup_pending armed, so when ep0_read() finishes and calls
ep0_process_pending_setup() (which allows STATE_DEV_UNCONNECTED), the
stale pre-disconnect SETUP is replayed, moving dev->state back to
STATE_DEV_CONNECTED and posting a bogus GADGETFS_CONNECT event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com?part=3D4
