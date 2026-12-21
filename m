Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842822;
	b=qcb0PvWEbGMP7aBCvHMZHlCSu6YOwR6ZNWY2yshsax/1jJ+7WkfHTt75y0M6kwUyZ+5G
	 a0DCbhm0y3lT23UY/knZb8N1OH1Lx4M5kIMTyOAW/A5irEFy0FyTiRQS8urNwnHMiT5vQ
	 x3ilAWKqZx57ikUGY2oiTglBvmPSEQzjr4ZDEuMOl4OfmfQx4cpEky+DvH/SSAzpXTNT1
	 qhAf49aXQrRBCLyhfEAnpyu+LLSTomG9Ldn6cIbDavCCzk3IYJ6kyTCAp94mOaBPTNnSK
	 ZJD1JK5qLGVSbsTt8oxURSMyTGAPjn53hlHS5FtSv7enlZwbFccMysH/1Yp2PygRElw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842822;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oXobKaGvvUVXRpzdbG6NydlJanC9/ICCB/i8zjwCKbw=;
	b=kMFFAZesgyHayOEgYFU6FPdbXUZUQxO1r41FS2VwAs0PuiTP0DoJodFyKBNbRv7ESIyx
	 uT5tC/okf3PvfW2vEA+5nHQHSdA2Cfb8X4o3GNaI47VQ79FCL1QnRw8HLxLH/5u5wf0YF
	 YFGDFSaDcxEI+rLORZleOEv69bKFU77n069BfeqGPYNfpCNEVoWfoknGrmdiGRKTunP6L
	 8696gLgMxjVRdagoC/JFwfS31F4ph59+YwEme9W0YKcZhW+LKXND3uFzD5blKwhMoELSp
	 VS0NvQx6Y3oV6wdlhT5mjr/UtUQGzu39/9QFy7U1en8sSGnHP2ZVZQY6+ox6hmN0n3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iKaetH1v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.7
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011007.outbound.protection.outlook.com [52.101.52.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B6B606A336
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B6B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iKaetH1v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jGwEonwAy2Ke5TqKbMKKAQwn60UUQOJQiD7rh4P8dntiqZc2RbQWoAu0xxCvjIcPWWzGmzE6g3iCv/XMqs98fb8xdSLHa/ELnsQjSWpNDJGcUxVb8U/LYIrpBtp/Tlca8ZUlRvFgLO8F+DlEs5KXPIF4nsxwFs4raCGtsbeZBLBihckhBmmVHnTSAVq+AEmiA+ZlX8CRBcplnlpaqySlMok8rEHP4NDW5wZmPpNCrwYy+BmTCsYlxTSLp01JZDsXd5M5jcnw8ITdQV/Nu4JCZNczZbxg8FFGE5BiGVngZJlA+Gp8wHuuDa9vpMb1kL3lNFxO7zkjJeWu5TLaADtDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oXobKaGvvUVXRpzdbG6NydlJanC9/ICCB/i8zjwCKbw=;
 b=Hjdw4uvOSlQAb33cpxdvbCQQIG/ow6MrutiHPGeOeWTJ284PnMDybcczmsibmCWlqTVY/wrT10KwNccqbLBtf9FSqnQ5Or4qWJtUhjQ2dn89qPHVuBrnUjRg8RhNAn9GG8L5ewozPRpJRYGHeKSjkAZ2/BA1uBUo64y1ll52dZ8Oz67kZpmWOGRxN7JDhBsWhClSCbJ+JQh243PShr8QmDawzyPmeazPByF64RteZQceHdaphXXdCKfUAdn8lq8uULgRjH/8HHNyEojTH9DiNYCrDJqtFsYR3tU1dAJcHu1Fm4IT9U4ZkQoO8HXuV9QwTMcU7XXYVVu7eaWGcwKiUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oXobKaGvvUVXRpzdbG6NydlJanC9/ICCB/i8zjwCKbw=;
 b=iKaetH1vYAX2XyR1hwOy/BqbJAAyjJ/WMC/T05gx29xQrbTz+jHEO9J/PArt7eMg5qsp2h/C/y656rUiwCJXTmysRXnjw5tzp0bPqzMjI3QvN9j1jTf1JA2kBjtVfEqrUkjQ8pyOml1zv4ViuYsZJM2qc3BJUkL86UhKvnSmkiY=
Received: from CY5PR15CA0210.namprd15.prod.outlook.com (2603:10b6:930:82::28)
 by CY8PR12MB7414.namprd12.prod.outlook.com (2603:10b6:930:5e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:46:59 +0000
Received: from CY6PEPF00000048.namprd03.prod.outlook.com
 (2603:10b6:930:82:cafe::af) by CY5PR15CA0210.outlook.office365.com
 (2603:10b6:930:82::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:46:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF00000048.mail.protection.outlook.com (10.167.247.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:46:58 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:56 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v4 5/6] thunderbolt: Factor out tb_acpi_tunneled_pcie_port()
Date: Mon, 21 Dec 2026 14:16:28 +0530
Message-ID: <20261221084645.3177287-5-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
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
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF00000048:EE_|CY8PR12MB7414:EE_
X-MS-Office365-Filtering-Correlation-Id: d563519e-18c1-4da8-ded6-08df5f3ef99c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	9aaIV5oRphOxN9bcXBZraXkqIqoAgGacDqnHmtxbuadHvCU0UGPLmc4b0VibXbfdcM2pPStM3erQY7p8HncbfHAFwKmf4K3klvCKDJRNa6G1rEQkGJ8Q4fsGFeX1Lbti59Rf8rZulD1Ur/pNZfo9/c2MSu2NMXtIeg9X7/Wnsn0IvGopEBjWcjKotj9UaLreqSlImOYwaDkp1iYR3a0JVommKdd1/g0FgccRZRcuad8AQXtHxvczPRTZmhPIGtTt8y1QP7x0mX0kWThSi7dWYpKaVUiYOO//LCd7TJK+CYP5e9wGkfG1gcYTfa1WpxJ9bMqnD5Z2WmkaqnELZyrA/IXup/z3w/ucPZ7VdPWtlBKDmqvKFzgojPzBNgyGuPgyacJXeYSTeugeDO8dt1KRt+RYAQWJnavkq5DeyjE2rUkZTkAurEq1OQvEgStJ6Ny4/zpr6aCtNmjHEvGCXfZsWb9X7vaYOMZDqbjPgYs/2LKSgr4iUr2tMsGLWIcSA0dCy6uSwdKt0tVxzZ1Q9eWmUlVpWHrBZOMv2Uk0HzSCwmcQuSi8x4B0CadgU1x1bxZOD9ecZQkq1aTCQT2VNuVkp6qDhdgy3iwJ07Gx4kVBHiIIE2klIvmhRoJFg3glGWSaPVpjlNrvy4KEJYItnmsJaXAlXaREPkWZmrlmOIQY5Tg1Hb6GyJY5648K0KVJSP0M5UuOs3Fy1srYsAOdugpodQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jIlq77PlKW5nL0ui22mHi3H7ES6AwmL8Svv7QUWbuphFXGIbGkO5jaVr9egpEMcv81NgCEM4fvew8VrcdtKtScOb75T02srgMMebAMD9j6J03qOYAVvjfop4bMjbrEWLsTm9ndHdT7pM4Q+6Su2FSlgYuUC6WyaWmk4W5oqjIyutPN+SEa8KMPooTwDfREo5RZfFR3DuIEdEdlBRxOZFix2EP6G5YncnLKdI6M/EWs+wOCzOJPYPHpI5zSL/RmxC5Ixa1gAV2KoLeMkmubUzXTd4iCZ0mEa7IlkLeM3yyR6wGLBh3eMGErAe8S6BoQ3w2Boq4VsiLs7nud3S2mdXuERkCCgEXKFjtbGZ/xD70SDl94g8KdKGu4v6Yp1Dc/CSQSeYuufY2OhvJF5qdBTwr8UGO0pWvCkczplJTlfloFnlzZxAbOA7Y8KxNcd+ebcV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:46:58.9438
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d563519e-18c1-4da8-ded6-08df5f3ef99c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF00000048.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7414

Move the logic in tb_acpi_add_link() that maps an ACPI device to the
tunneled PCIe root/downstream port referencing the NHI into a helper,
tb_acpi_tunneled_pcie_port(). It returns the matching PCIe port with a
reference held, or NULL.

No functional change intended. A following change reuses the helper to
resume those root ports before a PCIe tunnel is set up.

Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/acpi.c | 104 ++++++++++++++++++++++---------------
 1 file changed, 61 insertions(+), 43 deletions(-)

diff --git a/drivers/thunderbolt/acpi.c b/drivers/thunderbolt/acpi.c
index be91bc6049008..c88998b7cb4d6 100644
--- a/drivers/thunderbolt/acpi.c
+++ b/drivers/thunderbolt/acpi.c
@@ -11,25 +11,23 @@
 
 #include "tb.h"
 
-static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
-				    void **ret)
+static struct pci_dev *tb_acpi_tunneled_pcie_port(struct acpi_device *adev,
+						  struct tb_nhi *nhi)
 {
-	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
 	struct fwnode_handle *fwnode;
-	struct tb_nhi *nhi = data;
-	struct device *dev = NULL;
+	struct device *dev;
 	struct pci_dev *pdev;
 
-	if (!adev)
-		return AE_OK;
-
-	fwnode = fwnode_find_reference(acpi_fwnode_handle(adev), "usb4-host-interface", 0);
+	fwnode = fwnode_find_reference(acpi_fwnode_handle(adev),
+				       "usb4-host-interface", 0);
 	if (IS_ERR(fwnode))
-		return AE_OK;
+		return NULL;
 
 	/* It needs to reference this NHI */
-	if (dev_fwnode(nhi->dev) != fwnode)
-		goto out_put;
+	if (dev_fwnode(nhi->dev) != fwnode) {
+		fwnode_handle_put(fwnode);
+		return NULL;
+	}
 
 	/*
 	 * Ignore USB3 ports here as USB core will set up device links between
@@ -38,44 +36,64 @@ static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
 	 * isn't bound yet.
 	 */
 	dev = acpi_bus_get_primary_device(adev);
-	if (!dev || !dev_is_pci(dev))
-		goto out_put;
+	fwnode_handle_put(fwnode);
+	if (!dev)
+		return NULL;
 
 	/* Check that this matches a PCIe root/downstream port. */
+	if (!dev_is_pci(dev)) {
+		put_device(dev);
+		return NULL;
+	}
+
 	pdev = to_pci_dev(dev);
 	if (pci_is_pcie(pdev) &&
 	    (pci_pcie_type(pdev) == PCI_EXP_TYPE_ROOT_PORT ||
-	     pci_pcie_type(pdev) == PCI_EXP_TYPE_DOWNSTREAM)) {
-		const struct device_link *link;
-
-		/*
-		 * Make them both active first to make sure the NHI does
-		 * not runtime suspend before the consumer. The
-		 * pm_runtime_put() below then allows the consumer to
-		 * runtime suspend again (which then allows NHI runtime
-		 * suspend too now that the device link is established).
-		 */
-		pm_runtime_get_sync(&pdev->dev);
-
-		link = device_link_add(&pdev->dev, nhi->dev,
-				       DL_FLAG_AUTOREMOVE_SUPPLIER |
-				       DL_FLAG_RPM_ACTIVE |
-				       DL_FLAG_PM_RUNTIME);
-		if (link) {
-			dev_dbg(nhi->dev, "created link from %s\n",
-				dev_name(&pdev->dev));
-			*(bool *)ret = true;
-		} else {
-			dev_warn(nhi->dev, "device link creation from %s failed\n",
-				 dev_name(&pdev->dev));
-		}
-
-		pm_runtime_put(&pdev->dev);
-	}
+	     pci_pcie_type(pdev) == PCI_EXP_TYPE_DOWNSTREAM))
+		return pdev;
 
-out_put:
 	put_device(dev);
-	fwnode_handle_put(fwnode);
+	return NULL;
+}
+
+static acpi_status tb_acpi_add_link(acpi_handle handle, u32 level, void *data,
+				    void **ret)
+{
+	struct acpi_device *adev = acpi_fetch_acpi_dev(handle);
+	struct tb_nhi *nhi = data;
+	const struct device_link *link;
+	struct pci_dev *pdev;
+
+	if (!adev)
+		return AE_OK;
+
+	pdev = tb_acpi_tunneled_pcie_port(adev, nhi);
+	if (!pdev)
+		return AE_OK;
+
+	/*
+	 * Make them both active first to make sure the NHI does not runtime
+	 * suspend before the consumer. The pm_runtime_put() below then allows
+	 * the consumer to runtime suspend again (which then allows NHI runtime
+	 * suspend too now that the device link is established).
+	 */
+	pm_runtime_get_sync(&pdev->dev);
+
+	link = device_link_add(&pdev->dev, nhi->dev,
+			       DL_FLAG_AUTOREMOVE_SUPPLIER |
+			       DL_FLAG_RPM_ACTIVE |
+			       DL_FLAG_PM_RUNTIME);
+	if (link) {
+		dev_dbg(nhi->dev, "created link from %s\n",
+			dev_name(&pdev->dev));
+		*(bool *)ret = true;
+	} else {
+		dev_warn(nhi->dev, "device link creation from %s failed\n",
+			 dev_name(&pdev->dev));
+	}
+
+	pm_runtime_put(&pdev->dev);
+	put_device(&pdev->dev);
 	return AE_OK;
 }
 
-- 
2.34.1

