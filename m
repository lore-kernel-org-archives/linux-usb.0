Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349233;
	b=JYT+9OKjG/hMY0d7mqSaBBMjLO+01U2H3nSR70hi+EJCHFHg4aiGQWxvbhbVMEgNzoJN
	 G5Sk7HOFp4lmXVfuav9xS2SSQS3tQeF0fpca3TIzX9z/2nMTUgaKprOYfcJ+2rnEozy//
	 1vfDWTaUKzFulFSPj4nMdLbXWmBVFOA2ajBSYZgyHmEcYJU2041dgxPC45okFwB8xevM9
	 tFVH9381tboqjMVghIgAkQpSAWjRJcrI8qQu/xlprxf0NKGlKqJo6PLbAgApXxsstKp6C
	 v10CDVRloGtk+/f7PIINZkHzm8vOVxhtI9bsGtf+t1CiMVa9+/9sb4kP90pXjR5IXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uqoykFHTpxUK/3MrkHuXWKn1Vg3vkjW/OxsAP9nUhhE=;
	b=fH/mOEt4cBDuyJTnyfsg+Z9olSonNkufZQdRHSPqLFnnLzdrfKdAoZlO7FymAhtWyNZz
	 IabmlfMqvvIsTlkpyn2bDWLllSkROTpYsnAPeXu+01eE6YDItN9bmBdjjkz4AB5Jpn/GW
	 Tszn3XsIuu5i9C+HfTTT9Ch+bzUh/Ziqd4XGQNPon/ZUijyuGxR0PqMUaDguOG9T8r3LA
	 Gf2mb7CidkYf2GmGhy9V0DmiKtwgEOoK8Rbtb7DjiGjqlwqZpz8rYPl7JmNyV+4+uvBAT
	 LmcLGFFaCOmE+5oekc7vq6juXLvf+b8AlY7btBmaSWK/mkVVSQ6HbxpQPhzYYmxzJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPNUlhN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6BA606A322;
	Fri,  4 Dec 2026 01:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPNUlhN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCFFA1F000CE;
	Fri,  4 Dec 2026 01:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349233;
	bh=uqoykFHTpxUK/3MrkHuXWKn1Vg3vkjW/OxsAP9nUhhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPNUlhN37ngVeW7qsfGUPTqgbPtp17tjix8aFHrwf10nfsbo37yqN0avTJcazD09o
	 /4yOGxb0eaNj2D+mO4Cdh05vP6dfjQ5G8Z0bOYk/cQ+GzT1RHA4MqSEkQpnChBdS35
	 csz97k4GShAYLWNEbNVAdjEcEMX7743Ho6Jj0hoaUjviWl5dhQC7c7dl89mFqYWU60
	 II/Etc6yGH6rD2MEi84+tvzjK9K7sVSALIlxo2XibGKwGJQc74uTvG9wheAEYK8zJD
	 ++oPspVIVsxQgUnOTpkn61sqvZs/zl4sYu/jTt4W7OA+i0PC3SxdEvkJkHhDdiWTGZ
	 1cuY4e0mf2Y7g==
Message-ID: <sashiko-outbox-248919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] usb: gadget: udc: crg: Add ring and transfer
 management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-axiado-ax3000-usb-device-controller-v8-3-d5ff04febd4d@axiado.com>
References: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
 <20261203-axiado-ax3000-usb-device-controller-v8-3-d5ff04febd4d@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:53:52 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: crg-udc: inconsistent 64-bit ERDP register write ordering
- [Medium] usb: crg-udc: crg_udc_process_event_ring() clears EHB during
  mid-loop updates
- [Medium] usb: gadget: crg: hardcoded 1 ms IMOD in
  crg_udc_init_event_ring()
- [Medium] usb: gadget: crg: O(N) queue rescan in
  crg_udc_queue_pending_trbs()
- [Low] usb: crg-udc: is_event_ring_x_empty() returns false for NULL
  evt_dq_pt
- [Low] usb: crg-udc: crg_udc_init_event_ring() leaves dangling p_erst
  on error
--

commit 4a3fd79c321389033ba5d6fa8e483d94d81ca93b
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add ring and transfer management

This commit adds drivers/usb/gadget/udc/crg/crg-udc-ring.c implementing
event ring initialization and processing, TRB setup helpers, and transfer
ring management for the Axiado AX3000/AX3005 UDC.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ring.c b/drivers/usb/gadg=
et/udc/crg/crg-udc-ring.c
> new file mode 100644
> index 0000000000000..6b2f0d2e781ed
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-ring.c
> @@ -0,0 +1,725 @@

[ ... ]

> +	writel(CRG_ERST_SIZE, &uicr->erstsz);
> +	writel(lower_32_bits(udc_event->erst.dma_addr), &uicr->erstbalo);
> +	writel(upper_32_bits(udc_event->erst.dma_addr), &uicr->erstbahi);
> +	writel(lower_32_bits(udc_event->event_ring.dma_addr) |
> +		       CRG_U3DC_ERDPLO_EHB,
> +	       &uicr->erdplo);
> +	writel(upper_32_bits(udc_event->event_ring.dma_addr), &uicr->erdphi);

[Severity: High]
Which write order commits the 64-bit Event Ring Dequeue Pointer on this
controller?  crg_udc_init_event_ring() writes erdplo (with
CRG_U3DC_ERDPLO_EHB set) before erdphi, whereas crg_udc_process_event_ring()
writes erdphi before erdplo in both its batch and final updates.

