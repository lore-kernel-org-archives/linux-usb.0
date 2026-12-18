Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590329;
	b=4xUH/bXovLzYFpFMW2ys7paova7jMY7GR5mTVYe2Yze6mXIIgR7+G1WVy5xC4FTT3E5O
	 i8VETp43RcxnVCp8HyLxPB4pI06Fu3oviXA6rybqrrZBM8+fduePmykZEvvGEQDl4f3xq
	 XgRDvuPyxPzqkLXZ20UxDxfc8Mdx1NXnIOec+LeR1yCCWBWoHkuPLqJaFsgCqmT6nuMLo
	 d4EGVzM6p39Xu8PTlTivAg7Z2cUIHPwi684hHFhyMG2lvCjzu6c18fBrJ64cbqMYDUnLX
	 RQUjNyHf87rZYG251tyRG7KRl266/SjNnUDeqibliaZ/VCipNVG5PWnuewZ5ND3KN8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590329;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=VhYj+KtQz7nGoZB7IuOEebSnqa+LFwff4RIYoCL3OV8=;
	b=jgukAlPjKtYLlP7NTWSibwNgIz4cDffW33Tq7o2YXPD1B2BkYthxym211z5OyfYcA7oT
	 ycQ1hzrutKt46e/eULt2HDDCGjhUeG/z1D0+K5fO4p4BkCfvlGJ3LVlAbLVMXYy7Ft9BQ
	 kGbb74XjGWbx1bQu3apFdn6we2DtvNkXkXQR/MgcTRRWYl6z72zbEevBjj0FwebmQWWtu
	 wQxvHgVjAUT/3pZf8TPEjvr1a55h/yLeS+/XwrOFsnuPvahRRG0DPzC8rZmdd6QFNZ20J
	 paAmIPT6ASAPdv+BxqAQ/KzoZgU2x1O6jfuiWKkoXwP4Etcu0pHQ7l+jGUq4FbG6uDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JsxdVOLC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.31
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011031.outbound.protection.outlook.com [52.103.33.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10AE606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JsxdVOLC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ix7A5jWRbCsafDYeORoRYR7FPK39k15fELrApbuFeWbdLYCGU0RmF4SeqlxpJJPNO6Pyh6O/anyPf0Hk4U/MzI8VpuqHYonlyma9rWn2VlofmznPAtBGio3KUyy/VMiBfpWoMCBlO9mzu9y8NRkBFb8ka2ZoheF+c6xXpxUq0lQcuIZUbPimZ0fbr6Xqn7op1G8N0fm5o5PaCTbvA86bhSSuJMnxJr/ey14AGp82/EWL11Lck8Qk8D37X6USGX+sJUDlLIwMDazoeXYnE12v3HBWdeA+iF2rex2avroncg8NJZdg7sEBcWkXkyt+8gY8kGR5dQwlKY82sZT3L8Dr2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VhYj+KtQz7nGoZB7IuOEebSnqa+LFwff4RIYoCL3OV8=;
 b=hUT+sQU+hELAIbXGqoET7Pkj1OS0hlBjW7XjwDVxhHns1Tk+RVqRb4FJGjxiTSNpTrfgwLIlTTzzCEWnMO5BhQ24vU5Lnb3MqtEcxTaoTOEa8BwitM2WSm4Zbx/9ab3oaeytsW+3R5A018tCmIRGO7hh0+WuWX101nFschWVaLT8gP3/px2s2/Bf60x1pScCs71E5wSGRjT00iSohR9Uil6lc7EXwEz68ZHHOJyEq5gZJ8uCkRZH+GVlA3N4cYJndkYdDgcY5GkJHM4/fkMFQUvLzHm/bqdnClxIHjvKynkKQRfYFgfGzQwRJIcVzOb/3qSkngkzXMwaeDmMk4ADRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VhYj+KtQz7nGoZB7IuOEebSnqa+LFwff4RIYoCL3OV8=;
 b=JsxdVOLCcIhFqCNN3xpPYmzCD228iGyyV2QwqdSrhzAwrLK0OJzdh/j17x/V6zTFpZ5YLqxFHnunoVtPKW1KogQHsRFQSUIcwqgRp32ciLGTXSEDf/2l8nzZW+tXhwtBzmYAORRQwR/E3Wp2ua1XzVNnW9lt93SlzIRYWVD6JJV6qodBI25PuM8Eu3mPk4ZL1YE2fCOgfmGXvBHLzbMi6k4NJ7CPBdj4lGHy3imMkVAD1sLHvKF2QKM3c/XhqPz2qAHSFGIwYP7QSb46Pz1VgN5HikbkgxpL7/NDRtdkLZzbiUdgP4m4x3neRbNO+c60O13Yj2Ijw9st/P51l2DceQ==
Received: from VI1P193MB0765.EURP193.PROD.OUTLOOK.COM (2603:10a6:800:15b::11)
 by VI0P193MB3057.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 10:38:46 +0000
Received: from VI1P193MB0765.EURP193.PROD.OUTLOOK.COM
 ([fe80::cd6f:f764:90b0:26b]) by VI1P193MB0765.EURP193.PROD.OUTLOOK.COM
 ([fe80::cd6f:f764:90b0:26b%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 10:38:46 +0000
From: Jacklyn Schnobrich <JacklynSchnobrich92314@outlook.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: iapuflct
Thread-Topic: iapuflct
Thread-Index: AQHdjtv1Nu3PQ7MoYk+flcf5kVrL/g==
Date: Fri, 18 Dec 2026 10:38:45 +0000
Message-ID:
 <VI1P193MB0765BFFEE24E4FDBF5795BBC925C2@VI1P193MB0765.EURP193.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: VI1P193MB0765:EE_|VI0P193MB3057:EE_
x-ms-publictraffictype: Email
client-request-id: ee3caa00-743f-4fc7-9a11-4581aa645b5f
request-id: 5b34ef20-5d33-4849-2758-08df5cf31808
x-ms-office365-filtering-correlation-id: 5b34ef20-5d33-4849-2758-08df5cf31808
x-microsoft-antispam:
 BCL:0;ARA:14566002|45011099003|6050399003|4140399003|19110799012|38102599003|8062599012|8060799015|39105399006|15080799012|20031999006|37102599003|31061999003|14065499006|40105399003|3430499035|102099032|440099028|10035399007|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?4hYSKcbRgN0Cg0Aqp/nA1KgbKCXFp2QEDpLE2ipqNOyYoCLLqYhx1nR2KtmH?=
 =?us-ascii?Q?KRTEd3SmzeBOH4PZOZ7ceMbDW8lTPUvyzufJ/yvrdvvFReVl256zVHpUFQtA?=
 =?us-ascii?Q?1XJZSXl4ugPAmqUmJ2OTjSZTzH1XKhJuX/MGwa5JDPU2N/vTavZL9M5psXJX?=
 =?us-ascii?Q?ZUbojFTm+u5QT5rZJSQGVMZZiNY5TNpvjb9zglkqCHeq0sOntvISGsjfRNPr?=
 =?us-ascii?Q?PgH/ZBq4NgXOBAMCgUef9hyAvVJiOw37Uov/tU7yJQ5DmEytoCsYTEzFu8bR?=
 =?us-ascii?Q?4v8c3agymLtFyGNaqT3tO4Gm7LjsJdA4dkFHQJki/KV09nmVYp/5N25//Qu7?=
 =?us-ascii?Q?uR9uP0ZBMEvA+GtTopTUxDPWrI28sCe7PS8oy0GTcoyp287F39oIl+e7XTAK?=
 =?us-ascii?Q?dANXtej8KJOe5N7IBFT3dk58LczanTL2ieKZLUYIhfxS1ZySDRbgjIW6R4ZI?=
 =?us-ascii?Q?BkP+1P6DWKpXJeT9vIXx7nZxzpGbct1Wb9vsN7Vv0FHdARcOKRVOA4zKWjp/?=
 =?us-ascii?Q?dlLXKGRbN+Qy1QPKnav7YM1ehXJZwsTh1UhhRQCAh5VHXLcOt4OMH1t91t9F?=
 =?us-ascii?Q?8CGpBCj5a9H6O48ySf5OH4NIyiS9d6p/4RwB7de9ou2qXTafl5AWFNNl0U0n?=
 =?us-ascii?Q?xGtJYWAr1/cNm82XrA+XsJj6xseJwUP0zOGSAlbGfiEkqSKBlGRjBEAkQ59t?=
 =?us-ascii?Q?vHr9BEKkfh5lrMdMhoV2DS7Wx/UxQKR7KHSYZBEjaSB1sa6e/SvQbilh3nXn?=
 =?us-ascii?Q?cJlx7pM9SrwCnxWTJpSw1B5I+kBZH/DMj8HeN96/sZSo1UvRTC23KhCGNfDW?=
 =?us-ascii?Q?ZJmrH6Mxhv024mPjEIsU54yQe+PIF6ttYFBcqbBF5AuBOJeI5ql4lL8EjQKG?=
 =?us-ascii?Q?XfoMvqnS66HDJysI96alzbhUMzeFeW5mWSM0MyovngaPavvEwulgZ/keRPMT?=
 =?us-ascii?Q?Ff3kOzHL5TDuHGHlMqNbPd3yqjT6lYUutBmLAvSECVxLYeYQKnuYxrhUsJdK?=
 =?us-ascii?Q?d6TnUWkqTF2H+NFOPvr476S6OpfmcSG2HCesTM/gn/hRm5s=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?uc1Dv/MWPvyueqCd54b/z06tDNupbkQTqCfrbiThKzL5eOnb7WbXNnn1/6Zb?=
 =?us-ascii?Q?LGGnnVYaj/o1zKPEiXct6BweJ2lzHTd9cnWDzwZX6S90ygGyutEovNDcqrWF?=
 =?us-ascii?Q?R0JIHzCwqyPiZnr+VFU/QGrfORjkVK0MqPmnZaKKZv9gpm0zITx/R5pNK43w?=
 =?us-ascii?Q?JRCtcsqBr9vMFfz1XOLsi2zsTsCNFhueI4xxIf6YAz44qSOZsWGlSuMht0ig?=
 =?us-ascii?Q?6uzQwiJ73tYYOOR/zinwqWYvQgwRxJmUTqRWoSoqPCGkMdKqu1GCwpy0FLJG?=
 =?us-ascii?Q?x3VSlMToK4trPdMrB701PK/uPIqpn6NCsmFOfnphBv2AwGT4Lm4pN55gef6a?=
 =?us-ascii?Q?2BGF8J+5PTEBYCOpdaG3rzz0bPmRZpEqXhKhPIGJimSK/ZMwWrxBbcgO/9DR?=
 =?us-ascii?Q?oYlJWPa6/KmBJYldKfn+MwS+/Q/eMWl0P3jZtG4cVK4B46K1pogwH0GL8BEl?=
 =?us-ascii?Q?2uqob9pY83Shl89KmCijjSBRrk7PuU+gA0gkEFuEOpIqeKRYp+1eeuHCS2pl?=
 =?us-ascii?Q?5th5kwOB488e9uSysxBWpXJ1KXfqPSjHs6tesR+dm/sHIKA/BXncgAswY4o/?=
 =?us-ascii?Q?p5WmCnUGTUJK+btrQLwDH6jMEfHBWu8GL0rAZkLeQ2t1exztRNjkyjaOnINn?=
 =?us-ascii?Q?IuhjJJWOIOlNZxNAenX63iD4oTNd/RvuXqNOvboMlW8ONxf9/TbmunXIuTA1?=
 =?us-ascii?Q?twgRbdMmyiyAW+21+LeXZ2fBufX12G0XvakQzJAVud/97nc40CERHXRaxY74?=
 =?us-ascii?Q?nyv83w68YkEFbFRnDICy8YbU2yLw9x8CVMZbsRYrAD98Ufm8SHShCZsy3MrT?=
 =?us-ascii?Q?V+AFxoFz0t0lao56im+R2lWcctZ7VI4nkpURReQS5qaFR/PN+bZ1YCuGsg74?=
 =?us-ascii?Q?1YovC1L/s+zvS9YlDRqMR8jR9gAQxzZlSwK13gNdoAbS2vu4ep4a55uhOOLx?=
 =?us-ascii?Q?+Qk9CsrAb1pxbk6enNokXGckvRd3VMyywthuLPGCj1E2PEBzNMI40vJKEB9Q?=
 =?us-ascii?Q?qb3fTbtlRlJK17pvhR2qMmW/MSd/0jBKRO1FhhVst0S59iTmCsui+To6ozpN?=
 =?us-ascii?Q?MOotdPLl9XnrzhscEVqqKg+/iK19Tg/IV9JFqQyzMaUJj/EvW782FcLfGAPH?=
 =?us-ascii?Q?Y2a0e96I98AC+cAdClqmq7Ka6sXJq4478y5dxdyMjTHpBwT1IVvoHh5TVJYU?=
 =?us-ascii?Q?vw9QLbCLRPiu1eB4jBp2zogSE18xvo1k23S/FY7D30LsdgGs3/CiqNDr+lBf?=
 =?us-ascii?Q?lCeo97mlGjtBvGV5X28kgYKilR94EKBsFHPRvKLa9GP8/8ONUC6Xd4BRODmu?=
 =?us-ascii?Q?m3gIBuegZTq4Gl4x5JGi9/AINX/5kJ5fEKlsEiAqssi9yixWxzMDfVGLFTcB?=
 =?us-ascii?Q?f7sz9dbKlGD+P7Hrkkg+xBVvuBs3eDHkxN7UAgP2xQiGsztC7Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI1P193MB0765.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b34ef20-5d33-4849-2758-08df5cf31808
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 10:38:45.9863
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P193MB3057

enjpmjzajqoijilb----OUT+++>>>WORLD=0A=
http://198.13.41.184=0A=
gibpxvptndelz=0A=
2026/12/18~2026/12/25=0A=
----zhpfiayrhqvuye=0A=
[45].---oeiuzldrtps=0A=
[77].---ecnuqojmkgusarw=0A=
[40].---buyeltbkh=0A=
[60]---mhkeevzvunhlhybckke=0A=
erlecazvoom=0A=
