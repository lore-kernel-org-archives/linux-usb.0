Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114786;
	b=klNiMdWpH5DnjlaL0/hFaf0bCVJaOsqQ5krUk1ORCRMqxJJr6vCcthBhZYEZbfYyGh65
	 8kO/6v5WuDksMg29uixwFNYbNrRevlNcOr96oLADS7erHNuT1GWJ6kISh618DwEnkphmM
	 ePBuzai96q7zbdE8W3pIwdDVchj3kN+kljF7IykklCxfo7KKrGOhoTb9lXxUKdgw37n4j
	 GV7Wwqza+JRa8utNjhbvkRolB7Q86qEJbHyP9EtJc4g+WbT5lcfa4HiTNsja7fhn/XY+u
	 y+iJ5E4cS1IeI3JBykEBYuHkO8weSIBlXrzc11Ks/bGhuiATJ/nNFXSJw4qormWdOtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114786;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=voxqNnm3LOmWcgEc+Q4Dc1+DX/DUKrRhWJfq+5XqPzk=;
	b=PD+j2gk2BD0rs9UST+2qK0cXHRKlcqkaBfZPqeFkHwyruoh/5uk5EuC+PkAYbrjs6mJV
	 vVx5mO9toKWsKovvtHmq+7IWQeP7HPHTeiWo45K4tCdDc++siHv7vaauoAH25dQMK+dsI
	 n/A4JAbNV4i98cufIQMULio+idof9dds1IgThBpDB+d6D6Xga3GwSqptk19DRRHOqXFRK
	 42Y7o3AyEPD4B8ZUiyj6VOcUE302sqoQI403Xqx2uS3nrV5Mtyb2ejus8uL2/Q7CPCqqI
	 UNSDKQpkiwjveLCSoNwbjquw1lOIacoiXLJUbybSUOIxV2hELx2MNFWRWxhIzvxtwdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=SIUpgywx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011030.outbound.protection.outlook.com [52.103.66.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64DB606A31A;
	Tue,  1 Dec 2026 08:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=SIUpgywx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KnIWKCTN6A1py8snnsP3cuG2CTw+k4L8XU4PxxMyNom5hgQoSviLEW6TG0H57rDAfiIg0lg3hkwdmYQLbIcVO6Ghn3DcZInuID1auOlW14s5JI6HmY8EHD9MZeY289Qm9/ILyWaG8GgR7vzk58xOjXLL3l19RB2nAKCpjyNUGugKcsw0R8HYUvJ04e0SW1Ur2VpOO7qraGQVB0/bvJE8Bf2S9SCI919IO8JGlb4b55cgcec7MEwA6/xLbtFgOUtHjAnGeLtMHv1OwAbbQNNuMnITFswSSp70NIL2u2sMUI9l068wuc+J5h/RD8+R6je05BbJSW3qjcs7gjFMournkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=voxqNnm3LOmWcgEc+Q4Dc1+DX/DUKrRhWJfq+5XqPzk=;
 b=ugHFTRskIsEy9Quh49lXwA9tfGsuAGrSr8rXFp4/QxxFGhwzEzJIn1WTDKvNyo4WyFOge3xTjvookUUL/iz19WdAaOIYcy6FR5FYz6f9vaAXm7DDogD1X2NTx7WZ1FX6g3EIoxr7MUFV+ThuGbr1jx7i1U/pelhn0fMWy/RSMigzLuwQmTEjZTMJCnhgItCfW9mEGeXQocnTsQMdAPvlBgUl+YWYQznfUqEOt34XuBKTkpy06ByOn/UA1QD+pIwNAVZisxfuxcYxVbP4hx6nTMBLtWb+VTcTbVx1nFqN44AGhUsQwYQ/Eiocs5ROFgVUTQ7EblwjLa5cwlJAR+HOmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=voxqNnm3LOmWcgEc+Q4Dc1+DX/DUKrRhWJfq+5XqPzk=;
 b=SIUpgywxNqk6Y26142UzXe9+4AT6nbs4v+AuEoikySN7sekowHJ0EdWE8dsQZXF8yHtf0Ngasgps/mWW5R3wwirmhOg2fcxrT1SqbG0hONez3s46rfkvf1AFQ7hC3lKv4u5JIN45RtJXj8E6UGYx0DvYNOmxR9/qBipflBsA86QTEkfo7HoYIaSIEk7Q4YUeZyAEaZsvY7hIAowYotXgA+3Gy/TbJtJrNJmS09naJOu0sHZ2lYs0Wcq3u2wkZslSsRnfCAGsr7gxZFaDe5TleQeQTblIW6b6PVuIHnmzrrBW9BtE/FJbP6BZ2CqgSF95YPPYACWb6gKdlDyaUiT7Dw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TY4PR01MB17553.jpnprd01.prod.outlook.com
 (2603:1096:405:34c::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:46:21 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 08:46:21 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "nkapron@google.com" <nkapron@google.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "corbet@lwn.net" <corbet@lwn.net>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, Keisuke Tsukuda
	<tkdkei@outlook.jp>
Subject: [PATCH] docs: usb: correct UVC Gadget streaming header links
Thread-Topic: [PATCH] docs: usb: correct UVC Gadget streaming header links
Thread-Index: AQHdgXBwobYHYeqKNEKW6MhbDhJYyg==
Date: Tue, 1 Dec 2026 08:46:20 +0000
Message-ID: <20261201084616.4770-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TY4PR01MB17553:EE_
x-ms-office365-filtering-correlation-id: 0d68ae00-6dff-4849-573c-08df4f8792a3
x-microsoft-antispam:
 BCL:0;ARA:14566002|8060799015|8062599012|38102599003|15080799012|4140399003|25010399006|24021099003|25031999004|19110799012|31061999003|40105399003|52005399003|102099032|440099028|3412199025|26104999009|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?em0yMEVDOWcrY08zQjlyZXpXTU9EN1BOQlhMNmV3WGU4TXdpTmFDK2ZuWlM4?=
 =?utf-8?B?ZUphVmwwUjRnQkR4LzZQUDJwSzVodEMvSGdJTFlQd3cyZVRJYlh4dStzM2or?=
 =?utf-8?B?a1pibTR3YU1memtuQ1MyK2gxYlNmZWg5dEJ3WEVVTm5qMndLN2xwdWNDMnoy?=
 =?utf-8?B?bDAybHcvOVBMRmV3TktkdWhIemVsVXlLTG1jSW5Bb09OdHZWMGhFQ3gzVnRY?=
 =?utf-8?B?MXpTWXJ3VnZuYU1vWWtmVFhMUGlUVHBuMklRbzNOTml6OW45anZERndWdmdQ?=
 =?utf-8?B?ZkVhSmxoRzRMejkxaDMwaWpBcUFCMElIdVN4S1JVQWNrcC9YYTF2TVMyQkpW?=
 =?utf-8?B?M1Q2bTN1aC9ZSGZjUEd3SkJnM2VkQ0JrTU1GdnU2TGFJdUU1ZkdEVGhWZDl2?=
 =?utf-8?B?UGc4N1A1eXdXUXdFTWpiVzVWTmVLd3FDNUVweWx4d2p6SGErNng0MlJtZzQ0?=
 =?utf-8?B?aUFDQlY0K2IveHc0Z1EzRGtORXpDYXY2QUlxR253WGozN3ZBM3hsUDhYV3Zj?=
 =?utf-8?B?VTlHbU00dlZrRDBmTnprRXFzQUpDd2pzV2tFR0tPNjkyc21hcTV0dkt4THV6?=
 =?utf-8?B?U3NBZC9iblR3MmkzWmZ5TTF2VEFpc1lLVElka040TzlndHNTbFJOM2JnNkRI?=
 =?utf-8?B?ekd6UVJ1WTBJRjYzSjYzcFhzc3hFNFJPZjYwaHNIN0s0S3ROTTVoRmh6OHNp?=
 =?utf-8?B?VEtkbkpsZWl1YkhORDdxRXRvMmQ2YlpBRnVueitLbnl0eVdJZTZFaUFZZVpM?=
 =?utf-8?B?YTg1cGZhZHl2Q2Q2MjNjaEg2Z0NCQ2o0Q2RMTzFKcnUwWUVwaDNXRDhNSXBC?=
 =?utf-8?B?VFFzalkwZzlwWG5PQ1hkam5JNVhBcVprSTZNb2dSMUVTR1VMWWlkY2o3NmN3?=
 =?utf-8?B?dHVtMGF1RVFOV3hWQlFKbUxhcTZ6SkZpRVRQMllWdy9qdWw3a3FmajYrZjJs?=
 =?utf-8?B?VXN2UHBjd0dsY3QrblhhemVwN3NkOWNNR09BRTA3SE9sQ29maFlsdmtDdFQz?=
 =?utf-8?B?Sk1pYVJXZTRYLzdrcDVzbXFYRENvbmJZKzFQZ2R3MEdzaW9uOUxIN1IwWHRo?=
 =?utf-8?B?aUlmNWUwbzdHVFFDbXJuTmdzTnpsR2l4TG12cmRTV0xDN0gramNpY3daY0hz?=
 =?utf-8?B?RjVOTUFwLzYwSFhZN0c5eWZHWUpQbU02UlE5VWNoSEUxWUkxaitiNnlYNVFx?=
 =?utf-8?B?Vk1jb1p5N2Eva1RiTVQ0V3ZORlk1MHVNemdIbGRYcVhZb01teHhjenRRQnhr?=
 =?utf-8?B?V3pCMHBaNTh4QUEyWU9SbTJvNHExb2htZm5sM2hUZ0lWaXdJc1ZzbEJUVVlm?=
 =?utf-8?B?WTZINFlLNHY3cjVySXk5aDV0ejlFOGxKeUtpekVlSWNSb2w2WEd0ZjhOLzR2?=
 =?utf-8?Q?JP4maLdNB99f/720a9ef/f/pp7cR8UMI=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cHViTGE5amxYZ3RrSi9nUjFuajhXUW5QQVh3K1BwaWhsRk9YMjBsSWpiazJv?=
 =?utf-8?B?OExqTnVkYURLUEVsdVBaQm80b283NlZudE15Ump6WjVwTVRVd2YwZkdhNk41?=
 =?utf-8?B?Mk8zNjJZOVUrbVBkbnBrR0Z2SHB5SW4ydmZ6MmRUWmEzOUYwcXg5U0RFaVU4?=
 =?utf-8?B?UUI4QzE4OCt1UGJ6c1NqbXYxUm5paEczUGVNSkZnZXRtWVArWUQ0d1VTU1hY?=
 =?utf-8?B?Z3lxWFpXSEhaQzMwSkRYd2Z1Z0JwdVlNdHZibWVodW0wQzNtOTdSMjR0MUE1?=
 =?utf-8?B?S3JkTUlYTWNTeFpzYzhYSTMwQlYwVzBuV1kvK3hMMVNNZGxIV3R0a1p3d1pt?=
 =?utf-8?B?emNUSGUxWW90bE95RUUxRnZWWWNNRnJVdXBuS01jRWpCOUJZbW4xRFNLaElG?=
 =?utf-8?B?MGlPdklsbHI0QzhuelVZUXY2cnA5THdidXlTSTdOWFNORCtYdmM1cjU3RDFK?=
 =?utf-8?B?ZWkvaDRLWFROeFFnem42SUpXeTUySm5FVElmME1aaU4vRCtSUUlmUUlCekY1?=
 =?utf-8?B?V25OaFdFbGpQY3plalVHK293NGZaa3Jxc2M2TEFkc1pxQkpJMjV3SkY2SXdH?=
 =?utf-8?B?S1NkczZ3SFloNnFObnhJNWxrS3o1Y1BSYXBuNWpXRk9JM01iZFRjUUs1UGQz?=
 =?utf-8?B?UXl4VS9TMEpwSGt0YlY3UnJVWmV1RWZLV2JHTUIxSEc1Znc1WG5sSk9hbXNo?=
 =?utf-8?B?QnNoekJEazJiUXRZNWE3OGtySVJYL0ZmM2dtT2ViVU42MGtPRVYyamNqS21i?=
 =?utf-8?B?eTdVSmQxalBVWlF1cStpOHJCMFRLcTlQbitXa1lXcWVEVmU0dDMxeTY2Yi9l?=
 =?utf-8?B?Y2sydnRFZUEvWVFnUzlQSHdDV0dvcFdHR0JQeFlvTysyV05iV0xDbWtaWnFZ?=
 =?utf-8?B?NXhXSjdrWnE5dUsvOXRjS0JGSTVVeFdUZ1FOMFozM2x2MVBQOW1JbU1mMnU4?=
 =?utf-8?B?MzlSL1ZoKzhZemR4TlgvMFVYS29xd2krM0RXZTRZVzZZMXc3VmxZUTRCYm5l?=
 =?utf-8?B?Ty83U0w3c2dMbHhBY0dYYjZZRGIyREpDTmJYVWZJVjJDVFFLN0hLLzgyMEw2?=
 =?utf-8?B?eFJ6SHVuOHlXOUhrYWhETWpJZHVUUFN2bEdncXAvQXBVRWxxQ1Fsb0ZFeFRS?=
 =?utf-8?B?Wkx6NWk0NkpYdHZTbDlEUWJUSzBMQ3RzOVVDL016dGh4RjJoMHNpNG5FdVRv?=
 =?utf-8?B?Y0Vhb1BKYnFBajdXaVdCK3cyZjFOeXBmemFQUndkTTZtVW4wS0hiNCtWRWw4?=
 =?utf-8?B?ZE5kL3RVUlZBVUFMdmVsUEU2bndPVGFwYU11S3Y1TytrVC9wQ1dsNlZqRVNR?=
 =?utf-8?B?Q3kwSC9oenNBbU9JMHQ0SlZ0NXZCWDNoRzE3Y2pxaEJ5dHh1UU44NldrNklE?=
 =?utf-8?B?aWZvbk1aMmgwdUtZQ3JqcHZxa2ExWWQvUmxldVAwWU1BaEtuaE5vVFlscTR6?=
 =?utf-8?B?bHJsRmFOLzlLeWRlZHJFRkYxVUJtaEkwZ1VwOGxOT2xmdE9kek1TcHFBeEZo?=
 =?utf-8?B?TUdJaGI3VXEyUXhoR1NwSGhBbVhkcitFSGVWNVlzNTFmRW55MEFLVDZVZnpn?=
 =?utf-8?B?bE4zc0VFRi9nWHZlbmhnMVlKV2hhbENWYWUyY09TTlhubDJydWNFTWgvSXZk?=
 =?utf-8?B?L09meFFQU1VvYUYxOFFKeEY2M09KcGFwNnpHYUZ2K2srUlNIVWVBMHZtK2hJ?=
 =?utf-8?B?a3pHL3BQM3ZYS2JsdFFMUjllOW5MOUdvK1VXTElsRyt0TExCcld2RUN6Vi80?=
 =?utf-8?B?a2Vsd3R2VkNoY3FiaE45WjE3RTZzZnRWR0FkVEdsTm5JTUlYbmkrVUU5Z0pI?=
 =?utf-8?Q?1dVbE36oPvE45D8UgRUQvBy/SzM2fvRqrqwYk=3D?=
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d68ae00-6dff-4849-573c-08df4f8792a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:46:20.8779
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB17553

VGhlIFVWQyBHYWRnZXQgZ3VpZGUgc2F5cyB0aGF0IHN0cmVhbWluZyBoZWFkZXIgbGlua3MgZm9y
IHVudXNlZCBVU0IKc3BlZWRzIGNhbiBiZSBvbWl0dGVkLiBUaGUgc3BlZWQgY2hlY2tzIHdlcmUg
bGF0ZXIgcmVtb3ZlZCBmcm9tCnV2Y19mdW5jdGlvbl9iaW5kKCkuIFRoZSBmdW5jdGlvbiBub3cg
Y3JlYXRlcyBGdWxsIFNwZWVkLCBIaWdoIFNwZWVkLApTdXBlclNwZWVkLCBhbmQgU3VwZXJTcGVl
ZCBQbHVzIGRlc2NyaXB0b3JzIHJlZ2FyZGxlc3Mgb2YgdGhlIFVEQydzCnNwZWVkIGNhcGFiaWxp
dGllcyBvciB0aGUgZ2FkZ2V0J3MgbWF4X3NwZWVkIHNldHRpbmcuIFN1cGVyU3BlZWQgUGx1cwp1
c2VzIHRoZSBzcyBjbGFzcy4gVGhlIGZzLCBocywgYW5kIHNzIHN0cmVhbWluZyBjbGFzcyBsaW5r
cyBhcmUKdGhlcmVmb3JlIGFsbCByZXF1aXJlZCwgZXZlbiBvbiBhIEhpZ2ggU3BlZWQgb25seSBV
REMuCgpEb2N1bWVudCB0aGF0IHN0cmVhbWluZy9jbGFzcy9mcywgc3RyZWFtaW5nL2NsYXNzL2hz
LCBhbmQKc3RyZWFtaW5nL2NsYXNzL3NzIGFsbCBuZWVkIHRoZSBoZWFkZXIgbGluay4gQ29ycmVj
dCB0aGUgc3VtbWFyeSBpbgpnYWRnZXQtdGVzdGluZy5yc3QgYXMgd2VsbC4KCkZpeGVzOiA0NmRl
Y2M4MmZmZDUgKCJ1c2I6IGdhZGdldDogdW5jb25kaXRpb25hbGx5IGFsbG9jYXRlIGhzL3NzIGRl
c2NyaXB0b3IgaW4gYmluZCBvcGVyYXRpb24iKQpTaWduZWQtb2ZmLWJ5OiBLZWlzdWtlIFRzdWt1
ZGEgPHRrZGtlaUBvdXRsb29rLmpwPgotLS0KVmVyaWZpZWQgb24gYSBSYXNwYmVycnkgUGkgQ000
IHdpdGggYSBIaWdoIFNwZWVkIFVEQzogb21pdHRpbmcKc3RyZWFtaW5nL2NsYXNzL3NzIG1hZGUg
dXZjX2Z1bmN0aW9uX2JpbmQoKSBmYWlsIHdpdGggLUVOT0RFViwgd2hpbGUKdGhlIHdyaXRlIHRv
IHRoZSBVREMgYXR0cmlidXRlIGZhaWxlZCB3aXRoIC1FQlVTWS4gUmVzdG9yaW5nIHRoZQpsaW5r
IGFsbG93ZWQgdGhlIFVEQyB0byBiaW5kLiBJbiBhIHNlcGFyYXRlIGFsbC1saW5rcyBib290LCBh
IExpbnV4Cmhvc3QgZW51bWVyYXRlZCB0aGUgZ2FkZ2V0IGFzIGEgVVZDIGNhbWVyYS4KCmRpZmYg
LS1naXQgYS9Eb2N1bWVudGF0aW9uL3VzYi9nYWRnZXRfdXZjLnJzdCBiL0RvY3VtZW50YXRpb24v
dXNiL2dhZGdldF91dmMucnN0Ci0tLSBhL0RvY3VtZW50YXRpb24vdXNiL2dhZGdldF91dmMucnN0
CisrKyBiL0RvY3VtZW50YXRpb24vdXNiL2dhZGdldF91dmMucnN0CkBAIC0xNzAsNyArMTcwLDEz
IEBACiBIZWFkZXJzIGRldGFpbGluZyB0aGluZ3Mgc3VjaCBhcyB0aGUgbnVtYmVyIGFuZCBjdW11
bGF0aXZlIHNpemUgb2YgdGhlIGRpZmZlcmVudAogRm9ybWF0IGRlc2NyaXB0b3JzIHRoYXQgZm9s
bG93LiBUaGlzIGFuZCBzaW1pbGFyIG9wZXJhdGlvbnMgYXJlIGFjaGlldmVkIGluCiBjb25maWdm
cyBieSBsaW5raW5nIGJldHdlZW4gdGhlIGNvbmZpZ2ZzIGl0ZW0gcmVwcmVzZW50aW5nIHRoZSBo
ZWFkZXIgYW5kIHRoZQotY29uZmlnIGl0ZW1zIHJlcHJlc2VudGluZyB0aG9zZSBvdGhlciBkZXNj
cmlwdG9ycywgaW4gdGhpcyBtYW5uZXI6Citjb25maWcgaXRlbXMgcmVwcmVzZW50aW5nIHRob3Nl
IG90aGVyIGRlc2NyaXB0b3JzLgorCitUaGUgVVZDIGZ1bmN0aW9uIGJ1aWxkcyBzdHJlYW1pbmcg
ZGVzY3JpcHRvcnMgZm9yIEZ1bGwgU3BlZWQsIEhpZ2ggU3BlZWQsCitTdXBlclNwZWVkLCBhbmQg
U3VwZXJTcGVlZCBQbHVzIGF0IGJpbmQgdGltZSwgcmVnYXJkbGVzcyBvZiB0aGUgVURDJ3Mgc3Bl
ZWQKK2NhcGFiaWxpdGllcyBvciB0aGUgZ2FkZ2V0J3MgbWF4X3NwZWVkIHNldHRpbmcuIFN1cGVy
U3BlZWQgUGx1cyB1c2VzIHRoZSBzcworY2xhc3MuIExpbmsgdGhlIHN0cmVhbWluZyBoZWFkZXIg
ZnJvbSB0aGUgZnMsIGhzLCBhbmQgc3MgY2xhc3NlcyBiZWxvdy4KK0lmIGFueSBvZiB0aGVzZSBs
aW5rcyBpcyBtaXNzaW5nLCB0aGUgZ2FkZ2V0IGNhbm5vdCBiaW5kIHRvIHRoZSBVREMuCiAKIC4u
IGNvZGUtYmxvY2s6OiBiYXNoCiAKQEAgLTE4Miw5ICsxODgsNyBAQAogCWxuIC1zIC4uLy4uL3Vu
Y29tcHJlc3NlZC95dXl2CiAJbG4gLXMgLi4vLi4vbWpwZWcvbWpwZWcKIAotCSMgVGhpcyBzZWN0
aW9uIGVuc3VyZXMgdGhhdCB0aGUgaGVhZGVyIHdpbGwgYmUgdHJhbnNtaXR0ZWQgZm9yIGVhY2gK
LQkjIHNwZWVkJ3Mgc2V0IG9mIGRlc2NyaXB0b3JzLiBJZiBzdXBwb3J0IGZvciBhIHBhcnRpY3Vs
YXIgc3BlZWQgaXMgbm90Ci0JIyBuZWVkZWQgdGhlbiBpdCBjYW4gYmUgc2tpcHBlZCBoZXJlLgor
CSMgTGluayB0aGUgc3RyZWFtaW5nIGhlYWRlciB0byB0aGUgVVNCIHNwZWVkIGNsYXNzZXMKIAlj
ZCAuLi8uLi9jbGFzcy9mcwogCWxuIC1zIC4uLy4uL2hlYWRlci9oCiAJY2QgLi4vLi4vY2xhc3Mv
aHMKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vdXNiL2dhZGdldC10ZXN0aW5nLnJzdCBiL0Rv
Y3VtZW50YXRpb24vdXNiL2dhZGdldC10ZXN0aW5nLnJzdAotLS0gYS9Eb2N1bWVudGF0aW9uL3Vz
Yi9nYWRnZXQtdGVzdGluZy5yc3QKKysrIGIvRG9jdW1lbnRhdGlvbi91c2IvZ2FkZ2V0LXRlc3Rp
bmcucnN0CkBAIC04NDEsNyArODQxLDcgQEAKIAljb250cm9sIGhlYWRlciAgICAgY3JlYXRlIGlu
IGNvbnRyb2wvaGVhZGVyLCBsaW5rIGZyb20gY29udHJvbC9jbGFzcy9mcwogCQkJICAgYW5kL29y
IGNvbnRyb2wvY2xhc3Mvc3MKIAlzdHJlYW1pbmcgaGVhZGVyICAgY3JlYXRlIGluIHN0cmVhbWlu
Zy9oZWFkZXIsIGxpbmsgZnJvbQotCQkJICAgc3RyZWFtaW5nL2NsYXNzL2ZzIGFuZC9vciBzdHJl
YW1pbmcvY2xhc3MvaHMgYW5kL29yCisJCQkgICBzdHJlYW1pbmcvY2xhc3MvZnMsIHN0cmVhbWlu
Zy9jbGFzcy9ocyBhbmQKIAkJCSAgIHN0cmVhbWluZy9jbGFzcy9zcwogCWZvcm1hdCBkZXNjcmlw
dGlvbiBjcmVhdGUgaW4gc3RyZWFtaW5nL21qcGVnIGFuZC9vcgogCQkJICAgc3RyZWFtaW5nL3Vu
Y29tcHJlc3NlZAo=
