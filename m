Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619498;
	b=s4bUqsA+2HBkKOSuTMveknpId6xGbOSxGIo1/IWt7oREkhjWgZ8gHoX/08k97JMZSF2A
	 WLMATu516GwablnC+My2D1AEwm32vcDsNtNZrWNwsFkk15x8Xp68SjNkn8t3XjGIH0jsc
	 8wiwGaLg2kPtPG55ueTinLY3Uic6PrVCjie+dtNLjRF4GRiULw+13i64cgPfsLTP25hno
	 ksDW3mRQ3HUZ1axlk1MLnuLsA7RHBQqMSdtne7LXXP8pblgAJMqDp/p+wYZtCHZUusEuw
	 FL/c6JcY0gscVUSzu0VUiKPU+qv8oVjzwsoWhPS3hlWEqFIrt5YRd20aswlQaSB+Otg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f+f63zccs0nuYF8rMAjFORKzWIxEwaOz/f4rep4xmPo=;
	b=rIKFB6kJWOoMTMhfpoQgCe03OAfG0vpI2ewfEhT1BMJAUIkwWuDOvYYvonGvJskeLxiR
	 jZrstL0vDzYezmh2duEqsldavuhyGkyuMPB32Y0FKqsuQcrVwSpJH+4joRV0uYWQwAMBY
	 yLIKHdWExsHervMI1sa72UZRXaSJOgpa6D7iX3ssSXs3GfyAkaqx+ggAmZ+QQWn98rnIm
	 2e12HtJoTG8Nt3OyOE7E62AChdE31E9ZxOVPq8+tD1eyeHFCUkVXlQlQxu3e/l9Ive+ib
	 f8ev4AD6bxFCHJEjWGbINx4FLaf+xayipVkFlYU8Ckhws8VtmumFTlOfTQXJ6CW4vKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cH/4vcoY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C682A606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cH/4vcoY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4675A1F000D9;
	Fri, 18 Dec 2026 18:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619498;
	bh=f+f63zccs0nuYF8rMAjFORKzWIxEwaOz/f4rep4xmPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cH/4vcoY/R0s96BJ2lxt90mAgjdOxiBSNEKojy17NDufhfkTcws+EXQ1V26Qt2y3G
	 5GGzYE3FHu/PO50phVRaRP2zKaCFVPvcnEuBWZaLMqPvpB8Dyl/QoYWEngfwXEe4jF
	 rw5nemkoD/0y4sFveWm7oZOdNhOt7d7ETyOSLaRLGSwOQrDTHxArG41xUa757NfZBP
	 LNFzNc5KFCse6cgIc2hc4KF9EftxwFmrE6PH2xKCdREP6j8JaDuQ8BQ6hjvKqMM5iK
	 88NPvRB6WruAtFgrYwW72YzKa3X3byA0h9q7gkqV6EaVmhQlehpmZfKoahlCKYDoNN
	 WOwRcyl6L2ggw==
Message-ID: <sashiko-outbox-278436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] usb: dwc2: gadget: restart descriptor DMA isoc
 OUT endpoints after BNA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218182422.49650-5-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
 <20261218182422.49650-5-vadim@yuzi.co>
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
Date: Fri, 18 Dec 2026 18:44:57 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] usb: dwc2: gadget: XFERCOMPL runs before BNAINTR and bypasses
  BNA queue guard
- [High] usb: dwc2: gadget: missing ep re-validation in isoc OUT BNA
  restart causes UAF
- [Medium] usb: dwc2: gadget: ep_queue() races with BNA restart and
  drain on DDMA isoc OUT
- [Medium] usb: dwc2: gadget: drain timeout leaves target_frame reset
  and clobbers desc 0
- [Medium] usb: dwc2: gadget: OUTTKNEPDIS before BNAINTR duplicates
  drain or skips BNA
- [Medium] usb: dwc2: gadget: hardirq spin overshoot and BNA storm on
  isoc drain timeout
- [Medium] usb: dwc2: gadget: wmb() does not flush posted DOEPDMA write
  before HREADY
- [Medium] usb: dwc2: desc 0 reclaim race and HS-only timeout in isoc
  OUT drain
- [Low] usb: dwc2: gadget: uncleared DOEPINT bits after isoc OUT drain
  cause re-entry
--

commit 089c0144dad4cf85f3524a43cf0491c5df151b03
Author: Vadim Yuzifovich <vadim@yuzi.co>

usb: dwc2: gadget: restart descriptor DMA isoc OUT endpoints after BNA

This commit replaces the Rx FIFO flush in the DWC2 descriptor DMA
isochronous OUT BNA handler with a restart path that completes finished
descriptors, drains held packets into a scratch buffer via descriptor 0,
and rebuilds the descriptor chain from the queue.

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 970e98e0865d1..3399931693f8f 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c

