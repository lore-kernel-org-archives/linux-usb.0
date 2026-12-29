Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533626;
	b=gXm/wr5HXwtumqCMEQaVWhE7WTsxZDFpbn/offvhac1tOfF53vpF0w5vOYrla7CQwM65
	 CTbg2l5Ea/af02WKL72mNVcLx/EHyK1AwdGwZuThWqw91ZOFgayMtbvWvzo+3EQroXj94
	 n/WwCXTb/E1Ehuq5WNLkyQyQQzugDAfvx12yE8sShoqE1MJYqrORZTPwCR30qaRsiIPLj
	 7hSF8Z9MBHJUC3E0j5Q9yYwKcXgK8uffGIuEOpqavoc+X8SlOpY4mr40e3v0Mt5ufsN5/
	 J0aCw013zU0sZRoJ24CY5zLHqlalxGaeQ+7z73XzqVQsnNn3Gk/Tx8cbo6ehB+hTV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=Ia8ewOCsMyY22JMowu6i62VnuZXdcyqWAx4ArVO5x08=;
	b=jDQVUFXcbwMYLirRlMu139IvcMT5hawTF4EEnrAO21FrJg+OfsWCMZqvkjnZ9lpCY4+f
	 8lpUifEk0wyp9DFq1yh8z5Xm1I1rHCzMLl1hoOXtR1tZq9mAhf0XzbhOr11nOy/KfUGSW
	 73jtTAyHDoraUlfv+o/vLQLPGqzU/CvbcJjmo4SChN7Lf37nHseUt2o4oiBwDZ1TteDWh
	 s445yBxRgm4Cx7ksXc9rEpOhK2qnkHT0N0QWnYcjBxhjwzVn3WP4+MZvhxg0PKNJM+wS/
	 UfugCh8iRtU0TI8xCbETziNar8gSbInnMdYlhUbmaamth1nKWHBswezSEOQnZUEi5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qtsSTjb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712B1606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 08:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qtsSTjb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3823176f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 00:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533625; x=1799138425; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ia8ewOCsMyY22JMowu6i62VnuZXdcyqWAx4ArVO5x08=;
        b=0qtsSTjbaCSxRBsBhlTDCKdPfajFq83Stu1GKUytNPsPPKYBp8kAbUL2DJW8agj5/+
         bu/+Ai4HTUOA3t7Tqh1VtL20qd5NYrgwXZf+B1JBg1vBTFxF4ak73h1ZUPtScxf0RfA0
         L3gsbfZMHCVDXpCPu+UWd9sHFF+8DB2eg3Ien0ObuTUnd803xkqgdxsheni/769gYmfO
         q/xPnfkBjQG4ByKAUY4AMw4MAZ2Su3VmxuPfRgp6szeu3PwNhgcZalWH6wiWFLieKBz5
         TuyzUrbemijBm15GdDbHWrSDGDUZ48WNxJdCH2YPJ21nHrSFoNu7l/KrmUg55NeqZbqr
         wyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533625; x=1799138425;
        h=content-type:mime-version:references:in-reply-to:message-id:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ia8ewOCsMyY22JMowu6i62VnuZXdcyqWAx4ArVO5x08=;
        b=p0pjvxMJdW2+jZ37tHRjURQZpumgRM3MQ2XlFLUObqbn6D/X15RFm1FYnNbbRKe1Lq
         2ZaFv9Cx9BSO0OROG85GtR5pT2ujQpWO5vT+wJaAQrVvHGnE41fkZyLV4FZ/u+ijTmme
         4BwNTFsD2yca+Ggpug0WEE+8/gM0tNtJF8C2tGk0CDESb1y5cUvemeV3fOp8NTyhmnPi
         2r90oe/rp7i0otjFn+EGN+TN7PPe0NgyF4vbEHlxi68ke8PwOi4714H56YLaybrufZ+V
         H5rfjbcSSG9Q8cI89IkfrObq4iRuDoB2XtSpmByw77fKqHUXldJJ/8CoHNDsDUY+YKhV
         rAUA==
