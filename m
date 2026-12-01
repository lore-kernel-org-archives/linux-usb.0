Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154130;
	b=NLQB7jnUgv3tUOurCnzQ6UPAscSRHJX9ZAz7EaeMk3kOPwwanQFVnFIdniJ94rp9PPJ7
	 bzi7XEpdTvPewn6jx0Cen+tPTUZSp0myswj2nyHaJErDGfkNwlsnbIwiBKh5PxMR/3cvn
	 I7QGwkDd5qqCOec/Tt6A5Zcp0u22u7swAlwwCvItScepJlHXukeUUWo+5iVi3z/qS3LeV
	 1geqjO5ZkkHZzqkUOaCSRnYP9KQTFNCOWmZN/hGIX0GTcWR/U6/IaeYYZJLhhffu8SNPf
	 cXJOLC78c0nt45X3tShHT5wI3JO+5XdlI0TDo0anSlvBs9nU9P3B1XjohEQowHgw9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154130;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ssWFkqoMV5ySN5YIzKtx+uhM8Vv4/AF7qTklS+YJW0E=;
	b=cZr+g9gB83NfUOfTK928fYMa6TonN2joLwrTTpPlbNpyb0YDPT8Nd81FEQl9bgnzwpkz
	 Qy+HSBbePl+acUtdd7KpnmrYSmn8I6ap5CuzPOT7DDEuOoS9Pi8n2zWXfLlnCX7XbSK+u
	 j5Vr2zAno7gay679DlyKQINpjQagUUIlanzEAn6pxWKrWuEZ6S/aKC9kqnfqhrGoEJ+5n
	 5xWupuyyCpB5uMCiaJN1+B0koyB8C6hbo5424rluCRq/Laoh+u9C340sxT9MtfNRDr8LQ
	 5VLhQOgZl6aPUaJhd0/QEc+5NunZ9c8RT8NHzTdvq7k3RPlKFlvb1lh1aFvyKMefYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzgziQWP;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1B3606A682
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C1B3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzgziQWP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796154130; x=1827690130;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ssWFkqoMV5ySN5YIzKtx+uhM8Vv4/AF7qTklS+YJW0E=;
  b=UzgziQWP+DNB44Jinx4WxkVKnR0OgJWvDsVH1K0Oqea+a3vKTIlSF/VN
   qkghe+zT04MK0yrY/L0sQu4aYNS9hWozSEHjrW6OiPy+FPsxLucXME3aC
   w9fmajX5/k8gVlWhfsPsa3CcDnMXdfQTkNtXCxpxxP1Pr03xx6HB1ecqZ
   THjlk5G0RYiScmDoO2l2saLnJ4ao+koDSIvMvKlUW3ivdO0Bo/tupdRmC
   ZqEgf3SnJuKFLlJhVfo2kbsVTxMTHj29McHFmMc7tuc8aQXndq9vU6VNh
   EwRCPzIbDG0nhZBzxgu9YYxM3S0ThO+gTJpLQgSocql/0/N3rM8nPO7pE
   Q==;
X-CSE-ConnectionGUID: IJFWUhgNS7CbWaOkceMGsw==
X-CSE-MsgGUID: SSBh3WkkTSu8R3+J0MD+vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5049051"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5049051"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 11:42:09 -0800
X-CSE-ConnectionGUID: Yt09QHxyRPW3LlDI11sg5A==
X-CSE-MsgGUID: CNCvpPDbS3G/9tgC0RtKtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13702934"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa009.fm.intel.com with ESMTP; 01 Dec 2026 11:42:08 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id 4EE5A99; Tue, 01 Dec 2026 20:42:07 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH 7/7] usb: xhci: remove command ring TRB reservation
Date: Tue,  1 Dec 2026 20:41:34 +0100
Message-ID: <20261201194134.265480-8-niklas.neronin@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The command ring reservation mechanism lets "must succeed" commands use
command ring space that other commands can't. It has two kinds of users:

 * One TRB reserved at init for the Evaluate Context command issued
   when changing Max Exit Latency to disable LPM.
 * One TRB reserved for each allocated stream_info, so that the
   Configure Endpoint command in xhci_free_streams() can always be
   queued.

This dates back to the original command ring implementation. Neither
the original commits nor later changes explain why these commands
specifically need guaranteed ring space.

