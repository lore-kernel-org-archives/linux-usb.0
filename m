Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637456;
	b=qVNH6V0Xp6WtCqac3phNtWiEVW2UJEgDfgB/MD8maLrGyZjU/8a0CnpHP3s+f7rwnZvU
	 wch4UVjRFKSJKN9kOC+tahF/uS38rth4mnBPCVvvaVciMcJzqlN7wP78rU0+7xzuYpR3P
	 SDJgJohrZfngmDCTVy7awD4V2cBiPklAUiSJdjHwwl/UQMGRv8tqAqLUI2rui8UT8eEiD
	 ReRCxBqEhlmYN71WXM3qfQjF/zI1Gi5XTHNTZCPE25NZ8bewi/2tpYKWm4JgwRcL9aIki
	 ZE03m14kK5rovJ/KPXw6z3MGlStaNevy0snEpdulJeoXR9kHEJL91gWTBWSLaDrHLZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637456;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FyhHN6fDjtJWEQ9lI5MAmWMOrM/jVXajZkiBqLNadlY=;
	b=PGB+49KdZQAe3J8LOtnhl0vKcsjgHYlSAkTae9yIcklwU74/uiq+tKcsx39ofB0MRGSk
	 E+JvshH5ACtG8gPFDWMoZbYubx9ZebG6VmPfhnrooTVL9E3ytkcyeNYvXimSJcuqzBENr
	 fXflSjT9o5Bw0pt5tXbk5l8ZHOnjbn4FLdEQvixaJ9mf8D+elhdCrhQ5zR5StSdVccg1J
	 sizSGy37MWY7I3m/m21fFbb5WQuR3z67fSWqA4/ME5j/DkgNukdGvXATpjUVAliure98n
	 cMp+4TOvtWekcLh0RVWlQk/VcuikQFGAdPh1EZvbmzwbpJ68Zc0IsDB8ML8kPi0FJkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.96
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2096.outbound.protection.partner.outlook.cn [139.219.17.96])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33539606A31F;
	Mon,  7 Dec 2026 09:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33539606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NOucJ72i+6g4hNneWO4iK8v8Gp8xJVxhYhD0uyGAAVdjLOONbo6GFEbtIr9guV7ZYhXX6Lc/SXN+atfNrL3D2+idTMhT2rZNU39WivXeP37dfR2mXmJ67eUKJl+QjVzFdCNCzL3W+b4Bkrlhwimc8LEl34SvgPTc4y+EiWbkqWqPMMok1W2qN9dg31P4LFDTrkneIjkNkx7TvXGkX/713fiuG6GwsiqEqq3Ts1gjW7CJkHvQkPjMazQw/j+16CtT5GdwQl1ASiTmo6XRJgG3NhGlDGJjA842o1u6wlHVyk/9dR03xY0kAO8u6ky32K65JmYDqyGOXRIoEuwi6Gi79g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FyhHN6fDjtJWEQ9lI5MAmWMOrM/jVXajZkiBqLNadlY=;
 b=K9CA2fOvH4lbUtnwlkpKSQ+WYi9Wetf2WryQl5a8l/julsnP4FVi4UeS+9+NFGeBub5WNyAdbuYPu+vtZmPLtFmq+uBfmGcEiQQEMx8TY2WTYV4DmlMbKcxtBAfTFneVXOQ4TSDDaN2JqRNx07FWcnG0cn1is9Wlu82s/rdrbVPq9MRCTRxq8Ff8XnoxHad4y5sKr+EHZHrht+QaTQ9oscyKQ72XC17vfO0nwZIO6la38EljI/3RmM0ERuYQLwYoySX8N1P/jc9uoZrS6JdKp/Mo5mZbkA8hvnLNoSnL8Fp4TgVmxh6rqta4hL0B/fUZV0t1oTRVzNjhK9zYAh1lnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Mon, 7 Dec
 2026 09:57:22 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0639.017; Mon, 7 Dec 2026 09:57:22 +0000
