Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005600;
	b=FFBCqbA6T5LhqAKoCuLAoXYIfFf2aYZ3aW7HnmFOn1h96HyBVqnb5cq5XFNTcUPK4Vtr
	 rkNDdaWBU3X9xeSUUl8iRiipYETu0L2URfzJE7K1SjiEJ4E9Z8P5skRkSbOJe2nkTJzZZ
	 BrPPahUaLwF8UJEROjVz+XqdqWc6nKRJ0lJUPKQXqkbS2XzPaqpqdhMc3KuVvCbbQDOKv
	 rSepk8Y4MJ18zI5UwsP+jmKf9p4Y3Zku3xI+T/RfQApISn2xVsLc9TcD8ErDzO5mQDlUq
	 /uIYsInU2qkcJz/9TpFwi2kRTGO5S3c2PnHwNCQT8rR0vI6h3UKd9YMkz0vmlu7R2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WZ8oYnn34YOh2Uibj+WBDMPgqKb2KaOTZ+/euxwWk2Q=;
	b=ezNaw5xdtDqwF1sYuB1F6mnVDDwKdE9CoaXZrZWK+djFxxBTTjhpRFGlnXlE4EwnbKSM
	 Bm1OLp1fp+QmAr5xw2lwS4yVX8MupsRO+6b3Fn85t6GiocTTucftNgEKOa3li7+GIxKHi
	 kfwl5JZXm9kZ5GnHSAvIOELgVnd4aCyG52KytOWUODYIn6IQoC8HwpDMvP0GZSXoGcVVs
	 CBpzd5c48ELuHAgjdrg1K/JAB57dbOrJd3W4k+G0l6+lQdM3W6jChz4+w6ht4IHZ7j1VM
	 pYiF+njtWVVactlp3sjBoMCWQcBDGbjCLanWGYezU6P8kS0MUF9uv8WNbFDbrKWbKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVBf5HEB;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704BE606A32F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVBf5HEB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005600; x=1828541600;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RUhC9R/T/LzNsZtukHwiVtFUPEVzZejE2zi2tOZdORU=;
  b=iVBf5HEBZz8Mujdyxs6mUcp8aBxsGBkSBPlfExYucQ9GoQfBs3nEJnV0
   o/4jsTJ10RTkvF7PcP6ex36nRLn3n4RvXnV16intDVyRRSL/fQJzw/TLs
   YVzXtJyJpCwLU0RUcgD4kqq/INRa6MUwTievNU3bLVFDfpvxr+TEIa9Ko
   ohgb8pqYMe/59uGkXK5k5g6cG3QDnijsDtqDp4uDSOvqUPDqjX/PnuIo6
   7eJjWKzOWd+9kYr7cxKEfKlwv5F7KZdaJhSVE3fIGcS6tefb5YmuUjBp8
   8GMp0scrGjm3h6Iaut6VrxH+P4ztHNgG15e0Gr5ghihrd+zLuGPDj3Pn8
   w==;
X-CSE-ConnectionGUID: ByCzAZ9fTUyIG07DywuwLA==
X-CSE-MsgGUID: pK2VKbldR+K3AuUr2mfEjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787226"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787226"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:20 -0800
X-CSE-ConnectionGUID: Bcdn+f6vSH2evel2QiqeBQ==
X-CSE-MsgGUID: OtvhBcgQTdaBw5QJwT5Ojw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699612"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:18 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Niklas Neronin <niklas.neronin@linux.intel.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 12/12] usb: xhci: simplify xhci_get_input_control_ctx()
Date: Fri, 11 Dec 2026 18:08:54 +0200
Message-ID: <20261211160854.1094953-13-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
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

From: Niklas Neronin <niklas.neronin@linux.intel.com>

xhci_get_input_control_ctx() returns NULL if the container context is not
an input context, so every caller carries its own error handling for that
case.

That case cannot happen at runtime. A container's type is set once at
allocation by xhci_alloc_container_ctx() and never changes. Every context
passed to this helper is a 'virt_dev' or command 'in_ctx', which is always
allocated as XHCI_CTX_TYPE_INPUT. A wrong type can only come from a driver
bug, not from hardware or user input.

Replace the NULL return with WARN_ON_ONCE() so that misuse produces a
backtrace pointing at the bad caller, and remove the error handling from
all callers.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-mem.c  |  7 +---
 drivers/usb/host/xhci-ring.c |  6 +--
 drivers/usb/host/xhci.c      | 79 +-----------------------------------
 3 files changed, 5 insertions(+), 87 deletions(-)

