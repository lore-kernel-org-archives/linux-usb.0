Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709671;
	b=B47Hma6s58NpiETteXHIrLNe2gw7JywbBF9m784jx3OfILFZxwv+WpI2LqTEmR3L7uUA
	 4BGJdvHjf41twIF1T7ctUAaDl+j6Vj+hVLWJtmZpff2Nz7PpgmoSAuajqiDGb/5RqUIxv
	 xo+wNYJRSkzAExpCwqj/qBD5TeCoh9ZjaYqzJ10kGVGRgvuTyow31f68pAB5NxQb4wbIj
	 i0RZNdZv6m+BkDB1gFAm1evPUk70rnsPVkDpXfeYzNTKKWLCl5gWL+Z0f5pSibBOmqDwt
	 j/ilB3P9iOZI6U1FA8Iemew0UhyFYGJ5tKish2NovLeTX/u1suNiX0B8Om7VGL3Ps4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709671;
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
	bh=8Vd+0C/ma7cWaghZYjms2ALVt0xjFqewbLCvQhcM0xM=;
	b=J9JDVFAb7lKvXeaxtE6qOitf+8jgKiF0A0tN9gUWxUTjWYgauVt8GuRdz4B1NpzItab+
	 +qorRl7PGwzj33XMZs7mSI7V3Tk7IcNK47c5hUDk+VYt4e9sJ0Z6uE/wJzbzF4bOc/WvH
	 /SqnZbugz+OfQoa8syC1ZsGSNqMl9X+hiT0cvbmFgkwkISHjVrmqerVS+OMc0RzUQ8Rqy
	 qEKsGkZFb9drx+BBdeB84O8LurDLn4OOxnvjEvcCapT93aRwIGaIVgvgrds6y4LIx3Zm1
	 S1b3xMY5kvgMIIVBPYGdt+/NkSlTzplDu1Grb/4OVebLWI2B8cgUuZmAJqTRKBWWATg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2133.outbound.protection.partner.outlook.cn [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96172606A685;
	Tue,  8 Dec 2026 06:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96172606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MR9v3g0mylWDQImdxcuImR3x24eL87K3VrlOX4mCSZhqPBny92GvoE1N0hd/zeTvQRxM1VmBRArFrngfBTgVzSaSKRXVbvezlv1NxRpFmfOoK1HJn6omNFU4/ocKuJpEY2u9KC25ELvFHFBzpXNEZsUGHQ7QQRMqEXMXr3lT/uREE8MfLcc5ho0ctWVGzn42m1Yntw2aa8JFSFfBUD473JzvlTFeO6aKQ6idbFsbYYs3AuCpTmFaIRcVWrQkGZqGnOWSjyBwVfDBN1FT0OsLwBTV+9XdrHdOPnY3bpKR6KghruzaVrThoJTwrvkK/COhdGrB3j4WMnjxcAcW8HqCqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Vd+0C/ma7cWaghZYjms2ALVt0xjFqewbLCvQhcM0xM=;
 b=QePNMYJudfdEFi29/mVO/2J9MF/KyrSZhK18WCn4jE6q/i5WuCzaBYvXEo0tv/gJPXO+KSetuW/TVx4BSnTITPr/USnY5IDlmdyl2/omjhfNvTr/q4YEEmX3Vd2o2DVGS6abtDCtjvHlMIpS7g1cLXra8Z26RcJbS/kV7pBIFVkpzBoxazDVZpKME4bt2J/WXV/ES6Tc7vB6BsYvf/AcoratMFh4cTaeOC1YgjaM5iZ14ojq5w33qDWaVUPQ5+ao4GdME828xtcHDrDcpWRnX9glesRYLRbZnaQEOiuyh7EeI13v4Mw1/EyVU7N3HsnwD36xbB5WF8UQnecPnSxTtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1286.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 06:00:57 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 06:00:57 +0000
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
Subject: [PATCH v4 2/3] dt-bindings: usb: starfive,jhb100-dwc3: Add clock number limit
Date: Tue,  8 Dec 2026 14:00:47 +0800
Message-Id: <20261208060048.53286-3-minda.chen@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: eea726fb-0cc9-4ace-4006-08df54f0a0a4
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	OdwHxEAOzPMLxwhnlif9LIViY/vCUf4EUfcrqZvmFJTw/hwVqvx6h80z0m97WfG4YOMyjIr77B7x71epALUyJSIbmrywB5Bd1maRSbAOsiXPMM8+eTk27u7Cm8q4wx5z0WJYSFpQNstsIEuLEgLBRmi5o0KIYavEYQhVi+LFUyZUyeNITumilrxVpimK9yyz4TO1K+LTb7yTkN+PoG0Z5PW+NXhrHMIy94co6S5scZ977NGZiWohY82EU4mc9Knrl8D0j5GTGCKYegxYwNMhYn4BQmKkZ0P5KK+tWw1tVU/bvXm6wwaeu21/9FFHfQUPPz8QedeOzDyaH/Fpv7LFrr2A/mcuoxKnAlAVMri47vFlItvfzMH29eQiLrJKxG1ZahlAqEQ+UE2gmhg/z/sAjqJNwk8pXNWTuUAbObZG09WvQgufLizmaV3BNK6zyMNyd2pdTnc/MYXyh2gCqvH2KQt9WyesMPVN7ELg/izymWB87MblFvynxVlhF6mBHaCIm+yuypCpDm+qFDi9433o/2ieZ/23oHAc6r63dt88vKWxWiF3O10S9Z5pt6AQgVc2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m6+qDfUjTquXc8G05UXMpui/Ao/EgwMj68XHZsCyoykv6G1Nrvs03TsZ5798?=
 =?us-ascii?Q?PUfaHOIMtgwkMfKLxFsz/bNdLCQNMy+5pSHqlp47UFTRBKQJ2WMXA/LwxGZq?=
 =?us-ascii?Q?YeV9CAUd0nRffln6M4AiK+2B57LlQoHHos7ASKR+f8PtvacWt14tJofrHxbX?=
 =?us-ascii?Q?ee9a7ZuhY3X033vm9KHw1oJJAE6wCp4zOHuTOexE9/bs2100GKMXzFD/slAE?=
 =?us-ascii?Q?deC0EXKHiUMywIvIyuV3JsHT1KMiDoz2GW4rhdNbhJvaHwl+EMuz2xiEF+hQ?=
 =?us-ascii?Q?M3kXKRwQGBBAvCgt/8cDPtjS2VC6NNLqSbPp3rCSivgOhAN0wZZAMIG5J5rE?=
 =?us-ascii?Q?xRsX0P30+W3OADRQnd+RjY581/eDTxj6CQ0mPWe0TakyGmSGAlIMQemZOb1m?=
 =?us-ascii?Q?VMeGvmzqiq2LwQPEyGCnCLHQav/oMiPOkAZ8joFMHm1c6SCsPZL+8gtk1O2P?=
 =?us-ascii?Q?K3aLw+5ShtY3ZTGPbxptuwgYZ64ff11Te59TI5gavnAMoL7MzRuzabAPmgHl?=
 =?us-ascii?Q?8zH0ex9Op/NiMA8T+Cz76B1bnU+Rj/qAsUZbyJPAiPZwoNZANzH2DqTpw53T?=
 =?us-ascii?Q?8QZBni9EcHNV0KYWoAvojnAvONFS8tcGKynfak4NpolSqL4oyQqXCS/vsFk4?=
 =?us-ascii?Q?cnY6OPf9sENydMnD18DL9vy8wpOjXDN6NmjMBZsDjFqTYIrVS73PLgvC3ggv?=
 =?us-ascii?Q?OjZgIO9+3+YL9P8I4Wnsv16yQS+rpyDRyJ/iMfao2/BfdVumu1mUySVxlsYK?=
 =?us-ascii?Q?vvwokR0lX3opEhfkzP3VFNDMR42d3iggwXnVC1pP2iXCrfkNk9gY1yqaBodr?=
 =?us-ascii?Q?KbqHpcmXICO9qBvIB0CiX4xY94ajcB8ILoUdlfzVWBAwUzxrjL4qQ14OsO+U?=
 =?us-ascii?Q?vBYffrgzZsXZvpMZxvMm3Useo4EuAvocHACuDGcDOKOKVsj/PFSjLtTjKtOk?=
 =?us-ascii?Q?1NpaSX2ffg+sVSoO108xxC0Tlq+vEX/0hfwenfMTdn6PuqM6fRW+gwrTV0nr?=
 =?us-ascii?Q?B45Yo0vDZW+VuW4MD5s9kgzcbBj8fC+co+8QN94hHshsdJ+Nz4unR59aKcg3?=
 =?us-ascii?Q?ntSO9+hRd4C0RuETKGSlusXZYKYEqwNU9onVjHOQM5oqwPFvROljRL9L4xR2?=
 =?us-ascii?Q?0f149OXJb3S3ZGw0Y/ibqyulnze+zdmXZEPvQBL6Pn7mhjZwnDU5GeGJSP3I?=
 =?us-ascii?Q?f6lTYJDLnbRuKL5pzuwJVI1cOdi5c4thbEE1vV0+8JLwB2E6TAmtuzPc90eB?=
 =?us-ascii?Q?WvlrYKsB8L2yms7wRoGiN8z/UkLcJLo+mmwFMZwVPsQaY7HE7IL+43PfIlc2?=
 =?us-ascii?Q?l4nHPFsf8hgFBiNAsGGefKEvqNYg7ErZ79sIS6YrufCB+zR7zZupMZduR+5F?=
 =?us-ascii?Q?gX69OcPibFpx6XiwkcbovyYWkjpLuMUT6Z05TmPhw7LEDNOlQ3kUCKc8LdFE?=
 =?us-ascii?Q?utSpwGRVlQQFeJAWjleGv0WU6whMF9UG82GObQ7f3S1CxsBNQKybFVAGwRwN?=
 =?us-ascii?Q?I0N1t+064fDkEL37Ms+olzZhmGW7V2Wo1rK+I4XPfNG72lwABEBFU1MT9WTv?=
 =?us-ascii?Q?WxFiIJ6wxAwEOHlQmSKX3dMSTMZv4f9FZ+r0SSZGKEll5Fo8S8bjOQVErA9I?=
 =?us-ascii?Q?ECvLXhUylyrz4Yd6y/SVALFSS8CIO8qvuC9OUNoODLKsUvi58QZ/huhfU7pF?=
 =?us-ascii?Q?kQu5ZwueO37Ov4fpXhMUNuEuddmoYbdEZjuFJ7sJtZ7tJkxeAshznU2QbsrJ?=
 =?us-ascii?Q?5LsGHLHOylRSU7yxd/g100Cce0W3nEM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eea726fb-0cc9-4ace-4006-08df54f0a0a4
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:00:57.4878
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HkSVUYMUy83EkD8CJ823w3IGvdEX+yLv0YuSskJRhExZMaplQKnbGQiCHuxt+vQCAR4B0WiGcYU51fqf7mg19Eq2ieY/9IdX2puJ1hFOEpg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1286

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
index d9c492271271..1761fcdba132 100644
--- a/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/starfive,jhb100-dwc3.yaml
@@ -26,8 +26,18 @@ allOf:
             const: adapter
     then:
       properties:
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
 
 properties:
   compatible:
@@ -49,12 +59,14 @@ properties:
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
@@ -85,3 +97,15 @@ examples:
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

