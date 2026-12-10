Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869024;
	b=yLS25yjC/fJHMHULWHPsmFnEG0gfixbRXe9zghX6ix893yIpQDt/qi6HFFC5OXZ+ADZP
	 hDcqWxEoeoc0QW2LWrHtuSW3b+CyTikza+pRu+QVIP4ngDJrInXJidtQErrnuGTjmIFLO
	 xh08pkgbfFjv3MwPLFKpUX5ULC8dSPny+GciZ4n2Ozm5Cp/ipZmWtcVOOgtwYA9R2B0c9
	 AbO9A7puG2hm9gWQdX0apT60fcJxAFbgw+CBlT+IfZYUYI8j72+jrnINmNKKJxyDxvKFR
	 4mUaOxcow5J5ICOd6lOmM36BORFTOgUIOZMSvaAuX+V8kxeuer6kq4wJKNMPuY/pfMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869024;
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
	bh=gCKf4d6ciaUyOffrCaGLoUM652DEYFv5NRqRaswpEUQ=;
	b=Jidn8ujSWqMJMef0U927xXmUBbdmZyaF1rzoevTY+dp8vtZu3g3gctyXSQOePeik/wXx
	 cPKa9OJkUxQnh//6Ys1JMxAj1YBfSf62S7kp4Joe2g2sStbjCqA+aHQiUHwtLmrJFZ0u/
	 k5PiA8DjoUBLLdmg4X+mLj1I4OS1A4wk8Wm7B3Ed7rPqu+iX5qwgdjO1CNm0Z4An8H9UL
	 5JgNgf6wvLQLkHtt8WNVf7VOoHVBZ8HpMoTrdL0OrTcCa6GgBk9759OnXJcUVvhJlQEQl
	 dzrB0V1we29Uvk+OUD7tHBrrKHw0vj0EhdYeBnEOneSA+f84AOvRk/aviDyWtb43f9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.117
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2117.outbound.protection.partner.outlook.cn [139.219.17.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D224606A31A;
	Thu, 10 Dec 2026 02:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TNrPmyxKPMLkew9d/Co/4y8Vz17OhRNUK5CZ8La21lq4UVt0a6TlHAiQllQfhkICis2QjH5hJuRs3ueDnn9983seCfBLHGg8gtuDsmvqCSx5M9A/yNl1aZW/paZ+zVzuBz4IvcoEH/ZbqnRfKMoySpFs6RzZQttYOL7bCuHRv2+wFVBYfyT0bYki2//FwaXapIVPpqZZZaAB2SIIC9lgiWsB2lQUf0uYYkf+eJbO6EuuC1xZdGw4CNzQ8ThrSUDYUqNH5pbNlrVzYFgdupqSbv5ztttHAP0Yanqb1xWFEPPjJzSh1NWuZvVGUwiouA8ZTY2kk1+J6SyUXhGSoptgsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gCKf4d6ciaUyOffrCaGLoUM652DEYFv5NRqRaswpEUQ=;
 b=LM+pSoGbYAuKS/jp011SloMJJQGThucyPXR+xnoCr0XEdYmD63X+ejIOWqlMDq+Zaam4q5PmBGLp4UkugILCmD3ONK0P4WCVXI1MXgo5njnGHHmcYH8vzCWP3oXKp51FZaEX0hPe1G7xSwLL1fA6sVJXjKYbDoDqFCuafcX3VBDX1xSrpZZOobMiklH51t25+P1Tjxi4zjaMUWr3ilZLg13yD2JII7TtLBhZqfEAU8mIavp7v7MVRPcLcNWDshTecuqN98+79Dsmpcd5eU2pNszSVXGjeHgvsARdwwhrMJvSfjnfmUaIv9FdbKSM0A0rSOYyc6yB96Ax919ncCUnyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1077.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 02:16:51 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 02:16:51 +0000
From: Minda Chen <minda.chen@starfivetech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Rob Herring <robh+dt@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Topic: [PATCH v4 1/3] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Index: AQHdhtl9ErV/0EvRSECeVwel6ZoQH7dUWmoAgAAwLWCAADFyAIAAz0sQ
Date: Thu, 10 Dec 2026 02:16:50 +0000
Message-ID:
 <ZQ0PR01MB11118CBC3610AE34D016A61BE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
 <20261209-sceptical-nano-mink-25ade0@quoll>
 <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
In-Reply-To: <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1077:EE_
x-ms-office365-filtering-correlation-id: c470a52e-af5f-4ca3-ebe7-08df5663a6c9
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261009223027099003|261102130727099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 YwL6TKaZx/q8syHCSHNkVGaT6ulTnd56xP7G4Ru0hXY1j/AJIQPhmn54BKfwbX44NQxRu94U+Vza51u7OufFlSBLpRFZ1m5u+2vKy86qaIHCIttsb/Lh/OQnxVoiaxnRGWMDdlCosQo2x+xxg+ahWNiH3I8PJX/pyK4rV1jDkwIzXqzoysNW4/M336WY2OyB2e7PH7DSZBrqRdwSUBGm6oDo3g9aWIecsSQ2Qwq6sikviEtS1fMm2/7ny7R0uDiS2wruGgo8Yq2pyKya6fq0/o+AblvQ7YkD0q69axXmcUjNqu2blYnSd4OAGhwDoAPnZrS7aQ6qw1EC3NC/BJXEfPiyEqHMMrcNupExQnrO8whZFduJwSdH6ZPhFEZsCj4YczvTmibBG6NwW6QmR7sWnGQTgndGLYxPL9LqkDnsR9dTF7e6p3BQGxydDIH2TZts1XNC7d+1syiMU+6PFgUytjkzMV5fPnFB74Of2HbNz1y/aPZ6TAXOwKe/re5/zpF/Y0z5uhMAq3Zd23TFJShTqtNvOqk2jSUhI9gLakRLyYyKCdSMgIveoBzBysXPjLB+
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261102130727099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?N2tpTUNtSkJnWGp5SXlsYTNqZGdSTXBQaWdrcHhBNkxBdkFLUCs1Z3h6Ykx5?=
 =?utf-8?B?d2YzTDkxaXVXL0hHOTJPcllvSGtOUUJZM09GRWZldk8xRUdocXpTWHFUQ2h3?=
 =?utf-8?B?QjJxTUZ2VndvZkVQS1BFT2pVbFpiKzJCMHBhWW43TzdmcE1qb3I1U2g2MHZW?=
 =?utf-8?B?ODYzZUNvZ1VraEt3Z0lDNGpscjJPbHYvdzNZeWhtRy9hWHdiWmg2bUZsVGd1?=
 =?utf-8?B?ZWNzdlZTdi9GdlVLRHpsUlZOWnpheGl3Z0xzOVg2SFlkbjVCMVZCY1MvMkhI?=
 =?utf-8?B?bGZySkVUdnl5M1p5UStZdXlleVNoR1FWTERUaXpPV0xVcm9nSWRqekd5cHlL?=
 =?utf-8?B?WE9Tby9SMThrTGJaOERWTDZNVjNsaTFHTkxVM2RNSGxPTytQK3pUOEFHTGht?=
 =?utf-8?B?WERKeDVrTmFrRG9zYVcxSUpNL1VoTko3WloyMlFxeUNKWW8rczJEUE9SRDFy?=
 =?utf-8?B?R2hIRC96OHJvY3B0VWdxYXQ4MUYvZ2tpdDloL1g2VW82U2hnS1pZbGx2aDdQ?=
 =?utf-8?B?aS9lTTZwd2tCNnRxN1ZucElEcFQyemJvVG5WOWxOYzl3eGRlTWRKUys0UEcv?=
 =?utf-8?B?ejlWamMwUnI2NEx3N0hQeWd0NlhncmFsOUlRUmV0ZEhjR0VCS3JOZFhwK01M?=
 =?utf-8?B?UURTRFlIdWlIemZuOVZucGVsdXczS1dVMlMrUVh0UGQwS1ByZklneEh1WHQw?=
 =?utf-8?B?QURqMXJJZjBHZnZuMTRHVlRmRjJKV0tnVXcyZFRNbGZkYzczdjJQN3ZLQ2Jh?=
 =?utf-8?B?K3k2WTJ5WjVMb1RMbDlWVjNFcksxSndhQzU2ZFpJNE01OENWSFZhK1ZqNmNa?=
 =?utf-8?B?Vjk2cGhhOTVidzFZM1M3ZFYzaW9DQklGNzdQeERwYlUrVkczbjdrUHoxQXZn?=
 =?utf-8?B?dlUxT0htL0lGNmJoOEJCMTlnLzlpbk5kRFFMMm1GUkhVQWNwMUpCb1hnSW1U?=
 =?utf-8?B?NysycjI5ai9GdE1KWFdubGlBN2R4VU5USEkra1loemRZRjJLNlNzMS9vSGtM?=
 =?utf-8?B?UXpTUDduSHRYT2VWalhRQ09iTzd0MW1YMkZ2eWdmVUlucUR5MXNpN0t3WVg5?=
 =?utf-8?B?eFJRZEMrQkVrVWJCM3RPejdsdXBxUVJOaWhPMW9vR1d4bDRydGRwQVFjeHUw?=
 =?utf-8?B?MkVVV0ZyNFBkWnlzRDVWNnZHTitYcWpvRUpVcEwwMjFDM3pBQnZrdmpsNWNL?=
 =?utf-8?B?MVBJeVE0a1dqQmp0a3U3Wm9FbmdLbTdHRmw0UEMvWHhhdE5VWXp4K1JMYnF5?=
 =?utf-8?B?Z3NsbXAvZ1cya203ZHJmQjVNeG5mSmxrYzFzM21rUlZmMkZvL3Y0LzUyTkZa?=
 =?utf-8?B?K1BLOTBNS0UxdFhlZ0EvMUNTVGlNOWE3TVhTNVc5V2MvL0txSSt5SWFsT0tt?=
 =?utf-8?B?d3g2b1ZYdCtlM1VwYWtPeEhjVW0zWmZtbnpTYmpYTC9QcHNISm93elVXbWNY?=
 =?utf-8?B?S1NRaklnZFI5Z2N5SWRKY25LWEkvR0V4MHR0SG5OYjdRTHovZFRNSW5rMnhn?=
 =?utf-8?B?bkhxSFpnajZYd0E5elNVOHNoYUdNdGtXakJVcndkc01zOGRIREpHL2o3SWZa?=
 =?utf-8?B?eGVURTlpbjZpa20vMHZ4NC9UNkxlZXNNanZtNWxDYlhvMVA4MDhzS3E5OHVm?=
 =?utf-8?B?Q1dINGJocDBhaTRmK1ZRczlGQjQvM1hNUTVMMDl1Y1V1TkUyWnlrdzlYWFlW?=
 =?utf-8?B?LzlRRWdNTThIK1FxMVNBOWlLL2pJU1NaQUg3WFQ4bHJwek1RendKa3MwZ0Rx?=
 =?utf-8?B?TU1EbVkzRlNGbHNaSmFWTHZTNnE2ZkcyRUZEY1NSRVRybUZSZTE0Ym1Dczdw?=
 =?utf-8?B?Z1puT2tpR1dpbWxvdHNKbWY5SXYvT3kzTXN0OVN2dHc3bnM3OE50eHZ2NjVL?=
 =?utf-8?B?RmtBdkgyRkNIay8wSEZXRWh0QU9XT21XZkpicUxZdDdYL2VvQTI3cWY2SXdW?=
 =?utf-8?B?N0ZkR0M0NFd3YjVSalRQNmJzMnVrRThZTFhVblFhMFJRd09jWitmc09kMHJJ?=
 =?utf-8?B?WE5qV0dZTEpGNnVuT21yUnZvZXo1QkJCNHpFYnh6ZGh4WGdLeG9yV1lUcUd4?=
 =?utf-8?B?QnVYUE9lMm83aVE1ck83cm9JcVJaakZyV1k3SUh5dktrdUtSL0oxZGdNa2pa?=
 =?utf-8?B?SjlERnFSUG9aL0JRYmNQREpXTkNJNFhsb3FxYm9QS0dSM05YeTdVQnZUUXUz?=
 =?utf-8?B?Z1FkSEUyQXNIVktOamIyV25zRm10U3BUQU0vSTA1WUxSZCtpbnpYVHBBWWZk?=
 =?utf-8?B?YU12MlBDYWtySDEzeE43b2NlbWpValVvVU05WkNtdnByNFBVNWVKWHJEYzJi?=
 =?utf-8?B?WEVOY1NFRkl1NkhLU3N5YWtpWmh2NVQwR3JFOWJnOTJUZWRxcFNTZz09?=
Content-Type: text/plain; charset="utf-8"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c470a52e-af5f-4ca3-ebe7-08df5663a6c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:16:50.9180
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0G8Z0ZVLmLb+kExPXAuD2Lzu2kIAVWSLodi/5FnGjtwIiX+d7Q76v6VM7TuO5xdgXweaHrj4f1FT/o3tnnU8O6th6kdUeT5VhmVsGdUwbvw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1077

DQo+ID4NCj4gPj4+IGRpZmYgLS1naXQNCj4gPj4+IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55YW1sDQo+ID4+PiBiL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2Ivc3RhcmZpdmUsamhiMTAwLWR3YzMueWFtbA0K
PiA+Pj4gaW5kZXggZmJhYmU5OWU5ZDVjLi5kOWM0OTIyNzEyNzEgMTAwNjQ0DQo+ID4+PiAtLS0N
Cj4gPj4+IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxq
aGIxMDAtZHdjMy55YW1sDQo+ID4+PiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvdXNiL3N0YXJmaXZlLGpoYjEwMC1kd2MzLnlhbQ0KPiA+Pj4gKysrIGwNCj4gPj4+IEBA
IC0xMCwxNyArMTAsNDAgQEAgbWFpbnRhaW5lcnM6DQo+ID4+PiAgICAtIE1pbmRhIENoZW4gPG1p
bmRhLmNoZW5Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4gPj4+DQo+ID4+PiAgZGVzY3JpcHRpb246DQo+
ID4+PiAtICBUaGUgVVNCIERSRCBjb250cm9sbGVyIG9uIEpIQjEwMCBCTUMgU29DLg0KPiA+Pj4g
KyAgVGhlIFVTQiBEUkQgY29udHJvbGxlcnMgYW5kIHRoZSBVU0IgZGV2aWNlLW9ubHkgY29udHJv
bGxlcnMgb24NCj4gPj4+ICsgdGhlDQo+ID4+PiArICBKSEIxMDAgQk1DIFNvQy4gVGhlIGRldmlj
ZS1vbmx5IGNvbnRyb2xsZXJzIGFyZSBub3QgY29ubmVjdGVkIHRvDQo+ID4+PiArIGEgVVNCICBQ
SFkuIEVhY2ggb25lIGlzIGNvbm5lY3RlZCB0aHJvdWdoIGEgUEhZIGFkYXB0ZXIgdG8gYW4geEhD
SQ0KPiA+Pj4gKyBwb3J0IHRoYXQgIGlzIGV4cG9ydGVkIHRvIHRoZSBzZXJ2ZXIgaG9zdC4NCj4g
Pj4+DQo+ID4+PiAgYWxsT2Y6DQo+ID4+PiAgICAtICRyZWY6IHNucHMsZHdjMy1jb21tb24ueWFt
bCMNCj4gPj4+ICsgIC0gaWY6DQo+ID4+PiArICAgICAgcmVxdWlyZWQ6DQo+ID4+PiArICAgICAg
ICAtIHJlZy1uYW1lcw0KPiA+Pj4gKyAgICAgIHByb3BlcnRpZXM6DQo+ID4+PiArICAgICAgICBy
ZWctbmFtZXM6DQo+ID4+PiArICAgICAgICAgIGNvbnRhaW5zOg0KPiA+Pj4gKyAgICAgICAgICAg
IGNvbnN0OiBhZGFwdGVyDQo+ID4+PiArICAgIHRoZW46DQo+ID4+PiArICAgICAgcHJvcGVydGll
czoNCj4gPj4+ICsgICAgICAgIGRyX21vZGU6DQo+ID4+PiArICAgICAgICAgIGNvbnN0OiBwZXJp
cGhlcmFsDQo+ID4+DQo+ID4+IEVudGlyZSBhbGxPZiBzaG91bGQgYmUgcGxhY2VkIGF0IHRoZSBi
b3R0b20sIGJlZm9yZQ0KPiB1bmV2YWx1YXRlZC9hZGRpdGlvbmFsUHJvcHMuDQo+ID4+DQo+ID4+
IE9UT0gsIHdoeSBkb2VzIHRoaXMgZGV2aWNlIGhhdmUgZGlmZmVyZW50IElPIHNwYWNlIGRlcGVu
ZGluZyB3aGF0IGlzDQo+ID4+IHBsdWdnZWQgb24gdGhlIGJvYXJkPw0KPiA+Pg0KPiA+PiBCZXN0
IHJlZ2FyZHMsDQo+ID4+IEtyenlzenRvZg0KPiA+Pg0KPiA+IFRoaXMgZGV2aWNlIHRyZWF0ZWQg
YXMgYW5kIHZpcnR1YWwgVVNCIGRldmljZSBhbmQgcGx1Z2dlZCB0bw0KPiA+IHNlcnZlcih4ODYg
Y2hpcCkgb3ZlciB3aXRoIFBDSWUgaW50ZXJmYWNlLA0KPiANCj4gTm8gSSBhbSBjb25mdXNlZC4g
VGhpcyBtZWFucyB5b3UgZGVzY3JpYmVkIHg4NiBEVC4NCj4gDQo+IA0KTm8uIFRoZSBzaW1wbGUg
Z3JhcGggaXMgbGlrZSB0aGlzLg0KDQp8LS0tLS0tLS0tLS0tLS0tLS0tLS0gfCAgICAgICB8LS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KfCB4ODYgc2VydmVyICAg
IHwgICAgICAgfCBSaXNjdiBqaGIxMDAgc29jKFN0YXJGaXZlKSAgICB8DQp8IGNoaXAgKHVzYiBo
b3N0KSB8PD09PT09PnwodXNiIGRldmljZSkgICAgKFVTQiBkcmQgcG9ydCkgfCA8PT0+ICh1c2Ig
ZGV2aWNlKQ0KfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS18ICAgICAgfC0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS18ICANCg0KPiA+IGRpZmZlcmVudCB3aXRoIG9yaWdp
biBVU0Igd2l0aCBwaHlzaWNhbCBwb3J0Lg0KPiA+IFRoZSBhZGFwdGVyIGlvIHJlZ2lvbiBpcyBT
dGFyZml2ZSBzZWxmIGRldmVsb3BlZCBkaWdpdGFsIG1vZHVsZS4NCj4gPg0KPiANCj4gDQo+IEJl
c3QgcmVnYXJkcywNCj4gS3J6eXN6dG9mDQoNCg==
