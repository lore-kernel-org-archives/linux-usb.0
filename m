Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346766;
	b=GiK+0nzFwaAlfKGJnfvbCVGLmAgM3Az3hBpKq+JdqgK0JzPdHM67g6sM4Qdg9pdQlYB8
	 ZoIAwa1U7uGeGkVtprnHXpoFq7LHOvaQkiriJ6cTqvRjDjWXG/gIyNbZ1mDnNTQEvc51a
	 /GP4p+i4Xs4kXgmRXrzpNeggVe5yE6IEye2QGEekNiB4XLCAW/f3PXeJ0XupdFPc0aCjW
	 m/zY0ShUK6OgIQ/H14aK0B7LnbJx2hEaNL9K0W5rtMOgEY7tknZDI9NJ4LyUrqmBdUM1D
	 fzAiuEyka+ATgSiKJp90Zz4/j3g+GPIB/+8JkQfIC+PgMJ4PQlMIcy1oV2JPoJOu70g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346766;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=V3kRI5v9S6IDivyYvt1UFwg8ngCruIvoVJ4e5sBbAxo=;
	b=xy++KKCdjPs956NrRK4mb+BO1/T0qNOXcHL1Dqn3SjsIe1X0sYURKEMYr7KAhV4+YO6R
	 URqum/lRhiKyuNc4hFQ7yVv9UhrS2R/8oGN5IpU5ZjmgWCWpuBoOcebHb9KqDHyWcdR3D
	 IbrqVxGmZ7ahTWXkgWCGKKrIh0vzlOydNxMGCVxmf14sfmutzgOCjz0EaHaIErVHRU1dQ
	 w7wM3OcVXcWSpk/H3adZeJlG/3p9Nq0DO0QuYrmh9oJDa5iq/zYiy1/VTFz3yPstzq+Pb
	 Y3Dt0zQo37kSKTf2N+tE7qFwR7VPZ78atdw9ciyMTVDOO6J1qEJslVBUrkL5tKp4aKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=A7IOLjpS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.58
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010058.outbound.protection.outlook.com [52.101.84.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E822606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E822606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=A7IOLjpS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1fFq7rHd1iAroHTrg4zyRhkM9FeWeTCBbP1syyCW8jv/aioT+vKmnA6kSd9xO/2OeaMJXTHd3wiwdNKPqU/rxYDa637a/+hB68zxLKYqcouGrDhWYEMnuBDp52VdtDWyUdsXAYQzQ35RirerCT9FgUJv6e7/78tjLfG87hKqJnU05f+v+lufdDCK3lcoPW1PtOf8srb3CrEWMqYA8h1n9kyse/Jc5LTTCLbYnPBZ91Bwt9Pp5irn9tkVLbYUlFhwkF3a+eQ/UzxWH0uKKFI76a/jGVXSGitr7XSvgmxIWJIFTq+wf/iy083Ln8WsviHZ0PdYGF+0JYH77t5p7I/Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V3kRI5v9S6IDivyYvt1UFwg8ngCruIvoVJ4e5sBbAxo=;
 b=inHHl2TWwlv/cClNZj8pny/dXS9DCwJGvhvIGtIpqEcGMlJI1gZkTQyLbUAQVGmRvURAYYGxNfixOwzOzqgnCDHInutMVXlw+SnhrfGAUqlKKMb2iA/DKKFayC6MPRatOm0YhjiTFY0Z/39YY+u08AKmAykYVFNMv18zUfuIx3wqkXHsguPGQHOZLaxDEwfg2JXIPNqWwR1mW20VPPXY1izecIaDkbwdsbBTj7656DRzFROidKfH6Q/+IFEEqsbLPbVzyO+bBNyr+2lLmeNjaaUQlw0nGA4kRCC/2+aGKrqm14SEQ6jryzfZKAP51nZ3LgTF0COSCzkzK6NGziAimg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V3kRI5v9S6IDivyYvt1UFwg8ngCruIvoVJ4e5sBbAxo=;
 b=A7IOLjpSamtTHzzp1+HnyPtlv7QaqxXfFYy3XhpKQqmc2x7zpQoz50WNd0UX2vkdn+EtyYgBenc9PRNLUHEvtzs4VGy/QrzTtfD07Grda0YahOP7xbWb/BgIooyJqSFIV6sHvk8mooYOODV1dR9/ApNWkxwChSgtxBy6QIKe3zei9GQKPKhsP2cREzQUrg5FvkC5i4buo2ad3GPzK1AP0ynSDKzYDXtgzlewr0MoES1agN4aOdI9BfS45mU5YHXWR82NVO/SZUXG5YH6RVwHffc7E1GeJQAInLjNd6S2EviLckYYiufjOGCrN+pjUpEZV3SuzVCMbCvx7uslGcmZnA==
Received: from FR0P281CA0114.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a8::16)
 by AS2PR10MB7324.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:604::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Tue, 15 Dec
 2026 14:59:18 +0000
