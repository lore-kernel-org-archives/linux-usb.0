Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123956;
	b=nzUkcgOhQOjDm7qgj0Tn1/PuJ5EZn0ypiKpthlL8SA7LUM1x3PxYd2SFrwLyO7rUj5mK
	 Dbnh8WUEAHC01rhI3ayCOQUeYRD5nEVaoVGMBgrmTNHMRrnYTlGQNQ3Aa1WYBsWp4c1Iz
	 dyWiV7IJWLOvmlOuBosxGIZTjScct1WMASAkqVKJ5Bd0urrBptipWYhTFxSh0CwzrLwBh
	 suOrII8pmi/fsxyrVktJh75fV2xQiizeLCwV3H7olUyiXQJPMnbDKW/TJwUP0voDl13fJ
	 eLScwgDDl96NzfXiS3hQXQviZLKZ9PLF7givNG/ATGwDbmf5ZGZpwY+zsA0uomoRIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fUm45I01dfW/Dk6BAblkuVwxg56wKVvKrRGxD95cpU8=;
	b=zyDPQydMEXeIgYE0oMaT36SchG5yRmkshkN593iaabcA1iypA+4EW1DzoNGuWxIdR73y
	 ySxzvdTMHySeEaA5y9arkCwB88rT/8uZOfUi3z3hnpFIMvK4djFRRru0P4b4umy+3911e
	 Af61soRd9CgwrX6hmPjyUKJPXp3Q32B2jUq2KRwnHDpJ2Vlyo7Jk4n8mdym88g0S5jWHB
	 QGudbFUSlxIn6ZJkrZBBvxx9VyjNQcEttWOCJJf4+ReQp+YtTFsb6i3T40SF16IwdSXoi
	 djslbqj4m8OwFC86HxH8kPdvgCtCCqDdL/UsJ1uxwEV4e5YL5iqBFM5Z/dbLQPajh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtiC50v1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC450606A31A;
	Thu, 24 Dec 2026 14:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtiC50v1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF511F000D9;
	Thu, 24 Dec 2026 14:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123955;
	bh=fUm45I01dfW/Dk6BAblkuVwxg56wKVvKrRGxD95cpU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dtiC50v1qOTAW2mh8C20Iy/02AKqyGi1PxjgjC3iS7S+XP7gsNizxTzvACUBKbW30
	 anLWnSOW2KvbJXQZtTx6c1xDLgO4feDdrbi4buGeercVPfJYMKllgN2oqQ7NbiUe+6
	 mjqHAq55NBHgHAfuAAe5WxSN60Pm1v/vbI9rG9CDSFerV6YoNtWYuyjknYfHuklYdu
	 s3FCxLK8m5aq49Qwu3Xn9G9SAR08Gl3Zxij2sGzKHYj5Xpe0UrxO1BdvWIhhqrDcky
	 p+sNz1Ch1Ja3oeft/z18Gu0AV7EnVSbdBABu7D4NzdJNKO/R20mQ4+C04nORwq6e0C
	 Lg+g2JvhM8u2A==
Message-ID: <sashiko-outbox-287450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/6] usb: gadget: udc: crg: Add gadget and endpoint
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-5-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
 <20261224-axiado-ax3000-usb-device-controller-v9-5-7f45ec1ce2eb@axiado.com>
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
Date: Thu, 24 Dec 2026 14:52:35 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] usb: gadget: crg: bus reset skips usb_gadget_udc_reset() after
  SET_CONFIG race
- [High] usb: gadget: crg: crg_udc_ep_halt() breaks SuperSpeed host and
  OUT halts
- [High] usb: gadget: crg: SHORT_PKT reclaims multi-TRB OUT TD before
  terminal IOC
- [High] usb: gadget: crg: crg_udc_req_done() runs DMA unmap and copy
  under udc_lock
- [High] usb: gadget: crg: unconditional order-0 bounce pages and RX
  zeroing per req
- [High] usb: gadget: crg: 32-TRB TD cap and td_pending stall bulk DMA
  pipelining
- [High] usb: gadget: crg: crg_udc_ep_dequeue() issues SET_TR_DQPTR on
  halted ep
