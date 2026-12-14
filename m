Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246568;
	b=aNMWU7t0ufT/PsVWuLNYyIZnnID1fezXIpp/XptD20HtYc7HsvGMSOXHtCFak0+Yo3Nc
	 eimPjN90Q4zYLJkhE/QLAYMCCZqJc+12m0XaDPUdBFtXWp8oz8E39kqdHtpG5wxdzBr7K
	 nBN61QzUQuzojRAybasNnkIL0L/g4V3ppGdAjhYWaT3fTcuE3LEb7cXKi9nbeYULr56oe
	 CpGNqDvKy115l/SkwviU7FgHHFY5njsiETTCPZTvCZL69AYyeyCES/GQMIJJWR7T77fub
	 65X2+4bzA0Yse54z5ppJtjy+bHhLA5v2zEMfkKKYFb86J1AswDzHqKNtetC/NWEICOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246568;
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
	bh=B9wBi9XjeYVl7E4WrLqcEs1URM5o3bYwXzTLZ9X/EsI=;
	b=AZnTFNpGL26L3amxKVzPEgYWYfnlAsha3saIx4nLg5f+6LRh1fvpMUmrf36YOHlQErJ5
	 amNDnxO9t7YLy7p0G4W1jFBcYepalT8UufuVp0ySnCrc+I4VtvPc8XlQSUqP27h1l1C+W
	 DZZT09GenFkht4LzeZstUbb9pcWr5VsOJEwZ3izf7MMXZh4nJYH4ycOhKoIHZKVOrPP5N
	 8Lvwgw5j191wXDGColCsW30GQRhcF5QhA77Q4oWTZ+mtM75/J9dIXHHQs3/P5e1bpuzLD
	 7VF4yx67BqkkfwvzalnAZH6gTCk+HpjRMVxj4pu0AXfVHSEb2EjJTxjMJIHk7qscyCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dIyKM1f8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.44
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010044.outbound.protection.outlook.com [52.101.84.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5057606A6AC
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5057606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dIyKM1f8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wOcuXeZPQuw4oWlWJ18ZW66PjAZ5NRaX0CodQdnQEdisWnr4pCRJ3yQpc2zD4liZR/4YpuQjGE5Rf1Yv1VwMTkgU/V9oytn53C46Z0hWWcU3tL7rWwwO4sfJNEUCf1INRamwjFcONvYaVLpEl5YndlgO5MDiLXrBJBdMSLeX1dfgXHj31hKEfjUx9t/gGDdfRu/tDy3p80mR6wlE+LS5XW5NSt586o6ylUfsj4Oqw2wVmcPGyQkHc33kmrZflJ6CQC/FTKqDQZI6l81Fctw3Ge5XMHYygncYXczrcY/2FUQv+u0datxqKqBQY/AsarImmpnvgqKW9g/5BJzLP+7Vzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B9wBi9XjeYVl7E4WrLqcEs1URM5o3bYwXzTLZ9X/EsI=;
 b=IaG0kl32Xhkf+5ZnxdkDmJHS7zj8mxtHuZHbr08bmokrkhO1buM5LFYuimQYXSjQMnso8T3SmXkEkZrJfeBVx9QcSRWHjNpZmnSX6dWyRjFmXEULqUHh0DDwx0HF9JxoEOi52fUuzloXwuo0SeNddjh+1NYsQmIpoO9n9fNsIUE+AYNyvEKvCJjtGYd/dz1Syr+iev9n03SKiVE+vxUWESL8jWHzbOkbvZJbGc8D4t9zPtVDj5uexrpcMfe7UZhbux+zVfjmnPAhlFrUr55IY0arRsND5vFu95FfoVdCKeYyt4JDARP8ihetHYOVn2utj1Z54OTNcWklAAu61AYCnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=temperror (sender ip
 is 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=temperror action=none header.from=foss.st.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B9wBi9XjeYVl7E4WrLqcEs1URM5o3bYwXzTLZ9X/EsI=;
 b=dIyKM1f8SVW2umKrXUzyBCLzRvGYFMICUdSkV1I7kAhfOV7zkFSS6MS4iSpI/bBQuBIDPOdGsIXnnCIPklm9/YJ4gO0VRJqWkvBRtL6vm1fhWDMo6O6CGrPTCYtDukVXmC1tRdV0/G0MvQEjjemUds4yJfJWxRgktveUUywS7+olQLELtzjFRy+U5Kwj1OzP23j8rM9yjF7eChU8a9yikL1EFky1XmIzfar7sDwVHB8iX2P0NSMBrWPIvtwToHaVRucSuecvCteY1i8z3qee90YEl6vAxYZjNyjYHfhUAdTVBvURGwFobOklPozyqIUnJQVudmoeTGbWOkd/iQTn0g==
Received: from AS9PR06CA0777.eurprd06.prod.outlook.com (2603:10a6:20b:484::31)
 by AS1PR10MB7936.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:471::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Mon, 14 Dec
 2026 11:09:02 +0000
Received: from AMS0EPF0000056A.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::d) by AS9PR06CA0777.outlook.office365.com
 (2603:10a6:20b:484::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:08:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=temperror
 (sender IP is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not
 signed) header.d=none;dmarc=temperror action=none header.from=foss.st.com;
Received-SPF: TempError (protection.outlook.com: error in processing during
 lookup of foss.st.com: DNS Timeout)
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF0000056A.mail.protection.outlook.com (10.167.242.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 11:08:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:10:03 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:08:40 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 14 Dec 2026 12:08:19 +0100
Subject: [PATCH v4 3/3] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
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
Message-ID: <20261214-dwc3-phy-set-mode-ext-v2-v4-3-880608743dac@foss.st.com>
References: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
In-Reply-To: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Pankaj Dev <pankaj.dev@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056A:EE_|AS1PR10MB7936:EE_
X-MS-Office365-Filtering-Correlation-Id: b62e2112-b8f9-4ce2-6161-08df59d2a3d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|82310400026|36860700016|376014|18002099003|22082099003|10067099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261102130727099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Zm9ZLp/bqYJNVLvPsy029DkwFNM+flbt/RI0NESBSTC5oE6lb1XRdQ/o7WYl/Hn49FBlDnT9mNHvxVA3VWt9OaNwukLAIIdXZjBXDaHBMPxo9jouAr8a0uilc57gHeuLV+5LQerHrid0iOOBkBZJW4sJt85JD8Ev7+ouZHUXR/1wIPqtWFqXCm9Je00TKPGAyg1hJ52c8nPgCqS0zjUzxZ2UFhiDPnHCo+dlYvroYMLRWsvBS//L1Y42J3frZrRBzIZucRVvXXu05AX+4BKo0RHdc2swaU81sW3BXedh0foAAfmSabTfTZbexBgsBMxgYMPGrht9yY3dzsc4er0UZNMvepIXOGzPt0Y0V/9IJJWcfdvbfMM3bzqD4nsPgIk1Y5K2qmeXU+hzam7LDCGyHQd1DhEoORganDSSx1nppQz/B9twO/00T//AY5Y2f3sAE4pKn0APBuov+ubz/gDHTCGZfGmqkuPS0aKbylaNI5rf2vUc7v+/vA0822wR2t7dC5xhrRi/XvqXxu0PSTUyDk32Wv4jtKZVkzQyjUINWT5F4Y+EpcQ+TI2dJeaaJMO+93o2QD6R5YqwIX8OiErKDPrEHhq/3LLB6tXYb13YgSDOHK1O4u50/tQjMqp29Fb1zqZNafZlQ3fZs0ZVJkmc09Qrml7V4LLdzfJNJZePGbQD2rJYk4EpcW57G/VHrmIZ2Z73olilblyzL0OIroHb6w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(82310400026)(36860700016)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102130727099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GbD7KTdqAFLcX9wr4q90RK70+r3wKslo52fCQ8UYfLFlIxjBUDKEpFNK1+EQLubn/4vH4OV842zgljeln40Djd4XPIgXyhhMIqPzjwts/kp4yIPhvU5x4Rr9rNX9YcvGi6cM/QxLboLKZn4e+pHPolIY0VfnfQ+dkHuW3++uY06r+9zsW8rPR/M8cNzGHDusvpHZTBZA7KEfsiGJRZxfZrqiSEuOaKmZ/rGq/jMqYT7hocGwYxkrqAwiU0/JwJCoZoHmWn0hbucaq+hwqdViL6FFZFBZJCYW7/OmKPHVRxtFe0hLdCKbmsKuv27MR1Y7SRAuxT0k09dqhnIadFI8QVS2W6WB4TM4juVIKFMJ4QyoAHWq1lgKOHouhs+ZyR6I6zqqvcz2WCuz+JViA51zpPKRTQC2vrA2mA0DeCW1ZV7uloZTR9ey8LhFQwp9qNHC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:08:53.5894
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b62e2112-b8f9-4ce2-6161-08df59d2a3d8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF0000056A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB7936

From: Pankaj Dev <pankaj.dev@st.com>

Pass the USB role to the generic PHYs through phy_set_mode_ext(), so
role-aware PHYs can update their state on each role-switch event,
including USB_ROLE_NONE when the controller mode itself does not change.

When the glue sets role_aware_phy:
- pass the USB role as submode, including on native OTG role changes,
- repeat the PHY mode update on role changes that keep the same mode,
- keep requested_role in sync with the requested mode,
- use dwc3_set_role() for the configured host/device default, the
  initial extcon state and debugfs host/device writes, so the PHYs
  never get a stale or unset role.
Other platforms keep a 0 submode (as with phy_set_mode()), the existing
dwc3_set_mode() calls and glue notifications.
Set role_aware_phy for stm32mp25.

Aim is to support role-switch for stm32mp25, to properly enable/disable
pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.

Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v3:
- The patch depends on STM32MP2 dwc3-generic-plat glue series
- Run the PHY mode update on same-mode role changes only when the glue
  sets the new role_aware_phy property (added by the previous patch).
  role_aware_phy implies skip_phy_init, so xHCI's usb_add_hcd() no
  longer resets the role to USB_ROLE_NONE (Sashiko).
- Enable role_aware_phy for stm32mp25 in dwc3-generic-plat
- For role_aware_phy, keep requested_role in sync with the requested
  mode, so a superseded role is not passed to the PHYs (Sashiko).
- For role_aware_phy, use dwc3_set_role() for the initial extcon
  state (Sashiko).
- Use dwc3_set_role() for the default role and debugfs host/device
  writes only for role_aware_phy, so other platforms keep the
  existing dwc3_set_mode() calls and glue notifications.
- Pass USB_ROLE_HOST/USB_ROLE_DEVICE to the PHYs on native OTG role
  changes in dwc3_otg_update() (Sashiko).
- Pass the USB role as submode only for role_aware_phy, other platforms
  keep a 0 submode as before.
- Pass the role through the new dwc3_phy_set_mode() helper rather than
  open-coding the PHY loops (Sashiko).

Changes in v2:
- Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
  glue of role changes from the mode switch work"
- Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
  similar implementation exist now, e.g. requested_role variable and
  dwc3_set_role().
- Handle the debugfs host/device roles
---
 drivers/usb/dwc3/core.c              | 46 ++++++++++++++++++++++++++----------
 drivers/usb/dwc3/debugfs.c           | 17 ++++++++-----
 drivers/usb/dwc3/drd.c               | 29 +++++++++++++++++------
 drivers/usb/dwc3/dwc3-generic-plat.c |  5 +++-
 4 files changed, 71 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 4dc6b064e37d..d2cf9b245627 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -188,20 +188,25 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
 }
 EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
 
-static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
+static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode,
+			      enum usb_role role)
 {
 	int i;
 
+	/* Only role-aware PHYs get the USB role, others keep a 0 submode */
+	if (!dwc->role_aware_phy)
+		role = USB_ROLE_NONE;
+
 	if (mode == PHY_MODE_USB_DEVICE) {
-		phy_set_mode(dwc->usb2_generic_phy[0], mode);
-		phy_set_mode(dwc->usb3_generic_phy[0], mode);
+		phy_set_mode_ext(dwc->usb2_generic_phy[0], mode, role);
+		phy_set_mode_ext(dwc->usb3_generic_phy[0], mode, role);
 		return;
 	}
 
 	for (i = 0; i < dwc->num_usb2_ports; i++)
-		phy_set_mode(dwc->usb2_generic_phy[i], mode);
+		phy_set_mode_ext(dwc->usb2_generic_phy[i], mode, role);
 	for (i = 0; i < dwc->num_usb3_ports; i++)
-		phy_set_mode(dwc->usb3_generic_phy[i], mode);
+		phy_set_mode_ext(dwc->usb3_generic_phy[i], mode, role);
 }
 
 static void __dwc3_set_mode(struct work_struct *work)
@@ -233,8 +238,20 @@ static void __dwc3_set_mode(struct work_struct *work)
 	if (!desired_dr_role)
 		goto out;
 
-	if (desired_dr_role == dwc->current_dr_role)
+	if (desired_dr_role == dwc->current_dr_role) {
+		if (!dwc->role_aware_phy)
+			goto out;
+
+		/*
+		 * Update role-aware PHYs state on each role-switch event, including USB_ROLE_NONE
+		 * when the controller mode itself does not change.
+		 */
+		if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
+		else if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE)
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
 		goto out;
+	}
 
 	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
 		goto out;