Because the probe path sets a 64-bit DMA mask, whichever path disagrees with
the hardware latch order can commit a torn 64-bit ERDP or clear EHB
prematurely, risking a corrupted dequeue pointer, stalled event processing,
or missed interrupts.  Also, crg_udc_init_event_ring() enables uicr->iman
before programming uicr->imod.

> +
> +	writel((CRG_U3DC_IMAN_INT_EN | CRG_U3DC_IMAN_INT_PEND), &uicr->iman);
> +	/* Interrupt moderation: 4000 * 250ns =3D 1ms */
> +	writel(4000, &uicr->imod);

[Severity: Medium]
Is hardcoding a 1 ms interrupt moderation interval (4000 * 250 ns) on the
sole event ring interrupter intended?  All 32 endpoints share a single
256-entry event ring (CRG_EVENT_RING_SIZE), so capping completions at 1,000
IRQs/sec adds up to 1 ms latency per transaction phase, introduces jitter on
125 us isochronous transfers, and risks event ring overflow under SuperSpeed
traffic.  Other xHCI-style USB3 UDC drivers (such as cdnsp and tegra-xudc)
default IMOD to 0.

> +	return 0;
> +
> +err_free_erst:
> +	/* Only free what this call allocated; a pre-existing erst is owned
> +	 * by an earlier successful init and released by crg_udc_free_resources=
().
> +	 */
> +	if (erst_allocated) {
> +		dma_free_coherent(crg_udc->dev, udc_event->erst.len,
> +				  udc_event->erst.cpu_addr,
> +				  udc_event->erst.dma_addr);
> +		udc_event->erst.cpu_addr =3D NULL;
> +	}
> +	return ret;
> +}

[Severity: Low]
When the event_ring allocation fails after erst was allocated, should this
error path also clear udc_event->p_erst, udc_event->erst.dma_addr, and
udc_event->erst.len?  Clearing only udc_event->erst.cpu_addr leaves p_erst
dangling and the remaining erst fields stale.

> +
> +static bool is_event_ring_x_empty(struct crg_gadget_dev *crg_udc, int in=
dex)
> +{
> +	struct crg_event_trb *event;
> +	struct crg_udc_event *udc_event;
> +
> +	udc_event =3D &crg_udc->udc_event[index];
> +	if (udc_event->evt_dq_pt) {
> +		event =3D (struct crg_event_trb *)udc_event->evt_dq_pt;
> +
> +		if (FIELD_GET(EVE_TRB_CYCLE_BIT_MASK,
> +			      le32_to_cpu(event->dw3)) !=3D udc_event->ccs)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Should is_event_ring_x_empty() return true when udc_event->evt_dq_pt is NUL=
L?
Right now it falls through to return false, reporting an uninitialized or
freed ring as non-empty, which contradicts crg_udc_pending_event_count()
returning 0 for a NULL evt_dq_pt.  Unlike crg_udc_pending_event_count(), it
also reads DMA-written event->dw3 without READ_ONCE().

[ ... ]

> +int crg_udc_process_event_ring(struct crg_gadget_dev *crg_udc, int index,
> +			       unsigned long *flags)
> +{

[ ... ]

> +	val =3D readl(&uicr->iman);
> +	val |=3D CRG_U3DC_IMAN_INT_PEND;
> +	writel(val, &uicr->iman);

[ ... ]

> +		if (++processed % CRG_EVENT_RING_BATCH =3D=3D 0) {
> +			erdp =3D event_trb_virt_to_dma(udc_event,
> +						     udc_event->evt_dq_pt);
> +			if (!dma_mapping_error(crg_udc->dev, erdp)) {
> +				writel(upper_32_bits(erdp), &uicr->erdphi);
> +				writel(lower_32_bits(erdp) |
> +					       CRG_U3DC_ERDPLO_EHB,
> +				       &uicr->erdplo);
> +			}

[Severity: Medium]
Can setting CRG_U3DC_ERDPLO_EHB on these mid-loop batch updates cause a
spurious trailing interrupt?  Clearing EHB while unprocessed events remain =
on
the ring lets hardware immediately re-assert IMAN_INT_PEND and STATUS_EINT,
and neither bit is cleared again before returning from the threaded IRQ
handler.  Omitting CRG_U3DC_ERDPLO_EHB here and clearing it only on the fin=
al
ERDP write after the loop finishes would avoid this.

[ ... ]

> +int crg_udc_queue_pending_trbs(struct crg_udc_ep *udc_ep_ptr)
> +{

[ ... ]

> +	list_for_each_entry(req, &udc_ep_ptr->queue, queue) {
> +		if (req->all_trbs_queued)
> +			continue;
> +
> +		/* A large request must finish its current TD before the next
> +		 * TD (or the next USB request) can be submitted: the event
> +		 * handler uses all_trbs_queued to complete the USB request.
> +		 */
> +		if (req->td_pending)
> +			return 0;
> +
> +		ret =3D crg_udc_build_td(udc_ep_ptr, req);

[Severity: Medium]
Does restarting this walk from the head of udc_ep_ptr->queue on every
completion cause O(N) lock hold times under udc_lock?  With
CRG_UDC_BULK_EP_TD_RING_SIZE at 1024, up to 1,022 in-flight requests can sit
ahead of waiting requests, leading to O(N^2) list traversal while draining a
saturated bulk queue with IRQs disabled.  Keeping a separate pending list or
tracking the first unqueued request would avoid rescanning requests that
already have all_trbs_queued set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-axiado-ax3=
000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com?part=3D3