- [Medium] usb: gadget: crg: crg_gadget_set_remote_wakeup() arms wakeup
  from capability
- [Medium] usb: gadget: crg: remote wakeup state leaks across bus reset
  and disconnect
- [Medium] usb: gadget: crg: crg_udc_queue_trbs() splits TDs without
  maxpacket alignment
- [Medium] usb: gadget: crg: missing endpoint_recovery_pending gate in
  port/reset paths
- [Medium] usb: gadget: crg: event path accepts Link TRB and truncates
  64-bit DMA addr
- [Medium] usb: gadget: crg: mishandled ring underrun, overrun, and
  event-ring-full
- [Medium] usb: gadget: crg: high-order kzalloc() in
  crg_udc_bounce_map_ep0()
- [Medium] usb: gadget: crg: 50 ms port reset poll exceeds USB 2.0
  TRSTRCY window
- [Low] usb: gadget: crg: plain stores to async_callbacks race with
  READ_ONCE()
--

commit fd803b518a35553fc2b0123b8b8b4b1dcd272d5f
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add gadget and endpoint operations

This commit adds the USB gadget and endpoint operation callbacks, transfer
descriptor queueing, bounce-buffer mapping, and port/event handling for the
Axiado AX3000/AX3005 UDC driver.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-gadget.c b/drivers/usb/ga=
dget/udc/crg/crg-udc-gadget.c
> new file mode 100644
> index 0000000000000..545a3638e401f
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-gadget.c
> @@ -0,0 +1,3620 @@

[ ... ]

> +static int crg_gadget_set_remote_wakeup(struct usb_gadget *g, int set)
> +{
> +	struct crg_gadget_dev *crg_udc =3D gadget_to_udc(g);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&crg_udc->udc_lock, flags);
> +	crg_udc->u2_rwe =3D !!set;
> +	g->wakeup_armed =3D !!set;
> +	spin_unlock_irqrestore(&crg_udc->udc_lock, flags);
> +
> +	return 0;
> +}

[Severity: Medium]
Should crg_gadget_set_remote_wakeup() be arming crg_udc->u2_rwe and
g->wakeup_armed directly?  composite.c:set_config() calls
usb_gadget_set_remote_wakeup(gadget, 1) whenever a configuration descriptor
advertises USB_CONFIG_ATT_WAKEUP, which only indicates capability.

Writing u2_rwe here causes getstatusrequest() to report
BIT(USB_DEVICE_REMOTE_WAKEUP) and lets crg_gadget_wakeup() signal remote
wakeup before the host sends SET_FEATURE(USB_DEVICE_REMOTE_WAKEUP),
violating USB 2.0 section 9.4.5.  Tracking configuration capability in a
separate flag and reserving u2_rwe / wakeup_armed for host SET_FEATURE
would match standard UDC behavior.

[ ... ]

> +static void crg_gadget_async_callbacks(struct usb_gadget *g, bool enable)
> +{
> +	struct crg_gadget_dev *crg_udc =3D gadget_to_udc(g);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&crg_udc->udc_lock, flags);
> +	if (!enable)
> +		crg_udc_set_irq_mask(crg_udc, 0);
> +	crg_udc->async_callbacks =3D enable;
> +	spin_unlock_irqrestore(&crg_udc->udc_lock, flags);
> +
> +	/* Also cover unbind paths that skip pullup(0). */
> +	if (!enable)
> +		crg_udc_stop_gadget(crg_udc);
> +}

[Severity: Low]
Can this plain store to crg_udc->async_callbacks race with the lockless
READ_ONCE(crg_udc->async_callbacks) in crg_udc_handle_setup_pkt()?

crg_udc_handle_setup_pkt() drops udc_lock before checking
READ_ONCE(crg_udc->async_callbacks) and READ_ONCE(crg_udc->gadget_driver),
while crg_gadget_async_callbacks() writes async_callbacks before
crg_udc_stop_gadget() waits for gadget_callbacks_active to reach zero.
Using WRITE_ONCE() here and for the gadget_driver stores in
crg_gadget_start() and crg_gadget_stop() would pair with those READ_ONCE()
checks and avoid KCSAN data-race reports during unbind.

