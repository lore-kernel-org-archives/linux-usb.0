Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968030;
	b=2D6iZXwxJ9IgrP7yolT/Na5cPG/IJ8CCuXQ2Frhb+TMn75RRkg6OcYuFeNfdb0KkmeGz
	 e3KSKV13l834FBHvlHs+UB73ZmYcMDmOq/TOKyScWPOkWMQlzLrnE+hzDolQ+eoYpuytZ
	 z3MTvvNWz+PD3z7TLb/7Fx4kh7nPRl9qftFBKDxSgMPA3jU6pP/miw2PFKb6Wc12h7cbn
	 mE9bxUMF4v5hrIXtgH3CFSujq4vapTXa0FXbM1pi+DNNDjDesl0mQV6m4bEya5XwAQybW
	 ixbj3pwyaRaI6uYiCWeS4yWFv3wrKevlgQyV+9kEGFDo4Qgju01NFdr4PKp1WSa/S7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968030;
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
	bh=HpqiGQeGm2R/XHieBLD3ZFB1zOx3AzhvT2dcMTZK8j0=;
	b=GDUXHU3Vqaj0Eg4BkND+0ktu+/gNz8Q/B0iibkrDsHa/T9WjRKBYvIIhsoYCAQN1JfQa
	 Gu7ifmCTOmnnShCYYD09gQDqLMRueO3nrBr6rETd89SWGBfpKnHwUJt3ueDpfiJGyUx+n
	 MzYmnf0RWsypbFJMuw72uuyxZjvJ1bMDX5dPwWUTkDXCSQnPA0dTdiE0NBbdkTHDg+LO+
	 /HQovuJr9Cc+/k/F/o6aeFW+pNYGDGeqg3j1O9VjoSjvdeM+CL9idpm0Ha4afdlbytlVT
	 8XWhgru7VTZwo9tUsPOgYk7C40isISKpvCUUkN7RvzdfqyQQJy/8uhTz+TpBv1LHBQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AMZUdkYB;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=SIdYE6oA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576B5606A31A;
	Fri, 11 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AMZUdkYB;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=SIdYE6oA
X-UUID: 4b64a33ef52611f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=HpqiGQeGm2R/XHieBLD3ZFB1zOx3AzhvT2dcMTZK8j0=;
	b=AMZUdkYBOIYjdNuByZ2eTdaqm00ma+Iv31m2Yu8hAz76g3szXd/qbh1D2Qk4JQqY+xqJw/jsOxetXJZ6xKtq7qwXPggwQgS63SXpG4wRcAAHEk+tTC6iSYFoV32ZIdrb5Nsbr4ZPA41YgTzp2E3/Ag9mggxrj/GMPkI1zYPTZks=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:688aa233-588f-4cac-b0a5-5f81b6d6455a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:1d79a9cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130|132,RT:0,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4b64a33ef52611f1a7aecdb2598be72c-20261211
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1075559494; Fri, 11 Dec 2026 13:47:04 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 13:47:03 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 13:47:03 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PzrIg63FIPeGdDIQbxGhW7V40KC5DhK6RZLgNKVkHM5OZZtd4HepGPHm5OLyQCP91/uoqPDod18AI7knHW42DNVJ94s6qCfU+xdcol1V6fDJsaasAQ7ta7DJJPWLGt90ZDNMNGjXItkl0RCBF+pMXq6b/7ge9/BQxNVNjb3JKuZGRffckKC/nziG0nQM4hjwgFb2PYWB2OwY4UsvU5Mgd9zfT48bM4EIfa6ZIqMFbhfP+1kPGKZklbWhi1iAU3j/cqIo/HQXLsWTZOPX7xptC9ML7jFB4kefizm3ZiajnCUO42iwk9QIM1dtqC3ayj1bcJxFV8JAPO0KIPqszsaoLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HpqiGQeGm2R/XHieBLD3ZFB1zOx3AzhvT2dcMTZK8j0=;
 b=ylAt8Kg8Yv4oVYFNS8rplBlf7G1CPRuWA37gxeP49nQRDG0HdqP3p1DLV5iEnqz5HjJKZ61/UgfQUA3uD8rJq+NstaDMGhql5ay39hMYeojd7g8esVp8mvseQZPQtQQtt8u6xoMN6C9kEDW1tSxiGAWprSB/e8e/T5YOnwp77cPEA7c/CJGxSwCGwYCWXXTdlsaOucg4RH7bCQDaDpKCGjhTxdopynOzRaqddVblnB2LRcd137dmpcXJhZO6HboLmRAarqPOCj80jfZj7itPCvWShjMF+M/HJyCCY2YOB0WwEdg86gQE7WK1Gn9kxlVZITjaNB0TGCeUtgW65Tv8pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpqiGQeGm2R/XHieBLD3ZFB1zOx3AzhvT2dcMTZK8j0=;
 b=SIdYE6oA5zwbvQgBiWNv88YGTfNvj8PcB46VGnnzYa97e/R4bzs1METjYqEMU7QyjgOafa75or0PhbO+1fxhCLiC/E+oSjknHjgwNKC/KcVppDslzMTMi4CwMGK1aVZERU8wH37Kv5GwzshPVrRvgp+8t2d8TX0ksrftz4EerR8=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SEZPR03MB10346.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 05:46:54 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:46:54 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"westeri@kernel.org" <westeri@kernel.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Topic: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Index: AQHdhJNlM+GMwJEeoEiZisdkcyPCPLdUdHuAgALoaoA=
