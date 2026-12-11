Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005594;
	b=NHRYePzpgDW/5ZyqMgx1eJ3Vnd0QihVUB4kx4BIDp8a2mkbbnCFIbCbOLx272u/y3+7I
	 VslCkhDamf8vwTS5TgmFtrt3iA+O7wwWzkHt5xoH8QnB0+j/b4UjojJZl+BLq5pzwf2z8
	 P6Fr9eHBI3bHMdda4pOU62b2acyQMmntjZiwgtKTn7umnx8R2c0wksvCJ0KpBFmOy96rY
	 mu92czTwmUvE0vh3fmTCbhFPlAuo16czcn0zzJPCDwOoTqKa6oERv1Asn5mj31fKFuIMt
	 YQZxKKJn7OEMwVGYY1CvtFzdrHrSKnS7XFZyUIa5YeUS0ZziybSk8Lb9DPq4GLUZUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QKS4PcOfJPTVnEaQr511InBl5BsJxJwRHQ6aHVtM2BA=;
	b=ZMcd7bX1ZLvHjCc18b5RQaYZwuvia5OH42xyD42G+FIKgYv6EIOfQ9GaBA35B3mE0N1h
	 YRw7PGwPbnKhBuhPfDZrkcW7m4gDAK9okxvalCV3FzQfB2xf8yPqTtXHdxDf6qceEhnfg
	 //5FqBIXvYHESeoC/IS9VOudEmpHcV8OngIldyU93JwFn+m/bPtKIM+JYWCfEPcXbMQE9
	 nLFkcAWogEHSSZVbTr+PUtjPsDOkgSCQWeFUV6hrnD0xp/PbHlwcyyfK5CM/+sM5ARjub
	 Bnr8BCm9WBMQ08JT8WchbAiEz1zZhTJO3hgH+TyfJt3dBPDCVeyY0/I7kHMTVJNU0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LAu1pN/L";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C01606A338
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C01606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LAu1pN/L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005594; x=1828541594;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lswaxtxlRxtCkDnsTkr+crtanqyHR7L9vtzf0yDRfL4=;
  b=LAu1pN/LtnbgitEh4Vj8pbwNj3tE4FIOYDOjyOOSGXLYUxz4kDCqORdE
   yewPgJfh1V2MqWIf/6/N6r5Pa+2xhcpTwazGOp6Y+GZC2Xtim/KzXx+hB
   C/JvLJENyl/sMBp8s0utero3jnoFLuxhmMBQTnQfHhir7xwhTuCsJpdpr
   r/dbHoRORDETipk+0vlDapmEK8QysTR4jui2ba/RMKqxSNEqRgO4+u1SD
   UNeuMXe7kerMz2YS2To9PNfoEelxvMGaYXtUsd17WjnNAP7ZhzpSgoTVq
   geIkL54Y70bmMkUEB9VqOKf2zYrWFc0IP8ity0Grt8E6gQm0OFLHKsLjj
   g==;
X-CSE-ConnectionGUID: WiknqHPlTyiuQ+TOdY6vHw==
X-CSE-MsgGUID: 1ruBAktgSQGHgC0RFwzZkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787209"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787209"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:13 -0800
X-CSE-ConnectionGUID: 630cKCtsTpiyjoEeByyRBQ==
X-CSE-MsgGUID: o7BLJzJVSfymzcxwS9C3EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699594"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:12 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Umang Jain <uajain@igalia.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 08/12] usb: early: xhci-dbc: Handle out of bounds xhci-xdbc capability
Date: Fri, 11 Dec 2026 18:08:50 +0200
Message-ID: <20261211160854.1094953-9-mathias.nyman@linux.intel.com>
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

From: Umang Jain <uajain@igalia.com>

Currently, the early xhci-dbc assumes that the entire PCIe memory IO
can be entirely mapped within the fixed boot time mappings
dictated by NR_FIX_BTMAPS.

Handle the case where the PCIe memory IO size can be larger than the
fixed boot time mappings and query the xhci debug extended capability
in xdbc_map_pci_mmio().

Ensures that the xHCI debug capability can still be queried when the
PCIe memory IO space exceeds the fixmap size. In this scenario,
the base address is mapped up to the fixmap size and the extended
capabilities within it are checked. The Debug and USB3 Protocol
capabilities are required to be within the mapped range. The Legacy
capability is optional, BIOS handoff is skipped if it is not mapped.
Iterating over the entire PCIe BAR address size is left for future
improvement as and when, such a case arises.

Additionally, this brings the need to track the early_ioremap() mapped
size separately hence, introduce additional struct member
xhci_mapped_length in struct xdbc_state. It is updated to the full
size once xdbc_init() remaps the whole BAR with ioremap().

