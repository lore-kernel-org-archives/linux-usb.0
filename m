Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725345;
	b=a92YP6OlB5vXATQFe3i8Nb0bteu/TxkuzfAx+AuQxqDOu5+eb2SNm/VFlusQmn+UJk3Q
	 S4aG+6Ev63eink02BCIfw4BJeHmPxVsMGZN0cxaRY4q4YlaIXKSdKQtdc4dNWPhQcdGu1
	 BPN7TCioNDEaIhpP00Oz0AP79tKyfg98XR1Sw3puQDvhZcNlRVWzsPZUCjL9hwQ7GXeuz
	 6gUPp54+DbeycgpNScfDDKBNuTnSSXKkI1rLsy/w+pfeG51342xC8b4Jus/o6tW+kZROi
	 kGOEuMMClrwSRPWxPQe0jdc6QC1GLqvNuNMLr572ifUS13bkzQBQ5AxiwtuqY/xF5AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725345;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=7u1hWAAmZTEOoDQHcPSVJdRFdGiYk+Wa0bh0yUAMPMI=;
	b=FdGvRPvgqO6c+Ym9yxTEVGgy1VB2qITqXCsR0I/1PSZwpm3HUN0IJ9wajPG7PO6LXtof
	 QX7XglfZgKIErxgjKc9/rU15r1ouvM2HoFFxCQDBX/B0fZEliAhUz/iReuvYOf8aoXZxV
	 FfNqWzmHg05wLs1oiIT69xskcM4Za0eBnioDcCR2srbUkBJ2OiZS4lCccGZC955S+oDvd
	 euvbHXFPUGgp/ySXAmqAqQqKlBIwF86UBdqSZjbRbxHYBWXvCG3Xs0LHO6Kw89jrA2JeI
	 Lpv9HdP/XrBcY7Pl1QAg9HwLF8cJuA0O/Mrr/IWfuTYaGsob9faYylqjGZsfh4ubImQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=rQ0U3VPK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.89
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022089.outbound.protection.outlook.com [52.101.126.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F55C606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F55C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=rQ0U3VPK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DSYMhvMArJMU9UsjC3LILp2y2XxVYevtZlPODp1uljXWYjPKGfKxPUuwysxkZ6cCTKPUSLMf4G8fYp/OLwXMWhvKkm2LGznKc4MLOczq9UEK/6Ag3K21mvC2YbEo4Yzo+3qgpj/kUYBDuBW8jLpFi6r0JWWFIhE54BL0GckbbK4/tNPOhkNRCspQia7pFzAkrOH+3cF/ORGTjjttV2A1vz3M7v5A1dPG6wYP4HvnaLPguXv7/VNMC771SjEVMBdM6LDp9juLpjheJjIhyqcC7H57zD7GP8/GSzbR35yCJl+si8xOVerZlz1lj4Nx66osi3nJHedElm6ug7CvHz/9nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7u1hWAAmZTEOoDQHcPSVJdRFdGiYk+Wa0bh0yUAMPMI=;
 b=RNxsQZVXPYKdhQ1RtQTq+1eaDpt4Gz2mpfxXX4CgLNv/MMU1oYWcmCfAt/gGYCeCO4oZn+gWA04qWNwgF+VabKdo1W4+0Rlye2ZRlp/rcvHttf+6Fand3Ip4S0YWN72BKJxMrTcUHg0kEjPRIAsyW4qWslbr/zhDAVUNJolhOEhHzwmmyP7RXFLgAnIq5mfgHiNyjIeAWTOJKdyunxEcjkBenIsKSGD42clJNNEZ/UdMr0wpxAQ64a8/NOQD2WsXnJ5jWf7CghsIobC5nGm1ldrxG1dhbACp75JMATFALfb+E08zID3RLJQ9QCdV0e1kip5P6/ALcjONLP322mTm6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=gmail.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7u1hWAAmZTEOoDQHcPSVJdRFdGiYk+Wa0bh0yUAMPMI=;
 b=rQ0U3VPKXHQIXdieM1pIcfSld4JjPm9VbuPY4cvf+0MMv75MOOVwYRY1k3MxRnufwFiVuSGZdDKybCLaBnzEmhdbULBhmdyjexPEjyDMcoJ93wrPFZ1l0X8U1ClEQT7kGJzVnrPgRom7/Qedy3HG+narRtN8ZjXqVWjE86+A81D6bpVgjRv76+XbrNYZlC7Q/Q3rfvZ4WSdmLiAL9n0xYRhejYbV/UGwYGTvnJK//UaQO5CFj1z554lmX+YZnqF2f7HbRelnROD7jEMRscHf6Qq8HI+Ln/W7AuVwIEpEU7kThwLSdXdcdElDfoeM+Pdu3535naHm5uajE+wXJoTMqg==
Received: from TY4P286CA0043.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36e::10)
 by SEYPR04MB6285.apcprd04.prod.outlook.com (2603:1096:101:b7::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:22:17 +0000
Received: from TY2PEPF0000AB86.apcprd03.prod.outlook.com
 (2603:1096:405:36e:cafe::1a) by TY4P286CA0043.outlook.office365.com
 (2603:1096:405:36e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 10:22:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 TY2PEPF0000AB86.mail.protection.outlook.com (10.167.253.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 10:22:17 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id D41CC34F;
	Tue,  8 Dec 2026 18:22:16 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: Mathias Nyman <mathias.nyman@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Henry Tseng <henrytseng@qnap.com>
Subject: [PATCH v2 0/2] xhci: handshake timeout overrun and configure endpoint hang on device disconnect
Date: Tue,  8 Dec 2026 18:22:11 +0800
Message-ID: <20261208102213.14704-1-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB86:EE_|SEYPR04MB6285:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: bd6745da-7ba5-4a7b-337d-08df551522a9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|18002099003|6133799003|261009223027099003|261021121427099003|261021123027099003|13003099007|55112099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QeOjYJkCIsFIEshgQVyY135fdEr45vKqZmxA0wdtm15+yUFvOoOJD+hzpoXOpQVr2SDFPbqV7cZpS3l3uSrO4/lALrKd4ytL5B73Vpx+xt1feQ1BSFIQH19FmoK0wufghSH2mj7rGTT0/g1ohFSCayC4ZMarilWFAPWYYM80FscS7emCgSnZdLqyClPE6XjAIlPFeLwhaazH8KV2LeCd4NQEa9iLPAr7mLQBM/JFfOwBtyha7SBC4ZGxO5Vxx/EAJeHaY0MBwFMZ8RIR583nuv/JRrXMvcpfrqFV7M0xWWgtNABzS8BP+3fw8QX0qrzh8gJsY7QYSXs1sTgYYWPDs8uk/WT+q75qje+08CbVsHSxoiSdVaLqn/xQgcnbDkWpjleyZ+DdEAj7h2Nplq6gSi/8Np/msYhpkXowu+dP3q/ZjK3TVy4ZG/qsjQkwm9ZVGAxTGSV6PSbGPcUijDAm4SZq81FKCtos0Td2zWAqwPd0ahUpuoDnaw2DzDRHb2IX9ke4inrRt3tz9tUFWJC3Wf/Kwk0EAyIS3hS6+ud2nnY/BpMtvdL/H9ptcG+3evCmBMmR+TQVZXa5yDNnNRA0Dj4nVaZocZqnVA6cyXA9d0wPkyU6437n0tHduUq0RjXA5ho/rkU6nxHkg3y9ZUZBRQ==
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(18002099003)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(13003099007)(55112099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AmkK825AHgtEHdSAPHLYkfn0rXAKBtwukv+uqPoHtaX4ONG/E5k5lxEqszAoLGX3P9Uv2ngbfgcDzkCra/n3HPgPve0t8afT0jLfPF2sfU4NJSwOEUYpMJlJKK5oZvLpfQL2v6s4Bi/R1BrFoX2SBTMYYdNENAO4YpphssomV4oEWzjt2W2rU0m7SK3r4b2TQrYNvgF8OH4qqdY7t54kdY/lDLtXTchEqnFuk2MXi8YfdZD1zbPrm9siPrILO9qDdAsq03kRbtL52dEf1Jnt+Ex8IjwWP5vwmGbOcJis4UJ+ycw+D0oeZgScjtqJTm6DN0ACStZNTzqe/XXnTnBRPIKovvNUBYv4qBa+9XOR2wIkuueNuwCRvUYknPeShMNo95hC7YCqSK6xRNoISZf0Yj6gfuSV2XGCDtCfT79Ve1wXWFk0+uT3Ww4PG/9wDZBi
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:22:17.3006
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd6745da-7ba5-4a7b-337d-08df551522a9
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	TY2PEPF0000AB86.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR04MB6285

This series addresses two problems found while debugging an AMD Raven
USB 3.1 xHCI (1022:15e0) that gets declared dead when a QNAP TL-D800C
enclosure is unplugged. During teardown a command fails to complete,
aborting the command ring also fails, and the whole host is declared
dead, taking unrelated devices on other root ports down with it:

  xhci_hcd 0000:0c:00.3: Command timeout, USBSTS: 0x00000010 PCD
  xhci_hcd 0000:0c:00.3: Abort command ring
  xhci_hcd 0000:0c:00.3: Abort failed to stop command ring: -110
  xhci_hcd 0000:0c:00.3: xHCI host controller not responding, assume dead

Reproduced on mainline v7.3:

  CPU:        AMD Ryzen Embedded V1500B
  xHCI:       AMD Raven USB 3.1, 0000:0c:00.3 [1022:15e0]
  Enclosure:  QNAP TL-D800C

I have only seen this with this enclosure on this controller. Other USB
devices unplug cleanly from the same host, and this enclosure unplugs
cleanly from a Meteor Lake-P xHCI. Similar messages were reported in
[1][2] without a resolution. I could not confirm the same command was
involved.

The two patches are independent and can be applied separately.

Patch 1 fixes the host death on disconnect. The command that never
completes is the configure endpoint command dropping the endpoints of a
hub inside the enclosure, issued after the root port disconnect. Skip
it for devices in USB_STATE_NOTATTACHED, since the disable slot that
follows disables all endpoints of the slot anyway.

Patch 2 reduces the xhci_handshake() timeout overrun noticed during the
same debugging. On this host the 5 s command ring abort handshake
returned after 15.41 s, and after 6.05 s with this patch.

Changes in v2:
- Reorder the patches, the configure endpoint skip is now patch 1
- Patch 1: check udev->state == USB_STATE_NOTATTACHED instead of the
  roothub port state, so devices behind an external hub are covered and
  the check is not affected by the link coming back
- Patch 1: keep issuing the command on XHCI_SW_BW_CHECKING hosts
- Patch 2: change the subject from "xhci: make xhci_handshake()
  timeout wall-clock based again"
- Patch 2: increase the poll interval instead of open-coding a ktime
  based loop, as suggested by Michal

v1: https://lore.kernel.org/linux-usb/20260930101752.15794-1-henrytseng@qnap.com/

[1] https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1857385
[2] https://marc.info/?l=linux-usb&m=155120372130870&w=2

Henry Tseng (2):
  xhci: skip configure endpoint when dropping endpoints of a
    disconnected device
  xhci: increase xhci_handshake() poll interval to reduce timeout
    overrun

 drivers/usb/host/xhci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

-- 
2.43.0

