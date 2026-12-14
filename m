Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246542;
	b=dxCC5vfH8b3mwlAg2FOsEWPWmoPPx6jbynvIcwnuN7dokGwKSShwsXkb9EEu5Xdof1FE
	 3GTgPRpGptEgNUgWYgP/IOCEzfrDc3C5tvqnzeXvxouge0d72cyOI+/RPhqPmMhHjgetX
	 eXf7285iPUYCKAILz9dO0OzKMn4JNkqSuasONaNAHdjpHnBcRvXA9Ppo5MrtFTpzG8EkM
	 Yv/xmA83/DQHzK6+FOF80dG9ZTCyeuZNcLlDrkGPs4PVGDCRF001Y9xvdmM903Wr+E7id
	 MujNKw4c0tZgf0Ou8DUhw7Os5vFIUDn6K9nHVjZ3oT2AJIt4xB3R2DLkw6j9ZPOye5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246542;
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
	bh=43DeU3Sb4WOOxPdsx0nWjyIav7XRlm5GFRvkEkw0xBo=;
	b=ewZYIfWybdN+1I33ApdtD61mZqyFy0sQBGOgpgYv01V1DAWN6AzImcGlk/u0XFxn+gn2
	 2nCTwFjDCVduiIlVRSnSZY/jy8vddOgBKiqqktT+H+EdtOpGyUT0N8q/QqNpHxnAaBkOT
	 3Mj5rPesZJkhZ4YEhqXBr/VszXMyGIaIKdqx9q0NKZlRTWr+j7uCnl+0faWpHZvr27+rQ
	 877sb2Dh0Kv+GsHzZt2OrCJ5SKjlhbEte+/jFIfnlDsRGGtxOuEvKlnM/+0df/0Iroylo
	 +GKhjHqmzsIGoAnVzBKHlcRCZoYMWC6zkPebw0dlad9Utv04Db9mTeI4JpmEWJV0U0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UbsTU82t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.14
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012014.outbound.protection.outlook.com [52.101.66.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F8D606B0CE
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F8D606B0CE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UbsTU82t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eNy3QoCRPxdPdIQ+4syKi8htDRTv5U09ywwr4pfFHp3+//4n+0J/mu6fgKQrPZfVfRG9Vg7/yvbqJr4OU3Z3I8u8ftyB3lxJNq3JrkplaZmlYD/Vs0rPZZNnW9SXOKsIAa24669X8VE1O1yvfwMY9V0wzzHuFSUrwbgncc/U6XEmgCHyMUS4KrbyjmSYn6GSBNDp90Auikcsh6BgqLvfgbxRLrKtLD/MXGGbvSKaxrC3FkHpjc1Xe3BlqbF61nD4dV6WD76TcNCO7SFi88fNGcfVnRUrm3R7JvVLjZkZLryznufUFDA9tA5aqLkzYXxLtfk81naOISu599kdE/ynNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=43DeU3Sb4WOOxPdsx0nWjyIav7XRlm5GFRvkEkw0xBo=;
 b=grjXS/kw1KRwg58xCcetpgQcJH1xHoEaBQOzSM7bL1FIexgFSJRkCd509IxNX3OqN5EomGiBtSsH+YnxAI7mFH8DnWeHfX5YuRA+hCufNtk5rJGSX7Ioh2dD57vYHPIyYf6hIhYs3KZybRVk178JSNVo1xAX2r5x/U15RS+pECUoh4VeVw+JziRPkj/ErFSk5IWo11UMqh5zE8Zbgi/XFVgurc1z8an7/FjSzdlMSYu+ocfDd+2+sRPZBvunkzPIoNbzUljDeIRsZPk2aa3OLF/5CAM+mOE/9x77xL+4eHMnW14c+b13hGT+esBhI7S4lNgNsXuXL0FyJEJ5Jto61w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=temperror action=none header.from=foss.st.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=43DeU3Sb4WOOxPdsx0nWjyIav7XRlm5GFRvkEkw0xBo=;
 b=UbsTU82tJoCmx07tmHRuoaRHLNROgcRilQ+VHLy0qx9SlNVT/TBZTKZ/PkCSoOaX+e1Lm8NQiOOpcoofyTndvN4AekGYB29JnRQMH+NW4uAIICV0aHV1M0RlnqO7aKmcTIFtK+9cVkatCcuFhARXlmnDv30a/XBNd3/BoIVTZFHB9bbjWezCYQfUadVK8LEqPrAchoyVASowZY7GFyqVUezWcX/DXyESY0OFy/RRxtvzLnGgY5kAFshjutMuRTKZSz1cpmTVj5nFemA0jPYhIDW/HTeEVIhArbB16r90AfjAS5lSoOqm8JK9TGpUTl/1kIWaaal7YtBTOML9JWVhDw==
Received: from AS9PR06CA0412.eurprd06.prod.outlook.com (2603:10a6:20b:461::6)
 by PR3PR10MB4128.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:ae::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Mon, 14 Dec
 2026 11:08:50 +0000
Received: from AMS0EPF0000056A.eurprd02.prod.outlook.com
 (2603:10a6:20b:461:cafe::8e) by AS9PR06CA0412.outlook.office365.com
 (2603:10a6:20b:461::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:08:43 +0000
X-MS-Exchange-Authentication-Results: spf=fail (sender IP is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=temperror action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS0EPF0000056A.mail.protection.outlook.com (10.167.242.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 11:08:40 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:10:02 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:08:39 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 14 Dec 2026 12:08:17 +0100
Subject: [PATCH v4 1/3] usb: dwc3: add role_aware_phy property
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
Message-ID: <20261214-dwc3-phy-set-mode-ext-v2-v4-1-880608743dac@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056A:EE_|PR3PR10MB4128:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c18e7b6-c8ff-4940-91a6-08df59d29bc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|82310400026|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	eum0mHOd+O6EDyl6dz7jXN1NVlHHbBNAe8A3FGz/H741fyX7r1EHMeGDuQ/fKFJpQgBdFqY/8eH4QbUDtNAedIf1pZTEDSmCqPo6zwQ6eASRLx74fTrXPao/VBzOjTZQQeD6/lP4V7p98ImKDmR/Qyg4WiY3XVSJfg+giJ8j/Nsxp413oOHeaOpjAYOxuV9M/0HSANsPEIimeQWl/EdgydtBJaPrSBMauqCYik0McPNSTgMmWqFlynSA6JsGqx8cTVDNsPpxbdEF/aIzZgQFO35v2g0nxatevOSBKU0bHL2iwdY6Pxl5d0Clp1wqgx5HiGwbWzjP6LlC3Bsm1+t3kMFgtrG8TY+StnBhPFfQJkSE/IFDtlcrUhZJC6IrvADt+7Y8CCpvXthih+iWzegGFh8EdoH01lV6+OoWGDEJNrGZyhBS5ZbykTHp6/dHV9AsompTJ9j9H7pXmYx8az7e/6rZ6H4oFropE/Zoxg6v8iFs5DzfUbsCTMz8dckU82NltXw3CEUcvzOKMZkaNv02OGjsG2j0tpZXfeISs1BRN1G/OCHLlDqYZjAln8dwwYLSNbJYTeq1BN1WmxYRBaj1ZeRA9MUkBKD43cT4dmj1ZbZjFloIBoomWOx/AVAdowRRrjQrbPm6qFmzb+9Ikm0zXOaAoul1ophy/4Ae3mH2/5ST3KWDGimaDgbj8pL71Krvxf6HR40oAzJIhDvO8VDs/Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	chGivwKQ142Nq/oP02T0aAV7fNHM//MUSVVTAETl3R1+rDkH3aHois15GZBy1D4tbtgdz0GkgWsOMbRPHDOHGewsmwfzfzclRmoY7s10YxAiQfQF4cuVK38yMz0D+KgmXsvfrnZII3ynFfGfQ/ChHVOgLxqo4kz7tZUpKI7sDr2Wuz8QrzVR2QitdaE/gdv2UJofxFJZN3G7LYswwHQ87me47Z5UjHyBXq+uf4PuNVAOBzuG4FWn8ZTNAw2MLUkYPi9F6LYzNFigtLw5o9T8oN4FoQQl6xDUy2kQB4o38ulMBE+ojntPQ7h3gBpIS4jNy/XPsyVqJyz/WHuU5bWfeY6P0xbiQoKnacwaeB5fCCDffNoAIgYzCpUH05+Oxa4lnjmrFBg4ljX5dkhjK6i0WHqJGO/xjE1qKlZcCWs3yhiyGgAksB42QLPPWsyPOLaO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:08:40.0144
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c18e7b6-c8ff-4940-91a6-08df59d29bc0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF0000056A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB4128

Some generic PHYs need the USB role, passed as phy_set_mode_ext()
submode, to configure role-dependent settings. Add a role_aware_phy
software property so glue drivers can flag such PHYs.

xHCI PHY handling must be skipped for these PHYs: usb_add_hcd() calls
phy_set_mode() with a 0 submode (USB_ROLE_NONE), which would overwrite
the role set by dwc3. Hence role_aware_phy implies skip_phy_init.

No functional change, as no glue driver sets the property yet.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v4:
- Updated since glue-overridable properties have been grouped.
---
 drivers/usb/dwc3/core.c | 10 ++++++++++
 drivers/usb/dwc3/core.h |  3 +++
 2 files changed, 13 insertions(+)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 9fbdc6193e88..3d4a6e24abff 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1748,6 +1748,16 @@ static void dwc3_get_software_properties(struct dwc3 *dwc,
 	if (properties->skip_phy_init)
 		dwc->skip_phy_init = true;
 
+	/*
+	 * Role-aware PHYs get the USB role as phy_set_mode_ext() submode. Skip
+	 * xHCI PHY handling: usb_add_hcd() would call phy_set_mode() with a 0
+	 * submode (USB_ROLE_NONE), and overwrite the role set by dwc3.
+	 */
+	if (properties->role_aware_phy) {
+		dwc->role_aware_phy = true;
+		dwc->skip_phy_init = true;
+	}
+
 	dwc->gsbuscfg0_reqinfo = DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED;
 
 	if (properties->gsbuscfg0_reqinfo !=
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..239f2f8d0c3d 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1145,6 +1145,8 @@ struct dwc3_glue_ops {
  * @needs_full_reinit: set to indicate the core may lose power and need full
  *			initialization during system pm
  * @skip_phy_init: skip xHCI PHY initialization on host init
+ * @role_aware_phy: generic PHYs use the USB role passed as submode and need
+ *		    to be updated on role changes that keep the same mode
  * @disable_scramble_quirk: set if we enable the disable scramble quirk
  * @u2exit_lfps_quirk: set if we enable u2exit lfps quirk
  * @u2ss_inp3_quirk: set if we enable P3 OK for U2/SS Inactive quirk
@@ -1419,6 +1421,7 @@ struct dwc3 {
 		unsigned		usb2_gadget_lpm_disable:1;
 		unsigned		needs_full_reinit:1;
 		unsigned		skip_phy_init:1;
+		unsigned		role_aware_phy:1;
 
 		unsigned		disable_scramble_quirk:1;
 		unsigned		u2exit_lfps_quirk:1;

-- 
2.43.0

