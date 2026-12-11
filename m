Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999037;
	b=wcuC+UOZlEVjnlLxeJ8GhXttPKkG0M/2ozsBQK9EUztHeLcP3jr7E06G929UyzH7bet6
	 VnZh7CC+/AgOnhCErpja9NC55HWCQqE4XQ8Fb6OqUIsQq5+6Zu+IFV7CbNsbXsZv1tiQV
	 b0lrHn9L/dSCMM/LHYlYORSz/VDm8pXR+r7Ld0NpugMTTEjCmJv1VHfx6eshm3J1zyGeJ
	 hLTV9eIKTfBDq0gTfBQR3xRnq5OmnDO9o/6MdaYXzGn/8qvcZev2zNHp+f8NyQ6JV5gBP
	 XcdIBCRUZIWb8xKke6Rnat1o8E3Hu+n0+TDXoqH+zNUvWWc7pmAqH8hQy09sJvcvO6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999037;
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
	bh=L2OrgnurEhDoH88Wpq/NzlDp1SJtH+oBd+vdgUqkds8=;
	b=aWkoirCAEUd1n65u8JNB4sQhr+F1TxMKx8zeRdPzvOdJUD9F1IGMlJ170o7AB5lk7PWp
	 LpOJmX6kFljeV4z0WT1HIwJaYEbYGiku60kJx2kC3QrcIhMIyNajskn3t7H/x/lXdFB0d
	 eUiEYhePf3gu6kzX5ukdTyo8GkzbRPmhdnh1V6PFwsvQwnV4RAX/GZC7eOMfqad5lNckI
	 XQ0lJBRGA3rlHshaK0C2Xyl0BuLvtkfizV2ogmF2D+cEx7CFv4YxViVr9VCuF054wI41J
	 N+pVOWKcA+nN1Yxfzx39r5LniyZCSEFHvZDEBcKGaQdO8reEL8TEpWQBD0nF08pKceQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hOKgLmlC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.3
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013003.outbound.protection.outlook.com [40.107.159.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30B4606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hOKgLmlC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JJ4dApYysgq07zT0OaJG6H8HgzUq4T7xm7+pwxcE9G656As4GDQiqr+dmfeFJTlOmUNwbJhO9/twnHiHfvR9UfZVocLCn/7Nr/0ZxbVwHw5/2CpkVbeUqrFijTdOgCydqzdi/yMNnwnZj5GgNXuNlBx2qzRMmVMnraPJYiHxGB7wCoRw0u/hpgZz1m+AXoke2TiIDbaUMWF8oTjoxW/nw6n9fxOC7Utrqn9v0qwsrXkKhsfvW8W7mqk93JsmWm7BuVEnrBoK5TTNpXpQ70cbmQfre3I+bxPL6Oxjz2/93vzRVe2aRuGhzLEY4+4HImG2oSt2OBcDcWi+W+kC/vYbQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L2OrgnurEhDoH88Wpq/NzlDp1SJtH+oBd+vdgUqkds8=;
 b=CIfy7LLwJIRbV73UGhDOTuAjtoE8R2cLnvdNq73gW0Bp7JSXulawsghYUXdiV9nOwYUZJhd/toJlcQpoeSFn9gnbK5qr/YGruggpOOkvlLB0EKPC69AJt3ITEihGDZ79w08G+yHJC+2tTicQ+x5NfLUWuQOpK4zOgjaHgvFh/CQvPHxmEKyT985gSwg7e5MS8F18LVqCc/BXQDKUHBN/fyaZcYUJGCsDZ5VVpUZLCcrr7/5IvYdEYB5CR4LToOa0hq/JWeME/9d4RSOK2vIkQ/4WzRO4v81K8DLHexkHp+a46EYGaJy732bZoi9Oxtg4YwrN2gb0CcOYTIPqPtQSpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L2OrgnurEhDoH88Wpq/NzlDp1SJtH+oBd+vdgUqkds8=;
 b=hOKgLmlCgzqDg0jAySq4wBiyg9VLhXpRauhw5wYuO/OlaKcT6mQHiuAMhTuZDRKp77muHHaTGvao99pf3oRKZoyo/z+co0hQ8OUrJ/S6Fk8RofVxBh2UVEkmMrzxXJKlJIafkmAVHAhMscF6NZOsBU7VrVOJBTRYY8A/3lTd9UqPaf85oGmxASKnVeZlgvha/FMTBhRSI+jbcOPEkjzdnSDGdaecLsxmgIVgLz7eGojRD7btaNELTivJ72ULgCgRWU8etvD83b8KHGiBdQnXNm1t+vKFy12V6TqjWdNdELEKoHTPypeFzlIYIwr86T5pWEovB1e1qKepQHv5gBvzJQ==
Received: from FR4P281CA0336.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ea::9) by
 AM9PR10MB4069.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1ff::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 14:23:52 +0000