@@ -297,7 +314,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 			if (dwc->usb2_phy)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
-			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -313,7 +330,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -342,9 +359,14 @@ static void __dwc3_queue_mode(struct dwc3 *dwc, u32 mode, enum usb_role role,
 
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->desired_dr_role = mode;
-	if (notify_glue) {
+	/*
+	 * Role-aware PHYs get requested_role as submode: keep it in sync with
+	 * the mode, so a superseded role is neither passed to the PHYs, nor
+	 * to the glue.
+	 */
+	if (notify_glue || dwc->role_aware_phy) {
 		dwc->requested_role = role;
-		dwc->requested_role_pending = true;
+		dwc->requested_role_pending = notify_glue;
 	}
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
@@ -1688,7 +1710,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1700,7 +1722,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, true);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, USB_ROLE_HOST);
 
 		ret = dwc3_host_init(dwc);
 		if (ret)
diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
index 01ebd73198e0..e66d3f9c4ccc 100644
--- a/drivers/usb/dwc3/debugfs.c
+++ b/drivers/usb/dwc3/debugfs.c
@@ -432,6 +432,7 @@ static ssize_t dwc3_mode_write(struct file *file,
 	struct seq_file		*s = file->private_data;
 	struct dwc3		*dwc = s->private;
 	u32			mode = 0;
+	enum usb_role		role = USB_ROLE_NONE;
 	char			buf[32];
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
@@ -440,16 +441,20 @@ static ssize_t dwc3_mode_write(struct file *file,
 	if (dwc->dr_mode != USB_DR_MODE_OTG)
 		return count;
 
-	if (!strncmp(buf, "host", 4))
+	if (!strncmp(buf, "host", 4)) {
 		mode = DWC3_GCTL_PRTCAP_HOST;
-
-	if (!strncmp(buf, "device", 6))
+		role = USB_ROLE_HOST;
+	} else if (!strncmp(buf, "device", 6)) {
 		mode = DWC3_GCTL_PRTCAP_DEVICE;
-
-	if (!strncmp(buf, "otg", 3))
+		role = USB_ROLE_DEVICE;
+	} else if (!strncmp(buf, "otg", 3)) {
 		mode = DWC3_GCTL_PRTCAP_OTG;
+	}
 
-	dwc3_set_mode(dwc, mode);
+	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	return count;
 }
diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index 55036466ec7a..dce0058a32fd 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -390,8 +390,10 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 			for (i = 0; i < dwc->num_usb2_ports; i++) {
 				if (dwc->usb2_generic_phy[i]) {
-					phy_set_mode(dwc->usb2_generic_phy[i],
-						     PHY_MODE_USB_HOST);
+					phy_set_mode_ext(dwc->usb2_generic_phy[i],
+							 PHY_MODE_USB_HOST,
+							 dwc->role_aware_phy ?
+							 USB_ROLE_HOST : USB_ROLE_NONE);
 				}
 			}
 		}
