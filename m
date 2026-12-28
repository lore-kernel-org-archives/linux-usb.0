Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459023;
	b=Y5s1MnhsK0SKXeq2XTfHRuH6siQYtEjWDAM0sbxzCeBljFxLuOr5ZayZOSl/v/xzto5p
	 eE1+QAwPT3AtFgiE0g0MdqRumXg4WC2V0ixz3902UgppBUzigfu9bG+tYkIgOFULkQTxZ
	 I78geSJnjuW1BjIFD5trb7KvlM2Qpg6fc6/15r7ylL8jTYk8V28G2g+Ges7hVekxODpGq
	 YsRPFeKVV7NmQoYfXLqe4Zh6iGvhFcXdYQ/ZSOwgi5irXMAPvHNolACjGUIpjbsDU2uM9
	 63wJChZig9F0pLAQ5I6AxPCKwBrQzK2VlHs7P/keNs+jKjHDrXJk68atTX/IRukivvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIvzeyaZgEaUCCYwuz1mct3KOFffOesWVwxGvNS1oI0=;
	b=uZ+Lk7NYcv/rO4XSnYu8LQUvDGcHc7WkoZl39m+8bfOR4z6sZmZQbalgpLJmNqLeUjZQ
	 9C8EhoDfc+fW11kSAD6Vh6JqO/ceoL360scMbTLcw+5yyW1Jbn+nMC7R1L9TigT0HSlNz
	 /TYjC4ooSnfesEDM80D6XdJYSBMwVdc13WBwVSASWbXqoIpl96LkNybtuR7+R/IzpQ7u4
	 S3ddKKdKFuNdmgl1ff+y2pWoTaqJaMe53mSrqf/SF+G2CbW6s/p827oZpuo1GR83DzqsO
	 2LBlv0o/LpPG66/37CjFgDjiFaapEFr5Gcu4K+V2AG8YWsAxudlWGZW9fW79N+TfxHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTsvSiiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599C3606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 11:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTsvSiiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DA91F000DA;
	Mon, 28 Dec 2026 11:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459023;
	bh=eIvzeyaZgEaUCCYwuz1mct3KOFffOesWVwxGvNS1oI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTsvSiiGaZyySUqgaiTlmIN6AkdrGOq0HHTJ9ZH/ySimEidkWZuta+Nf9nOSYeOY6
	 XtSErAKgWLMzWbSfms53Ud09tbbRjviLulxVLid8ViEeT8K+YHPPq//kUH9W0nSV4T
	 vf7z/UfVO51oqBHwRxGJnr18eb5OyHPWIxYDnbB90SkfUS/xoXjxWIIAidpWvynQQK
	 kpYDRSK9Q0IkivCf1Xz8rbNKQ9ErqZzWQrvQKdlD0Ad+8A0BwFEZojCbux78cUFOnR
	 DJHP2t0bQhgOJHohACQtK1M9X2lsD2vl7YxLSyAxIxsSL4eSXgO9BHQ1tMZvtuPQEo
	 j4htjh4BJuhNQ==
Message-ID: <sashiko-outbox-290343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-gadgetfs-ep0-v13-1-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
 <20261228-gadgetfs-ep0-v13-1-f8b718b57bc1@gmail.com>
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
Date: Mon, 28 Dec 2026 11:57:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: gadgetfs: UAF when gadgetfs_unbind() frees
  timed-out ep0 requests
- [Medium] usb: gadget: gadgetfs: queue_ep0_status() re-submits active
  status_req
- [Medium] usb: gadget: gadgetfs: 1s unbind stall on UDCs not completing
  ep0 ZLP requests
--

commit 479313138630743ecaa5181699e36e9f0531142c
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: fix ep0 request lifetime on unbind

This commit tracks active ep0 data and status requests with dedicated
state flags, adds a separate preallocated 0-length status request, and
dequeues and waits for pending ep0 requests during gadgetfs_unbind()
before freeing them.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index cc059a6ee2629..8729ef1de55da 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> +/* Called with dev->lock held. */
> +static int queue_ep0_status(struct dev_data *dev, unsigned long *flags)
> +{
> +	struct usb_ep		*ep =3D dev->gadget->ep0;
> +	struct usb_request	*req =3D dev->status_req;
> +	bool			was_queued =3D dev->ep0_zlp_queued;
> +	unsigned int		seq =3D dev->ep0_zlp_seq;
> +	int			ret;
> +
> +	/*
> +	 * Some UDC drivers never invoke req->complete() for 0-length ep0
> +	 * requests, so keep an immutable status request separate from
> +	 * dev->req and do not block future transfers on ep0_zlp_queued.
> +	 */
> +	++dev->udc_usage;
> +	dev->ep0_submitting =3D 1;
> +	dev->ep0_zlp_queued =3D 1;
> +	spin_unlock_irqrestore(&dev->lock, *flags);
> +
> +	ret =3D usb_ep_queue(ep, req, GFP_ATOMIC);
> +
> +	spin_lock_irqsave(&dev->lock, *flags);
> +	dev->ep0_submitting =3D 0;
> +	--dev->udc_usage;
> +	if (ret < 0) {
> +		if (!was_queued || dev->ep0_zlp_seq !=3D seq) {
> +			dev->ep0_zlp_queued =3D 0;
> +			if (dev->state =3D=3D STATE_DEV_UNBOUND)
> +				wake_up(&dev->wait);
> +		}
> +	} else if (was_queued && (dev->ep0_zlp_seq - seq) =3D=3D 1) {
> +		/*
> +		 * A prior submission completed while we were unlocked right
> +		 * before usb_ep_queue() succeeded for this submission; keep
> +		 * ep0_zlp_queued set so gadgetfs_unbind() will dequeue it.
> +		 */
> +		dev->ep0_zlp_queued =3D 1;
> +	}
> +	return ret;
> +}

