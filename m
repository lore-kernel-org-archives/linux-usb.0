Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321580;
	b=lJkOdxeCNfHbRrNYFsOhl+iZl1IIvJBkLslZuC3p7aVaOO+jgtO48K9981a+WmJ6VZlb
	 3x/bRnzkFPS2Vci62JszpGJUYyNRl2SOZG+j9k3IZwlEKFnJa9ZZ0RrrlNoo9xPlPXrCT
	 IA0058MAq/WHyapRlmqr+t76WDbYv85CmtE5oZu3kRGXcCVL4V47RUeCzGn55w6eJ9lKv
	 +vf8LJR1gjV8kw7vQwb7saBcEdzzBx0JYOIdRGe4STeOGS0hOLUI5uVxIgwod0k9oj7mA
	 nQz9UXhzmUvMZBs8AOfGu6J9XtwziVaEATa98ucp7FXgfkDJxXeCsGNrenCs8Xg2WIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321580;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=j70Q30a1EY5HF0yOcxTjEhV51zkaer3ekfZa9OkswUI=;
	b=z2lFnUq+Y1EJ0gnaS7J2kj5D7Bafe/VXZNKNzEIG3pFUwb1EoIChSIwoKMVqpN9XML3+
	 Y3orO9gVvi3fh8FH4/LnJmZHLXTm63CdyGYP3xDlK0878GslMdjEbx7zK/74UDVGpOH4H
	 RrPcQOJgSf+kfK+2dc2GjEMFpaDD7aBED100EjEo6g9ryD2e2hEjStXaRKNXLkmnLM/MV
	 GSFwpBO4AEU687fsUB8q8ItMJ2J/IQnPSG7d9UE2XJRFSL6eYhi9gj/DX0hu4KGnSOyHo
	 4bbZhn9MxZxRmmsJq9x1RvgNppOzcOyaEIpm87Jqh63qq/EU9itDcP62lJ9b50kb2sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2090.outbound.protection.partner.outlook.cn [139.219.17.90])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CB9606A339;
	Tue, 15 Dec 2026 07:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CB9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lTBQG2YlL3Mt7fKQoCdA9ytEyIju7MngCfpUaXS7SMdhjKa9F5U3cQIXDbzd1XLlQHQT4s4ug6BCtQQ2MYEKdOz/Q3DeknO9yOaz7xxbjL8TeD0x7D97B2+Ye40kmv3u7rRyI0n1yRGbLzBqV1jcP3uWksybFZ9lAaYPw5mrQ7SRufa5Mpfc8bim5xFNdH9ptFs2WRcas9fsSWuty5xk9SByD5zaQIVH55vPehWYwZzoiV7iUWSoBRlKlOYSa3alnLHR3eLCIZs4EprqgYkKusnMrqeClwi5dAJ/YlIizSYfTHWnJ/94pw1dbzOJfIxyxUMLbdcpXVfWlK7OIx1qJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j70Q30a1EY5HF0yOcxTjEhV51zkaer3ekfZa9OkswUI=;
 b=W3YZBYv+kQUsoMiK8QBjeD5EXTPjQ85OWGfmZzyANdY5fq+HwqoR5nT2oD7D90fs97sHzVU0MonDdWC9YnNIvMgNECe6OXWN4S58u7517xwoUSLjJ61vjBWRPOVDiyrX4TUBvRk+IJ04xEciKWRYEEgvGuPkMQ+C0SqSl2SmNE9OtExqHTJgtbUpRpdXBxcdxTiuu//ParMBpXMC9gxRSb5Plby5i4MXkFKL9sfUjY7RRM6r4oy/1ArSBwALtSVfcB5AD4rUs8kFZkkI2qBPO1Akr679K3zdtLVlLUstI/FHtFWloEja9XnoIuGIqOlSbQ/9+ujZp3KVYsQEb0LbrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1304.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:19::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 07:59:25 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 15 Dec 2026 07:59:25 +0000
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
Subject: [PATCH v5 0/3] Add StarFive JHB100 host field USB device controller driver
Date: Tue, 15 Dec 2026 15:59:12 +0800
Message-Id: <20261215075916.107206-1-minda.chen@starfivetech.com>
X-Mailer: git-send-email 2.17.1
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
X-MS-Office365-Filtering-Correlation-Id: 7b272d2a-e6df-4d23-cdcb-08df5a815622
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|18002099003|38350700014|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261102130727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	3w2ErnINUsxAE09RD6bDhliuOWSni+hpxjzWNB3iBmMTrFDNwi77Kwkj8R03sWWOO2ZmBzrGJagujK5iqof3WJIIcuTZV1RZvdL1i6dawcKtacUsN2FNmMy0ruCn96s3vCrpnIInqrtvaZHv1LHsgqHkSrjonDkj7+hF/glw7T6vEAWfQvEutKGYRJyCrEIq00GTx+RYWCM2owasMc487Zpf89W0mbINCDPhXxbJ4FM5/KHq6K7GzBj5e8l5TdHSqvrCJvAvs4pAtIq49rmKLQG8cvgmif4jnt06oGoSZJDc5cU5bbTRwO2gJhEYpi8AezB4Vv6nzS2XVcae783EyzRCLL3vmkY03LlCqLCSGEp6hjpBJiC9I05qDgYgFbyrLLcxCVmtJKsjr+cUvc2u6IZyKtBtpqTKI8yrqA5JnqhJyDsu3k425l1/F6nO9H4Tm3V5UiJnpcVG8HRj7d3iVXePTIX2ArTb+faz/ailUugWGma1O1q/uz5y918Ik28ZI7BrBz4Na/S+ZA3CjbjL8LxYgiHJD9Or5wCdjdBRd1EqsWIochBvn9O1ALPLNmvE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(18002099003)(38350700014)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261102130727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d4CuKSSC+ChOnz1GfbqNAqFAi+DfxSDeQjAwHDvQ6W/oRubUhXiYCKucwbCH?=
 =?us-ascii?Q?qCH4yYtNHxZW/Vf9HGZm51c6b26EIPVsSikVYXkkwg4VryOhEqYjDWuE+URI?=
 =?us-ascii?Q?WIJaNVq5manBXgX3sHt/PDmHr4UDgPpsBi9gSSnWd6tcVTjtISIOi1PqBw31?=
 =?us-ascii?Q?tfG7obW0O05H01U3fOlAi07rIkGNYiNxAQp+wtOEGhy/vB5/Des2gCJ4fsla?=
 =?us-ascii?Q?unBV/fmHjEHG4U0w+eCez2vmhYedMSJEgbywocK2VsiIOd5GgOqzP6cJdPmH?=
 =?us-ascii?Q?sVSWtMhjsEx0WCQkkDIke4c5Tt3c2qbB/K3v60qTOcgxVLA39O2AVC7grAOZ?=
 =?us-ascii?Q?a5RVhlFJ8ZbbyS0BKP9IX2FsiTWHXIBaQUy2rmEo/j0LImh4BNnedWNl79B7?=
 =?us-ascii?Q?5rsqZbRHXI1+fwmOvdPhA7G+FT4fc0huWi5RqndSObOAu23S50j9Azfq/a6B?=
 =?us-ascii?Q?ClXXWA8mnqGFfMubGUhmWz4q6/8raUV3ijhFX8cJvNHcvSI7aDVgSrL/2VUZ?=
 =?us-ascii?Q?t6uglVXA2fzvb6xoHGSzkrX4e8KqoeQEE63v5nAK7yiEZoSUIM0Q4OtUS6Ym?=
 =?us-ascii?Q?AiCfKrihTA6VdMYbZN6gzvZ1IY0QJhGkyItQrORNAiOW+dl+NvkLwS9/yIbN?=
 =?us-ascii?Q?+uQRHoaIGtEIw85PMYHTUQSa0a7fKdeilqmykzi5z8XSvtE/lVKa+3wEqqLn?=
 =?us-ascii?Q?M/8eMBqdgIX5M4T0Pcs2Sa5ZS8xvycxb7GKUGTJfzY8OI5kJOJ5Lp99M3ruE?=
 =?us-ascii?Q?sGgI4o/zd2b/F3scI7FLPczoguapwZjjNCleb73OSkaGTAbv01BkI66P+rRJ?=
 =?us-ascii?Q?sJ33PViY19swWbOUfwnW3tIKe1rlJu9V7eMv7PxCe2VrH5islwxvPEtGFv0R?=
 =?us-ascii?Q?VLhwWEy7ZSgyZu0CIw3q4/tXF36J1w2tQPpfNgQ1gFq4nSU0FPhxTLiAfjz4?=
 =?us-ascii?Q?OI+LnS3Fr3rfiaAwz01YeF4NgxhTG6Nf8W7hB3hl6CG/JAOXNLgwsDZauwFq?=
 =?us-ascii?Q?5R8JZgjm4JhwLV68Ix+GpsjeNVXZVql98DRnqYck9F0wuMiNlqNma+Mcqp8z?=
 =?us-ascii?Q?Pw0kagMopq+dYXXKTs2/QoSqw+V6vmt9W6BiHDrRskOBjfqzX05vZpw7+boY?=
 =?us-ascii?Q?va2TS2px/d0ZnFwJFSLLzxq6xq0hyL/LFP6M6sMy94XKmrSVSLmYuE3hRpJ+?=
 =?us-ascii?Q?yb4s0YcLZoOI0xIwinOUnkoLbTk1Xpd+1T250FLkdDcQ5fn9wXNb+DEnZODp?=
 =?us-ascii?Q?lExb2XgCNqS4KLj0eKLvb3rUInKroHuYdgYZa/0jcsHzcNbaQ2iklImnGJRr?=
 =?us-ascii?Q?2qupp1TJhfpy4fp/zq/XKeNX+lHLIwRhQk38kQAQgwfOdH4vJgAszYPODrbI?=
 =?us-ascii?Q?gZdQn8nbmnIqrsBlFte2VwfUq7p8uokkzRIVdADnnXLEf5cZZSMqsBmyz2Sg?=
 =?us-ascii?Q?PK+gW+A66BCsSyvhgvGu38iOoAkWfHAAX+foyoCCaSgpX5U/BwpuXJRcRcx5?=
 =?us-ascii?Q?noN+goXuYKMPn4vTCYB35VEdfkWACfY0OnKI/C47sOMiYxUZ/p2l6HdUxk8/?=
 =?us-ascii?Q?tYoB37bo8a6Qz7ggF8FhC1MuS/xQx5qbopC42TftCBR5Bs72CqAGbtcfbNsp?=
 =?us-ascii?Q?wxPH0tHU1y2tEjZzFNby8ruoROls/WLNg1SZRbdCYZl3wZx+LeOLuuV9LU0Y?=
 =?us-ascii?Q?0uVfuyrtxuZ9KIGnx3wMB+dBaoS8b0YlL/oWhNQ0WtN1J8QGXF2VEYiRiUiD?=
 =?us-ascii?Q?cgbN94x/2y1yqGgbq7izCL0c4eFm4dk=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b272d2a-e6df-4d23-cdcb-08df5a815622
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:25.5981
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A/q4WkBe1mh1cMvDjdMcz7S7KqU7EyUvERNSwJ1rPflBR3V6yBd9lChPNw+k2qpJ0WJixZd6wMRMENT/z7Ev9b+mukH4B1tgH8XQ1d4xsJs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1304

