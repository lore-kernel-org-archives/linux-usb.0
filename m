Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123677;
	b=5PsXo6FjW7NYoKN3BGY2EF91n3AvU1gQoL9QSQnnLE095EovDqK9+gnH4n9XZ0qtTNJG
	 syoYscwxGROu7WkJ/LHreH6qBw0Cu4Ihfh2j8zlzaf9Plii4mE8VbT1PTfDHINQCnpYYd
	 wnHWcnGxvNNoMxjLmkj82IjnQSD+ZCbMDWSzWT4jFeFeOYIWSfc8A0yUxKsxswlzkNcHG
	 B/PhQkpI4heI6W19v7dhoM/M+Aj114JOgsI/6fN8pJ7MMvAM+9c44DV8oxT0fzFRIjfBo
	 JxquLqXXPJDHOx3xr2FGuDOysV76U8ZzS9K+7r1E71oI4cs26lk5qzSbGT6Q0M3hxiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Tt/CMWqJr6zDdkvDPYOzmGdb7ASaV/Rbc77cKsJObQ=;
	b=QtsEvgivwAqKAOj+Hlqzf5hOSbvaoENGJ8CD69GgkyCmgabWbN7sbBAT0IPM+KueAHLW
	 Q9Xlm7HUMfCRY47IvHhjp8MphFz9i5UjUQlLZUo2lhRt56s6vmH32ijj0lB7ZPwCKWuOj
	 P+W4tNdv6ARu59SE+ZVUGjB6N6xDc7qdxnZlszurQBkM6+LXjyHSCyoxSRa65lFmmFaWT
	 7YTucLbUjx6wCR2U7yQx16iQJfG3aYvd6H3BdigURuaUyTpaWONtPgE3uBuC5UmnxIGxC
	 H+gZ2GFLZJaLyEYz45NJWUcnGwzCc8YiEHIwgdqBwwcltkbwIeFJL4q8UkB++UFuodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ne6Aei8Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E8606A31A;
	Thu, 24 Dec 2026 14:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ne6Aei8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452EB1F000D9;
	Thu, 24 Dec 2026 14:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123676;
	bh=9Tt/CMWqJr6zDdkvDPYOzmGdb7ASaV/Rbc77cKsJObQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ne6Aei8YjfdrJ5IqOzp/bElbAj/H5G5ufRNDn0oDO7PGyKcHW4XVUze/dlogQlT5a
	 6z452kYoe8Qr/g0/FlrmA7yinIMPjVQlrrLYzffAohTqiTkuFxvF7pvKl4ohLDyGlx
	 oQxBvRDh4vINz/oiBEQuV6QIf07L/49FrjHQRxqlv1uo06n+yp3C0RQ4waWYvyfdXV
	 tnxFntngyNewXy5vWuZi1lcK9sePhIT5HUXlz7P+BePzy2SPNNMEJ02CrSfeMomTn7
	 4l2kdBD5RauTaBCjVN93mu6+726VjZUM9Jc6JCnpYad+oOEAUJJ3d1MqQX+UNKkEbn
	 B9gMIQUuUJfsg==
Message-ID: <sashiko-outbox-287443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 6/6] usb: gadget: udc: crg: Add core driver and build
 integration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-6-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
 <20261224-axiado-ax3000-usb-device-controller-v9-6-7f45ec1ce2eb@axiado.com>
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
Date: Thu, 24 Dec 2026 14:47:55 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] usb: crg: missing recovery/drain guards in event-ring and
  port-status paths
- [Medium] usb: crg: crg_udc_suspend() ignores recovery success during
  disconnect
- [Medium] usb: crg: crg_udc_irq_thread() locks irq_lock without
  disabling IRQs
- [Medium] usb: crg: deferred SYS_ERR leaves hardware interrupts
  unmasked
- [Medium] usb: crg: crg_udc_suspend() re-arms DMA and skips VBUS, PHY,
  clk PM