From: Minda Chen <minda.chen@starfivetech.com>
To: Rob Herring <robh@kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor@kernel.org>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v3 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Topic: [PATCH v3 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Index: AQHdfLg+eE3W2smgPkWogaOkpOIvDbdM9hGAgARzMpA=
Date: Mon, 7 Dec 2026 09:57:22 +0000
Message-ID:
 <ZQ0PR01MB11111DF59B8E22F5F6BAFBA5E6572@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261125083736.50606-1-minda.chen@starfivetech.com>
 <20261125083736.50606-2-minda.chen@starfivetech.com>
 <20261204140001.GA2776069-robh@kernel.org>
In-Reply-To: <20261204140001.GA2776069-robh@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1016:EE_
x-ms-office365-filtering-correlation-id: 3823c09f-e79c-4c49-c68c-08df54487d16
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|18002099003|22082099003|261102130727099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 NwhVAQNgYx1uPdUTQ4yokP/LQKLpPWNEFyBJXhl1ueF9BqNCHFBPTe+xY+Fpnw3XNH0g71KFQmZSedOvxMLQl8n0RTANE6o5WlqUnmvokbMjCstXgISa6G5AGpb1/h513Msr1WA8ZOZYeZsdwFY8Quqlrp8JnILsl/l8rdC7htbILVnREr2BA2nFTw2L0sGzq4npULuaiMBC+X+J2ZYTQML9NpLlMHwOtDkZaVnFF5x512WbAhLXPlySsdD+c+laHIxAaWPOGMz5b1iR+yHrecW19TbuL3Ep9TG40hjP1nuDSdHWDH1Ar7GV8Oo6CKn1E3yOjium21SB56wW1wWEXtIN40d3ZMEn41DpYFTUL5qyU3plaQbm2cT+eRoY3J+2XU0pwnSeVwbE+eJT1MiQ4KIwDVYA4isjGoQ1+MDe10+tJRaYNZzZrQ9CeKZ6WLSSTb0boP3i8YUIjNlI2yy2DXvbZOUoPa3yPsbNYu+btYn8lssgcSR0VqfqeRKE11mkvSFEZf5uwMV2DrgpvkQaf7v9lDyPupNSxwMPcPH1uffdaudSXsJXfj023ZM6Fzm4
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(18002099003)(22082099003)(261102130727099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?REEzQm9IeWt2YWsremhJMHpjYzR5QUY3aW52dnpWdHBZbzF2Q2w3YTYvUFRI?=
 =?gb2312?B?WTUzSnpaMHVPSkwwZUxUVVVZNjI2ajZ5SGJaZkJwVG40YVRKQVJMNUVHQTFG?=
 =?gb2312?B?UU1FVHRoSm1lQWFNbFY2OHFteWhXS25YR1hZZ0hIR05OclhBWG5vVCtIUk10?=
 =?gb2312?B?ZGVZQ0hBK0V3d3NvNzlqb2c4UGlBQ3Fhd0JlT21BZ0k1K2Rtb2E0MjBST1Ir?=
 =?gb2312?B?NTRtWS9tZm5uSUViUXc0VUlqRGkyZ2plQ1Q3bm80OGxiNEdYdXZpbjdYWnI2?=
 =?gb2312?B?SnhDTHpqNno1bFczZmxtcUpxb3RtbmFYZTV3Y2J6QXUxYzFEREpJZHRNSmNU?=
 =?gb2312?B?SVRhK29VKzFVUC9KS1NxaWlqZUU4VG5yN29aNTd5RjlRVFpCWkY0QXpYcVBy?=
 =?gb2312?B?bDBpRUI5Q1B4ZTJnOE5JS0J6MGZ5UFZ2UjM5ZDNpQm1ON0s4LzAxcWhZdUVD?=
 =?gb2312?B?cS9YVmJnclRSQThNOFEzMFdTK1UvbmxqSHBuLzlHT2wrT3k1QmFaNWEvNlh3?=
 =?gb2312?B?SXdrT01QYlFMZ3hCcFczSU8xNm1DajUrUkhSNDc1UzhzMWxVSDhBSXFCQlVH?=
 =?gb2312?B?a09aSGlLS1JLZzVUZ0NLRDRDOFRpUVIxbXlNSEI5UVBESmdEd3dJUEhab1hx?=
 =?gb2312?B?b2hJcVZDcUhCdDlxb0xaSGRkUUVyNVZTNmdJQzB6N0pPUnNmdnRwYm1JUzJN?=
 =?gb2312?B?YTBjN0k5SWFLK2pBN0xvL2xqWXhKeWlERVkzWkgzWVBvREFURHlQbVdCSlkr?=
 =?gb2312?B?WVhRMTZjeGJsQVkwVFhNa1BqTEg4b09jWllQcDV6S1p0N0hRYUpwT1ZEVVFW?=
 =?gb2312?B?YUVXY2RwRFcxQlB1czJyUWV3bm9tNkV1eGFUd0owbXFEd3UybWQrbW9iSFow?=
 =?gb2312?B?U2lxenhKbTArODd3TXVlelMyS1J1ZlJFb3BDc05CWEhGVEFrdWJRb2YxTFVl?=
 =?gb2312?B?dTlyOGtHQ09hdnQzWWZMTHV6dmU5K1JFUXZVWi9qWDZOcVFidjNGd2g2Y0hR?=
 =?gb2312?B?QitlaU81cGs5NUtSeGVJb0d2ZDlLZ3hzYVljOFZMdU5haFgzNFR5Z3FScTl4?=
 =?gb2312?B?YUZ3ekY2eUhLNlBQNW00V3BaQ3ViY2N4aG9GVzgwbXZXNTd2UEZ3cU5PUWxi?=
 =?gb2312?B?ZHFTN09jNHdOcnRyaHpJN0tEWU1tdW1GV1B4N0lwVTdTSlk3dnNmZFUzRG9K?=
 =?gb2312?B?dmNwU2gvdG1NWjV6eDhFSU9GWkdCT3NjT3VTZTFOZExqQ3pSTlo5QnBsU1Nm?=
 =?gb2312?B?M3pXRVVURm9PaVlUSXhRTzdkak5TQzZ3NUhHQUx5bnAyajVwM3pwcjdDSjRH?=
 =?gb2312?B?TE15TWcvUGN4ZXU1US9vTUxCL2M0V0YxYmFOZWlIdURHdjZhMHBmRHdvU2JP?=
 =?gb2312?B?eWVMcFFxd3c5cnIzcTREU0RGNThoNmJhMzYzdDkwK2JCRENtTDF6Q2U0RUJi?=
 =?gb2312?B?WmFsUzl0dmJROCs2SVN5NDdpUVNnL05nYzY1L3lyQzhNNnFRUUdabjRYL2Zz?=
 =?gb2312?B?REM0bmh0ajFYL0Z6UDVtUTJsZlZ6bXBvTTZ5aUcxdXZMTXdYc05GL1RQcGpT?=
 =?gb2312?B?V1QxNGR1cXVMVHBMTXFJdTIwMjBYSDFzbm9PTy9XRmtsMmJLSFR4WE5pKy9N?=
 =?gb2312?B?V0gzVFNaMVVTekp6R0tuRnVkNHB1SWZpcklWRmpPU2x5QW1wZUpTcDNVRWdG?=
 =?gb2312?B?MGh6ayt6WFh3OFNYbndoUjEzSXVSOEwxbHB4VFpUM3V1ajV5MmJWU1hMWmhC?=
 =?gb2312?B?SEVRT25vakFCbUFWOTcvNlJOS1dXM1RCcDdURnUzbXdxQUhRU1orYVVtLzJH?=
 =?gb2312?B?WnU2bmJZMjNYREJ0ZUxmMGNyUkJad1JiMXhCM3d2SlpNdGZtSHB4dFJMTGUz?=
 =?gb2312?B?K2JLUnBhbXpXREcyMitiWXBNTE9hMWJ2ZVBhWlpaRVJHUEpXakhxVnQwUDFS?=
 =?gb2312?B?NEszbnI5SG9lT2F5eDRmYkNpcWVvc051ajFwbndkZkxUQWR6SnhJVjRISXlS?=
 =?gb2312?B?c1FtMndoandwak9ZL2JMTlpNaG9HNXdQUzNhVWVsU3NKall1NVBEMHVzZ3Rl?=
 =?gb2312?B?Rm5RWjYyS0hoNUE2UzR6b3FkdjZiRks1Ulo1YmtSUDd3NTdCYldjVDQ3bEtk?=
 =?gb2312?B?SmFXTDl5WDNQdVdPQWJyQk5SeWNSVTVCdUJ4TDF5ZmFZVXI4bS9kWTRmeDYy?=
 =?gb2312?B?Tit3MCtUb3FLSUtuUm40UE42djFodHpOWnc3cXhYREZOUnNTYTZiMW9JZzA1?=
 =?gb2312?B?U0ZRTnNTR3Y2Qm9XMG5qWnc1eFY4UGhhRURUb1duWkRJS1p2ZmZGcitSdFFD?=
 =?gb2312?B?elhQMngwQk9SN3pJWC9hSkJVUHUvMlJOTWkzYjdrclRTUk9Kdjk1OFdkMmRW?=
 =?gb2312?Q?i7TGHPxbRRb8v0EQ=3D?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 3823c09f-e79c-4c49-c68c-08df54487d16
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:57:22.2879
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EDTTaB45h1P6D1OPAlINrw7FyYZn3O6Iw8LPqEnu1EFoxnMYNvNDPqUUn3jpyBsC/O4xje6tphFrZexjGAphfnCc5pKnByMjsrzEG5XI57k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1016

DQoNCj4gPiAgZGVzY3JpcHRpb246DQo+ID4gLSAgVGhlIFVTQiBEUkQgY29udHJvbGxlciBvbiBK
SEIxMDAgQk1DIFNvQy4NCj4gPiArICBUaGUgVVNCIERSRCBjb250cm9sbGVycyBhbmQgdGhlIFVT
QiBkZXZpY2Utb25seSBjb250cm9sbGVycyBvbiB0aGUNCj4gPiArICBKSEIxMDAgQk1DIFNvQy4g
VGhlIGRldmljZS1vbmx5IGNvbnRyb2xsZXJzIGFyZSBub3QgY29ubmVjdGVkIHRvIGENCj4gPiAr
IFVTQiAgUEhZLiBFYWNoIG9uZSBpcyBjb25uZWN0ZWQgdGhyb3VnaCBhIFBIWSBhZGFwdGVyIHRv
IGFuIHhIQ0kNCj4gPiArIHBvcnQgdGhhdCAgaXMgZXhwb3J0ZWQgdG8gdGhlIHNlcnZlciBob3N0
Lg0KPiA+DQo+ID4gIGFsbE9mOg0KPiA+ICAgIC0gJHJlZjogc25wcyxkd2MzLWNvbW1vbi55YW1s
Iw0KPiA+ICsgIC0gaWY6DQo+ID4gKyAgICAgIHJlcXVpcmVkOg0KPiA+ICsgICAgICAgIC0gcmVn
LW5hbWVzDQo+ID4gKyAgICAgIHByb3BlcnRpZXM6DQo+ID4gKyAgICAgICAgcmVnLW5hbWVzOg0K
PiA+ICsgICAgICAgICAgY29udGFpbnM6DQo+ID4gKyAgICAgICAgICAgIGNvbnN0OiBhZGFwdGVy
DQo+ID4gKyAgICB0aGVuOg0KPiA+ICsgICAgICBwcm9wZXJ0aWVzOg0KPiA+ICsgICAgICAgIHJl
ZzoNCj4gPiArICAgICAgICAgIG1pbkl0ZW1zOiAyDQo+ID4gKyAgICAgICAgcmVnLW5hbWVzOg0K
PiA+ICsgICAgICAgICAgbWluSXRlbXM6IDINCj4gPiArICAgICAgICBkcl9tb2RlOg0KPiA+ICsg
ICAgICAgICAgY29uc3Q6IHBlcmlwaGVyYWwNCj4gPiArICAgIGVsc2U6DQo+ID4gKyAgICAgIHBy
b3BlcnRpZXM6DQo+ID4gKyAgICAgICAgcmVnOg0KPiA+ICsgICAgICAgICAgbWF4SXRlbXM6IDEN
Cj4gPiArICAgICAgICByZWctbmFtZXM6DQo+ID4gKyAgICAgICAgICBtYXhJdGVtczogMQ0KPiAN
Cj4gTW9zdCBvZiB0aGlzIGlzbid0IG5lZWRlZC4gSWYgcmVnLW5hbWVzIGRvZXNuJ3QgY29udGFp
biBhZGFwdGVyLCB0aGVuIHRoZSBzaXplIGNhbg0KPiBvbmx5IGJlIDEgZW50cnkuIElmIGl0IGRv
ZXMsIHRoZW4gdGhlIHNpemUgY2FuIG9ubHkgYmUgMiBlbnRyaWVzLiBTbyB0aGUgb25seSBwYXJ0
IG9mDQo+IHRoZSB0aGVuL2Vsc2UgbmVlZGVkIGlzICdkcl9tb2RlJy4NCj4gDQo+IFJvYg0KDQpP
a2F5o6xUaGFua3MgZm9yIHJldmlld2luZ6OsIEkgd2lsbCByZW1vdmUgcmVnIGFuZCByZWctbmFt
ZXMgaXRlbXMgYW5kIHNlbmQgdjQNCg==
