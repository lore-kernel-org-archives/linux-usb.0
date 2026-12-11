Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167402;
	b=zBonW2Kn99xXhlvaQGSx4u0R5O1IdJUN54omWoSD20EWJchDsXMOV+DyQBD8t330qDug
	 RrC20baCMvKYGtQYvTkhbsuAUSToJIenPhe4eGVDTcReHV1qfxXeIOm0sR23t7HJ9XZpw
	 ecrLXq9OEkMUsEOHCtRDq01avnMWt8bYgixeKyrP2fo7tF7ZW1ciB/JlBfKXxgmDrd7+Q
	 bPM+6juHIY9HDs4y0lQ9b0R4KH+ZVca4FlWJWpUWcbemG0fYVJ7skny8EYei2e+H0YX6t
	 7ZGeC92MT50I90JKYdu+4IwwsPDTJYh6kUt13UzuiW+EWsOafgcuCsrcCpRhnBvpZyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167402;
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
	bh=8ImbieGyfBOdhPdIkxRhhAXiV4/mSjQO6I8EFCphirQ=;
	b=UWhO4Fd3bAvZ1Ie72M948Mjqy9cwIbfLfl2SmcWQKhHoPZumclyqOoDCWUS8x/VRom8C
	 2YzZEWaRaYU742VT8xj12x8WkwI/UNAPjOBwDPjcaPwXn63NrWuTZtAPDI66OyHxNviAJ
	 fjqTvzpax6ZFJG+iB3RKZbUlqMnxM3wWUxqtPg4P5uyhdJAjnnIctjLOr75YH1vvizo3F
	 PnLWFrNxs8bFiarQIJmcdUnKloi8aZtskDrRPDimEpOaZbd3h+o9A1vz0m2t3ASXa56hs
	 RbqweaCF5k+DdziC0wzA1DpkYFHsj78KnAIVA1Pl/4pxHcefOnAhSMZZoOX53/C+W5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LJWA1eav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.37
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011037.outbound.protection.outlook.com [40.93.194.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3271606A32D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 13:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3271606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LJWA1eav
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sy+TKAwaoG9ojCBgAPo1k+VR5VAJt+oSgqjz9WSHB4YOr+SaQRo4y8Vc7i16Z+y+sCOWgf3ii8K/0vtUYny1D5HKZ6lWXbIdEbODQ02omqEny5mxP8A2eSaodthuA1Ubl14KNxvGriCv+bE6ggZAUkD8n3x/j17cn18wwdKb648oKdLg19lcTdc9jtHyw7U8DIVGGYVhltZpML0Ak1gRQxnFIsnaGFjFzgeZTAd0+DCChSkwYik2sjXqXbKsbcinm3k/fObiGiHKGt++Ktwjz+QxQ9at5NjjHJkl/QYQqretkwsa6U1WiV53hLAutuUM7q/bWCa8ub1JIHlTRI3jCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ImbieGyfBOdhPdIkxRhhAXiV4/mSjQO6I8EFCphirQ=;
 b=MKf9o+DEI3HZMbyosX5jX7VPC6g0mL2E0Wegviul8ZUXKyPZTBXll30QY2V80loDJGrJytJbJbOC60GlkepRJpncQ6gYFFu9EDEvR092+qUJ6AqX94ykQVjiDR9WFJp7YaxBshI3GWYYVwFvKV5nIa6s7nolztZXjC2Zvn4avt5gByZK1s1I2/24XptC8wW2AuY+kNb0QtBjXdAupX7rvEqq0ywLjGUD99/+Wzsdj2pCCp4dmwRKm+sxRkLg9Xpv4PJXB9H4WxGUHQl/PmEzt5hKa5UNnSwHS2gRVzIhoGfKyj124WHOTxENM36+TWCV/YTa+Nw99vnFQFKpUYdnug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8ImbieGyfBOdhPdIkxRhhAXiV4/mSjQO6I8EFCphirQ=;
 b=LJWA1eavhhHNXzQM4GIBN4ShC0Hs0/bEyzxUtcCD9rXXQGkWRLaEaPmbMydXR3dyA+yn8s677gowz+9JjgibnmPIZ/MS/G/yvNEE3lPRTeYfIpG95MA7eGORZhRTMGHRqxV3Uo2EzL8Ojw0XWjqFOS5fzIDF4ZL4pk97p3AGV1Q=
Received: from CH2PR11CA0019.namprd11.prod.outlook.com (2603:10b6:610:54::29)
 by MW4PR12MB6682.namprd12.prod.outlook.com (2603:10b6:303:1e3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:09:51 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::42) by CH2PR11CA0019.outlook.office365.com
 (2603:10b6:610:54::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:51 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:36:28 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH 2/3] thunderbolt: Add KUnit test for failing path allocation
Date: Sat, 12 Dec 2026 00:05:54 +0530
Message-ID: <20261211183555.3905904-3-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|MW4PR12MB6682:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a304f71-6f7b-4246-b60b-08df591a5f48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	a94zQJ5vm9UIUcjWE2S4Zp4nZLoichk45zqNPFFSI7GKpQPCXdIm8vhCRc4hMjMmywI15/M6xDcEKzUW3r3oY+43BYGg7hp+SpnZ8oNGRWNb/D/Y2x3hbi2xGEI2YKzXHGTkorYIM0f2gB1FTmziVUjE+9lHYwLnO4Xt3IkQi2UzLX38Jwg1KUZLcMsdi6zCC485cp1qPKwgOzDNArsJu4CkCEkUzT8P0x9acINSQVaOufRdBNWiuu1L8cLE/wJZt3rW4bDncnv/J6xs7w8EbTtyiaP8NyHS4NhbSjAVu2xgPdQpbFSrIaNjM5PbijkHuFgj0j78q2Gq2byhbhdnTtheSEIfZDwqTzv4yLTn9thq6uQ6nQ5TSOwj5ze3h9b9/y2I5HdqRYHmlHtZcX17EqwOLdmtPupQ2xVfiy/gi0vvaKqjpmWW/Zo/DLjXNXoXrOmnYIDBN8h2x4SbjJ44oC59IhC3SYgIfhS4DDzpoXVUNRju2XNqAk13cVTJYKcuZx8d/TDVOGAs7y4FXSubtB3L0WC2t0MJC8DSckYM7nhURCaKOMFnR23Ma0550+vmzu7tueds1wCaUki4XQTNDAn4WoZfyuLpJQSXuobfbCTVav3VDnP5NUoc7lGSOOGauu5b0kUWbBzKWO4wSeCUVuFbkR0im3Gp6IVILlNtIL/Q9FezZKWUKw7mnvm6VVimYBizLQWofpVF0KtgMz9i3Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KhcXlqx8CFXZ2BI78iIcP92etHtJ8fo7LZlCQCzPafLZL8dWt82+SZ/socqCg5BKOyoddHsw/fNk4AtVZ7RgwI7myWYQ4CpQ1LLHESqt/nc/zonXHMY0f4pkcX156o9InuslZaxPIlnyY+JRX5gfQB9sLLGAps/yUDVyHMIZkg2EIZpzTRiPQkVWPTPKN6o4oHE9j2sY3j7GUArjxq+KZDu1lO+IytI7FtzAr3NHv7faTLMvQD/XAcudN9jyFZOQtfK+o0oOOj1gTlG0J2yE+gVnZq6u8TYWmKREkWjLPA+gtgD3vMJdCPAIRtET96IZoxZeZccsA2A97zaInMXPZDlFtkxjL89Akmg1BfDvSPf23GSMMpmtzchdpKcEcXQMIfzIaDFFpfrEbEoY3puwZVJcJotTcTp8YFWviisTyWbfx1LIZ63dwgWrUK6WWZUX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:51.1966
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a304f71-6f7b-4246-b60b-08df591a5f48
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6682

This makes sure tb_path_alloc() does not leave any HopIDs allocated when
it fails because the requested HopID of the destination adapter is
already in use.

Co-developed-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Sanath S <Sanath.S@amd.com>
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/thunderbolt/test.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/thunderbolt/test.c b/drivers/thunderbolt/test.c
index b36bbe8bd7c1..f6831f8b4019 100644
--- a/drivers/thunderbolt/test.c
+++ b/drivers/thunderbolt/test.c
@@ -909,6 +909,42 @@ static void tb_test_path_not_connected(struct kunit *test)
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
+	dev = alloc_dev_default(test, host, 0x3, true);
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
@@ -4529,6 +4565,7 @@ static struct kunit_case tb_test_cases[] = {
 	KUNIT_CASE(tb_test_path_complex_tree_walk),
 	KUNIT_CASE(tb_test_path_max_length_walk),
 	KUNIT_CASE(tb_test_path_not_connected),
+	KUNIT_CASE(tb_test_path_alloc_fail_hopid),
 	KUNIT_CASE(tb_test_path_not_bonded_lane0),
 	KUNIT_CASE(tb_test_path_not_bonded_lane1),
 	KUNIT_CASE(tb_test_path_not_bonded_lane1_chain),
-- 
2.34.1

