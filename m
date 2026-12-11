Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796984882;
	b=REhlsxEKGPvHwzWpmA6+UWGnGSGU8R15p3LgNoBTDdoYkp+LcPRLfS+jlDveVfOmsKLd
	 A89CiUUWvusoHH3er6gzdjUSfdpCDMtiGY1Nlpy5nUZvi6LjSVWsG03cxfmpV1pZb4kwS
	 jN/qxQ6ctTuJ6+RhOV9T8J9frulKhO89XOpX6RRtQfqP1F5LGOQAkT1Zofchht+w1rfg7
	 A4+wpWg6T2gjGSEupn69ONLzzIQTYW9l2PoOZGHLAyNLMWGg3g0x7cVg1ENkpC5WMhbkj
	 D9yxJNKPk0OxVlcYRYnfUMY2kcsg2mCrqnHYHgSycLR7MEePGF8bzXVnFrFsweaCIlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984882;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=caGKfYiT6JWc7z97qLSt9hISbnRmTs+4Dcnr6Ma/HvE=;
	b=OtA2eRy+wnZO+RBQItyc26nxSAA4LTsqRLPeVEgAsLBzS1MRpEWj8zzhQuVbaq2PxcGu
	 j1zu7Xs2a3ponEU/YjEJKPux2T1I1CaNJ51Qng9J8/d12lWijpwyekfuJtgbFMKdrxPva
	 2JzoUgyM7G0ueFSGS3MBFcZ9BWqAg+FmuO74CT/BgPyeiD+iHjwjNDgNi4neMO4OzVIvo
	 Xj1pkX7GbHUYENkJCP+ZvTmUrnech9MHnZuJCQkIXnN7MevqfD6Zbji59MyfT1riV2Zp6
	 tpYHE9/qHpW5+AYPN0CCkAGKLTyBIqSAAFbj72TMuKXedV9SyNt4outilg+fIXZSDBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=Xr7+jZuh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.76
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023076.outbound.protection.outlook.com [40.107.44.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620DE606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=Xr7+jZuh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fMXalzl0ocKXVEywWgKCvYwutreZ4ltpbf5sgUI8J7hATuS9RnQreSpeTMXl3fGOcuchkuKXWOLN+sRLepls145DD8k+dK3y+k3HSqc2+QhR3egi//HqFliNLK+7GbQJTThXYx3sEoMJdtNxETwLc2incAlnmMMAMnrM1hjrzr15SiO9iXmZskzS592/h7F1W2E7oOC7HMq5giOf2tYR8QTtXB1+Nm0Z73J/hvw/BTTdkKvs4T+dG/qYH8NqygqtWjBgdQ9bxa+6ue1k0GgfaKje+ctjbttZBpvyexDjHOvfB0b1x8eF9B387rAz0ghEICb28Z3wk30kR7ikaaZvQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=caGKfYiT6JWc7z97qLSt9hISbnRmTs+4Dcnr6Ma/HvE=;
 b=gRc20uI1qqDW3KfAW7fJOsuaXi1tGW1jC2NDHNXaXJiUHYU2/87Ic3TVqrLYcMKP6cxnm9JJba40pQOLKL9npNgAl/b0BUI0LyoniuhwBc947qJxkpnjjHLnN2QHn6THybedMnXDffSBUrBCsuFIKXlXk6bm8J5/AKZ2oY5or7M6axarYJgRTSQC/Sz8iEcNlheOp+bDbly/tkEeS2cVy4pGa3lvmmS3z6P1vwK4l3Y92qYm+9BSjWZNxtqQVIScv5xOXg5jyFdAJ+2Lvyz98XCAY7eSTMI3JkP3JNyuYd8RGbPKKZfmVxvCr+dAfOBY8mOkasUaA2obkirDqUtE0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=caGKfYiT6JWc7z97qLSt9hISbnRmTs+4Dcnr6Ma/HvE=;
 b=Xr7+jZuhqCNA9JgzoR4xwPIQJUG3plRY6Y3QkXYhsnAwrc3/opcN7cT4UkZ8AMddKA9zJs2xBMMeD113nJ9QHOz/k4sByJ7A4IgCm4H1qepUvw0KFL2aSKN0UJLWnX/vhtVdP4hYpt/h9NF3TKcLEIeflgWGcVLdIaUI0GKilOkxdrw+jyLRqCnNS1OjBZk9EqFkFEZuk9R0RlIkjnU9cUBhM/m/cY7HmZTnInEmTtEmNZk+mCXblqW7W9lVG1Hl2F5R7vZC7c/rFitUiqdUhWCH9nj1wNFu0yTjLDacwnuc8Et/XveXar3UEeavHdYrydaczd945iMrhxGgyhOX0g==
Received: from SG2PR06CA0242.apcprd06.prod.outlook.com (2603:1096:4:c8::11) by
 PUZPR04MB6335.apcprd04.prod.outlook.com (2603:1096:301:eb::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Fri, 11 Dec 2026 10:27:56 +0000
Received: from OSA0EPF000000CD.apcprd02.prod.outlook.com
 (2603:1096:4:c8:cafe::14) by SG2PR06CA0242.outlook.office365.com
 (2603:1096:4:c8::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 10:27:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 OSA0EPF000000CD.mail.protection.outlook.com (10.167.240.59) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 10:27:55 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id 7872E12E;
	Fri, 11 Dec 2026 18:27:55 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v3 0/2] xhci: handshake timeout overrun and configure endpoint hang on device disconnect
Date: Fri, 11 Dec 2026 18:27:51 +0800
Message-ID: <20261211102753.21473-1-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CD:EE_|PUZPR04MB6335:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b413322f-2633-452d-656e-08df57716bbd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|55112099003|261022105027099003|261021123027099003|261021121427099003|10067099003|261009223027099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	0BmnzSO8o6nGdLTtjwRS9UpmVg8MH84BZZPpSMaGgJHtXvydVkNZAKHzmGtgD+EE2HeQXnEkokFcH8awVtBW0t7dBwz0clryWcPBPqPBk2qQ26qAYLYyHySZriB344cd26k1ZRrDlV3dZgDMDGlmnahTHDudwMXsKyjFQzV951nbDiQoycDrviCHUKVveEiHtWSAENJz5T2NfewQSJS7zAqAGALcXKPeXMB82nUEQqz3W7k2/XS8QpT731bMBgIXIOmSIyP7+zdvx/Zlnn8D1r4taRhdXEb9uy2anWhch0kRm1GYGwYF79qKtYmpyU3hw8VTWqdIo9JhHwU7PChmvwNXgi+8/7UNNSoxZKOMd2kIlru4+ywOkKqNTxfBr3vXJVJSfV7sQDL+jVFv8XAxq1atBjYmlLJQ0b8VBqPyRJQy6kXBbiDg90L7qpL5xfqMvgEWu4cycbI/Z5rO1iMYosC775JEM90VOXkAhMf3C9JoFrdZfJlD0U5kCuSBGdUWb/qO3r5lWQbKA/FOHfC/Oldgric3UvlLQY2Z1uJmfFQ2ziFURu7ZVIkANnnKBNkt2RrnSavkFiu6ozz33ADS5kKWjbepv9XvSvpQr1RmjYMq7t/FWbWmNM5VPd+OqadbURFQv9J1uBecysS2G8DT6A==
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(55112099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UAJd5kdA5KMUnq1QoWbrhuyuIoVyFGjha9aRalCD9nMdhgS1ZidIZV6CoOXGBP6XXjLDGbWeMI9bW3Fs27P9Q0pBt1gvO3lckGfRZ4MMTM7YVXaQgxR6mePp1La1vlmCcxpFb6WdRuOm9jLCeTArQ0QOF0dsnrloGtMDgSJ1WgKT1h0NnyZE4hZ5/EBGK1gh5SbcuH09rT8OEe3ZvplE/H9s8v/mfbH+yQTAFkvcZp/3DZx1jmV/G73j/g99xNrSQyRgax4LJLGVQ9pKkKwr3j2VyGuEVuD0tsJ6eaQdX1D2TlWaTlHz51rP0BWfpJghkcaF56kZ2wVTP6Jce0xkCe2hqsnupYg3j40joa35HMx88fInxvLHRUlb6cWP2W7/65NhbHGYiQfIPpjQjY5Lh6tS5lAG0yCUrZB8VtUqiXaN6TqdpVPHKeit5XpZioVH
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:27:55.9179
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b413322f-2633-452d-656e-08df57716bbd
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000CD.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR04MB6335

This series addresses two problems found while debugging an AMD Raven
USB 3.1 xHCI (1022:15e0) that gets declared dead when a QNAP TL-D800C
enclosure is unplugged. During teardown a command fails to complete,
aborting the command ring also fails, and the whole host is declared
dead, taking unrelated devices on other root ports down with it:

  xhci_hcd 0000:0c:00.3: Command timeout, USBSTS: 0x00000010 PCD
  xhci_hcd 0000:0c:00.3: Abort command ring
  xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110
  xhci_hcd 0000:0c:00.3: xHCI host controller not responding, assume dead

Reproduced on mainline v7.3:

  CPU:        AMD Ryzen Embedded V1500B
  xHCI:       AMD Raven USB 3.1, 0000:0c:00.3 [1022:15e0]
  Enclosure:  QNAP TL-D800C

I have only seen this with this enclosure on this controller. Other USB
devices unplug cleanly from the same host, and this enclosure unplugs
cleanly from a Meteor Lake-P xHCI. Similar messages were reported in
[1][2] without a resolution. I could not confirm the same command was
involved.

The two patches are independent and can be applied separately.

Patch 1 fixes the host death on disconnect. The command that never
completes is the configure endpoint command dropping the endpoints of a
hub inside the enclosure, issued after the root port disconnect. Skip
it for devices in USB_STATE_NOTATTACHED, since the disable slot that
follows disables all endpoints of the slot anyway.

Patch 2 reduces the xhci_handshake() timeout overrun noticed during the
same debugging. On this host the 5 s command ring abort handshake
returned after 15.41 s, and after 6.05 s with this patch.

Changes in v3:
- Patch 1: drop the incorrect statement in the commit message that the
  caller runs xhci_reset_bandwidth() on -ENODEV
- Patch 2: no changes

Changes in v2:
- Reorder the patches, the configure endpoint skip is now patch 1
- Patch 1: check udev->state == USB_STATE_NOTATTACHED instead of the
  roothub port state, so devices behind an external hub are covered and
  the check is not affected by the link coming back
- Patch 1: keep issuing the command on XHCI_SW_BW_CHECKING hosts
- Patch 2: change the subject from "xhci: make xhci_handshake()
  timeout wall-clock based again"
- Patch 2: increase the poll interval instead of open-coding a ktime
  based loop, as suggested by Michal

v2: https://lore.kernel.org/linux-usb/20261208102213.14704-1-henrytseng@qnap.com/
v1: https://lore.kernel.org/linux-usb/20260930101752.15794-1-henrytseng@qnap.com/

[1] https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1857385
[2] https://marc.info/?l=linux-usb&m=155120372130870&w=2

Henry Tseng (2):
  xhci: skip configure endpoint when dropping endpoints of a
    disconnected device
  xhci: increase xhci_handshake() poll interval to reduce timeout
    overrun

 drivers/usb/host/xhci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

-- 
2.43.0

