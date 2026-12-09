Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796785288;
	b=IRPbhnFqjiowSLGhjSIDcuxHesl1aHJ8xdyKCJbYXzm2kOJ+oaJTu3f1cvCTI5fVBame
	 7c5I0ObDewsyYm/EoY9ivuGVeQXbxo92uDV5VUfC+YvgD1nlRUk+T+F/CdEJF6Egf/QZZ
	 6Iaqisy2iE9LDI3j3KtM5/LzAGfeN210wpjV7sQTDAq+pJGeKB98iRY+ynEvnUF6jOhvo
	 PP/H0+ZY/jlXvU4czOu+246l361kgxuPLfjwnsjs6ZI8lYgx/HgqdwnRTAar7yx5JMC0I
	 QUlwp08ze3hD9RUdzVcMcFMMK/DzG7CyNkuBYx2eHDTy5jlxDm1mfEqfP/TLEecEf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785288;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=NHOo7MkjIPwFZNlB9N/wk3s2XXGvzrsk7UvcHlv4F68=;
	b=pwS//rJsHnOwbK2KxLCB7txBmGI3t5siuiXtobWRkt52lg8CZF/EDe0hS5hiOa0Kkyv/
	 f6mdAQSH77Uluwb3KQE2I2i1B3joT3uuaT9Xehleky498FLHjHrDX6jHNs9L6CgXjLL97
	 b3IOFXhMB3ocMTl7wGgo4q/X3PRtSUI9xdXFaJ41yKwqD6igXY/rNmlLtsRNMxwY+7IKH
	 6KBMvA8MJ2nrDGhxebtVfNSeZdtK6Ezy9Op/jNCqHqoGZPL3FuwIPA0doCw411KkFjmTF
	 rsZ04qy78sCYamv9VNtTGEuk+G1N2nsG741zwbLS1Z2YGIQodYBwWEY+v+yK3doxI+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=d++GRGSF;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=FRrIElmR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB5A606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 03:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB5A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=d++GRGSF;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=FRrIElmR
X-UUID: d07bf208f37c11f1a7aecdb2598be72c-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=NHOo7MkjIPwFZNlB9N/wk3s2XXGvzrsk7UvcHlv4F68=;
	b=d++GRGSFMEFChlWgMHmJTogc5mhu+O9RDbCpCRjwvZC0R0DNOyiOtvVpQMEVeCKy89wlnYjHckDgmmz5rt47XeUmvAfq5eA9eqiiZa4Xd/26xNE/wYGtHnQ6+jQO6SlcA6HULMcq57nnebUbF3S8TNYKLU7/pZVq3bY3EIj5fBc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:892ede82-6bc5-4f7a-bf1f-2cd62e2734ef,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d283daf3-3a55-4bfe-a7b6-25950d05e91a,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d07bf208f37c11f1a7aecdb2598be72c-20261209
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 218397144; Wed, 09 Dec 2026 11:01:22 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 11:01:22 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 11:01:21 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DFzTx1Evfp8upc60R9h1cO2H5Pdc1R1MXVPwr/MQWF7ZhmHUXshlMf7vP2wpOE1gx1Ox//t/3e+cXdP4lfnOfmieLr2P8V9I2wYKarWy2dHqg4K+iT7ArR1oJj3einP5gySRSJyDXYOl6u/erhd8GPLhBCDzGU1A6TNPmtnqH+cSrX7kEF3RXt5YCKeUrtQlHc0A9EAHNYzlsCyYbKt01kB++FrTn/Ni8Q25mEiI+HWVmxfKPvFwGcuOus7ecdAm0qpfKM8qigx8TQh2wU7KXDA0EEIR8tTEy2o6DyjCTr3w/MDXBgoWZHtpUat03FUldk30JFa17b/U3Guvo3bSxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NHOo7MkjIPwFZNlB9N/wk3s2XXGvzrsk7UvcHlv4F68=;
 b=uXqigSbPX8W0g+d2kGDOztfyz/5/hbpFkIb3PitOi5qYx0ji1V+3zIdV+KvB757/sd+/opJ1FRNEYDfng6yTOk4R0ytYeWAAx4Djmn16bQHvb3rgoqkGCzvFTsXvHdIaVXLtG4DcrnT3FomRBALcMg9jwUZuRj0DQ9Fp5cAIwoe+jhCFyNCTl1DapNPdfxsjvqtBphuBAusmYDpmeLQnRcob9cvvx5cWrYtQHhx08jTR28pxEYgJ1v5QUg5k+u/aeBKBHSihlLdkIGahqc5HtwfKkFjqV6ORigJivnWaO+n5CUF95o7+PvORHfmy9vpSV2h3OnoYiNVEOpp76kWz4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NHOo7MkjIPwFZNlB9N/wk3s2XXGvzrsk7UvcHlv4F68=;
 b=FRrIElmRZwhcLx9RqyurDScmUQcuEIe33kjANveBU+QdBhuEjy34rDZlTIMsNO0+59TFiepKJp3pUQT2mlrtfXORkEFsfldev1pOOZ4M35R3fzNdFJ9ECss0XP7c9P7OawLpkX/QIcBKazSGg2jjMTTx0mCT1HuyDYBnZXhByus=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYZPR03MB7059.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 03:01:18 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 03:01:18 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Thread-Topic: [PATCH v4 05/14] thunderbolt: Move rpm_complete bus walk to
 domain.c