[Severity: Medium]
Can re-submitting dev->status_req while dev->ep0_zlp_queued is still 1
lead to a use-after-free on UDCs with deferred status completion?

On cdns2, cdns2_gadget_ep0_queue() handles CDNS2_STATUS_STAGE by
scheduling pending_status_wq, and cdns2_handle_setup_packet() does not
flush that work before a new SETUP arrives.  If userspace answers a
follow-up control-IN SETUP with a 0-length ep0_write(),
queue_ep0_status() re-submits dev->status_req onto pep->pending_list,
and the stale work item can then clear dev->ep0_zlp_queued after
queue_ep0_status() returns:

CPU0                              kworker
ep0_read(len=3D0)
  queue_ep0_status()
    ep0_zlp_queued =3D 1
    cdns2_gadget_ep0_queue()
      queue_work(pending_status_wq)
ep0_write(len=3D0)
  queue_ep0_status()
    cdns2_gadget_ep0_queue()
      list_add_tail(status_req)
                                  cdns2_pending_setup_status_handler()
                                    ep0_status_complete()
                                      ep0_zlp_queued =3D 0
gadgetfs_unbind()
  usb_ep_free_request(status_req)  <-- still on pep->pending_list

Because dev->ep0_zlp_queued was cleared by the prior completion,
gadgetfs_unbind() skips usb_ep_dequeue() and frees status_req while
cdns2 still holds it on pep->pending_list.

Separately, on mtu3 a delayed-status ZLP leaves dev->ep0_zlp_queued set
with dev->ep0_zlp_seq unchanged; if a later non-delayed 0-length
ep0_write() completes on another CPU before queue_ep0_status() reacquires
dev->lock, the (was_queued && (dev->ep0_zlp_seq - seq) =3D=3D 1) check
falsely sets dev->ep0_zlp_queued back to 1 even though no request is
queued.

[ ... ]

> @@ -1784,12 +1928,51 @@ gadgetfs_unbind (struct usb_gadget *gadget)
>  	spin_unlock_irq (&dev->lock);
> =20
>  	destroy_ep_files (dev);
> +
> +	spin_lock_irq(&dev->lock);
> +	req =3D dev->req;
> +	if (req && dev->ep0_req_queued) {
> +		spin_unlock_irq(&dev->lock);
> +		usb_ep_dequeue(gadget->ep0, req);
> +		spin_lock_irq(&dev->lock);
> +		/*
> +		 * usb_ep_dequeue() may return before completion finishes, or
> +		 * return an error if the request was already unlinked for an
> +		 * in-flight giveback (e.g. -EINVAL on SMP) or is still pending
> +		 * completion (e.g. -EOPNOTSUPP on bdc).  Always wait with a
> +		 * timeout before freeing dev->req.
> +		 */
> +		wait_event_lock_irq_timeout(dev->wait, !dev->ep0_req_queued,
> +					    dev->lock, HZ);
> +	}
> +	dev->req =3D NULL;
> +	dev->ep0_req_queued =3D 0;
> +
> +	status_req =3D dev->status_req;
> +	if (status_req && dev->ep0_zlp_queued) {
> +		spin_unlock_irq(&dev->lock);
> +		usb_ep_dequeue(gadget->ep0, status_req);
> +		spin_lock_irq(&dev->lock);
> +		/*
> +		 * Wait with a timeout even if usb_ep_dequeue() fails: an SMP
> +		 * giveback may still be running, while UDCs that do not
> +		 * complete 0-length status requests are bounded by the timeout.
> +		 */
> +		wait_event_lock_irq_timeout(dev->wait, !dev->ep0_zlp_queued,
> +					    dev->lock, HZ);
> +	}

[Severity: Medium]
Does this unconditionally stall every close and unbind for a full second
on UDCs that never complete 0-length ep0 requests?

On mtu3, bdc, and at91_udc, ep0_queue() returns 0 for delayed-status or
0-length ep0 transfers without queueing status_req or ever calling
req->complete(), so dev->ep0_zlp_queued stays 1 for the entire session.
On every normal close(ep0_fd) or unbind, gadgetfs_unbind() calls
usb_ep_dequeue() (which returns -EINVAL, and logs a dev_err() on bdc)
and then sleeps for HZ in TASK_UNINTERRUPTIBLE inside
wait_event_lock_irq_timeout() while holding driver-core locks under
driver_unregister().

> +	dev->status_req =3D NULL;
> +	dev->ep0_zlp_queued =3D 0;
> +	spin_unlock_irq(&dev->lock);
> +
> +	if (req)
> +		usb_ep_free_request(gadget->ep0, req);
> +	if (status_req)
> +		usb_ep_free_request(gadget->ep0, status_req);

[Severity: High]
Can freeing req and status_req after wait_event_lock_irq_timeout()
expires cause a use-after-free during usb_gadget_udc_stop_locked()?

In gadget_unbind_driver(), udc->driver->unbind() runs before
usb_gadget_udc_stop_locked().  On a UDC that does not drain ep0 on
disconnect and cannot dequeue ep0 requests (such as mtu3, where
mtu3_ep0_dequeue() always returns -EINVAL), an active ep0 request stays
linked on mtu->ep0->req_list after the 1-second timeout expires.

Because gadgetfs_unbind() ignores the timeout return value and
unconditionally calls usb_ep_free_request() and put_dev(dev), the
subsequent mtu3_gadget_stop() -> stop_activity() -> nuke() traverses the
freed request and invokes req->complete(), dereferencing freed
usb_request memory and potentially freed dev via req->context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gadgetfs-e=
p0-v13-0-f8b718b57bc1@gmail.com?part=3D1
