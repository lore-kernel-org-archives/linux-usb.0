Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087948;
	b=j2JWQ561U5in3lXhkx2ZF0Y34U5qf+i+4+4EHqhaICt808mwO6IZS+C66J+xw30ef6lX
	 yGUizTq5gubftDDYksbTltPWnHv3pXX2cLeo4NBzzgT7MbZTM82myTYMwhSxbXPLuyV37
	 J+J5JF2xDRCdoNrbl3s9b6GDuuCgrQNsdlC8ovSBgnm3jMNPGKGS7gYBvZGOuyw0sRpFb
	 vhYtqr2X7MkDc7fiQnikn9L0EOXtW+1iK04NBmQSfaSC7Cqyb+Pa7npMXMjmhO95wWgCu
	 wr1FtDoPB8QmwOelesIzSR7PBRrybXVO17UBOi2I+mJgvppzDU3FzG10noKK3N1iO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5blD/TzBlmKxpzokiKIwdF0lbxaQXzVQGAsPgqySwJ0=;
	b=NDLF8Y2+HmCbnwjML7o+/0J48pFmKwYCdnNdekWm4TzUSQNyu8S+iWzvMqxHErglr9Fw
	 m5xxX7nmWeU3P21W0++Zurz1NwGaa2jlPWsMYRtxyC8InuKwbu51LwdhjP6XhAnfzXXir
	 hpX4XtBU8PikXRTTpro/ut3mS8tHoE/xyVAJ0s2ybnKa1oBbEafYADd/H8e1IFfuRMOyb
	 FnOI9Xgw/DEThI1IYNgeoqEigR/LDk6At+Vq0C0cXYa3xO5zrEygA3Dk5Ejp1Do16JmPt
	 D+js5tsBGY8Ssxd+JzECuxOMXyKMqFshqIQiWCml9NqTdxTurcnvSGxdnWjagi9ZcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Nh6OQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F808606A684
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Nh6OQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D11CC1F01562;
	Sat, 12 Dec 2026 15:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087947;
	bh=5blD/TzBlmKxpzokiKIwdF0lbxaQXzVQGAsPgqySwJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0Nh6OQMisEkSxVkgZPiCTtLusIwyXBvqB/Zesf0KLwPti92eLk1egjapu5PZYUpW
	 LmCthibOm51RdRfEM5j9m+3YpqSImsQGDRJ4ojRUHqVbwZ7u8mfRi6XmRIi4UPg0M9
	 XvVC64FBqR+hgmfl+RLqJrn1S4+0UOOSbzCnIPaVZ0mn6rnXb05Q7B3oKYkVpuDFeW
	 f7nWMXWCPAl1i909eg70KyCRzE/jXMuMhARbCoK5fPsT2t31k0I+in7/2cm0FpzVJD
	 R8ICUTc7bC9bFRhdd79RW+dzUySoBfG30lK8LMMRD9ieH7s6NYm3LD9YBzGjNgcufq
	 w1I8x2FINinbw==
Message-ID: <sashiko-outbox-265698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-1-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-1-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:05:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: gadget: gadgetfs: deadlock in gadgetfs_unbind() on ep0
  dequeue failure
- [High] usb: gadget: gadgetfs: ep0_req_queued stuck set on
  delayed-status UDCs
- [Medium] usb: gadget: gadgetfs: bitfield race on gadget_registered in
  dev_config()
- [Medium] usb: gadget: gadgetfs: gadgetfs_setup() drops SETUP while
  ep0_req_queued
- [Low] usb: gadgetfs: redundant and spurious dev->wait wakeups in
  ep0_complete()
--

commit c314c53352eebf9a72f109736424ee647fe11471
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: fix ep0 request lifetime on unbind

