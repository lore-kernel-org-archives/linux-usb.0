Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920610;
	b=ShUGwdze+jPx8eMKxWy6ZCVctQnJKikA1fjQHsaZSUjMCTijnG6tzsb7mk9rtwcxcBZ/
	 DeNdwXT/8uwz/OIl31YxGBaD696b1attkLQDWHNSXMOqlSalLYmBXRb8b3xIGs12vuRm8
	 mwazd4+rbR9Wc8cGa6KxBmJeCPsQTMx4VU1Bd3/OU3PnufESwH37om9IKowHsG/+mt6kT
	 AT8FWQ1FpmT4XdTdIXJNb+6JKcFM6OXL+axWuxA7XBetMfa5FYq+9xGU8nKhX31iHNDka
	 FJJKZ7H8NOxy+2CeyZqbJ+OCXcFXfju1s7DCX34a9/pMj/M5GvtG/4vmateYM145RYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920610;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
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
	bh=ZUirEIO3ewKXdITn+ydObkbPO1fWzE8WsFAPwGJ60nY=;
	b=bW1gCr1+DubxBx6gNfYbXpZLbdmjCQXRqxI6uXnZiSbXW/hTK5tLaEZQfs1aaKUNMAE6
	 8/nJnStxXl3WouhArVNHIlWLWDJbTWsbIsbJKwdxjCKL+Avj9oSX+od+NNsiR56wlx7nY
	 B/a9y1i9aG8xS5m9NgfzuMU/gXl2IMCZXWMtK83/06L3+rjg8zTD5ual1+PO9L1T/Zdo2
	 6XQtwUqvpzu8GXck5LujZy55Bx2CSpl6eG7Zii7jj9KFsGKtuTcvi5g+cavRlbHsCZ7f9
	 9yRr1icPYS6JfR+7IJ4FIJyB64fhKpqcsMASZIvxrdVW5y3GRWoRGkt6+m2YOI7Fx0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fahMksh0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.65
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011065.outbound.protection.outlook.com [52.101.65.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8409606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8409606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fahMksh0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HnIBy3d/+szXjWDoSp4QtIGhNzMn+20nauT3+oREW8LaupaDVb89LI8vcoE8flYnpIjiMdF7+6eU2hSMKFg7F41zusUJpJWjZLCt654hQaahF6fn4qk3lXLJP3Ign3pnWaM0e1V6/i829vSqjokKIDKP74vrfeAu5dY5xZtzCbXYzD82J9aqeUpc+rndwRr+RJX9OnCV8/4Gl2L8fqre8fuJSAV26MticFEspgMNr3YVD00znOoMVm4x1bLAzNAPclyY7KuUAxCwu1nMVAlOqAlsygWehqqd4fJUTsau0rk+k8YYk6rt4SgMHQmE/neYHvxxVzOwCFhDsyp1k+QMBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZUirEIO3ewKXdITn+ydObkbPO1fWzE8WsFAPwGJ60nY=;
 b=a4C6nsttzgvikfyhhC2wrMR0DncKiZvjts+GDsiWAVNs4ruW9Sa7T7rfzCwhw7z1c6CnyJgv30RwSdK0lO8Zv5BSk/19TORth6AnR11s9mdbpFTRpuMR56tMR0ootmTRSKA7C0DUHrr8qhjql+VDnT3GQAUzqUYjtdDGTRy8ucVU2hjjIRToHxHvfr2YhzJqj0BYMYhA5FkvHwwocolzWoIw9t57gzpu6pdDFA+1/fpxApEe929oERrQp28t5sQIpFmlwQpj2KR/5oIUqfYc4iM4WA3Bcq8biDi1udRpeeQDtNFFclrSPBG8vWXZdtqY31wQb/GksZcPGHIKwtMIPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=nabladev.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZUirEIO3ewKXdITn+ydObkbPO1fWzE8WsFAPwGJ60nY=;
 b=fahMksh0ApHM7FWmlCsBz8lc1H89hB/tsSJUpXpuQm8JnuAsVnWaK9ok1sHpoWykaE/NhcQbeJIm09R9oCxS7hacOB0GeV5TtACWH/2e2BE6zP9Ux88NgoQRwgXAbP013gGOkYuhjAxwJGl2iOBtow8PWL4pcGkDA896vMZh833FkUmSzvsvMLJhDApp97dW3a9wtSkGNSwUO1SYa9VXrnHTgD4NWaLiXLDv4kDq1etxewGwKQgi8LUEZep4T1eo6zVuRfkb+5TwN9qHAloTWKIDT/QGmpAagg/9YXTLPeWnERxCPqsoJEhOoSuqNJ+JOa8E0UQN6JNhAjolftm1MQ==
Received: from AS9PR06CA0115.eurprd06.prod.outlook.com (2603:10a6:20b:465::24)
 by DB5PR10MB9715.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:653::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Thu, 10 Dec
 2026 16:36:44 +0000
Received: from AM1PEPF000C1AD6.eurprd02.prod.outlook.com
 (2603:10a6:20b:465:cafe::72) by AS9PR06CA0115.outlook.office365.com
 (2603:10a6:20b:465::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:36:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1AD6.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:36:43 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:37:54 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:36:43 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Thu, 10 Dec 2026 17:36:27 +0100
Subject: [PATCH v2] usb: dwc3: cascade USB role to PHYs with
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
Message-ID: <20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAArVGmsC/yXMQQ6CMBBG4auQWTtJW4hWr2JcSPsrYyKQTkUI4
 e5WXX6L91ZSJIHSqVopYRKVoS9wu4pCd+3vYInF5IzbW2cNx3eoeewWVmR+DhGMOfPkOB4PMLb
 x3rc1lXxMuMn8W58vf+urfSDk74+27QNtRXTtfAAAAA==
X-Change-ID: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD6:EE_|DB5PR10MB9715:EE_
X-MS-Office365-Filtering-Correlation-Id: f964b99c-4a36-44a7-cb2a-08df56dbc68b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|13003099007|18002099003|261028144727099003|261022105027099003|261102123227099003|10067099003|261009223027099003|261026140227099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	m+nSXYZwzQxCQPNerJI6LW9pmBjEu3g/9dFZV0yVUipF99i4vsFrkAxw5SRAjc9IIsVXtNlC7prs8tI17lfH5l4MBM8p1O+Vmze7nH5B1E1ryXdjXod/kdPs0w+2h3+tlGUA23SUNYcYNbUbI0AsBIY5ye01oicNeJkSdvFJblMGBUozZwxRp3mXDDx3uwV5hWbzgmyIr3GpeorY0Wbsham11eLPYYr/wZIf2HwxdrVaLZTl2TscWXFAVvFg6F8eCHvMT3lLZZfZPJEXkMGoaaYoIXYbvjDH934hAowQP1+9LpsSTCE0w7DY+q37tRf/B5c4LCZHFFIxtN53oxBdtFXmNrY0WMoRCS9K+VRaZ+PE+kIDuFiEFZdl7Krs/nwmnrbP17tMuc77mxRrDzrzHfjzXdUdWiiKT6ppqGevdsqUf953iNtEJKKOU4x2ks0jqR5ZsD+jvxTx3NAnvTjhvgW7flkZ3Pqj+pcR1j8F+4sXnRYh9qT4iJvQA/s1XJ3mVm22lMWz1ZpPqu6U0c/1mL74tvRb+DhRLLAWcnfkoJ6QvmA8tahjzzK7YrBJXEA3DPJzmimdwCfTv/jKuuMxD1vb2QSYjgPtB24cKKSrngmvhEmY3W2kUcBqKDAytPep3seNSlUmwptJzz2sPoN6/Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(13003099007)(18002099003)(261028144727099003)(261022105027099003)(261102123227099003)(10067099003)(261009223027099003)(261026140227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sALO7IPlqhctOdGMnne0PfwutA6/9liu8Mj1IUYwkcNLXXgew7YhhOfqa+I8BllnUH6IwZmgWTgKtTks1cuIrGmOWBzZbQ10hW/sGuW5jn2dWLxpwr9syPn6s88yt9vL5PHswJa3KiZTZ40P09II6Tqj00FzNg6kFvAxPj7254EHWEjUrWoDRwTzCUdYfDGNNYpymtPJ+DIN8VVz8GnhJ+PEzC7kHdY68SP0eAA033Lmq9XM56e2I2HoeqHJSvglo3eP1tcSPUb2ob7LOPS6H5TvqNgquyb7KRD3KPMgb2ZQQRdcoeppLjnbNS2lnjoYbNsSXpWYgfjK1dZ3qfeC4Ng+QPuFz516DthY29r+U+Ve1emYtj7X2Zfg82VTbc7Yxf/9BtEoUVWbFN19HL7WfKxC3FrZVZc8N7lKdh69J53GBBO9miJuXsDoiIWft9mM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:36:43.7923
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f964b99c-4a36-44a7-cb2a-08df56dbc68b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR10MB9715

From: Pankaj Dev <pankaj.dev@st.com>

Pass the USB role to the generic PHYs through phy_set_mode_ext() so
role-aware PHYs can update their state on each role-switch event,
including USB_ROLE_NONE when the controller mode itself does not change.

For a configured host/device default, use dwc3_set_role() to cascade that
role to the PHYs during setup. Keep the existing USB_ROLE_NONE fallback
on dwc3_set_mode() unchanged. For debugfs mode writes infer the role from
the selected mode.

Aim is to support role-switch for stm32mp25, to properly enable/disable
pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.

Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Tested with STM32MP25 USB2PHY and dwc3 controller glue:
https://lore.kernel.org/all/20260902141312.649406-2-marex@nabladev.com/
https://lore.kernel.org/all/20260910052340.246717-2-marex@nabladev.com/

Changes in v2:
- Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
  glue of role changes from the mode switch work"
- Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
  similar implementation exist now, e.g. requested_role variable and
  dwc3_set_role().
- Handle the debugfs host/device roles
- Link to v1: https://patch.msgid.link/20260817163101.6203-1-fabrice.gasnier@foss.st.com
---
 drivers/usb/dwc3/core.c    | 45 ++++++++++++++++++++++++++++++++++++---------
 drivers/usb/dwc3/debugfs.c | 17 +++++++++++------
 drivers/usb/dwc3/drd.c     | 10 +++++++++-
 3 files changed, 56 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index c061f31d4c55..7265398dbfa1 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -192,8 +192,31 @@ static void __dwc3_set_mode(struct work_struct *work)
 	if (!desired_dr_role)
 		goto out;
 
-	if (desired_dr_role == dwc->current_dr_role)
+	if (desired_dr_role == dwc->current_dr_role) {
+		/*
+		 * Update role-aware PHYs state on each role-switch event, including USB_ROLE_NONE
+		 * when the controller mode itself does not change.
+		 */
+		switch (dwc->current_dr_role) {
+		case DWC3_GCTL_PRTCAP_HOST:
+			for (i = 0; i < dwc->num_usb2_ports; i++)
+				phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
+						 requested_role);
+			for (i = 0; i < dwc->num_usb3_ports; i++)
+				phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
+						 requested_role);
+			break;
+		case DWC3_GCTL_PRTCAP_DEVICE:
+			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
+					 requested_role);
+			phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE,
+					 requested_role);
+			break;
+		default:
+			break;
+		}
 		goto out;
+	}
 
 	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
 		goto out;
@@ -257,9 +280,11 @@ static void __dwc3_set_mode(struct work_struct *work)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
 			for (i = 0; i < dwc->num_usb2_ports; i++)
-				phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
+				phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
+						 requested_role);
 			for (i = 0; i < dwc->num_usb3_ports; i++)
-				phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
+				phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
+						 requested_role);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -275,8 +300,8 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE, requested_role);
+		phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE, requested_role);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1659,8 +1684,8 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
-		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
+		phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
+		phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1672,9 +1697,11 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, true);
 		for (i = 0; i < dwc->num_usb2_ports; i++)
-			phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
+			phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
+					 USB_ROLE_HOST);
 		for (i = 0; i < dwc->num_usb3_ports; i++)
-			phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
+			phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
+					 USB_ROLE_HOST);
 
 		ret = dwc3_host_init(dwc);
 		if (ret)
diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
index 01ebd73198e0..252d81cdab1a 100644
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
+	if (role == USB_ROLE_NONE)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	return count;
 }
diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index 55036466ec7a..e9253542edca 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -503,15 +503,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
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
+	if (role == USB_ROLE_NONE)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
 	dwc3_role_switch.set = dwc3_usb_role_switch_set;

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

