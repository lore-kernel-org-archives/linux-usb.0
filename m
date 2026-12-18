Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603699;
	b=grZNPMeQaSTMbWlyO68gaxWkQXPtnU7gCE0/9GBLyMuefITbFbnqSwExQzl2qVYQo11a
	 La5IyN9M04cpOKV1IVSD9nVOGxRpJ0gQ4wYNM+XAeRbv7WdGWjLr5LjiWretx7ucAAloE
	 Wr857EMZtGJGZjmOq4li1djlFMRa02YmnU6FOjycB6dahISt4Vb2rPK/D8OZS2pgeodhB
	 +dMjEKMxC5pYcQ2ekcwq6xJNW2h8wZ+wWn/8oKD64LbYq3kKqtRpPze6f4kqXd9o/ljOF
	 HE97P1/4QI8aPX0zTbD4gCBv6OZtVxdhb2AIJniNj8ZQu8d0tqXMTxAuTz9CGgaLA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GiKI2HwZ9pfY6rE0wPGbHHr97kwVUzIG6Y1tlLkGIJo=;
	b=aDwIfvW+XYWfKiF18wP8N+1g+QaYtGzfWzhbFnrLy8Emkec3oBzKrZfEMy+DzZYxEuju
	 Jg/XGBgcQ1RqAEZQ7dxc+CtU/j6+Nr4kAZoQFsNJFMcQQEihaiyRYpiRvVfjcrsrXvkDz
	 7NB3RA1REHA4T7CtU1mHXNXewpPOgOuFf1go/MhlcpqnbozSVIHjolOYNP4TK17kKsVuE
	 p5/Zy8b9llOfy3zi8N5Mtc7Fp6i8JbbbMseN6EGsD5HSqDVfe7QBNFTjJObLKhiUM4SaD
	 V5l2mx0BrXan8xCLGSQVqzUoXXmj3nRcV9A/VU2PFMLmzrSbeYndTGjDPIwVqHzyA0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuJE4vGM;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF4A606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF4A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuJE4vGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603698; x=1829139698;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GiKI2HwZ9pfY6rE0wPGbHHr97kwVUzIG6Y1tlLkGIJo=;
  b=UuJE4vGMzY8fRTgYiB4Kb3OIus8ZFhSEw087DJqZXHJ0dMnmiYGygIIV
   oGwcoyRAGae2UP9cXgLiZw/CQeQFHoRo5DqMgaI9Pa8DLUqduQLgCu8lf
   f1/NpYcKcBYSMgm6FHXU421GyLLySFs9H4UvfleiDJe2Qsatxj+3H1tlM
   owdYKDoz6mOpXAyZbv0uP+DbSdR7BUDyLh7BWrI/FGhE0gyv0TnlJ+i65
   cOJtNTz9fd3rUaCrm0tBpvRQp0RaKoAv4eIkMOnuMC0JgbGM0Gs5ZcNnP
   B7qRi6dseTcmz0oGtUpADZWCKS6Oq3qMjf/1Btqvhi9nML3Vtkf0BXJi0
   A==;
X-CSE-ConnectionGUID: AZPtqWrwQTiKarKvkc7eug==
X-CSE-MsgGUID: hW8A3CJfQUGA9Er9uzxLrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773117"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773117"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:38 -0800
X-CSE-ConnectionGUID: V4LXFKbMQ2Ct7goGvzz7ng==
X-CSE-MsgGUID: /VdQ9/nnRwym2hkDI9LhEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767093"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:38 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 3/7] xhci: sideband: support registering xHC controlled audio sideband
Date: Fri, 18 Dec 2026 16:21:17 +0200
Message-ID: <20261218142122.512612-4-mathias.nyman@linux.intel.com>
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

Add support for registering standard xHCI Audio Sideband Capability, as
described in xHCI specification section 7.9.
This is the xHC hardware managed audio sideband that can be controlled by
Set and Get Extended Property commands.

Define the type of this xHC hardware controlled audio sideband as
XHCI_SIDEBAND_AUDIO.

Check that xHCI is at least version 1.2 with the GSC support bit (Get/Set
Extended Property Capability) set, and that Get Extended Property reports
that the Audio Sideband Extended Capability is supported.

The capability check is done per sideband type, so the sideband is now
allocated and initialized before the check, and freed if the host is not
capable of the requested type.

Check if the sideband type is XHCI_SIDEBAND_AUDIO or XHCI_SIDEBAND_VENDOR
in code paths where it matters.

Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-sideband.c  | 92 +++++++++++++++++++++++--------
 include/linux/usb/xhci-sideband.h |  2 -
 2 files changed, 69 insertions(+), 25 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 4c62e1f550a5..8c45729f1ba6 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -184,6 +184,49 @@ sideband_stop_endpoint_sync(struct xhci_sideband *sb, unsigned int ep_index,
 	return ret;
 }
 
+static bool
+sideband_host_supports_type(struct xhci_sideband *sb)
+{
+	u32 prop = 0;
+	int ret;
+
+	if (sb->type == XHCI_SIDEBAND_VENDOR)
+		return true;
+
+	/* xHCI 1.2 and later can support GSC bit in hcc_params2 register */
+	if (sb->xhci->hci_version < 0x120 || !(sb->xhci->hcc_params2 & HCC2_GSC))
+		return false;
+
+	ret = xhci_enum_ext_properties(sb->xhci, &prop);
+	if (ret)
+		return false;
+
+	if (sb->type == XHCI_SIDEBAND_AUDIO) {
+		if (!(prop & PROP_ECI_AUDIO))
+			return false;
+
+		return true;
+	}
+
+	return false;
+}
+
+/* Caller must hold sb->mutex */
+static int
+__xhci_sideband_remove_endpoint(struct xhci_sideband *sb, unsigned int ep_index)
+{
+	int ret = 0;
+
+	lockdep_assert_held(&sb->mutex);
+
+	if (sb->type == XHCI_SIDEBAND_VENDOR)
+		ret = sideband_stop_endpoint_sync(sb, ep_index, true);
+
+	sb->eps[ep_index] = NULL;
+
+	return ret;
+}
+
 /* Caller must hold sb->mutex */
 static void
 __xhci_sideband_remove_interrupter(struct xhci_sideband *sb)
