Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736748;
	b=jlhNamZ0M+Zrhemgww5lCwUjQdHaG+TL4hK1uFDztnhNj6H4l1wUl6uI0JH6c+L2KrY8
	 11Lb14oaXXGJU45I/urDi1InL16ThjN8xEYA3sIGiUDuXqItfijG9ObaHC3s9mm4qMwhe
	 pJESso3iLEemQKe3wQrBaorVhaaR9LvNloToOQptqqCZiGwN2BX9RxNaCBiO0HEHHxWsA
	 5EcdhAbPrf6jw9Oym3/Xaagyco2zf0AXhmbYiiAvG+0/qpCgm2sGPLZrxJUc5Gz9FTe9R
	 PL3SNEotbwITMwxaeB27DAkB3khWjR2xf9fzTym/cV5kFcCTOx/CdZw929aKMHBlI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xdF+xTCDk77hs3RMP92M0RAq/SM95vJEvOxotLag2WE=;
	b=ybQu3lNOGn5gRqS/fzdi4sGAHg3YrG8Zs7WeOtE+ykqxmUFPjPvyv8hELwZiTrYj3vrp
	 lzoYzUhURbWRfMxiqBoiOwWXroR3rJfUQ0Y7g5GgrBn43lN6jQIccJmmevwCWLXOxvpPk
	 y/94oVJhfJRuZrvZB74X67Cud4E7iNwrGau3J8Rl6NqrepwGHw/vqH7pQRG+gPxnbScyM
	 rXq4VCGYaxLNtmb8sIQVGju82tz09ClWr/783Q/ItXsqzkdynzLUex3m9jUQ+UmxBYWYW
	 rdOZSW0zanwKdByRUE85lk2ulSx/eOry5OfiHkkvoT+6Wx00zZaeDEUKRwm6IEpbDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAWKhE3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A537F606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 17:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAWKhE3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222021F000C4;
	Thu, 31 Dec 2026 17:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736748;
	bh=xdF+xTCDk77hs3RMP92M0RAq/SM95vJEvOxotLag2WE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EAWKhE3wBnV3Ea5sdp9eG0+pdlsqgG3Ck95T5nHheY3gLOnr9NJmyklUUJEromOTi
	 Kkdzp9zHzWc9Ss0z92v2CQpsxsy3xeFFo0z2o0hxDW3mcSWOeo1XUFkoD69rPE4oNj
	 hI+sMbYQU+SG+nPu4RaEoYz2tjzV/r+syhTT/JotwEpvr7nZiVkyW/AppDbtQ+7jso
	 fMpW4ghkF/P4jrV4hGUM9HecHXSQRtbWb/x1Y4LicVO7phwQLl2jsFZmTnp0nScPFi
	 ZtoBqOw7a/AxvAwdXIxctU5x+8p6gSjW4KWFh4VunPUPRifMH2qPiaqNlEp95IzfmL
	 NYlDYA7624IyQ==
Message-ID: <sashiko-outbox-294106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2] USB: Gadget: Fix race inherent in the Gadget API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alan Stern" <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org
In-Reply-To: <8ea95778-b9d6-4aeb-84f7-503062c8a823@rowland.harvard.edu>
References: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>
 <8ea95778-b9d6-4aeb-84f7-503062c8a823@rowland.harvard.edu>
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
Date: Thu, 31 Dec 2026 17:05:47 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] commit: missing mandatory Signed-off-by trailer
- [High] usb: gadget: concurrent shared dev->req mutation in gadgetfs
  ep0 paths
- [High] usb: gadget: NULL pointer dereference in usb_ep0_set_halt()
  fallback
- [Medium] usb: gadget: ep0_read() leaves setup_abort set and draws vbus
  on -EIDRM
- [Medium] usb: gadget: dummy_set_ep0_halt() omits non-empty ep->queue
  -EAGAIN check
- [Medium] usb: gadget: unlocked dum->driver read and missing is_enabled
  in dummy_hcd
- [Medium] usb: gadget: gadgetfs_setup_with_id() overwrites
  dev->setup_id prematurely
--

commit de454213ff7877eee0a4048e19fc10269487b686
Author: Alan Stern <stern@rowland.harvard.edu>