Received: from ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
 (2603:10a6:d10:a8:cafe::6) by FR0P281CA0114.outlook.office365.com
 (2603:10a6:d10:a8::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 14:59:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6B5.mail.protection.outlook.com (10.167.241.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 14:59:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:00:39 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 15:59:16 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Tue, 15 Dec 2026 15:58:54 +0100
Subject: [PATCH v5 3/3] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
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
Message-ID: <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Pankaj Dev <pankaj.dev@st.com>,
	Fabrice Gasnier <fabrice.gasnier@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B5:EE_|AS2PR10MB7324:EE_
X-MS-Office365-Filtering-Correlation-Id: f75d4914-dff9-42a3-f134-08df5abbfe81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|23010399003|1800799024|11063799006|56012099006|261009223027099003|261026121527099003|22082099003|18002099003|261026140227099003|261102123227099003|261102130727099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RgN1/tfFm3j8kfhspQyCcNni/Jw9VFbUkNwB0CAVI3QgzG2X8IkWPvUelhNMcm8WlgyfpR2fChHNOJluMOEqH1RbzK0BT97XnfjfBKUILHyELicY2pbBQFYcpJO0FibHo4wQTiO/BJAG1Uf/AUHMtzLDw3KiD1pm+GYf0bdOcpjqQIZDH0u0VFwITEcqxmH34xRMRIW74oiJ/3P9W1s3AEzPDqHkqeqYcBtkZ2ENGi89NecVUPG4UtpnGllKHENo8LkHmPm7wjq0FYptlBTBXCMUELpj5ppYu+gE5iWtuGojK2GiD/x8X7hpxpisC3HR+DH2ju/YjTi9i+TEy5wZw6cXWCnpm5x63nt+Rj601xC47ipwjFWqBnxjvTbkhX8UZePUg2BezsEUsCnRn4B4wn6dhwr/ALa+vE0FQVvRymbqeoFhTS7lJkhL5OxXAlhYPWPVAWE38QeMUvRi8uIYrjhnGUxhC5TBjhBSRn0r78MYM9JQ8dvP7O06LqxifIimnPxAb4vEGGEoivf8RWI0f+xkqvVJgThh95l4QNKQOzHEYaJnuVrtvx1yoNfBngCjuwmkopxQHDqDRv6LShvsivloUl0teOIU4ILfIFAKeimBR6Oh2NBrMdjfdePj91HGIJQnGUxDelt5ixbj5YVFmoLcwTEffsYlu5Un9CnmEcEdi6DS7LAZpl4J8t/8R2I7SCEiZ+Oq1RLD8hYoI9fmcA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(261026121527099003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261102130727099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	B+jMfC7Vvt7+piHZN+JpNKcqwAI9AYj+Mtl5xQqpsozrTyN9aPVLTGI3j8pAeQzOjkQSr5as+Mqizxkjk9VIP2mtuEASqcAcZ38U4TC2Nt8cgrsFm9PZ+WdhvVMLX8/Qljp8AuD1oBo8k+W09GT237mIooCd1mBZL+Mjvo5pt7C7CC5j6cSwklpYEE/h3ZvX5/g+USFHmwKAQ75Q7rbmaPAoyG9+KmNUyDzIzJHZEPbPjtB88KZyOr4ag0ZgXN7fIr49Zt61neZcIf1XknuO1/ZWx+PIjieImAFRy8jnEEg7GDe9mszsHbJl0uPTKZQFJXW0aKxmIDqS7yIsaOkhE5BA6QuRXBYfS1P4cSgaU1lYSk4zgqkbbbdalH8QdcMyfNqpr0DR5qlrhC7swZ0vWw7D3Hxje9nf/8n9fYD5mF7Ye5rAXZfCMIv8SWKQKDY0
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:59:18.4885
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f75d4914-dff9-42a3-f134-08df5abbfe81
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B5.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7324

Pass the USB role to the generic PHYs through phy_set_mode_ext(), so
role-aware PHYs can update their state on each role-switch event,
including USB_ROLE_NONE when the controller mode itself does not change.

When the glue sets role_aware_phy:
- pass the USB role as submode, including on native OTG role changes,
- set the PHYs to host mode before dwc3_host_init(), as xHCI no longer
  does it (role_aware_phy implies skip_phy_init),
- repeat the PHY mode update on role changes that keep the same mode,
- keep requested_role in sync with the requested mode,
- use dwc3_set_role() for the configured host/device default, the
  initial extcon state and debugfs host/device writes, so the PHYs
  never get a stale or unset role.
Other platforms keep a 0 submode (as with phy_set_mode()), the existing
dwc3_set_mode() calls and glue notifications.
Set role_aware_phy for stm32mp25.

Aim is to support role-switch for stm32mp25, to properly enable/disable
pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.

Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v5:
- Enable role_aware_phy for stm32mp25 with a fixup_properties() hook,
  since glue drivers no longer provide a dwc3_properties value.
- Set role-aware PHYs to host mode before dwc3_host_init(), on role
  switch and native OTG paths, as xHCI no longer sets the PHY mode.

Changes in v3:
- The patch depends on STM32MP2 dwc3-generic-plat glue series
- Run the PHY mode update on same-mode role changes only when the glue
  sets the new role_aware_phy property (added by the previous patch).
  role_aware_phy implies skip_phy_init, so xHCI's usb_add_hcd() no
  longer resets the role to USB_ROLE_NONE (Sashiko).
- Enable role_aware_phy for stm32mp25 in dwc3-generic-plat
- For role_aware_phy, keep requested_role in sync with the requested
  mode, so a superseded role is not passed to the PHYs (Sashiko).
- For role_aware_phy, use dwc3_set_role() for the initial extcon
  state (Sashiko).
- Use dwc3_set_role() for the default role and debugfs host/device
  writes only for role_aware_phy, so other platforms keep the
  existing dwc3_set_mode() calls and glue notifications.
- Pass USB_ROLE_HOST/USB_ROLE_DEVICE to the PHYs on native OTG role
  changes in dwc3_otg_update() (Sashiko).
- Pass the USB role as submode only for role_aware_phy, other platforms
  keep a 0 submode as before.
- Pass the role through the new dwc3_phy_set_mode() helper rather than
  open-coding the PHY loops (Sashiko).

Changes in v2:
- Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
  glue of role changes from the mode switch work"
- Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
  similar implementation exist now, e.g. requested_role variable and
  dwc3_set_role().
- Handle the debugfs host/device roles
---
 drivers/usb/dwc3/core.c              | 50 +++++++++++++++++++++++++++---------
 drivers/usb/dwc3/debugfs.c           | 17 +++++++-----
 drivers/usb/dwc3/drd.c               | 35 ++++++++++++++++++++-----
 drivers/usb/dwc3/dwc3-generic-plat.c |  7 +++++
 4 files changed, 84 insertions(+), 25 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index d2171cc15fdf..89557ebd102e 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -188,20 +188,25 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
 }
 EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
 
-static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
+static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode,
+			      enum usb_role role)
 {
 	int i;
 
+	/* Only role-aware PHYs get the USB role, others keep a 0 submode */
+	if (!dwc->role_aware_phy)
+		role = USB_ROLE_NONE;
+
 	if (mode == PHY_MODE_USB_DEVICE) {
-		phy_set_mode(dwc->usb2_generic_phy[0], mode);
-		phy_set_mode(dwc->usb3_generic_phy[0], mode);
+		phy_set_mode_ext(dwc->usb2_generic_phy[0], mode, role);
+		phy_set_mode_ext(dwc->usb3_generic_phy[0], mode, role);
 		return;
 	}
 
 	for (i = 0; i < dwc->num_usb2_ports; i++)
-		phy_set_mode(dwc->usb2_generic_phy[i], mode);
+		phy_set_mode_ext(dwc->usb2_generic_phy[i], mode, role);
 	for (i = 0; i < dwc->num_usb3_ports; i++)
-		phy_set_mode(dwc->usb3_generic_phy[i], mode);
+		phy_set_mode_ext(dwc->usb3_generic_phy[i], mode, role);
 }
 
 static void __dwc3_set_mode(struct work_struct *work)
@@ -233,8 +238,20 @@ static void __dwc3_set_mode(struct work_struct *work)
 	if (!desired_dr_role)
 		goto out;
 
-	if (desired_dr_role == dwc->current_dr_role)
+	if (desired_dr_role == dwc->current_dr_role) {
+		if (!dwc->role_aware_phy)
+			goto out;
+
+		/*
+		 * Update role-aware PHYs state on each role-switch event, including USB_ROLE_NONE
+		 * when the controller mode itself does not change.
+		 */
+		if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
+		else if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE)
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
 		goto out;
+	}
 
 	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
 		goto out;
