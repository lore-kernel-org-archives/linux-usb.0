Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913354;
	b=hDi3KTpo3l2aZS4lPhXkaJeL5zi3xUYV/z9s6rmwa7GMVGC97WhoLn2UR5b12eLJO+Nc
	 Dv2kS+quoTKn0iIHPq6fJag01FrJEd8i3UOkMzlpFcMcHG4XUS95sAbhP2535pKtXulVc
	 VUsRbjlVkyhV1q8yWyipB8n2DHbUwqw4vPe0KGspIhA6/wQWl67Uw1Ai37wHLEyaPMtEn
	 cHr2B7cWxN+XsfPoZGKMp4QU+hvmtR3SPsM1/bxTGDrbLNxH15I/Bs8zMiNImbstqyLBq
	 bs0S40fSaqvcvG1A6+ctYkBAGVuuLxlPkqJBXugKqrSajbqTLvtKKIqmGgNMvL2NzPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913354;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=V+5SphfRrrkB3bqHdX8M6Y40Flz0zVoAqGA3gKRGSEY=;
	b=WMt47GxQVfBqeQwIDCQZ2VZJUCBZXm+CX5DiDs7WWNykdd2ZmC2QEgqmEc+5P9WwJXYE
	 eockX8/Ra6UJ4b+rao7K+DMIPHVLngolONz/IWcAvO/0C69MX9ZZMElOoHalkmZ2vPPhz
	 yr4/S7oHhIA3q1zklRIHwawiWuVvkt1BK+BBakybgZgz0Qm1wjU4khU42CYWlh0iXlX/Y
	 15Nj6RQdDrUAqucgPUnkMQ9kJAnD4rHbi1ZIrvU5trOUYVzQOgoZIY4Pd0pocIbKaIT4v
	 FB2wy/vdiNQB/bnpiet/GyoTRXyH95I+C7LJJ7nojf1XES/LE8pm7zSDItaqz2NKhoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e0+5x5Ct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012006.outbound.protection.outlook.com [40.107.209.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E050D606A327;
	Thu, 10 Dec 2026 14:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E050D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e0+5x5Ct
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q0oRNtl+YKnhi1F6avYSRUFQq2j6Cyu3zM9+IuAtlVe4rmYPq1JME95CZUAPOzJwhthpfe3KxrS9yX4uBkmwRocWR4I4Vq1uiHJiRzdXvxZNVUPNLGunw62ilbe7nrTKPBqFUumKPfb30kg9/xVNSOVaPH5gMRygGNffKHJ+QU5ujo9FyjFkkwnMxK0Gr0P7FTaegThhhVAldCjvnyn5/10KxUQThTPDHV/Q+3kHNA1En39z1UsSFb0rBpbg4jYNF9Ao9DPnc+kR6Ot2VYttZWUl2lkG2AmKCLw80hdwKQvUxl5+kmlCdYqJYJBAVv7rb3BO9nD2h14xiz7btBC3hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V+5SphfRrrkB3bqHdX8M6Y40Flz0zVoAqGA3gKRGSEY=;
 b=BHUfIBxmLzXcdzRVnwYe9REeY1AQswOqzppxE79sqPSpojx7iLlolDxZeAICjw9xbWtVjGC3HCg8uh6K+cKZ3e4XavfFfS6rK0T0E/Q5lE8LJTQnh0C/R9D/s8Oe7NHy8ltzwdJMM3geO/rg15iSHUoQSpkI8SYUfZEwsgDbz4JNkDyIJ56WvWo2m+fLepsOZJmcKbpNGya1KeqIjmcuGoIGePWSlBBP9DGZPZI07os1iCeinEPFsAfRdPjaKPjRBAX3x5FYxltdvHB81ViB077rMpVVxbTApXpbtebAmORJJ8InnV5jRdhZgDiLozLpbQioR60RPLfeUoeqRJO2qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+5SphfRrrkB3bqHdX8M6Y40Flz0zVoAqGA3gKRGSEY=;
 b=e0+5x5CtRP4nYyo3PXC/RFUrp+t9sQskyZFxhhuThdGRygIZyuq+PUEEkF7qIh/DiK9RluSSGMazBLMd3dvZyFmX1FOI5IWdLFC4rXalCAYpPNJZH3XvziS2W8MQbeFWZXSf40aFYWqFVkrK/kxSGgLwHWe8PRiS8bE8pI041uQ=
Received: from MW4PR04CA0301.namprd04.prod.outlook.com (2603:10b6:303:82::6)
 by IA0PR12MB8301.namprd12.prod.outlook.com (2603:10b6:208:40b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:35:48 +0000
Received: from BY1PEPF0002695A.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::81) by MW4PR04CA0301.outlook.office365.com
 (2603:10b6:303:82::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:35:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695A.mail.protection.outlook.com (10.167.244.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:35:45 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:35:36 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:35:36 -0600
From: Michal Simek <michal.simek@amd.com>
To: <linux-kernel@vger.kernel.org>, <monstr@monstr.eu>,
	<michal.simek@amd.com>, <git@amd.com>
CC: Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Rob
 Herring" <robh@kernel.org>, Shyam Pandey <radhey.shyam.pandey@amd.com>, "open
 list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
	<devicetree@vger.kernel.org>, "open list:USB SUBSYSTEM"
	<linux-usb@vger.kernel.org>
Subject: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: Allow post-init-providers
Date: Thu, 10 Dec 2026 15:35:03 +0100
Message-ID: <b109ae63f0213842b299cf29bbbb56757c6a5aa4.1796913299.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796913299.git.michal.simek@amd.com>
References: <cover.1796913299.git.michal.simek@amd.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=michal.simek@amd.com; h=from:subject:message-id; bh=EDlNzogVoTB0jX3McjEiv1l/Gfwl3dEu1Foge7m0Zn4=; b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRL7Vjuz7Bx1+f9+szlt6s+JEgsF1GdalbEenenrWDC/ 99PH21m6ShlYRDjYJAVU2SZzqTjsObbtaViyyPzYeawMoEMYeDiFICJrL7AyHCt3TPPbnX2n73s 3sUZftO/zpWMfM7GL6vvZzFFeWsqMx8jw+xPHr7CfoLTI6L/JZZ9ZA3U1MzJ1n64/FKs8inNorV GjAA=
X-Developer-Key: i=michal.simek@amd.com; a=openpgp; fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695A:EE_|IA0PR12MB8301:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b7ab466-23dd-4556-622e-08df56cae030
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|6133799003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261009223027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Itkhc8qn/fDUUV5CF6wavZybQX4FgQg0KsxDSxUQ4kMEHro+xQkpbzG+H+F1rVeVveoI0yRkqNPvxcnIqfAJbg96goV5DtXfu69fhWo0YbDMGpKNxkxkjcIyETzwyxzONqyn4nhBGn5jW3gMfbPiEuOMv/UcU55N5+ObGqnoG20TVaU2OWZRx4W6EgfUn9RbzUAyP1zBTvIm0NXwf9155M8y9NiM86ifUDpoh0J8a3vGvEdTCQ1/7fpfgMdcfr4CECj1hzx9nSioLQvxS1RA6ZEjDhZHtW0xgwF2rUkyDx4XqC9oNDp9XRz5NKW62/oGlN3rFXHmlNVXjxMZ5NuPC82K9GCNWUKUMUQOKnMAucrLC2fuaLM2d4LZhwa5qp4Idni9MNL/4zS8G5TVwYhpr9TRNi/dhnJfwETgxDnsuc4u25Axwr2yZR1U7WralhJgndP4JXtBhKpJTb0egvkCDfJwhJgpZv/eRTv+XJxeHt9RdyqpxbVjKiekZPcuwZ9Ga8ahZMQWFowvcLl8OqI0freEa8v4oBzRNuvQqUoaoB/ApLM1mDrtxgyM7RrLroUzjGEVuGo0jymH8lBj1R6ocd/827SXmld6UAfRT02sufOtwxVcJmhkEIRrD0I58cdGIldEnWP5ZHPtBN/tnHZfVIAi2eGbbh53vdonoOeAmWiIaOTZ0pz2oHPVXizXPXleLaxcUqdVXuqPER8RUW2ruQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aTyh6fq972YaIPEBNDjytxBFrH5R9lyt2oLVgrDU0mxGvr44X/2vcTc4E1LxiIF7xj8MLFDnUrGQaO1tnMFaeLkkf0QzkLLxPMspemote/521ajyiODvDdWIxDuG1WTSntkfGgWTpLJLuw65Yj4uL1Mo+i1GpxwqURBPj8aysRwHygV70npGmj0PHZ53IVq1IAUdhdI+kolcBUpYM0iF0hSahYESMxxUBl1IzE0vbmhAruVX6fE74pjmYZdRa4ZeLwvK+KtV4mJY4qPR/aoBe72QgQFiH68Be5Wc893kBUZbvL3Gz3FcNyq9TxdGp7dtlhW33rwOqwaCtH7wTSEnNErFGkEa0o9OBPkze5at+7fSLwq8ImKn8xvYOQCgN84sVZ7dhiYwKvI6f2gSLDMenB3I9ebwwksN/3i00qLLgYxn6WEAvhValfk9fvf6SDUQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:35:45.3234
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b7ab466-23dd-4556-622e-08df56cae030
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8301

The two peer hub nodes share one reset provider. Either peer can
mark that provider as not required for its own initialization.

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

Changes in v2:
- Just define post-init-providers without post-init-providers.yaml
  reference

 Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
index c68c04da3399..f35aee2264dc 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
@@ -52,6 +52,8 @@ properties:
     description:
       phandle of an usb hub connected via i2c bus.
 
+  post-init-providers: true
+
 required:
   - compatible
   - reg
@@ -106,5 +108,6 @@ examples:
             peer-hub = <&hub_2_0>;
             i2c-bus = <&hub>;
             reset-gpios = <&gpio 3 GPIO_ACTIVE_LOW>;
+            post-init-providers = <&gpio>;
         };
     };
-- 
2.43.0

