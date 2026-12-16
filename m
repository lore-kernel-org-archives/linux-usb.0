Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411675;
	b=IypKj68qiynas5Oj7lsotsls95q1fbstuYNCognVFT/wnk7R02dTYRlJQG6kaThY3HJ9
	 oHv8vHqznVmVLP7Rg+Thsn0bdIqScDUAFMRcGMWvIKqU0JmFrclj4PdB8T7fdQSmPi/7h
	 NmxoFMqAgZF5uOmnrZkVk0mO27KQSqTyySQf9b7TZr2jJmBZMV3Ri1wiZ2iE+Gk9Eixkd
	 zglhqk6mitt3jnKNJwc6m6b5ZpKbCDUpgLhob1xZXcOZ5A4xv8VHSER/ZNIwQhON5nraT
	 Z/5muNT7/UW401WA4/nbrK7bjZRcl8m5CNeWFtVUCz1ONTN7CTODcZhw6ORK/gId4vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411675;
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
	bh=Kgnni1knBVCgq/fqlKAytsZ8dih4tnIyXU/AI0yriHc=;
	b=M589GuXC4Pc0If1ofx5MjHc5pm3tQ3wAr02gcmDJF4uibP7Ngg8BPqdfEtmT9mwfTxGp
	 DbScZIpPJR7QK9k7V/aZ0uw2Be9OY+4ljpdjWPut3PxhmxWk9saWUd9EQYDHWPid8D0Wx
	 Q2a3G4MfaaCa+lQQsvDP2iuKegEw2clHN48L+s4hr58aHJbmU4H8vwOIEHVgxkpBlm4Me
	 Pbf/1oGDyy8OeERi1g/U/sOCEsUB+YVCehyfuwucH63dOKN9XVC654Ym8HHywX2ATELVB
	 zsPIvbwnXhYlPcmDECQXbk7u5rrgO5VBVXi63v0JLUZDRk7S+dtE2qlNLdvazGCSR1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=P6ph+7ze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.20
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013020.outbound.protection.outlook.com [40.107.44.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29B606A331;
	Wed, 16 Dec 2026 09:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B29B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=P6ph+7ze
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ApZGPnkuZfaf205LONrwNDqPmmcsEePI12oxpf6MoiZhbCFtj1Y/biQgnv0J1UDYC/8M+SCs8DOy6kqlo+pYdDH20utjVZmMejcesToH1ZXujA6qo/1V9O1RUa1NpSaZ48V3YkM4G00QJCQlyLk5NtG+OTHTpTP5zleICIh6XTZo2dNPue0WtrynNBSFGxFo/RsX75Sb4vCcde6f1j4vg3eE9gGBhbLP7hN8l5PQsjmrC9DPL+SMhHQIlvPXuNCOs+n80cQK3kLU+ASg93O/2jnx6XPWXBikK1N+4RISOL7WFbKknhi38pIDcy9NBCQvICkdinpjKLvQJF8v/dYadA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kgnni1knBVCgq/fqlKAytsZ8dih4tnIyXU/AI0yriHc=;
 b=elE40Ak5zJkCOhQAdb3WFwZtjgJB6JAS8yHMwQpn8+FNHgWCALPoxN3hhTDP1hrcdxo4AsLr23QCTs2f2zQi2tsTh+DD3zIwKwNwWWGw/bxVWntJLBGQLtk3kXzzsoWk63OxVb1TziOdkhxaubv/G2gBFa9rgKMSCqEXxMujtttx4FaaWZbm1vDxI6DlpeMzUB24YdIqRVI/kiDaY7t8enEEAhI6MuJy0AWvXG/S5eMY4yqJw0xOmnxFHgPpMzguY8Knj/ttc/sHh8H1o9VeOI1VP51UamPs/Wa6u70i56C+fSXH2TU/GvU/71FoqKztVer0SE8kvXjsHitRjJA3fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kgnni1knBVCgq/fqlKAytsZ8dih4tnIyXU/AI0yriHc=;
 b=P6ph+7zetZBZhPV6fwXSqgigFbtB9HRBg6wUt8qwBC7lqIVDae3YKzPxLXS5UcfIn8E4AhC2fYiKREzbocGzfZud0S6d4KEhjDZtBVpkBSf/opCxzzoFSkS1MLyLzbzZjwWdm1OkWrdsGRWMOxebPVE+Qxr5IOJeRu5EE2w+H2g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by KUXPR01MB537004.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:11 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:10 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 3/7] USB: serial: add stop and start callbacks