The command ring has 254 usable TRBs, and commands are normally
completed and removed long before the ring fills up. If the ring does
fill, something else has already gone wrong, such as commands not
completing. In that case, reserving a few TRBs only delays the failure.
Both affected callers already handle a queueing error.

The reservation also costs something: the reserved TRBs are always
excluded from the free space, even when unused. Each stream allocation
takes one more TRB, capped at MAX_RSVD_CMD_TRBS, and further stream
allocations fail once the cap is reached.

Remove the reservation completely. queue_command() now accepts any
command as long as more than one TRB is free. One TRB is always kept
free so that a full ring is not mistaken for an empty one
(enqueue == dequeue). Before, normal commands needed at least
cmd_ring_reserved_trbs + 2 free TRBs, so all commands may now use
slightly more of the ring, and stream allocation no longer fails because
the reservation cap was reached.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-mem.c  | 12 ++-------
 drivers/usb/host/xhci-ring.c | 50 ++++++++++++------------------------
 drivers/usb/host/xhci.c      | 42 +++++++++++-------------------
 drivers/usb/host/xhci.h      | 10 +++-----
 4 files changed, 37 insertions(+), 77 deletions(-)

diff --git a/drivers/usb/host/xhci-mem.c b/drivers/usb/host/xhci-mem.c
index 78eb8358ea29..6300cc0b33c0 100644
--- a/drivers/usb/host/xhci-mem.c
+++ b/drivers/usb/host/xhci-mem.c
@@ -617,16 +617,11 @@ struct xhci_stream_info *xhci_alloc_stream_info(struct xhci_hcd *xhci,
 
 	xhci_dbg(xhci, "Allocating %u streams and %u stream context array entries.\n",
 			num_streams, num_stream_ctxs);
-	if (xhci->cmd_ring_reserved_trbs == MAX_RSVD_CMD_TRBS) {
-		xhci_dbg(xhci, "Command ring has no reserved TRBs available\n");
-		return NULL;
-	}
-	xhci->cmd_ring_reserved_trbs++;
 
 	stream_info = kzalloc_node(sizeof(*stream_info), mem_flags,
 			dev_to_node(dev));
 	if (!stream_info)
-		goto cleanup_trbs;
+		return NULL;
 
 	stream_info->num_streams = num_streams;
 	stream_info->num_stream_ctxs = num_stream_ctxs;
@@ -704,8 +699,6 @@ struct xhci_stream_info *xhci_alloc_stream_info(struct xhci_hcd *xhci,
 	kfree(stream_info->stream_rings);
 cleanup_info:
 	kfree(stream_info);
-cleanup_trbs:
-	xhci->cmd_ring_reserved_trbs--;
 	return NULL;
 }
 /*
@@ -766,7 +759,7 @@ void xhci_free_stream_info(struct xhci_hcd *xhci,
 			stream_info->stream_rings[cur_stream] = NULL;
 		}
 	}
-	xhci->cmd_ring_reserved_trbs--;
+
 	if (stream_info->stream_ctx_array)
 		xhci_free_stream_ctx(xhci,
 				stream_info->num_stream_ctxs,
@@ -1991,7 +1984,6 @@ void xhci_mem_cleanup(struct xhci_hcd *xhci)
 	if (xhci->rh_bw)
 		xhci_rh_bw_cleanup(xhci);
 
-	xhci->cmd_ring_reserved_trbs = 0;
 	xhci->usb2_rhub.num_ports = 0;
 	xhci->usb3_rhub.num_ports = 0;
 	xhci->num_active_eps = 0;
diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 15f7add6efe2..d9d8f95b068d 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -4379,19 +4379,11 @@ int xhci_queue_isoc_tx_prepare(struct xhci_hcd *xhci, gfp_t mem_flags,
 
 /****		Command Ring Operations		****/
 
-/* Generic function for queueing a command TRB on the command ring.
- * Check to make sure there's room on the command ring for one command TRB.
- * Also check that there's room reserved for commands that must not fail.
- * If this is a command that must not fail, meaning command_must_succeed = TRUE,
- * then only check for the number of reserved spots.
- * Don't decrement xhci->cmd_ring_reserved_trbs after we've queued the TRB
- * because the command event handler may want to resubmit a failed command.
- */
+/* Generic function for queueing a command TRB on the command ring. */
 static int queue_command(struct xhci_hcd *xhci, struct xhci_command *cmd,
 			 u32 field1, u32 field2,
-			 u32 field3, u32 field4, bool command_must_succeed)
+			 u32 field3, u32 field4)
 {
-	int reserved_trbs = xhci->cmd_ring_reserved_trbs;
 	struct usb_hcd *hcd = xhci_to_hcd(xhci);
 
 	if ((xhci->xhc_state & XHCI_STATE_DYING) ||
@@ -4406,13 +4398,9 @@ static int queue_command(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		return -ESHUTDOWN;
 	}
 
-	if (!command_must_succeed)
-		reserved_trbs++;
-
-	if (xhci_num_trbs_free(xhci->cmd_ring) <= reserved_trbs) {
+	/* Keep 1 TRB free so a full ring is not mistaken for an empty one */
+	if (xhci_num_trbs_free(xhci->cmd_ring) <= 1) {
 		xhci_err(xhci, "No room for command on command ring\n");
-		if (command_must_succeed)
-			xhci_err(xhci, "Reserved TRB counting for unfailable commands failed.\n");
 		return -ENOMEM;
 	}
 
@@ -4443,7 +4431,7 @@ int xhci_queue_slot_control(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 trb_type, u32 slot_id)
 {
 	return queue_command(xhci, cmd, 0, 0, 0,
-			TRB_TYPE(trb_type) | SLOT_ID_FOR_TRB(slot_id), false);
+			TRB_TYPE(trb_type) | SLOT_ID_FOR_TRB(slot_id));
 }
 
 /* Queue an address device command TRB */
@@ -4453,13 +4441,13 @@ int xhci_queue_address_device(struct xhci_hcd *xhci, struct xhci_command *cmd,
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
 			TRB_TYPE(TRB_ADDR_DEV) | SLOT_ID_FOR_TRB(slot_id)
-			| (setup == SETUP_CONTEXT_ONLY ? TRB_BSR : 0), false);
+			| (setup == SETUP_CONTEXT_ONLY ? TRB_BSR : 0));
 }
 
 int xhci_queue_vendor_command(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 field1, u32 field2, u32 field3, u32 field4)
 {
-	return queue_command(xhci, cmd, field1, field2, field3, field4, false);
+	return queue_command(xhci, cmd, field1, field2, field3, field4);
 }
 
 /* Queue a reset device command TRB */
