Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796418238;
	b=fllOL246YmTCBKbW8eKUcBhHCEz789aGr/YTqpx3OJ+LYbchavJuehaYQidYbYCqQAb3
	 I0QLh+SXR+3/YpcfokvnbzGMYn4M+0YtBODkQy7LVpkw9ZlImgz+uLFEputhx4xZgmmCA
	 ZRFVm5uqx3/5RZ/9CFaxPpgGJsF3i3MTCz3uZAjgsRS9IypE7IiCc74bce5aNIaOlMzBy
	 2Zd+T+1gi9gdjzOJayzkaF2IRHPDBCHHZqzcaUikik873L5RfYsVA0ZHqEmcZRKfr3xty
	 e6Dk+I/RqVFm5eJUur059rRPGX9amv4eoRcu+MnyP0ECng3N/ICP+hi6JhE6Cn8SNPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418238;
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
	bh=XTFEGhkCehsA68af0OP3eMKwl1I0qdxPw1PxLJwoXLc=;
	b=2583cxjJLekYPB9cuR3oPon2+IJfe9V87mE44GgsWOwE2aWeDb8zkEGpbCDeWKKRrBjs
	 6XXb7O1ZZsQNXhAdKvzWcLGlM4Jb+zNNvpihgA6X0cl9HHsfw9HOhgbzF/8oKe1cImX7O
	 SPIQ3sLges4usajKGrnLtPLZCKibIM92LkK1ShBsdE7w2ZUVY+vimvTAuDpfOGozuBQBd
	 eId20IXdDu9HwIR9hCQORM+GM8ta31WfPCsQ0FLnF2nnNzl9yNBDTdtXueIvJdaBlqkt5
	 v6+9TtR+srM9bF6lkvBztSuzC5hlDKo2vZbZphR7rH1zfERN7XMj4/XuJun1dnHHqmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="nsv/ffD9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.35
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010035.outbound.protection.outlook.com [52.101.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A674606A322;
	Fri,  4 Dec 2026 21:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A674606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nsv/ffD9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VfuOy7M7m2BwJiFBVee7Jz16jl2Rj8OhqDxo3JIwzNwOeHcXWGUtgRbBADLKHxk0GWOl82t/SuCrlPn+vhK+LRNbVyeNpfGvuzfItOmX9/mfm9hUdUiCqiruApRxCTltppc1uVZStrjEu7sQgCEvXvlF6wzubvyUfUoFszZqQEd4LKP+MHJHU58ACa/fN+Aik2T9Wj2fM0hhRlei7RDQjVXT1SDF9dPQ2T2iJA3W+6LotOIlUdJMeSZiBfDUppusov+L0dNia/sX4HiG6dKUcR4GgLuzWeh2jez595AsZA1x1dX90YdN5LooTLDoFwplPIqw7DusiFvI+neU3vTixQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XTFEGhkCehsA68af0OP3eMKwl1I0qdxPw1PxLJwoXLc=;
 b=r8/1wGpBnCyAnXb6r4babSVJRqu8z95hqDg0PNa7YTdwCflhXUTA3Z5jqow03EqUPvABbOkp1Dx4lhxnJjxLHY78/SLfelNENIIgR5F7tM9HPadVwRfdWu+F4NWhEclTRENCu5jmhOhjO0HfF1C+YahEhTJ8r2YsoOXP4AsTuBJeW2GxSSJose5KFKHUy0ZWgDfZX3bTzE9FfLd8T5yx+3qFRws2yIub9McbjYlyN03/Atway2Vu4FaXtyFvnfQsKQpBqdUPw9eEujxccZlC5bbafsOy5OHPOFPZcqq51vGHGsoiwjJUj6Z3jUqqD2V8oNamxD9Y7f0VeVRjBmDRcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XTFEGhkCehsA68af0OP3eMKwl1I0qdxPw1PxLJwoXLc=;
 b=nsv/ffD9vN5NFia8ldEL9KXXSW48L6xJbX4cOYdztnHJVVYPKTBBtN4/eMfDcN4QVyGfuOzMt9SjUNCvt41A2QE/rlujrnoCIG3T62wU6ABOB6mOtq3US9o0qB9HFUh4kWJBZpxX8CvdtU1w8WW5QbneC5ohBwVAIyxZZaolDms=
Received: from CH3P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1e8::35)
 by BN5PR12MB9463.namprd12.prod.outlook.com (2603:10b6:408:2a9::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:01:28 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1e8:cafe::27) by CH3P220CA0007.outlook.office365.com
 (2603:10b6:610:1e8::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 21:01:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 21:01:28 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 15:01:27 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Fri, 4 Dec 2026 15:01:22 -0600
Subject: [PATCH v2] thunderbolt: Always generate the USB4 host router UUID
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
Message-ID: <20261204-thunderbolt-v2-1-fc467b34c03c@amd.com>
X-B4-Tracking: v=1; b=H4sIACEqE2sC/22Nyw6CMBBFf4XM2po+FISV/2FYtHQqY6Q1bSEaw
 r8LuHV5knPPnSFhJEzQFDNEnChR8CvIQwFdr/0dGdmVQXJZCskVy/3oLUYTnpk5U1fOyIvSJYd
 18Yro6L3Xbu2P02ge2OUtsRk9pRziZ7+bxOb9L0+CCaZOlVHnWtu6VFc92GMXBmiXZfkCzQ+/L
 7YAAAA=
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|BN5PR12MB9463:EE_
X-MS-Office365-Filtering-Correlation-Id: 01a0a5a2-e7f4-4df6-ce6b-08df5249c3c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|261102123227099003|56012099006|260925021311599003|10067099003|260925022911599003|260925021911599003|261026121527099003|261021135927099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	0EariIpWxkaO1vUjf+pTmQcFcseDcpXBRpQGj6TKmeKCzlPdxmUbaNKPeoZlyAn1525IOPSnYQNnEqQIjjCqAU4ZMg9BYO2oeydIuCiRvd5KzZB0nGYsyEMU+PT5OED51jrqMp77Vb4L9wevyyPyHvG2XQi26PT62EMUetgDF/Q+muhCn4XlsNJAaCgHhOwyIJ8G9vpIMSJeMAKm6O+lhphYFUIzJ4JtcE0rQNpXZPtu60do4eRuOPhoaHupN+3uOim3le4/C13cJHhW9136NPMB3D6ok5zhBxdWJxoHJ0h8KmR2ra7fEGCbnKF8X3V7O87+pncnWC0WoeRLVYRnF61p+hkv0FQEmv3pL0Z3fqzbmoeu13O7FvxKXwkpODNE6ePv1AEqoopb9nD6x3zHRygab2Rmuk8u0BcfoDbPADIWQFXWPNG2jcaFcYGPTWVOpXfnPBc1NFmGc7BI1hnjnxkMF/t3fJcDIt2THdDL33CqAU3LAzgxNrLrQ+1LKbffNHm2QgRHv6SYHXIKXrrk/ro9XmJmrh09E5glUrdeAdvH9tFk1ss6R/gxSxZhUFXBsUbv2DmCD6yetewzAI1PIxCfRbxcKybeXgFGjyKDaOJERd7Fd7NbUrrllgE1StYIlPS+26om/CGncJQ+jUvR+QogEcl5zJO7HtAxwT/AWZw=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(261102123227099003)(56012099006)(260925021311599003)(10067099003)(260925022911599003)(260925021911599003)(261026121527099003)(261021135927099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2nwNulvNjgtVV9KMurEoBwY6H058Joc7XY7ZmhEwbp/nSp9GAsI8YqPzUpAhyrIlKc4koPOoCen4Z6lDCX6/pSWoSkkNi0Lqa7+MK0ZX9LRRf9PjlnUHORl0cF4R0Zlp9Yo5HukKUJsxWVE+IxQffXo0X/PHL/Lab/Lk3S+ns90SHm7Y26sbl5ybs2JHqhjIcAdTDLfjZ3eiSlNRDqR1GXdR9p19+FYAEso7VNH8xxFD3ONRxbE4dTwJwiOlf6xrSo5ZUJPmBg+CUGmc9qNWaWW1htPY6lDfmyNh1eqX581tA5oTe+c2pijEEkZ52xtWV7B5n6SXW4nKTYaudGashawHCZBV1heInmFRwcf8zZpqLD9Ws5/R113fPlbm3JZnJhbfEzkHdWMkUEZx4/O0mqeRS2Xst+xBB9rCfngwxKEoEHsV2xv/jeulnNiqhOz5
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:01:28.0321
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 01a0a5a2-e7f4-4df6-ce6b-08df5249c3c7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9463

The software connection manager derives the UUID of a USB4 host router
from its UID with the upper two words filled with ones to match what
ICM does. The USB4 spec however requires the Domain UUID used in
inter-domain communication to be generated according to ISO/IEC 9834-8,
and the host router UID is not guaranteed to be unique either.

If the IDs are not unique then when two of these hosts are connected
together each side sees its own UUID in the inter-domain UUID response,
treats the link as a loop and never bonds the lanes, which caps the
host-to-host link at a single lane.

Always generate a random UUID for USB4 host routers instead. ICM never
manages USB4 host routers so the ICM compatibility argument does not
apply to them. Device routers and non-USB4 host routers (including
those managed by ICM) keep their existing UUID so their unique_id stays
stable across boots and matches what ICM reports.

As a side effect the host router unique_id in sysfs and the MAC address
generated by thunderbolt-net (derived from the local Domain UUID) now
change every time a USB4 domain is probed. Update the ABI documentation
accordingly.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
Changes in v2:
- Only randomize the UUID of USB4 host routers. ICM-managed and other
  non-USB4 host routers keep their existing UUID (Sashiko)
- Document in the sysfs ABI that the USB4 host router unique_id is
  random and changes every time the domain is probed (Sashiko)
- Note in the commit message that the thunderbolt-net MAC address of
  USB4 hosts now changes on every probe
- Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
---
 Documentation/ABI/testing/sysfs-bus-thunderbolt |  4 ++++
 drivers/thunderbolt/switch.c                    | 21 +++++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
index 4c954cb6b5e41..f0f7302613267 100644
--- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
+++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
@@ -192,6 +192,10 @@ Description:	This attribute contains unique_id string of this device.
 		newer hardware) or based on UID from the device DROM.
 		Can be used to uniquely identify particular device.
 
+		For USB4 host routers this is a randomly generated
+		Domain UUID as required by the USB4 specification and
+		it changes every time the domain is probed.
+
 What:		/sys/bus/thunderbolt/devices/.../nvm_version
 Date:		Sep 2017
 KernelVersion:	4.13
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index 8899fea713ac2..a693cf123e71b 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -2873,10 +2873,23 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
 		return 0;
 
 	if (tb_switch_is_usb4(sw)) {
-		ret = usb4_switch_read_uid(sw, &sw->uid);
-		if (ret)
-			return ret;
-		uid = true;
+		if (!tb_route(sw)) {
+			/*
+			 * USB4 spec requires the Domain UUID to be
+			 * generated according to ISO/IEC 9834-8 so never
+			 * derive it from the host router UID. The UID is
+			 * not guaranteed to be unique either (it can be
+			 * left unprogrammed) and if two hosts end up with
+			 * the same UUID the inter-domain link is mistaken
+			 * for a loop and lanes are never bonded.
+			 */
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

