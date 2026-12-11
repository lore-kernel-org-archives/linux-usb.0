Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999038;
	b=pEOTeQpkbU95+2TnkBnUBkMfELSNJYB+65TQmEql+/+Bc1v3/y4YyQWT1T7jsqbUJieI
	 s3IY/wUYCIQjNQaoD4cEGxUHrxh1jYHOJpNexGDQYacqrWMFgHTycJDv7W7ahBqflFadF
	 JoGVgiRkqe5JbpatmG3FjlAoZMxrE9Id9qG6Wp0aJY2BrhurrNz6nFIAiNy2Z6OOFj/KL
	 3GyF0wGGwjFE24VKyg5sQUlfSTAVUyGXkFsMkXvwsYffbVVhThPmLc6UWvg2vlDwzEqu0
	 0DcD4kVTo280qFFE8EbeSh1WEYYbaR+6VFyfFeQQDIY+tTp+WtLOOsuG8w2mfRcpuUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999038;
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
	bh=R+fYzSS3gVtYoxJAtj8lYlETpNs0gpJ+kztDMd/uW00=;
	b=iBFKQvdfYCN6T66YxCd7vU0+84h0GupGs7XN2FdwsxON2rVZGM6ZcVd6TayCzGJjIWyj
	 Yy/jL3LUhuMhENl3jZl2wsB8Sz1sbwu4Y2qUeo5rJ8up/6h4TEV8wNK1VKxY0Q/tn72qy
	 xAxyF8UCbOu3JV/dElCKpZ++VvZ5nSpGeIM8ZfBOc0+Tre8sXA70mAZC8uHRHjjcloYVe
	 n+9dInTQwD3yGWH5XSrvNW5wHSzo0JwmwXGDwQ6hspMNFJZuBuBSmW7pmXXbSt05+4J71
	 6bTo/Digwbd3Y1BDMF7EFa6cU3ZJoW6TEktGZhsH83SmXyZ+9gao9pqcdWVR/eSDKDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FRT05OEh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.29
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013029.outbound.protection.outlook.com [52.101.72.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42062606A32D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42062606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FRT05OEh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYWRHe7F0xfMhEoBabZrnleebQ6MwxLAQWzpTZHcecuB0FtI3qadTtbbAI3oMA0IQJp6BXnuLIi8gjyrr1eTiVjVuESzCa0WZcPQIklg4877aqqsNqErN9fBsYEy5tFH5JjTfNyROhP/f9+WVIBQTV7rXTFJrdR7jLChXbbK+XZEzIFAD9jQIp7wRJFSFdqEMHRkdVyPN9ztok0SzEGsv2eedj/WO87jjUvlPxQGb3AObIWFZHNHMbc7GmbC67bDNNZWw7L7euEFmxEuyRXZppyI5A73UnmDe/YFklwkn0EeDXwTxDnXVKSaTnV1AjTAiCZ6Zwo3l+sBjxvmWK1tBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+fYzSS3gVtYoxJAtj8lYlETpNs0gpJ+kztDMd/uW00=;
 b=Lpz98cjdcfbpr58lJHrk/nO47jTzy0RI240KR46HGE99ug/fxMHZyEpeIJmSYFJr+XiI1DzBeQqnnOxs7Wyk9SUMVSS52W/QcpRDKb9/mLBnFzTEW3yaecUCNcVRkQDzN/GutMeaDOwFEd7hstHt0uvT8eUiHjIGEi8dNO7I771CDnpjGFwJPaA4TYxk5lhEt1jCZS8ne6r47BsaatrbgUnKE6s0qpR5GQuD2ojsVmr8vNAoMTHKj74aZuulymYujnzE/s43zoQS1BQa+zPw3LQsaJTTcRRB9RdHzNXpYn9izcHreXBq8DD/8NhtOQ5O1OABDXEik/4A2YSEqFTurw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+fYzSS3gVtYoxJAtj8lYlETpNs0gpJ+kztDMd/uW00=;
 b=FRT05OEhfIRO2YB1v0bRL+uH2niYBJDIr80jS4N2bsn9+6VbgY9RHhilqz8SsUDatmHjUEvK53l69vmbp6TK1G0TzLVvN1yokypA8BuAeKmbegoZ00a1OcfCKK8I6bnzfHK3pQKK/Sp7saD8tjZ0yFDkfNH+rz2nQNhJ4W8RHJ09ZRt5OkDpqeuuj0rU3Ta4GabVG0KN2DqPoFlBWpV0NhbFtkBkGq+Muvp9jMnA6l0E+cIwkUALFpqZR34ta2ORVnULsBWPGbczIbbQVokBAs3oi9gh1DiCKGuZax1fjVPd56p4I38s/IZnL47pfBBRoS9pH6QhxKUsZuJL09/+IA==
Received: from AS9PR06CA0355.eurprd06.prod.outlook.com (2603:10a6:20b:466::22)
 by GV1PR10MB135065.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:800::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 14:23:52 +0000
Received: from ZR1PEPF0000E45D.eurprd04.prod.outlook.com
 (2603:10a6:20b:466:cafe::1f) by AS9PR06CA0355.outlook.office365.com
 (2603:10a6:20b:466::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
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
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:23:51 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:25:00 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:23:48 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 11 Dec 2026 15:23:29 +0100
Subject: [PATCH v3 1/3] usb: dwc3: add role_aware_phy property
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
Message-ID: <20261211-dwc3-phy-set-mode-ext-v2-v3-1-38b50b4a8aaf@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45D:EE_|GV1PR10MB135065:EE_
X-MS-Office365-Filtering-Correlation-Id: af817400-66b1-4bf4-bdea-08df579260e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|6133799003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	IGby0hhG7tUr00xA9Hj00Mesgavkr+Czwjp3sGk6TH8JP/2d6fMSpHpT7BlBmgELw8mw1ic9zdBSJ+1bfLS/+UruRZRo81ds6rOJMEj/mukz9I8ant1pxoJbKvdQmHrzw7n2KjlKxoT/bUD5KNZk1vxJa+Xsxnth4MaeNgkBIZhrEQofgU86Pu9Rwu317ky2gld55G0x/s6u+z2qnv3ATYrRFumWt6jx6F3krDjeNZaMxwtwc4Oy7kElXNRqiLrXZED+zLxBigN3YiQ09vtrSIE1UW8rvpSyY8fYtBnztafXsZt8VCYLmK5o4ELWS3mDbjnbB1/p0iv7/JVFV4b3flmyQyUN6XDUFLllzBfq1EDh2LFtT3qrmnHDA5vpLp20Kzv3MstDVotFekdyJBx4dc2VhVbqpHqEUO/L+rSVTJ2S86lsHZOpdnB0rxwxKSSSpzPYJmWqELXmItixDqJp0CJy/5R8BDua96q1uSZXZkrNfTM3UpIEbaiq4K0KTi0PbO5IE78RKCxEPca74vYyeO4Ind+5zNp7dzu5nkQS3KAELYejBgRxQgqRCYXN5SPAj3uM4gvhLi1UaX8oqGpAITBeee6gfNcgbm1XK+8CtIWevdtCalZVY1ruNbl5OXGeshw5XHOBYBnbKqwXzDIg1yJZ6oxtqdmddOf+uwjpsnAT3c9095HqNaViXUFncUPi1feRUYGUdHpeVs1mPE2FDg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(6133799003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2Jlw6ZU5pvGO5X2dpdMcykcH86OffvTUYSXudjIuEvKRXGSf3ElmnbJgTtibGYziyzPEjbYl6C9NNIpfYAjs0JE/eC3D8RDPYE9WFeaYByKPFz/G7J/LLyTD+tWkhcP1hQTkNxoLw8cwal/XW0YeJFg9xQSLeaD8z50jVeCEE/c0n26S5ujqVAv1Xg2bgewWpX4XfRTetnFX5pW6xWObuwleEXnDdvvK1jR2Mq2CoVgBC8sqJKP7zO4zoi4stXqAEin7ualiMJuL08plb19EZXGaAu/U8Mpnx3s/FgjwUShHEDN5ukH4WJCAIeUVdQ7zhV6z2PdNUk7wWGkhMZpxo6Ar1z27MzGf7Cz41sRaiWYfeBdz9PRe8dIuHDOIRjkqmghE0ryjHQ97oW/xPe/TWXn5XN4pSl25zssD2/9KIA/6K+ZzDXQw8jM/o/yONpjT
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:23:51.2077
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af817400-66b1-4bf4-bdea-08df579260e4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB135065

Some generic PHYs need the USB role, passed as phy_set_mode_ext()
submode, to configure role-dependent settings. Add a role_aware_phy
software property so glue drivers can flag such PHYs.

xHCI PHY handling must be skipped for these PHYs: usb_add_hcd() calls
phy_set_mode() with a 0 submode (USB_ROLE_NONE), which would overwrite
the role set by dwc3. Hence role_aware_phy implies skip_phy_init.

By the way, add a comment on skip_phy_init in dwc3 struct.

No functional change, as no glue driver sets the property yet.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
 drivers/usb/dwc3/core.c | 10 ++++++++++
 drivers/usb/dwc3/core.h |  4 ++++
 drivers/usb/dwc3/glue.h |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index c061f31d4c55..6fcf874aca3a 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1728,6 +1728,16 @@ static void dwc3_get_software_properties(struct dwc3 *dwc,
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
index 294d2736cd28..d18bd42cda24 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1192,6 +1192,9 @@ struct dwc3_glue_ops {
  *		  before PM suspend.
  * @xhci_power_lost: the core was powered off for system suspend; xHCI
  *		     must not try to restore its state on resume
+ * @skip_phy_init: skip xHCI PHY initialization on host init
+ * @role_aware_phy: generic PHYs use the USB role passed as submode and need
+ *		    to be updated on role changes that keep the same mode
  * @imod_interval: set the interrupt moderation interval in 250ns
  *			increments or 0 to disable.
  * @max_cfg_eps: current max number of IN eps used across all USB configs.
@@ -1451,6 +1454,7 @@ struct dwc3 {
 	unsigned		susphy_state:1;
 	unsigned		xhci_power_lost:1;
 	unsigned		skip_phy_init:1;
+	unsigned		role_aware_phy:1;
 
 	u16			imod_interval;
 
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index 83a095fccd4a..ffceb5972af2 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -15,11 +15,15 @@
  * @needs_full_reinit: indicate the controller may not remain power during system
  *			pm and need full initialization
  * @skip_phy_init: skip xHCI PHY initialization on host init
+ * @role_aware_phy: generic PHYs use the USB role passed as submode and need
+ *		    to be updated on role changes that keep the same mode;
+ *		    implies @skip_phy_init
  */
 struct dwc3_properties {
 	u32 gsbuscfg0_reqinfo;
 	unsigned needs_full_reinit:1;
 	unsigned skip_phy_init:1;
+	unsigned role_aware_phy:1;
 };
 
 #define DWC3_DEFAULT_PROPERTIES ((struct dwc3_properties){		\

-- 
2.43.0