- [Medium] usb: gadget: crg: per-page bounce copy and IRQ-off unmap in
  crg_udc_req_done()
- [Medium] usb: gadget: crg: hardcoded 1 ms IMOD in
  crg_udc_init_event_ring()
- [Low] usb: crg: sleepable recovery wrappers busy-wait in
  CRG_POLL_ATOMIC
--

commit 94d4f602cd1b1b07863e07e7c0505ab81aa9284d
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add core driver and build integration

This commit adds the core probe, remove, shutdown, power management,
interrupt, and recovery logic for the Axiado AX3000/AX3005 UDC driver
and wires it into Kconfig and Makefile.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-core.c b/drivers/usb/gadg=
et/udc/crg/crg-udc-core.c
> new file mode 100644
> index 0000000000000..1e273a26dd821
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-core.c

[ ... ]

> +	/*
> +	 * The gadget API does not distinguish ordinary SG from pre-mapped
> +	 * DMA-BUF SG. Do not advertise SG while requests need CPU copies
> +	 * into private DMA buffers.
> +	 */
> +	crg_udc->gadget.sg_supported =3D false;

[Severity: Medium]
Does forcing every non-zero transfer through per-page bounce buffers hurt
SuperSpeed throughput and IRQ latency?

In crg_udc_bounce_map_pages(), every data request allocates an sg_table
and individual order-0 pages (with __GFP_ZERO on every RX request before
DMA overwrites them), copies TX payloads via kmap_local_page(), and
rejects pre-mapped requests with -EOPNOTSUPP in
crg_udc_bounce_map_request().

On completion, crg_udc_req_done() calls crg_udc_unmap_request() ->
crg_udc_bounce_release() while holding udc_lock with IRQs disabled,
running DMA unmap, RX memcpy() back to req->buf, and per-page
__free_page() inside the lock.  Using standard usb_gadget_map_request()
for normal transfers (or at least releasing detached bounce buffers
outside udc_lock) would avoid the allocator churn, copies, and IRQ-off
stalls.

[ ... ]

> +	/* Use completed recovery or leave a pending reset to the worker. */
> +	ret =3D crg_udc->suspend_recovery_result;
> +	if (ret =3D=3D -EINPROGRESS || (ret && !crg_udc->external_reset_pending=
))
> +		ret =3D crg_udc_recover_ctx(crg_udc, &flags, CRG_POLL_SLEEPABLE);

[Severity: Medium]
Should crg_udc_suspend() quiesce the hardware instead of calling
crg_udc_recover_ctx() right before sleep?

crg_udc_recover_ctx() immediately rebuilds the event rings, programs
DCBAP/ERSTBA (setting hw_dma_armed back to true), and stages INIT_EP0,
even though crg_udc_resume() unconditionally resets and rebuilds the
controller again.  crg_udc_suspend() also leaves VBUS detection,
crg_udc->clk, and crg_udc->phy active, and crg_udc_resume() never
re-enables the clock or re-initializes crg_udc->phy, which can break link
bring-up after hibernation restore or power-gated suspend via
crg_udc_pm_ops.

[ ... ]

> +	if (notify_disconnect && !crg_udc->gadget_stopping &&
> +	    !crg_udc->shutting_down)
> +		crg_udc_notify_disconnect(crg_udc, &flags);
> +
> +	/* Disconnect drops udc_lock and may race with gadget teardown. */
> +	if (crg_udc->gadget_stopping || crg_udc->shutting_down) {
> +		ret =3D ret ?: -EBUSY;
> +		goto failed;
> +	}
> +	crg_udc->gadget.speed =3D USB_SPEED_UNKNOWN;
> +	if (ret) {
> +		dev_err(crg_udc->dev, "suspend controller reset failed: %d\n", ret);
> +		goto failed;
> +	}
> +	goto unlock;
> +
> +failed:
> +	crg_udc->suspended =3D false;
> +	crg_udc_kick_reset_work(crg_udc);

