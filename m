Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797321581;
	b=HgvLhF57yiB0MBWfhzLkJCmd5Blpuq8HEHxVx/QZbcuhIOhJzPFuilGqWYvioUExFY1l
	 MMtnA6K9TG8YVbH/zjy/N98ps/olws/pTX1qVx69+r/ClppUu7+N4Wt9gTMfhzBJweERt
	 FWLAulB/S7QfbeM2OxyXoYs9B1qbZnr7QSFPR6npGtaMh5PMuuluHPkJ9pdWRgpeO5Vv3
	 w5WTTwzxsUK08xcJ+JECW42cd5YoW/mBUENTjnFnbPcesykDpYLYvJCNJDRqNn6HtuAOZ
	 HgDRmt28SyLk5O6CAG4j5/mw8OYEUizgQM2AJAtTtylg9QoguHbJaW5BLIsBBacGmGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321581;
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
	bh=LBRr5IIpFL3Qx6hH1f/njwHXMQnIhQlLLxlrBKQOiA4=;
	b=ZzedGNfki0DZfW8JDsNdWJuOAeV/tV4YTL1mr1Jkj1J6386ES8nf2u+ybldeeCvwLGGj
	 AXqZ/ViMo+hfecvLbmvFYXHU7Eh4COR8ofdppxabJEJmDHfF0yhTgvtGC7YT/0jzb2L1N
	 7zLW1Kf4I5MaDmUbdVKSOmQ7NonTeeDEdIBWteOFcA3BtqCgUNhzCwT4VYfAWD7SOH6HN
	 rl86CcluijZbSmzaS3w7+aWhrRmPqMOwhVks0SwoStvY0wSFKzSBAATUt+EDGbt5237Si
	 pUCiN9TwM7UKSR+yQxLvVd1l/qwshnzgTW34C//9WwYchi5cgxOY8TQS+xqySpe/hRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.90
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2090.outbound.protection.partner.outlook.cn [139.219.17.90])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F46606A685;
	Tue, 15 Dec 2026 07:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F46606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WZYvZxMyTgz8yttRUJpoF+8sw/GCg7bcN+yFLsdFGc3mGUMnDLbc1dr8mvqgQbiK5s15Lv6XMcmSfxehJfe5vmfFwAuImnsP0M0Btvrh5zGx+FwzxpS/wd1ocIm1Z0EABN07EhpUd6fCwSAFjYY4DliS+40tO8VRbINKeu+ZE+89p8AJtb9/kuyYB1/PeLxsleM6MeLq4jnDSyQ0cHYu1LCV78Vq+pwxeXzi92lFIy04GUvPOFPWnvKgLL+9TIy/yHrpZXzJ7K4TxtIJ2nAPZa2EbxKx5nQh6A29C4fLzUzbPU1S81luBIt2SYX3ZyQLVY7rxfopXsY7TNFGqeA/Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBRr5IIpFL3Qx6hH1f/njwHXMQnIhQlLLxlrBKQOiA4=;
 b=lvkKbYTkSz7lPBmOAbKn7dVn5twz8fiC6XM0olo9xkk0HPOQHNE5BkODB2C8kmhAHsnCD0zjsPzNteLrNlOTutumxzlEiblv7pOeA3S/22bFYLPdxZ8Z+f1C6c0uix4IPxF0j3PQelif77TEWLg8xLV9GEJCORnhHMpZ4GdudJ5V4H+3pKu1Bls2xDcvgh5LA9CALWKtpI/MrJem2/FxIUxO6Vli/nGrI9Uf8R2WVTTMgi64509tluE7C1dEthVEQBXU5SV9eeoYtMcltHw+kQ63r+MFJ+rXdAdSeyVvWMl4gsh9kjsyBii7oRcPTRv5rG5wY0Kn5VFRMGEKpWtlMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1304.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:19::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 07:59:28 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Tue, 15 Dec 2026 07:59:28 +0000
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
Subject: [PATCH v5 3/4] usb: dwc3: gadget: Add rolling back code on gadget start timeout path
Date: Tue, 15 Dec 2026 15:59:15 +0800
Message-Id: <20261215075916.107206-4-minda.chen@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8ccd0926-7c42-422b-3301-08df5a8157c4
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	4bkubXU2CpsChXRap2Vc3kIdUcS9NBZI9IwZ8ZcSPNVeUOIpsfQJ6JbDBl5pBJX8IeB7WeXFEL0BMaaXOHRpSWKwIVi0Gw7oyUXGU2+vyeSDL6OmxFGcsMQi3ofAl51EODQi4tqiFXWlFu0O7XSt1C99TAUbQpZ3KOdEkDf/RAlHu19RP7y+k7BFq4rSIf1xYtuHEHvT7jYBh23LWvuwcsLqcNK5raTs9Z+W2ryecqs8diL8p3ss10uarTbtIFWRRojr8KKNcjlfzcW7yAacQTHAc5lc+91deIL2bRewdgDmx2EUVNxougHG9ymj+MkhMUjJOrGFjg/Jg7/nxLK9ugtB9DGsewHNi9X8zExKdoP+NQsuxScubQ8o4OoS4F1j9AVfFgweG/nxFZEJLD4Mq0Li+s0EabHOZ96h9rAVXHpnBceD2fgYcCmcnt8Af0ejb/wxao9MITOdnHKoeodJhs7Gda6Xe/GDt07nbYbKFH0CTHxHiCatI3i1TdYFJp7MycfuYB9wJ7pjmcjhZeBnlNib02BldIayQztlABV32b7S2wgvt7j18F438Nu11dzD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lFC1dBqrfU538kcBOFdZX92DF4+UNi2u+Dv5/KV+RjU1bmlndXA6lCL7fker?=
 =?us-ascii?Q?ij3EmRNmWyD/3m3qZif64rkTmLidr0Ekc41AgqaLkEP9TloV12r7FDIKceWM?=
 =?us-ascii?Q?k1rftkLxQd5F6ZTvfWvzIwDhateu+vOtF2QiRqbjQCQpHuwTcGWtXZQ2P9ha?=
 =?us-ascii?Q?SFIrDhh1RP/+nzJbaLF2FbpdNYUU1FWwl/Nkt1/PtoLNHDyYxGYda0ca22JL?=
 =?us-ascii?Q?vN3zPUJSDZHLiD7YWTdzFuBab3CxoRpgAwwtr4UBZW/5IUKg5wiIi1fsOH4U?=
 =?us-ascii?Q?zb+8vxoI58DJ6i+26NPfxL11umNGXetNpQm5PoCsot/ENeyomQthYsXPq9NL?=
 =?us-ascii?Q?liMYseFzqtDDp05Ljv0QwC1ZjLU6+/AZzrcqIimCMbySSjkJqKITj6mrCqk1?=
 =?us-ascii?Q?Zs2OotxqolVqbjU/5Q9CeLSGPrK1FjuiDzDPws28qSdZUyfUMPtM8cC4KG5u?=
 =?us-ascii?Q?1mBKcCD5w16S6dMxl/2Dglh7Ba7r9iMFu/QvCswsV5GWtHcpHdFoWQySgg0I?=
 =?us-ascii?Q?mTijTp0TA9qMOuwCHC+vy4JWIRrqbBiOC8FVQf91PyUQNA9+ZVLHGf17NeKp?=
 =?us-ascii?Q?HGZ/dJencKtcRV+RwKflLQ1Euhqfdr3K/E/OL5PzbvDeCxi4ml+huB9F34b/?=
 =?us-ascii?Q?1a4HtwcG6PhxErT8pJfbM3dhISjErzM73toI5oTxT4N5kfOzp0dGjsj5hIXo?=
 =?us-ascii?Q?459gBA9xk3P1CT8h/oIBZYqP2YrSzLt2HziwPZFrWPLMl1mxJXbfCVPbub66?=
 =?us-ascii?Q?j7FTADOLo/pIQBThips6RIuQE2wNKYJ2Cv69WSIuy9EIbMQ3QfuqxVzhosyX?=
 =?us-ascii?Q?geL35kK1nYa6i9FHfG2Y5P+SMv/AEDrLMtzk1qdsIzNfVca+sYFHpfMUmxzb?=
 =?us-ascii?Q?kKk07Ws95y/3WSwaRc8zqfDKpNncGHT/XlehZJqvluJuPwyeqP+qiaX+Dyku?=
 =?us-ascii?Q?WSQfIrkY2eqJnMkDttYgZmj5qmuxc+kxuf43SQyVSOptjJNQBowl3/SRmPKL?=
 =?us-ascii?Q?w+ghGwC4T0GOUOy5JevhXbzCu0rpQThbUkLJSJlyTY9OVw7mnLgiEXjqKsBs?=
 =?us-ascii?Q?LGQeh4ASD7HcJcRk8kaaP2TKohbh4pu72G/f8cXjBL4ibJMcYBbztpkn/pQl?=
 =?us-ascii?Q?PaHnAEonYPDb2cUO2TVSXNSS8NAy597DGAKKFpRVnCd9ECv4FftEFlHg0nbB?=
 =?us-ascii?Q?5g+kL2GfGqUjuQT1Pwk4lSXJ7e2s9pWHF+mVsElgY920gz6GAjOXMZn0kbvr?=
 =?us-ascii?Q?Yu0sb4+UB0UVsegb9GLlsJeeveECrttZhCQOowVxnNtwoigZRKAbwHIFUVzG?=
 =?us-ascii?Q?HIqh6ghG8qyXWwWUH08HLlzn3nxzJqA372kDOpkEbWv2pySVASoxSo6UlHuz?=
 =?us-ascii?Q?VdthsnoSWESt5N2vK+stQ5b8N/SdFGh2MtCDvf9v5n0uoOfzGVF+0QRIYI4v?=
 =?us-ascii?Q?pwXHeevSn2741f9K5uwyA8IiG2MJ/g9bwo2OQhmhM+iYiFIStlF0fVF71w4/?=
 =?us-ascii?Q?VjRNPK3MXcltW0EqGXlRV5j/CBZWyxvRGE4VmTvCuAXWXdJgifA8HnzpnaK5?=
 =?us-ascii?Q?nO227x5UQrVBFlRRvV/d4IWEvbqMXG911MCe4zEbleO4JSzt+ieXEhg+DhbH?=
 =?us-ascii?Q?7/8WPHITruIIkSbX86hdAt8hMBuAMU5WD8ze0gsEJjJxFv5YR/61ikp2YVCO?=
 =?us-ascii?Q?DirWlYwIV1j+TcSZI6PS1OuGRjv3JArVs4924Nrq0Fn+9xT4J/weexXHeDRU?=
 =?us-ascii?Q?sgKmq/ZWq3v9IM01pchOnCU+g2Gc7pQ=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ccd0926-7c42-422b-3301-08df5a8157c4
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:59:28.1230
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 40i7W6HEnbMjfMLGa1bBaskeLZPLAWrQROeU/kG7UFHZwBgOHoBfRKUfqvk0I+1G/muo4TplJ1InXBT/p6mVbK2rEGYJhcPXHZiQbMg3jIc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1304

