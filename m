Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403279;
	b=YsSo7jzTzho6rQBAe6mtjeQYsVPNB1Y/uTOUmdoTS3X3s7aNviqkV4nJMBgeeGFsfbQ6
	 bqo8iS9lZruvY+rF6NwIW+NT64BslxU++/YdTmzQ99LXCHAEKgx7HF8RYggw0TL8AI69m
	 NFfFt/0mQWTxxBica2joj/X8jPWkv1TxwXtDkUUru0H+hu5ZYeKhY65E5D/+R4GiMdhfP
	 xVcnPb12Mn6Cry8+I8fg5ZM7OTiHM/Oafttokcf+YxESmDVgkYoGRm4Ug07ZfJejhyyrk
	 APr2uVRJVxknIl8ARaonpBLtFB0vrXJXy6vMUF7lXuQ18bfRaV/dELPuK+tQmkVavDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403279;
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
	bh=ub8BqAAYtm7EpjTzlpiVscc8viravJOWWi/DidIxv5Y=;
	b=LB7K6p51UME1Xsx8hRSABfiH38pyVlfUkheR3cOy5efUpOYVS/pEiDg9XsQ9ZQMrDzLH
	 gPDv13U7XcSPsRf3FXwcZL7fqJlDvoAM2ROcp/7KAxWx14vo7JTqoslVesgcShZqwLNTf
	 bVyuswGkmm60neBIUojDGIvcnrfu42fYJ71xNpa0ZJ6NicGhag6DySSfrKX2dyLnoFCu9
	 Zrn6wW/PXwGc3au4nyDAOsd0hgSbFgqjLKxTizh/Pn1P+62dRaRLvmw0s7Jx3OvHOdT7w
	 eaULj2VCu8XlpbtYY/Nv5d4TzaKei0BsEe+BEaUYWUCUPxL6oBBcHQOyyneqSD+tzTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.91
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2091.outbound.protection.partner.outlook.cn [139.219.17.91])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A36F606A31D;
	Wed, 16 Dec 2026 06:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A36F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ligbs8WnLahrlWa6So4t4yETjLBXEmBE782/wPzTZI7hgMsJcRH1DodY0Xvo7zeVB975NOg4OQEJFl8pNWL9P1qPAO7hTLiF3mohsrLFpmZwtTXqqUG88/btQ9tzzgqwCMGCGjn1ipxnwchKpCQyqfL2s57biR2QGXriMSAsOO4/7WtIFxR8Ygi+AZJQ5K4QSsaIxy+8Qo52kWH3t8KfuZUxoju62njIRVDxz8Onz0IeXnO1XVuo3EeHIN09rxAIZwX4f/3dBBcRAxIEqY3G4eFAKEADrHJ6WprqK8fYo8Ka9gjMXz8m6DPyWXxrdLjVuvUzYfK4elLiHDgYC3xD1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ub8BqAAYtm7EpjTzlpiVscc8viravJOWWi/DidIxv5Y=;
 b=Hh36vPgqlmLdogumrgXSUGRdEcg2nVUX40RRuZ0KQowOcfXWvcvQg0GVc1txSzhHKM7MQtIQKJ8mT6qKOe86lkElt7/4YH9aXb/H2RuYHpi645qkpWPseD4H+R3DexhwzuYsAQkI19EGR+T5uV6Tx8nvl4ehpmsjvfjW3fTPr5+kU1+bXCkHq8WP7/5xo+lTgt7Iggf4RcoenMxc2JFRch1uOr2xcb0XTm0Gn2EyowarI8bM31+uYjN1Km7x//x9QSFzoL4CZm+0OVSz2K4qLRcz45d/tWx9HQ7SEnKiZy7L6ItHBssf6hfj8fma8HAQHsl603VyFNhRNYw4ZU75/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1253.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 06:41:04 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%6])
 with mapi id 15.21.0688.018; Wed, 16 Dec 2026 06:41:04 +0000
From: Minda Chen <minda.chen@starfivetech.com>
To: Conor Dooley <conor@kernel.org>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Rob Herring <robh+dt@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v5 1/4] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Topic: [PATCH v5 1/4] dt-bindings: usb: starfive,jhb100-dwc3: Add
 adapter register region
Thread-Index: AQHdjGo0HU5g37lXTka+s+E/DtL5j7defycAgAC426A=
Date: Wed, 16 Dec 2026 06:41:04 +0000
Message-ID:
 <ZQ0PR01MB111118D65B52B3FEC57F6D63E65E2@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261215075916.107206-1-minda.chen@starfivetech.com>
 <20261215075916.107206-2-minda.chen@starfivetech.com>
 <20261215-imprecise-roundworm-f57357422e68@spud>
