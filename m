Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842816;
	b=5GxMXfPodkSV/qyUCWK9qnZU6tRnb6YJTy2zoGuY6j7Cw0QWVUXmSOO9v4m21tOmjuK3
	 Jr5Xbd/3stMogbbyBsffd+D8t8Y4YZrCP6RV6ATvx96oZgyT/jU9DyV8zd/E05k9CqNG4
	 lexhZcLEEGdXii+Ewyuz8YhF9/8lNzOCejMcAUw0fNrLmV3hTR0VdF0uHVR0UE5MnxP0i
	 wgiIFFgsRRUjpZOuqpryc9vWCDh/C+w0PMCQeHAGoVWDaMNExs3f7e/n0z/xkKoySHRFs
	 2UWiDBC9Yw3OmA+qRWSVsd4QuHBU2vRej0WeB3JRrwRPaQN0fvIcvgLlrf16VTqZLWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842816;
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
	bh=+gAJ63Jk2PZZF0yZJ3VXgiUprWJXdMrzL0py/vQ8rgA=;
	b=McDQb62XRL9++e5SqiICJPNUKZ4H+Q1LxzJPrE9pKs7V30xq6WsySrovRlewfO9I4t/G
	 NPyZqdYOHoQwDQ4oBHrCyhDiGNXwYDWsuHe/eGvFf49HHM56Mg4HND/WGq1ArVwwl2FaJ
	 8+gGBP9oL5x7nsRU/BufembHRq9S93ny9q/QIkMH1B2dhAOHHWFT0ovU7zQN61NC5UpnV
	 A+QSmub6fV8tDqbWkHXvZyIQAYEkgAjnbtIu5WVR7YRtjOhZZrQZT9QkMT6ifNrNg2No9
	 WLFMhr7+/feSx6g4BkVVQ9KfY2tHnNXd1OEuA1L7pXVzQElDI4u/ds52QlE3tW/orPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IXffZbhm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.40
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013040.outbound.protection.outlook.com [40.93.201.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B285606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B285606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IXffZbhm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oEuj28JHvieNfwZxfmRoM8I+Ny1iauqLECnugvO+PhEMv98lx6/dcJVvvAIHp0P8NoyhCv3xlkIsi6aDBLystRQk/HvBw876DtXojLC+nI4Rf01HMGud5vmFhTHGF6LuE4VdrnE1D+4ERYbt9CRcLvunv397svEzTGEiqSJGMxKm7+mGfitgm6xvpQIeY6Z3Hl/M1fvU29nArmK+qjJWhyNcKlIKNtdNG35G0LuU/Gz4Mr8yTH56B+cMMM9z1iifDbTxzZ9agpZDO3P9UU/NJ0HZBRxhEJpFxZxbUcWWiPButvN+Xvt43OIJJqT/BQn0lCn578BqzEGj8a9afzJG5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+gAJ63Jk2PZZF0yZJ3VXgiUprWJXdMrzL0py/vQ8rgA=;
 b=AI2RaNWCZUhOW2lSesVc7zeN8v1NeXjSH5abumI2ltua+6wrVwLG5dc7egioqXbWUxZKDn0NbX1fGM8aCorv4BzWFZ6QpFvLoT8vg5cNkomN5X6wlJ/Ow+XKaAmdKoRTNfDZVsAUKdFo3742p6t2I2IY34bM5xcqkOb8gJ0MkiBIMooHK4slFIaSLxWB0YZatWUME92RK+yLszotGkVbugA09cZIHLf0XPDNH7cldm0TJ1kNgJ3wpZfJVz3bdTIuGLA2LEmYMeCzlTuQcDicQs6iOuIssnuiZuTkP1Ftf+EmClHp6fnY3G/AAoxQjx8oQFMZFJe16p/YSx8wgJeD6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+gAJ63Jk2PZZF0yZJ3VXgiUprWJXdMrzL0py/vQ8rgA=;
 b=IXffZbhmG6BlUrRt2/exnU5bCa1KiximgDmcelgERWcfhBGBtqFGUpxXZm/9+0Ea7Wf9cE6f6mx5mNH2Gq//N9vWceWDLiNSxzq7EQCix8JhBlLPoWaR3LBfZpJvkTvgMAKFRMfeh4eV0s+kZ9kYA1tCK32y4FBuUuNGThK+mjE=
Received: from DS7PR03CA0086.namprd03.prod.outlook.com (2603:10b6:5:3bb::31)
 by CH3PR12MB7619.namprd12.prod.outlook.com (2603:10b6:610:14b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 08:46:52 +0000
Received: from CY6PEPF00000047.namprd03.prod.outlook.com
 (2603:10b6:5:3bb:cafe::8f) by DS7PR03CA0086.outlook.office365.com
 (2603:10b6:5:3bb::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:46:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF00000047.mail.protection.outlook.com (10.167.247.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:46:51 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:48 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v4 2/6] thunderbolt: Add KUnit test for failing path allocation
Date: Mon, 21 Dec 2026 14:16:25 +0530
Message-ID: <20261221084645.3177287-2-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF00000047:EE_|CH3PR12MB7619:EE_
X-MS-Office365-Filtering-Correlation-Id: b1aa79d4-cb14-4dcc-e54b-08df5f3ef506
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DdS1iRzUhZG7pAtXBI5bJTZLhJtF/jFOfIJSXmqL3M34OtHGfXvSFPHFZbvpTA5r6p+sFaFxXX8WnvPnyaUgi6GPdaxNLGtpyn+/8y18uqGWtQhPABWhLRfy/M2XP4ri43YRn4SeHvkXuPThyK+gVDYVeGKLkKivlBMPep4MW5fVQ+VcL53XWJTTmyxzJ74t9JPvG2nguUDBIWpRiePZq/4JHmk8A1wUN32GI/Qn6CreRcKivUoHf5BLfe1ORKuk5JSjnGJF0A1HKv/TPFGaxaXI/LBxtFjvp2ri1JQnHdueK4ks8jJjnfk7A9GcHGR2zRAicrhcO/HNnIozyHsTv7aJ6j6Rvs5rGdakZT5PlGtE4WUMlLfK4RiZGwEl7kfvtstmrGTRn7ApCDS86Hpw5M+S+MzJ/z0PIV+i7DhxMLpyN4ITGlcZXlwFmB2KXBEX8D/OTleFpNYqVdBiXN1keM6sEfzMvJGNb110aX7I2XhNrI+AKMYIgtwah4/KHtNLHnWM4lwkb68MbIgVk3K28df0PxpTpCL/4n9/QcdYgK6jyYeQrnzoN5Ru3v6J7JKehLjwe2tlme7Hbz2a7CSiP3vBv64cA3sktVsp839iPbfOz7bnY/ceEtz8w41SMs1x0Ez7tJYkUv9e66KgSBDVm9v//MrGcQ8OHsr41c1yR/UUJmCIBRkimZMR6mLyhIWxxt4LzFFgpHRj+tFAaR4RiQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	h8tVqjIektetp8IWc9GA6Oe+JKqIzj15mKVnwDuG41RQflloguOWuf5HQgRaQgJq839vqLT23Po/qaPhPjqb9fi8Mx8mdJB4lmVQEk8XY69lwLKWp1e/iG1RvoTWYhV4vjBTb2KLercZtl4LmWDsIWAAW2a0zjPyptgCKWFGKfDW3z2rnPZf43lLsKbPni0fMecuIsQ96MHwc5zUDIcrVIFJHUc2otOpXCVZGNphwEbF4dJNqfeksLYkZnFY+7o3DR7uVkwtTcpNDoRWuvNaz+CD1HKfOjhXdDqz5UNfupN8XzvZt7XZzvz2mmzCEinFfnvFAiisCunc4llXZR1CSztMpJA+deATAmGkzzIDRxBAWyqXc9d0B4Uphtz/lSZpcCGe7yJOSXIJ0MBWIX/VFHZFx6LkauQcdHX2+mnmcsRV9gagw5mHWc/vXuZkGuKu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:46:51.2486
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1aa79d4-cb14-4dcc-e54b-08df5f3ef506
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF00000047.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7619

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
index b36bbe8bd7c18..42a8b90adf182 100644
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