[ ... ]

> +	} else {
> +		ret =3D crg_udc_skip_td(udc_ep_ptr, udc_req);
> +		if (ret)
> +			goto recover;
> +		udc_req->usb_req.actual =3D
> +			crg_udc_actual_before(udc_ep_ptr, udc_req, pause_pt);
> +		crg_udc_req_done(udc_ep_ptr, udc_req, -ECONNRESET);
> +	}

[Severity: High]
Can crg_udc_ep_dequeue() issue CRG_CMD_SET_TR_DQPTR on a halted endpoint?

At High-Speed and Full-Speed, crg_udc_ep_halt() transitions the endpoint to
EP_STATE_HALTED while leaving published TRBs on the transfer ring.  If the
gadget then dequeues the active request, crg_udc_ep_dequeue() calls
crg_udc_skip_td() -> crg_udc_epcx_set_dqptr(), overwriting epcx->dw2/dw3
and issuing CRG_CMD_SET_TR_DQPTR while the endpoint is still halted.

As noted in crg_udc_ep_halt(), the hardware requires CRG_CMD_CLEAR_HALT
before CRG_CMD_SET_TR_DQPTR.  When CRG_CMD_SET_TR_DQPTR fails, the recover
path marks the endpoint failed and schedules a full controller SWRST,
tearing down the entire active USB session.

[ ... ]

> +	if (bounce->dir =3D=3D DMA_FROM_DEVICE)
> +		gfp |=3D __GFP_ZERO;
> +	ret =3D sg_alloc_table(&bounce->sgt, nr_pages, gfp);
> +	if (ret)
> +		return ret;
> +
> +	for_each_sgtable_sg(&bounce->sgt, sg, i) {
> +		size_t len =3D min_t(size_t, remaining, PAGE_SIZE);
> +		struct page *page =3D alloc_page(gfp);
> +
> +		if (!page)
> +			return -ENOMEM;
> +
> +		list_add_tail(&page->lru, &bounce->pages);
> +		sg_set_page(sg, page, len, 0);
> +		remaining -=3D len;
> +	}

[Severity: High]
Does crg_udc_bounce_map_pages() need to allocate order-0 bounce pages and
zero-fill every RX buffer unconditionally instead of using
usb_gadget_map_request_by_dev()?

On every non-zero transfer, this allocates an sg_table and individual
order-0 pages (often under GFP_ATOMIC from completion callbacks), zeroes
the entire req->length on DMA_FROM_DEVICE even though
crg_udc_bounce_release() only copies min(received, bounce->len) bytes back,
and fragments contiguous buffers into 4 KiB TRBs (hitting the 32-TRB TD cap
at 128 KiB).  Unconditional CPU bounce copying also forces the driver to
reject pre-mapped requests and set gadget.sg_supported =3D false, forfeiting
zero-copy scatter-gather and FunctionFS DMABUF support.

> +static int crg_udc_bounce_map_ep0(struct device *dev,
> +				 struct crg_udc_bounce *bounce,
> +				 struct usb_request *req, gfp_t gfp)
> +{
> +	bounce->buf =3D kzalloc(req->length, gfp);
> +	if (!bounce->buf)
> +		return -ENOMEM;
> +
> +	if (bounce->dir =3D=3D DMA_TO_DEVICE)
> +		memcpy(bounce->buf, req->buf, req->length);
> +
> +	bounce->dma =3D dma_map_single(dev, bounce->buf, bounce->len, bounce->d=
ir);
> +	return dma_mapping_error(dev, bounce->dma) ? -EIO : 0;
> +}

[Severity: Medium]
Can kzalloc(req->length, gfp) fail with -ENOMEM or stall in compaction on
large EP0 control transfers?

In-tree callers such as FunctionFS (__ffs_ep0_queue_wait()) queue up to
65535-byte EP0 requests with GFP_ATOMIC (order-4 on 4 KiB page systems,
above PAGE_ALLOC_COSTLY_ORDER), and raw_gadget (raw_process_ep0_io()) can
queue up to USB_RAW_IO_LENGTH_MAX before crg_udc_queue_ctrl() enforces the
32-TRB limit.  Additionally, kzalloc() zeroes DMA_TO_DEVICE buffers right
before memcpy() overwrites every byte.