[ ... ]

> @@ -2272,21 +2273,153 @@ static void dwc2_gadget_complete_isoc_request_dd=
ma(struct dwc2_hsotg_ep *hs_ep)
>  	}
>  }
> =20
> +/* Isochronous packets are 1024 bytes at most. */
> +#define DWC2_ISOC_OUT_DRAIN_SIZE	1024
> +/* A drain ends after this long without a packet; 1024 bytes take 17 us.=
 */
> +#define DWC2_ISOC_OUT_DRAIN_IDLE_US	25
> +/* The longest the core may take to write a packet it took a descriptor =
for. */
> +#define DWC2_ISOC_OUT_DRAIN_WRITE_US	100
> +/* The longest a drain runs from the interrupt handler. */
> +#define DWC2_ISOC_OUT_DRAIN_US		200

[ ... ]

> +	dwc2_gadget_get_desc_params(hs_ep, &mask);
> +	do {
> +		WRITE_ONCE(desc->status, hbusy);
> +		desc->buf =3D hs_ep->isoc_out_drain_dma;
> +		dwc2_writel(hsotg, hs_ep->desc_list_dma, DOEPDMA(hs_ep->index));
> +		/* The chain address goes out before the descriptor is ready. */
> +		wmb();
> +		WRITE_ONCE(desc->status, DEV_DMA_L |
> +			   ((len << DEV_DMA_NBYTES_SHIFT) & mask) |
> +			   DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);

[Severity: Medium]
Is wmb() sufficient to ensure the posted DOEPDMA write reaches the
controller before desc->status becomes visible as HREADY?

DWC2 supports PCI-attached controllers (drivers/usb/dwc2/pci.c) and SoC
interconnects with posted MMIO writes.  Because wmb() does not flush a
posted writel(), the DMA engine can observe DEV_DMA_BUFF_STS_HREADY in
coherent memory before DOEPDMA updates.  Reading back DOEPDMA with
dwc2_readl() (along with dma_wmb() for descriptor memory ordering) would
ensure the register write has landed first.

> +
> +		if (read_poll_timeout_atomic(dwc2_gadget_desc_buff_sts, sts,
> +					     sts !=3D DEV_DMA_BUFF_STS_HREADY, 1,
> +					     DWC2_ISOC_OUT_DRAIN_IDLE_US, false,
> +					     desc)) {
> +			WRITE_ONCE(desc->status, hbusy);
> +			return 0;
> +		}

[Severity: Medium]
Can reclaiming descriptor 0 with a plain WRITE_ONCE() race with the DMA
engine fetching it?

Because the core actively polls descriptor 0 while the endpoint is
disabled, DMA can latch HREADY between the final status read and the
hbusy store reaching coherent memory.  When dwc2_gadget_isoc_out_restart()
then calls dwc2_gadget_start_isoc_ddma() and reuses descriptor 0 for the
next queued request, the delayed DMADONE writeback from the dropped packet
overwrites desc_list[0].status and completes that request with status 0
and unwritten buffer contents.

In addition, DWC2_ISOC_OUT_DRAIN_IDLE_US (25 us) is sized for High Speed
(17 us per 1024-byte packet), whereas DWC2 also runs Descriptor DMA at
Full Speed where a 1023-byte isochronous packet takes ~682 us on the wire
(longer than both the 25 us idle timeout and the 200 us total timeout),
and packets for other endpoints ahead in the shared Rx FIFO can also delay
arrival past 25 us.  Returning 0 while a packet is still in flight exposes
the reclaim race above and, in commit "usb: dwc2: gadget: drain a disabled
isoc OUT endpoint on ep_disable", leaves a late Full-Speed packet stuck in
the Rx FIFO after ep_disable masks the endpoint.

> +
> +		if (read_poll_timeout_atomic(dwc2_gadget_desc_buff_sts, sts,
> +					     sts =3D=3D DEV_DMA_BUFF_STS_DMADONE, 1,
> +					     DWC2_ISOC_OUT_DRAIN_WRITE_US, false,
> +					     desc)) {
> +			dev_warn_ratelimited(hsotg->dev,
> +					     "%s: dropped packet not written\n",
> +					     hs_ep->ep.name);
> +			return -ETIMEDOUT;
> +		}
> +	} while (ktime_before(ktime_get(), end));

[Severity: Medium]
Can this busy-wait overshoot the 200 us cap and trigger a hardirq spin
storm on timeout?

