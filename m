Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411678;
	b=1P0dNkVUtGVYxvzOlhjTbXQIdLrpMsPRsm7/RfgKhZZjbNW+T2Frlr4XalicXcIPBnMt
	 UvAWCQ1XsdEFyT5iURU4SqHyPGwGobNhbFrg178T2YJkVV3aeUk2SIaGZD8nfSvYxkVbP
	 7kqM2yN9BDDOTesfdKdIHjPqlgdAkLTmJesW5D3Br6Duu6J/9H+QlsOuVeF+yKGKc4AGM
	 Abhok2nokTLQ5qFBcosSYe0c7x6XZlLMFZcGf1y+KlV50OsNO8z7sjaCL2XjW+9d3IYyD
	 YjYXXH/k7GN+PsjJZMclXsrZIOhIKr6Foe7guDq65Hk58Vp4Pa1dOf6CTYgd9z+Rx+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=pP0FhudW5yjyNaXf0OUwtJBWiyuVrPXcyCVD6q4C/ec=;
	b=Wm3LWyJsHDJxE1LFf95YyEICGyP+uY7Ehd7LKPm3cIcT3jkubXlidPRxZuxxTZf+3Ti3
	 zxgOKe5Tb+Y0MEppFa2BCHAZ3QAjF2GJPG7lOTayFjxOpEY9fc5/Z9uFwVZ4S/wmx3jyT
	 HdSihstx9yT36arXsMl+Q+6PbLp0kMij2ImalEEiQNTImS/CsSl9XfXB183soH70LF0uF
	 uHSXhTijFr0qYhCv+kHamDJSda9Inkz9ODvujN8WUOYLUC1ep4dLcx/KBOSRrt7hmEDlm
	 EQTloX9WYTR2TdrVI+eAOyRk13MJQ9EjBmipvonQ1UX6wiNBSQfh1Cv9OkDZmWz9sHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=fxNDQlGV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.57
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012057.outbound.protection.outlook.com [52.101.126.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061E2606A33B;
	Wed, 16 Dec 2026 09:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=fxNDQlGV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yk/kMPjNKHfppwidlHJWqIyWtbahUbReYLT/EFKs0WGxP2cZg3+2YXkRMuhGqF4Xxr4u9VCx3O56FYOWytEsrehxXgK6ETTWG6jrvzZW9siglqwv4BxW31uOBumV4fkd77uaJbCRg/Z7JXjOvuPviFGhYwleEUfU4Z1nLx74CS3AMwg1fYOaERpIY0xO2eigRWW5Rvr9YUM/l4jUgYkDG5EI/sXnhoPSuTaCv5RYcpMx4qr0wNMItAZMaDmrMdnbVEBA9BC7crT2COrQq9IKvbZJpDUP7lwkzhzdFxhiU0ya2/b39G+jYSdBIL72FapxtP2Qt28HQgHOALAEHwu8fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pP0FhudW5yjyNaXf0OUwtJBWiyuVrPXcyCVD6q4C/ec=;
 b=vnmHrBgdvL5zOmFTM1p/THq4HdYN976dLw2zxvl81PQgNQba920Xh9EycC00Ol62Uc0cfsD2JVbExDwCT8yneb/OiJBNkxWZM5Q7Y+dPyCowIPLnytppPiNVV6R+lIpCq/bQshEptx/SgHhnWHXOJV2siFAPekBT9TWPNAUKlIDNyLmbF4YTZSxOSnlzO0+0CTPvbu0Xf9NN6n8KokweCRWxC16+RHPg0/BDmy1C8D5HOLzSQ/PE65GBnYd37Js+CPtRAZdnvEPMRI8+wmcAQ+djLseAnCA8nD3KnXCzMs/zclA7sXAt9o7X9ZTFYcEtfIdfzHzqdIuNtFkIIRxrPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pP0FhudW5yjyNaXf0OUwtJBWiyuVrPXcyCVD6q4C/ec=;
 b=fxNDQlGVKU8bNp14NE1mICDSp/WU7aqy5sDABVmfVS8Ksi5cmrRFVGKkjwue81/y/KWaEcSEJ8I15HGW54ozicpVD4eNMxibyezM4h+P138bVn8FHNr8z5FYB7BE40sxhHCOHI8BVTSzvp36pt/7sNyQn+15ehUc5CYuYu+2WtQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by KL1PR01MB4886.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:15 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:14 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 7/7] USB: serial: mxuport: wait for UART transmit completion
