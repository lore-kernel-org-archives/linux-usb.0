Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479398;
	b=5mf6OHGyOM1ecl+iCRnHlCJg32MKIG5Fubemda0b7p1+9TQdSmIfHM/zxChjIwn4eb/N
	 T/Pl7K+6er63ROIo7xwLTjxmaiS/T0V9NFYbQY34eaDiTsvZ6LsXDG9X1bRaFeu+Ox3S4
	 hLZcx3jWhS69dxsigcHyWaLcxamAyw+kKVizTob6v+u6FF6c4/JPx153w+F2yvM0qx6aS
	 +NIHZAcAvz8jh0Z+9NHMZ9XcSlBPbyEj8suBqZ0mg0GP9JNeGnz6LQVw1xFmvEuCUdSZx
	 /mugq8iqu3KsNYR2PozEFekW/mm7AIXpcB+DP0dbkDLH/0u131UYAKGbxt/oIPVj4fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479398;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+aqxt/fC6XjLig3yE4FOYSy7ciW+iEjpL+E74f3wlmk=;
	b=axSV30dF5R20K2W3SEfeYAqXx38OcN4lZ8uCfKUvDqNsAFIT8tM161ivSD1ru+W4gxN6
	 Hj6Zq7ESYCSUQJjGeui9rDAwo2nl+koCynwqC+ROSOhnFxYsamify1qOmfRV6gSlLvsPZ
	 KpuPWTV//AinA2+c4ySSpnEXCsLaD9neWvAGqS9WR/rqJy1SbGEHFK84GLykiOiRIR7Cg
	 ETX4kS+cqFvVEClmAkWlCfin/8Gq6txpypnJQLEU8rQz8oc/f/LRffWktXWdoTyWn64JS
	 Q+8QiZt7GOMPoami/AXhAMl5/sUWFnngTl1tkso0i9rtwDEKBXjjP375FpTBs5qdwUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b="Z5aUtmx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011015.outbound.protection.outlook.com [52.103.66.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05E3606A31D;
	Thu, 17 Dec 2026 03:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=Z5aUtmx/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xw8MyrfsZ8FZXTuVg0xl8L/qzDNBPCmfdAQ0FZfYnzcKOSrJyA5QotWs17gvjhc7kI3OR92Jzjwf55hLSkTQuKsYj1mbmKp/dTO4Ei3kmiWayiOdc0oEUbknw3xEbC1TE8NK72kGfQgsRQwTWjynSp7mImEbQmWyUn2G3SeAa1b00Cs20Jdc1u5xwq2usHoaJ2X04AWfCoXKonduy6Rj7eSfaS/ItbLbdzONG8QyO7LWFuIhBjb7K/e0VCe2HKInsshXFx3Mtq7oGSgkN+W0JcPJYXmQpqHsAcRdnDspH+6ayTo0VzlGnRVffE0gpw1px0tNGFVYLMhhUpRyH8IemA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+aqxt/fC6XjLig3yE4FOYSy7ciW+iEjpL+E74f3wlmk=;
 b=CfMzKaIqA/F3Np8DNb0l+3uT8AjW+wfgCrXxJ6F2G1IKDN8Gr+6WJl7PrjtmVJKv8Rwz44K0cLNROdmZOiY6MROisDTvl3qNrZtp7ejbQefKtyJQBXJz+CFvYlMYwuzqIpH6KC/SOID8vcIJScDkDG3EOrgkbIA3faOI3ih52Mm3CzAd1IcKCphDZ7zmRWV2tjcb8oJZNOrGLTtuW859aU5cb8Bkb99/9LtbvAZZVuqKmNRb0G8B1zOZBo6O38RZh7mQY/CRGN+sguG7DZOURrwaA6O66o37uf6HONHNXtj56V7z7M0anovNeqSSM3e8WmI4/RhM6JXDe88NbcodDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+aqxt/fC6XjLig3yE4FOYSy7ciW+iEjpL+E74f3wlmk=;
 b=Z5aUtmx/aTGE0HU7x8niIR2Khp2rjKHnky6dxZ9H+rwhNmB4oviwJk15Vtsmq8p8ej9FvXW21FsGime6eXryJ06PtTG5NSwNLUcLS2QJUKGK0RQxW1Yg9OE/2lfH0ZAGKqDZ1nzEXafPexgrraizTCE9SG50QTiME7Ty5Q+adLa/m+PH2LyokHbd3+Bs2sJWyNbUzMKAI4lsKPMYUpenF+ULSH5CKxhxDdQ9vyrQnyfu1/7V5B9DEGK4QoNeUJwl3ZxxkGEafzCTB9dZynIDMKfeGRcR4BfEXMPYOgOCx4eOqUBuR5smz0CRt0ArSkh33PmIjFC12O4kiDR8QSojPg==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB440750.jpnprd01.prod.outlook.com
 (2603:1096:604:82c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:49:51 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:49:51 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "26031212468@stu.xidian.edu.cn" <26031212468@stu.xidian.edu.cn>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron
	<nkapron@google.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
	"syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com"
	<syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com>, Vineet Thakran
	<vineet789thakran@gmail.com>, Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH v4 1/2] usb: gadget: configfs: unbind before dropping
 strings