@@ -4467,40 +4455,36 @@ int xhci_queue_reset_device(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 slot_id)
 {
 	return queue_command(xhci, cmd, 0, 0, 0,
-			TRB_TYPE(TRB_RESET_DEV) | SLOT_ID_FOR_TRB(slot_id),
-			false);
+			TRB_TYPE(TRB_RESET_DEV) | SLOT_ID_FOR_TRB(slot_id));
 }
 
 /* Queue a configure endpoint command TRB */
 int xhci_queue_configure_endpoint(struct xhci_hcd *xhci,
 		struct xhci_command *cmd, dma_addr_t in_ctx_ptr,
-		u32 slot_id, bool command_must_succeed)
+		u32 slot_id)
 {
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
-			TRB_TYPE(TRB_CONFIG_EP) | SLOT_ID_FOR_TRB(slot_id),
-			command_must_succeed);
+			TRB_TYPE(TRB_CONFIG_EP) | SLOT_ID_FOR_TRB(slot_id));
 }
 
 /* Queue a get root hub port bandwidth command TRB */
 int xhci_queue_get_port_bw(struct xhci_hcd *xhci,
 		struct xhci_command *cmd, dma_addr_t in_ctx_ptr,
-		u8 dev_speed, bool command_must_succeed)
+		u8 dev_speed)
 {
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 		upper_32_bits(in_ctx_ptr), 0,
-		TRB_TYPE(TRB_GET_BW) | DEV_SPEED_FOR_TRB(dev_speed),
-		command_must_succeed);
+		TRB_TYPE(TRB_GET_BW) | DEV_SPEED_FOR_TRB(dev_speed));
 }
 
 /* Queue an evaluate context command TRB */
 int xhci_queue_evaluate_context(struct xhci_hcd *xhci, struct xhci_command *cmd,
-		dma_addr_t in_ctx_ptr, u32 slot_id, bool command_must_succeed)
+		dma_addr_t in_ctx_ptr, u32 slot_id)
 {
 	return queue_command(xhci, cmd, lower_32_bits(in_ctx_ptr),
 			upper_32_bits(in_ctx_ptr), 0,
-			TRB_TYPE(TRB_EVAL_CONTEXT) | SLOT_ID_FOR_TRB(slot_id),
-			command_must_succeed);
+			TRB_TYPE(TRB_EVAL_CONTEXT) | SLOT_ID_FOR_TRB(slot_id));
 }
 
 /*
@@ -4516,7 +4500,7 @@ int xhci_queue_stop_endpoint(struct xhci_hcd *xhci, struct xhci_command *cmd,
 	u32 trb_suspend = SUSPEND_PORT_FOR_TRB(suspend);
 
 	return queue_command(xhci, cmd, 0, 0, 0,
-			trb_slot_id | trb_ep_index | type | trb_suspend, false);
+			trb_slot_id | trb_ep_index | type | trb_suspend);
 }
 
 int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
@@ -4531,7 +4515,7 @@ int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		type |= TRB_TSP;
 
 	return queue_command(xhci, cmd, 0, 0, 0,
-			trb_slot_id | trb_ep_index | type, false);
+			trb_slot_id | trb_ep_index | type);
 }
 
 int xhci_queue_set_deq(struct xhci_hcd *xhci, struct xhci_command *cmd, dma_addr_t addr,
@@ -4541,5 +4525,5 @@ int xhci_queue_set_deq(struct xhci_hcd *xhci, struct xhci_command *cmd, dma_addr
 	return queue_command(xhci, cmd, lower_32_bits(addr) | trb_sct | new_cycle,
 			     upper_32_bits(addr), STREAM_ID_FOR_TRB(stream_id),
 			     SLOT_ID_FOR_TRB(slot_id) | EP_INDEX_FOR_TRB(ep_index) |
-			     TRB_TYPE(TRB_SET_DEQ), false);
+			     TRB_TYPE(TRB_SET_DEQ));
 }
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index f419b4246c64..3a4773ca8e97 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -542,12 +542,7 @@ static void xhci_init(struct usb_hcd *hcd)
 
 	/* Initialize the Command ring */
 	xhci_ring_init(xhci, xhci->cmd_ring);
