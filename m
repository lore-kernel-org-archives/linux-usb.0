Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411674;
	b=Id6zrU2TLHU1ANMUmLJibHjFAlBrF9MJPqH8CLEa0iUnL99pUJZRp6inzt8ymI1scM+1
	 5auyd+PAthwbrXnBIhpqIQPq/yCTpVTUEeYAulrPEJXYLiIe33MpanqcEzUfbJIQtVV8O
	 oYATxTzBAN5dzJ9swZxjvFiTJg4uQS2x9R5IohEYlUr6+oF/WfCndhGC9HCutjBIloY32
	 wmMYu4cPaWIrAsdmNQ8Di2GS0JCLB5d9eSq8Gh9WDJH2KBT8FjZJ2HPOXUY3z+ELY3+pF
	 x/eSHqqgdH7Vw8Ei11NPaz8F8EaJi8zbA7W4+HIvF2e5c00vhYQGID5Y0vn3aKd4HnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411674;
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
	bh=SFHuvhi69eXkT19Q40w+f2lQT++32QBGa2GJVjDDLa0=;
	b=fDfQ919fE7gRZuVDlWQlKVMfiDkodzV85w+kvzDvOIgzTMmsckrte6ctkHmHLCJwDbG6
	 bNko6DnXBtQlE6hq6bU+o/GNTxj7OzRIeHY/5ymt+mWVDBZuv1GZ5YK6CGZrCO2IGFAs5
	 yqRtXF/zjkE3WtDq7OrZu3fiWBBRmUeCHOWdYWyAkrck/ATnQAbrSdoMyKOfx54RGO6w/
	 MlBgt8SjShAfQqmNDHTqMKr7TgDAhjeHcy9nADiL1jM2sWvyW9L2DT7AX8ob5BXcV6rwJ
	 dPX6pZTbTNX1lfFlnWurTtYIO15TwTB6PoB7yAd72ta4iuXXqYd680dij/mXn+TX3mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=ckeOOr6p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.11
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11012011.outbound.protection.outlook.com [40.107.75.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AC0606A32D;
	Wed, 16 Dec 2026 09:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19AC0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=ckeOOr6p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j0PzDfasBqEYSNLXyIOUOUGW/ViJelEp5/o1P9yajTuCNjWnCdH2K//YgvfCP7k/PJ0grrDNaKSi2Am91EiCbs+lWocmjyr03oMy15m/LA/aBnowV7GK4RbKgSrDzgtNRhCC2RRJoNhZeM3i34ubZHfNOgnNdFPa2ExloTBeCK7uwqcVUC3J3kOC4TQFrZ6STBZwUIHZGHBsdt8HhlcdhsLic17CEt0i8uzpcOwtB7TV5TTjJs01Y/zl1c10Iz0RMuB6zvGFlv0AxPCSZozt4o9qZIFtwBYjB43mLkUdtAy/Ds60CRXzZpeRckTDD2j3+j7f8XDWPIfwpD/n50afQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFHuvhi69eXkT19Q40w+f2lQT++32QBGa2GJVjDDLa0=;
 b=tqCdkcOj/cSx81Jndx/cVmNqGK3L5xyvUqhVJyfQOUCQ5r/q0FiwIKTg9ucNAqt6kPoCwYAcz7DJESfosy3g4TLzRAZ35L4gmgoZrHhRnFk48d+z+xf+lCQSnLukK+XGMBIqot+AMWWWYm7JkRzKgqpIbDLVSHqihCyJAVmKpPvtOWSe/4sAkHcpiGT8b6NtyLwsDZXLPn9irxJlwMKyqmEREuZ9cfWng9UFD2Yriy4SnmEfZ30NV4P+BUj+BBquhU0cxD6H3N2BOhsN5FeAIozoDzFMibvlobYjg8T1dhTh33vgQV4RJGvt3SgaDjBDU6L8zCi0Yjs4Pfg03sYFmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SFHuvhi69eXkT19Q40w+f2lQT++32QBGa2GJVjDDLa0=;
 b=ckeOOr6pcZbSpT8Ca2XM3dac+VsvE1/fWh7VGcOwYxGNazA7tV+dYRll4YstOIqfmlCcDuMLmRWCsXbWGPvLTepbiKtAqQWaq7ypw+mrRb0RXuJfsSCWSo53xtb02hbw4nP8roUDMTc1V+oTowQhyr6IprMRARFJGj1dqEIeruU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by SEZPR01MB5206.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:09 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:09 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
Date: Thu, 17 Dec 2026 01:00:07 +0800
Message-ID: <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|SEZPR01MB5206:EE_
X-MS-PublicTrafficType: Email
client-request-id: be861bfc-2945-47e4-88dd-bb55ce31eced
request-id: 24e399a6-d952-40b0-d7fe-08df5b531faf
X-MS-Office365-Filtering-Correlation-Id: 24e399a6-d952-40b0-d7fe-08df5b531faf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|23010399003|366016|56012099006|22082099003|18002099003|261021123027099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	uviYjqmQcwA5KONWmu/o6/kJGuCw2wvqZRJZ3qTxBPZQ/33Mf6TqvdWrH9RjQmfz3fq+a2pCTl758S/50LaHkwKN1OXe6IK/Dm9kD6YLY5w0fI9WTbg5LbwKVXAaojuiz4APe4bc4aYI0xAPSQ0w+4a96GdRFo8fXpVrpl9T0YxzOUHpyv9KpxTvWFIQnVb62zrvKxIEgSPK6qXYQS2AcP+4v1W1h643AyavbrMT9lSHc2eWyNW6QXQTI95yHzYtyK4bz6gicGCcSq1lrpamKS5Vn22/uPqgVvXgstRznuKrtx5QcfeiY/Z590khiYSB7PCmjBZHTEYGtS0e9KfqFatut8VpBaL//87zdyPthtBuWXEh2e+Al1hiqwDi0Yag45QL9feM1obU09BTlAHWTU7BruaRqpaoE0auQEzRe05gTOAxAvjlroZ+f3YaEgsKNJBimimERtgTibT9FdDK7HjIGimfN8yAr5AIzWyunsONXUx+R935E9WH6Q+wXbWzFCXkJAekFOjkR5OL8HeL8ImwXetTbMH1Rj6RhR1REFELuNyUK4X6/NNXxwEJpIk/1NPkJKqRZCTf33HaMh1dBXrjHrivQxnbFvXsO6jq8eBFlDcHul6yM/8k/rHjpcrUV/CruWcqVY29j7mr2CUwfjKL60dD4KWP3myWznRwvr0rQAeZepSrZ5SxDyFqTTGf1wmplNGki5KXbhxiGiAHhJX/Foa8rnbW0QcYbLkdQyQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(23010399003)(366016)(56012099006)(22082099003)(18002099003)(261021123027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A4SHv6bOw2+i9wPCYhtC4bBAZZxJ9PXwyYbNZSWuk7nKDhG1DqORl9IR6/np?=
 =?us-ascii?Q?6Ram0gBT64aFN+MlyIdGwX2Np6CEz2dy/XcFPJIGyuz6b5VkspvuPZUYXaGR?=
 =?us-ascii?Q?lEomuQeOZo+641VSu9rsymXjVYq5KRhDvDQ4O5bnNefnP3EBgmVfaK4mTu3B?=
 =?us-ascii?Q?Jc9D7QmkkUe4wmnGfwdTtUZ/53KDfpdo11bueWcdEegJPnWtfr8t0ilw33sv?=
 =?us-ascii?Q?pyXs7GsOjxJktDug5xhCnfhAonlUDKY4/KatzC4iUpvxJP57xPv7BpFriGze?=
 =?us-ascii?Q?qbQxOtlkLK730muX8zHoasv8vVhkW9M+AB/4CYyXU8ikYmoFxvk9SbeV8Opg?=
 =?us-ascii?Q?DbTIpjBM7U1fYMZ12ZlyDrhkBoMCOoLsHr+soqKBaGr1niAe08p/3KXJvEvT?=
 =?us-ascii?Q?30wd2jfzMvXYLQNPuID+gq1nCU5i4gFLkgPPI0RnoCQtP6LpYzHgTnYGoGVL?=
 =?us-ascii?Q?xjxKbCfM8d384mqO4UJZSPkKVCIooI2MD2Z7v4FGQekN7RBWfxtg2lTO+cbK?=
 =?us-ascii?Q?bWM5NaqLuIQuL2tzixtUEN5bbu4jxdIPsF5G57Ub4heNdhX3AdlFz9TgSLFx?=
 =?us-ascii?Q?dkdJ3l+yjE5Zj/dDthC8F9WkfZ9Ui+b77KJUAO4H7CCTOi99oQ3NSGVNmvI6?=
 =?us-ascii?Q?7AENd419lzGr9M75iHtvsz/zBHiMePJgPRYCWjGSGrn794eHKegDmnWQEHxe?=
 =?us-ascii?Q?RQP5cUCKrPtEHcccR+D+U59HnbjZuhqOKRwDpJTJONaoj4Zv2ilzB5NRgh32?=
 =?us-ascii?Q?NNaJuZXRU/BHkyTdm7Sdc3z4w9CNRK0iWEI65gDurWJDhRPPFQ8x/UTi4BfQ?=
 =?us-ascii?Q?e76q938E2sM8uHj3aSIbkSW7mqGTFZkZCQUwi2NH7UNhxGcQDXoZFmCkKl03?=
 =?us-ascii?Q?fIXkSXtqUv6Uhs/WcrGAribPGA7Uq5nSOqvUCBYWtrtKCD5nzJ1NUvgwuAnn?=
 =?us-ascii?Q?5cvu/xEPx2YVCe7blutUsyxnT4z7R7LE4dol3J4mSvTbsUe0+SKsJG9iXXkp?=
 =?us-ascii?Q?9Iw5Kh+lGJS2JKdwVmH9BvjsQ7EcRAHJi+BnAtWvl2Mu3P4yLvy0ZWmGQGNy?=
 =?us-ascii?Q?Q24zyJSzl40A1Usg2iWG2tL79IDXyXpFgE46miyMsXt+7rqbvFZA8df7qk0O?=
 =?us-ascii?Q?pvrF0yGHCUH/pub4L9pVT3LrVHWK8n7wnvTFIko/uW4xHSa8sK/ny5Ux+1Mu?=
 =?us-ascii?Q?e7WmHyrwVnSbgDSUusN1+iNKFKzRe+A3jzxG/h+ew2tKT34lnVKJuP6UGDJA?=
 =?us-ascii?Q?Glc94abxdyqxdlmX4Yayy217fc9CpvR/mQ9ZoIbwC8i/Ee+BMw/48SXqoQ0N?=
 =?us-ascii?Q?PXDS0vs7qgskbUr/h9OU7QuV8cOHrEHBdbccWSIhItV0r9K/iGWhw4KDYUoC?=
 =?us-ascii?Q?zPq56kPPkVAA1if+FwL/1Wsoi0P7IIfhnTAYJ848FdAsTx4S4jDujUAqmdYe?=
 =?us-ascii?Q?SF8xxdCIZ1+TWygPI0vLiawUgMbNg8Xgl1OGd05b50ZyT83eJdDGFBxB6dwb?=
 =?us-ascii?Q?HYoVy8H63UJnlKyG3ZxfYKAtm4fe+944ZSmYyLF+Nn/pP8hFc8sxts1Wq7Gl?=
 =?us-ascii?Q?tBYOvKXD+a4liMcDgwaJcuDvuTN3CCPlcuouy1i1Lr6JXvHdDMNSN/0Q/Drr?=
 =?us-ascii?Q?qy8fPjJhUAMz0N7GJec2OsiXOIQRvssU2daRP7AqgRuxBiib3oR+v8aoAhTo?=
 =?us-ascii?Q?pVGmC8O2awEpyL1sDgx1TgEUqCM9S/R3viiKfVHGU9pRXK9XiRGaDGf9KWiQ?=
 =?us-ascii?Q?SWtJ67fY2prLr8NsxJBiaMxfiKxBrOA=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24e399a6-d952-40b0-d7fe-08df5b531faf
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:08.4684
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xM2vOpDPsahCj+3KaV3+o+OBC3dFAKgVFMSdqfdhTTrBgnhfhu9zcMZ84yJp60/W5hq93lkQm8l/oz8JXJAEBuNiaiixeU8C5kq82Tub1DU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR01MB5206

mxuport_recv_ctrl_urb() uses usb_control_msg(), so its callers need to
provide DMA-safe buffers. It also checks the returned length itself.

Use usb_control_msg_recv() instead. This helper provides the DMA-safe
buffer and reports an error when the device returns an unexpected
length.

The three existing control reads all expect four bytes. Use stack
buffers for them and update the callers to handle zero as success. This
also keeps the original USB error when reading the firmware version
instead of replacing it with -EIO.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/mxuport.c | 100 +++++++++++------------------------
 1 file changed, 32 insertions(+), 68 deletions(-)

diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
index 319704e64528..fa75f844050d 100644
--- a/drivers/usb/serial/mxuport.c
+++ b/drivers/usb/serial/mxuport.c
@@ -311,32 +311,20 @@ static void mxuport_write_rollback(struct usb_serial_port *port, int count)
 }
 
 /* Read the given buffer in from the control pipe. */