Thread-Topic: [PATCH v4 1/2] usb: gadget: configfs: unbind before dropping
 strings
Thread-Index: AQHdjWWK3Nso9PgQaEatm0f+NA9YtrdgmIaA
Date: Thu, 17 Dec 2026 03:49:50 +0000
Message-ID: <20261217034947.59836-1-tkdkei@outlook.jp>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
 <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
 <20261216135805.479819-2-26031212468@stu.xidian.edu.cn>
In-Reply-To: <20261216135805.479819-2-26031212468@stu.xidian.edu.cn>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS7PR01MB440750:EE_
x-ms-office365-filtering-correlation-id: 865d075b-deb1-433e-14b5-08df5bf0cda8
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|4140399003|25010399006|8060799015|19110799012|8062599012|31061999003|15080799012|38102599003|25031999004|24021099003|55001999006|40105399003|102099032|3412199025|440099028|26104999009;
x-microsoft-antispam-message-info:
 =?utf-8?B?UmhmWXgyOHVsdHNoNXU1bFR1MkNDVVdUZllXRGY0aWljem9udVpRRFAxbnV5?=
 =?utf-8?B?TUxlRk5tL1k4bElzOU43UTI3OUZjVWViSVhoZDVWYW14ekNHWTFoemZLRldZ?=
 =?utf-8?B?N2N3NzdTclZqMXB3dXc1bXFjdTJ2NjFTMm9aQjNQcGg3RlV2ZUgzbFFmVkRQ?=
 =?utf-8?B?WXVKbmUrUjF2ZTIxRzBrODB5TEJXM2hjekxGakRIZnIyUXc3SUhyNEwzd2p1?=
 =?utf-8?B?NTEzYm9obE8yeEpGMXN1ZlZYeFI1eGZCR21lTnA1N1FUOHNnUTlhNUFNcE5q?=
 =?utf-8?B?OGI4MjNGMUlkcjduQk1qUE1Db3dTd0xPM2NmSDlOMit5Q1RFK0xoS2JXVWho?=
 =?utf-8?B?V0x3bTViT3RHc2hjYU0xc3p5WS9JNnRYQ3ZmcE5zTVZualp2YXQwL2NaK29w?=
 =?utf-8?B?cmZDUGFZejRXSFc4Zy8rQ1hkZldjN05jNjI3S0VTNnVxdlZ1TDlqS1JRL25s?=
 =?utf-8?B?MFBRamRpMnBZTVNkbTJNRlVOald6NmJDLzRuOGFFR0Y0NjgxTm5BTTEreUdC?=
 =?utf-8?B?ZVRrWlBHaVk2bko2cHBXSEIvT3N3QjFVdk5rY2tjai9EY01CbmlSN0x2SHJK?=
 =?utf-8?B?MVRxTmIrNklBekMrTnNHdERWdnhwZkthd0M1dXFQWE9BbFJ1OFpSanlmM1Vo?=
 =?utf-8?B?SVZBZ2FkcEUzdXZjNkZwL2ROZE1vVG4rTFlFS2NDKzdzbTBCWjFlZUYybVlh?=
 =?utf-8?B?dWk4dkZQVHpMUXNQMWFaeTBNNjU0cVBCRUl6UVM2ZTkrTnQydHJRSE5BL0tZ?=
 =?utf-8?B?MzdCY3g0Wml0UDFma3Mvc3prOGRTOVd3WmdoWDEvY0FBUndjdGY1Qm5aUEJW?=
 =?utf-8?B?UFI1U1o1NFNHT0tMOVlmd3F6ZmR1RUtWdUdsZHdOeUdNYVdIeG9JRWJmYmJK?=
 =?utf-8?B?bDlPR2pTS1lzL05hUXRCbEg1a1BiUGtkTFovUC8rZXRpWnVJYkRMbE52dy9X?=
 =?utf-8?B?YWxaQjJqRWlQb1plSXpyN2t5TjFxUzI1OXA1bkpTdVNJQVNOR1RTalQvTXVx?=
 =?utf-8?B?K2cwUU0yWUVPTm9YWURuZ3Jldk5RaTdqaWVURDQrT1BsdWRxT2ltZG5SczJK?=
 =?utf-8?B?YXlyMDM5MmM5NTZKc0dhYWF4UkpaUkhXZFVOVFI2dUpQNGlabUJuOExOWHAy?=
 =?utf-8?B?T2t6cTV1dUVOZW81ZHRrTFB5VUI2MFQva3djRGducUlNekQ5ano5eWhGOC9w?=
 =?utf-8?B?a1hmRnUxL3huRzhiNkNmaDQ4L3FmTHhPbjdQcTFaSm1HNUlEWmJOYVkra2dR?=
 =?utf-8?B?S25BVFBFZUVpV0Z6YThSaURyV2hOR1ZqK3pZMzdZbVBhU0NSWFByWWd5cTN2?=
 =?utf-8?B?TTdBalRnY0pKWW5QRG1veXZaUDFZcGt4UUsyYWx0YkxEalRZT25XaGJzWHpw?=
 =?utf-8?Q?+0mtDz6jBRmdSeLkAW+WDvj2UPeyLcNY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RHBsRVV2c204UkRiKy85c0pLM0llVEQyUXhEZkN0aVBqR3FDR2JhRkRQeUh6?=
 =?utf-8?B?ZkU3ZHFBK1VqREt5UGxEV096SWo4Umw0SkNCN2FpNGcvVmxBRzg2TlNpL3F5?=
 =?utf-8?B?Q2U2MEJtUG53OUF0dHpGYmcxMm4zVVdJZGM3K09PaUczV3p3RUdYbS92bkNi?=
 =?utf-8?B?SW01d1VDejRoZXJPNDJkLy9oMDlCZngvM0tTNkZVRWNSNy9MUGxBbzBOMXN6?=
 =?utf-8?B?bG13Wlh3OXNXclIwdWVibjdRTDkzZ3RxaDZIOENoV0hWTzRsaXl3QWxhMnlm?=
 =?utf-8?B?eit0SGxPYnRsb0x6Rm9meXZoSkl4ZmhTTGJRdzRERytuZGsweGRGNVhSemtQ?=
 =?utf-8?B?enNVTFRuZ2hwMXB1eWtVSVR2bHoweE5IZlZCUFRhcGpjRm4rcUdqR1JpMHZ4?=
 =?utf-8?B?QU9uSFJnaytNVG4vSEU0U1VBeTJUVXhrVHF2VmY5VzZoTjJkdVRINXp5R21V?=
 =?utf-8?B?cmYvRThTU3YvZEdrTEJYYVMyOGVRVnJocnMrSnhnZHA0c3Q4bS9JU3lNMFZD?=
 =?utf-8?B?ZVhicEloVXM2a1VITkRSSERjcDFTWnZINXFibU1BNHMvUGNyY1hWZ1hCa2JE?=
 =?utf-8?B?RlVRemJ3UWJFZ0Y2QTZ5Z1NJS3NXanZBTm5zaXRTTUppWWh1SWYxekhuMTBU?=
 =?utf-8?B?WlNWa0l3bFJVWjc1ZlZERmdLWUNrOUtCTWNIOXhtVXZTTDd3TkdJbFMvdXF3?=
 =?utf-8?B?Z0t4RmhONEo0NWlZT3VZM2oweW9KVy9pT0dNVHpGQW1RamdLWE1ZYmFGaUgy?=
 =?utf-8?B?ek9vaVpyUWtDN2lUcnVHcVZtdUFlT000bEJWSHgyLzhLbDUwZzI3ald2bU9Z?=
 =?utf-8?B?UEF0aCt3QWFXZlhranI0WnhYQlZYRnFGQUhiN3ROaXBkczNtaWNLd0FVY01G?=
 =?utf-8?B?TFplY3hLS3FVUzh3aFRlUTJXYk9iL3JGVXlIQzFubXBrcW15dlRXNndsMDYz?=
 =?utf-8?B?S2xneFBpYzY1bzNRdFEvazUrQ0dVN0dEWnQ4SE1yT0tuNU8ydjVhQS9tdk5U?=
 =?utf-8?B?aElab2ZBVnVFUWF4YzZOKzlrc1ZHVXBzdGpoRU9KNDRJNWNmN0NpSFc3QTFJ?=
 =?utf-8?B?K1locVRzNmJKamRoMFBDRU42RG16YWdxb2hKNjcveW03UFRydWJSTnNROGZV?=
 =?utf-8?B?b3dsanVZdStzeVphb0ZXdzZ0RWpNZzlJbWxJNjY4M3JBK0RLTXFYVVBERGpL?=
 =?utf-8?B?aXdaR2FYY21YZWY5ZmRBTVhXR1hqczM0bWFmYWVBWW41eTJGZm1lZDIyRXds?=
 =?utf-8?B?cGFiZjU1Nk9ERTJnYnJPV21uS0tFWnp6cmJaZmp4Wnc5Wm1xa3ROOHRsMk9w?=
 =?utf-8?B?MitZcmxSZ0dqMkNWQ2RTR3FBTkFjcEJnSTFUbmNQYk1TZHgrdytVZ2ZESllt?=
 =?utf-8?B?QkduZnVuQlFWTnpvRlEzaHc1MVp4UjcxQWpTOHd4ZHMvRklJVzMxOWFScHF0?=
 =?utf-8?B?cE9SZElTSjllSGJWd1YvRFc5NllBMnhjNWlVTVhSTnFkZ095U3J3dE4ybmIx?=
 =?utf-8?B?UDVmYi9icGJsajBtdldSZmNPR0hXbW45ZUFiR0FaZHI2VVZwSTYrSk52U1V0?=
 =?utf-8?B?UlRwaUd6ajd2RHRZdzRKa05UbW53S2ZqUEJyNXVvNjZPZnhjNm1rK0FRYUJk?=
 =?utf-8?B?VHREWTRCV2wyTzJ4QmVyckxIaVdETXFETG4xT1hmSmI4eTdlU1JJcUpONThQ?=
 =?utf-8?B?WlNRcWhhNThPOWJ5OUsvVjlZczQwZ2ZiN2QrU3hhVHRJMWZDbnp4U25TemRZ?=
 =?utf-8?B?NldWQWJCM1ZXVS9uUDl1ak5UVklsbHprQ0lKcW1mQ0M1Q0dPV3FOeDRjVkNY?=
 =?utf-8?Q?LXW2qOqlKVXFH/UZkImwfdGe9IMVG9arxk10U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8B765601C3C88A41B21F75A8A8407B78@jpnprd01.prod.outlook.com>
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 865d075b-deb1-433e-14b5-08df5bf0cda8
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 03:49:51.0000
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB440750

