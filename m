Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032316;
	b=Z59LNT5nwfOUbDmWoTlRqUEbZi8haA33VdIRBn68gwqnsXb5fdBUOxnzZXCh8eqErLkI
	 fOT7IkwjgOsDpdOqzMFZfAblef0EpaNrS2dSp/IwtPX3nySDEqAhUnoe+14dzuS+Qv/vI
	 VQvPVMxWB8q91VmxTpFfAdqS7rIFInYO2rNXSbXp7XlCB76HjgELxJF4NuOUIgMfSnj0U
	 emajb9NPUFFQq822tlBaMTOK1vZsNGYRU1G7LlejUIFCRS+DVx05C8+JAgay6OlHLx8Kq
	 F5RL7fIZfkVbDKRd618j81yINdXRYQno9UsImaOu5btINCuwlQlds9Ks2srK1Beb0Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032316;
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
	bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
	b=PT3woRIddxMU3VqCPo5gBUn+5IIk9+zO4jfe5DojbdbohgGFaKNSPbMC8zD+tes+P5kY
	 UcUNMSdSJf1wAr7X3yJMG4hq73PSgFUXZImN3dlYcRYhCyHd817fDLtrYprb8RbuVaBzI
	 CKD9g6UBdnle15/YiNV9+0fXsgK19dS8iSK+sbP5JVOfdltNIPAC+eo4yvqoy3YnxS/bY
	 jcwa8J2TPRA0OEW1VsrlsEucNcxv7f9BSddXPzFDeKVOXHhk71/GgmPuvOmz1Jnf0J5Cr
	 clUaFKwJ9nmJoF4IE4hB8+g/YP1IzKRP7GbTBCqo6LCNPZy65h1VkaAaDQb4amnKiLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b="f5qv/x6V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.82
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020082.outbound.protection.outlook.com [52.101.61.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C154606A6BA;
	Mon, 30 Nov 2026 09:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C154606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=f5qv/x6V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=npgUPrHX11a1Maa1RUnuUeDqTB4Qiad4px0xOewzXl8+D8SCSvIcanKsYlN0M3SlFsbgKAhD9yD+8tW1fd9hXA4yZCw0zpACVsqBgtczPwHEC3DXd2/1V2uPNIJzJJ/qgWbSEMdcZ0jCWurCpJZj+TCNlxGZy5cZ/rSn0b67foJvdANd9dFYB4R26vlPXWRkr4ADbYGn0/CDXUF157LedkMO96V/6qWASlaf/2uDm8+4c2b11TSP4v9VvP8qVtH0FWeh9Mq746xttIS8TG9eOpzvTXwGY4kak8l11Y/3zNeoyuyfFgjbQCBIVBKXtWIGdqI4czFJJQipMzEViviWnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=g4sY38cJU25UnBhN4X+xaRQwzdqdXmhxgheGEBx8VPGDOZ0vEpaGGGKdGw+ccplCs8ytTZwKT7fvLgGVcH6cox8cW5abQEsMifB148R7f8G39NWfAFDmlgNrvhtxW3T8lPq1SqQ6hbXQ+MTEDizpWdonMg2gLJQsaaTA2ds+1JUK45wuhd8nRwilG1o0Xml1VYDjMC/xczuYkB2vhRdocTbPQATlXePTnPoHNrKrGEtYHTs3Z2PB6FK9H0hbpSHeCVDw9uJ0JV+CqApILodqOkwoQ2YD5clkObB4zcosNte6OYIoJgFOTICnhF+NiL91yb0yuKpNUR8LbsMNyn1J5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=axiado.com smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=f5qv/x6VEemWL0wLl72rH5iPP6xWhnDTlpcbZ3Ea58kwnsJoUFBVCFEtHcssLfAp7u+E4Stvzqjb178SKMv9Tu8reIgiF9lZGvo0plmG9N0mcOsJdPQrP0Ky2XcFOWCRKj2i+lTvVb+n07tfZGyYxK1bQZ1GoR5x3Pis4D78VvFPPhyjTRQO2KBtC8/zF7rHQIwdCXLi9V4UujNiBhI5VcRz0vlr/a1DLFrgKIoAOUp3MHvSVI2WT3RONX/g4IR1Z0CHwbagHv/bhloCeQuPWLcVbLaf1Ite6BaR5LU5O7eXfpcmuvT0tM8D9X0dOflYasrQXLGGqIipWCuE0PDYog==
Received: from CYXPR02CA0075.namprd02.prod.outlook.com (2603:10b6:930:ce::28)
 by MW4PR18MB5108.namprd18.prod.outlook.com (2603:10b6:303:1b7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:51:50 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:ce:cafe::66) by CYXPR02CA0075.outlook.office365.com
 (2603:10b6:930:ce::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 09:51:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 09:51:50 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTP id B3A2E4186B58;
	Mon, 30 Nov 2026 01:51:49 -0800 (PST)
From: Petar Stepanovic <pstepanovic@axiado.com>
Date: Mon, 30 Nov 2026 01:51:46 -0800
Subject: [PATCH v7 1/6] dt-bindings: usb: gadget: udc: add Axiado AX3000
 and AX3005 UDC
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
Message-Id: <20261130-axiado-ax3000-usb-device-controller-v7-1-f240b1418955@axiado.com>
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
 Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796032309; l=3700;
 i=pstepanovic@axiado.com; s=20250916; h=from:subject:message-id;
 bh=lnpyi6Q9RChYj2JDAeYW2gpvVeqZMNM8VW6oE8Bd6JI=;
 b=C+dvNex44EVkJbibwdgSkV3wnOrifZ37wbtXpBFlDvzn0Et2avMWEbUPP2vr6kuyD0+wZO9QO
 db7ujMOAwagDPbp11pPc8Tqyvagw+xKziC03S2fVtaPJluBhb0tQ/+4
X-Developer-Key: i=pstepanovic@axiado.com; a=ed25519;
 pk=70f1UJOGT9U11ZK6o+ENXtv0I5wBE3e+Y9YWODzRsdI=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|MW4PR18MB5108:EE_
X-MS-Office365-Filtering-Correlation-Id: d4396cc4-e3b7-448a-1cf5-08df4ec78e51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|376014|7416014|36860700016|23010399003|22082099003|18002099003|6133799003|261009223027099003|10067099003|3023799007|13003099007|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	cC+Ul3mT1PhoXm3F3mHAw8rCeMl/Pp4+ZOI8SmlawfKoj6n3oMf+Ucka19u1qVEbJya1U/z2H3iXtxYOGbA0A4JWfkS9W6+dMEE72YiqEU+5tqJxBgAzGlU5sHJleq7QtJNFd2ksXhFieit6Ta8rrf6M7N7bcbAx3Y6+yoFfdHN0/NLfgP8p1q4GcS7DgrUBvZKj8TOgj/92dpzhhmGHZyho1TtHJWKU1EhYOzn+Jjgyp6JhmzhIhtwzVZz9oMADMjL4wSy6C0YNbtj3hTWjUEladfHLnYukUyNqRIE2vaTo8FvG5w2reRQsI6NdiaLUmxT6esO24+ZWVe2E6MlfOtLQzQfDGUW6mKr2tIgzYmVTBxYu4fesnWKmR37BkX/qVhv7vjwKhpRm47IUO6RGHhwzCwG+Spg05AOfw0ZM6Lr2p4tVp7MSmUVVsZxYmGBfgeyuCE1LP21ODJi2ynfO2baQw6/SIVbFBFzpzrLFWKNXA4EApS/SbrvtepgoV2Wf/Z9GwZAlXXVhz8Hw0k1KawgZrl0/xaSETKiEPi6jzEF2hYpxHpd4oduQlqpsUH7r9wxqBiyDtRBRx2rkR/dwig7GeeGKQ7G8OS5wqaSCaO2xGKdfgKcVQaBnlxiNYCGw8xdQAw7NSiE5NqHzlN7C8g==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(7416014)(36860700016)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(10067099003)(3023799007)(13003099007)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b7p6WhNiZ8nSb1PqWcDSt+emdFfiFXIiu+iNK5nU3k/zSzm3lD4jTMbIFwTfBPGIlqo0oCfvzqOeuR5XMpCCC1qn/Y+da1egTK00FeHQAqa81Q0L+vzuzmfhfWY+b3tstBqYqFcpHhtrlJrLMtaLflcOuEQUjNXiqKO6ywMCCZHCa+a3jhEPsrk9t6cI2nZqj79hrDOGHyks0sM9XUndbj62gxBXRJ4KHGNv1mSJPp9GnTOP88EUJggtUhKv1Zb9uuP5NuCvo96ExwjzTWgLByyB4vfydc5iJ/FQD2zRyitJZaqtF6+4txiyVF/Wm052y/G3u0bNhEmAAjtuXNJbB9Oo2rmkm+1M/46uy3m9B7rwSWQ+U62EAMcEzfvzLj4+7nWCpaPOWKAuo9WPggSNcOlncrC8zlOZSAaPuZ7AApQGinQ+rndPBnEj3nfDVizi
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:51:50.1920
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4396cc4-e3b7-448a-1cf5-08df4ec78e51
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR18MB5108

Add a Devicetree binding for the USB device controller integrated into
the Axiado AX3000 and AX3005 SoCs.

The controller is based on a Corigine USB 3.1 IP core that is
dual-role capable (device and host), used here in device role. It
provides SuperSpeed (5 Gb/s) or High-Speed (480 Mb/s) operation, and
supports control, bulk, interrupt, and isochronous transfer types
across multiple configurable endpoints.

Co-developed-by: Krutik Shah <krutikshah@axiado.com>
Signed-off-by: Krutik Shah <krutikshah@axiado.com>
Co-developed-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Signed-off-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
Co-developed-by: Tzu-Hao Wei <twei@axiado.com>
Signed-off-by: Tzu-Hao Wei <twei@axiado.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Petar Stepanovic <pstepanovic@axiado.com>
---
 .../devicetree/bindings/usb/axiado,ax3000-udc.yaml | 69 ++++++++++++++++++++++
 MAINTAINERS                                        |  8 +++
 2 files changed, 77 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/axiado,ax3000-udc.yaml b/Documentation/devicetree/bindings/usb/axiado,ax3000-udc.yaml
new file mode 100644
index 000000000000..e119013ade75
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/axiado,ax3000-udc.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/axiado,ax3000-udc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Axiado AX3000/AX3005 USB Device Controller
+
+maintainers:
+  - Petar Stepanovic <pstepanovic@axiado.com>
+  - Tzu-Hao Wei <twei@axiado.com>
+  - Prasad Bolisetty <pbolisetty@axiado.com>
+
+description:
+  Axiado USB dual-role controller based on the Corigine USB 3.1 IP core.
+  Supports USB 3.1 SuperSpeed and USB 2.0 High-Speed device operation
+  with control, bulk, interrupt, and isochronous transfers.
+
+allOf:
+  - $ref: usb.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: axiado,ax3000-udc
+      - items:
+          - const: axiado,ax3005-udc
+          - const: axiado,ax3000-udc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  phys:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        usb@81200000 {
+            compatible = "axiado,ax3000-udc";
+            reg = <0x0 0x81200000 0x0 0x100000>;
+            interrupt-parent = <&gic500>;
+            interrupts = <GIC_SPI 21 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&reset 0>;
+            phys = <&usb_phy>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..1bf0408e00f3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4662,6 +4662,14 @@ F:	Documentation/devicetree/bindings/hwmon/axiado,ax3000-tsadc.yaml
 F:	Documentation/hwmon/axiado-tsadc.rst
 F:	drivers/hwmon/axiado-tsadc.c
 
+AXIADO USB UDC DRIVER
+M:	Petar Stepanovic <pstepanovic@axiado.com>
+M:	Tzu-Hao Wei <twei@axiado.com>
+M:	Prasad Bolisetty <pbolisetty@axiado.com>
+L:	linux-usb@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/usb/axiado,ax3000-udc.yaml
+
 AYANEO PLATFORM EC DRIVER
 M:	Antheas Kapenekakis <lkml@antheas.dev>
 L:	platform-driver-x86@vger.kernel.org

-- 
2.34.1

