Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331091;
	b=ZZDb/SzmL8NrKr6lVsDINWTZR2vLyL7nmgBF7qnyigs5UXh0m2gyz5c0LAw/SZ6P7xxv
	 Kt5yqpdC2yu1grSOMf7nlu76nZjnPTeGN5ZOmirZ8BZl9rK5o+3V+EHRZPHak482CrAFr
	 omwo0GVK5dBwBSkvV6ul8CzNLOdD1IWsEYeaYqEC0RdT5cr4F/SH3myF7IodueLSNcQmf
	 O5kXVgdpJZpNLWFCUU7pHQBIRxFtC8kyzjkvgWnF2NoI8XdHRjHYjZGitL6GVt+rfnmRj
	 W8DnvfyCrCbbyd1x8LypbQq0T9zKKPaqe+qGIdmWvP7od3NMt/YnHGioP5byLvsn84Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331091;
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
	bh=bJXH5mv874eDO3hYqguh7VGQQztqtyr0D08oyTyM7Q0=;
	b=jwu9u1CFGT0aWRRGxKVwCPlGdr50eiK0YtsfUqq6wGF372BDedVhDijfagZGvNnfGNs9
	 sB4Zoy48i/4CirfuSpM+h7BUDoHtmlsALF/ki4qaWHV5Q8LZTuzzKfU5FutYr9d7lH0e6
	 tkXfA5gGpJabJJNlE7Go6vQjAEN4oCPeyQ+AmG59eKbcMu/6dzm0fTzgBQThkZb1vn4Vo
	 evK4mkicPCMuRG9ZKvG09iNb6aJCKrwd6BzRhUyCQyKCDresJYPcYinMyRg2PMtuLjhxU
	 0c8TxOAFEL9bdZ/NwqCyxp6LjzBKxmTx3M5QRyiUAH+Nv2nxWmd/Ea5Y5Qo2fr8F67g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Z//j76np";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE0E606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z//j76np
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmHekn+iCDfic0d7fkqlsfkpaMV31jdr2mSIBpUk0ghKzNsuorWImQgGBdsxQ6UhzxpDKUCWcKXt6nzfoEJp6oDtrAGms8R29MIF5hmWWL1fodbeQHRcX+J6xK+5HREgC3xxnK/gXvDHduNOiIKiDt4XsTNCmoXfz2TLpcYXn/NxWEdRxoyZ+elF46Rx5kjwlRNKoWoieCXurlfekfRgj0NT7jz/QCFjUpIohDQwDXcLuUpzA7JmEim9uifWUjd7gsEoxswTdAw6iHYFU9i5FoNj6xRVF973IyBNihpbCbkODsz79Zgo1Bfzcsb6nxOb93rmviXriph13SFkbrGp2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bJXH5mv874eDO3hYqguh7VGQQztqtyr0D08oyTyM7Q0=;
 b=RVruZcAYYp1lXlsLJBXwy7wpV6xUjAcHRSO3xT7qC1R3lNJ0u2Dmlq2o9GP77aE2rmksJna+KAsBIE8AdPJOetBwFPALIbhYsRtMdslcweOsw1BJvkHbbVyDVqQoCjpXNlTzAtWveDNAocOHRFUGrbEWftuSiZn4ZjZOk9AE1VfbqOPRjaJR0o5AtffEGcO8OQ+q7kNPIMxrZql6tLNmGVg+PIiRpRO1pnIHkErZvKEAgW9K8Oh6pLJzK5+34n1AcgXYuC+eQDBXiayp/TYRG1zw4lZSecDyy2hCy4iaUO5Iw6iwP2bsMww4fZIqFLK4iYnWaJ6o2XjhefT+r5XDBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bJXH5mv874eDO3hYqguh7VGQQztqtyr0D08oyTyM7Q0=;
 b=Z//j76npLsYGaZ+bDO+6EeHyEPFuc2bBb8zNqcdrwpa0zwpf6tcVOlpIFpy+xqYi3Uh4+QYKUn0B/TQ2gEwDRXCeaq3pu/QD1XvDiE5LEYVnTNIkbuih9PplvtBys1NwvQTy33F9H/kdMt/8OYBTCbjR4OxmU1Pj+ynv++2V1po=