[ ... ]

> +	/* TD_SIZE is five bits. A request may span multiple 32-TRB TDs. */
> +	td_trbs =3D min_t(u32, num_trbs_needed, ARRAY_SIZE(plan));
> +	num_trbs_ava =3D crg_udc_room_on_ring(xfer_ring_size,
> +					    p_xfer_ring, udc_ep_ptr->enq_pt,
> +					    udc_ep_ptr->deq_pt);
> +
> +	if (num_trbs_ava < td_trbs) {
> +		if (b_isoc)
> +			return -EBUSY;
> +		trace_crg_udc_no_room_on_ring(
> +			"deferring TRBs to next doorbell");
> +		count =3D num_trbs_ava;
> +		need_zlp =3D false;
> +	} else {
> +		count =3D td_trbs;
> +	}

[Severity: High]
Does capping each TD at 32 TRBs (ARRAY_SIZE(plan)) while serializing
multi-TD requests via req->td_pending stall bulk DMA pipelining?

crg_udc_td_size() already clamps the remaining packet count to 31 per spec,
so the 5-bit TD_SIZE field does not require a 32-TRB cap.  When a bulk
request exceeds 32 TRBs (128 KiB with 4 KiB bounce pages) or is split into
a partial TD because num_trbs_ava < td_trbs, all_trbs_queued stays false
and td_pending stays true, so crg_udc_ep_queue() and
crg_udc_queue_pending_trbs() refuse to submit the remaining TDs or any
following requests even when hundreds of slots on the 1024-TRB bulk ring
are free.  This forces stop-and-wait bursts behind the 1 ms interrupt
moderation interval.

[ ... ]

