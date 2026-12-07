Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640641;
	b=bTyeEA4Ve6eYqI5AOt6ecgDmkDwEeBgpfK8se4H+PP/nz31asuNpgLujE8qGQMtShAy3
	 qd9MhO5d5sH8WkHePcrb/etLjha/P/Wp5EOFSQoP11DUgYmIKW15vVw9NdTOdFx4Wc/ky
	 Twalbtn9HZ/rW5wpUfWHB+owIka8TdCVzhZjsQ/R7NvAb3IhPrGxXDLP+7Hpqv8m3e5+F
	 /aY+jFTuoaRI53sdOF+uJhuvP09YlvTFqp9f7LYuSbc+lwL0/9kn6rK+ha+1YIAbisZ23
	 Co2B9cT/smmngF5x5e0Jav+7KNBFkhP2UyPTzrJToWXECsI46khsvDAUX7ar9tzYq3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640641;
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
	bh=PV70Yczn/ND4I8VeU7rslCQbHge9kqWlc41Cx7Z9Bcs=;
	b=cUt1Fh2V9AFX1HuzTTavDJ0xnsFnDN8bUX+R6oYvYIS5Mk0FyLmeaNjOQd033UR/HeCO
	 Iiv9k5Mc4IVowEIFBLLD74laBo8N1QCnOLPvoeAThscjFUf0pw4aFVTh+KDw5YmxpOtPp
	 /z9bViycjbS8L5lhs/AFTNFywplgJZ92KdbwYD6eUcYIG3QWW3Hs0PZ0SRDOhWbnVHocu
	 VbxCefkw+T9nxneIWS1iwGaDQ9M5pK+ctR2m83uCR/DlnvW8a/EL6j3NxSd53iWlgdiau
	 h32/pApkYZg8AF+2hR290o2ishCJqYhD/vlSXvNSDDoI265t2n6Wa+lglkkMF55V9xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=J9B7pQju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.28
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013028.outbound.protection.outlook.com [40.107.159.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BBC606A332;
	Mon,  7 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BBC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=J9B7pQju
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qGyfrHQU5VmoiJ/ErWQ3d45KpbDLBvY8SnGNQ/oo9c8d4WLCORl1KFE8hrNUqYCPz+H6DdiXQVfeqdUx/er9Nf5YnDhxJGIQ6Tqq9Fpw3QFRSv4EVPFEVEpo+rHnLrJzWRtxavJ2Rw7EeheGTnMA06IzImJWPXiVes+R/ksLlSjuSjoYVctL/RLQ7mtFwX5Skj/lRhXAlG0kyNeLhn3b5BtyxfNR5338FHIgGEMDsPG+1qXUIrLPOyPSQLIMa/wKF8H8ut1Lv+zyuW9D3EE2fZdwc5OZ7If2cuGMYepsTaKmRLpLJFCYU8SZyxaNtcsqYBIwX1L0K8v5Cq6YhAxKWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PV70Yczn/ND4I8VeU7rslCQbHge9kqWlc41Cx7Z9Bcs=;
 b=KRXWXcE58DxlE00/SWJF5LwgFcUwvgIhO+qhIGmEEw+G59lDiQcbHmWesUp87ZJgiFDcHrbWlOXzXeXyjhQoWytcVk5NabLgqPRaTpjkr52qHtLDU9VtrnvK8Pim9kYt3tV45j9PVrm6ZGg1x/+MYlEIS1sTueBhKfGkCfzkQqY/f2jjjlpBLKhj6KwZLEDiDX9vJ3E6NEWxAVC2KDO/h4++NOGhW+Dk5BL1Wt0EloOlY4jN7XyXlqts1G+XJtEoeK9xCjKAZcRcSbc0Xva6c50AlBgTSePo3t9f8m9n/VAu6veia+Ym+cEg4JC091Cub205hv8mYzKjuRZ/ZndsvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PV70Yczn/ND4I8VeU7rslCQbHge9kqWlc41Cx7Z9Bcs=;
 b=J9B7pQjuNBz/E+sre63GQT2A+MoNOI5oOXvOsv2MRhehu5ll1dL5RbWQSXwbgjhiYWexC4noSmmXH1UTcSpShu1AKlb8g7VGj6/owIK2siRIvmcvY2pgeP7xXulVRml+22SF7gURyFTEkq8mQTJ5a8gfQXW/XmIWMb8rWPuGwIoVfLmQxCLPCGMwXbEeBe9TBwME3tybtQF4BuJAnAklicoPekjzwauHvqprXL7oOIKBh/QheeugcSR6ct49aXgjGJdMz2Qv0x28fgwxQfQ7YZJ8nzhV9sdlNolXBxCihRZSPRlvgIvy01N/afvOmWRsklEOMhHodz/XlnFUaVCDUg==
Received: from FR4P281CA0175.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:b7::12)
 by AM7PR10MB3336.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:106::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 10:50:37 +0000
