Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309007;
	b=LwURmUAjlHRyo1WpfSGGa5wPXGahnE5uEEOl9VL5s+fwH1GFy/ASTQjKxEwbkseMdR2P
	 3pgGDAQjwNOkGmxQ7eTCsmDtltVGc0uRtjpDgyz1rOtvI27peu6HA/9bdK0WxgpKP93eK
	 C27TRb+hgqPdVDBW/Sj1bw/fwwRRHkDslGCq2ylIn65kccGZ33w4FEksw7GiQ/mkRJn4+
	 iqPKhsw+WdXj3y2aFkK0ZlarN3/OkuJmCydvjystVbr/BM7aARXcjYhRHRRY5qaj4Qgpr
	 MxfyC2Bz13YVOq1N14Z0VkYQHDFLundL3Mf2T4ktgt4b7BwNaaduZvVW2QnP62msD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309007;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yIBThEfYY5/7ueYuLLECU3s8mTOBGADnbqNd7MkF/cM=;
	b=0GQCKaHbDSM/zn9F8F3ixyuS01SpoUVvItjVzEuBRqhLwnqQsaeNwBiNWLHXP7Lp7bja
	 76pwvtvbl097deLTRUVl0520xoyrf4G0QfHPs2EOnu1bMZQiFoY+HS5M0V8x1c0uYJNBK
	 X5jrUzgKVo6Z0k53qE9KYT1kcbhjCOUjHaUETDR2or7pxyLyok+ztW2eJXEdAW6mGAjm/
	 boYwu08BMRWeOGmshPqlH2Juf2aHY0K4x4KF2+GKwe3/+jPubtCgCuLpi78qzDLhIwoeN
	 S1F6aE40DDSagCF7NFg+s71vkK5EUm3cKVU9dHUExvqdsX187Qj1xmbmmcJMwwAhhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Av9oIjy/";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261D9606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Av9oIjy/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309007; x=1827845007;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yIBThEfYY5/7ueYuLLECU3s8mTOBGADnbqNd7MkF/cM=;
  b=Av9oIjy/r8Exw7btQno/cvK0wxCsrWyTvWPny8J7+y2qoIK0YzeY2/4f
   NbokEle78UGqi1BG0Ww7/Xd77wRcRd425ICy5JEcyJvU7zQQHT4hG88ZQ
   akdYTJmxiuCaVWxqc91Oi4xhU4whlLuQOg9/g1hhtIbowwkAg7oVZ1qV8
   B7xtb7qN4vIFgKp0rpn8eow6DTV2rBjAQE82c0z9vgDryo++edC5uUQ3P
   6OEEY3JlSTIJUy9CnYZ3faN69juGjIjcFMtvfMA61nFOYgYH9BQDttUPM
   tnzxs+Ra8WbeQbkZJEQqMerCFcblzxlJ/VZpgk1zxf66z91RHOIxiTGVN
   g==;
X-CSE-ConnectionGUID: ghN/d8coQvq1DH7/Suyazg==
X-CSE-MsgGUID: jjdOZFDBSmqo2ArjNfvYvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182616"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5182616"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:43:27 -0800
X-CSE-ConnectionGUID: wPClirk7QOiLlXUczNVgfA==
X-CSE-MsgGUID: yjjUW3rnTwujMfhfquhccg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14024128"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 06:43:26 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id D117E98; Thu, 03 Dec 2026 15:43:24 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH v3 01/12] usb: xhci: use BIT() for single bit port register flags
Date: Thu,  3 Dec 2026 15:42:33 +0100
Message-ID: <20261203144244.1680587-2-niklas.neronin@linux.intel.com>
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

Replace open-coded (1 << n) shifts with BIT(n) for the single-bit flags
in the PORTSC and PORTPMSC register definitions. This matches common
kernel style and makes the bitfield definitions easier to read.

BIT_ULL() is not needed because all port registers are 32 bits wide.

Multi-bit field masks are left as they are, converting them to
GENMASK() is done separately.

No functional change.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-port.h | 44 +++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
index 889b5fb0fcd8..45e081a9c510 100644
--- a/drivers/usb/host/xhci-port.h
+++ b/drivers/usb/host/xhci-port.h
@@ -1,15 +1,17 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 
+#include <linux/bits.h>
+
 /* PORTSC - Port Status and Control Register - port_status_base bitmasks */
 /* true: device connected */
-#define PORT_CONNECT	(1 << 0)
+#define PORT_CONNECT	BIT(0)
 /* true: port enabled */
-#define PORT_PE		(1 << 1)
+#define PORT_PE		BIT(1)
 /* bit 2 reserved and zeroed */
 /* true: port has an over-current condition */