[Severity: Medium]
Can crg_udc_suspend() leave the controller wedged by checking a stale
local ret after crg_udc_notify_disconnect()?

If the initial crg_udc_recover_ctx() times out on a platform without
crg_udc->rst, data endpoints are marked disable_failed.  Inside
crg_udc_notify_disconnect(), driver->disconnect() -> crg_udc_ep_disable()
retries crg_udc_recover_endpoints(), which sees crg_udc->suspended set,
rebuilds the controller with RUN =3D=3D 0 and irq_mask =3D=3D 0, and records
crg_udc->suspend_recovery_result =3D 0.

Because crg_udc_suspend() still tests the old ret instead of re-reading
crg_udc->suspend_recovery_result, it jumps to failed:, clears suspended,
and aborts suspend.  crg_udc_kick_reset_work() schedules nothing and
crg_udc_resume() is never called, leaving the controller stopped with
interrupts masked.

[ ... ]

> +	for (i =3D 0; i < CRG_RING_NUM; i++) {
> +		ret =3D crg_udc_init_event_ring(crg_udc, i);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does the hardcoded 1 ms interrupt moderation interval in
crg_udc_init_event_ring() throttle USB throughput and latency?

crg_udc_init_event_ring() writes 4000 (4000 * 250 ns =3D 1 ms, or 8
microframes) to uicr->imod with no way to tune it, and every interrupt
acknowledgement reloads the timer.  That caps event interrupts at 1000/s,
adding up to 1 ms latency to synchronous bulk, CDC/Ethernet, and control
transfers and up to 8 microframes of jitter to isochronous completions.
Other USB 3.x UDC drivers default to 0 or a few microseconds.

[ ... ]

> +	if (crg_udc->resetting || crg_udc->suspended ||
> +	    crg_udc->shutting_down || crg_udc->gadget_stopping ||
> +	    crg_udc->controller_recovering || !crg_udc->irq_mask)
> +		goto unlock;
> +
> +	tmp_status =3D readl(&uccr->status);
> +
> +	if ((crg_udc->irq_mask & CRG_U3DC_CTRL_SYSERR_EN) &&
> +	    (tmp_status & CRG_U3DC_STATUS_SYS_ERR)) {
> +		writel(CRG_U3DC_STATUS_SYS_ERR, &uccr->status);
> +		crg_udc_handle_system_error(crg_udc, &flags);
> +		goto unlock;
> +	}

[Severity: Medium]
Can a deferred SYS_ERR leave hardware interrupts unmasked on the faulted
controller?

When crg_udc_handle_system_error() defers recovery because a gadget
callback or request queueing is active, it sets deferred_system_error
and returns without clearing crg_udc->irq_mask.  crg_udc_irq_thread()
then re-enables INT_EN and SYSERR_EN in hardware, and because
crg_gadget_handle_interrupt() does not check deferred_system_error,
subsequent EINT events still process TRBs and update ERDP on the faulted
controller while a re-asserted SYS_ERR can spin in an IRQ storm.  Masking
crg_udc->irq_mask on SYS_ERR (and gating on deferred_system_error) would
prevent this until recovery resets the controller.

[ ... ]

> +			crg_udc->draining_events =3D true;
> +			ret =3D crg_udc_process_event_ring(crg_udc, i, &flags);
> +			crg_udc->draining_events =3D false;

[Severity: High]
Can crg_udc_process_event_ring() continue consuming events and updating
ERDP concurrently with crg_udc_reinit()?

CPU0 (reset/port_retry work)      CPU1 (crg_udc_irq_thread)
crg_udc_handle_port_status()
  crg_udc_disconnect_link()
    spin_unlock(&udc_lock)
    driver->disconnect()
                                  crg_gadget_handle_interrupt()
                                    draining_events =3D true
                                    crg_udc_process_event_ring()
                                      ... (32 events)
                                      spin_unlock(&udc_lock)
                                      cond_resched()
    spin_lock(&udc_lock)
  /* draining_events not checked */
  crg_udc_reinit_port()
    crg_udc_reinit()
      controller_recovering =3D true
      crg_udc_ep_nuke()
        spin_unlock(&udc_lock)
                                      spin_lock(&udc_lock)
                                      /* controller_recovering ignored */
                                      crg_udc_handle_event()  <-- races
                                      crg_udc_update_erdp()   <-- mid-reinit

After driver->disconnect() reacquires udc_lock,
crg_udc_handle_port_status() does not check crg_udc->draining_events
before entering crg_udc_reinit(), which sets controller_recovering
without setting resetting or bumping udc_event[0].generation.  Neither
relock guard in crg_udc_process_event_ring() nor
crg_udc_handle_xfer_event() checks controller_recovering, so CPU1 can
advance EP0 deq_pt, W1C-clear PORTSC, and write ERDP with EHB while
crg_udc_reinit() owns the controller.

[ ... ]

> +	/* Restore the current policy, not the mask saved by the hard IRQ. */
> +	spin_lock_irqsave(&crg_udc->udc_lock, flags);
> +	raw_spin_lock(&crg_udc->irq_lock);
> +	crg_udc->irq_thread_active =3D false;
> +	if (crg_udc->irq_mask)
> +		crg_udc_write_irq_mask(crg_udc, crg_udc->irq_mask);
> +	raw_spin_unlock(&crg_udc->irq_lock);
> +	spin_unlock_irqrestore(&crg_udc->udc_lock, flags);

[Severity: Medium]
Can this raw_spin_lock(&crg_udc->irq_lock) self-deadlock on
CONFIG_PREEMPT_RT?

crg_udc_irq_thread()
  spin_lock_irqsave(&crg_udc->udc_lock, flags)  /* IRQs stay enabled on RT =
*/
  raw_spin_lock(&crg_udc->irq_lock)
  crg_udc_write_irq_mask(...)
  <hardirq>
    crg_udc_common_irq()
      raw_spin_lock(&crg_udc->irq_lock)         <-- spins forever

On CONFIG_PREEMPT_RT, spin_lock_irqsave() on spinlock_t does not disable
local hardirqs.  If the IRQ line keeps its primary handler in hardirq
context (IRQ_NOTHREAD), crg_udc_common_irq() can preempt the thread right
after interrupts are unmasked and spin forever on irq_lock.  Using
raw_spin_lock_irqsave() as crg_udc_set_irq_mask() does fixes this.

[ ... ]

> +int crg_udc_recover(struct crg_gadget_dev *crg_udc, unsigned long *flags)
> +{
> +	return crg_udc_recover_ctx(crg_udc, flags, CRG_POLL_ATOMIC);
> +}

[ ... ]

> +int crg_udc_recover_link(struct crg_gadget_dev *crg_udc, unsigned long *=
flags,
> +			 bool notify_reset)
> +{
> +	return crg_udc_recover_link_ctx(crg_udc, flags, notify_reset, CRG_POLL_=
ATOMIC);
> +}

[Severity: Low]
Do crg_udc_recover() and crg_udc_recover_link() need CRG_POLL_ATOMIC?

crg_udc_reset() drops udc_lock before calling crg_udc_soft_reset(), and
every caller of these two wrappers runs in sleepable context
(crg_gadget_pullup(), the threaded IRQ handler, or workqueues).  Passing
CRG_POLL_ATOMIC makes crg_udc_soft_reset() busy-wait in udelay(10) for up
to 20 ms across HALT and SWRST, starving lower-priority tasks on normal
cable disconnects inside the SCHED_FIFO IRQ thread.  Passing
CRG_POLL_SLEEPABLE would avoid the busy-wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-axiado-ax3=
000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com?part=3D6