dwc2_hsotg_irq() runs as a non-threaded hardirq handler holding
hsotg->lock across all pending OUT endpoints.  Because end is only checked
at the bottom of the loop, an iteration started just before the deadline
can spin up to ~325 us (200 + 25 + 100 us) per endpoint.

When dwc2_gadget_isoc_out_drain() returns -ETIMEDOUT,
dwc2_gadget_isoc_out_restart() returns without masking DOEPMSK_BNAMSK or
deferring recovery.  Since the core re-raises BNA as fast as it is cleared
while a packet remains held, this can cause back-to-back 100-325 us
hardirq busy-waits that starve the CPU and gadget threads.

[ ... ]

> +	/* A request queued from a completion below only goes to the queue. */
> +	hs_ep->target_frame =3D TARGET_FRAME_INITIAL;
> +	if (running)
> +		dwc2_gadget_complete_isoc_request_ddma(hs_ep);

[Severity: High]
Does dwc2_hsotg_epint() bypass this TARGET_FRAME_INITIAL guard when
DXEPINT_XFERCOMPL and DXEPINT_BNAINTR arrive in the same DOEPINT read?

When the last ready descriptor completes and the next packet hits a
non-ready descriptor, the core asserts both XFERCOMPL and BNAINTR
together.  dwc2_hsotg_epint() handles XFERCOMPL first, calling
dwc2_gadget_complete_isoc_request_ddma() while hs_ep->target_frame is
still active and DXEPCTL_SNAK is unset.

If the function's completion callback re-queues a request,
dwc2_hsotg_ep_queue() sees target_frame !=3D TARGET_FRAME_INITIAL and marks
desc_list[next_desc] as HREADY.  Because the core writes held BNA packets
to an HREADY descriptor even while disabled, DMA can start writing stale
held data into the new request buffer right as BNAINTR enters
dwc2_gadget_isoc_out_restart(), which then overwrites DOEPDMA and re-arms
the same request at descriptor 0.

[Severity: High]
Can hs_ep be disabled or re-enabled while
dwc2_gadget_complete_isoc_request_ddma() drops hsotg->lock, causing a
use-after-free of hs_ep->ep.desc?

CPU0 (<hardirq>)                  CPU1 (raw_ioctl_ep_disable)
dwc2_gadget_isoc_out_restart()
  dwc2_gadget_complete_isoc_request_ddma()
    dwc2_hsotg_complete_request()
      spin_unlock(&hsotg->lock)
                                  usb_ep_disable()
                                    dwc2_hsotg_ep_disable()
                                      clears DXEPCTL_USBACTEP
                                  kfree(ep->desc)
      spin_lock(&hsotg->lock)
  dwc2_gadget_isoc_out_drain()
    dwc2_gadget_get_desc_params()
      usb_endpoint_xfer_int(ep_desc)  <-- use-after-free

dwc2_gadget_isoc_out_restart() does not re-check DXEPCTL_USBACTEP,
hs_ep->isochronous, DXEPCTL_EPENA, or hs_ep->ep.desc after regaining
hsotg->lock.  With raw_gadget, raw_ioctl_ep_disable() frees ep->desc
without clearing it (and other gadget drivers set ep->desc to NULL),
leading to a use-after-free read or NULL pointer dereference in hardirq
context; if the endpoint was re-enabled for another transfer,
dwc2_gadget_start_isoc_ddma() corrupts its descriptors.

The same bug can be reached if an earlier lock drop in dwc2_hsotg_irq()
(such as EP0 SET_INTERFACE handling) disables the endpoint while daint_out
still has its bit set, because dwc2_hsotg_ep_disable() leaves
hs_ep->isochronous and target_frame set and neither
dwc2_gadget_handle_isoc_bna() nor
dwc2_gadget_handle_out_token_ep_disabled() checks DXEPCTL_USBACTEP.

> +	hs_ep->next_desc =3D 0;
> +	hs_ep->compl_desc =3D 0;

[Severity: Medium]
Can a concurrent dwc2_hsotg_ep_queue() arm a descriptor that hardware
claims as DMABUSY before dwc2_gadget_isoc_out_restart() resets the ring?

CPU0 (gadget thread)              CPU1 (<hardirq>)
                                  [core hits BNA, clears EPENA]
dwc2_hsotg_ep_queue()
  target_frame !=3D INITIAL
  dwc2_gadget_fill_isoc_desc()
    marks desc_list[k] HREADY
  [core claims desc_list[k] -> DMABUSY]
                                  dwc2_gadget_handle_isoc_bna()
                                    dwc2_gadget_isoc_out_restart()
                                      complete_isoc_request_ddma()
                                        stops before DMABUSY
                                      next_desc =3D 0; compl_desc =3D 0;
                                      dwc2_gadget_isoc_out_drain()
                                        overwrites desc_list[0], DOEPDMA
                                          <-- races with active DMA

