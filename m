Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603698;
	b=vGrSQz1RYjJLmbb6SqwF9Jdt1KWJ2Y5x40+vsj0gYK8rkv08h0Ud01MB1V3bJvrWXnuU
	 4WXIe9Cb/b0t26gaMD5JcAH6ZeBu80QqAm0QEA3ryq9boiVfG9Q0Efqn2FkCfnLxTqJh2
	 KrwkcmKFY0nZSsxtpDLgW8b36cAnCWrMWIk2ObpAfoFXPPaOZSRbqUKAkC+r23dRioK3l
	 MpF1h3acXTiIeTYCsDW62W2OWssf75hR5e0gTDqu1PGEgVeaZ08WyJrpym6Gfi8P+n2EX
	 ELi3lGFTIn/YJsgXQAWeUaDdh/B8aBuVMgJu+7qoGMVYF9Vnj0RJvBPXqNJJrQwY9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603698;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DS4s6J2nZeJpymIUrK3J3jDVyuwjSXbe2Jn+HST6+fE=;
	b=IK3kNe03D1BB4tSE7UDyCRIuH417+VszoASXmtc32YpffNB6Y20GmjiQXbLODbwciBwb
	 FNR2KcRpx7zPto1ynn+GejgaMcukTx8ChJb4/bK+GizZlj1AH5/ZK7CEwQ0mwhPx0O8SD
	 vaNNkkxYgVCnlKCV/wNmsXFjczvMVeBA79pje+xZ41Qg/ll6+GlMeZutt7D464UGkwRPa
	 VpMoohfBezdfczPQWKRhwuk9EkRx3Vazjyt/U9AD7PwK+uI/BGkhniKwbZuw5Lo8wc1iZ
	 otEuXH10yLOZDAWD6Iv7YVrlxYxJUziRM9472xtpeBOQS2A+19U+hYvvi9CUvcnv57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nfs+l7XQ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F34F606A33C
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F34F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nfs+l7XQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797603697; x=1829139697;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DS4s6J2nZeJpymIUrK3J3jDVyuwjSXbe2Jn+HST6+fE=;
  b=Nfs+l7XQ2U1znF47H4hu1XyMzqomYQwBwU01WOtntNXYzkK961UOdZJA
   TAvxKrrEgMCf/yQZ7KsKZg/BNu2scuvBuHAR22iQ+1YKizv3l5SXtJn0u
   vGa3I0m2aHGGwc705y20NIg3klOXpBuH67XhL2sSQdppPcZp8vbo+nGg6
   KBBpzneK/jysfiRS3YkLHujhTyx/8iPu4MKurTJqXBXgR/bElS0LURRdC
   WiP8wq8kUh6njeHPpdJv/f5lYCCPQczNPMz8eZRw9eykg2/KUuqxkwE7z
   pLYk6BbBuyuhd4Eh6/8PYIfFJeGI3B39BcJNAuOcRKFbchSIwdFvyubZx
   w==;
X-CSE-ConnectionGUID: Ob5lMZx8TsG7wCcnprnNxg==
X-CSE-MsgGUID: L0PdBZ1uSHqYganGQ5vvbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773116"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6773116"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:37 -0800
X-CSE-ConnectionGUID: 555m9va3SrG4uoU2iq8cDQ==
X-CSE-MsgGUID: KtEbHnDVS4u9/+Iqagqvpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18767090"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO mnyman-desk.intel.com) ([10.245.244.174])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:21:36 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <linux-usb@vger.kernel.org>
Cc: mathias.nyman@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	Cezary Rojewski <cezary.rojewski@intel.com>
Subject: [PATCH 2/7] xhci: add initial support for Extended Property commands
Date: Fri, 18 Dec 2026 16:21:16 +0200
Message-ID: <20261218142122.512612-3-mathias.nyman@linux.intel.com>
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

Extended Property Get and Set commands are used to control and list
extended properties.

