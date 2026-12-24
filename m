Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798122237;
	b=llgetn8gf0iZKE3g8nAKsrNqBs3RhqoPU3JqmrTQnnVkbV6rQSdj0uPHzENyAiVnmi5X
	 tqSKvUQ6j2tZ8JbjdvxJrGVGfvy0WpNCK1iTvgrpxRxQUASdjffRpskVKHqZMJg9GIIvR
	 sjNX3MyqpRc26RsCpk0NVktPE3JA9bZoSJSO+3srmNzqM/d5OffOeaCArP0NACqgl3eID
	 eV1POQH4LDhG8o0jf5V2gXARJmBMyvohp2Pxr00RF3ESbTAnzIelZeM0rwCshcKOOCyur
	 jGWJ8hPbYrRRbtdjkRsSuPydkl6McWZsOK09uf/6EgGFz9AB9ofnCSUn1NOcTxphPZA==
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
	bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
	b=y3O+u6MIeuWrmJ/9N/vHzP5CVfsNppt7MBge/d1tYEMCME4VkwYBGgWrn5A/Vas/SK79
	 lMjVhx4Khga3tWFwp2TpTL/wbNrv0zv4JVSDZFL1MBCgEoY6anteva+g5Ec5fV9NcCq3/
	 sovS9ChaOQMLUV+ik0QkWoma+WWeomhLPD3VeY8t/Q3EpQKwEV0F8n/O0KKH/Vk7OSO9e
	 rlo4dKz5pVO5IBUemT/4+Ysdq0U/sVjC+5gBn49YIr4x6r5HS+upY8XtQcTilTRGGu6/v
	 DkoySBin/l42hA12L6vg5jKnx6SFXuRk/4YF42uCfrBTQlA/nrAnTzDBPVIPWgn+T8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=PiT0GqHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.79
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022079.outbound.protection.outlook.com [40.107.200.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7167F606A320;
	Thu, 24 Dec 2026 14:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7167F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=PiT0GqHX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yKZiS9ZPjQmGtpaBfr3ckp4na7+9MA1lRbp5zW/J0iaEqT+X2KQvZcBZ7piV/lT0JkLHoKlqo1WWFB7qL3JK1Dnd8eb7m7WXwRxxv/zyBpMAtudEIGTImHxDx/+1GysnKH8FzuverC3b/oplKid88/kba3441xv7NCGFFio58AvtngYJF4sEjsCfNeGXIgM4+IPw3K+JwDateKOq7lTRJf0gtjGx2VOqbweTwCCkfuZA0Fy5LhHOl9t4t+8m9vRAngPRyDf8Az9xV57qC/DRiyuj03TndwBWXnbjgDe1KfZSrrZjSkJhTwj314C0AKvyCdLN7rtvJBeDVVnUWXEPeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=KA6EZ224ec1HmR7AvjTOE0+sjGIhyjBuf0no8KQUu6UV51Pl/yX2ujl5iNvbBPnh0yj5umGAy3T592lGdd8u5aaGAfB0+/h5ixfuvYVelkrTFr4v4ccb6NCUk/iFfoLb49sNyNKGS3fX/mrFDJT8PP8KQ/EHZUQDQfQHHptI0hXRKXdwV36A5f7seQmnJVL24C7TrDN1jaUKPmf3eA9NGik6BzuuwfyJ0XhUYHwNt/afLvaf0MKYZSy0Mx2YU7rG2s+YVEiOjguTo2m+bWwNwmNeS+6Rn5I6L5qys15kvw82zmG/b4h6aF+63+A8JfedsxGjckAPqL1StXuc/XlK3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=axiado.com smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=PiT0GqHX4IGEYLstqFn5EeEcx+zfXVWh7dk3VIBtPUD6H6AsTBF09JzDYyrOZKo1pBdF3A1vIVcOab0hbFZH3sYYiS1z63k3yr4Ab0dLTptnePPqQDpCXhvCXHHVS26TbQkDfOsXj3QF6OZ/pXm0oFjzx1eWWgViznddaQ5PboCY1GCCcbdN1xqgVupyR/6CGuxdBF9EeCKRVGFgtCSkDPXQF42i9cGCALHmV+HnL++Vg8Cg30YZr2FrZQFyEENIryAJ6WYosPUrRJfVzlc2hwFV1Bn1grIGWAGVq0V1u22sGVc6aoGX1UR5mZ0px+t9i1wc26kkQAIOM2Qi5YO7Fw==
Received: from DM6PR02CA0170.namprd02.prod.outlook.com (2603:10b6:5:177::36)
 by IA5PR18MB988656.namprd18.prod.outlook.com (2603:10b6:208:606::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 14:23:53 +0000
Received: from CH01EPF000BE94B.namprd02.prod.outlook.com
 (2603:10b6:5:177:cafe::39) by DM6PR02CA0170.outlook.office365.com
 (2603:10b6:5:177::36) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Thu,
 24 Dec 2026 14:23:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CH01EPF000BE94B.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 14:23:52 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTP id 5EBF94186B5B;
	Thu, 24 Dec 2026 06:23:51 -0800 (PST)
From: Petar Stepanovic <pstepanovic@axiado.com>
Date: Thu, 24 Dec 2026 06:23:46 -0800
Subject: [PATCH v9 1/6] dt-bindings: usb: gadget: udc: add Axiado AX3000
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
Message-Id: <20261224-axiado-ax3000-usb-device-controller-v9-1-7f45ec1ce2eb@axiado.com>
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
 Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798122230; l=3700;
 i=pstepanovic@axiado.com; s=20250916; h=from:subject:message-id;
 bh=lnpyi6Q9RChYj2JDAeYW2gpvVeqZMNM8VW6oE8Bd6JI=;
 b=/2PcASC7yWhHXZFUwQtJd2NIVNR+YnJzFJtvG8DNBgKhDDBOQAHg2USbIOISnmc33HAAPprGq
 N8p0OZtB/DTDIKrcRWhUtcfDhUxBrZbFYJ7gheqW8PSa9HPgt8NXVVY
X-Developer-Key: i=pstepanovic@axiado.com; a=ed25519;
 pk=70f1UJOGT9U11ZK6o+ENXtv0I5wBE3e+Y9YWODzRsdI=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94B:EE_|IA5PR18MB988656:EE_
X-MS-Office365-Filtering-Correlation-Id: 187c852a-d6be-4d83-6103-08df61c988f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|34020700016|82310400026|1800799024|376014|7416014|261223233116899003|56012099006|5023799004|6133799003|3023799007|13003099007|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/76mMAv3kqzAv8AgFI1ou0kxfFK2cy0K+UNo9yAOJay+DRdVbxQf+w72JjpiPx/uA0bQwm+nglI3VzVnUyX2gArm1dGhpWhKi81Pfxdibv9Y96WE4DxpVcyQDOp765ybgPo4aXvgZmN30ywtsa2YZurIed+keh+qOYeryXr3jMd+3JPW7OIdU2yCwbPnG+NbK0sFspRfELMnMsgXEq25j1oa7YPgZT4cw30/+33aijFNlv2usgiAsmgslK1Vey967iFIXZrYkzJS8rhQlZTO6yikCKe2mxLySnPc6VBNuVPOnauYE/BugCPpq+xx8uul5Gpz1G04Je5LZiJ9MuSExyO8pOv76xWO/DaI8s90aOFBjKjP8w3R4tseDzAWyJU7FdIoCndsLUcRP+8gXEYa5wRjqyJEz6QcP6joBZI7l2xYzLqwi/KoIMGqFRBBz+FbMph1sNTlYSWa6yC1kOUJpM8dHFVcWihhOCkcbdQDv0bc2NpIG43M5Vm3uGoZ7IWGsieOVwm5+IwM8vrHCvlQei5cFoioeWOvG/haZBZcdaXaAg/2oxC/WJ8BKBAH9WVlVuU5T/JgA0Fo7RH/rfm+Yy9CazCas3O+BEkpIV9P+nawJ09cDJ2sDVBOCbpNnNO9LSxGQ1dhR59HZE95xrjDjQ==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(34020700016)(82310400026)(1800799024)(376014)(7416014)(261223233116899003)(56012099006)(5023799004)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wAnWbfpFoX3uHi4yRyelL8uFIH/7dtDPQbxk4jPUBQBoerq7Rf4aL5O8V8PlPJ/XDEtunZ6qlyH8USwzivN8nNHHOti4+IbGkBT/eueUKVoNmSwvHOKVPxCE9xe5nNJPmn1kCaQ7j4qARTpczR9/YPFC2E+ZpanDjwECc1i2AYwbqLiwsDqHnA4kXNh9AQgNhu5ORbtawKnJeLnQmm3hDA/P4JTNVhNsRsttEQpzihRyv1qQY4CAVHyoDJtiVB7asMrnXsRMeHVWUq2UBOuIeOYxa2eZu8wKJtQ1gaOXCLcI3HvlhFBn5szzGoTqbi8WMDa7Fw9hyLB64WLdoZBrh9/627HXTg9gAxp21YSkIH1RduqwyDGrwX0w4vYRy1n9gcZU8iCtcrFI51wvrCSw0yCrt0kuWp3SAkhxJ0e4bhdWSisEwrD45P+dWwLQrjxk
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:23:52.2142
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 187c852a-d6be-4d83-6103-08df61c988f5
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR18MB988656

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

