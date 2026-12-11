Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999051;
	b=G/i4Gyn/p748zWDnvOYgpf50Kl8XnjBxuziskNlQ9e2SjpVL/8XEL3Usxy0FHCNO4MJK
	 Fvt1Me0FKwpmkm/7KNyfvmOPPB4oVY2dr5mA8XsOx2ExiTj85jWUsM2oPlbie9Gdf1qCx
	 0O76g/tv0mggAIB9U6JhKjYO/5EvJbv1jGKPg2sVLsqUep0LwNvckA4MWmUonFABpR/CZ
	 D7a9VMUSZpQtg3oSoc61zzSHlGZ14fZBgEZzA11+KXwESG+BviN59KAuHl3A2+iOa/Irb
	 i56N5aaswXpa+I8rzpbTlY4n1eGQhEs9eVW1mFCz/MXBv2MrI1LtVW5hHwCQR7pCi2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999051;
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
	bh=G8bXZVuzaOV5xt8mIzM/mvEGkLpiC37HIL99ph0rGhY=;
	b=lACn6qFDt9P93fwtKToDVsJn3IurCsfg3EdOgF6Ut/8cz97JY/TRQH1Hpr4Lgi5otxlp
	 +eNMCxvkejjFBxND+DOjUofTN4EMyH/Le4wK86Aso1FxBs/yC07T2anRzwphxBsp1GN2K
	 t42qKB3TT67v7Yua/TMusvv9MikK8RFS/MBU6xYdpT+puZUc7c0hGV24TreSautTeShrE
	 hyFQSiG/rM3n4LEi0sHuhWklRoSK08USDwdqEo6zI75jXCp3xl3LMBMYDumHLgNefcuqw
	 Mrxhge43TDQ4FNYTJ3YhHHZOygIrcLzTfwA7+rMp0JEkGmjYCZIl5IhVhr+Q04WMjGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JpYgUHka;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.48
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011048.outbound.protection.outlook.com [52.101.65.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009B6606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JpYgUHka
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KkBLaNbwCq9GfNloKHQZ0/MRA2tINKPlhLS1gLquJjD2T1GJKoVKA+w9f2+Gk4E1oqxNNcRFt6X72U8QxZK5i8cb0sEYoZHDhG8Z15nC7r1HFUvZtlynO/kWlR3zL7XSdpHAICCB7QbCKNxqI/fia4NlhEhDM/uYnvkwCtypRHyKbMt+8nho9uTp4kwLQc6VI9cEpo357CugqhuyRbAQTf4Yb2hoobjOOba836fj32XZZUSrf+qNL7lzWmTgoTJCdPWZsuKuTOcZIvO23ZRekVAc2hK0k+r6rP4gAvealtaz23X7EVz1yPnYkcoTV/OmVZ3c6t+7UswwrrLxgOLQdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G8bXZVuzaOV5xt8mIzM/mvEGkLpiC37HIL99ph0rGhY=;
 b=adxJd44Ti5zQaklqGJx5Au0iU8QMY84TaahLc3mAdqZLh1nt2wZB+3Jsq2WcFa/xPElXe6PsZQSrrupL/ylByg2FSc98pfIpJMvs6FzqmeF+fgg/6qMMLlTDXDbMzu1aFnkyYELKVYMZMX66Lo/l5BiSrS0fKPmgy0dGsegMi912CUApZQs5kM6u/Wb7hy2bTCBY/nurzPGOGwA9rVtxGJqVXZTJ+Q3pif1Xe4+Llo5l5ZhlNrdhRuTew3ziAtA2gdGDUjpgOUiLLQuwaFb4QzdXQHI0lrLX4udUjyjXANWivMW8wkT4sNM8cm1Xz5cBAEkUCaLLHfZq/smkS48ZkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G8bXZVuzaOV5xt8mIzM/mvEGkLpiC37HIL99ph0rGhY=;
 b=JpYgUHkaxUrY44FlcOoEwC6jtpZ0RO0ClNhI9bmuZSteaWja6xXOYAtB7EOSavqLyCoMdKKftXIbC35S0lQeWHrllvmGmH/OHG/vv2KBDXdHC6yiNVLhQtLUlMQ8gjwTdhI1n5Aq2rPAU+k7kCM2zAu2kUOKuRTomrSChzC2EUZQcnjAcUtD1pghEdpja9L5s2pTk6Mx8s0EI7pQK0o8/2SXXZ22XTtrnnExIl7w6e2UuILfBu7HnGKlwNYwUV2KGZ05ZklKDVg8yp6mKaz8nDwHXzKEqT1lwS88f5mqcltT3VLWxiNB8Jljm9dJr1nDmvztZwbevuSQniFoOS5Q1g==
Received: from FR4P281CA0331.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ea::17)
 by AMBPR10MB270701.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:787::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 14:24:06 +0000
