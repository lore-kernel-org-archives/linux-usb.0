Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603701;
	b=vWV8h6j+PPeXotA+rpmLgDdlYHmrdJ2Uq7TM0GL60y9vlOYQpUTXpB8ByEt7a+xH3zA0
	 4Lzt8CrJSuOix7t6r5RrpSrZfmgwzikkOm2XC/nXt17oMbz0la689udnR2lQWSGDlozZP
	 jqcSaZ0WMIpHiDGeeAhPPbVQstUxEVs365quAJdQBoPBjhViJQMDT/3SUEz4byd+8Q609
	 GVYA029OlFlAm57N/fGsCjf9s1JF8FmXIm5BArB9kQlOQpk18mPp3v2UwlQ6BdJIeBCBp
	 IFxt7SOxWWxJTteHEivFntSRipdEh52HX4MfX0FgAsYjJQv9ChDFLfoD7kCJ5ZmeviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DsAgV7XIUDPGzJ2z4bm8sObMDITbXr3qZ3A1fzvYeDg=;
	b=v50gvOmIRAEEI79cDfVaUi1yGQawe7iSP6K0yq3MLbW+uMHU7ea+N0Zy0c/78106DUAh
	 aQ4ipAWLFxTJHm92lCv8iFSCekDY82ZOiabuLX9dIAloE00LwB49fRR22FXLiQAjDzHHs
	 4HDfEkCoGf1Im2PYd+DHkqlVci99WAzJWcgik+wN+kbVIZrLjTi4Do1Wghpp0mGIe/Xje
	 iyap8ogn8E0Qc+eyGMMQhVzO/CXrU06HKZ2crO6SBCJdOEdwOgG06bI1XgZ8vPdVamu9P
	 UWrAU+6iw3JhkIkOJdWYhMYAaUihulyem7Oz5ZMo7n3IhfJMd+bVJNt1/nRJnXqs9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYgvp+CT;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71871606A333
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71871606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYgvp+CT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603701; x=1829139701;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DsAgV7XIUDPGzJ2z4bm8sObMDITbXr3qZ3A1fzvYeDg=;
  b=AYgvp+CTZjT5i6JiiVFaw4q1GBaVix0pqALNqPypsVlFD+JA0UEzVsAn
   FefxrNmr6ctUtKJatqjS1PsnSY6p+z8a8qN0eiJJdZs7YElP0hAJNaR96
   xI/QG5Q3GktdSlNgWcyYfyHeiK+Xf6TGuM8aYNdQjr4pc7vYGryOi3wpb
   gQdzRim+oohg6K/WVSn/qwTAER8Sz0x8B13Vq7FEYKCyIuo8Efkpv23SY
   BLcM0odFE3mFpznXV1rnAXxokCb9D6y1csAGBT9VGNuaeH3GxZspTVwXz
   8poON/6brielpkePwyvslWbScvMk4ZDbxO1SiN3E7oYEw6/EPU045ltg0
   Q==;
X-CSE-ConnectionGUID: zxbqJ3IuS1u4bL/y5WvYLg==
X-CSE-MsgGUID: IC3FavhgT0i4uqXcL0Sqpg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773120"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773120"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:41 -0800
X-CSE-ConnectionGUID: gEl4XJciTI+xXUpTAXG2Tg==
X-CSE-MsgGUID: P4GUCT/AQ6OrouT2/pxODg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767100"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:41 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 5/7] xhci: sideband: support xHC controlled audio sideband endpoint handover
Date: Fri, 18 Dec 2026 16:21:19 +0200
Message-ID: <20261218142122.512612-6-mathias.nyman@linux.intel.com>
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

Support handing endpoints over to xHC sideband control for the hardware
controlled XHCI_SIDEBAND_AUDIO sideband type.

These endpoints need to have a valid unique resource ID allocated by
calling xhci_sideband_alloc_resource_id() before handing the endpoint
over to the sideband by calling xhci_sideband_add_endpoint().

Endpoint control is handed over to the sideband with a Set Extended
Property command that includes the allocated unique resource ID.
See xHCI specification 7.9.2.1 "Set Extended Property: Set Resource
Assignment Command".

Add a synchronous Set Resource Assignment helper to xhci-sideband.c.
It validates the virt device and endpoint under the same xhci->lock that
queues the command, and only sets or clears ep->sideband once the
command completed successfully and the virt device has been validated
again. If giving an endpoint back fails it stays assigned to the
sideband, and xhci_sideband_unregister() clears what is left.

Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-sideband.c | 115 +++++++++++++++++++++++++++++--
 1 file changed, 111 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index fac629609269..29e4e5517904 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -338,6 +338,87 @@ sideband_host_supports_type(struct xhci_sideband *sb)
 	return false;
 }
 
