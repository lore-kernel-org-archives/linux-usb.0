Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411676;
	b=GaEof/RcnsZrk0+hW+IqKs9N868hPq8goo5d3gmrFVxzQAJC/50yctqi74/JJsIBxJF4
	 wXu0B/Qr61WlWs91wVDm638qfeMNK6ftCA/c+ajldR1DDfJVPJCcj3lhvVswU2WMTdTez
	 uriZKZsF93bRA6XoW6BiIxdqqk+fITV4KlIUq0zcosg6wqqbQmyHJ8ZILWh8svt5W4C8S
	 8ksWVB/5VSz9Eb5OgDiisyGeZiB0iCHMV3ntxyTiW0WvmWTn/2+2jTi6UEiHbz9BFjj48
	 MplXHebLISQtAtOwomvq6vxmDSfqrAvCK2p9K3NngEnofFTRIHwN97v89MktcYxgOPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411676;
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
	bh=Ubtwg/0wNm3+e7SbXTjdgz1rGT4GvGRnbJbZh1zdPU8=;
	b=xvJAN6BRaqi2l5avhhS+IGZUpzwBicxfaK1X7M0I61QOgRHw0IDs3CQ7aZOXGZYS7Mme
	 JJNICpA+3sL63dcN6Bz1nl+yj/NAPdXDsM4g1Phumo9rTdhU/neikKOh0sT+lZggTE2x/
	 gQ4NQirk8P8/qk+HaIQetpScNN/UkqAbsQq1pYUpvZsErCdmesY3PPU+IGbmx2VESfa4K
	 JrPFfDCBD+5IfMXI1se3Nfx1oKjhSYBz/7RNl2fA27M+lTJCWBKLx0gA2E2xTPg5y63h7
	 EFr71xO69WUY4bGuLXEVAbd/J5gvddM9o5HsmqmzyGgWHcWRnIiTdu94+FYzqjkGm2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=CKOumDhV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.20
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013020.outbound.protection.outlook.com [40.107.44.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712D8606A688;
	Wed, 16 Dec 2026 09:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712D8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=CKOumDhV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DluWdhvGSr0xD4RHYA6nqewbOF+xKK40NrSWDzg/vBCtkDxpVHFD+TRCddHp6uyp87NnZQ9+y+oOATFaLEClzArY0wGTptBLDyI00mqMsKsrGWx3c+SpQOTXnBFFGQy9hgWj9+0zU1Z/u/6VOLX91uVgNz7M2WDaR/vLCEb6QYYJv7sCIVv/d4H1Twz04n7oD3LNp0+q0ClFlHhwMg4ELisgFjFJXzpYJQR5sfhBiE/ODH2k6TIaAsHyjZftRKYZR3OgnyUT4iq1l3aH2/SyhdopjkssMBobudAQImH8AhREIlur1AXAaHou701L4j5R/K+fgLUhcNRbHMLw8F2LYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ubtwg/0wNm3+e7SbXTjdgz1rGT4GvGRnbJbZh1zdPU8=;
 b=gFiQGygrPQchquV9nb+rsdteIgjFBaD+gfZohZIh36A81R08aAfTDu8uCfrD4wRGuss4IubeK1JcoRe/VjQiByBy1WQFOO77LzOXsdnAvwE0aXzM+VeIwLzmiSYpAVsgbNXbKDfhIxYaQDE9ObZR+TU7VElOtQrVcD56NQsHnm2VRgjW2ih6QTaWNnI95s7ESHyyK4DUyE4mdnaVD2niJ3k9A+qhEpgo5xsT3N7gJ3yv95PabXrkdf0HPeWvYaS0cQIaRJNZe1kG8Nlf4TA4wDqQDxzytohjMJDokc8tu82NXW/36IKLCLzpTaFgyAkhLvvVWAYoKmFa3QviOcqCdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ubtwg/0wNm3+e7SbXTjdgz1rGT4GvGRnbJbZh1zdPU8=;
 b=CKOumDhVBTjqWjMDEl/eg7muXkJ9fRdsLoTjRqjs1Dk5SGCos8Y9KYiocN+9cUSQqLsDOpg/F4p9Ci45ApGCNilg1i2xZllXUDztyzCwilzXnMWqNwvhz9H5Kzjv/kdewF6biv2z4GivZ5QDmF+DAa4IhVfbHqMHJKM6xYZQPyw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by KUXPR01MB537004.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:13 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:12 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 5/7] USB: serial: add an output flush callback
