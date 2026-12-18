Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603703;
	b=JM2zE130hpPp7DKII8C4HY16rbP5cRZKc3NWy58HvPg6BHbUVKmoKQ75QEmCU/9cpg4t
	 P7wlRxxsgJcTQ8pyKwBESSInssw+swQanz+SESJ1DJ4676P9Q+CzdMtorm6rVqRxTDyjU
	 7ULmU4vwgGIGP8ZLQd68Oz9qeANVgI9uex9zsnS/KbGvxBV5sFW2kCEuZW4E8awk73VqZ
	 fHuZGigcQv58/HOfIhQy/uqKoHQgL24aZGpABVklXY1BKw5mTPvrAG8wzix8d4FHb1u3E
	 ++W5CL0/yY21lHkR3jj0myGbbV1Y3JdZYV+1jpVHSuYeYuUm3ZVHDZcOXneiWQwz23g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603703;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bWaGYRbPu3b1XEEPlZKV6+Ywaa5N86qlgVJ99wZg1ng=;
	b=EWL02yZgmqoKQuBB+TfRo0v1FxjcOVouahvdtvXhRPhJCc45BAFrSRpxQgga3ewWYWvn
	 1yzCu1bPpZ58xaimK39oxUXl46bl7YO5PnQg4tICV+tdHbwPpGAlMKOjXISo7/695jsWB
	 ebLL6FGWK4RRukl87nsmpLyBcS34QhMS0+BLwJndrL0GH8FLV3GBJFhSdPx8ukvszizjt
	 rXxKpmLtArG+LGYCgKdXWFtI0UFKpqHXKrzG0W90ET79Jm5umzus+5MwVAcAOITLdwWGB
	 DNLZxUu15KLgU34jneFRNZzx4GC6vIzUy3E+0zxjzV4VpUsDmlF7b/BcBqy17SBok/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9SHFVSu;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D86606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1D86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9SHFVSu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603702; x=1829139702;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bWaGYRbPu3b1XEEPlZKV6+Ywaa5N86qlgVJ99wZg1ng=;
  b=P9SHFVSuMqhHzMJdkoWwUf8ppYBTMeByRPF276wvKeTniNy3chq9CtJa
   4rxDlGvoPX1lia2ap7fXGnpm4fDRJZG23hHFYMSujvrGJ24+FcQoc6z1C
   VmoHShxduWftJCH0Mc8oq/ewjf1oTbu7saG0oIHq9w7Yl4Na5CUmcklJP
   g+hvsS1WlmpH7DrskDUDg7bnFw5SresRYab9FLRBldWFdNm2IwgrKO8iy
   j49kGSnCD/JLSnmW+cu3mJjN7SPZf6HTNbiu8hiG2cOmJexvP/7u2VxHI
   SjxVn0d01w2DvKXnxM5H8EJbw/7bH3ncJgvoFitOFZm+osxd1QgU0VBWH
   Q==;
X-CSE-ConnectionGUID: P3at5HFNS1Kmff/VzN75Qg==
X-CSE-MsgGUID: dQphXRB6SlezV0nCB2AdyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773123"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773123"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:42 -0800
X-CSE-ConnectionGUID: /pdgrzfXRIik4+Xyh7fvIQ==
X-CSE-MsgGUID: 67Q3Zx1jR1yHAkT7nAlzlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767104"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:42 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 6/7] xhci: sideband: add endpoint property query to sideband API
Date: Fri, 18 Dec 2026 16:21:20 +0200
Message-ID: <20261218142122.512612-7-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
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

An XHCI_SIDEBAND_AUDIO sideband user, such as an audio DSP that streams
data for an offloaded endpoint directly with the xHC, needs to know
which xHC, USB device and xHC resource the endpoint maps to before it
can set up the data path.

Add xhci_sideband_get_ep_properties() to provide this. It returns:
 - the PCI bus, device and function of the xHC
 - the slot ID of the USB device
 - the resource ID reserved for the endpoint with
   xhci_sideband_alloc_resource_id()