Rolling back dwc3_pre_run_stop(dwc, false), DWC3_DCTL_RUN_STOP,
and dwc->pullups_connected on the timeout path in
dwc3_gadget_run_stop().

Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
---
 drivers/usb/dwc3/gadget.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..0ba698ba67b3 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2677,7 +2677,7 @@ static void __dwc3_gadget_set_speed(struct dwc3 *dwc)
 
 static int dwc3_gadget_run_stop(struct dwc3 *dwc, int is_on)
 {
-	u32			reg;
+	u32			reg, dctl;
 	u32			timeout = 2000;
 	u32			saved_config = 0;
 
@@ -2712,6 +2712,7 @@ static int dwc3_gadget_run_stop(struct dwc3 *dwc, int is_on)
 		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(0), reg);
 
 	reg = dwc3_readl(dwc, DWC3_DCTL);
+	dctl = reg;
 	if (is_on) {
 		if (DWC3_VER_IS_WITHIN(DWC3, ANY, 187A)) {
 			reg &= ~DWC3_DCTL_TRGTULST_MASK;
@@ -2745,8 +2746,15 @@ static int dwc3_gadget_run_stop(struct dwc3 *dwc, int is_on)
 		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(0), reg);
 	}
 
-	if (!timeout)
+	if (!timeout) {
+		if (is_on) {
+			dctl &= ~DWC3_DCTL_RUN_STOP;
+			dwc3_gadget_dctl_write_safe(dwc, dctl);
+			dwc3_pre_run_stop(dwc, false);
+			dwc->pullups_connected = false;
+		}
 		return -ETIMEDOUT;
+	}
 
 	return 0;
 }
-- 
2.17.1