-	/*
-	 * Reserve one command ring TRB for disabling LPM.
-	 * Since the USB core grabs the shared usb_bus bandwidth mutex before
-	 * disabling LPM, we only need to reserve one TRB for all devices.
-	 */
-	xhci->cmd_ring_reserved_trbs = 1;
+
 	/* Set the address in the Command Ring Control register */
 	xhci_set_cmd_ring_deq(xhci);
 
@@ -1188,7 +1183,6 @@ int xhci_resume(struct xhci_hcd *xhci, bool power_lost, bool is_auto_resume)
 		xhci->num_active_eps = 0;
 		xhci_rh_bw_cleanup(xhci);
 
-		xhci->cmd_ring_reserved_trbs = 0;
 		xhci_for_each_ring_seg(xhci->cmd_ring->first_seg, seg)
 			memset(seg->trbs, 0, sizeof(union xhci_trb) * TRBS_PER_SEGMENT);
 
@@ -1536,7 +1530,7 @@ static int xhci_check_args(struct usb_hcd *hcd, struct usb_device *udev,
 }
 
 static int xhci_evaluate_context(struct xhci_hcd *xhci, struct usb_device *udev,
-				 struct xhci_command *command, bool must_succeed);
+				 struct xhci_command *command);
 
 /*
  * Full speed devices may have a max packet size greater than 8 bytes, but the
@@ -1591,7 +1585,7 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
 		ctrl_ctx->add_flags = cpu_to_le32(EP0_FLAG);
 		ctrl_ctx->drop_flags = 0;
 
-		ret = xhci_evaluate_context(xhci, vdev->udev, command, false);
+		ret = xhci_evaluate_context(xhci, vdev->udev, command);
 		/* Clean up the input context for later use by bandwidth functions */
 		ctrl_ctx->add_flags = cpu_to_le32(SLOT_FLAG);
 		break;
