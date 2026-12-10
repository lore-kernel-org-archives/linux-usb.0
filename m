Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870721;
	b=NsUDtR7mN6475LI0UI6xtaRCGcuv8xo797ZN/PlIwK0cqYnTXuyOTYf5kvtZuX8nzAFu
	 nAHwRzsH+0DNhOwYo2afHZZK1Mec+u1V5K5E/mFif0jzjq/qeUyWZ6M2w4lCKVDrMqVOS
	 Ia3u75NuSD6rUzqF5bHrNhr1+ZA51/AwJ7qMzjdQmxazI3ulxs95w9d++BBXca1/q1Hxf
	 2r4kU3YqH6yI/TLgLIpeeOxxmzIp1Ufdu5AqJ1a8CDI39QOIcxIdFSCLsVfjDldsExBCQ
	 pI7EwXXIyFLrDc6+jej+UzM95JykOQo0kfBrTLPvGCo77U4OHkMRyqYQgwzlnHc8SDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870721;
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
	bh=Qj/DhbrQAeuNOmiw1Nzki7c952bBeL9ETQ1ozeiaIzA=;
	b=4eh0TUBkwx4aL/D4c54jafdBniyGuD7lK+kNAFuiHMwxQc1bEfKFJAQyVpDnFNIn0oVj
	 roWlQ4fyIsjqoy7CGSP6NIW6HQtsK7r2zVbR4QR4LnvQAQmfpTOf46YDyLXDMGsfMkeQ7
	 tSWwWHSCPaIYC+MWNkPWAy7rabgvY3zy2WbNk0ZeVJFAS/vLuatXPPtiaU6gPE5DgC7LA
	 3rdyPiQaYxqYScFMW/xRRMdLLRU5nnaCXU53eQYMgVVqwfd8i5qO07463FSyIgf1xJk0n
	 ILF+RmILAyb0SgfQSd4UuuBe3e1a9639LpMBfk+PIN9rK7u291jti/F9NuqMJjiN6Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2126.outbound.protection.partner.outlook.cn [139.219.146.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FC9606A338;
	Thu, 10 Dec 2026 02:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FC9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FjQp5gZiN8MfJeYvpane08iqB1Y61stzkHqbPBva4CNIkl63yUXC3OxO7nv6NfEvWWKYC3Ce/aw3iVM6CY+GQIY7h9C12C+N3UyID3eEcxdZYKmT++g/fdhYIydBbzeLI42yhWhiAfJOwFAoCIHM+KUKAsaUr/vdqi/Smau50Zm8koz3v7HQPWUkYyvA4iZ0oby5aElXf5zlq90u0x/maPebAbEcOuOeWxYQr6BgS4rZTx/widpggvQ6TAsPTk76e0eUP7AgcvQX1fs/d/19RB5xdaHpJK6zRgpX6F6WPjjr+VjyAEY2NuWONDDAE1+3NOJhH/+IcuQwoRCxhFMuoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qj/DhbrQAeuNOmiw1Nzki7c952bBeL9ETQ1ozeiaIzA=;
 b=jZPqEzzcq56k1x2NSdve0RGiyszT2gqR+xLyzVqTrUzkS5/kJ/IiSQewrUTxU12VnLpE65mCQYE3MFcd6f+pQoA6Oh9zCGFvbLIWw/bDmOyBzAv5+x/uCympBB31eJ9HSmJB/7RqH9thraoMQ+jiOtEFsKqfyVeTVJ2GOuugFVOF7IoZnv2AyskOylzcSLYcDecxpwoxPKl+qE06I8NYAtlqTWu/Zxh70Fpqv8vCongH6ch9cUVdnhVPO6WuD4uDhNL0JtbcaoReyZ43FxGS9c6ZlZuMUyA/7wNdM7P4Lr7amO00EYudwniHn4okSGGjYbiata/csRoEC5LtjEO8XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1030.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 02:45:09 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 02:45:09 +0000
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
Thread-Index: AQHdhtl9ErV/0EvRSECeVwel6ZoQH7dUWmoAgAAwLWCAADFyAIAAz0sQgAAH6QA=
Date: Thu, 10 Dec 2026 02:45:09 +0000
Message-ID:
 <ZQ0PR01MB1111A55145931094B4E7E0BDE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
 <20261209-sceptical-nano-mink-25ade0@quoll>
 <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
 <ZQ0PR01MB11118CBC3610AE34D016A61BE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
In-Reply-To:
 <ZQ0PR01MB11118CBC3610AE34D016A61BE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1030:EE_
x-ms-office365-filtering-correlation-id: 18b9fa42-8369-44ce-75a9-08df56679b2a
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|4143699003|261009223027099003|38070700021|22082099003|18002099003|56012099006|261102130727099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 61hcxQKpnfn/xU77MlWBD2SA9YHUSDRri7R3Ot5v56VQfB+NdYtS0QX8GM8VE80uriXiL8pXGHPUkvbBCtgmnVWDj7hUe0RyDsgUWx6/E8ASyPK5X4kenWQqWFRzG0NRF5iBwuHZgfbGymLWpIfDZunrdv0BnY4FzMKdpSFG2Xk7a6kjdPHHV9F4iSCK087Nt4Sx5MkVihjSNaypW6nlw/hv74CfkQwh8X379pGMN2XtML75xri2FLzXBO5BtdBuKgDIH9b0buZR+qCTUQtFT98p5hzNYiz5xLvg7YOVH1MioNIbGLDBlkNQ6LnYufq9yOyZFHPRM4McjQJZ84BINVEs9vTaH/gM4hmSyHKGyXtv7CzTTcxMyC2yJepqpFtHfJhYKc9KP+WER1TTuwp9nh6/INq33i2kQwwyavzIlTlbZYSlUtqxm3HZvIaMxSiOv42h6clwTelhqAQW0/RUQcZcky0rsf7PHOapv8afLwqvL593OQNM98Om3G13VERfAkO3tJaxtfxwSVU5sODuHwh0oK7MuIVT3PKxg0QIoRWDXdSv2ZZUww+bENfrzJyU
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(4143699003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261102130727099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TStyd1ZwMXZ6dGpDN20vT3JYbUoxT2wvRSt3UTZnNWw3VXJJRExQeXpld3dm?=
 =?utf-8?B?aVJKWUYzemRPV2Q2bkh2QlZjeC9ybzNkemNLYk5SdFA4Rk01NGhsTGhNUHdr?=
 =?utf-8?B?ODFDMVE5bDh4enIwQzU1WkZjZm1jQUJaMk96S2E5NTFNc21ERDRPQWxmNndX?=
 =?utf-8?B?enVUWlROS01OQ1VsaEVpR2ZEMm1Ud3B2ekUzN1p0cy80QlZxOEZZNW8xK2RE?=
 =?utf-8?B?VCtMdVRZRGpVdnNlWkNMME1lcEJ4SjIyK0VoTlB6Y05sdmx6czJqVTlFUkFL?=
 =?utf-8?B?dHBIcFVwZFA0YlRzUzMwNVdGMmdNTzl6djY2am1qVkNWSGtIZ3FPUnhhRGlx?=
 =?utf-8?B?SDVxNVRsajZBVFJ0eCtodFdyYlJjNnNFcXhsdmY1VHFTUWI3cGJKMndWQmtJ?=
 =?utf-8?B?Y0dRbFdHam1lZUpaQ2xlZ3RkTWtGMkdTdngxeDUrRFU0elZHd3dxWUQ4RmhQ?=
 =?utf-8?B?Z3lpclJ2UHh2cUdrMlVYR1FMeEJ1ZnJ4TmEzdnc4U3dqYUdGYUVLMVhZL2tB?=
 =?utf-8?B?VjBlalhTZlUyblQ4b3RCb0dJR3p3YTY4eGpuM0I0dGN1RGM1a2NudytvU2pW?=
 =?utf-8?B?OHo0WW5sSDF5UjE2QzJ2WDVwbTZGMkVTNzlQSFlZLzlOM2pGeHNwZ1BNWlRp?=
 =?utf-8?B?TlFzcWM5ZnZvb3dqSkFCOVpaNDhDZXEyQ2V4eGo4K2U2bUVTVUZQa3JPcVFG?=
 =?utf-8?B?b0VFMnBESGt3d21YRGJ0MWVLb3hiemhYTHZ1dVBZdDUzN1VuMHRyTnhrQ3c3?=
 =?utf-8?B?WXAvclFBTUI3cS9DcmJxd0UwQmY4RG1EVVhtK2lSQTdrbmt1ODBweGg0bXJX?=
 =?utf-8?B?U2lJRThnQmRnNkd3d2w4MVhVRWd3Y1Q5U1dqdXZuNUhFa0twVWIzenlkYkxL?=
 =?utf-8?B?WThKSXNXL0RRVmlENHMwZ0o2NHNtMEFVQW1EdUVkVWI2L2NNNEtZZlFOS1pH?=
 =?utf-8?B?RUM5enZmZGJ2K0E0ZzhqRUxNNVBvTXlDY05zSjM2VkoyejhBS1hQSFhreTVO?=
 =?utf-8?B?SjBIWEI4eUI1cEpzdFU3Z05pRi9MdFBQOWIyVnpCaDk4SEg5bTR3MTlOd0hw?=
 =?utf-8?B?ODVWT2d5TUk5bVNHeC9maHh5SDA4Sm1TRFZXaEhHRklnaWcvdEhuOWdOSFZh?=
 =?utf-8?B?S3VMNk81WVpBb0ViNFhCQmpwYjNjQ1dGUXIyekVEZTFoM21PNWNaRU9yS05S?=
 =?utf-8?B?aS8rOEYyT0daMmpnUnpFM0xxK0Vub0p4dHNlNDNCL3JsOGdZZHZwYjQrZjZE?=
 =?utf-8?B?aGlVTTdGUzlZL2NIWkNtU0g2c0lnVFRMdEpZVE9qQWREZStZQXU5cFhPSWdw?=
 =?utf-8?B?dWVaSzhma0lHUFpLNkR6R1pWOXRIMFN5c1ZFdEp3RFArMUU4MWIyK054aFFH?=
 =?utf-8?B?ZVhMYXM1bDhiQ1JETXVTYWllT0NrR0QxN3RHeWZGYm16dFZIMmtERnk1VlBH?=
 =?utf-8?B?ZmhPMlNNdEc5QmlKa0FiUFR5djVTTm0rNUdOUXVBdzU2S2NJbVpaL0o4dC84?=
 =?utf-8?B?S0RnTXR6aTl0QUM3WmdHbXo1RUxDUEYrR21ocThuYlh1UTVrdW8yMy9FNFFE?=
 =?utf-8?B?RkZIZDZkbkJUT3ZzUEp6c3VQV0Z2ZEh6UVIyS2R3ZU45UXRCVlNKbzFLbE1C?=
 =?utf-8?B?bnV2NFZubWZ3ZEpFYkEydjZYZHlBMjBhS0YrMWVKMWcrQXQ2L01RckxLVStQ?=
 =?utf-8?B?eUZOU3JBbkhpV0pRaGo4TVozYTVwa0t3SlFXR2xCWWU0ZVpQRExYeDZwaG1j?=
 =?utf-8?B?eXZ0OEpOYXZ6MW1QOU91aVJCRkN2eWpaYnI0Ti9DMDlpTk0wSDJWNERkclB1?=
 =?utf-8?B?UmdtdkJuRGU1M05ZOVcwTDVaZGRHTlFCVExnaE9TMWp3Y3paZW1BYVkyK0F3?=
 =?utf-8?B?WHZIOVFWa1RxK2VlZ3h3N1pNc1hGOERSUTlCYUF6LzdMTUtSZkRUUEFmZ0Jw?=
 =?utf-8?B?Q0RxQ0txMmJyeVZxL2hTWDZQZEphbzZKeWw5REpTWmRpQTdlaDl6VnVjVXhh?=
 =?utf-8?B?OWZTNXBWMWMzaFgva1RuVk1wekJaSDNza1FKNHRPNEIxQlVTZUIxQ3VEUEQ4?=
 =?utf-8?B?MnNNVnd3VmlJb21kYndFbzE0ak9XS2JtTG1lbG1ibEVPNG9tdXhzYUs4Ukcv?=
 =?utf-8?B?WGJ0Zk14QUt5Nk9MelpOY0E4SlM4Uzc4NHRqbmwrby9Pd2VBNWpwUmFhZWlj?=
 =?utf-8?B?d3VrMVEzSThPaUZLbnV5SXVLbmJIYUlmUWJraWM3Zk9iWXhhRmhuMFJNU2NM?=
 =?utf-8?B?NDc1OWowOENMbm96eTRYVDZDRHIzQnhxNFp3YzNiSHdCaVRwQXdFSXdvZ1pG?=
 =?utf-8?B?aDJBWGE1NlZ0ZDdsZWk2MG1Va3NOYVJsZ3Znb2NZUG10VHBUUFNIZz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 18b9fa42-8369-44ce-75a9-08df56679b2a
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:45:09.4754
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: q3X0Pn4su53UrJjg60WaUQlw5BuhQfyz3+aWBCVEF6hvQXFlfBpt90sVmUk7koH1ESjt1+9WAuh9CspL3HhXp6K1FDX8JW9suNMvPD+/1rg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1030

DQoNCj4gDQo+ID4gPg0KPiA+ID4+PiBkaWZmIC0tZ2l0DQo+ID4gPj4+IGEvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55YW1sDQo+ID4g
Pj4+IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIx
MDAtZHdjMy55YW1sDQo+ID4gPj4+IGluZGV4IGZiYWJlOTllOWQ1Yy4uZDljNDkyMjcxMjcxIDEw
MDY0NA0KPiA+ID4+PiAtLS0NCj4gPiA+Pj4gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvdXNiL3N0YXJmaXZlLGpoYjEwMC1kd2MzLnlhbWwNCj4gPiA+Pj4gKysrIGIvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9zdGFyZml2ZSxqaGIxMDAtZHdjMy55DQo+
ID4gPj4+ICsrKyBhbQ0KPiA+ID4+PiArKysgbA0KPiA+ID4+PiBAQCAtMTAsMTcgKzEwLDQwIEBA
IG1haW50YWluZXJzOg0KPiA+ID4+PiAgICAtIE1pbmRhIENoZW4gPG1pbmRhLmNoZW5Ac3RhcmZp
dmV0ZWNoLmNvbT4NCj4gPiA+Pj4NCj4gPiA+Pj4gIGRlc2NyaXB0aW9uOg0KPiA+ID4+PiAtICBU
aGUgVVNCIERSRCBjb250cm9sbGVyIG9uIEpIQjEwMCBCTUMgU29DLg0KPiA+ID4+PiArICBUaGUg
VVNCIERSRCBjb250cm9sbGVycyBhbmQgdGhlIFVTQiBkZXZpY2Utb25seSBjb250cm9sbGVycyBv
bg0KPiA+ID4+PiArIHRoZQ0KPiA+ID4+PiArICBKSEIxMDAgQk1DIFNvQy4gVGhlIGRldmljZS1v
bmx5IGNvbnRyb2xsZXJzIGFyZSBub3QgY29ubmVjdGVkDQo+ID4gPj4+ICsgdG8gYSBVU0IgIFBI
WS4gRWFjaCBvbmUgaXMgY29ubmVjdGVkIHRocm91Z2ggYSBQSFkgYWRhcHRlciB0byBhbg0KPiA+
ID4+PiArIHhIQ0kgcG9ydCB0aGF0ICBpcyBleHBvcnRlZCB0byB0aGUgc2VydmVyIGhvc3QuDQo+
ID4gPj4+DQo+ID4gPj4+ICBhbGxPZjoNCj4gPiA+Pj4gICAgLSAkcmVmOiBzbnBzLGR3YzMtY29t
bW9uLnlhbWwjDQo+ID4gPj4+ICsgIC0gaWY6DQo+ID4gPj4+ICsgICAgICByZXF1aXJlZDoNCj4g
PiA+Pj4gKyAgICAgICAgLSByZWctbmFtZXMNCj4gPiA+Pj4gKyAgICAgIHByb3BlcnRpZXM6DQo+
ID4gPj4+ICsgICAgICAgIHJlZy1uYW1lczoNCj4gPiA+Pj4gKyAgICAgICAgICBjb250YWluczoN
Cj4gPiA+Pj4gKyAgICAgICAgICAgIGNvbnN0OiBhZGFwdGVyDQo+ID4gPj4+ICsgICAgdGhlbjoN
Cj4gPiA+Pj4gKyAgICAgIHByb3BlcnRpZXM6DQo+ID4gPj4+ICsgICAgICAgIGRyX21vZGU6DQo+
ID4gPj4+ICsgICAgICAgICAgY29uc3Q6IHBlcmlwaGVyYWwNCj4gPiA+Pg0KPiA+ID4+IEVudGly
ZSBhbGxPZiBzaG91bGQgYmUgcGxhY2VkIGF0IHRoZSBib3R0b20sIGJlZm9yZQ0KPiA+IHVuZXZh
bHVhdGVkL2FkZGl0aW9uYWxQcm9wcy4NCj4gPiA+Pg0KPiA+ID4+IE9UT0gsIHdoeSBkb2VzIHRo
aXMgZGV2aWNlIGhhdmUgZGlmZmVyZW50IElPIHNwYWNlIGRlcGVuZGluZyB3aGF0DQo+ID4gPj4g
aXMgcGx1Z2dlZCBvbiB0aGUgYm9hcmQ/DQo+ID4gPj4NCj4gPiA+PiBCZXN0IHJlZ2FyZHMsDQo+
ID4gPj4gS3J6eXN6dG9mDQo+ID4gPj4NCj4gPiA+IFRoaXMgZGV2aWNlIHRyZWF0ZWQgYXMgYW5k
IHZpcnR1YWwgVVNCIGRldmljZSBhbmQgcGx1Z2dlZCB0bw0KPiA+ID4gc2VydmVyKHg4NiBjaGlw
KSBvdmVyIHdpdGggUENJZSBpbnRlcmZhY2UsDQo+ID4NCj4gPiBObyBJIGFtIGNvbmZ1c2VkLiBU
aGlzIG1lYW5zIHlvdSBkZXNjcmliZWQgeDg2IERULg0KPiA+DQo+ID4NCj4gTm8uIFRoZSBzaW1w
bGUgZ3JhcGggaXMgbGlrZSB0aGlzLg0KPiANCj4gfC0tLS0tLS0tLS0tLS0tLS0tLS0tIHwgICAg
ICAgfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLXwNCj4gfCB4ODYg
c2VydmVyICAgIHwgICAgICAgfCBSaXNjdiBqaGIxMDAgc29jKFN0YXJGaXZlKSAgICB8DQo+IHwg
Y2hpcCAodXNiIGhvc3QpIHw8PT09PT0+fCh1c2IgZGV2aWNlKSAgICAoVVNCIGRyZCBwb3J0KSB8
IDw9PT4gKHVzYiBkZXZpY2UpDQo+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiB8LS0tLS0t
LS0tLS0tLS0tLS0tLS0tLXwgfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS18DQo+IA0KU29ycnkNCg0KfCB4ODYgc2VydmVyICAgIHwgICAgICAgfCBSaXNjdiBqaGIx
MDAgc29jIChTdGFyRml2ZSkgICAgfA0KfCBjaGlwICh1c2IgaG9zdCkgfDw9PT09PT58KHVzYiBk
ZXZpY2UpICAgIChVU0IgZHJkIHBvcnQpIHwgPD09PiAodXNiIGRldmljZSkNCg0KPiA+ID4gZGlm
ZmVyZW50IHdpdGggb3JpZ2luIFVTQiB3aXRoIHBoeXNpY2FsIHBvcnQuDQo+ID4gPiBUaGUgYWRh
cHRlciBpbyByZWdpb24gaXMgU3RhcmZpdmUgc2VsZiBkZXZlbG9wZWQgZGlnaXRhbCBtb2R1bGUu
DQo+ID4gPg0KPiA+DQo+ID4NCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gS3J6eXN6dG9mDQoNCg==
