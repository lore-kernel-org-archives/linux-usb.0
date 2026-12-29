Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798513713;
	b=cqqmbEjOt9vryu9TnETjSTphsO0A6CazH4dZYJcYvevLM20cxvtr8QFt2BJ9kbsgYdha
	 otE4p3NfxZHkbBt6KcSw4hrDZVBcWWhcanHRFMTx6pOpH8kjAeyLg1mdSa0NnU2NEZ5b2
	 aU/+f4F01SSWaUWE6m6wDYc/AOn5tlI6i0VyqiG6efQZm13oANYzUuBqC5MnzWUO7cova
	 xDFOpkN7qvTYgpKw7KoD/3BX/42KklHngwBPbt7o9KIDofDFbKpo0sGMuf908EsfgdFuh
	 hA8Cvmbo6Ie0hX/475sf+dkXe6sWUbypELkbFPbkTHoRUFCIL4mZy9mRdo5NzPHdEwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qdHPh2XGphsSxz7sxfyka7X67iGtcygUbFb+jPIgT1o=;
	b=by94P94aKR7s0wYLneIA3xgwJ/POZbuzZjY9a+XxHVUdPpPLP9p66OVdfIJPwKEHyT6f
	 sG4VlircWiaarcW+A/BSQ36H1xFknNyrV3/y3IwFaa5zzP3vcdcsdI3FTILcxdH/2RsRd
	 Dh39gyG8mfw5N3sO9gnYRnA7VytiUHBeB+ejQHVOrvRTTLJPjzh0WSZq1rzfw47wpaJlW
	 IuWfeU5BHAMWlyJCyT7ZNckJC87B+UXZz6IWjyqqNlxWPvGS5igRi7z14JA56WaxePknz
	 p1FzCMY/0t4PjB+/+3sOo1Vqr3Fd/6dTvFwdOoXmukHN7/ZyV7K/BBwDOtvstb8Vltg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hW2OlBlx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF9A606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 03:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hW2OlBlx
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68093fbb824so3854838d50.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 19:08:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513711; cv=none;
        d=google.com; s=arc-20260327;
        b=LcPIimEe76j+GdR0UxPd/kw352gYW3YlRKJkliIoJUKksqb+FjRN0az9qLTv4L1wrA
         Dpj4ehHtDNmBUuKNJ0DkBzYuqtUoMaRAk58cxTaqlAEqBolVMQDT7/nOm54SSP6/SNgS
         TmcO/xDPVWGJBRa/KY/1QGoDUyVm5856He020WAKd8j5yIHZ6ZqpPe3dStphDBb+bt2m
         6cQ5GugjoiLYBLigCQMuJOEE0Xbeza5/Zh8U15dNCf9k29inFClMikTbNnwwq+mQnCAB
         B/PbPhpq+G/O9tjPpZNFL0kfwAwAEnvPnlGFUExxfs2uBrs5Ou+o3orwDt4wwbRDYhwo
         NrFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qdHPh2XGphsSxz7sxfyka7X67iGtcygUbFb+jPIgT1o=;
        fh=2Bsg6Yz7V4es0z3lE+cgdX031KPWBvzlwvJ8GuCBh80=;
        b=LryL3CcyOBNQEUqe13htGKiUhBqW6lWuKLlcgEX1iUMYYZzR7JMB0NHKnmnOTRQgC3
         GzjaOsp4awOl13AkhdVnGokKKAUi7QW/0ZPqWSXTY6e7wwNgyVa2xBoxpDyo8uYn2n6h
         8k2V6X3fXIp1TO8ok72xzNm23/e/BWXrA+EMmXCZm41FPaX+devS9ef++IvROIkGw4si
         gL4SUaU2XrHKNTLMklc4iDkZBGfbo1k935IXFfTpoaFDUjQ030Eaxywc+v83ZbKLpTAY
         U/NsIfTPMaUJb/eIs09DXDwLKQZ1EzymlPvGD/bSzzXAdFaBk1eSjHHOl1XzpVUX37jU
         UAGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513711; x=1799118511; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdHPh2XGphsSxz7sxfyka7X67iGtcygUbFb+jPIgT1o=;
        b=hW2OlBlxXTopS92bvNMec4qumrfk3aMcf/cgixExEHNquAvgLV1vwBwLc3pqebZ+br
         lbF+6VmJ+jbfY0GG8fxupGCWsw874jR1OtBfrau77z0vkmw7xE7KmUbsdvtf2AoaHhbl
         rDr1eJMuPWqis+OR1o0wojnBHFp7mCUYsXRWqvIO0o+Sxl1ON3gY/oMUWR5TO2CpTlj6
         rvqB7xSV2tDlrrV1/sbW/qjoJOeCUDIvsYHX2GeOE/odNhK8AewRGrjl7cfhuV9a2Nc/
         gIWTtR7Hx7S2POJoLWKzt9xZNFK0DWRfHD5GUxOqA059vs9z4Ud2S3Gk47vZSQPGmhMD
         XTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513711; x=1799118511;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qdHPh2XGphsSxz7sxfyka7X67iGtcygUbFb+jPIgT1o=;
        b=p3wY+eCl0LtKfDH+T+FBz4zZVBJOjJPbrpqdsBebCrNNCOPiLDlF+fnaJLYsmlE9Rv
         XjYR+zofhvC6VKNQeRE+Sod1E1lpho6Xs1Vba9s9w77H3KaPLyPVNcnlOCkN1+PPmRAA
         iX033s7jkXMOQ6LT5X3M7CkXrbVjQguEHaRru3Qpeh3AYf57AAnR+Ur2O5DWyyihv6MP
         BlXjCX7BTjz3EbSOwJVybG1qa2dqTnlAw2QHpQ2nSfxMDGy/9I1vJq31mmJi/n8Eqz81
         GxpNvLKLW4DW+tx2m4thktVgyLsTGgObdWU6pMTzBo7GbHn9s8c8yXirZEJxX1hPhiR3
         HpYg==
