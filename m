Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516926;
	b=ut4ge671GPH+uA0lURaZZpJCTD/Gp922IkMGw5eBVG/Q1XD4A0shyEGs7zbCkeZkLPGn
	 ibx6iBYuAuA4gke+y2ZiguTWPViqk8pK70uThpSbzjx8PIJPATfkml/Ivp6skvNhCUbSV
	 D+deBNOhg/xxjHkU9u6IYXlwcb4f41HhB3jR8tP0uCdtZ4Qmu6sc8B9+sDTDE4wdHwoE6
	 NBShu5H7VWeyi25dqFkxN3exjQOf8ZFCnOSHVkjRNGncFZyymjzCKHP5tpm9/jMqnHQA2
	 0oB/nlnzC4xk7E0cNxe0CPbpt5WKxHxPsoimcg8MbNGLiTcaKtbeOBSKb7UHvGDYruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=psbg3QtuL7UEAQ3vkroDUOC2GUE3UwpgVL/zvi398es=;
	b=vQfprAYCNM+RPvzJuxlH54NpuOyUVYIQU6tO2XvMKsMHWKgsdqQzvE3ML/+1qPfoqrlk
	 fwVfiq5kzSg50rFrg1LaSm2Mj8eiYPg0JqhkjpyLQW9DEDKBrsJVwc+gI0eNKUk92rdpN
	 pgz5OdEh11nixYZAASoeCnnW+qfImRMxDpsfHcnSZ+c5B/iquKcVV2zSwMxErN5vozNvo
	 lDaxvvsvgpGW+wNWExbSpb1se/LFH0gyaKWXxpXklm4Yjq0YEXPNOsC0NIZEsDIamaEIh
	 6xY7b/VY60biFku0vp89vPbaxOgiGxvaXcY21uvKPU7DEP9iIO7uF2OdqogTeaoXBGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fnokBZo/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746EB606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnokBZo/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7D41F000DA;
	Tue, 29 Dec 2026 04:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798516926;
	bh=psbg3QtuL7UEAQ3vkroDUOC2GUE3UwpgVL/zvi398es=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fnokBZo/fv9zAMYE1PWzRUhBZmQM3g0Z8isIrGF16o6yDJfU1qE9G45cCsjpDsR+o
	 vl785U3b/3CGvCNYE0JmbQKL1h7/ch4RKnYERzsC7S4ak9yKA/wFK3XEa4F/jpa1Ij
	 l7cdV/5CklEi41SWQtqKRNqY03wFDynNxvkK0lhCRFzQ0O9YL2xFufOEBJrST3dleJ
	 ErhrGXWgLalhiJCRe6RZsrODGCe9h8c0H0H4aBxjIVMVKLiaNvjLt+QJr6sRh4D71L
	 0l5P0CG+p1zavMZ+xSj8+V55hLMZWnlSs4dbWxqN7zaXRR/8UiUssomcqHvc9zJ8Uk
	 AJFAUpWZIecMw==
Message-ID: <sashiko-outbox-291138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] USB: Gadget: Fix race inherent in the Gadget API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alan Stern" <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org
In-Reply-To: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>
References: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>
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
Date: Tue, 29 Dec 2026 04:02:05 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] commit: missing mandatory Signed-off-by trailer
- [High] usb: gadget: concurrent shared dev->req mutation in ep0_write()
  and ep0_read()
- [High] usb: gadget: ep0_read() mishandles usb_ep_queue() -EIDRM
  leaving ep0_complete
- [Medium] usb: gadget: gadgetfs_setup_with_id() overwrites
  dev->setup_id prematurely
- [Medium] usb: gadget: dummy_hcd: dummy_queue() mutates req before
  -EIDRM rejection
- [Medium] usb: gadget: dummy_hcd: late ep0_last_id increment in
  dummy_timer()
- [Medium] usb: gadget: dummy_hcd: stop_activity() does not invalidate
  ep0_last_id
