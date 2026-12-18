Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603700;
	b=B7ihL5amR/qKAZta+qwWQEX5CKg4gLcJhK0Fy2h9dPmqxrx76J28N75agPaSOBHaJFJc
	 /ikdyA+6vK4ceCCKYja8DZ5tkLavR/6DlE7+VBYdGLpH0Fczt/cIIm3/46wsOAWrGFz9u
	 gULT0pVA3nzan/fIMMoXZrEvvCvtFxHiWEKvEx5vYGmLgH0btlxzxoJfCe6xm58P1kWf5
	 1N0ri0yP2Bs1Pu4RQNrrhA/aIdpY+SsAlcpef23/9XW5bGfnG1IPkSs9Jl9/KW8CRN5oO
	 K/qZ2HNIyDKna6VCqJIUgduNoVThdrgAsQRIEZ5v7B6EgoFaiQbfG5regP5MTWZssPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j149hH2wJmJFw3BIb0XTfjxJ/yyLIb80QfSStw+Fnr8=;
	b=Eqx3e/hgE5rjwY7x2woRdjwKaZ/2rg27I54s9MsqpWEjX8QB72DKOMZ086TC5OSrTW5q
	 WpuR1mVvFrNoGDEYJ6nyNLzgvcdohGnX7LqIwFqW7nNRitg6pNBvI8sFgYWjt4enS5UAT
	 6Ms7349kKXtVkCa3eHVwYy/ZlHY9FO/d1R0tDeZDxFu0zExeCSZ478fdfLkTdul31Dz7f
	 gx7tZqwGBzA+eRvnSDnxQKz1vgxOpZGzEOsclHq3p+O9D/I+2BVKCV/FF0OQ9rZMRSOPV
	 rAC3ufG5HlDegUvLBu2TM7hXYFStBtfZwIlSTY1+Wn5APIGJ92xBhtLtwt2DfegVaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E7csQda2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5694D606A331
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5694D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E7csQda2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603700; x=1829139700;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=j149hH2wJmJFw3BIb0XTfjxJ/yyLIb80QfSStw+Fnr8=;
  b=E7csQda22I/JqFTcXOJQSEighWoCgj0gquFZfmTrf1P5Yx3VaVfDy0VL
   W02B9+aaXc16IaMoU4JqbUM2JsqmZSnpulPp7Bkv+cU8V13FaXeJHHYa+
   NU+vXkauyuQgVMfWdRyUxAn5rXQl26FyyaCjYCLqDtJj46pXRvol0uREl
   umQ3OXJnitU9EzucnoVTAMIGLpI+wTvM66lFKy1PFPw+4GgrnPfCri5M/
   6SrrAlhZuRikEj82bjhKe421aJctyiHmofHYupuOC0p6XsU1q2eRlHYap
   6MGH4o7nPYChYBoKlpH4LvtGvz/U46+cUdaYIkI3GKIKgrynTigdWNz+e
   A==;
X-CSE-ConnectionGUID: zs+3zX+6TGONm4iWoDCyeA==
X-CSE-MsgGUID: m4XHEGv7TVmc++VjvwLI9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773118"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773118"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:40 -0800
X-CSE-ConnectionGUID: S+95a1IaRkqtn3ndLDXADA==
X-CSE-MsgGUID: +6kCUi9zTOy8RFbJKkMwrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767098"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:39 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com
Subject: [PATCH 4/7] xhci: sideband: reserve and track sideband endpoint use with resource IDs
Date: Fri, 18 Dec 2026 16:21:18 +0200
Message-ID: <20261218142122.512612-5-mathias.nyman@linux.intel.com>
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

Endpoints controlled by the xHC hardware audio sideband need a unique
resource ID, used when handing the endpoint over to the sideband with
a Set Extended Property: Set Resource Assignment command (xHCI 7.9.2.1).

Track the resource IDs of an xHC host in an xarray, and add
xhci_sideband_alloc_resource_id() and xhci_sideband_free_resource_id()
to the sideband API. An XHCI_SIDEBAND_AUDIO endpoint needs a reserved
resource ID before it can be added with xhci_sideband_add_endpoint().

