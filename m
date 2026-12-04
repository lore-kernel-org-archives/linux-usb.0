Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347927;
	b=jURRuu0q84I/eUZW4URvSYRSud0JA1mHjKfPzVK5nFO5HgiHoW4sE6MBtkniJgLsjmtD
	 XtLRwo/6oA623fEm+eLK8w+x7gqjIxanjCAY9KRIMtY2dRDYmhKYPQepDxY3ge2x7rlID
	 lGTYGpMsSGiW6EVxrEwE6EHaHidn+ykxymX0JC33uEZ5rUC0LEjonWre9Jop4C/zPZOkg
	 +e/YzSp1lKw06/iD4fI8M32yxFFeGd6mKtymvDKFWU3iLNXZig/4or1vZiuujoorYuFxw
	 vapWNd+LjSOiqjeZA6RQR9XAs2BVFcVJIXsmixY78JwzGgFK+IDkaokme9rDFtrP9Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347927;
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
	b=gALtCOpPIyhxDAWlBNIl1TCbZwAMmg8TpCr0XhXoKm2qpe/V4Y8hs8bXVqGJhZMUY11o
	 cq0VSyN3NrMSnW3l2efLKT1J4B2Dpbc3gWpouVhILe987fIiwAgiMRPkHrzZSlATBjIzH
	 58EuVpKJpbm9EeYVJuQ1gZMh3grboDEON8Y0FpvAA2qWhOwh6TbGaawt0sj/zYfEVI8H0
	 fLcSi/w+dTG+sRy9w7BEnUKrgLPAoOGX7m7CPvZk7rOBAFGB7ynnOBB4BrTdoEtm21veW
	 qNjrQBkKEzCzTxk3QZXFTh8OUTxoQemR2EKs87t0u7/H1+MCmnzInouNtB0HyY/b4kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=dTUDzg0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.96
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023096.outbound.protection.outlook.com [40.93.201.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E8E606A322;
	Fri,  4 Dec 2026 01:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=dTUDzg0a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ys2YKfyCV/Xnn3XImEwJTBrEzBbb/xr0cWNdK5W/v85cO5Be5ZiBHFCapMu8AcgG4ds8thgWBJUGIoAqxeWFMODm1xEXHG5bhslf+bKww/S8oZZHwlGIL1dDT2KKodvikjORHHomaC4cxX//2TCXLpLGV15TBGYgsm1A+hitpJNprF5HeKkBU6rirKixtfjzoem7z+4qqo97FQBo//Fb9QzELq7L87YEwNSP+pn+81y+FL/YzSsrgCfzefkKVfTrdhoi03xmftiP/qH7YuyD1OsgIw6JUjZsNggeh6yXdpbsj4rNYGggIWDr3TIslBoNccsWTpmJKoNbo+l85a0dXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=ZCHWswwCBLCWtKgtGf1BoNzjoxWrw3TqArzQYeOxX/bGQVgn0KQwPtzAamryouluo0cEV+cKeBb2m/3WvXFK2MOKFJ+u/G0EqAg5Rn1lAPH56e4lc7Zq9YmbuChEQGAxMqAczYmj5EqJaoHDuSK7XQa+k80vpXVZd7d7LG0dM9fmmSVM/vOFFIaavffrQc+vlOT3BCQtTXtGeHB/UeenVPooK8Ybyyrq845tgZGiyo/dMYCB1kNcsvsRjQ3qAGCQ0SWHbdD13BjCKpmH+/VUyJNSt/Lfr+Y55z8Kk1H7evU9b+01MXJFdXUt8AOC3qoTx3giQleG34U8ePvu7gbzAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=axiado.com smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+uINOcsW5WCnGXX2CRHDumBtDL5wSJVeDLZG+RF5CJw=;
 b=dTUDzg0aXfPSFSFZhzBrREEFf8FzsgeAmbq2Zz0LYMg2XiLr/8CF3RkfJAWSlXnok/22H5Ld9dsgI7xbZFDu0x4bWyuzKT2rjE9dIoMcl1Tbzp1bfmSS9qSAoBfSA4qa9b4pRnMyUibhqKnPKnbfwPtH9EU0i3GPyxhlMGcl0SdzhvNmSeDZkbeizJhRrhBh/GzzH8T+I6KITt3CJSB9yrgQofvOgD9u2IeWSlHOH+teTleKW67515JYfRsS9ogW4R5ZYAmk2U2mjacfgZrYkXJztmCJ8qmOAB/bQUq27w59dgZfmT6yC38OqSITvf5jo+yocGOfMx8zQk1QWq757g==
Received: from BL1PR13CA0178.namprd13.prod.outlook.com (2603:10b6:208:2bd::33)
 by IA0PPFF9101BBB5.namprd18.prod.outlook.com (2603:10b6:20f:fc04::c51) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 01:32:02 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:208:2bd:cafe::1a) by BL1PR13CA0178.outlook.office365.com
 (2603:10b6:208:2bd::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Fri, 4
 Dec 2026 01:32:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 01:32:02 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTP id 52E804186B58;
	Thu,  3 Dec 2026 17:32:01 -0800 (PST)
From: Petar Stepanovic <pstepanovic@axiado.com>
Date: Thu, 03 Dec 2026 17:31:54 -0800
Subject: [PATCH v8 1/6] dt-bindings: usb: gadget: udc: add Axiado AX3000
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
Message-Id: <20261203-axiado-ax3000-usb-device-controller-v8-1-d5ff04febd4d@axiado.com>
References: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
In-Reply-To: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796347921; l=3700;
 i=pstepanovic@axiado.com; s=20250916; h=from:subject:message-id;
 bh=lnpyi6Q9RChYj2JDAeYW2gpvVeqZMNM8VW6oE8Bd6JI=;
 b=RWJ2DKI/WlOae9LSqea395raQazC/mKZNbxITVjvXpI9/z0odzLAldQoNFUJeIkBT5oWr9PZj
 ht0WaA1EAV2BXVV4ifeDO0xTxiF/kgFOr6yU1u5YfzANJFpei0NjjjA
X-Developer-Key: i=pstepanovic@axiado.com; a=ed25519;
 pk=70f1UJOGT9U11ZK6o+ENXtv0I5wBE3e+Y9YWODzRsdI=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|IA0PPFF9101BBB5:EE_
X-MS-Office365-Filtering-Correlation-Id: a648842d-2788-41d6-597a-08df51a665c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|7416014|23010399003|5023799004|6133799003|261009223027099003|3023799007|13003099007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	HP0wipkSLPE7+feSdVxXUqtlgQbSPgAHrwE+VHbLYcNQSORgJckrBxh7/jffXWksM2LgasE/51uHaGcdlP8Alxm9IJzJ4K8xa0PpzbLvjL0XEyLtCLHOl9ydqeA2vre2hFN78wO0rPmvsVM46Yv1dq1Vpw/cJp3OFx3D0C62fWZ7WvCDYa1s1NsKr1i2yBUf1ECh8gtx7FMNDfiOYFNDZcpRnLDrX+G3YgXvHdabLVjhJBTyDb+TdyaAvsxmqouIi2CR7wtN/DWz0llUmTg8elpJ0rQ4ICnIfUkMx7k0sDumQhxwioHUcCLNEDNwHJ46rpIBdyiJYaCY3N02og8gEcC72yUrugWU41qYKLjox6nvEyuA4utaDYYdLx7EJ59OYFsrnSyhzT5l0oMrOKqX6+FIFHBEMbLt0k8Ml1EGB/ODGvXRP96uDAIC9kCIBHUDJV5NjyNppLH1dV27mP6HOQqnyRxQolji1ZLGm+/pYnvNhZwn9Ntj5dR+L2Rbh2evtRoiqzMKKl8zpqEtFehM0ZJWp3xMtU8hDZEKgxJeWDBnPy+tpc8M+O8bxMDUaS7vpfMV4H5GO/caOKEyqqdYbQRbUZOBaID9V96kF7YwHA25Ysesjc2XLmNdT6+LXmlVUSFn4oR8DOmkZC7dcFIbLw==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(7416014)(23010399003)(5023799004)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	110xomIkmdGPPmVcpA68N9s9xOqXTkYSvXEf12VFBlm6W3l8609JcAKMh0Bq6bDpIRRLB5xIevwS9tmzgSye0uWQ+5Qf/qb6e63OZF13jG0kRqAubriTg7yLtFymtdPLvCpF+vDmJHfTEivEnUgHY/oVr9rV3oWZoZdzAplqsfQArDsWumoqS1W/ykEISxsUA2AIQxyvp9hory6c08X4UL+8PCzs6PI9zglp1jRMSuFVb6QIuoqmHdSPq7UiLpaDDYlSRZHoJ6mSwqMkpw24QIZuCTnCFTfOttxCBBezKNjrAq/oCrqpJFD5JJSGauklaCn+UARlz9j75V6sRV6v5pa0Lws6gSwG9H932jSF6Lba0WhhINLOOH/e7lMH+arhVmwx9LA5J2TofQZoVOnSqthka0NTzi5ygiJNuZplQ7SunJFqaCzYascGkxYBIdv4
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:32:02.0634
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a648842d-2788-41d6-597a-08df51a665c2
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFF9101BBB5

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

