Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321579;
	b=1RzSHF3d4F6NF1PQsxi5qXZgnEbvMjgVm1/qVwi49Jrf/mliMMstwvcuIxMiv4lZOatk
	 lq7XO32isVAonkojWVnbYYEHH6TwjYYfiwIqmioy4ObN6sfDvNH9WPvNegFPDiraX30Z6
	 kg8D/CgKVHzURdkEhyLitUP6dIHcDbIh8IROS/LzAxjYd8eQ12hpoOG/K47eysVKXzTlG
	 7B5k+F874mRZWY+rQTNt3MqUVBec48QnqhtecwZ+1yxXeLSPXv5Yaq/d7/xexYqY2+q+/
	 jWRA6TKIjNpg/HY6kq6mZRma2GLMf4HBqh3it44Ht18P+F2CIhVYkWZy08z5dF4TQZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321579;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rfyJv+/ceKwHFEUH/MRwvgJpiUyL3QcRNwi9qIHLP7M=;
	b=U5fzCLc623X11CK2niAnr/C49AW3PTrhwHLfPlkCVT5AAG5LS6gk6j1YmclbC86xt5+X
	 6BHUfFlBZtgskwIrTNZbexI+/PCNbGmSSant6cW3j5SRf1Me/Xxar0u+QXiikNaeUTYZe
	 ir7Ti9YjJgCxbQMOJ9G1PS1mXU1zC/PDf80ncd5K/2gAaECWe5J3nIzAAxnwrzmsZq4vW
	 bgH+A4mqXQf3VEY0e5snurQ+a9Uq6pCBCH7YeIcHXDNF4cAVBBgwV0Ry2euNKnvAqrITv
	 Fi1XiJ8ECzFB/hbwJks2Z3GzX0SWJLP3DGu5s4UA230OOnyd8agN50XnoW40qxJxcCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2090.outbound.protection.partner.outlook.cn [139.219.17.90])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29F1606A327;
	Tue, 15 Dec 2026 07:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=frGCVQXH1fMpgNvIbprFkKgO2f0eB9ytz5rld0Lly2vbAvFnypUaTFAx/gq8fq19L6Mzk7vubegtQkVlG108Q76HkQ423AGMuAM6B7MELWHC9x4HGhNxAwMwDZ29FgxAShCmJX60vH7ezrx2de9D9allwsrPNnGFP3+iwdnEr/nK3QQOyWdmS9JXyUluFX64twFs/bCcy/1kCM6g+T8Ojc9BbW4tQUcOLDlt8oLYA0zEqMRl67sCvhoNnPaqzdgBIsLZ1eX7ALH000i0tFsGiXV+1lVJVboC/4gTXfKwaQacylP0PyIeXi2pToSE2Y2K9b59B+3VKZVA2cb+3rY+yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rfyJv+/ceKwHFEUH/MRwvgJpiUyL3QcRNwi9qIHLP7M=;
 b=Fo5o4dGssug+MdOFjnYzDpA9GP9X5Qca1Ix0+XtIVpqXIMPcjHaKkPRLmFckraH1Y9FYJwqay4BUKMZzreWWb++WqIsm2xbv3NSUbugajbjU+1L75GqwcnsM+Zjn88DHxumD7HQ52IfIhGaBOeaL/rHfYcTx5fwkfobMh+nFynn2hgOIbHqSarPR40OLD3wJ+5KDWiBGV/ILFfPcTKx+cW04zg7LUrKzp8cvzja3POTc/w6yZFmvWLSr7Oln2m4A8CeH6ZOnhncEgGARAseAB1aaV7v11Jii2JyU4qJWTk3EwGPutQJ6Mr7n4FVaF6E6iOd9E+L0htJu3h2FZlq6QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1304.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:19::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 07:59:26 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 15 Dec 2026 07:59:26 +0000
