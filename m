Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167405;
	b=xKR9DPy9vpm+S069yN4hZXAGricj4T2I4bT0tsc4D0VmvbSXHpEC3Eaqe9scn6CebAcN
	 qSInfs5twTqpFlr/BsLllWZWr4E98opPlwPXPBaMZ8SmJ/VF+Kon7N3vQHG1Vbsg89DzZ
	 f2oE8jKQG0ICkpZ00hmPgM6rysRkWRMP/RTCnhiNQOh0w2JZQ9ReJymtTcA9XjqSYHQ4g
	 uOerUlFsdKtPgVMGWt8Nbb886k1bnF/MaH2NNmuImFZkzlFDEzJXnu20PbG08XdlVeQx5
	 1J3p/XK8FXTvY7h3omqi6IhWyaVZ8xYhCvzi+Mw+Y9Dk3V4L+Jpg2WoZLGXiyfwyMjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167405;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=rx3X1FXJzTOwKcQGQI5+yubpX5bZqFP+Lc7pPSqlwQs=;
	b=SCcARuTjiljQkmoDgCbgpKPcazIku7HoZUT2BXDDUk/2Grg8Z+Zk8fiI6aaHNRbHB6Rg
	 qdpDx+alkiB1R+uCRsv6SguJ8BVbWhu/pc3BKxv9vBuLevGKExobcjpML3021k4x4CnkY
	 fXHGpH0kfh9yPHOOlIIdHpD8RrnTqwQrEM1tIYe0l2P2WCLrVApiDSnOgq9bHrPF/RyJt
	 MzRjQlxW1WElUaRuhCZM+zjE3oCoaUIEWQzo7JPusHY8HdlKrBTU7QsoqqiqfINBLnib4
	 LmT8iwodIcv3B9dbaxAQQyh436h0plWbwgfghzLfNb8KkzlVvTdf6p6og/nwVDkaq1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jscDTWEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.25
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011025.outbound.protection.outlook.com [52.101.57.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE46C606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 13:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE46C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jscDTWEW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jtdg8HXGSDV/iAsDfNdep6Hg9jT6K2II9RXkqEhS+sa2Yy/05ir2s/4E93lc8wlMWJah9IGZcXIVYzqhbrtHaKT35jWbmLDx4tnCZo6tAhzFFg+cQtwQO9SB+4Ch9X3v3k5b3++tw3Os30pm0Hao4GihSSKCBtRr/YIgyhG9WWiZUkFOrpfBy1HEAKs82RWqJ3tRTuAQrwLHZ2kX7v/3ZyUWNdqvUXSBzRwu2IBcjXWlNcvDKH1mgNDsA5ohmvgJ6T/G9j+HTePi6cJZYO7nROwXVCOVQk33cUC4AaSbu8Aa5SOhot7UYq6XJ85olkZMkLtp+OPxnIs9eNtBsF85yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rx3X1FXJzTOwKcQGQI5+yubpX5bZqFP+Lc7pPSqlwQs=;
 b=Z7glCA66YnZSFGsxyXeekTAQmwsUGEr1QiAMwqQyRHUqANQJJcsXr02233jTSyT1irACvxunUg14518p4JeeQDubnw4aLKJ0NvyzdYvIIfdZkclQK5hlrrT230urFfgipYj/YgpOkQCzLiBZZ2aHOB5y9dsN1aLiLYfAqYQKDayNA/6M76813xe6eZP0hzoxdacUcWeFSnhUSpZ8PPDMJ7jEPIs9fkvgAfdE9Rf8JPNIVyDq3IgZUUNo+mYcswwDjyHwjEKfxIW/TrExco6/bquGJMuQvcZB0hL+vWop2tYDtL0Vvty4yPi8Qw6COFXsJDyE9Ebey8Hcc9MROEOdSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rx3X1FXJzTOwKcQGQI5+yubpX5bZqFP+Lc7pPSqlwQs=;
 b=jscDTWEWkdb8b9/2V9I0Pde7ENdcp6tIeiJkpxbDflKVUC5gC8/GaUfPnRTgiD90hZyP3b3VHAmyqS136JPFRnx9/A/L0jW3gxJ49QMW1QAgLRczI+pR5A/QTv+4SPlYnZfEG/+pEg/pymUj23tG6VYAm7fLZ62A0imdy909h5g=
Received: from CH0P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::18)
 by IA1PR12MB6435.namprd12.prod.outlook.com (2603:10b6:208:3ad::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:09:57 +0000
Received: from CH2PEPF00016D4E.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::6b) by CH0P223CA0014.outlook.office365.com
 (2603:10b6:610:116::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 13:09:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4E.mail.protection.outlook.com (10.167.244.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:57 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:36:24 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH 0/3] thunderbolt: Wait for DPRX before creating the next DP tunnel
Date: Sat, 12 Dec 2026 00:05:52 +0530
Message-ID: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4E:EE_|IA1PR12MB6435:EE_
X-MS-Office365-Filtering-Correlation-Id: fa1e2aa3-5dea-4a89-95eb-08df591a6328
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|11063799006|6133799003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cHpHrgnZz+1JS7fegHT4Qh7rKIe0GyUmxcm4DKjhA4gvb3YFX7AgkPJDtqpeAt13tz6gXr8OZZB9m/GqWS4ntqDlidC3VjPZXEafQn/rCpwWwfZG0SGAJdKKxloyYxIX4GUMr9Xxy5PgKClDDH9VGyRq3tPRhIAIvNRwH6TGi5PoQojSkvnDb7i120CDi3C2HdUO2iFB7W6s1l0gZlpF7s0abqGBiJnBd581Mr8RLI7LL9S1aaFApHVaCp5oTMMzOerQ7xo3Re3O9oAc0ySf8ddaVHuwGb+JXt9k/d35emsS5m3mkmZJ/iS1VM9ZJ3xCH05y3w44BK13HfHqC7FTh9gDIa6iKvCNtNOHlJuOSh/qRdKLY0ZIvIK0uUtUIO/BkfJD3BPxzmnnILDGSZ2lFGmO0pQ3/PHmPkGnTdDgtBwK/hGt2ld4LUWvE/Sb2mMLhfFdYAu2N4FcRtNukRErlPVCA0DFpOi8EUKxPp9IOeH1Kohx815vAgNSVqSEoQp/oRUC4PStAerofdvb/eBIXOVIn/7p2tjlXsXbo00FkVa11Wrm3kQ/hlDlZ10iu+1uFHXv/cvCDOTLexn6MF/zHQdBnwRxWlc5wMQIhCkYT8jVMRdrwM/bPzKkfBMeXFPkNlTB+dIQUiiqhcyOxJPFRrux9OEeR0QLICNPNx6uuzYzfjR8j6x8QhG4ewjFrJ9aJUHTbn3aGzNmgEUf+U5klQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	T7AngHPjunaWH0Z4CXMGgsJJ7KSfwdOPkmAb+JArgiD1cHserC9ybvFWICl1boOJlojoHac9tXUO6dfL3Vo4E6DrkGkmasd0AfXRPFk5WLXA0URfsy+w6nMssnKtf7TL1/8MKmkLM0+4mqANRcpm3xshjAQZNs7r390GZkCgnEzn4/7ZZgufncW+BG8ujJrqTMD2q1kut3gLYU0L/ZlK3zF8K56OwOQr44wQgV5oZ3at9Yz6ZiNNXmpd8d6LRI1KFqatI8mvaHlREMjbUqC24d8y9EKrKmYVTBvAgX4CgJhaEzmeg05hzDeU7J/I/XOpvxkDZwtO9ohOn6nqEvqlP2s1DdsYmxd6um4u4iR5Pi9MS9lIZPzi7moP+u4YPRDCKqJVBl6XJ0UFyXTAHUKPrqneRYh38fwiY0rRlD3jXwqU4TK8Ccuz5EBRb3Px3JNm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:57.6977
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa1e2aa3-5dea-4a89-95eb-08df591a6328
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6435

Since DisplayPort tunnel activation was made asynchronous the next
tunnel gets created while the previous one still waits for the DPRX
capabilities read. During that time the first tunnel consumes as much
as it reserved initially so the second one ends up with a reduced rate.
With Apple Pro Display XDR, which has two DP OUT adapters, the second
tunnel is limited to HBR x4 and the monitor cannot be driven in its
native resolution over it.

Patch 3 fixes this by deferring DisplayPort tunnel creation until the
DPRX capabilities read has completed, as suggested by Mario. This
applies to tunnels using bandwidth allocation mode too because the
graphics driver enables it only after the DPRX capabilities read (26 to
33 ms after it, in 21 runs out of 21 on a host that uses it).

Patch 1 fixes a HopID leak in tb_path_alloc() that we ran into when
testing this. After DPRX negotiation had failed
once, the second DisplayPort tunnel to the monitor could not be created
anymore. Patch 3 does not cause it but makes it much more likely on
kernels that do not have commit 9e291fb1ad0d ("thunderbolt: Delay
re-pairing DP IN/OUT if DPRX negotiation fails"), so the fix goes
first. Patch 2 adds a KUnit test for it.

Testing, all with Apple Pro Display XDR:

  - Patch 1: the test in patch 2 fails without it and passes with it.
    The rest of the thunderbolt KUnit tests pass as well.

  - Patch 3 was tested as a backport. That version still had a
    "!tunnel->bw_mode" condition in the check
    which is always true for a tunnel that has not been active yet.

    AMD host that does not use bandwidth allocation mode, cold boots:
    without the patch the second tunnel was HBR x4 in 36 boots out of
    36, and in 7 of them the monitor came up in 5120x2880. With the
    patch it was HBR2 x4 in 187 boots out of 187 and the monitor always
    came up in 6016x3384. The two sets differ in the display firmware
    too, and the resolution depends on an amdgpu change that is not
    upstream yet. The tunnel rates depend on neither.

    AMD host that uses bandwidth allocation mode, connection manager
    started with both DP OUT adapters plugged and the graphics driver
    running: without the patch the second tunnel was HBR x4 in 5 runs
    out of 5, with the patch HBR2 x4 in 21 runs out of 21 and created
    78 to 85 ms after the first one.

Basavaraj Natikar (3):
  thunderbolt: Fix HopID leak in tb_path_alloc() error path
  thunderbolt: Add KUnit test for failing path allocation
  thunderbolt: Defer DP tunnel creation while DPRX is pending

 drivers/thunderbolt/path.c |  8 +++++---
 drivers/thunderbolt/tb.c   | 36 +++++++++++++++++++++++++++++++++++-
 drivers/thunderbolt/test.c | 37 +++++++++++++++++++++++++++++++++++++
 3 files changed, 77 insertions(+), 4 deletions(-)


base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
-- 
2.34.1

