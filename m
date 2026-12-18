Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591939;
	b=Db0ofENzYKfvRguyKhZL6jkXkssSKmNQucc4nFuorEhYo+Q4nvrDqVT1dr8KgaVMZC8o
	 4Z9RtJUZ+YCFClg7biUZLCQRN0FL5JtAgU4l3TEkCdOSEpNWQOAeAps7swxcBREpLTYrP
	 bxEiWrS2nd8C46knLS8Zf2eyjiJ7MVp4pzDa4W1fvWRn5m2uHq1zZV0gx2cYdH9xy+69n
	 Mo2TIqt5P6jzecgmd0DhgVhfemMgM7GNWcYmHSSNF2uSTia5oT5Wl1N95QC/BXUBpyzla
	 xjEZnpxz5EuN55UfYSeXMH86ZnfnXU9pZmj7J9G+c1zLIsG8ytkp0tLZhrbT3feaYnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591939;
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
	bh=v57jVczYenqDaw4HS9LWcLVGUDO82cFlSBA+PSmqrZc=;
	b=wKKEJVzZUXu6BRzHZDSTHa81Qcer4WLFNJBrg9ZmjOzNTEzUZY6YTllpdK3ge3i/d8uy
	 SUMBpMa7/d+nzuc1rxtwEuulYhUoDrnyrowSQGWH7gWE7g49OVfGE7046UymWZP9yLxA9
	 zm0et8GPl4xGgwYi606Bs+8CgYCuqFHwNPYHeJ97+kx1sgSpjHDE8muzY3MRXwnTNgq7l
	 YJBrtPOy70ozCHv7WedGJG4VRCEXlfTjz4yoLXErDUwCIGIoik1h86JBrZS9tHNirxHAs
	 ogl+kVJMj7ISw9rW2hfEWAmHi2Ga9a5xQrOsp47E1HT9Y48mxgoMDroC/+QZMWlfvGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lDPnDp34;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.38
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011038.outbound.protection.outlook.com [52.101.70.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897FC606A680;
	Fri, 18 Dec 2026 11:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897FC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lDPnDp34
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WyTcn60hPJZ268HXoiMQSuhnAohc9WtgOAxYF699ARYwDGsF2rW/X3DDGbGQ69xqA/zCeXs1OXCbVV4PEECW+0MGmfneq5zM5AJNJBBUj23blElJusqthmTGpGjqeUgpUX186WY0bHQ1kyJsQRMioAP9kcPNHXXMO5EYx3Bh0IB3bzPfvAcrT5kjMR4jGZ/q4qIza3MWhBOmOXwQDxNOx0Nj8l4o5a77lcy9yw2QF3neT7s7uN1EU6FIzlgCFL8rSp/Wwu7ZsQyvkJ9shrlepRDDiFnGWDKkXJPR16vysuvaX6EjTTcVMc0Vm8ayCkfMksugEhDwunNVSyNhdAnLMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v57jVczYenqDaw4HS9LWcLVGUDO82cFlSBA+PSmqrZc=;
 b=fzYxGxX4wUBw3azmbeCWCmFsVHQ7rGYP0q7pP83ChRGQE+yW4EV8+PFFqYlLBga1XdyF0sJ3dZ+A2DI1Sr//XmEB0Yqwk86WTXNKkKWfjB6ihq9nBswvdVrmqT2+8awoP13pBFoirQiGLaXEPBSvv15sZlmYkAPGEOCAKqVow2eXm9GvDSClQHXNA8LiSXFXaNRLQ02Xz90EiwOENdWICbGcY4It2X1qimEjHBCtI9LS2tfEzUcVTaViLqmzqOp1gRUkItiFoR33znrLPeU8hHpmkaT4EgsfwHJbHJOc8hGvEYF6HwCkPOeAKd+czKEoTCl40URPBzD6jkwiKJrr8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v57jVczYenqDaw4HS9LWcLVGUDO82cFlSBA+PSmqrZc=;
 b=lDPnDp34NsIUy9F3BuLlE8HtkcY1WDjL6mofKz6Au/BLU6NV5EBX4I3qL8572ou8fe2KoVa6DO+cKt/Zb+ltEZ29aw2zNdtux9RcbsN5VpRBqXzuy1KJYt1JiydXzu/YUgHQ5zE6np5XDio3SIgLaZSqOaNB7YRm58XQaOMEd/2iWySZSEOkx9EOp4jTOOP/L6Yhy01gXIolPNkYFB+p/OToUc7efd1Ht5Wbwzu10m8iuKiEd+5vCWyGOU2Uzk0ulrlf8Qy2PzIkFeXkf7ECwv7PBbYgUpNsAjdQZ0T0mujXChVfS9I0NBjzDEMFiwrMXqr1Tdlmg7+LCaKR+1W4fA==
Received: from AS4P195CA0003.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:5e2::9)
 by DU0PR10MB7144.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:44c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Fri, 18 Dec
 2026 11:05:33 +0000
