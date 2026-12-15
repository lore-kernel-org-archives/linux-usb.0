Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321582;
	b=2CVDYqZV39Yg/wVWwode00/vVtS1vUUu2kuDZvq641V8kbMFclTEntSXjSIzVTeWrTs9
	 XM0L49t4F2N4lCITIF653GMBiP/Dl6uK6gIdiUVK3mGrhbb3UUprPGepWRu6DHoTGkSM+
	 Phqtag8SwQ8voWqbq15TgcTLY2xPq8ceSrMxilPftAa9bKfpQkslIwrlATBW5nUBtgq81
	 T+EkSZRt497acwlFG0wXfiyZvxwS5PTIJ0tv5HhM8gJOuiikA6OEslbXLLyIbBkbKINFW
	 Ewk4rDpsL5FPklB/weMjDFAsAK0TWmGPfyGhlxRkPJy7WQ5Jha1UU9ipmAI87i85xfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321582;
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
	bh=wvUWBQLv5aFDgntUA070JfYFcg5faf6kTDqJRBXJEs0=;
	b=1WzKLjHD8C1EDssAGRlFbGSjUwrW7t+QOENExocLNdjRAfA53JlZYu1K05h2sxox8CEv
	 e/nn1o6FJ+dqsIVNQGmdJcs+oEB4+Y/XevMkd8LT/zVmIz05CeT++zpIAshkpKdkCsdqO
	 or2Y1G6ZROtQhCRqdFzhL+y5wpmneWtv7oekjBK3CBT5q2p7bbO5cx8wEZOxPAr7w378l
	 X/n09ie+/E6KrOvnQlL64M/Ww2fyutzN08wQ7MO0hahKCmovKrzNZi/Sc51Se7Z3L9W0J
	 ArJMbbFXPMPmjvM2xCMiSFFEd1UgD5o4EgiM13etqVTyi5OmYw7ZQG6DkjuRhEup+VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2090.outbound.protection.partner.outlook.cn [139.219.17.90])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B69606A31D;
	Tue, 15 Dec 2026 07:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=S3xXwgeDsMJVsobDBh7GimAbenhYpwVmexmZK6qA/mF8FLT9s2pjkLu5HPOuSI7BRdQwr4HsESsR9Lg5hYSdC5F/i7weq00eo1wxyoWc7GC+aJnCnoFNysIMbC41P1ReZf5oMtdzs3uhI4zjadC8oGg3055B+/ISdlr2ZR3sgHMLfghqknXR11Dxy/s4FThPbaspgy9GzoRmCB/W1Ha2dDNDRm/xRiHp7/8bqYMPCaGiQCFeHTQf/R1ZUXTsdhDEY4gF49Qe2/nMnuyxfb40ft69Q9jiTMtF0BN2Rb4tEeC69Qc9YONue6v+rb538Lnf3D1qMnBVzra1SVz59hL8ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wvUWBQLv5aFDgntUA070JfYFcg5faf6kTDqJRBXJEs0=;
 b=nGi6Wq2SoAjGZnrad92qgdQ3ugsc1RPKEScZk/hqOnSmiuodF0ZekgSksSr00E7n03R5MQp01u2RPdHcfG2iHPCNH7DUPnWSoBXfxi4aWSyjbW8HJbKzU4gB6Mqsa9oeVTQRQqqymdudoSek0XlXVDWJU9ndD6NQ6AA21Vsz41Mo+m6mqk7twAt9LzQ+tLHfON2kCgEogyghk4UW4bZBOLQnsP+mK0+4vqDvbOGBQBluRI3fxSmlHyODsYApdQjJjWYqYjkQDFNULzq5uJd+CfUPcc+dRKH8GYr9a/7wuygQHHvc9l5uicgQPIJzVWwmQxIISIoAHkD7NJpsiyJkdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1304.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:19::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 07:59:29 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 15 Dec 2026 07:59:29 +0000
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
Subject: [PATCH v5 4/4] usb: dwc3: starfive: Add JHB100 USB device adapter port enable quirk
Date: Tue, 15 Dec 2026 15:59:16 +0800
Message-Id: <20261215075916.107206-5-minda.chen@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: bb9e8c77-7206-4cff-2ebf-08df5a815851
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	95rITQh6G5nHYNVBjo64MaWIYAw2gREm0GkjZaBeLRQ23l6UjIUnXf96KcV3bEs8UG3T8N8MoKmHIy3+QXjoqP/vGovUBA8+NvPB0XzYOK6u6kvV7f1F8UUakxf2hvhH7SFI3rtbzuIAO3xj4J/+q+ENpU3TxT3stUq1BoSzfqj5dzbhkkocv/AZZI3F5nT6AN9RfglCrS53lSYzW5hAcQrKEVcIF5ealGKLnuW+Zn9dZRUaG/GsCuKMCWG0/25Va/+TouJEtpfSL3KZNRhVb5b71LiWlS+m17ZoAPLplWRSSDtwaAVaNbiZ8RR2nJ+WecA0X0UjkQZuWL8SFlX96DGlTsURJwIAJOzErPaykVR232V4bMeBvcYAu0GbB3VJalwTUdErMT93iw752xRWYd5lGSU6Fh53RM8Kj3xyfVWAxgL8nmAFheXZgv1OlVWJ6PV9BinCHd/32JBGYiDdPeU1NVwvtXHJgKMwNtmRAwtdlrDG0zc8wTGoFWNOFhn9TmBq7NGD/t0stzbUiwt8MHrr46KF3O0NSPh4TOOV+GR6LXL3MalryHpEFEFrFEcJ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lENMLRPyLRmx8YGcVVrNRPSDFgKkEXvRdo4+6f51n/bk+cyaN+lqlLIZ6Z/y?=
 =?us-ascii?Q?tk5kyzNDYXsEbPGmP+tBnVFgwp8YORLd1IWFQmfhKF5WQn8xXylBtdXzjEWl?=
 =?us-ascii?Q?AuWS7q5Via5AwRufDgGHEHsJPmkiW0KTdCQZ8Nz1Fz+oQvJooSr5kyIvPPBK?=
 =?us-ascii?Q?1IOrE/XIF6X+n4g9hwzvZjEOYsynuDSPxqYzjfIsx1vfbbuGo6mJ5Q96LnJM?=
 =?us-ascii?Q?Rq93G4mTvTvIgT/s9GWwRuedUAJcByrtdHUCXjoiD+zTwCWryRt8diEDf6Vx?=
 =?us-ascii?Q?+wr298p97HUZ5ju3p4k1+W9cB1nk/SyhKMN0NZeQRxacX+lMpZ5+X9qBnlCu?=
 =?us-ascii?Q?ZZ6dIhok0Tq16PLSn+o7+9lyJIJUy+i6zd8YEkTeAQqkvT/ipX5BZq5jWTJS?=
 =?us-ascii?Q?hYCwLGprzR5IesBCQ4GgOQOUQKq/1EjVkYnvc08yzek2lETqsOVzas7+TJN0?=
 =?us-ascii?Q?A6B8kYFP43LMSOoZ9gfsU4I9rUZFC8TbnrUA85xZybwazio9WX2tE2iFWpE8?=
 =?us-ascii?Q?P3tdpaUrntqAl+Ps1IuekD5g9nbeQsCIRdlqdCj6k8FBWEKTX0Q8iZekyfhC?=
 =?us-ascii?Q?k5gbB5CY9ySXO0KEHbDTUYZ3ma7Nj8U1Vneilht690Yoi+xlhSyvajL9Yep/?=
 =?us-ascii?Q?dAXwJ+CHAfjHpRNuVtcr5l6SlRx+TXWh+9zMC3+rXtAZ1ocbTxPgthYGkD9m?=
 =?us-ascii?Q?q/Wi1dPOkgrlCewwoLKijgDx53MB52fxkvoAO7SSbSjS6mhzVOGljNolJe4j?=
 =?us-ascii?Q?Bk/ZkAkREftFmhaedmFJ36tcocPGOCWmJ+U70ozpq9AwjABnnSpXI3fzVcMQ?=
 =?us-ascii?Q?OK6eSkCpaBYZfqOQmKn9jQ/+QwhmW/aoefWFHGPN61FsavsKQwMAa3UsJgYv?=
 =?us-ascii?Q?tQfiqN1220tKTS+Ly0JyObvn9tAxJreWZmglfXJ5ciTGVmdYxjhIVPWS4qbr?=
 =?us-ascii?Q?LL21B/NH4UL6HA1W4CxL78FW+WvkQb9IQknwfo5T4dhZU0WAmXyU+lIZxBrl?=
 =?us-ascii?Q?drJyXA6UtVbbGdEm0jx8L511HqB9lCUTd0r8mUIww6196PhaTG4j8O5DHAAr?=
 =?us-ascii?Q?KugOyMr7DzOj/zz96FtKYz1gj6BlXLCRT7zYeAUwk7ZULFMPhDj689FMMSW/?=
 =?us-ascii?Q?GsCfPugjTT5OWqj8ac7LSfIYnt+LjS7S32AIiRoSETzRakSE33imsFzxG1mS?=
 =?us-ascii?Q?xwof2Wm75ydEIe/xAX+CcL0fvd7rB+xEzzArmRcaxfld3x4kkoXNk4lyxE09?=
 =?us-ascii?Q?F4/dTlBV2JFnVQJkfjiTIWc7tLXaNi0LrLh+JcvqvX2Bf+OHs/MjMiJKgcnN?=
 =?us-ascii?Q?43DylyOIB+vD4/Uls7xuYsCw9iZoaJO8tu3Os0kRtxExfbL9E+Gdp8kT73r6?=
 =?us-ascii?Q?ad1pN9l3nP6zr3bXdL0NfYGKfkyJ5IF28sWz3EOzlqSBgeIY2PG+UXMmqpbU?=
 =?us-ascii?Q?hqXxOBLXEI+XQ+M2wGxWn9WL6PAUEvi16MwLEk8HiKwDP3IG+TTeu01J0uV2?=
 =?us-ascii?Q?gs14T6B1pVkNkurD0EeejzZCaTR9Ll0XKeTWhXDqxdtCQCMG37JdTxLZeCxf?=
 =?us-ascii?Q?hqb2NPv2Gw4Tvg1WQRfmxt1j9jPsFAWCCO5rvd205E+zWmox2uXYTjLye2nk?=
 =?us-ascii?Q?2tPfvdoMoZnqQJ0Nsf9Bk+sKIWVwMtd3T9kayenLQ+dzlGlJuatv3Z1KDrZ9?=
 =?us-ascii?Q?m9PBuv3kpXkcAicwlQTYtFZttJFiCPbum3Sqc/FdWx7CSLGwOh9FnsryQQFH?=
 =?us-ascii?Q?8e1RsnnAEPQ49KyXEiwlr+XFXIGA48Q=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb9e8c77-7206-4cff-2ebf-08df5a815851
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:28.9906
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iNjNTI87tKpKcyyLnisE0HF202Q8r94h5ovfXwx8y/J+IAL+354VL/od9FmcXrKHX4AseNziFDfbNFoFoB2P95AR97FttGpEwfBsyFeQCo4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1304