JHB100 is a Starfive new RISC-V SoC for datacenter BMC (BaseBoard
Managent Controller). Similar with Aspeed 27x0.

JHB100 BMC soc contains Synopsys dwc3 multi-port host controller.
And export its xhci controller to host server through PCIe. xhci
contains 8 ports and each connect with one dwc3 device controller
through an PHY adapter. Server host USB subsystem includes
one multi-port dwc3 USB host, multiple dwc3 device controllers
and their adapters.

The simple arch graph is below.
|-----------------------------------------
|Server PCIe field                       |
|(usb xhci working in server but it      |
| located in BMC soc)			 |
|   --------------------------------     |
|   |    multi-port xhci controller|     |
|   |       .....      port7 port8 |     |
|   --------------------^-----^-----     |
------------------------|-----|-----------
------------------------|-----|-----------
|        .....    --------- ---------    |
|                 |adapter| |adapter|    |
|                 -----^--- -----^---    |
|                      |         |       |
|               ------------ ------------|
|    ......     | device   | |device    ||
|               |controller| |controller||
|               ------------ ------------|
|   BMC field				 |
------------------------------------------

The patch base on  usb-testing patch and add Thinh's patch
https://patchwork.kernel.org/project/linux-usb/patch/81a4efa20537f9e134a82d4664acdca73528b8bb.1797296827.git.Thinh.Nguyen@synopsys.com/