@@ -251,6 +294,9 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 	if (sb->eps[ep_index])
 		return -EBUSY;
 
+	if (sb->type == XHCI_SIDEBAND_AUDIO)
+		return -EINVAL;
+
 	/*
 	 * Note, we don't know the DMA mask of the audio DSP device, if its
 	 * smaller than for xhci it won't be able to access the endpoint ring
@@ -296,16 +342,12 @@ xhci_sideband_remove_endpoint(struct xhci_sideband *sb,
 			      struct usb_host_endpoint *host_ep)
 {
 	unsigned int ep_index;
-	int ret;
 
 	guard(mutex)(&sb->mutex);
 
 	ep_index = xhci_get_endpoint_index(&host_ep->desc);
 
-	ret = sideband_stop_endpoint_sync(sb, ep_index, true);
-	sb->eps[ep_index] = NULL;
-
-	return ret;
+	return __xhci_sideband_remove_endpoint(sb, ep_index);
 }
 EXPORT_SYMBOL_GPL(xhci_sideband_remove_endpoint);
 
@@ -503,12 +545,8 @@ xhci_sideband_register(struct usb_interface *intf, enum xhci_sideband_type type,
 	struct xhci_virt_device *vdev;
 	struct xhci_sideband *sb;
 
-	/*
-	 * Make sure the usb device is connected to a xhci controller.  Fail
-	 * registration if the type is anything other than  XHCI_SIDEBAND_VENDOR,
-	 * as this is the only type that is currently supported by xhci-sideband.
-	 */
-	if (!udev->slot_id || type != XHCI_SIDEBAND_VENDOR)
+	/* Make sure the usb device is connected to a xhci controller. */
+	if (!udev->slot_id)
 		return NULL;
 
 	sb = kzalloc_node(sizeof(*sb), GFP_KERNEL, dev_to_node(hcd->self.sysdev));
@@ -516,28 +554,33 @@ xhci_sideband_register(struct usb_interface *intf, enum xhci_sideband_type type,
 		return NULL;
 
 	mutex_init(&sb->mutex);
+	sb->type = type;
+	sb->xhci = xhci;
+	sb->udev = udev;
+	sb->intf = intf;
+	sb->notify_client = notify_client;
+
+	if (!sideband_host_supports_type(sb)) {
+		dev_info(&udev->dev, "xHCI host not sideband capable\n");
+		kfree(sb);
+		return NULL;
+	}
 
 	/* check this device isn't already controlled via sideband */
-	spin_lock_irq(&xhci->lock);
+	guard(spinlock_irqsave)(&xhci->lock);
 
 	vdev = xhci->devs[udev->slot_id];
 
 	if (!vdev || vdev->sideband) {
 		xhci_warn(xhci, "XHCI sideband for slot %d already in use\n",
 			  udev->slot_id);
-		spin_unlock_irq(&xhci->lock);
 		kfree(sb);
 		return NULL;
 	}
 
-	sb->xhci = xhci;
-	sb->udev = udev;
-	sb->intf = intf;
-	sb->type = type;
-	sb->notify_client = notify_client;
 	vdev->sideband = sb;
 
-	spin_unlock_irq(&xhci->lock);
+	dev_dbg(&udev->dev, "sideband registered\n");
 
 	return sb;
 }
@@ -557,6 +600,7 @@ void
 xhci_sideband_unregister(struct xhci_sideband *sb)
 {
 	struct xhci_virt_device *vdev;
+	struct usb_device *udev;
 	struct xhci_hcd *xhci;
 	int i;
 
@@ -564,15 +608,15 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
 		return;
 
 	xhci = sb->xhci;
+	udev = sb->udev;
 
 	mutex_lock(&sb->mutex);
 
 	for (i = 0; i < EP_CTX_PER_DEV; i++) {
-		if (sb->eps[i]) {
-			sideband_stop_endpoint_sync(sb, i, true);
-			sb->eps[i] = NULL;
-		}
+		if (sb->eps[i])
+			__xhci_sideband_remove_endpoint(sb, i);
 	}
+
 	__xhci_sideband_remove_interrupter(sb);
 
 	spin_lock_irq(&xhci->lock);
@@ -585,6 +629,8 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
 
 	mutex_unlock(&sb->mutex);
 
+	dev_dbg(&udev->dev, "sideband unregistered\n");
+
 	kfree(sb);
 }
 EXPORT_SYMBOL_GPL(xhci_sideband_unregister);
diff --git a/include/linux/usb/xhci-sideband.h b/include/linux/usb/xhci-sideband.h
index 2d153cb57831..882eee901886 100644
--- a/include/linux/usb/xhci-sideband.h
+++ b/include/linux/usb/xhci-sideband.h
@@ -46,8 +46,6 @@ struct xhci_sideband_event {
  * @mutex: mutex for sideband operations
  * @intf: USB sideband client interface
  * @notify_client: callback for xHCI sideband sequences
- *
- * FIXME usb device accessed via sideband Keeping track of sideband accessed usb devices.
  */
 struct xhci_sideband {
 	struct xhci_hcd                 *xhci;
-- 
2.43.0