X-Gm-Message-State: AB4q+uED+UYDUmQrqfAc7fsIMz413FZnPTqemyBMHZTr3SKlYCbjMT5a
	ToZrFAZ1JJXntcqa8cb8rL3HxL/8YPGNaSfOrGead/0WKd0yl7lO82XO
X-Gm-Gg: AZFdTZeXP7O6OzEngksm2czAFPmGYRfqx5brU/n4AZJAH2g7kNgXwBzVcKcMuJFA9nt
	/VbByHLvoIk0shTk2etBtQa8Xx/MF5wheVvIQYck9/8YdratxCWMHrUkCQQkU+pb5ZEEtPeD3ek
	05qWrU/sao5OfMWSIevY1amX6FXhsQ9V73jolQr7SEpFFosIR2bRpvu6if/4B0QBc8YuvtbMUnc
	i9gcpEcs4sjE53P/5QrAr2VPiHnRSQ4ccNcgWodjStyR1Ie+aid4sV4W3q/Qk1ZsLqZcY1Fk8YJ
	HThpPjcR5Q1I1MiuzXpN7xlHg4v7UigUJpXzkGsDozNno5PgLBI6mY2ddy/GOHjWOx5VaxR8hWw
	es6udQqkGHArBMboFt9OFBbdTS5h39wX7pYEY4l9KHKbXty1TkdyYnKUaG0sKtkxTx6R6/cUpfE
	gR1mKXY0EgvesHolOvwT/kLttGJOppiP5RARUPzkJhMwiAIkiLpkJxv8jIedoF5qxbxFVuLiFy6
	utAOASLvKRLnK94kNh6aG5WVkyK21LG8hYRZ3f16TRy9msYMcbsmB/bTbRpj2jSH1EOQRWKXGZl
	fn2YaLRwCG7e5SEA9wclhSHyHZfP+dSjsBaM6eGbe8yN53yb6BNhYqLjuws8kPI=
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr415344295e9.15.1798533624669;
        Tue, 29 Dec 2026 00:40:24 -0800 (PST)
