Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877546;
	b=xZdjSc4iyh0ve0TairgEu9Fu0zUEcsYh2sRlPkGEkE8Fd6U13jmZRftVIYzSb2NHOivJ
	 VuM7M7fqqCoDPa0t8X+ZQUcLz3PPpZkfiOC5sIuVHudUtbZGpHN5xlqohLdmGPsvMnlk7
	 BJHgG4TG6Kbxt5XwWv6aZMAwU7tpmisTv93qv2n0BDLv4EjgAEC3kOv5dJmMUCbBKIDYB
	 arJ+XECbf3XMGSkx0hrqN8Ms52zzFM5VtKMtUMkrcwNRohUS9JoTuiIiWN6TAAKigiQlQ
	 GQQ7NJEQTHW5HKk0plySFG30uQBDQDObXsgoKyghoIDRb9y0MRS+DloeE62sUuymitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cSzjNKmz1mW/MLYqDpSFszpKhm/3BIyQtqn3w2JbcgQ=;
	b=Q6yPTjCI3t2rNkUxEflDy+//p09aMu5TPybxzxcNXEyGgjsId72ddGNnnCYU6897lTR5
	 /zS+nVaZVEoXTIR9cD+DB6vuJqsvATNvFi1dHXoR7pFQo52XVTd55bLafkFNT3P39SDXV
	 nTr8PHoefyBwXE4vn9KJNMkIpoXFoQUQ6RnrPOQBafF8I7XIoKUJVEoZyf3ZIAo1bCDnc
	 p9QuqgWhz0fZLhEg5ajTEhRg2SdnRxQg6aq1GXPrRu6Os8GEWEVVM3FWk0O7ki7mWOA7x
	 ViA+mN08eZg8MPhIs7ftUnVoTC7r3QO0VRXTFkTXTy7sFDxQI+WHhOoaq56gQXuLShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PQsRSF/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1B4606B848
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQsRSF/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC9B1F000DB;
	Mon, 21 Dec 2026 18:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877546;
	bh=cSzjNKmz1mW/MLYqDpSFszpKhm/3BIyQtqn3w2JbcgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PQsRSF/PV2a5xxPlfs4Y6f1lVtwJhTiRSD/7rBu0zbAdpJzufBYHZyPGGbYFN4kS6
	 9mNWpN6vV+9NoCm+yGJxCnjm5JDZfcELvUNm9j2zdAgiko6yJGP/iZ40j5kscqyNNS
	 1j7KYsUdSbhtv0o9QV8/1q+XBlMMEPHq35LzmzwEF8mlWrCJrfuQAI3YjSazIx5svG
	 Lx96bF+C4to+h9EXwVDBdB8yNH1MuZB7+L0/DoUduHlX97KveVtyiGuPFrPfeLhzIp
	 InFdzYDUgyfJNw8Rxy/FiaGsyp50dzghIfxnFF998Kh3Mn7iOVjynWYlml70EJQP9d
	 oFbW6DSmdooVw==
Message-ID: <sashiko-outbox-282410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] USB: gadgetfs: Fix races and locking in
 asynchronous I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-329-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-329-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:25:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadgetfs: use-after-free of usb_ep and module text in
  ep_unlink_worker()
- [Medium] usb: gadgetfs: use-after-free of priv->epdata in
  ep_aio_complete()
--

commit 471c02539ed35efe2a9c57b5acdc6fb8632fffaf
Author: Alan Stern <stern@rowland.harvard.edu>

USB: gadgetfs: Fix races and locking in asynchronous I/O

This commit serializes gadgetfs asynchronous I/O submission, completion, and
cancellation with a new spinlock and state tracking, and moves
usb_ep_dequeue() into a work item to avoid deadlocking on the aio context
lock.

