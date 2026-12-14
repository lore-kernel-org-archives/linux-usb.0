Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797245257;
	b=b3hzt5wncIeKzcJ/GhugzLaFfA/E+zkbZXON+cYI7JJVYB845Zxmk16Vsi+2aWQUmVly
	 urXHvbij1sAG0Qa8GdfcY47KdF6KNTCsNWkPs8nFGjAtZSSTdlsZ+rj7dAQpAqar0SZE9
	 MnaLBy0+eCRHp86H+zHNjTJ8AQtahxZBbGAGNb0Qx49VCzeVV1nxBBP3HjYhh1QZxp34Y
	 4jx1sHwBKy8GEd8JQsnf7SvilFWvyD8rxohQ3U0v1lAbkjBy74wCHWIGUrQns7kh+fWzD
	 2ePADXR9uKcPOX+tOB1Dt0jPFjA7kP4Vz903ihah59MyhXJG7XxxLoNbtHn2NZtfkKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245257;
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
	bh=RieB9d8Zuz5cQCsl7wdytkeTN3I9ETA1QPSRWq9yzv0=;
	b=FFzvA5IYJWkTnfujqNZEza7HpLujqpC4NDpFhH4ulQkHQXfQcQw6Triw/0LdlKe0WqzG
	 Z703XCDdEYN+fcXLicXnowXk0vAAjNSwkgvehXy6vCIC15NCHTnL4Zxf/P5pZZJBc/Ytu
	 Unql8hdNbQLVqC0MMztkzPUCtv28nQQ5jzA8YCBWcg/PoBQOt1h4fDpa9+fXyDsY92tgW
	 uwCXMewtqu4iV62ZZiXM/P9krXZD4M+9VGC96JCAyIpscb4tiK1cv1A9Knzn7EnvE+ZwI
	 0jNvX2bd++T7YYlt7zCA93tm+lfhqXBvmB1JUtasDNXjuWzwHrwUSqnMrsyfyxQJSwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T7dcDFLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.12
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013012.outbound.protection.outlook.com [40.93.196.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E43606A69E
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E43606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T7dcDFLf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qhF1Taa7N1eOvrmBaamK1tb7JQwagoq2HAf3nHVfMbN8iOMBUd7wIH+mznX7ZzbnyT9FlNyNWsrmCJNglLJUEHR3auDYbqE88Gv2H4vfTGUew+lYIXEvNfRDtg4+iiIqAC4KN8wUW13YQUAR1vCe0gkhWrm2IQPGMhp8MTeCL7EAXxUw+5avnEYy9Ke9Haz3KvbYcGupbReELUmOBpxMSq9rnj8QtkHTjXoqNjMWehh/OMv94tcJCiGrfsvMT7VF4HMypFv2OFwririU6Rh5uqEfO2mHe7W6etz5v3RRVfghiUf5cp6UInlSW8aKc68Wf2dXho8QQ9bLRw00i7v3ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RieB9d8Zuz5cQCsl7wdytkeTN3I9ETA1QPSRWq9yzv0=;
 b=SgKrWRPQhFtPeQtn7VwDzY4ERJj62acqjizQdWLI4gy7ITkajUBTPuiq/ajm22yLE87XwbiYUIt27eC4uLI+HI/hXJaRsI8WCrGkQnSFWEZjuSQoR1B2cRku3eeziPRBiwHaujhHAeDSeo8Wt/EZVYXOLktuYL9XmZAAIbX6ZJkHKchK4XMnXt0lsOP0HWaW6B7nEXQsYsDOp6u8UQJ8Zhhq/L2aewaZNraAon82AfbMwxcRvH0OfcudLNFGf9gK9qSOamUyB6/CSB3XeuXYNbAvIYWZVXs1rdZa4hzyINTrN5nS89hMUGvt4IqKYM7rODTEaHxqqt1M7tnQ3HKotA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RieB9d8Zuz5cQCsl7wdytkeTN3I9ETA1QPSRWq9yzv0=;
 b=T7dcDFLfkkDdm6xqpYMtWLHNnfloe7qYLheE1c98YCfqbVhSjwrmEEdI8pMHzMC8SdLe2l7USP54PBCOGlLsMLWaeZMwLHIaRhUxBYNcUdTutMwhklVDJkP9pUtrccj7+GY1EqFBCx5KIgScnotaKaMdtCt9WJBmhUUKtQIGj1I=
Received: from CH0P223CA0027.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::17)
 by IA0PR12MB8227.namprd12.prod.outlook.com (2603:10b6:208:406::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 10:47:23 +0000
Received: from BL2PEPF000352D5.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::92) by CH0P223CA0027.outlook.office365.com
 (2603:10b6:610:116::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 10:47:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D5.mail.protection.outlook.com (10.167.254.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:47:22 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 04:47:19 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v2 0/4] thunderbolt: Wait for DPRX before creating the next DP tunnel
Date: Mon, 14 Dec 2026 16:16:29 +0530
Message-ID: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D5:EE_|IA0PR12MB8227:EE_
X-MS-Office365-Filtering-Correlation-Id: eae0044e-ead5-4f71-f79c-08df59cfa210
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|23010399003|36860700016|10067099003|13003099007|6133799003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	6Eb/8FuJBPsgh0QCt2MpzpmHxQRSa7qKwHpwPSi+HeyQ/ev2o1tX8E989tqlvqCYHHbAgVVF8IOfjqNTSgq7hHIqMukqufK1l6w5+EQKKCJ/fU8azv31uSKbVITd7rUNA5ycWxTr9uNK+44YmGvQSIk+z0bg9zg3pwceNgU2Vrz3NLLiTscrR/5dXc4QK32d8GuUTbS2CuxZDidwoI1MBq34GOwF+AVgIaCtoa0OXrKwr5JvLTzMM9eQwKRWt52VpuRa75YJy9lbhcV0ZqE99AfkIzdXIbaoNX963LpeooI8YkLZqZ+bIAsVBNK7n6+T5ElnNgo7LurEe9P2m39P1ExI3J1+pBV6XExp5Lxxq0cSyDeEIB0o6DKPiWu+5gBCylUUMCrlSrWUhETIyNpR7howL6OT6+Pt8kdnluxhMg9eButrg/4tfmTDIbhRnLiJrvEoXKBY5rjNQHIa/agOJAhY23A/753amlP7vbS7My7hB/TRJTn87rhQN3DfzHO4uzj7qFgDkHiXUOKfjm83F8C0RhOEa3G0LqQrWoSJ3wVufmxG26eGYdKYsB5Dx6QfsTjXj8SNQH3lkKbyf8BZCRsHFlHzphDARwQ89K+0SP/le8Wd4PyeZA1BpF2CX5z21/LMFWDDdUCZmal1OdnnOA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(23010399003)(36860700016)(10067099003)(13003099007)(6133799003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wUtG7e9ee6awRhEbQZxkorn3J0SMvfL3BKeYHqs23QfLHBhudZKRuSiKAo+ZLagKAad843W/AgOlnoeC7cuWYGYFZq5qgqm0gAkb/TBPW8cBfrL4N9FxZAf+2sjTZQrHgjHL5XIKqI8vSUOFLJJVPp3BiCyBk3MrcM7UrUEYXRahz65AVvHoVR7h11j38BffWOaLG07bIzveAoUt0PZuBuauKQsKj+4hlBOZQWQ1DMnM27QuV6RBvlKwf469SBzyLzSTVrDsw9k0BQZACtn8V/BL6lVeYvf9z9IpKcw9ARLbaVcrkJwzt38kAxRPQPFHVmyczEr2cmfDYGlaYgzTybGIb9YG6CpfkyHkJdm2iJRbmQ/Rq87MBSuHeS1mnhfQp34cEGxTANz18dUkWMbTh22bGv6n61A3P/KUUtzGbzGhmN89kyGb1GNEDiTN1/wP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:47:22.1570
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eae0044e-ead5-4f71-f79c-08df59cfa210
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8227

Since DisplayPort tunnel activation was made asynchronous the next
tunnel gets created while the previous one still waits for the DPRX
capabilities read. During that time the first tunnel consumes as much
as it reserved initially so the second one ends up with a reduced rate.
With Apple Pro Display XDR, which has two DP OUT adapters, the second
tunnel is limited to HBR x4 and the monitor cannot be driven in its
native resolution over it.

Patch 4 fixes this by deferring DisplayPort tunnel creation until the
DPRX capabilities read has completed, as suggested by Mario. This
applies to tunnels using bandwidth allocation mode too because the
graphics driver enables it only after the DPRX capabilities read (26 to
33 ms after it, in 21 runs out of 21 on a host that uses it).

Patch 1 fixes a HopID leak in tb_path_alloc() that we ran into when
testing this. After DPRX negotiation had failed once, the second
DisplayPort tunnel to the monitor could not be created anymore. Patch 4
does not cause it but makes it much more likely on kernels that do not
have commit 9e291fb1ad0d ("thunderbolt: Delay re-pairing DP IN/OUT if
DPRX negotiation fails"), so the fix goes first. Patch 2 adds a KUnit
test for it.

Patch 3 is new in this version, it addresses the Sashiko review of v1.
The DPRX work is not canceled when the domain is frozen for
hibernation, so if the router of the DP IN adapter is neither USB4 nor
Titan Ridge tb_dp_tunnel_active() can run with the control channel
stopped. Patch 4 adds more to that function so patch 3 makes it return
early first.

Testing, all with Apple Pro Display XDR:

  - Patch 1: the test in patch 2 fails without it and passes with it.
    The rest of the thunderbolt KUnit tests pass as well.

  - Patch 4 was tested as a backport. That version still had a
    "!tunnel->bw_mode" condition in the check which is always true for
    a tunnel that has not been active yet.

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

  - Patch 3 was tested as a backport too, on the first host. Both
    hosts have USB4 host routers and do not hit this as is, so debug
    changes were used to freeze the domain and complete the DPRX work
    while it is frozen. Without the check the tunnel was torn down,
    with it the tunnel was left alone.

Changes in v2:

  - New patch 3 that keeps tb_dp_tunnel_active() from touching the
    adapters while the domain is frozen (Sashiko).
  - Patch 2 checks that the routers of the test got allocated
    (Sashiko).
  - Carried the Reviewed-by from Mario (given on v1) to patches 1, 2
    and 4; patch 2 only gained the test router-allocation check above.

v1: https://lore.kernel.org/linux-usb/20261211183555.3905904-1-Basavaraj.Natikar@amd.com/

Basavaraj Natikar (4):
  thunderbolt: Fix HopID leak in tb_path_alloc() error path
  thunderbolt: Add KUnit test for failing path allocation
  thunderbolt: Do not handle DPRX completion while the domain is frozen
  thunderbolt: Defer DP tunnel creation while DPRX is pending

 drivers/thunderbolt/path.c |  8 ++++---
 drivers/thunderbolt/tb.c   | 43 +++++++++++++++++++++++++++++++++++++-
 drivers/thunderbolt/test.c | 39 ++++++++++++++++++++++++++++++++++
 3 files changed, 86 insertions(+), 4 deletions(-)


base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
-- 
2.34.1