Thread-Index: AQHdhJNmjK2+OQvisUmCZz9LjgkCTLdOIiwAgAXny4A=
Date: Wed, 9 Dec 2026 03:01:18 +0000
Message-ID: <7c832950220896f45ce0b5f4becf0f9d195b40d5.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-6-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251305@kernel.org>
In-Reply-To: <sashiko-outbox-251305@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYZPR03MB7059:EE_
x-ms-publictraffictype: Email
client-request-id: 3e1ffda7-36a7-4314-ae63-1c5e3d3888a5
request-id: 42dea7b0-9c4c-4e43-a1c1-08df55a0b27e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|11063799006|4143699003|261009223027099003|3023799007|18002099003|22082099003|10067099003|261102130727099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003;
x-microsoft-antispam-message-info: 3L9S8VnM1P9TPI+JobV2WzlHkOQXBDQDExAUc8pu9+ytJVCCkX6b4aONVoZZMuHBs3RsIqJhYKRaQx1t0Pcpxa5QTEUlYrjR7fH2dCTPG1vvK31sK1rMN2WhhoubldVuSJ47wt69lKthTM9P9Wwr48RGMACv1PGx4AuXdyS1FTDJcrAPX7iNk4cemYdiobcVIrFKnEU7Uvd2zgOpFu+6Pl40K7l1MUHwBXiNT3qzW2m+JSuIFr76aCvKsE3LJt4H+qjJcY5xXUnkvsHQyKAofKHyDIvGxxV3fTlItCGKMXfOsBLvjb8wD0/EXcnCnlxBq7HvSXoc8Dve/6V8HRnSJX8Kp6iGFrgGNoO0LKWb+ojxgIrsokOcie13rmMU4qmJFVdKEBlx5bLuEcgHqS4ZpbrSsgz0kSIKfgybP3YqzUbYnmXTkIRfpm+cYt3qxAuYBjc4QbxeuD8obunv/jdXW7Qlq38dMGTTaHqVxrWwJ1yIozvm2EI6msy4Pgcr4Mw1kODjL6r8ptGw6blUSKEJpansnKAkB7crSfFyTF7GffWTg37i3oYOXT26Wxn2kTdPvau2ZVSJhl4xJKhD3Gq34yZwBdC7w/guSbzho0FPIsuZk0D0vQW5kcxKLIoEDhoO5sXiZbKYIj7qndKlBd/0xDYkFldHaWjBZAY5jhmKKKM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(261102130727099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aHNvN2ludGtTVDZDMHZEMGxlVEFBZGJnT1dBU1lNcFBzZU5pTTJoRysvZTI5?=
 =?utf-8?B?R2lRK3k5b2huWmhlcENKd0hvUkpJYUhva0lVZGp3dGU5NlpKWG0rZFlZZDFK?=
 =?utf-8?B?SHVGVG1RU0xIeHV4TG01OEdVc3RHdlhmOGtIbnRTUktTclBaSFZ6cFVLTGl4?=
 =?utf-8?B?OVNzT1B2ajVkZktwM3pLeERYaWRSS1lJZTJqWGVCbDJoOFoxQzFZdVFUWktk?=
 =?utf-8?B?T1RtaFZwcnNkSWF3YVdHR1BrOVkrQlhCRHlndnoyd3Y3S2ttZnlLSGRQbWlr?=
 =?utf-8?B?SkR1RzJ6ajJTbWRkSEp2R3krY3JEenFSZWdadm5KRHdYN2lzRDJCbTAybnQ4?=
 =?utf-8?B?L2xpdWhIR0lIMTFMcytkcEZmZ0pNbk9nUTFvTGE0U0xxb1ZudzdvS2g2YVRK?=
 =?utf-8?B?a0Q5L2Q2N2hVQjNsODNJbFliZTl3T0ovdVlmUHgreFI0Si84T0U5N0FpRnkv?=
 =?utf-8?B?Q0o3KzVuRThTMW4vMy9EbkhLQnErcE1xT1dVczJCU3Y0YklhYUJmRnpZNUhl?=
 =?utf-8?B?Tzl4TkF6K1JJZ3FCZklNY0tya29majVRNDBDbVl6bXhIdXRMSVl4ZU81OUJF?=
 =?utf-8?B?blQxaE16NElHL3RxZnJrNkxJdFZZajNGRkMvVE9nTUNISnZrcnZGMFFnbjFD?=
 =?utf-8?B?ZUpWOS9IRDhLVzNKa1hVT1AxOG54alZoL0VCVkNxbXFUL2JHcjV1algwZUdY?=
 =?utf-8?B?SWxUMDA4UE5pVGNpQThURUhIRFhCeEpQU1FGOVBRanBUV3gySDh4VzkwMWEy?=
 =?utf-8?B?VTViaStTckszSlVNNHY3RjJIWGFpTTgvUXpCTzhRU2sxZzIzNXk5c1l0VVN4?=
 =?utf-8?B?dFNuOUxXaHVVZDJSY2VJM3ozQzVZemZWWk9hTmx5NGlSOVlXemlIbm53ZTg1?=
 =?utf-8?B?WXl1MVBIN01hMEZpakp6Sm5NSmkxR2t4bWp2eGh4WnowTTM1MWVEMUIzWVF5?=
 =?utf-8?B?SWFmNXZUZU1tbitXdys0MEFaV2FVUDN3WEJmNDNOMXY3bzJtKy9KamdVNlpF?=
 =?utf-8?B?SGFxVk5JTHcwMko4dTdnSkV4NllKWjYvellvU3FKaWxCMWdSMnUrSVdjOHF6?=
 =?utf-8?B?VEtjVjk2S2c0SG1YZ1lqeEV1TnRVc3dRRTlrS2djRXZUQStFZytodVB2cFNO?=
 =?utf-8?B?QzEvTVZYZTFFeVVyZTFSQWtDdUt2S0VtYmxuTVFVM2V2SFlWbk9GeERvK1dT?=
 =?utf-8?B?K0ZCbDV5d3hNK0Y1UlJjMG9aL3pwaldiS09KRWJLVGo2TzB2UnM0a1U5L25D?=
 =?utf-8?B?ODFnM3dqNW9UdkhwYmlmanczL1NQY04yUU9IbGlUdE02TEFFV2pOZXhsb1Er?=
 =?utf-8?B?cHNOMmlwQStPZklmK1BJVGhzSGdiMHNMOEQ2UXdyZzVLQUx1NVZsN3dxS3ZJ?=
 =?utf-8?B?cjRHSmtzRGdXTmtnRHl1ZkJ4c0FFWkl0TkRSL004NGg4M254WmNTczhhTkV3?=
 =?utf-8?B?OHVEeUd1M3Z2QVFpREFObFYraTNrTFZXZkIzcVRseTk2Z1dWTEZFOWpjdXdQ?=
 =?utf-8?B?MmdzS0VzdS9zSDFNYkM1V2w0bllocUJSWUI2K0E5clkxNnUxSEFOQXFuNjE3?=
 =?utf-8?B?ajdtbVVyOFdmSEVJcUxCNWdMRXEwbWhEQzdMWE5RV2QxQ2hpSXcvempacy9V?=
 =?utf-8?B?Mi9kdnczbVZaNUdoZHIwZVROMmk4cjFwc2JndmNncjg4RHltRXZhOGpOdUFJ?=
 =?utf-8?B?SUN4STJjL0cvbjZpQXVhTlArbHVWQmpoZnI5bnlEQmZXeFV0dlU1TFZ1MXNt?=
 =?utf-8?B?bVBrZWlIS0RiY2FiOTQ1VEFvUktrZUFqU0xtU1hvc2RDdFpvOC9LVi9vT3U2?=
 =?utf-8?B?Y3lkZW9RTG5BQlQ2bGFZbTlYOHV4Y0dRdmJhUUNGUVBmR1IySTltWTJNSzFk?=
 =?utf-8?B?UnI5QU1Ra2xZTUNvUUlpUWUrdjRCNjIzTm8yMU44RHF0YjNESXR2WmtISWVo?=
 =?utf-8?B?V1pTTDF2bHE1V0ZMRVRDek1EWDhZT1N6RnZXRXpYOWp6WlBQNGlrakZMRWh2?=
 =?utf-8?B?c2hrOC9RMnpFa1hqY1c3b241T0pLODJkVkJnZkRIbGRRVW93UDR4WFdyYVcz?=
 =?utf-8?B?WHRGbVJ6azdvZExtcWdGUStpdE4wNW41SS9oV0o0RXhXZm4vaVlSQjJwRER3?=
 =?utf-8?B?cWMwdVk2cUhqZVlBSDZVcjlEN3R6N01kcVRKc3RkdWdKR2RHQ1JYTmFjYXNF?=
 =?utf-8?B?bUZYMFpsaUlmMmREemJScDVVQzdIRzNEaEN4eEI0Ykl6MUlUQWhDcnN2bHl2?=
 =?utf-8?B?NHhrVTVLZWFoNHZnSGRJa0tUUjhLdXRVck5PVXFGVkNDNUJiM1E4RkNRNWRE?=
 =?utf-8?B?Q1VwMUlzZnFmaHNqSDQ5eitEU1ZLZFN6dCt4RmI1TW9Bb2FUeHJDVFBqNXZ1?=
 =?utf-8?Q?TSa3kC1YIsX+8j1g=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <00991B4C9B478349A817FB2EAE621813@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SXOBUpdZD6wr8aF8OtLecF6uP6kSOaO52F5RfuFEisEXjGcNrnQeo9CFfnQ1YpoxUxrg/boJar7iiz2KV+ll5rxhnNmBxaurOoRJqtRnAiatRpNYOuW8qsxe25MmQ3CE28Ptl5f2c0E2YXhK5t2TGns3n5LJ3HurmYYO1FAeiGt0Ydq30yD6jWbs2WRUIbmId7kfp/ff3O5FsorBcqn09qzCNfoTNIF0gy2xOSWXGONGbt180cuvMtDWrv8DbOPfSSAYTubaFceZhA4egqT7wBgpRCUTkJqOdzhGgMXuywN3AAFddomYdgfCvs8fXj0miwqqHBVxaLB9lks8zK/sEg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42dea7b0-9c4c-4e43-a1c1-08df55a0b27e
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:01:18.7373
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zQvc5ympsNp7qDLiUBK0/YFFBm/FRHEreJZEYiN2UZHcdpvKIxz+kp/7h1ARs1x8ZyZViV4tMEkxnA36eAVn1WyO5LM+KVpO06r803J3bpw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB7059
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjUwICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAyIHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0xvd10g
dGh1bmRlcmJvbHQ6IGNvbW1pdCBtZXNzYWdlIHdyb25nbHkgY2xhaW1zIHRiX2J1c190eXBlIGlz
DQo+IMKgIHByaXZhdGUgdG8gZG9tYWluLmMNCj4gLSBbTG93XSB0aHVuZGVyYm9sdDogdGJfZG9t
YWluX2NvbXBsZXRlX3JwbSgpIGxlYWtzIElDTSBpbnRlcm5hbHMNCj4gaW50bw0KPiDCoCBkb21h
aW4gY29yZQ0KPiAtLQ0KPiANCj4gY29tbWl0IGI2N2NiNGI5NzQyMzk2NGRkZjFiYTlhMmM2MGEw
NmE1NTcyOTliZGMNCj4gQXV0aG9yOiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1bkBtZWRpYXRl
ay5jb20+DQo+IA0KPiB0aHVuZGVyYm9sdDogTW92ZSBycG1fY29tcGxldGUgYnVzIHdhbGsgdG8g
ZG9tYWluLmMNCj4gDQo+IFRoaXMgY29tbWl0IG1vdmVzIHRoZSBycG1fY29tcGxldGUgYnVzIHdh
bGsgZnJvbSBpY20uYyBpbnRvIGEgbmV3DQo+IHRiX2RvbWFpbl9jb21wbGV0ZV9ycG0oKSBoZWxw
ZXIgaW4gZG9tYWluLmMgc28gaWNtLmMgbm8gbG9uZ2VyDQo+IHJlZmVyZW5jZXMNCj4gdGJfYnVz
X3R5cGUgZGlyZWN0bHkuDQo+IA0KPiA+IEVuY2Fwc3VsYXRlIHRoaXMgYnVzIHRyYXZlcnNhbCBp
bnNpZGUgZG9tYWluLmMgYXMNCj4gPiB0Yl9kb21haW5fY29tcGxldGVfcnBtKCkuDQo+ID4gVGhp
cyBrZWVwcyB0Yl9idXNfdHlwZSBwcml2YXRlIHRvIGRvbWFpbi5jIGFuZCBlbGltaW5hdGVzIHRo
ZSBuZWVkDQo+ID4gdG8NCj4gPiBleHBvcnQgdGhlIGJ1cyBzdHJ1Y3R1cmUuDQo+IA0KPiBbU2V2
ZXJpdHk6IExvd10NCj4gSXMgdGJfYnVzX3R5cGUgYWN0dWFsbHkgcHJpdmF0ZSB0byBkb21haW4u
Yz/CoCBJdCByZW1haW5zIGEgbm9uLXN0YXRpYw0KPiBnbG9iYWwgZGVjbGFyZWQgZXh0ZXJuIGlu
IGluY2x1ZGUvbGludXgvdGh1bmRlcmJvbHQuaCBhbmQgdXNlZA0KPiBkaXJlY3RseQ0KPiBieSBy
ZXRpbWVyLmMsIHN3aXRjaC5jLCBhbmQgeGRvbWFpbi5jLsKgIFRoZSBjb21taXQgbWVzc2FnZSBz
aG91bGQgc2F5DQo+IHRoaXMga2VlcHMgdGJfYnVzX3R5cGUgaW50ZXJuYWwgdG8gdGhlIHRodW5k
ZXJib2x0IGNvcmUgbW9kdWxlDQo+IGluc3RlYWQuDQpJIG1pc3NlZCB0aGF0LCB3aWxsIG1vZGlm
eSBpdC4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGh1bmRl
cmJvbHQvZG9tYWluLmMNCj4gPiBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvZG9tYWluLmMNCj4gPiBp
bmRleCAyNDYxMWYwNWIzY2RhLi4wNzVlMGY4YWYxZThmIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZl
cnMvdGh1bmRlcmJvbHQvZG9tYWluLmMNCj4gPiArKysgYi9kcml2ZXJzL3RodW5kZXJib2x0L2Rv
bWFpbi5jDQo+ID4gQEAgLTg4MSw2ICs4ODEsMzAgQEAgaW50DQo+ID4gdGJfZG9tYWluX3VucmVn
aXN0ZXJfdW5wbHVnZ2VkX3hkb21haW5zKHN0cnVjdCB0YiAqdGIpDQo+ID4gwqAJcmV0dXJuIGN0
eC5uOw0KPiA+IMKgfQ0KPiA+IMKgDQo+ID4gK3N0YXRpYyBpbnQgY29tcGxldGVfcnBtKHN0cnVj
dCBkZXZpY2UgKmRldiwgdm9pZCAqZGF0YSkNCj4gPiArew0KPiA+ICsJc3RydWN0IHRiX3N3aXRj
aCAqc3cgPSB0Yl90b19zd2l0Y2goZGV2KTsNCj4gPiArDQo+ID4gKwlpZiAoc3cgJiYgc3ctPnRi
ID09IGRhdGEpDQo+ID4gKwkJY29tcGxldGUoJnN3LT5ycG1fY29tcGxldGUpOw0KPiA+ICsNCj4g
PiArCXJldHVybiAwOw0KPiA+ICt9DQo+ID4gKw0KPiA+ICsvKioNCj4gPiArICogdGJfZG9tYWlu
X2NvbXBsZXRlX3JwbSgpIC0gU2lnbmFsIHJ1bnRpbWUgcmVzdW1lIGNvbXBsZXRpb24gZm9yDQo+
ID4gcm91dGVyIGFuZCBiZWxvdw0KPiA+ICsgKiBAdGI6IERvbWFpbiB0aGUgcm91dGVyIGJlbG9u
Z3MgdG8NCj4gPiArICogQHN3OiBSb3V0ZXIgdG8gY29tcGxldGUgcnVudGltZSByZXN1bWUNCj4g
PiArICoNCj4gPiArICogU2lnbmFsIEBzdyBhbmQgcm91dGVycyBiZWxvdyBmb3IgcnBtX2NvbXBs
ZXRlIGJlY2F1c2UNCj4gPiArICogdGJfc3dpdGNoX3JlbW92ZSgpIGNhbGxzIHBtX3J1bnRpbWVf
Z2V0X3N5bmMoKSB0aGF0IHRoZW4gd2FpdHMNCj4gPiBmb3IgaXQuDQo+ID4gKyAqLw0KPiA+ICt2
b2lkIHRiX2RvbWFpbl9jb21wbGV0ZV9ycG0oc3RydWN0IHRiICp0Yiwgc3RydWN0IHRiX3N3aXRj
aCAqc3cpDQo+ID4gK3sNCj4gPiArCWNvbXBsZXRlX3JwbSgmc3ctPmRldiwgdGIpOw0KPiA+ICsJ
YnVzX2Zvcl9lYWNoX2RldigmdGJfYnVzX3R5cGUsICZzdy0+ZGV2LCB0YiwNCj4gPiBjb21wbGV0
ZV9ycG0pOw0KPiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gRG9lcyB0Yl9kb21haW5f
Y29tcGxldGVfcnBtKCkgYmVsb25nIGluIGRvbWFpbi5jIHdoZW4gc3ctDQo+ID5ycG1fY29tcGxl
dGUgaXMNCj4gb25seSBpbml0aWFsaXplZCBpbiBpY20uYyBhbGxvY19zd2l0Y2goKSBhbmQgdXNl
ZCBieSBpY20uYz/CoCBNb3ZpbmcNCj4gaXQNCj4gaGVyZSAoYW5kIGxhdGVyIGV4cG9ydGluZyBp
dCBpbiBjb21taXQgInRodW5kZXJib2x0OiBNYWtlIFBDSWUgTkhJDQo+IHN1cHBvcnQgb3B0LWlu
IikgbGVha3MgaWNtLmMgaW50ZXJuYWxzIGludG8gdGhlIGdlbmVyaWMgZG9tYWluIGNvcmUuDQo+
IA0KPiBUaGUgdGIgcGFyYW1ldGVyIGlzIGFsc28gcmVkdW5kYW50IHdpdGggc3ctPnRiLCBhbmQg
dGhlIGtlcm5lbGRvYw0KPiBvbWl0cw0KPiB0aGF0IHN3IGFuZCBzdWJzZXF1ZW50IHN3aXRjaGVz
IG9uIHRoZSBidXMgbXVzdCBiZSBub24tcm9vdCBzd2l0Y2hlcw0KPiB3aXRoIGluaXRpYWxpemVk
IHJwbV9jb21wbGV0ZS4NCj4gDQo+IFdhbGtpbmcgdGhlIHN1YnRyZWUgbG9jYWxseSBpbiBpY20u
YyB2aWEgdGJfc3dpdGNoX2Zvcl9lYWNoX3BvcnQoKQ0KPiBhbmQNCj4gdGJfcG9ydF9oYXNfcmVt
b3RlKCkgKG1hdGNoaW5nIGljbV91bnBsdWdfY2hpbGRyZW4oKSBhbmQNCj4gdGJfc3dpdGNoX3Jl
bW92ZSgpKSBkcm9wcyB0aGUgdGJfYnVzX3R5cGUgZGVwZW5kZW5jeSB3aXRob3V0IGFkZGluZyBh
DQo+IGRvbWFpbiBoZWxwZXIgb3Igc2lnbmFsaW5nIHVucmVsYXRlZCBzd2l0Y2hlcyByZWdpc3Rl
cmVkIGFmdGVyIHN3Lg0KR29vZCBpZGVhLCB3aWxsIHRyeSBpdC4NCg0KVGhhbmtzDQo+IA0KDQo=
