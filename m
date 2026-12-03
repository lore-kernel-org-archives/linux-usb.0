Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309010;
	b=PMLugARCBXpE63ATat3KMCnh6jKF4f/kD4ciLAt5D8Oi39O6aOi9lLWBNCiYOOrEoy/H
	 nwWQrEIVjKd7H7NMyW9N8+w8Z0n8SsJBPcI/mWKKPiNVfgo+sQd3xBNClS7aaAqalL5fE
	 7LrqnDmO7B8Vw5/sl8e1sEHaVkHEDqgrl3qBqegzI3Pthqgyph11ucxq0NxgSeH4naPTj
	 JaQJljf6dM/BQBGxX/1mlynp/vRVZ9vk6XM9HFaTOJf17y0ATaoPfV7YIBVFkJ6fW+/vT
	 T1ebeps5dbYO6cwTRL1MPzZq18bokmiJMSVM0YNfLEFxt6LdsQ86hEa9TI0ZjTbN/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309010;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lBe8NN7s3aXIc+ODSf1NsmC33qtI3g+y+FBlSiY/ho=;
	b=wcGFGHWX5ATR9JoDsH/L9QFP8OJT2+Nqr1qH1xLk1fAhgXnkPX2LZ3ZHgtGF4FKy5lUr
	 G/LmO6qucHQ2qybOac0Y5c+lztFFPA/S0x7yNY+tIvmjdGreAQkSyJaQ4/40G9CsGa9Dz
	 sZ+242GSlZjpNNfHiTB3bhRdnOF99+H6Ragn9tzRF+UO1zRQrMV9vuLVbXa34Ifd7I395
	 bEn7qqHoimbFFVcbsbZ+ftJWSBbHsD9iXmK8CVoUVs1JqHmkKWIjdyERKa/2eSHX2ezUc
	 s2/ZbIYLbBNVvP4SNdqzqW7yN9b5yGFEfN6w1lKv5SMhVq6npTa6156TbupcNonIJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i6letrJG;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04FF606A68C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04FF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i6letrJG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309010; x=1827845010;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/lBe8NN7s3aXIc+ODSf1NsmC33qtI3g+y+FBlSiY/ho=;
  b=i6letrJGodSGxjUUjSW4arnU/jgxGlMPCC9bY4WAbnzUFBPjPeM/j5TZ
   MNamBH9/lONQ/bFX6IL13CruVIObjH+Y15eTxHLNqMDpqNM2Btu+0E9t+
   B13mUD00dlngDy+sP8eaEeEzHG4dP9khXkEY3h3LsszRvES5tANkxqKBp
   Vm1f2YLCOCFB0/aoCnNbkvcnCJArgOHNcIVs5LyVBCKDPbYbFHxyzJuMZ
   l2+dHKzUo6FC2aZughr3pLevruMibXHw2TyyXQ7BCN830SzJRY3nhWFlj
   FGCjmdHNIISAWwaWSTA3dM+XDfsVsPBi0VPrwflNZUqWYd54Hn00GMqHa
   A==;
X-CSE-ConnectionGUID: MmVwMA77T5WcBkhT6liL9Q==
X-CSE-MsgGUID: JiKES5IdTBq+orsoPk1BGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182624"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5182624"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:43:30 -0800
X-CSE-ConnectionGUID: wM8ys6UsROyDnXjZaGoW5A==
X-CSE-MsgGUID: rVdQFGDgSruKR3WnRfFpew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14024140"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 06:43:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id 9D55799; Thu, 03 Dec 2026 15:43:27 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH v3 07/12] usb: xhci: rework USB3 PORTLI macros
Date: Thu,  3 Dec 2026 15:42:39 +0100
Message-ID: <20261203144244.1680587-8-niklas.neronin@linux.intel.com>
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

Replace the PORT_LEC(), PORT_RX_LANES() and PORT_TX_LANES() helpers
with GENMASK() based field masks, and use FIELD_GET() to extract the
fields. Rename the lane count masks after the xHCI specification
abbreviations (RLC, TLC).

Adjust the debugfs format specifiers to %lu to match the FIELD_GET()
result type.

No functional change.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-debugfs.c |  6 ++++--
 drivers/usb/host/xhci-hub.c     |  4 ++--
 drivers/usb/host/xhci-port.h    | 12 ++++++++----
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index e61ee722e2cd..8a73d3ee3481 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -402,8 +402,10 @@ static int xhci_portli_show(struct seq_file *s, void *unused)
 
 	/* PORTLI fields are valid if port is a USB3 or eUSB2V2 port */
 	if (port->rhub == &xhci->usb3_rhub)
-		seq_printf(s, "0x%08x LEC=%u RLC=%u TLC=%u\n", portli,
-			   PORT_LEC(portli), PORT_RX_LANES(portli), PORT_TX_LANES(portli));
+		seq_printf(s, "0x%08x LEC=%lu RLC=%lu TLC=%lu\n", portli,
+			   FIELD_GET(PORT_LEC_MASK, portli),
+			   FIELD_GET(PORT_RLC_MASK, portli),
+			   FIELD_GET(PORT_TLC_MASK, portli));
 	else if (xhci->hcc_params2 & HCC2_E2V2C)
 		seq_printf(s, "0x%08x RDR=%u TDR=%u\n", portli,
 			   PORTLI_RDR(portli), PORTLI_TDR(portli));
diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
index 2b0522efc29a..5de1ea5d5454 100644
--- a/drivers/usb/host/xhci-hub.c
+++ b/drivers/usb/host/xhci-hub.c
@@ -1013,8 +1013,8 @@ static u32 xhci_get_ext_port_status(u32 portsc, u32 port_li)
 	ext_stat |= speed_id;		/* bits 3:0, RX speed id */
 	ext_stat |= speed_id << 4;	/* bits 7:4, TX speed id */
 
-	ext_stat |= PORT_RX_LANES(port_li) << 8;  /* bits 11:8 Rx lane count */
-	ext_stat |= PORT_TX_LANES(port_li) << 12; /* bits 15:12 Tx lane count */
+	ext_stat |= FIELD_GET(PORT_RLC_MASK, port_li) << 8;  /* bits 11:8 Rx lane count */
+	ext_stat |= FIELD_GET(PORT_TLC_MASK, port_li) << 12; /* bits 15:12 Tx lane count */
 
 	return ext_stat;
 }
diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
index d6af7b878586..23986b8ed36d 100644
--- a/drivers/usb/host/xhci-port.h
+++ b/drivers/usb/host/xhci-port.h
@@ -149,10 +149,14 @@
 /* bits 31:28 - Port Test Control */
 #define PORT_TEST_MODE_MASK	GENMASK(31, 28)
 
-/* USB3 Protocol PORTLI  Port Link Information */
-#define PORT_LEC(p)		((p) & 0xffff)
-#define PORT_RX_LANES(p)	(((p) >> 16) & 0xf)
-#define PORT_TX_LANES(p)	(((p) >> 20) & 0xf)
+/* USB3 Port Link Info Register (PORTLI) 5.4.10.1 */
+/* bits 15:0 - Link Error Count */
+#define PORT_LEC_MASK		GENMASK(15, 0)
+/* bits 19:16 - Rx Lane Count */
+#define PORT_RLC_MASK		GENMASK(19, 16)
+/* bits 23:20 - Tx Lane Count */
+#define PORT_TLC_MASK		GENMASK(23, 20)
+/* bits 31:24 - RsvdP */
 
 /* eUSB2v2 protocol PORTLI Port Link information, RsvdP for normal USB2 */
 #define PORTLI_RDR(p)		((p) & 0xf)
-- 
2.50.1