Received: from MI3PEPF0000855F.eurprd05.prod.outlook.com
 (2603:10a6:d10:ea:cafe::57) by FR4P281CA0336.outlook.office365.com
 (2603:10a6:d10:ea::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.3 via Frontend Transport; Fri, 11
 Dec 2026 14:23:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000855F.mail.protection.outlook.com (10.167.240.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:23:51 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:25:12 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:23:47 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Subject: [PATCH v3 0/3] usb: dwc3: cascade USB role to role-aware PHYs
Date: Fri, 11 Dec 2026 15:23:28 +0100
Message-ID: <20261211-dwc3-phy-set-mode-ext-v2-v3-0-38b50b4a8aaf@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAGAHHGsC/42Py27CMBBFfyXyukaO7fjBqv9RsRjPjJtUgqSxo
 SDEv9cEqetKs7nS3Me5i8LrxEXsu7tY+TKVaT41Yd46gSOcPllO1LTQSrte90rSDxq5jDdZuMr
 jTCz5WuVFS4qeVW9DCMmIZl9WztN1i/44vHQ5py/G+sx7foxTqfN627ov+vn3j5p2vfSesh+yg
 36g9zyXsit1h/NRHB6vppW/z42lvurFAhXHRrLvkMGSiTFECNpZk1VwDgxmTZAATEDVYwTaCP5
 c2ag0RAs2W/DogtHkwRBmq63Lkdlg9C5u3AkKy7blONV9R45Jo8EhJacIe2+SZsomKGtdHJIDz
 kyk2/DHL0QElw2MAQAA
X-Change-ID: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Fabrice Gasnier
	<fabrice.gasnier@foss.st.com>, Pankaj Dev <pankaj.dev@st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855F:EE_|AM9PR10MB4069:EE_
X-MS-Office365-Filtering-Correlation-Id: f1a3e060-bde3-4edb-876c-08df579260d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|56012099006|11063799006|261009223027099003|13003099007|18002099003|10067099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	+VVIFImFYVqavi4KzR3hLUrZqGukVkty+2pi7IrjFJyH9Ijvqzndg5ZKaDOdluONczWcLmgYmEnw7MpwiYBBA+G8BaP/vj6yWAQlAaPht95PpCpm2B4E2CqS8aATMldHjqfKWdK4mVfNKYdDeEcSZpA47PVB2mLatEc8YmHBmnbd+mMr/1TN5FPPOpDQf5+KukMmDJfhNU9AHyTZsWN1PagXJWrvxMC3TbFT6PGai6VFIr6cxl7/GaDiyE4QS104jtJxdR0J7cNfZ9w5UA28kyDt/orH+ygGQ1XCjfl/9czSc4+kMyGHPVT3WuJUEw+FaUpKQIxurSRzkwPlUmhQ0XIgor0bzP0eM4i7Jk7coGQ4BeqMnhTzO3USoGMErqgB/cIhAOwKJWz7+cuUR+monPczpvaCqJlgrmyDP4YUsTHfSdrgW4ABH86YIs6ugO9owthF2ymCOuxaS8CImwIph9E4ucY8E1ev/og3qRzhSkMEUnPPlsBG57bNPup1dtwo5CHYFk0J/xNWMK0HD/or7CzggvyJwZvFSg/oFEYNhrrHMqd4vYYQMZP74maDnTr7CzNRFrBuWWflnQOfdvCeb3amkfxA6E1dx5g1/LrFr6Yw0AAo2djW6S0pXqlFrRbWzlc2nnEZV/8KTM6l60ysBg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H6VZMRMiCDJCvJ946KzMVclv4FhJ2rIfrFhBjqmbgzbUHSauEN3VISLFINZRcqbClZvdMDSjYtu90S0NhkdqmzaYo2HIlodzoygu+bUQqErjeZcEQ6AP2UBVRNVeR8B/LkocXyU9tYEcYZ00OnjxjkA2nuWCXCy/PIt5z/1rmr/irFL0AGHepUKUslDOF1+tusCpOJYz5jvoGgr9TDNKBYyqPo9W48IzK8PTZ/4SYZO5uFKstMtM3mhMVETNuUHFkjV8clkQjwpNvblH0UHhgc0p3Xd0T8n08tlFF/qnnqxY7mVHtFf2oAVnDIuO2ng/qoLycZO2CtGBJoPLZXDUDp02ScBPCwZmYvv7n1HQ5RfL47C+aNYK5v+sp7B6tw0nSVnZk9CqDSuudPWEZ9JeSxG4i4r4vy2bCaLZyzxCVWMZV1oThRftKQ4OnN0zh6BR
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:23:51.0723
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a3e060-bde3-4edb-876c-08df579260d1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855F.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR10MB4069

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

Tested with STM32MP25 USB2PHY and dwc3 controller glue (patch 2/2 of
each series):
https://lore.kernel.org/all/20260902141312.649406-2-marex@nabladev.com/
https://lore.kernel.org/all/20260910052340.246717-2-marex@nabladev.com/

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
 drivers/usb/dwc3/core.h              |  4 ++
 drivers/usb/dwc3/debugfs.c           | 17 ++++++---
 drivers/usb/dwc3/drd.c               | 29 +++++++++++----
 drivers/usb/dwc3/dwc3-generic-plat.c |  5 ++-
 drivers/usb/dwc3/glue.h              |  4 ++
 6 files changed, 100 insertions(+), 31 deletions(-)
---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261210-dwc3-phy-set-mode-ext-v2-d97e014888b3
prerequisite-patch-id: cea4d39989a82643f0866a3cf2dabaa38c01c9ad
prerequisite-patch-id: f30b594a4f4a7c6832d7a3dcf4246f9ee3c97693

Best regards,
--  
Fabrice Gasnier <fabrice.gasnier@foss.st.com>

