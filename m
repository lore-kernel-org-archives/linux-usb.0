Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411680;
	b=isUuWC/iO2fnL05exQUCPuvaROrRcIpEGa+Mtmm/oc1G/l4JL40gR3XWrL8ogLr5Ac8u
	 zKDH2gxTYdpp1odLtdJlxs4/CD9T9Rz9V0UvGTRIYC06k+4AzapyC4X09QZqGDQjGnzxw
	 EG4kPhkSYL19GB5Pdd7f+H3IjkRs3FF/ePc0onqOWy9q+R5Mc0ACx26IFZIQeKJmePhPV
	 w78QD4yCBb5vvrxdyXcOuNpROOA583ml3Oy5joe51mNId/mkuuRgr3ooP8QSXpGHeK6Ti
	 y6dKcXppIoUlxl4vOfz90kzjdTF22VDLVJ6j2UQs34/4qOf4Wp1ryIvj1pJpMRBMuqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411680;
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
	bh=Y6YHXthM2Z8OyiVZbv9lED1Av51CNars68wlt1nFGtI=;
	b=4NBEPMmV6L0Kf8/S/dgCI4L3hef/PPlWTNQTuCUJpsjY9gVBP4SFJzIj/dgLFbnq+Uyp
	 Eq2fiZJNkK2VjzT1rrSK4PWm1fuKV3+um7oZGvVFCv3g3BWrl0BYNl6KtIH6nECx7m+bt
	 IVs+Srd9zTaam7GmH2HmC/2obvaYQLuuGEG8W61cLG/RbniN9bn7yIFY9puxV6WHNXaFV
	 5Cn2uNHpLsl1ykE25VSQ4ZVOOavFoHRuftwi52wmoYte9unmGAB8AbmN9uV8LrRW9cfFC
	 cp+HDzMZVoFp7zu9u3BpKpMLB1VfeKFlTrgMI/mWpbwJ49objtcDRbh4Dne7Ucr4ZHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=WedxH7oS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.6
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11012006.outbound.protection.outlook.com [40.107.75.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF8DF606A685;
	Wed, 16 Dec 2026 09:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF8DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=WedxH7oS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z5m/EaVvoLQK80sBcGBYTdY1+BdBdz+Hly/7vdsD1/0peM63sXxTJWqYuEFpg5KUN9aFpJpP3ixZ9DIDL2wwJnYbNK8WnDQUx5nnDCEVd1IZRbQSxMDaSTx13cUxkaddlfJzv35j0ThA6FnL+PWUI1Ih/8HOBjGwQOrjv4dz5uT8yQ+w2c5MUfvuL4Y4+RwO1zRq1+6ZjhOW4KKSsZ3v8pT6z/dlCmc8ZgyeDxaCAtkHqHXQM9zwcxkZSTmDlw+CZoIL3oKJyAB3j3JeYgezhO0Kumt52VM5l6TkGyIhHUq0omFDmzz+uJFBb+SKxsDLer3P/rsyF6qVygSsFURkMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y6YHXthM2Z8OyiVZbv9lED1Av51CNars68wlt1nFGtI=;
 b=ELsqGOA9akF3mbuZdYNW+5qQ70OgCUmC3mHuJqqJOUTQDyf+R+fWpJESlZ5fuHIWqvhh10EMAIbPUi6INXcI3S98NO6dLZFOxiWpTWo4NI+gAXWrWw10Nfof2bA6pHpnUOxe7xKcB6ZtqYR8U0jk/okxRp2wG3xcPRjTA5X92cjkfG6RsyX/j/WPMdhqwy9l6kiH9xn2obH2LozlqPc42h0zwJXimUOQ4M2m1rARCtKCuxgUOC6B2xyiF1Mfnibo+XBHVmASeH/gU/aE3+HiFLq68K1GZlJacyD/50irIzQzosNNKM5poRZIFDEQnmnmn3+coPnf6itZdMjgcGAA6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y6YHXthM2Z8OyiVZbv9lED1Av51CNars68wlt1nFGtI=;
 b=WedxH7oSeNwBMjUAisTFvdyCm/79B7traoVjcGPmzEPczIC1biXGYK0ifAubUwPDagzwBgyjX8rHZA7bc5GgK6d4aU0hluYuIoU1j5diGmPfh5blFwnC+Xmhc6wokS6jyFFsl3UA5OE/rw9b2hCyKk2MxozMQ6LGXfV6bHy+xk0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by TYZPR01MB5259.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:13 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:13 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 6/7] USB: serial: mxuport: purge the transmit buffer on output flush
