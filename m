Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999037;
	b=m+NkcTPM/cgaoKHPNby3RqX/J/zvpbb6373WR4/fTsawKRU11JNvX81h55C06QFiTMrj
	 ARU/voomZVHBWUHh+8da23Ts+dPRvXg9e3j3o/oYG7iG4+D24KF/8TipSb4+UI9UVPJ5F
	 7iVyh6QbXNh4Th6XiS7V0Xd7S9fnaq25WThWdw7meBw8bD4Adf/y1UWB21wwLGpK1rf2+
	 d3Vrg1CchixTD8KdgBaWaTH6kGvZ5FNP69+4dOlk/UeukcvPsqeG70IdUYYn2Qy5sWTm5
	 bDKf6p0pJZT05Bb4kFRBwcerZ7ivbXgRCDvQPgS80ZwZV5ieP5FJxGMNAaZTg4g0CFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999037;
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
	bh=VlE3cGSlX6cx/l9wN4kXLvr1irITqKPoM5uQN/GH/8o=;
	b=FCZRfjsSnaoZ5gK+C0Zwy9oin5QaapxJNy3j3FRJ4ykWy/zcxYbSh6sBPzsXw2/YFr6o
	 fXKH/yVuxQK3GXTLELkf7L5h4afTQ2n3piw7vJ2MIu0lgVYeqW73JG6ZZM3PU/Jj23PQS
	 i802jdK0tNo5+AXe7lLwBrkyL9zbf/wHK6uAHXz4YFSs7YrIbn0oFrI11F1FydTb4oS8M
	 7NQ6jHz4SC48vQVSinSLcJI0EquqFPiRcJLVxiLBmSl0ifYcAnsRhwg1M+S360LpW0IPj
	 /mbISYHqZ4eFcrfQ9mfVE+Tmj6LIRhLTA1DuMAQ0rfQjeIEV8q1qR9Hp8HbrWPMVNfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="Ccy/aZxg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.11
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011011.outbound.protection.outlook.com [52.101.65.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09C4606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ccy/aZxg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bf2CIEREmel0MPaYZLE654244gKm3RTU6OLS0n3mT7UPyE5XXVIYxSVIRoyp92LIFMLtW2IeSK2qFWcif1OsLGroK+EXVeCLaZFEZx07WEuyWKt+nBpUDJoqowO9Bw7gj6e3VP4+hPBVC+Xq3KsJzQz3gNV3do8o3DIZ7Q9V91xMZSu2zC9GCd+C9QBa01UPHEcxTuFxELS+C7VEJVcdPbzBVJJ/R5PrA73LytScxxCxUn+6uxAvTOOoUPo96qvEjQvN0D/1+uEtQnKcPXLJC8ZcKu+TqcSRzWXORUAjNOch8tvgXAwP/D5ETekLd2a4fvy70m2PQg2GYhJD3sCOeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VlE3cGSlX6cx/l9wN4kXLvr1irITqKPoM5uQN/GH/8o=;
 b=UOI5CXIN2lMB4JAxbfCY/odjh5GmHEhl7pyIUyYGxxhqb45IOLZDOHuqOEdY2Dl5ZODaOA6W5T68Qc0IIEsM0xwA4pD92Ee0PMqex4MNgxe8+QGZt8s4jYMafF66QnOWDwVWwE4OOFh3ovwWxjqNJDrBKIQOGO6a0dDFl0P88xam4rjt68msb9orKg52b5ZogEQFWK918APnD3LY07G36/H3s1283RQNuenyP4Khr/uxHzO5/s16DMiycGwomruMiaWsF0WsiTORQNVOoy2lGDy5ZJDOcHWOvNh2P/jXfMjyZi4hW4s97R9tjFRjVdRcoc5zB6Rmlf2n3osmWgb+4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VlE3cGSlX6cx/l9wN4kXLvr1irITqKPoM5uQN/GH/8o=;
 b=Ccy/aZxgCA0vQ3xBKTYDqu1yqFqnCCyY6LUVqGbccEXxlhUisRgfYurXUXxlxCH59lB/r6VjeFW5Rb9aIX1SddTmamxfsmt2TbKTLYc1AwtfVXHc2jZe955A7YdQSjHEIkxUBDJfkdx4RmoJKY9n+4dcTz6yt8bTctdfoNJXgOL0k3iwmPhymGlr9c/OzOqb4HUuEMpoQTMng7A1sPcvgAq3rh9OU7Hh9NJ9i56Z6GsmRHx8sspur4oQYrzIjM6zQbfXeVKFwJhCgH87isNXVqm4YdX89nuiewQJ8qj0jbXFmrraeIJZNrb9b7dM1tYO2Ym6y4yegCOAkuijO8NdxA==
Received: from AS9PR06CA0351.eurprd06.prod.outlook.com (2603:10a6:20b:466::17)
 by AM7PR10MB3685.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:13d::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 14:23:52 +0000
Received: from ZR1PEPF0000E45D.eurprd04.prod.outlook.com
 (2603:10a6:20b:466:cafe::55) by AS9PR06CA0351.outlook.office365.com
 (2603:10a6:20b:466::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 14:23:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E45D.mail.protection.outlook.com (10.167.241.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:23:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:25:01 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:23:49 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 11 Dec 2026 15:23:30 +0100
Subject: [PATCH v3 2/3] usb: dwc3: core: add dwc3_phy_set_mode() helper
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
Message-ID: <20261211-dwc3-phy-set-mode-ext-v2-v3-2-38b50b4a8aaf@foss.st.com>
References: <20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com>
In-Reply-To: <20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Fabrice Gasnier
	<fabrice.gasnier@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45D:EE_|AM7PR10MB3685:EE_
X-MS-Office365-Filtering-Correlation-Id: 0201c92a-8990-47e3-8bba-08df579261c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261102130727099003|261102123227099003|261009223027099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	7wRcR3VW/+vjSvZdS8Y/T/UQgDkgL8wesMkpgSlXY/tIeyX4SI2ilj3E3wUSL7VDvGqVnaw9Nydn0VAv8vEz7erq+x4AwEeczH8xco/+i5zgUGzM3PX2IpQT/XP1CrCoC8o/foAB0x7ss2ENhmv/zOH7Pw0wVn3Bmjtamv6lFjRJfYPQHnpToFrsAsGcVylnPjNxgBzVPf0DmDF/rK772wNLRcwgofgNtiM6RMP1CDhNqIvOlmA70gOgRDMSc1MZejCEnqmfU0jmXdSkuCnxxcL41/8zUfIyvfWyJosCDKtCUtzd7VadBn3/LbbZESdmy5zSyL5KcK/KaCvllvsML/itpmqfDaSqRTCeeu3K4dPXGUnLobgPGY7CXwdbGUDFR6sMZFc6znE/DqjuSKJWZucy1bPhuBJumSP4oQuau35fLDVilzLUq3xx1m6mwEkhoaZEORTwf+oBe1bdDC01M3Iyt4QUUHzon5kA9B99zlCDkB06Hlakvo8k2ypsmfDWdghLg0D8rKELRGsftyWHy4Hx+/RoqjLbUHOuCOWBLr5L+ilki9p5yDw9A57h7GPz5UC0eTtQFBdXp+RQijzSd9zI/D65hdOJqh9FQ6BWrm6vLou6K8PG3NMiFeh/0uWOTfLLDw9ZrbQCtZdIzxD24Yv/twgl4377H3dwrjh2j5h3yIPbOH2iLNgIM42RX7SmWHi2Cev421dT/Zlh8C48zA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261102130727099003)(261102123227099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	MEY7mujw3WM7xzdDo+wF6gchqDmVHfSKJFD7xc9DGCd7Xl9AQDLyONVH+s+xgHNJMd6ryeSXPHafmc3mJ7O5w5v5AEdiaFNHABHeG6GaBtCqo0td6ebgqKiltR/Z3U6TE04WePCBCakHumh+X04ei6yz2DjETNKpDEJ/2ja5dZMSqv4FixkkhHD6uM9HkLKJiBUQ7zoll52qi5KqjuHVgG2MoDBIqXZdLeX+XZcbIEkEOIe0++eX8pOemfWCx4MTpTRRyHs0udeiDSBbLXqTlSARfhqqwbIWgrfTIljtu+jOpFEFC4eQyY2yWKqs94hGqTIOI6q/p7E5Z1wNSaVkjRULQDKCySERJwOXhcCX/Hml2p1dTd6lHiCqjn20eO5FIPvDpGSGXmmGWTAfJWj1TqLtYKw3Ubrgk5VdpIRSiPeIDza3LRkp66ndEGAN6lH/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:23:52.7109
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0201c92a-8990-47e3-8bba-08df579261c9
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3685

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
index 6fcf874aca3a..001beee1e2b1 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -162,6 +162,22 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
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
@@ -171,7 +187,6 @@ static void __dwc3_set_mode(struct work_struct *work)
 	u32 desired_dr_role;
 	enum usb_role requested_role;
 	bool notify_glue;
-	int i;
 
 	mutex_lock(&dwc->mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
@@ -256,10 +271,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 			if (dwc->usb2_phy)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
-			for (i = 0; i < dwc->num_usb2_ports; i++)
-				phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
-			for (i = 0; i < dwc->num_usb3_ports; i++)
-				phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -275,8 +287,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1651,7 +1662,6 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 {
 	struct device *dev = dwc->dev;
 	int ret;
-	int i;
 
 	switch (dwc->dr_mode) {
 	case USB_DR_MODE_PERIPHERAL:
@@ -1659,8 +1669,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1671,10 +1680,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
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

