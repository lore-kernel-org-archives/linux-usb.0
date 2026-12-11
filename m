Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001103;
	b=Hs+hR3lW1YTyp75r0s7PwyQXF4RbuQCz1u9zxl9SeaLh9hZbVz+XVvRZDZ+JxJmjJCq/
	 9l71H18BhThu36j9H5kCZI7MQJkE44yh/urO+o+kv2z4C0OlTByW+sZtYXB/gIUO9YwUA
	 3Vl6EPLR10OAVzhT/ecau5+5PqO2pVqX6mKz04PggMdO0o3tbM0ONdXJSh4cIyOJUs7QN
	 /0RiZhMbYHP8YNecdtiH1q4Zhpi6ubZZuR7C2Z3MyntZr8iJNrfK8YoNR6XYM85MV5/6a
	 kdrguTt5OFok9uTpp5WO2jNCCnu1bWRplt46WzBuKtSXELaU2Dbx23Zvu4cfmlBqyRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001103;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=W/l0C1pWg8WnPUcLDJ3vUPb59V+ezLONWXaGq7UFZ+Q=;
	b=CQE2lM/Q4Azxf5KY3Srgvczvj0e/TYJMMDPk6UaYwGQBGV7nDeuFPsjX8rI5eJqar7UW
	 IUtchhLnow/jjaaOoKOi0etO97Q0Gmdzg8AbYUyuXeOHYCJbX12VzlsGsnDDHrRGa6XdV
	 YhTyPqbpKQUeeE33NYn+DrQUr18/ts2fCbJ+cUj7qik2T7VGqDyPi0Kxc4DB72ZKiWN0t
	 bxn1ZR0HMSqS3x/0OOULssVRNwXW15PtIC/+qmqDrbPlCfFckrEn8BL/6BKeDvZ3at3DW
	 KI3x8M2owaSTPSeNMKxC7ecUJOSh7MhAZMBzg+YVv6KoRpDyv7dGaYbt6mHgGOeUNew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kulByQ56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011052.outbound.protection.outlook.com [40.107.130.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6337E606A331;
	Fri, 11 Dec 2026 14:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6337E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kulByQ56
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WXNr3TVeTFvXKjw6e0tBEhu8X/g97W1RPeo++GwdrUo04jucIu1fJP3a/c4IGpq2RG3ODD63RyIFC6fXBH4ji+beXpF4eW4g+Gkf1pDl9CyJxZhT8v0ZLxSmzRFK6IMLui9mw55b/piFArSkHrmjKL8cDOJ1jDXHLzQc/7jGmlbKG+PRp+dzBTqKWs9L4WXnLfZwIe1We8THGV5UqUPTcDNQXrlOsOtj+O+bNgo8mWHQNJCgpxbKuKIVc81WeUpBBxPu7gDh00t8rYUFZ8643moPpq/luJpbx4kRuf96HzTv/N1G5Q0yIFCHekV3jhBtSVk+lHSDzoulcuofyc2ing==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W/l0C1pWg8WnPUcLDJ3vUPb59V+ezLONWXaGq7UFZ+Q=;
 b=ZoTY1qu1rQl4E51qqCHksjJ6QktXOuggFJ31AGqSMJHQAeQAoPfF3oCtkooXdY489WaXbCMJshA2qPt1gchi4rRqP93ddiony7GcjeEaUM2m3eBBopswShAI8v4IPftvZxYbdfJQ8405I7zisgTqU53oHo97aIs4V/NfRPF8lMJz6Bm/i8fyoTNaty/FEAfNozi7Ao69MFnzhR20FDZukp7spsUGUZ49iQ0ZM/eQWphNbzn/GaKgwcDvQI2lJyELvbp5iinIut2wctBpCH4WAzh/a0AHjJ1rG4IJRJY3siX+Wlnf0d2A1YZwUVQ9CK7fjRlXj40pO1nMtEYG+HY0IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=nabladev.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W/l0C1pWg8WnPUcLDJ3vUPb59V+ezLONWXaGq7UFZ+Q=;
 b=kulByQ56Ot7C7k1bBYTsk0T/AJRAVFV90Bii0DaI8Roh6LkF2W+YR/sqKw0C7tODugUc8R3Z3mClzU0PxQxjkInEXAedqa0PP6tC1wXGq1HuNlZMJ26n6kPy+P9DIZgrI9dwfBTVQQY7qmt6mwmpvVHo8CKU3PKUfAvZNUeXC3x0Ds+Xj4vYK4sVIFtUJAacIQwB38J3wNYoUbN2VQFwgJB8nJdI1I3B43NvDT2ndotRXSkIdZLlr0dPJedH5+c1ZWCexyjaP9Csi6wrZOOUD2dET7KQRLQ2pHnvTzw7vWNk2zF+Olk30+d6FZy9Kop8YEoqDROpa0ehRY4zdEiDYg==
Received: from DU6P191CA0065.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53e::27)
 by AS1PR10MB5167.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4ab::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:58:12 +0000
