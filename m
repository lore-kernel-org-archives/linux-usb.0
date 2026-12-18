Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603704;
	b=KjMJlFPU3AzTOxDglAbb7wM3t7ZBKyDbO+b87BX5Z8eWLOKGaKsBDHoXWK3FWvRZonJZ
	 Z4oP1jaB/ugcWyLuNpj7KPbH8sm6snWz1Sp06nEF5CCDrqCIPzhiTo03DFh2e3Wcqlr+p
	 7PG/eV1PWcWl5hjXtdAUGzsiSBuiEE03JlzA4hqAB0+8BWkl3VemOCQ7Hgu2n9y/VpcgJ
	 qndscdPdGr66cvfUrf6Cgn3VNsoC+Kc7RS/pgwiQl1+a72Fxt84ZsX2rjbG+irId6RP7B
	 DbnOAU+I8D53mPn/uQtCdOHdmFYU/IkLkpwxSP4Nos+zPDd5S5hKRDKv1A/FFHm7CDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rUrjmVo2lBes9CxGT3Nwx1IhUQ+JcTFkWjIsUSrQZLQ=;
	b=bVfyOI45/DUt+xT+K5nr4UFgpysG6EELeAkJoBTLOfFpGNzNYkk6hHCFbGPIxn2tZ3UU
	 R3d3zjv0ubM+bXfw9ZJZFLM2cgcbRq8VswFOzE9MSkzXPyQDYKhZtOPeTRUD5OH7dhBU2
	 s8Sbuar4jm+KHEDusb2wkpan0f1hgVU688N72cdEkadFg2Kc/EqCJ0fci7SWRShXg+XXb
	 upOO9gTds1216QSqo1iT6QA4hrJYR02e6kw8vrOW/zV0RSi2h/LNtTkP5ubN8803JUplb
	 54PeTxDiWxvblK/5HD3o1cXbOJXyeT/hndjD3U0qGisX5cbgFweCcUB7KQ4ZdmlTlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FKVN4oQd;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D545606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D545606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FKVN4oQd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603704; x=1829139704;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rUrjmVo2lBes9CxGT3Nwx1IhUQ+JcTFkWjIsUSrQZLQ=;
  b=FKVN4oQdKDwBguDzE3x87GnK5phno9Ucfwnx7fCO3UyIpvX++mqb6pJI
   FJzCmeRiOM0OBsqhxP8a9xD0fpoUU3c0Wd0Yn5rEvb0UAJJdWaY/z4xFg
   bF8c6EzsOKSlPHWjSHBGKXkm+RU+9I1i7EmirbTcyBHooXErjY5xYyz/p
   JR572fYMCXz+wpvTCrqIeuXwB98JnU98Tag0a94AoTYllAOAVHNRBdcNv
   U0K1LEeLVEdcxMMyDjXSMzT23jZBudN5tOZLphm9wl6n4+eves80GBqv8
   ffQMh1Y0MHYQTJgQ0m9liP756YidrjLdOKJTOeNhxyN7yPlj4nlL1Dyis
   w==;
X-CSE-ConnectionGUID: YgJpoNH1RSmxQIVnw1i6Vg==
X-CSE-MsgGUID: V2PKgMr/TQ+oPeghvBRPFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773126"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773126"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:44 -0800
X-CSE-ConnectionGUID: Nu8ZchWgQ4WDmuKvtQMMXQ==
X-CSE-MsgGUID: AgfW1k4CTvWqx81yfug5Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767108"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:43 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 7/7] xhci: sideband: add xhci_sideband_start_endpoint()
Date: Fri, 18 Dec 2026 16:21:21 +0200
Message-ID: <20261218142122.512612-8-mathias.nyman@linux.intel.com>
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

From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

A client driving endpoints over the audio sideband can stop them with
xhci_sideband_stop_endpoint(), but has no way to start them again: a
stopped endpoint only returns to the running state when its doorbell is
rung, and nothing rings it for an endpoint the sideband owns. A stream
which is stopped and then started again without its endpoints being
reconfigured in between, like one recovering from an xrun, stays
stalled.

Add xhci_sideband_start_endpoint(), which rings the doorbell of an
endpoint the sideband owns.

[mn: use sideband_to_ep(), return -ENODEV instead of -EINVAL if it fails]

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-sideband.c  | 36 +++++++++++++++++++++++++++++++
 include/linux/usb/xhci-sideband.h |  3 +++
 2 files changed, 39 insertions(+)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 52b4cf52afa0..0cbf05bbd07c 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -817,6 +817,42 @@ xhci_sideband_stop_endpoint(struct xhci_sideband *sb,
 }
 EXPORT_SYMBOL_GPL(xhci_sideband_stop_endpoint);
 
+/**
+ * xhci_sideband_start_endpoint - restart a sideband endpoint
+ * @sb: sideband instance for this usb device
+ * @host_ep: usb host endpoint
+ *
+ * Rings the doorbell of an endpoint stopped with xhci_sideband_stop_endpoint(),
+ * which is what moves a stopped endpoint back to the running state. Ringing
+ * the doorbell of a running endpoint does nothing.
+ *
+ * Return: 0 on success, negative error otherwise.
+ */
+int
+xhci_sideband_start_endpoint(struct xhci_sideband *sb,
+			     struct usb_host_endpoint *host_ep)
+{
+	struct xhci_virt_ep *ep;
+	unsigned int ep_index;
+
+	/* the same locking as stopping the endpoint: sb->eps[] is sb->mutex's */
+	guard(mutex)(&sb->mutex);
+
+	ep_index = xhci_get_endpoint_index(&host_ep->desc);
+
+	guard(spinlock_irqsave)(&sb->xhci->lock);
+
+	/* validate that xhci didn't free or reallocate vdev and its endpoint */
+	ep = sideband_to_ep(sb, ep_index);
+	if (!ep || ep->sideband != sb)
+		return -ENODEV;
+
+	xhci_ring_ep_doorbell(sb->xhci, sb->udev->slot_id, ep_index, 0);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xhci_sideband_start_endpoint);
+
 /**
  * xhci_sideband_get_endpoint_buffer - gets the endpoint transfer buffer address
  * @sb: sideband instance for this usb device
diff --git a/include/linux/usb/xhci-sideband.h b/include/linux/usb/xhci-sideband.h
index 6ad43324a899..4ec441b5628e 100644
--- a/include/linux/usb/xhci-sideband.h
+++ b/include/linux/usb/xhci-sideband.h
@@ -112,6 +112,9 @@ xhci_sideband_remove_endpoint(struct xhci_sideband *sb,
 int
 xhci_sideband_stop_endpoint(struct xhci_sideband *sb,
 			    struct usb_host_endpoint *host_ep);
+int
+xhci_sideband_start_endpoint(struct xhci_sideband *sb,
+			     struct usb_host_endpoint *host_ep);
 struct sg_table *
 xhci_sideband_get_endpoint_buffer(struct xhci_sideband *sb,
 				  struct usb_host_endpoint *host_ep);
-- 
2.43.0