The Get/Set Extended Property Command references a specific Extended
Capability using the Extended Capability Identifier (ECI).
Some of these commands take a pointer to an Extended Property Context that
the xHC will fill. If the command has a context buffer (cmd->in_ctx) its
DMA address is used as the Extended Property Context pointer.

Get Extended Property with ECI set to 0 will list all supported extended
capabilities. Slot ID, endpoint ID, subtype and context pointer are not
used in this case. The xHC returns the supported capabilities as a bitmap
in the command completion event TRB, using the same values as the
Extended Capability Identifiers.

Add xhci_enum_ext_properties(), a synchronous helper that issues a Get
Extended Property command with ECI 0 and returns this bitmap. It takes
care of allocating, queueing and waiting for the command, and will sleep.

Audio sideband control is currently the only supported extended
capability.

More details in the xHCI specification sections 6.4.3.16-17 and 7.9.1-2.

The Extended Property context field handling is inspired by work from
Cezary Rojewski.

Cc: Cezary Rojewski <cezary.rojewski@intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-ring.c | 50 ++++++++++++++++++++++++
 drivers/usb/host/xhci.c      | 31 +++++++++++++++
 drivers/usb/host/xhci.h      | 74 +++++++++++++++++++++++++++++++++++-
 3 files changed, 154 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 7ccd89a4b995..665c208474f0 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -1976,6 +1976,8 @@ static void handle_cmd_completion(struct xhci_hcd *xhci,
 		xhci_handle_cmd_nec_get_fw(xhci, event);
 		break;
 	case TRB_GET_BW:
+	case TRB_GET_EXT_PROP:
+	case TRB_SET_EXT_PROP:
 		break;
 	default:
 		/* Skip over unknown commands on the event ring */
@@ -4546,3 +4548,51 @@ int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
 	return queue_command(xhci, cmd, 0, 0, 0,
 			trb_slot_id | trb_ep_index | type, false);
 }
+
+int xhci_queue_get_ext_property(struct xhci_hcd *xhci, struct xhci_command *cmd,
+				u32 slot_id, u32 ep_id, u32 eci, u32 subtype)
+{
+	u32 type = TRB_TYPE(TRB_GET_EXT_PROP);
+	u32 ctx_lo = 0;
+	u32 ctx_hi = 0;
+
+	if (eci != PROP_ECI_ALL) {
+		type |= SLOT_ID_FOR_TRB(slot_id) |
+			FIELD_PREP(TRB_PROP_EP_ID, ep_id) |
+			FIELD_PREP(TRB_PROP_SUBTYPE, subtype);
+
+		if (cmd->in_ctx) {
+			ctx_lo = lower_32_bits(cmd->in_ctx->dma);
+			ctx_hi = upper_32_bits(cmd->in_ctx->dma);
+		}
+	}
+
+	return queue_command(xhci, cmd, ctx_lo, ctx_hi,
+			     FIELD_PREP(TRB_PROP_ECI, eci), type, false);
+}
+
+int xhci_queue_set_ext_property(struct xhci_hcd *xhci, struct xhci_command *cmd,
+				u32 slot_id, u32 ep_id, u32 eci, u32 subtype,
+				u32 param)
+{
+	u32 type = TRB_TYPE(TRB_SET_EXT_PROP);
+	u32 cap_param;
+	u32 ctx_lo = 0;
+	u32 ctx_hi = 0;
+
+	cap_param = FIELD_PREP(TRB_PROP_ECPARAM, param) |
+		    FIELD_PREP(TRB_PROP_ECI, eci);
+
+	if (eci != PROP_ECI_ALL) {
+		type |= SLOT_ID_FOR_TRB(slot_id) |
+			FIELD_PREP(TRB_PROP_EP_ID, ep_id) |
+			FIELD_PREP(TRB_PROP_SUBTYPE, subtype);
+
+		if (cmd->in_ctx) {
+			ctx_lo = lower_32_bits(cmd->in_ctx->dma);
+			ctx_hi = upper_32_bits(cmd->in_ctx->dma);
+		}
+	}
+
+	return queue_command(xhci, cmd, ctx_lo, ctx_hi, cap_param, type, false);
+}
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 7f0d34c465f8..2ac66a1a0755 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -5235,6 +5235,37 @@ static int xhci_disable_usb3_lpm_timeout(struct usb_hcd *hcd,
 }
 #endif	/* CONFIG_PM */
 