diff --git a/drivers/usb/host/xhci-mem.c b/drivers/usb/host/xhci-mem.c
index e2c03b645f18..87ff02f202b7 100644
--- a/drivers/usb/host/xhci-mem.c
+++ b/drivers/usb/host/xhci-mem.c
@@ -512,12 +512,9 @@ void xhci_free_port_bw_ctx(struct xhci_hcd *xhci,
 	kfree(ctx);
 }
 
-struct xhci_input_control_ctx *xhci_get_input_control_ctx(
-					      struct xhci_container_ctx *ctx)
+struct xhci_input_control_ctx *xhci_get_input_control_ctx(struct xhci_container_ctx *ctx)
 {
-	if (ctx->type != XHCI_CTX_TYPE_INPUT)
-		return NULL;
-
+	WARN_ON_ONCE(ctx->type != XHCI_CTX_TYPE_INPUT);
 	return (struct xhci_input_control_ctx *)ctx->bytes;
 }
 
diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index dfc89a480ec0..6c4f4bcd1149 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -1700,12 +1700,8 @@ static void xhci_handle_cmd_config_ep(struct xhci_hcd *xhci, int slot_id)
 	virt_dev = xhci->devs[slot_id];
 	if (!virt_dev)
 		return;
-	ctrl_ctx = xhci_get_input_control_ctx(virt_dev->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "Could not get input context, bad type.\n");
-		return;
-	}
 
+	ctrl_ctx = xhci_get_input_control_ctx(virt_dev->in_ctx);
 	add_flags = le32_to_cpu(ctrl_ctx->add_flags);
 
 	/* Input ctx add_flags are the endpoint index plus one */
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 787f2525529d..6a2716de0f1b 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1590,12 +1590,7 @@ static int xhci_check_ep0_maxpacket(struct xhci_hcd *xhci, struct xhci_virt_devi
 
 		command->in_ctx = vdev->in_ctx;
 		ctrl_ctx = xhci_get_input_control_ctx(command->in_ctx);
-		if (!ctrl_ctx) {
-			xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-					__func__);
-			ret = -ENOMEM;
-			break;
-		}
+
 		/* Set up the modified control endpoint 0 */
 		xhci_endpoint_copy(xhci, vdev->in_ctx, vdev->out_ctx, 0);
 
