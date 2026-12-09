Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796813890;
	b=DbIQuLoHFkDOzDrFlX97PDxSwxYfb9iN+K5WUoKlAFCvIcDpcyamUvGRQQqTFtgxOBTy
	 8O4/P1/wf0XIXa/oLME76tZT2KVxlp8MDMghVKy8CrDTl0tXpuG0VEpE4TPijqJUOSiJF
	 Qcw81WERCJ1FCi3kkBdPSnGWMFZviFvprFUzvkDjXkVi4sLbu53YjSNrH1w0gJQotbEse
	 32ONBvoSXwXpBA73ng6nr3eUz08NEmNvbwoIq9O3mGZAD85uxJ6bsz3nXoUpOHXBn8wDg
	 r65QFQTg1Z2Uxpw6Fe63evafGqMF8pQvtTjc+zR5Um1UsQ5R3WA6idxNDgmzIwaMGzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813890;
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
	bh=fE+fRzE8XBvBO7K2pZQ+ARG4AsWCzqmim4Pwovj39lc=;
	b=EuR8haVRXUP+oDEd5LKKX2MSoLO9Iik9wBuJzsJcQ/gyMPSpQHWTPREGEY8Qc5mkb2DZ
	 Api/H7jqRXuL3DH1H2VkZGibaOtzHyFyWTFrTdnVZCPqDDsn94Quf4/14vsfukib6YrnN
	 T83Q6TwObozU+H7cPAu6B3VoILQHWtzcbJVm33e1WuZcwKZX9vkRt1/YhircaA5HmNO4i
	 g42ej+g1a+UQbxJG9y656l6NHtOWvO1KFtEJs4xIsTEoiqOO/V7DWho+3L1jKG1mEyPp8
	 ToRHCqSLpozo+EKIoVtyQu2wKnhB90FkTufWKwmM7lHLK60i+7qF77/4cIO7u926qQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.113
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2113.outbound.protection.partner.outlook.cn [139.219.146.113])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB71606A31D;
	Wed,  9 Dec 2026 10:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LjWh4H+k0x2RT69W3D+/l23fFR85/rjUsJtIKtEo79DUS8PVbLaKq/xbbDKGAe0r8QpFmopBaa8ez4GDDItKWbkp10xncvhBNkNYGzR18j8Y8fCMIigltwuVLfauQCFRkMmb//AGyDv5AQFbrwS0kyi4WkNqJsE2R30wsOdjFXSu/2e+saiAHfF/FDJas60w60oAeLXcZQiItzP0zDyeIsV4x1P/whwrwCrGB9+iWEvrIzzao/OJxyK1Sxkmfjr58TKgmWJ4isqbPNz9MxWCbJqHTdVxfhstiR7eH4eofRRLSfDWIIllbvn1EbBC4n0dhzQaUz7/ed5rVyolwbOrYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fE+fRzE8XBvBO7K2pZQ+ARG4AsWCzqmim4Pwovj39lc=;
 b=FM+zhMh7GxnB7Xn+zA2qLKRqK2sJd5BLuWeVneYCehMg7RkpJkQvfAEWqe7nffixdnE1U9vcNiiwC2jfUZ5DdWDa8l1ZyhUMhJDARRGaTTjHepeP7eYdN29r/2aHBKmNysOA7jy4ADf1fIRQ6ygdsFVvDJK3N1huNrnd9LP9z/ltiyph6PnUHiQqW47cn1+HP5FinQdmKsd03MUaGSYSE/5kImzCiVT2dwC9Ye3xF4prJR5nt9GTASFqBHAtLOuDTTlgS+2cssxhd5lfBS5Bo3Wm5n4ElgazmAeDG38Ve3usrBpsUgP3bl/yMAxgp07YDf9MSi2iak2oZ8hoc3Wu3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB0952.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:57:57 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Wed, 9 Dec 2026 10:57:57 +0000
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
Thread-Index: AQHdhtl9ErV/0EvRSECeVwel6ZoQH7dUWmoAgAAwLWA=
Date: Wed, 9 Dec 2026 10:57:57 +0000
Message-ID:
 <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
 <20261209-sceptical-nano-mink-25ade0@quoll>