-static int mxuport_recv_ctrl_urb(struct usb_serial *serial,
-				 u8 request, u16 value, u16 index,
-				 u8 *data, size_t size)
+static int mxuport_recv_ctrl(struct usb_serial *serial, u8 request,
+			     u16 value, u16 index, void *data, u16 size)
 {
 	int status;
 
-	status = usb_control_msg(serial->dev,
-				 usb_rcvctrlpipe(serial->dev, 0),
-				 request,
-				 (USB_DIR_IN | USB_TYPE_VENDOR |
-				  USB_RECIP_DEVICE), value, index,
-				 data, size,
-				 USB_CTRL_GET_TIMEOUT);
-	if (status < 0) {
+	status = usb_control_msg_recv(serial->dev, 0, request,
+				      USB_DIR_IN | USB_TYPE_VENDOR |
+				      USB_RECIP_DEVICE, value, index,
+				      data, size, USB_CTRL_GET_TIMEOUT,
+				      GFP_KERNEL);
+	if (status)
 		dev_err(&serial->interface->dev,
-			"%s - usb_control_msg failed (%d)\n",
+			"%s - usb_control_msg_recv failed (%d)\n",
 			__func__, status);
-		return status;
-	}
-
-	if (status != size) {
-		dev_err(&serial->interface->dev,
-			"%s - short read (%d / %zd)\n",
-			__func__, status, size);
-		return -EIO;
-	}
 
 	return status;
 }