@@ -2827,7 +2821,7 @@ int xhci_usb_endpoint_maxp(struct usb_device *udev,
 }
 
 static int xhci_configure_endpoint(struct xhci_hcd *xhci, struct usb_device *udev,
-				   struct xhci_command *command, bool must_succeed)
+				   struct xhci_command *command)
 {
 	int ret;
 	unsigned long flags;
@@ -2872,8 +2866,7 @@ static int xhci_configure_endpoint(struct xhci_hcd *xhci, struct usb_device *ude
 	trace_xhci_configure_endpoint_ctrl_ctx(ctrl_ctx);
 	trace_xhci_configure_endpoint(slot_ctx);
 
-	ret = xhci_queue_configure_endpoint(xhci, command, command->in_ctx->dma,
-					    udev->slot_id, must_succeed);
+	ret = xhci_queue_configure_endpoint(xhci, command, command->in_ctx->dma, udev->slot_id);
 	if (ret < 0) {
 		if ((xhci->quirks & XHCI_EP_LIMIT_QUIRK))
 			xhci_free_host_resources(xhci, ctrl_ctx);
@@ -2939,7 +2932,7 @@ static int xhci_configure_endpoint(struct xhci_hcd *xhci, struct usb_device *ude
 }
 
 static int xhci_evaluate_context(struct xhci_hcd *xhci, struct usb_device *udev,
-				 struct xhci_command *command, bool must_succeed)
+				 struct xhci_command *command)
 {
 	int ret;
 	unsigned long flags;
@@ -2957,8 +2950,7 @@ static int xhci_evaluate_context(struct xhci_hcd *xhci, struct usb_device *udev,
 	trace_xhci_evaluate_context_ctrl_ctx(xhci_get_input_control_ctx(command->in_ctx));
 	trace_xhci_evaluate_context(xhci_get_slot_ctx(xhci, command->in_ctx));
 
-	ret = xhci_queue_evaluate_context(xhci, command, command->in_ctx->dma, udev->slot_id,
-					  must_succeed);
+	ret = xhci_queue_evaluate_context(xhci, command, command->in_ctx->dma, udev->slot_id);
 	if (ret < 0) {
 		spin_unlock_irqrestore(&xhci->lock, flags);
 		return -ENOMEM;
@@ -3086,7 +3078,7 @@ int xhci_check_bandwidth(struct usb_hcd *hcd, struct usb_device *udev)
 		}
 	}
 
-	ret = xhci_configure_endpoint(xhci, udev, command, false);
+	ret = xhci_configure_endpoint(xhci, udev, command);
 	if (ret)
 		/* Callee should call reset_bandwidth() */
 		goto command_cleanup;
@@ -3176,7 +3168,7 @@ int xhci_get_port_bandwidth(struct xhci_hcd *xhci, struct xhci_container_ctx *ct
 	/* get xhci port bandwidth, refer to xhci rev1_2 protocol 4.6.15 */
 	spin_lock_irqsave(&xhci->lock, flags);
 
-	ret = xhci_queue_get_port_bw(xhci, cmd, ctx->dma, dev_speed, 0);
+	ret = xhci_queue_get_port_bw(xhci, cmd, ctx->dma, dev_speed);
 	if (ret) {
 		spin_unlock_irqrestore(&xhci->lock, flags);
 		goto err_out;
@@ -3376,8 +3368,7 @@ static void xhci_endpoint_reset(struct usb_hcd *hcd,
 					   ctrl_ctx, ep_flag, ep_flag);
 	xhci_endpoint_copy(xhci, cfg_cmd->in_ctx, vdev->out_ctx, ep_index);
 
-	err = xhci_queue_configure_endpoint(xhci, cfg_cmd, cfg_cmd->in_ctx->dma,
-				      udev->slot_id, false);
+	err = xhci_queue_configure_endpoint(xhci, cfg_cmd, cfg_cmd->in_ctx->dma, udev->slot_id);
 	if (err < 0) {
 		spin_unlock_irqrestore(&xhci->lock, flags);
 		xhci_free_command(xhci, cfg_cmd);
@@ -3665,7 +3656,7 @@ static int xhci_alloc_streams(struct usb_hcd *hcd, struct usb_device *udev,
 			changed_ep_bitmask, changed_ep_bitmask);
 
 	/* Issue and wait for the configure endpoint command */
-	ret = xhci_configure_endpoint(xhci, udev, config_cmd, false);
+	ret = xhci_configure_endpoint(xhci, udev, config_cmd);
 
 	/* xHC rejected the configure endpoint command for some reason, so we
 	 * leave the old ring intact and free our internal streams data
@@ -3764,10 +3755,7 @@ static int xhci_free_streams(struct usb_hcd *hcd, struct usb_device *udev,
 			changed_ep_bitmask, changed_ep_bitmask);
 	spin_unlock_irqrestore(&xhci->lock, flags);
 
-	/* Issue and wait for the configure endpoint command,
-	 * which must succeed.
-	 */
-	ret = xhci_configure_endpoint(xhci, udev, command, true);
+	ret = xhci_configure_endpoint(xhci, udev, command);
 	xhci_free_command(xhci, command);
 	if (ret < 0) {
 		/* Configure Endpoint failed for some reason, so leave the streams rings intact. */
@@ -4510,7 +4498,7 @@ static int __maybe_unused xhci_change_max_exit_latency(struct xhci_hcd *xhci,
 			"Set up evaluate context for LPM MEL change.");
 
 	/* Issue and wait for the evaluate context command. */
-	ret = xhci_evaluate_context(xhci, udev, command, true);
+	ret = xhci_evaluate_context(xhci, udev, command);
 	if (!ret) {
 		spin_lock_irqsave(&xhci->lock, flags);
 		virt_dev->current_mel = max_exit_latency;
@@ -5277,9 +5265,9 @@ int xhci_update_hub_device(struct usb_hcd *hcd, struct usb_device *hdev,
 	 * evaluate context command.
 	 */
 	if (xhci->hci_version > 0x95)
-		ret = xhci_configure_endpoint(xhci, hdev, config_cmd, false);
+		ret = xhci_configure_endpoint(xhci, hdev, config_cmd);
 	else
-		ret = xhci_evaluate_context(xhci, hdev, config_cmd, false);
+		ret = xhci_evaluate_context(xhci, hdev, config_cmd);
 
 	xhci_free_command(xhci, config_cmd);
 	return ret;
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 7c3cb7f3b0aa..d7f62b0b79f6 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1262,8 +1262,6 @@ static inline const char *xhci_trb_type_string(u8 type)
  * It must also be greater than 16.
  */
 #define TRBS_PER_SEGMENT	256
-/* Allow two commands + a link TRB, along with any reserved command TRBs */
-#define MAX_RSVD_CMD_TRBS	(TRBS_PER_SEGMENT - 3)
 #define TRB_SEGMENT_SIZE	(TRBS_PER_SEGMENT*16)
 #define TRB_SEGMENT_SHIFT	(ilog2(TRB_SEGMENT_SIZE))
 /* TRB buffer pointers can't cross 64KB boundaries */
@@ -1546,7 +1544,6 @@ struct xhci_hcd {
 #define CMD_RING_STATE_ABORTED         BIT(1)
 #define CMD_RING_STATE_STOPPED         BIT(2)
 	struct list_head        cmd_list;
-	unsigned int		cmd_ring_reserved_trbs;
 	struct delayed_work	cmd_timer;
 	struct completion	cmd_ring_stop_completion;
 	struct xhci_command	*current_cmd;
@@ -1937,15 +1934,14 @@ int xhci_queue_intr_tx(struct xhci_hcd *xhci, gfp_t mem_flags, struct urb *urb,
 int xhci_queue_isoc_tx_prepare(struct xhci_hcd *xhci, gfp_t mem_flags,
 		struct urb *urb, int slot_id, unsigned int ep_index);
 int xhci_queue_configure_endpoint(struct xhci_hcd *xhci,
-		struct xhci_command *cmd, dma_addr_t in_ctx_ptr, u32 slot_id,
-		bool command_must_succeed);
+		struct xhci_command *cmd, dma_addr_t in_ctx_ptr, u32 slot_id);
 int xhci_queue_get_port_bw(struct xhci_hcd *xhci,
 		struct xhci_command *cmd, dma_addr_t in_ctx_ptr,
-		u8 dev_speed, bool command_must_succeed);
+		u8 dev_speed);
 int xhci_get_port_bandwidth(struct xhci_hcd *xhci, struct xhci_container_ctx *ctx,
 		u8 dev_speed);
 int xhci_queue_evaluate_context(struct xhci_hcd *xhci, struct xhci_command *cmd,
-		dma_addr_t in_ctx_ptr, u32 slot_id, bool command_must_succeed);
+		dma_addr_t in_ctx_ptr, u32 slot_id);
 int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		int slot_id, unsigned int ep_index,
 		enum xhci_ep_reset_type reset_type);
-- 
2.50.1