@@ -1942,12 +1937,6 @@ int xhci_drop_endpoint(struct usb_hcd *hcd, struct usb_device *udev,
 	in_ctx = xhci->devs[udev->slot_id]->in_ctx;
 	out_ctx = xhci->devs[udev->slot_id]->out_ctx;
 	ctrl_ctx = xhci_get_input_control_ctx(in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return 0;
-	}
-
 	ep_index = xhci_get_endpoint_index(&ep->desc);
 	ep_ctx = xhci_get_ep_ctx(xhci, out_ctx, ep_index);
 	/* If the HC already knows the endpoint is disabled,
@@ -2032,11 +2021,6 @@ int xhci_add_endpoint(struct usb_hcd *hcd, struct usb_device *udev,
 	virt_dev = xhci->devs[udev->slot_id];
 	in_ctx = virt_dev->in_ctx;
 	ctrl_ctx = xhci_get_input_control_ctx(in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return 0;
-	}
 
 	ep_index = xhci_get_endpoint_index(&ep->desc);
 	/* If this endpoint is already in use, and the upper layers are trying
@@ -2104,11 +2088,6 @@ static void xhci_zero_in_ctx(struct xhci_hcd *xhci, struct xhci_virt_device *vir
 	int i;
 
 	ctrl_ctx = xhci_get_input_control_ctx(virt_dev->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return;
-	}
 
 	/* When a device's add flag and drop flag are zero, any subsequent
 	 * configure endpoint command will leave that endpoint's state
@@ -2822,11 +2801,6 @@ static int xhci_reserve_bandwidth(struct xhci_hcd *xhci,
 		old_active_eps = virt_dev->tt_info->active_eps;
 
 	ctrl_ctx = xhci_get_input_control_ctx(in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return -ENOMEM;
-	}
 
 	for (i = 0; i < 31; i++) {
 		if (!EP_IS_ADDED(ctrl_ctx, i) && !EP_IS_DROPPED(ctrl_ctx, i))
@@ -2939,12 +2913,6 @@ static int xhci_configure_endpoint(struct xhci_hcd *xhci,
 	virt_dev = xhci->devs[udev->slot_id];
 
 	ctrl_ctx = xhci_get_input_control_ctx(command->in_ctx);
-	if (!ctrl_ctx) {
-		spin_unlock_irqrestore(&xhci->lock, flags);
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return -ENOMEM;
-	}
 
 	if ((xhci->quirks & XHCI_EP_LIMIT_QUIRK) &&
 			xhci_reserve_host_resources(xhci, ctrl_ctx)) {
@@ -3064,12 +3032,6 @@ int xhci_check_bandwidth(struct usb_hcd *hcd, struct usb_device *udev)
 
 	/* See section 4.6.6 - A0 = 1; A1 = D0 = D1 = 0 */
 	ctrl_ctx = xhci_get_input_control_ctx(command->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		ret = -ENOMEM;
-		goto command_cleanup;
-	}
 	ctrl_ctx->add_flags |= cpu_to_le32(SLOT_FLAG);
 	ctrl_ctx->add_flags &= cpu_to_le32(~EP0_FLAG);
 	ctrl_ctx->drop_flags &= cpu_to_le32(~(SLOT_FLAG | EP0_FLAG));
@@ -3379,13 +3341,6 @@ static void xhci_endpoint_reset(struct usb_hcd *hcd,
 
 	/* config ep command clears toggle if add and drop ep flags are set */
 	ctrl_ctx = xhci_get_input_control_ctx(cfg_cmd->in_ctx);
-	if (!ctrl_ctx) {
-		spin_unlock_irqrestore(&xhci->lock, flags);
-		xhci_free_command(xhci, cfg_cmd);
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		goto cleanup;
-	}
 
 	xhci_setup_input_ctx_for_config_ep(xhci, cfg_cmd->in_ctx, vdev->out_ctx,
 					   ctrl_ctx, ep_flag, ep_flag);
@@ -3608,12 +3563,6 @@ static int xhci_alloc_streams(struct usb_hcd *hcd, struct usb_device *udev,
 		return -ENOMEM;
 
 	ctrl_ctx = xhci_get_input_control_ctx(config_cmd->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		xhci_free_command(xhci, config_cmd);
-		return -ENOMEM;
-	}
 
 	/* Check to make sure all endpoints are not already configured for
 	 * streams.  While we're at it, find the maximum number of streams that
@@ -3770,12 +3719,6 @@ static int xhci_free_streams(struct usb_hcd *hcd, struct usb_device *udev,
 	ep_index = xhci_get_endpoint_index(&eps[0]->desc);
 	command = vdev->eps[ep_index].stream_info->free_streams_command;
 	ctrl_ctx = xhci_get_input_control_ctx(command->in_ctx);
-	if (!ctrl_ctx) {
-		spin_unlock_irqrestore(&xhci->lock, flags);
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return -EINVAL;
-	}
 
 	for (i = 0; i < num_eps; i++) {
 		struct xhci_ep_ctx *ep_ctx;
@@ -4353,12 +4296,7 @@ static int xhci_setup_device(struct usb_hcd *hcd, struct usb_device *udev,
 
 	slot_ctx = xhci_get_slot_ctx(xhci, virt_dev->in_ctx);
 	ctrl_ctx = xhci_get_input_control_ctx(virt_dev->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		ret = -EINVAL;
-		goto out;
-	}
+
 	/*
 	 * If this is the first Set Address since device plug-in or
 	 * virt_device realloaction after a resume with an xHCI power loss,
@@ -4539,13 +4477,6 @@ static int __maybe_unused xhci_change_max_exit_latency(struct xhci_hcd *xhci,
 
 	/* Attempt to issue an Evaluate Context command to change the MEL. */
 	ctrl_ctx = xhci_get_input_control_ctx(command->in_ctx);
-	if (!ctrl_ctx) {
-		spin_unlock_irqrestore(&xhci->lock, flags);
-		xhci_free_command(xhci, command);
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		return -ENOMEM;
-	}
 
 	xhci_slot_copy(xhci, command->in_ctx, virt_dev->out_ctx);
 	spin_unlock_irqrestore(&xhci->lock, flags);
@@ -5286,12 +5217,6 @@ int xhci_update_hub_device(struct usb_hcd *hcd, struct usb_device *hdev,
 		return -ENOMEM;
 
 	ctrl_ctx = xhci_get_input_control_ctx(config_cmd->in_ctx);
-	if (!ctrl_ctx) {
-		xhci_warn(xhci, "%s: Could not get input context, bad type.\n",
-				__func__);
-		xhci_free_command(xhci, config_cmd);
-		return -ENOMEM;
-	}
 
 	spin_lock_irqsave(&xhci->lock, flags);
 	if (hdev->speed == USB_SPEED_HIGH &&
-- 
2.43.0