Date: Thu, 17 Dec 2026 01:00:13 +0800
Message-ID: <20261216170013.11132-8-crescentcy.hsieh@moxa.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0048.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::14) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|KL1PR01MB4886:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45a106a1-d5f1-4b67-b78f-9978cbfeb3e5
request-id: d006de78-8817-4ad5-f899-08df5b53236f
X-MS-Office365-Filtering-Correlation-Id: d006de78-8817-4ad5-f899-08df5b53236f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|23010399003|1800799024|261009223027099003|18002099003|22082099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	fxOlRDsGwWZH5HGYRCUCJZzzGXJdu7nPNUaOrIGylCV+3hw4q4wfp6VTZSH0YHJO7HIr6HiqXlt16MNQIg2l5V27gNylkfV0CRWvob6lUIyZoD/7h47kIOvdswnrmHyLfRN9VEdS5oD07aGtZUdPs+jMANsdOUdW+0jqfRMbRLPZQKhCCnXNTOQVSsrGOqSUtKbI0HTlSqGVHFJV2OuYzVyrxjYJhfp5czREDoTmTa6miVHQGvcP/OA28Lug4s+Us9Po5+xgLv8051BQ9lHm1TMwEmhyp9Juzn4x5v/bCJucSvuFVdmgBWUGxY9eMGXBFI2Vj1Q7ix1Y2OqMEShuW4WSpSCeMejTft3UM+7xjjnVwrn7V1tPpIkrnQfJbqkMdX7nI93JLLRGPphvqLftJkRPT+h4Gr5aTgWeyvz+JHgVLRbBEMlYrXeeqNgKA+D7W437EssV2UK4egY+rzk+lNZ3Y4w412xh8l4ZFru74CSGnvaPVZST+LSt6pp4pUyPdcXfXsJkr3pfoLhV7ymju7wde8vs18TxXlHnHsnpRbINORNYHBuP1TK1zfBfsE+mwP//Hj8nnESGDq4IGxU/SFE5Yq5QNgEPvuVtflpIkh/f2bsd/VlbTSD15Ckadpn8SHbsJsDFB9f8+P0kQA8B03Ysx4C0yZRFOEM/P+XAlCZh9JbF0Lz0GAQHudF5ede3i/7sjW/B7tqjmq2BYVvWAtCmaBsAHyGNZeW/LfKeGIM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(23010399003)(1800799024)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m4ro+amGHqGTKK7YX0J8yvVeOY9jR0ingN0u4wJMEXJRMP4o3gF+jHlGILe3?=
 =?us-ascii?Q?J/6xXkCR7IELu5MGB8Pnlgx2ZpoUAF6ja4fDz+2FK/igF7A99phnd7c7xJ+x?=
 =?us-ascii?Q?SJt8wO1M7oixWivMLWUvjipVIQMlDylLyIDjknomuUn/UWlrRpS4JpubHHKr?=
 =?us-ascii?Q?IJdD82y3BlT7V+3v7lbCOH0BtTRSGF+tyrulozSiiwV+hYITqI81QTbRCQnF?=
 =?us-ascii?Q?8uX9pGspqd40WFgjQAM4uSPwBY+0F0v3RLbwBkqmyVgXhOUgvNtM1wBJ+4M+?=
 =?us-ascii?Q?Kr7FkLSFJjUVaqvgzaHU+glPpp/QF+JetuY80ZwM494JR8HVTApQpi8KEThS?=
 =?us-ascii?Q?jx7unrQQrbqC6iFu46fr7FSpkQAIT4Z0cVPSopjmvq/33ewNLIsTxB77aenK?=
 =?us-ascii?Q?OHQJpHNTBqH3QdILAhNr5MDn5m0bECeukdcs8QSaD92etLVmM6Mz0EcK2vH2?=
 =?us-ascii?Q?4nzTIcd+S2juQ6SWH8BvAZw8mMlCMAPWE0BYnesXfhwx7gJXK3ZPXHe3j90K?=
 =?us-ascii?Q?TjS3Lmj+bxVs7jMuZ0xAyWXAJcjtyOrH5d8kS/ms3BVzgD170oJhRR+B6Cn9?=
 =?us-ascii?Q?Fo8mwUbSDGw/CUHfm+W/jV0GqdRTgQhAWPzDVmEIfwDlt/FvkSqqbfZJqzq0?=
 =?us-ascii?Q?FWr/kjTtXUwnhLeVMm1nWlb6y/5U776ZLS/TTsGkJhuWIjD5AeOentQVfDyO?=
 =?us-ascii?Q?eX589XbvCEv0KXCfz4GF9swV03iUiwcZbcy2FjYzaqXzdTo2yW/v9UA2znUM?=
 =?us-ascii?Q?obWDQLPKXcsxB31GUaRLNYwqEMrBJyMb6p7MkNlslHegZI8HgfKIScdJyxpL?=
 =?us-ascii?Q?xYOu8m5XNd1foWx+iHK6ChmJrThlFNz42q84dn5dAKqfH4hu5RikTfvsNIrE?=
 =?us-ascii?Q?OFkUtrB09JM3ItNdRICR36dmgTpcb/Cq4ib1t532NlOdtUrdtqL1eHzytENV?=
 =?us-ascii?Q?lnGe0ezX8M89zekRtWqutxKluDT3w/PvLQrwFftWmKrSRwjgYMb+xf86Zqt5?=
 =?us-ascii?Q?cM0nEUkDJHJGOA90aXC/4DzK040v/YA7/CsM2AS1kDcO8dk3us9dntceRYBj?=
 =?us-ascii?Q?D9IP+kWYoZrTXc14GJBD9hMRsTXjDmVvhQVE416uHGM5i1O2OLvkLHTwX9gU?=
 =?us-ascii?Q?isA4Ot+QX/ssntjiZM1VLTZDiKVUxjeb7xcW3JhZFO3CEmBKse0dzuMjEStl?=
 =?us-ascii?Q?L//1e5WGlV95FpK0djx8RJxCDCkxQuisxnUGmPoUT51KyPlfn6+7NM/ldkHl?=
 =?us-ascii?Q?LKzfEZbYWC3ulxrJ6bs540UhJxHlrBYsFoBm5Y1tQ3KzjAsSD8kGj+/xVGqK?=
 =?us-ascii?Q?Yy4DgsRxxLDcD5JJGI18mTDOgtfIicROebvrJ2lDW6gRHq8sOgZwP2vK/Q9S?=
 =?us-ascii?Q?W33sGMUiJXAyOXPdv1xBHPrz5nE4OI7ST8E+rptPfPKh0MiY9e92NXINVd/c?=
 =?us-ascii?Q?mk0XqtfMH5EUSnbLt9MJoSWkgEF488R3rcg6RcDaE1RzCjFaOIPgZbSqzJtj?=
 =?us-ascii?Q?ZbIIX30T0I23YeUXU5hLbDhlM837Jt6BVMdEu5ja88Ba14/jiDaFlfTsnyM8?=
 =?us-ascii?Q?9WrMqVGYWXhN/rT1x+H3gSRmHAGLn6RyT+JqnqqSr9E2Mi1K3HzdxPc54JDq?=
 =?us-ascii?Q?p/gurP8Xc8d3fnkgsTDYpowfGoel9zVwh1EuIqgQzPkHbLiUD/hBfsIRenD6?=
 =?us-ascii?Q?Dy3D9zXOTF0dzQT28P5MZFv+AK9c9clZzcoaSTFpT4XglnlNUjVmExjaBSyG?=
 =?us-ascii?Q?QoWqq8HDsxUKRc6rVNaUVoBiqq8B4U4=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d006de78-8817-4ad5-f899-08df5b53236f
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:14.7723
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s9xljWZ/5+pP8KJByIioin2qRTYFtKAW0Fv93vx7DpW/KBDZvvMvquZowPUXIhtyLjXYUkLOOo2B54aiXyf3TnIIpMzP8kO8bzU3OcjQul4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR01MB4886

