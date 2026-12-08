Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709670;
	b=0lLJ81jvkYxQ1q9G+oG5nHCQHB/ftEF5SlHUxqtUF3PT4yLe+tbN6bmreF505onTWtW6
	 IfpC6rX86BcTzVUn9zRIR+D0KV6nmZLuuuDmvVH8nJlEqnwzVD7nN6Povswy74L1Cx4zO
	 YDkMvY1Wh2W1OL7uL0fa+7jtISbIkfamjJiLz8PklLbTeQQwK2bwUV2MMlHghf9qa7KYj
	 8TgfyLtVLSB1j5iAgL9pu4xWyASC/aP/Ws7HNfAldfc9VJaLeHl/RqMFpA5SDWe7cHowG
	 AYNG5uMsQ2Q/6n27hWOqvjADen31G8Q96Ohe+QsluawhG73kG8vIwFGXmRyHUaD6WjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709670;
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
	bh=R/DtwLGRgqtGfSkHKspC9FnPo0URCjmhOCndkM0j4mA=;
	b=bESkji+wpf1Nk/p/07tCSOavsf/PJyRl28tZ9MMWS3xEOVPcwU9mUDyr9KZQV7FKOUGN
	 svukWmQEckv5aTPrqvh1qo4YD4X8GoKIKxIojM3TZA38xvfLOL19YngrelzszT7TdPyVK
	 lkWJp3Cg/Aj8nfjpLJy4vfNttvB1HlAGLZ9I8K90gdBE8zHhmP0hnbeymKaJyFGXG2gae
	 EyG93yrCHpWGHgkIRmbpnAnGL2WJU8Mq7DMSwH76isIN/6OzkFnWj3aStrMaU0XcnSGU4
	 jHz/5prmsQEGMgde91lNyPeol7A5AmUUk07c+LyHuzFkww6+mk1rt4EmW7TApqEg0pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2133.outbound.protection.partner.outlook.cn [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5663606A336;
	Tue,  8 Dec 2026 06:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5663606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AKSWuXumWBjJprZzApSol5S/2Y7aJ+SgKMLW8n/VRtWmumL+BY3LB0ueDl4vrQpfWNXFCDu1WIloprsJjUD/6M/8vo413JojWee0PX1l7c4KTOmgGxfZmPWN30jmWuhix9Yrj6YoUOCd2u6kHORzmM4f8/R716SuggxyESZ8tc+3FF7ZcSmYTNk3woaWnyeMI0OUHCYwgxsJ1rnOowe3m4OW9rC4ZdtZ1cG0/vaMnZS/BiHr0OWmYwkjWTFzHuYWldTX5m9utDGlLklTtDqOEz/TyxVNawmEmknvhABvP1RkgbJwTSpnYSpeKybQwDhednWlI6KJufgGplr5fNmbvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R/DtwLGRgqtGfSkHKspC9FnPo0URCjmhOCndkM0j4mA=;
 b=i22u64VtOG7thva4mjUf77Dqkt7gSikpqoAaMUJ4juK1QsoD1QZqEsxY/VVu2QG7kGbj6kLDtdxcV0YV5g4s5DBVWz2j+jOU6xwgRT9fS3Fh5FnjwG9eGsw3TVpNVIKD5PeHyRDSLoSfcVb7ixvCa8eUQ6SYdpvxWdxFgCurmAg1YssbRbCVkyAW19oDOzgDwYETei9dfUiHOa82VfCpkjgaO503TiX22HSYduWgzCvNdtb7UqpewmyU8T0njXbonQRiIOr5XJrYR7JXz3nvhG3qegvmgR8Fi/o10jzgxH0+MDSoPIssrkBLtSWk9Ma1CSu5YTrSbWHfdA02otJ/Lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1286.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 06:00:56 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 06:00:56 +0000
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
Subject: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add adapter register region
Date: Tue,  8 Dec 2026 14:00:46 +0800
Message-Id: <20261208060048.53286-2-minda.chen@starfivetech.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261208060048.53286-1-minda.chen@starfivetech.com>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0029.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::10) To ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1286:EE_
X-MS-Office365-Filtering-Correlation-Id: 744202c7-eb20-4d6f-2872-08df54f0a034
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	LmSKiX3Wjna8uwGdXq2niOsOoPqs2iEIboMepbgJtX8WV0Ss/XW6+XLbahPitPcS5m5nnh5M3TGYnBpMqG1TX29m/q4psbvOTZJogfXRWelsSvoyis5RANDChhI8+q0bB4Q2borUVf1vtZIgpYSOQtHBS8ztH8HTH8eRqznsVX468DiRdc2k+iW2BaR7KzQUeIUAoSQgLHHIWONctguncy0IEnmwGJLOuGO3ZRU9UcWkwB47q7Al68lu6oABsweZQRh0And8yll5rjIE7q5ATXFmPMrrTcNIoG3GSKT5HJoroHhLAaQf3QPiYp0xm2tS1Uqi2M32h62wjUgW9psPpWf8ELGPBTzHTHzcoX8b5pgxbEJgkzB0hXb1GP1GgcF9ahiDatvkrQ2O//VCtGIWOZ4Di112j+liIcHq0DBMDm1IakEIUVIoyg9cgJpoIQ6d+Rw1/w8WVvBesF6GpI2hk494Cp3FiBpy0As6t/Z/85K9v53Xw5e8NR8mq+QG9pgIuf2r6vcmJIjDCo6Uo9n1IAaZ+lqRuwBVMe2TrE8EBUx4yCzVJ/joZt9tfL3Ud7ly
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CWZIdclOZyP9lqPqclx7SB5ajZotf4Ux1WgQsotR4RHuuYoRTOwGKA8yiB6m?=
 =?us-ascii?Q?rFt8ln/WCmh8qqZdI0Vcx995WDK4DDVfAb9t0pS1SENYT/Lwn/yB+n/ZELik?=
 =?us-ascii?Q?zsp+f+E8aLz9EkQvsBUwR59gWA3Di40a7j++uQoBQTniKi2LU8Byx9iguMtA?=
 =?us-ascii?Q?/B+heM+sFt1iC1vFTU1V+FupB8V8aKWyiqg1KrJNWFM/KjOkJQHYicy228N6?=
 =?us-ascii?Q?IcMSueFcKC97RqszGMQ+o6XjYYkNHKJJYh2pLhaVVE8dXFdlu1kRnYUcTtTf?=
 =?us-ascii?Q?ow2dzNLwQ8NW3uOGfgxeGXw3pHQSe4hD7DvyX25gikcTg/VtjDU/eJR6OJwe?=
 =?us-ascii?Q?Hf2r/J4e7yDLvoS22yvBZfxz3SoZr2nG7OrOkpEjkAa46Xx24VBT0HrAlvZJ?=
 =?us-ascii?Q?b6P9DWwsJYRrzSLaMYSuoQcz2VZAccQqHPmbwnHhSAx7f8woBPHNthaAUMma?=
 =?us-ascii?Q?htF56xHJnZXlBnIXZjxnP914uUvkox9URH2/4nN3ajuBJNiozj8gDFm77w8t?=
 =?us-ascii?Q?M90I5VAn/zgCHeJnAlQKcaFE84Oy6hUlmOHZdkiA6AMHd3A3UK3J/TTqEDp6?=
 =?us-ascii?Q?3+Sj+uy5XFXu/K6mPlB2D2QHhGxq6AKRAob77Il/Q2d7Wn3vWNDd8TutmZgH?=
 =?us-ascii?Q?L/oVGV+44bqGtKVbRYaCq4O1SlX17lrEyz1n8BlsbkXjiDJBpk480tXnlVAm?=
 =?us-ascii?Q?fBvpVWidKNiAS2QLfZbAkMcGWRXtD4lT5BhI9Q1jFe3a2kiOnjm1f5oukTpP?=
 =?us-ascii?Q?cD3qvnhB5Wzm+zAXUZuBLwMNWxgWhiRgFZbUTrGr3sejykKooQ4b0Brb9ZOJ?=
 =?us-ascii?Q?zFpgKa8QWg3PfkKRPZo/TzefIjM5tzuU8X7YYkSQ+knQK/xrziCnww6L18ng?=
 =?us-ascii?Q?RKYKNkzKZ2Y1B/XMJpW1sgpY8TcL2lTJq+3zhxCQE8uqwvaoaL3B84k5wDRj?=
 =?us-ascii?Q?acxuS8XGq5lbetDJeSKacTkjuPaT/ArZ6Qs0KPFKmemTLO7oOrXN+M94+X6u?=
 =?us-ascii?Q?/OmBvfXUbW1jnMejvZ1nPhyHcOfhH+Sw4vVhoqWEvbM/pxtYMajLbLICjABy?=
 =?us-ascii?Q?7WBkK1AuTJXhp3FHih43m0m2MTDAWcdhN15Pr7dESnfwQEz9bQskU3HkJw/V?=
 =?us-ascii?Q?n/qZFmzelERW51DUK5yleD+MjY81vchwesYEx/0I92a18TqgKZ4rcm0MjlhA?=
 =?us-ascii?Q?I4VaFEagHVkoc6ohwtmfIGyrJUhoc0k8x7GHnqaHedUXnVUd16Y/dxOu5MNb?=
 =?us-ascii?Q?6CZpimzJyXJCKn/dQR6wDUj4jhutYYaXpcVnwG07lP8lefgkm+VpfAS7bSgp?=
 =?us-ascii?Q?IqWQ97JBWGKUzZEsxwd253FKVoejlQ7VYI+dEV2XK+/5SnwdFAgrIr5JzNjc?=
 =?us-ascii?Q?yCUoCa1yuN59n+qd2NrA0ybj6DBZ6iIBowUAnzkTKrY4rI/RKZU8LFcoGm3e?=
 =?us-ascii?Q?6KueZ60ujAkbuxemowjiq8AKwSCtNO7v2zHrfxCIb5RoFvGLtqiN68vo2jo0?=
 =?us-ascii?Q?LTndNcaLMq/pJKNeIXPgcAZYGepKSTiu1SKxTBzR/qbMmfbvl2ABWc+N6oTH?=
 =?us-ascii?Q?pZ1KD7y1JhNiW7Oque7OUlRqrU22yEq65/aCGk7MYJblH17moyHtTh4n6HjD?=
 =?us-ascii?Q?7vrYsCxFFLW3fGprV3zhVQ+jUwJ4oMxT0fIjRr6fTIsVnPLbwWhxu+xD6oXm?=
 =?us-ascii?Q?4ouDLLtOEKisdG91Mh9vlxDLznu/i08eSVfn4EaZKutA99UoiBZBDgwBM0Ui?=
 =?us-ascii?Q?+3CW4hxxfqVzxululgOFPGRUiw76VZY=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 744202c7-eb20-4d6f-2872-08df54f0a034
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:00:56.7522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yi1pKE5PmMYx/JcoEpbBDY2OTymgOKxYE4KGq5QbweyUcD7bPMnrT8/IbeockpPubZuUYBzE0cHUfz8rSuTqOCdIFmq9wfdEielNdslFirk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1286