+int xhci_enum_ext_properties(struct xhci_hcd *xhci, u32 *prop)
+{
+	struct xhci_command *cmd;
+	unsigned long flags;
+	int ret;
+
+	cmd = xhci_alloc_command(xhci, true, GFP_KERNEL);
+	if (!cmd)
+		return -ENOMEM;
+
+	spin_lock_irqsave(&xhci->lock, flags);
+	ret = xhci_queue_get_ext_property(xhci, cmd, 0, 0, PROP_ECI_ALL, 0);
+	if (!ret)
+		xhci_ring_cmd_db(xhci);
+	spin_unlock_irqrestore(&xhci->lock, flags);
+
+	if (ret)
+		goto out_cmd;
+
+	wait_for_completion(cmd->completion);
+
+	if (cmd->status == COMP_SUCCESS)
+		*prop = cmd->comp_param;
+	else
+		ret = -EIO;
+out_cmd:
+	xhci_free_command(xhci, cmd);
+
+	return ret;
+}
+
 /*-------------------------------------------------------------------------*/
 
 /* Once a hub descriptor is fetched for a device, we need to update the xHC's
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 6201b6b24252..5832e2676740 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -532,6 +532,35 @@ struct xhci_input_control_ctx {
 #define	EP_IS_DROPPED(ctrl_ctx, i)       \
 	(le32_to_cpu(ctrl_ctx->drop_flags) & (1 << (i + 1)))
 
+/*
+ * Extended Property context structures, used with Get Extended Property
+ * commands. See:
+ * 7.9.1.1 Get Extended Property: Get Supported Resources Command
+ * 7.9.1.2 Get Extended Property: Get Endpoint Properties Command
+ */
+struct xhci_extprop_res_ctx {
+	__le32	res_prop;
+	__le32	rsvdz[3];
+};
+
+static_assert(sizeof(struct xhci_extprop_res_ctx) == 16);
+
+/* xhci_extprop_res_ctx res_prop fields */
+#define XHCI_EXTPROP_RES_COUNT(ctx)	le32_get_bits((ctx)->res_prop, GENMASK(7, 0))
+
+struct xhci_extprop_ep_ctx {
+	__le32	ep_prop;
+	__le32	rsvdz[3];
+};
+
+static_assert(sizeof(struct xhci_extprop_ep_ctx) == 16);
+
+/* xhci_extprop_ep_ctx ep_prop fields */
+#define XHCI_EXTPROP_EP_RH_PORT(ctx)	le32_get_bits((ctx)->ep_prop, GENMASK(7, 0))
+#define XHCI_EXTPROP_EP_RES_ID(ctx)	le32_get_bits((ctx)->ep_prop, GENMASK(15, 8))
+#define XHCI_EXTPROP_EP_PORT_SPEED(ctx)	le32_get_bits((ctx)->ep_prop, GENMASK(19, 16))
+#define XHCI_EXTPROP_EP_TT(ctx)		le32_get_bits((ctx)->ep_prop, BIT(20))
+
 /* Represents everything that is needed to issue a command on the command ring.
  * It's useful to pre-allocate these for commands that cannot fail due to
  * out-of-memory errors, like freeing streams.
@@ -1022,6 +1051,23 @@ enum xhci_setup_dev {
 #define STREAM_ID_FOR_TRB(p)		((((p)) & 0xffff) << 16)
 #define SCT_FOR_TRB(p)			(((p) & 0x7) << 1)
 
+/* Get/Set Extended Property command TRB fields */
+#define TRB_PROP_ECI			GENMASK(15, 0)
+#define TRB_PROP_ECPARAM		GENMASK(23, 16)
+
+#define TRB_PROP_SUBTYPE		GENMASK(18, 16)
+#define TRB_PROP_EP_ID			GENMASK(23, 19)
+
+#define PROP_ECI_ALL			0	/* use extended capability 0 to list capabilities */
+#define PROP_ECI_AUDIO			BIT(0)	/* Audio sideband extended capability identifier */
+
+/* Get Extended Property command subtypes */
+#define PROP_SUBTYPE_GET_RES		1	/* Get supported resources */
+#define PROP_SUBTYPE_GET_EP_PROP	2	/* Get endpoint properties */
+
+/* Set Extended Property command subtypes */
+#define PROP_SUBTYPE_SET_RES		1	/* Set resource assignment */
+
 /* Link TRB specific fields */
 #define TRB_TC			BIT(1)
 