- [Medium] usb: gadget: delayed EP0 stalls via usb_ep_set_halt() lack
  setup_id check
- [Medium] usb: gadget: dummy_hcd: TOCTOU NULL deref of dum->driver in
  dummy_queue()
- [Low] usb: gadget: dummy_hcd: unlocked dum->ep0_last_id read in
  dummy_timer()
--

commit 88fd189851f42547759637a84d6e9db1f0242bf4
Author: Alan Stern <stern@rowland.harvard.edu>

> USB: Gadget: Fix race inherent in the Gadget API
>
> Linux's Gadget API has a nasty race built into it: queuing a delayed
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
> There's no way to fix this race by modifying only the UDC drivers or
> only the gadget drivers.  Both need to be changed.
>
> The fix shown here works as follows.  A UDC driver will assign a new ID
> number to each SETUP packet it receives, and a gadget driver will
> include this ID when it queues a response to the SETUP.  Then the UDC
> driver can immediately discard responses that contain an earlier ID than
> the most recent one (which would prevent the response in the diagram
> above from being accepted).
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
> A initial implementation is shown below.  It is in fact three separate
> patches combined together: one updating gadget.h with the new field
> members, one updating dummy-hcd to implement the new approach, and one
> updating gadgetfs.  The last two should be used as guidelines for
> updating all existing UDC and gadget drivers, something an LLM ought to
> be able to carry out fairly easily (although the composite driver is
> likely to require human attention).
>
> Warning: As of now, this is completely untested.  I'd like to get some
> review comments (including Sashiko's) and see if any alterations are
> justified before running real tests.
>
> Alan Stern
>
> Not-signed-off-by: Alan Stern <stern@rowland.harvard.edu>

[Severity: High]
This patch has a Not-signed-off-by trailer instead of the mandatory
Signed-off-by trailer.  Before merging (once split and tested), a valid
Signed-off-by: Alan Stern <stern@rowland.harvard.edu> trailer is required.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index a2b4ea01cb4a7..b817dbef08e9f 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1037,6 +1038,7 @@ static int setup_req (struct usb_ep *ep, struct usb=
_request *req, u16 len)
>  	req->complete =3D ep0_complete;
>  	req->length =3D len;
>  	req->zero =3D 0;
> +	req->setup_id =3D dev->setup_id;
>  	return 0;
>  }

[Severity: High]
Can ep0_read() leave req->complete set to ep0_complete when usb_ep_queue()
rejects a superseded request with -EIDRM, causing an invalid kfree() on a
later in-kernel USB_REQ_GET_DESCRIPTOR?

When ep0_read() handles a 0-length OUT acknowledgement, setup_req() sets
req->complete =3D ep0_complete and req->setup_id =3D dev->setup_id before
ep0_read() drops dev->lock for usb_ep_queue().  If a new SETUP arrives
first, dummy_queue() returns -EIDRM without running req->complete, and
unlike ep0_write(), ep0_read() does not call clean_req() on failure.

On a subsequent in-kernel USB_REQ_GET_DESCRIPTOR, gadgetfs_setup_with_id()
sets req->buf to dev->dev or dev->config without resetting req->complete.
When that transfer completes, ep0_complete() calls clean_req() ->
kfree(req->buf), freeing an interior pointer into dev->buf (dev->dev) or
prematurely freeing dev->buf (dev->config, double-freed in dev_release()).

On that same error path, ep0_read() also unconditionally sets dev->state to
STATE_DEV_CONNECTED (potentially clobbering STATE_DEV_UNBOUND or
STATE_DEV_UNCONNECTED), calls usb_gadget_vbus_draw(), and leaves
dev->setup_abort set so the next ep0_read() returns a second -EIDRM.

[ ... ]

