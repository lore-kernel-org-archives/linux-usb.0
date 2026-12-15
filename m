Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331086;
	b=zG6eQNP9y6Rq0eEFKT0E0BEdmaljH2lMu1hDx9o7Bv14J0wHvxu/Rq3+uRgdXhEP8bn2
	 CLGnecQPw5af1p3Ax04FpJQutvYMvgB4Gyn+vHpYFbdOiJdlIRuQzqh6g3xybcmSP07qz
	 SbnRxDmGqjuLisT8MB3gvHnMpyoRCxe3oIHELSXpLKAckUmpCx6krki5GCjZfaeESZxdp
	 oCJx4H/+JwhWWwdlGB+TB+eDvtfO0w3vvUcxNiDp61YPBGdTacM0TRPLbpkItwBjM9Xnj
	 cXuMk2vEIaVvQxQyw2o2zzoqHQk1tS4oTvVMK6jygMw88KdVlVkSoquZ6CZWnNNA2YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331086;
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
	bh=+KTMX4mQE0NH9KTXdxrjESlPwaKI39xyL24i92Rae68=;
	b=O5q+4v+YW+5azSxnuzRBwGrIvV/axS0rEJmFeLK7L7lA7qgQSeyFul2hcOhFjD1PkMtd
	 IUocQktljLsHadQPB9o7ngrwkf/gQ8mMJx5uQqkde+CsYGkKcZRtWUuG9PlIW+or91lSK
	 blzGQ9CrXblDPvG8RzTu202usClsrLXt/x2w5u8xsFX6ftbKnHBaVIWozzFW3SwCQnrCD
	 hTBFcG/k4NnJTKY/pcg6NVR8nWd3CIXhBMvOCjWgydPO/khiBgr5Xmi55KnTQYpH7onOP
	 2uYEvyDly/WFqxP/qe6JJYrm8qsKQLNkO6WXczFF0T4IdBZ0BnPXXTNLQtWBfDnumaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ojglXenH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.69
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012069.outbound.protection.outlook.com [40.93.195.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDA1606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ojglXenH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GVoZoxLZrmogbhdWiwYihdxFwbNlye7+TN//Do5wQiH4yehR7UKZmb4psDw5IeoVeLKnLv5DobTW2CZ4ifnnU6c7QEuokvv+9F3fXpuVDWclsKixOSL9fjlfElVZJgvlij81uwkDGFPb1d4Fvoq/gfjxOMo5pBrc3vW3f9SS/szVB/4MscUYf5VDRqCheaqfjuansqnpwSf6mC7S5rn6BtUoAgp3X2T7T2uJ+jcniXyCXxqntOA3bCKzgsYd/xsA767XFR8/EKffDzhvLd25rRgrq/qYHNCECV/Q5mzmzFnKdduNa0B6gVujL/pBYOl6+BMJtuPRAHrMmkpAoD0DtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+KTMX4mQE0NH9KTXdxrjESlPwaKI39xyL24i92Rae68=;
 b=ZeK0CWiPgsNBhQfmbDyBGVIjPkc2O5xOJksFPHOtYQA4mjEzLImC7WKs+NDtlZOil000eZPt4Amu+peV6Yh28r890BlEAHVcPXnlqsq+IsKgfubIW9NdsWQalWXu0Gv9QKEbFaiLe8GVNanz9NCTa6uPvofsD1yXMWZums9NEYCPOtd3bApIbvAAlJKt2LR/gd+0DIezhOU4XQEHq5T9B7x9xARA6/sXTv9slg+4VzpInjj9IeASj79NkyUv/MWl6cAfc7UkleMdVQP3xPoErC82haHfnFpaDY2s05rwmfTnnWYU29XuX73zdn6fB1Gv0yHXoJuPIZBaNxdtJIjZbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+KTMX4mQE0NH9KTXdxrjESlPwaKI39xyL24i92Rae68=;
 b=ojglXenHJ/0yGgseQ3mzC5Syyy3BVpIHGUBa0kDrzz+SvdBZEB2QCVIXjroLVR8hL/TxJ7/qOLFCWUiuz8O7jBmir3dDZa6W0B1wja6LiZ3uHsAKeM8KABDDQRovrCMD+gvTF8+cpDtxw43stewO1DGpwzjL31gMofZaJIJagBQ=
Received: from MW4P222CA0027.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::32)
 by LV3PR12MB9167.namprd12.prod.outlook.com (2603:10b6:408:196::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:38:00 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::24) by MW4P222CA0027.outlook.office365.com
 (2603:10b6:303:114::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 10:37:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 10:37:59 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 04:37:56 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v3 0/5] thunderbolt: Wait for DPRX before creating the next DP tunnel