Besides the DRD controllers, the JHB100 BMC SoC has DWC3 device-only
controllers which are not connected to a USB PHY. Each of them is
connected through a PHY adapter to a port of an xHCI controller that
is exported to the server host over PCIe. The adapter has its own
register region that software has to program.

Describe the adapter register region as an optional second "reg"
entry and add "reg-names". The DRD controllers keep a single
register region.

The adapter is only present on the device-only controllers, so
restrict dr_mode to "peripheral" when the adapter region is described.

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
---
 .../bindings/usb/starfive,jhb100-dwc3.yaml    | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
index fbabe99e9d5c..d9c492271271 100644
--- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
@@ -10,17 +10,40 @@ maintainers:
   - Minda Chen <minda.chen@starfivetech.com>
 
 description:
-  The USB DRD controller on JHB100 BMC SoC.
+  The USB DRD controllers and the USB device-only controllers on the
+  JHB100 BMC SoC. The device-only controllers are not connected to a USB
+  PHY. Each one is connected through a PHY adapter to an xHCI port that
+  is exported to the server host.
 
 allOf:
   - $ref: snps,dwc3-common.yaml#
+  - if:
+      required:
+        - reg-names
+      properties:
+        reg-names:
+          contains:
+            const: adapter
+    then:
+      properties:
+        dr_mode:
+          const: peripheral
 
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
-- 
2.17.1

