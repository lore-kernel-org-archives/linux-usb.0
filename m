Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968143;
	b=x9JmXMYdVUG5q6h2F7N0wP+3JrvcdZYHcIieUAKNTrE3rmeS5RaI56j39OwJYozsHJOf
	 aXNZB1Q7YZi51cA0hVEZWvscUZV6K0BRfeqacNqZ1zzQcJgVCrkznwpmdRvmL+rloGt8i
	 3KWUP4YiH23xeVY9H8SEbodqlNh9XRBC4KZlJHZHEbbMrA3hcPK5Oozjfze6JhSpCOVZM
	 NCifXvERUx62+h2rHgrMEKB6lA6vyIS5YKpRFAvVY40qx9D9y6relxTF8jk+94Lr3iDVk
	 aw53IUy06zVcHfzEItdImbgOnRSfMBRK9vOWxNR5kaYZsVli870MuErLjSbauPgPu1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968143;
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
	bh=HQMbTCvwePx/+oHBVf/G8jEk/RjdgTcfMyMYpmTCVkc=;
	b=xhtZsycJGiXYqtDxjN7SC/V1PgsUwTBl6KWotnZWX455c0kBDH9JEQhrJ2puoWNiuVLI
	 wyVloOpmiP3ZEL0AeEmnOBvK/QncKV8+/nWv//22st3QIAaPVrQDOIVlCbI4uIxtgblpV
	 gYZ5i5GkKeyF/r9LCmMKNeDjNHN9QqILz9VlZtRofDYf3yVlN0e6YXrxS/cAE9fzc6R71
	 7kZlXJDJyVsnChI2PTw3y6c9BAkpwPd6kKvwXFs9pypMsaOud/Zao3hFcbUwjMBe5XVMa
	 9/vVij9LIfDwy87Uhjr8Fei1f2z4zge0HmfooC8G2sAbYSIK+RyNkqR5mzkRrVDgMzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DJXnh7tu;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=Zpq7dVHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECF1606A31A;
	Fri, 11 Dec 2026 05:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DJXnh7tu;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=Zpq7dVHo
X-UUID: 8f76df06f52611f1a7aecdb2598be72c-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=HQMbTCvwePx/+oHBVf/G8jEk/RjdgTcfMyMYpmTCVkc=;
	b=DJXnh7tu3TAirxo+h6DFFN+sPW90BUgLjpOV5p12g171ACSl94RSfo2Aa7p7RpMzOdCZVrNy9ZuY+WH/EB5RcmGRN4dDyT+YGItHGFIr5qHglFSc1yXBj/m03qfOHGPdfCXVbUvCCMMx+Y0hjCAYsE2/vIOxmxpWGOXQlBuAi7M=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:63bba557-440d-4f58-9bc7-33f7891a44ed,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d3d430d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8f76df06f52611f1a7aecdb2598be72c-20261211
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1341393956; Fri, 11 Dec 2026 13:48:58 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 13:48:57 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 13:48:57 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QflIl9ogj/xc9qSXkK6QBdPVg404P9G+GUgHVtlMOjY+tp4XzTJyBiQ30y4VY0QtQ6f+fWYYsLw3Oml14zei6mK82ohvzyR7i9ACv8/FAawZvTbuI9CliVSXVm9wngSVUU5UX/2VFzeOKda0JxPZ4iw15NwsbzDk6PnIBViC736bjro9qJlrxbXe0mUzwlspkPIIaDx/3nZcBKaRsc2nBdesQ7p2REJg50s+M1M6t3+6aw04qtFhxplkbFHir/tOb+gRrS/KXgWfCTHVwjpujdHa06RTjlqnY2V9kqyIiYC0comgwheSLFxeWi5AhU4zEoeE3Xt8NQmpddO35Z4SvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQMbTCvwePx/+oHBVf/G8jEk/RjdgTcfMyMYpmTCVkc=;
 b=srbXfgOq9SE+XTh+b7LX3E8TSSbtCAtdNG3hhrsQzKIc9F0RU1Ch25NDXHo4h/P/m+uz+qMHE3tXT/IDPPUbAoidjIoJb1AK1u7SXlI4soH6znvmPr2aVq/owvYNSc6MZqxV7VuHXp99AEgCdIzHpw9qnRxbgOjvSODY+YDzido4nBNvoRdarIOXjkEIg9KGD4CQgFkZJhdaRiFePoI/nAUN2qmJIj0vc3UaUraVpfv4CQ3d9RWhc2ruCzHP7jnmpu21YHVdUJW5fmkg5TT2AapiPvsZIBix16UqSWUY4hC9MiPvjK4mqIacxqoSy4RLUfYUy+NsSsvgIUvT9HhOzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQMbTCvwePx/+oHBVf/G8jEk/RjdgTcfMyMYpmTCVkc=;
 b=Zpq7dVHosmCDPX0j/RbiY/AlqZGRyoOnX+o1easyrjFNBxuWgamQH87xfH2CGNTWsqoFpa/SzF9O2XU7UwSIMK49Z64lnwtuGo+mn2xXVbGIyUsJ4VTrlVVF7CMwkwl10gMT0wUe0zEEff6+RjVTLhQmbjvJnf1om6rUL2ecy1k=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SI3PR03MB10080.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 05:48:55 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:48:55 +0000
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
Subject: Re: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI teardown
 into tb_nhi_remove()