Date: Thu, 17 Dec 2026 01:00:11 +0800
Message-ID: <20261216170013.11132-6-crescentcy.hsieh@moxa.com>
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
client-request-id: f52abedc-a93c-4317-bee9-dc3d6da3f41c
request-id: 957341eb-292d-4dbd-30b3-08df5b53223c
X-MS-Office365-Filtering-Correlation-Id: 957341eb-292d-4dbd-30b3-08df5b53223c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|38350700014|261028144727099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cZjpmaJf0yXiWEql9lrdIqkCyt2xPL0j9o5Yqmx47JOGHMkvC9c5xLVfo+P2zujZpGgBlK0U0h7gcD5xigz/UBGWeZ7nvB0FGeOFsPuCO5T/Y09YVi52AXVAmRQ93ZhcNWkctV6aE2xt506cwwRc8YQxObeEwIT171EJKAnfBTwkJAure3tn7qL4pQkv+em2PYOYRYgs8AVwDjJnGQmuQgTMwdhcwP3kgvLpMnNnZK6OGhatyb6pJ9m2aup3X3kyHR8mhpF3ddk2j4qRBtVdn73Gp3pGf3jnTDIFINvslctwEcnB429fMrDcwA4kMMf73CXUeAtRc/6z703TU5PiGPwEjfAxVvvvo0Yczm2/sqnW2Z7bydBwgENZSFJhwHxdku29AeQfpulFEHJElaWhmRYzn0sSZxEhLX8W/NCOPnGELXvT0bhPsNHDJLaeBIbn2AnrXgjzzPFRxlYpHswJ7z8tUc/Sd4u3vEUq/NER+cI4yatGi7f7Ky+K4MjrztnCwz5C1imdZYqnWZLKdfwHkpV7efQODLEXKK6DTJaTF/unbgpc4Y8u8oaLcYSp1jhqY3zkv1arT++JHQnWdswsES0p75A2m6t+pkY++7ME4NsD6ljxhOxoeeGd4wtZ+FQ/2+QHU9ElZZUa1XRIx2OK5aqomahquvwNuamB+/Sb57CwDxq0ezEG7y9oIuOIn8+8uTYgMkZHrtyFF6z1VNyHlKeGjv1xSCB+dZitdTcClu8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(38350700014)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qRW39dsb2lVxbiNC6wdbrCU7sPMfHX4Syvu60zOM97h0xfgSqTkB8KEJc/FD?=
 =?us-ascii?Q?/lSyET3qPGUxiMQI3dmLM0sE1r9C7WsUdolKwBG24OWOkj4g3qWDO/1vwBXf?=
 =?us-ascii?Q?HA42qq2ZkPFaHez5xa24+yV1bw4Wl7HN3EghStCtidVM6vWcd3c8su3e5/Vr?=
 =?us-ascii?Q?4TyqGdH8D3SJdQvOK3vSMvHtgmmJPX40dXrmiEmkAPpvk1iZJX58+YWqjPYw?=
 =?us-ascii?Q?ME+jCn81zHsubxlhS5zL8TqyOR6emhkNBzwV5eo1s2bRt/qBT+66VfMEhqDl?=
 =?us-ascii?Q?nonXrknmV5dImhRYHSzwpWtzgiQiMxTDOr3RImZLTqiESLbvtBHqxPdJMdPe?=
 =?us-ascii?Q?X0Abb5pkkod0jySKNroo9gzWceWL5tMfkmeGUebddcdHAqt4bqlREKMoIs/n?=
 =?us-ascii?Q?MRWG5ckgi4I/72/ql/+j+zRa9t34rk/w50Jnow+U6nN24MfktM3oU8kolhcy?=
 =?us-ascii?Q?j+gfJQ/41TvSp+oyQPeTDltAyYb7iYvNiaDStLzqyUh0A73zn0lFtkgV7FNw?=
 =?us-ascii?Q?q0QaNEiQe4C9F3k/5jX9qgTTJq4ir/aLw/M1ziDy82HinhMzVzyJJgWL7Za8?=
 =?us-ascii?Q?BUXPFRoBlZpcIlzGBxkFMjDb1eL/xACCusSzHWv5gC4yTFP0yopnlfmiUo2v?=
 =?us-ascii?Q?tHEaskWtVmmSzwqStn8jSd5eaO2nHbaobsC0y8BmIjj9V4UtiyUfr2bn0TLq?=
 =?us-ascii?Q?DwEVNuu/DYfkBeAEKjn+89Fgu2wAU9NcCPG4WTc7A/twySHToev3w7R4tSrX?=
 =?us-ascii?Q?Ifq0n58qoH5MM+3XISf31SA+9V32LpSDG1uNoieNae+JFAHbKfybXMPhb590?=
 =?us-ascii?Q?mfT/pyi8N4t2oN4WV6oyqba0ERXfFQVp/gjx17mxCD7AJAjy086g9SSPrezY?=
 =?us-ascii?Q?n0sMlmGohSenPv6eYgUXW+9ur5pKL4sRhaodwXbTQnhELUgZkmUtWsMqJ2pm?=
 =?us-ascii?Q?QOTJAWdxaI5fbBmbiEN3HNFjPXBO1j+VZesM9nQlGHPw6vJMB8gKs8DLkZzp?=
 =?us-ascii?Q?x0RhHmPPHQDUafdeqbFdwmJ/g4xQc4Nj8Ev+G0V30YE4a60NFV1BfGPgtYR6?=
 =?us-ascii?Q?IxDi06Ya3XUesibbyF/1Jsdrr1Gn9yP5Vs17GOMO7gw8U/DQLgGSQeTk4ddB?=
 =?us-ascii?Q?GMEvo9ea+rCKCtmkucYFp8WXHEW1OBcluYPjyRrkNzUxTMr+q8SZ9YsWjFET?=
 =?us-ascii?Q?bpq3GzLt/RkEKPlOGP9TgM1w+Xi++W5d+x8sLHTVRA7EC6S3tKmfJjZIYHne?=
 =?us-ascii?Q?isoWE0u0pSfQA+vxbI5W6j5stsoC8ggg0ETBOl1AiWDRXPXkz0k5t5KRjlLj?=
 =?us-ascii?Q?sgRtVqgf7KO6TMKMFz4eq2I0tES1uhnrbK2slPFmm+rrzNWAAqfSIjddmPBC?=
 =?us-ascii?Q?SzUFZQmneiBN/m7SDBX+7J8cLTogY5rodEE87mvTaTPj8NUnBhhXKfnDQm+6?=
 =?us-ascii?Q?VU3y9wIG3Al39Jyi8s4APbV3ekDsaC3XapyteN72HMRJyod8qf0ecVlTOyck?=
 =?us-ascii?Q?QT/VzkrpXtUHq8Ra++sV4dP+sFLj5QLdaezSFD7G+f0apknfKlb+0hhEPrM2?=
 =?us-ascii?Q?RL8sVEhBT91YoZASEvYnaOgzHwgsYbxLX20cl4iB7IvJF6MNGnCkRMmde6gb?=
 =?us-ascii?Q?RU+JH/CjDr/63n2JnRoB5QwNeZaP4SzeP2WdyiwUEK2JnXIvZ7cQw4JOGXLq?=
 =?us-ascii?Q?SdsFnKa4fMmD5Lbcf/ccLA2guEQvMmb+/HzB1ll+FWklhDc2ZXa4K4/lz3bw?=
 =?us-ascii?Q?JCYe6qPmV3p8Q0zXo8XYTNy8J0fhC4I=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 957341eb-292d-4dbd-30b3-08df5b53223c
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:12.7440
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9r4sxb7g82X1bZCG4fl2h1h8HRg+XRozzFIG9e4P3DcakRXGxzhxkRGqu2+ZpmbQCCi6qPoKSwNKv7emknJ0b6licZ+2EFTNHhApZEqojGs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR01MB537004

