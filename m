Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798122237;
	b=Z2fQtc0+FIXBsFdQ436Jp6xiK/Cc8sMlezk0bPmQiN8EZOMsntor9QGarVkVRek6h3MH
	 mPBTgOvYk+gXqKVLu0RdMMg1AhoE0Lup98+qTbl+8DqfS3j2yU+roaJHE3+BijiS+dwY0
	 N9OzS9Rtetwr2ayW8HuSPJ5nZ2/dzYZxPqeFL9aN0ZGeAdgOJtAQvL/B2Nv0O0byCwkKO
	 E3sgn8OU3Qeb9HUmKMAhxqRihbRnWQ1rz5SGTifFZaUeXeWjczLHYCoaEVnI/0U8W5Kl3
	 VNVGRDEq39r7M7M3+0VE6oJhq/l1LRA+gLWD6D0BFuNQAhAp0MqwSSdgZzXHIODaU8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122237;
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
	bh=5GorDQL8bvO5Pl9Ksfj81d7kEOPK/fuhH3fj5Zpbl/Q=;
	b=Fz5PeRvN2l2SpxlQXTCucePFMjwXf53UXerPZPZEyagtWaLwJbAL8hbRBXNvmu32imJx
	 sY2F+V+4k7LGyCJfsk4QtHOjKqhfdlO0fjE3Ng90WCRLvcpeKRRR8gAVVq20fkH2Au9xc
	 aYSHhLo4PFGM1BpCxCMlm/h2Nq0ORoK4mMvmjHDg/GjoJ6Bg2OaYvyhoX4atDJCL5KxXp
	 Y8v7O12jk7I2FPvwt1zTsjnNAISzX4/cfI2LzDqclvu5GvwznDi6U7K7BlJnoEv+qs7D7
	 utU4Cj5ADBDSh61mfVsuuJP+e5xo3zYCUKMOy4MGEmKRrG+980JrdNQLLy2vJX3PBxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=idZPo0Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.120
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11023120.outbound.protection.outlook.com [40.107.201.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5FF606A31A;
	Thu, 24 Dec 2026 14:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=idZPo0Ve
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTKAP3U41CLHgEUkhKuCCcB0o8j+PKSWCCGz07qWesL1LsmdEQRI6j0Lne2Wut7/jlgO+4wy5zLame+nj/Lqo3nFzrIzWM1YTGHSiZCsATS3MufEPTAiaWM4BovpsnkGa9VVErNpbcBpzT0EgzgOr1V/1zk5p6PpII41QW7OEwPzC2INOvhLr/8ekT6pTlNl67+51FPaRMdUv3XSMoBOu2M/ZOdE34872NieIJXekBlvBY5yhqyveNbFCNArB1EQrCNwivxIyo6uAcC1Zemyyi8prlB8KaL1m63ppcFLcqpU/SNN9fNdYodE5TJ2yay4oD0lGiwHZ+xuSJI45pyeeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5GorDQL8bvO5Pl9Ksfj81d7kEOPK/fuhH3fj5Zpbl/Q=;
 b=ylhNLKjgK3p7r3xnZ8tRNh2PQtqI9q3H3gPCCqikxCxxUJLFdswmp1JH2eiaZQX58U3mP99kjZaRNtDPmjvnpUYg/rjrg9diycBrWloCUoC0WnDt3BUbx0qSGxQXJNbZpKdexT8GhJjIdRpgxgZ3FSwHnSa9ptbp0s6K1B+SjlcDwew0lIDCKalVQrZo5JHSGKgeqC+LFLFWfA5/jx/JsS+g8hmF3zhWTMkHgaRVJDev1NkkH9MD8WJYlgSMWHpnIt8m0o+rGFmfX6f8cfNS7ugOD9bvxCxdu1QkMjYJfEIfPsGCeb+BwPecTUaj44I57jk7jJW3OKVrDbKWdcYhww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=axiado.com smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5GorDQL8bvO5Pl9Ksfj81d7kEOPK/fuhH3fj5Zpbl/Q=;
 b=idZPo0VeElfnv++HGyQXEUxBnZDgJzcik0G4iHVz6faejpx0M/F+98pjvq82H37V7/XXxANDHXKvqBP+ovoCkxWTWnti5YhFB1WOSe8JQrIMkBKRbHmxQuem5AEnjyz95TYxSnxIOBljQzfQxmtmcyO/Kr+uSYz81E4btzA2YKH8rCA6ptUv4zVolQQ3UrlN0huQdkda0oYzOIUom7mySF3dMBaxm/1mBd54BbX+Nx/RjU8DPQHHCU8J/URnMi3Ku97OsiDNd8s/nequDYTyuRzaihC67UB3GERCLvIUr9yE0nLT2hl/glvfcLU5TeO3V9hlZElzoBEZb3DhKPcIHQ==
Received: from CH2PR12CA0026.namprd12.prod.outlook.com (2603:10b6:610:57::36)
 by LV8PR18MB5986.namprd18.prod.outlook.com (2603:10b6:408:220::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 14:23:52 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::98) by CH2PR12CA0026.outlook.office365.com
 (2603:10b6:610:57::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 14:23:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 14:23:52 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTP id 98F2040BFE05;
	Thu, 24 Dec 2026 06:23:51 -0800 (PST)
From: Petar Stepanovic <pstepanovic@axiado.com>
Date: Thu, 24 Dec 2026 06:23:48 -0800
Subject: [PATCH v9 3/6] usb: gadget: udc: crg: Add ring and transfer
 management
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
Message-Id: <20261224-axiado-ax3000-usb-device-controller-v9-3-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798122230; l=21899;
 i=pstepanovic@axiado.com; s=20250916; h=from:subject:message-id;
 bh=n4LTQ8KlEVxN5H7Q0I859FL5EYPRS3ZhnRAE1C6Bcik=;
 b=EZQyr9QdcVc7HKOU+jpvcerdQzhgjhoJGJi56r+0Fu4nYKwW2e95ZccuhPmT3mQu5j+bzQgF1
 1HTsKF+OY1ZAaot+y4Kp2HTcWwIIgEBu9kwKqeZhVBcNDJ27XeLKJ84
X-Developer-Key: i=pstepanovic@axiado.com; a=ed25519;
 pk=70f1UJOGT9U11ZK6o+ENXtv0I5wBE3e+Y9YWODzRsdI=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|LV8PR18MB5986:EE_
X-MS-Office365-Filtering-Correlation-Id: feb43676-782b-42dc-5f2e-08df61c98910
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|261223233116899003|376014|7416014|36860700016|34020700016|23010399003|1800799024|56012099006|5023799004|6133799003|21046099003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009221227099003|261009223027099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MoI+EbKz20LCyOHlx7amb6VUOU6igZEgOlSbQfNk2HdKrdaERqA5p81dgTJ9Xjij0u9/sva6AMBHoP0nkKN1BZE3PL/r8O9T8k+ZXROe3yudC28ixh1jK/dUDd+DCKcL9GlHUrR28+x57Z9N3ASVdQGtKHY6nmUcO2w+UdkswnXlbJ8F9NJb87AhzSkzsrocvsPJG7kzH9aWaOe8s6cQWznk/ilyaQZasmgBAG+yXuLdog5osHHcxICIuahzX/R0teMiBly0f+r8YGh2V30uhCYft+OGUcBJluQCDAuFtSVRIA+2CWeDkFDKfum0oorlz3A2QpVN6jcQdTxlZCY1bNc8jtQCdJa8S+MIO7IRr8MRopj4cGgDlFNBpgFvXZRavNV9SoGREYYtIXTV2fRmsNz/RYRjoGyft4q49SYYviuMmTtW+dTJckCsIswJx6McQR10zjoOp92vMEjuCrGkwWdJ08o3SThXNpn5+xjRKOi+ZlVkqq0DAblhRZUirTbzng20Wiw6PPLa8av4P+9ofb7gbbVK48ncUBjGvsfASGDUthnf4+dLl9/fv+KqN4Ut8dTMDgslNnwFo2s9Ki4EivpEhco/1jVr2wdkenikf9YCr2z5YmrNQt46xrTFzRZmN3RwBk3lJMj09Mef1OPmwAirRRgZ7Lae3OKnhGKbzormv+hiGJRbZZI0Kb4S190Aoqo2EY+9STPBbb4G1vipjw==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(261223233116899003)(376014)(7416014)(36860700016)(34020700016)(23010399003)(1800799024)(56012099006)(5023799004)(6133799003)(21046099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009223027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DJbQMbiKoEPv0nku5ywg6kWBTnmEzamL/jofJuUS/wIUsZfgM+qdCgkUuD9LC51lzfnpvI0bNFeRuUuiF4HXDOjbUVxFuMplgNSKasEp/d16nx7t99Iz2QE3lb34N+jckFvx0aqXk3ZkrHwm0o3j+vXJDaDfjRwI49t/T+B127fQHnnf0VmhQAu+atZNhTEepNnKpL9vzOtBYvcz1Kz4Q3b65XOE/fYbixDSknwE854IjIvmuDmpoqAPxaIVhg1l7M3L4S28mfXN9AE8rk0zqv0cyVa1Yup5oJO+vILD25NPJMOkPc4YGUAV0VCJbBqlN+7ohM/LQfvbbFjnPFRDsZVWOBfz1ilA2EltrhqEP00erLZHsWhbEU3nbDZDxv7ORBo3wAXHeCkHblLnG3hTPDedcuShAgp1K5t+47TVav5O+fIPjUWlX+XyqoudhLls
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:23:52.4389
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: feb43676-782b-42dc-5f2e-08df61c98910
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR18MB5986

This patch introduces the memory management and ring buffer logic
(TRBs and event rings) required by the Axiado AX3000/AX3005 UDC.

Co-developed-by: Krutik Shah <krutikshah@axiado.com>
Signed-off-by: Krutik Shah <krutikshah@axiado.com>
Co-developed-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Signed-off-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Co-developed-by: Tzu-Hao Wei <twei@axiado.com>
Signed-off-by: Tzu-Hao Wei <twei@axiado.com>
Signed-off-by: Petar Stepanovic <pstepanovic@axiado.com>
---
 drivers/usb/gadget/udc/crg/crg-udc-ring.c | 664 ++++++++++++++++++++++++++++++
 1 file changed, 664 insertions(+)

diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ring.c b/drivers/usb/gadget/udc/crg/crg-udc-ring.c
new file mode 100644
index 000000000000..64468d372df3
--- /dev/null
+++ b/drivers/usb/gadget/udc/crg/crg-udc-ring.c
@@ -0,0 +1,664 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Axiado AX3000/AX3005 USB Device Controller driver.
+ *
+ * Copyright (c) 2019 Corigine Inc.
+ * Copyright (c) 2021-2026 Axiado Corporation.
+ */
+#include <linux/sched.h>
+#include <linux/scatterlist.h>
+
+#include "crg-udc.h"
+
+void crg_udc_advance_dequeue_pt(struct crg_udc_ep *udc_ep)
+{
+	struct crg_udc_request *udc_req;
+
+	/* The completed request remains at the queue head until giveback. */
+	if (!list_empty(&udc_ep->queue)) {
+		udc_req = list_first_entry(&udc_ep->queue,
+					   struct crg_udc_request, queue);
+		if (!list_is_last(&udc_req->queue, &udc_ep->queue)) {
+			udc_req = list_next_entry(udc_req, queue);
+			if (udc_req->first_trb) {
+				udc_ep->deq_pt = udc_req->first_trb;
+				return;
+			}
+		}
+	}
+
+	udc_ep->deq_pt = udc_ep->enq_pt;
+}
+
+unsigned int crg_udc_count_trbs_linear(dma_addr_t addr, u64 len)
+{
+	unsigned int num_trbs = 0;
+
+	while (len) {
+		u32 chunk = crg_udc_trb_chunk_len(addr, len);
+
+		if (!chunk)
+			return 0;
+		num_trbs++;
+		addr += chunk;
+		len -= chunk;
+	}
+
+	return num_trbs;
+}
+
+unsigned int crg_udc_count_trbs_sg(struct crg_udc_request *udc_req)
+{
+	struct scatterlist *sg;
+	u64 remaining = udc_req->usb_req.length;
+	unsigned int i;
+	unsigned int num_trbs = 0;
+
+	for_each_sgtable_dma_sg(&udc_req->bounce->sgt, sg, i) {
+		u64 len = min_t(u64, sg_dma_len(sg), remaining);
+		unsigned int count;
+
+		if (!remaining)
+			break;
+		if (!len)
+			continue;
+		count = crg_udc_count_trbs_linear(sg_dma_address(sg), len);
+		if (!count)
+			return 0;
+		num_trbs += count;
+		remaining -= len;
+	}
+
+	return remaining ? 0 : num_trbs;
+}
+
+static dma_addr_t event_trb_virt_to_dma(struct crg_udc_event *udc_event,
+					struct crg_event_trb *event)
+{
+	if (!udc_event || !event)
+		return DMA_MAPPING_ERROR;
+
+	if ((void *)event < udc_event->event_ring.cpu_addr ||
+	    (void *)event >=
+		    udc_event->event_ring.cpu_addr + udc_event->event_ring.len)
+		return DMA_MAPPING_ERROR;
+
+	return udc_event->event_ring.dma_addr +
+	       ((void *)event - udc_event->event_ring.cpu_addr);
+}
+
+int crg_udc_init_event_ring(struct crg_gadget_dev *crg_udc, int index)
+{
+	struct crg_uicr __iomem *uicr = crg_udc->uicr[index];
+	struct crg_udc_event *udc_event = &crg_udc->udc_event[index];
+	struct crg_erst *erst;
+	bool erst_allocated = !udc_event->erst.cpu_addr;
+	u32 buff_length;
+	int ret;
+
+	buff_length = CRG_ERST_SIZE * sizeof(struct crg_erst);
+	ret = crg_udc_get_buffer(crg_udc->dev, &udc_event->erst, buff_length);
+	if (ret)
+		return ret;
+	erst = udc_event->erst.cpu_addr;
+
+	buff_length = CRG_EVENT_RING_SIZE * sizeof(struct crg_event_trb);
+	ret = crg_udc_get_buffer(crg_udc->dev, &udc_event->event_ring, buff_length);
+	if (ret)
+		goto err_free_erst;
+
+	/* Invalidate event handlers which dropped udc_lock during reset. */
+	udc_event->generation++;
+	udc_event->dequeued = 0;
+	udc_event->evt_dq_pt = udc_event->event_ring.cpu_addr;
+
+	udc_event->evt_seg0_last_trb =
+		(struct crg_event_trb *)(udc_event->event_ring.cpu_addr) +
+		(CRG_EVENT_RING_SIZE - 1);
+
+	udc_event->ccs = 1;
+
+	erst->seg_addr_lo =
+		cpu_to_le32(lower_32_bits(udc_event->event_ring.dma_addr));
+	erst->seg_addr_hi =
+		cpu_to_le32(upper_32_bits(udc_event->event_ring.dma_addr));
+	erst->seg_size = cpu_to_le32(CRG_EVENT_RING_SIZE);
+	erst->rsvd = cpu_to_le32(0);
+	/* Ensure that event ring is updated */
+	dma_wmb();
+	/* clear the event ring, to avoid hw unexpected ops
+	 * because of dirty data
+	 */
+	memset(udc_event->event_ring.cpu_addr, 0, buff_length);
+
+	/* Ensure the ERST and cleared event ring are visible to hardware. */
+	dma_wmb();
+
+	crg_udc->hw_dma_armed = true;
+	/*
+	 * Program ERSTSZ and ERDP before ERSTBA, which initializes the
+	 * event ring producer state machine.
+	 */
+	writel(CRG_ERST_SIZE, &uicr->erstsz);
+	writel(lower_32_bits(udc_event->event_ring.dma_addr) |
+		       CRG_U3DC_ERDPLO_EHB,
+	       &uicr->erdplo);
+	writel(upper_32_bits(udc_event->event_ring.dma_addr), &uicr->erdphi);
+	writel(lower_32_bits(udc_event->erst.dma_addr), &uicr->erstbalo);
+	writel(upper_32_bits(udc_event->erst.dma_addr), &uicr->erstbahi);
+
+	/* Interrupt moderation: 4000 * 250ns = 1ms */
+	writel(4000, &uicr->imod);
+	/* Acknowledge EINT before clearing IP even during ring setup. */
+	writel(CRG_U3DC_STATUS_EINT, &crg_udc->uccr->status);
+	writel((CRG_U3DC_IMAN_INT_EN | CRG_U3DC_IMAN_INT_PEND), &uicr->iman);
+	return 0;
+
+err_free_erst:
+	/* Only free what this call allocated; a pre-existing erst is owned
+	 * by an earlier successful init and released by crg_udc_free_resources().
+	 */
+	if (erst_allocated)
+		crg_udc_put_buffer(crg_udc->dev, &udc_event->erst);
+	return ret;
+}
+
+static bool crg_udc_event_owned(const struct crg_event_trb *event, u8 ccs)
+{
+	return event && FIELD_GET(EVE_TRB_CYCLE_BIT_MASK,
+				  le32_to_cpu(READ_ONCE(event->dw3))) == ccs;
+}
+
+bool crg_udc_is_event_rings_empty(struct crg_gadget_dev *crg_udc)
+{
+	int i;
+
+	for (i = 0; i < CRG_RING_NUM; i++) {
+		struct crg_udc_event *event = &crg_udc->udc_event[i];
+
+		if (crg_udc_event_owned(event->evt_dq_pt, event->ccs))
+			return false;
+	}
+	return true;
+}
+
+/* Snapshot the events visible to software while udc_lock is held. */
+u32 crg_udc_pending_event_count(struct crg_udc_event *udc_event)
+{
+	struct crg_event_trb *event = udc_event->evt_dq_pt;
+	u8 ccs = udc_event->ccs;
+	u32 pending;
+
+	for (pending = 0; pending < CRG_EVENT_RING_SIZE; pending++) {
+		if (!crg_udc_event_owned(event, ccs))
+			break;
+		if (event == udc_event->evt_seg0_last_trb) {
+			event = udc_event->event_ring.cpu_addr;
+			ccs ^= 1;
+		} else {
+			event++;
+		}
+	}
+
+	return pending;
+}
+
+bool crg_udc_is_pointer_less_than(struct crg_transfer_trb *a,
+				  struct crg_transfer_trb *b,
+				  struct crg_udc_ep *udc_ep)
+{
+	if (!a || !b || !udc_ep->first_trb || !udc_ep->last_trb)
+		return false;
+	return (b > a && (udc_ep->enq_pt >= b || udc_ep->enq_pt < a)) ||
+	       (b < a && (udc_ep->enq_pt >= b && udc_ep->enq_pt < a));
+}
+
+/* EHB is W1C: release it only when the drain finishes. */
+static int crg_udc_update_erdp(struct crg_gadget_dev *udc, int index, u32 ehb)
+{
+	struct crg_udc_event *event = &udc->udc_event[index];
+	struct crg_uicr __iomem *uicr = udc->uicr[index];
+	dma_addr_t erdp = event_trb_virt_to_dma(event, event->evt_dq_pt);
+
+	if (dma_mapping_error(udc->dev, erdp))
+		return -EINVAL;
+	writel(upper_32_bits(erdp), &uicr->erdphi);
+	writel(lower_32_bits(erdp) | ehb, &uicr->erdplo);
+	return 0;
+}
+
+int crg_udc_process_event_ring(struct crg_gadget_dev *crg_udc, int index,
+			       unsigned long *flags)
+{
+	struct crg_event_trb *event;
+	struct crg_udc_event *udc_event;
+	struct crg_uicr __iomem *uicr = crg_udc->uicr[index];
+	u32 val;
+	int ret;
+	u32 generation;
+	unsigned int processed = 0;
+
+	if (!uicr)
+		return -ENODEV;
+
+	/* Do not touch the interrupter while the controller is resetting. */
+	if (unlikely(crg_udc->resetting))
+		return 0;
+
+	val = readl(&uicr->iman);
+	val |= CRG_U3DC_IMAN_INT_PEND;
+	writel(val, &uicr->iman);
+
+	udc_event = &crg_udc->udc_event[index];
+	generation = udc_event->generation;
+	/* Suspend drains this IRQ before it halts the controller. */
+	while (udc_event->evt_dq_pt && !crg_udc->suspended) {
+		event = udc_event->evt_dq_pt;
+
+		if (!crg_udc_event_owned(event, udc_event->ccs))
+			break;
+		/* Read the payload only after observing device ownership. */
+		dma_rmb();
+
+		ret = crg_udc_handle_event(crg_udc, event, flags);
+		/* The giveback callback may release the lock and reset the ring. */
+		if (unlikely(generation != udc_event->generation ||
+			     crg_udc->resetting || crg_udc->suspended ||
+			     crg_udc->shutting_down || crg_udc->gadget_stopping))
+			return 0;
+		if (ret == -ECONNRESET) {
+			/* The disconnect path rebuilt and reprogrammed the ring. */
+			return 0;
+		}
+		if (ret < 0)
+			dev_dbg(crg_udc->dev, "failed to process event: %d\n",
+				ret);
+
+		/* Consume malformed events so they cannot pin the ring head. */
+		if (event == udc_event->evt_seg0_last_trb) {
+			udc_event->ccs ^= 1;
+			udc_event->evt_dq_pt = udc_event->event_ring.cpu_addr;
+		} else {
+			udc_event->evt_dq_pt++;
+		}
+		udc_event->dequeued++;
+
+		/*
+		 * udc_event state is only re-read from crg_udc, never cached
+		 * across this drop, so releasing and reacquiring the lock
+		 * here is safe and lets other udc_lock users, and this CPU's
+		 * other interrupts, make progress during a busy event ring.
+		 */
+		if (++processed % CRG_EVENT_RING_BATCH == 0) {
+			crg_udc_update_erdp(crg_udc, index, 0);
+			/* A busy ring may never be empty despite passing a reuse point. */
+			if (crg_udc->deferred_trb_retries)
+				crg_udc_retry_deferred_trbs(crg_udc);
+			spin_unlock_irqrestore(&crg_udc->udc_lock, *flags);
+			cond_resched();
+			spin_lock_irqsave(&crg_udc->udc_lock, *flags);
+			if (unlikely(generation != udc_event->generation ||
+				     crg_udc->resetting || crg_udc->suspended ||
+				     crg_udc->shutting_down || crg_udc->gadget_stopping))
+				return 0;
+		}
+	}
+
+	return crg_udc_update_erdp(crg_udc, index, CRG_U3DC_ERDPLO_EHB);
+}
+
+/* This function will go through the list of the USB requests for the
+ * given endpoint and schedule any unscheduled trb's to the xfer ring
+ */
+int crg_udc_queue_pending_trbs(struct crg_udc_ep *udc_ep_ptr)
+{
+	struct crg_udc_request *req;
+	struct crg_gadget_dev *crg_udc = udc_ep_ptr->crg_udc;
+	u32 generation = crg_udc->udc_event[0].generation;
+	u32 ep_generation = udc_ep_ptr->generation;
+	int ret;
+
+restart:
+	/* A giveback can reset/disable the endpoint while udc_lock is dropped. */
+	if (!crg_udc_gadget_ready(crg_udc) || crg_udc->port_reset_pending ||
+	    crg_udc->bus_reset_pending || !udc_ep_ptr->desc ||
+	    udc_ep_ptr->halt_failed || udc_ep_ptr->nuking ||
+	    test_bit(udc_ep_ptr->dci, &crg_udc->deferred_trb_retries) ||
+	    udc_ep_ptr->ep_state != EP_STATE_RUNNING)
+		return 0;
+
+	while ((req = udc_ep_ptr->pending)) {
+		/* A multi-TD request can finish publication in the event path. */
+		if (req->all_trbs_queued) {
+			crg_udc_advance_pending(udc_ep_ptr, req);
+			continue;
+		}
+
+		/* A large request must finish its current TD before the next
+		 * TD (or the next USB request) can be submitted: the event
+		 * handler uses all_trbs_queued to complete the USB request.
+		 */
+		if (req->td_pending)
+			return 0;
+
+		ret = crg_udc_build_td(udc_ep_ptr, req);
+		if (ret == -ENOSPC || ret == -EBUSY)
+			return ret;
+		if (ret) {
+			dev_err(crg_udc->dev,
+				"failed to build pending transfer: %d\n", ret);
+			/* Giveback removes req and drops udc_lock: callbacks can
+			 * remove or free every saved request-list iterator.
+			 */
+			crg_udc_req_done(udc_ep_ptr, req, ret);
+			if (generation != crg_udc->udc_event[0].generation ||
+			    ep_generation != udc_ep_ptr->generation)
+				return 0;
+			goto restart;
+		}
+
+		if (udc_ep_ptr->tran_ring_full || !req->all_trbs_queued)
+			return 0;
+	}
+	return 0;
+}
+
+/* num_trbs here is the size of the ring. */
+u32 crg_udc_room_on_ring(u32 num_trbs,
+			 struct crg_transfer_trb *p_ring,
+			 struct crg_transfer_trb *enq_pt,
+			 struct crg_transfer_trb *dq_pt)
+{
+	u32 capacity, enq_idx, dq_idx;
+
+	/* One slot is the Link TRB and one data slot remains unused. */
+	if (num_trbs < 3 || !p_ring || !enq_pt || !dq_pt)
+		return 0;
+
+	capacity = num_trbs - 1;
+	/* Never dereference a pointer derived from an invalid/stale event. */
+	if ((unsigned long)enq_pt < (unsigned long)p_ring ||
+	    (unsigned long)dq_pt < (unsigned long)p_ring ||
+	    (unsigned long)enq_pt >= (unsigned long)(p_ring + capacity) ||
+	    (unsigned long)dq_pt >= (unsigned long)(p_ring + capacity)) {
+		WARN_ON_ONCE(1);
+		return 0;
+	}
+
+	enq_idx = enq_pt - p_ring;
+	dq_idx = dq_pt - p_ring;
+	if (enq_idx == dq_idx)
+		return capacity - 1;
+
+	/* Data slots strictly between enqueue and dequeue, modulo Link. */
+	return (dq_idx + capacity - enq_idx) % capacity - 1;
+}
+
+void crg_udc_setup_datastage_trb(struct crg_transfer_trb *p_trb, dma_addr_t dma,
+				 u8 pcs, u32 transfer_length, u32 td_size,
+				 bool ioc, bool chain, bool azp, u8 dir, u8 setup_tag)
+{
+	u32 tmp;
+
+	p_trb->dw0 = cpu_to_le32(lower_32_bits(dma));
+	p_trb->dw1 = cpu_to_le32(upper_32_bits(dma));
+
+	/* TRB_Transfer_Length
+	 * For USB_DIR_OUT, this field is the number of data bytes expected
+	 * from xhc. For USB_DIR_IN, this field is the number of data bytes
+	 * the device will send.
+	 */
+	tmp = 0;
+	FIELD_MODIFY(TRB_TRANSFER_LEN_MASK, &tmp, transfer_length);
+	FIELD_MODIFY(TRB_TD_SIZE_MASK, &tmp, td_size);
+	p_trb->dw2 = cpu_to_le32(tmp);
+
+	tmp = 0;
+	FIELD_MODIFY(TRB_CYCLE_BIT_MASK, &tmp, pcs);
+	FIELD_MODIFY(TRB_INTR_ON_SHORT_PKT_MASK, &tmp, 1);
+	FIELD_MODIFY(TRB_INTR_ON_COMPLETION_MASK, &tmp, ioc);
+	FIELD_MODIFY(TRB_CHAIN_BIT_MASK, &tmp, chain);
+	FIELD_MODIFY(TRB_TYPE_MASK, &tmp, TRB_TYPE_XFER_DATA_STAGE);
+	FIELD_MODIFY(TRB_APPEND_ZLP_MASK, &tmp, azp);
+	FIELD_MODIFY(DATA_STAGE_TRB_DIR_MASK, &tmp, dir);
+	FIELD_MODIFY(TRB_SETUP_TAG_MASK, &tmp, setup_tag);
+
+	/* Publish ownership only after the TRB payload is visible. */
+	dma_wmb();
+	p_trb->dw3 = cpu_to_le32(tmp);
+}
+
+void crg_udc_setup_link_trb(struct crg_transfer_trb *link_trb,
+			    dma_addr_t next_trb)
+{
+	u32 dw = 0;
+
+	link_trb->dw0 = cpu_to_le32(lower_32_bits(next_trb));
+	link_trb->dw1 = cpu_to_le32(upper_32_bits(next_trb));
+	link_trb->dw2 = cpu_to_le32(0);
+
+	FIELD_MODIFY(TRB_TYPE_MASK, &dw, TRB_TYPE_LINK);
+	FIELD_MODIFY(TRB_LINK_TOGGLE_CYCLE_MASK, &dw, 1);
+
+	/* Publish ownership only after the link address is visible. */
+	dma_wmb();
+	link_trb->dw3 = cpu_to_le32(dw);
+}
+
+void crg_udc_setup_status_trb(struct crg_gadget_dev *crg_udc,
+			      struct crg_transfer_trb *p_trb,
+			      u8 pcs, u8 set_addr,
+			      u8 stall)
+{
+	u32 tmp, dir;
+
+	p_trb->dw0 = cpu_to_le32(0);
+	p_trb->dw1 = cpu_to_le32(0);
+
+	p_trb->dw2 = cpu_to_le32(0);
+
+	tmp = 0;
+	FIELD_MODIFY(TRB_CYCLE_BIT_MASK, &tmp, pcs);
+	FIELD_MODIFY(TRB_INTR_ON_COMPLETION_MASK, &tmp, 1);
+	FIELD_MODIFY(TRB_TYPE_MASK, &tmp, TRB_TYPE_XFER_STATUS_STAGE);
+
+	dir = (crg_udc->setup_status == STATUS_STAGE_XFER) ? 0 : 1;
+	FIELD_MODIFY(DATA_STAGE_TRB_DIR_MASK, &tmp, dir);
+
+	FIELD_MODIFY(TRB_SETUP_TAG_MASK, &tmp, crg_udc->setup_tag);
+	FIELD_MODIFY(STATUS_STAGE_TRB_STALL_MASK, &tmp, stall);
+	FIELD_MODIFY(STATUS_STAGE_TRB_SET_ADDR_MASK, &tmp, set_addr);
+
+	/* Publish ownership only after the TRB payload is visible. */
+	dma_wmb();
+	p_trb->dw3 = cpu_to_le32(tmp);
+}
+
+void crg_udc_setup_trb(struct crg_transfer_trb *p_trb, u32 xfer_len,
+		       dma_addr_t xfer_buf_addr, u8 td_size, u8 pcs,
+		       u8 trb_type, bool short_pkt, bool chain_bit,
+		       bool intr_on_compl, bool azp)
+{
+	u32 tmp;
+
+	p_trb->dw0 = cpu_to_le32(lower_32_bits(xfer_buf_addr));
+	p_trb->dw1 = cpu_to_le32(upper_32_bits(xfer_buf_addr));
+
+	tmp = 0;
+	FIELD_MODIFY(TRB_TRANSFER_LEN_MASK, &tmp, xfer_len);
+	FIELD_MODIFY(TRB_TD_SIZE_MASK, &tmp, td_size);
+
+	p_trb->dw2 = cpu_to_le32(tmp);
+
+	tmp = 0;
+	FIELD_MODIFY(TRB_CYCLE_BIT_MASK, &tmp, pcs);
+	FIELD_MODIFY(TRB_INTR_ON_SHORT_PKT_MASK, &tmp, short_pkt);
+	FIELD_MODIFY(TRB_CHAIN_BIT_MASK, &tmp, chain_bit);
+	FIELD_MODIFY(TRB_INTR_ON_COMPLETION_MASK, &tmp, intr_on_compl);
+	FIELD_MODIFY(TRB_APPEND_ZLP_MASK, &tmp, azp);
+	FIELD_MODIFY(TRB_TYPE_MASK, &tmp, trb_type);
+
+	if (trb_type == TRB_TYPE_XFER_DATA_ISOCH)
+		FIELD_MODIFY(ISOC_TRB_SIA_MASK, &tmp, 1);
+
+	/* Publish ownership only after the TRB payload is visible. */
+	dma_wmb();
+	p_trb->dw3 = cpu_to_le32(tmp);
+}
+
+void crg_udc_squeeze_xfer_ring(struct crg_udc_ep *udc_ep_ptr,
+			       struct crg_udc_request *udc_req_ptr)
+{
+	struct crg_transfer_trb *trb = udc_req_ptr->first_trb;
+	struct crg_udc_request *next_req;
+	u8 new_pcs, clear_pcs;
+
+	if (!trb)
+		return;
+
+	/* Rewind the producer to the cancelled request.  These TRBs and
+	 * everything queued after them will be discarded and rebuilt.
+	 */
+	new_pcs = FIELD_GET(TRB_CYCLE_BIT_MASK, le32_to_cpu(trb->dw3));
+	clear_pcs = new_pcs;
+	while (trb != udc_ep_ptr->enq_pt) {
+		/* Zero is not always invalid: after a wrap the consumer
+		 * expects cycle 0.  Invalidate each slot for its cycle pass.
+		 */
+		le32p_replace_bits(&trb->dw3, clear_pcs ^ 1,
+				   TRB_CYCLE_BIT_MASK);
+		trb++;
+		if (trb == udc_ep_ptr->last_trb) {
+			trb = udc_ep_ptr->first_trb;
+			clear_pcs ^= 1;
+		}
+	}
+
+	udc_ep_ptr->enq_pt = udc_req_ptr->first_trb;
+	udc_ep_ptr->pcs = new_pcs;
+	udc_ep_ptr->tran_ring_full = false;
+	/* Do not overwrite the Link TRB: a previous active TD may still
+	 * require its cycle/chain bits to traverse the ring.
+	 */
+	dma_wmb();
+
+	/* Invalidate the bookkeeping of ALL subsequent requests before
+	 * attempting to rebuild any: rebuilding may stop when space runs out.
+	 * Giving back the cancelled request advances the pending cursor to
+	 * the first invalidated request before the caller rebuilds the tail.
+	 */
+	udc_ep_ptr->pending = udc_req_ptr;
+	next_req = udc_req_ptr;
+	list_for_each_entry_continue(next_req, &udc_ep_ptr->queue, queue) {
+		next_req->usb_req.status = -EINPROGRESS;
+		next_req->usb_req.actual = 0;
+		crg_udc_clear_req_container(next_req);
+	}
+}
+
+struct crg_transfer_trb *crg_udc_tran_trb_dma_to_virt(struct crg_udc_ep *udc_ep,
+						    dma_addr_t address)
+{
+	dma_addr_t offset;
+	struct crg_transfer_trb *trb_virt;
+
+	if (lower_32_bits(address) & 0xf)
+		return NULL;
+
+	offset = address - udc_ep->tran_ring_info.dma_addr;
+	if (unlikely(offset >= udc_ep->tran_ring_info.len))
+		return NULL;
+	offset = offset / sizeof(struct crg_transfer_trb);
+	trb_virt = udc_ep->first_trb + offset;
+	if (unlikely(trb_virt > udc_ep->last_trb))
+		return NULL;
+	return trb_virt;
+}
+
+dma_addr_t crg_udc_tran_trb_virt_to_dma(struct crg_udc_ep *udc_ep,
+					struct crg_transfer_trb *trb)
+{
+	unsigned long offset;
+	int trb_idx;
+
+	trb_idx = trb - udc_ep->first_trb;
+	if (unlikely(trb_idx < 0 || trb > udc_ep->last_trb))
+		return DMA_MAPPING_ERROR;
+
+	offset = trb_idx * sizeof(*trb);
+	if (unlikely(offset >= udc_ep->tran_ring_info.len))
+		return DMA_MAPPING_ERROR;
+	return udc_ep->tran_ring_info.dma_addr + offset;
+}
+
+void crg_udc_update_dequeue_pt(struct crg_event_trb *event,
+			       struct crg_udc_ep *udc_ep)
+{
+	u32 deq_pt_lo = le32_to_cpu(event->dw0);
+	u32 deq_pt_hi = le32_to_cpu(event->dw1);
+	u64 dq_pt_addr = (u64)deq_pt_lo | ((u64)deq_pt_hi << 32);
+	struct crg_transfer_trb *deq_pt;
+
+	deq_pt = crg_udc_tran_trb_dma_to_virt(udc_ep, dq_pt_addr);
+	if (!deq_pt)
+		return;
+
+	/*
+	 * The reported dequeue pointer can be the Link TRB itself, so wrap
+	 * before advancing: last_trb is the final entry of the ring buffer
+	 * and last_trb + 1 is outside the coherent allocation.
+	 */
+	if (deq_pt == udc_ep->last_trb)
+		deq_pt = udc_ep->first_trb;
+	else
+		deq_pt++;
+
+	if (deq_pt == udc_ep->last_trb ||
+	    FIELD_GET(TRB_TYPE_MASK, le32_to_cpu(deq_pt->dw3)) == TRB_TYPE_LINK)
+		deq_pt = udc_ep->first_trb;
+
+	udc_ep->deq_pt = deq_pt;
+}
+
+u32 crg_udc_trb_chunk_len(dma_addr_t dma, u64 remaining)
+{
+	u32 boundary = CRG_UDC_TRB_MAX_BUFFER_SIZE -
+		       (lower_32_bits(dma) & (CRG_UDC_TRB_MAX_BUFFER_SIZE - 1));
+
+	return min_t(u64, remaining, boundary);
+}
+
+u32 crg_udc_actual_before(struct crg_udc_ep *udc_ep,
+			  struct crg_udc_request *udc_req,
+			  struct crg_transfer_trb *pause)
+{
+	struct crg_transfer_trb *trb = udc_req->first_trb;
+	u64 actual = udc_req->td_start_offset;
+	u32 guard = 0;
+	u32 max_iter;
+
+	if (!trb || !pause || !udc_ep->last_trb)
+		return 0;
+	max_iter = udc_ep->last_trb - udc_ep->first_trb + 1;
+
+	while (trb != pause && trb != udc_ep->enq_pt && guard++ < max_iter) {
+		u32 len;
+
+		/*
+		 * Wrap here rather than after the increment below: pause can
+		 * be the Link TRB, and jumping straight from last_trb - 1 to
+		 * first_trb would step over it and sum the whole ring.
+		 */
+		if (FIELD_GET(TRB_TYPE_MASK, le32_to_cpu(trb->dw3)) ==
+		    TRB_TYPE_LINK) {
+			trb = udc_ep->first_trb;
+			continue;
+		}
+		len = FIELD_GET(TRB_TRANSFER_LEN_MASK, le32_to_cpu(trb->dw2));
+		actual += len;
+		trb++;
+	}
+
+	return min_t(u64, actual, udc_req->usb_req.length);
+}
+

-- 
2.34.1