The number of resource IDs an xHC supports is fetched with a Get
Extended Property: Get Supported Resources Command, and returned in the
first 8 bit 'Resource count' field of the Extended Property Context.
The command is queued with a sideband helper that checks the ECI and
subtype are valid for the sideband type. Store and use this limit as the
max xarray index. The resource count is only queried once per host,
later audio sideband registrations use the stored limit.

The caller can narrow the ID range within the xHC limits, as an offload
engine may tie a function to specific resources. For example, the Intel
DSP firmware selects a link FIFO stream by resource ID. Passing 0 for
both bounds reserves any free ID. An endpoint holds only one
reservation at a time.

Co-developed-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-mem.c       |   6 +
 drivers/usb/host/xhci-sideband.c  | 275 ++++++++++++++++++++++++++++++
 drivers/usb/host/xhci.h           |   8 +-
 include/linux/usb/xhci-sideband.h |   9 +
 4 files changed, 297 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-mem.c b/drivers/usb/host/xhci-mem.c
index 75577f441cdd..1d876d3e5c42 100644
--- a/drivers/usb/host/xhci-mem.c
+++ b/drivers/usb/host/xhci-mem.c
@@ -1947,6 +1947,8 @@ void xhci_mem_cleanup(struct xhci_hcd *xhci)
 
 	cancel_delayed_work_sync(&xhci->cmd_timer);
 
+	xa_destroy(&xhci->sideband_res_ids.xa);
+
 	for (i = 0; xhci->interrupters && i < xhci->max_interrupters; i++) {
 		if (xhci->interrupters[i]) {
 			xhci_remove_interrupter(xhci, xhci->interrupters[i]);
@@ -2430,6 +2432,10 @@ int xhci_mem_init(struct xhci_hcd *xhci, gfp_t flags)
 
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init, "Starting %s", __func__);
 
+	xa_init_flags(&xhci->sideband_res_ids.xa, XA_FLAGS_ALLOC);
+	/* resource id 0 means no resource, valid ids start from 1 */
+	xhci->sideband_res_ids.lim.min = 1;
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init, "Allocating internal virtual device array");
 	xhci->devs = kcalloc_node(xhci->max_slots + 1, sizeof(*xhci->devs), flags,
 				  dev_to_node(dev));
diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sideband.c
index 8c45729f1ba6..fac629609269 100644
--- a/drivers/usb/host/xhci-sideband.c
+++ b/drivers/usb/host/xhci-sideband.c
@@ -14,6 +14,39 @@
 #include "xhci.h"
 
 /* sideband internal helpers */
+static int
+sideband_res_id_to_ep_index(struct xhci_sideband *sb, unsigned int res_id)
+{
+	int i;
+
+	if (res_id == 0)
+		return -EINVAL;
+
+	for (i = 0; i < EP_CTX_PER_DEV; i++) {
+		if (sb->eps_res_id[i] == res_id)
+			return i;
+	}
+
+	return -ENODEV;
+}
+
+static bool
+sideband_endpoint_belongs(struct xhci_sideband *sb,
+			  struct usb_host_endpoint *host_ep)
+{
+	unsigned int epnum;
+
+	if (!sb || !host_ep)
+		return false;
+
+	epnum = usb_endpoint_num(&host_ep->desc);
+
+	if (usb_endpoint_dir_in(&host_ep->desc))
+		return sb->udev->ep_in[epnum] == host_ep;
+
+	return sb->udev->ep_out[epnum] == host_ep;
+}
+
 static struct sg_table *
 xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)
 {
@@ -110,6 +143,62 @@ sideband_to_ep(struct xhci_sideband *sb, unsigned int ep_index)
 	return &vdev->eps[ep_index];
 }
 
