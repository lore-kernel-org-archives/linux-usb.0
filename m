Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032443;
	b=ct48oSvXtZpEkNIL8ItG1mQi/GR4EKeM1K5IxAp51UsGPbCDql8ri8XCRrXsuRJ8RT2I
	 iC4VwQo00Jhy/e/rJiec6L6KP7ztlwAFBzqrOZMbBw6QwxYsCNwWWw+3l28Cvot2v1aXJ
	 bky/cOmcmg3khuvcA6c8Fcy5QmsS+oYPr1e6Z5f9z++ECPEQIhAsS7yE5cSDwxd4XWhM6
	 rUviJmtxbsyAH0uJiH1NF8TFNvYOqZZGHufuVwGORZ4mqHGrF78/7I9TZcr5aTxEz6ygC
	 iDiIdlE/1M/xYSKHyf100dv4p28G2myUD619qoSd4l54OY4sRrOHQYmQ1xRzlVkCB7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032443;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=n6Z8Usp62rLv+AmWdElHGG20mNVxIH6vA+N8kabqNPQ=;
	b=T/w4Z/fuBF1PoBX+uopaja7lj33DhGqUkQs9rSpGkefw4Ow74nD12DMaLACakEQi3fuE
	 UYXaT2xD4rYwNM+4E5HZKJcVS8vt3t0pQdz34NXuW36YarhebACoR9sOJ0dIlNXBhvOc3
	 2kMrHGS52v82rulPeXejFSbm8iOfWbD+vhKYVfz+pq5IJNdRZlzOWp/BC4Qs6V/Cimh0N
	 IyC3Jzq7sF8qZPqrlZbr7egrkoHpld+BvbUxpXgynpszs4KqpeViYwqeMeTqurdNIXD3Z
	 5Xz/E6WDaESwg9DC6lclzObHBVILhc/sCMvwNyc5DjtEqkrLFuXPF1NWOmOvTmJy9JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=le29PyAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.115
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11022115.outbound.protection.outlook.com [52.101.53.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71635606A336;
	Mon, 30 Nov 2026 09:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71635606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=le29PyAk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c51xIZgPsUkkhWh8WFWJHJJWbcB4Y5jHLX6UrsNNAnnnF8he2y+/qQeX9WZVYBL4rE4dloJzkwhdxyHql7lA5ZrYNCvUEDD1pzvkuHe6NZmRbQFYCUQtO25Q/SCVaoC0I8NOJI94C8caLM/eznEEcro+aC+Pt0iI03bs4SaTCSaLdBvhQ6Tv1EV5W+F8UxFv0XrascGaepR6Nt9qD36mTw/nw8D21ZWfL6ZB7mgexcVVoUdYaQIwYtAK1uBOlvRQ57CCgVmPWXRKU+mIlwxgdFfJ7diy0pgZBX35h7SQLSfndB8w6s+RQGxh5roAgHLN79D9fkn3DzD/d+JYVy801w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n6Z8Usp62rLv+AmWdElHGG20mNVxIH6vA+N8kabqNPQ=;
 b=vepRnQIGe6PpxPQrOdW7Fu/HZg8agsrepCSFriJc1hSS2qwXm5ChPIrrHE9ytH1Tg8FR8ckm1Lwubllc9I3RtaSIVwZKdsAXAqGOxaBLvPl5/NKgMOUdY4TeaekGuMU7HdDJg898X03rjAu6c49Yf7FZRe7WdxCiue16ujBhLYBhKxcnlByWTaKzbBUdpCEKe4YK1B29vEjbAfWDMaeZ7Cpnn9YNL1XCpJjscEFZI0v49xCMx7THdvLtV0PgEN35OVcd5WFV9FDdNupvdYe0J+Iu8pDemzDOXZIbeVn8p7i5YBndIb6b6An0eJK5eF8BpR7HKWySrzzdV+ZjSXeUIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=axiado.com smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n6Z8Usp62rLv+AmWdElHGG20mNVxIH6vA+N8kabqNPQ=;
 b=le29PyAkNo8fMIv4BO3CV9hLD7aFeSQbyThJo584CtreI7YwOrFg81/pRVmGU9Tgh8aK12g+N6XCClF1wfB1t46V+7U9MpSUK+aKp69FWMFPDTpNNxuyarCRiqrDI0YQ4ULAHnlfOf0jGKb2+SQpoIc68P9Lp0ISNzK/+/1TCsDj85QtlewJVsRVcrYKO5i15/XEJlUW+2A8L6mLU2hX59X5sjo6OnLjCn3roJsrNxGkkNSc3xAvFZ4oTILsDwQliEbICCy4dikcB5+SmN3+5vv7dhk6rcMawPeHoa9Uu+5jn9g9US3mzTsizx5ohHhUxkZfWQyjSsrItrQzdlR8pA==
Received: from CH5PR03CA0016.namprd03.prod.outlook.com (2603:10b6:610:1f1::28)
 by DS0PR18MB988786.namprd18.prod.outlook.com (2603:10b6:8:431::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 09:51:51 +0000
Received: from CH1PEPF0005BD5D.namprd02.prod.outlook.com
 (2603:10b6:610:1f1:cafe::98) by CH5PR03CA0016.outlook.office365.com
 (2603:10b6:610:1f1::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 09:51:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CH1PEPF0005BD5D.mail.protection.outlook.com (10.167.244.246) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 09:51:51 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTP id 3F1F340BFE0E;
	Mon, 30 Nov 2026 01:51:50 -0800 (PST)
From: Petar Stepanovic <pstepanovic@axiado.com>
Date: Mon, 30 Nov 2026 01:51:49 -0800
Subject: [PATCH v7 4/6] usb: gadget: udc: crg: Add endpoint 0 handling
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
Message-Id: <20261130-axiado-ax3000-usb-device-controller-v7-4-f240b1418955@axiado.com>
References: <20261130-axiado-ax3000-usb-device-controller-v7-0-f240b1418955@axiado.com>
In-Reply-To: <20261130-axiado-ax3000-usb-device-controller-v7-0-f240b1418955@axiado.com>
To: Prasad Bolisetty <pbolisetty@axiado.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tzu-Hao Wei <twei@axiado.com>, 
 Karthikeyan Mitran <kmitran@axiado.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Petar Stepanovic <pstepanovic@axiado.com>, 
 Krutik Shah <krutikshah@axiado.com>, 
 Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796032309; l=41632;
 i=pstepanovic@axiado.com; s=20250916; h=from:subject:message-id;
 bh=d4nmExZAFyTn9lHfQpnnrl9++/aLO0/G1jj36WVSGjM=;
 b=MATvMAwpWi4WAdHnQSeH6yt+AfLTDzHcnoaJeskdWgX3BDZNiplJ2Bwhx87390O9isEZpAPTq
 wI+46447jVsAmTFhEHjs+3tF0dh2P9+JLbjlccU1gog0Ivx64rd9y60
X-Developer-Key: i=pstepanovic@axiado.com; a=ed25519;
 pk=70f1UJOGT9U11ZK6o+ENXtv0I5wBE3e+Y9YWODzRsdI=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5D:EE_|DS0PR18MB988786:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a7b0f8c-bc1b-4e0f-10ae-08df4ec78f02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261022113327099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|22082099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	0mkuYpEZWEgKJ3Uh/83YHdpU7b7GbC54o3bI7B+ZTpwofleWaglOhjsxVIxV29Lhh6zBIIXWxQTmcJLO6XGk/YqtSEv66NhQ+DnZnxypl64IiFagU43r9kHxqd7EXvmOwCUhutyIxa9wxllp/vkc5xL5srDIDVaUWtRGtwrNC8cU97m6bt2v4BaFnF1OPK2QXNjPoV5DY1/hx9k0xVbjvOygUMCkMgj8oSWS7GhNzUyjEoKpLmqLJR00VvUkgUSonJp8PGmCBW+31IwE2T48SPBBVKgz5fTt5wY0WwNS2hpyIKYYMhMSLWeRNxRfcQ4I+K4OIlbJiRsXFIWKHLu9O5PjO1IVwvCqO4MU1izTaXSRT+eHOlYjq8CvJBRZHBvn+CNjBOVhLk4zD3r+ULT1uuU4KRor9LnksNbGOlOeWa2LAGjHZYIBjePDgyBpMgaBvunvPL804jgUnGV9uDyC6HCBXnqnLKGT6cMbAkN1lG02jKqzFXTT8n/IZGUkBUX0B6lOcs164QFEysGIJVyYQN83uztEK6GXK/TFsMVn06cDo/yJVOrOFcDLjdhh390zZNZ6fwVVi/77a3jWIqTmdtfooKc76q1Oyhjnul9+0P6Ip0+XW3Km372KmO1EcOHRBUO0zE3UqRTYiVE8W9mNc0Uw0FIm6fNzCe7w5t0i1zMiO4OdQpTL6fl8U9E76KXdLeCURyi5ZyAm+EbzMwfuDg==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261022113327099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(22082099003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VY87CxTyw9BUfOy5pnpZzKJtzkojMDcXacZpv+em7SbZ0XOlefJZwkp1wMvlPT4UtygAvY9jDv/kxJH8roRmkikCkX1dvWK8xCfthedT72SDfIogOIlPasdfWODCOUtaUvRyhpBmindShXzAK5GAWkgg/yAVRnmFTzc2utkuCqqB9iUvclK7rt4fzF1Op22RNxen3YgGkQbxQ4wM+4SpCWjPAjazuixrwVXY4VhuM3HyYXXPsRs6Lfs2V4UcI1koSMTsifhypzdJ6DRtnXGPo6ls5tFuBiiWXjzulUNPI+ER/VpvYWGWMpFR7cqGcV/BGNP5hjtafy8tBjEyEsyuy/xycRxCWtUvJiTYXKTRwMtj0wWmAPE5ymCuhv5Z4yO+wC9Jm2NmpsJus61olCVcOWGT7cUfgvYo261rhBZXvmLcmudJSVnUw3x8973c1ESH
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:51:51.0758
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a7b0f8c-bc1b-4e0f-10ae-08df4ec78f02
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR18MB988786

This patch adds the endpoint 0 setup packet, status, and control
transfer handling for the Axiado AX3000/AX3005 UDC.

Co-developed-by: Krutik Shah <krutikshah@axiado.com>
Signed-off-by: Krutik Shah <krutikshah@axiado.com>
Co-developed-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Signed-off-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Co-developed-by: Tzu-Hao Wei <twei@axiado.com>
Signed-off-by: Tzu-Hao Wei <twei@axiado.com>
Signed-off-by: Petar Stepanovic <pstepanovic@axiado.com>
---
 drivers/usb/gadget/udc/crg/crg-udc-ep0.c | 1273 ++++++++++++++++++++++++++++++
 1 file changed, 1273 insertions(+)

diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ep0.c b/drivers/usb/gadget/udc/crg/crg-udc-ep0.c
new file mode 100644
index 000000000000..626f39f22b6d
--- /dev/null
+++ b/drivers/usb/gadget/udc/crg/crg-udc-ep0.c
@@ -0,0 +1,1273 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Axiado AX3000/AX3005 USB Device Controller driver.
+ *
+ * Copyright (c) 2019 Corigine Inc.
+ * Copyright (c) 2021-2026 Axiado Corporation.
+ */
+#include <linux/iopoll.h>
+
+#include "crg-udc.h"
+#include "crg-udc-trace.h"
+
+static void enable_setup_event(struct crg_gadget_dev *crg_udc);
+
+static bool crg_udc_ep0_port_change_pending(struct crg_gadget_dev *crg_udc)
+{
+	if (crg_udc->port_reset_pending || crg_udc->portsc_on_reconnecting)
+		return true;
+
+	/*
+	 * Hardware can start a reset before the IRQ thread records it.
+	 * Leave PRC for the port event handler to preserve SETUP ordering.
+	 */
+	return readl(&crg_udc->uccr->portsc) &
+	       (CRG_U3DC_PORTSC_PR | CRG_U3DC_PORTSC_PRC);
+}
+
+static int crg_udc_ep0_check_state(struct crg_gadget_dev *crg_udc)
+{
+	if (crg_udc->ep0_state != EP0_STATE_IDLE || crg_udc->udc_ep[0].nuking ||
+	    crg_udc->pending_setup_valid)
+		return -ECONNRESET;
+	if (!crg_udc_gadget_ready(crg_udc) || crg_udc->bus_reset_pending ||
+	    crg_udc->device_state == USB_STATE_RECONNECTING ||
+	    crg_udc_ep0_port_change_pending(crg_udc))
+		return -ESHUTDOWN;
+	return 0;
+}
+
+int crg_udc_build_ep0_status(struct crg_udc_ep *udc_ep_ptr, bool default_value,
+			      u32 status, struct crg_udc_request *udc_req_ptr,
+			      u8 set_addr, u8 stall)
+{
+	struct crg_gadget_dev *crg_udc = udc_ep_ptr->crg_udc;
+	struct crg_transfer_trb *enq_pt = udc_ep_ptr->enq_pt;
+	int ret;
+
+	/* Internal status requests bypass usb_ep_queue(), so they must also
+	 * respect a teardown that is giving back the old EP0 queue.
+	 */
+	ret = crg_udc_ep0_check_state(crg_udc);
+	if (ret)
+		return ret;
+	if (crg_udc->setup_status != STATUS_STAGE_XFER &&
+	    crg_udc->setup_status != STATUS_STAGE_RECV)
+		return -EINVAL;
+
+	/* Reserve a free transfer-ring slot before touching request state or
+	 * publishing the STATUS TRB. crg_udc_room_on_ring() treats equal
+	 * pointers as empty, so check tran_ring_full separately.
+	 */
+	if (!udc_ep_ptr->first_trb || !udc_ep_ptr->last_trb ||
+	    !udc_ep_ptr->enq_pt || !udc_ep_ptr->deq_pt)
+		return -ENODEV;
+	if (udc_ep_ptr->ep_state != EP_STATE_RUNNING)
+		return -ESHUTDOWN;
+	if (enq_pt < udc_ep_ptr->first_trb ||
+	    enq_pt >= udc_ep_ptr->last_trb ||
+	    udc_ep_ptr->deq_pt < udc_ep_ptr->first_trb ||
+	    udc_ep_ptr->deq_pt >= udc_ep_ptr->last_trb)
+		return -EIO;
+	if (udc_ep_ptr->tran_ring_full ||
+	    !crg_udc_room_on_ring(crg_udc, CRG_UDC_CONTROL_EP_TD_RING_SIZE,
+				 udc_ep_ptr->first_trb, enq_pt,
+				 udc_ep_ptr->deq_pt))
+		return -ENOSPC;
+
+	if (default_value) {
+		udc_req_ptr = crg_udc->status_req;
+		/* The shared request may still be in its data-stage callback. */
+		if (!udc_req_ptr || crg_udc->status_req_callback_pending ||
+		    !list_empty(&udc_req_ptr->queue)) {
+			dev_err(crg_udc->dev, "EP0 status request unavailable\n");
+			crg_udc->ep0_state = EP0_STATE_ERROR;
+			return udc_req_ptr ? -EBUSY : -ENODEV;
+		}
+		udc_req_ptr->usb_req.length = 0;
+		udc_req_ptr->usb_req.status = status;
+		udc_req_ptr->usb_req.actual = 0;
+		udc_req_ptr->usb_req.complete = NULL;
+	} else {
+		if (!udc_req_ptr) {
+			crg_udc->ep0_state = EP0_STATE_ERROR;
+			return -EINVAL;
+		}
+		udc_req_ptr->usb_req.status = status;
+		udc_req_ptr->usb_req.actual = 0;
+	}
+
+	crg_udc_setup_status_trb(crg_udc, enq_pt, &udc_req_ptr->usb_req,
+				 udc_ep_ptr->pcs, set_addr, stall);
+
+	/* STATUS requests must be matched against their own TRB too. */
+	udc_req_ptr->first_trb = enq_pt;
+	udc_req_ptr->last_trb = enq_pt;
+
+	enq_pt++;
+
+	/* check if we are at end of trb segment.  If so, update
+	 * pcs and enq for next segment
+	 */
+	if (FIELD_GET(TRB_TYPE_MASK, le32_to_cpu(enq_pt->dw3)) ==
+	    TRB_TYPE_LINK) {
+		if (FIELD_GET(TRB_LINK_TOGGLE_CYCLE_MASK,
+			      le32_to_cpu(enq_pt->dw3))) {
+			dma_wmb();
+			le32p_replace_bits(&enq_pt->dw3, udc_ep_ptr->pcs,
+					   TRB_CYCLE_BIT_MASK);
+			udc_ep_ptr->pcs ^= 0x1;
+		}
+		enq_pt = udc_ep_ptr->first_trb;
+	}
+	udc_ep_ptr->enq_pt = enq_pt;
+
+	crg_udc_knock_doorbell(crg_udc, 0);
+
+	list_add_tail(&udc_req_ptr->queue, &udc_ep_ptr->queue);
+	return 0;
+}
+
+/* Report status-stage publication errors consistently to all callers. */
+static void crg_udc_submit_ep0_status(struct crg_gadget_dev *crg_udc,
+				     int status, u8 set_addr)
+{
+	int ret;
+
+	ret = crg_udc_build_ep0_status(&crg_udc->udc_ep[0], true,
+				       status, NULL, set_addr, 0);
+	if (ret && ret != -ESHUTDOWN && ret != -ECONNRESET) {
+		/* A new SETUP must stop and reset EP0 before reuse. */
+		crg_udc->ep0_state = EP0_STATE_ERROR;
+		crg_udc->setup_fn_call_back = NULL;
+		dev_err(crg_udc->dev,
+			"failed to queue EP0 status stage: %d\n", ret);
+	}
+}
+
+/*
+ * Abort the current EP0 control transfer when a new SETUP packet arrives.
+ *
+ * A SETUP packet is allowed to abort any in-progress control transfer. Do
+ * not defer the new SETUP until the old transfer completes: doing so leaves
+ * the old request on the EP0 software queue and subsequent gadget requests
+ * are rejected as "queue not empty".
+ *
+ * The controller's EP0 ring is reinitialized at the ring start, making all
+ * TRBs belonging to the aborted control transfer stale. The new SETUP is
+ * then handled immediately with a fresh setup tag.
+ */
+int crg_udc_abort_ep0_for_setup(struct crg_gadget_dev *crg_udc)
+{
+	struct crg_udc_ep *udc_ep0 = &crg_udc->udc_ep[0];
+	struct crg_uccr __iomem *uccr = crg_udc->uccr;
+	dma_addr_t dqptaddr;
+	u32 cmd_param0;
+	u32 cmd_param1;
+	u32 generation;
+	u32 tmp;
+	int ret;
+
+	/* A disconnect has stopped RUN. Reconnection rebuilds EP0 first. */
+	if (!crg_udc_session_ready(crg_udc))
+		return -ESHUTDOWN;
+	if (crg_udc_ep0_port_change_pending(crg_udc))
+		return -ECONNRESET;
+
+	/*
+	 * A new SETUP is allowed to abort the current control transfer.
+	 * Keep EP0 in ABORTING for the complete stop/nuke/reinitialize
+	 * sequence. crg_udc_req_done() drops udc_lock while invoking the gadget
+	 * callback, so the callback may re-enter the UDC during the nuke.
+	 */
+	udc_ep0->generation++;
+	crg_udc->setup_status = WAIT_FOR_SETUP;
+	crg_udc->ep0_state = EP0_STATE_ABORTING;
+
+	/*
+	 * Stop EP0 before touching the transfer ring. The controller may still
+	 * own the old TRBs even when no EP0 request is running from the gadget's
+	 * point of view. Do not clear the DMA-visible ring until the hardware
+	 * reports that EP0 is no longer running.
+	 */
+	ret = crg_udc_issue_command(crg_udc, CRG_CMD_STOP_EP, BIT(0), 0);
+	if (ret) {
+		dev_err(crg_udc->dev,
+			"failed to stop EP0 for SETUP abort: %d\n", ret);
+		goto recover;
+	}
+
+	ret = readl_poll_timeout_atomic(&uccr->ep_running, tmp, !(tmp & BIT(0)),
+					10, 10000);
+	if (ret) {
+		dev_err(crg_udc->dev, "timeout stopping EP0 for SETUP abort\n");
+		goto recover;
+	}
+
+	udc_ep0->ep_state = EP_STATE_STOPPED;
+	/* Complete requests belonging to the aborted control transfer. */
+	generation = udc_ep0->generation;
+	crg_udc_ep_nuke(udc_ep0, -ECONNRESET);
+	/*
+	 * Giveback drops udc_lock. A port change can be recorded before
+	 * the endpoint generation changes.
+	 */
+	if (!crg_udc_gadget_ready(crg_udc) ||
+	    generation != udc_ep0->generation ||
+	    crg_udc_ep0_port_change_pending(crg_udc))
+		return -ECONNRESET;
+
+	if (!udc_ep0->first_trb || !udc_ep0->tran_ring_info.cpu_addr) {
+		ret = -ENODEV;
+		goto recover;
+	}
+
+	/*
+	 * The controller has stopped consuming EP0 TRBs. It is now safe to
+	 * discard the old transfer descriptors and restart the ring from its
+	 * beginning. No ring memory is freed here.
+	 */
+	memset(udc_ep0->first_trb, 0, udc_ep0->tran_ring_info.len);
+	udc_ep0->enq_pt = udc_ep0->first_trb;
+	udc_ep0->deq_pt = udc_ep0->first_trb;
+	udc_ep0->pcs = 1;
+	udc_ep0->tran_ring_full = false;
+	crg_udc_setup_link_trb(udc_ep0->last_trb, true,
+			       udc_ep0->tran_ring_info.dma_addr);
+
+	/* Make the new ring contents visible before handing the ring to HW. */
+	dma_wmb();
+
+	dqptaddr = crg_udc_tran_trb_virt_to_dma(udc_ep0, udc_ep0->first_trb);
+	if (dma_mapping_error(crg_udc->dev, dqptaddr)) {
+		ret = -EIO;
+		goto recover;
+	}
+
+	cmd_param0 = (lower_32_bits(dqptaddr) & CRG_CMD0_0_DQPTRLO_MASK) |
+		     FIELD_PREP(CRG_CMD0_0_DCS_MASK, udc_ep0->pcs);
+	cmd_param1 = upper_32_bits(dqptaddr);
+
+	ret = crg_udc_issue_command(crg_udc, CRG_CMD_INIT_EP0, cmd_param0,
+				    cmd_param1);
+	if (ret) {
+		dev_err(crg_udc->dev,
+			"failed to reinitialize EP0 for SETUP: %d\n", ret);
+		goto recover;
+	}
+
+	udc_ep0->ep_state = EP_STATE_RUNNING;
+	crg_udc->ep0_state = EP0_STATE_IDLE;
+	return 0;
+
+recover:
+	crg_udc->ep0_state = EP0_STATE_ERROR;
+	crg_udc_schedule_endpoint_recovery(crg_udc);
+	return ret;
+}
+
+int crg_udc_enable_setup(struct crg_gadget_dev *crg_udc)
+{
+	enable_setup_event(crg_udc);
+	crg_udc->device_state = USB_STATE_DEFAULT;
+	usb_gadget_set_state(&crg_udc->gadget, USB_STATE_DEFAULT);
+	crg_udc->setup_status = WAIT_FOR_SETUP;
+
+	return 0;
+}
+
+static void enable_setup_event(struct crg_gadget_dev *crg_udc)
+{
+	struct crg_uccr __iomem *uccr = crg_udc->uccr;
+	u32 val;
+
+	val = readl(&uccr->config1);
+	val |= CRG_U3DC_CFG1_SETUP_EVENT_EN;
+	writel(val, &uccr->config1);
+}
+
+void crg_udc_ep0_req_complete(struct crg_udc_ep *udc_ep_ptr,
+			      unsigned long *flags)
+{
+	struct crg_gadget_dev *crg_udc = udc_ep_ptr->crg_udc;
+
+	if (crg_udc_ep0_port_change_pending(crg_udc))
+		return;
+
+	switch (crg_udc->setup_status) {
+	case DATA_STAGE_XFER:
+		crg_udc->setup_status = STATUS_STAGE_RECV;
+		crg_udc_submit_ep0_status(crg_udc, -EINPROGRESS, 0);
+		break;
+	case DATA_STAGE_RECV:
+		crg_udc->setup_status = STATUS_STAGE_XFER;
+		crg_udc_submit_ep0_status(crg_udc, -EINPROGRESS, 0);
+		break;
+	default:
+		if (crg_udc->setup_fn_call_back) {
+			crg_udc->setup_fn_call_back(crg_udc);
+			crg_udc->setup_fn_call_back = NULL;
+		}
+		crg_udc->setup_status = WAIT_FOR_SETUP;
+		break;
+	}
+}
+
+static void get_status_cmpl(struct usb_ep *ep, struct usb_request *req)
+{
+	struct crg_udc_ep *udc_ep = container_of(ep, struct crg_udc_ep, usb_ep);
+	struct crg_gadget_dev *crg_udc = udc_ep->crg_udc;
+	unsigned long flags;
+	void *buf;
+
+	/* The data-stage completion handler queues the status stage. */
+	spin_lock_irqsave(&crg_udc->udc_lock, flags);
+	buf = req->buf;
+	req->buf = NULL;
+	crg_udc->status_req_callback_pending = false;
+	spin_unlock_irqrestore(&crg_udc->udc_lock, flags);
+
+	kfree(buf);
+}
+
+static bool getstatusrequest(struct crg_gadget_dev *crg_udc, u8 request_type,
+			     u16 value, u16 index, u16 length)
+{
+	struct crg_udc_ep *udc_ep_ptr = &crg_udc->udc_ep[0];
+	struct crg_udc_request *udc_req_ptr = crg_udc->status_req;
+	u16 status_val = 0;
+	u32 dci;
+	int ret;
+
+	if (value || length != sizeof(u16))
+		goto invalid;
+
+	switch (request_type & USB_RECIP_MASK) {
+	case USB_RECIP_DEVICE:
+		if (index)
+			goto invalid;
+		if (crg_udc->gadget.speed == USB_SPEED_HIGH ||
+		    crg_udc->gadget.speed == USB_SPEED_FULL) {
+			if (crg_udc->u2_rwe)
+				status_val |= BIT(USB_DEVICE_REMOTE_WAKEUP);
+		} else if (crg_udc->gadget.speed >= USB_SPEED_SUPER) {
+			if (crg_udc->feature_u1_enable)
+				status_val |= BIT(USB_DEV_STAT_U1_ENABLED);
+			if (crg_udc->feature_u2_enable)
+				status_val |= BIT(USB_DEV_STAT_U2_ENABLED);
+		}
+		if (crg_udc->gadget.is_selfpowered)
+			status_val |= BIT(USB_DEVICE_SELF_POWERED);
+		break;
+
+	case USB_RECIP_INTERFACE:
+		if (crg_udc->device_state != USB_STATE_CONFIGURED ||
+		    (index & 0xff00))
+			goto invalid;
+
+		/* The gadget driver owns SuperSpeed function wakeup state. */
+		if (crg_udc->gadget.speed >= USB_SPEED_SUPER)
+			return false;
+		break;
+
+	case USB_RECIP_ENDPOINT:
+		if (index & ~(USB_ENDPOINT_NUMBER_MASK | USB_DIR_IN))
+			goto invalid;
+		dci = crg_udc_index2dci(index);
+		if (dci == 1 || dci >= CRG_NUM_EP_CX)
+			goto invalid;
+		if (crg_udc->device_state < USB_STATE_ADDRESS && dci != 0)
+			goto invalid;
+		if (crg_udc->device_state == USB_STATE_ADDRESS && dci != 0)
+			goto invalid;
+		if (crg_udc->device_state == USB_STATE_CONFIGURED &&
+		    crg_udc_get_ep_state(crg_udc, dci) == EP_STATE_DISABLED)
+			goto invalid;
+		if (crg_udc_get_ep_state(crg_udc, dci) == EP_STATE_HALTED)
+			status_val = BIT(USB_ENDPOINT_HALT);
+		break;
+
+	default:
+		goto invalid;
+	}
+
+	if (!udc_req_ptr || crg_udc->status_req_callback_pending ||
+	    !list_empty(&udc_req_ptr->queue))
+		goto invalid;
+
+	kfree(udc_req_ptr->usb_req.buf);
+
+	udc_req_ptr->usb_req.buf = kzalloc_obj(status_val, GFP_ATOMIC);
+	if (!udc_req_ptr->usb_req.buf)
+		goto invalid;
+
+	*(__le16 *)udc_req_ptr->usb_req.buf = cpu_to_le16(status_val);
+	udc_req_ptr->usb_req.length = sizeof(status_val);
+	udc_req_ptr->usb_req.status = -EINPROGRESS;
+	udc_req_ptr->usb_req.actual = 0;
+	udc_req_ptr->usb_req.complete = get_status_cmpl;
+	crg_udc->status_req_callback_pending = true;
+
+	ret = crg_udc_bounce_map_request(udc_ep_ptr, udc_req_ptr,
+					 DMA_TO_DEVICE, GFP_ATOMIC);
+	if (ret) {
+		kfree(udc_req_ptr->usb_req.buf);
+		udc_req_ptr->usb_req.buf = NULL;
+		crg_udc->status_req_callback_pending = false;
+		goto invalid;
+	}
+
+	crg_udc->setup_status = DATA_STAGE_XFER;
+
+	ret = crg_udc_build_td(udc_ep_ptr, udc_req_ptr);
+	if (ret) {
+		crg_udc_unmap_request(udc_ep_ptr, udc_req_ptr, 0);
+		kfree(udc_req_ptr->usb_req.buf);
+		udc_req_ptr->usb_req.buf = NULL;
+		crg_udc->status_req_callback_pending = false;
+		goto invalid;
+	}
+	list_add_tail(&udc_req_ptr->queue, &udc_ep_ptr->queue);
+	return true;
+
+invalid:
+	crg_udc_set_ep0_halt(crg_udc);
+	return true;
+}
+
+int crg_udc_prepare_for_setup(struct crg_gadget_dev *crg_udc)
+{
+	struct crg_udc_ep *udc_ep0_ptr;
+	dma_addr_t dqptaddr;
+	u32 cmd_param0;
+	u32 cmd_param1;
+	int ret;
+
+	if (!crg_udc_gadget_ready(crg_udc))
+		return -ESHUTDOWN;
+
+	if (!crg_udc_is_event_rings_empty(crg_udc) ||
+	    crg_udc_ep0_port_change_pending(crg_udc))
+		return -EBUSY;
+
+	udc_ep0_ptr = &crg_udc->udc_ep[0];
+	udc_ep0_ptr->generation++;
+	/* If we reinit ep0 on bus reset, we just make ep0 dequeue pointer
+	 * align with enqueue pointer, all remaining xfer trbs became dumb once
+	 * which will not produce xfer event anymore.
+	 *
+	 * If we considering the opposite solution, we should wait all ep0 xfer
+	 * trbs be completed(with some err complete code)
+	 */
+	if (crg_udc->reinit_ep0_on_bus_reset) {
+		struct crg_uccr __iomem *uccr = crg_udc->uccr;
+		enum crg_ep_state ep0_ep_state;
+		u32 generation;
+		u32 running;
+
+		/* Block requeue from giveback callbacks, then quiesce DMA. */
+		crg_udc->ep0_state = EP0_STATE_ABORTING;
+		/* A HALTED EP0 may still own a queued STALL TRB. */
+		ep0_ep_state = crg_udc_get_ep_state(crg_udc, 0);
+		if (ep0_ep_state != EP_STATE_DISABLED &&
+		    ep0_ep_state != EP_STATE_STOPPED) {
+			ret = crg_udc_issue_command(crg_udc, CRG_CMD_STOP_EP,
+						    BIT(0), 0);
+			if (ret)
+				goto reset_error;
+
+			ret = readl_poll_timeout_atomic(&uccr->ep_running, running,
+							!(running & BIT(0)), 10, 10000);
+			if (ret)
+				goto reset_error;
+		}
+		udc_ep0_ptr->ep_state = EP_STATE_STOPPED;
+		generation = udc_ep0_ptr->generation;
+		crg_udc_ep_nuke(udc_ep0_ptr, -ESHUTDOWN);
+		/* Let port recovery handle any change recorded during giveback. */
+		if (!crg_udc_gadget_ready(crg_udc) ||
+		    generation != udc_ep0_ptr->generation ||
+		    crg_udc_ep0_port_change_pending(crg_udc))
+			return -ECONNRESET;
+
+		/* context related ops */
+		dqptaddr = crg_udc_tran_trb_virt_to_dma(udc_ep0_ptr,
+							udc_ep0_ptr->enq_pt);
+		if (dma_mapping_error(crg_udc->dev, dqptaddr)) {
+			ret = -EIO;
+			goto reset_error;
+		}
+		cmd_param0 =
+			(lower_32_bits(dqptaddr) & CRG_CMD0_0_DQPTRLO_MASK) |
+			FIELD_PREP(CRG_CMD0_0_DCS_MASK, udc_ep0_ptr->pcs);
+		cmd_param1 = upper_32_bits(dqptaddr);
+		ret = crg_udc_issue_command(crg_udc, CRG_CMD_INIT_EP0,
+						cmd_param0, cmd_param1);
+		if (ret)
+			goto reset_error;
+
+		udc_ep0_ptr->deq_pt = udc_ep0_ptr->enq_pt;
+		udc_ep0_ptr->tran_ring_full = false;
+		udc_ep0_ptr->ep_state = EP_STATE_RUNNING;
+		crg_udc->ep0_state = EP0_STATE_IDLE;
+	} else {
+		if (!list_empty(&udc_ep0_ptr->queue)) {
+			dev_err(crg_udc->dev,
+				"remaining ep0 xfer trbs on reset\n");
+			return -EBUSY;
+		}
+	}
+
+	crg_udc_enable_setup(crg_udc);
+
+	return 0;
+
+reset_error:
+	crg_udc->ep0_state = EP0_STATE_ERROR;
+	crg_udc_schedule_endpoint_recovery(crg_udc);
+	return ret;
+}
+
+static void set_address_cmpl(struct crg_gadget_dev *crg_udc)
+{
+	if (crg_udc->device_state == USB_STATE_DEFAULT &&
+	    crg_udc->dev_addr != 0) {
+		crg_udc->device_state = USB_STATE_ADDRESS;
+		usb_gadget_set_state(&crg_udc->gadget, USB_STATE_ADDRESS);
+	} else if (crg_udc->device_state == USB_STATE_ADDRESS) {
+		if (crg_udc->dev_addr == 0) {
+			crg_udc->device_state = USB_STATE_DEFAULT;
+			usb_gadget_set_state(&crg_udc->gadget,
+					     USB_STATE_DEFAULT);
+		}
+
+	}
+}
+
+int crg_udc_set_ep0_halt(struct crg_gadget_dev *crg_udc)
+{
+	struct crg_udc_ep *udc_ep_ptr = &crg_udc->udc_ep[0];
+	enum crg_setup_status setup_status = crg_udc->setup_status;
+	enum crg_ep_state ep_state;
+	int ret;
+
+	ret = crg_udc_ep0_check_state(crg_udc);
+	if (ret)
+		return ret;
+	if (crg_udc->setup_status == WAIT_FOR_SETUP)
+		return -EINVAL;
+
+	ep_state = crg_udc_get_ep_state(crg_udc, udc_ep_ptr->dci);
+	if (ep_state == EP_STATE_HALTED)
+		return 0;
+	if (ep_state != EP_STATE_RUNNING)
+		return -ESHUTDOWN;
+
+	/* STALL terminates the current DATA/STATUS sequence. */
+	crg_udc->setup_status = STATUS_STAGE_XFER;
+
+	ret = crg_udc_build_ep0_status(udc_ep_ptr, true, -EINVAL,
+				       NULL, 0, 1);
+	if (ret == -ESHUTDOWN || ret == -ECONNRESET) {
+		crg_udc->setup_status = setup_status;
+		return ret;
+	}
+	crg_udc->setup_fn_call_back = NULL;
+	if (ret) {
+		/* A failed STALL publication leaves EP0 needing recovery. */
+		crg_udc->ep0_state = EP0_STATE_ERROR;
+		return ret;
+	}
+
+	udc_ep_ptr->ep_state = EP_STATE_HALTED;
+
+	return 0;
+}
+
+static void set_sel_cmpl(struct usb_ep *ep, struct usb_request *req)
+{
+	struct crg_udc_ep *udc_ep = container_of(ep, struct crg_udc_ep, usb_ep);
+	struct crg_gadget_dev *crg_udc = udc_ep->crg_udc;
+	const struct usb_set_sel_req *sel;
+	unsigned long flags;
+	void *buf;
+
+	spin_lock_irqsave(&crg_udc->udc_lock, flags);
+	buf = req->buf;
+	if (buf && !req->status && req->actual >= sizeof(*sel)) {
+		sel = buf;
+		crg_udc->sel_value.u1_sel_value = sel->u1_sel;
+		crg_udc->sel_value.u1_pel_value = sel->u1_pel;
+		crg_udc->sel_value.u2_sel_value = le16_to_cpu(sel->u2_sel);
+		crg_udc->sel_value.u2_pel_value = le16_to_cpu(sel->u2_pel);
+	}
+	req->buf = NULL;
+	crg_udc->status_req_callback_pending = false;
+	spin_unlock_irqrestore(&crg_udc->udc_lock, flags);
+
+	kfree(buf);
+}
+
+static void set_test_mode_cmpl(struct crg_gadget_dev *crg_udc)
+{
+	if (crg_udc->set_tm != 0) {
+		u32 tmp;
+		struct crg_uccr __iomem *uccr = crg_udc->uccr;
+
+		tmp = readl(&uccr->u2portpmsc);
+		FIELD_MODIFY(CRG_U3DC_U2PORTPM_TM_MASK, &tmp, crg_udc->set_tm);
+		writel(tmp, &uccr->u2portpmsc);
+
+		crg_udc->set_tm = 0;
+	}
+}
+
+static void setaddressrequest(struct crg_gadget_dev *crg_udc, u16 value,
+			      u16 index, u16 length)
+{
+	u32 param0;
+
+	if (value > 127 || index || length ||
+	    (crg_udc->device_state != USB_STATE_DEFAULT &&
+	     crg_udc->device_state != USB_STATE_ADDRESS))
+		goto invalid;
+
+	/* SET_ADDRESS(0) is legal in the Default state. */
+	param0 = FIELD_PREP(CRG_CMD2_0_DEV_ADDR_MASK, value);
+	if (crg_udc_issue_command(crg_udc, CRG_CMD_SET_ADDR, param0, 0))
+		goto invalid;
+
+	crg_udc->dev_addr = value;
+	crg_udc->setup_status = STATUS_STAGE_XFER;
+	crg_udc->setup_fn_call_back = set_address_cmpl;
+	crg_udc_submit_ep0_status(crg_udc, -EINPROGRESS, 1);
+	return;
+
+invalid:
+	crg_udc->setup_fn_call_back = NULL;
+	crg_udc_set_ep0_halt(crg_udc);
+}
+
+static bool setfeaturesrequest(struct crg_gadget_dev *crg_udc, u8 request_type,
+			       u8 b_request, u16 value, u16 index, u16 length,
+			       unsigned long *flags)
+{
+	u32 tmp;
+	u32 set_feat = 0;
+	struct crg_uccr __iomem *uccr = crg_udc->uccr;
+
+	if (length || (request_type & USB_DIR_IN))
+		goto set_feature_error;
+
+	/* TEST_MODE is permitted in the Default state; other features aren't. */
+	if (crg_udc->device_state == USB_STATE_DEFAULT &&
+	    !((request_type & USB_RECIP_MASK) == USB_RECIP_DEVICE &&
+	      value == USB_DEVICE_TEST_MODE &&
+	      b_request == USB_REQ_SET_FEATURE))
+		goto set_feature_error;
+
+	set_feat = (b_request == USB_REQ_SET_FEATURE) ? 1 : 0;
+	if ((request_type & (USB_RECIP_MASK | USB_TYPE_MASK)) ==
+	    (USB_RECIP_ENDPOINT | USB_TYPE_STANDARD)) {
+		struct crg_udc_ep *ep0 = &crg_udc->udc_ep[0];
+		u32 ep0_generation = ep0->generation;
+		u32 event_generation = crg_udc->udc_event[0].generation;
+		u8 setup_tag = crg_udc->setup_tag;
+		u32 dci;
+		int ret;
+
+		if (value != USB_ENDPOINT_HALT || crg_udc->device_state != USB_STATE_CONFIGURED)
+			goto set_feature_error;
+
+		if (index & ~(USB_ENDPOINT_NUMBER_MASK | USB_DIR_IN))
+			goto set_feature_error;
+
+		dci = crg_udc_index2dci(index);
+		/* CRG only supports a protocol STALL on the default pipe. */
+		if (dci < 2 || dci >= CRG_NUM_EP_CX ||
+		    crg_udc_get_ep_state(crg_udc, dci) == EP_STATE_DISABLED)
+			goto set_feature_error;
+
+		ret = crg_udc_ep_halt(&crg_udc->udc_ep[dci], set_feat, 0, flags);
+		/* Givebacks may drop udc_lock and replace the control transfer. */
+		if (crg_udc_ep0_check_state(crg_udc) ||
+		    ep0->generation != ep0_generation ||
+		    crg_udc->udc_event[0].generation != event_generation ||
+		    crg_udc->setup_tag != setup_tag ||
+		    crg_udc->setup_status != SETUP_PKT_PROCESS_IN_PROGRESS ||
+		    ep0->ep_state != EP_STATE_RUNNING)
+			return true;
+
+		if (ret)
+			goto set_feature_error;
+	} else if ((request_type & (USB_RECIP_MASK | USB_TYPE_MASK)) ==
+		   (USB_RECIP_DEVICE | USB_TYPE_STANDARD)) {
+		switch (value) {
+		case USB_DEVICE_REMOTE_WAKEUP:
+			/* REMOTE_WAKEUP selector is not used by USB3.0 */
+			if (index ||
+			    crg_udc->device_state < USB_STATE_DEFAULT ||
+			    crg_udc->gadget.speed >= USB_SPEED_SUPER)
+				goto set_feature_error;
+
+			crg_udc->u2_rwe = set_feat;
+			crg_udc->gadget.wakeup_armed = set_feat;
+
+			break;
+		case USB_DEVICE_U1_ENABLE:
+		case USB_DEVICE_U2_ENABLE: {
+			u32 timeout_val;
+
+			if (crg_udc->device_state != USB_STATE_CONFIGURED) {
+				dev_err(crg_udc->dev,
+					"u12 enable fail, usb state=%d\n",
+					crg_udc->device_state);
+				goto set_feature_error;
+			}
+
+			if (index != 0 || crg_udc->gadget.speed < USB_SPEED_SUPER)
+				goto set_feature_error;
+
+			if (set_feat == 1 && crg_udc->u12_forbidden)
+				goto set_feature_error;
+
+			tmp = readl(&uccr->u3portpmsc);
+			if (value == USB_DEVICE_U1_ENABLE) {
+				if (!crg_udc->u12_initiate_forbidden) {
+					tmp &= (~CRG_U3DC_U3PORTPM_U1IEN);
+					tmp |= FIELD_PREP(
+						CRG_U3DC_U3PORTPM_U1IEN,
+						set_feat);
+				}
+				if (!crg_udc->u12_forbidden)
+					timeout_val =
+						set_feat ? CRG_UDC_U1_TIMEOUT_VAL : 0;
+				else
+					timeout_val = 0;
+
+				FIELD_MODIFY(CRG_U3DC_U3PORTPM_U1TMOUT_MASK,
+					     &tmp, timeout_val);
+
+				crg_udc->feature_u1_enable = set_feat;
+			}
+
+			if (value == USB_DEVICE_U2_ENABLE) {
+				if (!crg_udc->u12_initiate_forbidden) {
+					tmp &= (~CRG_U3DC_U3PORTPM_U2IEN);
+					tmp |= FIELD_PREP(
+						CRG_U3DC_U3PORTPM_U2IEN,
+						set_feat);
+				}
+				if (!crg_udc->u12_forbidden)
+					timeout_val =
+						set_feat ? CRG_UDC_U2_TIMEOUT_VAL : 0;
+				else
+					timeout_val = 0;
+
+				FIELD_MODIFY(CRG_U3DC_U3PORTPM_U2TMOUT_MASK,
+					     &tmp, timeout_val);
+
+				crg_udc->feature_u2_enable = set_feat;
+			}
+			writel(tmp, &uccr->u3portpmsc);
+
+			break;
+		}
+		case USB_DEVICE_TEST_MODE: {
+			u32 u_pattern;
+
+			if (b_request != USB_REQ_SET_FEATURE ||
+			    crg_udc->gadget.speed != USB_SPEED_HIGH ||
+			    crg_udc->device_state < USB_STATE_DEFAULT ||
+			    (index & 0xff) || (index >> 8) == 0 ||
+			    (index >> 8) > 6)
+				goto set_feature_error;
+			u_pattern = index >> 8;
+			crg_udc->set_tm = u_pattern;
+			crg_udc->setup_fn_call_back = &set_test_mode_cmpl;
+
+			break;
+		}
+
+		default:
+			goto set_feature_error;
+		}
+
+	} else if ((request_type & (USB_RECIP_MASK | USB_TYPE_MASK)) ==
+		   (USB_RECIP_INTERFACE | USB_TYPE_STANDARD)) {
+		if (crg_udc->device_state != USB_STATE_CONFIGURED ||
+		    crg_udc->gadget.speed < USB_SPEED_SUPER)
+			goto set_feature_error;
+
+		/* Suspend Option */
+		if (value != USB_INTRF_FUNC_SUSPEND)
+			goto set_feature_error;
+
+		/* Both cleared LP/RW bits and either suspend option are valid. */
+		if (index & ~(0xff | USB_INTRF_FUNC_SUSPEND_LP |
+			      USB_INTRF_FUNC_SUSPEND_RW))
+			goto set_feature_error;
+
+		if (index & USB_INTRF_FUNC_SUSPEND_RW)
+			dev_dbg(crg_udc->dev, "Interface En Remote Wakeup\n");
+		else
+			dev_dbg(crg_udc->dev, "Interface Dis RemoteWakeup\n");
+
+		/* Do not need to return status stage here
+		 * Pass to composite gadget driver to process
+		 * the request
+		 */
+		return false;
+	} else {
+		/* Unknown recipient must not receive a successful status stage. */
+		goto set_feature_error;
+	}
+
+	crg_udc->setup_status = STATUS_STAGE_XFER;
+	crg_udc_submit_ep0_status(crg_udc, -EINPROGRESS, 0);
+	return true;
+
+set_feature_error:
+	crg_udc_set_ep0_halt(crg_udc);
+	return true;
+}
+
+static void setselrequest(struct crg_gadget_dev *crg_udc, u16 value, u16 index,
+			  u16 length)
+{
+	struct crg_udc_request *udc_req_ptr = crg_udc->status_req;
+	struct crg_udc_ep *udc_ep_ptr = &crg_udc->udc_ep[0];
+	struct usb_set_sel_req *sel;
+	int ret;
+
+	if (!udc_req_ptr || crg_udc->status_req_callback_pending ||
+	    !list_empty(&udc_req_ptr->queue) ||
+	    crg_udc->device_state == USB_STATE_DEFAULT || value || index ||
+	    length != sizeof(struct usb_set_sel_req)) {
+		crg_udc_set_ep0_halt(crg_udc);
+		return;
+	}
+
+	kfree(udc_req_ptr->usb_req.buf);
+
+	udc_req_ptr->usb_req.buf = kzalloc_obj(*sel, GFP_ATOMIC);
+	if (!udc_req_ptr->usb_req.buf) {
+		crg_udc_set_ep0_halt(crg_udc);
+		return;
+	}
+
+	sel = udc_req_ptr->usb_req.buf;
+	udc_req_ptr->usb_req.length = sizeof(*sel);
+	udc_req_ptr->usb_req.status = -EINPROGRESS;
+	udc_req_ptr->usb_req.actual = 0;
+	udc_req_ptr->usb_req.complete = set_sel_cmpl;
+	crg_udc->status_req_callback_pending = true;
+	ret = crg_udc_bounce_map_request(udc_ep_ptr, udc_req_ptr,
+					 DMA_FROM_DEVICE, GFP_ATOMIC);
+	if (ret) {
+		kfree(udc_req_ptr->usb_req.buf);
+		udc_req_ptr->usb_req.buf = NULL;
+		crg_udc->status_req_callback_pending = false;
+		crg_udc_set_ep0_halt(crg_udc);
+		return;
+	}
+
+	crg_udc->setup_status = DATA_STAGE_RECV;
+
+	ret = crg_udc_build_td(udc_ep_ptr, udc_req_ptr);
+	if (ret) {
+		crg_udc_unmap_request(udc_ep_ptr, udc_req_ptr, 0);
+		kfree(udc_req_ptr->usb_req.buf);
+		udc_req_ptr->usb_req.buf = NULL;
+		crg_udc->status_req_callback_pending = false;
+		crg_udc_set_ep0_halt(crg_udc);
+		return;
+	}
+	list_add_tail(&udc_req_ptr->queue, &udc_ep_ptr->queue);
+}
+
+int crg_udc_update_ep0_maxpacketsize(struct crg_gadget_dev *crg_udc)
+{
+	u16 maxpacketsize = 0;
+	struct crg_udc_ep *udc_ep0 = &crg_udc->udc_ep[0];
+	u32 param0;
+
+	if (crg_udc->gadget.speed >= USB_SPEED_SUPER)
+		maxpacketsize = 512;
+	else
+		maxpacketsize = 64;
+
+	param0 = FIELD_PREP(CRG_CMD1_0_MPS_MASK, maxpacketsize);
+	if (crg_udc_issue_command(crg_udc, CRG_CMD_UPDATE_EP0_CFG, param0, 0))
+		return -EIO;
+
+	crg_udc->ep0_desc.wMaxPacketSize = cpu_to_le16(maxpacketsize);
+	udc_ep0->usb_ep.maxpacket = maxpacketsize;
+
+	return 0;
+}
+
+void crg_udc_handle_setup_pkt(struct crg_gadget_dev *crg_udc,
+			      struct usb_ctrlrequest *setup_pkt, u8 setup_tag,
+			      unsigned long *flags)
+{
+	u16 w_value = le16_to_cpu(setup_pkt->wValue);
+	u16 w_index = le16_to_cpu(setup_pkt->wIndex);
+	u16 w_length = le16_to_cpu(setup_pkt->wLength);
+	struct usb_gadget_driver *driver;
+	u32 ep0_generation, event_generation;
+	u8 active_setup_tag;
+	int setup_ret;
+	u32 tmp;
+
+	if (!crg_udc_gadget_ready(crg_udc) ||
+	    crg_udc->device_state == USB_STATE_RECONNECTING ||
+	    crg_udc->bus_reset_pending || crg_udc_ep0_port_change_pending(crg_udc) ||
+	    crg_udc->reset_callback_active || crg_udc->gadget_callbacks_active ||
+	    crg_udc->udc_ep[0].ep_state != EP_STATE_RUNNING ||
+	    crg_udc->ep0_state != EP0_STATE_IDLE)
+		return;
+
+	trace_crg_udc_ctrl_req(setup_pkt);
+
+	/* New SETUP supersedes any mapping of the previous transaction. */
+	crg_udc->udc_ep[0].generation++;
+	/* EP0 come backs to running when new setup packet comes */
+	crg_udc->udc_ep[0].ep_state = EP_STATE_RUNNING;
+
+	crg_udc->setup_tag = setup_tag;
+	crg_udc->setup_status = SETUP_PKT_PROCESS_IN_PROGRESS;
+	crg_udc->setup_fn_call_back = NULL;
+
+	if ((setup_pkt->bRequestType & USB_TYPE_MASK) == USB_TYPE_STANDARD) {
+		switch (setup_pkt->bRequest) {
+		case USB_REQ_GET_STATUS:
+			if (setup_pkt->bRequestType !=
+				    (USB_DIR_IN | USB_RECIP_DEVICE |
+				     USB_TYPE_STANDARD) &&
+			    setup_pkt->bRequestType !=
+				    (USB_DIR_IN | USB_RECIP_INTERFACE |
+				     USB_TYPE_STANDARD) &&
+			    setup_pkt->bRequestType !=
+				    (USB_DIR_IN | USB_RECIP_ENDPOINT |
+				     USB_TYPE_STANDARD)) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+
+			if (getstatusrequest(crg_udc, setup_pkt->bRequestType,
+					     w_value, w_index, w_length))
+				return;
+			break;
+		case USB_REQ_SET_ADDRESS:
+			if (setup_pkt->bRequestType !=
+			    (USB_DIR_OUT | USB_RECIP_DEVICE |
+			     USB_TYPE_STANDARD)) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+
+			setaddressrequest(crg_udc, w_value, w_index, w_length);
+			return;
+		case USB_REQ_SET_SEL:
+			if (setup_pkt->bRequestType !=
+			    (USB_DIR_OUT | USB_RECIP_DEVICE |
+			     USB_TYPE_STANDARD)) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+			crg_udc->setup_status = DATA_STAGE_RECV;
+			setselrequest(crg_udc, w_value, w_index, w_length);
+			return;
+		case USB_REQ_SET_ISOCH_DELAY:
+			if (setup_pkt->bRequestType !=
+				    (USB_DIR_OUT | USB_RECIP_DEVICE |
+				     USB_TYPE_STANDARD) ||
+			    w_index || w_length ||
+			    w_value >
+				    FIELD_MAX(
+					    CRG_U3DC_PTMCTRL_ISOCH_DELAY_MASK)) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+
+			tmp = readl(&crg_udc->uccr->ptmctrl);
+			FIELD_MODIFY(CRG_U3DC_PTMCTRL_ISOCH_DELAY_MASK, &tmp,
+				     w_value);
+			writel(tmp, &crg_udc->uccr->ptmctrl);
+			crg_udc->setup_status = STATUS_STAGE_XFER;
+			crg_udc_submit_ep0_status(crg_udc, -EINPROGRESS, 0);
+			return;
+
+		case USB_REQ_CLEAR_FEATURE:
+		case USB_REQ_SET_FEATURE:
+			/* Need composite gadget driver
+			 * to process the function remote wakeup request
+			 */
+			if (setfeaturesrequest(crg_udc, setup_pkt->bRequestType,
+					       setup_pkt->bRequest, w_value,
+					       w_index, w_length, flags)) {
+				/* Get here if request has been processed.*/
+				return;
+			}
+			break;
+		case USB_REQ_SET_CONFIGURATION:
+			if (setup_pkt->bRequestType !=
+				    (USB_DIR_OUT | USB_RECIP_DEVICE |
+				     USB_TYPE_STANDARD) ||
+			    w_length || w_value > 0xff) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+			/* In theory we need to clear RUN bit before
+			 * status stage of deconfig request sent.
+			 * But seeing problem if we do it before all the
+			 * endpoints belonging to the configuration
+			 * disabled.
+			 */
+			if (crg_udc->device_state <= USB_STATE_DEFAULT) {
+				crg_udc_set_ep0_halt(crg_udc);
+				return;
+			}
+
+			break;
+		default:
+			dev_dbg(crg_udc->dev,
+				"USB_REQ default bRequest=%d, bRequestType=%d\n",
+				setup_pkt->bRequest, setup_pkt->bRequestType);
+		}
+	}
+
+	if (w_length) {
+		/* data phase from gadget like GET_CONFIGURATION
+		 * call the setup routine of gadget driver.
+		 * remember the request direction.
+		 */
+		crg_udc->setup_status = (setup_pkt->bRequestType & USB_DIR_IN) ?
+						DATA_STAGE_XFER :
+						DATA_STAGE_RECV;
+	}
+	/* The callback drops udc_lock; a newer SETUP or reset can supersede us. */
+	ep0_generation = crg_udc->udc_ep[0].generation;
+	event_generation = crg_udc->udc_event[0].generation;
+	active_setup_tag = crg_udc->setup_tag;
+	driver = crg_udc->async_callbacks ? crg_udc->gadget_driver : NULL;
+	crg_udc_callback_enter(crg_udc);
+	spin_unlock_irqrestore(&crg_udc->udc_lock, *flags);
+
+	if (!driver || !READ_ONCE(crg_udc->async_callbacks) ||
+	    READ_ONCE(crg_udc->gadget_driver) != driver)
+		setup_ret = -ESHUTDOWN;
+	else
+		setup_ret = driver->setup(&crg_udc->gadget, setup_pkt);
+
+	spin_lock_irqsave(&crg_udc->udc_lock, *flags);
+	crg_udc_callback_exit(crg_udc);
+	/* Never STALL or update device state for an obsolete SETUP. */
+	if (!crg_udc_gadget_ready(crg_udc) ||
+	    crg_udc->bus_reset_pending || crg_udc_ep0_port_change_pending(crg_udc) ||
+	    crg_udc->device_state == USB_STATE_RECONNECTING ||
+	    !driver || crg_udc->gadget_driver != driver ||
+	    crg_udc->udc_ep[0].generation != ep0_generation ||
+	    crg_udc->udc_event[0].generation != event_generation ||
+	    crg_udc->setup_tag != active_setup_tag ||
+	    crg_udc->ep0_state != EP0_STATE_IDLE ||
+	    crg_udc->udc_ep[0].ep_state != EP_STATE_RUNNING)
+		return;
+
+	if (setup_ret < 0) {
+		crg_udc_set_ep0_halt(crg_udc);
+		return;
+	}
+
+	if (setup_pkt->bRequest == USB_REQ_SET_CONFIGURATION &&
+	    (setup_pkt->bRequestType & (USB_TYPE_MASK | USB_RECIP_MASK)) ==
+		    (USB_TYPE_STANDARD | USB_RECIP_DEVICE)) {
+		if (w_value) {
+			crg_udc->device_state = USB_STATE_CONFIGURED;
+			usb_gadget_set_state(&crg_udc->gadget,
+					     USB_STATE_CONFIGURED);
+		} else {
+			crg_udc_clear_portpm(crg_udc);
+			crg_udc->device_state = USB_STATE_ADDRESS;
+			usb_gadget_set_state(&crg_udc->gadget,
+					     USB_STATE_ADDRESS);
+		}
+	}
+}
+
+int crg_udc_init_ep0(struct crg_gadget_dev *crg_udc)
+{
+	struct crg_udc_ep *udc_ep_ptr = &crg_udc->udc_ep[0];
+	u32 cmd_param0;
+	u32 cmd_param1;
+
+	if (!udc_ep_ptr->tran_ring_info.cpu_addr)
+		return -ENOMEM;
+
+	udc_ep_ptr->generation++;
+	udc_ep_ptr->first_trb = udc_ep_ptr->tran_ring_info.cpu_addr;
+	udc_ep_ptr->last_trb = udc_ep_ptr->first_trb +
+			       CRG_UDC_CONTROL_EP_TD_RING_SIZE - 1;
+	memset(udc_ep_ptr->first_trb, 0, udc_ep_ptr->tran_ring_info.len);
+	/* Ensure that transfer ring is updated */
+	dma_wmb();
+	udc_ep_ptr->enq_pt = udc_ep_ptr->first_trb;
+	udc_ep_ptr->deq_pt = udc_ep_ptr->first_trb;
+	udc_ep_ptr->pcs = 1;
+	udc_ep_ptr->tran_ring_full = false;
+
+	crg_udc_setup_link_trb(udc_ep_ptr->last_trb, true,
+			       udc_ep_ptr->tran_ring_info.dma_addr);
+
+	/* context related ops */
+	cmd_param0 = (lower_32_bits(udc_ep_ptr->tran_ring_info.dma_addr) &
+		      CRG_CMD0_0_DQPTRLO_MASK) |
+		     FIELD_PREP(CRG_CMD0_0_DCS_MASK, udc_ep_ptr->pcs);
+	cmd_param1 = upper_32_bits(udc_ep_ptr->tran_ring_info.dma_addr);
+
+	if (crg_udc_issue_command(crg_udc, CRG_CMD_INIT_EP0, cmd_param0,
+				  cmd_param1))
+		return -EIO;
+
+	udc_ep_ptr->desc = &crg_udc->ep0_desc;
+	udc_ep_ptr->ep_state = EP_STATE_RUNNING;
+	udc_ep_ptr->pcs = 1;
+
+	return 0;
+}
+
+int crg_udc_queue_ctrl(struct crg_udc_ep *udc_ep_ptr,
+		       struct crg_udc_request *udc_req_ptr,
+		       u32 num_of_trbs_needed)
+{
+	struct crg_gadget_dev *crg_udc = udc_ep_ptr->crg_udc;
+	enum crg_ep_state ep_state;
+	struct crg_transfer_trb *enq_pt = udc_ep_ptr->enq_pt;
+	struct crg_transfer_trb *dq_pt = udc_ep_ptr->deq_pt;
+	struct usb_request *usb_req = &udc_req_ptr->usb_req;
+	struct crg_transfer_trb *p_trb;
+	u32 transfer_length;
+	bool ioc;
+	bool azp;
+	int ret;
+	u8 dir;
+	u8 setup_tag = crg_udc->setup_tag;
+
+	/* A new SETUP aborts the previous EP0 transaction. The completion
+	 * callback of the aborted request is allowed to run, but it must not
+	 * requeue the old request before the new SETUP has been handed to the
+	 * gadget driver.
+	 */
+	ret = crg_udc_ep0_check_state(crg_udc);
+	if (ret)
+		return ret;
+	if (crg_udc->setup_status != DATA_STAGE_XFER &&
+	    crg_udc->setup_status != DATA_STAGE_RECV)
+		return -EINVAL;
+	dir = crg_udc->setup_status == DATA_STAGE_RECV;
+
+	ep_state = crg_udc_get_ep_state(crg_udc, 0);
+	/* Need to queue the request even ep is paused or halted */
+	if (ep_state != EP_STATE_RUNNING) {
+		dev_dbg(crg_udc->dev, "EP State = 0x%x\n", ep_state);
+		return -EINVAL;
+	}
+	if (list_empty(&udc_ep_ptr->queue)) {
+		/* For control endpoint, we can handle one setup request at a
+		 * time. so if there are TD pending in the transfer ring.
+		 * wait for the sequence number error event. Then put the new
+		 * request to transfer ring
+		 */
+		if (enq_pt == dq_pt && !udc_ep_ptr->tran_ring_full) {
+			u32 i, td_done = 0;
+			bool need_zlp = false;
+			struct crg_udc_bounce *bounce = udc_req_ptr->bounce;
+			dma_addr_t trb_dma = bounce ? bounce->dma : 0;
+			u64 remaining = usb_req->length;
+			/* Transfer ring is empty
+			 * setup data stage TRBs
+			 */
+			udc_req_ptr->first_trb = udc_ep_ptr->enq_pt;
+			if (!udc_ep_ptr->usb_ep.maxpacket)
+				return -EINVAL;
+			if (udc_req_ptr->usb_req.zero == 1 &&
+			    udc_req_ptr->usb_req.length != 0 &&
+			    ((udc_req_ptr->usb_req.length %
+			      udc_ep_ptr->usb_ep.maxpacket) == 0))
+				need_zlp = true; /* zero length packet */
+			if (num_of_trbs_needed > 32)
+				return -EMSGSIZE;
+
+			if (num_of_trbs_needed >
+			    crg_udc_room_on_ring(
+				    crg_udc, CRG_UDC_CONTROL_EP_TD_RING_SIZE,
+				    udc_ep_ptr->first_trb, enq_pt, dq_pt))
+				return -ENOSPC;
+
+			u8 original_pcs = udc_ep_ptr->pcs;
+
+			for (i = 0; i < num_of_trbs_needed; i++) {
+				p_trb = enq_pt;
+				transfer_length = crg_udc_trb_chunk_len(
+					trb_dma, remaining);
+				ioc = (i == num_of_trbs_needed - 1);
+				azp = ioc && need_zlp;
+				td_done += transfer_length;
+				crg_udc_setup_datastage_trb(
+					p_trb, trb_dma,
+					i == 0 ? (original_pcs ^ 1) :
+						 udc_ep_ptr->pcs,
+					transfer_length,
+					crg_udc_td_size(usb_req->length, td_done,
+						udc_ep_ptr->usb_ep.maxpacket, ioc),
+					ioc,
+					!ioc, azp, dir, setup_tag);
+				udc_req_ptr->all_trbs_queued = 1;
+				trb_dma += transfer_length;
+				remaining -= transfer_length;
+				enq_pt++;
+				if (FIELD_GET(TRB_TYPE_MASK,
+					      le32_to_cpu(enq_pt->dw3)) ==
+				    TRB_TYPE_LINK) {
+					if (FIELD_GET(
+						    TRB_LINK_TOGGLE_CYCLE_MASK,
+						    le32_to_cpu(enq_pt->dw3))) {
+						dma_wmb();
+						le32p_replace_bits(
+							&enq_pt->dw3,
+							udc_ep_ptr->pcs,
+							TRB_CYCLE_BIT_MASK);
+						udc_ep_ptr->pcs ^= 0x1;
+					}
+					enq_pt = udc_ep_ptr->first_trb;
+				}
+			}
+			dma_wmb();
+			le32p_replace_bits(&udc_req_ptr->first_trb->dw3,
+					   original_pcs, TRB_CYCLE_BIT_MASK);
+			udc_ep_ptr->enq_pt = enq_pt;
+			crg_udc_knock_doorbell(crg_udc, 0);
+			if (udc_ep_ptr->enq_pt == udc_ep_ptr->first_trb)
+				udc_req_ptr->last_trb =
+					udc_ep_ptr->last_trb - 1;
+			else
+				udc_req_ptr->last_trb = udc_ep_ptr->enq_pt - 1;
+		} else {
+			/* The SETUP handler normally flushes stale control TRBs.
+			 * Do not accept an unscheduled request if EP0 is still busy:
+			 * SETUP_TAG_MISMATCH events are intentionally ignored.
+			 */
+			dev_err(crg_udc->dev,
+				"ep0 ring not idle on new setup\n");
+			return -EBUSY;
+		}
+	} else {
+		dev_err(crg_udc->dev, "udc_ep_ptr->queue not empty\n");
+		/* New setup packet came
+		 * Drop this request.
+		 */
+		return -EINVAL;
+	}
+	return 0;
+}

-- 
2.34.1