Link: https://patch.msgid.link/c06cb937-6872-401a-8c94-1944f2838007@rowland=
.harvard.edu

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index 67c6ffaf4f72d..257ba1f596cff 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> +static void ep_unlink_worker(struct work_struct *work)
>  {
> -	struct kiocb_priv	*priv =3D iocb->private;
> +	struct kiocb_priv	*priv;
> +	struct usb_request	*req;
>  	struct ep_data		*epdata;
> -	int			value;
> +	struct usb_ep		*ep;
> +	enum aio_req_state	req_state;
> =20
> -	local_irq_disable();
> +	priv =3D container_of(work, struct kiocb_priv, unlink_work);
> +	req =3D priv->req;
>  	epdata =3D priv->epdata;
> -	// spin_lock(&epdata->dev->lock);
> -	if (likely(epdata && epdata->ep && priv->req))
> -		value =3D usb_ep_dequeue (epdata->ep, priv->req);
> -	else
> -		value =3D -EINVAL;
> -	// spin_unlock(&epdata->dev->lock);
> -	local_irq_enable();
> +	ep =3D priv->ep;
> =20
> -	return value;
> +	usb_ep_dequeue(ep, req);
> +
> +	spin_lock_irq(&aio_lock);
> +	req_state =3D priv->req_state;
> +	priv->cancel_state =3D AIO_UNLINK_DONE;
> +	spin_unlock_irq(&aio_lock);
> +
> +	/*
> +	 * req and epdata are freed after unlinking and completion are both don=
e.
> +	 * priv is freed after unlinking and giveback are both done.
> +	 */
> +	if (req_state >=3D AIO_COMPLETED) {
> +		/* priv may have been freed already, depending on req_state */
> +		usb_ep_free_request(ep, req);
> +		put_ep(epdata);
> +		if (req_state =3D=3D AIO_GIVEN_BACK)
> +			kfree(priv);
> +	}
> +}

[ ... ]

> +	INIT_WORK(&priv->unlink_work, ep_unlink_worker);
> +	schedule_work(&priv->unlink_work);
> +	return 0;
>  }

[Severity: High]
Can ep_unlink_worker() use a disabled or freed struct usb_ep if unbind runs
before the work item executes?

ep_aio_cancel() schedules unlink_work without incrementing dev->udc_usage or
synchronizing with endpoint teardown.  During process exit with an in-flight
AIO request, exit_aio() queues unlink_work and exit_files() then closes ep0,
letting gadgetfs_unbind() disable and clear the endpoint before the worker
runs:

CPU0                               kworker
exit_aio()
  ep_aio_cancel()
    schedule_work(&priv->unlink_work)
exit_files()
  dev_release() -> gadgetfs_unbind()
    /* dev->udc_usage is 0 */
    destroy_ep_files()
      usb_ep_disable(ep->ep)
      ep->ep =3D NULL
  /* UDC unbinds/frees usb_ep */
                                   ep_unlink_worker()
                                     usb_ep_dequeue(ep, req)
                                       <-- use-after-free

usb_ep_dequeue() invokes ep->ops->dequeue() without checking ep->enabled, so
ep_unlink_worker() can call into a disabled, unbound, or freed usb_ep (and
likewise in usb_ep_free_request()).  Holding dev->udc_usage across the
lifetime of unlink_work would keep gadgetfs_unbind() from returning early.

Separately, gadgetfs_cleanup() does not flush pending unlink_work or
copy_work items on module unload, allowing a worker to execute freed module
text; upstream companion commit dfb7052396e3 ("USB: gadgetfs: Wait for work
routines before unloading") fixes that with a dedicated workqueue but is not
present here.

[ ... ]

> @@ -510,25 +582,35 @@ static void ep_aio_complete(struct usb_ep *ep, stru=
ct usb_request *req)

[ ... ]

> -	usb_ep_free_request(ep, req);
> -	spin_unlock(&epdata->dev->lock);
> -	put_ep(epdata);
> +	spin_lock(&aio_lock);
> +	priv->req_state =3D new_req_state;
> +	cancel_state =3D priv->cancel_state;
> +	spin_unlock(&aio_lock);
> +
> +	if (new_req_state =3D=3D AIO_COMPLETED) {
> +		INIT_WORK(&priv->copy_work, ep_user_copy_worker);
> +		schedule_work(&priv->copy_work);
> +	}
> +	if (cancel_state !=3D AIO_UNLINKING) {
> +		usb_ep_free_request(ep, req);
> +		put_ep(priv->epdata);
> +		if (new_req_state =3D=3D AIO_GIVEN_BACK)
> +			kfree(priv);
> +	}
>  }

[Severity: Medium]
Does put_ep(priv->epdata) have a use-after-free regression when a
non-cancelled vectored read completes with data?

Once schedule_work(&priv->copy_work) queues the work item,
ep_user_copy_worker() owns priv and frees it when cancel_state is not
AIO_UNLINKING:

CPU0                               kworker
ep_aio_complete()
  schedule_work(&priv->copy_work)
                                   ep_user_copy_worker()
                                     ...
                                     kfree(priv)
  put_ep(priv->epdata)  <-- use-after-free

Caching epdata =3D priv->epdata in a local variable before scheduling
copy_work, as the code did previously, avoids dereferencing priv after
handing off ownership.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-329-sashal@kernel.org?part=3D1