[mn: fix some mmio range checks suggested by sashiko, make Legacy
 capability optional, skip BIOS handoff if it is missing or not mapped,
 early_iounmap() the old mapping outside the lock in xdbc_init()]

Signed-off-by: Umang Jain <uajain@igalia.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/early/xhci-dbc.c | 99 +++++++++++++++++++++++++++++++++---
 drivers/usb/early/xhci-dbc.h |  2 +
 2 files changed, 93 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/early/xhci-dbc.c b/drivers/usb/early/xhci-dbc.c
index 41118bba9197..2c64adcc372b 100644
--- a/drivers/usb/early/xhci-dbc.c
+++ b/drivers/usb/early/xhci-dbc.c
@@ -35,10 +35,21 @@ static bool early_console_keep;
 static inline void xdbc_trace(const char *fmt, ...) { }
 #endif /* XDBC_TRACE */
 
+/* Size of xHCI capabilities, Protocol capability excludes the PSI dwords */
+#define XDBC_CAP_LEGACY_SIZE	8
+#define XDBC_CAP_PROTOCOL_SIZE	16
+
+#define	XDBC_CAP_FLAG_LEGACY	BIT(0)
+#define	XDBC_CAP_FLAG_PROTOCOL	BIT(1)
+#define	XDBC_CAP_FLAG_DEBUG	BIT(2)
+#define	XDBC_CAP_FLAG_ALL	(BIT(0) | BIT(1) | BIT(2))
+
 static void __iomem * __init xdbc_map_pci_mmio(u32 bus, u32 dev, u32 func)
 {
-	u64 val64, sz64, mask64;
+	u64 val64, sz64, mask64, fixmap_size;
+	unsigned int cap_flags = 0;
 	void __iomem *base;
+	int offset;
 	u32 val, sz;
 	u8 byte;
 
@@ -85,7 +96,62 @@ static void __iomem * __init xdbc_map_pci_mmio(u32 bus, u32 dev, u32 func)
 
 	xdbc.xhci_start = val64;
 	xdbc.xhci_length = sz64;
-	base = early_ioremap(val64, sz64);
+
+	fixmap_size = NR_FIX_BTMAPS << PAGE_SHIFT;
+	if (sz64 <= fixmap_size) {
+		xdbc.xhci_mapped_length = sz64;
+		return early_ioremap(val64, sz64);
+	}
+
+	xdbc.no_mapped_legacy_cap = 1;
+
+	/*
+	 * Base address size is greater than fixed size boot time mappings
+	 * hence, map maximum allowed fixmap size from base address and
+	 * determine if the required extended capabilities lie within the
+	 * fixmap.
+	 */
+	base = early_ioremap(val64, fixmap_size);
+	if (!base)
+		return NULL;
+
+	offset = xhci_find_next_ext_cap(base, 0, 0);
+
+	while (offset && offset < fixmap_size) {
+		val = readl(base + offset);
+		switch (XHCI_EXT_CAPS_ID(val)) {
+		case XHCI_EXT_CAPS_DEBUG:
+			if (offset + sizeof(struct xdbc_regs) <= fixmap_size)
+				cap_flags |= XDBC_CAP_FLAG_DEBUG;
+			break;
+		case XHCI_EXT_CAPS_PROTOCOL:
+			if (offset + XDBC_CAP_PROTOCOL_SIZE <= fixmap_size &&
+			    XHCI_EXT_PORT_MAJOR(val) == 0x3)
+				cap_flags |= XDBC_CAP_FLAG_PROTOCOL;
+			break;
+		case XHCI_EXT_CAPS_LEGACY:
+			if (offset + XDBC_CAP_LEGACY_SIZE <= fixmap_size) {
+				cap_flags |= XDBC_CAP_FLAG_LEGACY;
+				xdbc.no_mapped_legacy_cap = 0;
+			}
+			break;
+		}
+
+		if ((cap_flags & XDBC_CAP_FLAG_ALL) == XDBC_CAP_FLAG_ALL)
+			break;
+
+		offset = xhci_find_next_ext_cap(base, offset, 0);
+	}
+
+	/* Debug and USB3 Protocol capabilities are required, Legacy is optional */
+	if (cap_flags & XDBC_CAP_FLAG_PROTOCOL &&
+	    cap_flags & XDBC_CAP_FLAG_DEBUG) {
+		xdbc.xhci_mapped_length = fixmap_size;
+	} else {
+		early_iounmap(base, fixmap_size);
+		xdbc.xhci_mapped_length = 0;
+		base = NULL;
+	}
 
 	return base;
 }
@@ -153,7 +219,13 @@ static void __init xdbc_bios_handoff(void)
 	int offset, timeout;
 	u32 val;
 
