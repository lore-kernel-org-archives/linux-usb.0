Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619461;
	b=fH0uqG2GTk8ivFVDJg/65VhMaraLg8zpez3qZCZr5tjKHCfFV38dlDMoMtVZApWUcRqH
	 yZZe8I10n/wd20iasJmKjU0k1kSWhhGQNoEYBFfhHAUo5aqb/8sg5lqJWdUkoYibSiwV9
	 gHHFxycExl1gp83VB+mX9SYBdI2H7UmcuarG13t9zibxwwMS6VmQg+nQM/vQCntGy6Kv+
	 cdv7X347leDB7Lv1WnKjAcib6CcMSWwDDcqzNqtJ+mQ+6R4N2qc4DPAeAy86Rw0nCpfq2
	 bKVmVzayM271sj9sbSKpBW52olYQPTonRy8gFWlEVZ3uOtXClaLNsTolcFCisUutygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y/wyQEC9bAP2ROEKbw865LtW5jdXCvxNy+Wx9UW7Vew=;
	b=gEWU4rqjVeSm8SoPZqFCJR7E70DLUEtnvRWqZuW9CI09brRxTOSfpCvt+2YaYcd8GDoX
	 TTrdCxAEQGpTLeo6XRoP/RXj63wZyZChG6pXW+/bbuNKpAQ0eQn+ScMkgh6Fjqf0BMxEl
	 MUvE3Mh/lLy9b+H8zdwwQ565rELcGx4NKjLpbgE6RtRj5QxrkaqztKn94cwfL0D63yz/E
	 TTWnccdnPeQgdVul/acys0GxHMC512926j5NITLp0vDp4sozwt9m8I/4QD3n0+OWYqdPx
	 KL4yOioMIefbjXzLCPc2v4Di/n6cNsmIxIzS2XoZyD60sTkhT6tA/zN/bM7m9U+M36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9Xmil0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7BE606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9Xmil0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AABA1F000D9;
	Fri, 18 Dec 2026 18:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619461;
	bh=y/wyQEC9bAP2ROEKbw865LtW5jdXCvxNy+Wx9UW7Vew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V9Xmil0+HKCDIEwxb81qdwjnxUlgEuShhESEJeQqUGSO6yKkQLKDCXqIKSL+p1g09
	 xhqU5hBBYYpmV5NuD85XE5pQQwzaZMfoPfulLWkZ4U3PJ1X1TZc7e1wUf9ZWks52+M
	 PgT8NIav5OrICf37OO70CpAwtg7SxKbzb1HlwiKmpxNyCEp1ctdbxYSr0Lez0YFBAM
	 +8jShDsAez517CnLWmEMGVub9CL0qTXEs6oeJvQmc3DvMGdsS6F4pirRY4iGLmrZPA
	 EzWwNnfynkgZnOD2/7yiVyGZEdVHGYuC8r0eFu/Z4snTxvuwVOMFGBiuIPAIwOrq4p
	 NBrKY5b3EqTmQ==
Message-ID: <sashiko-outbox-278424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] usb: dwc2: gadget: drain a disabled isoc OUT
 endpoint on ep_disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218182422.49650-6-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
 <20261218182422.49650-6-vadim@yuzi.co>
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
Date: Fri, 18 Dec 2026 18:44:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: dwc2: gadget: stale DOEPINT triggers isoc restart after
  ep_disable()
- [Medium] usb: dwc2: gadget: ep_disable() skips isoc OUT drain while
  EPENA is set
- [Medium] usb: dwc2: gadget: drain in ep_disable() races with queued
  HREADY/DMABUSY descs
- [Medium] usb: dwc2: dwc2_hsotg_ep_disable() ignores isoc OUT drain
  timeout
- [Low] usb: dwc2: gadget: missing Fixes trailer for DDMA isoc OUT
  ep_disable() fix
--

commit ebf90daf32e3e37c41ce2afcb603c55aa09e26a4
Author: Vadim Yuzifovich <vadim@yuzi.co>

> usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable
>
> A descriptor DMA isochronous OUT endpoint can be disabled by the core on
> a BNA that the interrupt handler has not seen yet, for example when a
> USB reset or a SET_INTERFACE on EP0 is handled first in the same
> interrupt. The packets the core holds for it then stay at the head of
> the shared Rx FIFO after the endpoint is gone: EP0 stalls, and a later
> core reset times out waiting for the AHB master to go idle.
>
> In dwc2_hsotg_ep_disable(), drain such an endpoint when it is active but
> not enabled, as the BNA restart does, for up to 200 us. With nothing held
> the drain costs one 25 us wait.
>
> Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>

[Severity: Low]
This fixes a bug in the single-chain descriptor DMA isochronous flow.
Should it include:

  Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")

> diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
> index 3399931693f8f..55125f7e7c3e8 100644
> --- a/drivers/usb/dwc2/gadget.c
> +++ b/drivers/usb/dwc2/gadget.c

[ ... ]

> @@ -4537,6 +4537,19 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
> =20
>  	ctrl =3D dwc2_readl(hsotg, epctrl_reg);
> =20
> +	/*
> +	 * A descriptor DMA isochronous OUT endpoint that the core disabled on
> +	 * a BNA not handled yet still holds packets, which would stall EP0
> +	 * after the endpoint is gone. Drop them. The core holds such a packet
> +	 * for a descriptor, so an Rx FIFO flush would not release it.
> +	 */
> +	if (using_desc_dma(hsotg) && hs_ep->isochronous && !dir_in &&
> +	    hs_ep->desc_list && hs_ep->isoc_out_drain &&
> +	    (ctrl & (DXEPCTL_USBACTEP | DXEPCTL_EPENA)) =3D=3D DXEPCTL_USBACTEP=
) {
> +		dwc2_writel(hsotg, ctrl | DXEPCTL_SNAK, epctrl_reg);
> +		dwc2_gadget_isoc_out_drain(hs_ep, DWC2_ISOC_OUT_DRAIN_US);
> +	}

