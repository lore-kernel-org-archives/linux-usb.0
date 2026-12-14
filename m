Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246526;
	b=NeEkSFOZlbQ7d/zC8mqWAm5RQfVrgZ9FSwyFvbfQKfFKMc/QvR+ltFEKtywTuRP7IbrJ
	 f3iOT5XHCmBXMDJ2o1nScedzgsegsOaO2y1TqLfvCKoZ/G0N8A/M9XVzOeen6sNN5DFsc
	 jORlf8B26EAb9HuRypUwHaTh70CtplVSFWFLVDrPM6BmAWD2FVj/uf0IoGhq1boyFPqrx
	 KhYTeL2dUZm0HYz28hKb+u75+S/DAw/GhBjfIWWI6KdXlfYmc9rfkCJZE9Arx4jpVcBKd
	 PuEAkonZdo3NKo3eDCjUG9KOWEXFF5p4d1fESe2SdmMi6fVo+5CFGfQImk5Ql6sgGSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246526;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=S3oX8hIrl9hvxNkV2vZIOi8lmSZgH+GWugarDk62o3M=;
	b=QvfevfkKwUKG9gSOKbwXDAaAoemu+y5oFmeQJHXIee60XWkj/B4SmoKYWFS+I2AhZua+
	 1fbffQMeC+sGXq6hQw8BbBMHMSV6iyNBCZV/OvqaQ7y0D/5jOYSleKLmE3P4lEk52cmXB
	 4niYJoa/mw8M4TnwWXbQ9KxhN7jspBK/1uIVUabE9TQ3mU3xFwu0Vd5YNLd94J4X8VMkT
	 LTFJcY7KHXLMjDTxlQbLbJjR099ksfKQg7aGAYhUyK72f45PaszENkO+Mw2BL83apfxQv
	 R9PfYJG1KELdubDbkSp9f/7JX1x5mI4otSnXp5bUrV+WVY01nGccS424k5b2EezoJ+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="oQns/z4D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.69
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011069.outbound.protection.outlook.com [40.107.130.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E51606CEE8
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E51606CEE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oQns/z4D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uZ9CjKmJ/N2r9e7aPZNuASPT654F3zi3D0GHypSsULRQO8ijgPnDpgb1izSSEFowcpVge8f9mLGAloZpRZ5F1wr3pMg6eFkWGC4ADotgyymvxPJPncA3Mdz5axn+O2oYjC79E7XA7TlFfvzppIHcCzlXbW+LIjfU5UmEDsg7Ap9dvPRGxk6cR15htOpsJXsGXw8KDvuntkZwKQg4cTS7cZfc0AJs+7kq2YPkr6Y8lZcFlNwmPatD9Tnh9tUdKqvXNVJDd9u3VKbUlrapD4GjX/PqcDU0CknvlQuB0ywTO6NGiUVgmR0rNRxLmhKxhiU7j83+ITxjS3AiDnt0jJINLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S3oX8hIrl9hvxNkV2vZIOi8lmSZgH+GWugarDk62o3M=;
 b=I7Vtol5MFkB2ISAfCQAdwMXFRP2zGzk3lJl+EBQPipgLXjsMIJMAZfCJJsYa4mkuI1R9ksYuEus1OHBN3j1294IOCDjEH1n7zXroOiWXKhDcLieXsAS97VZRYDBmjxsQF2Eg7CKZFkYeSJRBpIb784GxYpBB3oZ+20kjZcOUwBKfUUKk5ZsgYG63UJa4PPCD5iMZ7x1vz5aS5rG42Mj5LfUXB/QISM3iELYu4AqOSYz2x5h6+6uWuESMiSN+P9Zy7hKNpDmT4scnh6fA/tvQDLOisSqJBPRga8tt2hR1gDeVOhLcgPhVacfJqc8W2JqUt9PnmducAd241+uesgdEEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S3oX8hIrl9hvxNkV2vZIOi8lmSZgH+GWugarDk62o3M=;
 b=oQns/z4D1SSQJIFv83+s8SJbdqCF0OHgZASTp8Doiy/R2Njn7vyK4/KLws9dIsKZl1VGuzd2LicsE93TfY9k2EliWveZNuEQqyQVgl73YqmhhflJ3ooujcKZAcin6vdr6NB7Z+vfAafmqYxaPtKMaEbDTBi9bYoJo23m/5J11CNaJ7AlR3PD2POHL6dX9xlY713wb/5QBngqMXrny8uRiYiXmnHRkEHBwFJxIUDuT24ke33fZyR/NOEiZsKXNTh9nCNz4XRG4XLPKauSIJEDWXEpBUyx7IplVd8jX6+gpFs65eyaRyjl6N5sRlR2NGYZJgr8ktpE3kbNI724dhMigg==
Received: from DU2PR04CA0162.eurprd04.prod.outlook.com (2603:10a6:10:2b0::17)
 by GVXPR10MB9828.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:31a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:08:41 +0000
Received: from DB1PEPF000509F5.eurprd02.prod.outlook.com
 (2603:10a6:10:2b0:cafe::38) by DU2PR04CA0162.outlook.office365.com
 (2603:10a6:10:2b0::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:08:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F5.mail.protection.outlook.com (10.167.242.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 11:08:40 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:10:13 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:08:40 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 14 Dec 2026 12:08:18 +0100
Subject: [PATCH v4 2/3] usb: dwc3: core: add dwc3_phy_set_mode() helper
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261214-dwc3-phy-set-mode-ext-v2-v4-2-880608743dac@foss.st.com>
References: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
In-Reply-To: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Fabrice Gasnier
	<fabrice.gasnier@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F5:EE_|GVXPR10MB9828:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f230980-a20f-4005-6c80-08df59d29c3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|261021123027099003|261021121427099003|261026121527099003|18002099003|22082099003|56012099006|261009223027099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kPQmRaD3FwZo8xJNjEWHmEaFvoc7mPyJ5rRCKJY3nfHbZsU6eJ8yajxyuMKHOUpsSDp6KSAzk7yuaZFsRtukKKi/SHacquNWyr34UmIMmfwETWR8qstt6XK/FicT/lOuSh8gbhDph/bOBrMyAvDSfG4fECcQYN40WRHr9wSRxZJDqK3ZO5TauILOJTlpF/Qk02yOR2xGyRPVCyAKvvmQwFhrqDDdbbdatHjX1P23ThAFAJXaCfC3jt9UY4CALOKHnx4WIo0oa8Y2PwWGIKq5NAwZhrR/HL8B6Z93NLgbPxsChqKhry7XpjcJdCYttWG/2YqLgnhcT38ESHOIIspz6urPJuU4HjEdAaCncrilUxK6Xr97zEY+tBz0Dd7t+EahlV7LnKA+MsBKj/rFNq3nX8hYD+DYZ9BvESuRE941B97IWRJN2zB2BQWxsiVesyoD2jnumkP31kj8jWweTPlVAY1m+Yj2frKQELEEl2Pll9RdiJkLR6navkZ4s++1pkP+VWmG3f+P4jH4wQDd0Qt+M/loSPYa8bU1xZjpnwgyWX2xAY9yOTHwc6rXSW2NrtRi8FyqS+oZT3Y5/F52uQomWSFShZPCDHWGOeHRRBprkH56wVFWYPC9IzyVLhEs5u9gCW/vJerXjZ8UlztNsgWQT9yL9iB9xn3Rp0YQiI57PPS4indm0/GJfKkCxXWqAsOm1suqVMHBGlGMgoy26OBuzw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(261021123027099003)(261021121427099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102130727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NQxOk/NjoRwNPDzuzmo/Jyp0yH2VNBNEEC/jdW3V8mtrNgjYVfP7jwg5RfNCVaR5vVGvhWiyw3fPIaQELZTnqQ73J9iWO98veP+3+vQP1XcKamjkSw+PZEOzbGXpC2eTFe76huPoGgahhUe4slig+4dNCrAW8Czp6LOzI8/EwGs+B6eN2rGT6ebgjRwAImkzkKlfFRrptiS96WXqPt+30bahwQPCf/IhmtO6DQ+3MuYdc41hu4F1QSDMMbapMedezYuV0iA6FCKk+R4w4orBFW6sRfJ8paDWoehaFGmFnYo6HHuQ8oxzGETQIIEhfGPH/NF/iR5Un0GMKjp7yHFOTmo7i+Pu6a5bL67ieWklOhhgM3xpyjaRS1Tm7nJApS9U41U404aQb4OvcMB5ds4V0IJ66Pnm/rvfZBgmTvSRsNr8XH1ZzQdax9YigkcxTzdT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:08:40.7809
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f230980-a20f-4005-6c80-08df59d29c3b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB9828

The generic PHY mode update sequence for host and device roles is
open-coded in both __dwc3_set_mode() and dwc3_core_init_mode():
host mode is set on all USB2/USB3 ports, while device mode is only set
on the first USB2/USB3 PHY.

Factor it out into a dwc3_phy_set_mode() helper, so that a later change
can update all PHYs consistently in a single place.

No functional change intended.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
 drivers/usb/dwc3/core.c | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 3d4a6e24abff..4dc6b064e37d 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -188,6 +188,22 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
 }
 EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
 
+static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
+{
+	int i;
+
+	if (mode == PHY_MODE_USB_DEVICE) {
+		phy_set_mode(dwc->usb2_generic_phy[0], mode);
+		phy_set_mode(dwc->usb3_generic_phy[0], mode);
+		return;
+	}
+
+	for (i = 0; i < dwc->num_usb2_ports; i++)
+		phy_set_mode(dwc->usb2_generic_phy[i], mode);
+	for (i = 0; i < dwc->num_usb3_ports; i++)
+		phy_set_mode(dwc->usb3_generic_phy[i], mode);
+}
+
 static void __dwc3_set_mode(struct work_struct *work)
 {
 	struct dwc3 *dwc = work_to_dwc(work);
@@ -197,7 +213,6 @@ static void __dwc3_set_mode(struct work_struct *work)
 	u32 desired_dr_role;
 	enum usb_role requested_role;
 	bool notify_glue;
-	int i;
 
 	mutex_lock(&dwc->mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
@@ -282,10 +297,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 			if (dwc->usb2_phy)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
-			for (i = 0; i < dwc->num_usb2_ports; i++)
-				phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
-			for (i = 0; i < dwc->num_usb3_ports; i++)
-				phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -301,8 +313,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1669,7 +1680,6 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 {
 	struct device *dev = dwc->dev;
 	int ret;
-	int i;
 
 	switch (dwc->dr_mode) {
 	case USB_DR_MODE_PERIPHERAL:
@@ -1678,8 +1688,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1691,10 +1700,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, true);
-		for (i = 0; i < dwc->num_usb2_ports; i++)
-			phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
-		for (i = 0; i < dwc->num_usb3_ports; i++)
-			phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
 
 		ret = dwc3_host_init(dwc);
 		if (ret)

-- 
2.43.0