> @@ -1484,6 +1486,7 @@ gadgetfs_setup (struct usb_gadget *gadget, const st=
ruct usb_ctrlrequest *ctrl)
>  	}
> =20
>  	spin_lock (&dev->lock);
> +	dev->setup_id =3D id;
>  	dev->setup_abort =3D 0;
>  	if (dev->state =3D=3D STATE_DEV_UNCONNECTED) {
>  		if (gadget_is_dualspeed(gadget)

[Severity: Medium]
Can overwriting dev->setup_id unconditionally here defeat stale-response
rejection when an in-kernel SETUP arrives while a delegated SETUP is pendin=
g?

If SETUP #1 (id 1) is delegated into dev->event[] while dev->state is still
STATE_DEV_CONNECTED, and the host then sends an in-kernel request such as
USB_REQ_GET_DESCRIPTOR (id 2), dev->setup_id is overwritten with 2 while
SETUP #1 stays queued.  When userspace later reads SETUP #1 and replies,
setup_req() tags req->setup_id with 2, so dummy_queue() accepts it.

Similarly, if userspace already read SETUP #1 (dev->state =3D=3D STATE_DEV_=
SETUP),
ep0_poll() clears dev->setup_abort without leaving STATE_DEV_SETUP, letting
a subsequent ep0_write() or ep0_read() submit SETUP #1's response with
SETUP #2's id.

In-kernel responses should use the local id parameter directly, while
delegated GADGETFS_SETUP events should carry their own setup_id (or be
invalidated when superseded).

[ ... ]

> @@ -1664,6 +1667,7 @@ gadgetfs_setup (struct usb_gadget *gadget, const st=
ruct usb_ctrlrequest *ctrl)
>  	if (value >=3D 0 && dev->state !=3D STATE_DEV_SETUP) {
>  		req->length =3D value;
>  		req->zero =3D value < w_length;
> +		req->setup_id =3D dev->setup_id;
> =20
>  		++dev->udc_usage;
>  		spin_unlock (&dev->lock);

[Severity: High]
Because gadgetfs shares a single dev->req across ep0_write(), ep0_read(),
and gadgetfs_setup_with_id(), can a concurrent SETUP #2 overwrite
dev->req->buf and dev->req->setup_id while ep0_write() has dropped dev->loc=
k?

CPU0 (ep0_write)                  CPU1 (gadgetfs_setup_with_id)
spin_lock_irq(&dev->lock)
setup_req(..., dev->req, len)
  dev->req->setup_id =3D 1
dev->state =3D STATE_DEV_CONNECTED
spin_unlock_irq(&dev->lock)
                                  spin_lock(&dev->lock)
                                  dev->setup_id =3D 2
                                  req->buf =3D dev->dev  (18 bytes)
                                  req->setup_id =3D 2
                                  spin_unlock(&dev->lock)
                                  usb_ep_queue(ep0, dev->req, ...)
copy_from_user(dev->req->buf,
               buf, len)          <-- slab out-of-bounds write
usb_ep_queue(ep0, dev->req, ...)  <-- submits with setup_id =3D=3D 2

In this window, dev->req->setup_id is overwritten with 2 so dummy_queue()
does not reject the stale submission, copy_from_user() can write up to
RBUF_SIZE bytes into the 18-byte dev->dev tail of dev->buf, and clean_req()
on completion or error calls kfree() on dev->dev (invalid interior pointer)
or dev->config (use-after-free and double free in dev_release()).

The same shared dev->req overwrite and double-queue race occurs in
ep0_read() if a delegated OUT-with-data SETUP #2 arrives while dev->lock is
dropped before usb_ep_queue().

[ ... ]

> diff --git a/drivers/usb/gadget/udc/dummy_hcd.c b/drivers/usb/gadget/udc/=
dummy_hcd.c
> index bbfbd287b8a06..07811cc192d08 100644
> --- a/drivers/usb/gadget/udc/dummy_hcd.c
> +++ b/drivers/usb/gadget/udc/dummy_hcd.c
> @@ -297,6 +297,7 @@ struct dummy {
>  	struct dummy_ep			ep[DUMMY_ENDPOINTS];
>  	int				address;
>  	int				callback_usage;
> +	unsigned int			ep0_last_id;
>  	struct usb_gadget		gadget;
>  	struct usb_gadget_driver	*driver;
>  	struct dummy_request		fifo_req;

[Severity: Medium]
Should stop_activity() also increment dum->ep0_last_id so delayed ep0
responses from before a bus reset, disconnect, or UDC stop are rejected?

After a bus reset completes and dummy_hub_control() sets
USB_PORT_STAT_ENABLE, is_enabled(dum_hcd) is true while dum->ep0_last_id
still matches the pre-reset SETUP packet, so a late pre-reset response
submitted before the first post-reset SETUP is accepted onto
dum->ep[0].queue.  A concurrent dummy_queue() that passed the unlocked
is_enabled() check before stop_activity() can likewise enqueue a stale
request onto ep0 after stop_activity() drops dum->lock.

[ ... ]

> @@ -774,6 +775,13 @@ static int dummy_queue(struct usb_ep *_ep, struct us=
b_request *_req,
>  	_req->actual =3D 0;
>  	spin_lock_irqsave(&dum->lock, flags);
> =20
> +	/* Reject submissions for a superseded control transfer */
> +	if (ep =3D=3D &dum->ep[0] && dum->driver->setup_with_id &&
> +			_req->setup_id !=3D dum->ep0_last_id) {
> +		spin_unlock_irqrestore(&dum->lock, flags);
> +		return -EIDRM;
> +	}
> +
>  	/* implement an emulated single-request FIFO */
>  	if (ep->desc && (ep->desc->bEndpointAddress & USB_DIR_IN) &&
>  			!dum->fifo_req_busy &&

[Severity: Medium]
Can dum->driver->setup_with_id cause a NULL pointer dereference if
dummy_udc_stop() clears dum->driver after the unlocked check earlier in
dummy_queue()?

CPU0 (dummy_queue)                CPU1 (soft_connect_store)
if (!dum->driver || ...)          usb_gadget_udc_stop_locked()
                                    dummy_udc_stop()
                                      spin_lock_irq(&dum->lock)
                                      dum->driver =3D NULL
                                      spin_unlock_irq(&dum->lock)
spin_lock_irqsave(&dum->lock, ...)
dum->driver->setup_with_id        <-- NULL pointer dereference

Writing "disconnect" to sysfs soft_connect invokes dummy_udc_stop() while
the gadget driver is still bound and able to call usb_ep_queue() (for
example from gadgetfs ep0_write()).  Checking !dum->driver ||
!is_enabled(dum_hcd) under dum->lock closes this race.

[Severity: Medium]
Should _req->status =3D -EINPROGRESS and _req->actual =3D 0 be set after the
-EIDRM check under dum->lock?

Right now dummy_queue() overwrites both fields before rejecting a superseded
request, leaving an unqueued request whose completion callback will never
run marked -EINPROGRESS (and clobbering unread _req->actual if a gadget
driver shares a single ep0 usb_request).

[ ... ]

> @@ -1962,6 +1970,7 @@ static enum hrtimer_restart dummy_timer(struct hrti=
mer *t)
>  				ep->already_seen =3D 0;
>  				goto restart;
>  			}
> +			++dum->ep0_last_id;
> =20
>  			/* gadget driver never sees set_address or operations
>  			 * on standard feature flags.  some hardware doesn't

[Severity: Medium]
Is incrementing dum->ep0_last_id after the stale-request drain loop too
late?

CPU0 (dummy_timer)                CPU1
list_for_each_entry(req, ...)
  dummy_giveback()
    spin_unlock(&dum->lock)
                                  dummy_queue(ep0, old_req)
                                    _req->setup_id =3D=3D dum->ep0_last_id
                                    list_add_tail(...) <-- stale req queued
    spin_lock(&dum->lock)
  goto restart

Because dummy_giveback() drops dum->lock before ++dum->ep0_last_id runs, a
concurrent or re-entrant dummy_queue() with the superseded setup_id is
accepted instead of failing with -EIDRM.  In addition, if the new control
URB is unlinked during that unlock window, goto restart jumps to return_urb
and clears ep->setup_stage without ever incrementing dum->ep0_last_id.

Incrementing dum->ep0_last_id when ep->setup_stage =3D 1 is set for the new
control URB under dum->lock avoids both problems.

[ ... ]

> @@ -1980,8 +1989,14 @@ static enum hrtimer_restart dummy_timer(struct hrt=
imer *t)
>  			if (value > 0) {
>  				++dum->callback_usage;
>  				spin_unlock(&dum->lock);
> -				value =3D dum->driver->setup(&dum->gadget,
> -						&setup);
> +				if (dum->driver->setup_with_id)
> +					value =3D dum->driver->setup_with_id(
> +							&dum->gadget,
> +							&setup,
> +							dum->ep0_last_id);
> +				else
> +					value =3D dum->driver->setup(&dum->gadget,
> +							&setup);
>  				spin_lock(&dum->lock);
>  				--dum->callback_usage;

[Severity: Low]
Can reading dum->ep0_last_id after spin_unlock(&dum->lock) race with a
concurrent increment from the sibling HCD's hrtimer when is_super_speed=3D1?

Because find_endpoint() checks is_active() on the HCD matching
dum->gadget.speed rather than the calling dum_hcd, both hs_hcd->timer and
ss_hcd->timer can enter the ep0 setup path concurrently during a speed
switch, causing a data race on dum->ep0_last_id and passing the newer id to
setup_with_id().  Saving dum->ep0_last_id into a local variable before
unlocking avoids this.

> diff --git a/include/linux/usb/gadget.h b/include/linux/usb/gadget.h
> index 8285b19a25e02..dfa0cd064d12c 100644
> --- a/include/linux/usb/gadget.h
> +++ b/include/linux/usb/gadget.h

[ ... ]

> @@ -771,6 +781,9 @@ struct usb_gadget_driver {
>  	void			(*unbind)(struct usb_gadget *);
>  	int			(*setup)(struct usb_gadget *,
>  					const struct usb_ctrlrequest *);
> +	int			(*setup_with_id)(struct usb_gadget *,
> +					const struct usb_ctrlrequest *,
> +					unsigned int id);
>  	void			(*disconnect)(struct usb_gadget *);
>  	void			(*suspend)(struct usb_gadget *);
>  	void			(*resume)(struct usb_gadget *);

[Severity: Medium]
Does this API still leave deferred ep0 protocol stalls via
usb_ep_set_halt(ep0) vulnerable to the same superseded-SETUP race?

Deferred-setup drivers such as gadgetfs complete a control request either by
queueing a usb_request or by calling usb_ep_set_halt(ep0) (in ep0_read() and
ep0_write()).  Since usb_ep_set_halt() carries no setup_id, a delayed stall
for SETUP #1 can halt SETUP #2:

CPU0 (ep0_read / ep0_write)       CPU1 (dummy_timer)
spin_lock_irq(&dev->lock)
                                  ++dum->ep0_last_id  (now 2)
                                  ep->setup_stage =3D 0; ep->halted =3D 0
                                  spin_unlock(&dum->lock)
                                  gadgetfs_setup_with_id(..., 2)
                                    spin_lock(&dev->lock)  (waits)
usb_ep_set_halt(ep0)
  dum->ep[0].halted =3D 1
spin_unlock_irq(&dev->lock)
                                    ... returns >=3D 0
                                  if (ep->halted && !ep->setup_stage)
                                    status =3D -EPIPE  <-- stalls SETUP #2

To close the race for stalls before rolling this interface out to all UDC
and gadget drivers, deferred ep0 stalls would also need to carry and
validate setup_id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c7390760-1bf9-4592-=
8f56-9ca1a6608c46@rowland.harvard.edu?part=3D1
