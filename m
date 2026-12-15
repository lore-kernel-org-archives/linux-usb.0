Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346762;
	b=qVPnam4JwxKE6z6Q5/KCY1nS6S0/EouOUAegZcvF291kDMu8/EtHLGI4CAL7kKi9dIll
	 mcrr53jOSz3jZMQlhpdVDFwktGPiblem4+tBrNr89JbKcsH2pF7NuVhy/vlyULsyuRti7
	 61HOJDsOeQK7Q9MdfEqN8sL7fwvZE+jYfzqIEv25q3mid6hXBWKsvc4lKEB7h3Eh4igR3
	 dov12UyqRTvggYtNZuZiyd+wQ+Awi2T1aj47QIYLACqeQ/DuioyyZcpfcZrfTjP/Jz27i
	 zEAeBSEwz1bR7d562qwkdduzlvSteMR1Qq66uS7SBmAGrB8fLeWhWbNX04qj+gL7Zmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346762;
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
	bh=O4kZprNr1SfX4pqCG55s1RvwrMWY9xSgbteUSd9RUdI=;
	b=hRzfbdfcJNGZDghjz/gu2eQpLMIaqkge98ifqlOlrguq21djCHpovH9BRi0Rzbcmhw3G
	 HwbhbtBtQC04CeHrQTpSp458yhTBhxDmnhEJV6M5JJEmp3vCpbB0Vq4Yf6Oz1h5OCOnqP
	 e3M6wBbJoMcr48cZiSL3mSJlQO4ynoNhSZAdeKOkbI412FVS2pTvv/t104b0tk6Pp60io
	 2hXsGbPWeyX1qCvt7lZNgGTyG2wCzWmWyefVFxrUXUHFX1nfv9x1SZi8z0SwjZfKwFbxj
	 8i3hWGrnf9S6/kaJ88aI7Uw6uXfsRZAgJeBT48CI1/WUY/ZYTRJL8jnVEDCtxaEncrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=e66tOOWW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.7
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010007.outbound.protection.outlook.com [52.101.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE35F606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE35F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=e66tOOWW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nyCmF+xi4KoSzolYSfQUo9JmD8krkJe/sQbbO7j/5vEIAP5C5P2Y9F4cmF6IaEVZD5wkbnpb2wmoW+o0ILD4f7+hE1HFh/dBCuP5yUIsa9uFjJVsJ3H0Y8yCT9qYkIwNp+jwbtQsMNv5jgmDdJoOYI/qzkSBhuF/ukZTLb12XGK3GAn03tNmf+851zM4QqhsEUkbrACowmSoegDMycUfMnou8Gokw87esmIy1uCU7fSHqDXcHPjrJhh6OZZPbzYSPoWYEYrgkUuCqeA1l0fNIhG6dpB1X6IEtKcI79TbLTMjKzljhztlCXswHOg9FChkE8yyp50eQ2lAGace5yL8mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O4kZprNr1SfX4pqCG55s1RvwrMWY9xSgbteUSd9RUdI=;
 b=FDkUl7VrIrJ3OMANRFjWoJcP89Mch02f59VOqRd8OylNonBg1BKlc/2lMQWWPrsf1Gv+RBRVFAG1zYYn4HDQQiUjuxjbhl4KmlkZbLhO/wbrjxgLqoNteLU48e5sSn/1DP+AvdmFrSdcg+8a6v/UlQrgO5ySjBczeiug/jvEdWmmI6SD8uKtVLHd5LzIc/KsNI6y+l90Vflnsu6IR1MlMT36dd9i9DYjnTFYDg0kCZOmHdctzZTjQczPW/FoXdtO9weaV2suC8SqVHi96/lRCGA8+9D/ozM3ygODZhCnGSIPxz+6EtZx0i0MLVJUWrLAyktR7xUWJQMNP2kn5rEprA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O4kZprNr1SfX4pqCG55s1RvwrMWY9xSgbteUSd9RUdI=;
 b=e66tOOWWyIX2ANpq/P0/rKPkaw0oOc83k9RysjOnG8krDbFD++LX559zCOlF0dbn9/HntIlAvLEzD1RKGjofxHOlK6sGSZ4vTYFQi8KeZKbGu7UoD+9NlbIDM/Hn0HlUlL8VmJ2M0F1fTfEPiawuCIEtwyng0IvViNpZJAO7zAZyHzK7e+++XeJ0D99Gqmoht17cRZaEOJiPj4fY5LlJPd2q8WBvQCyRrTP1lM4XxTv1U89GA2ySU+N1MqWUk8n90nNrnbQK2Z2vzP/1J81qpbij2sMk6PB1AraXOIFQ4yJWpf+xpbbjF7ZsRhK/xXWDAl6vNtVWzwJLAI+ChCvizg==
Received: from PAZP264CA0040.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fc::22)
 by AM0PR10MB3265.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:18c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:59:15 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:1fc:cafe::78) by PAZP264CA0040.outlook.office365.com
 (2603:10a6:102:1fc::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:59:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:59:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:00:49 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:59:14 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v5 0/3] usb: dwc3: cascade USB role to role-aware PHYs
