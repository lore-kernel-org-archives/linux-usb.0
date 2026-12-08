Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725347;
	b=EknlXUzUXHzvjDdcarZ4uA1PFtlzFc7z8ip4ObHUDHldSUQjlN4S1LFKjFRCI9OHiEhR
	 VyEsALucwvPkQln4hhVFzSkTOwZrnnKTQrkStRh5KLp8BwZaB9kbRvHWpGbs+DCkdetUj
	 7QJk3BwvM3PNs7R2Pwq1//KPYmPiaLcy1waiUOTqSPCJBp4Zavwm5YfSjg9O6oCMt1tgV
	 21tqJAJaScnQNKVLgVH1+xdjgwoP2hIpergewp0icNlI8bK+PLXRO0Cw3QiTbT6UJ0ooa
	 d8lc+ZL2CadhrDn3xCTZzaGo3DBVzCnBnQ/9YJ5ICrmmfECv6i04Z2wo1y0cQu8Jz0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725347;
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
	bh=RFd3kJ9zVtH6KrQ3+vtzX96srXBWrwkgVm1WpLx3Wik=;
	b=uZKjWORffsJzBckWWh79vKDVSTsU5wFIZwER9I+fOfcg8+8GoOzES7o2UQoeyHwOfsxO
	 9zwrbxUAjrcDS23GiKn9AXZGci9+kwLaF6RXFUHHiyL+0h3GwOQsf0XLUI8U6tzrABk5P
	 5RsP7dZNK1VpKEiyvAPzWP0NALNp5EVzo4JaIXkVHmeh/Sj6hFtdJcxvJN3SVtgNcnqUN
	 3kph7R73BLbiXF/JaNc1Putu3qUIoAY2aN937UvGAeuA2JX1BGvu8VSAOkkR20yWBjVvO
	 901fje9gTMJsh3/X2pGHD9OShjjFgaDJmPAuizCoYJewLhuuwqX8M9lbdt4yyY9Ox9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=ET+Top1D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.112
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022112.outbound.protection.outlook.com [52.101.126.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5583E606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5583E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=ET+Top1D
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=edwpvVNwMAI4y0iQndz431JCUr8/D/1nIj/d/8ulpz1FQ9J71u/IUrlL4pFYcuxlF2QH48qp5LldXClqt9TA0o9FXgCZ1e4FTZGidUodJKNh4JB2TFDco9/hZ1+ZdlK5ODiqzZukB1z9xL8Dd1ZPNK3tdN9us6Nb5+tqPKnNdHyLPPgBtDanblCs9Stg6yH5qkJ8+k4UwALx/dENBZOjw6bW9U/upb17jfi2GzgJc7rI9IKDlhiXx6SR50EynUQ3OePm8OD2xIjghi+56+fqPWVGTPXnlPY+uKSYJLBgL+cd6x5FAfeTRTaw8C7jXFqS5kPpbVokYh+qhzcPARJlrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RFd3kJ9zVtH6KrQ3+vtzX96srXBWrwkgVm1WpLx3Wik=;
 b=iPlAu3GDCg3MPG0zfoS35sA37vUZr2cuM1b9xXXyWQ+CNTTzdEj5QOm1I8jNGJFx2AaQkLtMdhnc64jLM/uGV93mKg1DdzJsnxYiJjrZW2fVA7cvYRniaYqvsnWq/ffI0frGYm5MvPZWDZtRrVNgwt3F7fXPkIi3m1zkrZvIlhvwEYzoR5K0DeklJwT3j/TPbZUUNms48eYdCYbISRd7Dr5QnYue4pWa6e1ZcFlP2wGpnSde4k/vZVPecNJe2whxlg7b2Equ3TYF+Tq0DXcnLJB5MjUd8k0NSccJDYwZumh/gFjUHMQolvwAWkEjths5mDPXW0XUWXndqFBOPRdxEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RFd3kJ9zVtH6KrQ3+vtzX96srXBWrwkgVm1WpLx3Wik=;
 b=ET+Top1DuS+eKEGi+hoLhs/HfiXMwrh9hHyJUfKOCx56MEyGfPTHaFOcl1NTSyNHnE3KTGAab79+DSOAsrNOEsyjJmrK0X5IlFMB+OUyfEpeXL0FgBnAewxX7WrUF12TKEtXv48uzRhL439fEndU1mtHo9C8D1kNdgqr+XN2BRuhqlOQMTLc4xFU6gb/dJNzn9tYGTgnK4GkW7wtMMxtGJpMfMLf4mB4lTmhTFhaAY2D+6CLZ8StvGPF+N/0iUjodvC8FPMYsiNqIqY8aa9XUxlhNpO30CnxwlK2Qj1BgREIoMv0PAmBIzX+ESckQle/2+0a6CjDeQJlJwK4JLqHMg==
Received: from SG2P153CA0041.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::10) by
 KUYPR04MB9535.apcprd04.prod.outlook.com (2603:1096:d10:95::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 10:22:21 +0000
Received: from SG1PEPF000082E4.apcprd02.prod.outlook.com
 (2603:1096:4:c6:cafe::4) by SG2P153CA0041.outlook.office365.com
 (2603:1096:4:c6::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Tue, 8
 Dec 2026 10:22:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 SG1PEPF000082E4.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 10:22:21 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id ED5F434F;
	Tue,  8 Dec 2026 18:22:20 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v2 1/2] xhci: skip configure endpoint when dropping endpoints of a disconnected device
Date: Tue,  8 Dec 2026 18:22:12 +0800
Message-ID: <20261208102213.14704-2-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208102213.14704-1-henrytseng@qnap.com>
References: <20261208102213.14704-1-henrytseng@qnap.com>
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
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E4:EE_|KUYPR04MB9535:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 2ad21180-e3aa-4e41-3e92-08df55152527
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|55112099003|10067099003|261022105027099003|56012099006|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	UQ9me/9dbkQTl1xe9dyFOfwPkiW+o2d/iu0GbaxUUY90nvpMS5sRsDBjQvGW8/l+6LShqSXci9cZNz1jdxDI/i+IflS1zqhXL6YjTirFw3JZ54rqjzJVXV0dZl7FsMwJr+iziLLNidUI9UVNHxg25HTpuPfKExakz5pjAB+0dwQW9JGir4xcln34lqEMSqh6nReBnGl1D5P4iHGqzdUtoSPQyTwYq+raoNoaEgPvH86o2cUsMg8ivfCSOx2rAYzboNJszD9X2Q+JZAallqiQj36lnJg1VCBuAMLVfg965eOAxTBEsSosvPvCsTi7ZpFAje7AMRmMRbWG4noq8pSQurC82ALDDm6vbq+5k5kL/xsQVqEvWdLovPgtnqdAVIpZkkLoCpLqukI+UjS77g4j56kQEwOSReKRHu+/qlbOkhEkiUGK90rDXq2AutMEg50A9wLQ2M78g7X6d8VutaOmV5Mlc0Mm3q8Fn/ZLHZAxCNweLxKYBFi5AEeiFVW2X7z6gWGDQ2UO+8Wx5DNzaYh2ZQ/sJXnHwU4K8DJ02ZgXt7qLVhToUVhH84KuQ8FHph47KOQE0JLeMGp2cLfIDkutXEESrahT5Zm4KKDrosbVVECHV9JV3FifFk6HvyUv/ymGySq8AKlr1OYSA980mr1uzQ==
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(55112099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	L7l0DUG25HUKfEuME9IyeyqLZ1dYnaEF207DaxLelKbknpaR166PHUo2Kij/246DwunAic6C06Hd1eBJsn7W3uicLBdRdIo/I3TYlLF4xA6JCuYe+EuKj2+EN+rhMk4ZjAV1Fumb2JzEQl/lb+Jh7RS9OiJgWkZ+OEiLxzNQiFyfCnifQEJ1NFQ3yFDlVCmppYKmozfWqcN6/ztUXFGfQxr/6EuIUlnH9M1mJXrkLcMqRLL2EBsfc4sYgCJI4Fl0bqh0saHoZBbdt7S4XLFFgTrxuTKx0XndaGcTuZBGhafWcttTiiV2VTBZaTfoxNfOMaG7JWVJBEu6RIdJf0Owo8s95cXQeMe8GfA8VePPVRtVBX1F18u2Ju5k15sVqNoH+m5inHE1uxrfe8Rexq5FMzBUpigQrA4Y0/UIf4utpx5hkGETAVrNXYf77/UhPfCm
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:22:21.4560
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ad21180-e3aa-4e41-3e92-08df55152527
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E4.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR04MB9535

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
caller runs xhci_reset_bandwidth() on -ENODEV, and the rings of the
dropped endpoints are freed by xhci_free_virt_device() after disable
slot. Hosts with XHCI_SW_BW_CHECKING still issue the command, since
xhci_configure_endpoint() does their software bandwidth tracking.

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
v2:
- Check udev->state == USB_STATE_NOTATTACHED instead of the roothub
  port state, so devices behind an external hub are covered and the
  check is not affected by the link coming back
- Keep issuing the command on XHCI_SW_BW_CHECKING hosts
- Was patch 2/2 in v1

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