Received: from AMS1EPF00000092.eurprd05.prod.outlook.com
 (2603:10a6:20b:5e2:cafe::57) by AS4P195CA0003.outlook.office365.com
 (2603:10a6:20b:5e2::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:05:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000092.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:05:33 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:07:08 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 12:05:32 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Fri, 18 Dec 2026 12:05:29 +0100
Subject: [PATCH v9 14/14] usb: dwc2: drop redundant ll_hw_enabled checks in
 suspend/resume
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
Message-ID: <20261218-dwc2-low-power-fixes-stm32-v9-14-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Douglas Anderson <dianders@chromium.org>,
	Stefan Wahren <wahrenst@gmx.net>, Artur Petrosyan
	<Arthur.Petrosyan@synopsys.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Jisheng Zhang <jszhang@kernel.org>, Felipe Balbi <balbi@kernel.org>
CC: <linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000092:EE_|DU0PR10MB7144:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f16df8e-b6db-4cda-3860-08df5cf6d649
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|7416014|56012099006|11063799006|6133799003|18002099003|22082099003|261022075727099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aa/rfsM4ItzBO5nSbBCuerVpoeEsk+blp5gwfzZoztPDz7WvA7Bg8VvqlWkQ/feeGsdO+KDH3m/hGARlYLdqm7cdgW6QfySTv7qo6GgdY0p+kI8ttb+IQzRD7PsNl4wN5q2aqv/tWafcrrvK1mYwGf7eWwtKImu43SD/3GcWrT0qkaaxhw4o6fUq8Ca3oQJgYpU+0Wm2KmG8If2yyjzCkg5IS0T3ExJZLTiq0gehEUjPX7GwYB6AjWkj9Xf/oIS5fxIcgpxTrV50BYj79TBBf5FLsY9cYgyIKvtt4DWJ3aM0j7vceKlhor0CV1x27SRor8eqq3VRbIk+v0lNgPGbvFyHc4tv4ae6XFM27oylR9PKBVeZl60accdaPViKtny40VpUkKHVxNsOyx2AyhnukVf3GJx5nYGJjPfZfae3JSede/6Dd8zWnlG1NPYCXeWxaemOZXaKdvLaCzWUK1ddUzOH7y5zD8RqsyMgrj4CbVd6dCmoS7AQDG3EbOa9aswFTfQUynTW+ydl/TXn5yKOcnhW5sBcqX/RN/146pBEC5bPYElnPNLCLP17ggULwOFnX1AdQ/V43t6V3TKsTv4/dNO7nSmg/vIiDwacrK+0tI3Zrf2zmIs+KWheX70WSUHBe9xILPXn2WTt9ggIRIkHLqf/EahffGUubA0zeMw12V8QpTqRvOx5rG31ZIVeHthTBnt3Xnkc1U0YjTSGPxn0Zw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(7416014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0SU9bBFldjJ25APAzOcxUOhfDhSsi58u+gGDq5et8CMjFxWeZR/0B0yT5IDZ/7MaKIBVzLwK3BWLcTTTMPMObrCW1RsgrXBuMOlZ/6XSKNRWvMAdn/hC+cpoGaVZD2SoPrbkbL2bUdiuLAgbhKWuReInWkkRNaIKTSDWEDtct5wrGpKt87E+OqIRDa3SedZvubb0bj9P9mvnSC/ShYf3V4Sd0iSHmszgOEAE72GFWrcip/KbuNAf/XX5vmVjLGPQRwpf7I9HY+y+fQ1HwHhhwnXkjPduMhSSdJ4WJNXgjBkP1mS4wOmaYHDMRM7DbEgqkEsIIdKOYgaEb9OdhW0vjo+Ni3Qr791j8IGGiPMV6fZ+mVkI7yORYe2fKrGxHSCvQPZJWNp6x82DWGMy+xbuMRKS6kIJS3rXgXKBKClboHqbCEI8cAjL71gCPSHVpbT/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:33.5791
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f16df8e-b6db-4cda-3860-08df5cf6d649
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000092.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7144

Since commit 2b94b054ac49 ("usb: dwc2: fix hang during suspend if set as
peripheral"), dwc2_suspend() and dwc2_resume() return early when
ll_hw_enabled is false. The later ll_hw_enabled checks in both functions
are therefore always true. Remove them.

No functional change.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
 drivers/usb/dwc2/platform.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index d66d0da4a093..60653c0755de 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -808,8 +808,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 
 	enable_irq(dwc2->irq);
 
-	if (dwc2->ll_hw_enabled &&
-	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
+	if (is_device_mode || dwc2_host_can_poweroff_phy(dwc2)) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
 		dwc2->phy_off_for_suspend = true;
 	}
@@ -826,7 +825,7 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	if (!dwc2->ll_hw_enabled)
 		return 0;
 
-	if (dwc2->phy_off_for_suspend && dwc2->ll_hw_enabled) {
+	if (dwc2->phy_off_for_suspend) {
 		ret = __dwc2_lowlevel_hw_enable(dwc2);
 		if (ret)
 			return ret;

-- 
2.43.0

