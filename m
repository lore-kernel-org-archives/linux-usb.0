Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648045;
	b=ZXjw2AY0iWSPRg+QvxzNfp+SK9bo3lhODvAlnM4zcdVp7tdrmYe6a5Ergxcs3sTVWiHy
	 XF19y5MhxVPRMLwKztQFSxGZQ0tfMgYjF9CNtpISN8Tm2qdRsXt1bnSGUwNNsyzRxRJr7
	 Q5Nf3X38xMqsRr1kpA9+/5vrlFzrV1tFEObcc8DZUQ14fE3RT8Aa1Idhse8oIxw3qFHI7
	 /HoB+aQacVQ1IhnTp+bXuf+PuFTZne98JvqD3IBhRcjBNmGQV0GR1cfy4T++ixh3FOAQI
	 CX1CynW6X0wuqSqzhZTKhWOQnNixIEi7CrQZb3h5+5bbqISDeF8eyA1fAp7juLnTYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cAoNfJK3Pqvyn5825BEE1FMaw19/rMNOGsrrEwhXJeE=;
	b=U5h/fteRRmE5gIOiTbYz89yuA2ydqZwJwXwe0MJgqCoeU2BeqBXBqZ7LiDLaaUWzDhPY
	 vO5N6CUFyMJaQ0FQgeIC/2nVb8tNGh3BKZnR31O/6t0g0gZ0+dTTcGQbZoRkazO7fjrZg
	 nxxIYYrHXUnescitwg5LdM5mnfWDd5QZAfqIIVvQuaOAkZXBw9r+NWy39z677yQihUgQw
	 IeHCCKv99jOtUcunh6Z1DVmWXx6wJXo1NZHvqW5ohnTp5ZVkiO80w2ql9cGdJ99Jt9ygp
	 8FxF3kBU1empy0sOa+tpscg6Wll069TRDO6DXy4pBTIMZdCdos8hGqFHKfRyjvDNT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipx4ShA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D367606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipx4ShA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283921F000DD;
	Wed, 30 Dec 2026 16:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648045;
	bh=cAoNfJK3Pqvyn5825BEE1FMaw19/rMNOGsrrEwhXJeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ipx4ShA1p42EF3DAYEHdlvxfBwtJRvgv/31a9jHCEKkK+3Wfm6lVq1bGL0MW9Dl3h
	 R6xyZnshotBOVHFTfQ/yPcHNztO5UR0MgcO1t1KU9XGV8js4GiMpfR2rkxLItizq8T
	 aAR3GWXQ1yR6VxawTc+2HbTWi5ZxtSDvfd79h0PxeBAa5Q210mftRE5hXrUJgETsre
	 6lohZD2SJRxfepcbK3TvrVBhujfxm8BySY5QwOPhbEp4tGteJj6p/m72DHliPY0Q+F
	 /HCrLEdm0IJu/WEGav/GLDLHh0oTLpYz1z9F/6/ksJSxnt8fRf21h2eeOPt/3Xm6js
	 4iSGPp6RiMHWg==
Message-ID: <sashiko-outbox-293066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] usb: dwc3: gadget: fix the return value when an
 isoc start fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230161227.2525169-4-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
 <20261230161227.2525169-4-sashal@kernel.org>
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
Date: Wed, 30 Dec 2026 16:27:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: wrong request removed or earlier requests stranded
  on -EFAULT
--

commit 9e5a7882e8728f7d7f5de98558ea7e1a9a33ec99
Author: Sasha Levin <sashal@kernel.org>

usb: dwc3: gadget: fix the return value when an isoc start fails

This commit changes __dwc3_gadget_ep_queue() to return 0 when starting an
isochronous transfer fails, except on -EFAULT where it deletes and unmaps
the queued request before returning the error.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 9164698fffd8a..d82d7d2103c7f 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -2071,8 +2071,21 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *=
dep, struct dwc3_request *req)
>  	 */
>  	if (usb_endpoint_xfer_isoc(dep->endpoint.desc)) {
>  		if (!(dep->flags & DWC3_EP_TRANSFER_STARTED)) {
> +			int ret =3D 0;
> +
>  			if ((dep->flags & DWC3_EP_PENDING_REQUEST))
> -				return __dwc3_gadget_start_isoc(dep);
> +				ret =3D __dwc3_gadget_start_isoc(dep);
> +
> +			/*
> +			 * dwc3 has taken @req, and may have given it back if
> +			 * the start failed. After a failed DMA mapping it is
> +			 * still pending: take it back and report the error.
> +			 */
> +			if (ret =3D=3D -EFAULT) {
> +				dwc3_gadget_del_and_unmap_request(dep, req, ret);
> +				req->status =3D DWC3_REQUEST_STATUS_COMPLETED;
> +				return ret;
> +			}

[Severity: Medium]
Can this remove the wrong request or strand earlier requests on
dep->started_list when dep->pending_list already has an entry ahead of req?

DWC3_EP_PENDING_REQUEST stays set until endpoint disable. After an
isochronous transfer stops, an earlier request R1 queued while
DWC3_EP_END_TRANSFER_PENDING is set stays on dep->pending_list because
dwc3_gadget_endpoint_command_complete() does not kick isoc endpoints.

When req is then queued, dwc3_prepare_trbs() maps dep->pending_list in FIFO
order starting with R1. If R1 fails DMA mapping with -EFAULT, this removes
and rejects req instead, leaving R1 stuck at the head of dep->pending_list
holding its runtime PM reference and breaking every later queue.

If R1 maps and moves to dep->started_list before req fails mapping,
__dwc3_gadget_kick_transfer() returns -EFAULT without starting the transfer.
Removing req strands R1 on dep->started_list with DWC3_EP_TRANSFER_STARTED
clear, so dwc3_gadget_ep_dequeue() cannot stop or clean it up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230161227.2525=
169-1-sashal@kernel.org?part=3D3
