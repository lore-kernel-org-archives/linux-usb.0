Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950369;
	b=G8bCod9oSlirsda6AQAM12vxxkezWhGQZP4cvHmh5QN+0hkP1LskE2BzvSA0iuXtakpn
	 SLwZYR7t/xPchV6lkhpSReEbP1tzDqtNXXXq9ZYe2uWcuSbY7EHueAXWPC3jO0A9YIy/a
	 pMZa9lzPd8wXQNax5MDPcu02kDmrOXaxS0KYyJ3uyQGKqI8IpURGEQz32OqqsWWp+m/tp
	 gpGzOGFa3RfAJrIFHro/VkCMOY+tQyXJo1+YzBveWDbdA1zgsbbtqfIAqhtRn2A6C1cE3
	 AeaGHCWQvqh0vexiJhV/WugNm3mwHJ/+JXaLHrqzcsrQ7Y1F6gNWJ5wYDGstM2c3swQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XzZJOGd41JO9b3pkrqycXEfuCwL56w/BEzEnYrFOh6I=;
	b=4MOtbAa1RZSiK9u9pw99Tzi8W4CPCYyFVrkqL1KzNeqldP7D6JR3PAPBiXi/knkkyVHG
	 G6WW+tYU4M49GfgqldiGtQUtNuAjTDc+Iajf93kk20aJmdkzyHoNrnZhxCR3nW5zKDKdL
	 1Ye3zsCbOkRFuyDC5Ni3UXTkfeKovfV2WoNLldCftjTJ6AUnY8of2WEB62BS0EzHuVqOU
	 WaN//1WlVmlaHcTjjs8ocR9cwt5WExN8SaCBiy/6B0QFwg6vgJIN+cI5ZtJNastnGI5JE
	 vGXi+n6MjW9uc6Twmal8OkpHH8BE+yaxDtvwOpMOi0G30exHjcyCJh14JbMOz7remiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXRFqfUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA90606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXRFqfUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8601F000D9;
	Tue, 22 Dec 2026 14:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950369;
	bh=XzZJOGd41JO9b3pkrqycXEfuCwL56w/BEzEnYrFOh6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AXRFqfUv4MVbVszrgXq0hvcVpLTU/LmxrBwq3NrpOAp6K9M3/8vmKFa5Mpe6cgNLd
	 9DOgrK9aKLVQYUeGhFCLyd0V1tHrC4prdXJVbrUau1RwDmvAm4Qv9/j/Lz+9832yWe
	 UyCOr+Ouuq7OoKV/ResfyLIp+4+/gJug6OzzesryJkuFWhckVq4r6VyEIrLbqnG9YQ
	 3+CJ8xkOZJFZ+STNw28E4JwvsJU2Lbnt+gnEg3k3OcDi81nWbCiV18By4uLUJli/pR
	 IdmnItJgPVoN9BzTciI3MET8u282LTupdIltryDwe6eOCSjFbjyBP7VQJIqoAz61fc
	 M5o/uP6ZXTyNg==
Message-ID: <sashiko-outbox-284473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] usb: dwc3: gadget: linearize SG requests that
 exceed the TRB cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222142438.3231920-3-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
 <20261222142438.3231920-3-faisal.hassan@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 14:39:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: 24-bit TRB length truncation in
  dwc3_gadget_linearize_sg_request()
- [Medium] usb: dwc3: missing unwind on __dwc3_gadget_start_isoc() error
  in ep queue
- [Medium] usb: dwc3: O(length/maxp) loop under dwc->lock in sg TRB
  cache check
- [Medium] usb: dwc3: bounce alloc, SG copy, and kfree held under
  controller dwc->lock
--

commit 7e6c493364fcc4ab696ae797499fdf1fd29b69e7
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

This commit checks IN scatter-gather requests at queue time against the
controller's per-packet TRB cache limit and copies requests that exceed it
into a single linear bounce buffer, restoring the original usb_request
fields on completion.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 623a6b0e316aa..5c127f0b5fcff 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c

[ ... ]

> @@ -1503,6 +1517,119 @@ static int dwc3_prepare_last_sg(struct dwc3_ep *d=
ep,
>  	return num_trbs;
>  }

[ ... ]

