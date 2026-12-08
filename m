Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725354;
	b=CMYNA7FvleOdNvjPT1noqXcv2O6H7s/zq+1GL9elnNixSWfQm6lfmwGw9IKv/Mi0hXTc
	 Yy9pFHdndkn9jYWLMp2E+X7FmZwJddOuFL/48mehxG/53O4Eu35vvZFPWBXgdFYe02C6N
	 f5mrSs0tB7oZHSm4lAiSIX5PfdLpzGjWLJx/Msc9vSKFqGXO19MUAhWcNmyK0jE6iIgT0
	 Ya6bXdnJjeT01JpF/ZlBh1FrQ2Vb+vV/65x8plWLInWgIi2mnq7pZEJCJBXVMLErqxkg0
	 LDfTQguXVpb7n7hUEIccaLFEpmKT2XV7BdGvG4KTPh06L2ryly5hVO3pm38vfTaWoKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725354;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/HI0qs7Lj88OlOCUpDEnSZHwWI9GqnGT47fTVX8N2S8=;
	b=BCl1jAL20j8o/2xOn9bbav1GYoJDjOmiqUXVgMWSBa6fZ3E/Di3dqXmfkTUcRkqWrM3S
	 7D7vQ7vqtt++FfBCO4MacSlu1Bors0xNHdNKN5bG7WpVWS0f8M7FQnHO+oAJ6/yqD6DPd
	 zFfK/eQOBL7RLyOSY3IDG/R57b5LeFcVu+uhB+E3WXrqUA365sxEdNEwNOI1Py1U2bDsf
	 nTwRVqM9RI64I2yHpy7c0udBsji1vHn2Qd3U6MCcPM2jp9yxfdOlEWEjeKxjFxTdrlOVy
	 ZT9ht/aFr5UPwic6cytRTMAMiRfwtkco6VZG1EzYyge91TND7T/bXu1qUYy/16fNTlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=NytmZ+E3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.87
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022087.outbound.protection.outlook.com [40.107.75.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBFA606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=NytmZ+E3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjnt9Nzgo1So+epPAYEGWhcb1DZ1JTqN555AzPil9R87tbNUxo77HcB15wO3FcG+Pqx3LJ0S8rcgGhkXHRV5Qd3d2UbmYjOg49TMyA7ch/a8Xi7bd4OkldIrgbWyNV5iuiYMdtMeWNyzIrFNw1jzCpUU8zaJ+GirGjmj5DX8n3l3mtDheGIQPeTjmWBfgRGUun7Rr3nL7yE3BR59oG2sGRI4US54Goj9BGFntrqRb67Rfh0g6I1l5zIUpRPdXh9nOip3azX3jLAJ1mmYZw+Sd9Tr551jyRxv9AQasKv0Hm8Nxhh+EdhGtIh0Yqtc2gBZAyCDtExx6YtOd6/awWkqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/HI0qs7Lj88OlOCUpDEnSZHwWI9GqnGT47fTVX8N2S8=;
 b=hkjJ/vvfS2vBaoavH2kaLdFMbVjo7zJKhxs+KjI9jQclDDlHL+pbWgS9p/v0+dDwpD3FtkBY1tK8rl/9G7EfjF9sidvOLdtrka7ngn54EOrFME/ju/eynexDU7e99Da/gMR9K5hdkmuFZ0mQV8PiPWb0qcMKwO+glR7Qg2v5Z3eRcen6aEDRHAz/5AYFQDI8cO+WbweGTLYYdUEsJwdS/O8x0emkyo/XiGQ0RX0zkyz9glUtQ/gpaBHScTZbP/8Wgaux982V7B2UGS+s8qUS5ykMGxjrtwBcLmwlAF79SFcWOFnnvMnF98Et275epmRiHLfaS9fOa8UzuCowYgzepg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/HI0qs7Lj88OlOCUpDEnSZHwWI9GqnGT47fTVX8N2S8=;
 b=NytmZ+E3ez6XzEPGnDpxfVrXKkScK2moFGZA/scp5WnXrDHQ1gagOBQQjOnOD3qW68Emc//klGh54QbFD40ZAgRXV0vnJKcafHOTY7ax9TRZduPmT7BSnd71t+h5YepRYtH9+52PR/DgEF3rNIDTv7ogG1jx0WPL0CNLlmEMjKgkNpVzFoOzEYXKF4/u/nwKb+9XFG/g21MUyeeEsqyzYqfJJJhStv65w/iNE/dHt+4Qold2ZYrE+O+smjUb9pXcV89u03y638HEY4qu6Efg6m/CyuqIsSzreRuLoYSQKL0hQyg03pdZO2W3w6gkhwZacyP2eb/cpV2Vs7SAR8ilJQ==
Received: from SG2P153CA0052.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::21) by
 TYZPR04MB7073.apcprd04.prod.outlook.com (2603:1096:400:452::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:22:29 +0000
Received: from SG1PEPF000082E4.apcprd02.prod.outlook.com
 (2603:1096:4:c6:cafe::62) by SG2P153CA0052.outlook.office365.com
 (2603:1096:4:c6::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Tue, 8
 Dec 2026 10:22:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 SG1PEPF000082E4.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 10:22:27 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id 9D20334F;
	Tue,  8 Dec 2026 18:22:26 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v2 2/2] xhci: increase xhci_handshake() poll interval to reduce timeout overrun
Date: Tue,  8 Dec 2026 18:22:13 +0800
Message-ID: <20261208102213.14704-3-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208102213.14704-1-henrytseng@qnap.com>
References: <20261208102213.14704-1-henrytseng@qnap.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E4:EE_|TYZPR04MB7073:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 34e472f1-3aac-4550-2074-08df55152899
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|22082099003|18002099003|10067099003|55112099003|261022105027099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	wQR6VrHTrdG8T26jRrtxNGvV4yJbWIOGwz/LRlewls4jOskCmu/lW+SPLgcldPoDvH6dSAelpbO2BxaBXCy43rMTxy9vzuSUR+/4lryQXgeVOlkZFpT2CIHpaeZW1z4460RT/EN6CT39Au99PmeUU77P9Q7/SkxOPoMLmXNMPxBfneuBq62frkmyxqyi6a1rtHgeJ7QvN///5kGBe3+Mq2EgjaPdUz9ZCtKfGEKG2qAkcvRpcTvzZpxFhAfh74p9gp+jc5nrA3QK4tS6PitZZxFWfZmmqiE5oTOTvnCTzm5u2dq7tfMglYSK5GRWLB8ok/wCwtfIEgYqNTNF70goKjJVjhuy/YFLyA39ZHojQzhupnmQMx0eEqgFwmueFEaT0UVFY/Lj0e4KoCl7WuQsS0USFvPm8mXBA7wDSlJ4j0LUP+wc9WkrhbqJYqeaL1+UNLhJ5CndCKALailMHSkSWJDNTtTwyM8WSiyLrBs3G9Fp8qJ0n4uHYNmKbJonX8rAPRwQVwZJVZtLVVSa57797Tx7CcucKO9LMTy7yjnnuHziw6rVjFfng8/oyXX1hhIgLJIbRkrYW1oo4M5xxXISvTa7ROtrHmr23G7/0Xv+fVxC0qs6HfwbaRUi2UcU5d8jIKxL0Nbegjy19+8s6fwI9+4eAbGYGcfqYwSBMBAmIuE=
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(22082099003)(18002099003)(10067099003)(55112099003)(261022105027099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+/PKgh+K++ZdNPxNiZ0ob/HF6S+MriFVNfZ1bQbQL3YGLLo9ryuh2T0U032pEJDwrK8WixeOdhjRIftYPDb0TpU/sfDCTTX4w8BYncYv+By2j1k7A7Ds+lEsidmRph4vhtSfzDF9Dmq5nGFWkMHvsgfl0dsJSo6PhlwpQL5pd2m/eDy0kkSP6/qtu4sCuX4DS6Wt+wYQ2jblRKTuE4iajIhY2bNmDyZHGQlZTJVTAATjlxnX/L+bg1r0gkZZwNZOU5iu2a+FbRfjdDsg5HP9MBTj7pq4epS/hgi+eJd9ko4JPKgoCoQ1DXLplXc2xanTz8bL8JQyB/0br8jtrDgekT1Oiv+LHvlCSkIdg6s/d3gfdLzFNjhI4ZO9aQ2Qmy5498Q4H8fe6HBOwnz9kEPgox/a9ihRtzzKNC3RZiYnt35Kuy8HL/thn0hsv4W/i0pD
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:22:27.2388
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34e472f1-3aac-4550-2074-08df55152899
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E4.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR04MB7073

xhci_handshake() polls the register with readl_poll_timeout_atomic()
and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
to use readl_poll_timeout_atomic()") moved it to this helper, which at
the time computed its deadline with ktime_get(). Commit 7349a69cf312
("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
replaced that deadline with one counted from the delays, which does not
include the time spent in readl().

On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:

  [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
  [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Increase the delay to 10 us, so that it is larger than the time the
read takes. With this change the same handshake returned -ETIMEDOUT
6.05 s later:

  [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
  [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Henry Tseng <henrytseng@qnap.com>
---
v2:
- Increase delay_us to 10 instead of open-coding a ktime based loop
- Change the subject from "xhci: make xhci_handshake() timeout
  wall-clock based again"
- Was patch 1/2 in v1

v1: https://lore.kernel.org/linux-usb/20260930101752.15794-2-henrytseng@qnap.com/

 drivers/usb/host/xhci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 004fef2db7cf..47e3ba5a0ee3 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -91,7 +91,7 @@ int xhci_handshake(void __iomem *ptr, u32 mask, u32 done, u64 timeout_us)
 	ret = readl_poll_timeout_atomic(ptr, result,
 					(result & mask) == done ||
 					result == U32_MAX,
-					1, timeout_us);
+					10, timeout_us);
 	if (result == U32_MAX)		/* card removed */
 		return -ENODEV;
 
-- 
2.43.0

