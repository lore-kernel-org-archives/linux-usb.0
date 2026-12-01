Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115243;
	b=pp8bvVz6kQ2V5tGoRWiCqj/+eYDch4XtCjwt6r3A5BODTb0ajhwLAxWDYGDimurTiV3c
	 BWcQvWeUBM+HYcwIFHlK2pp59TJROKAeOb6aDjRZq9RYYSXEzRvMp7wdpI/WDZqv2+qk2
	 9cwsK0BFah/B6+hE9SZnYEsqhaliV4DUtqxpCoWZJ1eOWJ32XDhXu7a+tOuFu4W11xTY6
	 kzkXjyU6uN/CR2vhgWCe8J9hR1Oq/Z73xvK3zt5DSmvMsbyIs+bsL6cdRRPbbKCwPZWWQ
	 9i3TU/gaO1daBc6nKSSNUIxM4pwmrpK/y4jMzZ8DRgGvqWgaPebILKEsOXwmiBT/3WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115243;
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
	bh=3YO4y5o5eL721RHu+exocxPsq2RbiD6/CePGRNm8qs8=;
	b=k6PRqwwN4/o9SQ+n+nRSFygbXUOIdSPMmOtJFb1mM8XREbhbFIqv64+e88alLkfCQ9Gf
	 8j4Tp+1WsttzB55IYj3CZDFdo/A//vK1/wZx/kw0Nhiz/GeAO24GgeRWkqaniA0FQYrbC
	 CwxIUiTIgECe//BE4QWH6Ao3xkWeOni3duw1ta7TnUOXmmdMxyWqZJc9+BxbPP658vn9Z
	 S3bLnsJrCK9F7fowoYsz+R9jtlh/j7qpTD69pqhCqko+MZJVH0TiXzOpRFCp2FoP49HMH
	 gi0lMrTUN9WFgs5R6WpJXskpnGVatz+Fg0UTgRjWlrfWq3ruPPiXBxKTkMhE7e09oEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=R8ccKEkZ;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=mtWZxJCi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88057606A335;
	Tue,  1 Dec 2026 08:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88057606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=R8ccKEkZ;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=mtWZxJCi
X-UUID: bcf88af2ed6411f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=3YO4y5o5eL721RHu+exocxPsq2RbiD6/CePGRNm8qs8=;
	b=R8ccKEkZldSVVOb63ktvQaUOnueXsmPUVuZjTbeXXoS5VpO1lCP75c533cTP5z2q8w7o/5ahFrinA22I1vnr9XGUEo2XU1PBdBQ7khVzDpwUzziTYsx93ew0SPRtY5aU+vK/oOVoxGOy2FeaNRDtpeJ/zazUPzYjwSnPFXDZi1Y=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:b6816b68-5018-41d5-8c51-e4de3a7920af,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:57804e1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: bcf88af2ed6411f1a7aecdb2598be72c-20261201
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1633070175; Tue, 01 Dec 2026 16:53:54 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 16:53:54 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 16:53:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+wkF/gLFOr8eQwRbYxMZhLUx5LAi2Tk8rNzMj5RWNDnwRGHObk9DOMOtBnyW3Xp5JX/gN1lSIGW9PhbeXLx6ynN8JPZZ8aAt52QfNzpIx79KbhjAnn+6Vl48w2PZyV1OFJDb9rH3vwdO1873z1wa5O+/BosLQWjmp++BaJSGIez3baIaHYq8y7TmoysgNqH0JXhZasifW1nDIz3LPmt5A1E+PuklyVUTV3AI6aQRy5tL0++Ry4uLEJJqckxq2/YyM7Xvoz3tFoKFcDP7VXUuqqvpxD40/1ZhZ0Cb7iZJVfbi36jQL56VBnm0NYj4vyY8N9AoGvM6mKol9iuyRK06w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3YO4y5o5eL721RHu+exocxPsq2RbiD6/CePGRNm8qs8=;
 b=P8zy6/1acvJxfKlNP50+mRLY2Iyg9JH2aLzQ9RmDs/8y7JtQonyH7ye2H/MyRKa7ERaIQezT867Db6ZejfMLJxYGHXaBrX/mUW1+eCptMdv64kaPZnBCqJOSHWE139T7WNjBtilylby5ilbkMegqlvssaOTzT/GhpgUZP51/z82o450fHYBRru//wWEWdIlurjR21izoXDOEWMGzjyH2e1nPrn15v6jDWjh4g9bF64N0E8zNM8IrxDnNtyA+sWiCeHEw/jByZsyQTqRImLWRRsZ+a/8mi2Oy3+twok7FBXbPx8i4XhlBdKQoH92A+Ssq40zY7wcuqmeDCtW5A+xjww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3YO4y5o5eL721RHu+exocxPsq2RbiD6/CePGRNm8qs8=;
 b=mtWZxJCiHsAkLytwjwKjXy1ZgQj0T+Dad0QO6ePEFVh9fw9pPcDROJZ9MUS0SO/9tZw+03OS9xTXgon/LI/76XYhMgz0MpUifMP900AACXVaj0dAeXQ4nmL7mR6ZrILakKnUVEaG/J+zzsUw/ws6EaQmW8bepgKrg+Hnsl0gU1Y=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYQPR03MB9553.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 08:53:51 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 08:53:51 +0000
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
Subject: Re: [PATCH v3 5/8] thunderbolt: Add platform NHI driver
Thread-Topic: [PATCH v3 5/8] thunderbolt: Add platform NHI driver
Thread-Index: AQHdez8NNNxH4o5A+kCbrUsU3oyW3Lc9YhCAgAqKaIA=
Date: Tue, 1 Dec 2026 08:53:51 +0000
Message-ID: <179ff0bf02ae2f815ac48896bcb605ad16cfd88a.camel@mediatek.com>
References: <20261123113705.2297329-1-chunfeng.yun@mediatek.com>
	 <20261123113705.2297329-6-chunfeng.yun@mediatek.com>
	 <20261124155551.GQ229695@black.igk.intel.com>