@@ -290,6 +307,10 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 	switch (desired_dr_role) {
 	case DWC3_GCTL_PRTCAP_HOST:
+		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
+		if (dwc->role_aware_phy)
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
+
 		ret = dwc3_host_init(dwc);
 		if (ret) {
 			dev_err(dwc->dev, "failed to initialize host\n");
@@ -297,7 +318,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 			if (dwc->usb2_phy)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 
-			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
+			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
 
 			if (dwc->dis_split_quirk) {
 				reg = dwc3_readl(dwc, DWC3_GUCTL3);
@@ -313,7 +334,7 @@ static void __dwc3_set_mode(struct work_struct *work)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -342,9 +363,14 @@ static void __dwc3_queue_mode(struct dwc3 *dwc, u32 mode, enum usb_role role,
 
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->desired_dr_role = mode;
-	if (notify_glue) {
+	/*
+	 * Role-aware PHYs get requested_role as submode: keep it in sync with
+	 * the mode, so a superseded role is neither passed to the PHYs, nor
+	 * to the glue.
+	 */
+	if (notify_glue || dwc->role_aware_phy) {
 		dwc->requested_role = role;
-		dwc->requested_role_pending = true;
+		dwc->requested_role_pending = notify_glue;
 	}
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
@@ -1688,7 +1714,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
 
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -1700,7 +1726,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
 
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, true);
-		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
+		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, USB_ROLE_HOST);
 
 		ret = dwc3_host_init(dwc);
 		if (ret)
diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
index 01ebd73198e0..e66d3f9c4ccc 100644
--- a/drivers/usb/dwc3/debugfs.c
+++ b/drivers/usb/dwc3/debugfs.c
@@ -432,6 +432,7 @@ static ssize_t dwc3_mode_write(struct file *file,
 	struct seq_file		*s = file->private_data;
 	struct dwc3		*dwc = s->private;
 	u32			mode = 0;
+	enum usb_role		role = USB_ROLE_NONE;
 	char			buf[32];
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
@@ -440,16 +441,20 @@ static ssize_t dwc3_mode_write(struct file *file,
 	if (dwc->dr_mode != USB_DR_MODE_OTG)
 		return count;
 
-	if (!strncmp(buf, "host", 4))
+	if (!strncmp(buf, "host", 4)) {
 		mode = DWC3_GCTL_PRTCAP_HOST;
-
-	if (!strncmp(buf, "device", 6))
+		role = USB_ROLE_HOST;
+	} else if (!strncmp(buf, "device", 6)) {
 		mode = DWC3_GCTL_PRTCAP_DEVICE;
-
-	if (!strncmp(buf, "otg", 3))
+		role = USB_ROLE_DEVICE;
+	} else if (!strncmp(buf, "otg", 3)) {
 		mode = DWC3_GCTL_PRTCAP_OTG;
+	}
 
-	dwc3_set_mode(dwc, mode);
+	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	return count;
 }
diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index 55036466ec7a..25a35cd34b3a 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -382,6 +382,12 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 		dwc3_otg_host_init(dwc);
 		spin_unlock_irqrestore(&dwc->lock, flags);
 		dwc3_pre_set_role(dwc, USB_ROLE_HOST);
+		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
+		if (dwc->role_aware_phy) {
+			for (i = 0; i < dwc->num_usb2_ports; i++)
+				phy_set_mode_ext(dwc->usb2_generic_phy[i],
+						 PHY_MODE_USB_HOST, USB_ROLE_HOST);
+		}
 		ret = dwc3_host_init(dwc);
 		if (ret) {
 			dev_err(dwc->dev, "failed to initialize host\n");
@@ -390,8 +396,10 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 				otg_set_vbus(dwc->usb2_phy->otg, true);
 			for (i = 0; i < dwc->num_usb2_ports; i++) {
 				if (dwc->usb2_generic_phy[i]) {
-					phy_set_mode(dwc->usb2_generic_phy[i],
-						     PHY_MODE_USB_HOST);
+					phy_set_mode_ext(dwc->usb2_generic_phy[i],
+							 PHY_MODE_USB_HOST,
+							 dwc->role_aware_phy ?
+							 USB_ROLE_HOST : USB_ROLE_NONE);
 				}
 			}
 		}
@@ -406,7 +414,9 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 		if (dwc->usb2_phy)
 			otg_set_vbus(dwc->usb2_phy->otg, false);
 		if (dwc->usb2_generic_phy[0])
-			phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
+			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
+					 dwc->role_aware_phy ?
+					 USB_ROLE_DEVICE : USB_ROLE_NONE);
 		dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
 		ret = dwc3_gadget_init(dwc);
 		if (ret)
@@ -420,14 +430,17 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
 static void dwc3_drd_update(struct dwc3 *dwc)
 {
 	int id;
+	u32 mode;
 
 	if (dwc->edev) {
 		id = extcon_get_state(dwc->edev, EXTCON_USB_HOST);
 		if (id < 0)
 			id = 0;
-		dwc3_set_mode(dwc, id ?
-			      DWC3_GCTL_PRTCAP_HOST :
-			      DWC3_GCTL_PRTCAP_DEVICE);
+		mode = id ? DWC3_GCTL_PRTCAP_HOST : DWC3_GCTL_PRTCAP_DEVICE;
+		if (dwc->role_aware_phy)
+			dwc3_set_role(dwc, mode, id ? USB_ROLE_HOST : USB_ROLE_DEVICE);
+		else
+			dwc3_set_mode(dwc, mode);
 	}
 }
 
@@ -503,15 +516,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 {
 	struct usb_role_switch_desc dwc3_role_switch = {NULL};
 	u32 mode;
+	enum usb_role role = USB_ROLE_NONE;
 
 	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
 	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
 		mode = DWC3_GCTL_PRTCAP_HOST;
+		role = USB_ROLE_HOST;
 	} else {
+		if (dwc->role_switch_default_mode == USB_DR_MODE_PERIPHERAL)
+			role = USB_ROLE_DEVICE;
 		dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
 		mode = DWC3_GCTL_PRTCAP_DEVICE;
 	}
-	dwc3_set_mode(dwc, mode);
+
+	if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
+		dwc3_set_mode(dwc, mode);
+	else
+		dwc3_set_role(dwc, mode, role);
 
 	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
 	dwc3_role_switch.set = dwc3_usb_role_switch_set;
diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 506e20874278..2ae4df13f881 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -275,8 +275,15 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
 	.init = dwc3_eic7700_init,
 };
 
+static void dwc3_stm32mp25_fixup_properties(struct dwc3 *dwc,
+					    struct dwc3_properties *props)
+{
+	props->role_aware_phy = true; /* Implies skip_phy_init */
+}
+
 static const struct dwc3_generic_config stm32mp25_dwc3 =  {
 	.init = dwc3_stm32mp25_init,
+	.fixup_properties = dwc3_stm32mp25_fixup_properties,
 };
 
 static const struct of_device_id dwc3_generic_of_match[] = {

-- 
2.43.0

