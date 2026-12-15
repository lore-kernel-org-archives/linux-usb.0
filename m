Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331094;
	b=u4hNJ20PcRq8Nj8HdPnj41zsrLPP1/V4FMyCWayvCNTClSZNLrZTt+F5G67AUTsTHZkU
	 C2IkBGqW1VF1nHETlWirxn5IiQvfg/AN0g4wQ7rCUIycyhG6hM5e/3QTxjAhdqZmVadlI
	 yM4UxhW302sLucWa1/Vr3BgN85V2DoWyHV1LmYMho1ZcR7f4Uj/1CePK7CDkryjbTOWEf
	 WKV3QIWzZG2piYGRkNCnfv1cjArvjXeBel1Bc8ZOX1E3AZTVbwayIPEzKCeFZQO3mcDZ8
	 CdSyYYnG3WjAjkNS/yRFA5cLYrfHI+hiUQ1oL1VvhsX5drppUqlSSLl/cz4/nRA/TwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331094;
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
	bh=rVjCVLb/wBvDrFBEAOMfOW4Qzf6aziojpMEOmEjbdIA=;
	b=OORNfgcqdE10g6n8WDJlI6HHW6nf0+GLef6gm4Dd6oN5FYYnTDyjjgHxWHYu2W2rp8bZ
	 6mvU8YEewYTz6k8CXrciSS5Uw5Lc7Ilu3FdEqIob1jRggu8d/lYZeXh/KRdNMM1TfYXy8
	 X43q+1vmsa38lQzD6vduwo3Gu813uKzBzJA+swEpfHIpxIiNMCj+txbNeDUwSkYZqdfC/
	 I72kTvrQuoF65QEQxblW3FeodBXIVLGMj0bnkbKmLI15nRDpNI31YEpd4DEt6tSaB7phh
	 /eqe+QrkVcNf+p9Fgms+FM+p0ECP5EcbR+uKahgsDuc+4IXhgziUho5FcJw+oj1CsSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xNNl2IpU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.20
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010020.outbound.protection.outlook.com [52.101.56.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF2E606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF2E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xNNl2IpU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SpbJ7FUYsipoxT2Vs40a7LcjyrOC542J6SM4n4L7Y2SkkdyM3ytYGewPAKxn2l6fFbShBFG1tPVQt6xCLLdsWDHEcG5Xka5G2L0fTZcnc1C5NwDRY5wpt7YUOuKIKyEoeebTLa5VLp+hWIvSHCZy5vJbz4W6Vu6jgOkwXFVlKhxKLmsb1OnMxiYk1qAEP2kcdbcxiDqL7VsaE6L1HfP/K+r66Xpw5I+Rss8hctACh0e8/fkA34yY7Y1K8hZqBSPEQnG80YZJ73DQXgODh7AoKkvJyQRQ7q8gVZOodzPrWSW8uHAlHBuZXn7dKNGnFjt776j+YP+4Yg6Fv1dgeqsalg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rVjCVLb/wBvDrFBEAOMfOW4Qzf6aziojpMEOmEjbdIA=;
 b=dUfy4+Gi95XeocvasvrNmXl8GwrHUb/nBL7aMBp70V0CXrajeVwEZoQZy7WYoNQxf5L+2uBIXnb+F55I4rxBOw+W8grJiClqG3IxpgfhCekP3kJxu3xOOs/KhUX4PFgHq/YUQB8qsjKNSTE09w2wdEDSkCKpcSqQcPLEAqgYwPRwGaJPh0WtT5uO9s7qN5lLittpylqHiH8I28O0+0A03askAag05LHd5V+hId+QEEbZFrdV5kI1S1j1uhSDoPGumYRtpNlpIcritnOPdF1fs7lvr7uI5iFV2ONKFx9oU8bNCZEbBJqv/vzbf3r7w9cooF2ThAT/YHF6Int+hxIJYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rVjCVLb/wBvDrFBEAOMfOW4Qzf6aziojpMEOmEjbdIA=;
 b=xNNl2IpURROpSnhiNs+2rW544zOFmFGTMWNWywbU/sYv5weh0G3Z1C0PEBllvASXGpgn5WlbgPML1NqN7XkRPNjM7C3HQXuVgG9Lkb1pdg00GVHGlHooOoi3achhJAuQ8isc86DFNg0c4FpXQZaPPasXdYMueMBCoUR4HN+n53I=
Received: from IA1P220CA0003.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:461::9)
 by PH7PR12MB9128.namprd12.prod.outlook.com (2603:10b6:510:2f7::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:38:10 +0000
Received: from BL4PEPF000003F4.namprd04.prod.outlook.com
 (2603:10b6:208:461:cafe::52) by IA1P220CA0003.outlook.office365.com
 (2603:10b6:208:461::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 10:38:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL4PEPF000003F4.mail.protection.outlook.com (10.167.249.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:38:09 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:38:07 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v3 4/5] thunderbolt: Retry DP tunnel creation that was skipped while frozen
Date: Tue, 15 Dec 2026 16:07:27 +0530
Message-ID: <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F4:EE_|PH7PR12MB9128:EE_
X-MS-Office365-Filtering-Correlation-Id: d15fe822-50e9-41a2-c846-08df5a978357
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|22082099003|18002099003|261026121527099003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	mqtPAKDXGfkNhOoWG0t1VhNKXKtC2abpOehJEBfwlGdfMOhuc/RCquvJU7MjU4o+SjE1057ehT7Ycf2wVHMvv+SIhoaPiSmnEG9jYQ9rjoamvo2nDOp/wTemKcKwVY4VbLRCfoyfzZ8SikSBMb3tIBVA+oLVF5Sg1YFQJnWzIESvmSul9MB41HryBZW+R2dbxeM3zcPndBUa5ykT6SJIfwui77ovZLmqkOGCTDuP3rKrSpIBACWczfxxTtwPnaMzjKt4z713O3CgYwtcn1ajvG/IZB3wlQZ0ru+exvM3ez5GYSjA35hB5UODYBU6+Z4RZGL9s+e0ayzYmZnGr4EAfWAqXWwsfO4mO9bcqpaGH5QGFYbOsQxa20PM/TDqvzYzUo25iD902W6U3zo+/dwZgLEGZ70aoJByRlVG8L37vmFBkPVLifmb1V191fAU+M3Hrldf5k0bLgUkvgdxq1pE7DuDxRzfdyRyYp23vAnjVeFnTBqCjL50HyO8GAakcgcHT2+H6jbeV0PQ3G3gxL4/G4RveMRPfRLcwio6Hr3PsA0oBkdTAbNuiBbSeaXZ1umSftdRGpRmiViIn5sMcjelGEENSJa7IZsDz8bXo/xA25xuADp5z56Lj9qQgPgBnm8D7bttAnVu8XZZTr7pD8lMllwvS+MYG4CLu8jMMDmb9E7Lq4qKlT4C76PMbQZPvheaceLBuNbgNV1VSKAV/geiRg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(22082099003)(18002099003)(261026121527099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6VS5zsVQba5kH860RyQguritnfscuJK8XlLHLrDTz2SD8IDtWrwFBnvY8cklEIFVez/tmFglq82lyzfYy0xWVLPvuYp/Jr6ORv1ZD6GyK1PWQGa8/ODIMszL7UmalkeUZL2j5XhGmuzoyG105XvARxbrXzkGL2sqYDTgaXMWgv26TiYNZCX25Ugm5xLbMDWDWuZDF5chTynYnXSOqbZRDe9GptnF0Tlz46a3Fm/mz+aXGo+NsUhIeo+AjL/q9a7Ev+gNOXxjMGSlgr7HLwgqLBU9kealu1oiOs2JJFlXMnNulD+erQR0jeelo1RV0n3xNgRnqYKTfWMUsF+b7gF3LtrQu9613c4mNSGPnAoQayaDrU0RY+GstpVIq41w5b2ACItbKUXZsfcW46KTv+mbCKQlXSCmwy/gDW9M2ubn+THLdI8+O0lLSQJtFdJ3BxDN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:38:09.9667
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d15fe822-50e9-41a2-c846-08df5a978357
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9128

tb_dp_resource_unavailable() queues tunnel_dp_work to pair the remaining
DP IN and DP OUT adapters once the tunnel has released its HopIDs. If
the domain is frozen before the work runs, tb_tunnel_dp_work() finds
hotplug_active cleared and does nothing, and nobody queues the work
again when the domain is thawed. The adapters are then left unpaired
until the next plug event.

Fix this by recording that the work was skipped and queueing it again
from tb_complete(), the same way we do with the rescan. At that point
runtime PM is enabled again and the other devices have been thawed.

Fixes: 9e291fb1ad0d ("thunderbolt: Delay re-pairing DP IN/OUT if DPRX negotiation fails")
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
---
 drivers/thunderbolt/tb.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
index 9377f04e6efa..1452343854d9 100644
--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -58,6 +58,7 @@ MODULE_PARM_DESC(asym_threshold,
  *		    acquire the lock one more time). Used to drain wq
  *		    after cfg has been paused.
  * @rescan_on_complete: Topology rescan is needed in tb_complete()
+ * @tunnel_dp_on_complete: DP tunnel creation is retried in tb_complete()
  * @remove_work: Work used to remove any unplugged routers after
  *		 runtime resume
  * @tunnel_dp_work: Work used to delay DP tunnel creation
@@ -68,6 +69,7 @@ struct tb_cm {
 	struct list_head dp_resources;
 	bool hotplug_active;
 	bool rescan_on_complete;
+	bool tunnel_dp_on_complete;
 	struct delayed_work remove_work;
 	struct delayed_work tunnel_dp_work;
 	struct tb_bandwidth_group groups[MAX_GROUPS];
@@ -2137,6 +2139,8 @@ static void tb_tunnel_dp_work(struct work_struct *work)
 	scoped_guard(mutex, &tb->lock) {
 		if (tcm->hotplug_active)
 			tb_tunnel_dp(tb);
+		else
+			tcm->tunnel_dp_on_complete = true;
 	}
 
 	pm_runtime_mark_last_busy(&tb->dev);
@@ -3327,6 +3331,11 @@ static void tb_complete(struct tb *tb)
 		tcm->rescan_on_complete = false;
 		tb_scan_switch(tb->root_switch);
 	}
+	/* tb_tunnel_dp_work() ran while hotplug was not active */
+	if (tcm->tunnel_dp_on_complete) {
+		tcm->tunnel_dp_on_complete = false;
+		queue_delayed_work(tb->wq, &tcm->tunnel_dp_work, 0);
+	}
 }
 
 static int tb_runtime_suspend(struct tb *tb)
-- 
2.34.1