+	if (xdbc.no_mapped_legacy_cap)
+		return;
+
 	offset = xhci_find_next_ext_cap(xdbc.xhci_base, 0, XHCI_EXT_CAPS_LEGACY);
+	if (!offset)
+		return;
+
 	val = readl(xdbc.xhci_base + offset);
 
 	if (val & XHCI_HC_BIOS_OWNED) {
@@ -383,6 +455,10 @@ static void xdbc_reset_debug_port(void)
 		port_count = XHCI_EXT_PORT_COUNT(val);
 
 		xdbc_do_reset_debug_port(port_offset, port_count);
+
+		/* avoid reading past first usb3 port capability in limited mmio map case */
+		if (xdbc.xhci_length != xdbc.xhci_mapped_length)
+			break;
 	} while (1);
 }
 
@@ -643,9 +719,9 @@ int __init early_xdbc_parse_parameter(char *s, int keep_early)
 	offset = xhci_find_next_ext_cap(xdbc.xhci_base, 0, XHCI_EXT_CAPS_DEBUG);
 	if (!offset) {
 		pr_notice("xhci host doesn't support debug capability\n");
-		early_iounmap(xdbc.xhci_base, xdbc.xhci_length);
+		early_iounmap(xdbc.xhci_base, xdbc.xhci_mapped_length);
 		xdbc.xhci_base = NULL;
-		xdbc.xhci_length = 0;
+		xdbc.xhci_mapped_length = 0;
 
 		return -ENODEV;
 	}
@@ -682,9 +758,9 @@ int __init early_xdbc_setup_hardware(void)
 		xdbc.table_base = NULL;
 		xdbc.out_buf = NULL;
 
-		early_iounmap(xdbc.xhci_base, xdbc.xhci_length);
+		early_iounmap(xdbc.xhci_base, xdbc.xhci_mapped_length);
 		xdbc.xhci_base = NULL;
-		xdbc.xhci_length = 0;
+		xdbc.xhci_mapped_length = 0;
 	}
 
 	return ret;
@@ -962,7 +1038,9 @@ static int xdbc_scrub_function(void *ptr)
 static int __init xdbc_init(void)
 {
 	unsigned long flags;
+	void __iomem *oldbase;
 	void __iomem *base;
+	size_t oldlength;
 	int ret = 0;
 	u32 offset;
 
@@ -986,13 +1064,18 @@ static int __init xdbc_init(void)
 		goto free_and_quit;
 	}
 
+	oldbase = xdbc.xhci_base;
+	oldlength = xdbc.xhci_mapped_length;
+
 	raw_spin_lock_irqsave(&xdbc.lock, flags);
-	early_iounmap(xdbc.xhci_base, xdbc.xhci_length);
 	xdbc.xhci_base = base;
 	offset = xhci_find_next_ext_cap(xdbc.xhci_base, 0, XHCI_EXT_CAPS_DEBUG);
 	xdbc.xdbc_reg = (struct xdbc_regs __iomem *)(xdbc.xhci_base + offset);
+	xdbc.xhci_mapped_length = xdbc.xhci_length;
 	raw_spin_unlock_irqrestore(&xdbc.lock, flags);
 
+	early_iounmap(oldbase, oldlength);
+
 	kthread_run(xdbc_scrub_function, NULL, "%s", "xdbc");
 
 	return 0;
@@ -1004,7 +1087,7 @@ static int __init xdbc_init(void)
 	memblock_phys_free(xdbc.table_dma, PAGE_SIZE);
 	memblock_phys_free(xdbc.out_dma, PAGE_SIZE);
 	writel(0, &xdbc.xdbc_reg->control);
-	early_iounmap(xdbc.xhci_base, xdbc.xhci_length);
+	early_iounmap(xdbc.xhci_base, xdbc.xhci_mapped_length);
 
 	return ret;
 }
diff --git a/drivers/usb/early/xhci-dbc.h b/drivers/usb/early/xhci-dbc.h
index 8b4d71de45fc..e0ff95492ed7 100644
--- a/drivers/usb/early/xhci-dbc.h
+++ b/drivers/usb/early/xhci-dbc.h
@@ -146,6 +146,7 @@ struct xdbc_state {
 	void __iomem		*xhci_base;
 	u64			xhci_start;
 	size_t			xhci_length;
+	size_t			xhci_mapped_length;
 	int			port_number;
 
 	/* DbC register base */
@@ -187,6 +188,7 @@ struct xdbc_state {
 	dma_addr_t		in_dma;
 
 	u32			flags;
+	unsigned int		no_mapped_legacy_cap:1;
 
 	/* spinlock for early_xdbc_write() reentrancy */
 	raw_spinlock_t		lock;
-- 
2.43.0