Date: Tue, 15 Dec 2026 16:07:23 +0530
Message-ID: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|LV3PR12MB9167:EE_
X-MS-Office365-Filtering-Correlation-Id: f2c34772-9dde-48bf-46f6-08df5a977d45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|261022075727099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261022113327099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info:
	V4h6AH/U/MTo4Ls/v7LkPBBLZi2VVSomspt8A85uB24mqJemDRDVoTXj4fErql1XbvZir21ZdiLH1WrX0aZ7OLpPQ63lukDBGuw1XoOdsiIKztKKz1p+7YFidza7gHbtNmssMGtm3n7T0rFwNWee7HgekkRanW/POE/fKxNk1I9o5Fn8zt9MFe+Qn7R3ixzSJk7vCvFei3++CIVgxKoS6lZjGCnDqnGdX/SpcYwCj/mi69oqPdO6Z8tOw7p81CfsDn2yIoZfXoXl34VQdiB/Zk/Owj0GO1+9wkSxdsZiwCEnIuhOCS+Nf8oRUKecyPp04LIvd6eGVu6ylRBWJ+5pzqjfV0VnU7y2/32IbP9vvV4ZDoFLkxTtHd+MZExO0+XHNCjTcHExpkOsJ/qPFR++31ObxLBHRL+C2U9ZP3TKzMyo9o3h8ifpfjnLlo4YO7KG0+tFDxjrxBH13jGwEsinPhHYrBx6GD93TtDrJ2hpL2KVxdZezRA2XPc9XzeC5izNAX+4nBdqNKstta+X2EnQuK9Cyk1Yl1wuklPcFVSlncrHakPfYRXJwb389yDmO1iy2vJ3+rA8YaQ9kFJGiUKJNe3fhu9+JwT8GwNo0KrU/AMxB0kyCFGFyajcrlIPlmJrw7ue06uIe3JtKKPklEsR6w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(261022075727099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261022113327099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fjrZ4M1wrYLTKY2a5e00/8G2nWiYo/xHARB6Z+FSCijq9JkbPw03oppAzFr7+T/ZjB0nG00WQUaev5TewfOEBShr26O7nOSU4NKzryKmUIgi3+0Jv08WzNZOShzXLRPPTjYlJVlGyLe4SCk0OEqbOZ7edOOvdP1NS4swRCQm9M/ihbmIsZpmifU78X346dZ+JEt5wK+Kkaj4de019ecMX4D4+wOPh7wyGuhcm4F8nx6769xeJIUYzB/vy4orwXxQZBN81vgjJ/L0XYAAYqCAqkJ46VN5tIKcWZPlTeGbej//twOSajlHpbVoXvNrA44yuL6ryxb3T5VU8/777MArzb2yE97EzdkO/SoJrnIaOlL2xx2d8bbDKIftMsllf7sCKtxdU33B9lhyv7I1aXNsM27pz+5U2sRd1HWHtl53/GxnxPQ9sE0y/El9G8xQbtsn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:37:59.6866
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2c34772-9dde-48bf-46f6-08df5a977d45
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9167

Since DisplayPort tunnel activation was made asynchronous the next
tunnel gets created while the previous one still waits for the DPRX
capabilities read. During that time the first tunnel consumes as much
as it reserved initially so the second one ends up with a reduced rate.
With Apple Pro Display XDR, which has two DP OUT adapters, the second
tunnel is limited to HBR x4 and the monitor cannot be driven in its
native resolution over it.

Patch 5 fixes this by deferring DisplayPort tunnel creation until the
DPRX capabilities read has completed, as suggested by Mario. This
applies to tunnels using bandwidth allocation mode too because the
graphics driver enables it only after the DPRX capabilities read (26 to
33 ms after it, in 21 runs out of 21 on a host that uses it).

Patch 1 fixes a HopID leak in tb_path_alloc() that we ran into when
testing this. After DPRX negotiation had failed once, the second
DisplayPort tunnel to the monitor could not be created anymore. Patch 5
does not cause it but makes it much more likely on kernels that do not
have commit 9e291fb1ad0d ("thunderbolt: Delay re-pairing DP IN/OUT if
DPRX negotiation fails"), so the fix goes first. Patch 2 adds a KUnit
test for it.

Patch 3 addresses the Sashiko reviews of v1 and v2. The DPRX work is
not canceled when the domain is frozen for hibernation, so if the
router of the DP IN adapter is neither USB4 nor Titan Ridge the work
completes and tb_dp_tunnel_active() runs with the control channel
stopped. Patch 3 puts these tunnels on hold the same way as with USB4
and Titan Ridge, as suggested by Mika.

Patch 4 is new in this version. tunnel_dp_work does nothing if it runs
while the domain is frozen and nothing queued it again afterwards.
Patch 5 pairs the deferred DP IN adapters from that work, so patch 4
queues it again from tb_complete(). Patches 3 and 4 go first because
patch 5 builds on both.

Testing, all with Apple Pro Display XDR:

  - Patch 1: the test in patch 2 fails without it and passes with it.
    The rest of the thunderbolt KUnit tests pass as well.

  - Patches 3 to 5 were tested on hardware on an AMD host without
    bandwidth allocation mode.

    Patch 5, connection manager started while both DP OUT adapters
    were plugged: in 5 runs out of 5 the second DP IN was deferred and
    got its tunnel 80 to 87 ms after the first one, right after the
    DPRX capabilities read had completed, and the tunnel was not
    reduced. With the deferral disabled by a debug change, in one run,
    the second tunnel was created 2 ms after the first one and reduced
    to HBR x4.

    Patch 3: the host routers are USB4 and do not hit this as is, so
    debug changes were used to freeze the domain and to make the DPRX
    work of the first tunnel run then the way it does for Thunderbolt
    2 and 3 routers. Without the read the tunnel was torn down. With
    it the work waited and completed after thaw, and the deferred
    second tunnel was created then.

    Patch 4: a debug change was used to make tunnel_dp_work run while
    the domain is frozen. It did nothing then. After thaw tb_complete()
    queued it again and the deferred second tunnel was created. Without
    that the tunnel was not created.

  - Earlier versions of patch 5 were tested more, these are the
    numbers from v2:

    AMD host without bandwidth allocation mode, cold boots: without the
    patch the second tunnel was HBR x4 in 36 boots out of 36, and in 7
    of them the monitor came up in 5120x2880. With the patch it was
    HBR2 x4 in 187 boots out of 187 and the monitor always came up in
    6016x3384.

    AMD host that uses bandwidth allocation mode, connection manager
    started with both DP OUT adapters plugged and the graphics driver
    running: without the patch the second tunnel was HBR x4 in 5 runs
    out of 5, with the patch HBR2 x4 in 21 runs out of 21 and created
    78 to 85 ms after the first one.

Changes in v3:

  - Patch 3 replaced. Instead of returning early from
    tb_dp_tunnel_active() the tunnels of the routers that are not USB4
    or Titan Ridge are now put on hold as well while the control
    channel is stopped, by reading the DP IN adapter in
    tb_dp_dprx_poll() (Mika). The completion is then handled after
    thaw and nothing is skipped (Sashiko).
  - New patch 4 that queues tunnel_dp_work again from tb_complete() if
    it ran while the domain was frozen (Sashiko).
  - Patch 5 (was 4): the helper is now tb_dp_activation_in_progress()
    and uses new tb_tunnel_is_activating(), and the debug message got
    reworded (Mika). The deferred adapters are paired from
    tunnel_dp_work because with patch 3 done this way
    tb_dp_tunnel_active() can still run for Thunderbolt 1 routers
    while the domain is frozen. Dropped the Reviewed-by from Mario
    because of these changes.
  - Patches 1 and 2 did not change.

Changes in v2:

  - New patch 3 that keeps tb_dp_tunnel_active() from touching the
    adapters while the domain is frozen (Sashiko).
  - Patch 2 checks that the routers of the test got allocated
    (Sashiko).
  - Carried the Reviewed-by from Mario (given on v1) to patches 1, 2
    and 4; patch 2 only gained the test router-allocation check above.

v2: https://lore.kernel.org/linux-usb/20261214104633.2490836-1-Basavaraj.Natikar@amd.com/
v1: https://lore.kernel.org/linux-usb/20261211183555.3905904-1-Basavaraj.Natikar@amd.com/

Basavaraj Natikar (5):
  thunderbolt: Fix HopID leak in tb_path_alloc() error path
  thunderbolt: Add KUnit test for failing path allocation
  thunderbolt: Do not complete DPRX work while the domain is frozen
  thunderbolt: Retry DP tunnel creation that was skipped while frozen
  thunderbolt: Defer DP tunnel creation while DPRX is pending

 drivers/thunderbolt/path.c   |   8 +--
 drivers/thunderbolt/tb.c     |  42 ++++++++++++++-
 drivers/thunderbolt/test.c   |  39 ++++++++++++++
 drivers/thunderbolt/tunnel.c | 101 ++++++++++++++++++++---------------
 drivers/thunderbolt/tunnel.h |  15 ++++++
 5 files changed, 158 insertions(+), 47 deletions(-)


base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
-- 
2.34.1