X-Gm-Message-State: AB4q+uHrl5RhfEs6QBwqLKDSlm2fbk2n7BWiMzbCuEY3fy9PH0XPve6k
	p6YnzEKt43OFxJIrg/L5On5OKeRh/8O/7LoMnbyp9p2xTD3zCZTKlvbtzfCL903rIRBo4ZMlu2w
	SfEnKssNeNFrExtqWC3WFWfTQlpNY26Zz7NMXM+UCRA==
X-Gm-Gg: AZFdTZeYwA4zNZGcYQCNKoFHuNNpqftt+rdojakWJQYIPdkRpHeFtv3CL2+3MThgifc
	n1U4RHnOFD16/wb9b9fcaNCem0VW6IlWSsg67NOShfaAkzITPSxLDRafbFcaD3gdN6K1izR4qi2
	GkFMnnWxN6hV81cUzfjvLPvHsVgIe6OZeT5lUm293OHInOd89Cvxn2bcHY7XFEugZdwrpH5648O
	dRei01TpqCtT/WKkyVWs+u/oNbBPK3e4pktC95K5I+TIPuCSR2HUwVnPgLH33lPKOOvCyNa2R+P
	rxRgRL8bQSxov+2qCqbQrudyxDCtaVAIE9QMhXn4L8A1hzQ0ReNyjgdszdr5KaehEpCwqrzsXRK
	eQO5An6HX8A+3yjunjZxHWryYFmKGC5yHlxpHKv28LeVqc/d53/6AQmON2yv6pr+i0y1FxaEhCu
	ZjwZfpD+qvwYC8o/n3KXZHh3w2r4IXRhJdTw==