Received: from foxbook (bff176.neoplus.adsl.tpnet.pl. [83.28.43.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm42902912f8f.51.2026.12.29.00.40.23
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 29 Dec 2026 00:40:24 -0800 (PST)
Date: Tue, 29 Dec 2026 09:42:15 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: El le <seraph353@gmail.com>
Cc: linux-usb@vger.kernel.org, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: xhci: PROM21 ep0 control-transfer timeouts after dequeue rework
Message-ID: <20261229094215.11544b29.michal.pecio@gmail.com>
In-Reply-To: <CAK2_H_L2OiYRhcO6G8wqK89YMvqYM4ifJv6R6pQS-AA8hmT4pA@mail.gmail.com>
References: <CAK2_H_L2OiYRhcO6G8wqK89YMvqYM4ifJv6R6pQS-AA8hmT4pA@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/Ce6h5aR5z0_VuKnNYneiKqq"

--MP_/Ce6h5aR5z0_VuKnNYneiKqq
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, 29 Dec 2026 03:08:20 +0000, El le wrote: 
> reporting a mainline xHCI regression affecting AMD Promontory-21
> (PROM21) controllers, isolated to a single commit and confirmed by
> reverting that commit on affected hardware. The commit is from the
> v7.3-cycle cancel/dequeue rework; reverting it eliminates the problem
> completely.
> [...]
> In the v7.2->v7.3 rework, xhci_move_dequeue_past_td() was replaced by
> xhci_move_deq_to_next_td() (commit
> 7c0c31c66a7f9daace156bac427aafb2f4bbb5fc, "xhci: move dequeue to next
> valid td instead of past cancelled one"). The old code located the
> hardware's actual stop position via xhci_get_hw_deq() and moved the
> dequeue forward from there; the new code points the dequeue at the
> software td_list head (or the enqueue pointer on an empty ring)
> without validating against the hardware position. The commit message
> itself notes it resurrects a previously-rejected simplification over a
> "potential, somewhat theoretical issue of moving dequeue backwards".

Hi,

This shouldn't be possible, it looks like a HW bug or a problem really
caused by something else. Could you apply the attached patch on v7.4,
disconnect other not essential USB devices to reduce log noise,
reproduce the issue again and send resulting dmesg?

Regards,
Michal

--MP_/Ce6h5aR5z0_VuKnNYneiKqq
Content-Type: text/x-patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=xhci-epinfo74.patch

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index fe9972177b88..1b2762d8673a 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -429,6 +429,8 @@ static unsigned int xhci_ring_expansion_needed(struct xhci_hcd *xhci, struct xhc
 /* Ring the host controller doorbell after placing a command on the ring */
 void xhci_ring_cmd_db(struct xhci_hcd *xhci)
 {
+	xhci_ep_info(xhci, 0, -1, "xhci_ring_cmd_db cmd_ring_state %d\n", xhci->cmd_ring_state);
+
 	if (!(xhci->cmd_ring_state & CMD_RING_STATE_RUNNING))
 		return;
 
@@ -571,6 +573,10 @@ void xhci_ring_ep_doorbell(struct xhci_hcd *xhci,
 			EP_CLEARING_TT | EP_DROP_PENDING))
 		return;
 
+	struct xhci_ep_ctx *ep_ctx = xhci_get_ep_ctx(xhci, xhci->devs[slot_id]->out_ctx, ep_index);
+	if (!ep_index || GET_EP_CTX_STATE(READ_ONCE(ep_ctx)) != EP_STATE_RUNNING)
+		xhci_ep_info(xhci, slot_id, ep_index, "ring_ep_doorbell stream %d\n", stream_id);
+
 	trace_xhci_ring_ep_doorbell(slot_id, DB_VALUE(ep_index, stream_id));
 
 	writel(DB_VALUE(ep_index, stream_id), db_addr);
@@ -751,6 +757,8 @@ static int xhci_move_deq_to_next_td(struct xhci_hcd *xhci,
 
 	if (stream_id)
 		trb_sct = SCT_FOR_TRB(SCT_PRI_TR);
+	xhci_ep_info(xhci, ep->vdev->slot_id, ep->ep_index, "queue_set_tr_deq stream %d addr %.8llx\n",
+			stream_id, (u64) addr);
 	ret = queue_command(xhci, cmd,
 		lower_32_bits(addr) | trb_sct | new_cycle,
 		upper_32_bits(addr),
@@ -1287,8 +1295,6 @@ static void xhci_handle_cmd_stop_ep(struct xhci_hcd *xhci, int slot_id,
 			 * If the halt happened before Stop Endpoint failed, its transfer event
 			 * should have already been handled and Reset Endpoint should be pending.
 			 */
-			if (ep->ep_state & EP_HALTED)
-				goto reset_done;
 
 			if (ep->ep_state & EP_HAS_STREAMS) {
 				reset_type = EP_SOFT_RESET;
@@ -1298,6 +1304,12 @@ static void xhci_handle_cmd_stop_ep(struct xhci_hcd *xhci, int slot_id,
 				if (td)
 					td->status = -EPROTO;
 			}
+			xhci_ep_info(xhci, slot_id, ep_index, "handle_cmd_stop_ep stalled TD found %d handled %d\n",
+					!!td, !!(ep->ep_state & EP_HALTED));
+
+			if (ep->ep_state & EP_HALTED)
+				goto reset_done;
+
 			/* reset ep, reset handler cleans up cancelled tds */
 			err = xhci_handle_halted_endpoint(xhci, ep, td, reset_type);
 			xhci_dbg(xhci, "Stop ep completion resetting ep, status %d\n", err);
@@ -1917,6 +1929,10 @@ static void handle_cmd_completion(struct xhci_hcd *xhci,
 	}
 
 	cmd_type = TRB_FIELD_TO_TYPE(le32_to_cpu(cmd_trb->generic.field[3]));
+	int ep_index = TRB_TO_EP_INDEX(le32_to_cpu(cmd_trb->generic.field[3]));
+	xhci_ep_info(xhci, slot_id, ep_index, "handle_cmd_completion cmd_type %d comp_code %d\n",
+			cmd_type, cmd_comp_code);
+
 	switch (cmd_type) {
 	case TRB_ENABLE_SLOT:
 		xhci_handle_cmd_enable_slot(slot_id, cmd, cmd_comp_code);
@@ -2105,6 +2121,7 @@ static void handle_port_status(struct xhci_hcd *xhci, union xhci_trb *event)
 	portsc = xhci_portsc_readl(port);
 	pls = portsc & PORT_PLS_MASK;
 
+	xhci_ep_info(xhci, 0, -1, "handle_port_status port %d portsc %08x\n", port_id, portsc);
 	xhci_dbg(xhci, "Port change event, %d-%d, id %d, portsc: 0x%x\n",
 		 hcd->self.busnum, hcd_portnum + 1, port_id, portsc);
 
@@ -2714,6 +2731,10 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 	trb_comp_code = GET_COMP_CODE(le32_to_cpu(event->transfer_len));
 	ep_trb_dma = le64_to_cpu(event->buffer);
 
+	if (!ep_index || trb_comp_code != COMP_SUCCESS && trb_comp_code != COMP_SHORT_PACKET)
+		xhci_ep_info(xhci, slot_id, ep_index, "handle_tx_event comp_code %d trb_dma %.8llx\n",
+				trb_comp_code, (u64) ep_trb_dma);
+
 	ep = xhci_get_virt_ep(xhci, slot_id, ep_index);
 	if (!ep) {
 		xhci_err(xhci, "ERROR Invalid Transfer event\n");
@@ -2736,6 +2757,18 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 	/* find the transfer trb this events points to */
 	ep_trb = xhci_dma_to_trb(ep_ring->deq_seg, ep_trb_dma, NULL);
 
+	if (!ep_index || trb_comp_code != COMP_SUCCESS && trb_comp_code != COMP_SHORT_PACKET) {
+		u32 remaining, ep_trb_len;
+
+		remaining = EVENT_TRB_LEN(le32_to_cpu(event->transfer_len));
+		ep_trb_len = ep_trb ?
+				TRB_LEN(le32_to_cpu(ep_trb->generic.field[2])) :
+				~0;
+
+		xhci_ep_info(xhci, slot_id, ep_index, "handle_tx_event stream_id %d trb_len %u resid %d\n",
+				ep_ring->stream_id, ep_trb_len, remaining);
+	}
+
 	/* Look for common error cases */
 	switch (trb_comp_code) {
 	/* Skip codes that require special handling depending on
@@ -4450,6 +4483,18 @@ static int queue_command(struct xhci_hcd *xhci, struct xhci_command *cmd,
 int xhci_queue_slot_control(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 trb_type, u32 slot_id)
 {
+	char *type = "wtf";
+
+	switch (trb_type) {
+	case TRB_ENABLE_SLOT:
+		type = "enable";
+		break;
+	case TRB_DISABLE_SLOT:
+		type = "disable";
+		break;
+	}
+	xhci_ep_info(xhci, slot_id, -1, "queue_%s_slot\n", type);
+
 	return queue_command(xhci, cmd, 0, 0, 0,
 			TRB_TYPE(trb_type) | SLOT_ID_FOR_TRB(slot_id), false);
 }
@@ -4458,6 +4503,9 @@ int xhci_queue_slot_control(struct xhci_hcd *xhci, struct xhci_command *cmd,
 int xhci_queue_address_device(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		dma_addr_t in_ctx_ptr, u32 slot_id, enum xhci_setup_dev setup)
 {
+	xhci_ep_info(xhci, slot_id, -1, "queue_address_device bsr %d\n",
+			setup == SETUP_CONTEXT_ONLY);
+
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
 			TRB_TYPE(TRB_ADDR_DEV) | SLOT_ID_FOR_TRB(slot_id)
@@ -4474,6 +4522,8 @@ int xhci_queue_vendor_command(struct xhci_hcd *xhci, struct xhci_command *cmd,
 int xhci_queue_reset_device(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 slot_id)
 {
+	xhci_ep_info(xhci, slot_id, -1, "queue_reset_device\n");
+
 	return queue_command(xhci, cmd, 0, 0, 0,
 			TRB_TYPE(TRB_RESET_DEV) | SLOT_ID_FOR_TRB(slot_id),
 			false);
@@ -4484,6 +4534,8 @@ int xhci_queue_configure_endpoint(struct xhci_hcd *xhci,
 		struct xhci_command *cmd, dma_addr_t in_ctx_ptr,
 		u32 slot_id, bool command_must_succeed)
 {
+	xhci_ep_info(xhci, slot_id, -1, "queue_configure_endpoint in_ctx %.8llx\n", (u64) in_ctx_ptr);
+
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
 			TRB_TYPE(TRB_CONFIG_EP) | SLOT_ID_FOR_TRB(slot_id),
@@ -4505,6 +4557,8 @@ int xhci_queue_get_port_bw(struct xhci_hcd *xhci,
 int xhci_queue_evaluate_context(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		dma_addr_t in_ctx_ptr, u32 slot_id, bool command_must_succeed)
 {
+	xhci_ep_info(xhci, slot_id, -1, "queue_evaluate_context in_ctx %.8llx\n", (u64) in_ctx_ptr);
+
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
 			TRB_TYPE(TRB_EVAL_CONTEXT) | SLOT_ID_FOR_TRB(slot_id),
@@ -4523,6 +4577,8 @@ int xhci_queue_stop_endpoint(struct xhci_hcd *xhci, struct xhci_command *cmd,
 	u32 type = TRB_TYPE(TRB_STOP_RING);
 	u32 trb_suspend = SUSPEND_PORT_FOR_TRB(suspend);
 
+	xhci_ep_info(xhci, slot_id, ep_index, "queue_stop_endpoint suspend %d\n", suspend);
+
 	return queue_command(xhci, cmd, 0, 0, 0,
 			trb_slot_id | trb_ep_index | type | trb_suspend, false);
 }
@@ -4535,6 +4591,9 @@ int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
 	u32 trb_ep_index = EP_INDEX_FOR_TRB(ep_index);
 	u32 type = TRB_TYPE(TRB_RESET_EP);
 
+	xhci_ep_info(xhci, slot_id, ep_index, "queue_reset_endpoint tsp %d\n",
+			reset_type == EP_SOFT_RESET);
+
 	if (reset_type == EP_SOFT_RESET)
 		type |= TRB_TSP;
 
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 0cd408d10d0f..215348d0d6a5 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1865,6 +1865,9 @@ static int xhci_urb_dequeue(struct usb_hcd *hcd, struct urb *urb, int status)
 
 	for (; i < urb_priv->num_tds; i++) {
 		td = &urb_priv->td[i];
+		xhci_ep_info(xhci, urb->dev->slot_id, ep_index, "xhci_urb_dequeue cancel TD at %.8llx stream %d\n",
+				(u64) xhci_trb_virt_to_dma(urb_priv->td[i].start_seg, urb_priv->td[i].start_trb),
+				urb->stream_id);
 		/* TD can already be on cancelled list if ep halted on it */
 		if (list_empty(&td->cancelled_td_list)) {
 			td->cancel_status = TD_DIRTY;
@@ -1981,6 +1984,7 @@ int xhci_drop_endpoint(struct usb_hcd *hcd, struct usb_device *udev,
 	u32 drop_flag;
 	u32 new_add_flags, new_drop_flags;
 	int ret;
+	int td_num = -1;
 
 	ret = xhci_check_args(hcd, udev, ep, 1, true, __func__);
 	if (ret <= 0)
@@ -2007,7 +2011,13 @@ int xhci_drop_endpoint(struct usb_hcd *hcd, struct usb_device *udev,
 	}
 
 	ep_index = xhci_get_endpoint_index(&ep->desc);
+	struct xhci_virt_ep *vep = &xhci->devs[udev->slot_id]->eps[ep_index];
+	if (vep && vep->ring)
+		td_num = list_count_nodes(&vep->ring->td_list);
 	ep_ctx = xhci_get_ep_ctx(xhci, out_ctx, ep_index);
+	xhci_ep_info(xhci, udev->slot_id, ep_index, "xhci_drop_endpoint ctx_state %d td_num %d\n",
+			GET_EP_CTX_STATE(ep_ctx), td_num);
+
 	/* If the HC already knows the endpoint is disabled,
 	 * or the HCD has noted it is disabled, ignore this request
 	 */
@@ -2099,6 +2109,8 @@ int xhci_add_endpoint(struct usb_hcd *hcd, struct usb_device *udev,
 	}
 
 	ep_index = xhci_get_endpoint_index(&ep->desc);
+	xhci_ep_info(xhci, udev->slot_id, ep_index, "xhci_add_endpoint\n");
+
 	/* If this endpoint is already in use, and the upper layers are trying
 	 * to add it again without dropping it, reject the addition.
 	 */
@@ -3376,6 +3388,8 @@ static void xhci_endpoint_reset(struct usb_hcd *hcd,
 
 	ep = &vdev->eps[ep_index];
 
+	xhci_ep_info(xhci, udev->slot_id, ep_index, "xhci_endpoint_reset\n");
+
 	/* Bail out if toggle is already being cleared by a endpoint reset */
 	spin_lock_irqsave(&xhci->lock, flags);
 	if (ep->ep_state & EP_HARD_CLEAR_TOGGLE) {
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 20bd72fa9f00..e02f39e1053e 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1747,6 +1747,36 @@ static inline bool xhci_has_one_roothub(struct xhci_hcd *xhci)
 #define xhci_info(xhci, fmt, args...) \
 	dev_info(xhci_to_hcd(xhci)->self.controller , fmt , ## args)
 
+#define xhci_ep_info(xhci, slot_id, ep_index, fmt, args...)				\
+	do {										\
+		int _slot_id = slot_id;							\
+		int _ep_index = ep_index;						\
+		int ep_state = 0xfff;							\
+		int ctx_state = 0xf;							\
+		u64 ep_deq = 0xffffffff;						\
+		u64 ctx_deq = 0xffffffff;						\
+		u64 ep_enq = 0xffffffff;						\
+		if (_slot_id > 0 && _slot_id <= xhci->max_slots &&			\
+				_ep_index >= 0 && _ep_index < 32 &&			\
+				xhci->devs[_slot_id]) {					\
+			struct xhci_virt_device *vdev = xhci->devs[_slot_id];		\
+			struct xhci_virt_ep *ep = vdev->eps + _ep_index;		\
+			struct xhci_ep_ctx *ep_ctx =					\
+				xhci_get_ep_ctx(xhci, vdev->out_ctx, _ep_index);	\
+			if (ep->ring) {							\
+				ep_deq = xhci_trb_virt_to_dma(ep->ring->deq_seg,	\
+								ep->ring->dequeue);	\
+				ep_enq = xhci_trb_virt_to_dma(ep->ring->enq_seg,	\
+								ep->ring->enqueue);	\
+			}								\
+			ep_state = ep->ep_state;					\
+			ctx_state = GET_EP_CTX_STATE(READ_ONCE(ep_ctx));		\
+			ctx_deq = le64_to_cpu(READ_ONCE(ep_ctx->deq));			\
+		}									\
+		xhci_info(xhci, "%d/%d (%.3x/%x) [%.8llx/%.8llx/%.8llx] " fmt,		\
+				_slot_id, _ep_index, ep_state, ctx_state,		\
+				ep_deq, ctx_deq, ep_enq, ## args);			\
+	} while (0);
 /*
  * Registers should always be accessed with double word or quad word accesses.
  *

--MP_/Ce6h5aR5z0_VuKnNYneiKqq--