Date: Thu, 17 Dec 2026 01:00:09 +0800
Message-ID: <20261216170013.11132-4-crescentcy.hsieh@moxa.com>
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|KUXPR01MB537004:EE_
X-MS-PublicTrafficType: Email
client-request-id: c8e9a3b5-bc25-4693-9f9b-3745a2102fb1
request-id: 56557670-a343-4507-f68c-08df5b5320d1
X-MS-Office365-Filtering-Correlation-Id: 56557670-a343-4507-f68c-08df5b5320d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|38350700014|261028144727099003|10067099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	WuquvIC4+bMunYryfM/0rm32npt4n/w3ZUumZmPBm2DH94avzRo17sxlU/YgA0hmu9y1P20jNRaZOz+NA+TSHk3ipb6nO5xBBM3GVFLUVpHFYhNgKNaNV8QQcWdwwltI84JYmUu4PNwHm+wD3q1RP6syIMleT34lRX/iNJxGqPeENFbPukIKVouuS+SXUbIIQAKt3X4ph1FWsilxohchKEValvaKhy7THla4Xlw1KiNd3YvtF8CYOFx/ZsjDEbAKN81tKDYJUzdFdv3mKsgFFg8GHbhLG24+lCpMY/78rAREDVu418/xu7PxYDduvJyz8RSfZKDFOvq+NzXc8wj+ViOpHUIOe9SQqFJcWwgjq7PyITHDbrMH44qR7Ofuj6OtlOpHx84VOEw3x8IBv/ZKLudVOQsllcIjnsXQFNCLJLH/6ED16C/eZtHwlAOau+OnaiWZS5zvLtCAehE+5o3nU5mrd69ML0gbXclasxysGtRw/sm/0BMD72WuQHES5ZYET8Jw3k0H0Jg82O3x3v/WlFZtuZWhDpaVKR9XzuszNQF8wm7YFquqysnHk/QsqnyzMzOw03O59G7xhrCm0hafSQ4dXQ30ZxDhlRPA51fs9Om6s9n/E9Xon8LGg2DNQVpP1aB/yS58u2pJXtmy2mS2/Fp3s3YccTgZLCnmHbf4iynIJsdIlbKbDpz5Lef1w0gvIVIdFzFAR0+riIyT6QBO1u3wxrCPa/y4qXnAwCgRJ4Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(38350700014)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E0bk9McB+NOisgkSKR+s2AFot/YuLRZo28EdYE6fPGVVlWmLeTvpQfbSulbh?=
 =?us-ascii?Q?aI3YGqzjO+d0yk3EFHyplCD/GEfDU0GtMiXMam926PA4Ii3rFuMjx6Il2MXu?=
 =?us-ascii?Q?SzdtOARwjOiELqSn1hv8gvagXIgJpoAALnW2+uzKcpt0PIZPTpTe30DjdXgD?=
 =?us-ascii?Q?egW1wlyFnkdUooE1iBeHsWm1lxAd7+VbTumdK+ZBkyg6d02qVtjxdeMHgkU9?=
 =?us-ascii?Q?IpApWvV9r883jU0xRVDzoQgtRP0fI8Szu5ZXnJJNpHSQkyRnPpzVDaQe2Vp/?=
 =?us-ascii?Q?tQjMfXTIZ5w/NE2TM9Fd0C/a3p7Elw2QGsj7Zoae3I99TVCTvrJXsxtxMW0s?=
 =?us-ascii?Q?SjfoujKJwtpRGFPINlVRnG0aQlHgC+GBfC7rip4UvxeDtCxd77Q4M2wEXgsb?=
 =?us-ascii?Q?CrZFRKjxboAUZKcFhp4OCCxUiCbLcHuS2HEiGgKokDJU/7BOJC03Qll6PxWQ?=
 =?us-ascii?Q?nry1qlPL5+fjiRcjIUc3+LOIHbIwxZoLGv0oNIz1JVckb6oGSnmSLTqcIT//?=
 =?us-ascii?Q?8hQmNdVhLgzARVD/+/3NG8lQkvvh8lBd2b1c0OCzKcEpXq7AqpO7wJ8LEC71?=
 =?us-ascii?Q?s201B+jT5GKZ9Uo/9x9YXyXm9BVlQLnvbZlTspNV46v1L1S5zpCZWAqQRWkJ?=
 =?us-ascii?Q?wZZ0q/CEsRN0ozjWBp6KhYFs0g6FxaYVr0uOTAdSqH37LYH4xgGnRCAp0GhI?=
 =?us-ascii?Q?+mdYLdUsDnFKCuQEnsb/6RpXnZSmfFw9YrYcaegbnvZkstrDtHPI63MJ5btC?=
 =?us-ascii?Q?DTiLTBGp9Q6oZiDrS6EmqTESNoOFPVCOxaRiPEOEaZDaXDMhKoLsoZYJJxzh?=
 =?us-ascii?Q?Ef4Hz1hKFRXhH9x/fIDP7XM3dXid65eU1/jRtM35PKc1lqPH8mwuuwgQHWyY?=
 =?us-ascii?Q?GB+hvIQBPIYhnIe/L0gjtOxc77EFGHRbytai+AadRzZol3+QVvi82pEqajND?=
 =?us-ascii?Q?nyoAA6plNgxienPdM8m2yq59ib+hC+cjBlwrQ2ec18GmCRYuAJ+UZhM6ufHu?=
 =?us-ascii?Q?jsCAJDzPw5iUVlgAdkW5zPnXo465aqT/sWdzi0gnbjKk6u9pzQu7jsJpIsVS?=
 =?us-ascii?Q?7NSPeScIXstxSj9k9aniH1yD+FqNIod51ylXyy4mALBl98vlJcZVBV7xaKpK?=
 =?us-ascii?Q?pNZ3h437esnmZ2w61lP91BE8G8GFHAQTgy5cpJZUq4V1vmfRgjEywZI8ORn0?=
 =?us-ascii?Q?m3zBa2zQRW/PAd01wteyJlNgK4Q0GPQ+9N8P0gzg1CW7XMj2RwNbJ+oqIl8h?=
 =?us-ascii?Q?CWDyVEGo4bBT9aUO6zP5k4auOnJ2QOyJU4ye1ccsr8jEcrLQ+8D0uohcCUA9?=
 =?us-ascii?Q?h16olZFUT+UYTNrBdrSWtVEp3wS8SWLglxFfBmC3yZSz1BUBykmjIaSCEVYU?=
 =?us-ascii?Q?2pkZZLwbzqDK4CMdCUXB0NfIodZYBjoqt/QZYS03MRqRKime5gvvtDUinaLc?=
 =?us-ascii?Q?bMBjRQzvumONt2mCeJ3O8uo99F88X5t09UxUVNqO0D5M7dZ171DwUEff6PeO?=
 =?us-ascii?Q?iulHAlFm+5tODS4P+yUSfiBul5dX6Cc3oxygRJqij6ghmHczo5y1brBunG+D?=
 =?us-ascii?Q?BaxpE9d4QgMZzNO+DOy3kCQYIwmZ/evH7H/6L7wu4DoHyEy0O3X4HVks3BnK?=
 =?us-ascii?Q?Hj3h5php7e7/FxUFEXW4/5EwHTCiAfy/a8XuZY9Fm/NtKlRSPcEKrC51sXVq?=
 =?us-ascii?Q?/dx9+hr2ii0sN6tVMO0ixCTRYD0o/0U3qoEGhLiWWLPPbhKZp1EKchtpa5c9?=
 =?us-ascii?Q?t+U7rJHKto6DbULoLUxg2FTMavGWPt4=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56557670-a343-4507-f68c-08df5b5320d1
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:10.5111
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BKC5C8fcg1d/cj2S7kvbcp56UUtKRCLV3n+XBr0UCwwu2jux+M377mqj4KUAjmwwtsK05lirRMpL8A+ndd4dPapq6o44sbhE/zQrRL4d7Do=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR01MB537004