previous verions link:
v1:
https://patchwork.kernel.org/project/linux-usb/patch/20260918071103.24482-2-minda.chen@starfivetech.com/
v2:
https://patchwork.kernel.org/project/linux-usb/cover/20261103064836.71059-1-minda.chen@starfivetech.com/
v3:
https://patchwork.kernel.org/project/linux-usb/cover/20261125083736.50606-1-minda.chen@starfivetech.com/
v4:
https://patchwork.kernel.org/project/linux-usb/cover/20261208060048.53286-1-minda.chen@starfivetech.com/

changes:
v4:
Add new patch3 and patch4 add shutdown callback function
to fix sashiko AI review report issues 
patch2 no chaned
patch1 add back "regs" and reg-names" items and Move "AllOf" items
after "required" item (follow maintainer's comments);
v3:
Add patch2 review tag.
patch1 remove contitions properties "regs" and reg-names" items.
v2:
All modify commit message.
patch1: Add new descriptions and add new property branch
patch2: Add new usb device-only dts example. 
v1:
patch1 and patch2: Correct the title and add more descriptions.
patch3: Correct the get iomem code and follow the comments by Thinh

Minda Chen (4):
  dt-bindings: usb: starfive,jhb100-dwc3: Add adapter register region
  dt-bindings: usb: starfive,jhb100-dwc3: Add clock number limit
  usb: dwc3: gadget: Add rolling back code on gadget start timeout path
  usb: dwc3: starfive: Add JHB100 USB device adapter port enable quirk

 .../bindings/usb/starfive,jhb100-dwc3.yaml    | 61 +++++++++++++++++--
 drivers/usb/dwc3/dwc3-generic-plat.c          | 57 ++++++++++++++++-
 drivers/usb/dwc3/gadget.c                     | 12 +++-
 3 files changed, 122 insertions(+), 8 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.17.1