-#define PORT_OC		(1 << 3)
+#define PORT_OC		BIT(3)
 /* true: port reset signaling asserted */
-#define PORT_RESET	(1 << 4)
+#define PORT_RESET	BIT(4)
 /* Port Link State - bits 5:8
  * A read gives the current link PM state of the port,
  * a write with Link State Write Strobe set sets the link state.
@@ -30,7 +32,7 @@
 #define XDEV_RESUME	(0xf << 5)
 
 /* true: port has power (see HCC_PPC) */
-#define PORT_POWER	(1 << 9)
+#define PORT_POWER	BIT(9)
 /* bits 10:13 indicate device speed:
  * 0 - undefined speed - port hasn't be initialized by a reset yet
  * 1 - full speed
@@ -66,21 +68,21 @@
 #define PORT_LED_GREEN	(2 << 14)
 #define PORT_LED_MASK	(3 << 14)
 /* Port Link State Write Strobe - set this when changing link state */
-#define PORT_LINK_STROBE	(1 << 16)
+#define PORT_LINK_STROBE	BIT(16)
 /* true: connect status change */
-#define PORT_CSC	(1 << 17)
+#define PORT_CSC	BIT(17)
 /* true: port enable change */
-#define PORT_PEC	(1 << 18)
+#define PORT_PEC	BIT(18)
 /* true: warm reset for a USB 3.0 device is done.  A "hot" reset puts the port
  * into an enabled state, and the device into the default state.  A "warm" reset
  * also resets the link, forcing the device through the link training sequence.
  * SW can also look at the Port Reset register to see when warm reset is done.
  */
-#define PORT_WRC	(1 << 19)
+#define PORT_WRC	BIT(19)
 /* true: over-current change */
-#define PORT_OCC	(1 << 20)
+#define PORT_OCC	BIT(20)
 /* true: reset change - 1 to 0 transition of PORT_RESET */
-#define PORT_RC		(1 << 21)
+#define PORT_RC		BIT(21)
 /* port link status change - set on some port link state transitions:
  *  Transition				Reason
  *  ------------------------------------------------------------------------------
@@ -94,9 +96,9 @@
  *  - U0 to disabled			L1 entry error with USB 2.1 device
  *  - Any state to inactive		Error on USB 3.0 port
  */
-#define PORT_PLC	(1 << 22)
+#define PORT_PLC	BIT(22)
 /* port configure error change - port failed to configure its link partner */
-#define PORT_CEC	(1 << 23)
+#define PORT_CEC	BIT(23)
 #define PORT_CHANGE_MASK	(PORT_CSC | PORT_PEC | PORT_WRC | PORT_OCC | \
 				 PORT_RC | PORT_PLC | PORT_CEC)
 
@@ -105,18 +107,18 @@
  * Sx state. Warm port reset should be perfomed to clear this bit and move port
  * to connected state.
  */
-#define PORT_CAS	(1 << 24)
+#define PORT_CAS	BIT(24)
 /* wake on connect (enable) */
-#define PORT_WKCONN_E	(1 << 25)
+#define PORT_WKCONN_E	BIT(25)
 /* wake on disconnect (enable) */
-#define PORT_WKDISC_E	(1 << 26)
+#define PORT_WKDISC_E	BIT(26)
 /* wake on over-current (enable) */
-#define PORT_WKOC_E	(1 << 27)
+#define PORT_WKOC_E	BIT(27)
 /* bits 28:29 reserved */
 /* true: device is non-removable - for USB 3.0 roothub emulation */
-#define PORT_DEV_REMOVE	(1 << 30)
+#define PORT_DEV_REMOVE	BIT(30)
 /* Initiate a warm port reset - complete when PORT_WRC is '1' */
-#define PORT_WR		(1 << 31)
+#define PORT_WR		BIT(31)
 
 /* We mark duplicate entries with -1 */
 #define DUPLICATE_ENTRY ((u8)(-1))
@@ -135,12 +137,12 @@
 /* USB2 Protocol PORTSPMSC */
 #define	PORT_L1S_MASK		7
 #define	PORT_L1S_SUCCESS	1
-#define	PORT_RWE		(1 << 3)
+#define	PORT_RWE		BIT(3)
 #define	PORT_HIRD(p)		(((p) & 0xf) << 4)
 #define	PORT_HIRD_MASK		(0xf << 4)
 #define	PORT_L1DS_MASK		(0xff << 8)
 #define	PORT_L1DS(p)		(((p) & 0xff) << 8)
-#define	PORT_HLE		(1 << 16)
+#define	PORT_HLE		BIT(16)
 #define PORT_TEST_MODE_SHIFT	28
 
 /* USB3 Protocol PORTLI  Port Link Information */
-- 
2.50.1