From: Minda Chen <minda.chen@starfivetech.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Rob Herring <robh+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Minda Chen <minda.chen@starfivetech.com>
Subject: [PATCH v5 1/4] dt-bindings: usb: starfive,jhb100-dwc3: Add adapter register region
Date: Tue, 15 Dec 2026 15:59:13 +0800
Message-Id: <20261215075916.107206-2-minda.chen@starfivetech.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261215075916.107206-1-minda.chen@starfivetech.com>
References: <20261215075916.107206-1-minda.chen@starfivetech.com>
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0006.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::18) To ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1304:EE_
X-MS-Office365-Filtering-Correlation-Id: 44857338-1626-41de-5c6e-08df5a8156c8
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ZHJZO1LtMeBe+JLQyjSmesoMlvCmbU22bRWAwcsLdvHFumMeOAY1J3hMpDrFywGST1yUEHXzP5BgaQ9YVxcGSwgJOymwzdvoNsjU6WDUZyrFIurG4Qsqno//HQrTT3rIwJwoB8uR8ilbGy5RmdXnqo+qS74X1Wg/LgNZ7Z2nAyjLtwqB57UhJ4yN++8MrZhgF+OAsmVmIUlBVK8WV8cd/bz6kPiiuiIN5tLJg9ymv1eP4kd960mwBK0/keRPcZoZfLB0l1cMlQc3jSy8EGzfyYHUQzzDZA/RH5IvsaiiCmm3zCEEqq6G639opbFjTkD/4K1n2wyJzWs9ppk8KGVRNZl5rLOpOe+8Mkqt+zTPsQqHr7c81uo46H3QRi7W7i78JyYDJBCOSNZ7nI1NbPoMNQNWVt1I4edLsJHXaRSrO5rW7STathXn5T8zFX9D5Rke1XG6riPVi/oElivHYkr1lm6zUws9JBzQCF8PMz3amiW+sBbbyvNPBfN7aqlSsbl28azQRFrOWlKnJyRArhuviXW1JXK+Fs+AL/SyHAX7tuV5szsTQFIm6GeTJYz829Jk
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?flwbTT0XQRSelGr3Xi6hZ4eWULV49GPI+b0mekgnAp5+8bxGyNXm4O82B+jS?=
 =?us-ascii?Q?ysnrbS6Z4QsOwYuNASftcPNM5bv/fpHckYzNr6xMt9hDUzr5WOmIpitkw/9W?=
 =?us-ascii?Q?/fn+ozr62vBBlWh8VmqF3nZOfC5Az+7S46ccGMQqBqamfYlDSXCPQbjv8mzs?=
 =?us-ascii?Q?YeYUi95ynFYb8Spjj/N5FNrGeM24vbSj8RSNVsqElfLYSujj7q29WVkPORd1?=
 =?us-ascii?Q?LgJMIPTx6wmsjLxtZGCnuZv3zHN8hlHv+d6Xva/nofe1P4iqh4qrNGgP2ClF?=
 =?us-ascii?Q?1CWXEDNPl9O0VzunI6e/4mSuOoXXNKXn2ri4yWRiYSPTq0NQASBao8wkeL37?=
 =?us-ascii?Q?G25wjewVFP4jAykRFAFaFgC82n4xyjy0wWH+FEScHKG8QY++wEtSGvH9cnhT?=
 =?us-ascii?Q?rnYG+TrOB7i55rvyAPvZh9Mz0teUXiOty0Gx8vkKaG10q6GF6hOH1O/HAO4c?=
 =?us-ascii?Q?QugQirPIFdf9UlCNDsgskH2/I10WWe67yQIC7g3TzD5a3PDvlbi0b6ajqLbb?=
 =?us-ascii?Q?iPmzQJ+6mz6GfX4bw4wV3tcL9DsadFpUwuYVxSUuzRTN6ST2I9/Vshae0OFb?=
 =?us-ascii?Q?gIxjjIVrXmYS0bWivMUOiM8EN/kCZr4KFav8hf5lf1d99lpmYvLDQfzrRlrR?=
 =?us-ascii?Q?lsM+Lh23oyR+4uKO40MLaj8H7WlZquGlvLKmyvDCqPyB9xTPEkc4Y9PDeuI2?=
 =?us-ascii?Q?PfWd3ag50/ZQZ4Y5fwdunZuC3KyXJt4Cwo44jfKxO+EfSuol0hC6x6KCg6Zq?=
 =?us-ascii?Q?rzABRR38y2Pi9PXsWE1zTuNAjvTdYRZE772XHKX5X72LK5SXjpjY2pIzopoP?=
 =?us-ascii?Q?E0chpYmettKdN7BqW+6W5HxL5NyF+U6/zbQZ0Zg5YSi+OstK1uQGsqknN526?=
 =?us-ascii?Q?hpY4kEiEMEsBM0KHAfNpXv/9eWcGMVLgo46iCAPHG6MykA82SRmDnRQBr1Dg?=
 =?us-ascii?Q?pk8qBTSn6uoYVcBI2TBntr7usUPIq4HdbBqUH1XD8emIFR/Zs7FyGViGxFFZ?=
 =?us-ascii?Q?NXFTPcdrWDrmR7tufelOdN0qk8vE2blBp8HNleNZ7d8Q/zTedBV+419Rm2X5?=
 =?us-ascii?Q?JL1W/yrPv4WdOtNzRHD0vtJ/LIGPuQK/J00BRgKn1govrxHhCY81BCo7E8VQ?=
 =?us-ascii?Q?Fjv1m0j+mQ2zWZo9/4w2E6ZkPlYNBBqusYR6UNsohL5ViJH99c0ue9KCa/Aq?=
 =?us-ascii?Q?4ccGriEM8a0fkD+VVsF1eOWqT7Cfcs3DqCoEzFUUWd3vc4+i/wTR5qgqIVZm?=
 =?us-ascii?Q?71xxfp3+39eicb19RWG4/gXGqWs6AxkmS/xPWCV0ztO4VQgNdcr+eGAoP13l?=
 =?us-ascii?Q?NzO+jdjT+NDRYGrUfLv2O7R9+J20o7+iwNfxFYwn2O6VpSmk8v5JOTRIz/qL?=
 =?us-ascii?Q?ggMF8OXAC1alzvOJz45zhjXiPJiKaNk0TeDhldiLNEicCfKNp+a1qq9ryvk9?=
 =?us-ascii?Q?mt2AXE+PP4KJe7HM2XQfVWM9DDXHeS11Z4PJvNUOHRJM5QI3GPDzDjIJx1qZ?=
 =?us-ascii?Q?O0DByXSrlTxri6oVyP2ocOLxraFRdA48h+EkOL+jbBAN+JW+i5J/sc4Cvibf?=
 =?us-ascii?Q?iHlj2RaeTOMbkKYwGBCVU+VIkFCzNR3R4q5xhVF/MvZIuKkL5twIn5tqmTNZ?=
 =?us-ascii?Q?7tTQ7PsDCDAvjYpnf2Ush1epT95jP3HBOFTENfYazsW1KwCPWYGH2uDaVyQt?=
 =?us-ascii?Q?CJQ+cdZDsei3sOekZUaEkrbQEP8CUQ3YzROOhhLW5/uoRsr8FiN41hob+9di?=
 =?us-ascii?Q?mLXYW354vsTiCegl2gll/zWvAKwdTk4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44857338-1626-41de-5c6e-08df5a8156c8
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:26.4178
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 64Ej4im/WBWvIDu4XCXCBBmLfOU52hbKF/lpV0T1N/gWa7NcrVfjaVpIOtbo5s5hLCEEHKZNge50AK84e5uosKazUx1j+sWMj6rwTHgFcVw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1304