The RQ_VENDOR_GET_OUTQUEUE response only includes the firmware transmit
queue on G1 firmware, so up to 128 bytes can remain in the UART FIFO
after the reported count reaches zero. For G2 and Platform UART
firmware, the response includes the UART FIFO count, but a frame may
still be in the transmit shifter.

Retain generic queue polling, then wait for the remaining UART transmit
stages using the active baud rate and frame size. Wait for 129 frame
times on G1 and one frame time on G2 and Platform UART devices.

Skip the supplemental delay on a pending signal or tty I/O error.
Use a single jiffies snapshot for both the deadline check and the
remaining-time calculation so a tick between them cannot underflow
the remaining time.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/mxuport.c | 67 ++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
index 5ba0659ad757..ba8de776c6a4 100644
--- a/drivers/usb/serial/mxuport.c
+++ b/drivers/usb/serial/mxuport.c
@@ -25,6 +25,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/firmware.h>
+#include <linux/hrtimer.h>
 #include <linux/jiffies.h>
 #include <linux/serial.h>
 #include <linux/serial_reg.h>
@@ -207,6 +208,11 @@ static const u16 mxuport_mux50u_fw_ver_offsets[] = {
 #define MX_WAIT_FOR_SEND_NEXT		0x0080
 #define MX_WAIT_FOR_PURGE		0x0100
 
+/* G1 queue count excludes its 128-byte UART FIFO and transmit shifter. */
+#define MX_UPORT_G1_DRAIN_FRAMES	129
+/* MUX50U queue count includes its UART FIFO but may exclude the shifter. */
+#define MX_MUX50U_DRAIN_FRAMES		1
+
 /* This structure holds all of the local port information */
 struct mxuport_port {
 	u32 sent_payload;
@@ -736,6 +742,66 @@ static bool mxuport_tx_empty(struct usb_serial_port *port)
 	return txlen == 0;
 }
 
+static void mxuport_wait_until_sent(struct tty_struct *tty, long timeout)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct usb_serial *serial = port->serial;
+	unsigned long features = (unsigned long)usb_get_serial_data(serial);
+	unsigned long deadline = 0;
+	unsigned int frame_bits;
+	unsigned int frames;
+	unsigned int baud;
+	unsigned long now;
+	ktime_t expires;
+	u64 delay_ns;
+
+	switch (MX_FAMILY(features)) {
+	case MX_UPORT_G1:
+		frames = MX_UPORT_G1_DRAIN_FRAMES;
+		break;
+	case MX_UPORT_G2:
+	case MX_PLATFORM_UART:
+		frames = MX_MUX50U_DRAIN_FRAMES;
+		break;
+	default:
+		usb_serial_generic_wait_until_sent(tty, timeout);
+		return;
+	}
+
+	baud = tty_get_baud_rate(tty);
+	if (!baud)
+		baud = 9600;
+
+	frame_bits = tty_get_frame_size(tty->termios.c_cflag);
+	if (timeout)
+		deadline = jiffies + timeout;
+
+	usb_serial_generic_wait_until_sent(tty, timeout);
+	if (signal_pending(current) || tty_io_error(tty))
+		return;
+
+	now = jiffies;
+	if (timeout && time_after_eq(now, deadline))
+		return;
+
+	delay_ns = DIV_ROUND_UP_ULL((u64)frames * frame_bits * NSEC_PER_SEC,
+				    baud);
+	if (timeout)
+		delay_ns = min_t(u64, delay_ns,
+				 jiffies_to_nsecs(deadline - now));
+
+	dev_dbg(&port->dev,
+		"%s - waiting %llu us after transmit queue drained\n",
+		__func__, DIV_ROUND_UP_ULL(delay_ns, NSEC_PER_USEC));
+
+	expires = ktime_add_ns(ktime_get(), delay_ns);
+	while (!signal_pending(current)) {
+		set_current_state(TASK_INTERRUPTIBLE);
+		if (!schedule_hrtimeout(&expires, HRTIMER_MODE_ABS))
+			break;
+	}
+}
+
 static int mxuport_set_mcr(struct usb_serial_port *port, u8 mcr_state)
 {
 	struct usb_serial *serial = port->serial;
@@ -1652,6 +1718,7 @@ static struct usb_serial_driver mxuport_device = {
 	.set_termios		= mxuport_set_termios,
 	.break_ctl		= mxuport_break_ctl,
 	.tx_empty		= mxuport_tx_empty,
+	.wait_until_sent	= mxuport_wait_until_sent,
 	.ioctl			= mxuport_ioctl,
 	.flush_buffer		= mxuport_flush_buffer,
 	.tiocmiwait		= usb_serial_generic_tiocmiwait,
-- 
2.53.0

