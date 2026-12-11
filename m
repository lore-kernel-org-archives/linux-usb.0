Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796984894;
	b=hkQ+N3CTja+GbWcVasRsYyZIsKF/PTLBPLF9Kt7e6FluHBGDVoEkj5taH6mcoJyj0/yZ
	 qlaI1uhGOoqj3gk+Yr/PDS0HJ0FaM9l02IIAVg2jeLOXwoaQtiL4m8jsWIZQg7rR+neAV
	 OTHUJos06WQS9F9mb5sxt1JoyQBCTJwwUg0M6sWQ00SkXlnV+U7TyB9R2mp7D2gWo4yzE
	 B2CbgbWUlzkjsJHzql41QCwNCUr1r9MWLf84aJo5BGi9SqPlmLW7K2ZXf9UzPVeeZArQ3
	 t4Aw6Ls0IvxjJ8vGvfiCz6Jave0S1demKJQKGY8sRvggOsKJW0tfcJ5OhtExU7g488Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984894;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+yDNQCroz30oMoehTkbkqM2m0eRPLWHalhQsl8+IclI=;
	b=saJBSfxrPjSXyuPFTduvfRuKlzgOtzsNtlp3amop/J6BKKwdLiIcguM9t+2iui+rmox9
	 bO2gyGPTBC0w6JPSTVvB6eT6InNHdb2zoWJ699kiaA3M2Xjk/zwb1zqfTJpWiQZzZi+vU
	 aNBpBaoFRJSrVSuGLfgPJWXnIY9HSjeKDm3vWyjZhqLRF+6eJhZv14pWJsPeXFsxlKD0r
	 N9sADM4oRd41jKUqQpCRWhK4JtCRNrbdw8wESGGMb5alyhX5xIvEYV9SGA5tTt0QTztb4
	 pDt3j3rsOwo5o+E/GI9OV6nXaRhpgwyQuCOdOlAaLh/pC94/AGp43h6MO4LGuT7GtqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=Bwl6tij0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.91
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023091.outbound.protection.outlook.com [52.101.127.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD7C606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=Bwl6tij0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vlrAbxAOcodUPpHmhdTF1CD3yo2E/3hetvOiJ2pbRuGPmMkBMYXnCaFpK0eUQgcoR3dAg6In2okZsrGftrHy4xKcmk1a1Wnx/dYQPCarWcQSJ0YesJ1KoSjEQfA3US13kZgw1mP7WQppsW/igkzCaJiwZNqP8pNBz3/87gl2qwA4Aj932+H5auVxfWVy88gi/rVPE2ZhYt1z/xMENGS2VaSETAzYJVhlb7BkZd4hCYHR9VXQmbDc4QRg8vwDZdU3Fge64+nNcmuMBsHJJ3Koh8duFgRhm5F1nMU+lFaUClbAZ+ARkAjLk2NF4q/mCOKIj10YmDNKwztzIjQJUF3GDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+yDNQCroz30oMoehTkbkqM2m0eRPLWHalhQsl8+IclI=;
 b=TqFF2c9AX8J2BNjiL6aB2M/wzOKEyXRjsCe6YASCBXLoJvaPQnX/S04lR8Y5nSk84EoRzis78IvcBtLSIcxKVEITUL5zxA3nEwgTo1a3FS7/X98bZNELNBQvSP9l3ZyWWGKUXgGpWWGB/D4SCMQRX4CiV3IK9MB5T1YKnkuZxVdRwxRqXd8Y17bndMPxexjsTN9d/youVf6CINBcak7/1FUh3jKCvNcC7I9tgZeREQSAdimwXRc6fe40MaH5X/1+jHGRWOp333kQYD6iEmJwUCx+O3XgvJyYKLcGKC+SeoSRoX0A0DXCJu0IkGKq0aOh9hIrHxUcTPRHKzFpdMVxCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+yDNQCroz30oMoehTkbkqM2m0eRPLWHalhQsl8+IclI=;
 b=Bwl6tij0/qwMsHulXi50NBn8oejlgJYl/jq/oYvlu0NVQpG6i3BAHjTZF3ktxkUNS2+xcENtyP6pKCkD+VYon/fCOKB4/qQIeeeZPX5tvIpSSS3S1RmOPKAftyF6sSMWHsMskl3j29Ew/+QjbZr2nLtsFEdF0RSz2ZVUvmasFXkEP2daVaz2iRg9lLj5Jus5cIqmA4n9ZqdKJvQOVUaCjum9VGpzA+T8GLOc0Yo/JhXMvxCJ9B7h7K+b2pk9cF5YTn5Cua3skX0WGId85Wd10+NqkVWxDhGC5r1hAppvjfGFCBqXUL6AZsARXzeh/PWocclXbnlKl8WoIYQavIO+Ig==
Received: from KUZPR04CA0003.apcprd04.prod.outlook.com (2603:1096:d10:32::15)
 by SEZPR04MB5777.apcprd04.prod.outlook.com (2603:1096:101:75::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 10:28:09 +0000
Received: from SG2PEPF000B66CB.apcprd03.prod.outlook.com
 (2603:1096:d10:32:cafe::a0) by KUZPR04CA0003.outlook.office365.com
 (2603:1096:d10:32::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 10:28:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 SG2PEPF000B66CB.mail.protection.outlook.com (10.167.240.24) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 10:28:09 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id D9B2517B;
	Fri, 11 Dec 2026 18:28:06 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v3 2/2] xhci: increase xhci_handshake() poll interval to reduce timeout overrun
Date: Fri, 11 Dec 2026 18:27:53 +0800
Message-ID: <20261211102753.21473-3-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102753.21473-1-henrytseng@qnap.com>
References: <20261211102753.21473-1-henrytseng@qnap.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66CB:EE_|SEZPR04MB5777:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6efe7ad7-fab5-407a-10f0-08df577173cf
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|11063799006|13003099007|18002099003|22082099003|55112099003|10067099003|261021121427099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	fp9jkSc1rp877GPYXfSV7OzMA7ND/yydJg89uiq11R59eRkD5VLNuIxAAqIqreWMgHSIq9ZuCl0OALttxy3LoNJdqshIelhvk+5//RtGG/+UAnr8N1CEYyW9dKTh12LKnjx95QcT8GtKA+uTzHQwUYl2NRH1uxLb9yXyG0iCqWLRXEhTriKU9aJNPqFOdIuHDFCjho7gitH6CxV3EXB37e05jFXZQpwHPSKij7ONqsQX9EJFeX55IHTWZPvIGYxScER1QNxbEoMZYidzQS3czVjHf5EUSmFgDE/idIxFhrZh38hcUvphD3wF6DSJUjZStwMdsSKC41icuzQ0PhBkSmlZcnqBpBzM8+7Jur/qRIly2/Ydr/RfPw5gVB0LG2EQKhkvTjbuL7cTGwrFe+vH0H81GD0uhqOYGp03An5TZhFKbtIj5EqMC3vt8y0ecEGqMHrZQZW8F2rbqcoQSvWANnCa16bxtcUSc1OtsSFxadO/2LxmeanSvm8t6UsbL4sP/LdhkbejfX9Tl3H0Pk2ibsPI4w247FT9hMUvuZXT0BbDn6srImCgeADL2bE4cmVe+DxvhXJRQlkQS2P7wGCepfSFZmB8R3rLGp0vtbiqT5wRfsj8o34IY+P1Uz3/qy6o+S569ufWBufYzP8z/aGjmy+LCWvCBrk4sJbX7VKxhQA=
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(13003099007)(18002099003)(22082099003)(55112099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ArIUoDBOuWIZQDcSRBa/cRQaD6u7JdlNOlLjNFBhcuK05dUN1+WVK0qE/jAjVjDdOj0IeiTvYtN9LI5iFS8D1EnreuyyHNjDUWBc4b5Ch5tQ+98Akn59x3+tTZbWpaiA39HjIaJnKhu14Ma7m1tiuEi85XMnxul00m3pGnEs1LywtYKSJha7lubrwyhok+zWy8MOnVPPudEZNjGE/jeRusPO5jgGYrlKlFF9wdy9wLwpaX0P3GdO0KbbrjAgMqGNSh2kfP191t5viXAw4GEaXfaqkDmvnfuf3101YDgxOdPgfCHHSoExHIwlRJyIoqHsGkmKyMtctZRxeMpOWQCp2KhfCJv6oDkHKS+DZRIzSke//DaFyZpAA6echfdi40L2zmEFrV0w07Po7jfzWVWw2qfEtGeu3iGOBlrvMwQtwuDqkEv9wGe7aGlb2TXhnHI4
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:28:09.4378
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6efe7ad7-fab5-407a-10f0-08df577173cf
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG2PEPF000B66CB.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR04MB5777

xhci_handshake() polls the register with readl_poll_timeout_atomic()
and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
to use readl_poll_timeout_atomic()") moved it to this helper, which at
the time computed its deadline with ktime_get(). Commit 7349a69cf312
("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
replaced that deadline with one counted from the delays, which does not
include the time spent in readl().

On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:

  [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
  [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Increase the delay to 10 us, so that it is larger than the time the
read takes. With this change the same handshake returned -ETIMEDOUT
6.05 s later:

  [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
  [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110

Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Henry Tseng <henrytseng@qnap.com>
---
changes from v2:
- No changes

changes from v1:
- Increase delay_us to 10 instead of open-coding a ktime based loop
- Change the subject from "xhci: make xhci_handshake() timeout
  wall-clock based again"
- Was patch 1/2 in v1

v2: https://lore.kernel.org/linux-usb/20261208102213.14704-3-henrytseng@qnap.com/
v1: https://lore.kernel.org/linux-usb/20260930101752.15794-2-henrytseng@qnap.com/

 drivers/usb/host/xhci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 004fef2db7cf..47e3ba5a0ee3 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -91,7 +91,7 @@ int xhci_handshake(void __iomem *ptr, u32 mask, u32 done, u64 timeout_us)
 	ret = readl_poll_timeout_atomic(ptr, result,
 					(result & mask) == done ||
 					result == U32_MAX,
-					1, timeout_us);
+					10, timeout_us);
 	if (result == U32_MAX)		/* card removed */
 		return -ENODEV;
 
-- 
2.43.0