In-Reply-To: <20261209-sceptical-nano-mink-25ade0@quoll>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB0952:EE_
x-ms-office365-filtering-correlation-id: 96ee800c-67ba-4884-face-08df55e3489b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|22082099003|18002099003|261022075727099003|56012099006|10067099003|261028144727099003|261026140227099003|261009223027099003|261102130727099003|261022105027099003|38070700021|261026121527099003;
x-microsoft-antispam-message-info:
 IW09LxkoYtOmgb0Fl9gJ0ugehBPvJUzz/k0r1VyibVhXTSGNVitVah67cS2vVa6XNfZY4KEwL6UwNMwU8R4105cZHr91/rBtew5rLGK8mY71EAffsWDRxz2I37QUxI9MkcB4GCcK1p4++6vuK/YIyQCJz8kcklbbJF0hCxiytGylyynpPkoSiCfccdaZrPnEsYN7gzDgdgaMCT8gF9ckGn82GaROsOQR3hDYaWY9TRJdis5DxJKE/dDR5INyfiuiyXMmJptHgYqcfI72QwHGFTgUtJ2Ksc50s/iIfdAieTbmgAJT1Rzptrh+R7lJhUKLmi9/Y50BNYe1CdJu4ZVvVT/Ek1t9Cx+Ufdll/w2RDZReOMIJnfWYjCZAYd0y3gG2lZzYxY9esAYEKPtBmMlEbrQZrAaEu2cMPkcDMiWTQT9Sr1rlBqKX5sBohhecJ7nf99h05sf3n36G0FuJ70xR7C+TolfHBhCehWMxtbdoEuEy34wK2M2Hr2MMErQUDVvHSb8fIFYSF59/8Ek1ujtqX+dcL8xFGyJCT4342mzmy5m1ovbH2nHR7aMnPIXs6c8t
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(22082099003)(18002099003)(261022075727099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102130727099003)(261022105027099003)(38070700021)(261026121527099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RTlyUStoclpHL1l6RXBiN3AyeWpUaC9mcjl3S3U0ejA3OFNXTDIyRTZoNnNw?=
 =?utf-8?B?cExJaThkNk82RHIrOENVWXVHdlNTSHp4ODR5aVloVDRtNXV4VTlxV3RPeXNT?=
 =?utf-8?B?OWVoK1lvL0g3T1dJU0p1MGs4ZVhkOWh3VkM4SGd0Vys3QjE3eTlmNUZMWXpH?=
 =?utf-8?B?TUdzMEc0bVVVdWpIMDVyM1AxcVd4Q0RkZllRcCtvb0ZuUDFFSEl4TmxnRS9O?=
 =?utf-8?B?MU5XaGpkV21xT2hwNStUVlBRYSsyeVVGd3J5cFAzMFN5Qm5sT0t5RXllWTBq?=
 =?utf-8?B?aVoxWGJvUEhMSjgveHhwWXhjMTNzZGo3dlFXaDlsOFZFR1BIK2IwZzlTalJK?=
 =?utf-8?B?WnloUlVackMzV21qUnpCWC8xVGU5SmFGa2JMVDhOUUMxSUpFbm5SZHZnT09v?=
 =?utf-8?B?VktDeWg5YWlqK1E5QmN6a3c1REhoeVZoL1MrbDNFQVZQZStMSnAxMEZUMWU1?=
 =?utf-8?B?R2hhNmxCMkdxTFE5ZGtCeGI2RDk2c3lUaHBWekoyUmdzR21Lb3FwOThqQ0ZJ?=
 =?utf-8?B?L0d6MkNaa1Q0c1p6OE9ObjdZZ2tncG5jdThCT0NiQW5Sc1YwcUpKdFBRQ3pv?=
 =?utf-8?B?VnFPNVRvWGhGOHo5Y2Z2TEwwSEduc0lFWTFCdUNPMUR3bks1NWZIYjR3Nk84?=
 =?utf-8?B?TGhNY1pIODBacHVQdStmdEZiZEprT2p6cWNzdkc0THZnSzdaOWc0QTNHOGd3?=
 =?utf-8?B?R1B0bmNKOFR5UW41eStVS0F6TmVXMUNjWjlEaGNtWm56MWQ4czVBaGcwdlZE?=
 =?utf-8?B?amdsTkxjMVBBNXA0YzZVRFJ4enBKK090SWlTaFFvb0syV0hGbGtaR2tuUG5z?=
 =?utf-8?B?SUphQk9LTmNLWENrUlFWcFRZQUZsd0JNaWJjYW04K1VhYzhrdjNyVjU2MUxN?=
 =?utf-8?B?aCtIUUJ2cENjNysyMk42U2xSK1V4QXNHK1FBdFQweHNBbmtyekM3WFptVWFj?=
 =?utf-8?B?WmFPTk1YdVBJODVqZC9EYU03Qk9FZkFVYzI5Q0I5UnZ5OFpnQ3pIaW1HZmJs?=
 =?utf-8?B?UW5jS0owTnhDQWN5eStoZnJaQitrdjNZQi9kVlVyay9aWSt1Q0grU2VYaG5W?=
 =?utf-8?B?bis2allIdm0wSytweW9qMnlLTUNleHRPMFcrTUJacTl3V2hhakRkMytCRXhF?=
 =?utf-8?B?b2JnWG9paVZ2QVBtbXpSTGlOYTE0NHNHc1dkY3pHWlp3eVIrL21OR3FvRWEw?=
 =?utf-8?B?NGw0TVBXU3ZLTERoL1RlaE85SkhyQlcyakNJVVd5bmJXdnI1MGRRZE02N1d0?=
 =?utf-8?B?WWpuclV0di8xUGtXclJxU2h3VVdNUVZuNXlHVG51OWFhaXQyTndzTEFtT3Nw?=
 =?utf-8?B?NmJxR3FzY3NqS3RnbXNPcTNJZ0o2WlV1L0JxYUszcXNyak5FOElBeW9sYUpY?=
 =?utf-8?B?NGh6TGliL3I2YlNRd1NRZHErZTNFZlg2c2ZieGMyNU5Vb0xUR05weDNRK2Vn?=
 =?utf-8?B?ODNDRXBNNEo4S0c5Mi8vck0vSGhueDM1WFRTREl4Mm5uRnRzeERwb3Vsemtn?=
 =?utf-8?B?SHFnUnpoOEl1WFl1c0E2K0NvY2xGOHcyeHQ4a1FnWmZ5a2VPeDJCcjVDUDV1?=
 =?utf-8?B?L3c1QnN6d3pQTUUyY1NVL0RDT0l4dUtiUFM2V1BzOEVTK3VQZHVyRFU4cFdY?=
 =?utf-8?B?T3NXd2EwazRaMGw1OWxyWkVVK1JTZGdSK0hyRk1XNjJLQ21IdStpRFV5OXpC?=
 =?utf-8?B?OXhDbnV5dk42UXc4UHJOb25XZUU3R24zT3V3ektKK1FKdHI1dmtsMm9WYzBB?=
 =?utf-8?B?M3lTS0dsc0ZJclJGNFZGRncxclF5QWhJdyt1NVRxVjBtR1NqWmgrY0tDSUYv?=
 =?utf-8?B?ZHNwUmo2TmJVUHE5QTk0NXlWY2VZZk1uQS85YUIzYVI0Vnl0azR4N05IVGZO?=
 =?utf-8?B?K1F6dDQzOVY2QU5xaGN4M1NoRS9tOTZzNTBINHFORVd6Ync0VVUzTFJGaVBx?=
 =?utf-8?B?NUhzbS82eDJFcGQzd0pmUjNLb2hqaU5RUlhQUGtNcjVKOGlWMnVpcndqcDZW?=
 =?utf-8?B?UGlmNENvMTVtUjdtZ1NlN1FnOElVVDBHS1dCdzZ1SDkvNmpTTWpGR0h1QXZ6?=
 =?utf-8?B?bFNnVk5wQUI3bm0yYWlSZTU4cTNFcnRiVXhrNmUveTdmdCt2UmJMZllqVGJs?=
 =?utf-8?B?SHFlSno1NVJvVU5UVzdNMHlXSkxFKzgzYno1bDd3RzhoSXJCU3Yzb0t5STUw?=
 =?utf-8?B?dlBFNExNdlY4dnhpZXk2bHRkbDAzdTBzTHNGai8yTThaYVdDcVFMVzVLU3hB?=
 =?utf-8?B?QTNUd1dlQTU2VTR6ZUhQekQ0WHphMWd2bFZueGU5SWtocmlHMis4a0pTVmI0?=
 =?utf-8?B?S3BOaVRHYjRaTHhtcXVMaXhRZXR2VC93MFYrTW9udjU5eFFhaTBpZz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 96ee800c-67ba-4884-face-08df55e3489b
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 10:57:57.3845
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FMRTBBiTAIgzLnC7vVNfQOF+qOfTY9MLCQs4xx35TOgp1IGegpWr/QypRl/9evpvyf+j1C+fXUO/9w/PkVUF7BMhNVhMU0udM6xFhmQqOLs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB0952

DQoNCj4gPiBkaWZmIC0tZ2l0DQo+ID4gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvdXNiL3N0YXJmaXZlLGpoYjEwMC1kd2MzLnlhbWwNCj4gPiBiL0RvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy91c2Ivc3RhcmZpdmUsamhiMTAwLWR3YzMueWFtbA0KPiA+IGluZGV4
IGZiYWJlOTllOWQ1Yy4uZDljNDkyMjcxMjcxIDEwMDY0NA0KPiA+IC0tLSBhL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2Ivc3RhcmZpdmUsamhiMTAwLWR3YzMueWFtbA0KPiA+
ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2Ivc3RhcmZpdmUsamhi
MTAwLWR3YzMueWFtbA0KPiA+IEBAIC0xMCwxNyArMTAsNDAgQEAgbWFpbnRhaW5lcnM6DQo+ID4g
ICAgLSBNaW5kYSBDaGVuIDxtaW5kYS5jaGVuQHN0YXJmaXZldGVjaC5jb20+DQo+ID4NCj4gPiAg
ZGVzY3JpcHRpb246DQo+ID4gLSAgVGhlIFVTQiBEUkQgY29udHJvbGxlciBvbiBKSEIxMDAgQk1D
IFNvQy4NCj4gPiArICBUaGUgVVNCIERSRCBjb250cm9sbGVycyBhbmQgdGhlIFVTQiBkZXZpY2Ut
b25seSBjb250cm9sbGVycyBvbiB0aGUNCj4gPiArICBKSEIxMDAgQk1DIFNvQy4gVGhlIGRldmlj
ZS1vbmx5IGNvbnRyb2xsZXJzIGFyZSBub3QgY29ubmVjdGVkIHRvIGENCj4gPiArIFVTQiAgUEhZ
LiBFYWNoIG9uZSBpcyBjb25uZWN0ZWQgdGhyb3VnaCBhIFBIWSBhZGFwdGVyIHRvIGFuIHhIQ0kN
Cj4gPiArIHBvcnQgdGhhdCAgaXMgZXhwb3J0ZWQgdG8gdGhlIHNlcnZlciBob3N0Lg0KPiA+DQo+
ID4gIGFsbE9mOg0KPiA+ICAgIC0gJHJlZjogc25wcyxkd2MzLWNvbW1vbi55YW1sIw0KPiA+ICsg
IC0gaWY6DQo+ID4gKyAgICAgIHJlcXVpcmVkOg0KPiA+ICsgICAgICAgIC0gcmVnLW5hbWVzDQo+
ID4gKyAgICAgIHByb3BlcnRpZXM6DQo+ID4gKyAgICAgICAgcmVnLW5hbWVzOg0KPiA+ICsgICAg
ICAgICAgY29udGFpbnM6DQo+ID4gKyAgICAgICAgICAgIGNvbnN0OiBhZGFwdGVyDQo+ID4gKyAg
ICB0aGVuOg0KPiA+ICsgICAgICBwcm9wZXJ0aWVzOg0KPiA+ICsgICAgICAgIGRyX21vZGU6DQo+
ID4gKyAgICAgICAgICBjb25zdDogcGVyaXBoZXJhbA0KPiANCj4gRW50aXJlIGFsbE9mIHNob3Vs
ZCBiZSBwbGFjZWQgYXQgdGhlIGJvdHRvbSwgYmVmb3JlIHVuZXZhbHVhdGVkL2FkZGl0aW9uYWxQ
cm9wcy4NCj4gDQo+IE9UT0gsIHdoeSBkb2VzIHRoaXMgZGV2aWNlIGhhdmUgZGlmZmVyZW50IElP
IHNwYWNlIGRlcGVuZGluZyB3aGF0IGlzIHBsdWdnZWQNCj4gb24gdGhlIGJvYXJkPw0KPiANCj4g
QmVzdCByZWdhcmRzLA0KPiBLcnp5c3p0b2YNCj4gDQpUaGlzIGRldmljZSB0cmVhdGVkIGFzIGFu
ZCB2aXJ0dWFsIFVTQiBkZXZpY2UgYW5kIHBsdWdnZWQgdG8gc2VydmVyKHg4NiBjaGlwKSBvdmVy
IHdpdGggUENJZSBpbnRlcmZhY2UsDQpkaWZmZXJlbnQgd2l0aCBvcmlnaW4gVVNCIHdpdGggcGh5
c2ljYWwgcG9ydC4gDQpUaGUgYWRhcHRlciBpbyByZWdpb24gaXMgU3RhcmZpdmUgc2VsZiBkZXZl
bG9wZWQgZGlnaXRhbCBtb2R1bGUuDQoNCg==
