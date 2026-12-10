Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890400;
	b=2R0FTvnJx9w8suFvwGWmAkHmRjLDtA84fy92nmRe60NOJfVO25CSKD9posfvBDEEXk+Z
	 YWuupKTYGhuatSROn/pGho+/v0pxBZ8En96Y+b/sYQ0Bu3JUlscGiABNCfjEyFtPlvAbf
	 iL5c+CjabnojAbUeCA5iomFx5TOzz9cx1iMS0Q60hKvMp9PyZbTGOFBs16AWrOuQ739HM
	 8aHmhbyMElhN8gzh7I4UnApyPwtZjukiceybUjjfDUre7hPy0fb4EHFMjJbDGxaw65MRP
	 SrRHf6MH+f0Dyf4ciC9OfCcmfHvY06/afuL1G2BqcFTPrAiDokSDpjr5I9SQ92CeCUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890400;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=mu7tbHL/2IubLWySwQhTKAxO64LnQsyZ0UX6l2AluMI=;
	b=kd3ssuMgv9frC1/jsMh1Cfw0KlYBePwy24aqJEPfSbwU+iY57NuCFtk7MZaNaPuRLP5L
	 GL/rIpRjJsoDO80DryX/EAfSlzzvPXx3TS38EM7+cTsR4ByY8+pJtG3b4CgISUeZlgxK0
	 wt1P55uEbZKLaZ0qPjWeZc5stK6go+iv5ZF50qzfmcoRPqhsM7u5uZQQKK2M1fEkK76Lr
	 le3Td72sS/9jeNCouEJVibj4TIQ2z1/yjUhLIZlZxqO5/KEKwhZhHdR720x/HxE3jEoll
	 vIzw8k/4foOPIHYTqw30aJXLWgA+Ua+GgsZ7XHowBk+pcXNRJQ8rZZ857kH5TRBFkDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JIalE688;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="iUnusK0/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91310606A31D;
	Thu, 10 Dec 2026 08:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=JIalE688;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=iUnusK0/
X-UUID: 8a969d60f47111f1a7aecdb2598be72c-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=mu7tbHL/2IubLWySwQhTKAxO64LnQsyZ0UX6l2AluMI=;
	b=JIalE688XNrDWekD27t/f2gLWb24lhcCZl81rIZMVS2hNXFZCsEfleqcpEVa3VgfmT3sqbGk0su341N2rzUPXhW6yjz4vk4Wg6Z3krn52YkNO1mfDNuaKea95HVILD7Qi35FqVoDo5Di2ROZwFpZ0NwT4FV1rz5eYsH+ERbCeO8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:86f0c4a4-2927-41ed-95e3-add866e3b167,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:49699ecc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8a969d60f47111f1a7aecdb2598be72c-20261210
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 349632846; Thu, 10 Dec 2026 16:13:11 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 16:13:11 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 16:13:11 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ne8B6mcLeatxbtyCSyLphhngKde02sedPBYV6pGBjmSg/0otJqWZZsPObZJbaVOF3H3FGwozkV9k5prcU4Fm8ZzsRp9I5kTQJmdNMQZA7RhqDar4eC4JG9ioixhCEL3mxMkGpO2nIw9A0z/G83OI9zfWmPUHBwHgYCb0oLaFi/mNAGkjxYMcrjbAyeWRC7InIpkEztBrwab0qr1MZhmsWjDYSw6OadSmI1J8tHi14O0/OIUtRqAcXz+SxeQiKN7rOqGyCxjdj4NfAGFigsT3JrfOb8F8zkKBlYViPN9b0YAPnGnQ1oXyUYLFGglE6pNNEWY+lISyQJFAltYg+Hpk9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mu7tbHL/2IubLWySwQhTKAxO64LnQsyZ0UX6l2AluMI=;
 b=TQ+/HlJ13bgQqxog2kubS7dJleeyc84j1oyZOU9sa8BB+4IXZXs1PdQsNJ5EM/CDFOXyd2FEv1+3en0gMFALJkP7aDBtBFBzRBnNWtnDmwHGq2od90A0/b2+uHnxIKXwCYSIZAtxVinoK1U4qImnnzlvOFLRujiBvSB98SkKTdTmaPOqDYloWK2kZOiTpmCrB1Kac9DycxQQO/5DyesiZs/byDoRVtMRqciDlBVEC0K0IvLeySxxGb9Fo6+lAM86xsT6lyvDIJeS0pf9OgeD575y8wE56j8bGnEeBfiOJwI6N1388gyEwb5Drv/QP6Nrv/cP6fluaAkOweP2cVXVsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mu7tbHL/2IubLWySwQhTKAxO64LnQsyZ0UX6l2AluMI=;
 b=iUnusK0/CpgNwLS6zKgB5QDyPF23g+vELNdhTXNnqqg7suQGjrfJIkay3RDBvM0Fu62cJQowbf687xszSPLnp+meuHKC4u3ioHetMSVXyS5ResoJugdx18o1NYPYEYdIjEKIJqCRcRofV3pBKtoNpnF32RXfcLj8VEzjoAG6zf0=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SI6PR03MB8652.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 08:13:03 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:13:03 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "westeri@kernel.org"
	<westeri@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Topic: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Index: AQHdhJNiqtwCIDvLfUuJ8xiukEYJ07dUQxeAgAGwLIA=