Received: from MA3PEPF00000409.eurprd04.prod.outlook.com
 (2603:10a6:10:53e:cafe::a) by DU6P191CA0065.outlook.office365.com
 (2603:10a6:10:53e::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 14:58:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MA3PEPF00000409.mail.protection.outlook.com (10.167.241.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Fri, 11 Dec 2026 14:58:11 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:59:07 +0100
Received: from [10.48.86.251] (10.48.86.251) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:57:42 +0100
Message-ID: <418a8b98-33d0-49d2-9b61-b8ca7ec0204d@foss.st.com>
Date: Fri, 11 Dec 2026 15:57:41 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] usb: dwc3: dwc3-generic-plat: Add ST STM32MP2 DWC3
 xHCI USB controller glue
To: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Conor Dooley <conor+dt@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>,
	<devicetree@vger.kernel.org>, <kernel@dh-electronics.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20260910052340.246717-1-marex@nabladev.com>
 <20260910052340.246717-2-marex@nabladev.com>
Content-Language: en-US
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
In-Reply-To: <20260910052340.246717-2-marex@nabladev.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000409:EE_|AS1PR10MB5167:EE_
X-MS-Office365-Filtering-Correlation-Id: 6579d223-bccb-4814-eedf-08df57972d24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|7416014|36860700016|1800799024|376014|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|261026140227099003|56012099006|261021135927099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261009223027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	D3A0au1Baqo+c6oc7C9umws9DY1z/AA+WVas0Fts6h1HJY1euMR5hutjkVxLZtpiqrE5AIY8afhIeAJzqsWalMjDkzHhrvkM0YnOkuiQmEL4LYbkHyyw6Lpq2z37YC5OZUBJX5Gk9w139VoREIgTxfFQvUpysRlXvp3c81lPdkzDnNvT7U0erW8pjVEM4Vih0j+TT6eptImAzCVBXrvLGRRE8Sx2UC/Fw3vn7r7G9WPe/GydAZ6+cogi+fRMEAR0j0vrPbzMSNfD04m4YOKn6paUBy8MKf3/RPv6rhcYwgKPtfNqRDYJfUDr7+W1rh6QBh+32FwDB0pa++7FWLdG9scYhd6vfp6jwpoT+0v0H/Y8WfOOllJBx600ExiCUGj+mLZofPMHIW80I/Vo2yvp4XXf5vuBNyk6NLoSEXv9EYm5ARMuqPM/mpinlGrWR0xabXNlxkhdmLT3heMdOb7LOY1T+Jl1RM/ZnPggLVZAI8KzlcgRMWpwOpKdWSIPRetNIVeZmVtJWywabbtls7TQLg6soRLTsdduGzHL/y20jZkpn0TRrFJlxltiE8FzsHPtTlfHuUCCV4f7SDoTGjVwNWC86t+eyrNfE7lekYA+tmmZaViriuKishHNxrW//ArofVDdyknbPUPgEhIMTUUoVQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(7416014)(36860700016)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261021135927099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022075727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Et1Fo9bnXTBTVURC2TJsNA+oAeq1nIPun5cMdu6jex2efm3z65q5Ygzb1rPz5BKVQaY4+of0Y6vc/f7QUTNMB8PfzxplrXyOtgTSDf+XjDqm5niNSgnsi1UZoOFVaNgarpHN2AbwifM1lkSU8L3ZbDNlC5oaK9oxNXCojQrZXjNxjmiwfNmuUXWGXb2DD0p58fXwcd83hxMwXMM6LhHzLwInA/DneA0QImiuQgpejWKH4iuPra31mut37sNTIlt1GDq8oT00MIolplI1GeQIKtbMdNLeGSmDQ7X37L3j+VaxNtIrLhFuC5nhiE9RWSzksq+hK3n1dk+8U6lKwAsLblKJ2b4h4dej2Hz9gJt8JbtknlcVxmD7pL5ncehIbk6v7gITVDioozM71Gdspu7m/p0c+/B7JxM3iDbTCI6koXHhaLVqj/KZtCeS3CeokTHF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:58:11.7879
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6579d223-bccb-4814-eedf-08df57972d24
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000409.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5167

Hi Greg,

On 9/10/26 07:22, Marek Vasut wrote:
> The ST STM32MP2 SoC contains one instance of DWC3 USB controller with
> glue logic wrapper around it controlled by syscon. Extend the generic
> DWC3 platform driver with ST STM32MP2 glue logic specifics.
> 
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Signed-off-by: Marek Vasut <marex@nabladev.com>
> ---

Gentle reminder, I'm not sure if you're expecting some new revision of this patch ?

The bindings have been picked, but this patch is still pending. I have some other
patch depending on it.

Could you pick this one up? (I'm not sure this still applies cleanly)

Best Regards,
Thanks,
Fabrice

> Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Marek Vasut <marex@nabladev.com>
> Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
> Cc: devicetree@vger.kernel.org
> Cc: kernel@dh-electronics.com
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: linux-usb@vger.kernel.org
> ---
> V2: No change
> V3: - Use generic over-current-active-low
> V4: - Include bitfield.h
>     - Split this from series arm64: dts: phy: st: usb: Add STM32MP2 USB support
>       https://lore.kernel.org/all/20260822074816.548662-1-marex@nabladev.com/
> V5: - Reorder usb2only_conf to improve readability
>     - Drop superfluous !!
>     - Add AB from Thinh
> ---
>  drivers/usb/dwc3/dwc3-generic-plat.c | 46 ++++++++++++++++++++++++++++
>  1 file changed, 46 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
> index ca69ac0eb07ce..2dce1f24615c8 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -7,6 +7,7 @@
>   * Inspired by dwc3-qcom.c and dwc3-of-simple.c
>   */
>  
> +#include <linux/bitfield.h>
>  #include <linux/clk.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -22,6 +23,12 @@
>  #define EIC7700_HSP_AXI_LP_XM_CSYSREQ	BIT(0)
>  #define EIC7700_HSP_AXI_LP_XS_CSYSREQ	BIT(16)
>  
> +#define STM32MP2_USB3DRCR_HOST_PORT_POWER_CONTROL_PRESENT	BIT(0)
> +#define STM32MP2_USB3DRCR_OVRCUR_POLARITY			BIT(1)
> +#define STM32MP2_USB3DRCR_VBUSEN_POLARITY			BIT(2)
> +#define STM32MP2_USB3DRCR_USB2ONLYH				BIT(3)
> +#define STM32MP2_USB3DRCR_USB2ONLYD				BIT(4)
> +
>  struct dwc3_generic {
>  	struct device		*dev;
>  	struct dwc3		dwc;
> @@ -85,6 +92,39 @@ static int dwc3_spacemit_k1_init(struct dwc3_generic *dwc3g)
>  	return 0;
>  }
>  
> +static int dwc3_stm32mp25_init(struct dwc3_generic *dwc3g)
> +{
> +	struct device *dev = dwc3g->dev;
> +	bool ovrcur_polarity_low = device_property_read_bool(dev, "over-current-active-low");
> +	bool prt_pwr_ctrl = device_property_read_bool(dev, "st,enable-port-power-control");
> +	bool vbusen_polarity_low = device_property_read_bool(dev, "st,vbusen-active-low");
> +	bool usb2only_conf = false;
> +	struct regmap *regmap;
> +	u32 drcr;
> +
> +	if (device_property_match_string(dev, "phy-names", "usb3-phy") < 0)
> +		usb2only_conf = true;
> +
> +	regmap = syscon_regmap_lookup_by_phandle_args(dev->of_node, "st,syscfg", 1, &drcr);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap), "No st,syscfg phandle specified\n");
> +
> +	return regmap_update_bits(regmap, drcr,
> +				  STM32MP2_USB3DRCR_HOST_PORT_POWER_CONTROL_PRESENT |
> +				  STM32MP2_USB3DRCR_OVRCUR_POLARITY |
> +				  STM32MP2_USB3DRCR_VBUSEN_POLARITY |
> +				  STM32MP2_USB3DRCR_USB2ONLYD |
> +				  STM32MP2_USB3DRCR_USB2ONLYH,
> +				  FIELD_PREP(STM32MP2_USB3DRCR_HOST_PORT_POWER_CONTROL_PRESENT,
> +					     prt_pwr_ctrl) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_OVRCUR_POLARITY,
> +					     ovrcur_polarity_low) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_VBUSEN_POLARITY,
> +					     vbusen_polarity_low) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_USB2ONLYD, usb2only_conf) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_USB2ONLYH, usb2only_conf));
> +}
> +
>  static int dwc3_generic_probe(struct platform_device *pdev)
>  {
>  	const struct dwc3_generic_config *plat_config;
> @@ -231,12 +271,18 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
>  	.properties = DWC3_DEFAULT_PROPERTIES,
>  };
>  
> +static const struct dwc3_generic_config stm32mp25_dwc3 =  {
> +	.init = dwc3_stm32mp25_init,
> +	.properties = DWC3_DEFAULT_PROPERTIES,
> +};
> +
>  static const struct of_device_id dwc3_generic_of_match[] = {
>  	{ .compatible = "spacemit,k1-dwc3", &spacemit_k1_dwc3},
>  	{ .compatible = "spacemit,k3-dwc3", },
>  	{ .compatible = "fsl,ls1028a-dwc3", &fsl_ls1028_dwc3},
>  	{ .compatible = "eswin,eic7700-dwc3", &eic7700_dwc3},
>  	{ .compatible = "starfive,jhb100-dwc3", },
> +	{ .compatible = "st,stm32mp25-dwc3", &stm32mp25_dwc3 },
>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, dwc3_generic_of_match);

