Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913354;
	b=vcPSKB+mRtei7AYW0acUYWq0i9gwq/1VMPysIY1+7YDJ8hpa0+dChajZ0oKNIDs4E+CV
	 DYuWkC/HalcJo9MFezFGqPOvJL/BFeIY5bma8LKKBZAZabU7h1BYYi5MAWDl+G/4W2gt0
	 noNXa1p5e+z3T7r7pMd8mGXato/zQDSO4xxKxNJPzquHLv5caEdTsID23ZT/U3//56h+p
	 Ev/FwiuzSkP3oJPH6UAgbBPv3myUX2KAqXhW2fdJrdi6EDbWfjkdgJ9DQYFrhycPrR+hh
	 FSUWpORRKrxrE24KoF4bk8IQbgNJAnblwR5Q8Kbr2PkGeL0t0p7x0m0VE4+EdDV+59Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913354;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=;
	b=nQ4KJ5mERDC9r91OexOjlFeZ62ydzQZWvZBn9C3uADmJK95onAPWX2hqVhhN6jTcVKUs
	 vc7+DbSxlEj/mOdxFCCDf+usM8rv+Jgv2nQkDJ23ExtnpkZ2tVlvMQavaoG3LBvUq0Ue4
	 M62AkI88z/3UoBmS/2/CFl8ZLlNQoSWMD0IVwV1OPt3y4sdMUk1OwwcABcEXBVFrpdjRF
	 2xKnLdLoIIAyOPE+hq7JVEVl0SEtR6D/SuNSCYDubz833HB5hLVjOB/BuMPbEzQWHHqNA
	 QxDXmVI9jeIpB/tZ937fAsOUGnuwfuV6j4L4ibI3zBUBDE04h88FRLwwglDMNWzbRUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hGHJfLd5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012001.outbound.protection.outlook.com [40.107.200.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA4E606A31D;
	Thu, 10 Dec 2026 14:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hGHJfLd5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=teeT06anUAEy/U62449Q06MLenI2JJuwZgTCQ7+uO7C0uVL4rfMpqKYF5PHE/lpsAKQuAZFr7sd1W9tQT0cN/7Tk6dTxPZbOLGiWmtIm1cz4MfffDQWZVVL1EtIV2xa2RDvFAd+FyE+HDmMBFOdVkfHt5lnIc8xspREQ7XyqhzN3Yyow0olvvPqVIEEtYCwivHTVqUoP0pFrWEVEBotNC+hAU+Xmbtj/dsLQzM6LyMDWc5cr9KkLa1QsypwIr8Fnm5rRB5KvHQtCDGSCd7ESiWPUQR37jQ4+f2TxIZY2pv4TODqD/RB+xC7SroKZ4ygp4EEoWbqL1GFqltgCqw5ASg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=;
 b=C+AeR6XnFKGnkTWgKKex51DjUOmPOdEh+HHTRFBmIFfXT3iRqgIDkxEZgvQKOjtETTrUYfmXRSUkU2DgVIEDRWj5mn6jioUI+pjjAkY5O4NDyPxJY2FIwUSoJY1KDH1OuBg1N+qKm58RdRjNSZGheioHAz531abbt6IbQgt6ngbXraSesSpuHTHgFD+qPDdllmfsZHvM6tFRZIY3CcanaBY7E6Xnl5l/vu4KNi1RiFVNnntOxpoxj1cAOZEOuR5/Q/6u8+cClBfi86P64KcwwhkYC1zFQwbnRi6cDrTlnKGsE8wrNaDY78/6z88VAGmTSdZYaBK9Q2KBPAZhQaBo2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eY8t3osm0Nmz2yO/ex8FjO7AiqKPyJbbLNu/ldL/Ydw=;
 b=hGHJfLd51riFilxgSkm+SDwV3Wwn+GgdL/jv8Ftj1mFLx7tgctziAy2yn4l1KvS5LgxcjZNI9G2J5Gs8iXMlqDm3Jm0qfoqkBt/XXrvyXZL/LJ37DeD8Ufs7tpCXYZcw38JgYKwxKCPziO7PMETN6t6FV6H50JQaAgwRRCZgnEM=
Received: from MW4PR04CA0329.namprd04.prod.outlook.com (2603:10b6:303:82::34)
 by DS0PR12MB7876.namprd12.prod.outlook.com (2603:10b6:8:148::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:35:38 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::33) by MW4PR04CA0329.outlook.office365.com
 (2603:10b6:303:82::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:35:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:35:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:35:28 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:35:28 -0600
From: Michal Simek <michal.simek@amd.com>
To: <linux-kernel@vger.kernel.org>, <monstr@monstr.eu>,
	<michal.simek@amd.com>, <git@amd.com>
CC: Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Rob
 Herring" <robh@kernel.org>, Shyam Pandey <radhey.shyam.pandey@amd.com>, "open
 list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
	<devicetree@vger.kernel.org>, "moderated list:ARM/ZYNQ ARCHITECTURE"
	<linux-arm-kernel@lists.infradead.org>, "open list:USB SUBSYSTEM"
	<linux-usb@vger.kernel.org>
Subject: [PATCH v2 0/3] arm64: zynqmp: dts: Update USB hub description
Date: Thu, 10 Dec 2026 15:35:02 +0100
Message-ID: <cover.1796913299.git.michal.simek@amd.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1000; i=michal.simek@amd.com; h=from:subject:message-id; bh=Mbd2jIv0ggMvQ8fz05UICOb8aC99MXIvSKFfTskBoWA=; b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRL7Zin+XXehfjUuEW1VmscRTW/Tur+/UrPu8uSzentX tG3AUZPOkpZGMQ4GGTFFFmmM+k4rPl2banY8sh8mDmsTCBDGLg4BWAi318yMqzr3ZXol2Gze5Kb 4KYX4nGPLENfS+z+n3PjGMv2wgubJqQxMuxvPRHOGfEo7mdLMKegXML6R2UrVA+fYAxe4GgudOD dP3YA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp; fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|DS0PR12MB7876:EE_
X-MS-Office365-Filtering-Correlation-Id: 864a19ec-d050-4e76-35dc-08df56cadc19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261102123227099003|56012099006|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	An2d5vY63Zuf0TZxojWa7YHiPlht4LlzYpk5/FJyjJqqNUoir3abCRj/6wrIBAPAQZFIMWItDolP0Ba9BRRkLXjXeirrWgK2igbMP6PDnatad0ASFTN3mJzxwUlCf7j0aV9qA142doQArwLS05j6cM5qzKzRngC1Nrq9DO+wLj1Nxm2hdfkZqOsdkqWqb7slIz7tiYUxwQ8kdAt04W+gt+ahuwMHnoB6yV1Nf4OF2HnyoJiMF1o8f/BN9sVuSfvtVR+SRlstf2HxheWDhbhP1q4m58xwJFckag12Mnwh4jSMZ6ZeH9zJCrRqx0IfbSmPK5awg1QDuzcC0a6Pmn9InhTEKYwQG2Ro+BJVU2p7yVhHDgyu0Yfe+sgrZ6JfvB7zF+9Wubsa+wZv06429YHp1BP004j8cqvr5NlztRX4X+UXbJDUVoVVCFA7OsitrdVoQqHNR2zie2AoDqXRWOQXtRhz0oILjLHaoE5TZzgBsyykx3Hr9BVqrQQpSflSDZ0xFCnilBLpnxO2XS8NnDC4+Aaic6TJH7a/XrLTVR7UdJaDPsGyAA2oUCaEKO11TYs71rnNySL5rIwOqbZR2v3hwlNbNiowD1LjKoniQLFA0Du+ZiwHxDPrxChYyCfjY5IuuX6U2p64+dHeBVgjwxIzI780GtD/x7vEjvccNBchkpqbl8E5omxupsNFc81lJ54v8YnmChjBHbLnzFemH+41vw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZJU9kumknLsbAbmdQB7ApCYztNaA7zCa0ieps5/WoUGperAxF9t7ZTbNvoB7tPP8aOLAgOYaHlejUGml7FmPSrPGPCuVWUCPJXDlDYgF3lovHwoAlORqIvIu4f/jChvDYyn414tvk/jCUnUXxblwsc9CpHn0/jPAjRVIT78qwTG9VrSR96mIvxELeFRvOcw5ZjPm49ZLI6qyJRPrkvw2kF/IAGbTWHIw486twvsp7fXKQbaUyTpItIMiyUKlW1aBlu9CtmORxqWQqbp77U6EWte70D3x1xBxIQJDuahGCKrQeRpAl8z5fFqGegRdZkRLWjnUVrNSH885jAvf/uliZzl9tuaEF9fJqkrvj7TlmhLARzCvRjV50Smua/3G/lesWwqM9OC6iRfpgnfLIFFFujbktPXCGS7my6jQKhp0gfohFZwdwn4j5JXoel8PjMRk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:35:38.4907
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 864a19ec-d050-4e76-35dc-08df56cadc19
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7876

Hi,

this series update USB hub description available on Kria SOMs but using
gpio-delay driver as reset provider with also defining power regulators.

Thanks,
Michal

Changes in v2:
- Just define post-init-providers without post-init-providers.yaml
  reference

Michal Simek (2):
  dt-bindings: usb: microchip,usb5744: Allow post-init-providers
  arm64: zynqmp: dts: Wire gpio-delay driver for USB hub reset

Shaikh Mohammed Suhan (1):
  arm64: zynqmp: dts: Add USB hub supply regulators to SOMs

 .../bindings/usb/microchip,usb5744.yaml       |  3 ++
 .../boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso | 34 +++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso | 43 ++++++++++++++++---
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso | 41 ++++++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso | 34 +++++++++++++--
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso | 34 +++++++++++++--
 6 files changed, 171 insertions(+), 18 deletions(-)

---

-- 
2.43.0