Date: Thu, 17 Dec 2026 01:00:12 +0800
Message-ID: <20261216170013.11132-7-crescentcy.hsieh@moxa.com>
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|TYZPR01MB5259:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2598c661-05e6-4249-8d72-f443f77350a9
request-id: b491a505-4039-404d-5b1f-08df5b5322e2
X-MS-Office365-Filtering-Correlation-Id: b491a505-4039-404d-5b1f-08df5b5322e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261028144727099003|261102130727099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	dsEvn04Uq3FPUk2zZZuTTynSraPd0NshLnmZkpBGTKgYqie03HgKVeAb+5xa6WbTTaSXlcgmX+AfayRHFc8utZU7DYIjEjxNjVWn2N46/r/KzT+nICXfiUaF6AirkiteXIc5oA0+L6xDSwUnM4SeI8G3CY5YEWskmNlo8sOmO9rsJFdxwpEwrKvJuSDv3m3Uh+c2WftF87JRn+tEZjx2ffB2KGkVFCYUe/pdqOghGwxcnMTQwGXMn4eu3bcoVfXADZkhfwUiIHvKqRz6KjMdGqChqKImbLIFD0GWmiKdEe1AvskeeSjbN8espuHtbh4Ag8EUJU+jvchT4mo3eqlyz9Pj65fC5JEz4O4277+A5mryubnim6N/MkBUuiqPXTsVTOa5vfbt8F+yLFZGfG09N0b4zzG1ghrCG4REFO54fp1xXkusJFBytJd9xSJIAOJi50a/Lslq4MKkTULQSaUHFcmVYQwOtHfP7l0XKTCQ3ltrqX1yFaqMyiWRX0euhXUtqVRZ9oQd7wbCiqb7S28ENYjajMGkmNYQTI/7B90ibGkiqwOBcagfTcS1iYxttx0HnCffCxFDnzIscnwwqPJBphFfUvT8sgCktRpO1JgvDp/7gfRnqEpWIWrPu2RPxEhQaoYMXGoIrVUXg38A4DOE3DKggcy3wJQnDLZUHAqnSoN+2QBw5AC2ozyDRW2Z1B6Wln6BPw/jK3Bh2sBSLIkDDS96IVKUvOVTqeH8dgKRNPo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261028144727099003)(261102130727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7qX8tKhJvObKeaoRpxQ7P4r0yi24y75IlUnT+VpRx6FgAaRPWwpMsWUcXcv4?=
 =?us-ascii?Q?0blWyvTE+kh0ws7TDSj1TbGmr6IIoh5gvRML7/gkRIUMFObw11Drdr2GN2Lu?=
 =?us-ascii?Q?NoAuX7XUhy6lkofUq24Qpmrm/X2lEr1ec1GHBwnzTT52rmgtBFkIAqoeFB8n?=
 =?us-ascii?Q?JM7iMlQ677/AyqniQAndXqAlP4Ck25owGzXnjSAQnIyxnTGRpOh+Nc42cTIj?=
 =?us-ascii?Q?oOHyClU7eLhL025IxqFiIT1EbgEIsYt9SysQk/GzvBbI1J8+OIRr2FnYtbUq?=
 =?us-ascii?Q?JF1xG+B1TGBt3uZchIn2keQGJ7NCtP5UknBaQ+oO5Iv8eNp3AoFYamn6BMqA?=
 =?us-ascii?Q?R/qwn2aesvBAxmlyc8sfGnB2QPVJuDH+svX+5koCGWbYtbUWop6aoG3bwXK7?=
 =?us-ascii?Q?34yjZ8TYAEnY5PNCNjaJPS9KmDRfjSRyUbzT5M49IAiAROiNS5I8v6u7qBJe?=
 =?us-ascii?Q?ugIHH6QZryA28i9gi3zDwGbm4HYHKXcFzLUtEjtqU68VBgFNfGBnK09ntBlV?=
 =?us-ascii?Q?u5ksUANjOM1GYpoe4Cgx3DxhgfrnsWuytEwu+0TIlGhqeUyePyniSSNCjjs+?=
 =?us-ascii?Q?61ZfA0nSkheA2R3Px7tFa+6lHa1Nve0FIR5TDG3oZV6ayjtwHlVAda9XRDqx?=
 =?us-ascii?Q?9S897bURHhfq83edzcphU+tqwm2Y2WCAaKP82zbHuU+SLgMAafCMH7evMUhQ?=
 =?us-ascii?Q?RTH169JBMvFwBm7RgSDNmBrDPWvP3RXNmKgvH2naNreK8S6A3DANaZ34AqJ2?=
 =?us-ascii?Q?grWingNS8SrQQONKdiVp7QyC2fEes631zTLPOVWr3WcDC2zks2NgoetQJktE?=
 =?us-ascii?Q?4uLNmPeDroLRL+Qrsd2CqQCQLBaf3rg9GuaeFk06kQKqyWJvl/3ZtzjrJgKo?=
 =?us-ascii?Q?4v/PLiELkDVqXNTDiZt5jGoxYpp/nN83dawh6BMfOQAe2ejjtf7dz1i0mppB?=
 =?us-ascii?Q?aHhhTQjTnuqseATmTRZx0p6z0/hkW57k1fqdb4ulOENAYnGXLg/ID4zPCQKa?=
 =?us-ascii?Q?imyFqkIFLN9krW3WEm0AbQ/RZYdb7AoiDZLzOMZsNFHzThZUDmQRf4/KJyXe?=
 =?us-ascii?Q?BwsKIGXzLoNGhzRfZ5eE3T0Kea1wnbam2Bh/kzajnZ2NYe6QrJnYqf1nbRCR?=
 =?us-ascii?Q?MCjsz1MrJ8zz+YDSLoeh7khVXVKiIrLghlVg7ql0juoXtwhA7L2j4Uwi2yr5?=
 =?us-ascii?Q?TgasxO8l1YU/PiZMq1Bjk9QgJaWNsAWURcNSl8vbDLX+tObmAkv3HqvLSo1g?=
 =?us-ascii?Q?RzidD4oI5moEIuBQonheNlFRICLSZWvy27KVGm3ruUplTGdZj6+ImxVA14Bz?=
 =?us-ascii?Q?IltcL85/NkVZvXEJtAGzRSUHgtTVM65+XlIEtrXmk4OvXtfAFR8MqAFRZWDf?=
 =?us-ascii?Q?5DuY7ycl+qFeFZmQFYmNV/omgsLvKVnv6Arci+kuRYwgtzskq7QEaAmWAPWd?=
 =?us-ascii?Q?DgHlXqxBodCsc0p7bc0NAvbAhamA2JIhOKB2AunGqIuAEvPBThDXAUtUIJbe?=
 =?us-ascii?Q?XUdta8QSxDLCx+EanYbrU8ufSTdMfPFVcyQ6NLujNTeE9/IqyQdWVU3uc0oP?=
 =?us-ascii?Q?7vFzzh8yecUzRmdXOAnzPNX34f6dtq/osnpO4+P0rdZ1c574d2MI4UyFP0m5?=
 =?us-ascii?Q?SPO1W5CmaXl9n+poiEnXDCzh+7GcL1/zl5NTGoBfHjm8iybVEZbCsSWYWyYE?=
 =?us-ascii?Q?5mFxy8wGellKRKdlMP6IT1rHyecB+jj/p2APU9wD3iOFWTriyBB9Iqaf0H1m?=
 =?us-ascii?Q?Oh6mcRuYocdedQNq4k49fDIfvhOukYQ=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b491a505-4039-404d-5b1f-08df5b5322e2
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:13.8035
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BO8AZxk/aSzdUh/39aArbNaL49puXMSPUcHnqUglsynmw03Ams5/YjwrDv8pTXEulE6n9+9bbDaUzksqnkqA1AAmrh2Yx22sy/mvl+YR5mo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB5259

During TCOFLUSH, a bulk-out URB can reach the device after the hardware
purge. A generic writer that has already passed write_ready() can also
submit another URB while the flush is starting.

In mxuport, block new TX submissions and wait for the active writer to
release USB_SERIAL_WRITE_BUSY. Then clear the host FIFO, cancel the
outstanding write URBs and issue the device TX purge. Reset SEND_NEXT
accounting after a successful purge.

In the generic writer, wake flush waiters when clearing the busy bit
on normal exit or after rolling back a failed URB submission.

Subtract the payload of URBs cancelled before transferring any data.
If such an URB requested SEND_NEXT, clear the wait for that request so
TX can resume even if the device purge fails. Keep accounting for
data that may have reached the device.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/generic.c | 20 +++++++----
 drivers/usb/serial/mxuport.c | 64 ++++++++++++++++++++++++++++++++++--
 2 files changed, 75 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0392..181f3c3003a1 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -19,6 +19,7 @@
 #include <linux/usb/serial.h>
 #include <linux/kfifo.h>
 #include <linux/serial.h>
+#include <linux/wait_bit.h>
 
 #ifdef CONFIG_USB_SERIAL_GENERIC
 
@@ -164,9 +165,8 @@ int usb_serial_generic_write_start(struct usb_serial_port *port,
 	spin_lock_irqsave(&port->lock, flags);
 	if (!port->write_urbs_free || !kfifo_len(&port->write_fifo) ||
 	    (type->write_ready && !type->write_ready(port))) {
-		clear_bit_unlock(USB_SERIAL_WRITE_BUSY, &port->flags);
-		spin_unlock_irqrestore(&port->lock, flags);
-		return 0;
+		result = 0;
+		goto out_unlock;
 	}
 	i = (int)find_first_bit(&port->write_urbs_free,
 						ARRAY_SIZE(port->write_urbs));
@@ -193,13 +193,19 @@ int usb_serial_generic_write_start(struct usb_serial_port *port,
 		if (type->write_rollback)
 			type->write_rollback(port, count);
 
-		spin_unlock_irqrestore(&port->lock, flags);
-
-		clear_bit_unlock(USB_SERIAL_WRITE_BUSY, &port->flags);
-		return result;
+		goto out_unlock;
 	}
 
 	goto retry;	/* try sending off another urb */
+
+out_unlock:
+	if (type->flush_buffer)
+		clear_and_wake_up_bit(USB_SERIAL_WRITE_BUSY, &port->flags);
+	else
+		clear_bit_unlock(USB_SERIAL_WRITE_BUSY, &port->flags);
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	return result;
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_write_start);
 
diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
index 326a5ce18c6a..5ba0659ad757 100644
--- a/drivers/usb/serial/mxuport.c
+++ b/drivers/usb/serial/mxuport.c
@@ -34,6 +34,7 @@
 #include <linux/usb.h>
 #include <linux/usb/serial.h>
 #include <linux/unaligned.h>
+#include <linux/wait_bit.h>
 
 /* Definitions for the vendor ID and device ID */
 #define MX_USBSERIAL_VID	0x110A
@@ -148,6 +149,9 @@ static const u16 mxuport_mux50u_fw_ver_offsets[] = {
 
 #define RQ_VENDOR_GET_MSR		0x86 /* Get modem status register */
 
+/* Definitions for purge request */
+#define MX_PURGE_TX			0x04
+
 /* Definitions for UPort event type */
 #define UPORT_EVENT_NONE		0 /* None */
 #define UPORT_EVENT_TXBUF_THRESHOLD	1 /* Tx buffer threshold */
@@ -201,11 +205,12 @@ static const u16 mxuport_mux50u_fw_ver_offsets[] = {
 #define MX_WAIT_FOR_UNTHROTTLE		0x0020
 #define MX_WAIT_FOR_LOW_WATER		0x0040
 #define MX_WAIT_FOR_SEND_NEXT		0x0080
+#define MX_WAIT_FOR_PURGE		0x0100
 
 /* This structure holds all of the local port information */
 struct mxuport_port {
 	u32 sent_payload;
-	u8 hold_reason;
+	u16 hold_reason;
 	u8 mcr_state;		/* Last MCR state */
 	u8 msr_state;		/* Last MSR state */
 	struct serial_rs485 rs485;
@@ -266,7 +271,8 @@ static bool mxuport_write_ready(struct usb_serial_port *port)
 	struct mxuport_port *mxport = usb_get_serial_port_data(port);
 
 	return !(mxport->hold_reason & (MX_WAIT_FOR_START_TX |
-					MX_WAIT_FOR_SEND_NEXT));
+					MX_WAIT_FOR_SEND_NEXT |
+					MX_WAIT_FOR_PURGE));
 }
 
 static void mxuport_stop(struct tty_struct *tty)
@@ -335,6 +341,26 @@ static void mxuport_write_rollback(struct usb_serial_port *port, int count)
 	mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
 }
 
