Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346766;
	b=tn1pmTpw/tv+t7lKJY6qT0e8uAdKMGDLpC3YW9IWCunvObUXxBpBhzjew64Tahsg1UpA
	 /1l09QUzg610o8In4kTeQJL6J1RmUVYlxrKkbxAIfWVQZJzGOEltYcNcom7a7nmdhzHZB
	 jNiCCjRGxgYLiHR8yl0R6G/Qisu+2K8Mr4OGu3A8zTeqjTgAoJ26OrrhIOumpBWLq6ihf
	 I3toNnLA1HNFzEVRXVISyaNsR7/RkkEotu1Yh+GiNWp1HyrOGkI/vlGmbP97xV3Mf8SBL
	 1olO5etvMk8VJbWr6RntvPaj7Pr9zA1OXBrNz+hd68lIuS1RzeoGGwlu20SfyLNaA0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346766;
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
	bh=BRA0UpO5u21EJt2blIMZpDfctPZv3UxX7NdkPesFqMo=;
	b=Z3nXFHy7PUqC/7p6a/HG2+Ok4X0Qir2cenedYf06Wbk+KZrA/V/dkUyYgICbxVNbXN6R
	 r4nn6JOq+tfQ9m2JAHvt+lWmybOaYHX+MVwmFRw7d941v8aPaZajM7nEtXev6dd1tEDjs
	 IzDL7QBeHg2yB95nr6Z76Le3XgVhIUWYR24ydBvyNas52T0+AAtRNxAmgHmpuM15hfSdZ
	 FbMCuOISK0b4ww0nHdhlQIO+VMzACPh1IDVPHs+51Swf9WS/gl0+1KcaESp7mWDRW4AO+
	 NfIZXMxp8JrB1mMFk0O0y5M/W3m9L6t+KNrfhbqZgFYsHWhmoQlxCVuHP24kACZKjow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="X8dZ/Qme";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.13
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011013.outbound.protection.outlook.com [40.107.130.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E68B606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E68B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=X8dZ/Qme
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NaFmIlL4Q1Qtzr5rGL1IUHV6SeBpTXtHh8R3Guw1RI7QV+dOA/pnjWbDTAooSYhQhHVZl5JIgE1p2SXOIXPbabQWimi5TMuo7vk3A9NfPUc7aQomk6ciAUt2sqMjjBzagErPYPwEwC+jGAu34JVccw3gzBmv5gv7w9ce4oXa7/RMFICFPqVCFA2ZaShvowvK3AmSeCsnVuO72VibQjXihxLivt38nNZNqZMqx6EfvMz5TlIKpiY+UAAeUvsOJVRPQpGQ0FQnYnUHcpciOwJZ/SI2oyCJH71pS4lQQg++vPULrrg/q5Rz4g4OlOTJZ/QFxC9CnGVWnkonVyrZmQxt0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BRA0UpO5u21EJt2blIMZpDfctPZv3UxX7NdkPesFqMo=;
 b=PKLWZRPOnKzCezcvXbZ3PdFhVWa60xKnf+FE1dQzsG/HnAzdsH8iJWl5wNdco7OBx7d79KC2x2AspY1wpOvCMGwtycpmj0A3b8T7EdgrQ6n3I2ec4EKwMExlrVDUA5TtRgCtCqLFt50BtcZte9U5kwNQL5Hq9fLr7MdMQcLn/RnDlblpFAmiT0BcLJh2tPjuLe4l+FK0sv4TyWOc2kjGXWgAp5Q89xxOHxPMAnsC3t+T6VEKnOzgCbrhebqvzBBaXv4PDUsd3l3H36DW8nNz/7b/TkEEhNg4GH6QsrXIkeQm+V8Jo475Ej91nuEiYG+OtgJ4lheJQ0WuftRD/oPI1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BRA0UpO5u21EJt2blIMZpDfctPZv3UxX7NdkPesFqMo=;
 b=X8dZ/QmerWmhaMvXvlyL4XhB9D1UTpbROyua0UyFj20vNrLxLQLVs/pVGf+kG5ZmzwVyBgVFltkv1CK8ZVmawQMsFS7WnA0FhsHn1zDjwxO+eNlJunoQmrS3ssDpiHvqCbJAKZuRTA5sqdBvndNxKmH5hO0KIbbdWTpAcfQNvgOBdFM6ol7b7zK6b2Qi+XGDA2++BA5zFyk+boRlg6onrg8FvxRNM2so+yCXCRVJxKY8ahV6fvKhkrS4cKIlAGbLZ19ay3aZ+dU2ioQLoOlbRSw9rseBmnQo6SMKjymcV5qSdTD5R1Ib4TcJ7FdtDlF6yldWoFvwdhj0UdM+snjuBw==
Received: from AS9PR06CA0590.eurprd06.prod.outlook.com (2603:10a6:20b:486::14)
 by DU0PR10MB6343.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:411::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Tue, 15 Dec
 2026 14:59:17 +0000
Received: from MI3PEPF00008558.eurprd05.prod.outlook.com
 (2603:10a6:20b:486:cafe::68) by AS9PR06CA0590.outlook.office365.com
 (2603:10a6:20b:486::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:59:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008558.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:59:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:00:50 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:59:16 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Tue, 15 Dec 2026 15:58:53 +0100
Subject: [PATCH v5 2/3] usb: dwc3: core: add dwc3_phy_set_mode() helper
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
Message-ID: <20261215-dwc3-phy-set-mode-ext-v2-v5-2-fbaf1679a0a3@foss.st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008558:EE_|DU0PR10MB6343:EE_
X-MS-Office365-Filtering-Correlation-Id: 3357a62e-50bc-46f4-6383-08df5abbfd6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261102130727099003|261021121427099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6KtZZNMd3WWLO1uImCrgQJaOwZ2N1SKqzFzgIuQrM/stud55lGOTIbemO1Bo+nZRv4of0eROk3y5Q6jLFWPp1y+r366MbCIqc4pKv8ZrFgeMbUbq9NvaqJDzrHWRkU5TD/DvZ6Ouw525uO3FFW03MK4+QNejSvWoljV/C2nTz0ExBqmv2PFAtBqa0h6ba6A3dNI8POqM5XVURedlqnJsg786fyRsp21YRu7A3imJDqtSpW7qKuMuyyVa82idqfcjbabybn/KW37mEHBAkN8k6Sz2B0+5bcCyQuxK+AAxHWp3Z3t8y6nr4GV8R9NqxSQ1zKQ2Ir08+o/gEsSUEjyIhpdw9bxMywVhLiMhxJAzwUNLis91HROKdNKBSZFCDRbVBFpcAUgZdILcijgTs0FKsTIqOlKG9I/vnmyTfzgRiNzPf4BDsqChwS6TL3N+dcGqesvUcmbiFXOe7AItwGcyoV0bzIoBwg/GmG9HPkx3f3tkGJ1lThJ3gFxcd0Cs8KT2LGs3HmH2bknKcaIHMj7v2/vx7QJvYU9SX2TqlSlx8oAsKAS2J4RDagPZD/MHOZiFetXkYteXbpHMTimS1hYe9vHvZ78vNguxIyn3LE/NFHP5bDA94Ri01qn2RoQhwie08KEDS+M0F7t1f7TjhQyZPYjJcqFRy4MBHeyKrjl4i1TkTg/ZtnUuExvwYs9YhWdp9lgiPy7kiRGhsj9JkoCLeA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261102130727099003)(261021121427099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yvwm8NziJNYrrU7itxQ5XOKpsjazxE3iUkFKBdFFOWLZJK62yrx6a8wFdlVVM2PIlrTh0M9uqmXTh5FacnQzZFFnCw/62ybDm6DcjbaUwEvHyiQ8n0mUXz7Jp9qQQEqsb5jep7QwUEac6nO9drN/yLRewUMGYYgxJPnL6FYNNu36X538aTjb6JK/nGwlkvQYpR66czRAWDtLaC37IdjlXHNxrel9kDZx3YYaTyDhMKkbeTLHsde4hs1LQwQ//lzLM/Ds3pS1zNihjWjwNyVrQCz1EPzs6vTxiyRe1OjWnZET7sNQG/qLIKNwr4Bo2hdWR74Lh9T1QhvJY/Au3hyZrGXoMYlRjgyfBUGZEnhY4Kdor41cadaIaQhpUC4kv4/EQb3lGO38ocZqM5FWJoFOxROWUV1d2/V3UEluXDM2CbwKdBc91pL82FWyERuveHhg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:59:16.6474
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3357a62e-50bc-46f4-6383-08df5abbfd6a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008558.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6343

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
index 86d6fe5cf906..d2171cc15fdf 100644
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