In-Reply-To: <20261215-imprecise-roundworm-f57357422e68@spud>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1253:EE_
x-ms-office365-filtering-correlation-id: cf76faf4-0974-4d90-087b-08df5b3f8ec7
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261102130727099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 i+/MeSxE6+z2FNSa9awM8cujzFaMcT49m+oCUqK1oR+VuOI1+Eh5TGeVGWvi9t21D1h5EWZuRX3fJFo6r9HYJqvLnuGwEMZSaiujhjsmZlN+eyuTVMF29NKeM3nLfZB5yogV8i6NyvnQNTT/4tuWhuRjBOUIydYacTRumvdfyatLOcPHzI2QVvh9F+2gWRLBV3E1MPixAt4iVivZ5HsUDotZLhvPug6jb6gGDCmMamVoFsCkXVHZYaiz5DYXEWniph/lFMj34sAp7sJOISg6hzswfM8LtFAhPR2fSp1GR2E19Ik5sdy0CMjBDrO1sP1v95txEfzySgwvTCqbXY9fzz6UJEUXiX01W02r3aPdCNgm6H7c9kk7aZAeE4SC4a5VWOiR3R1Hktsfw6Y+hYOd6HG0mjg/shVcm5EFhtlG72vedpZF+lmVmrmqavrIfjpukXSjRCzqpdQzBnxdum9+UtKF0bQaEbOWcnF/GAVy1rfG3QXKEbxzF6tAzDGGbIh3AIvTdXpYjxV2H0aVOkZu5uCRecwsEIhj5lo4xYhhD54kctVqFis73mvOaGUmuk05
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261102130727099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?QXdib0xNZURxWmxIK0MxNkU0Y2hOa0NOV1hDZjZUWDdST1VKZWZyTDB0YnA0?=
 =?gb2312?B?VU9WbExYR2N2RDhiL2x5aXpjZUFFSFIrN01qdEc1dkhyU2lMbXRHcXdncndu?=
 =?gb2312?B?b2dlVk11TGhqSWl5eWpyRXV4eWdpekh5NnMrNnErUDR3b0dQYU1INFBWZEZX?=
 =?gb2312?B?QlpuaGdFQTdXSEJPN0R2aHBsUVQ0NUplek95ZXhkbzVjbHRyOFYrbHc4STMx?=
 =?gb2312?B?TzFvQXRZYlN0QlJLOE52V0VPczZVZHZscnVNWWRNZ1ErbStmellLeXI4K0cv?=
 =?gb2312?B?VXRieXJQTUdsR1hXWk0xd2dqS1RJVFNvcGN2NktTd0s2Wm5JODFQYlJFNGFy?=
 =?gb2312?B?aHVCeE1pVm04T1ZNcjVST2xMNmxiSnd3Z1d0cWRibmR3VW1INjdjUFhSQ3ZF?=
 =?gb2312?B?RTJyVWM3VXFzV2VZZm0xYVJVQkorZFVvOHE2R0N3R3RkSHB4blJCWXJ3dUp5?=
 =?gb2312?B?L3RrZS8xak54MXpKalRmWTMzSVB0TFV6d0NkSHJ2UkxGMUdnaUZUU3M2NlM1?=
 =?gb2312?B?ZENoVGlsS3ZINmdTSDhqQXVQclMvdzljRkFTY3RWWGJSL0VSWGxLa0U5ejJO?=
 =?gb2312?B?bmgvQ2JVTmE3aVlDbWRXaXJIc2sySDR2dVdmVHhYUWpVemhiVWZML1RRL2po?=
 =?gb2312?B?aFhWbS9Sc05SQi9MMGZqRGFvRkRPUmwybDQzZHQrdmw2UytpdndXeUtQZDYv?=
 =?gb2312?B?WWNvZXpPUDlUUEJhVjZzd29ybzZkYll5S2dtend6eWpSYlhQQzhvMlVXUGto?=
 =?gb2312?B?OUxNY20zcGhNckVjVWF4ZDFST3pNVDhURHh4ZmJWR2IveVloMGdrRWRSekht?=
 =?gb2312?B?bjRvVFJCMWlvOGpHcWE5QWNaK1c1TFNhcFIyZGo2S1VyZ1pUNGhaa3dKZ1Na?=
 =?gb2312?B?aHhNc0hwb0RMUDhHRXBWYm1CQWFvc0xlVWJxU0RBRkowZWlpd1llV2hkTENP?=
 =?gb2312?B?K1Zzbm1PMWE4Qk90ajN1STNLWXpiVGZ2RG1tdHVoVVlEYUxYeE9jL3YwQnFG?=
 =?gb2312?B?SWF4ZFJSMlRHNXpNZjl6UWpYSHhwVGF5ZjZ2UURQNDVzY1F0MUVZUXczTmth?=
 =?gb2312?B?TXdoRVFteVg2dXhLSFRIbUhuOUxBSU1tKzZBL1cyYkRZdTlXa213U1NGQzZj?=
 =?gb2312?B?VHJwZzIyUHVZTzNWcDQ0UXVnZklBVWc1RzU2Y1poVnROdjR4Y21aRzlJdDB2?=
 =?gb2312?B?NFFZNkZQWFBQdFdKUExWcjkva1J0dFM0R2FqNThQRDhtemdOa1FsK1QzNmNh?=
 =?gb2312?B?WnQzY3JBR2hLMEhWSi8vUlVaa1dVSHI3YldXalY0REZPb1VYM1R5TXFKcTRT?=
 =?gb2312?B?K25XMVgybW4rNkQ3cmpkdW9QZUxvdlhzOEVmN2ZyUmw2UjFSNS9taTAwQ1pt?=
 =?gb2312?B?dUdjQXliYUcycHlleWM5WC9WMm8wcHJWZ1E3RHBKVlBoREMyWU55VUdmRkNw?=
 =?gb2312?B?QW5CN3p4M1RyT2tXR1VkNXhPeGVndldCdkl3SUlPR1I3Y0xzSFUxY2YwRU96?=
 =?gb2312?B?b2RUbEZyWDIxbmhVYXVKTys0QkNtcCtkNlc4WmRzUUFJSWN3SGRjaEFoMG1N?=
 =?gb2312?B?TVJZLzJzOXlpR3VkY3pmcEZ3b2dLWnlra1pQTFYvOVU5SjRiZ2FjUnM1cFgz?=
 =?gb2312?B?cHVoQk5hQ2hoK01SL2V0cVRrVjV6TnJxazRhRjVURko1MHpnYUZvbWJEVVk2?=
 =?gb2312?B?cU1hVTRnUTE2eG1QRkZqaDZqK2psU0F2bldyMDg0Wk04a1o5SVBZUTUwWHRR?=
 =?gb2312?B?cUxwNWxlNklFN1JVamF1d0c5SVMxQjJyT3FYR3QrcmljeitKRUVJTEJTekdw?=
 =?gb2312?B?V3QwK3NMellpS3FaNGxCYlNNN3pCMm55Q09sRFhSeE9vU3N2dTQ2YTlzUkxO?=
 =?gb2312?B?d1VnTm5sWFJMVTVwUVdraHlHOWxKQ21ZeEtiaUIzRHZ5QW9qZlViVVJZYTBQ?=
 =?gb2312?B?YTY4TEhRQW1RUExOamhRck5VV1VseEI0S2FRWXZYVTJBSllkOGJqL2Y1azk4?=
 =?gb2312?B?NHdwc0VOUkVUU2tQWFcxT3poZG9RMjQwV2JzUHZUdURjekVBdGZjSkhYc0hz?=
 =?gb2312?B?NGJBeER6ZWJJaGh4S1dveWl4aE5UZkxHbCsvRDZJcVZpUEJIZU9zdlRnVmFI?=
 =?gb2312?B?T2hBbUF6cGx4RVZ0b3ZLM0JxamZmeWR0Rm13MURsQ1JLdTFGeTIxQ2JXOGdG?=
 =?gb2312?B?c0xHV3hRRldDQi94YVZHYjlMdTRwTVYvV3grUC9XVkhDZGZ4a1ZKZTEyRGVu?=
 =?gb2312?B?STEyZ2FxNTIyMTVGVDNXMGtteUJ2VnhZU1lLckJ1elBuZGFzZ2tZU0xWbGg3?=
 =?gb2312?B?Z1hScVJiVkVtdGYxcWIzMzZuNlo5NGZPaERNekxEblZ5a1p6dmhHdz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cf76faf4-0974-4d90-087b-08df5b3f8ec7
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 06:41:04.5641
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ArmVZUr8aE3fs4wSu2OGqvTEjLRGCwKlCyNhJqffcyeSeoHX9w/Gsp+kivUY/h1sxOOqRhLOAr6Zny/V7qdQdWm4uk+8pzSlwWe6lwfd0M4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1253

