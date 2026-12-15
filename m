Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346764;
	b=3fwaA5vglPlS24DWzFh89nezb0K3fk//4eiMmoU4FsKO7nSJQ/5P0r25X/ZY1EIf+Lk/
	 5rCXaCOxn4azVS50/8wRBj9hEGQikR7uGFF7H30PDBlW25LZ2prTT/OmBzD79S3gbTFC3
	 yv0EqQ2+UxKVROZfCDN45pXqUdmirlMAN1cihZ5k6Riwir3w/kFc/DpAPGSsYPzXjxifS
	 GEO5hGv1+mjtfqeMRaE39AkwwJc4LXQckYGMU3LP3C7V1uKmLhXwaYFOcnil57PKQHtrn
	 ohPTDv1jlS2pXJ3i56cohUgchlArJ/uWDDrTZUjY93tKVxlQhoA82TOEvgjPr456iHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346764;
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
	bh=6Vka3vfFCdORhOFvLM9Vbbi63LgSORzGQ0FfOaCfVZo=;
	b=df/F02lQaYlQWYXHBE7y4gREaqGtzBzojxFywf8Zqq1wBS9xkZ/pZDKAOwtr+GhXapvw
	 zl772ECfFGbugbFNfLO0oTC6Z8VU0syLNYX3oURVslVHExAbLTW2TxycQ8es8q0Jk90Tq
	 MjFCG2GI6UC8K35EgT//6orWCbpFgoDV+rPMj1c1Eo7xbI7vAYTFmaS74j7febhTLGlN4
	 MgBvLfY3GHCj9z3DtwUtHZqDdfQtwkAXqsnhCjLBPGdwBzmiKndqqgVZBglLfTTvAWcw4
	 ZaU+WMSERd74rdLobCkpa3coB4AvdqtYdJUPcE/2u/5ae51QV6lHcB6Khcfh2uGyDUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ExMG2rn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.43
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013043.outbound.protection.outlook.com [40.107.159.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD082606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD082606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ExMG2rn5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YukHNihcIbbVFZVv3FZTakawn739bheYXEFP5slUbkcKFD9vD6c8quVmEckDmZ4ZFtlbM7BLPoPHwu5zXBkAfFAfJf0duBTb0eYBDSpSj/WrI1sTVTr5N5677BgFlN4gm/4wWPG9jig1ZGQZv3GBOvIJUXiNSzTaG5+9OQctlaH1D60fqnqlzwStiAist5xvo+74ssO06WetFPKdYsXEdpHg0bmGJQy111ZvCtWwYpbT/2FQAxryjvxxDzc1hWRQ40I00yCUE1qooYxpiEKM86fdg+Uy0kpO+JSF66O8WxU25sz9sPuEIJ9GI8drdh7ByPA5XYTtMbo9uGuzlYS9tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Vka3vfFCdORhOFvLM9Vbbi63LgSORzGQ0FfOaCfVZo=;
 b=gFTi6lPR/LZEdsk17WnALOT/urlPdHoSRtz0AXNpJ4OMtoEBtfYxg+VGXqeoOuzdrw51ywQR+2F0nVZzCNkjppAsA08J/OHadFFgxUuDW9S953Y7eYUFbuHLA+Ije617xZabKI1w5aOWJ/Z1KFaHmZgmTS9CsP4x2HBU/027xVULhfa7/topiqQtUaL6ZeYQ7ELe2/ImMZqR6XRJsVjTf+4EDp09xeRJKkliuTFzBk0OVGb0+MW6tSxjsC4RNicCZD6o6UMmPxC9WJpalcu3DOnyw0VAiuLiW+L6Vd4zzEl2ipN/hHuTpDKL4BnUA/5egjgiw2EsMC7atZo9KRWvtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Vka3vfFCdORhOFvLM9Vbbi63LgSORzGQ0FfOaCfVZo=;
 b=ExMG2rn5irA42D/u5N1ShfhupwqG4aFP9RI9ODZaSRt5pD2P61TpeHQGb/+GerUuoP2WMTl1YXvFFb9fVa+LRRb/oqNCxxYEdIv2gZ/rGad5/JVv0aFiKSFRUEfQ9daNlVNfEphnY6ua/VsmCy24be74DUxg6jc4BfyjSwxXHcO3r6wdfLZWX5EVbVLNXEi5n/G6F7jiqpgc7rK21Qx60bNnsP5kF4Lg8bgSdWv+e+XNAaIZJb1HbFs0Qej2RkPz+IPs/BMhQK+uMbGGZ/elpY48Pg7u52DbfKQfa6er9Gsa1325oucxKNbpgVRs6jS4kOoJoqoZ74TUhtxnljiILg==
Received: from FR0P281CA0119.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a8::17)
 by DB9PR10MB5931.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:39b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 14:59:18 +0000
