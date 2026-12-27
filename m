Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396586;
	b=Si3l7H7pAOYVV04Kj51GySTiHLhVNXHYDu3IXpNkCGrnxAyLJLzimr6dpKSfqVmyn9+d
	 9AEb9vnx+u+GBAU5ZBZX5jfMRxQQIM+/5nCgdJN3SRHPxeZOlodWClRJAWrzj6cn0RzoT
	 7yvkbPVRdZE0+/BmwLvlrA2if0f0qgrQfz/YZY8QzNk8PizTg0k7QeiGZiLOpgBlj5ZZq
	 TPvO8F576XfV9OR7H+AE7KrF2MiyREDS+Tj39pZP7P63rlnz/JxEi1wlsa54481r959ga
	 rIjv811PFbMAVppdV3HBSpjX7z0UrBnXGzOjbt2TjM+OR3IQ09c9mOqdsiGWcZ2BqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eLzLycHoUINxQaYdpcEk0s7FKlwUktb8UIHnb7XbIvo=;
	b=ecQA7hA+6dNZfzLgjIg0KFUcM3K/koNPCzdUuGNLcsivzM0no76Tqq2O/cGdpR8aDl/d
	 yC1sJphO7aphaMsIsjpy2Ygx5pvGZemlY5hMSrTlJjVxD/aonK+SNsEnxgHKYKLMPeGWh
	 mdA5TmozN/hVOiLWsKNIwLeZM7KXoS4/1X+Mk9eXLreEBzPCMLOumrXHMpY2Sj3M7emhs
	 lAGKg4efSRf6Rv3t6HWWI5BqzHeTVYS+UxN+hVRvBQmnqiA1DQ82DCO/rKd/QrkA8EZIJ
	 DVeXvELA4jw0VbdIJV2JndrrVAr2yvqphN/VCbVV9xPgLht9tyHXyuOGn99xSb2VOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT4MR2hs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71167606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT4MR2hs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13FF1F000DA;
	Sun, 27 Dec 2026 18:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798396586;
	bh=eLzLycHoUINxQaYdpcEk0s7FKlwUktb8UIHnb7XbIvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kT4MR2hs6yoZNI2vL1oVWx1emIR5qBMmomIa7JAt/umjaTbTryS2yoSjK+DXp6bH3
	 AFeITBr2+yKecIdx+zPXlT3+kCxTLZZ5xpYnanAGqtDMjsYuac6XadE9Ey1Qh7cN9a
	 UAlSovSzYIrBWZX/gjJ/CPaABa1NjjYBVdnywPtWeMYj5QTnwM8Z4u6HwDbL3ELTaw
	 EHHbUISCB89FC1uIsfchRQe3QkS3hixCeWA/5KP7Cr/fewTbPXNf5Wyg+9OvRCLsru
	 kX90Zsox/IQXL62kqpWk/YoXkrVeEWGujmSctpP9iAhZ6U+vKYKp2QkMkc1Q69YaT0
	 lKfRROQwQdzJA==
Message-ID: <sashiko-outbox-289750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] usb: dwc3: gadget: linearize SG requests that
 exceed the TRB cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227182300.1387428-3-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-3-faisal.hassan@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 18:36:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: missing unwind on __dwc3_gadget_start_isoc() error
  in ep queue
- [Medium] usb: dwc3: bounce alloc, SG copy, and kfree held under
  controller dwc->lock
--

commit fc9fe7a666e0b8a4d5186856036199acc490bafb
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

This commit inspects scatter-gather IN requests when they are queued and
copies requests that would exceed the controller's per-packet TRB cache
limit into a single linear bounce buffer, restoring the original request
fields on completion.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index fd6786345ae99..a80065d33c106 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c

[ ... ]

> @@ -1503,6 +1517,126 @@ static int dwc3_prepare_last_sg(struct dwc3_ep *d=
ep,
>  	return num_trbs;
>  }

[ ... ]

