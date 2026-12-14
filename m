Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261713;
	b=lwdEo9YJK6vX7ynd+kx/qlGPQM5PsDsVrN0V90ayZqPiQcoVQHlKgCZOmjJy0BC1q27K
	 EBQGISy2HMv6dBKQO7Fik81LxLeMi9MAhJGlOu/JS/yOTKgoD2DYu4cK0R9YPJXVFxkDO
	 qPH6gccYibDaqIuXXixPf3dSeYdI1ozy2di0DbFNcp7J1GiQpQTo/46IJiv38+m1TFezR
	 eOYowjpwFwhUdFKJv/+CqTN5aYktpO8rEtf7D+ZlIEfuLnoesxUkK58cSKoJVOVOwKz36
	 cSH2Jlo63/DxFqWNLvExh6z7Mitq2RKE6d/97M50Q+bCttGL9Pi3IgGPCZUY/mm5vuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261713;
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
	bh=lqu+INk+PuYx+we/085NdjX/jmIfgt0UddUvSNCqWdc=;
	b=SMLKxk+lh15q7DqPbNVioB2mpPFUHZZi51DsUjyAPYWNNzsYVEEuUalNe2lrPRVOrr2X
	 ItHuAmeqh+13ip6flMukRgPAaprjqheotj3D5oByov7cMrLr9NSew+6Y/m1FMikunrtwb
	 r0+x8nr0xpaWJOqWoy6LjAdKOpzvbVbu6o8aV0RdNv0tiMJcWHs9+XKG0fPdMERQ5tFFt
	 JCGbo9lLihREZBppdiYJ4fJ5Bm1+3ITPEVrNq/sKtb2r1U6W7uNj6k4OQJUPIuYJ79OZE
	 UkAeSuO+Dz2AjFpR5vakBtFfY0LNOMbapBD8fDzQhxGuII1CpNTJZ2PAW4z5cCUvGyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=XQW694Yh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.3
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010003.outbound.protection.outlook.com [52.103.66.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B909606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B909606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=XQW694Yh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cDo25AwzcRDWk2oxUlBd3R8HJ6iNiCNB0KTcsaeVuj2AoMvcpJe7JhL0K00vuLTdWzsYGXanfIpfTNImcmn0bclRVSoUBFpYwr1OwGXwWMRlTkzUpXPLLjG8/wWSnHSlLvbwLohxIH94+Fu9jsznBunS/4+i6/xkzK/T+EB7+vh4T366OBULjc+gLUDXEDcVy14C3IRX/CHzCZDZebbZmKm3d5aa7N3uOrazStHjUcOc007ANtozzkfNGI/rRAcJt7YYzh3MzWtyALdiRgm99GMLJa60oHJNhgqjS1pgxpPR3m2J2O2pAldZOloxF7weaLR30ApR0sz2I0tJEC2o+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lqu+INk+PuYx+we/085NdjX/jmIfgt0UddUvSNCqWdc=;
 b=DB+uuQKKttJCqYxtJKVzlxTG6lhxiDtncxwmO+gKZvBt6a5Z5qNAD7Ui7EZmF4miEmHnuX3/27Oow4+bG/LEqBTeQRWfjH07moWPwp9N6B31htfjw4mHVsPuIkMmHzxjttyer3DRfSfhXZrabb6rvBhVVammWfGCaT7YdK+/ARh59D5LtEpUqcMy4d/53VLtou5XSj+gzrL82gMwWsneosF8dsYJpSUnBqOod0kArNLPdz9/CTVEuPe0jhCleHLwKhouF3ZVzH4kqVfsTdjvbSPl9hE3OF/FJAuSXGqkR0Pt/OEbLk59YPQ58pdmCfxvoBGzTsiDH3flf9VytjbZaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lqu+INk+PuYx+we/085NdjX/jmIfgt0UddUvSNCqWdc=;
 b=XQW694YhOFU67Je3Ov+anX12UFqz0nimGeKF3Olxx2nzuzmWrFEtIB2ZzauCVTk47IvrqnL47lHi/XdIrli1W4+9XOEKnweHgf8rdhDVt1DsyClgAfoY6ZaKucD2M8khPQrPFSAUi1FTxm+0D4rzbWK67f5WgfuGWQ8N81VbeyAVAaP29IcdXBCsKFOS98OYvD4F4eYlVTJ5k723hQoqiqO+wRvP3gG1Ww4lxAKcO0KI/kYBe5vqZ3MQ/4i5RvaFVpDs+rwzYONWzc5nMIDhzGkWq+rlyTCbWvYBxkNku+tv9u0LPCkc6s/o2Q2BUq85ADIRQYODDhJ2n0i+41TxpA==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB11405.jpnprd01.prod.outlook.com
 (2603:1096:604:237::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:21:48 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 15:21:48 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "vineet789thakran@gmail.com" <vineet789thakran@gmail.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Neill Kapron
	<nkapron@google.com>, Dan Scally <dan.scally@ideasonboard.com>, Haoli Zhang
	<26031212468@stu.xidian.edu.cn>
Subject: Re: [PATCH v2 0/3] usb: gadget: uvc: look up linked string ids at
 bind time
Thread-Topic: [PATCH v2 0/3] usb: gadget: uvc: look up linked string ids at
 bind time
Thread-Index: AQHdi97VUM4NWu0690eLOiKKXynGOw==
Date: Mon, 14 Dec 2026 15:21:47 +0000
Message-ID: <20261214152141.35250-1-tkdkei@outlook.jp>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
In-Reply-To: <20261213121723.416792-1-vineet789thakran@gmail.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS7PR01MB11405:EE_
x-ms-office365-filtering-correlation-id: 6181e1ff-0a6d-4665-0461-08df59f5f869
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|24021099003|25010399006|8060799015|8062599012|19110799012|31061999003|25031999004|38102599003|15080799012|8022599003|1602099012|3071699003|102099032|4302099013|26104999009|440099028|3412199025|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?UXdyYmdub1VHSjVjSSt5a0h1cWFUNnljdjJ5cVUvY2RsMm1HRGVyWGRnbmVD?=
 =?utf-8?B?QjkzZVNoQ3VmTG1WSDBCS0NYMCtiLzk2MVlFN0pVZ2J6cHowWStqQzcyYkd5?=
 =?utf-8?B?Q20zUStoSEpSTXgvR21zVjlGTXRsdUJvdVVaWkVaVTU2eHhsVFNGdmJWZTFO?=
 =?utf-8?B?bjh6R1hnSTc4cXgzZTJHK2hhOEZER0Zabnd6c0hMZE9qbXQyZHpzZnVVVU1Y?=
 =?utf-8?B?S0p5ZmlRbWp3YXVZaWs2SU84OEpyeW53VG4wVXk4ZnJhNWphUVFCejM4U2pt?=
 =?utf-8?B?WVRWbGVaczlhYVB1cXJvNTZzd3RQWU5ybkVvR3IyMnBINVEzdCtsZHVhU3RO?=
 =?utf-8?B?bU9qS1pGK0xFNWNxTCtlTWtPTndKT202eHpqejFhOVdMU051UDYzRW5vNlZx?=
 =?utf-8?B?VTNaejd4bUhuclRYaUlieWkrbnBnZ1JTamZibnQ1VWlOd3NVZjBqR1JFaWpK?=
 =?utf-8?B?R0VJaEhGa3dzUzRFQytRYmR5SysrQWZBTUVKeitvaGo3dnlyemFmamdlNDVn?=
 =?utf-8?B?S1pPQWtvei8xZVlHN3ZYZ0F2QmkwOUdVM052QjBQeWtBNnoxUHhpTFF6R05R?=
 =?utf-8?B?Yk5RZDJrRWZPV0JLUGpnM3ZtZGw0a0xyRW1oMWUrN1R2RDF3N1VCMmZyNS90?=
 =?utf-8?B?aDlTUHFVeWZDQkJ5Yi9Jbk9NTmt0M3Rua3JnbmxCMnhKdllvVHlwMVZGeE5Q?=
 =?utf-8?B?MS9lVVpoTk8rNDRKY25nTi9OREJveGtubWFMN3hadGwwOCtJVXI0cHhnQkpP?=
 =?utf-8?B?c0lVYlg2ZUc0eXBDbTcvOUZ2SFQ1U3Jna1BoaGRObXZqdjZoNXlocWY1U1VV?=
 =?utf-8?B?bWRmRWRidFBHaTI3SS83c1pPR3VleitNUGFLNVl6cncrOXkrbEpTU2hIeC9P?=
 =?utf-8?B?Qnh2ajRITE5mek9QM0tLUmljRE5USG5ob1FEcXBXNWwrRGJkbWc4TGc5UDNF?=
 =?utf-8?B?K0NWdEhhUE8zUG5wMGxxU1lrV2JjMUw1YXY1YWYvWS9lZUo3SzBySFdIWkNN?=
 =?utf-8?B?SmlXYjY3V1c5RktBc29LY05YbnJRNmV0cnpGNEpjUG5HaVMxY2VtWWp2N3hu?=
 =?utf-8?B?UG1aRVMvZ2hzOHBJN3dHa2o4TCt0d3NtS2hVUzh3Y0NjL29jRysvaHAxVnk0?=
 =?utf-8?B?M1BrNWo5eHU4TVZtZzVjWlI2MG5ST1JxTzlYNnJUYXpwcXM4b2htL080a2ZW?=
 =?utf-8?B?QjdxdzlrTHhYVXZJVkVtZHdaQTZ6WG1aWCtKbkQyWi8wTEY3b1FyRmlLQmhJ?=
 =?utf-8?B?bXFSTUhpUnRaWDU2UmsyNGRIVmZPelpXTTgwWFFTRnF6dzVpVWRQcHhYaElD?=
 =?utf-8?B?L0poSFFQb2JpUWNqSDl3R2VWOEF1dGF2RW1YMDFqM1UrYWFHSUZmQWF5djRs?=
 =?utf-8?B?QUUyYUkrd0Z2WXlJNlQ0REl2c1JWM1BOZ1JZaFlQMFdhSWxReExnZ0ZmRS9C?=
 =?utf-8?Q?ti/vZzxr?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SlVDZXNRaXJZK0FTQ1FFQndDb3ZqWTFpMytSNHdvUDd3SDFjdmJKaCtML3JF?=
 =?utf-8?B?eHE4N0s0T24rVWlsZE1pdjVzdkhFOFNXcWVNWDkxK0JRVDFEZkxTNkk0dG1t?=
 =?utf-8?B?RXhERFoxTUpYZTBnMTdscXlXM2phQ2J1L3lReUFMRU5PMFJ6M0RyNUNZWmJH?=
 =?utf-8?B?MVpLWVRTMWZVZlRkRzArUWZjR1BzWGFpTlVrRkJrdTdveFJsbzdha0RtTUh0?=
 =?utf-8?B?VGZ1TmFmNFo1dmtTQnRCank5MlBLcWUzM3FxZlVYUGIrSGJGb3d3WndMNmpS?=
 =?utf-8?B?NnBGTXpEekYzVWRRWW54TndsVThLU21oaHhiYUtBamlMQXhhYkZBcnVORnNQ?=
 =?utf-8?B?NnVjRkJ3RGRBUnhCcXhLM0xyRGszY281QXJGQXJNTHZnQWI4d1JXNktKUzNP?=
 =?utf-8?B?NTllWktPUlpnL1N5bkVTdTNuYUxPdWJRSTJZMzlnUVZvTExjT3kydlRCN0lX?=
 =?utf-8?B?SU5JbE5ldGhLamVDVE5SME5iK1BKNGtTT2xaWUtpRW1tcTFPRURacHE0a0V4?=
 =?utf-8?B?UURnamdBL2NKOWFMVHFlWlJ1aGt6YkUvTnZtL2hTZE9jTU5XZXNIcHMrWjhk?=
 =?utf-8?B?bGQ4K0pWQ0J5UGNLN3d0clluc3g2NFBaQ1JyakxBeDg0NngwL0l3dDlOdm40?=
 =?utf-8?B?Ums4Z000a2x6N0F5NDFZN3AzVUJUbVFaS3R6Rm9UbXh3TDIxTnl6OWFIbHpC?=
 =?utf-8?B?Um1JWElsZ0xpYlF1Y1RUMitIbXdjamlOdWdzUCsyQU96NUxoZ0Z0Y2NBTitN?=
 =?utf-8?B?cGliejZ6YithSnlJQlROZ05GNU1GOHlUbXB5NzhCbmVRaUVuZjVjanp3U05Z?=
 =?utf-8?B?TXlBdTUxSUpnNEtlbDJYS0czUmV0N1FkYlJNNnFxNGQxVlQwOU5ZSVpQcis3?=
 =?utf-8?B?RUs0N1dmc2hJS0xsNS9rQW5MTXRYeHB1RFFMM2VKQWVvbW16ZWZZcldvakxT?=
 =?utf-8?B?aTFDaWZIc0Q3Z3FvV3RLdEJWWDhTLzVndi9kRXMrUVBBUXJtVWJ2K3owcnM3?=
 =?utf-8?B?QjE2SW8xdEMvTTBFd3FwVGM1MUF0dngvcWRQYkR3NkVENmFzRS9DMnVZTzN5?=
 =?utf-8?B?NVkvTDl1UFJ3cm9RZHFhc2hKd3UxazVqYUhiVktmTWxsUlNrV3VpdG1VQncz?=
 =?utf-8?B?UWpxTlU2WGorYWoxVURvTCt5UVltR1pna0ZQekUyMTg4VUprNEhoRHhRYTF2?=
 =?utf-8?B?MFp6M0lneUhQWXFwL29wTEV4eWNZazNnMnk5YXp2UDk2K1BzN0JSN2sxQnA2?=
 =?utf-8?B?ZUptU25aemR1ZWQ5amdwRmtZRWVpWGtKTzYxNjNjZ1VqZHFtdThLRTFLU0pB?=
 =?utf-8?B?YWxNOCtZcmJNdC91bjBoWm9LSWhtdzFEK2NVdlIwUDZLclRYZ0hzYjhWY2h2?=
 =?utf-8?B?eDNXWks0VDMxSkR6WDlxUTJubm1sL2FYcG9QcnYwdDFxSWFMYTZMSnowNE1K?=
 =?utf-8?B?aW5sTm0yOHdIWjBpQjYvb2J6cGVYNEZlMFhpMlFtdUJnK2g0VHJLdm42ektW?=
 =?utf-8?B?NUF3U3Y0b3lLemxOMUxTL041S3JHWXczSGRqcW9ORG9uelA2RnBhRDJ5dzVL?=
 =?utf-8?B?eXFUVUNXa0l1SkdrZUN1NHpoQ1E0d2RzZnVnRFhUdDVsTndUcVRHZEpsS0hY?=
 =?utf-8?B?VkFsOTRLNERMVVR2MzJQc0hNempYemtHcFIrdVV5ZG8zdFJNZU01dFpzVVFV?=
 =?utf-8?B?eHRDekZtbk1pRERVRnZjaWQ3QmtiTHd3MFcydThlVzRPVTc1OFcraE56anBY?=
 =?utf-8?B?bnBpaEtHeXdhQ2x1RjljYmd6SmF0WUlQR1F2MEM3SnJEdElBVVlmNGpRL3Bv?=
 =?utf-8?Q?L2pPUYX6RGBlpySqkfGmRpmTDYCGD9+Wrg86Y=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F83842A999634149876DAF52E2D673D9@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 6181e1ff-0a6d-4665-0461-08df59f5f869
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 15:21:47.8361
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11405

SGkgVmluZWV0IGFuZCBIYW9saSwKCkkgc2F3IHRoZSAiW1BBVENIIHYyXSB1c2I6IGdhZGdldDog
Y29uZmlnZnM6IHVuYmluZCBiZWZvcmUgZHJvcHBpbmcKc3RyaW5ncyIgcGF0Y2g6Cmh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTQxMDMyMTYuMzE1MzA3NS0xLTI2MDMxMjEyNDY4QHN0
dS54aWRpYW4uZWR1LmNuCgpBcyBwb3N0ZWQsIGl0IHRha2VzIGdpLT5sb2NrIGluIGdhZGdldF9s
YW5ndWFnZV9zdHJpbmdfbWFrZSgpIGFuZApnYWRnZXRfbGFuZ3VhZ2Vfc3RyaW5nX2Ryb3AoKS4g
SXRzIGJpbmRfbG9jayBzZXJpYWxpemVzIHRob3NlIHVwZGF0ZXMKd2l0aCBjb25maWdmc19jb21w
b3NpdGVfYmluZCgpLiBUaGF0IGFwcGVhcnMgdG8gY292ZXIgdGhlIHN5c2ZzCnJlYmluZCByYWNl
IEkgcmVwb3J0ZWQgb24gMy8zIGFuZCB0aGUgcHJvdGVjdGlvbiBpbnRlbmRlZCBieSAxLzMuClRo
ZSB0d28gcGF0Y2hlcyB0b3VjaCB0aGUgc2FtZSBmdW5jdGlvbnMgYW5kIGNvbmZsaWN0IHdoZW4g
YXBwbGllZAp0b2dldGhlci4gSWYgSGFvbGkncyBhcHByb2FjaCBpcyByZXRhaW5lZCwgMS8zIHNl
ZW1zIHVubmVjZXNzYXJ5LgoKVmluZWV0J3MgVVZDIGNoYW5nZXMgaW4gMi8zIGFuZCAzLzMgc3Rp
bGwgc2VlbSBuZWVkZWQgdG8gYXZvaWQgdXNpbmcKc3RyaW5nIElEcyBjYWNoZWQgYXQgbGluayB0
aW1lLiBJIGhhdmUgbm90IHRlc3RlZCB0aGUgY29tYmluZWQKY2hhbmdlcy4gU2FzaGlrbyBoYXMg
YWxzbyByYWlzZWQgYSBzZXBhcmF0ZSBnYWRnZXRfaW5mbyBsaWZldGltZQpjb25jZXJuIGFib3V0
IEhhb2xpJ3MgdjIsIHNvIHRoYXQgcGF0Y2ggbWF5IGNoYW5nZS4KCkNvdWxkIHlvdSBjb29yZGlu
YXRlIHdoaWNoIHBhdGNoIGNhcnJpZXMgdGhlIGNvbmZpZ2ZzIGxvY2tpbmcgY2hhbmdlPwoKVGhh
bmtzLApLZWlzdWtlCg==