+/*
+ * Validate sb->type, eci, and subtype combination for get ext property commands
+ * Returns false on eci 0, the special case used to list supported capabilities
+ */
+static bool
+sideband_supported_subtype(struct xhci_sideband *sb, u32 eci, u32 subtype)
+{
+	if (sb->type == XHCI_SIDEBAND_AUDIO) {
+		if (eci != PROP_ECI_AUDIO)
+			return false;
+
+		switch (subtype) {
+		case PROP_SUBTYPE_GET_RES:
+			return true;
+		}
+	}
+
+	return false;
+}
+
+static struct xhci_command *
+sideband_submit_get_ext_property(struct xhci_sideband *sb, u32 ep_id, u32 eci,
+				 u32 subtype)
+{
+	struct xhci_command *cmd;
+	unsigned long flags;
+	u32 slot_id = 0;
+	int ret;
+
+	if (!sideband_supported_subtype(sb, eci, subtype))
+		return ERR_PTR(-EINVAL);
+
+	cmd = xhci_alloc_command_with_ctx(sb->xhci, true, GFP_KERNEL);
+	if (!cmd)
+		return ERR_PTR(-ENOMEM);
+
+	spin_lock_irqsave(&sb->xhci->lock, flags);
+
+	ret = xhci_queue_get_ext_property(sb->xhci, cmd, slot_id, ep_id,
+					  eci, subtype);
+	if (ret)
+		goto err_unlock;
+
+	xhci_ring_cmd_db(sb->xhci);
+
+	spin_unlock_irqrestore(&sb->xhci->lock, flags);
+
+	return cmd;
+
+err_unlock:
+	spin_unlock_irqrestore(&sb->xhci->lock, flags);
+	xhci_free_command(sb->xhci, cmd);
+
+	return ERR_PTR(ret);
+}
+
 /*
  * Synchronous xHCI stop endpoint helper. Issues a stop endpoint command and
  * waits for the command completion before returning. This does not call
@@ -184,15 +273,47 @@ sideband_stop_endpoint_sync(struct xhci_sideband *sb, unsigned int ep_index,
 	return ret;
 }
 
+static int
+sideband_get_resource_count(struct xhci_sideband *sb, u32 eci, u32 *res_count)
+{
+	struct xhci_extprop_res_ctx *ctx;
+	struct xhci_command *cmd;
+	int ret = 0;
+
+	cmd = sideband_submit_get_ext_property(sb, 0, eci,
+					       PROP_SUBTYPE_GET_RES);
+	if (IS_ERR(cmd))
+		return PTR_ERR(cmd);
+
+	wait_for_completion(cmd->completion);
+
+	if (cmd->status == COMP_SUCCESS) {
+		ctx = (struct xhci_extprop_res_ctx *)cmd->in_ctx->bytes;
+		*res_count = XHCI_EXTPROP_RES_COUNT(ctx);
+	} else {
+		ret = -EIO;
+	}
+
+	xhci_free_command(sb->xhci, cmd);
+
+	return ret;
+}
+
 static bool
 sideband_host_supports_type(struct xhci_sideband *sb)
 {
+	u32 res_count = 0;
 	u32 prop = 0;
 	int ret;
 
 	if (sb->type == XHCI_SIDEBAND_VENDOR)
 		return true;
 
+	/* fastpath, audio sideband checks are done once resource limit is set */
+	if (sb->type == XHCI_SIDEBAND_AUDIO &&
+	    READ_ONCE(sb->xhci->sideband_res_ids.lim.max))
+		return true;
+
 	/* xHCI 1.2 and later can support GSC bit in hcc_params2 register */
 	if (sb->xhci->hci_version < 0x120 || !(sb->xhci->hcc_params2 & HCC2_GSC))
 		return false;
@@ -205,6 +326,12 @@ sideband_host_supports_type(struct xhci_sideband *sb)
 		if (!(prop & PROP_ECI_AUDIO))
 			return false;
 
+		ret = sideband_get_resource_count(sb, PROP_ECI_AUDIO, &res_count);
+		if (ret || !res_count)
+			return false;
+
+		WRITE_ONCE(sb->xhci->sideband_res_ids.lim.max, res_count);
+
 		return true;
 	}
 
@@ -242,6 +369,140 @@ __xhci_sideband_remove_interrupter(struct xhci_sideband *sb)
 
 /* sideband api functions */
 