This commit tracks in-flight ep0 requests through a shared queue_ep0_req()
helper and ep0_complete() callback, and dequeues and waits for any active e=
p0
request in gadgetfs_unbind() before freeing dev->req.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index cc059a6ee2629..f2047e9c0cfc1 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -135,11 +135,14 @@ struct dev_data {
>  	unsigned			usermode_setup : 1,
>  					setup_in : 1,
>  					setup_can_stall : 1,
> +					setup_out_pending : 1,
>  					setup_out_ready : 1,
>  					setup_out_error : 1,
>  					setup_abort : 1,
> -					gadget_registered : 1;
> +					gadget_registered : 1,
> +					ep0_req_queued : 1;

[Severity: Medium]
Can placing ep0_req_queued and setup_out_pending in the same bitfield word =
as
gadget_registered cause a data race with dev_config()?

dev_config() sets dev->gadget_registered =3D true without holding dev->lock
after usb_gadget_register_driver() returns, by which time
gadget_bind_driver() has already enabled async callbacks and connected the
pullup.  A concurrent host enumeration request (such as GET_DESCRIPTOR) can
modify ep0_req_queued or setup_out_pending in the same unsigned word under
dev->lock:

CPU0                                CPU1
dev_config()
  usb_gadget_register_driver()
    gadget_bind_driver()
      usb_udc_connect_control_locked()
                                    gadgetfs_setup()
                                      spin_lock(&dev->lock)
                                      queue_ep0_req()
                                        dev->ep0_req_queued =3D 1
  dev->gadget_registered =3D true     <-- non-atomic RMW on shared word

Because C bitfield updates compile to non-atomic read-modify-write operatio=
ns
on the enclosing word, this can lose updates to ep0_req_queued (leading to a
use-after-free or permanent hang on unbind) or to gadget_registered (causing
dev_release() to skip unregistering the driver).  Protecting
dev->gadget_registered with dev->lock or moving it out of this bitfield
avoids the race.

[ ... ]

>  static void ep0_complete (struct usb_ep *ep, struct usb_request *req)
>  {
> -	struct dev_data		*dev =3D ep->driver_data;
> +	struct dev_data		*dev =3D req->context;
>  	unsigned long		flags;
> -	int			free =3D 1;
> =20
>  	/* for control OUT, data must still get to userspace */
>  	spin_lock_irqsave(&dev->lock, flags);
> -	if (!dev->setup_in) {
> +	if (dev->setup_out_pending) {
>  		dev->setup_out_error =3D (req->status !=3D 0);
> -		if (!dev->setup_out_error)
> -			free =3D 0;
> +		if (dev->setup_out_error)
> +			clean_req(req);
> +		else
> +			dev->setup_out_pending =3D 0;
>  		dev->setup_out_ready =3D 1;
>  		ep0_readable (dev);
> +	} else {
> +		clean_req(req);
>  	}
> -
> -	/* clean up as appropriate */
> -	if (free && req->buf !=3D &dev->rbuf)
> -		clean_req (ep, req);
> -	req->complete =3D epio_complete;
> +	dev->ep0_req_queued =3D 0;
> +	wake_up(&dev->wait);
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  }

[Severity: Low]
Does calling wake_up(&dev->wait) unconditionally in ep0_complete() cause
spurious and redundant wakeups?

On every non-OUT completion (such as control-IN responses, status ACKs, and
in-kernel GET_DESCRIPTOR replies), this wakes userspace threads waiting on
dev->wait in ep0_read() or ep0_poll() even though neither dev->ev_next nor
dev->setup_out_ready changed.  On the dev->setup_out_pending branch,
ep0_readable() already called wake_up(&dev->wait) under the same lock, so t=
he
waitqueue is woken twice back-to-back.

Since gadgetfs_unbind() only waits on !dev->ep0_req_queued after setting
dev->state =3D STATE_DEV_UNBOUND, guarding this wake_up(&dev->wait) with
dev->state =3D=3D STATE_DEV_UNBOUND (or using a separate completion for unb=
ind)
avoids both.

[ ... ]

> +/* Called with dev->lock held. */
> +static int queue_ep0_req(struct dev_data *dev, bool process_ctx)
> +{
> +	struct usb_ep		*ep =3D dev->gadget->ep0;
> +	struct usb_request	*req =3D dev->req;
> +	int			ret;
> +
> +	++dev->udc_usage;
> +	dev->ep0_req_queued =3D 1;
> +	if (process_ctx)
> +		spin_unlock_irq(&dev->lock);
> +	else
> +		spin_unlock(&dev->lock);
> +
> +	ret =3D usb_ep_queue(ep, req, process_ctx ? GFP_KERNEL : GFP_ATOMIC);
> +
> +	if (process_ctx)
> +		spin_lock_irq(&dev->lock);
> +	else
> +		spin_lock(&dev->lock);
> +	--dev->udc_usage;
> +	if (ret < 0) {
> +		clean_req(req);
> +		dev->ep0_req_queued =3D 0;
> +		wake_up(&dev->wait);
> +	}
> +	return ret;
> +}

[Severity: High]
Can dev->ep0_req_queued get stuck at 1 on UDCs that do not invoke
req->complete() for delayed-status ep0 requests?

For zero-length delegated requests such as SET_CONFIGURATION,
gadgetfs_setup() returns USB_GADGET_DELAYED_STATUS, and userspace later
acknowledges it in ep0_read() via setup_req(ep, req, 0) and queue_ep0_req().
Some UDC drivers (such as mtu3 and bdc) handle delayed_status by advancing
the status stage internally and returning 0 without queueing req or calling
req->complete():

drivers/usb/mtu3/mtu3_gadget_ep0.c:ep0_queue() {
    ...
	if (mtu->delayed_status) {

		mtu->delayed_status =3D false;
		ep0_do_status_stage(mtu);
		/* needn't giveback the request for handling delay STATUS */
		return 0;
	}
    ...
}

Because ep0_complete() never runs, dev->ep0_req_queued stays 1 permanently
after the first SET_CONFIGURATION: every later gadgetfs_setup() defers
incoming SETUP packets indefinitely, setup_req() returns -EBUSY, and closing
ep0 deadlocks in gadgetfs_unbind() waiting for !dev->ep0_req_queued.

[ ... ]

> @@ -1483,6 +1513,15 @@ gadgetfs_setup (struct usb_gadget *gadget, const s=
truct usb_ctrlrequest *ctrl)
>  	}
> =20
>  	spin_lock (&dev->lock);
> +	if (dev->ep0_req_queued) {
> +		/*
> +		 * An earlier ep0 request is still being submitted or
> +		 * completing; leave ep0 unqueued so the controller NAKs
> +		 * rather than reusing dev->req or halting the endpoint.
> +		 */
> +		spin_unlock(&dev->lock);
> +		return w_length =3D=3D 0 ? USB_GADGET_DELAYED_STATUS : 0;
> +	}

[Severity: Medium]
Does returning 0 or USB_GADGET_DELAYED_STATUS here silently drop the incomi=
ng
SETUP packet?

When a new SETUP arrives while dev->ep0_req_queued is set, this branch
returns without recording the request or queueing any response.  UDC drivers
(such as dwc3, dwc2, or dummy_hcd) then wait indefinitely for a response th=
at
is never queued, causing the host control transfer to time out.

Note that although follow-up commit "usb: gadget: gadgetfs: NAK new setups
until control-OUT data is read" saves the deferred packet in
dev->pending_setup, ep0_complete() still invokes ep0_process_pending_setup()
after a failed delegated control-OUT transfer while dev->state is
STATE_DEV_SETUP, which clears and discards dev->pending_setup.

[ ... ]

> @@ -1784,12 +1814,32 @@ gadgetfs_unbind (struct usb_gadget *gadget)
>  	spin_unlock_irq (&dev->lock);
> =20
>  	destroy_ep_files (dev);
> +
> +	spin_lock_irq(&dev->lock);
> +	req =3D dev->req;
> +	dev->req =3D NULL;
> +	if (req) {
> +		if (dev->ep0_req_queued) {
> +			spin_unlock_irq(&dev->lock);
> +			usb_ep_dequeue(gadget->ep0, req);
> +			spin_lock_irq(&dev->lock);
> +			/*
> +			 * usb_ep_dequeue() may return before the completion
> +			 * routine runs; wait until completion finishes.
> +			 */
> +			wait_event_lock_irq(dev->wait, !dev->ep0_req_queued,
> +					    dev->lock);
> +		}
> +		clean_req(req);
> +	}
> +	spin_unlock_irq(&dev->lock);
> +
> +	if (req)
> +		usb_ep_free_request(gadget->ep0, req);

[Severity: High]
Can ignoring the return value of usb_ep_dequeue() cause gadgetfs_unbind() to
deadlock permanently in wait_event_lock_irq()?

Several UDC drivers (such as mtu3 in mtu3_ep0_dequeue() and musb in
musb_g_ep0_dequeue()) do not drain ep0 on disconnect and unconditionally re=
turn
-EINVAL from ep0 dequeue without invoking req->complete().

In gadget_unbind_driver(), usb_gadget_udc_stop_locked() (which is what
finally nukes ep0 on those controllers) only runs after udc->driver->unbind=
()
returns.  Because pullup is already off, async callbacks are disabled, and
usb_ep_dequeue() failed without scheduling ep0_complete(),
dev->ep0_req_queued never clears and gadgetfs_unbind() hangs forever in
uninterruptible sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com?part=3D1