On the JHB100 BMC SoC, each DWC3 device controller is connected to a
port of the xHCI controller that is exported to the server host over
PCIe, through a PHY adapter. Setting the adapter USB 2.0 port enable
bit asserts the connect status in the xHCI PORTSC register, so it must
only be set once the gadget is ready to be enumerated, otherwise the
host fails to enumerate the device.

Map the optional "adapter" register region from the JHB100 init
callback, and set or clear the port enable bit from the pre_run_stop
glue callback. Also call pre_run_stop() in shutdown callback function.

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
---
 drivers/usb/dwc3/dwc3-generic-plat.c | 57 +++++++++++++++++++++++++++-
 1 file changed, 56 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 506e20874278..92c930d1ff65 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -30,12 +30,15 @@
 #define STM32MP2_USB3DRCR_USB2ONLYH				BIT(3)
 #define STM32MP2_USB3DRCR_USB2ONLYD				BIT(4)
 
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
@@ -51,6 +54,45 @@ static void dwc3_generic_reset_control_assert(void *data)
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
+		dwc3_starfive_jhb100_pre_run_stop(&dwc3g->dwc, false);
+		dwc3g->dwc.glue_ops = &starfive_jhb100_glue_ops;
+	}
+
+	return 0;
+}
+
 static int dwc3_eic7700_init(struct dwc3_generic *dwc3g)
 {
 	struct device *dev = dwc3g->dev;
@@ -204,6 +246,14 @@ static void dwc3_generic_remove(struct platform_device *pdev)
 	dwc3_core_remove(dwc);
 }
 
