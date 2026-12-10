Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887729;
	b=cZUunWY7gcQq8NQJ5UYPf9gsKHvScJMJxhinOMEDJ8cCZ4O7dmf21+oUVXgLhgLqrKhv
	 bjDUbxWMMYJ0kXgIWaGPsu1YqgEduZWQs96Dz2NEjlS9j78cDPp7QIUO9LHRwtGMCVsaa
	 dlXP0cP/nFkHLGt60PhkKpeE1fBgBfDT+biZVPw3iqSWVNxW2e2vKbXaUWHA6cGBnJSxf
	 ujykl8Hu9Glpn9eJ9KTzqi793UDW/BOATTLPNbnkx7kJHhyUc8Msuquza7fHwFg+lNzpl
	 oCCjkUuMP3WqwyCheyTlGLkdo9CWfDAafj/jOO7d5qqmP8fA1cqSqbIFs1wqY0XwRYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887729;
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
	bh=3y5GveYDy6WA9rg03lo/OeFV1C5V/2pIBXAKPHKBs4Q=;
	b=n31lyyRfg+WTmyFTzfmQRNve4kiT9YDBl3YW5uFLw0Eg9lrKiXc46gUDEXqT05z6Nzfy
	 f6vx2hrSMxlZr83NLGRBhRfbPhUNwmEJN7P/be/p3OAlOQW1tcZt3U68cwkDYRLQekwqt
	 dC+Q0pBxOYi43crKbSel7mvDYyvnR5sxPUScznw8Jn/DbZv4t9yLN7wNLZSqENCNStdjS
	 aXR4uI8NNkCGz5lBQDbdWNeB7Z3b3iwK6HgSZYrxZ9FaJGgD7e/IEMeC4wyh80SFagjQV
	 LpYF4TJ8P4tDUqngJt0NLfr0YKFRqjE//s9snZVhSpEbJrcBJpx0t4pjq9K7W3XFF7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.113
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2113.outbound.protection.partner.outlook.cn [139.219.17.113])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3EA606A31A;
	Thu, 10 Dec 2026 07:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MtUPjiwpg99RD2lUXoaYZWRYODRo4CTa6JnBImvuvrSAFj1hlnBxImtCutlqJqpvdssXvGkVc4sO78jC0KEjgW8xK3CZMl5j8B5uluz2kQncBq/kvAbFJkI4XZJA+X+DaTfQLwf1TBybVUlRNgGKq+kRJ2IFAHh12X2BZLKypQx8VKQf6ZMlbUMy7EJhOh9alCxHxPdyl3y675muVsxj2jlK4qQDMPHUZuyx39LGeJlmMfB5dodMz/AMLltRhSFfalmBuojrZCWrGeqSXlTG5g4u8JMbCnAMS6Av+vAPG1zeQS+QaPr8pmJRMN6wT0cTyooqLbJSPp7nvV4Mks1ymQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3y5GveYDy6WA9rg03lo/OeFV1C5V/2pIBXAKPHKBs4Q=;
 b=lQpRk2c9xVJGKpw7Lhlu7oK/0bZhNlwkzWYsuWNYZF673Z/8UMkOHapl6pF6lriIaEj2sSfH1ySUCSfuQgGln70qdNmEssEuNH0MjBmd7EGfk+TuPbulrk0mF5g9LCr9lnib4ziMSUUiYWwMUhq7gfUidcGB4mwZkhmj3AC6KB3SeHVTPCpTzCeMlrF07WWVLyN2M29txmBhHfNPJY6Be3HUR8soOBQgtDFqjmSgFmMKjvW43a4pPemaetP+cCIIopMQdq91X2RIVw9S5qF7bxjQkVATGuVfNf2JGVXgivu8EWnc+Q9uKqXbp6GsVxmqxA7fxyfB+jJL1XyxIh4L7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB0950.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:28:36 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 07:28:36 +0000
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
Thread-Index:
 AQHdhtl9ErV/0EvRSECeVwel6ZoQH7dUWmoAgAAwLWCAADFyAIAAz0sQgAAH6QCAAEAEAIAADy1A