Thread-Topic: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI
 teardown into tb_nhi_remove()
Thread-Index: AQHdhJNmKkTbJcVFH0agHGOGgvjsB7dWOEGAgAElM4A=
Date: Fri, 11 Dec 2026 05:48:55 +0000
Message-ID: <a92da8db8e1ceabf686826464ee88b06d1d7024f.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
	 <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
In-Reply-To: <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SI3PR03MB10080:EE_
x-ms-publictraffictype: Email
client-request-id: 91804d81-a612-4f2d-a46a-7b12fb9dc38f
request-id: cc71a490-3079-4a6d-f6f7-08df574a7167
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026121527099003|56012099006|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|11063799006|4143699003|6133799003|261021121427099003|3023799007;
x-microsoft-antispam-message-info: baZult2kJd+KiQUERsAOeU+01545sFGtrXnHWICHqXxbB/JiCuuZfpj7ZLhXkSspid8WJDEk6cXWkiNBsq4oVxHURzdeIAmUXIgkKVNZD1owd7NDd20pmbXfvXFxTkD615AlJbKRqIYnR4WPsXG1J4nKZ67EPORWTYF+Fkg+93Nlk9vWPehBJb1jiX5j33xIWEzZ9yW5d2oe8L7ZC0zfGBbTyva9ywfAd8qzzTPssC+qQwawoeXhphK7TIhiwTuLcJDu5B/EulDUULUC1wYCDDOUDkeqBxYU9Ao1/eLLDvUWs+PdNqMZFUGALBp1ul6Hr5/gWSHzFT9DSCrBOYZJWPCllrLFi+CuBSEMNmiTFwtqXQAdxqZpov+J8ELqnTYFQipiUPab5qg8RWUfhChDyAtWhDtNoZ5413zV2rDv+81GtOZMI3tL2i3j3ku2n9yuVKWACXHaJ9ptroOfkmbhNm8Fa1Pmpi3F4b3G1nLjktt+J4YeI5E/NmkTDhUEe38HIQ3NCA1MiKAIkNFMyxbNsB2CJ/aG0CiQIV/BDepYTk7u9be1zx16gde+frwR2s63urmZ7G5ktpN2h3vhlGhNZ97nuJ07CGuZQZ/E5RZ8hCbr7aDl04NtltjquQbxMYLX6lcOC3f+zfs43y2NpwHpKdKsyvik5HhOVDLNCkQMG6A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(261021121427099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bHNqV05abU5OdGk1aTJFUXdaZDBCOXpnU0VUbnJ6b2tFMlJZRGlRMGFoQ0s3?=
 =?utf-8?B?WkgwQ3RObUJocjQyamVZSmxCS3V5a2VkU2M1WTF2eUpITGFmNnRaRVFqNy9l?=
 =?utf-8?B?c1NWenNEQWJHMFR3V3NreFZtREJDMms3MlJqMWtPaXJNeU52bGVKWmo4eDFa?=
 =?utf-8?B?cVdRL2FJcVF4MDI4aXhOelVTSXRFTUlEMzluSWVCRkdoVnR6UElRK3pkL3FU?=
 =?utf-8?B?TmxMektSNUFlYXdyMXJKTXAwRERVdFhEdWk1VTZ5Q1pJbjJyanoxaS9QTGZw?=
 =?utf-8?B?aytubjNEdEJjZmxYUkU0ZUJienpmSHMyTjFDaW5zalJZWlVRZHF1RHpMZEU2?=
 =?utf-8?B?MW9GY3hwbFNYdG1IMkliT1duQU0rUjd3QVRkZG96em9wMktRdkhobEFONWtn?=
 =?utf-8?B?NFY4WkRSZ203SThTd3MrdEQ4RTZWNHpRNmJScS9uZmI1anAzaWErYlNVclpT?=
 =?utf-8?B?WTE4T2d3MHY1U0JvN0NxcWU4eXpvRzlWYUhRRGNMWGVRc1RVOXdPM0ZkU0o0?=
 =?utf-8?B?d3NCVVBHdkUrelY3elBhRys0ZUpwdnZ5T1JTeENLQVJvYmVPM3NPU080UEww?=
 =?utf-8?B?SWFWYzZxU0tPSjRkczZHcWdpa0dCSzNCNlZnYXJVTzFHQzgwY2NtOTJFNmVs?=
 =?utf-8?B?WnNsY21PRkorenF3ejI5M1JSUTVDMHdJZDlWWE5LTFhvRElOUjhxRHdhdU9z?=
 =?utf-8?B?NXUwc3l4UFdxMmRKa3luYnBBS0lPTVVNamhnVmJjNzFuQlo3SFZoSlJ5SGxj?=
 =?utf-8?B?UUZpNVk4RXdPOFZqV291YTVsSUV3bVR0R2h3K1lHMlpVM0QvSmVPaVM3ejBt?=
 =?utf-8?B?UEFNY1V5T0lHdXFWaHhmcmkydkx1cXUvK3Q1eGVkTng2OFNpRHk2V1J3SFpI?=
 =?utf-8?B?RFlJNVQwZnBYdUkweTdsbzJuT1RlWjlYM0NIdGhhWnVGUUJmU0pORlRIZUxx?=
 =?utf-8?B?QWE0VkxYRFpxcHdXMUpCaTFqaENEY3Jhd3NrZzNOaVpJWnJJSS9sOWQ3VEFl?=
 =?utf-8?B?TFdDQ2VPaG1FVGdCa25pM0E4VjRQMUFuRG5WZkZlMlMxbUV5SGM1dlNOOHNR?=
 =?utf-8?B?M1FUOUJuQko3UEcxcHlXVnRESlI5c1dteEdsTE9NOEoydmtQc1BtbTY5c3Yx?=
 =?utf-8?B?MjNndU9MMjFiT0lpeWFlaWRudTJmTm0yVWg5cCt4NFZERE1SWU0xMndJUzc5?=
 =?utf-8?B?cnFDa3NHRi9sVFdubnFJWlAyL0JVd2J1ZXhZdlhlcE5UUVFLb2xFZXVHU05X?=
 =?utf-8?B?cXpvcEd0SmR6NzBGV1NqQnh2elFjOE5ONkF5RGNDamxOQjBxYk51L083ZHVL?=
 =?utf-8?B?V1hLUE1KcFQvb0RRSkZqMXBNdmU4RllJb29mNXBOMW1lVkwrVnNpTTU3Smk2?=
 =?utf-8?B?WTZ4THB5a0ltUWpNSldQMElkRjlhS0ZNeVFkSGN2RXh0SXN6T2RpcHJaVzA4?=
 =?utf-8?B?YVp2M25ZQnRNU0pmK0ZTWDNER2hWT2V3VWhHTjE4NW0wTHZvRW9nb25HcGpq?=
 =?utf-8?B?WWdmZjJHMmdnYWxTMmhzeWFBb1gyL3FPbGZ2UUZZbW8wbjRLYVp6V2ZValRt?=
 =?utf-8?B?ZzdrNzhTZmNLTHY5WldTcGRrRVJmdnlXR3JBUE1TVTFZSzdnRDZUVUx2NmlG?=
 =?utf-8?B?Zmh4SytNckRkNnExUlpYYjdiUWJhODBWSThyUTVnK1RJbzErMjd4K2ZkNUl5?=
 =?utf-8?B?YjFrR3MyVFVSU1RBb3NLaE1zeTZJSjRZR1QreHU5N2Y1a3JnSUtNTXhFZ3A0?=
 =?utf-8?B?Z0d3Rzl3MnpNRFV0Z0FhNWtBUjNCZCtEc216UmFHSDZTdko3SGdyOERrZGNp?=
 =?utf-8?B?aUJON2lVNFk0RjUweG5jYXNwd1M2ODByQUVkbXhpTlp0aDdoOW1pdU1kbkVI?=
 =?utf-8?B?UG0rUDMzSU5iaFhhaCtvTVp5ZGh3MWFxbDFoSUdxNzRIUDNqVXNtaHhTUUE2?=
 =?utf-8?B?NS9SbDd6WEpMNlpzN3B0ZktsNFVNY1ZLQmJuclRoZDZHL1R3bHBSY0lsdlhj?=
 =?utf-8?B?RDBVYjRYdjNFNjVaTEtTeWpSSTdwMEVkQk5ncW9NR3hobTdHeStCdnhuamMy?=
 =?utf-8?B?UDVMZmtmcDBXc0Vxa3RpQU1VakxTM1VLZkcyaWhLc3NOMHVmQTZqQVg5U09R?=
 =?utf-8?B?RjhRR2pvRnhCdFlFNlJ0Nnl6Mk41L29LTm1qVldrNkVEMi9Ub01ZUEpKN3lP?=
 =?utf-8?B?b1VvdWM0aXNTaFBVbmc0dE84MnhHWE1YNWNJWUtTaSs0NUxsNVRYM3IwSEgr?=
 =?utf-8?B?NkxWNVVaby9VcVJ5ckR0UmlrTy9tVDdEaHVQRlBZSnB3U1ZadTNQWG96VERa?=
 =?utf-8?B?MlB5eGpkbysvVlFhc0tWSVltejFSVzlSc290bE5xMFVmcHd5aXBXM0o0WmRl?=
 =?utf-8?Q?kvNuhnh0P/XAfyos=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E670F02A4903DE41BE4F985B9D3935E0@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: hsxZsqr/AVr3uoegin4Ni+pISMqGseYdlbMh4tKCQtSHTN4n5IZrbeNhGJhQThi/Y1c897svjrNDfsr+UL2TmwncIlBHlEjm2SDF4qMHrk2uuhYrYebS6lnld5anyaP+Ve86tRSS8qJqhOxy4wYGaUhuHOWaX3gL1GAecWJKYYSevsPmygagbIYWAxq2iJC8rJ++99Yf/mSFAUvxieR8iAwrncfXIIpZCsOJUXY/SrWb/KXCfGwglx7dQ4GPQUTjt81UAurR91mwDB15G2O4BSddLk1/niBw5stqCllyMgJa3izANDqUQujXC6pl77nNi0TkoQZUpWIlJjyrrDUjOQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc71a490-3079-4a6d-f6f7-08df574a7167
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:48:55.1515
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ACkwgTWpW8I79i0LAJ+DGVGsG+TrJQY8kug8IrLNJ0gcOZMM1urly7ltSeM04PZabYOPgjnkQbrvEzzHC1xOTu+OVEslFQ2N4Seg1K3qbEA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3PR03MB10080
X-MTK: N

T24g5ZubLCAyMDI2LTEyLTEwIGF0IDEzOjE5ICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi81LzI2IDk6MzMgQU0sIENodW5mZW5nIFl1biB3cm90
ZToNCj4gPiBDdXJyZW50bHksIHRoZSByZW1vdmUgYW5kIHNodXRkb3duIHBhdGhzIGluIHBjaS5j
IG1hbnVhbGx5IGRvDQo+ID4gc2V2ZXJhbA0KPiA+IGNvcmUgdGVhcmRvd24gc3RlcHMgd2hpY2gg
YnJlYWtzIGFic3RyYWN0aW9uIHN5bW1ldHJ5IHdpdGgNCj4gPiB0Yl9uaGlfcHJvYmUoKQ0KPiA+
IGFuZCBleHBvc2VzIGludGVybmFsIHRlYXJkb3duIHByaW1pdGl2ZXMgKHRiX2RvbWFpbl9yZW1v
dmUsDQo+ID4gbmhpX3NodXRkb3duKQ0KPiA+IGFjcm9zcyBmaWxlIGFuZCBtb2R1bGUgYm91bmRh
cmllcy4NCj4gPiANCj4gPiBDb25zb2xpZGF0ZSB0aGlzIHRlYXJkb3duIHNlcXVlbmNlIGludG8g
YSBzeW1tZXRyaWMgdGJfbmhpX3JlbW92ZSgpDQo+ID4gaGVscGVyIGluIG5oaS5jLCBhbmQgbWFr
ZSBuaGlfc2h1dGRvd24oKSBzdGF0aWMgdG8gbmhpLmMuIEJhY2tlbmQNCj4gPiBidXMNCj4gPiBk
cml2ZXJzIChQQ0kgYW5kIHBsYXRmb3JtKSBvbmx5IG5lZWQgdG8gaGFuZGxlIHRoZWlyIGJ1cy1z
cGVjaWZpYw0KPiA+IHBvd2VyDQo+ID4gbWFuYWdlbWVudCBiZWZvcmUgY2FsbGluZyB0Yl9uaGlf
cmVtb3ZlKCkuDQo+ID4gDQo+ID4gU2lnbmVkLW9mZi1ieTogQ2h1bmZlbmcgWXVuIDxjaHVuZmVu
Zy55dW5AbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiANCj4gU2FzaGlrbyBoYXMgc29tZSBjb25j
ZXJuczoNCj4gDQo+IA0KPiA+IEBAIC01NjgsMjEgKzU2OCwxMSBAQCBzdGF0aWMgdm9pZCBuaGlf
cGNpX2RvX3JlbW92ZShzdHJ1Y3QgcGNpX2Rldg0KPiA+ICpwZGV2LCBib29sIHJlc2V0KQ0KPiA+
IMKgwqDCoMKgwqAgc3RydWN0IHRiICp0YiA9IHBjaV9nZXRfZHJ2ZGF0YShwZGV2KTsNCj4gPiDC
oMKgwqDCoMKgIHN0cnVjdCB0Yl9uaGkgKm5oaSA9IHRiLT5uaGk7DQo+ID4gDQo+ID4gLcKgwqDC
oMKgIC8qDQo+ID4gLcKgwqDCoMKgwqAgKiBPbiBzeXN0ZW0gc2h1dGRvd24vcmVib290IGZvcmNl
IGEgaG9zdCByb3V0ZXIgcmVzZXQgc28gdGhlDQo+ID4gLcKgwqDCoMKgwqAgKiBjb25uZWN0aW9u
IG1hbmFnZXIgYXNzZXJ0cyBEUFIgb24gY29ubmVjdGVkIFRodW5kZXJib2x0IDMNCj4gPiBkZXZp
Y2VzDQo+ID4gLcKgwqDCoMKgwqAgKiBiZWZvcmUgdGhlIHJvdXRlciB0cmVlIGlzIHJlbW92ZWQg
KHNlZSB0Yl9zdG9wKCkpLg0KPiA+IC3CoMKgwqDCoMKgICovDQo+ID4gLcKgwqDCoMKgIGlmIChy
ZXNldCkNCj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG5oaS0+aG9zdF9yZXNldCA9IHRy
dWU7DQo+ID4gLQ0KPiA+IC3CoMKgwqDCoCBwbV9ydW50aW1lX2dldF9zeW5jKCZwZGV2LT5kZXYp
Ow0KPiA+IC3CoMKgwqDCoCBwbV9ydW50aW1lX2RvbnRfdXNlX2F1dG9zdXNwZW5kKCZwZGV2LT5k
ZXYpOw0KPiA+ICvCoMKgwqDCoCAvKiBSZXN0b3JlIFBDSSBkZXZpY2UgdG8gZm9yYmlkIHN0YXRl
ICovDQo+ID4gwqDCoMKgwqDCoCBwbV9ydW50aW1lX2ZvcmJpZCgmcGRldi0+ZGV2KTsNCj4gPiAN
Cj4gPiAtwqDCoMKgwqAgdGJfZG9tYWluX3JlbW92ZSh0Yik7DQo+ID4gLcKgwqDCoMKgIHdhaXRf
Zm9yX2NvbXBsZXRpb24oJm5oaS0+ZG9tYWluX3JlbGVhc2VkKTsNCj4gPiAtwqDCoMKgwqAgbmhp
X3NodXRkb3duKG5oaSk7DQo+ID4gK8KgwqDCoMKgIHRiX25oaV9yZW1vdmUobmhpLCByZXNldCk7
DQo+ID4gKw0KPiA+IMKgwqDCoMKgwqAgbmhpX3BjaV9yZWxlYXNlX21zaShuaGlfdG9fcGNpKG5o
aSkpOw0KPiA+IMKgfQ0KPiANCj4gU2hvdWxkIHBtX3J1bnRpbWVfYWxsb3coKSBhbHNvIG1vdmUg
aW50byBuaGlfcGNpX3Byb2JlKCkgbm93IHRoYXQNCj4gcG1fcnVudGltZV9mb3JiaWQoKSBzdGF5
cyBpbiBuaGlfcGNpX2RvX3JlbW92ZSgpPw0KTWFrZSBzZW5zZSwgd2lsbCBkbyBpdC4NCg0KVGhh
bmtzDQo+IA0KPiBQQ0kgZGV2aWNlcyBzdGFydCBmb3JiaWRkZW4gaW4gcGNpX3BtX2luaXQoKSwg
d2hpbGUgbm9uLVBDSSBkZXZpY2VzDQo+IHN0YXJ0DQo+IGFsbG93ZWQuwqAgTGVhdmluZyBwbV9y
dW50aW1lX2FsbG93KGRldikgaW4gdGJfbmhpX3Byb2JlKCkgc2lsZW50bHkNCj4gb3ZlcnJpZGVz
IHVzZXJzcGFjZSBwb3dlci9jb250cm9sPW9uIG9uIHBsYXRmb3JtIE5ISSBkZXZpY2VzIChjb21t
aXQNCj4gInRodW5kZXJib2x0OiBBZGQgcGxhdGZvcm0gTkhJIGRyaXZlciIpLCBhbGxvd2luZyBy
dW50aW1lIHN1c3BlbmQuDQo+IA0KPiBBbHNvLCB0Yl9uaGlfcmVtb3ZlKCkgdGFrZXMgYW4gdW5i
YWxhbmNlZCBwbV9ydW50aW1lX2dldF9zeW5jKGRldiksDQo+IHNvDQo+IGNhbGxlcnMgbXVzdCBr
ZWVwIHJ1bnRpbWUgUE0gZW5hYmxlZCBvbiBlbnRyeSBhbmQgZHJvcCB0aGUgcmVmZXJlbmNlDQo+
IGFmdGVyd2FyZHMuwqAgVGhhdCBjb250cmFjdCBpcyB1bmRvY3VtZW50ZWQgaW4ga2VybmVsLWRv
YyBhbmQNCj4gY29udHJhZGljdHMNCj4gdGhlIGNvbW1pdCBtZXNzYWdlIHNheWluZyBiYWNrZW5k
cyBvbmx5IGhhbmRsZSBQTSBiZWZvcmUNCj4gdGJfbmhpX3JlbW92ZSgpLg0KPiANCj4gS29ucmFk
DQoNCg==
