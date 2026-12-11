Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005582;
	b=zXet7XOQF3uqHChvKG3RLCKLpVdz2770/t/WSXA4J2Q8/MEj58ox1YcPAcfzc5cpqhqE
	 QW11kv5i+s1KoidcjCB6Fk1TcG7Vgn3p8RSjPovBNTVpXYkj7x/+knA0uuZmBTUxL4EoN
	 LOOiA8gzNPla42kGzg7LZZTL9xvX8xDa8K/QjsuHqX/KLvgxNG4NhRda2uVQhcCxoXimp
	 4vnGNudMSO1OMRFaUJYRZv8KdzDMh7o/aK/ljZNAmlBRdR4ogYb2VVH4mIFD6u4Zri1HV
	 6wrtyyIZaUBOiMGNkvMo/t3q8llk7MgdM6zxBKdjLDdoiKpT8m9Z3keiJwUVJPrfyBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6NAuaFIlIvbvc1yohyA32zT8pSW77OTE3VYvFRvShIo=;
	b=HcsXIRzpL22o/ouGGhEcQHXcu+SyTCFqSgwBFbFNF/fU0LZJyhCJy3AwpnENPqaiz10m
	 j2dv6vj+w9XiYU0cnW2VErr00pV2OloORFiZefXMUTtSrCvIEpCrIz30CpWCVwObc8j9W
	 OAjLsGCeoS+w4PifghcP3uIInTo1KcYrT2avv/Zw/oipYoqTrq4Dh5cNwgOuJtWt8Ie/r
	 2rPTBx4Fsutxj4EvV578hacn/7aVMkgLfYapKvUoobpNhNQTuqhQzcfVDQG9VKv6BfWav
	 Cyk9pVgrHi/05CK6wuUxwaJR7//CRX8scVezOL8inDBun7UT0sIlrNMJOfg/Gi1WKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JsJSy8fG;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3430E606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3430E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JsJSy8fG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005582; x=1828541582;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rg1l0PRLkfb0RTR4p0X8bGmGXHKOYUHZDGYNyd7mS0E=;
  b=JsJSy8fGL4QV3SFclI2gGeIncZj2ypJa+zqmRb8QmihSDHV9AwHl6O9a
   HSoauj3ky1JC363zrTkDIc/YTnEihAj7pcMo4H29mDuVnnMxE0zK2d/3A
   aaEFGq4D/aUPQg7XTOL/eCesLMhSBuYEOyDFJQSj4JkEt18NtGlh6zf+9
   n/8uHDfwV+gmLTxpMwmQjuay+sqf26IfTlYMnaDxmt1NHKCj3rgoOGv64
   fnXZg8b+tB2D2VcYB3X8ZbqqiHGfywlQ8TI8uShDtWoI+r8WUlyVebWZT
   syOAbz68q4AMMEToyqpER5HCI+RyxKcEBgOCrrsFhetJLF1vobNFUJgLy
   A==;
X-CSE-ConnectionGUID: eZtNM6WxQFu5KRGWcut8Uw==
X-CSE-MsgGUID: QT14ZwRmSQyPNO35QPmuZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787176"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787176"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:02 -0800
X-CSE-ConnectionGUID: Sk+oapY6R+Kmget4TxndWQ==
X-CSE-MsgGUID: DwOCGyT6TdKEfYCcYOgXhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699546"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:00 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 01/12] usb: xhci: debugfs: Expose the USB3 tunneling ext_cap register value
Date: Fri, 11 Dec 2026 18:08:43 +0200
Message-ID: <20261211160854.1094953-2-mathias.nyman@linux.intel.com>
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

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The USB3 Tunneling Support Extended Capability ID 18 features a single
register. Expose it over debugfs, if supported by the controller.

Reviewed-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---
 drivers/usb/host/xhci-debugfs.c  | 9 +++++++++
 drivers/usb/host/xhci-debugfs.h  | 2 ++
 drivers/usb/host/xhci-ext-caps.h | 1 +
 3 files changed, 12 insertions(+)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index 2aa01d99f23d..b2627be84655 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -82,6 +82,10 @@ static const struct debugfs_reg32 xhci_extcap_dbc[] = {
 	dump_register(EXTCAP_DBC_DEVINFO2),
 };
 
+static const struct debugfs_reg32 xhci_extcap_usb3_tunneling[] = {
+	dump_register(EXTCAP_USB3_TUNNELING),
+};
+
 static struct dentry *xhci_debugfs_root;
 
 static struct xhci_regset *xhci_debugfs_alloc_regset(struct xhci_hcd *xhci)
@@ -816,6 +820,11 @@ void xhci_debugfs_init(struct xhci_hcd *xhci)
 				   ARRAY_SIZE(xhci_extcap_dbc),
 				   "reg-ext-dbc");
 
+	xhci_debugfs_extcap_regset(xhci, XHCI_EXT_CAPS_USB3_TUNNELING,
+				   xhci_extcap_usb3_tunneling,
+				   ARRAY_SIZE(xhci_extcap_usb3_tunneling),
+				   "reg-ext-usb3-tunneling");
+
 	xhci_debugfs_create_ring_dir(xhci, &xhci->cmd_ring,
 				     "command-ring",
 				     xhci->debugfs_root);
diff --git a/drivers/usb/host/xhci-debugfs.h b/drivers/usb/host/xhci-debugfs.h
index 7c074b4be819..ca6b7f2da8e3 100644
--- a/drivers/usb/host/xhci-debugfs.h
+++ b/drivers/usb/host/xhci-debugfs.h
@@ -70,6 +70,8 @@
 #define REG_EXTCAP_DBC_DEVINFO1				0x38
 #define REG_EXTCAP_DBC_DEVINFO2				0x3c
 
+#define REG_EXTCAP_USB3_TUNNELING			0x00
+
 #define dump_register(nm)				\
 {							\
 	.name	= __stringify(nm),			\
diff --git a/drivers/usb/host/xhci-ext-caps.h b/drivers/usb/host/xhci-ext-caps.h
index 67ecf7320c62..22e53a750e2a 100644
--- a/drivers/usb/host/xhci-ext-caps.h
+++ b/drivers/usb/host/xhci-ext-caps.h
@@ -40,6 +40,7 @@
 #define XHCI_EXT_CAPS_ROUTE	5
 /* IDs 6-9 reserved */
 #define XHCI_EXT_CAPS_DEBUG	10
+#define XHCI_EXT_CAPS_USB3_TUNNELING	18
 /* Vendor caps */
 #define XHCI_EXT_CAPS_VENDOR_INTEL	192
 #define XHCI_EXT_CAPS_INTEL_SPR_SHADOW	206
-- 
2.43.0