DQoNCj4gDQo+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDAzOjU5OjEzUE0gKzA4MDAsIE1pbmRh
IENoZW4gd3JvdGU6DQo+ID4gQmVzaWRlcyB0aGUgRFJEIGNvbnRyb2xsZXJzLCB0aGUgSkhCMTAw
IEJNQyBTb0MgaGFzIERXQzMgZGV2aWNlLW9ubHkNCj4gPiBjb250cm9sbGVycyB3aGljaCBhcmUg
bm90IGNvbm5lY3RlZCB0byBhIFVTQiBQSFkuIEVhY2ggb2YgdGhlbSBpcw0KPiA+IGNvbm5lY3Rl
ZCB0aHJvdWdoIGEgUEhZIGFkYXB0ZXIgdG8gYSBwb3J0IG9mIGFuIHhIQ0kgY29udHJvbGxlciB0
aGF0DQo+ID4gaXMgZXhwb3J0ZWQgdG8gdGhlIHNlcnZlciBob3N0IG92ZXIgUENJZS4gVGhlIGFk
YXB0ZXIgaGFzIGl0cyBvd24NCj4gPiByZWdpc3RlciByZWdpb24gdGhhdCBzb2Z0d2FyZSBoYXMg
dG8gcHJvZ3JhbS4NCj4gPg0KPiA+IE1vdmUgIkFsbE9mIiBwcm9wZXJ0aWVzIGFmdGVyICJyZXF1
aXJlZCIgYW5kIGRlc2NyaWJlIHRoZSBhZGFwdGVyDQo+ID4gcmVnaXN0ZXIgcmVnaW9uIGFzIGFu
IG9wdGlvbmFsIHNlY29uZCAicmVnIiBlbnRyeSBhbmQgYWRkICJyZWctbmFtZXMiLg0KPiA+IFRo
ZSBEUkQgY29udHJvbGxlcnMga2VlcCBhIHNpbmdsZSByZWdpc3RlciByZWdpb24uDQo+ID4NCj4g
PiBUaGUgYWRhcHRlciBpcyBvbmx5IHByZXNlbnQgb24gdGhlIGRldmljZS1vbmx5IGNvbnRyb2xs
ZXJzLCBzbw0KPiA+IHJlc3RyaWN0IGRyX21vZGUgdG8gInBlcmlwaGVyYWwiIHdoZW4gdGhlIGFk
YXB0ZXIgcmVnaW9uIGlzIGRlc2NyaWJlZC4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IE1pbmRh
IENoZW4gPG1pbmRhLmNoZW5Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4gPiAtLS0NCj4gPiAgLi4uL2Jp
bmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55YW1sICAgIHwgMzcgKysrKysrKysrKysr
KysrKy0tLQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMzIgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlv
bnMoLSkNCj4gPg0KPiA+IGRpZmYgLS1naXQNCj4gPiBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy91c2Ivc3RhcmZpdmUsamhiMTAwLWR3YzMueWFtbA0KPiA+IGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55YW1sDQo+
ID4gaW5kZXggZmJhYmU5OWU5ZDVjLi5mNGRiMDE4NmZiMzUgMTAwNjQ0DQo+ID4gLS0tIGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55
YW1sDQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFy
Zml2ZSxqaGIxMDAtZHdjMy55YW1sDQo+ID4gQEAgLTEwLDE3ICsxMCwyNiBAQCBtYWludGFpbmVy
czoNCj4gPiAgICAtIE1pbmRhIENoZW4gPG1pbmRhLmNoZW5Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4g
Pg0KPiA+ICBkZXNjcmlwdGlvbjoNCj4gPiAtICBUaGUgVVNCIERSRCBjb250cm9sbGVyIG9uIEpI
QjEwMCBCTUMgU29DLg0KPiA+IC0NCj4gPiAtYWxsT2Y6DQo+ID4gLSAgLSAkcmVmOiBzbnBzLGR3
YzMtY29tbW9uLnlhbWwjDQo+ID4gKyAgVGhlIFVTQiBEUkQgY29udHJvbGxlcnMgYW5kIHRoZSBV
U0IgZGV2aWNlLW9ubHkgY29udHJvbGxlcnMgb24gdGhlDQo+ID4gKyAgSkhCMTAwIEJNQyBTb0Mu
IFRoZSBkZXZpY2Utb25seSBjb250cm9sbGVycyBhcmUgbm90IGNvbm5lY3RlZCB0byBhDQo+ID4g
KyBVU0IgIFBIWS4gRWFjaCBvbmUgaXMgY29ubmVjdGVkIHRocm91Z2ggYSBQSFkgYWRhcHRlciB0
byBhbiB4SENJDQo+ID4gKyBwb3J0IHRoYXQgIGlzIGV4cG9ydGVkIHRvIHRoZSBzZXJ2ZXIgaG9z
dC4NCj4gPg0KPiA+ICBwcm9wZXJ0aWVzOg0KPiA+ICAgIGNvbXBhdGlibGU6DQo+ID4gICAgICBj
b25zdDogc3RhcmZpdmUsamhiMTAwLWR3YzMNCj4gPg0KPiA+ICAgIHJlZzoNCj4gPiAtICAgIG1h
eEl0ZW1zOiAxDQo+ID4gKyAgICBtaW5JdGVtczogMQ0KPiA+ICsgICAgaXRlbXM6DQo+ID4gKyAg
ICAgIC0gZGVzY3JpcHRpb246IERXQzMgY29yZSByZWdpc3RlcnMNCj4gPiArICAgICAgLSBkZXNj
cmlwdGlvbjogRFdDMyBkZXZpY2UgY29udHJvbGxlciBQSFkgYWRhcHRlciByZWdpc3RlcnMNCj4g
PiArDQo+ID4gKyAgcmVnLW5hbWVzOg0KPiA+ICsgICAgbWluSXRlbXM6IDENCj4gPiArICAgIGl0
ZW1zOg0KPiA+ICsgICAgICAtIGNvbnN0OiBjb3JlDQo+ID4gKyAgICAgIC0gY29uc3Q6IGFkYXB0
ZXINCj4gPg0KPiA+ICAgIGludGVycnVwdHM6DQo+ID4gICAgICBtYXhJdGVtczogMQ0KPiA+IEBA
IC00Nyw2ICs1NiwyNCBAQCByZXF1aXJlZDoNCj4gPiAgICAtIGNsb2NrLW5hbWVzDQo+ID4gICAg
LSBpbnRlcnJ1cHRzDQo+ID4NCj4gPiArYWxsT2Y6DQo+ID4gKyAgLSAkcmVmOiBzbnBzLGR3YzMt
Y29tbW9uLnlhbWwjDQo+ID4gKyAgLSBpZjoNCj4gPiArICAgICAgcmVxdWlyZWQ6DQo+ID4gKyAg
ICAgICAgLSByZWctbmFtZXMNCj4gPiArICAgICAgcHJvcGVydGllczoNCj4gPiArICAgICAgICBy
ZWctbmFtZXM6DQo+ID4gKyAgICAgICAgICBjb250YWluczoNCj4gPiArICAgICAgICAgICAgY29u
c3Q6IGFkYXB0ZXINCj4gPiArICAgIHRoZW46DQo+ID4gKyAgICAgIHByb3BlcnRpZXM6DQo+IA0K
PiA+ICsgICAgICAgIHJlZzoNCj4gPiArICAgICAgICAgIG1pbkl0ZW1zOiAyDQo+ID4gKyAgICAg
ICAgcmVnLW5hbWVzOg0KPiA+ICsgICAgICAgICAgbWluSXRlbXM6IDINCj4gDQo+IElzbid0IHRo
aXMgcmVkdW5kYW50IGJlY2F1c2UgdG8gZ2V0IGhlcmUgeW91IG11c3QgaGF2ZSB0d28gZW50cmll
cyBzaW5jZSBhZGFwdGVyDQo+IGhhcyB0byBiZSB0aGUgc2Vjb25kPw0KPiANCj4gQ2hlZXJzLA0K
PiBDb25vci4NCj4gDQpZZXOjrCBidXQgdGhpcyBpcyBtb3JlIGNsZWFyLiBQcmV2aW91cyB2NCBJ
IGhhdmUgZGVsZXRlZCB0aGVtLiANCkNhbiB5b3UgYWRkIHJldmlldyB0YWcgaWYgSSBkZWxldGUg
dGhlbSA/DQpCdXQgNy40IG1lcmdlIHdpbmRvdyB3aWxsIG9wZW4gaW4gbmV4dCB3ZWVrLiBJIGRv
bqGuoa90IHRoaW5rIHRoaXMgcGF0Y2ggc2V0IGNhbiBiZSBtZXJnZWQuIA0KSSB3aWxsIHNlbmQg
bmV4dCB2ZXJzaW9uIGluIHY3LjUtcmMxICANCg0KPiA+ICsgICAgICAgIGRyX21vZGU6DQo+ID4g
KyAgICAgICAgICBjb25zdDogcGVyaXBoZXJhbA0KPiA+ICsNCj4gPiAgdW5ldmFsdWF0ZWRQcm9w
ZXJ0aWVzOiBmYWxzZQ0KPiA+DQo+ID4gIGV4YW1wbGVzOg0KPiA+IC0tDQo+ID4gMi4xNy4xDQo+
ID4NCg==
