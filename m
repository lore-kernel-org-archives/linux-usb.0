Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796984894;
	b=wtMK44e/IS3XtA5EAkT7aKoITqluE7NrJ7hqJ1oDPl4dFb2j37v/MtSSf4wu6rZ5M9yQ
	 KzKn4dUq/meQ5g/BlSZHHyvwqHehCu1ZE+xdTnsFtZbqJ1g843Z92MpIktaNPNsJltdjG
	 wqpHoXnNVpZZLpv/v+NSzPvLc1lGyZPPMHiQmwf9PvyMXoDO0RCTNUfNAeqxbvHs+60ZH
	 JDTEJNb4TF6bPxNa1kvnx3wtzegVOgoL1LGZQQZ41dmDrWuDPIfOKKqh4wvLrSKf53OaZ
	 ury4kKJt7V8zpx0+ME2QkSi2TO5KzNfHNi6C79g58qcoI0hRb+pgOTqMbOHJ8urW4AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984894;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=PpASUfATtmWIyjK038XXLUgFaf3h5muJBtMFmH7EIY0=;
	b=c003MXsmBFD47ltlRp/ifSzAxGU3exeqbok+1fq3SadF/Mczar8r4/XRZybVJOlhgt1e
	 DUXWB0vzT8Vjk1laiuMuh5C5+XBRHRAk/wyy9zy6iTyTtF+QloU2PdVJxYZLCnuK79Tzm
	 vK4PbcN3qyeJhlTWfH7GYhwUvS4BwMfIXhm2p/4xnClbReaILqTONBHfWcBeKROb3vxlv
	 2uNcJz2Yrcz+GEQaNSUxOfKDkEmGaT54jl3uQ7BW5ANwiBWUI8ViTylS7XZ/UfvF2B6aI
	 0m8WKzLG0WQuPRJgmDWOdE9cFKRKUB8UCkxhRXDJ2E1sfjaKGsMX4qJ9U2TIkXsCjPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=qlN8qbFs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.75
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023075.outbound.protection.outlook.com [40.107.44.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985FD606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=qlN8qbFs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eqKxzJHwHPOz5+92xZwSGFaorFouYoSBfCf6+rSssi/zPjr/sQHEaVmFyeT7fGhzSxeO4mgarzVcFOl5wmbEx34wDk035oN/Wb/ZX7xF/IpD0qaICAP1boFWghrNwKnvJb5k7BNrjL8JXp84ASr5ofRKJ3OPtab3+KpWGNMi0pIK2CiV3mU4ZQ2fsol3flKKJ6anWD4wuHbXleEWIxzD9OziiS7WRJ83ZLkV5UoF62bMlUf0gb4GrIBS2+Rbj/eRYhEkiWzyZm0jol0SDw5pY7DRNpwwOK2D9W0PHmY/rTVHhOfxXYF/bWT9biAJKhcewhpNQ3eYKzHVywXYDaWqxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PpASUfATtmWIyjK038XXLUgFaf3h5muJBtMFmH7EIY0=;
 b=il3Rj00eM0QSOyMvoDiGC94A4IBY/xOMnuTH6ffYLoJQEG/yHlnjP5J+I4zqSUXGTb81+TkjG/IDKRmjMXYX2jWmShe1n1dZAgrzYUizxHzrA7oRiGYsQsElAdzRozeXLZZlNphznppFD78wfjxdR13EuOnEmdiv+BrnYEizE3GfrOXYtvFDdEKfprc+7qHN94KOw2XIkpKmqafJ5cUc0D+ejfzJTnfARv3Tg0/xH6jI1TuVkpqtgOXxK6wmbQ6a3Ri48Cw5QUbWAz68eLNKX/JvVwSlCXXJEP/CE1gztq8nIFXhAZGptL8OkjKXcVluSrUcuqJmSG8hCCM/Jo31nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PpASUfATtmWIyjK038XXLUgFaf3h5muJBtMFmH7EIY0=;
 b=qlN8qbFs+cZ/W12Wa6U9bDZ9Odu0vf0SN7rq/z/hlRh2k837xr9HH+YFI3lO7lsdPMg3xWbIyRPYj/wlCJn38Qn7TwFSFNlRfkfE2Fw8FedLtDRc4pDs7ygsjiyoJuHCSTFXzmU1LiBu+xQs/0Grl7lfhZzgbzjfMswz8xbrztwatMB9S1PQWAXj6g9Fd+e9/R9fnL9ZMw69jC0r2dAwkX802AeEzOAGyMLGclp3tL4ZV1UWVDKFFsAbfdOiaVlZdzn3t9bkfu3n3s+1bCSZv6ecThphHc6BVt/LsLAz8roEPADVXGeATKg0mykgaQxz0tUSKUAPwto+8xjNDLsfxg==
Received: from PUZPR02CA0021.apcprd02.prod.outlook.com (2603:1096:301:14e::18)
 by SI2PR04MB934762.apcprd04.prod.outlook.com (2603:1096:4:18e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 10:28:09 +0000
Received: from OSA0EPF000000CA.apcprd02.prod.outlook.com
 (2603:1096:301:14e:cafe::24) by PUZPR02CA0021.outlook.office365.com
 (2603:1096:301:14e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 10:28:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 OSA0EPF000000CA.mail.protection.outlook.com (10.167.240.56) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 10:28:08 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id 2601612E;
	Fri, 11 Dec 2026 18:28:06 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v3 1/2] xhci: skip configure endpoint when dropping endpoints of a disconnected device
Date: Fri, 11 Dec 2026 18:27:52 +0800
Message-ID: <20261211102753.21473-2-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102753.21473-1-henrytseng@qnap.com>
References: <20261211102753.21473-1-henrytseng@qnap.com>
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
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CA:EE_|SI2PR04MB934762:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 209cfd2d-07ff-4eef-0bc1-08df57717383
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|55112099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261028144727099003|10067099003|261026121527099003|56012099006|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	oulmcEwwYxQmQ/PqlOQhvyGZi4t6mkhJzV5fp7fJA0j5nOaqpUEGO7jRDs5pRIjJfNsTBDHstW1o+FrhxkcQVjmNDxoLuqi+yGhUOCv+PLZeFvChBPPeg0/uGGtYwyTMcQyOVh6wQk2EWiNRfIlNR3+O+sY1arz3emvFZu5Uh24smdspfbsLS90cCw8UDc+7lMnriBc6GVzMEtwskIVDVfO/oTIsrrq/dwxKZ5QhqbD5bH6GO7lFJx4CLUQZc7d3PwMIaRTBTf4KPTVkhIGQT6HZlz2//XLI82jFkfOTbQ7F3cgD6jXSAwySjX6bHdSilHfZilOOAE3dtU6FbJKlwaaoiwtCypmKh7m3VHn7J3XqugCgs36Dywsv730hcGzNmvOrqERjDJO7NjBa4AbF+8JLX/StKrTmppmlhZDda6ArFihD3nHrUk7YFTv6CnG1Jxd6z7MACsbNZeeCO9Ii1SUMLcvqSLha+1FwvkJ/vm6GcMb1X84Z1WgydnTZ42EgfKvw3UOPfHGGcU2sOKoBpAWj21xgAqi8ihk5ZIvKwikNp06BLzYnjRjm2UVid5XOY5pq77562UO9B+15hvfNQbX/nZmFysmPleVS0fwx71JWJJwTS+BDTA+kXKBB1bTyBNc/tsp3Fq7yX/xt82rCFQ==
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(55112099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261028144727099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bLbyYRgtGoClHOTPo9QotS4Y3+xDAkhtb1asvKSWA6jLoXRMs4MztySr9J0gMQ0QobYpM6COew+uJViQ+S1LeTQaMUjoYFtLAlx1ZtEVoomYHrtA6JB4g8JsenWNztMCm3piQPYLdjkeT1LyzE3OBCnXuaDl7Xq3UAYWnNmwg3J0ae1EpAvHcws5CyzBOAnJlskNAC/NQH5X8U4qfEaU1JkLP//igh0OImGKNyBT2RWc/T23hDTUBgIVYRfZcQHD8IT9HR/DhO2FeKl+fi/WOH6vWo4Lur5kZ2Iz2P/YlBoY74QiuGpRBAnz2xnZA35M5Yx8beHgz8OLbdI8RSBck8RhEJmxJDbBkYCS9kH85XCzBKwnBMhF5l2zZg1pSJVGZOLaJt+iSS64U123DIuFNszatQIpwl/KyM6K8mtKmDvNS09PiL39a6q7qNw9Mbla
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:28:08.9520
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 209cfd2d-07ff-4eef-0bc1-08df57717383
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000CA.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR04MB934762

When a USB device is disconnected, its endpoints are dropped with a
configure endpoint command, immediately followed by a disable slot
command for the same slot.

Per xHCI 1.2b section 4.8.3 that configure endpoint transitions the
dropped endpoints to the Disabled state, and the following disable slot
transitions all endpoints of the slot to Disabled. The dropped
endpoints end up Disabled either way, so skipping the configure
endpoint does not change the outcome.

xhci_check_bandwidth() already returns -ENODEV without issuing the
command when the host is dying or being removed. Do the same when the
device is in USB_STATE_NOTATTACHED, which usb_disconnect() sets on the
device and all its children before their endpoints are dropped. The
rings of the dropped endpoints are then freed by xhci_free_virt_device()
after disable slot. Hosts with XHCI_SW_BW_CHECKING still issue the
command, since xhci_configure_endpoint() does their software bandwidth
tracking.

On an AMD Raven USB 3.1 xHCI (1022:15e0), the configure endpoint
command dropping ep 0x83 of a hub inside a QNAP TL-D800C enclosure does
not complete when it is issued after the root port disconnect. The
command ring abort then fails too, and the host is declared dead:

  [  188.749716] usb 2-1.3: unregistering device
  [  188.751175] xhci_hcd 0000:0c:00.3: drop ep 0x83, slot id 5, new drop flags = 0x80, new add flags = 0x0
  [  194.053314] xhci_hcd 0000:0c:00.3: Command timeout, USBSTS: 0x00000010 PCD
  [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110
  [  209.475160] xhci_hcd 0000:0c:00.3: xHCI host controller not responding, assume dead
  [  209.475402] xhci_hcd 0000:0c:00.3: Timeout while waiting for configure endpoint command

With this change the same slot 5 drop returns immediately. Teardown
continues and 2-1 is unregistered with the host still alive:

  [   49.015194] usb 2-1.3: unregistering device
  [   49.016452] xhci_hcd 0000:0c:00.3: drop ep 0x83, slot id 5, new drop flags = 0x80, new add flags = 0x0
  [   49.030506] xhci_hcd 0000:0c:00.3: drop ep 0x83, slot id 7, new drop flags = 0x80, new add flags = 0x0
  ...
  [   49.045251] usb 2-1: unregistering device

Signed-off-by: Henry Tseng <henrytseng@qnap.com>
---
changes from v2:
- Drop the incorrect statement that the caller runs
  xhci_reset_bandwidth() on -ENODEV

changes from v1:
- Check udev->state == USB_STATE_NOTATTACHED instead of the roothub
  port state, so devices behind an external hub are covered and the
  check is not affected by the link coming back
- Keep issuing the command on XHCI_SW_BW_CHECKING hosts
- Was patch 2/2 in v1

v2: https://lore.kernel.org/linux-usb/20261208102213.14704-2-henrytseng@qnap.com/
v1: https://lore.kernel.org/linux-usb/20260930101752.15794-3-henrytseng@qnap.com/

 drivers/usb/host/xhci.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index a9e47e178c28..004fef2db7cf 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -3095,6 +3095,9 @@ int xhci_check_bandwidth(struct usb_hcd *hcd, struct usb_device *udev)
 
 	xhci_dbg(xhci, "%s called for udev %p\n", __func__, udev);
 	virt_dev = xhci->devs[udev->slot_id];
+	if (!(xhci->quirks & XHCI_SW_BW_CHECKING) &&
+	    udev->state == USB_STATE_NOTATTACHED)
+		return -ENODEV;
 
 	command = xhci_alloc_command(xhci, true, GFP_KERNEL);
 	if (!command)
-- 
2.43.0