Date: Thu, 10 Dec 2026 08:13:03 +0000
Message-ID: <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261209062545.GF210128@black.igk.intel.com>
In-Reply-To: <20261209062545.GF210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SI6PR03MB8652:EE_
x-ms-publictraffictype: Email
client-request-id: 26c6c5cd-b22c-4a37-9c7a-98e2a613b8a5
request-id: 7dbbdc6c-7036-4c52-2342-08df569569e5
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|4143699003|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003;
x-microsoft-antispam-message-info: 5d3HCmJ1MIZjwuaPOfugwR51lx1SqjF5rPcAfqYG+kpVOnkj6xXO+gJ9vGHew8cLip3Fi5VTQBQkq4d2lgsGxnQBFRgSZhfcYbELHQTSEcAIpOJ921+VoTtiXQmRiBBPOjpXlQT7EkqG1vZw6Abk1YE2sFNrf0qUHJ29yXKBwNzW92jxCwbdnSVeUnStWHhTG22FdggghVOd2+kXa562pokEl57E64zvxzDBvaPhzYtcnprkzp52EqvQYRhPDzBl5P26Qr2vpnoLxgZu0vkXPG0xMxTBoTwOFvNc82mySDg69HNa7J7skpIguHuTomePHxKmXsmcwN0EZ5e4xzDxSXiq7dJLcepgyQ81YjvKYtrgUZ2dHD79DTMKY9SmeGX/wgfn1IEohlvVzWd3yGr6duFVc4bjmkP8SZMS3RHmHQFc5LPSuyN5IaGs+gNTnbNMB0pbS/2KgCy7Kkit83w+RmKxsSEuBNr2bAohAAvMez/DdQ6vTiGgvID+go2pfIIu9w3jvvQ8lgCmsrO/CubJVzLd79ouZwGa+1AFHPVFNQLAkMAKmEMcbY09Q/uT0Ni3KwD8Hj45WEDSYmSMQwNAa0+B49n1FC0w2BEIHVaPx8XZwVMS83OTO4IjYXEqMGiWIb3qpa2wyDwMwuQLDvqdBAKQJAD7xmiHmEKrza+66H4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bnhJVWtnWjRIdzgzMm80S2l1c054U2dqcE5sSFhtL2c5MDFCMHdMZ2NWZGF0?=
 =?utf-8?B?OXhvNmVNMjk4dlgySjRBNlppV0U4b0sya3NqQmZNZVJmWlhhM1dDRFlxWDhF?=
 =?utf-8?B?Q2ZtS3dQRnF2VjFNdjNJcmVHYUs1NkJCYkF5S2NlamtLWlRxWHlyYTBTNGcv?=
 =?utf-8?B?VHI2aCsyOWlTeTRFRFU2RlpyRkJQRVF2STZPa0JyZ3E1V3NHbk0wTXg0UnFv?=
 =?utf-8?B?Ung5NG1BVUhnQmxEbks0azBpYmxreUdRMFRFbDkrcGJWUTFQS0lESUpEUVNB?=
 =?utf-8?B?RzVqUU5HYzhhLytnK2J4WXQrU3NnTkNnczVicmJDSkI4VklYTU1RZGVCcmdJ?=
 =?utf-8?B?bHJHeVpNd0hBV1dzcHh6Z3d1dDFjVUVQaDlWV0FubTFSemg2bjlpeXJtRlNW?=
 =?utf-8?B?Nmx2NlNTUldsNTJJNDEwckF2bmttUjVEWVJnaVpsVjQ3RS9tS0dmeEtMVVFQ?=
 =?utf-8?B?YWhwaGtUeWU5MjJiSEdaODBWQ1FuaEFDdUkvRTkxVWNTRFg5dDl6eElRalBI?=
 =?utf-8?B?dXlUVUc5T3NNeWxrY0t1c2Q1WU8vVitnS3RoLzhqREFMQ3FpKzNFMnJ0bWpu?=
 =?utf-8?B?aVVTclhWMCtlRWhzdHl0ZFkxN2p2SlhNdXEwUHkvV21aN0VCdmQ5NVpDRlh4?=
 =?utf-8?B?SzZLVXUwS0tob0IvZTE0WFZCenA2Y3pWZlhrMlpabjZ1cmxiRDl5WHlqelRm?=
 =?utf-8?B?cVQrc2VGNUdVZ1V2SnpBTVdNdXVjbitlQ1FDOUJld285ZkcxbGkrS2k5UFBm?=
 =?utf-8?B?NWN0anpoUHpQaE15bGtqK2UyWDJCeDVoMFlzYXhKMGtROTREVGp2Zmg2Rzhq?=
 =?utf-8?B?U2J0N3QvZUdjT3NTclBJWWd3RlVXQlM1bWFZTlpYR1p1SWVwWHdNbDBqcnp5?=
 =?utf-8?B?UVY1ZU9VcFRuajdueG51WlMrdHNIWitzZm5vL2U3Yk1ub2kyNGg0L1MrWWlt?=
 =?utf-8?B?dW1xNFBqOXVxeFNjMDg3QUtCakx2Wk4rM2htSTVKMWh2UEw2QktQSWlHYURP?=
 =?utf-8?B?b3VnYU81a3NIQWlqdEZDQ0l2OWxVVzVRQm1RdDdsQnJKRVhFYlozT0EvRWpD?=
 =?utf-8?B?c1NhbjJ1U0tKTUJ4aWg5M2FWVVRGdVVYbTRDN0pDR0x2VU40MlB6OHNVdFhs?=
 =?utf-8?B?blVZWHB0TGJnamF1aXhLRVlQa2FPeW9OalcvcUIwd1dNVE1xM0hFSmZOQlpR?=
 =?utf-8?B?MTBDVC9nc1ppTzVHWWlTcWMyNElJMTBqVzBIYi9Gam1nMmxqYitoUDhGK2Yy?=
 =?utf-8?B?M2Nzakp3c211eG5wVkpZYW8zMWpwdU1UTkU4dHBIQk1rVnh5TytOaXh3amZh?=
 =?utf-8?B?L0l5U3BsNEN4bmMvSFN1Ry8vWDlvT3I4TXRpdVBmUk5tVmNKUnNMUXVEd2Yz?=
 =?utf-8?B?LzVhUDlodDNXdkJPR2VObHJvTitNVkFCOEttTDhROXpvbm9Ca3poSVdoL1pM?=
 =?utf-8?B?ajhIeVNJcXNyTyt5N2ZFRm1NeGRUTkRaeUtCTnBKZUlNWHdvWk5WVms4aTdh?=
 =?utf-8?B?MnErakNRMytLdXh4U0habk5ZUFljK3M0akNrQlM4dGl5UDVPZDBpazFOM0Ft?=
 =?utf-8?B?WG85WjNvZ0NQaTRwWHFHQ3I4d3VTKy9yVFozaHQ4eVZoa2FoNUNockVqU3VV?=
 =?utf-8?B?YjgxYmd1SVhPcG1VekZYR05pRVpUQlh5b2oxcE41STI1L0U5V2pkclBNcUh6?=
 =?utf-8?B?TllLV2ZPWHFMUmtjdXpJVmgwMXptRlJ4VFhRL3pkWTJZMld1MXp0eCttZzNC?=
 =?utf-8?B?cm95bVJVTHJYdWV4Uk5pQnNQd1BqaHVPNG05OFFFcDUwRzFmTElkUVRwdW5D?=
 =?utf-8?B?MVpPeDI0L0lyQ0tTcDdTZk5ZSjJuaU1rRzM3UFhhL2NpWnNFdkQ0bEhtQXBV?=
 =?utf-8?B?ZW9PTVpieUI4TXRkSmxJK3c5Y3dHamhZaG8yUU1ibFVCeVVSV051bkFFY3FB?=
 =?utf-8?B?Nko5MitFM3dJWUNtd0xHZmZkMHpzMlJrU2JMemtrclUxSEx4NDlLTHR0S251?=
 =?utf-8?B?cEpqd2crdHpUZ0s3VXFpT3hENE1HcnNQSlllWUlOTXd3dUZ2SUxPUkk1b0lW?=
 =?utf-8?B?cGhQNzFFWm5wMkVoc0NCaFVXVUxEV285TnRTY3EwYTNreGh4aDBLZU4vMnMy?=
 =?utf-8?B?bjJCd1R3eVAvWVR0VGI0c3FCWit3TVQwRXFCMGlubkE1aVZvZURoWXB4OFRJ?=
 =?utf-8?B?Um5KSE1lQndCcVJzZHoxYzVQTDhaZFg5RTNpRWcwZW1MQVZOaHhlMGQxSUFz?=
 =?utf-8?B?ZzJmN3pMYWZxS3NGeEZGVFBBYk1KRm9PUFdwWVFUREhEREpET2lNUks4Yjlh?=
 =?utf-8?B?WGdxUTAwMy93bHRkNC92VHZvUThnOWVROWV4QStoMDZ1R2U3eEwwKzNoRS92?=
 =?utf-8?Q?aK6dnieI+GoL+Qf4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <232CD42E984C4144B2C312C2F03A438D@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: F0B4jkOHjMGvZAHDifiW+H/YSMQblTTRaNGinU2v66IyDUtYBkmYF23VcWVWnhIifgfyAaNtAOG5zMg3Dk/skRJMFT7uHG4Q9ehMfoZ7selqxAczD5rNR7mXD/5prD8f/HMEehH74VbbunOCdlgj8Ov+PggQO2ZtCoBF/4lcuxVuV1KVL7a6JHw7bsxviBsjNiNgB7yr4MAIUxLjBSvj3D8hPC3ez9443vO8Q4QPeEE4S5hdF1XAlRD+5nF8icM3TvENkthTd4hNIVOLgWkeDYLZUEwERrGwHFCS2LoSZp4OAS8eLsNpS8p5rGg019mjqzoJ4P8PT/vxdUNNRaEe6Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dbbdc6c-7036-4c52-2342-08df569569e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:13:03.6386
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iLQT6ao+SFmHKP5sag8ZJTwGCBaFG8rNlppxoyLEZjEYfUc8iOMwT6ZGrpPEqiIem6gUPNjQm3Dw4TFb4+rmDBqsa0ElJZQWDOGsaTdVF+8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI6PR03MB8652
X-MTK: N