@@ -1148,7 +1194,11 @@ union xhci_trb {
 #define TRB_FORCE_HEADER	22
 /* No-op Command - not for transfer rings */
 #define TRB_CMD_NOOP		23
-/* TRB IDs 24-31 reserved */
+/* Get Extended Property Command (opt) */
+#define TRB_GET_EXT_PROP	24
+/* Set Extended Property Command (opt) */
+#define TRB_SET_EXT_PROP	25
+/* TRB IDs 26-31 reserved */
 /* Event TRBS */
 /* Transfer Event */
 #define TRB_TRANSFER		32
@@ -1222,6 +1272,10 @@ static inline const char *xhci_trb_type_string(u8 type)
 		return "Force Header Command";
 	case TRB_CMD_NOOP:
 		return "No-Op Command";
+	case TRB_GET_EXT_PROP:
+		return "Get Extended Property Command";
+	case TRB_SET_EXT_PROP:
+		return "Set Extended Property Command";
 	case TRB_TRANSFER:
 		return "Transfer Event";
 	case TRB_COMPLETION:
@@ -1952,6 +2006,11 @@ int xhci_queue_reset_ep(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		enum xhci_ep_reset_type reset_type);
 int xhci_queue_reset_device(struct xhci_hcd *xhci, struct xhci_command *cmd,
 		u32 slot_id);
+int xhci_queue_get_ext_property(struct xhci_hcd *xhci, struct xhci_command *cmd,
+		u32 slot_id, u32 ep_id, u32 eci, u32 subtype);
+int xhci_queue_set_ext_property(struct xhci_hcd *xhci, struct xhci_command *cmd,
+		u32 slot_id, u32 ep_id, u32 eci, u32 subtype, u32 param);
+int xhci_enum_ext_properties(struct xhci_hcd *xhci, u32 *prop);
 void xhci_handle_command_timeout(struct work_struct *work);
 
 void xhci_ring_ep_doorbell(struct xhci_hcd *xhci, unsigned int slot_id,
@@ -2275,6 +2334,19 @@ static inline const char *xhci_decode_trb(char *str, size_t size,
 			TRB_TO_ROOTHUB_PORT(field3),
 			field3 & TRB_CYCLE ? 'C' : 'c');
 		break;
+	case TRB_GET_EXT_PROP:
+	case TRB_SET_EXT_PROP:
+		snprintf(str, size,
+			"%s: ctx %08x%08x eci %#x param %#x subtype %u slot %d ep %u flags %c",
+			xhci_trb_type_string(type),
+			field1, field0,
+			u32_get_bits(field2, TRB_PROP_ECI),
+			u32_get_bits(field2, TRB_PROP_ECPARAM),
+			u32_get_bits(field3, TRB_PROP_SUBTYPE),
+			TRB_TO_SLOT_ID(field3),
+			u32_get_bits(field3, TRB_PROP_EP_ID),
+			field3 & TRB_CYCLE ? 'C' : 'c');
+		break;
 	default:
 		snprintf(str, size,
 			"type '%s' -> raw %08x %08x %08x %08x",
-- 
2.43.0