The tty layer calls flush_buffer() for TCOFLUSH. The serial core
forwards this operation to UART drivers, while USB serial has no
corresponding path to its subdrivers.

Add an optional USB serial flush_buffer() callback so subdrivers
can discard output buffered in the device.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/usb-serial.c | 17 +++++++++++++++++
 include/linux/usb/serial.h      |  1 +
 2 files changed, 18 insertions(+)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 73bb0cb0be6c..278809d78c1d 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -515,6 +515,22 @@ static int serial_set_serial(struct tty_struct *tty, struct serial_struct *ss)
 	return ret;
 }
 
+static void serial_flush_buffer(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct usb_serial *serial = port->serial;
+	struct tty_port *tport = &port->port;
+
+	if (!serial->type->flush_buffer)
+		return;
+
+	guard(mutex)(&tport->mutex);
+	guard(mutex)(&serial->disc_mutex);
+	if (tty_port_initialized(tport) && !tty_io_error(tty) &&
+	    !serial->disconnected)
+		serial->type->flush_buffer(tty);
+}
+
 static int serial_ioctl(struct tty_struct *tty,
 					unsigned int cmd, unsigned long arg)
 {
@@ -1371,6 +1387,7 @@ static const struct tty_operations serial_ops = {
 	.start =		serial_start,
 	.break_ctl =		serial_break,
 	.chars_in_buffer =	serial_chars_in_buffer,
+	.flush_buffer =		serial_flush_buffer,
 	.wait_until_sent =	serial_wait_until_sent,
 	.tiocmget =		serial_tiocmget,
 	.tiocmset =		serial_tiocmset,
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 633bdde530c5..2a7dea397c33 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -281,6 +281,7 @@ struct usb_serial_driver {
 			    const struct ktermios *old);
 	int (*break_ctl)(struct tty_struct *tty, int break_state);
 	unsigned int (*chars_in_buffer)(struct tty_struct *tty);
+	void (*flush_buffer)(struct tty_struct *tty);
 	void (*wait_until_sent)(struct tty_struct *tty, long timeout);
 	bool (*tx_empty)(struct usb_serial_port *port);
 	void (*throttle)(struct tty_struct *tty);
-- 
2.53.0