SGkgSGFvbGksCgpPbiBXZWQsIERlYyAxNiwgMjAyNiBhdCAyMTo1ODowNCArMDgwMCwgSGFvbGkg
Wmhhbmcgd3JvdGU6Cj4gVGhlIGdhZGdldCBiaW5kIGNhbGxiYWNrIGNhbiBydW4gZHVyaW5nIGR5
bmFtaWMgVURDIHJlcHJvYmUgd2l0aG91dCBob2xkaW5nCj4gZ2ktPmxvY2suIFByb3RlY3QgdGhl
IGNvbmZpZ3VyYXRpb24sIGxhbmd1YWdlLCBzdHJpbmcsIGFuZCBmdW5jdGlvbiBsaXN0cwo+IHdp
dGggYmluZF9sb2NrIHNvIGJpbmQgY2FsbGJhY2tzIGNhbm5vdCByYWNlIHdpdGggY29uZmlnZnMg
bGlzdCB1cGRhdGVzLgoKSSB0ZXN0ZWQgYm90aCB2NCBwYXRjaGVzIG9uIGEgVGlua2VyIEJvYXJk
IDNOLiBXaXRoIHRoZSB1bm1vZGlmaWVkIHY0Cm1vZHVsZXMsIHJlbW92aW5nIGFuIHVubGlua2Vk
IHN0cmluZyB3aGlsZSB0aGUgZ2FkZ2V0IHdhcyBib3VuZCB1bmJvdW5kCml0IGFuZCByZW51bWJl
cmVkIHRoZSByZW1haW5pbmcgc3RyaW5ncy4gVGhlIG5leHQgYmluZCBzdWNjZWVkZWQuCgpJbiBh
IHNlcGFyYXRlIHRlc3Qtb25seSBidWlsZCwgSSBwYXVzZWQgdXZjX2Z1bmN0aW9uX2JpbmQoKSBk
dXJpbmcgYQpzeXNmcyBiaW5kLiBSZW1vdmluZyBhIHN0cmluZyB0aGVuIHdhaXRlZCBmb3IgYmlu
ZCB0byBmaW5pc2ggYmVmb3JlCnVuYmluZGluZyB0aGUgZ2FkZ2V0LgoKSSByZXZpZXdlZCB0aGUg
bG9ja2luZyBhbmQgY2xlYW51cCBhbmQgZm91bmQgbm8gcmVtYWluaW5nIGlzc3VlLgoKVGVzdGVk
LWJ5OiBLZWlzdWtlIFRzdWt1ZGEgPHRrZGtlaUBvdXRsb29rLmpwPgpSZXZpZXdlZC1ieTogS2Vp
c3VrZSBUc3VrdWRhIDx0a2RrZWlAb3V0bG9vay5qcD4KClRoYW5rcywKS2Vpc3VrZQo=