In-Reply-To: <20261124155551.GQ229695@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYQPR03MB9553:EE_
x-ms-publictraffictype: Email
client-request-id: 26b27b34-7b7d-4d3c-a175-f6b1e1547581
request-id: c44c5036-7fc8-4dd4-387a-08df4f889f3a
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|376014|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|10067099003|11063799006|56012099006|261026121527099003|261022075727099003|261028144727099003|261026140227099003;
x-microsoft-antispam-message-info: BRFsi6aHkCwaQEsHoOfPfpEfNL9197STZymIuBppIxcwIRax+LpBBeemzdaRWkHvm4+O+KHz2BXJQ6Hxk0R3QnyzF5ZlpvrFXCxFHQfxq/agIWklbYTo+2FhQtgfA4YXQVYWvxvUbUQ9y+l4KZs3zOsFHuvkIKy1e437o/XyTI/Tmv4xC7MeMCREFwZqSdAySCy9fh3sjOwHQsCug7Rtf3yUozLbLWLZ+dUw1zk4IbLgbzqu227NIPeWEK+1kyKuUOd2QxXSabgpZ1m6uANzPcUvs89jr2gC+FiwyTyGWhOUi9XN+p4pCaHKi+tyQMWbGFOGvO3232em8/AzFyrjJ1r1j3axyRhhlfRDMlD9XhSD5F7kIzUKugdNJ5YecNK/ZmrLDpX9sugLSQyzFEs9TQcz5iG1i1LlNuULLQu283+rAU34byieK0Hl7/IMw3Z213yqOCsMkefphm8MEm2Pi2xU3oCtwDKbYy1AhBR6nYMWTOhiLUdcvpfkCc0IRL1SczAADdS4RkfyJISRay1+WeMKkOParqKucH8CKBJjtEopF8PWoJS+3VrIOLYFmYVMOfL1GAWQi3Liur3cH4nMEkP3hQqqeREOz3zDT+RPCGT51QmVE88y2C6fgxrchAxkJEo59PpKrJPvmlDUnWk4B+m4uPDc+1mcxoZqbyQgFXQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dFJoMXVOb21DNEVXUmt5R2RUNEM4L2srQ0p6YUlGM3FLOENzMUZsUzZ5bWQw?=
 =?utf-8?B?MnUwM3AxVTJ4NUVGM2pTdTdDdzZ5WlRsVDlwL3E4b0N5WWVBOTlPOFIvVDhi?=
 =?utf-8?B?Ylo3b2JDczA4NlpIbUxIZ1FPRy9vR0xrMzY2UFBrWU1MdWxpMERRMlNnL2xO?=
 =?utf-8?B?cWd6ZjZUTmhoSCt2WmgzMTZQVDdIY0RSbVBmQlEvLzZTeDhDSVZBaGRkd010?=
 =?utf-8?B?SzZhM25mNzFoZGJTUUZlTUhZd1VZNWUvN0llaldIOHpuZnRxbWU4b1pCMGRT?=
 =?utf-8?B?Z1dBUVJQRjhJZHQ4OHdpbDFiVUViOVY3NXhSMldudXNibmxuN2xkRDBZMEpa?=
 =?utf-8?B?QjVkeDFORThtVzRXSmh6L1B6MVFrck8xU0NNL2RBN3lHT3ZGS3l4Y1dXaXBB?=
 =?utf-8?B?YVluYXdqRmhORkZiZ3lHSXdjMlA5MFdQNGl5eEFYeEVXWUxkVllhL0pYQWV4?=
 =?utf-8?B?UWRqZUY2bm9FT3ovWHVjK3NVNTZaN3pDdFJEZE5TN0I3MGxNZFpGRUVVZGVD?=
 =?utf-8?B?S2Z0cHNZTnEvb0E1SS9Ja1lST0NJOTQzaXg1WmJMc0c3RXdQbG1mU2h0NWoz?=
 =?utf-8?B?R1d3eGptMytLa0ZZbVNVU0d6VStDVlFKcndSSXVUSm9wMUVNNVBIa3o0bHJv?=
 =?utf-8?B?WHJLMmRsalQ3Ri9oWVpFdHQrOXF0b1ErelowZ0NFbkM3b1lHMW95cDNBQStx?=
 =?utf-8?B?cmk3QWNRdnUyQ1pOdEFvT0RGeFgwaStaQy9NRHpmN3VzZzlkQW1tbHlvcEtX?=
 =?utf-8?B?cCtUTVl3dXZKSFpFclRaSStsM2k1aHkrQVYzODU1MDZwbFJEUlMyMW4yUWJI?=
 =?utf-8?B?RnJjU2M1WDRlNEQ3NDZtUHdiMUhzRlYwbnlGdGxBT2ZqdmtVL2k5bzE2NW1X?=
 =?utf-8?B?Q0VCSktKTkladVV6Z1JQbVpJeVI3bmcvNkd3eWE2Nkd5R0NRbEVoQ0FWSW5O?=
 =?utf-8?B?S0V5NGdyS2NJcmV3enZ2MjBzdzIyclQ2aG85TDRuUkk1ZEw5QUhicnFaTzVQ?=
 =?utf-8?B?c0I4Vi83Skg3K01lK0YwWWpXUkhLMmd6OE9velBaZkhYZEFtb1N2azN0VkdH?=
 =?utf-8?B?d1Rmd3JrY09ORWN3Tk1lMFBzeHErczZ2TE5hamRUejFXa3ZmUitIZ1VNOE9O?=
 =?utf-8?B?RDNqbzRSaGw0TU5TOFc2UG5TelY0aDRaL1hhQk5MOEJITmcxMEpiS1BEWUZ0?=
 =?utf-8?B?c0NyMnJFYlpWMks5YUQxeEowc015cEJFSEFDK1NoZFB5dUFpN3FBS2JtVnM0?=
 =?utf-8?B?L1FPVGYzNmd5c1EwZS8zTDl0QmdVSWQwbzRING12b05kOTNZQy91UU9GL0tV?=
 =?utf-8?B?N3p3Um5wN3lsa3ZBRkZBVHhiWTYrejJ5K3RLTVhybHJhTW00YVFOVnNwbndp?=
 =?utf-8?B?Y1doR0p5N3JVZjBtQm1ma0g0TEJmQVE2ZTc1OEFQMFJ4MmxLWjN0aHJadjRH?=
 =?utf-8?B?ZTEvbVFTL0lNUEpVZ3RuM1d0Z21IVmR5WXJUSEdIMWRjOFVMc3B6TS9YWm5P?=
 =?utf-8?B?WWZOUk1SdWt2bForenk0ekZVajZ4Mzh1ZTRHVCszTzIyaW5VTFlxSEdzUnZy?=
 =?utf-8?B?cUVkdmhnZ3VTeU0weEl1Nm11Mnpvbk9yMUs5UzRqMjByMHUvY0drZ0NOZUFT?=
 =?utf-8?B?S3hKRFEva0xBcVZ4dlJqaEZqUnRsWVdPTEJNaERHTGQ4dUVwMnJkV3U1QVVh?=
 =?utf-8?B?akJ2TFpSc2swbFlwVUtObi9tYkxyQXhucS9aNEhHTmNpbWNCdW9hQ3BSc0dO?=
 =?utf-8?B?aDMrWHFEcHNLRjFScUFEcUxsczFzZG9rSWl1VHpMMCtoTG9qU2dKcXVtNWpV?=
 =?utf-8?B?bmZ0eDk3WGZ0ZXluMnEvYU5vWElUOFpxNHNnVGJzRVNHM2VTOHEwaHA2YXpk?=
 =?utf-8?B?T0gwcFJUUEhSdXhMa0JHSmpOcTVIQ05zMkI3ajJ5S3JMb1RXY3FNeFlzb1FU?=
 =?utf-8?B?MEFPcjlrOURiTnVuYUlrcUYwby9oZHg4VWxjNGJLU3NWY0czOG43OUhZUHN2?=
 =?utf-8?B?Y2RzSXZCbmR3Yk9MdXNUK0xGQmxqRG80Z1kwOVpJUzNKRlJmUXNsSEJKWi9y?=
 =?utf-8?B?QloyN0VqdmlXNkxiZkw1N0NKUWRFTEJMWTJYR0JqOGZwOHU2UXpMejBCRmds?=
 =?utf-8?B?SHZJV1NKUWZ1VWcwWDR2N2d2QTZ0Mm1HekZzaHFWS2hCU21PNEtjcVVQTFg4?=
 =?utf-8?B?eklTdUsrOVlYejFyeDcxM3hjNnhaWkQwbUpBMVNJYVk5NnpsNFJqSVhDWEZC?=
 =?utf-8?B?VDFrL0pVSVNML1BEalpUTjV1SmF6VjRUNW1GNEhCUVRYZ0xkY05valFSdTNs?=
 =?utf-8?B?cG93VnZHS2pZNERmQWt2Y0JnSlJET0pIenBUOU1rT3RBZW1ZMStxck1ibXVF?=
 =?utf-8?Q?kSqLDet2NNrPXOXU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F403E88F6C3B114E959600B9C66A8441@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: VGDm+Ln+XP9VNi4rStf8xi1367xkFf4gE5QE2JD7diO1K4lUfxmrY8ViZtXVL/gqzB3b6eCSzQq8dsn5nWelKGLY+3uWoPYqkYUvl9v9qCznxhaohquz6EeKtOJ+PTZ9zZRw66rHttNlYqupETDIGV0f40gen9CoqkB/XErJg/FSwM8Qq3iL3ykAuebXLdBdyEWAUfjpaCcLpSWXx8ruUrVRw/SpHK+8+REv6iQn1dh82+iPW2fCtYJ8pi98cVXL/LzCGRJG+C5IOGGv0HgIXSDxICxke5nyuSCC7FEnaK1jgGXcJWxmJTYwNunpBn2hEhH7aygRnAHkrG3pEByQ2g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c44c5036-7fc8-4dd4-387a-08df4f889f3a
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:53:51.5227
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: a+TBHDhG3pCcaQLbEWeQyzE/wHa9TwmIWDskS4avhzv4bOQEH2MaWxvByGJyhZ2Ing2rJreBQxyr6aCqwcfiJU59ROtyzH6JF35CX2KCulI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYQPR03MB9553
X-MTK: N

