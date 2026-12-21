Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842811;
	b=zEiiafUBw/+jvCgB2OZMG/7LSzvAgDAhEspAWBquiLNz2Eoy4eSxqcF5BVgFsKFz7UZd
	 EG0bjsvZIlrAQxOg93mMHR0tnDg3YNtyisfpiZCCsKk0NhJv2jvDJJc4JnbHBPrm/m15P
	 DlgcmNS8LBS4G4oMz/ywY7pAbQxfUmDKd2g4k59tN5h/ikBRk0/QU0JuCl9IQaPlVOn+r
	 wkkN+z4GOh2UsJBkzpUlsibUqx3D4TsLGWKomvQI3fVYXr6BYf2KepNRBAhsVKZMYH4nY
	 hHLv/bebE2NxQIGpNPOGriE3yepSuJNqQoaMdACGcCQtfZUWXpvmoGXiD4XqWJbPPDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842811;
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
	bh=x9oR1ZIGlcNjUKtGXG+NlzkFXy9A+vtHv2QWeH6Y38U=;
	b=kh8/Cfv4bYVNDMvLGo1bSA/GjKBEFQ0gX0nutuQWNJDJyI/qdQgCYjJkzsBg5cmxajyB
	 /VXHETgNajZN/V6NAJKRH7YJeHg2w4D18R/1rjyPgMysJAFcgZ1rELxpgaEgZhmlaVu8I
	 PzCYAU8ffR9VYhPSkywxz0s2zIhlLDeEMsbWjM8L2bX4wjcOC9XzNaUce9QNjAzGU/ON+
	 mZ53NfiBjBx3E4cO3RMLRhEr+gYx+qhh9H8mgIRUGvt3sXWYKh0EK+ikn2a7Pvjy6SeKG
	 BxkVDtaNVz4kK43qXLNOUTKb7JZRLadfRzGvsajrRpK9vRH9AzYVS66gB1W58GaG/lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XROHlvyb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.2
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011002.outbound.protection.outlook.com [52.101.52.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA50D606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 08:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA50D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XROHlvyb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NClVn34JcvYML4SiFQekfO4eUNvmtzUtTka0YeW9szWL5Qg6jnDB4GHLyB9xyYD4BDlu5a1kyd7hw/Xmq7WBagaTGF6QJCwkqExc8dj5ie0SqjbJhdvq9AwypO+Js1zOLuiwMr6IGdBFLKlzYlhA79F/61vPIXRlhbMBkDfHKadPSRf6SPMM46OzwVhjeCamlXWb78FQcu764H6QaPsEud8hs9osoCgmBuX7wItaipJ3PIpi4gq0rc5bktjBB0ECbYCZNKrdxJG8xxKspBZbc0e+NkR7OFFpVUIJqS8mbww5UieZtYDdFYVwaMZE/fItv70eoei3DeZngIJJejhgPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x9oR1ZIGlcNjUKtGXG+NlzkFXy9A+vtHv2QWeH6Y38U=;
 b=ILWXfL0voFtFbGypwIygOe3O/lSTwoHhpi4U0bea3zvhPq33N72rFLn5OXLU6dUWHvKcw1oRSu/URjsdqYtLBFimRGP5V4Q5jfmJz5xbxPiDn1pncGXBTHECRYMox64i3bpD7CvK+yRQghaXB/pvmMARMxf7B0WBMxn/C3RG47GWLyPWOsVwWyhsQw4cU/1g89DOMaIlQ9mUNwQSLKvP5Wl73xWcCO5XXpVdIWeS/rYqrbqyouW1TSdTVmuEUMwxXXdyPK2GcjNsovYPuOVPmICjUX8HoLPBbD+3LzK7zQ6lCKi2DfHV4I5dhjpPHt+a5wkxbibh8EYrVrEMMXgyVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x9oR1ZIGlcNjUKtGXG+NlzkFXy9A+vtHv2QWeH6Y38U=;
 b=XROHlvyb4HOhZiDuHjlk8LD17vw57J2Z7HDGD9Rp4fJiyHFTJyS74S8JZkfA61nlYn4ZmnMspAVYhebGH6kybdeJjtrCFO0u5BCoKg8RU39uTAcWWSzCsrOxMpnTS3vtRvHeiomCV7Hbk9LwwZXUsDt8I0rtHLb6aZgEs9WHHQk=
Received: from CY5PR19CA0028.namprd19.prod.outlook.com (2603:10b6:930:15::24)
 by CY8PR12MB7538.namprd12.prod.outlook.com (2603:10b6:930:95::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:46:45 +0000
Received: from CY6PEPF0000004C.namprd03.prod.outlook.com
 (2603:10b6:930:15:cafe::a3) by CY5PR19CA0028.outlook.office365.com
 (2603:10b6:930:15::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:46:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY6PEPF0000004C.mail.protection.outlook.com (10.167.247.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 08:46:45 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 02:46:43 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <andreas.noever@gmail.com>, <westeri@kernel.org>, <YehezkelShB@gmail.com>
CC: <Sanath.S@amd.com>, <mario.limonciello@amd.com>,
	<linux-usb@vger.kernel.org>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Subject: [PATCH v4 0/6] thunderbolt: DisplayPort and PCIe tunnel setup fixes
Date: Mon, 21 Dec 2026 14:16:23 +0530
Message-ID: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004C:EE_|CY8PR12MB7538:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f8224d1-3964-4072-4a6f-08df5f3ef1be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261022105027099003|261022113327099003|261022115727099003|261022075727099003|261026140227099003|261026121527099003|261021130227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|5023799004|11063799006|56012099006|10067099003|18002099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	marFFE9LHiSo12Z3LAhy7RzocDyfyUsVHe6GyoltAmHvFTuTEVVxZn5OU6yUlR8U1xNjoxSGGYuFhmlE/44a9Ax3qLDakEye95cTFVmpVjpKz9ij6lwS1QKF1R5DjSBTDl7ErLkrzq4Th0qnnA/wpotMirsBGsJf3DPocl/azuWwyeU5JtDNBhsgSQNDY5xYgj/u9B/Z6wQsHW1hFbbegJip837Xg3Vx8miZV9YOGfgDgX56yGz1XItUhurDQIq8AnTOcjEXPKOpReue3m3KnLDjlsSNaW2aKC8NLr2LUDB3OS6HD78YVSlPT6iep886Y88RSKzL1c2Go3m3CAP5XMnWLF6LjGql2XJM/KO7bJslIJ4ohBlD5tvoVmgGl3GWTsPyXh5NhmGTu5tWG0sP87fN26S+SXdo5YwqKgZ8tGjMl0CFySo9Oza9RukVs8AfhbY1GrfrNVn6l9M78WBB5+58vVoE5uq2MzRfuZ/YoZkIhWZXqV6dkJJqbnsbmj0HJc4rjWNUpZwwrzziEfcLHfYv8H1L5WWjy4fhI6TyALOPI2jOpLozOxTEIzSQkWuRfPEwWi5Fo65we15ZA9J6/jIeBTGnm5mJsY51vu9R0aAJ5Vcfv84tRKayUX/ErROThM3eRTwZOjKgEY47124Acf2T6szJK7u2wGwAoNA73Dg=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261022105027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021130227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(5023799004)(11063799006)(56012099006)(10067099003)(18002099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/S9U4hnZooYLZQrVCLd9WUMZJkl8EgZEO4RNT5+aVbw4dUa9XC3q9mw1hNwx4piiLAn4V6x7t05rimVOqZqgw//qQrClaa7LMLYSXya2ptLDuVBikNDme8sKiHltu4SzKZYGqWKBnjXX/DMHsTjEGZn3gtKUBq8KzXLXf4N3HI7REsF0ajRyPVximvQlW/k/5s7VxKauDH0i1vGgqC17RFguBgXkl1wvGR2FhQz3j/mSASFh7d+utDVvVluZxOa+CSGcK4p4AKVtS4d5h0gRNBdYYTmEECuy2LXo2bHlB+s4JCkHSHspSTtWiySogHJY7/TT2fVMwkLXY5fGtWB3FKbBz/JzwmadwVaQbtSY34LdItsdxfHrc+ccQoCaVJtXktJ0b4ZMScE6QxTilt2/jOUJJ/1Hz46n9zLg2+WlVclIW5zIlJ13Z2HDmW4hJw/r
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:46:45.7410
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f8224d1-3964-4072-4a6f-08df5f3ef1be
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7538

This series has two parts. Patches 1 to 4 are v4 of "thunderbolt: Wait
for DPRX before creating the next DP tunnel". Patches 5 and 6 are new,
they fix PCIe tunnel setup on AMD hosts. The two parts do not depend on
each other and apply in either order.

DisplayPort tunnels (patches 1 to 4):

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

Patch 3 addresses the Sashiko reviews of v1 and v2. The DPRX work is
not canceled when the domain is frozen for hibernation, so if the
router of the DP IN adapter is neither USB4 nor Titan Ridge the work
completes and tb_dp_tunnel_active() runs with the control channel
stopped. Patch 3 puts these tunnels on hold the same way as with USB4
and Titan Ridge, as suggested by Mika. Patch 4 adds to what that
callback does, so this one goes first.

PCIe tunnels on AMD hosts (patches 5 and 6):

On AMD hosts a device behind a PCIe tunnel, for example an NVMe in a
USB4 enclosure, may never show up if the PCIe root port of the host is
runtime suspended when the device router is plugged in. The root port
is still suspended when the tunnel is established and the hotplug event
it is supposed to signal with PME is lost or comes too late. On the
host where we found this the root port was in D3hot and logged an
Unsupported Request instead, Downstream Port Containment disabled the
link and pciehp never saw the link coming up.

What looks like the same problem was reported on a Strix Halo system
[1]. There the root ports are in D3cold, Link Up comes late or not at
all and the enclosure falls back to USB. Keeping the root ports in D0
avoids it there as well. These patches have not been tried on that
system yet.

Why the wake is lost or late is still being looked at on the platform
side. Regardless of that the connection manager knows when the PCIe link
is about to come up, so it does not need to depend on the root port
waking up by itself.

Patches 5 and 6 make the connection manager runtime resume the PCIe
ports that are tunneled through the host interface before it activates
the PCIe tunnel, so that the hotplug event is signaled with the port in
D0. Patch 5 factors out the lookup of these ports from the device link
setup with no functional changes. Patch 6 uses it to keep the ports
resumed over the tunnel activation. This is done behind a host interface
quirk that is set for AMD hosts, so other hosts are not affected.

Note that this only covers PCIe tunnels that are established when a
router is authorized. Tunnels that are restored when the domain is
runtime resumed are not touched by these patches.

Testing of patches 1 to 4, all with Apple Pro Display XDR:

  - Patch 1: the test in patch 2 fails without it and passes with it.
    The rest of the thunderbolt KUnit tests pass as well.

  - Patches 3 and 4 were tested on hardware on an AMD host without
    bandwidth allocation mode.

    Patch 4, connection manager started while both DP OUT adapters
    were plugged and the graphics driver was running: in 3 runs out
    of 3 the second DP IN was deferred and got its tunnel 80 to 84 ms
    after the first one, right after the DPRX capabilities read had
    completed, and the tunnel was not reduced. With the deferral
    disabled by a debug change, in one run, the second tunnel was
    created 2.5 ms after the first one and reduced to HBR x4.

    Patch 4, 5 reboots: when the graphics driver initialized its
    display engine the DP IN adapters were unplugged and plugged
    again. The second DP IN was then deferred for 3.0 to 3.1 s, until
    the DPRX capabilities read of the first tunnel had completed, and
    its tunnel got HBR2 x4. The monitor came up in 6016x3384 in all 5
    boots.

    Patch 3: the host routers are USB4 and do not hit this as is, so
    debug changes were used to freeze the domain and to make the DPRX
    work of the first tunnel run then the way it does for Thunderbolt
    2 and 3 routers. Without the read the tunnel was torn down. With
    it the work waited and completed after thaw, and the deferred
    second tunnel was created then.

  - Earlier versions of patch 4 were tested more, these are the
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

Testing of patches 5 and 6:

  - Tested on hardware on an AMD host where an NVMe in a USB4
    enclosure was not found on one of its USB4 ports. With the two
    patches it was enumerated in 6 plug-ins out of 6, on three ports
    and after resume from S3.

  - Before that the same change without the quirk check passed 11
    plug-ins out of 11 on that host, including after resume from S3
    and s2idle. In other testing of that version no enumeration
    failures were seen with different port, hub and dock
    combinations.

Changes in v4:

  - Patch 3: rate and lanes are declared in the block that uses them,
    and a failed read other than -ESHUTDOWN goes through the same
    handling as with USB4 and Titan Ridge (Mika).
  - Dropped the patch that queued tunnel_dp_work again from
    tb_complete() (Mika).
  - Patch 4: tb_dp_activation_in_progress() and tb_priv() take a const
    pointer, and tb_tunnel_is_activated() uses tb_tunnel_is_activating()
    (Mika). A failed read of the consumed bandwidth tears the tunnel
    down as before, the change to that branch is dropped.
  - Patches 1 and 2 did not change.
  - New patches 5 and 6 for PCIe tunnels on AMD hosts. They have not
    been posted before.

Changes in v3:

  - Patch 3 replaced. Instead of returning early from
    tb_dp_tunnel_active() the tunnels of the routers that are not USB4
    or Titan Ridge are now put on hold as well while the control
    channel is stopped, by reading the DP IN adapter in
    tb_dp_dprx_poll() (Mika). The completion is then handled after
    thaw and nothing is skipped (Sashiko).
  - New patch (4/5 in v3) that queued tunnel_dp_work again from
    tb_complete() if it ran while the domain was frozen (Sashiko).
    It is dropped in v4.
  - Patch 4 (5/5 in v3): the helper is now
    tb_dp_activation_in_progress() and uses new
    tb_tunnel_is_activating(), and the debug message got reworded
    (Mika). The deferred adapters are paired from tunnel_dp_work.
    Dropped the Reviewed-by from Mario because of these changes.
  - Patches 1 and 2 did not change.

Changes in v2:

  - New patch 3 that keeps tb_dp_tunnel_active() from touching the
    adapters while the domain is frozen (Sashiko).
  - Patch 2 checks that the routers of the test got allocated
    (Sashiko).
  - Carried the Reviewed-by from Mario (given on v1) to patches 1, 2
    and 4; patch 2 only gained the test router-allocation check above.

v3: https://lore.kernel.org/linux-usb/20261215103728.2585571-1-Basavaraj.Natikar@amd.com/
v2: https://lore.kernel.org/linux-usb/20261214104633.2490836-1-Basavaraj.Natikar@amd.com/
v1: https://lore.kernel.org/linux-usb/20261211183555.3905904-1-Basavaraj.Natikar@amd.com/

[1] https://lore.kernel.org/linux-usb/20261219211716.211218-1-igotmysoul@gmail.com/

Basavaraj Natikar (6):
  thunderbolt: Fix HopID leak in tb_path_alloc() error path
  thunderbolt: Add KUnit test for failing path allocation
  thunderbolt: Do not complete DPRX work while the domain is frozen
  thunderbolt: Defer DP tunnel creation while DPRX is pending
  thunderbolt: Factor out tb_acpi_tunneled_pcie_port()
  thunderbolt: Resume PCIe root ports before PCIe tunnel setup on AMD
    hosts

 drivers/thunderbolt/acpi.c   | 187 +++++++++++++++++++++++++++--------
 drivers/thunderbolt/nhi.h    |   1 +
 drivers/thunderbolt/path.c   |   8 +-
 drivers/thunderbolt/pci.c    |   7 ++
 drivers/thunderbolt/tb.c     |  39 ++++++++
 drivers/thunderbolt/tb.h     |   7 +-
 drivers/thunderbolt/test.c   |  39 ++++++++
 drivers/thunderbolt/tunnel.c | 101 ++++++++++---------
 drivers/thunderbolt/tunnel.h |  15 +++
 9 files changed, 313 insertions(+), 91 deletions(-)


base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
-- 
2.34.1

