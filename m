Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709671;
	b=jtaiu7BSd//6nHJTQJTdCSxJ0dXSkETXJQke1hVNRFTno8CjzcLuSlDwPf8abDwTiZK0
	 kuUXEt8T5SaWET1lnh+uXZWb6q0Mq0407I3NLHvOrDyeOu41Fuc2iyy2GfGzxhn4IpHK6
	 s4qOxalMgAQaiX9vh/AA5j0ZO9lFiKXACUNKqe1z4AzOUVXGQ8KHa/3Bmu43Ljp+GN/c8
	 57q4xyx5JDT+Qcel86v7Giu4SBrjTd9fZqwPD0myNtoXas1XdnWaunk7MwDKcU+6bZdmX
	 WD7Y8vQoXjFW1pC6aUGdwwuZJcdi1J2VN034KULSXq2ztIWp3+406TPTI7sTBNa9XuA==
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
	bh=TgyK8/WwaIV8dbDDtUy6IboYpvr6MrS3dspzunLfEDE=;
	b=aT7wyOPZVxQfg60Kchq5+mESoP6aSbovhEU23vw0UwCl+JGVuUIIFCwhnJYGeXQeK7g2
	 bg5GwMWluRDUhd0dw+7RVaJC3mSVT3SnY1Xf+F4uq9G8v4PdC8+s/Yl4qdl2Sn2V263Xe
	 vqElHHgrJTY7NLrGoZMa8ak2APnNO7anBxqWEHkoF7kwk2be0SkNZ7hB2HlbKWwU1zxxH
	 6cQIOXw/HVqJGXYO+XtIekVU0le/vc1H1nwWNcQBzmq4cUaEuEaf3TI+LMGehK0C9NWOn
	 4IVXBrpcEDJIr00zz1wsNk+ON5zLrbA18Pt6uTctVpmmdWQBE2geONdxs9hGqvic5yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2133.outbound.protection.partner.outlook.cn [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56999606A693;
	Tue,  8 Dec 2026 06:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56999606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lQWm9NajLrQii6A8cjAA6cLWEVAMAx+GCG1ThiTYk4T7l0vodP3d5aJATmcxNeBYiOZm/VK6oScqkM9qS/7f35Pw083wJQtk4qTdeqA+zDfgd6X+FtBba1PIZ7Dzs75iS0FQPO+g1cf5OwqILtIzOoituSs3MpcGWJmvJ2o2LOQiK5XYbm4cZ+VCmJE22FaFN70xxbldqqQD1Fx0s60NrVkiGC3uEJf575Y93Td5V8PLucoxnlBdTi26TKhGtrkriqrM2xngmj8DGlsrcerqN/BRfgnaVU11hf1wzw195HrDVl+6DDB4Cg+Uhz8RgytuS+zxIno9iTr1Igua5krbZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgyK8/WwaIV8dbDDtUy6IboYpvr6MrS3dspzunLfEDE=;
 b=HEaD9DgRd0fc6hBbvGjqdjF9jsrjNvfnSoy0PdmLQzPWdQMxJMEPPGRJJWMVEG3Qdjew25gGxGILga4Wj0+2KBJWR0vIQC/ANeYmpSbr4+xbaKgMqXVSmtSAntqDEKLiUpbZAlmeKMMVF1sloD3h5m1cFxgEJ5Qkne9n2b8rR1UmsfsxCmpp45glPbxSlbHKjLMI4+n1BIz1tQf7wNCTsHed9FIIGsAmTghCnI0668MuvF3qNsToaS4No6CSUHO0ILewD6GonvIgJzkfUsg9Dy2wBIpRl//9/LB9KepkPfI9ScGJj/h6b5s2O2Mqq5btlvEKeKD1F0Eb4wT6SUY53g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1286.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 06:00:58 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 06:00:58 +0000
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
Subject: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device adapter port enable quirk
Date: Tue,  8 Dec 2026 14:00:48 +0800
Message-Id: <20261208060048.53286-4-minda.chen@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9fd406a5-6f7f-4ea9-9269-08df54f0a112
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	HcJKcD2jriywzE/jaYeIbEmjW94KukRIlZn/kSYsnrWKeu2zKzG+2fpoJAk1UuasH0WXZCA7TjQ7igtKFJRedO9o1GRWKEOz+0vE8xEQ2rFfnxitckgeFm0d9M9yMBHv1xV4Jo4ZIa2EV5JHWSY8Hwi+Z/R6pap2vtFmIfsOUEp6qLCeWDWyrQSlIL8T9X+1JV0ZrFAQIwqJETU424BuaiLMSU1Qa1hZCaLjAoHBacVEYNAibWRSs3tJccbE3RgMAyRRKlVNJ0+jZxroNzWWykvFpK+imW2iwYWHuUhvD4ouGTx3Aphy7vqb4y0eB6Dq3Fwm6LpB9zwRmTheCVIgbsGI5Odg8cpx5Fc8gLb5IU00/zycJlqqac8tkIDeLJ0qnGY/qbfpksH9SqtgXnujTfXUmPoFm56jH1sDCsg9AjfRvvgD09AsflF1qg0ypV6jrq98vbDnBglsaV2cxacWcwahk/Wo/LhUW3OdoeXagH7wMoEObUIrWd9VXTcuC0Q/gFzNEeglX780OIfD1t+wctxuvrt+uwfKyw9IY4hmCyFalhpkQQijOd5vV67jCOxh
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?w+S8U9+G0wpw3tP6CUPHmjmozpXWN2S+SLisclflS5IX1e2DUqyuKwTLQszD?=
 =?us-ascii?Q?pRbbJGEOVWzijPcscHAizrcoYv6NnCQATR15RFwfPr640FMCr1YNcvk+Yrub?=
 =?us-ascii?Q?uiij/bJLjuAtMMcKUTf5JJtBTRFjvhxCHnkbhuh3rvSff5xEJiwxhlDRTmXz?=
 =?us-ascii?Q?/AjcQXImG0Tii96Fk7lXEPA7Oz32ReJQrEi0eVta9nCBVSjMc5Yyj3y86ooU?=
 =?us-ascii?Q?Y4j8zI1F6zzisTMcqBtrKpSpuu1Grd6A9n4NV7v85gU5K58A3QavGd8aHB+W?=
 =?us-ascii?Q?MkzR5z6AtwLtVK55A8/fMp3Vfq/heX/ObWNEj03V/U5j1Tct+e9+ER8xekjj?=
 =?us-ascii?Q?L68bAPFhJ/+vko7Y7EsekFwK2kitNkKMyUzUvtwId8l8jgvutYhRm96Ul/iW?=
 =?us-ascii?Q?PJb9R9b2GXnsTgn78LzGqS+M5gW/dQ+5jti2hYiUAlax0hkCkvO2S/bHUzts?=
 =?us-ascii?Q?hNBvVwJHRLtYkyvxqYlqrvTxun/iHL3vEEq67+8pN2j82jG8HAWGaabo7DFZ?=
 =?us-ascii?Q?5jwgJK4+Y3QJCtzO2w4zFgb/WCciyb7zWcGxbtZIk3v65iROy9jVscL6Kb0D?=
 =?us-ascii?Q?tnH6SnQdsXsbKrUjPOwBsHMpCQicYMtiV5S6hBlV7jiT+n/8Te9azusaB9z/?=
 =?us-ascii?Q?1M2pZ3ucAU7Kq2tPDFsmcpqqEOdD89mZviKDX7GmGUWHZftZUSOaXES+RMRi?=
 =?us-ascii?Q?5Do+wr6k05rtwACxkFNb/UOJ++sMn+Ie74NR9MN0asL54dyHqx0g2+f+WL7w?=
 =?us-ascii?Q?fPjtUXBzwVxnqarNt9YhuBttFkkuznOlI1Vz/5+zHEF3sfGv0TMRJKLKLmAP?=
 =?us-ascii?Q?ooE3XpwQXidvvWMRDlT+Vu+QZvKzYwlVjYSv/S7s7RtRGk70VwkixSKyCkCS?=
 =?us-ascii?Q?KR8DGjD0CyJv5L/cxAPPP+K32GgFVrhBQ4EKTY7KYKXBZp+11Sjo/8dSYB/U?=
 =?us-ascii?Q?smpRJS57CUXunQxfxOyLAZW99ygpa5rIj2FbgTbKdCYl55P4bTh1Elh+A1uu?=
 =?us-ascii?Q?dMg1x9xE8S2NdbHnfRJQagYYDCwiPaMS7v9AgFSyxRilyk11d8yvhi9iDjw9?=
 =?us-ascii?Q?/v4hQUIQ5WEVajF9Uj2r0h12FO4qKC825qjtoaxv8/MxIjJpcet6WpRaBp48?=
 =?us-ascii?Q?gB8LS93wVgPMbPUs3GNAfiq6DZHIcjMHH58xKHLI9xM6unZn4eQ9y5tmkJo4?=
 =?us-ascii?Q?QKQXNC5VPbBfLcEA2pbIQDKZTxjjEp0on2GJL1nLU6GbWxRSc70qcoq8yatF?=
 =?us-ascii?Q?pPXG0nt4HTvcSdlXKL7TYwGnfmDDTv+HjPRYtub77DR0ibIOIFL498ZpVs6M?=
 =?us-ascii?Q?I7e4oYXFIf7/swMzCmyxxGCIPmTqBzVklqA7ADXWFxWzXCvadOz3BR2uW4fy?=
 =?us-ascii?Q?cvcDy1ahBvRXgvMFu34QFLp77QmjHyYgmB80L4BpUBQm1yR+3kOqKQ21tXo3?=
 =?us-ascii?Q?hT0T1o3430P2zf1vQueOW2af/ARwx7ND2bTqu6CrZt+d6xTLjImDv+oCYyC2?=
 =?us-ascii?Q?6QQeZ459ZbMKYEL/dHqBb4TYPLRrcEfgl0fK6fSJW/AksWfG84nmRFJQYiwQ?=
 =?us-ascii?Q?eEDv/zXktERcl/uTsH4PnObNNaQp2nT+0Oci65SBg7WfEcBhn/1GK2g7pRK3?=
 =?us-ascii?Q?J8BZXhponC8bcLsWpsToNtPaFSEnDdaabsSJzMunuBnY4Mb/Wpj7ruFFn3IL?=
 =?us-ascii?Q?Jer6W6JG94vCojU3Wi5vA0QsAvVpnXFaMj5O8CB9UWUzuDqiQR0X/ylD5C1t?=
 =?us-ascii?Q?3Vcvsp8Rq2lmCCRiJDPFRbDTGJxhrA0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fd406a5-6f7f-4ea9-9269-08df54f0a112
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:00:58.2087
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rV1PkjdzyctMftd+nEUEiyuDfQv4ruWwlM5J1jHzpxZ3o2e5kpRez1npWoVNEygFq5+nyRoJlMqc0XA56/g7OWcSn8CnbLxLm0XVcVsAPHc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1286

On the JHB100 BMC SoC, each DWC3 device controller is connected to a
port of the xHCI controller that is exported to the server host over
PCIe, through a PHY adapter. Setting the adapter USB 2.0 port enable
bit asserts the connect status in the xHCI PORTSC register, so it must
only be set once the gadget is ready to be enumerated, otherwise the
host fails to enumerate the device.

Map the optional "adapter" register region from the JHB100 init
callback, and set or clear the port enable bit from the pre_run_stop
glue callback.

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
---
 drivers/usb/dwc3/dwc3-generic-plat.c | 48 +++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index ca69ac0eb07c..ebcd43442fc4 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -22,12 +22,15 @@
 #define EIC7700_HSP_AXI_LP_XM_CSYSREQ	BIT(0)
 #define EIC7700_HSP_AXI_LP_XS_CSYSREQ	BIT(16)
 
+#define STARFIVE_JHB100_ADAPTER_PORT_EN		BIT(20)
+
 struct dwc3_generic {
 	struct device		*dev;
 	struct dwc3		dwc;
 	struct clk_bulk_data	*clks;
 	int			num_clocks;
 	struct reset_control	*resets;
+	void __iomem		*regs;
 };
 
 struct dwc3_generic_config {
@@ -42,6 +45,44 @@ static void dwc3_generic_reset_control_assert(void *data)
 	reset_control_assert(data);
 }
 
+static void dwc3_starfive_jhb100_pre_run_stop(struct dwc3 *dwc3, bool start)
+{
+	struct dwc3_generic *data = to_dwc3_generic(dwc3);
+	u32	val;
+
+	val = readl(data->regs);
+
+	if (start)
+		val |= STARFIVE_JHB100_ADAPTER_PORT_EN;
+	else
+		val &= ~STARFIVE_JHB100_ADAPTER_PORT_EN;
+
+	writel(val, data->regs);
+}
+
+static const struct dwc3_glue_ops starfive_jhb100_glue_ops = {
+	.pre_run_stop = dwc3_starfive_jhb100_pre_run_stop,
+};
+
+static int starfive_dwc3_jhb100_init(struct dwc3_generic *dwc3g)
+{
+	struct platform_device *pdev = to_platform_device(dwc3g->dev);
+	struct resource *res;
+
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "adapter");
+	if (res) {
+		/* usb device controller with adapter */
+		dwc3g->regs = devm_ioremap_resource(&pdev->dev, res);
+		if (IS_ERR(dwc3g->regs))
+			return dev_err_probe(&pdev->dev, PTR_ERR(dwc3g->regs),
+					     "failed to get adapter regs\n");
+
+		dwc3g->dwc.glue_ops = &starfive_jhb100_glue_ops;
+	}
+
+	return 0;
+}
+
 static int dwc3_eic7700_init(struct dwc3_generic *dwc3g)
 {
 	struct device *dev = dwc3g->dev;
@@ -231,12 +272,17 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
 	.properties = DWC3_DEFAULT_PROPERTIES,
 };
 
+static const struct dwc3_generic_config starfive_jhb100_dwc3 =  {
+	.init = starfive_dwc3_jhb100_init,
+	.properties = DWC3_DEFAULT_PROPERTIES,
+};
+
 static const struct of_device_id dwc3_generic_of_match[] = {
 	{ .compatible = "spacemit,k1-dwc3", &spacemit_k1_dwc3},
 	{ .compatible = "spacemit,k3-dwc3", },
 	{ .compatible = "fsl,ls1028a-dwc3", &fsl_ls1028_dwc3},
 	{ .compatible = "eswin,eic7700-dwc3", &eic7700_dwc3},
-	{ .compatible = "starfive,jhb100-dwc3", },
+	{ .compatible = "starfive,jhb100-dwc3", &starfive_jhb100_dwc3},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, dwc3_generic_of_match);
-- 
2.17.1