+/*
+ * Hand an endpoint over to the xHC audio sideband using resource @res_id, or
+ * give it back to xhci if @res_id is 0 (xHCI 7.9.2.1). The vdev is validated
+ * under the same xhci->lock that queues the command. ep->sideband and
+ * sb->eps[] are only updated once the command completed successfully and the
+ * vdev has been validated again.
+ *
+ * Caller must hold sb->mutex
+ */
+static int
+sideband_set_ep_resource_sync(struct xhci_sideband *sb, unsigned int ep_index,
+			      u32 res_id)
+{
+	struct xhci_command *cmd;
+	struct xhci_virt_ep *ep;
+	unsigned long flags;
+	int ret = 0;
+
+	lockdep_assert_held(&sb->mutex);
+
+	cmd = xhci_alloc_command(sb->xhci, true, GFP_KERNEL);
+	if (!cmd)
+		ret = -ENOMEM;
+
+	spin_lock_irqsave(&sb->xhci->lock, flags);
+
+	/* validate that xhci didn't free or reallocate vdev */
+	ep = sideband_to_ep(sb, ep_index);
+	if (!ep) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
+	/* fail add if ep is already in sideband use, or uses streams */
+	if (res_id) {
+		if (ep->sideband)
+			ret = -EBUSY;
+		else if (ep->ep_state & EP_HAS_STREAMS)
+			ret = -EINVAL;
+	} else if (ep->sideband != sb) {
+		/* fail remove if endpoint isn't part of this sideband */
+		ret = -ENODEV;
+	}
+
+	if (ret)
+		goto out_unlock;
+
+	ret = xhci_queue_set_ext_property(sb->xhci, cmd, sb->udev->slot_id,
+					  ep_index + 1, PROP_ECI_AUDIO,
+					  PROP_SUBTYPE_SET_RES, res_id);
+	if (ret)
+		goto out_unlock;
+
+	xhci_ring_cmd_db(sb->xhci);
+	spin_unlock_irqrestore(&sb->xhci->lock, flags);
+
+	wait_for_completion(cmd->completion);
+
+	spin_lock_irqsave(&sb->xhci->lock, flags);
+	ep = sideband_to_ep(sb, ep_index);
+	if (!ep) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
+	if (cmd->status != COMP_SUCCESS) {
+		ret = -EIO;
+		goto out_unlock;
+	}
+
+	ep->sideband = res_id ? sb : NULL;
+	sb->eps[ep_index] = res_id ? ep : NULL;
+
+out_unlock:
+	spin_unlock_irqrestore(&sb->xhci->lock, flags);
+	if (cmd)
+		xhci_free_command(sb->xhci, cmd);
+
+	return ret;
+}
+
 /* Caller must hold sb->mutex */
 static int
 __xhci_sideband_remove_endpoint(struct xhci_sideband *sb, unsigned int ep_index)
@@ -346,10 +427,17 @@ __xhci_sideband_remove_endpoint(struct xhci_sideband *sb, unsigned int ep_index)
 
 	lockdep_assert_held(&sb->mutex);
 
-	if (sb->type == XHCI_SIDEBAND_VENDOR)
+	if (sb->type == XHCI_SIDEBAND_VENDOR) {
 		ret = sideband_stop_endpoint_sync(sb, ep_index, true);
+		sb->eps[ep_index] = NULL;
+	}
 
-	sb->eps[ep_index] = NULL;
+	if (sb->type == XHCI_SIDEBAND_AUDIO) {
+		ret = sideband_set_ep_resource_sync(sb, ep_index, 0);
+		/* removed on success or when the endpoint is no longer ours */
+		if (ret == 0 || ret == -ENODEV)
+			sb->eps[ep_index] = NULL;
+	}
 
 	return ret;
 }
@@ -545,6 +633,7 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 {
 	struct xhci_virt_ep *ep;
 	unsigned int ep_index;
+	unsigned int res_id;
 	unsigned long flags;
 	int ret = 0;
 
@@ -558,8 +647,17 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 	if (sb->eps[ep_index])
 		return -EBUSY;
 
-	if (sb->type == XHCI_SIDEBAND_AUDIO)
-		return -EINVAL;
+	if (sb->type == XHCI_SIDEBAND_AUDIO) {
+		res_id = sb->eps_res_id[ep_index];
+		if (res_id == 0) {
+			dev_dbg(&sb->udev->dev,
+				"Can't offload endpoint %u, missing resource id\n",
+				ep_index);
+			return -EINVAL;
+		}
+
+		return sideband_set_ep_resource_sync(sb, ep_index, res_id);
+	}
 
 	/*
 	 * Note, we don't know the DMA mask of the audio DSP device, if its
@@ -864,6 +962,7 @@ void
 xhci_sideband_unregister(struct xhci_sideband *sb)
 {
 	struct xhci_virt_device *vdev;
+	struct xhci_virt_ep *ep;
 	struct usb_device *udev;
 	struct xhci_hcd *xhci;
 	int res_id;
@@ -895,6 +994,14 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
 	__xhci_sideband_remove_interrupter(sb);
 
 	spin_lock_irq(&xhci->lock);
+
+	/* clear endpoint sideband pointers for endpoints that failed removal */
+	for (i = 0; i < EP_CTX_PER_DEV; i++) {
+		ep = sideband_to_ep(sb, i);
+		if (ep && ep->sideband == sb)
+			ep->sideband = NULL;
+		sb->eps[i] = NULL;
+	}
 	vdev = sideband_to_vdev(sb);
 	if (vdev)
 		vdev->sideband = NULL;
-- 
2.43.0