If a resource ID is reserved, the function also queries the xHC with a
Get Extended Property command, subtype Get Endpoint Properties
(xHCI 7.9.1.2), and returns the root hub port, the resource ID used by
the xHC, the port speed, and whether the endpoint is behind a TT.
Comparing the xHC resource ID with the reserved one shows whether the
endpoint has been handed over to the sideband.

Get Endpoint Properties refers to a device slot, so the virt device is
checked, and the slot ID read, under the same xhci->lock that queues
the command.

Tested with Intel USB Audio Offload Link (UAOL), where the audio DSP
uses these properties to set up streaming for an offloaded USB audio
endpoint.

Partially based on work by Peter Ujfalusi.

Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-sideband.c  | 90 +++++++++++++++++++++++++++++++
 include/linux/usb/xhci-sideband.h | 37 +++++++++++++
 2 files changed, 127 insertions(+)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 29e4e5517904..52b4cf52afa0 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -10,6 +10,7 @@
 
 #include <linux/usb/xhci-sideband.h>
 #include <linux/dma-direct.h>
+#include <linux/pci.h>
 
 #include "xhci.h"
 
@@ -156,6 +157,7 @@ sideband_supported_subtype(struct xhci_sideband *sb, u32 eci, u32 subtype)
 
 		switch (subtype) {
 		case PROP_SUBTYPE_GET_RES:
+		case PROP_SUBTYPE_GET_EP_PROP:
 			return true;
 		}
 	}
