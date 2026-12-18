Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603697;
	b=Nr96ghFHaqcy+D9zowEnsM/q0CEAgX1bn0MwNhJUsv3S+o8jvIZswrvDdWcGEH7LWJCa
	 QcdD9EqTeYoQ60HoR+ntIV3A4l5xvIzVLrn/+nThPqQEF9Pw3JgPtQwSNHoDP7Cj/Uw/d
	 0CjYwmdtLMVXLQkn1VGOxjKshrbzwRkfYeVWmDnP2qIwoJU5TWPqgzSFymw//vCnABWBv
	 jFMx+9EixDmSi/nvf1+uhel5UsMUqef6Ab+CiBzkXZ0oEZJ1gDBPifQxQkysRvkQeaVrH
	 P6LLFpagOhTxou9qQNwsTc2Dh3CduFaBaYITCrPVQB+NmZXK8IkASns1TND+0ixC45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603697;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NnSl+KyuJqDmGSF0lJtipRgqBWDqPd6J7x94hZnpiGM=;
	b=bKeMiq9YSqK4Cri6Lrs+hzN/h5aqO1j5F0gjda+7mS0JakN/ug2G29GUI28lhEU8ZD6i
	 gKOxeHW1aA/rqsxzExYAZ04PVzZ+KM1H/Pv0QjrRJNIwMhvdemVE4bdoUvWwvu6LCavkZ
	 kFUPC8UZIrHQPsudLiWUzZMQS1+UGGf4KaHorazGKD8TX8urywqt8W0NacjKyFQuPnBty
	 nOOakGYjkV8KLl0eoH/+gO/oLGZ5xQfh+eQiPsDRBL9p1X1fAzkSS10dkPwXxi/p0EYaG
	 upaSAziWYBRe8zb1tYmTbpbrSwlAhFOPXkupw377MDiMIPwPZkdGnxHLfT5WkTJ4BPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gB2LasfV;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E56606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E56606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gB2LasfV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603696; x=1829139696;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NnSl+KyuJqDmGSF0lJtipRgqBWDqPd6J7x94hZnpiGM=;
  b=gB2LasfV2MmLLKzhrDwYK8lKVvz4A9SM+eW66PO7uSvTyj0KVbZy7ETV
   L9i3os6V9PPRxM7x7fBziYnE418TZ3kaFUkzt04rhnXgyz4rgPoIOauLH
   zrtt8Sa0Y467Vv7acGomXD3pulB9cH86yd/Zh2aKVjsJQS/GdcOCE0h8D
   39RjEqfwCKxAMEZq7Z1U63v/c6soAeDVn4nQ9drGaZruXBA4DQxtxnMlL
   j8EromhkjBTIu7iqaP8A1M4qbBdQ867v4odOq4aBX99xaZYRUkrz8MQL1
   /CudsJ5Ckj8LOp3unt4ZNo3evfrHiME5HE9nu1bTK3/OXcENY6Sum1Rbz
   w==;
X-CSE-ConnectionGUID: Ly3QHZAUQrOj5+UMkoKl3g==
X-CSE-MsgGUID: TNdBlOSjRligFLsfyk86Dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773109"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773109"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:35 -0800
X-CSE-ConnectionGUID: pii8Q6fWQhWuIrSg2oYQVQ==
X-CSE-MsgGUID: u/CUw6PNTRKFT670WL30SQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767083"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:35 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 1/7] xhci: sideband: check virt device under xhci lock when adding endpoints
Date: Fri, 18 Dec 2026 16:21:15 +0200
Message-ID: <20261218142122.512612-2-mathias.nyman@linux.intel.com>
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

xhci_sideband_add_endpoint() looks up the virt device and endpoint, and
assigns the endpoint to the sideband, without holding the xhci lock.
The xhci driver may free or reallocate the virt device in the middle of
this, for example during xHC reset in resume, reset-resume, or retried
enumeration.

Add a sideband_to_ep() helper, and look up, check and assign the
endpoint while holding xhci->lock.

Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-sideband.c | 51 ++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 6f7712f95033..4c62e1f550a5 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -91,6 +91,25 @@ sideband_to_vdev(struct xhci_sideband *sb)
 	return NULL;
 }
 
+/*
+ * Return the current virt ep of sb->udev at ep_index,
+ * or NULL if vdev was freed or reallocated
+ */
+static struct xhci_virt_ep *
+sideband_to_ep(struct xhci_sideband *sb, unsigned int ep_index)
+{
+	struct xhci_virt_device *vdev;
+
+	lockdep_assert_held(&sb->mutex);
+	lockdep_assert_held(&sb->xhci->lock);
+
+	vdev = sideband_to_vdev(sb);
+	if (!vdev)
+		return NULL;
+
+	return &vdev->eps[ep_index];
+}
+
 /*
  * Synchronous xHCI stop endpoint helper. Issues a stop endpoint command and
  * waits for the command completion before returning. This does not call
@@ -220,21 +239,17 @@ int
 xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 			   struct usb_host_endpoint *host_ep)
 {
-	struct xhci_virt_device *vdev;
 	struct xhci_virt_ep *ep;
 	unsigned int ep_index;
+	unsigned long flags;
+	int ret = 0;
 
 	guard(mutex)(&sb->mutex);
 
-	vdev = sideband_to_vdev(sb);
-	if (!vdev)
-		return -ENODEV;
-
 	ep_index = xhci_get_endpoint_index(&host_ep->desc);
-	ep = &vdev->eps[ep_index];
 
-	if (ep->ep_state & EP_HAS_STREAMS)
-		return -EINVAL;
+	if (sb->eps[ep_index])
+		return -EBUSY;
 
 	/*
 	 * Note, we don't know the DMA mask of the audio DSP device, if its
@@ -244,13 +259,23 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 	 * and let this function add the endpoint and allocate the ring buffer
 	 * with the smallest common DMA mask
 	 */
-	if (sb->eps[ep_index] || ep->sideband)
-		return -EBUSY;
+	spin_lock_irqsave(&sb->xhci->lock, flags);
 
-	ep->sideband = sb;
-	sb->eps[ep_index] = ep;
+	ep = sideband_to_ep(sb, ep_index);
+	if (!ep) {
+		ret = -ENODEV;
+	} else if (ep->sideband) {
+		ret = -EBUSY;
+	} else if (ep->ep_state & EP_HAS_STREAMS) {
+		ret = -EINVAL;
+	} else {
+		ep->sideband = sb;
+		sb->eps[ep_index] = ep;
+	}
 
-	return 0;
+	spin_unlock_irqrestore(&sb->xhci->lock, flags);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(xhci_sideband_add_endpoint);
 
-- 
2.43.0

