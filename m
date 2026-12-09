Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830169;
	b=zGfuVBy1mTYG2gg4he70vj2TTEzE72ISnoDLSVj9SDkyhD+z2fK6SCQfw75rnvp280pw
	 jBcqW9GRUZsFLcZs87G89VKoHXrrDWDIS3qSbw1EArsdtXre+1sshZuHLRWAWG8/Hskfo
	 oM4ySpMP0Chx7fV60+WwSHA3+ywzfyboH3MAMGLYulJIKNCGIM6gIuC2jM6SrYHPfG1Hg
	 fAoU/NxMNyA4Y28ErzwLMOKmvY5x+lofdTSjPD+MTvq/ZzC++5itZydrklW9qFZwdkWP2
	 tLsDBJW9Y2whjZwUxRqebHptRGg2DyoL5onbD2pdU5TMO/f3TOymrLjemtlb7PccZhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830169;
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
	bh=nS/oM5ZZ7vIN1Q82bFyt/TMw7RdylApVPf8g+dFVCXc=;
	b=Ib2u4Yi3uLKWyZrTSrOceZoy5S6N+cz4/zoQlOaQoguyQCMBlKEjgYnd2xyxNq/X2tF2
	 h9VMirHX/ZlU+3FgSj6x3u5NXSPKScBENVBGDjGIZ+4ZGbu0oJnSBRE8E5/h3v1DL/vzj
	 nV5LucjwDjtlA6PdD1XKboPjhTRhqNyA884fgWyFa53Jczm59BVnSVcHI1LLeDDaQj6qg
	 MhaQaMe85vqo+AGr9uRH8IKO6IvjxXwdzplSzrRnQXfmY/L1srMnOVhurVG8gW5OPQAWP
	 43hASma8R278hSWYCJOHtgcVPMQynfOhU4r4IGVB0a6IblRIvm5MI0lHPWfChA2/sNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oeqFIgvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.17
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013017.outbound.protection.outlook.com [52.101.72.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781DE606A687;
	Wed,  9 Dec 2026 15:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781DE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=oeqFIgvx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fJUGqhLz9y9UFQRsc3gZ6CjGpGd8qlemvGsqqrmREJ0zrSb/nrnDr90JQ3P85QBjdBMyWoYpjG2l8m93H6Keb+lWcIISA1E+UptDKdwaYyFLfAfkhL/OhML3c1vMuOtZJRSVZ/oQB35nDZeYZU2ajeftqaMSQqAuHU+IfF8SCCOI/NPFk85OS+wT/4q5V8RtWV64aiM6KBMoOonL+EvS0hLBwjp7GxwuXJJEtXXy+GROOmzFfVS9y5iE9akZljDJr7oZfusUJJrpXuVZKryGD18PJeEPGt9lteJkQn3rBIxmWt4tWCIxY2H2LA6kpHfUt6cAu5UPY9VweAce5bX3Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nS/oM5ZZ7vIN1Q82bFyt/TMw7RdylApVPf8g+dFVCXc=;
 b=Bh5hxNBl6MsSqmmjitRwt/HW4UVm8QuiyJyITylf1TFGnEK+VPbl8dtqcEdZveaY1t32f2hKaTjK+NNday/CGSEcrdJ0y8WBcqAswSv2eQgGgJNqZG3/SuvR1mfNOLn+X2/QvlZAQxFNJYUY39CdjP/gwvxSY22KjuBMyasTFVkjMk7vZ9ozuVV2Rz0AAAG0gg7+6KRh4X6NZQi0XbbjYrY6gHNXhZjqWcQexEskyJ4isbQixf2M6X+nuwXDYUEiU9wMQR1u9s+dD8qElRseAWtJCU6HEQNUUnuyInudGnd4/b4VIASFjOjGR1cA20aUzw/yR5s5JvJHbtwCYathkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nS/oM5ZZ7vIN1Q82bFyt/TMw7RdylApVPf8g+dFVCXc=;
 b=oeqFIgvxZoEQmMXtGf542zsKnLkTP1M4Ecv6hc3xLxxoqcayVHjepiNSEdSZob2XQftyupN39zru8mjM0UyTBdWQtrv7eSErq8ByW5+UpVwZaXsK+MOX9+O/vAk9z7jm51o+SvXVn6l59ahSoyooQDh1e/ebyeZeAFuNHgOArrD5R9dIwUJ4X8VFFnDqABRHJHqBeMiMdG0MyJA5U+GFjFzkk9Up/019XRBiLypOiNZ4sIvOV+6YGTA+NkhBP6yZznN/Jcy21OwvqqDWyjd9sXl7eUg9WHvrx2wE8gB4ker3DEnRlSJECjUeAHHv5j3R+n0mY/ccB89ChQ7VaSPmxw==
Received: from DUZPR01CA0279.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::28) by AM0PR10MB3236.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:184::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 15:29:25 +0000
Received: from DU2PEPF00028D00.eurprd03.prod.outlook.com
 (2603:10a6:10:4b9:cafe::28) by DUZPR01CA0279.outlook.office365.com
 (2603:10a6:10:4b9::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DU2PEPF00028D00.mail.protection.outlook.com (10.167.242.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:45 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:21 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:27:09 +0100
Subject: [PATCH v8 14/14] usb: dwc2: drop redundant ll_hw_enabled checks in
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-14-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D00:EE_|AM0PR10MB3236:EE_
X-MS-Office365-Filtering-Correlation-Id: 36aa5e5c-28b0-4455-dd24-08df560934d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|22082099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003|18002099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	0FP3Srd8cbCK05phQaB74HOBHJoqwhoL5W2FTNA0lswdmzwo9oe/GqlubxnQ3muwjucFQJu4jaeqOgwXku0i4QiSkAHtn17WLcVvHf3OQKDw/GxvNPES2Zk2E2oVKwIs6Wo/ljWOZwgtMtg54FOuuostVWTEpjRE5fuFfhlKHLcZrDwP2i6m81TG/3YWhrf1fAWXJOXGfKYezMCK22hJKJukya+Ow2I3Frpv9Znbo/8crSLNVFA9sA/s8PPf6v1aqvtfVJW6EtrNYrX1p63ejbEXdN3unHoMwNDVlonZ1hMxcPMWUXThWgjHHSscJU1yZzVluS5VMEkJye6JGlhe9oyNfDx0tsY3bha1hKrAMShov+rvQZq14SmHbntSEetIPRYGkpwnVH0EvsANcN+qPpoHw2Xef6AoxhaIXQA0V4WNzbU0NBD66iM9Ee0YdrbZhCmQLGRctIs5qHLpDdCJFQ4w9ihNo0TV/aE7+H88S6N5ORg67PjYtUZjWrPJ0wweClGGJ6QYCQv7OX4h+zAGYFm7pxGkTrhuaKVDk0JXWFg0nmhgnjuzBNjrJ90YVN3Sf+jbG+8DZ01w08CwL+UY7D1pICyPNoaEwAgc4gd7eWd2CLZwQN7qUAMD31ljm7PPMbJEdIl7hKdf8wCLuIY1aaPrpJKDJpQQ51RTyIHyGZirwFeli2/YVhyAFY8hSuLKzSnfReT1h5pOkCjN90TX9Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(18002099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7geThIj5qV7anullxfi2YnZzOxoa7rueVhaV64mmPVvFPQwviFf5UbQ6cuMRpC1nrSbCV+geuZngH7I9f+fx9Xl/0yMw35SMSZUfsujWl0VN9WNOzUSvRTI3lFiDMqGpxEYLv3rorkOOSdpGS0yAMw+6C0LzUOYgD+1mKeEdFsKXzmC+IgfTg7Y7BUAzyZDQblSjlnEWP1t9GVgOPvWfxao+TPLSwtcyO5sQfG+VLNiPbnUfJloMt0sP4Ez5yMDUWwWAnIJ2EcV5GJ8NOLIvkyuNexsYBf38tYbTp1NEcNdKqX+wXz/MIfbAF753pzZyxVqjJevNv19W2rAcGRfAgMAVjStZI4xaPac65hJ8aSUtzRR242HoeRJY+I/4t5UEaneGlcK/13SR/QkC10NSxtNCQh8ngl0UTHdLvqvjIeqHPpsBo8LwTubwvJwCYPdb
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:24.9781
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36aa5e5c-28b0-4455-dd24-08df560934d4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3236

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
index e919adb03ee7..74dfae382f0b 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -785,8 +785,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 
 	dwc2_drd_suspend(dwc2);
 
-	if (dwc2->ll_hw_enabled &&
-	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
+	if (is_device_mode || dwc2_host_can_poweroff_phy(dwc2)) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
 		dwc2->phy_off_for_suspend = true;
 	}
@@ -803,7 +802,7 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	if (!dwc2->ll_hw_enabled)
 		return 0;
 
-	if (dwc2->phy_off_for_suspend && dwc2->ll_hw_enabled) {
+	if (dwc2->phy_off_for_suspend) {
 		ret = __dwc2_lowlevel_hw_enable(dwc2);
 		if (ret)
 			return ret;

-- 
2.43.0