aGksDQpPbiDkuowsIDIwMjYtMTEtMjQgYXQgMTY6NTUgKzAxMDAsIE1pa2EgV2VzdGVyYmVyZyB3
cm90ZToNCj4gDQo+ID4gwqB0aHVuZGVyYm9sdC0ke0NPTkZJR19BQ1BJfSArPSBhY3BpLm8NCj4g
PiDCoHRodW5kZXJib2x0LSQoQ09ORklHX0RFQlVHX0ZTKSArPSBkZWJ1Z2ZzLm8NCj4gPiDCoHRo
dW5kZXJib2x0LSQoQ09ORklHX1VTQjRfQ09ORklHRlMpICs9IGNvbmZpZ2ZzLm8NCj4gPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9uaGkuYyBiL2RyaXZlcnMvdGh1bmRlcmJvbHQv
bmhpLmMNCj4gPiBpbmRleCBmNjg3YjM3YWFjOTEuLmUwODM0OTNjNTBlMCAxMDA2NDQNCj4gPiAt
LS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L25oaS5jDQo+ID4gKysrIGIvZHJpdmVycy90aHVuZGVy
Ym9sdC9uaGkuYw0KPiA+IEBAIC0xMTA3LDYgKzExMDcsMTQgQEAgc3RhdGljIGludCBuaGlfc3Vz
cGVuZChzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4gwqB7DQo+ID4gwqAJc3RydWN0IHRiICp0YiA9
IGRldl9nZXRfZHJ2ZGF0YShkZXYpOw0KPiA+IMKgDQo+ID4gKwkvKg0KPiA+ICsJICogVW5saWtl
IHRoZSBQQ0kgYnVzLCB0aGUgcGxhdGZvcm0gYnVzIGRvZXMgbm90DQo+ID4gYXV0b21hdGljYWxs
eQ0KPiA+ICsJICogcnVudGltZS1yZXN1bWUgdGhlIGRldmljZSBiZWZvcmUgaW52b2tpbmcgc3lz
dGVtDQo+ID4gc3VzcGVuZCBjYWxsYmFja3MuDQo+ID4gKwkgKiBFbnN1cmUgdGhlIGRldmljZSBp
cyBydW50aW1lLWFjdGl2ZSBiZWZvcmUgc3VzcGVuZGluZw0KPiA+IHRoZSBkb21haW4uDQo+ID4g
KwkgKi8NCj4gPiArCWlmIChwbV9ydW50aW1lX3N1c3BlbmRlZChkZXYpKQ0KPiA+ICsJCXBtX3J1
bnRpbWVfcmVzdW1lKGRldik7DQo+IA0KPiBQQ0kgZG9lcyBub3QgZG8gdGhhdCBlaXRoZXIgaWYg
dGhlIGRyaXZlcnMgYWxsb3cgdGhhdCBhbmQgSSBkb24ndA0KPiB0aGluayB3ZQ0KPiBzaG91bGQg
ZG8gaXQgaGVyZS4gVGhlcmUgaXMgbm8gcmVhc29uIHRvIHdha2UgaXQgdXAgaGVyZS4gVGhlIGRv
bWFpbg0KPiBzbGVlcA0KPiBpcyBzYW1lIGZvciBib3RoIGNhc2VzIGFueXdheS4NCg0KICBUaGUg
ZGVjaWRpbmcgZmFjdG9yIGlzIHRoZSBhdHRhY2hlZCBQTSBkb21haW4uDQoNCiAg4oCiIERldmlj
ZSBUcmVlIHBsYXRmb3JtIGRldmljZTogVGhlIHBsYXRmb3JtIGJ1cyBhbmQgYSB0eXBpY2FsIGdl
bnBkDQpwb3dlciBkb21haW4gZG8gbm90IGd1YXJhbnRlZSBhIHJ1bnRpbWUgcmVzdW1lIGJlZm9y
ZSB0aGUgZHJpdmVy4oCZcw0Kc3lzdGVtIHN1c3BlbmQgY2FsbGJhY2suIElmIHRoZSBOSEkgY2Fs
bGJhY2sgbmVlZHMgdGhlIGNvbnRyb2xsZXINCmFjdGl2ZSwgaXQgc2hvdWxkIHJlc3VtZSBpdCBh
bmQgY2hlY2sgZm9yIGZhaWx1cmUuDQoNCiAg4oCiIEFDUEkgcGxhdGZvcm0gZGV2aWNlOiBXaGVu
IHRoZSBnZW5lcmFsIEFDUEkgUE0gZG9tYWluIGlzIGF0dGFjaGVkLA0KaXRzIHN1c3BlbmQgY2Fs
bGJhY2sgY2FsbHMgcG1fcnVudGltZV9yZXN1bWUoKSBiZWZvcmUgdGhlIGRyaXZlcg0KY2FsbGJh
Y2ssIG11Y2ggbGlrZSBQQ0kgZG9lcy4NCg0KRHVlIHRvIG9ubHkgdGVzdCBvbiBwbGF0Zm9ybSBi
YXNlZCBvbiBBQ1BJLCBJIHdpbGwgZHJvcCBpdC4gbWF5IGFkZCBpdA0KYmFjayBpZiBuZWVkIGl0
IHdoZW4gdXNlIERUUy4NCg0KPiANCj4gPiArDQo+ID4gwqAJcmV0dXJuIHRiX2RvbWFpbl9zdXNw
ZW5kKHRiKTsNCj4gPiDCoH0NCj4gPiDCoA0KPiA+IA0KPiA+ICsNCj4gPiArc3RhdGljIGNvbnN0
IHN0cnVjdCB0Yl9uaGlfb3BzIG5oaV9wbGF0Zm9ybV9kZWZhdWx0X29wcyA9IHsNCj4gPiArCS5p
bml0ID0gbmhpX3BsYXRmb3JtX2luaXQsDQo+ID4gKwkuc2h1dGRvd24gPSBuaGlfcGxhdGZvcm1f
ZXhpdCwNCj4gDQo+IG5oaV9wbGF0Zm9ybV9zaHV0ZG93bj8gT2theSB5b3UgdXNlIGl0IGJlbG93
IGFscmVhZHkgYnV0IHdlIHNob3VsZA0KPiByZWFsbHkNCj4gbG9vayBhdCB3aGF0IGdvZXMgaW50
byB0aGVzZSAib3BzIiBzdHJ1Y3RzIHNvIHRoYXQgdGhleSBhY3R1YWxseSBtYWtlDQo+IHNlbnNl
LiBJdCBpcyBub3QganVzdCBhIGdhcmJhZ2UgYmluIHdoZXJlIHdlIGNhbiB0aHJvdyBhbGwgcmFu
ZG9tDQo+IGNhbGxiYWNrcy4gSSBmZWVsIHdlIGFyZSBhbHJlYWR5IGNyb3NzaW5nIHRoYXQgbGlu
ZSA6LSgNCj4gDQogSSB3aWxsIHRyeSB0byBzaW1wbGlmeSBzdHJ1Y3QgdGJfbmhpX29wcyBieSBo
YW5kbGluZyB0aGUgaW50ZXJydXB0DQpzZXR1cCBhbmQgdGVhcmRvd24gZGlyZWN0bHkgaW4gdGhl
IFBDSS9wbGF0Zm9ybSBnbHVlIGxheWVycw0KKHByaW9yIHRvIGNhbGxpbmcgdGJfbmhpX3Byb2Jl
KCkgYW5kIGR1cmluZyByZW1vdmUvc2h1dGRvd24pLCBpbnN0ZWFkDQpvZiByb3V0aW5nIHRoZW0g
dGhyb3VnaCAuaW5pdF9pbnRlcnJ1cHRzIGFuZCAuc2h1dGRvd24gY2FsbGJhY2tzLg0KDQpUaGF0
IHdheSwgd2UgY2FuIGRyb3AgLmluaXRfaW50ZXJydXB0cywga2VlcCAuc2h1dGRvd24gc3RyaWN0
bHkgZm9yDQpoYXJkd2FyZS1zcGVjaWZpYyBxdWlya3MgKGxpa2UgaWNsX25oaV9vcHMpLCBhbmQg
dGhlIHBsYXRmb3JtIGRyaXZlcg0Kd29uJ3QgbmVlZCBpdHMgb3duIHRiX25oaV9vcHMgYXQgYWxs
LiANCg0KVGhhbmtzDQoNCj4gPiArCS5pbml0X2ludGVycnVwdHMgPSBuaGlfcGxhdGZvcm1faW5p
dF9pcnEsDQo+ID4gK307DQo+ID4gKw0KPiA+IA0KPiANCj4gDQo+ID4gLS0gDQo+ID4gMi40NS4y
DQo+IA0KDQo=