@@ -181,6 +183,15 @@ sideband_submit_get_ext_property(struct xhci_sideband *sb, u32 ep_id, u32 eci,
 
 	spin_lock_irqsave(&sb->xhci->lock, flags);
 
+	/* validate vdev for commands that refer to a slot */
+	if (subtype == PROP_SUBTYPE_GET_EP_PROP) {
+		if (!sideband_to_vdev(sb)) {
+			ret = -ENODEV;
+			goto err_unlock;
+		}
+		slot_id = sb->udev->slot_id;
+	}
+
 	ret = xhci_queue_get_ext_property(sb->xhci, cmd, slot_id, ep_id,
 					  eci, subtype);
 	if (ret)
@@ -457,6 +468,85 @@ __xhci_sideband_remove_interrupter(struct xhci_sideband *sb)
 
 /* sideband api functions */
 
+/**
+ * xhci_sideband_get_ep_properties - query xHC properties for an endpoint
+ * @sb: sideband instance for this usb device
+ * @host_ep: usb host endpoint
+ * @properties: returned properties.
+ *
+ * Return: 0 on success, negative error otherwise
+ */
+int
+xhci_sideband_get_ep_properties(struct xhci_sideband *sb,
+				struct usb_host_endpoint *host_ep,
+				struct xhci_sideband_ep_properties *properties)
+{
+	struct xhci_extprop_ep_ctx *ctx;
+	struct xhci_command *cmd;
+	unsigned int ep_index;
+	struct device *dev;
+	u32 ep_id;
+	int ret = 0;
+
+	if (!sideband_endpoint_belongs(sb, host_ep))
+		return -EINVAL;
+
+	if (sb->type != XHCI_SIDEBAND_AUDIO || !properties)
+		return -EINVAL;
+
+	guard(mutex)(&sb->mutex);
+
+	memset(properties, 0, sizeof(*properties));
+	ep_index = xhci_get_endpoint_index(&host_ep->desc);
+	dev = xhci_to_hcd(sb->xhci)->self.sysdev;
+	ep_id = ep_index + 1;
+
+	/* get the PCI B:D:F data of parent xHC */
+	if (dev_is_pci(dev)) {
+		struct pci_dev *pdev = to_pci_dev(dev);
+
+		properties->bus = pdev->bus->number;
+		properties->device = PCI_SLOT(pdev->devfn);
+		properties->function = PCI_FUNC(pdev->devfn);
+	}
+
+	scoped_guard(spinlock_irqsave, &sb->xhci->lock) {
+		/* vdev and its slot must still belong to this sideband */
+		if (!sideband_to_vdev(sb))
+			return -ENODEV;
+		properties->slot_id = sb->udev->slot_id;
+	}
+
+	properties->reserved_res_id = sb->eps_res_id[ep_index];
+
+	/* no resource id set for endpoint, don't query ep property */
+	if (properties->reserved_res_id == 0)
+		return 0;
+
+	cmd = sideband_submit_get_ext_property(sb, ep_id, PROP_ECI_AUDIO,
+					       PROP_SUBTYPE_GET_EP_PROP);
+	if (IS_ERR(cmd))
+		return PTR_ERR(cmd);
+
+	wait_for_completion(cmd->completion);
+
+	if (cmd->status == COMP_SUCCESS) {
+		ctx = (struct xhci_extprop_ep_ctx *)cmd->in_ctx->bytes;
+
+		properties->rh_port = XHCI_EXTPROP_EP_RH_PORT(ctx);
+		properties->res_id = XHCI_EXTPROP_EP_RES_ID(ctx);
+		properties->port_speed = XHCI_EXTPROP_EP_PORT_SPEED(ctx);
+		properties->tt = XHCI_EXTPROP_EP_TT(ctx);
+	} else {
+		ret = -EIO;
+	}
+
+	xhci_free_command(sb->xhci, cmd);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(xhci_sideband_get_ep_properties);
+
 /**
  * xhci_sideband_alloc_resource_id - reserve a resource id to offload an endpoint
  * @sb: sideband instance for this usb device
diff --git a/include/linux/usb/xhci-sideband.h b/include/linux/usb/xhci-sideband.h
index 82b3ee10197c..6ad43324a899 100644
--- a/include/linux/usb/xhci-sideband.h
+++ b/include/linux/usb/xhci-sideband.h
@@ -36,6 +36,39 @@ struct xhci_sideband_event {
 	void *evt_data;
 };
 
+/**
+ * struct xhci_sideband_ep_properties - controller properties of an endpoint.
+ * @bus: PCI bus number if xHCI is on a PCI bus
+ * @device: PCI device number if xHCI is on a PCI bus
+ * @function: PCI function number if xHCI is on a PCI bus
+ * @slot_id: xHCI slot_id of the usb device this endpoint is part of
+ * @reserved_res_id: driver reserved resource number for this endpoint
+ * @rh_port: root hub port number
+ * @res_id: xHCI sideband resource number in use by offloaded endpoint
+ * @port_speed: PORTSC protocol speed ID
+ * @tt: endpoint is behind a USB 2.0 transaction translator
+ *
+ * reserved_res_id is set after calling xhci_sideband_alloc_resource_id(),
+ * res_id is set after offloading the endpoint when xhci_sideband_add_endpoint()
+ * is called, and should match reserved_res_id at that point.
+ */
+struct xhci_sideband_ep_properties {
+	/* PCI bus, device and function */
+	u8 bus;
+	u8 device;
+	u8 function;
+
+	/* xHCI usb device slot_id */
+	int slot_id;
+	u8 reserved_res_id;
+
+	/* Properties queried with Get Endpoint Properties Command */
+	u8 rh_port;
+	u8 res_id;
+	u8 port_speed;
+	bool tt;
+};
+
 /**
  * struct xhci_sideband - representation of a sideband accessed usb device.
  * @xhci: The xhci host controller the usb device is connected to
@@ -106,6 +139,10 @@ xhci_sideband_alloc_resource_id(struct xhci_sideband *sb,
 int
 xhci_sideband_free_resource_id(struct xhci_sideband *sb,
 			       unsigned int res_id);
+int
+xhci_sideband_get_ep_properties(struct xhci_sideband *sb,
+				struct usb_host_endpoint *host_ep,
+				struct xhci_sideband_ep_properties *properties);
 
 #if IS_ENABLED(CONFIG_USB_XHCI_SIDEBAND)
 void xhci_sideband_notify_ep_ring_free(struct xhci_sideband *sb,
-- 
2.43.0