> +	td_bytes =3D buffer_length - remaining;
> +	remaining =3D buffer_length;
> +	for (i =3D 0; i < count; i++) {
> +		u32 trb_len =3D plan[i].len;
> +		bool chain_bit =3D i !=3D count - 1;
> +		bool ioc =3D !chain_bit;
> +		bool short_pkt =3D usb_endpoint_dir_out(udc_ep_ptr->desc);

[Severity: Medium]
When crg_udc_queue_trbs() splits a request across multiple TDs (remaining >
0), can terminating an intermediate TD with chain_bit =3D 0 at a PAGE_SIZE
boundary corrupt USB packet framing?

For interrupt or isochronous endpoints whose maxpacket does not divide
PAGE_SIZE (such as 12, 48, 192, or 1000 bytes), td_bytes is not aligned
down to a multiple of udc_ep_ptr->usb_ep.maxpacket.  Ending an intermediate
TD mid-packet causes the controller to send a premature short packet on IN
(terminating the host URB early) or report CMPL_CODE_BABBLE_DETECTED_ERR on
OUT when the host sends a full maxpacket packet.

[ ... ]

> +	crg_udc_clear_portpm(crg_udc);
> +	crg_udc_set_irq_mask(crg_udc, irq_mask);

[Severity: Medium]
Should crg_udc_reinit() and crg_udc_disconnect_link() also clear
crg_udc->u2_rwe and crg_udc->gadget.wakeup_armed?

Nothing on the bus-reset or disconnect paths (including
crg_udc_reset_session() and crg_udc_reset_queues()) clears these flags, and
composite.c does not call usb_gadget_set_remote_wakeup(gadget, 0) on reset
or disconnect.  Remote wakeup armed by a host therefore leaks into the next
session, violating USB 2.0 section 9.4.5.

[ ... ]

> +/* PRC is W1C at detection, not a completion notification. */
> +#define CRG_PORT_RESET_RETRY_MS 50
> +#define CRG_PORT_RESET_MAX_RETRIES 40

[Severity: Medium]
Is a 50 ms polling interval too long for USB 2.0 reset recovery?

When PED is not yet set at PRC detection and does not raise a second IRQ,
crg_udc_handle_port_status() delays polling and calling
crg_udc_enable_setup() by 50 ms (and another 50 ms if a transient gate in
crg_udc_port_retry_work() is active).  That is 5x the 10 ms TRSTRCY reset
recovery window in USB 2.0 section 7.1.7.5, risking host control-transfer
timeouts or compliance test failures during enumeration.

[ ... ]

> +	if (crg_udc->resetting || crg_udc->suspended ||
> +	    crg_udc->shutting_down || !crg_udc->pullup_on ||
> +	    !crg_udc->gadget_driver || !crg_udc->async_callbacks)
> +		goto out;
> +	/* A port timeout must not erase a pending disconnect notification. */
> +	if (crg_udc->deferred_system_error || crg_udc->disconnect_pending) {
> +		crg_udc_kick_reset_work(crg_udc);
> +		goto out;
> +	}

[Severity: Medium]
Should crg_udc_port_retry_work(), crg_udc_handle_port_status(), and
crg_udc_reset_work() also gate on crg_udc->endpoint_recovery_pending?

crg_udc_schedule_endpoint_recovery() sets endpoint_recovery_pending and
schedules recovery_work without setting resetting, controller_recovering,
or masking IRQs.  Before recovery_work runs SWRST, a port IRQ,
port_retry_work, or udc_reset_work (outside the disconnect_pending branch)
can W1C-clear PORTSC, run crg_udc_reinit_port(), or issue
CRG_CMD_UPDATE_EP0_CFG and re-enable SETUP against a controller awaiting
full recovery.

[ ... ]

> +				bool was_configured =3D crg_udc->bus_reset_pending ||
> +					crg_udc->device_state =3D=3D USB_STATE_CONFIGURED;
> +				bool notify_reset =3D was_configured &&
> +					crg_udc->async_callbacks &&
> +					crg_udc->gadget_driver;
> +
> +				ret =3D crg_udc_reinit_port(crg_udc, flags, notify_reset);

[Severity: High]
Can a bus reset arriving during SET_CONFIGURATION skip
usb_gadget_udc_reset() and leave composite endpoints stuck enabled while
the UDC has disabled them?

crg_udc_handle_setup_pkt() drops udc_lock to call driver->setup() while
device_state is still USB_STATE_ADDRESS:

CPU0 (SETUP)                      CPU1 (IRQ / port reset)
crg_udc_handle_setup_pkt()
  spin_unlock_irqrestore()
  driver->setup(SET_CONFIG)
    set_config() -> usb_ep_enable()
      usb_ep.enabled =3D true
                                  PORTSC PR/PRC set (or new SETUP)
  spin_lock_irqsave()
  crg_udc_ep0_check_state() !=3D 0
  return;  <-- device_state stays USB_STATE_ADDRESS
                                  crg_udc_handle_port_status()
                                    was_configured =3D false
                                    crg_udc_reinit(..., false)
                                      ep->desc =3D NULL  <-- no reset notify

The same device_state =3D=3D USB_STATE_CONFIGURED check appears in
crg_udc_port_retry_work() and crg_udc_port_link_up().  Because
crg_udc_reinit() disables hardware endpoints and clears ep->desc without
notifying composite, usb_ep.enabled remains true in the gadget core, so
later usb_ep_enable() calls short-circuit and usb_ep_queue() fails until
disconnect or unbind.

[ ... ]

> +	if (comp_code !=3D CMPL_CODE_STOPPED &&
> +	    comp_code !=3D CMPL_CODE_STOPPED_LENGTH_INVALID &&
> +	    comp_code !=3D CMPL_CODE_DISABLED &&
> +	    comp_code !=3D CMPL_CODE_DISABLED_LENGTH_INVALID &&
> +	    comp_code !=3D CMPL_CODE_HALTED &&
> +	    comp_code !=3D CMPL_CODE_HALTED_LENGTH_INVALID &&
> +	    comp_code !=3D CMPL_CODE_SETUP_TAG_MISMATCH) {
> +		/*
> +		 * Only live requests may advance the transfer-ring dequeue
> +		 * pointer. EP0 data and status requests both track their TRBs.
> +		 */
> +		if (list_empty(&udc_ep_ptr->queue) ||
> +		    is_request_dequeued(udc_ep_ptr, event))
> +			return 0;
> +
> +		crg_udc_update_dequeue_pt(event, udc_ep_ptr);
> +	}

[Severity: Medium]
Should CMPL_CODE_RING_UNDERRUN, CMPL_CODE_RING_OVERRUN, and
CMPL_CODE_EVENT_RING_FULL_ERR be exempted from this queue-matching check
and crg_udc_update_dequeue_pt()?

Ring underrun and overrun are empty-ring isochronous notifications whose
event pointer points at the empty enq_pt.  If a new isochronous request is
queued before the IRQ thread consumes the event, its first_trb lands at
enq_pt, is_request_dequeued() matches it, crg_udc_update_dequeue_pt()
advances ep->deq_pt, and crg_udc_stop_error_ep() skips the valid TD and
completes it with -EIO.

Similarly, CMPL_CODE_EVENT_RING_FULL_ERR carries no active transfer TRB
pointer, so is_request_dequeued() returns true and silently drops the event
before it can reach its switch case and dev_err() log.

[ ... ]

> +		/*
> +		 * Advance past the completed request before giveback drops
> +		 * udc_lock and a completion callback can modify the queue.
> +		 */
> +		crg_udc_advance_dequeue_pt(udc_ep_ptr);
> +		if (udc_req_ptr->cancel_pending)
> +			status =3D -ECONNRESET;
> +		else if (udc_req_ptr->usb_req.short_not_ok &&
> +			 usb_endpoint_dir_out(udc_ep_ptr->desc))
> +			status =3D -EREMOTEIO;
> +		else
> +			status =3D 0;
> +		goto giveback;

[Severity: High]
Does CMPL_CODE_SHORT_PKT reclaim a multi-TRB OUT TD before hardware posts
the terminal IOC event for req->last_trb?

Because crg_udc_bounce_map_pages() splits > PAGE_SIZE OUT requests into
order-0 pages, crg_udc_queue_trbs() chains TRBs with ISP=3D1 on intermediate
TRBs and IOC=3D1 on req->last_trb.  Unlike crg_udc_handle_missed_service(),
this case immediately advances deq_pt past req->last_trb, frees the bounce
pages, and lets crg_udc_retry_pending_trbs() reuse the ring slots without
waiting for trb =3D=3D req->last_trb or calling crg_udc_defer_trb_reuse().

Newly queued TRBs can overwrite tail slots while hardware is still skipping
the short TD, and on small or wrapping rings (such as the 8-TRB interrupt
ring) the delayed terminal IOC event for the old req->last_trb can match a
new request reusing that slot, prematurely unmapping and freeing its bounce
pages while DMA is active (DMA use-after-free).

[ ... ]

> +		if (from_gadget && !list_empty(&udc_ep_ptr->queue)) {
> +			struct crg_udc_request *req;
> +
> +			if (recovering) {
> +				crg_udc_schedule_endpoint_recovery(crg_udc);
> +				return -EIO;
> +			}
> +			req =3D list_first_entry(&udc_ep_ptr->queue,
> +					       struct crg_udc_request, queue);
> +			if (crg_udc->gadget.speed >=3D USB_SPEED_SUPER && req->first_trb)
> +				return -EAGAIN;
> +		}

[ ... ]

> +		if (recovering || crg_udc->gadget.speed >=3D USB_SPEED_SUPER) {
> +			crg_udc_defer_trb_reuse(udc_ep_ptr);
> +			udc_ep_ptr->deq_pt =3D udc_ep_ptr->enq_pt;
> +			udc_ep_ptr->tran_ring_full =3D false;
> +		}
> +		udc_ep_ptr->ep_state =3D EP_STATE_HALTED;
> +		/*
> +		 * A failed stop retained mappings even at HS/FS. Otherwise
> +		 * cancel the published SS prefix only. The unpublished tail
> +		 * has no hardware ownership and can wait for CLEAR_HALT.
> +		 */
> +		if (recovering)
> +			crg_udc_ep_nuke(udc_ep_ptr, -ECONNRESET);
> +		else if (crg_udc->gadget.speed >=3D USB_SPEED_SUPER)
> +			crg_udc_drain_requests(udc_ep_ptr, -ECONNRESET, true);

[Severity: High]
Does crg_udc_ep_halt() break standard SuperSpeed halt semantics for both
gadget-initiated OUT halts and host SET_FEATURE(ENDPOINT_HALT)?

For gadget-initiated halts/wedges (from_gadget =3D=3D true),
crg_udc_ep_set_halt_common() already checks -EAGAIN for IN endpoints, so
returning -EAGAIN here rejects SuperSpeed OUT endpoints with a published
request and rolls back ep->wedge.  Callers like f_mass_storage
(do_scsi_command() -> fsg_set_halt(fsg, fsg->bulk_out)) do not retry
-EAGAIN on OUT endpoints, leaving bulk_out unhalted.

For host SET_FEATURE(ENDPOINT_HALT) (from_gadget =3D=3D false) at SuperSpee=
d,
draining published requests with -ECONNRESET causes gadget functions such
as f_sourcesink (source_sink_complete()) to permanently free those requests
without requeuing, starving the endpoint after CLEAR_FEATURE(ENDPOINT_HALT)
(which is invisible to gadget drivers).

[ ... ]

> +	trb_pt =3D crg_udc_tran_trb_dma_to_virt(udc_ep, trb_addr);
> +	if (!trb_pt)
> +		return true;
> +
> +	/* The transfer event handler consumes the queue head only. Do not
> +	 * accept an event for a later request and attribute it to the head.
> +	 */
> +	udc_req =3D list_first_entry(&udc_ep->queue, struct crg_udc_request, qu=
eue);
> +	if (trb_pt =3D=3D udc_req->first_trb || trb_pt =3D=3D udc_req->last_trb)
> +		return false;
> +
> +	return !(crg_udc_is_pointer_less_than(trb_pt, udc_req->last_trb,
> +						      udc_ep) &&
> +		 crg_udc_is_pointer_less_than(udc_req->first_trb, trb_pt,
> +						     udc_ep));

[Severity: Medium]
Can is_request_dequeued() accept udc_ep->last_trb (the Link TRB) on a
wrapped multi-TRB TD?

crg_udc_tran_trb_dma_to_virt() permits returning udc_ep->last_trb, and when
a TD wraps around the ring, crg_udc_is_pointer_less_than() places the Link
TRB between first_trb and last_trb.  If hardware reports the Link TRB in a
CMPL_CODE_SUCCESS event, its CHAIN bit is 0, so crg_udc_handle_xfer_event()
prematurely completes and unmaps the active TD while the wrapped tail TRBs
are still live (DMA use-after-free).

Also, unlike crg_udc_epcx_get_dqptr(), the event handlers pass u64 trb_addr
to crg_udc_tran_trb_dma_to_virt() without checking addr !=3D (dma_addr_t)ad=
dr,
silently truncating the upper 32 bits on 32-bit dma_addr_t builds.

[ ... ]

> +	} else {
> +		crg_udc_unmap_request(udc_ep, udc_req, udc_req->usb_req.actual);
> +	}
> +
> +	if (udc_req->usb_req.complete) {
> +		udc_req->givebacks++;
> +		crg_udc_callback_enter(crg_udc);
> +		spin_unlock(&crg_udc->udc_lock);

[Severity: High]
Can crg_udc_unmap_request() be moved outside crg_udc->udc_lock here?

crg_udc_req_done() runs with the single controller-wide udc_lock held and
local IRQs disabled, so calling crg_udc_unmap_request() ->
crg_udc_bounce_release() here performs O(nr_pages) DMA unmapping, full RX
payload kmap_local_page()/memcpy(), and per-page __free_page() teardown
while blocking all 30 data endpoints, EP0, and event-ring draining.
Detaching udc_req->bounce under udc_lock and releasing it after dropping
udc_lock would match crg_udc_ep_queue() and avoid IRQ-off latency spikes
that scale with transfer size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-axiado-ax3=
000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com?part=3D5