@@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
 static bool mxuport_tx_empty(struct usb_serial_port *port)
 {
 	struct usb_serial *serial = port->serial;
-	bool is_empty = true;
+	u8 buf[sizeof(u32)];
 	u32 txlen;
-	u8 *len_buf;
 	int err;
 
-	len_buf = kzalloc(4, GFP_KERNEL);
-	if (!len_buf)
-		goto out;
-
-	err = mxuport_recv_ctrl_urb(serial, RQ_VENDOR_GET_OUTQUEUE, 0,
-				    port->port_number, len_buf, 4);
-	if (err < 0)
-		goto out;
+	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_OUTQUEUE, 0,
+				port->port_number, buf, sizeof(buf));
+	if (err)
+		return true;
 
-	txlen = get_unaligned_be32(len_buf);
+	txlen = get_unaligned_be32(buf);
 	dev_dbg(&port->dev, "%s - tx len = %u\n", __func__, txlen);
 
-	if (txlen != 0)
-		is_empty = false;
-
-out:
-	kfree(len_buf);
-	return is_empty;
+	return txlen == 0;
 }
 
 static int mxuport_set_mcr(struct usb_serial_port *port, u8 mcr_state)
@@ -1229,51 +1207,37 @@ static void mxuport_get_fw_name(unsigned long features, u16 productid,
 
 static int mxuport_fw_running_from_sram(struct usb_serial *serial, bool *from_sram)
 {
-	int err;
+	u8 buf[sizeof(u32)];
 	u32 reg;
-	u8 *buf;
-
-	buf = kzalloc_objs(*buf, sizeof(reg));
-	if (!buf)
-		return -ENOMEM;
+	int err;
 
-	err = mxuport_recv_ctrl_urb(serial, RQ_VENDOR_GET_SYS_REG,
-				    MX_SYS_REG_REMAP_OFF, 0, buf, sizeof(reg));
-	if (err < 0)
-		goto out;
+	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_SYS_REG,
+				MX_SYS_REG_REMAP_OFF, 0, buf, sizeof(buf));
+	if (err)
+		return err;
 
 	reg = get_unaligned_be32(buf);
 	*from_sram = (((reg >> 24) & MX_PWR_REMAP_MASK) == MX_REMAP_TO_SRAM);
-	err = 0;
-out:
-	kfree(buf);
-	return err;
+
+	return 0;
 }
 
 /* Get the version of the firmware currently running. */
 static int mxuport_get_fw_version(struct usb_serial *serial,
 				  struct mxuport_fw_version *version)
 {
-	u8 *ver_buf;
+	u8 buf[4];
 	int err;
 
-	ver_buf = kzalloc(4, GFP_KERNEL);
-	if (!ver_buf)
-		return -ENOMEM;
-
 	/* Get firmware version from SDRAM */
-	err = mxuport_recv_ctrl_urb(serial, RQ_VENDOR_GET_VERSION, 0, 0,
-				    ver_buf, 4);
-	if (err != 4) {
-		err = -EIO;
-		goto out;
-	}
+	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_VERSION, 0, 0,
+				buf, sizeof(buf));
+	if (err)
+		return err;
 
-	mxuport_compose_fw_version(version, ver_buf[0], ver_buf[1], ver_buf[2]);
-	err = 0;
-out:
-	kfree(ver_buf);
-	return err;
+	mxuport_compose_fw_version(version, buf[0], buf[1], buf[2]);
+
+	return 0;
 }
 
 /* Given a firmware blob, download it to the device. */
-- 
2.53.0