+static void mxuport_write_bulk_callback(struct urb *urb)
+{
+	struct usb_serial_port *port = urb->context;
+	struct mxuport_port *mxport = usb_get_serial_port_data(port);
+	const u8 *buf = urb->transfer_buffer;
+
+	if (urb->status == -ENOENT && !urb->actual_length) {
+		scoped_guard(spinlock_irqsave, &port->lock) {
+			if (mxport->hold_reason & MX_WAIT_FOR_PURGE) {
+				mxport->sent_payload -= min(mxport->sent_payload,
+							   urb->transfer_buffer_length -
+							   HEADER_SIZE);
+				if (buf[0] & UPORT_REQUEST_SEND_NEXT)
+					mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
+			}
+		}
+	}
+	usb_serial_generic_write_bulk_callback(urb);
+}
+
 /* Read the given buffer in from the control pipe. */
 static int mxuport_recv_ctrl(struct usb_serial *serial, u8 request,
 			     u16 value, u16 index, void *data, u16 size)
@@ -952,6 +978,38 @@ static int mxuport_set_rs485_config(struct usb_serial_port *port,
 	return 0;
 }
 
+static void mxuport_flush_buffer(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct mxuport_port *mxport = usb_get_serial_port_data(port);
+	int i, ret;
+
+	/* Block new TX submissions before waiting for the current writer. */
+	scoped_guard(spinlock_irqsave, &port->lock)
+		mxport->hold_reason |= MX_WAIT_FOR_PURGE;
+
+	wait_on_bit(&port->flags, USB_SERIAL_WRITE_BUSY, TASK_UNINTERRUPTIBLE);
+
+	scoped_guard(spinlock_irqsave, &port->lock)
+		kfifo_reset_out(&port->write_fifo);
+
+	for (i = 0; i < ARRAY_SIZE(port->write_urbs); i++)
+		usb_kill_urb(port->write_urbs[i]);
+
+	ret = mxuport_send_ctrl_urb(port->serial, RQ_VENDOR_PURGE,
+				    MX_PURGE_TX, port->port_number);
+
+	scoped_guard(spinlock_irqsave, &port->lock) {
+		if (!ret) {
+			mxport->sent_payload = 0;
+			mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
+		}
+		mxport->hold_reason &= ~MX_WAIT_FOR_PURGE;
+	}
+	usb_serial_generic_write_start(port, GFP_KERNEL);
+	usb_serial_port_softint(port);
+}
+
 static int mxuport_ioctl(struct tty_struct *tty, unsigned int cmd,
 			 unsigned long arg)
 {
@@ -1595,6 +1653,7 @@ static struct usb_serial_driver mxuport_device = {
 	.break_ctl		= mxuport_break_ctl,
 	.tx_empty		= mxuport_tx_empty,
 	.ioctl			= mxuport_ioctl,
+	.flush_buffer		= mxuport_flush_buffer,
 	.tiocmiwait		= usb_serial_generic_tiocmiwait,
 	.get_icount		= usb_serial_generic_get_icount,
 	.throttle		= mxuport_throttle,
@@ -1605,6 +1664,7 @@ static struct usb_serial_driver mxuport_device = {
 	.tiocmset		= mxuport_tiocmset,
 	.dtr_rts		= mxuport_dtr_rts,
 	.process_read_urb	= mxuport_process_read_urb,
+	.write_bulk_callback	= mxuport_write_bulk_callback,
 	.write_ready		= mxuport_write_ready,
 	.prepare_write_buffer	= mxuport_prepare_write_buffer,
 	.write_rollback		= mxuport_write_rollback,
-- 
2.53.0