dwc2_hsotg_ep_queue() checks only target_frame !=3D TARGET_FRAME_INITIAL
without checking DOEPCTL.EPENA or DOEPINT.BNAINTR.  Because the core
writes held packets to an HREADY descriptor even while disabled,
dwc2_gadget_isoc_out_drain() and dwc2_gadget_start_isoc_ddma() can clobber
DOEPDMA and desc_list[0] and re-arm the same queued request while DMA into
its buffer is still in flight.

> +
> +	/*
> +	 * Descriptor 0 may still be the core's: do not give it a request
> +	 * here. The next BNA or OUT token interrupt starts the endpoint.
> +	 */
> +	if (dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US))
> +		return;

[Severity: Medium]
Does resetting hs_ep->target_frame to TARGET_FRAME_INITIAL before the
drain break recovery when dwc2_gadget_isoc_out_drain() times out?

If DXEPINT_OUTTKNEPDIS arrives next,
dwc2_gadget_handle_out_token_ep_disabled() sees
target_frame =3D=3D TARGET_FRAME_INITIAL and calls
dwc2_gadget_start_isoc_ddma() directly instead of
dwc2_gadget_isoc_out_restart().  That skips draining, overwrites
descriptor 0 even while hardware may still own it (DMABUSY), and delivers
stale held packets into the queued request.

Even if DXEPINT_BNAINTR arrives next and re-enters
dwc2_gadget_isoc_out_drain(), the loop unconditionally overwrites
desc->status with hbusy and desc->buf without checking whether descriptor
0 is still DMABUSY from the earlier write timeout.

> +
> +	if (list_empty(&hs_ep->queue))
> +		return;
> +	hs_ep->target_frame =3D dwc2_hsotg_read_frameno(hsotg);
> +	dwc2_gadget_start_isoc_ddma(hs_ep);

[Severity: Low]
Should DOEPINT be cleared after the drain completes?

dwc2_hsotg_epint() clears DOEPINT only before invoking the BNA handler, so
DXEPINT_BNAINTR (or DXEPINT_XFERCOMPL) re-latched while packets were held
or during the drain stays pending.  When hs_ep->queue is empty,
dwc2_gadget_isoc_out_restart() returns with DXEPCTL_EPENA still clear, so
the latched BNA immediately re-enters dwc2_gadget_isoc_out_restart() for a
redundant 25 us hardirq spin under hsotg->lock.

[ ... ]

> @@ -2966,10 +3099,20 @@ static void dwc2_gadget_handle_out_token_ep_disab=
led(struct dwc2_hsotg_ep *ep)
>  		return;
> =20
>  	if (using_desc_dma(hsotg)) {
> +		if (dwc2_readl(hsotg, DOEPCTL(ep->index)) & DXEPCTL_EPENA)
> +			return;
> +
>  		if (ep->target_frame =3D=3D TARGET_FRAME_INITIAL) {
>  			/* Start first ISO Out */
>  			ep->target_frame =3D hsotg->frame_number;
>  			dwc2_gadget_start_isoc_ddma(ep);
> +		} else {
> +			/*
> +			 * A chain was started but the endpoint is disabled:
> +			 * the core stopped it on a BNA that was seen with the
> +			 * endpoint still enabled.
> +			 */
> +			dwc2_gadget_isoc_out_restart(ep);
>  		}
>  		return;
>  	}

[Severity: Medium]
What happens when both DXEPINT_OUTTKNEPDIS and DXEPINT_BNAINTR are set in
DOEPINT during the same dwc2_hsotg_epint() call?

dwc2_hsotg_epint() runs dwc2_gadget_handle_out_token_ep_disabled() before
dwc2_gadget_handle_isoc_bna().  If target_frame !=3D TARGET_FRAME_INITIAL
and either the queue is empty or the drain times out,
dwc2_gadget_isoc_out_restart() returns with DXEPCTL_EPENA still clear;
dwc2_gadget_handle_isoc_bna() then runs in the same interrupt, sees EPENA
clear, and invokes dwc2_gadget_isoc_out_restart() and its drain busy-wait
a second time back-to-back (and overwrites descriptor 0 after a write
timeout).

Conversely, if target_frame =3D=3D TARGET_FRAME_INITIAL (for example after a
prior drain timeout), OUTTKNEPDIS calls dwc2_gadget_start_isoc_ddma()
without draining and sets DXEPCTL_EPENA, causing the subsequent BNA
handler to see EPENA set and silently skip the BNA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182422.4965=
0-1-vadim@yuzi.co?part=3D4