> +static int dwc3_gadget_linearize_sg_request(struct dwc3_ep *dep,
> +		struct dwc3_request *req)
> +{
> +	void *buf;
> +	size_t copied;
> +
> +	if (!dwc3_gadget_sg_exceeds_trb_cache(dep, req))
> +		return 0;
> +
> +	/* The linear request is queued as a single TRB. */
> +	if (req->request.length > DWC3_TRB_SIZE_MASK)
> +		return -EMSGSIZE;
> +
> +	buf =3D kmalloc(req->request.length, GFP_ATOMIC | __GFP_NOWARN);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	copied =3D sg_pcopy_to_buffer(req->request.sg, req->request.num_sgs,
> +			buf, req->request.length, 0);

[Severity: Medium]
Does this hold controller-wide dwc->lock with IRQs disabled across the SG
scan, bounce allocation, payload copy, and completion kfree()?

dwc3_gadget_ep_queue() acquires spin_lock_irqsave(&dwc->lock, flags) across
__dwc3_gadget_ep_queue().  As a result, dwc3_gadget_sg_exceeds_trb_cache()
walks the SG list with a runtime modulo (len %=3D maxp) on every healthy
multi-page IN SG transfer above max_trbs, and
dwc3_gadget_linearize_sg_request() runs a potentially high-order kmalloc()
and full-request sg_pcopy_to_buffer() under dwc->lock.

On completion, dwc3_gadget_del_and_unmap_request() also runs kfree() via
dwc3_gadget_restore_sg_trb_cache_buf() before dwc3_gadget_giveback() drops
dwc->lock.  Because dwc->lock is shared with dwc3_thread_interrupt() and
every other endpoint on the controller, this adds IRQ-off latency and can
stall event handling and unrelated endpoints such as EP0 or isochronous
streams.

Moving the scan, allocation, and copy outside dwc->lock (with rollback if
queue checks fail, similar to how usb_hcd_submit_urb() handles
XHCI_SG_TRB_CACHE_SIZE_QUIRK outside xhci->lock) and deferring kfree() until
after spin_unlock(&dwc->lock) in dwc3_gadget_giveback() would avoid this
contention.

[ ... ]

> @@ -2040,6 +2175,10 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *=
dep, struct dwc3_request *req)
>  				dep->name, &req->request))
>  		return -EINVAL;
> =20
> +	ret =3D dwc3_gadget_linearize_sg_request(dep, req);
> +	if (ret)
> +		return ret;
> +
>  	pm_runtime_get(dwc->dev);
> =20
>  	req->request.actual	=3D 0;

[Severity: Medium]
Can this leak the bounce buffer or leave req->request mutated when starting
an isochronous transfer fails?

Later in __dwc3_gadget_ep_queue(), an unstarted isochronous endpoint with
DWC3_EP_PENDING_REQUEST set returns the error from
__dwc3_gadget_start_isoc() directly without unwinding linearization,
pm_runtime_get(), or dep->pending_list insertion:

drivers/usb/dwc3/gadget.c:__dwc3_gadget_ep_queue() {
    ...
	if (usb_endpoint_xfer_isoc(dep->endpoint.desc)) {
		if (!(dep->flags & DWC3_EP_TRANSFER_STARTED)) {
			if ((dep->flags & DWC3_EP_PENDING_REQUEST))
				return __dwc3_gadget_start_isoc(dep);

			return 0;
		}
	}
    ...
}

If usb_gadget_map_request_by_dev() fails in dwc3_prepare_trbs() during
__dwc3_gadget_start_isoc(), a negative error is returned to the caller while
req remains on dep->pending_list with the bounce buffer installed.

Callers such as ffs_epfile_io() immediately call usb_ep_free_request() on a
non-zero return, which leaks the bounce buffer (dwc3_gadget_ep_free_request=
()
does not restore it) alongside the pre-existing pending_list use-after-free
and pm_runtime_get() leak.  Callers such as uvcg_video_hw_submit() instead
return req to a free list, where reusing req->buf can later cause
dwc3_gadget_restore_sg_trb_cache_buf() to kfree() a caller-owned buffer on
giveback.

Ignoring the return value of __dwc3_gadget_start_isoc(dep) and returning 0,
matching the __dwc3_gadget_kick_transfer(dep) path below it, would keep
ownership with dwc3 so giveback always restores and frees the bounce buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227182300.1387=
428-1-faisal.hassan@oss.qualcomm.com?part=3D2