Received: from MI3PEPF0000855F.eurprd05.prod.outlook.com
 (2603:10a6:d10:ea:cafe::41) by FR4P281CA0331.outlook.office365.com
 (2603:10a6:d10:ea::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 14:24:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855F.mail.protection.outlook.com (10.167.240.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:24:05 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:25:14 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:23:49 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 11 Dec 2026 15:23:31 +0100
Subject: [PATCH v3 3/3] usb: dwc3: cascade USB role to PHYs with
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
Message-ID: <20261211-dwc3-phy-set-mode-ext-v2-v3-3-38b50b4a8aaf@foss.st.com>
References: <20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com>
In-Reply-To: <20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Pankaj Dev <pankaj.dev@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855F:EE_|AMBPR10MB270701:EE_
X-MS-Office365-Filtering-Correlation-Id: 1340dd4e-78d2-4e93-ead6-08df57926996
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|56012099006|11063799006|261009223027099003|261026121527099003|22082099003|18002099003|261102130727099003|261102123227099003|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	6ZdxYRhQ6dyGdvgESyBy3rZ+UmnWyPcxMtXZTZ6ifoT4mBRfrp4lBY/X6Weg4BrUIFLleXgfIcn9COHGGyOOBSHdpzdBrYQj3sCnX5k5mHwLLMZUjXR/VReJhIATx8XI66mK15h1SS3p9a6IO+vvhVEb2dhfcnHLoED0fWlALLaV1q3JsoTF2oRgJvqFEzCD9Bj4LJdYlrcBhvsCWHfPInLJWDYxejMmzGLG9ojCTgdpBRnrJiYiB1G6GE8kJh5nvjxKmXVtpk2g4LmW8FCjLFmCQ08bjzkv6nSxbnJTGobC8hvM5kvmyiHueCZLY07HC64nki8AO0A9/53fGaAScKq8FHjRPpkGFUFz3sV0dPihx6mC1+BN6GHnSB+epkD3C713UEXmNnOZpZEZEDouR+2cPl5pyHXysJAiyPdCfDDfAz7W5kaxHuo+XlhnjQ//vJ/p5W/O5D0z9xTdBgS5GHtzB0yE1toOC/MZktI6HrU3Iq3OGmZ9memw5mQvLseR9AZQ1vCkkYpC19CJO0COP79EoDvyavrFAzAEJh2KfXsEYD+0kXSycTc5V0OB1ljtu3f4IIZOphCvFzOBCEsQ0lb9KsHFgkZXeyMRqRPFHmgCMXk/J6YRFLhJP3Xjf1vY8qfX1dhaCI4UAKIyOeebboAjOl0/79vPj2+yFMU5+QuoAOCGPK0Vb4QB/HT3s3ZRq1PfHJk2NnusedJ4sQ4Z0g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(56012099006)(11063799006)(261009223027099003)(261026121527099003)(22082099003)(18002099003)(261102130727099003)(261102123227099003)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QuJQUTOBiniyGm0spj/ixClosUc4/Qpv8iOBYIn4GQ+j7EVKjLHMZqZlRJIkoDhZdpLPl1A43QWa7QaUkMJR6yTM9ZJ+Aitt5qbec3xhG1veIne8GDPnQYg51ndWqmpxY/FiJS8IJVDOD6m9oSsDxoeGlfPDWGI8q7Ky8bKfSTvbl6l7r+9Ymf1j8rbZ+GNS8fgXU9qQQdg2Gkg5k9pPrHCeqeVhTdt19fLJV0WdxtJ6mbntvv887KdZYO0THI+pYsXzD4QWPOZgQbrgqKkYKDSFkeZfR/bkUz1TkFijXjr7yRtBAN++4ccxbiip26n8lrPiHHTKAJ+v9Q4bCaxP6Jk0IudMeY2Fahe6RicHauMhA6bKWFY3El/icdIt4TsGGieLBlI6JCh57yl1ZXyULrlG7aX8BqNS1LBf7j9KUA15kigOjSDiGpcR+te+JDUy
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:24:05.7803
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1340dd4e-78d2-4e93-ead6-08df57926996
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB270701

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
index 001beee1e2b1..faa8069d9cc8 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -162,20 +162,25 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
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
@@ -207,8 +212,20 @@ static void __dwc3_set_mode(struct work_struct *work)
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
@@ -271,7 +288,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 			if (dwc->usb2_phy)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
-			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -287,7 +304,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -316,9 +333,14 @@ static void __dwc3_queue_mode(struct dwc3 *dwc, u32 mode, enum usb_role role,
 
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
 
@@ -1669,7 +1691,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1680,7 +1702,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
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