SGksDQpPbiDkuIksIDIwMjYtMTItMDkgYXQgMDc6MjUgKzAxMDAsIE1pa2EgV2VzdGVyYmVyZyB3
cm90ZToNCj4gSGksDQo+IA0KPiBPbiBTYXQsIERlYyAwNSwgMjAyNiBhdCAwNDozMzoyNVBNICsw
ODAwLCBDaHVuZmVuZyBZdW4gd3JvdGU6DQo+ID4gDQo+ID4gQ2h1bmZlbmcgWXVuICgxMyk6DQo+
ID4gwqAgdGh1bmRlcmJvbHQ6IEZpeCBlcnJvciBoYW5kbGluZyBhbmQgdW53aW5kIHBhdGhzIGlu
IG5oaV9wcm9iZSgpDQo+ID4gwqAgdGh1bmRlcmJvbHQ6IFByZWZpeCBOSEkgY29yZSBzeW1ib2xz
IHdpdGggdGJfIGFuZCB0Yl9yaW5nXw0KPiA+IMKgIHRodW5kZXJib2x0OiBJbnRlcm5hbGl6ZSBu
b24tTVNJLVggaW50ZXJydXB0IHJlcXVlc3QgYW5kIHdvcmsgaW4NCj4gPiBOSEkNCj4gPiDCoMKg
wqAgY29yZQ0KPiA+IMKgIHRodW5kZXJib2x0OiBFbmNhcHN1bGF0ZSByb3V0ZXIgZGV2aWNlIHR5
cGUgY2hlY2tzIGluIHN3aXRjaC5jDQo+ID4gwqAgdGh1bmRlcmJvbHQ6IE1vdmUgcnBtX2NvbXBs
ZXRlIGJ1cyB3YWxrIHRvIGRvbWFpbi5jDQo+ID4gwqAgdGh1bmRlcmJvbHQ6IENvbnNvbGlkYXRl
IGRvbWFpbiBhbmQgTkhJIHRlYXJkb3duIGludG8NCj4gPiB0Yl9uaGlfcmVtb3ZlKCkNCj4gPiDC
oCB0aHVuZGVyYm9sdDogTW92ZSBJQ00gbWFpbGJveCBmdW5jdGlvbnMgdG8gaWNtLmMNCj4gPiDC
oCB0aHVuZGVyYm9sdDogRGVjb3VwbGUgSUNNIHByb2JlIGZyb20gTkhJIGNvcmUgdmlhIC5zZWxl
Y3RfY20gaG9vaw0KPiA+IMKgIHRodW5kZXJib2x0OiBNYWtlIG5oaS0+b3BzIG9wdGlvbmFsDQo+
ID4gwqAgdGh1bmRlcmJvbHQ6IEFkZCBwbGF0Zm9ybSBOSEkgZHJpdmVyDQo+ID4gwqAgdGh1bmRl
cmJvbHQ6IEluY3JlYXNlIHRoZSBsYW5lIGFkYXB0ZXIgbGluay11cCB0aW1lb3V0IHZhbHVlDQo+
ID4gwqAgdGh1bmRlcmJvbHQ6IERlY291cGxlIHRoZSB3YWl0aW5nIHRpbWUgb2YgVEJfUE9SVF9V
TlBMVUdHRUQgYW5kDQo+ID4gwqDCoMKgIFRCX1BPUlRfVVANCj4gPiDCoCB0aHVuZGVyYm9sdDog
RHJvcCBXQVJOX09OKCkgaW4gdGJfZGlzY29ubmVjdF9wY2koKQ0KPiA+IA0KPiA+IEtvbnJhZCBE
eWJjaW8gKDEpOg0KPiA+IMKgIHRodW5kZXJib2x0OiBNYWtlIFBDSWUgTkhJIHN1cHBvcnQgb3B0
LWluDQo+IA0KPiBUaGlzIGlzIGdyZWF0IG1hdGVyaWFsIGluIGdlbmVyYWwuIFRoZXJlIHdlcmUg
cG9pbnRzLCBJIHNlbnQgcmVwbHkNCj4gZm9yIHRoZW0NCj4gc2VwYXJhdGVseS4NCj4gDQo+IEkg
dGhpbmsgdGhlIHBhdGNoIDEgYW5kIHRoZW4gdGhlIGxhc3QgMyBjYW4gYmUgdGFrZW4gYWxyZWFk
eSB0aHJvdWdoDQo+IG15DQo+IG5leHQgdHJlZSBhcyB0aGV5IHNob3VsZCBiZSBpbmRlcGVuZGVu
dCBvbiB0aGUgcmVzdCBvZiB0aGUgc2VyaWVzIGFuZA0KPiBzaG91bGQgYmUgdXNlZnVsIGZvciBv
dGhlcnMuIExldCBtZSBrbm93IHdoYXQgeW91IHRoaW5rLg0KDQpUaGF0IHNvdW5kcyBncmVhdCB0
byBtZSEgUGxlYXNlIGdvIGFoZWFkIGFuZCB0YWtlIHBhdGNoIDEgYW5kIHRoZSBsYXN0DQozIHBh
dGNoZXMgdGhyb3VnaCB5b3VyIG5leHQgdHJlZS4NCg0KT25jZSB0aGV5IGFyZSBhcHBsaWVkLCBJ
IHdpbGwgcmViYXNlIHRoZSByZW1haW5pbmcgcGF0Y2hlcyBvbiB0b3Agb2YNCnRoZW0gYW5kIGFk
ZHJlc3MgYWxsIHRoZSByZXZpZXcgY29tbWVudHMgaW4gdGhlIG5leHQgdmVyc2lvbi4NCg0KVGhh
bmtzIGEgbG90DQoNCg0K