Received: from MW4PR03CA0056.namprd03.prod.outlook.com (2603:10b6:303:8e::31)
 by SAVPR12MB999144.namprd12.prod.outlook.com (2603:10b6:806:4e6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:38:06 +0000
Received: from BY1PEPF00026959.namprd05.prod.outlook.com
 (2603:10b6:303:8e:cafe::96) by MW4PR03CA0056.outlook.office365.com
 (2603:10b6:303:8e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 10:38:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF00026959.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:38:05 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:38:02 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v3 2/5] thunderbolt: Add KUnit test for failing path allocation
Date: Tue, 15 Dec 2026 16:07:25 +0530
Message-ID: <20261215103728.2585571-3-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026959:EE_|SAVPR12MB999144:EE_
X-MS-Office365-Filtering-Correlation-Id: 632f08c5-eca9-41a4-c5ad-08df5a978099
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|82310400026|36860700016|22082099003|18002099003|261021121427099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	H/JijLnwl0TKSYdGpMrWeX6x8nciO5a5Oua4WKlTRQdRk22zzoqderLJDFYsSFjzV+SSWQaJsGL8YJhGVbSEPV+tbNA3q36CjA7cH/xb90t5cUX6xibDgi6ZewbjvMkC2iOgg9MmK0G376IlQD2GvSUVxNBYtvy0IMsBDy79Rn5NsfzbiYqPkXnj2GM9BEXNIwR7DKCBM3BzRADlXTKcgZSvmNhVddcaXqVxyz33gbaMSmGZ6TjtSPgJVFgf5RT+pdr4NDNAsW0fz5dw0uR9ygkQuRY/GFzA5eJjlMuy5+dYPk8OCNdM8kBgawSxfnPU098Ul1EPATjIoNu1cU/PcYHfZYdO/RYAewOgrzPsfasXs+HMejBP5OsFzYTjS6lwCduwGHfzJ2qEsTfMWo0KQKWWEdwG+FksKDiBIiceQZx5up3T5AHvK797xnn8xtZaE9ConK7o7y+bmKb+wIx4xujJqMb8UuAjvf+IaGqiQN1TuYlWZuaMHf2s0EzS+GZJh2r2wMZuCgQuNlyW13GJrZC3CJtv9Ln1kMlBPaRctJ7Op1P+u4JtKEEdnJD5sNdCG4PcXaHZXGwE8uwpgESjqK+8ybFZXSPUc08qsbeOt7GD3znIi42VZ9i3KMh/LlMvJ+3jVAW9RaxXy/K9u9c01MS5iaRtTLQFca63RYuNZt1hALgcKPHfdvWMlzfPqby07kl5UTXJ87vNxJZgyxtI5w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(82310400026)(36860700016)(22082099003)(18002099003)(261021121427099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wz3pxbJfh++E2x5DP9EiQJz+3ZHhtg+9YGR+/KTDL2VBoONDuRv8df2yZxVU2okuislp5pbY/1CkAboVG9GBPwg2l9+5rwgkMEMl4GhrBBUTr0+ih4Huhnd3DuOLKGzF4t4G6oXInuZLrQH9o7gnLCJhFxH+4mAVytwuULisCNU2Pp8yCeUAAEuIhuI+B2TW+4IUkg8aMtbkeVbWKbNrbpWNkbyXApl7vlSH1hpv9BErnqQ4TuGxsoiVrM/CelbjlCHoGTPrZPfUJrSRUkXm30F2l8Z2a61krjY+UuJccL3vVIAuVqrSDGqmKF/N8nMPt8fWZTRYKR72dseQICyz1qx5QaoexJ4qQDlWJgdnd/BBOmPWyO4cUv9YcFmGHggC3pztQEtvTd+ZrT8HC8//7eCVWrckiFxogaIBZND5xmkSuPPiaFGUAyvf6XVh8tRL
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:38:05.2739
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 632f08c5-eca9-41a4-c5ad-08df5a978099
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026959.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999144

This makes sure tb_path_alloc() does not leave any HopIDs allocated when
it fails because the requested HopID of the destination adapter is
already in use.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/test.c | 39 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/thunderbolt/test.c b/drivers/thunderbolt/test.c
index b36bbe8bd7c1..42a8b90adf18 100644
--- a/drivers/thunderbolt/test.c
+++ b/drivers/thunderbolt/test.c
@@ -909,6 +909,44 @@ static void tb_test_path_not_connected(struct kunit *test)
 	KUNIT_ASSERT_NULL(test, path);
 }
 
+static void tb_test_path_alloc_fail_hopid(struct kunit *test)
+{
+	struct tb_port *in1, *in2, *out, *down, *up;
+	struct tb_path *path1, *path2;
+	struct tb_switch *host, *dev;
+
+	/*
+	 * Two DP IN adapters of the host and one DP OUT adapter of the
+	 * device. The second path wants the HopID of the DP OUT adapter
+	 * that the first path already holds so allocating it must fail
+	 * without leaving any HopIDs allocated behind.
+	 */
+	host = alloc_host(test);
+	KUNIT_ASSERT_NOT_NULL(test, host);
+	dev = alloc_dev_default(test, host, 0x3, true);
+	KUNIT_ASSERT_NOT_NULL(test, dev);
+
+	in1 = &host->ports[5];
+	in2 = &host->ports[6];
+	down = &host->ports[3];
+	up = &dev->ports[1];
+	out = &dev->ports[13];
+
+	path1 = tb_path_alloc(NULL, in1, 9, out, 9, 1, "Video");
+	KUNIT_ASSERT_NOT_NULL(test, path1);
+
+	path2 = tb_path_alloc(NULL, in2, 9, out, 9, 1, "Video");
+	KUNIT_ASSERT_NULL(test, path2);
+
+	tb_path_free(path1);
+
+	KUNIT_EXPECT_TRUE(test, ida_is_empty(&in1->in_hopids));
+	KUNIT_EXPECT_TRUE(test, ida_is_empty(&in2->in_hopids));
+	KUNIT_EXPECT_TRUE(test, ida_is_empty(&down->out_hopids));
+	KUNIT_EXPECT_TRUE(test, ida_is_empty(&up->in_hopids));
+	KUNIT_EXPECT_TRUE(test, ida_is_empty(&out->out_hopids));
+}
+
 struct hop_expectation {
 	u64 route;
 	u8 in_port;
@@ -4529,6 +4567,7 @@ static struct kunit_case tb_test_cases[] = {
 	KUNIT_CASE(tb_test_path_complex_tree_walk),
 	KUNIT_CASE(tb_test_path_max_length_walk),
 	KUNIT_CASE(tb_test_path_not_connected),
+	KUNIT_CASE(tb_test_path_alloc_fail_hopid),
 	KUNIT_CASE(tb_test_path_not_bonded_lane0),
 	KUNIT_CASE(tb_test_path_not_bonded_lane1),
 	KUNIT_CASE(tb_test_path_not_bonded_lane1_chain),
-- 
2.34.1