Besides the DRD controllers, the JHB100 BMC SoC has DWC3 device-only
controllers which are not connected to a USB PHY. Each of them is
connected through a PHY adapter to a port of an xHCI controller that
is exported to the server host over PCIe. The adapter has its own
register region that software has to program.

Move "AllOf" properties after "required" and describe the adapter
register region as an optional second "reg" entry and add "reg-names".
The DRD controllers keep a single register region.

The adapter is only present on the device-only controllers, so
restrict dr_mode to "peripheral" when the adapter region is described.

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
---
 .../bindings/usb/starfive,jhb100-dwc3.yaml    | 37 ++++++++++++++++---
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
index fbabe99e9d5c..f4db0186fb35 100644
--- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
@@ -10,17 +10,26 @@ maintainers:
   - Minda Chen <minda.chen@starfivetech.com>
 
 description:
-  The USB DRD controller on JHB100 BMC SoC.
-
-allOf:
-  - $ref: snps,dwc3-common.yaml#
+  The USB DRD controllers and the USB device-only controllers on the
+  JHB100 BMC SoC. The device-only controllers are not connected to a USB
+  PHY. Each one is connected through a PHY adapter to an xHCI port that
+  is exported to the server host.
 
 properties:
   compatible:
     const: starfive,jhb100-dwc3
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: DWC3 core registers
+      - description: DWC3 device controller PHY adapter registers
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: core
+      - const: adapter
 
   interrupts:
     maxItems: 1
@@ -47,6 +56,24 @@ required:
   - clock-names
   - interrupts
 
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+  - if:
+      required:
+        - reg-names
+      properties:
+        reg-names:
+          contains:
+            const: adapter
+    then:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          minItems: 2
+        dr_mode:
+          const: peripheral
+
 unevaluatedProperties: false
 
 examples:
-- 
2.17.1

