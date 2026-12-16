Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411677;
	b=oxYELCtlfo+9KFpY4XyO15+Cr9dmJXzZmXEt701bVdfd09C/+6n/D5AYOeLZCJaPYEt9
	 sMWsKqFhWN1TTiiC+0L1u9CM2wxaybjcGhP0XWwEdCIgI3dDAmYUCoq0LJFqwgRvFGCPC
	 tqPV7rdoBniOC47NQ451kyHHIkNlU01XmdkR68Nno48lhKf3UZ9NvHh3H8jIWbYdj+4ld
	 vXkR3AA2BAJY/xE+3FH+6BQGYO3D42JsfmvIreJv05/8rEiHIWnVGn9vQEvyGzBw0PJB1
	 IhrDSALLyCT1WCEYUyzlCF0fhRjRDgDkiyjWI1l9SGEVajq2gr7jt8SoYGSlFoH+l1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411677;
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
	bh=8UrPtCrQUHyllNyVbiFNsdYuN4M5exhDM+G5CJvpsZE=;
	b=WE3pXG5yUN4ISCxfUnd8HFeUIaHKw2QEo+OZ7C2B+HF4WwsKrxJlk8ja3X/kKN64SD2Q
	 XHwaKbs1GZ7p+ja/35lJh0xByRrAf3/v0KtcpSqAeHjN6o1kNL+YUbd3JF1mepHtAsG9I
	 5ymHj1JNrhUAz+OlurWLSZUX9jUfqKvn9oR7eRHyYtdw0Bnx0n6toKJV7Zwmgluu+4Sjj
	 Co+aLQfgKA7VG0O+tanjWF08IMT8onUXB83Fmlod4wEkrDfhSWMTsbQaS+w97m+F70/b7
	 7NUrvOM58mGkpYNLUUydD8s7/ns06WUf+OekqeG4mpvir6wdjyO/DEF4naSpL8I+MDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b="a6DpVm/p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.17
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012017.outbound.protection.outlook.com [52.101.126.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACFA606A699;
	Wed, 16 Dec 2026 09:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACFA606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=a6DpVm/p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sqTmodmvhIZ5f4pZqOr8Bs+ZCVUJEftqYTe9THrxnx5dHAX6KAbtHtBYRY09Uyx+GaI8bCAlW/iOiP3KYRSMyw4U8qJcaJl7AztGUooJbCACB9mQQOpn3ERQa32U/xqCUkRQw4m8N6Z6mR6hbECMMiD31bv1toUVT5xI6nDuuU9i4/fFganV0HIb8M2ZKssvVK1oXIrvBtqFBYeiUl3u6sunhrkSeBelCpu7un8mTeK2yATvsynypexeY9/y3YQK8XwtiZ6G6Vb2xyfTEviRXjp6zuqWKtXgIFYDqjOdur/wNF8OM9SAeNNrS1ob1FC2R+Vc5o++ju0crJItXMzXqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8UrPtCrQUHyllNyVbiFNsdYuN4M5exhDM+G5CJvpsZE=;
 b=eBXYKUVrK8g33JqAGCEnYfiqnl5jZHG93RXNlUkUWO4g8+Or3iGECkjDDFut71PDEBv5fLKq36CoC5kCtJnQ/tfbCYYi8AEfViJPgtN4KjbIAzXwW3GRm9WTeVp2lLj5CTg1xP8eJ4desW0Gh0r57/gEN1Sqcvhm1C0DhlAlnVnOY6AQOm14r/0ZIRrBTp4c4BBZz9/Hnz9aiq9ao45PXpmJEyhsatBVBBIqpicoXxd3u5fnOo6tQU7Y8S39c5hemm990L173+cJR5DTQIzLlMlcQkvJtpH4pk1lxKsQF8kyy+xXTvkanEYozpGjG4I3CivDLcgrjQGybB8FCacK0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8UrPtCrQUHyllNyVbiFNsdYuN4M5exhDM+G5CJvpsZE=;
 b=a6DpVm/p2zrDnB2KRCrjd1t61GIlE+UhQYZ8RCs7fPKFEMxf6gGpwDdnLRTtlB5lI0Gb1PNGWz5YeEXI1a/kf3Qj2HEOlCKMjtClgmNPhP/DcQkWa4Z1RVBCJRNd/OJx9+Edr55ly528wTYXnWl3/2WnhtLayGmHV1RlaY/Opvk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by TYZPR01MB5401.apcprd01.prod.exchangelabs.com with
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
Subject: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on open
Date: Thu, 17 Dec 2026 01:00:08 +0800
Message-ID: <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|TYZPR01MB5401:EE_
X-MS-PublicTrafficType: Email
client-request-id: fb8f48d3-118c-4683-9f3e-0e544a7f7931
request-id: 379e58da-0b44-4a6d-469d-08df5b53204a
X-MS-Office365-Filtering-Correlation-Id: 379e58da-0b44-4a6d-469d-08df5b53204a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|23010399003|376014|366016|18002099003|22082099003|38350700014|10067099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	CuE0rgtFBicyQLGwiMDO33H+RYIkpFvHFzAaYJpBbKlVdKd57mZmC4RKL5Uaa3brXAh8q4R63Sueukqf2zKDM4I9Piz6nHOE7STEiHfikN82xcUImB8sAZkKS6HDCTIo2Mpd0KC9ngpaiKlhqu1+97xDfgNK+lOd9CzFKF/hWonRdmbR5Mv5xbi3aUwPJhrA/1IqFrpYgs7y+B+wfUviKvNanwT9SxbfLWXcipMVL9bq/FCpOu9BXhQ2Appj1rvfM/Iw7eA9ilvTkluqcMIc8yuVYdy6WP54aZPlrNfaAUcxJvqxtT25mR7NciFybSanrShdb0nGpPrX3DzlKJwtUVX/UflLG9ItaBnmkmv6M1FHjMsI1h0XXBX1Y3PHro6Y9KIICGi6Lzvu215oobiKptNT4uIo1dBQgQy/2vfQTmlCRYjDaSYcsfBBjhnd1KhizIDk4/q8BXGW9XOS4NulzSoJOMpNBDfiZYsPR7QuVFzq7yzxQaEi18LKRwxIAKxUs+2k23xKlLN3AkemWDM8XgyDDsc2x3lNRWl9zqICvjZrRsqRi42o6L3i3jiqDXCi5HScdQO3veAp8d+2d0RRi3qLCduwq5sNBx/VaGhtkXhCql11pvLu69EuqvfLSlNxdILXL0G7VR6eksM31y94+pRbOvV1mveo19mCF3JQz3iCp2knd8uVyPdCRO7jATE4RCENhjCFCiO0E1wPBrGbAykOtrfhkHhbAlm02Kz3mXE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(23010399003)(376014)(366016)(18002099003)(22082099003)(38350700014)(10067099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jNdjcba45MZan/zJDItX8iJoL9+f5C0H7bm6rsvwsytOoTr6+N+5n87AciqX?=
 =?us-ascii?Q?frNVaArzmF0kxEaU6y2LzXAQrZzogj3PL+NIc71EKxJ9smASfzWHM/288wVl?=
 =?us-ascii?Q?lu1LR0W4taFBHYSRKy9CYumF+bO+5T2zAcpvWQJi8Ep9mhzyaG+2KOtpiCwF?=
 =?us-ascii?Q?F2aTQ/KGnG3Jq8LQG8Thgfz+LwXls8b9jpfyiadoDBCD/C+LHuKGewm4KTBj?=
 =?us-ascii?Q?e5DmA53Su+fGR+AUTj2to0uIDq0jshgtrfsNZQeAiANHZCNwL8yIJs+g1tlS?=
 =?us-ascii?Q?mubfPqji9FyGVEnhjF4XvX3E9sg2Ssg7xQgTZdcfP3KSD6QZZN90+KYgvfKi?=
 =?us-ascii?Q?TVkDA5GBjJunVJNitAOxYnL4eMu35MEpOEIZfkoIELEqqF+CbJTzkXAooNu4?=
 =?us-ascii?Q?0zU0oTIN0/nFtH3iNih15mR5qrQSOk8LgU273bxVV4fpoJ0rTOeOpbz118zc?=
 =?us-ascii?Q?bD/FHWOHnpWB64t1iX+3blO4aNQIMvlnId65niqrNeFmaeh4G7iJc/7b/IFv?=
 =?us-ascii?Q?M1A6cQ3+lkLr+fq0aM7bp+A1QcqvIZ5Yt30SAZmMuGcWCsC/I/7c2cVKmSBz?=
 =?us-ascii?Q?Kb4eLvT8pkzTE6kgJ5Owkwg2fGVKbhu9OBf8v854LeqWfZbg3O/en3T1YdUB?=
 =?us-ascii?Q?kswetWpyTh4d0wOEPc3M4O8KwiFDpD++hGy6D1eimN7Vb4JHbGpZw56X5lPQ?=
 =?us-ascii?Q?U3PIKLdRcl2wdWyWukWzuhMZYbtVWzSaW45BGmt2FTgzYwgIvlvjdMjyJgt/?=
 =?us-ascii?Q?nXX+sLzz0BxrHwKXhBZFQZFwenuSj2AWbSW9zwXs4aDS9MO+dTtz2ENYS5iH?=
 =?us-ascii?Q?J3NCPtx2/YXu9qTLqzNACiCSAlfnydqXovCN7yrxBbNDNPyC6rVeAsKdGeVT?=
 =?us-ascii?Q?OW2Ame0zL5O1tihEPGgF5nY/G0H83MrvatbJglu0eWEOneJutuCd3FuKRxjs?=
 =?us-ascii?Q?vUtOdaDnAe418pEZ0a3Us7K3jYexSeWDW48bEG0ehiT+H3SiyxAYaoLFOfDO?=
 =?us-ascii?Q?lOkno7ry8jgEmEr+lVCokGvUEcCiHYOsL7c3aJ+IQ8FGvNeERAC3Q5Y0S1WB?=
 =?us-ascii?Q?4jpq5mLpu2AVoX/cSx3c9QdybhXfePegBkl6SzGNCYMVpK72X+QfsnlTiYrq?=
 =?us-ascii?Q?p19eNaKGtXKN0CSaewHOuKyFAkO54Q6zTdJzlxQfV9IqrctKV+q4Sq7Zwc4I?=
 =?us-ascii?Q?KxzHaPg8rr4TqU/DrcX/6kPR0ZZtCxiTzsSR467bfAlBsz5q/BXsd1Pf0U92?=
 =?us-ascii?Q?NwuZt0ZzpYKTfAE/Zsp17LuKwBFQi/gBdkEpFAw/YJ5KYg6CWOHamxEeCRKm?=
 =?us-ascii?Q?sJ2zBTFfuZrje7Ozovf2BgkCEwFXFm3np1Ps0Q2oGXHyNb2qtsqwudMSIkV1?=
 =?us-ascii?Q?yMpahuC0dPTgQrVCstn14m/TBXaIzWg3MJSa5cN8yne5jFRkR5vPnjtCkm9T?=
 =?us-ascii?Q?vuhQYh7YXORlRn8uSH3LhqOTZzbtIRyL2K5TN+gHyaLvcnarpdk/0r5oBvsR?=
 =?us-ascii?Q?oU1LgQ39NqYz/HlQP/H8pss4pxaeLy+ewt89EO33Tso/YneCWaMvvvgOQScu?=
 =?us-ascii?Q?smCigloPmEU1db35d/5syPDUusg6UY69RUWp+QNRbrk7gV/yCIkrBYLq1NZs?=
 =?us-ascii?Q?equy80s6W5VDjKtINMU8O8RPPvN/VuRRdKpB26SkEYUduKQpA6D2p+7uUadE?=
 =?us-ascii?Q?jRc+UY3F38w+xK+T9QlOMzXqromEdPd/wM4kllwLivuFhOKBTzipb/ivO7zS?=
 =?us-ascii?Q?H/I70fnpmFr/aTLZB8nDoEITEkcF7gk=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 379e58da-0b44-4a6d-469d-08df5b53204a
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:09.4450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0IwnyjmxGXtnWBGdyga7xdh0Y+QJY9mOgYkxeIDSmYBUMmDLp9RO4ykAj/s9/yFR5P2Wpm3cP6LXTsR3ITUFji3IyEkKTv4281uYPCOK0Zw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB5401

The cached modem status is currently cleared whenever a port is opened,
regardless of the current modem-status inputs. Consequently, TIOCMGET
may report asserted input signals as inactive immediately after open.

Read the one-byte MSR with RQ_VENDOR_GET_MSR after setting up the port.
Ignore the transient delta bits and cache only the current modem-line
state.

If the request fails, keep the cached state clear and allow the port to
open, preserving the existing fallback behaviour.

Signed-off-by: Crescent Hsieh <crescentcy.hsieh@moxa.com>
---
 drivers/usb/serial/mxuport.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
index fa75f844050d..3f1989afde30 100644
--- a/drivers/usb/serial/mxuport.c
+++ b/drivers/usb/serial/mxuport.c
@@ -1452,6 +1452,7 @@ static int mxuport_open(struct tty_struct *tty, struct usb_serial_port *port)
 	struct mxuport_port *mxport = usb_get_serial_port_data(port);
 	struct usb_serial *serial = port->serial;
 	unsigned long flags;
+	u8 msr_state;
 	int err;
 
 	/* Set receive host (enable) */
@@ -1477,13 +1478,19 @@ static int mxuport_open(struct tty_struct *tty, struct usb_serial_port *port)
 	mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
 	spin_unlock_irqrestore(&port->lock, flags);
 
-	/*
-	 * TODO: use RQ_VENDOR_GET_MSR, once we know what it
-	 * returns.
-	 */
-	mxport->msr_state = 0;
+	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
+				port->port_number, &msr_state,
+				sizeof(msr_state));
+	if (err)
+		msr_state = 0;
+	else
+		msr_state &= ~UART_MSR_ANY_DELTA;
 
-	return err;
+	spin_lock_irqsave(&mxport->spinlock, flags);
+	mxport->msr_state = msr_state;
+	spin_unlock_irqrestore(&mxport->spinlock, flags);
+
+	return 0;
 }
 
 static void mxuport_close(struct usb_serial_port *port)
-- 
2.53.0