Date: Thu, 10 Dec 2026 07:28:35 +0000
Message-ID:
 <ZQ0PR01MB11119C3FEFA542109624EABDE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-2-minda.chen@starfivetech.com>
 <20261209-sceptical-nano-mink-25ade0@quoll>
 <ZQ0PR01MB111159BDEF2BFB3A563A8A27E6552@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <a82e322f-9bdf-416d-ae33-c3a3f770b499@kernel.org>
 <ZQ0PR01MB11118CBC3610AE34D016A61BE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <ZQ0PR01MB1111A55145931094B4E7E0BDE6542@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
 <13bd803a-2462-433f-a656-192405c15c97@kernel.org>
In-Reply-To: <13bd803a-2462-433f-a656-192405c15c97@kernel.org>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB0950:EE_
x-ms-office365-filtering-correlation-id: e96fa363-8370-4afc-2f54-08df568f33e3
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 Lc1pqQX0nirD+fQiX+lDjOLdlju5VxkSaHVWzBCEZBRkB9baOoJlxjyDXX0ACWcUqoGe8SKGP6gY1k7XsHtQZqUPGiPVaWjYfdua6uoBrqp4Crn902usNcDoEuKKVpjGkEQTkPH4NzZhPIsgfGJINiExWhdwD+Wg24HQOEcfAcfRKKglYAALsKHpUIQBTUEniw9CZ4od9aXjZwDPKGvbfIHwb9ZM+Mr8J4ekyMl6GgRMUxezdzYgOhQQYHywciOG5A2nq+tlv3JbaHxVZDJVaa0pYH4zeqbEqr+K7mzbf/Kd25X4v77LozNAOqBhgcXxtSIeVAC+09xp+OblOg6OsK38kxz0C6GPjdkIwPPuDzwA1+AId6px+Yh2KLdhM/Z7BuV3k40LuruL0TqrL9U+BRbNZpKPMRH0X8Guvir15vOVISSi8bvL7bHw4d06xJH5A00YCmf0j4rPVxBSUEZFFOWm9Jqwa4Er0yTkKRp76DYTXZg3V1lcvZlU7J26pJ2Z7P/Tx5ot3Q6cQDCnqbJa0vFCZurhHhpTsLdt1xmsEQ18oDxvGvJXfaQ0Uwy2ZOGQ
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WklwZ2xKZjl0Z3FFSVVycXIxYnI2bkFSbHFpKzJhcG54Q2UzNlhTbzExUDJq?=
 =?utf-8?B?Q2xIWGMyKzlNMFNkZ0wzcVBjVDVUVjdTSCszUndjelQycllaLy9waVJMNy9Z?=
 =?utf-8?B?bG5SWXNjZmUvWk5QTjBTWnd2ME11bThzRVFMMjJlUUJLSjhML1lEUEtBMmZ6?=
 =?utf-8?B?c21OVnRWc283bDZ4YlZKRTc5aEhDUGdvMnRyRUxIOEdERFFBbTllTFdxYmE1?=
 =?utf-8?B?QjdpWmNFVWE1QlJmOVZPZzhNNHArVTB4dXdtOGtBbEtGalUxcFVpYXJvTlJa?=
 =?utf-8?B?MUZ4emRzTFZ0WWxkeWNsSkNuSGxTWStDSS9uSCtFQWowY0V0V0MxZTVQQ2VY?=
 =?utf-8?B?WEdkT21vSVgyUXE0elUxelRIUll2a0RJQlFaNFZ4dUVzUVRaMkNHZDk2WDlL?=
 =?utf-8?B?VVBCWmp5ejJDblZhbmhEajFuYWJuQk91TzNvUHpYTlRpYzUwTG5mUXBiQzh6?=
 =?utf-8?B?RmcwRW11UWwvYm9VcXphVWduNkEvU2F3bUZQSUNHSTRMcHdGT0VCcjllQ09F?=
 =?utf-8?B?Um0xa3RCSnFZWGN6Q2RiVFcvckRpemg4K2tPR0l1cHNxcW1oMFlacnZoTXRQ?=
 =?utf-8?B?dWdBZkhTT2RWVXBpeDNBUGJPOW44cnExSXZSRXpaMXdXbzJwbzJVYS9oVG5X?=
 =?utf-8?B?SmlsVjduWm03dmtVRzBONStoR3duTkgrRG9sblhUcVhCTXp6eWJrRWNLcUN1?=
 =?utf-8?B?RUFwN3B6Qnc5TVZpaXlIVnNQdzJtajdmZHY0b3J5dkR3Umx3MmJDMU5XMHdG?=
 =?utf-8?B?aVdDNWFxbE05ck9QQ0ViMGR4MVhaZ25UZW51b2QvZDdmdEl2TGlvRXZyUXJx?=
 =?utf-8?B?eDJQNCtvdFRlcHl3ZThOcDloOWRtVHZyYjZ6RERhTUZ5cE1yRGdJYTNlQkdO?=
 =?utf-8?B?cFArWkdSalJJQ2lEOTR6MkE1My9CQjVRdFp6eFk3eVNiM0RUZ0llOVNheFJR?=
 =?utf-8?B?ZDJGMytUSFFiRHpkNVVyY0I2UzVlRWpCMXNUcUtBMXBrZG1ZempWaTFOcldk?=
 =?utf-8?B?SlFjMGlFb01WcDBvanFNeW44K2RlNWMrLzgrcEF5cWtzMzlLNy8vRXJyWEJK?=
 =?utf-8?B?WDczbzY0ekM1VVlGSUVBRUEzYUtOSzVEa0NKZWppdU95RVFVV2pxanJMbk9C?=
 =?utf-8?B?bFNvaTkyNWZUYXhXRzI3akVvcExHMFBISEE2Z3Y5TSsyc3UwR0NMVmZRaTRt?=
 =?utf-8?B?ZGh5SS9lWTA3anpXSVlMN1M5dENESTU2VTdEOFFCNmFUc3lUUVBPSnppTW00?=
 =?utf-8?B?WW1kblZ6MEFnS0tZNFlYK1hPRExwNkRjNEo0b3BiRUNmcXoyeVh5a1NuOHVB?=
 =?utf-8?B?L01vY2JPTlRlSE5JVW90Zktpb1FRTHZLd1haLzM5MWpBNk5sTi9wT0o0SU1K?=
 =?utf-8?B?elNvenViWmpRRVpOalBqUEN5dU4zTy90NlZWdDNCVGpCZWExSGt5N2dLSmdt?=
 =?utf-8?B?bTMzYTByRk9Na1VZQ0txVDE0cHdtVVdPbFlKd2V4ZnNaYjBTU2tzSGw1VGl4?=
 =?utf-8?B?SHpsS0tUUkswVmJ0S0JiaS85eHdnUGU0dkR6Ym1FaTNrQWRkRERqZ3JVMGxy?=
 =?utf-8?B?VGsxRDQ3bVJpYjNFdmd5RjJmeDhXY3FnS0k0bnFEV0RGQ1JGTEdPRGVPSTkr?=
 =?utf-8?B?U04zTFYwMlBKTyt2ZEVBa0hUOHJ5MXdPSTdFSE9NTlkveThDcWhUVlZTdENT?=
 =?utf-8?B?UlZwYWFOVmJEVkFRdjBERy9vU3IveDdXTkEvVlhXeCtnNUd5WHdjeXVqSExV?=
 =?utf-8?B?Y1dxN1Q3Q0NBajNKTEhGZEZIdVg3eVd4aW5IaDk3dzZaczVnZml5TGZ6OUYv?=
 =?utf-8?B?elBmNUpyQll4YlplOUoxTmd4QjJzS2htcDQzYWN6Z0hHSEI2S2hjN3RMR0tE?=
 =?utf-8?B?ZlVVenNTL080VXpXcHdhMFgyNTVEQWZCMlBOSWg2MzBNRCs3ait2TXZ0WEhP?=
 =?utf-8?B?cXd3dFQ1UXZaNVlGMDdWdWlOWmZIMGtlYjFabGwvdlFkVjdRTWRQOU1zU2xx?=
 =?utf-8?B?bkhSWU5Rd2xPM3cyMTVSV21qZFJRK2N1RDRxUU9QNm9yeTFKKzBtQk5MQ2lh?=
 =?utf-8?B?NkJjY011TjAzcVNVNS94YURiOHo3TGtaOWFBRTIxNGMzN3I0NFdMb09CLzIy?=
 =?utf-8?B?ZVF2TXpQUFIvVkdPaDc3RnZNVFoyK2FidXRJSnFuSlh5RnptU0dFS1NpMG0z?=
 =?utf-8?B?UkVRb1I4KzFGTmdQQUQ0cHFKcGdaTkgyQ0dTWlBXWVRVNkZob25OMjlaeWxi?=
 =?utf-8?B?WlQ2N1RWWE9WR3lBVm1RWjVJK1N5YmVIamhNeXJnbVRuZy9vVDNGUFRJQmwz?=
 =?utf-8?B?dTZGN3ZmdHlyUHA2UnFadUdnQWlXUDRoZ3IwUVBoNXEzZ0RpTFR1ZG5XbG5p?=
 =?utf-8?Q?EZzzNeMNis7L8bDI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e96fa363-8370-4afc-2f54-08df568f33e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:28:36.0482
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3Ur0crYdk7LIxVjAYR6Dj0xaohDZG9uxXSqV/sc0BVztgqgUxOe5rZ6Ka01kRVtkJrZRqN6q+ZIDYnaUg0IR9k0cr05lBwj/IquHWZhsb2s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB0950