+static void dwc3_generic_shutdown(struct platform_device *pdev)
+{
+	struct dwc3 *dwc = platform_get_drvdata(pdev);
+
+	if (dwc->glue_ops->pre_run_stop)
+		dwc->glue_ops->pre_run_stop(dwc, false);
+}
+
 static int dwc3_generic_suspend(struct device *dev)
 {
 	struct dwc3 *dwc = dev_get_drvdata(dev);
@@ -279,6 +329,10 @@ static const struct dwc3_generic_config stm32mp25_dwc3 =  {
 	.init = dwc3_stm32mp25_init,
 };
 
+static const struct dwc3_generic_config starfive_jhb100_dwc3 =  {
+	.init = starfive_dwc3_jhb100_init,
+};
+
 static const struct of_device_id dwc3_generic_of_match[] = {
 	{ .compatible = "altr,agilex5-dwc3", },
 	{ .compatible = "spacemit,k1-dwc3", &spacemit_k1_dwc3},
@@ -286,7 +340,7 @@ static const struct of_device_id dwc3_generic_of_match[] = {
 	{ .compatible = "fsl,ls1028a-dwc3", &fsl_ls1028_dwc3},
 	{ .compatible = "eswin,eic7700-dwc3", &eic7700_dwc3},
 	{ .compatible = "samsung,exynos8855-dwc3", },
-	{ .compatible = "starfive,jhb100-dwc3", },
+	{ .compatible = "starfive,jhb100-dwc3", &starfive_jhb100_dwc3},
 	{ .compatible = "st,stm32mp25-dwc3", &stm32mp25_dwc3 },
 	{ /* sentinel */ }
 };
@@ -295,6 +349,7 @@ MODULE_DEVICE_TABLE(of, dwc3_generic_of_match);
 static struct platform_driver dwc3_generic_driver = {
 	.probe		= dwc3_generic_probe,
 	.remove		= dwc3_generic_remove,
+	.shutdown	= dwc3_generic_shutdown,
 	.driver		= {
 		.name	= "dwc3-generic-plat",
 		.of_match_table = dwc3_generic_of_match,
-- 
2.17.1