[Severity: Medium]
Can ignoring -ETIMEDOUT from dwc2_gadget_isoc_out_drain() leave
desc_list[0] owned by DMA when the endpoint is reused or freed?

When the core accepts desc_list[0] but does not finish writing within
DWC2_ISOC_OUT_DRAIN_WRITE_US, dwc2_gadget_isoc_out_drain() leaves
desc_list[0] owned by hardware and returns -ETIMEDOUT.  Even on the 25 us
idle timeout, the core can fetch desc_list[0] in the window before
WRITE_ONCE(desc->status, hbusy) takes effect.

Clearing DXEPCTL_USBACTEP does not abort an in-flight AHB write or wait
for GRSTCTL_AHBIDLE.  On an immediate SET_INTERFACE,
dwc2_hsotg_ep_enable() reuses hs_ep->desc_list and
dwc2_gadget_start_isoc_ddma() overwrites desc_list[0] concurrently with
DMA.  On driver removal, dwc2_hsotg_udc_stop() disables endpoints without
resetting the core, so devres teardown frees hs_ep->desc_list and
hs_ep->isoc_out_drain before hardware reset is asserted (or without
clock/reset gating on PCI), causing a DMA use-after-free.

[Severity: Medium]
Can dwc2_gadget_isoc_out_drain() clobber an active descriptor or unmap a
request buffer while DMA is still writing to it?

After BNA clears DOEPCTL.EPENA, hs_ep->target_frame stays unequal to
TARGET_FRAME_INITIAL until the BNA interrupt runs.  If the gadget driver
queues a request before dwc2_hsotg_ep_disable() runs,
dwc2_hsotg_ep_queue() marks desc_list[next_desc] as HREADY with req->dma,
which the core can fetch and write into while EPENA is 0.

dwc2_gadget_isoc_out_drain() overwrites desc_list[0] and rewrites DOEPDMA
without checking for HREADY or DMABUSY descriptors.  If the core is
writing to a non-zero descriptor (taking up to 100 us), the drain returns
0 after the 25 us idle wait and kill_all_requests() unmaps and completes
that request while the DMA write is still in flight.

> +
>  	if (ctrl & DXEPCTL_EPENA)
>  		dwc2_hsotg_ep_stop_xfr(hsotg, hs_ep);

[Severity: Medium]
Can a BNA that occurs while DXEPCTL_EPENA is still set skip the drain and
leave a packet stuck in the Rx FIFO?

dwc2_hsotg_ep_disable() reads DOEPCTL once and only drains when
DXEPCTL_EPENA is already 0.  As noted in dwc2_gadget_handle_isoc_bna(),
the core can have latched a BNA before clearing EPENA, or hit a BNA before
DCTL_SGOUTNAK takes effect inside dwc2_hsotg_ep_stop_xfr().

In that window, dwc2_hsotg_ep_stop_xfr() runs instead: the held packet at
the head of the Rx FIFO blocks GINTSTS_GOUTNAKEFF until its 100 ms
timeout, and DXEPCTL_USBACTEP is then cleared without ever offering a
descriptor to drain the packet, reproducing the EP0 stall and AHB-idle
reset timeout.

[Severity: High]
Can an uncleared DXEPINT_BNAINTR in DOEPINT trigger
dwc2_gadget_isoc_out_restart() on the disabled endpoint?

dwc2_hsotg_ep_disable() masks DAINTMSK, but never clears latched bits in
DOEPINT(index) and never resets hs_ep->isochronous or hs_ep->target_frame.
In the same-IRQ SET_INTERFACE case, dwc2_hsotg_irq() snapshots daint_out
before EP0 drops hsotg->lock for setup(), so it still calls
dwc2_hsotg_epint() for the disabled endpoint afterward:

CPU0 (hardirq)                    CPU1
dwc2_hsotg_irq()
  daint_out =3D DAINT & DAINTMSK
  dwc2_hsotg_epint(hsotg, 0, 0)
    unlock(&hsotg->lock)
    setup() -> usb_ep_disable(N)
      dwc2_hsotg_ep_disable()
        clear DXEPCTL_USBACTEP
        mask DAINTMSK
                                  raw_ioctl_ep_disable()
                                    kfree(ep->desc)
    lock(&hsotg->lock)
  dwc2_hsotg_epint(hsotg, N, 0)
    dwc2_gadget_handle_isoc_bna()
      dwc2_gadget_isoc_out_restart()
        dwc2_gadget_isoc_out_drain()
          dwc2_gadget_get_desc_params()
            ep->desc->bmAttributes  <-- use-after-free

dwc2_gadget_read_ep_interrupts() masks DOEPINT only with DOEPMSK, and
dwc2_gadget_handle_isoc_bna() checks only !DXEPCTL_EPENA without checking
DXEPCTL_USBACTEP.  Even without a concurrent free of ep->desc, this
re-arms desc_list[0] to HREADY and writes DOEPDMA on a deactivated
endpoint.  Across an altsetting switch, the uncleared BNA bit also fires
immediately when dwc2_hsotg_ep_enable() unmasks DAINTMSK while EPENA is 0,
disrupting stream startup.

Clearing DOEPINT(index) in dwc2_hsotg_ep_disable() and checking
DXEPCTL_USBACTEP in dwc2_gadget_handle_isoc_bna() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182422.4965=
0-1-vadim@yuzi.co?part=3D5