Date: Fri, 11 Dec 2026 05:46:54 +0000
Message-ID: <74ef08d41c7acf1a135b47a5f6ccde985bece699.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
	 <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
In-Reply-To: <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SEZPR03MB10346:EE_
x-ms-publictraffictype: Email
client-request-id: 844998c9-ff24-4a20-ad09-ab04f4875b9e
request-id: 6e21e172-5c24-4b48-d05d-08df574a29ad
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|56012099006|11063799006|4143699003|18002099003|6133799003|22082099003|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003;
x-microsoft-antispam-message-info: 87yHppxupIWabsxsv8HJSvSeuCf+Iotnv5EaVDS8aVWOMvQQZTAODTKCX64MK/goD+DYKK+Gahv0Ka8VRrptCJG2ezR0Dc+YU/8C8VGA6mtphp57huwRNPFlyJtNrn1mW0l/E2ELMod1YEl62/ENEkilmadS/SAScl0m/hmxthhNTuXMPrqSL1hGQAIjv9bkGredQ5PPmFnx/4wDmI8h2SRmJXYkIJtAmy3pb0sLPetys/tyfnJJXrjqEw2M/77FByTcV7L2uiMUuFpS82S4n6hqf8VnLeFeqDonHGvxxA3w+SBjjT4UNCqKq49eA0d7KJiKlkcHeSONLXNkeQwWd9Lin0EAQ7ee8HFb4TQCgrUbtGCf3fSPni3j9Q9sx2IJ8047cwEmaGjTH2h183zPxN3Z/vWPbIhG0++w8z/9w9oUsIMf7y/Kf9ENpMkYJd6SWMzSknOVCy2xJvcfq8mgMl6sqKhB8UCdCEGyD1CKfxPPMnHZs7h2csiwXyzu/n/H6iwIiQ4kWPzVnULahGcci6WECcDpU4GaCUG+hscpr4UJm2o7m/jhvm91FxZwyctlDM1rKOm9K7pOmlri6VvxF8SAE+ykrd9QMVj0y1cegIaAA1nmuv6EzHHg4BmvIX/gTQ2GyzkHA+Xde8atJbEt3PcOFIMuknZbapJoJpEqnxY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(6133799003)(22082099003)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OHFGeFVGRkdsTmhkQ24yREUrSHc1dS9yUjN4RC9BcE5PYUZUVk5oMFhVSlRS?=
 =?utf-8?B?UlZmcUFsSitvWTNmeDFnTllYTEkzL0pCZGhMcUtxLzFiVnVoLytOeWdiakts?=
 =?utf-8?B?UXRmSW5TQmk1WGIrU3NybXlQNEI4cWhGR05qcXBXUkVuNHFTUnJGZFJ2Rndr?=
 =?utf-8?B?VWI5NExOT2RxSklZSzVpNXBMaFpJRVYwTDFQa2x2cHlxNEJlN2E2Q3ljZ3R3?=
 =?utf-8?B?M2N3OUxKQ2hYbkV1STR3WnlIUndYMVdkWE44VllFYUZpWit2UDllTitKK1ZN?=
 =?utf-8?B?TkpHRURKZDl0Z04yUjVFcU9DN3hSN0haVlZvUStMQkxmVDZtbGRHenIxMW1M?=
 =?utf-8?B?dThlRk1vU0wxcUk2NzhRSTlNVWV1VEpGUUZVR1pMK0tycGgzWWNiMlBQVjkz?=
 =?utf-8?B?NEU1Sm91cGhHR3M2YTM4a3J4R21VQVpQOXdGR01mZXNjMHFZbnZJbnc2Qjdj?=
 =?utf-8?B?UFlLRUdzd3RlNk8yZXhNalhLMjZGOHlmUlVPdTAyaVdUaURyeURhbkNTWm1U?=
 =?utf-8?B?VW5ra2t0UjcvSGNiOWVuUE5WMUVvK0ZKZnFKSGFMdy9YUkFGckp5NGRMQ1I5?=
 =?utf-8?B?VkE0QUcyRmhZcm93Y1czcG9rZ0UyYjJUTnV4bTFuRU5uWHNiWTVIR3hVT2FD?=
 =?utf-8?B?NUh0S2diMnBTek5BR0orOXZQbjd5Njc4YmV5K0FnakJGTjZmaTIwbXJucHlv?=
 =?utf-8?B?TXNFeEljWC9icFEwWUtHa2MyVzM5dkJqRmFnc3lTS2dsUTlGa3hEM2VGSWRC?=
 =?utf-8?B?WFUzRnZiNXhBZG16ejVrRnlJQUdqeVBPTW43dTJxd2d0bWdFOFp2VlBrc0N4?=
 =?utf-8?B?OG5XeXdrOWpRNGJWc0UvTmxMVVdBR1ZwWWR3NDVrVzVXWFZ3TVp0WkNYeDBo?=
 =?utf-8?B?RVBkYVlGWWlpTUZDRCtLR09ROElpOG5QR2hDQzFFYXA3NWhCanRoT01FaDRR?=
 =?utf-8?B?cy9GeExkQnBLYlExTTFsYkhWR1lXcmpXNDRXdzFyTzg1c0V0NDBYNXI2STNV?=
 =?utf-8?B?OWJJdlhaZHIwcWhFd21ESDZ4WGZsY2s2bStITWJwOWx2S21TeFZ6MmhTanky?=
 =?utf-8?B?RHRpLzFSZ3VUdlM5Q3g0UTlQbG1VZFB0UDBEOGJkR3pienhhamtSV09GdGRn?=
 =?utf-8?B?OFZ2SnRRclFwMkFyQ0lyTmZuY0JwMmxYRVNkZnpUOGdUYldMaWdONWc4SDRG?=
 =?utf-8?B?REIzZUhnbTd6QkszRVJ1RDlDditWdzBXUC9Wem5mTDJ1Y2tSMDFQQklaTUVP?=
 =?utf-8?B?aC9UbkdwTW55eHlXOUlsS0pUU3JTZjl0d1hyT01udWFQUUpJSlhkc3UveDVK?=
 =?utf-8?B?c0hvOXcrbDBiY0xlSjN4K0NQZks2MjcrZGU2Z2FWV0h6ZFZYTGJJQXRxQXJi?=
 =?utf-8?B?R1RGSVBaTjdMNUg4bW9mR25LUkcxOHNIeUV6aUIrdjdnbnZZaVcranBNdGF4?=
 =?utf-8?B?S3llVFNyZ3grVG5XMnQzWHFHa3hueGRhVFRXcllZV3RadjlzR2ZuNjNQdGlZ?=
 =?utf-8?B?ZEJNblFpdXV6TC9mQUJoaG5FaFd4R1doblBRZTlVU3R1NGhBRGw5RDJwRmJH?=
 =?utf-8?B?OGdzd2xiS3hUYlFmV0lwZEpOZ0tIb2dFMjN4L1E1N2ZDVENGM1BxZGtkdDNn?=
 =?utf-8?B?SnRnNVM2ZGZwVUF3aFB0dHhndDNsZVZWYkdsN3dNbDBPOWZMbmQrTUM2eHZT?=
 =?utf-8?B?YmpMRXp2VVhzTjVFbTRNbE91T1dTNFBsODBjQjM5bXpjL2V6SlNRMUZWZk1E?=
 =?utf-8?B?YkwwYjNoZDRiMHdua3B2dVprOVM1QTR2SVVjNXRRNVBIRmIvbUQxMHh5U0xO?=
 =?utf-8?B?TXY4cnIreDZ0RC9JSnVLY2xYMTVJeWUzZWZ2a1kzckNGU2Q3RjZtakpBNGZP?=
 =?utf-8?B?L0hhZnNDajVPMU9PTVVaSU1mbGpPbXRlRVhyZWI4OGNvMW5aNmpsM3M4S0gw?=
 =?utf-8?B?TnB4VXRxak10RjNCZnRYVjdwMllpd0dEck5VVDJNTlpnVU9tbE5LUTA1WkN4?=
 =?utf-8?B?c0ZhcDNkZEdjWEFFMysrczYrbGIwWlBSWnN4RjVtSzBuYVY0K05BZUc3Z3Vq?=
 =?utf-8?B?UW4yTXl4VzVwMDJQbFY1TUVTa1R0eE44dnd2WHlYai9NUi91c1RDVWsrL21Y?=
 =?utf-8?B?YWlJcGovWXVNRkNiTThON1RqeGNtcUhOUk5xWXNQcVh0K1ZqenBHa01TWGl1?=
 =?utf-8?B?UDV3cnZmOFliRExRdnlPV1hXejNzK0JsL0kxelY0T256alVab0x5YzNxcHRn?=
 =?utf-8?B?UnEyRSsrWFhtMzFBY3VSV2gvVU0zeEJLK1ZQMVAvR1pMYmUvdWpXeGVwejMy?=
 =?utf-8?B?dUhzaUw0dDBXcHlhWVJvMVVmVWxnZmFjMEp1UGR3Myt5RXFnSlJIKy9tWXZj?=
 =?utf-8?Q?4RDFQrva1oWQqTac=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7022F423F3125C488AC1D2230295F6E6@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: om6S/vVh6eUrMPSWn/u6VtFZxrdJDUf8tGQi50hed442MrzuYUmbiINYXY/XvKF4vP9QysubSodUwYsZRi4fzFexG54cFbkKqzKimr6XEXX08Ue+7M3ln9fM5+xmMEfotZ5XXiCoo57PVQb9u1trLUcNRnILUNY6ZaZ+tG+4uCuWgXYrEgLi+YOn+XbxjZQFduKoZWaE42Vvls+YzhvOxNMZMqUgz8h/+sHhqB3hVjQph/2XE7A7tijSHectfsqmUKfEcDdYcXyCVYW77lqmyq22k07nZM/dm5/dwaJ/1EvwWpWwCw3t2PzQzVx6GoQ462sGgjl5GTiRjj5oc8GidA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e21e172-5c24-4b48-d05d-08df574a29ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:46:54.8339
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OXqjCFm4n0Ecp3k8kUJQjH8mOFQfhlRJDw0+/Wuvq7PrdOWvALu0h2HK3OYJCRWpCnE6T6ON/EpndFTgM71AHr5xGZSgpK3C9y4jbPs/P9s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB10346
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDEwOjIyICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi81LzI2IDk6MzMgQU0sIENodW5mZW5nIFl1biB3cm90
ZToNCj4gPiBDdXJyZW50bHksIHRoZSBwcmltYXJ5IGludGVycnVwdCByZXF1ZXN0IGFuZCB3b3Jr
IGluaXRpYWxpemF0aW9uDQo+ID4gYXJlDQo+ID4gaGFuZGxlZCBpbnNpZGUgdGhlIGJhY2tlbmQg
UENJZSBkcml2ZXIgKHBjaS5jKSwgcmVxdWlyaW5nDQo+ID4gbmhpX21zaSgpLA0KPiA+IG5oaV9p
bnRlcnJ1cHRfd29yaygpLCBhbmQgbmhpX2Rpc2FibGVfaW50ZXJydXB0cygpIHRvIGJlIGV4cG9z
ZWQgaW4NCj4gPiBuaGkuaCwNCj4gPiBhbmQgcmVxdWlyaW5nIHN0cnVjdCB0Yl9uaGlfb3BzIHRv
IHByb3ZpZGUgYW4gLmluaXRfaW50ZXJydXB0cw0KPiA+IGhvb2suDQo+ID4gDQo+ID4gU2luY2Ug
dGhlIGludGVycnVwdCB3b3JrIGFuZCBJU1Igb25seSBpbnRlcmFjdCB3aXRoIE5ISSBjb3JlIHJp
bmdzDQo+ID4gYW5kDQo+ID4gbG9ja3MsIHRoZXkgY2FuIGJlIG1hZGUgZW50aXJlbHkgcHJpdmF0
ZSB0byBuaGkuYy4gQmFja2VuZCBkcml2ZXJzDQo+ID4gb25seQ0KPiA+IG5lZWQgdG8gZGlzY292
ZXIgYW5kIHByb3ZpZGUgdGhlIElSUSBudW1iZXIgaW4gc3RydWN0IHRiX25oaS4NCj4gPiANCj4g
PiBNb3ZlIHRoZSBub24tTVNJLVggaW50ZXJydXB0IGhhbmRsaW5nIGludG8gdGhlIE5ISSBjb3Jl
LCBkcm9wIHRoZQ0KPiA+IC5pbml0X2ludGVycnVwdHMgY2FsbGJhY2sgZnJvbSBzdHJ1Y3QgdGJf
bmhpX29wcywgYW5kIGNsZWFuIHVwIHRoZQ0KPiA+IGRlY2xhcmF0aW9ucyBpbiBuaGkuaC4NCj4g
PiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1bkBtZWRpYXRl
ay5jb20+DQo+ID4gLS0tDQo+IA0KPiBbLi4uXQ0KPiANCj4gPiDCoMKgwqDCoMKgIC8qIEluIGNh
c2Ugc29tZW9uZSBsZWZ0IHRoZW0gb24uICovDQo+ID4gwqDCoMKgwqDCoCBuaGlfZGlzYWJsZV9p
bnRlcnJ1cHRzKG5oaSk7DQo+ID4gDQo+ID4gLcKgwqDCoMKgIHJlcyA9IG5oaS0+b3BzLT5pbml0
X2ludGVycnVwdHMobmhpKTsNCj4gPiAtwqDCoMKgwqAgaWYgKHJlcykNCj4gPiAtwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIHJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgcmVzLCAiY2Fubm90IGVu
YWJsZQ0KPiA+IGludGVycnVwdHMsIGFib3J0aW5nXG4iKTsNCj4gPiArwqDCoMKgwqAgaWYgKG5o
aS0+aXJxID4gMCkgew0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmVzID0gZGV2bV9y
ZXF1ZXN0X2lycShkZXYsIG5oaS0+aXJxLCBuaGlfaXNyLA0KPiA+IElSUUZfTk9fU1VTUEVORCwN
Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBkZXZfbmFtZShkZXYpLCBuaGkpOw0KPiANCj4gVGhpcyByZW5h
bWVzIHRoZSBJUlEgKHdoaWNoIGlzIGZpbmUgSSBzdXBwb3NlLCBidXQgaXQncyBhbg0KPiB1bm1l
bnRpb25lZCBjaGFuZ2UpDQpPSywgd2lsbCBhZGQgaXQuDQo+IA0KPiA+ICvCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgaWYgKHJlcykgew0KPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIG5oaS0+aXJxID0gMDsNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoCBnb3RvIGVycjsNCj4gDQo+IFNhc2hpa28gd2FybnMgdGhpcyBkb2Vz
IGEgbmhpX3NodXRkb3duKCkgYmVmb3JlIGluaXQoKQ0KWWVzLCB3aWxsIGZpeCBpdC4NCg0KVGhh
bmsgeW91DQo+IA0KPiBPdGhlcndpc2UgdGhpcyBsZ3RtDQo+IA0KPiBLb25yYWQNCg0K
