Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655751;
	b=TzLaFAzmqwsdYuxoakk0IfD8OCgRXKxa2u1TPojWZDnGhfddxe2vF/5wuoNnHhN4iZuT
	 970LZ9lfNSLq4jC4qtYXDD5qCLLpzlf8IoZZ0o1j4JmGoi+or9iqGZxHHG/uD8nL6+uPh
	 VJqsyxtqqlp7S9j8A0EiaBV61UJmuAKRbZwXT5Hm3/57t1gUyhOOSOqRHXuO9/EDqHRkK
	 PXQr37v77+9KghhnwH46fJkJq1xgp1Wj1XTSBj9hETChZ+3ppqzVAAma3vE1Hok8zbPhb
	 lgGWdCFSsdcuZOpAVw3W+pFC+hC5RtFpSqiG52zjvIqHFIm9QXakNyixNSjWBNQ2cxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655751;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=98lF387H+cuMBX3/8PWc6m32duBznvNdPUCEe+EmLec=;
	b=qfu7zDO6whQDv4LxxuUTSCnuJgB0rwk2ljfB23Pczr5xHhzlXBtmsX9H5MqeRw4X5r6G
	 zhoDpUxy5Qg2hD4k8zdkkmqGpJHlnKKzAnT76fuwawbX4+Y948Kzc806LxeFb3w08sBYQ
	 GwU6iUNE6Sd0+H+OhwmThci4KpKEOlot5iPAvwnKzrszqh1pIiYTlqPsvBuoGkNlS7QLa
	 yi/QJQlYT1HRFwNXiNkgx0HkQyY25gxmehsYBafFLi/lAVE8xYgALomKxyF+hrOy6hXqh
	 G7kt0PG1jg1qtPtEncn5vasm1vTr1fBSZfrPsd+RHwoqQ1EVnuE83yorzHSkwVp2l5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dLyKF0Qn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.27
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010027.outbound.protection.outlook.com [52.101.61.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0A060A2629;
	Mon,  7 Dec 2026 15:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0A060A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dLyKF0Qn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IB4xljtLlhimZHYLZ6GEa7SSxn8rSNdIWv55Z9SDcb5d2vlysyqjnHcgogJnoWGA/0vY5NmengoZvMguo9xXOJOC/KQxxpcSrntv3iItBmY4XAlHockKsEh66eRddKC6psTjS/zNLdGH+0dI7M8mO8T7W1/yeBg0O1/Khx9QU6MoBsQoXKF+POioL43o3diE87oHoHGD34lB5lS+vA1w0wUr0q/gKuogXuIUUnqtnt8/HgJGQ4/EWF0mVvQtX2zN3duc8rxd93Gw0uME5gs9fRMPiWGOG0u6WGtqzoZJ9/9thls8JhnYoTHpRWZH95y+aGwkIxrX0arWaKy7e+vemQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=98lF387H+cuMBX3/8PWc6m32duBznvNdPUCEe+EmLec=;
 b=vmYvB9QfF1Jt8WIeKEzYqW8KQbasGl1c7bcQPxqRwAY+F55X2ay6GrVrcHgaD75L3IyWI3ggXhjiC60v7YAm/Y8y3EEdJpCMVa/4iV9cacg6sONMOmBPMi6YmL/p3/rS2c7qpo39VFRnjrFno8HQuGtpxoO2C6TNUu9G6TcxB+79Hgfy7zcrBkBEfwNRYizxEsVhb65gGyJWIBK8ZFa9LneY6s+GGAsXboD5h4SvJRrhpLR+NhLw+ooH+T2IBND0DbhT2RoDPXwhBJB9dsZCOHMlPRnIfnDR3Xsm2CxlakFmT3qTLgIlewL4i9SqpwxjmGq1oWhE3VIkrrX4uRZUMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=98lF387H+cuMBX3/8PWc6m32duBznvNdPUCEe+EmLec=;
 b=dLyKF0QnD6R9ibuFRu1MeSphXvfpylOVCKZq/tQouvTfhVh5GWEdbrRBu7DBBtO0SL8zUGPaH97ROpb1tXkAwh+Zzq5tM893BTvg+WY+jsQBFEVcz3Ez4foIM7qnqTTvb/45FvXcNG1V0bhfnEjdLGIL3EcGSrJyrG4StQ45IJo=
Received: from LV3P220CA0075.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c5::16)
 by PH7PR12MB7115.namprd12.prod.outlook.com (2603:10b6:510:1ee::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:02:12 +0000
Received: from BN3PEPF00022BC4.namprd05.prod.outlook.com
 (2603:10b6:408:2c5:cafe::11) by LV3P220CA0075.outlook.office365.com
 (2603:10b6:408:2c5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:02:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF00022BC4.mail.protection.outlook.com (10.167.248.216) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 15:02:07 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 09:02:06 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Mon, 7 Dec 2026 09:01:52 -0600
Subject: [PATCH v3] thunderbolt: Always generate the USB4 host router UUID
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
Message-ID: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>
X-B4-Tracking: v=1; b=H4sIAF/KFmsC/22NSw7CIAAFr9KwFsNPal15D+OCr8XYYoASTdO7C
 3WhJi4neTNvBtEEZyI4NDMIJrvo/FiAbhqgejFeDHS6MCCIcEwQhamfRm2C9LcErexaK8meCo5
 AMe7BWPdYa6fzm+Mkr0almqiL3sXkw3O9y7ju/pczhhhS1kq664TuOD2KQW+VH0DtZvJtsl+TF
 NMqxovLFKLqYy7L8gJrXxL08AAAAA==
X-Change-ID: 20261203-thunderbolt-fb97fb283a60
To: Andreas Noever <andreas.noever@gmail.com>, Mika Westerberg
	<westeri@kernel.org>, Yehezkel Bernat <YehezkelShB@gmail.com>
CC: Sanath S <sanath.s@amd.com>, <linux-usb@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC4:EE_|PH7PR12MB7115:EE_
X-MS-Office365-Filtering-Correlation-Id: 4079fdd2-787c-4643-e928-08df54730fe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022105027099003|261021121427099003|261021135927099003|261009223027099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	fKRY+r9UJUBGTDhn7ZdNA6iyeEIu5sB2UrpJrL3nt2qRo4vCKZ5/QK52vOAwzo5HCr5SQV2B5p+k92SFazOO4duQtnHpjJvGeLkdsvPxJvK2KusT/w1403YVBwPG2LBIXmnwpq/djMeBIz9pXOtE6dedI3w8+sHbzIx87A/dx1FNqfUxAJO/bY4W5MKDjyLcNuUgYUgkcfchr6IBAJgFTlLW5xRyJ0qsRfIxbPBlNq4P5ri9PFAGARL2ToQm6pQxbP1nV3vB/AG1aks/Cl+tLlArzkx7pIRodn5pigjO008QppgXaikL62PhVT5HTvnjKOj6DXqf5dq6jM60O2atilwODmwkcCSPYlssaM5JuKandKXkBsnjaN9ZDhROXTnSITdpeTQF8atwLEnyS6SkfIbEK6bogXITPtJcLMLQlEkJtwS+aP8Bc9S+W3fhP7qJs7uQo/HEx6pKfrGiZNlmNAoK7m2GMYH9WSnQjLllUtq/huQEs7AR4qlqvXKPPJQZuXLoAEO0NIXgkvvxyPaL9/u2HbqHIwHBkWlL3J36Z+B+Ag2bhay9IuAZHhXDwlNBlGIzeFZcLDz1sH07V4XzBv+pZzC/izjAl0shm1UzPKErcE7qzq9OpfUnQ5bRuO/Z6pUkRWodyNIwlJaJK/u5gOoMgdLdPDPf9+uQ4+VMmY0=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	m7XBuJyh5yugCARor0PEk8xNFXkOXJJuzqP9WFIyTcFHOjwdkgeeW68uDRaxmEVFoyVKJc6hbWJ/LgTQ/ttzgGf5vhOtT1GZUqnMNAEBjPRVJmzHZlboFj/SakRM7LD/cP9O2xxurQ3WYiEa9bYuVr6zV40ivawbOu6W5waBFX0c/UZ9pafTRieKZwPwnZmf1o5DzfnMRG1lGACmvxz8f6ZawbRntU2tzcouTv/DapYcRcyUIU1b/b019T9uAvsGxVBuTZf7xDLLEg8eZtBEkWsQcI3Fq1OJ6jJFesoUia5EGjqpjd289+rm6XWOdr8Eddrse1j6Tfs9t3TruZK/3D6UQhoY0pi4AgXX3GMvZRYQcVze6CdZibkx3Wl6Z+4VOOb+Et9Gs7VhnraPXUPbvE8xCQttEmsQjX9zPbLw9Wtcv8NbBpmjr0Y7NmaMvKBC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:02:07.3771
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4079fdd2-787c-4643-e928-08df54730fe0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7115

The software connection manager derives the UUID of a USB4 host router
from its UID. The USB4 spec however requires the Domain UUID used in
inter-domain communication to be generated according to ISO/IEC 9834-8,
and the host router UID is not guaranteed to be unique.

If the IDs are not unique then when two of these hosts are connected
together each side sees its own UUID in the inter-domain UUID response,
treats the link as a loop and never bonds the lanes, which caps the
host-to-host link at a single lane.

Generate a random UUID for USB4 host routers not managed by ICM instead.
ICM-managed routers and device routers keep their existing UUID so it
stays stable and matches what ICM reports.

As a side effect the host router unique_id in sysfs and the MAC address
generated by thunderbolt-net now change every time the domain is probed.
Update the ABI documentation accordingly.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
Changes in v3:
- Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
- Shorten comment, commit message and ABI text
- Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com

Changes in v2:
- Only randomize the UUID of USB4 host routers. ICM-managed and other
  non-USB4 host routers keep their existing UUID (Sashiko)
- Document in the sysfs ABI that the USB4 host router unique_id is
  random and changes every time the domain is probed (Sashiko)
- Note in the commit message that the thunderbolt-net MAC address of
  USB4 hosts now changes on every probe
- Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
---
 Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
 drivers/thunderbolt/switch.c                    | 13 +++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
index 4c954cb6b5e41..fdbe903ac9c4b 100644
--- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
+++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
@@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
 		newer hardware) or based on UID from the device DROM.
 		Can be used to uniquely identify particular device.
 
+		For USB4 host routers not managed by ICM this is a random
+		Domain UUID that changes every time the domain is probed.
+
 What:		/sys/bus/thunderbolt/devices/.../nvm_version
 Date:		Sep 2017
 KernelVersion:	4.13
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index 8899fea713ac2..ccc263016164c 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
 		return 0;
 
 	if (tb_switch_is_usb4(sw)) {
-		ret = usb4_switch_read_uid(sw, &sw->uid);
-		if (ret)
-			return ret;
-		uid = true;
+		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
+			/* The USB4 spec requires a random Domain UUID */
+			generate_random_uuid((u8 *)uuid);
+		} else {
+			ret = usb4_switch_read_uid(sw, &sw->uid);
+			if (ret)
+				return ret;
+			uid = true;
+		}
 	} else {
 		/*
 		 * The newer controllers include fused UUID as part of

---
base-commit: b8a56745a38d34f9db9723f7d0ef8ab10c0eabc5
change-id: 20261203-thunderbolt-fb97fb283a60

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