@@ -406,7 +408,9 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
 		if (dwc->usb2_generic_phy[0])
-			phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
+			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
+					 dwc->role_aware_phy ?
+					 USB_ROLE_DEVICE : USB_ROLE_NONE);
 		dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -420,14 +424,17 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 static void dwc3_drd_update(struct dwc3 *dwc)
 {
 	int id;
+	u32 mode;
 
 	if (dwc->edev) {
 		id = extcon_get_state(dwc->edev, EXTCON_USB_HOST);
 		if (id < 0)
 			id = 0;
-		dwc3_set_mode(dwc, id ?
-			      DWC3_GCTL_PRTCAP_HOST :
-			      DWC3_GCTL_PRTCAP_DEVICE);
+		mode = id ? DWC3_GCTL_PRTCAP_HOST : DWC3_GCTL_PRTCAP_DEVICE;
+		if (dwc->role_aware_phy)
+			dwc3_set_role(dwc, mode, id ? USB_ROLE_HOST : USB_ROLE_DEVICE);
+		else
+			dwc3_set_mode(dwc, mode);
 	}
 }
 
@@ -503,15 +510,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 {
 	struct usb_role_switch_desc dwc3_role_switch = {NULL};
 	u32 mode;
+	enum usb_role role = USB_ROLE_NONE;
 
 	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
 	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
 		mode = DWC3_GCTL_PRTCAP_HOST;
+		role = USB_ROLE_HOST;
 	} else {
+		if (dwc->role_switch_default_mode == USB_DR_MODE_PERIPHERAL)
+			role = USB_ROLE_DEVICE;
 		dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
 		mode = DWC3_GCTL_PRTCAP_DEVICE;
 	}
-	dwc3_set_mode(dwc, mode);
+
+	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
 	dwc3_role_switch.set = dwc3_usb_role_switch_set;
diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index b32fcbf8ce21..cb05732caeee 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -274,7 +274,10 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
 
 static const struct dwc3_generic_config stm32mp25_dwc3 =  {
 	.init = dwc3_stm32mp25_init,
-	.properties = DWC3_DEFAULT_PROPERTIES,
+	.properties = {
+		.gsbuscfg0_reqinfo = DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED,
+		.role_aware_phy = true, /* Implies skip_phy_init */
+	},
 };
 
 static const struct of_device_id dwc3_generic_of_match[] = {

-- 
2.43.0

