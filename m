Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246524;
	b=giGxOfxz6+09Paq/+j32rK5gy+oPuNAcSUgIfSOGxZWapANaHJI5w8N6vb2+GRkyTEi9
	 idX1mJuRmPby8bRlMrm8MqGml0BzkoXztx9U7Bp4oFBPVkYTBu/mmy0KtMpnH+6Jf9DXe
	 LubuCLzIvR7X4nwYnd+N2VXbKiIXOuJhGxGbNdWk19gaE/YJQGKMfNJc3wrf4eluSc6BL
	 gkfn5CtLfTCMLi+jnjcAHAZXZO7iwQ30TbJzzzzzapfuNUIB3G4FzieEnBOyg4dXmY7Bh
	 LYrI5vNYGQ8Us3P4mVb69eh3IOe2iCi97KsyVZexjr1tfAv6j28Aqah66MGLGj6QDtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246524;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=UW9+lIeJqmmiUU5dXWDUjydciBYgHYNZBpVKnSXD9dI=;
	b=k7gjM3Ybs9p1m8L11N9KUwuHR6+1yviwrNPzppBWDnnlo5z6glj47fIrj5iGVX15S/p4
	 PTik2rPLKPXWHSv17PU0UZjpYWzgsgukp4YsWe3PxRpQbNhqaqE9a5Auv8+vhACCj0qp9
	 MN0GN/M7xdTnsUoBtqHoyFAuh90ThEE9y5dJ9Pdlnhb65cG5GyMuGTI1Pj0hWgDxFdS5a
	 +1m7xn6hw0HVvvqPTfoWtjWkBFYQzT4qQIYaSqpuoyYejo1SJWRJC2zSYrdBJQmkZWa3a
	 r9pZnYKZxy1ktEj7THb72YZ4mQHOpn5/W3emdA7Pb4RlTBVtTeSOZ5cQ7ypQYiRJi2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=A+XwYa6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.71
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010071.outbound.protection.outlook.com [52.101.84.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071E2606CECB
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071E2606CECB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=A+XwYa6P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cENwNMFNWvR8zeNJnpAuorMyR2yd5iKu7xiERdv5JiPCDLg4Ni+f89jDOf+umuuu7SyB9X7e/1PVHnM83Uzf3+lUsgxi8MmjVoSFDTpyEzWlKJu6kj2Dgcx1ClVC0+o2CvS3GDDCwuM0v5/FMGk6YXfRzEtQYidF9JdPU7H4HXhncHJI8zjOC3bKCG33VzwOamq/O2dWRNvEeb/FQkUNPsJsjSbiM1dNAtv/L8lx8hB8xhkKEy/7QqCvye9ia/IOSc91mH3dTKLYxF1oSBw/UMlnfeiaOiZ9khvRpMYq7yCV4l08fURZqX3CjPdj7Fba8o2mIcpwg+hIBuJFGfGpgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UW9+lIeJqmmiUU5dXWDUjydciBYgHYNZBpVKnSXD9dI=;
 b=v872fgefegysfYPp+476KA5BudN5xEHz7hGGXivAalIYC5YLPwaO9n9+8Erke+6mWWDHz7hs+Q1IoKGk94rdtD3dRAah+WZZvtjExMKiC9rTcVqBIwL161WGSLfWUMGW0zzXvi7QPSI28vIqwX3tNO47bmWSnBGxFnP421mpMyDDbnF0MXCTMWuQCkPTCW/OlCYlKumPliOhrcb2udhkqJ4VkJPtnG1AFCEMU5kjrwijmJHVHXTW6QXTD/34LnpOiA4Fsix2tPDIQaR/wYUjb4f8SrWZwOotbV6LyeEmGltO5G41SdObhYU/qISOtW7QUnP502xNgzeGkyCTS2Orcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UW9+lIeJqmmiUU5dXWDUjydciBYgHYNZBpVKnSXD9dI=;
 b=A+XwYa6PWqC/E/WkDeof7X9LlQAhbxxHNwDhHk0Tm3exFLG3XOug3/IpE2sfuW9FTFPiNuKGtfgzlI7kRmEb5JZB5SiQkqhCrCRtZOXIvGfJUDqsaN+espGon+hUE/ekq7h93Bhzv6QeJup7nq0ThbSLzKvW2IjUgHhPvi+w7dp2vFWtcogN3Sh+celLsV84KT8uSX39MUAu0+VNEU8CBgBw5kAfcp77OCwoSRI6f3O5189pWHQmBU+OVhsTd42ASlASttd3eFxT+QCGu7Up63SLYfMOz/PIaKC7JUA0RMqj5mSz5nmFT0wCUKC0geu/Iqy9GUVG45XerrGJpLuLRw==
Received: from DUZPR01CA0168.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::24) by AMBPR10MB211303.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:7b5::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:08:39 +0000
Received: from DB1PEPF000509F3.eurprd02.prod.outlook.com
 (2603:10a6:10:4b3:cafe::9f) by DUZPR01CA0168.outlook.office365.com
 (2603:10a6:10:4b3::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:08:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F3.mail.protection.outlook.com (10.167.242.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 11:08:39 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:10:12 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 12:08:38 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v4 0/3] usb: dwc3: cascade USB role to role-aware PHYs
Date: Mon, 14 Dec 2026 12:08:16 +0100
Message-ID: <20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACDOH2sC/42QzU7DMBCEXyXyGUf+iR0nQqjvgTj4Z0ONSFJsN
 6Sq+u7YCQc4FCHtZaSdb3b2iiIEDxH11RUFWHz085RF81Ahe9TTK2DvskaMMEkZJdh9Wo5Pxwu
 OkPA4O8CwJrww7LoWCG2UUoajbD8FGPy6oZ9fdh3P5g1sKryycfQxzeGyZS+s7P0jJg/FbeuGV
 gxSU+EOwxxjHVNt5xGVoIX/RNE/UBwTzJURxDRaaT38Rt32owN8nPNb0t4EjRCj3t7SV4/fGYw
 qIgWrqcwPEPm+UQdYD5M279rBUnBPpfA9rxK0eKWU971GR8BZjD71lQRhKbFEEiU7MF2nSUOBC
 ytlp11mQsssiCaXuH0BkxuTceMBAAA=
X-Change-ID: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Fabrice Gasnier
	<fabrice.gasnier@foss.st.com>, Pankaj Dev <pankaj.dev@st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F3:EE_|AMBPR10MB211303:EE_
X-MS-Office365-Filtering-Correlation-Id: 68846ff8-c37b-4285-44a3-08df59d29b67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|56012099006|18002099003|10067099003|13003099007|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Q/IhNE+/0fSh/jkTXwKFn/6rJwiob8K8Y/LCpB0srbD78DbPLI83lGTGhvMmQOwcJC4bFP+0vkp7zWu2IhRpulr9fPAdKLDBTTddHNx1FAVyEDuWuaQZChxNftD9k88S20ZSDyqlk0WHFnlO4wYcSx0Ua+EwdUGQADFohJ3H9pfhCAZT+CbsYwEIDJtddJZhzLGh1XdrJiHpoYb8DAZa2veyKs63pvh5+OSIBTOp+8zUqtx8F7j3jIBrw369/dnz9IRLhAtAU9DInZsXmeEVfmdAADsV03PElo0Xj+8ERpzwwcRgJuGY7bwc0wsCjYWLEVdOsGdjlWS4R6whhdM+eAYrCQl1DyYnqU41FjML9sBydgmKvburwHm/ztGrBQdNuYHKcbwSz/S/jU8vIYP/gtzMApLYlJQ6eMQmBTXMnG4zSm4I1YxIo3IpLRWumA0PF+IvXqiMDLR60TVmXTn8c1mO7XOOlEJ5aEv/3e62FnaLEe9tSn4bd889aM1uiIKkx8mDVHEX1C6jGle9GOwQRY4rBsIRix2La9YZp2kHbv+OaBoHO/PUrf30v6QRxmRDhmNGUii6bpMTPSAG5OyDC+zXKDs+6lTCUxQn73tKSK4NYeJRYXGM7Fy4zNfY+LvwIZKvck23hcbsZy2Y/wFVmA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(10067099003)(13003099007)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OYCX/92HOaZIwJ9KB48zq5fxqsO79U+zP6h35+PAVLWXm0fvMYZoD2C8hMd2vnVN7+xszpvWsS6Gv4tYYuiLeFpiCfrVs+ily69HfmZ7f7OMKVXqcpiJFTc8AsISpJpvHVdyObirvpwXkX95r8a/VwT9wUXelcL9xjFz5x81fqeTrXs0r1cWxw4aQqemOM/OlOCTr9mNT6ywudtD4RfN00XOeb9Zhz66mge5Y0gZ9rqM8NFVL+uIAuNyNCtJxWdciIoJ1Br/NSZ+7c74YkoXi4bB0ntfU7XbWdmIAX02PLyptX65zJsetBgMoNvWP9yzFOYQQ3UPsAi6IXuRW8OY8O/ID6mOcCDw7YpEOkUNi/9RTqd3Hj+GaBmwoITE2gS6qjLMR1wmBLN26M0AWSsODEataBVukeOeOBMEEorkFQbYOhWDowsgAmXOcBhoBKwz
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:08:39.3969
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 68846ff8-c37b-4285-44a3-08df59d29b67
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F3.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB211303

The STM32MP25 USB2 PHY needs the USB role (none, device or host) to
drive the D+ pull-up and VBUS valid signals. dwc3 only passes the PHY
mode with phy_set_mode(), and doesn't update the PHYs on role changes
that keep the same controller mode (e.g. device <-> none).

This series adds a role_aware_phy property, set by the glue, so dwc3
passes the USB role as phy_set_mode_ext() submode and updates the PHYs
on every role change. role_aware_phy implies skip_phy_init, so xHCI
doesn't reset the submode. Other platforms are not affected, and keep
the existing behaviour. Only stm32mp25 enables it for now.

- Patch 1 adds the role_aware_phy property (no functional change).
- Patch 2 factors the PHY mode updates into dwc3_phy_set_mode() (no
  functional change).
- Patch 3 passes the USB role to role-aware PHYs, and enables it for
  stm32mp25.

Tested resp with STM32MP25 dwc3 controller glue and USB2PHY drivers:
https://lore.kernel.org/all/20261212180652.160145-1-marex@nabladev.com/
https://lore.kernel.org/all/20261212180851.160666-1-marex@nabladev.com/

Changes in v4:
- Rebased, updated with dependencies to apply cleanly
- Link to v3: https://patch.msgid.link/20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com

Changes in v3:
- Split into 3 patches, with new role_aware_phy property and
  dwc3_phy_set_mode() helper precursor patches.
- Pass the USB role to the PHYs, and update them on same-mode role
  changes, only when the glue sets role_aware_phy (stm32mp25 only).
  Other platforms keep a 0 submode, the existing dwc3_set_mode() calls
  and glue notifications.
- role_aware_phy implies skip_phy_init, so xHCI no longer resets the
  role to USB_ROLE_NONE.
- Keep requested_role in sync with the mode, use the role for the
  initial extcon state and native OTG role changes.
- Address Sashiko review comments on v2.
- Depends on STM32MP2 dwc3-generic-plat glue series.
- Link to v2: https://patch.msgid.link/20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com

Changes in v2:
- Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
  glue of role changes from the mode switch work"
- Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
  similar implementation exist now, e.g. requested_role variable and
  dwc3_set_role().
- Handle the debugfs host/device roles
- Link to v1: https://patch.msgid.link/20260817163101.6203-1-fabrice.gasnier@foss.st.com

---
Fabrice Gasnier (2):
      usb: dwc3: add role_aware_phy property
      usb: dwc3: core: add dwc3_phy_set_mode() helper

Pankaj Dev (1):
      usb: dwc3: cascade USB role to PHYs with phy_set_mode_ext

 drivers/usb/dwc3/core.c              | 72 +++++++++++++++++++++++++++---------
 drivers/usb/dwc3/core.h              |  3 ++
 drivers/usb/dwc3/debugfs.c           | 17 ++++++---
 drivers/usb/dwc3/drd.c               | 29 +++++++++++----
 drivers/usb/dwc3/dwc3-generic-plat.c |  5 ++-
 5 files changed, 95 insertions(+), 31 deletions(-)
---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3
prerequisite-message-id: <20261212180652.160145-1-marex@nabladev.com>
prerequisite-patch-id: 2de092df99a3410c0ef6fe1a91fa77fd76db8fca
prerequisite-message-id: <20261212180851.160666-1-marex@nabladev.com>
prerequisite-patch-id: f30b594a4f4a7c6832d7a3dcf4246f9ee3c97693

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