> +	for_each_sg(req->request.sg, sg, req->request.num_sgs, i) {
> +		unsigned int len =3D min_t(unsigned int, sg->length, remaining);
> +
> +		remaining -=3D len;
> +		trbs++;
> +
> +		while (fill + len >=3D maxp) {
> +			len -=3D maxp - fill;
> +			if (trbs > max_trbs)
> +				return true;
> +
> +			fill =3D 0;
> +			trbs =3D len ? 1 : 0;
> +		}

[Severity: Medium]
Can this while loop be replaced with a single check and modulo so the walk
stays O(num_sgs) under dwc->lock?

After the first iteration finishes the partial packet and checks
trbs > max_trbs, fill is 0 and trbs is at most 1 (never exceeding
max_trbs >=3D 1), so the remaining iterations only compute len % maxp by
repeated subtraction.  Because dwc3_gadget_ep_queue() holds dwc->lock with
IRQs disabled, normal multi-page IN SG transfers (such as UASP reads in
f_tcm.c or FunctionFS writes) run O(length / maxp) iterations per request,
increasing IRQ-off latency and contending with dwc3_thread_interrupt().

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
> +	buf =3D kmalloc(req->request.length, GFP_ATOMIC | __GFP_NOWARN);
> +	if (!buf)
> +		return -ENOMEM;

[Severity: Medium]
Can this silently truncate requests of 16 MiB or more?

Once sg and num_sgs are cleared, dwc3_prepare_trbs_linear() queues the
entire request in a single TRB, where dwc3_prepare_one_trb() masks the
length to 24 bits with DWC3_TRB_SIZE_MASK (0x00ffffff).  On kernels where
KMALLOC_MAX_SIZE exceeds 16 MiB (such as arm64 with 16 KiB or 64 KiB
pages), kmalloc() can succeed for a 16 MiB fragmented IN SG request:
trb->size is programmed as 0 (sending a ZLP) while
dwc3_gadget_ep_cleanup_completed_request() reports the full 16 MiB in
req->request.actual.

Either reject requests exceeding DWC3_TRB_SIZE_MASK here or split
linearized requests across multiple TRBs.

> +
> +	copied =3D sg_pcopy_to_buffer(req->request.sg, req->request.num_sgs,
> +			buf, req->request.length, 0);
> +	if (copied !=3D req->request.length) {
> +		kfree(buf);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Does the bounce allocation and SG copy need to run under dwc->lock?

dwc3_gadget_ep_queue() holds controller-wide dwc->lock with IRQs disabled
across __dwc3_gadget_ep_queue(), so a potentially high-order GFP_ATOMIC
kmalloc() and full-request sg_pcopy_to_buffer() block
dwc3_thread_interrupt() and all other endpoints on the controller.  On
completion, dwc3_gadget_del_and_unmap_request() also runs kfree() in
dwc3_gadget_restore_sg_trb_cache_buf() right before dwc3_gadget_giveback()
releases dwc->lock.

Performing the allocation and copy before taking dwc->lock (rolling back
if endpoint checks fail) and freeing the bounce buffer after dropping
dwc->lock in dwc3_gadget_giveback() would avoid holding the controller
lock across allocation and bulk copies.

[ ... ]

> @@ -2040,6 +2168,10 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *=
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
Can an error from __dwc3_gadget_start_isoc() later in
__dwc3_gadget_ep_queue() leak the bounce buffer and leave req->request
modified?

On an isochronous endpoint with DWC3_EP_PENDING_REQUEST set,
__dwc3_gadget_ep_queue() returns __dwc3_gadget_start_isoc(dep) directly
without unwinding.  If usb_gadget_map_request_by_dev() fails with -EFAULT
in dwc3_prepare_trbs(), __dwc3_gadget_start_isoc() propagates that error
while req stays on dep->pending_list with the bounce buffer still
installed.

Callers such as ffs_epfile_io() free req immediately on a non-zero
usb_ep_queue() return, leaking the bounce buffer and pm_runtime reference
and leaving a freed request on dep->pending_list.  Restoring the SG
fields and unwinding pending_list and pm_runtime_get() (or handling the
start error without returning failure after queueing) would avoid the
leak and use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222142438.3231=
920-1-faisal.hassan@oss.qualcomm.com?part=3D2
