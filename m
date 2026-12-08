Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709669;
	b=Ws0qzZXVZQcIyK0IH1d/m+WOfOP2/UhMjqB4v9EAdp23QuZzryTcO/1X74hMW92uGM78
	 H13XqJGGuDOHVoFW4fGUnWQhlgV/6mdLzKz7j5vZJjnzcXvc9UkdltqndhzH97V0T9x+T
	 B7xsxQixkxWZn0xfAOIiW+fVmCxoFUclYeQaqlCjeplHJckZInRsMvrNIlA1Gz//xHATD
	 P0+YqbvDcEnqy2eSB9tju5pzB7iQjEfILyaatmVuOwj9pis1N4tD+t/WhQ21L5fQzcAvu
	 wIs1BSXbC16hzsLdU+77PiGmRmct4XOMh9yelq4FE7UXvewLVE58S/35AoTyTpAprKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709669;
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
	bh=LfijUV7QrdsTo482IyD9J6aDIAgn095mqV9PNhAXVR0=;
	b=tdp5q0s7BISZOFd5gOkRePmwIub+8h8s1UuhtLKVZV528qIstxHW+LS42vyApL3zvlSp
	 ur/exfTps7Y4rNqfYXWSsy0Iwi/IajKwxF2RXPCPZAM0eT3dUOlRqGKJd05N0URWMs0SJ
	 z1aqwQZHw0WARTl/oCR9Wy2TNk6LTvqa56gvw3akEUvaiRTtEcHpI9YWl4CslzIrRHqBj
	 /4reopv1il3P/qsACLf8dE+1NDibNImJB9s1eTpU6MeoQaIAuAOcjtNy2pphzHAYJjnIn
	 yAlCAgy2ggbjdW5qOPk3W/Egowraf3UbRM7pXA9hj6ERe2D1FjAAxWvR1HWNOcGxzng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2133.outbound.protection.partner.outlook.cn [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79BA606A31D;
	Tue,  8 Dec 2026 06:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=M+LgSEI7qzWSM4BtHli8FSTimf6eTLU2uSO5/M4/OGM1MvfVLDI6ClaR5PYd5uVr0lY9KeAkh8hZ4fFy8OeeSI3HX/Xvv9qPYRMzhhvaqkug13tXTUUZo0q6y1kAC//E8Dw3G6V1WLFm29fOpPWq5zhNEIv3rBc79udCVMtVsleG9Xjq7g8U+szEY3RB/sZhLjfA+lyG/hrYxq190jKw+hRRvJdznsfea4E+0T6B0xAKcibljTCfDTqPnbRHHxwYAwlDFMPN8HOQT1ZXwVS+STZPaBbIBh+va1I1WgG72jiFmbqTkYMCm8ro++a8qb28WzcCke2RCStfJltJSJq2/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LfijUV7QrdsTo482IyD9J6aDIAgn095mqV9PNhAXVR0=;
 b=AnjJjXDeqAHnEpH2zNh1u4wPtVf2CoG7NEOWrx4QJQG0n2o6Pt9puf/Wm1jJkillSj5Jd/+qZOSMMSMWy5KhDnRdm6km5irsRXsJ4ZxL0KRsY5lRTur882K4FzzStGHBxs6UWjALJRXZlmi5eD6sbo+HmHq+I7IJSA/t4xlo62a/5dgqOXxJCNjMHp6rPeZ6y9eIULvy5zmH/75l8izh+t1C/YKRY+wCInHISfKJgtrNgRgQaG8ZLf6p/EV/goQFB0/p3NNL2cFqyWgwYinBFSKrYOM0TWMUiJXghwLvqfA2Qibu1o4UpEzMldNUfX9GIYvK+Efd9FMqmJ/5Iz1rrA==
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
 with mapi id 15.21.0688.013; Tue, 8 Dec 2026 06:00:55 +0000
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
Subject: [PATCH v4 0/3] Add StarFive JHB100 host field USB device controller driver
Date: Tue,  8 Dec 2026 14:00:45 +0800
Message-Id: <20261208060048.53286-1-minda.chen@starfivetech.com>
X-Mailer: git-send-email 2.17.1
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
X-MS-Office365-Filtering-Correlation-Id: 7b7f6335-72bc-406e-6c13-08df54f09fab
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|18002099003|38350700014|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	k/M3juagVdWfpq64MyAeVTXPVOS5Be0EW9C/G71QZQOUN4uLa9fKwLeOu53ybTx+kvy/TNqW4L2Bw7Wk5z9tO5UxuhlobgKI8JJoMWbX81VbwsJfi+UUuJpeXyj0M6q/irlIpzkoAGm7Jo6H5DJOTxINoYNTxB4o34EOy8vZ9APTN682nocohOStvMwLT34Cp7l1c9kgCiumBqx+fBMjrGAnP3cjYHa4HM20fa0ufT5Tckh2ceNlF1jxKOk7BFedDB1rB5qcYceT1W6Eb+ZOXVS/SGZlgyKb3VkpqOGlOmcuz6jSNmmZSvVNIKdFYhoIQch0tIOFrWfbuVahCvCIvhYmg8AkWju3VGzJxzR9v7uRIF0YQwEIlClKc1BPZPLquRzJj4FYGpHHhSfRHRqhMWcYetDq+LGd8IENvbClUXA+HT93bD5lytXRLz9vSo+AGTh+cEg6PTjDB4j6oSrfDiPbuuG0mjOQHiVkOvGccndmbCj5qJljU5+UK+LQ7YN08YzxIh6Yw81ZciLtRCwvyt25nBPRKx6tTP7C1k69S6XqHHvSlgi7OTfZ+0R8YNr2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YvDPY58MBHVRdAMIa5kh5AtiBtL6e0M4bvWCmA2cR9OXFgPTitfEt4tOYgeQ?=
 =?us-ascii?Q?YgS7G/vipJAPk6jWZ3m4Ar4q4OscrqlTeA083DbeoVCysve1yuUAbhMc9Nzm?=
 =?us-ascii?Q?xmQjpodvRPa7gSmjmhqIKBd3Bum/Dj0DssClCO1Y6h3TTV56/C4EevOoSjlD?=
 =?us-ascii?Q?dLDjbFZ/20h6nTsfyeTRm9CaRxmwXfO7Tljbt5H5e2iNsROZqPQ5pC7mGkaD?=
 =?us-ascii?Q?iMvj//D3AW1wGF8VfVa2JLBDCwmy8JLISmq/VgnFzKoOoLGzJfqEQitSCoBn?=
 =?us-ascii?Q?9Nvx+8rNbxk05pf1Err0EmJAB2a3+PD4VjyRmztaxkfsfXjZAyTPvGrgj52H?=
 =?us-ascii?Q?tN+QY0RgmAKUJHcWITZbPCh2LrhuTgifFIoeYthod8EwosxIw6OJxLrRcxwF?=
 =?us-ascii?Q?mVRI421stGXth//agvd7i+Ry8NkCfmd8aBg3zeO7I4Lnwv4gMd860YhFw7wX?=
 =?us-ascii?Q?wABqw8A79d8xRRkDlEKcoV8PVEa50HVfFK0eQNfJ7lnclCBXBS/HYu1y34tA?=
 =?us-ascii?Q?QncKN6y57Am/6M/vd+HXNFfDCPpiT9EyWrojwyJAxwKLzAM4AYJU7r3g8wQ8?=
 =?us-ascii?Q?jxKMlsqUF2AnFWdDAmJYHjIZpEEMdb4uKQ4WOz2fZLGUAKGGbPsHnl+huFXy?=
 =?us-ascii?Q?F7AeTe/HgJERPIkBQqOJNSI8qGoliyDoOMoO9+wWZlB8/nXZsmfVyyyKxlNj?=
 =?us-ascii?Q?CKBoI0d+rUFtbW6pu7Tuh4dzxPTGxd9Qr9D+LXtAzm+MJA2s2DqSqAqB3/lN?=
 =?us-ascii?Q?dzWhRUOF54VmPLMF+yylorQdTd36KY1CyHJCUpFSqYu1q/xtqY6LbfQL31lQ?=
 =?us-ascii?Q?RX7edb5MfCJeuT/AHL/4PkEeTBOLt8tzeuS5D9Km/T+9yLN3TzRl3ZCNYMbf?=
 =?us-ascii?Q?hzjmGIl3TGnBM+hrkKeSYwyxOMZQI8qz8doNNRUI1EKr2hKzd6P9JIWnivIJ?=
 =?us-ascii?Q?Vx3xrZhc9eKnkXW2uy695mq/Vr36Nwh93FETF9h3rWztuGlVWGklL+XHmTEo?=
 =?us-ascii?Q?6xDWcKVUPiNWUmwrGM04JTKUOTKo7WBHDBD+mYD74xTdCCyL4MMt/lXYNn65?=
 =?us-ascii?Q?W9ZXnrfBQRkCqQRqSeVYJcTYb/S5ORfoO8CEkFzze7/P0CT5yXEgBfuLr7CV?=
 =?us-ascii?Q?Up9URL8LohNAqQ4NRbLAls6KEsBKnH5F++1+aywUZJuVwVqbEnB5cGHwL/Pm?=
 =?us-ascii?Q?VugAwoz88vzrYiDDHj5zRwpHZwCXQFwUhi1HXL50WzUYOO1Amq5UvA7jP+u4?=
 =?us-ascii?Q?z7IQBw9zBgEPN2a0lFkHqeWvPSkO6nqHzV44QQqFFB+iIq1eLPW9HufdKlEI?=
 =?us-ascii?Q?SSD2fldPotkufzUqDt5JlFqNA0fhgcf2026/FXXj8OIAIjP0Mtyt01g/4K0l?=
 =?us-ascii?Q?7n3DKzO5mZC3T4Aj9DPJSXPL9nOyIZ427sx9VMrr9i3mGl+9iuNi/ha8UXhh?=
 =?us-ascii?Q?2e+dYn1eCw7Bl3xm4kJHy1qyY3whCDFuT6qkBdW+baj6cbg2WMZRNabWIL1D?=
 =?us-ascii?Q?kxdPyU5A9Eu2QeJRqk0/RUtkM5APBr2tdb2PanlwAH3BHOND0VakVIQh1/9d?=
 =?us-ascii?Q?tCLxZLPKjjVluDmAFJ7gGGDr/H98yfqmINzXPCTWedGdpiUSix7MDEktMFxn?=
 =?us-ascii?Q?VvoNPyDNSdJMr86gf9LlsKjUqIsBqe6YGBaRUZb0SyKxzP7NPe38cLu+yLE3?=
 =?us-ascii?Q?RGnmrRTcZLKY5tmR+jnot4VxLc1z7wVbHGGiT7eDzPH9vtzHSWAfpMQkqkKj?=
 =?us-ascii?Q?8WW/ZqDkVWyrwdKWbhLLodnccVZMano=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b7f6335-72bc-406e-6c13-08df54f09fab
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:00:55.8893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9HcaubS1e+I13ACxv6RQMoBjchL/ceCIf91Ujdtb3Sg2kq711ug3vqpyxQXvJFTxeZi4d6iH2/k1JVcS8aeUVse9zGSDQe10gyRjzNPzn8Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1286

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

The patch base on kernel v7.4-rc1

previous verions link:
v1:
https://patchwork.kernel.org/project/linux-usb/patch/20260918071103.24482-2-minda.chen@starfivetech.com/
v2:
https://patchwork.kernel.org/project/linux-usb/cover/20261103064836.71059-1-minda.chen@starfivetech.com/
v3:
https://patchwork.kernel.org/project/linux-usb/cover/20261125083736.50606-1-minda.chen@starfivetech.com/

changes:
v1:
patch1 and patch2: Correct the title and add more descriptions.
patch3: Correct the get iomem code and follow the comments by Thinh
v2:
All modify commit message.
patch1: Add new descriptions and add new property branch
patch2: Add new usb device-only dts example. 
v3:
Add patch2 review tag.
patch1 remove contitions properties "regs" and reg-names" items.

Minda Chen (3):
  dt-bindings: usb: starfive,jhb100-dwc3: Add adapter register region
  dt-bindings: usb: starfive,jhb100-dwc3: Add clock number limit
  usb: dwc3: starfive: Add JHB100 USB device adapter port enable quirk

 .../bindings/usb/starfive,jhb100-dwc3.yaml    | 51 ++++++++++++++++++-
 drivers/usb/dwc3/dwc3-generic-plat.c          | 48 ++++++++++++++++-
 2 files changed, 96 insertions(+), 3 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.17.1

