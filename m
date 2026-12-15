Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321580;
	b=NcSHc/kPlVv6/NI6XAMaIxtxfFzOdS49DkZTHDCuiodTJphsE4PPfBujO2Y5P72ffmmn
	 +6RVeIRXhJ7wXGhkKQ4RCHVjRG5WFrMAxGjkcM753c33ReNVRimbvLODhJCG3jWxNIPE3
	 5+yIkKVpFx2pHUgSje+LRDw68JndUkXoYBtbtlu9Ga21FQv1heuV+tc6CD8T+FUZM0zE8
	 3MpOruHHRyp9y5Un6/CpbWVTqrM/CFOTZvgDiLYYdumCLfQ/4tHog61ccNBzPPwPNIXy4
	 tmIm3po2QZca0wjJGIYbp+n94Pw0+8tX+bCCyFIJuMpPrwGHkXE7C8JD7vJa+MJk5yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321580;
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
	bh=dos1AWPXO4Am1k8LcM09TOEOHg27KyAuQr0VTju/qeE=;
	b=QZmUhyzx4VrkzQkcEgRqIbfR/fK4QITO3WwBvF3C1kjD+J8ZbqOhWuemoOecTEXwbpuo
	 0gW9st+F2qnQygxEKtVBYCans2W6F+JKQFcbtqiWFweS2TK+gJrbsLrCfDVWqnnSWIPgh
	 V4ZMCdSSQZ/xUtHvGs8RHAWqOyK+9AeNTTJ796I+bb2AfTL1CFFadDUBCwyVrvIffOQr5
	 ie4G/V71sPn3jFJ5EOMmtPn2WDRxcCSK6bGyixzw+Z7MFp3ZldTzrBoYHYKJ500TYCm8B
	 zRg6q2bLg26vm2vqWbFntLkj59Q2f/67qGYfLwLV3lwiLQatrZQEFOGEQGxKqj1ElfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2090.outbound.protection.partner.outlook.cn [139.219.17.90])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B2606A683;
	Tue, 15 Dec 2026 07:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736B2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=D9fWt+Q9/IYJZVC9j1vf0K2j48BsKVIyvO1f8DW4sar3Cu5wcSyOJfMNq+AZDyxtDGnyUlxSjVNQwfXZnDb7Ckv3SZc1qZdMg5u6PJL9PkGylWhCl2VFlMt6uiZELL/1JiOmKc+1vp3pESBaQSO8vdYNQrwBQbSQ1k1blQikwM3kzfXRPSem4oUdt2JaLd1ja62WwY0LL+x4Fyp4kBvWqA5JUMf4cUNR+SnXSHg+RHbe5WGff2+mxmeuf7tmq2zJ7smWIOiZhMb0b4H/+EJ1lCw9v/F46wOVqcMeQ0cidmdxusg0GFvoCf0Iiq/JOfq0862YMu3v/zvxFynaUNTP5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dos1AWPXO4Am1k8LcM09TOEOHg27KyAuQr0VTju/qeE=;
 b=YD/tZvo3nPM+UwUIVZ6PTceC1agVG8/gtqkeRePnDWnhUcY/bIuq38toTnfWYX1VhWmNrcxccizcZ2cJGyHaFkupDvF9h72J57xfT8diiJQkI+fyd74flgQKNRrYJUUBSHxZop3sRLPuyeCI3CepAYvob5owFca1e4IyD7Al+D+uWR0mWRMeheRSd24AHn2ODLT8UYSHDSw+wtggquhxDuCeyTr5SJrf/gBb7VCWVRKIXOB4CtykYYg8YQYWxo32kYxrfLXn4sSgYw/6FphrqavG9hs+mQhQiWiR7wdFdVyv6QjfhGyLAKg4fpOnRyA3EsJqPulAtk/PgUK5/BDfmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1304.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:19::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 07:59:27 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 15 Dec 2026 07:59:27 +0000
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
Subject: [PATCH v5 2/4] dt-bindings: usb: starfive,jhb100-dwc3: Add clock number limit
Date: Tue, 15 Dec 2026 15:59:14 +0800
Message-Id: <20261215075916.107206-3-minda.chen@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6a4f4fca-29c8-4054-7833-08df5a815745
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	/CVWuCZ/eo2Qf/IAtijS91NaVgFBSTW7GMxtCeslHaHoYc1o5k1g8DCsrW3qkWzm0tkHwYsdM2hp4dhu6gLJgRRgXQ4Go9klB17EpSC2wpLW2E4fNMs/kSGDM2GCrwrz4uGaeYvYqDl+VKgGoQuu7A7lWFYoJ2T1mQphKi+vfr5l1TVKVc9QiybbiV3ECL+B3hVf3kBeqjBLWbXntO7fwcdbUbf/RrP6ITWGZuZ3rVBvrXlng8SLzlOAq2byY2GVqJhlzaalHssKkZZve3vwoZQYckYQRYUtuumZngip3RBIFk/0U/sc5HX2KoAg7uNMCEXV0YwxLVhMAPEfR/TSrHY0D3keSVSJE/R4Wr1M7GZosRWHlZiZIXscV96vyfoSPkA0Z1BhO1twDCJ7wD7mID3vmtPK80hu07BSkR4TKV1evWckq6RRH473/IP4p9MjrEewaiqEwzYr4YHDIbOR2oE0CpP0SjjlLjnbdttwNBrtqhiCBiBM187TatMeGlLG1oCNVy8UkAldsS97bHWgKKngSn4N0ahH5t1Mjsy+6jeP7IiYpi7dYRoK1BcxqHms
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VBkjA2ficEGtaUvV35jaLn/dFG1wBoD/31J/gwT3xREwle0u4t3aRR2zOrL7?=
 =?us-ascii?Q?B8GW8V2ApWvoxnRka/Q/sEK9LWKJs4OHj6ziP/h2km7rybWIfL2Lkw2tgQqL?=
 =?us-ascii?Q?M0cHH68UCF/tSS1CFtpCFVd94sATuJG0hlMMlNJPDrzwf79Y5tHfCTnvzLuJ?=
 =?us-ascii?Q?00AFTa21fL0I2DYkpc+Vi/7naqSfY2uh8ZShdTX8H1xyIlkwm1DEiRmzNOGG?=
 =?us-ascii?Q?B3KUyRkwzH4r/kLauOWvI2fViWjfmoujXwvsqvt5ikJqNjIruMszICuD1L5t?=
 =?us-ascii?Q?e9NRkkvfiE0rfboQ13YVr6Btb0fMz0LmjMt0bupuSNggxHmKXvLIcP84YAqr?=
 =?us-ascii?Q?ZwFUn4PzHe11IAYOg2+37wG/c/OnbzaV8Hht7JCH2Bv1pk4wLGIgFJFgfTGx?=
 =?us-ascii?Q?SWadN8KZ+AcWt6zctIMq7dGWrudwLZhX0T5QPG6Iw/tImzJDqoke5HFbFP/Z?=
 =?us-ascii?Q?pWAe2uDQd+xaUy5iUtDJRhOl2PxKHoFMlakzdtwLEnxV2Ii5GAos2qhoQaZg?=
 =?us-ascii?Q?37A3a8dTudQfDEv3zdQX3dmoXaEj6kII/bzLw6rp+J3fDV3t4HiJcKMqnNmx?=
 =?us-ascii?Q?42LCKAVO56vzocmNHLfBjgPLjyTzOT724uQq6i304E+1x/vFPBH/W4TcJNNe?=
 =?us-ascii?Q?+hHo/isjx/13r2XoF0k4nAKDH+edBuK7Uslelx1ntFUhZuqdHGpiNVfgDikA?=
 =?us-ascii?Q?0uTmSR4QUQbXWPVGZiNsEIZ+JjeyYOKj8yVmp3ALwzsGwYz3IkhLe2llSs8H?=
 =?us-ascii?Q?9QTHHoFeGBdoZmQ+LEaL5ekPmjleiOnzi9C8PxShDvSzDr8eAkIxO7s8/Dwj?=
 =?us-ascii?Q?WdYJZ9bGX+qpDrQK/1uBzW6NJuJwD6tiRGt1U3IngbwXF5D1ffF9ZEuuAWz6?=
 =?us-ascii?Q?F92E8Dwy88fBKAGKgfL3t4rQQOnbrNdHl6dzOyCjDQn+dakCEFtgjSe6xrjf?=
 =?us-ascii?Q?bu+9Z92Jmpbq+eAwI3eruIgRKEguW4Tjj3ua5cHExhPlSPxc3nMt8KB0+5oL?=
 =?us-ascii?Q?y18NiUAk63T8evK50aZ4E3tM1VF7ChbMtH038H4UWqExK1dsRHMsgciKPlnC?=
 =?us-ascii?Q?R23qoXsQQwxeF+jQ2yrRwMATU3raZ3TUBNtXh1GATLdqQT6kVSCq5fuNSWVm?=
 =?us-ascii?Q?4rc7rfvZEWpMdgO1Iml/N8KhQuhHCiyaulqROed4Pypgoa8/apKFQ4pcvnGZ?=
 =?us-ascii?Q?sxsaL0xOrycgdAmWPyukxmH4nR+OtHnXHfhh2piEYF37REArBSuw3Bq1BBbv?=
 =?us-ascii?Q?mqoFAFztfdTfM5kgvNzGZyr90HFortXyN9GQa8ULegE5P2bFwQk60n0x0gwh?=
 =?us-ascii?Q?7LWqbDd6u/0PYI7N69y3x+JMWv7gaC4D91UhGyTPuwV85kIScLHJ6JfwZ9QN?=
 =?us-ascii?Q?9JeRrrh0EqnGieRh05YynTlfuQWnBdQPlAPJYookmXycbWFOzXM13NwQJ4f8?=
 =?us-ascii?Q?WJYfwTWQjbJTx/Hy4rNvsy124Ued5t1Kt5ZbxuYg252jHzWo1IFCqAtKhHX3?=
 =?us-ascii?Q?S4gR5JVbY6W3QUODoZVpnpHZq7iNx6fj2Ws9Mx3UpsFxvTn5T2usuUau9DYC?=
 =?us-ascii?Q?nbg/QeIUwtqAxxX6LDY7rXCERcMmUq3MKj9P/xfCQuNuvtxUPxG9p4KJHkG5?=
 =?us-ascii?Q?VAgk+bT2R7M2PTRArmTegzB+xi2+wU5iV625VL5aB1bqRY0vw2fY8KjXfaC2?=
 =?us-ascii?Q?6dsVgVi1yrA3IYDhov1XDQNGaNOPb86JZuO01ldHSujLvVJOkkL4lnxoSYNa?=
 =?us-ascii?Q?PeTxXBvkw4uuvw18X0b8rQQ6qSir7X8=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a4f4fca-29c8-4054-7833-08df5a815745
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:27.2511
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 08YZvmYuqcnXC9pFUbsBlT11Vyxv6oV7f9SzG42O/vzmR+F48/0/9C4QInK/C6WwIpkDiiSJ05msi9lZVMfhskT494dVCBvYhCnpDReSkoI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1304

