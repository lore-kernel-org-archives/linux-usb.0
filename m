Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411675;
	b=xUgpD+E29akWRSE2xOxOPSCOOYOTxNXmqjV4WBjN2OE6fOXj1win4ONjtBy/4nxkYB9Z
	 g46eLd8R/yxXfOL4qy3XsNn0o3OAYq9J1me/ZCt8X3BNg0U90Cb09WR8cAACK/lF5yI2J
	 NI+btKPFgnOzw/cgts4tYqauDJb4f0Iec60OxdjM+JkkSGw0mSa7gVmxETwko5DPIzp0I
	 4OGu08B1W0Bc0GwOAumN55t5X/BFN5GMu89BxEJ2myDnCQM2wo+wEotkM+jfMc+49KRIU
	 1wMvApXxQtwbub75UdAWPh9fllmfWV85CP6BK/PjWk+Mk6DL4N4EPZ0fLD4WNodWx/Q==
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
	bh=5woM/VNMHGtKZug0pGJKWYoBy9EOpFMMDPqeOOgkA+0=;
	b=5hAI2D+VyZ5FuM7AtBBiozCNv2jPJxwk+HJRgViVur8sNM05AIIte+nZO0Yszcbi9ksN
	 uPKNgfBLDriH+QJF4E0RmfzOSwv0cpx23hHV+2Uylt0XH05TjFXnGhRK0ZFR4IaOLk04J
	 K9P/D0dhx704SkOk8MP5/BzFOrtbX5IAKQZu4EqaPvEZPGARoNgVwocIevHvaxk2W3EPx
	 JlScSZ2vHi4uMZb1b46lXInrv4EI0bzQwba5BcGNkyDl8t97NtLzKWpo+4u5Oghanr+SK
	 /kqzKvdWGnENtkYHmKxDmO85DUCuMJnxDWM++We5ypbhM4x9ndqhIvLcGAvxPvvs2pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=KKWomQmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.37
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11013037.outbound.protection.outlook.com [40.107.44.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818BE606A32F;
	Wed, 16 Dec 2026 09:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=KKWomQmY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fuu1rQjHkZuhyKSz9prmm5kLiy9tPOm0Wx3JAtQnx7ByXODL5H+wM/LP3IKGiMPmZuvq0XFJT+M8fMYhWQLEv96XDrBhlagmcTmBl91rxS/yIvEhEVHp3lKozbENhvnEFegY1KN+fRXui0I8kTMCrQn5g0JbWoI0a+oGn5Lenu6GTKWmCoRLSZgL5HHS2osWIAo2pf+YECwl1amLgoRHmb0JKYJW0fY24Q/DWOHdQ82b+QOXteAYqCHpGPf7Zs8WV8w+4+gdIH3zjv+KwVZB0wZ1pY0oawRemookBhf4/9STBc3qm4eLNSTG4teFREXmuQpA9PYkMaXfbFQ2gn2eUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5woM/VNMHGtKZug0pGJKWYoBy9EOpFMMDPqeOOgkA+0=;
 b=EXP/MNig1LIraryEhy6MSl2ZSXPoEsCgLG4zTY2PzAU80ySiXI1gNaYNCOjeI9vJCdDRdiI1T/+qCttF4Wh6IGyd40u+zGTCiJLRMannqlpuqdIGlr4NDfQwUOm/VlsM8qEwpM991KdK2tCFa4jkWPO/BE/JWLu6VmJkJikJ/+P+DY+NZASDK8T1BDotiDBSSmHhts+3Rew5K16QHNv2wajSRZv0bwlEvdTuMouyp1nZG5HsAa8rZfNtYQOJYF+gZ4QRC9zZYECK3A0han2OAlRpHNCRop5BA/oN4+aBBXv5L0zNHCa6odyeu/JtOwnaZCnuaVvMMfntdZ591x/yNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5woM/VNMHGtKZug0pGJKWYoBy9EOpFMMDPqeOOgkA+0=;
 b=KKWomQmYteaGsWcc3vzkdTBNWQnbZIXT42HpOlzCs+Cqarrt27hcXEkiybTr41lRGiWGzTpVEw/N9JeblL7TnBR4pVHesV6Mv7D6z9EXIPXbp+QHDShoET6gT1ymxiozrl8aWj3o683dIa2ee4dD/ZAVwCHY0JMAa16wpmQeXI0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by SE3PR01MB8061.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:12 +0000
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
Subject: [PATCH v2 4/7] USB: serial: mxuport: handle output flow control
Date: Thu, 17 Dec 2026 01:00:10 +0800
Message-ID: <20261216170013.11132-5-crescentcy.hsieh@moxa.com>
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|SE3PR01MB8061:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1b3e3b7e-755a-458f-a7b1-2368306e58da
request-id: 3f8d2320-4ef4-44d4-64da-08df5b532185
X-MS-Office365-Filtering-Correlation-Id: 3f8d2320-4ef4-44d4-64da-08df5b532185
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|52116014|376014|22082099003|18002099003|38350700014|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	AF/bFUpJ6lKs4ABVEurLzwM5B4nGhhdMpPHeB9AgccaSsGN2Ngds7KzuntjZ6/fsOt07Ja5KTk4PJJki/wNSRuVXFjW/2i4lv5SDA08GSb6utuiWT3NPkujQK6CFXALy6dYHR2fhYrzo80TeYsmVqqTiDsFFCTXEvfNTDBoLYCJWYSUq+883wPvhDsjXX/DqrmgMyCFVsYlFFtnbG+Y5QfiW/nMgUqT0saylZVGvrYZj/8EpJRe3xtW0ApHPpIo5deSFGMgLV/dTWFs9lYnUsQGsoduYqs2wBpGov+AcJz1k4PKqRpUTYBxxx4XCMBjWTD84h2+/Q9zJAzu9YCtzB9iM1t0wvFbQQxvCfQob/Bt142uND9vfYONkW3Edjre1bb42nB214iaz3AWZfNcGF730ho32xe7rvB56IM/rkvazJ9bgfBb1HgSyx5TqcdXr8k1LJ2lyVvGTjg8MMNnnQceDbK9FLAVugUnzoELhG079FJBOPQn5CpavcCs2fc8Amexs54B2/jGhbT13i7dxSGxBfrl1yhEbAumXGGj3bGePHuFR7TZZdyevE0GrnEfAWjUOcTnXtdgAy/HIYduhju12i4NNEGiA/ho1TUzBCxf3l9MBSUlpR2hQ93l9iF77lgRNyCTG9hg0e/sOb7ZnIkYzW2gOUmr2EMX7avRALhTz13Sbl+jGXW0ThXJoNcM2GM9b7GqjO2wkTuYH74BwP4WHT3QThhlNBz1+L3i2wHk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Pv5BP2zOh2qnCjHOvKD2JCmiFiEAqlbV0bMm5VpEXu0ml99+6eCVaKaaUf2a?=
 =?us-ascii?Q?9UQ4aW4mq4AniqNZAQvril98SnmszXPU47D4GsApMmMVGK2TDaOhVDeD8pEJ?=
 =?us-ascii?Q?Vzsi2XdaruLFc2rWhMeF6lBbN3W5ybURGkw37G8Y0y7BhZ/4/saNcp5R6x0K?=
 =?us-ascii?Q?IC79GZjwAra3G3GeYSglT57XxWS8t7OmP0w6vQWVJxcf/t+XchirnPK6QD3p?=
 =?us-ascii?Q?jsrJokK04b6ajS0lAHwOMKsemOCjd8VrbclIl+5tu2Qz+BBExZ6XyXoNPW7m?=
 =?us-ascii?Q?L40JAvBlHhbK/POmK1bDLdOsw6X1n/HP9bB+YyFHVbMWeXm6T0cFyS5kPRGB?=
 =?us-ascii?Q?so56mAv3UGj9mP2i104Uadamq7Pg2C08fWC6ChwaRELCfqjg0AnvxLbSnS/S?=
 =?us-ascii?Q?goeTMAXXevIcC2MHS9tHdqAIJiy46fROTIURymgM5s667kF9FrudLrf6XMrm?=
 =?us-ascii?Q?wwxuas8Vgi20bBgi4jr0M7zCWvKoseYiWmwPJwm/uSzHivm52bjcuTHkchAP?=
 =?us-ascii?Q?dRJpI+QtqubmO0L7yUIROxV0d97AHsT6XXsu6Vn5p8yKntRRPuWulHfenHi9?=
 =?us-ascii?Q?EVY9rEfu0+i1UKmBzGsphQifCFeqEDL4qKa09jEDIWRddxYQf3Ehc0yW5FdQ?=
 =?us-ascii?Q?cBYx2zwimo78Jp1SJx1Mnnt8gUbtyvnriuXQqD64pBQwA70aq7OSGdtmPVLr?=
 =?us-ascii?Q?9EDH2kRoJ5+fR3VAloIDXu37/j/LSrSNKbVOX/lcD5Xm/3IwjRPsIe71L6I0?=
 =?us-ascii?Q?TGdt29VjUpKex3v0MlgQWzuilFf2bf0qi4NW2ke6CYE9bYZfEaZ+78USy1sX?=
 =?us-ascii?Q?1ewsPdhie9FZOGjW1nXuhIun9blvn4ayobQrwa+O1AFOys3reFycCge8vpFC?=
 =?us-ascii?Q?kYDaqfcEcmUTNQmEXSeqDeNJxQ1kVY7M6NY3baA+QoC+vH5A5JlWhGaqm7S1?=
 =?us-ascii?Q?eEymW7cQG138AfywkWRlh7x7ak5wI5RDkbo3265m8Pbn6hgMZiceaXP9xbaw?=
 =?us-ascii?Q?98ZmR4kXG+lFSu7fQsjE6dgjxQ16d8wvvqlCR7s2DqFs0qleUJN4bFASlyDz?=
 =?us-ascii?Q?iVbJR17kMvVyOn2DVuZ37ZX07l5yzE/9urPt/DTDE1CX4VxkvIGgYTXFjp1u?=
 =?us-ascii?Q?dOSbLrhHljDUnZNw2mb8OB2Kp7ax9rpjSOld1K44sOhT8Iu7z9i/tVBV9ZGv?=
 =?us-ascii?Q?ExQe+qANi2kE/ugaywO/iz6d0Fr0zXI1HS+8WpZYSX/5eyWYPnni9WbhFw9h?=
 =?us-ascii?Q?cCqZdoPPt8aK/KgnrO6Ia6FCVVBhVf9Wt7Web7x8vFkbzgrFppl1TY+4FCHV?=
 =?us-ascii?Q?rp3bqTm8wpH+OIGnG2qMvUFW9CwtchuCBVZlNYFxyKQ3sjRyvy1aNfWfu4Vw?=
 =?us-ascii?Q?7AVU26NW3c8nWgHyeUXukHoeMKlz8IfADTdSU3xf48rMA0afNJeWiM1bPUyC?=
 =?us-ascii?Q?EQt96yoiAmoQ0VfGoZsPs+xlZqzBWvshoYe66LP4B/ZnulhYEEFi3AvfDn0V?=
 =?us-ascii?Q?BVd8ZIiA4CMIOl2S2DmGv4m6P2ucxuP/6gVJ3wJmXDtzWBJINRS8Ontd6d2Q?=
 =?us-ascii?Q?ua5UrV7g7kBnBidRVzrDhe7mbh8+wp2dCpVFLRSkisBN/OYcmiV+UGVUPIT2?=
 =?us-ascii?Q?SqLTFGNkS0gKcuY9FRu4lvjwdSOGzHfXo9bmMcYfKBbWKCPlEuQEXjyrb3B9?=
 =?us-ascii?Q?KJoTPN+BCjnO63QLSyQFbSqzFVOBOXUbg3cymo9x1XzFA72DSdpu5FFCBbsm?=
 =?us-ascii?Q?YjYSrRutrFnz/bFJ1P6lCRPu/Obw+Fs=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f8d2320-4ef4-44d4-64da-08df5b532185
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:11.5229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Xd4Pg9gdQADzIyIhGDLJlNuaPQ0wWgGDwHftpL9llX3HTOzQDhCaAZ72VHtn2Xash/aOmxK9lIxZMm+tuSFjJgaI7H3DYfOagU4Hb3tl7A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR01MB8061

Use the USB serial stop and start callbacks to prevent mxuport from
submitting buffered data while tty output is stopped.

Record the stopped state in each port's hold_reason and prevent further
URB submissions while it is set. Keep this state separate from the
SEND_NEXT hold so that transmission resumes only after both conditions
have been cleared.

Clear the tty stop state when opening a port so that a previous close
does not leave the port stopped. This only stops new submissions; URBs
already in flight complete normally.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/mxuport.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
index 3f1989afde30..326a5ce18c6a 100644
--- a/drivers/usb/serial/mxuport.c
+++ b/drivers/usb/serial/mxuport.c
@@ -265,7 +265,32 @@ static bool mxuport_write_ready(struct usb_serial_port *port)
 {
 	struct mxuport_port *mxport = usb_get_serial_port_data(port);
 
-	return !(mxport->hold_reason & MX_WAIT_FOR_SEND_NEXT);
+	return !(mxport->hold_reason & (MX_WAIT_FOR_START_TX |
+					MX_WAIT_FOR_SEND_NEXT));
+}
+
+static void mxuport_stop(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct mxuport_port *mxport = usb_get_serial_port_data(port);
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->lock, flags);
+	mxport->hold_reason |= MX_WAIT_FOR_START_TX;
+	spin_unlock_irqrestore(&port->lock, flags);
+}
+
+static void mxuport_start(struct tty_struct *tty)
+{
+	struct usb_serial_port *port = tty->driver_data;
+	struct mxuport_port *mxport = usb_get_serial_port_data(port);
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->lock, flags);
+	mxport->hold_reason &= ~MX_WAIT_FOR_START_TX;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	usb_serial_generic_write_start(port, GFP_ATOMIC);
 }
 
 /*
@@ -1475,7 +1500,7 @@ static int mxuport_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 	spin_lock_irqsave(&port->lock, flags);
 	mxport->sent_payload = 0;
-	mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
+	mxport->hold_reason &= ~(MX_WAIT_FOR_START_TX | MX_WAIT_FOR_SEND_NEXT);
 	spin_unlock_irqrestore(&port->lock, flags);
 
 	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
@@ -1574,6 +1599,8 @@ static struct usb_serial_driver mxuport_device = {
 	.get_icount		= usb_serial_generic_get_icount,
 	.throttle		= mxuport_throttle,
 	.unthrottle		= mxuport_unthrottle,
+	.stop			= mxuport_stop,
+	.start			= mxuport_start,
 	.tiocmget		= mxuport_tiocmget,
 	.tiocmset		= mxuport_tiocmset,
 	.dtr_rts		= mxuport_dtr_rts,
-- 
2.53.0