Received: from MI3PEPF00008485.eurprd02.prod.outlook.com
 (2603:10a6:d10:b7:cafe::1e) by FR4P281CA0175.outlook.office365.com
 (2603:10a6:d10:b7::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 10:50:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008485.mail.protection.outlook.com (10.167.240.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:38 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:16 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:15 +0100
Subject: [PATCH v7 12/12] usb: dwc2: drop redundant ll_hw_enabled checks in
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
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-12-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008485:EE_|AM7PR10MB3336:EE_
X-MS-Office365-Filtering-Correlation-Id: efe8b862-3b58-48ea-60ef-08df544feda3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|23010399003|1800799024|82310400026|376014|10067099003|261021121427099003|56012099006|261021123027099003|261022075727099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ixkFv0ig14uHWRM2rDukQ6v9sNTZ8J8KcxB4ZxPXc94UIGtNyv6FCeP7lhup5Im0/CjCUiDmOC9ay8zn0PMhCOAntFJyu5uamb58m05Gwh5GfWUkEQZPhX62hZktEdod5+ssI/ayHLD6kQHCb078oOfNf0yiYzVvXHCyGv9TxFYhEGCqHgLbQ9yMaiAgDWhsWm6Ovr+4rLYqIce9tIgx1E97nrLKWQIS8W3w22T9OfnWIFju9yV3qgBfWqYXxwURP4YfCMMXBtFjcLZKWJv8eqtpsSyn08XQdjFate6J1mux+kwyV5StzE+pHWv6ZUP6/LWP0lHrfaFMJUrglNTdkKnjh3CQ/cbvl5PdXLK43qTSwJnpc4VHIf2HEo8xK7jT+c929rptcbdBC5q6qXua6sbTgRRIATuP3BqjH9gQc6UGjA2SV0GsVhYFAY62lzJkLCT8oaqXzXQD2sGs6BaVEb/LGm8SM7aIUi5iMTidxxHRgBTf+DYTrj83qfIg5apDK7YPp6TVXt2gHNItwS2z11DHoMvSHUFv8kVM5mQTXCMOtz32OZM7fQRwHmZ+blxN30BH0NyfN5AawfPFizbzfJeuWP3F65mV5VDTpms+CNk2N1/QxQY238DQU9vcThE1kmeo9SR0/fXi5ILt1NYgNCNV7aJpSLle9Iy+C8bEQMnIkxoE1dd5rK5/Qd9HwjWi+RcS+5iebTWj/bs4f5J+Ag==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(261021121427099003)(56012099006)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BilbZEDnNNWJMnMrIeyfALeUq2W2rr7oT34UND58GeJ4oIAZqwD8V3EKxFSvuuzFaGJ4CVmpC3AAW/gUUdFHk2ZA7DS7n4B+oG2Y1sIr9uFj7Nf4w/5r9qsDWTkq+ii25K+POhC5sXnWiJ6TfKABMHTVz5KdAABEv4WFJuf4BIJiPT95wmpWdDwqc7EQDJZzkIQRNXyBHHVWA2ynrqteFLHH1xpoLcyakiAtvDsBQ4FbIKTJuiRjvztRImXwJT5lvaCjK7TQEmbymoKPGr477rxNA874tOug9A9ZgWH9ouZqL/Gdqcuel3EfLXzz0kXO7u2kmrKcLzlcA4sDV0FXaEcoWo1vJfBgZe/+eot+I9Pa7GaB9KBjI6ru8LQ3pKZPQntl5zI3xnIJp4Bco03jcjzbNARJsdPZF1cw5FqJN5M6JrNmRDtzOFwZRzSR35XW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:37.5579
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: efe8b862-3b58-48ea-60ef-08df544feda3
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008485.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3336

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
index e2b0225a7742..f565bb63e85a 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -772,8 +772,7 @@ static int __maybe_unused dwc2_suspend(struct device *dev)
 
 	dwc2_drd_suspend(dwc2);
 
-	if (dwc2->ll_hw_enabled &&
-	    (is_device_mode || dwc2_host_can_poweroff_phy(dwc2))) {
+	if (is_device_mode || dwc2_host_can_poweroff_phy(dwc2)) {
 		ret = __dwc2_lowlevel_hw_disable(dwc2);
 		dwc2->phy_off_for_suspend = true;
 	}
@@ -790,7 +789,7 @@ static int __maybe_unused dwc2_resume(struct device *dev)
 	if (!dwc2->ll_hw_enabled)
 		return 0;
 
-	if (dwc2->phy_off_for_suspend && dwc2->ll_hw_enabled) {
+	if (dwc2->phy_off_for_suspend) {
 		ret = __dwc2_lowlevel_hw_enable(dwc2);
 		if (ret)
 			return ret;

-- 
2.43.0