> USB: Gadget: Fix race inherent in the Gadget API
>
> Linux's Gadget API has a nasty race built into it: Queuing a delayed
> response to a SETUP packet can race with reception of a new SETUP
> packet.  Graphically:
>
>         UDC driver                      Gadget driver
>         ----------                      -------------
>         SETUP packet #1 arrives
>
>         Call gadget driver's ->setup()
>                                         ->setup() callback returns
>                                             USB_GADGET_DELAYED_STATUS
>                                         ...
>                                         Driver prepares its response
>                                         ...
>         SETUP packet #2 arrives
>
>         Call gadget driver's ->setup()  Call usb_ep_queue() with response
>                                             to SETUP #1
>
> With concurrent execution of the last two steps, there's no way to
> guarantee that the response to SETUP #1 won't be sent to the host as if
> it were the response to SETUP #2.
>
> It's not possible to fix this race by modifying only the UDC drivers or
> only the gadget drivers.  Both need to be changed.
>
> The fix presented here works as follows.  A UDC driver will assign a
> new ID number to each SETUP packet it receives, and a gadget driver
> will include this ID when it queues a response to the SETUP.  Then the
> UDC driver can immediately discard responses that contain an ID
> different from the most recent one (which would prevent the response
> in the diagram above from being accepted).
>
> The approach for implementing this involves two steps.  In the first
> step, a new .setup_id field is added to struct usb_request and a new
> ->setup_with_id() callback is added to struct usb_gadget_driver().
>
>         An updated UDC driver will invoke the ->setup_with_id()
>         callback if it is present in the gadget driver; otherwise it
>         will invoke ->setup() as before.
>
>         Similarly, an updated gadget driver will have a ->setup()
>         callback that merely calls the ->setup_with_id() routine with
>         an ID number of 0.
>
>         Lastly, an updated UDC driver will check the .setup_id value in
>         each request queued for ep0, and it will reject the request if
>         the gadget driver does have a ->setup_with_id() callback and the
>         ID value is out of date.
>
> In this way we can have a mixture of updated and non-updated drivers on
> both sides.  When all the drivers have been updated, the old ->setup()
> callbacks can be removed and ->setup_with_id() can be renamed to
> ->setup().
>
> The same problem occurs with a delayed usb_ep_set_halt() for ep0:
> There is no way to tell which SETUP packet the halt is meant for.  The
> fix for this problem is a little simpler, needing only one step.  A
> new usb_ep0_set_halt() routine is added to the UDC core, which takes a
> setup_id along with the usb_ep argument (which must always refer to
> ep0).  Also, add a ->set_ep0_halt() is added to usb_ep_ops.
>
> An updated gadget driver will call usb_ep0_set_halt() whenever it
> wants to halt ep0.  The core will dispatch this to ->set_ep0_halt() if
> the UDC driver supports it, otherwise to ->set_halt().
>
> An initial implementation is shown below.  It is in fact three
> separate patches combined together: one updating gadget.h with the new
> field members and core routine, one updating dummy-hcd to implement
> the new approach, and one updating gadgetfs.  The last two should be
> used as guidelines for updating all existing UDC and gadget drivers,
> something an LLM ought to be able to carry out fairly easily (although
> the composite driver is likely to require human attention).
>
> Warning: As of now, this is completely untested.  I'd like to get some
> review comments (including Sashiko's) and see if any alterations are
> justified before running real tests.
>
> Alan Stern
>
> Not-signed-off-by: Alan Stern <stern@rowland.harvard.edu>

[Severity: High]
This patch carries Not-signed-off-by instead of the mandatory Signed-off-by
trailer required by the Developer Certificate of Origin.  A valid
Signed-off-by trailer will need to be added before merging.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index a2b4ea01cb4a7..5f0384c973190 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1074,11 +1077,14 @@ ep0_read (struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			struct usb_request	*req =3D dev->req;
> =20
>  			if ((retval =3D setup_req (ep, req, 0)) =3D=3D 0) {
> +				req->setup_id =3D dev->setup_id;
>  				++dev->udc_usage;
>  				spin_unlock_irq (&dev->lock);
>  				retval =3D usb_ep_queue (ep, req, GFP_KERNEL);
>  				spin_lock_irq (&dev->lock);
>  				--dev->udc_usage;
> +				if (retval < 0)
> +					clean_req(ep, req);
>  			}

[Severity: High]
Can dropping dev->lock around usb_ep_queue() on the shared dev->req cause
clean_req() to kfree() dev->dev or dev->buf, or allow a concurrent SETUP
packet to overwrite req->setup_id?

CPU0 (ep0_read)                   CPU1 (dummy_timer)
setup_req(ep, dev->req, 0)
dev->req->setup_id =3D id1
spin_unlock_irq(&dev->lock)
                                  ++dum->ep0_last_id (now id2)
                                  gadgetfs_setup_with_id(..., id2)
                                    dev->req->buf =3D dev->dev
usb_ep_queue(ep, dev->req, ...)
  -> -EIDRM
spin_lock_irq(&dev->lock)
clean_req(ep, dev->req)
  kfree(dev->req->buf)            <-- invalid kfree(dev->dev)

dev->dev and dev->hs_config are interior pointers into dev->buf, and
dev->config aliases dev->buf itself (which dev_release() frees).  When an
in-kernel USB_REQ_GET_DESCRIPTOR arrives during the lock drop, clean_req()
sees req->buf !=3D dev->rbuf and either corrupts the slab by freeing an
interior pointer or prematurely frees dev->buf (causing a use-after-free
on dev->config->bMaxPower and a later double free in dev_release()).

If the superseding SETUP is a delegated OUT transfer with data,
gadgetfs_setup_with_id() instead overwrites dev->req->setup_id with id2
before queueing, which defeats -EIDRM rejection and lets both callers pass
dummy_queue()'s unlocked !list_empty(&req->queue) check to double-queue
dev->req.

ep0_write() has the same shared dev->req race across copy_from_user()
(which can write past the 18-byte dev->dev tail), an unlocked read of
dev->setup_wLength, and usb_ep_queue().

>  			dev->state =3D STATE_DEV_CONNECTED;

[Severity: Medium]
When usb_ep_queue() returns -EIDRM here, does ep0_read() leave
dev->setup_abort set and still call usb_gadget_vbus_draw()?

If SETUP #2 arrives during the unlocked usb_ep_queue() window,
gadgetfs_setup_with_id() sees STATE_DEV_SETUP and sets dev->setup_abort =3D=
 1.
ep0_read() returns -EIDRM without clearing dev->setup_abort, so the next
ep0_read() returns a spurious second -EIDRM instead of delivering SETUP #2.

Unconditionally setting dev->state =3D STATE_DEV_CONNECTED also overwrites
STATE_DEV_UNCONNECTED if gadgetfs_disconnect() ran during the lock drop,
and the following dev->current_config block calls usb_gadget_vbus_draw()
even when usb_ep_queue() failed with -EIDRM or -ESHUTDOWN.

[ ... ]

> @@ -1484,6 +1493,7 @@ gadgetfs_setup (struct usb_gadget *gadget, const st=
ruct usb_ctrlrequest *ctrl)
>  	}
> =20
>  	spin_lock (&dev->lock);
> +	dev->setup_id =3D id;
>  	dev->setup_abort =3D 0;
>  	if (dev->state =3D=3D STATE_DEV_UNCONNECTED) {

[Severity: Medium]
Does unconditionally overwriting dev->setup_id here let a stale response
or halt for SETUP #1 inherit SETUP #2's ID and bypass -EIDRM rejection?

If delegated SETUP #1 is queued in dev->event[] and an in-kernel SETUP #2
(such as USB_REQ_GET_DESCRIPTOR) arrives before userspace reads it,
dev->setup_id becomes id2 while next_event() never runs to evict SETUP #1.
When userspace later reads SETUP #1 and responds or calls
usb_ep0_set_halt(), it uses id2, so dummy_queue() and dummy_set_ep0_halt()
accept the stale operation against SETUP #2.

Similarly, if userspace is already in STATE_DEV_SETUP when SETUP #2
arrives, dev->setup_id is overwritten with id2 and dev->setup_abort is set;
once ep0_poll(), ep0_read(), or ep0_write() clears dev->setup_abort
without leaving STATE_DEV_SETUP, the next ep0 I/O submits SETUP #1's
response with id2.  Tracking the setup ID per queued GADGETFS_SETUP event
(or invalidating unread SETUP events on any new SETUP and updating the
active ID only when userspace reads it) would prevent this mismatch.

[ ... ]

> diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
> index e6bf83604e7f1..0eea27e2e363e 100644
> --- a/drivers/usb/gadget/udc/core.c
> +++ b/drivers/usb/gadget/udc/core.c

[ ... ]

> +int usb_ep0_set_halt(struct usb_ep *ep, unsigned int setup_id)
> +{
> +	int ret;
> +
> +	if (ep->ops->set_ep0_halt)
> +		ret =3D ep->ops->set_ep0_halt(ep, setup_id);
> +	else
> +		ret =3D ep->ops->set_halt(ep, 1);
> +	trace_usb_ep_set_halt(ep, ret);
> +
> +	return ret;
> +}

[Severity: High]
Can the fallback path dereference a NULL ep->ops->set_halt pointer?

ast_vhub_ep0_ops in drivers/usb/gadget/udc/aspeed-vhub/ep0.c leaves both
set_ep0_halt and set_halt NULL, so stalling ep0 via gadgetfs on aspeed-vhub
will hit a NULL pointer dereference.  Checking else if (ep->ops->set_halt)
and returning -EOPNOTSUPP when neither callback is set avoids the crash.

[ ... ]

> diff --git a/drivers/usb/gadget/udc/dummy_hcd.c b/drivers/usb/gadget/udc/=
dummy_hcd.c
> index bbfbd287b8a06..b3f2d2280a624 100644
> --- a/drivers/usb/gadget/udc/dummy_hcd.c
> +++ b/drivers/usb/gadget/udc/dummy_hcd.c

[ ... ]

> @@ -881,6 +897,33 @@ static int dummy_set_wedge(struct usb_ep *_ep)
>  	return dummy_set_halt_and_wedge(_ep, 1, 1);
>  }
> =20
> +static int dummy_set_ep0_halt(struct usb_ep *_ep, unsigned int setup_id)
> +{
> +	struct dummy_ep		*ep;
> +	struct dummy		*dum;
> +	unsigned long		flags;
> +	int			rc;
> +
> +	if (!_ep)
> +		return -EINVAL;
> +	ep =3D usb_ep_to_dummy_ep(_ep);
> +	dum =3D ep_to_dummy(ep);
> +	if (ep !=3D &dum->ep[0])
> +		return -EINVAL;
> +	if (!dum->driver)
> +		return -ESHUTDOWN;

[Severity: Medium]
Should the !dum->driver check move inside dum->lock alongside an
!is_enabled(dum_hcd) check, as in dummy_queue()?

dummy_udc_stop() clears dum->driver and increments dum->ep0_last_id under
dum->lock, so an unlocked check here can race with teardown and return
-EIDRM instead of -ESHUTDOWN.  Without checking !is_enabled(dum_hcd) under
dum->lock, a call on a disabled port with a matching setup_id also sets
ep->halted =3D 1 and returns 0 instead of -ESHUTDOWN.

> +	spin_lock_irqsave(&dum->lock, flags);
> +	if (setup_id =3D=3D dum->ep0_last_id) {
> +		rc =3D 0;
> +		ep->halted =3D 1;
> +	} else {
> +		rc =3D -EIDRM;
> +	}
> +	spin_unlock_irqrestore(&dum->lock, flags);
> +	return rc;
> +}

[Severity: Medium]
Should dummy_set_ep0_halt() check !list_empty(&ep->queue) and return
-EAGAIN when an ep0 request is still queued?

The new kernel-doc for usb_ep0_set_halt() specifies returning -EAGAIN if
any transfer requests are still queued.  Setting ep->halted =3D 1 while a
request is on dum->ep[0].queue causes dummy_timer() to fail the host URB
with -EPIPE without dequeuing that request, leaving it stranded until a
later SETUP packet flushes it with -EOVERFLOW or stop_activity() nukes it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8ea95778-b9d6-4aeb-=
84f7-503062c8a823@rowland.harvard.edu?part=3D1