Received: from ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
 (2603:10a6:d10:a8:cafe::68) by FR0P281CA0119.outlook.office365.com
 (2603:10a6:d10:a8::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 14:59:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6B5.mail.protection.outlook.com (10.167.241.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:59:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:00:38 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:59:15 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Tue, 15 Dec 2026 15:58:52 +0100
Subject: [PATCH v5 1/3] usb: dwc3: add role_aware_phy property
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
Message-ID: <20261215-dwc3-phy-set-mode-ext-v2-v5-1-fbaf1679a0a3@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B5:EE_|DB9PR10MB5931:EE_
X-MS-Office365-Filtering-Correlation-Id: 9aab112f-f97e-46b0-d2b0-08df5abbfcec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261022075727099003|261102123227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	4sVZrAqDy8TahYG7Mm5SCyyKHCIUUZ8b6Q6U6hivFp7v9LzyPczjDN1WC3wL+sc3rnlTNzPK752p7L7IxMmlemGHxTB2Y4wnQ0Hn+avE+vY44MDveFgkReAhF/alwfa6fnXac0pQFgPQ/vpX0eRcO3uDJt2+TI0NOtJDWqxGforwTld441GQwn7whvI/Kmbg8J480726HwtMEYpeKJM9NS7oVodmoeNSoNmNnzrYSga5myw50DJLR4a3Y67j5bse5731RoIrUENQ4JDJQYxZ3gYDEfKIubFCazJVijXPdSx4BMjB0i9Y50x8QGl7F8lrm18HCCh17fs00zbuteNQEbXQ+fegZbTNu3MICbvP1GzmYek778Cr8hvpIFmkarQ8Q9S3/kQHZwC8laoe1bixRdjESfvua8ICcCE4ICRxslpOC3sU3UEiUZcAklFEzasuZFsIP0d4gxkd6G+cbD1Ncf/GuEEz0/mDkNJIDox03mqhYUlYYZ+vwS6QINsWCRzsF4SzUok/783mrhWZuF0oxVNQJpDlT7YSJYlJP+jeSnpK5daGgImruTc6YrALmS9/q1CFF+zIT/horxX7jX4AxAmoRz78Ru4kjdAGwusyf1g03uAJu3Vb1E7BQdfnmXywQgICqoh+tVJ1IRHT/OJkpvin0aArMbARZjVQBvVyL1URL73+9z+GfyRLXlaFiDHgP0gjjhj5brgqhmMGzRL7Jg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WbxS/DJPPLeZFqlNpIES98agh8JSpbiAxFZIgvqkJh52AVCx+rVP+0nx1o/HO6mruZ4XQfKNEOgRGkTUu2dua6vI3JYa6i2OBZ4Lgv1F+0WJHb6evjM7vuxg2TdthrHY3M6FV2Clbr6Kc2xeocwyAaepx2qzXQ2UxKcDJ/AWeqsF63ZBYu+YTfQdJGJZjPkgk5/PJD94xMZKbn/QzX2deClc3+u1+90Tc259optsl2MTeZYy7gs9Z5l9nC7Tkj6H3KxmooRXSPPW0RvM18D9w9x5Gzr2Vc/wIChtdBPrtPLLXhDSDM3GFi0kKubW2U6rzCoghMZqlNKZrNKPDkLTg66vd75cPCGhupOqD3QMTxcvJ/hxlizz/aGdmKsY8po8QPaHcjTloY5auSwKXaLwlFD24rZBbCoRHg5FLHyS3U0zG4boiUJVK9jvitXDrKDp
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:59:15.8382
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9aab112f-f97e-46b0-d2b0-08df5abbfcec
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5931

Some generic PHYs need the USB role, passed as phy_set_mode_ext()
submode, to configure role-dependent settings. Add a role_aware_phy
software property so glue drivers can flag such PHYs.

xHCI PHY handling must be skipped for these PHYs: usb_add_hcd() calls
phy_set_mode() with a 0 submode (USB_ROLE_NONE), which would overwrite
the role set by dwc3. Hence role_aware_phy implies skip_phy_init.

No functional change, as no glue driver sets the property yet.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v5:
- Rebased on fixup_properties() glue hook: force skip_phy_init in
  dwc3_core_probe(), after the glue sets role_aware_phy.

Changes in v4:
- Updated since glue-overridable properties have been grouped.
---
 drivers/usb/dwc3/core.c | 8 ++++++++
 drivers/usb/dwc3/core.h | 3 +++
 2 files changed, 11 insertions(+)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576..86d6fe5cf906 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2369,6 +2369,14 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 	if (data->fixup_properties)
 		data->fixup_properties(dwc, &dwc->properties);
 
+	/*
+	 * Role-aware PHYs get the USB role as phy_set_mode_ext() submode. Skip
+	 * xHCI PHY handling: usb_add_hcd() would call phy_set_mode() with a 0
+	 * submode (USB_ROLE_NONE), and overwrite the role set by dwc3.
+	 */
+	if (dwc->role_aware_phy)
+		dwc->skip_phy_init = true;
+
 	if (dwc->sysdev_is_parent)
 		dwc->sysdev = dwc->dev->parent;
 	else
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index d552d86d4e2e..0c26c3479217 100644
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
@@ -1418,6 +1420,7 @@ struct dwc3 {
 		unsigned		usb2_gadget_lpm_disable:1;
 		unsigned		needs_full_reinit:1;
 		unsigned		skip_phy_init:1;
+		unsigned		role_aware_phy:1;
 
 		unsigned		disable_scramble_quirk:1;
 		unsigned		u2exit_lfps_quirk:1;

-- 
2.43.0