+/**
+ * xhci_sideband_alloc_resource_id - reserve a resource id to offload an endpoint
+ * @sb: sideband instance for this usb device
+ * @host_ep: usb host endpoint
+ * @min: lowest resource id acceptable to the caller, 0 for no preference
+ * @max: highest resource id acceptable to the caller, 0 for no preference
+ *
+ * Reserves a sideband resource id for this endpoint from the limited set of
+ * xHC resource ids. Only valid for XHCI_SIDEBAND_AUDIO sideband types.
+ * Once an endpoint has a valid resource id then it can be assigned to audio
+ * sideband by calling xhci_sideband_add_endpoint()
+ *
+ * The xHC limits which resources an endpoint of a direction may use. An
+ * offload engine which ties a function to particular resources narrows that
+ * further with @min and @max, which have to lie within the xHC's limits for
+ * the endpoint; the first free resource of the intersection is reserved.
+ * With both 0 the first free resource the xHC allows is reserved.
+ *
+ * An endpoint holds one reservation at a time; it has to be released with
+ * xhci_sideband_free_resource_id() before another one can be made.
+ *
+ * Returns: positive resource id on success, -EBUSY if all resources of the
+ * range are taken or the endpoint already holds a reservation, negative
+ * error otherwise.
+ */
+int
+xhci_sideband_alloc_resource_id(struct xhci_sideband *sb,
+				struct usb_host_endpoint *host_ep,
+				unsigned int min, unsigned int max)
+{
+	struct xhci_sideband_res_ids *res;
+	unsigned int ep_index;
+	unsigned int res_id;
+	struct xa_limit lim;
+	int ret;
+
+	if (!sideband_endpoint_belongs(sb, host_ep))
+		return -EINVAL;
+
+	guard(mutex)(&sb->mutex);
+
+	if (sb->type != XHCI_SIDEBAND_AUDIO)
+		return -EINVAL;
+
+	ep_index = xhci_get_endpoint_index(&host_ep->desc);
+	res = &sb->xhci->sideband_res_ids;
+	lim = res->lim;
+
+	/*
+	 * Intel xHC hardware limits resource IDs 1 and 2 to output endpoints.
+	 * IDs 3 and above are reserved for input endpoints.
+	 */
+	if (sb->xhci->quirks & XHCI_INTEL_HOST) {
+		if (usb_endpoint_dir_out(&host_ep->desc))
+			lim.max = min(lim.max, 2);
+		else
+			lim.min = 3;
+	}
+
+	if (min) {
+		if (min < lim.min || min > lim.max)
+			return -EINVAL;
+		lim.min = min;
+	}
+
+	if (max) {
+		if (max < lim.min || max > lim.max)
+			return -EINVAL;
+		lim.max = max;
+	}
+
+	if (sb->eps_res_id[ep_index]) {
+		dev_dbg(&sb->udev->dev, "ep %u already holds resource id %u\n",
+			ep_index, sb->eps_res_id[ep_index]);
+		return -EBUSY;
+	}
+
+	ret = xa_alloc(&res->xa, &res_id, sb, lim, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	sb->eps_res_id[ep_index] = res_id;
+
+	dev_dbg(&sb->udev->dev, "allocated sideband resource %u for ep %u\n",
+		res_id, ep_index);
+
+	return res_id;
+}
+EXPORT_SYMBOL_GPL(xhci_sideband_alloc_resource_id);
+
+/**
+ * xhci_sideband_free_resource_id - release a resource id
+ * @sb: sideband instance for this usb device
+ * @res_id: resource id to free
+ *
+ * Free a previously reserved sideband resource id, making it available for
+ * endpoints. Don't release the resource id if the endpoint is in active
+ * sideband use.
+ *
+ * Returns: 0 on success, negative error otherwise.
+ */
+int
+xhci_sideband_free_resource_id(struct xhci_sideband *sb,
+			       unsigned int res_id)
+{
+	struct xhci_sideband_res_ids *res;
+	int ep_index;
+
+	if (!sb)
+		return -EINVAL;
+
+	res = &sb->xhci->sideband_res_ids;
+
+	guard(mutex)(&sb->mutex);
+
+	ep_index = sideband_res_id_to_ep_index(sb, res_id);
+	if (ep_index < 0)
+		return -ENODEV;
+
+	if (sb != xa_load(&res->xa, res_id))
+		return -ENODEV;
+	if (sb->eps[ep_index])
+		return -EBUSY;
+
+	xa_erase(&res->xa, res_id);
+	sb->eps_res_id[ep_index] = 0;
+
+	dev_dbg(&sb->udev->dev, "erase ep %u resource id %u\n",
+		ep_index, res_id);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xhci_sideband_free_resource_id);
+
 /**
  * xhci_sideband_notify_ep_ring_free - notify client of xfer ring free
  * @sb: sideband instance for this usb device
@@ -289,6 +550,9 @@ xhci_sideband_add_endpoint(struct xhci_sideband *sb,
 
 	guard(mutex)(&sb->mutex);
 
+	if (!sideband_endpoint_belongs(sb, host_ep))
+		return -EINVAL;
+
 	ep_index = xhci_get_endpoint_index(&host_ep->desc);
 
 	if (sb->eps[ep_index])
@@ -602,6 +866,7 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
 	struct xhci_virt_device *vdev;
 	struct usb_device *udev;
 	struct xhci_hcd *xhci;
+	int res_id;
 	int i;
 
 	if (!sb)
@@ -615,6 +880,16 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
 	for (i = 0; i < EP_CTX_PER_DEV; i++) {
 		if (sb->eps[i])
 			__xhci_sideband_remove_endpoint(sb, i);
+
+		if (sb->type != XHCI_SIDEBAND_AUDIO)
+			continue;
+
+		res_id = sb->eps_res_id[i];
+		if (res_id && sb == xa_load(&xhci->sideband_res_ids.xa, res_id)) {
+			dev_dbg(&udev->dev, "erase ep %u res_id %u\n",
+				i, res_id);
+			xa_erase(&xhci->sideband_res_ids.xa, res_id);
+		}
 	}
 
 	__xhci_sideband_remove_interrupter(sb);
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 5832e2676740..69b976a8a5cc 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1558,6 +1558,11 @@ struct xhci_hub {
 	u8			min_rev;
 };
 
+struct xhci_sideband_res_ids {
+	struct xarray	xa;
+	struct xa_limit	lim;
+};
+
 /* There is one xhci_hcd structure per controller */
 struct xhci_hcd {
 	struct usb_hcd *main_hcd;
@@ -1731,7 +1736,8 @@ struct xhci_hcd {
 	struct dentry		*debugfs_root;
 	struct dentry		*debugfs_slots;
 	struct list_head	regset_list;
-
+	/* Sideband controlled endpoint resource ids, xhci 7.9.2.1 */
+	struct xhci_sideband_res_ids	sideband_res_ids;
 	void			*dbc;
 	/* platform-specific data -- must come last */
 	unsigned long		priv[] __aligned(sizeof(s64));
diff --git a/include/linux/usb/xhci-sideband.h b/include/linux/usb/xhci-sideband.h
index 882eee901886..82b3ee10197c 100644
--- a/include/linux/usb/xhci-sideband.h
+++ b/include/linux/usb/xhci-sideband.h
@@ -41,6 +41,7 @@ struct xhci_sideband_event {
  * @xhci: The xhci host controller the usb device is connected to
  * @udev: the usb device accessed via sideband
  * @eps: array of endpoints controlled via sideband
+ * @eps_res_id: array of resource ids for endpoints
  * @ir: event handling and buffer for sideband accessed device
  * @type: xHCI sideband type
  * @mutex: mutex for sideband operations
@@ -51,6 +52,7 @@ struct xhci_sideband {
 	struct xhci_hcd                 *xhci;
 	struct usb_device		*udev;
 	struct xhci_virt_ep             *eps[EP_CTX_PER_DEV];
+	unsigned int			eps_res_id[EP_CTX_PER_DEV];
 	struct xhci_interrupter         *ir;
 	enum xhci_sideband_type		type;
 
@@ -97,6 +99,13 @@ void
 xhci_sideband_remove_interrupter(struct xhci_sideband *sb);
 int
 xhci_sideband_interrupter_id(struct xhci_sideband *sb);
+int
+xhci_sideband_alloc_resource_id(struct xhci_sideband *sb,
+				struct usb_host_endpoint *host_ep,
+				unsigned int min, unsigned int max);
+int
+xhci_sideband_free_resource_id(struct xhci_sideband *sb,
+			       unsigned int res_id);
 
 #if IS_ENABLED(CONFIG_USB_XHCI_SIDEBAND)
 void xhci_sideband_notify_ep_ring_free(struct xhci_sideband *sb,
-- 
2.43.0