The tty layer uses the stop and start operations to suspend and resume
output, but the USB serial core does not currently provide them. This
prevents USB serial subdrivers from handling output flow control through
the normal tty path.

Add tty stop and start operations and forward them to optional USB
serial driver callbacks. Drivers which do not provide the callbacks
retain the existing behaviour.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/usb-serial.c | 18 ++++++++++++++++++
 include/linux/usb/serial.h      |  2 ++
 2 files changed, 20 insertions(+)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f08ba..73bb0cb0be6c 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -429,6 +429,22 @@ static void serial_unthrottle(struct tty_struct *tty)
 		port->serial->type->unthrottle(tty);
 }
 
+static void serial_stop(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+
+	if (port->serial->type->stop)
+		port->serial->type->stop(tty);
+}
+
+static void serial_start(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+
+	if (port->serial->type->start)
+		port->serial->type->start(tty);
+}
+
 static int serial_get_serial(struct tty_struct *tty, struct serial_struct *ss)
 {
 	struct usb_serial_port *port = tty->driver_data;
@@ -1351,6 +1367,8 @@ static const struct tty_operations serial_ops = {
 	.set_termios =		serial_set_termios,
 	.throttle =		serial_throttle,
 	.unthrottle =		serial_unthrottle,
+	.stop =			serial_stop,
+	.start =		serial_start,
 	.break_ctl =		serial_break,
 	.chars_in_buffer =	serial_chars_in_buffer,
 	.wait_until_sent =	serial_wait_until_sent,
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 5866f19d3c7b..633bdde530c5 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -285,6 +285,8 @@ struct usb_serial_driver {
 	bool (*tx_empty)(struct usb_serial_port *port);
 	void (*throttle)(struct tty_struct *tty);
 	void (*unthrottle)(struct tty_struct *tty);
+	void (*stop)(struct tty_struct *tty);
+	void (*start)(struct tty_struct *tty);
 	int  (*tiocmget)(struct tty_struct *tty);
 	int  (*tiocmset)(struct tty_struct *tty,
 			 unsigned int set, unsigned int clear);
-- 
2.53.0