Date: Tue, 15 Dec 2026 15:58:51 +0100
Message-ID: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAKtVIWsC/43QTWrDMBAF4KsErTth9GcrWfUepQtZM6pVcJxai
 psQcvfK8SalEAraPDT6HpqryDwlzmK/uYqJ55TTeKjBvmxE6P3hgyFRzUKhaqSSCPQdNBz7C2Q
 uMIzEwOcCswLatYzSOOc6Lerz48Qxne/02/ua86n75FAWb5noUy7jdLl3z2qZ+0dNPRLalmJrY
 +Olpdc45rzNZRvGQSxFs36k5BNKA4J2ncXOeOd9/EuZR8o8oUylnMMGXWs0+fCbuq3/n/jrVDd
 c1qWIzmeGej+kst9I5W1ER4oiBsOSopQuUqs1007qgLaRBlFX7PYDe8qfd7YBAAA=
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855D:EE_|AM0PR10MB3265:EE_
X-MS-Office365-Filtering-Correlation-Id: 88799341-2b34-4798-798d-08df5abbfcb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	aTzfjOcYKF7ck2G0EgDDyWGkHQw6DcUdaoshU1pIsM+o0ny28Wwm39w1MUT/9gLDmdynv4KdyGST1apnmoB/pnsmKPL/1RJEGFyJ+8L7QNyumB+BURe5jDIZVuPYsuQRk2+xEIpZNlkkh+xKd+CNvWBu1WdjGxWCNcJhpukpQBL8fYsf8JeNLjA7MwnaQ9CBwgCrDNQtKc+rc1Esgdo7LhonmsuCv1S7J6zbI8M6bNPWtRPBY0UdIfMdIbzROpdnNYypjRl+hKMPsPKxprc+53BfDL1pPv8/DXoILKTtx3mL9tPEA7Ov/YkqP3t5j/Vsyyb4P2MOl8g1UxYnuoVYCtB7ta8Huhruaautn+MIZwIrM2QdkXxuJA5HVsXpDjwFklqtSzRkRCqpDOGvEriJW0t2os2kAP9JrTpwybBADNp2eG/8n+zueN5uHkmoAv7zmtsTYdl+tV087KSXfnCKw21qTzDyyynvdsiFyEwOoZgEM9/roTQQHmfcrmKTsjMJDOZnUEuEBKCjKjZZTzPYbZ1OrJEx0wLUcaCjUQtl/c7fiBbo5lFR4jE0UmSpBD7qS5Atp+Bge9grsCBsjgJ/k6Rwv+T9O/rGV+oSYtPNB30idrUDj8a4i6R5c7WhGkKYlx+tr7gQhz1IWNvjld7mBw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dZ3MTOcwE1+Rz5TOxEnInb1ORlJ5ZcMneXIFI7sIh4xDa6rWghrzMJtXZDBIF4PgBD7ekOSKboFP7C5Pdl1bycIOTK94NYRtF1ZN/AXwG3lewutWoQpWkASXeqaKm7KrC6kx7JxNsDF6a1ufKt9XCggQxWsTLM11IT8HEJBszwac5UZbXhz4BjgkGZ3GnbdNsEoahDs0gNkpbLTTD95WCy6GO7zMNesuGZoZWTMXHpX4rVzCgmoCcX/j8DZov3RbUbgWtZTnPWNMl0e1TMhG3ksHzCY7uXOH17Iizg2Bwz6N/OAFaXVtqBxPiPWDDawT9JSeBbYCZ3AvRu6AF7pW0GNPPA6IKr8PpYeP1ycfHvxceKn5GqVA/DArnk9yrvlEH5j3G6mkz0pYqJCzbD3Ojr8wb3Iaw8sbGt1D5CtdKVFUn/OMkACyiwzbSJ1FbmXO
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:59:15.4036
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 88799341-2b34-4798-798d-08df5abbfcb0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3265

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
https://lore.kernel.org/all/20261212180851.160666-1-marex@nabladev.com/

Changes in v5:
- Rebased on usb-testing, which now includes the STM32MP2 dwc3 glue
  drop the dependencies.
- Rebased on "usb: dwc3: Allow glue drivers to override all
  dwc3_properties": stm32mp25 sets role_aware_phy from a
  fixup_properties() hook, and dwc3_core_probe() forces skip_phy_init
  after the hook.
- Set role-aware PHYs to host mode before dwc3_host_init(), on role
  switch and native OTG paths, as xHCI no longer sets the PHY mode
  (fixes host init after a role switch).
- Link to v4: https://patch.msgid.link/20261214-dwc3-phy-set-mode-ext-v2-v4-0-880608743dac@foss.st.com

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
Fabrice Gasnier (3):
      usb: dwc3: add role_aware_phy property
      usb: dwc3: core: add dwc3_phy_set_mode() helper
      usb: dwc3: cascade USB role to PHYs with phy_set_mode_ext

 drivers/usb/dwc3/core.c              | 74 +++++++++++++++++++++++++++---------
 drivers/usb/dwc3/core.h              |  3 ++
 drivers/usb/dwc3/debugfs.c           | 17 ++++++---
 drivers/usb/dwc3/drd.c               | 35 +++++++++++++----
 drivers/usb/dwc3/dwc3-generic-plat.c |  7 ++++
 5 files changed, 106 insertions(+), 30 deletions(-)
---
base-commit: 12a5f08d2df0c4e1df118fd733ed913c05614003
change-id: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

