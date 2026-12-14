Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245261;
	b=o+Wz62J3t8azysePmFyAQjfJgQtiu5OcfJ75HyHNKovQAn1j0QDZq668HtaN5QHeZq5N
	 hs4Jc2d63H16h6YiU6LxW7k17DvX1Gmq87riaNyFL+i3qIRyIPfiOOUhVVpQPjaMC77mj
	 8o+qknvuIEo6mn56cb1vt+m5XLaFfcihLCIuXybVU+g8iIylsj69z38lbQC6UxDkxlBnj
	 0vw1SIrJ8jpPjZQJwl2FaFqxeCl5A1XwhkxbdnfeNArbGMt/atkSqi/S43wEnJcZo6VyX
	 0ei27opfJtml2fKFdceCd2/G7mKNoZBM6IWGSnec4JeJrtSUBA2eXYLZg3W86UM19IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245261;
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
	b=BNSWAbpmz6v2hqp3rweA+qD8WFU9WT/w+NVL4eV3qibfnK246oDGPKIWYCz8acY8WIw1
	 CkINpURO8cdT4of8DIwGNVBZ/91YuzEz/fIPBLfuDOPputwYTeSyr35W/gz9zkyCt3pmw
	 CZYbugsSk4xwzH6T/PiIWZlJwlah/oEancLNiqCqImCCfNZ5xvjycYsJTSn86WxedfX9Z
	 5rokC+MkSVREenxmuEPQLYpmQmI6KRTMYhwCJkJs64SHn1s4flF0f7+4pKqZ/5bSe4ED5
	 TkJ8uSknIk6f21uPWMeDbR7zHK15XJlwsZ/U6mRBpqyLez7cxp4+VUH7hFaJfDsddrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KUhaQHWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.69
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013069.outbound.protection.outlook.com [40.93.196.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6D260A2601
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E6D260A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KUhaQHWN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnpm8P954ZObKW8t+pYSfpDUpxRVtd9VFdCkwx6ALnxGer/ZoBue9QEocXDuzj2tXH3vR3ErbuWddG5JJmWbsnaJEnNtqSp+MQoEdpr28oLS1G65KK0m1TeQXlxuGnXPXj/vI/3tBJgwgl5nk5K5HoFkbiTpMUZ2YlTpUKvTmHY+17kgYYQnfwESiO8iZvxoe0MGnk+7VTlGgQnzS+dk4h6Rlv/NGYgZA+hzu5N1heyd3OBzFi8LsEtJHywjP1mKS4RLCo866TqLWq8TELKpfCVOBHYXuACvXdGGiUCNRb/HR4CGXqXYt2f2PUnOyX3RP6S88iyjYLQaHyL1rBSI6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bJXH5mv874eDO3hYqguh7VGQQztqtyr0D08oyTyM7Q0=;
 b=gpFYNB8BR1nMsVWAv5PBck2BwAJqDD739w0+woYvralWrP3yCqEOZoSdoESXZ5f/DOjKB1b+t5erLANByn9qoRT8oFCNVbc1KZ2YKHZqUNQyaGZstD5nMMQ+JUefbD2pP681wNGUKQ+RrnikIYjoznlz4XI7l6fwzkJZNkxyFZ+VGE3lf2KvHE/K4hHsutKeY0jRsNV972RZ6m5ssdwRI4BFL2nUiBsxMBxyNjEUJ4ylNr3OUewnL25/GO9Msp2La7jBvj+vcSoo38BCh40cRR/wvyIT5YM3PbRqoRZ5wfavoMshINK5Bxl4keEbWCxqk+56Jl4OUiYMhGQnTUjq5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bJXH5mv874eDO3hYqguh7VGQQztqtyr0D08oyTyM7Q0=;
 b=KUhaQHWNmcuCtRUGyzpmEu4UgIx9j+c1z69LPShZU//HTlqnZ1EfHp+rHsglbe/uLOtcVoG0UVC/DqPwP7jTGGKkiuDy5+45xwaVpT5CjyG5WkK00XnLXYq7n4MReuEPdV3mnX0GensNVbIQbiMPJto3iDasDXnbehTjTVKcpS4=
Received: from CH5P220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::6)
 by DS0PR12MB8293.namprd12.prod.outlook.com (2603:10b6:8:f3::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Mon, 14 Dec 2026 10:47:28 +0000
Received: from BL2PEPF000352D3.namprd02.prod.outlook.com
 (2603:10b6:610:1ef:cafe::39) by CH5P220CA0011.outlook.office365.com
 (2603:10b6:610:1ef::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.17 via Frontend Transport; Mon,
 14 Dec 2026 10:47:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D3.mail.protection.outlook.com (10.167.254.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:47:27 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:47:25 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v2 2/4] thunderbolt: Add KUnit test for failing path allocation
Date: Mon, 14 Dec 2026 16:16:31 +0530
Message-ID: <20261214104633.2490836-3-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D3:EE_|DS0PR12MB8293:EE_
X-MS-Office365-Filtering-Correlation-Id: a52b677b-86ec-439e-5a75-08df59cfa58c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Jkj2pP852UsmeHnwrelRwyb4zKgT2cOeptTzUQ53kkzV4PmIpLcJbgYVPD7zwPlXomRijVPkwR+zyvu5JbMu166RN4+aIjRLUfNe3/c4Ij23GuSOxOMFG80r1Som+gQNyuPfzVpeoELDx/fJ+l0PSzdcLdNQsXnUZ8JL32768Z+Y7qaMfnThNFT9TEJG+wkZyqP6ED62zHVEvKLBRaugG4HplIlBYVSrtAVA2LWaVbQ5EgYb7upSQnh9Hjnrow+Q6TSpKFj+yaBI8a+Z+4LQ1umMZ3n3BUGvSa5P32GMM+uLvDqOMAkAMU5suIoVSPVI2G+CKQUSlFhh4x9snalcBg8GADXHbE6GM7il/FNUGhP9MLOdKdtcC1MrOTyhFi9n5sEOH7MK2BuEFs+J6kF2GV5amPUb9A/0VE+jMOci61iq3NNxWZUVnRNYN7m8CSs6NeaOStvOi2OqKAPBJ9BD5Pa/17mXoFJ2xr1WFwT2HOPlHzj5prHLAq+zmNripKE6VmnWsHwl+Bh+IolGbJIaTx2LqBTBsAdoJe+kXB+VN2FRwaBc/bsCpKTBuFnbjV08UR9sU0CYC+ipeFJS92k7OK0h9VHC/SLQ5q1aCfwi9BNI/+mjgFyNNlUwkAhuyVhgAiuOXp7BQbxDT6VTtotq1S5zX255lkk8YjVOvZ5VPJ/l0smxoZVZXbUt6Qm4GNh99X1Vt+keMofZikRQq/uIUw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	otncXy5BBquLCiBSpUQawO48HKyPejnh8d8rnK/9C+USH1PxFqlvHgIl9umyVl2H0qs1ZAtwRfg4GJc91rI4lxjuPOtp7EUr5EnDJB4BKMI6TzEjP+qusn7dbRlImWOLbtZyOst6dGpzSi/CKOqJYgo5DiN4EfGmxvdBZZwlx5qDYuI/kDXsXi3/fLtUxhuUpNmk1t+X82MGpBsAToeWRc6+8sFysdKPu//3hsILj6T32wdQtS8XfaBuM+wMFA9bXyQDvYfkM5mTLjHo24BRFQdDRP56G6BJxYxW5yeta/cZ7c3b/3Npait7Fi0610NJsk52kpEc00GM+ydZN/55yVR1DPW0HEJPUtGCu9sQfyjpJvB9eXKqScgHGJUKamVfOgJIE9I5AzgT0Dd/xI4Zkdxwyj2F4QeYp5hP0kqe4Au7vRguKZqdEIxfXap3XO0A
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:47:27.9992
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a52b677b-86ec-439e-5a75-08df59cfa58c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D3.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8293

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