X-Received: by 2002:a05:690e:1201:b0:682:22ad:d786 with SMTP id
 956f58d0204a3-68222addcf8mr4149536d50.24.1798513711068; Mon, 28 Dec 2026
 19:08:31 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: El le <seraph353@gmail.com>
Date: Tue, 29 Dec 2026 03:08:20 +0000
X-Gm-Features: Aa3M54pnP3KSjZAn-4X2tSyE1B0vzdL-02FZrpfWpiidmfnxvM6N-_BvpJZgm8I
Message-ID: <CAK2_H_L2OiYRhcO6G8wqK89YMvqYM4ifJv6R6pQS-AA8hmT4pA@mail.gmail.com>
Subject: xhci: PROM21 ep0 control-transfer timeouts after dequeue rework
To: linux-usb@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Michal Pecio <michal.pecio@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

reporting a mainline xHCI regression affecting AMD Promontory-21
(PROM21) controllers, isolated to a single commit and confirmed by
reverting that commit on affected hardware. The commit is from the
v7.3-cycle cancel/dequeue rework; reverting it eliminates the problem
completely.

Hardware: ASUS X670E-class board, PROM21 xHCI 1022:43fc rev 01 driven
by xhci-pci-prom21 (built-in glue), AMD Ryzen 9 7900X. Trigger device:
Blue Yeti Nano (046d:0ab1, full-speed) behind a Genesys Logic hub +
generic 4-port hub. Topology is not the issue: linux-cachyos-lts
6.18.69 is clean on the same hardware/wiring, and the independently
reported PROM21 webcam failure
(https://github.com/CachyOS/linux-cachyos/issues/1159) happened with
direct connections too.

Full history and a boot log from the affected system in my earlier
report on the CachyOS forum:
https://discuss.cachyos.org/t/linux-cachyos-7-4-0-6-xhci-pci-prom21-driver-breaks-blue-yeti-nano-usb-audio-probe-control-transfers-time-out-for-56s-which-cascades-into-drm-module-load-target-timeout-and-emergency-target/40744
Kernel base: upstream v7.4.0, using the CachyOS 7.4.0-5 source
package. CachyOS-specific differences are discussed below.

SYMPTOM
~~~~~~~
During snd-usb-audio probe, ep0 control transfers intermittently
time out. All lines below are consecutive failures of the same device
during a single enumeration; roughly 50% of enumerations are affected
(boot coldplug and hotplug alike), each burning one or more 5-10s
ETIMEDOUT rounds for 60-100s total:

  usb 8-2.2.2: 1:1: cannot set freq 48000 to ep 0x1
  usb 8-2.2.2: 2:1: cannot set freq 48000 to ep 0x82   # +20s
  usb 8-2.2.2: 6:0: failed to get current value for ch 0 (-110)
  usb 8-2.2.2: 5:0: failed to get current value for ch 0 (-110)

Worst cases seen: device left authorized-but-unconfigured
("can't set config #1, error -110", then -32), usbhid probe failing
with -110, and a sibling device on the same hub dropping the second
the wedged probe failed.

SEVERITY
~~~~~~~~
The wedged probe pins 4 systemd-udevd workers for the full 60-100s
window, stalling the coldplug/udev-settle phase during boot. On CachyOS
this delayed the GPU module load past drm-module-load.target's
JobTimeoutSec=60 (xe loaded ~68s after coldplug, 8s over the limit),
whose OnFailure dropped boots into emergency.target - roughly every
other boot at the old wedge rate. The stall mechanism is generic (any
early-boot module load behind a udev settle window), not specific to
CachyOS's target design.

RULED OUT
~~~~~~~~~
* xhci-pci-prom21 glue: pure wrapper - delegates to
  xhci_pci_common_probe(), only publishes the hwmon aux device; no
  quirks/register writes/PM. Issue
  https://github.com/CachyOS/linux-cachyos/issues/1159 also
  reproduced on kernels without it.
* CachyOS patches/config: the CachyOS 7.4.0-5 source tarball is
  byte-identical to vanilla v7.4 across all of drivers/usb except one
  cosmetic usb_string() truncation patch, and linux-cachyos-lts
  6.18.69 (same config family, same scheduler patch) is clean on the
  same hardware and wiring.
* Fedora: clean on a ~v7.2-era mainline kernel. v7.2 still had the old
  trb_in_td() machinery coexisting with the new xhci_dma_to_trb(); the
  migration completed across v7.3/v7.4.

ROOT CAUSE
~~~~~~~~~~
In the v7.2->v7.3 rework, xhci_move_dequeue_past_td() was replaced by
xhci_move_deq_to_next_td() (commit
7c0c31c66a7f9daace156bac427aafb2f4bbb5fc, "xhci: move dequeue to next
valid td instead of past cancelled one"). The old code located the
hardware's actual stop position via xhci_get_hw_deq() and moved the
dequeue forward from there; the new code points the dequeue at the
software td_list head (or the enqueue pointer on an empty ring)
without validating against the hardware position. The commit message
itself notes it resurrects a previously-rejected simplification over a
"potential, somewhat theoretical issue of moving dequeue backwards".

The following mechanism is what the investigation indicates, though I
have not captured the endpoint state directly: during ep0 halt/cancel
recovery (which the audio probe's control-error paths trigger),
hardware and software disagree about where the ring stopped, the Set
TR Deq command lands the dequeue behind the hardware position, the
control endpoint never completes again, and every subsequent control
transfer times out until the device is re-enumerated. The same commit
message cites xHCI spec 4.8.3 on the Default Control Endpoint
returning to Running on doorbell - exactly the path that breaks. The
function is byte-identical between v7.3 and v7.4, matching the
problem persisting in 7.4.

VERIFICATION (preliminary)
~~~~~~~~~~~~~~~~~~~~~~~~~~
Reverting exactly
7c0c31c66a7f9daace156bac427aafb2f4bbb5fc on top of stock 7.4.0-6
(nothing else changed; clean 3-hunk reverse-apply, and the inlined
diff below reverse-verifies cleanly against the affected tree):

  before: ~50% of enumerations wedge 60-100s, card lost
  after:  1/1 cold boots and 6/6 consecutive hotplug enumerations
          probe clean in ~1s, zero -110 lines in the whole boot log,
          USB audio device enumerates and registers correctly, sane
          mixer ranges, working 48kHz capture

This is a small sample and I do not claim it fixes every
manifestation, but the before/after on the same hardware and topology
is unambiguous. The isoc scheduling rework from the same series is NOT
reverted - the webcam variant (issue #1159, isoc COMP_SHORT_PACKET
events "not part of TD" hard-locking the controller) is a separate
manifestation and already received follow-up fixes in 7.4.

The diff inlined below is the experimentally verified revert, not a
submission-ready fix; if useful I can provide it as a signed-off
git format-patch, usbmon captures of a wedged enumeration, full
dmesg/journal of affected and clean boots, or run a bisect of
v7.2..v7.3 drivers/usb/host. If a different fix direction is preferred
(e.g. validating the software-chosen dequeue target against
xhci_get_hw_deq() and refusing/clamping backward moves - the old
function's whole point), I'm happy to test any patch on this hardware.

Thanks,
seraph353

---
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -688,100 +688,112 @@
  return le64_to_cpu(ep_ctx->deq);
 }

-/*
- * Move the endpoint dequeue pointer to the next queued TD on ring->td_list or
- * to enqueue if no TDs are queued (empty ring)
- * All cancelled TDs on ring->td_list should be moved to ep->cancelled_td_list
- * before calling this function
- */
-static int xhci_move_deq_to_next_td(struct xhci_hcd *xhci,
-    struct xhci_virt_ep *ep,
-    unsigned int stream_id)
-{
+static int xhci_move_dequeue_past_td(struct xhci_hcd *xhci,
+ unsigned int slot_id, unsigned int ep_index,
+ unsigned int stream_id, struct xhci_td *td)
+{
+ struct xhci_virt_device *dev = xhci->devs[slot_id];
+ struct xhci_virt_ep *ep = &dev->eps[ep_index];
+ struct xhci_ring *ep_ring;
  struct xhci_command *cmd;
- struct xhci_ring *ring;
- struct xhci_td *td;
- dma_addr_t addr;
+ struct xhci_segment *new_seg;
+ union xhci_trb *new_deq;
  int new_cycle;
+ dma_addr_t addr;
+ u64 hw_dequeue;
+ bool hw_dequeue_found = false;
+ bool td_last_trb_found = false;
  u32 trb_sct = 0;
- int ret = 0;
+ int ret;

- ring = xhci_virt_ep_to_ring(xhci, ep, stream_id);
- if (!ring) {
+ ep_ring = xhci_triad_to_transfer_ring(xhci, slot_id,
+ ep_index, stream_id);
+ if (!ep_ring) {
  xhci_warn(xhci, "WARN can't find new dequeue, invalid stream ID %u\n",
   stream_id);
  return -ENODEV;
  }

+ hw_dequeue = xhci_get_hw_deq(xhci, dev, ep_index, stream_id) &
TR_DEQ_PTR_MASK;
+ new_seg = ep_ring->deq_seg;
+ new_deq = ep_ring->dequeue;
+ new_cycle = le32_to_cpu(td->end_trb->generic.field[3]) & TRB_CYCLE;
+
+ /*
+ * Walk the ring until both the next TRB and hw_dequeue are found (don't
+ * move hw_dequeue back if it went forward due to a HW bug). Cycle state
+ * is loaded from a known good TRB, track later toggles to maintain it.
+ */
+ do {
+ if (!hw_dequeue_found && xhci_trb_virt_to_dma(new_seg, new_deq)
+    == (dma_addr_t)hw_dequeue) {
+ hw_dequeue_found = true;
+ if (td_last_trb_found)
+ break;
+ }
+ if (new_deq == td->end_trb)
+ td_last_trb_found = true;
+
+ if (td_last_trb_found && trb_is_link(new_deq) &&
+    link_trb_toggles_cycle(new_deq))
+ new_cycle ^= 0x1;
+
+ next_trb(&new_seg, &new_deq);
+
+ /* Search wrapped around, bail out */
+ if (new_deq == ep->ring->dequeue) {
+ xhci_err(xhci, "Error: Failed finding new dequeue state\n");
+ return -EINVAL;
+ }
+
+ } while (!hw_dequeue_found || !td_last_trb_found);
+
+ /* Don't update the ring cycle state for the producer (us). */
+ addr = xhci_trb_virt_to_dma(new_seg, new_deq);
+ if (addr == 0) {
+ xhci_warn(xhci, "Can't find dma of new dequeue ptr\n");
+ xhci_warn(xhci, "deq seg = %p, deq ptr = %p\n", new_seg, new_deq);
+ return -EINVAL;
+ }
+
  if ((ep->ep_state & SET_DEQ_PENDING)) {
- xhci_warn(xhci, "Set TR Deq already pending\n");
+ xhci_warn(xhci, "Set TR Deq already pending, don't submit for %pad\n",
+  &addr);
  return -EBUSY;
  }

  /* This function gets called from contexts where it cannot sleep */
  cmd = xhci_alloc_command(xhci, false, GFP_ATOMIC);
  if (!cmd) {
- xhci_warn(xhci, "Can't alloc Set TR Deq cmd\n");
+ xhci_warn(xhci, "Can't alloc Set TR Deq cmd %pad\n", &addr);
  return -ENOMEM;
  }

- /*
- * Move dequeue to the beginning of next td, or to enqueue if ring is
- * empty. Avoid moving dequeue to a link trb (empty ring) as it causes
- * issues on some hosts. In that case advance the enqueue to next segment
- * before moving dequeue to it
- */
-
- if (list_empty(&ring->td_list)) {
- if (trb_is_link(ring->enqueue))
- inc_enq_past_link(xhci, ring, 0);
- ep->queued_deq_seg = ring->enq_seg;
- ep->queued_deq_ptr = ring->enqueue;
- new_cycle = ring->cycle_state;
- } else {
- td = list_first_entry(&ring->td_list, struct xhci_td, td_list);
- ep->queued_deq_seg = td->start_seg;
- ep->queued_deq_ptr = td->start_trb;
- new_cycle = le32_to_cpu(td->start_trb->generic.field[3]) & TRB_CYCLE;
- }
-
- addr = xhci_trb_virt_to_dma(ep->queued_deq_seg, ep->queued_deq_ptr);
- if (addr == 0) {
- xhci_warn(xhci, "Can't find new dequeue dma of seg %p, ptr %p\n",
-  ep->queued_deq_seg, ep->queued_deq_ptr);
- ret = -EINVAL;
- goto err_out;
- }
-
  if (stream_id)
  trb_sct = SCT_FOR_TRB(SCT_PRI_TR);
  ret = queue_command(xhci, cmd,
  lower_32_bits(addr) | trb_sct | new_cycle,
  upper_32_bits(addr),
- STREAM_ID_FOR_TRB(stream_id), SLOT_ID_FOR_TRB(ep->vdev->slot_id) |
- EP_INDEX_FOR_TRB(ep->ep_index) | TRB_TYPE(TRB_SET_DEQ), false);
- if (ret < 0)
- goto err_out;
+ STREAM_ID_FOR_TRB(stream_id), SLOT_ID_FOR_TRB(slot_id) |
+ EP_INDEX_FOR_TRB(ep_index) | TRB_TYPE(TRB_SET_DEQ), false);
+ if (ret < 0) {
+ xhci_free_command(xhci, cmd);
+ return ret;
+ }
+ ep->queued_deq_seg = new_seg;
+ ep->queued_deq_ptr = new_deq;

  xhci_dbg_trace(xhci, trace_xhci_dbg_cancel_urb,
        "Set TR Deq ptr 0x%llx, cycle %u\n", addr, new_cycle);

- /*
- * Stop the TD queueing code from ringing the doorbell until this
- * command completes. The HC won't set the dequeue pointer if the ring
- * is running, and ringing the doorbell starts the ring.
+ /* Stop the TD queueing code from ringing the doorbell until
+ * this command completes.  The HC won't set the dequeue pointer
+ * if the ring is running, and ringing the doorbell starts the
+ * ring running.
  */
  ep->ep_state |= SET_DEQ_PENDING;
  xhci_ring_cmd_db(xhci);
-
  return 0;
-
-err_out:
- xhci_free_command(xhci, cmd);
- ep->queued_deq_seg = NULL;
- ep->queued_deq_ptr = NULL;
-
- return ret;
 }

 /* flip_cycle means flip the cycle bit of all but the first and last TRB.
@@ -1097,6 +1109,7 @@
  struct xhci_td *cached_td = NULL;
  struct xhci_ring *ring;
  u64 hw_deq;
+ unsigned int slot_id = ep->vdev->slot_id;
  int err;

  /*
@@ -1178,8 +1191,9 @@
  if (!cached_td)
  return 0;

- err = xhci_move_deq_to_next_td(xhci, ep, cached_td->urb->stream_id);
-
+ err = xhci_move_dequeue_past_td(xhci, slot_id, ep->ep_index,
+ cached_td->urb->stream_id,
+ cached_td);
  if (err) {
  /* Failed to move past cached td, just set cached TDs to no-op */
  list_for_each_entry_safe(td, tmp_td, &ep->cancelled_td_list,
cancelled_td_list) {