DQoNCj4gDQo+IE9uIDEwLzEyLzIwMjYgMDM6NDUsIE1pbmRhIENoZW4gd3JvdGU6DQo+ID4+Pj4+
PiAgYWxsT2Y6DQo+ID4+Pj4+PiAgICAtICRyZWY6IHNucHMsZHdjMy1jb21tb24ueWFtbCMNCj4g
Pj4+Pj4+ICsgIC0gaWY6DQo+ID4+Pj4+PiArICAgICAgcmVxdWlyZWQ6DQo+ID4+Pj4+PiArICAg
ICAgICAtIHJlZy1uYW1lcw0KPiA+Pj4+Pj4gKyAgICAgIHByb3BlcnRpZXM6DQo+ID4+Pj4+PiAr
ICAgICAgICByZWctbmFtZXM6DQo+ID4+Pj4+PiArICAgICAgICAgIGNvbnRhaW5zOg0KPiA+Pj4+
Pj4gKyAgICAgICAgICAgIGNvbnN0OiBhZGFwdGVyDQo+ID4+Pj4+PiArICAgIHRoZW46DQo+ID4+
Pj4+PiArICAgICAgcHJvcGVydGllczoNCj4gPj4+Pj4+ICsgICAgICAgIGRyX21vZGU6DQo+ID4+
Pj4+PiArICAgICAgICAgIGNvbnN0OiBwZXJpcGhlcmFsDQo+ID4+Pj4+DQo+ID4+Pj4+IEVudGly
ZSBhbGxPZiBzaG91bGQgYmUgcGxhY2VkIGF0IHRoZSBib3R0b20sIGJlZm9yZQ0KPiA+Pj4gdW5l
dmFsdWF0ZWQvYWRkaXRpb25hbFByb3BzLg0KPiA+Pj4+Pg0KPiA+Pj4+PiBPVE9ILCB3aHkgZG9l
cyB0aGlzIGRldmljZSBoYXZlIGRpZmZlcmVudCBJTyBzcGFjZSBkZXBlbmRpbmcgd2hhdA0KPiA+
Pj4+PiBpcyBwbHVnZ2VkIG9uIHRoZSBib2FyZD8NCj4gPj4+Pj4NCj4gPj4+Pj4gQmVzdCByZWdh
cmRzLA0KPiA+Pj4+PiBLcnp5c3p0b2YNCj4gPj4+Pj4NCj4gPj4+PiBUaGlzIGRldmljZSB0cmVh
dGVkIGFzIGFuZCB2aXJ0dWFsIFVTQiBkZXZpY2UgYW5kIHBsdWdnZWQgdG8NCj4gPj4+PiBzZXJ2
ZXIoeDg2IGNoaXApIG92ZXIgd2l0aCBQQ0llIGludGVyZmFjZSwNCj4gPj4+DQo+ID4+PiBObyBJ
IGFtIGNvbmZ1c2VkLiBUaGlzIG1lYW5zIHlvdSBkZXNjcmliZWQgeDg2IERULg0KPiA+Pj4NCj4g
Pj4+DQo+ID4+IE5vLiBUaGUgc2ltcGxlIGdyYXBoIGlzIGxpa2UgdGhpcy4NCj4gPj4NCj4gPj4g
fC0tLS0tLS0tLS0tLS0tLS0tLS0tIHwgICAgICAgfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLXwNCj4gPj4gfCB4ODYgc2VydmVyICAgIHwgICAgICAgfCBSaXNjdiBq
aGIxMDAgc29jKFN0YXJGaXZlKSAgICB8DQo+ID4+IHwgY2hpcCAodXNiIGhvc3QpIHw8PT09PT0+
fCh1c2IgZGV2aWNlKSAgICAoVVNCIGRyZCBwb3J0KSB8IDw9PT4gKHVzYg0KPiBkZXZpY2UpDQo+
ID4+IHwtLS0tLS0tLS0tLS0tLS0tLS0tLS0tfA0KPiA+PiB8LS0tLS0tLS0tLS0tLS0tLS0tLS0t
LXwgfC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS18DQo+ID4+DQo+
ID4gU29ycnkNCj4gPg0KPiA+IHwgeDg2IHNlcnZlciAgICB8ICAgICAgIHwgUmlzY3YgamhiMTAw
IHNvYyAoU3RhckZpdmUpICAgIHwNCj4gPiB8IGNoaXAgKHVzYiBob3N0KSB8PD09PT09PnwodXNi
IGRldmljZSkgICAgKFVTQiBkcmQgcG9ydCkgfCA8PT0+ICh1c2INCj4gZGV2aWNlKQ0KPiANCj4g
VGhlbiB3aGF0IGlzIGhhcyBhbnl0aGluZyB0byBkbyB3aXRoIG15IHF1ZXN0aW9uPw0KPiANCj4g
QmVzdCByZWdhcmRzLA0KPiBLcnp5c3p0b2YNCg0KU29ycnnvvIwgVGhlIGFuc3dlciBpcyB0aGlz
IGRldmljZSBpcyBub3QgZGlmZmVyZW50IGlvIHNwYWNl77yMIA0KVGhpcyBkZXZpY2UgaXMgc3Rp
bGwgZHdjMyB1c2IgY29udHJvbGxlciBhbmQgY29udGFpbnMgMiBpbyBzcGFjZXMgYW5kIGRyIG1v
ZGUgaXMgZml4ICJwZXJpcGhlcmFsIi4NCihpb3NwYWNlMDpkd2MzIGNvcmUuIGlvc3BhY2UxOiBh
ZGFwdGVyKSANCg0KVGhlIGR0cyBleGFtcGxlIGlzIGxpa2U6DQoNCglyZWcgPSA8MHgxMDYwMDAw
MCAweDEwMDAwPiwgPDB4MTA2OTU4MDAgMHgxMDA+Ow0KICAgIHJlZy1uYW1lcyA9ICJjb3JlIiwg
ImFkYXB0ZXIiOw0KDQpNYXliZSBJIHdpbGwgYWRkICJtaW4taXRlbXMgMiIgIHRvICAicmVncyIg
YW5kICJyZWctbmFtZXMiICBmb3IgdGhpcyBkZXZpY2UuDQoNCg==