The JHB100 device-only controllers are connected to a digital PHY
adapter instead of a USB PHY, so they have no reference clock. Only
the "main" and "bus_early" clocks are present.

Allow two clocks for the controllers with the adapter region, keep
requiring all three clocks for the DRD controllers, and add an
example of a device-only controller.

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/usb/starfive,jhb100-dwc3.yaml    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
index f4db0186fb35..ba67f264778c 100644
--- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
@@ -35,12 +35,14 @@ properties:
     maxItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: USB main enable clk
       - description: DWC3 bus early clock
       - description: DWC3 ref clock
 
   clock-names:
+    minItems: 2
     items:
       - const: main
       - const: bus_early
@@ -71,8 +73,18 @@ allOf:
           minItems: 2
         reg-names:
           minItems: 2
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
         dr_mode:
           const: peripheral
+    else:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
 
 unevaluatedProperties: false
 
@@ -89,3 +101,15 @@ examples:
         interrupts = <105>;
         dr_mode = "host";
     };
+  - |
+    usb@10600000 {
+        compatible = "starfive,jhb100-dwc3";
+        reg = <0x10600000 0x10000>, <0x10695800 0x100>;
+        reg-names = "core", "adapter";
+        clocks = <&usbdcrg 30>,
+                 <&usbdcrg 31>;
+        clock-names = "main", "bus_early";
+        resets = <&usbdcrg 12>;
+        interrupts = <106>;
+        dr_mode = "peripheral";
+    };
-- 
2.17.1

