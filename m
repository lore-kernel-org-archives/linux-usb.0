Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309010;
	b=h5UC2jBOIbUOdZGYOq9y4dbmqIfkix/CBRzoXi6SZYGP85fE9NkwqBhymc1GfYT0RvuE
	 8bEhtD8yZlWFPQVxdk3PiuG82FZwdefdflE4Wh5YohezePIPYV3YG+RrWZyPL9x8NOCoa
	 WKQ8kLO6QzkMkDfRhQnY/KXLuWWutQ/sTsDNZByXjNn69Abcqq2t+VW20D/jjJDXue1qb
	 3GSach15oj9VCS1QYrJOSmcXTMDRb/z/GfU329hqPvgtSU/SL0d5EmPuPR6S3GrZSPbZs
	 0B8mPY6+SCB+Hdmj3Oa+YbmI+mGwk/jbvyJnX49foE3+VOhvyBsIgCO3vBagyy69s/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309010;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=STPoWZDoi7GCXcqm5cshrDx+eiYyCpMH1t0J1+q/FxU=;
	b=MQGttDonWdTqsl/pK3iMArVXeqvE2jL5G6B60LKq+vO80wXA394mL1un3rA4QDT/4wB9
	 n15J5IRE5sVe22qUj1NPlSeHfj2HF8cg1aLx3FR4XXj+8CAwVOQl61h0SE7LK85Om8Ly3
	 vlcfBcoKKw9L2SrCghTKRjijrlp4VuHj7wxuaaJygjqvCVfHoP4QNYCAiAzcpeZLI43y1
	 Z7oWHtI9aSmunSHOwbMSSC9ssYyJU36iPlHG0e0hZR7RKnG6ymCBN32/yEKNkpJU4X97o
	 T3kkVPV+Vu4OVFJsxWzxUSNqT31jVLk3ZCRLqu0BI3oK0asKMwPxTy3kPnu2q6jGXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkMXARm4;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DD5606A33E
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DD5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkMXARm4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309010; x=1827845010;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=STPoWZDoi7GCXcqm5cshrDx+eiYyCpMH1t0J1+q/FxU=;
  b=OkMXARm411xrX88Sdxx/dqUJPhJlgjOACRyrG+roJHw7w1jtCnJqqA7/
   vUM93lFp8XTDjdMoGpRwJ9MTfPjpeNrl2ELNon8Wgp15KUnCMnBPBTUKd
   dp39r8qnhb6f4BiMmLBUjdJYGhbiV4SH0HIB9vi7I4wD3Vv+PQD472u3K
   lSQdMf/mJHn/XBWJ1P8mu5Zv7ETMVPOk/hkmtc9YEl0Vg04/g+ktmhwll
   wPrGVttQ5aU2lKFHYkLjPFzNz22GLgrcywK2pxpyOOoPu9fh3W1q9DG7E
   X7VrElYHUed53tqUxGMsxfnrA2SoS5pI1NlVK0S5yL1b6UrX1QdVoto0a
   A==;
X-CSE-ConnectionGUID: EBL7+HCoQ6WBNiveyGFMZQ==
X-CSE-MsgGUID: eMYjDNQfTX+KmM3xPFtjBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182625"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5182625"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:43:30 -0800
X-CSE-ConnectionGUID: KcxvkMfHRCma3008SgHz0w==
X-CSE-MsgGUID: WtfXy60WRQWMESlzdLqdFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14024143"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 06:43:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id 1D49F9D; Thu, 03 Dec 2026 15:43:28 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH v3 08/12] usb: xhci: rework USB2 PORTLI macros
Date: Thu,  3 Dec 2026 15:42:40 +0100
Message-ID: <20261203144244.1680587-9-niklas.neronin@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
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

Replace the PORTLI_RDR() and PORTLI_TDR() helpers with GENMASK() based
field masks, and use FIELD_GET() to extract the Rx/Tx Data Rate fields.

The macros are renamed to PORT_RDR_MASK and PORT_TDR_MASK, matching the
naming used for the USB3 PORTLI fields.

The RDR and TDR fields are only defined for eUSB2v2 ports, i.e. when the
controller reports E2V2C=1; on normal USB2 ports the register is RsvdP.

No functional change.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-debugfs.c |  5 +++--
 drivers/usb/host/xhci-port.h    | 13 ++++++++++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index 8a73d3ee3481..02729682c7e2 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -407,8 +407,9 @@ static int xhci_portli_show(struct seq_file *s, void *unused)
 			   FIELD_GET(PORT_RLC_MASK, portli),
 			   FIELD_GET(PORT_TLC_MASK, portli));
 	else if (xhci->hcc_params2 & HCC2_E2V2C)
-		seq_printf(s, "0x%08x RDR=%u TDR=%u\n", portli,
-			   PORTLI_RDR(portli), PORTLI_TDR(portli));
+		seq_printf(s, "0x%08x RDR=%lu TDR=%lu\n", portli,
+			   FIELD_GET(PORT_RDR_MASK, portli),
+			   FIELD_GET(PORT_TDR_MASK, portli));
 	else
 		seq_printf(s, "0x%08x RsvdP\n", portli);
 
diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
index 23986b8ed36d..63efb0170c3e 100644
--- a/drivers/usb/host/xhci-port.h
+++ b/drivers/usb/host/xhci-port.h
@@ -158,9 +158,16 @@
 #define PORT_TLC_MASK		GENMASK(23, 20)
 /* bits 31:24 - RsvdP */
 
-/* eUSB2v2 protocol PORTLI Port Link information, RsvdP for normal USB2 */
-#define PORTLI_RDR(p)		((p) & 0xf)
-#define PORTLI_TDR(p)		(((p) >> 4) & 0xf)
+/*
+ * USB2 Port Link Info Register (PORTLI), xHCI 5.4.10.2
+ * Fields are only defined for eUSB2v2 ports (HCC2_E2V2C = 1),
+ * otherwise the whole register is RsvdP.
+ */
+/* bits 3:0 - Rx Data Rate (RDR) */
+#define PORT_RDR_MASK           GENMASK(3, 0)
+/* bits 7:4 - Tx Data Rate (TDR) */
+#define PORT_TDR_MASK           GENMASK(7, 4)
+/* bits 31:8 - RsvdP */
 
 /* USB2 Protocol PORTHLPMC */
 #define PORT_HIRDM(p)((p) & 3)
-- 
2.50.1

