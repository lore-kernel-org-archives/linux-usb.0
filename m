Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796735136;
	b=3KX0He1C1OS0ht4mtJzUAM5aJC7fX5dg4qMyfk4vQ81qDEGsQkWDEOg2qlOv+6SXVkrP
	 1K2wcBTmQay4Ah8whLSwfG7xbSjbLpdX2kM3NV8j9SmdzQPLjzRya5IF1BEJCwviBD+t9
	 V0J5Xt7XniwlQ8oIH29CmLxztgrKLPGCMvA7q7e77CoO+FgI6BkmjoSOzPEqn6D2y16ii
	 2zH75+vS1vhdaSxbSf4j5vWI8wxobV3n16wKt0osgyh545SuRNfpTf4T/IotLHG02yMEY
	 3P2SfvmtWIdTHsm/L7Rp91mbXsIUgQCK8FYFxPboken5S5awaQ9SbI/hM3ZF9nkC/5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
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
	bh=XXYy1QeewR8G1e+poy2ScSW1duCP/NKFXP0wPKRDtfM=;
	b=ro1LJcCsSKcWp6jNtRQ7CLzP4YykmOF/yaHNYdKCM/TTROZwGXpP3L14v8qs6A7b3QoU
	 n+9PiyspJzYowaeeoGBRP5zuJRmUBfraIKaSzhoKuCqpoKPDcJVC1DjoU+TUZboGzkery
	 +hbBtusmmJ8eQaP4y0rAuUbERT51XROcLc2G5//HD+8j70owtJT8PeS075n5Y/MxvOaAM
	 Hz7bDEvSkW7bd0IXncyDuQESFSVemmevAcK5NmYS6NXBxIyiT7eXpJt2bb9dBtZ6qI+EB
	 YKH04xM26+HoLphtLa20r9FwLB56/sTL/Vb9rgtScx/lhvg3KntaSC4FbW9X5UPggnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=KmYAwMju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.52
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazolkn19012052.outbound.protection.outlook.com [52.103.43.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2BC606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 13:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=KmYAwMju
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=op7Up9z9jd5yZPggkEJAB/CIIvMXCB4KOamfACDLDTlf/QGTDmKsxLqtRiFPGU2nmCrqz2OxAP/IU/k+xh13/1qMvyFe+njM1bBYsMm5ERZg1DAZjcm/Ou9Z1RMNMAX022At5RYvZNHUAWPAzy8bjzGj8E9ekQI+TNy8X7tZTZzFnJNTScg+8NjjKlUNNRNUPT2lcSooWIeybqF0nZwqY+uUJLeEaDQXoMkoI6l6ibVTuMEimXVkWRwktTGVaGaQrI7uTaBgGEasYFFIXFI6m/HUqKFSjcccrtOXJinHd6hDIqiqSsEqPeTIaodh9Ab/iWNkbIjsKmE9KOl2MOj6kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XXYy1QeewR8G1e+poy2ScSW1duCP/NKFXP0wPKRDtfM=;
 b=aJxzaGWGIF0ADgB8bnueylS2KB2biaIEdm9JOmGJS2mMpsNZwuP+V/ILNP6TZYzvrfOhbo98p9v3qFrAhzYwz1IfHzyW0nVsJxLkF+DuS1FqbovRjHLMQJpPVHrejle63EL4eJIyiOAjk1O2cWhlfA9WXAHKaTMSVfz/jGGvkwfkivmwN+Ytxiq5hbIlfmVa1O8zC9i56Mr27JvBI042XkMQBMGBmutpnIhINKtoVsAtTTrM/KK21cMKGElsZe6j7dvfsatbgZNLI+TZIQ/VZZpXWtGISE9I/q7cc0992o9xDvpKUP3epU5fwqqMIe3rjwKsrRInWYOnlDpYtw/Blg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XXYy1QeewR8G1e+poy2ScSW1duCP/NKFXP0wPKRDtfM=;
 b=KmYAwMjuyoFSiXF1n9gl8dQGqv2jYui4JZk1c9OQTcaIYBFBNaJHFqj3+ps9hip7B2ozogqBy672gneNnbuJBTLUshdQsibrX+x8cD3+Aoh5eoCgyh5zAGhQipcXewV693hY/dz3dpnW3UpkVEimXMfwIuaYVWdShRXNgYRddiCX2fsXIXHJ75loyE/uQAxaBajjOJZf+i6B5Nb9/nW9EUOWyG2YgL6W3VTodx+/WNTv1gLZgTljaygPgHkDuWgfP3ppXQfEKTxBuavpVjg5TOcCqHM1LPAiVQfmSGCKN2PUOd9ylj6JHbcZ/9IpSCJU/THmWSJfSfhSC8wu0gS6gg==
Received: from TYNPR01MB8296.apcprd01.prod.exchangelabs.com
 (2603:1096:405:3c5::12) by OSNPR01MB7241.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 8 Dec 2026 13:05:33 +0000
Received: from TYNPR01MB8296.apcprd01.prod.exchangelabs.com
 ([fe80::be01:a7ec:5d2e:7d0c]) by TYNPR01MB8296.apcprd01.prod.exchangelabs.com
 ([fe80::be01:a7ec:5d2e:7d0c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:05:33 +0000
From: Ethan Martin <ethanjohnmartin0274257@hotmail.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: cbsgwxcoouhepnlsvre
Thread-Topic: cbsgwxcoouhepnlsvre
Thread-Index: AQHdhxTOJcIr3IuYpEmYTtFXb9N8DA==
Date: Tue, 8 Dec 2026 13:05:33 +0000
Message-ID:
 <TYNPR01MB82965089CF91E4707E96D7D186562@TYNPR01MB8296.apcprd01.prod.exchangelabs.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYNPR01MB8296:EE_|OSNPR01MB7241:EE_
x-ms-publictraffictype: Email
client-request-id: 81b6e94a-c49b-4136-a826-b986761414b8
request-id: 79661b01-b9e1-427a-8fca-08df552bf158
x-ms-office365-filtering-correlation-id: 79661b01-b9e1-427a-8fca-08df552bf158
x-ms-exchange-slblob-mailprops:
 QyUpsVPvcqnxluPWxW3wvGwFPk1IZU9N78k717gGkgVeE/l60EqFi408qBgswZ7eUjnGnG2LfcWlclJoVmXsvRHHW7+YTsbwR27/sDAsoqokPBC+HZ1HEr3lFk4gWf5zLRjmqTCp9+S30ilgYgCoVPZyA9dQfxd52+4tVtWQikirLc5NHwS47KPTNObClfSYJOnqlgXO0woSgWnco7VSvvT4IAcoS3EZ6B5CIS/V81Gmjxmddw5QaQTqitofPAbv9cDpjn14SaTBKEeLbt91eW5IzKDV54phGHgEvUyPtgAqtAniqr76ZLEF8dM9u95Exs7PNxVY54ScvgRw356/rSmi/r+Bm+aKc1eFcKmMCw/xqklnMtgRYv4rUOh0pcfbPSVLqSpOsH9pDPX3FZDp/Us/2NS2RbhMEY4VscUVIA2Qt2rfRAH0IqopMV8nbJfQhBRqFcwBSEpW9LGs8AZDItp1/YZdD90zfbkT3UzOBO+wvXw77v+DJOrxgj5A96XBC3T7PxwakimPkPy4aqBd5JKDT0ntDY7hu0eIknBktCgUCHstJOAiEw2SIZHbtFA5N+87plykYY299mxxGCkMAWrfZTSdRVMmp1V634EJaMYKzMjErF6tGV60WbcNncmsdwmajJ8+AVR1utfjRwfD438SZKsN3DtJS7LJiImCei7nFKrg3hUazaBohSlBzqnd
x-microsoft-antispam:
 BCL:0;ARA:14566002|31061999003|10112599003|39105399006|38102599003|20031999006|19110799012|8062599012|4140399003|15080799012|6050399003|2604031031799003|8060799015|14065499006|10035399007|40105399003|261007181701699018|261005200801699003|3430499035|11120399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?9bnEiFRbXtPfgFh/WiohPHUYBig/Pcjc77FhZ0CE4p0m08Bf+ce3jingQa3G?=
 =?us-ascii?Q?rFnkFxHMNk8O03ZyilPBOUnA9WmMx79ScPnjxAtWINPz1E3gNiBRqShwF2zH?=
 =?us-ascii?Q?5nNsqw/1uJcoVkD1OAErx3twjptbKVqOeIEdedVG6c6IvGHvY7LDjOYeTqm4?=
 =?us-ascii?Q?LA5CVMQWs2pMK5FsT5yG4UGO1Hrf3E9mg5kEsZ/E/JDXFEPUC6DhxOgMxGxb?=
 =?us-ascii?Q?XxiM5XJ6f2LYzKs/SG+NatF+2hbMW/s0415GiQGREpXJnVuTa9AiNgCL2J/j?=
 =?us-ascii?Q?ucrOEZ7BWYRZZPpvQrls7eivpHaSQQEwLW7Oylkk4BkbZTgsY0fsLUZn1BJQ?=
 =?us-ascii?Q?RzgWbkDA5XQ/+2BJkjcBPONJPOPfMvbuVxbb2hdCEuTv056458QiACks+w1X?=
 =?us-ascii?Q?9ck3Dcj8K1zlryk1I1s/NcVtPfT+3dK8EQAb4BSCVQ1wcwrk1SUD3CZXKh1g?=
 =?us-ascii?Q?S/64iAs6da8EYZ9silAaqYIyfTTzCTUZcm2ljXVmKEnPCOr+PBpm8xOCGxG4?=
 =?us-ascii?Q?ifD95YayndhIVC7iGT9qegPyZvbV/AtTNVgRxV5sUPG1CcuMXj/4uRSchZyS?=
 =?us-ascii?Q?6wIeAnp/FSesJcQwiBAV9bWKKOU7zHQsglmeyih1O0aXoM1kxnpa4Guljsso?=
 =?us-ascii?Q?fUF1cSc7sJ5iKlXV9x0pewyBOanfQOyqrdiV3AE7gxqmjYzJ7DZ3WFKVjgQQ?=
 =?us-ascii?Q?NgmK0uKHv9qDDD60au7kenLsEJyBHX6/l8kkuOVmpbH/SVJzVJX3bPiIJCLM?=
 =?us-ascii?Q?CjzojfYLO+u0U4pR3Qbd4blmydKq8zl8s4y6kjzyaBzeXXOrE+61/IMJeADR?=
 =?us-ascii?Q?uLl/6GgRwDbH/458gj/GdLhfLkp387x8Hvagm+oFXrffnGsikOhpHXrUFQvD?=
 =?us-ascii?Q?REEh1or4vnJlW++RNtqApMJ8mzWpyMywG6EHsk34xVwutPqypyxSCMn5pDAH?=
 =?us-ascii?Q?//cr4BULbwY3kwV1DmiiaVvID1JpNPlTD3U3J5aQbDQwY9Bflxutfk0v1Cc9?=
 =?us-ascii?Q?VgI4kY4lT6Eey/4RLCLtG7lnQl6NjEZXRbE5MJXXl/O6Stv2oq4foqMHtpmj?=
 =?us-ascii?Q?B/a6f36/i2ImFx9QeoeLnUAO7Hc0c48nRhxnSP1G7lA+UBoVyw4=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?s0nh4+pDWXBVX8w4YwD57VJgSrYubf9PbcEEQ+5BGAO8bVICY5FKByjDHX9c?=
 =?us-ascii?Q?0rTW9GUGAv/ldsclfMh/GRfporD28ULqNbxXNt1encBQch//gAhCNNE9flfg?=
 =?us-ascii?Q?Q1VW7ciZHQT/rB0nBUtmpSMptZiQGnLViJgqltwWq+W4apL6x6/W0Yg5hMxp?=
 =?us-ascii?Q?NRqi8sLa6FSulsz/FEEPZAEp8g0kYpFUmE7EBQ9at3TiLMBxVrD8/yYAMmRZ?=
 =?us-ascii?Q?dG5bCE8vvT8FCCpApgH38YquD93j03VIjzue7sZNVrs75x3F4Jdsua3p6pF4?=
 =?us-ascii?Q?YtdNko+7JPMymWxb/7VNabSl1xg8nDfmDsloGwOvd9+1XwnLR8m4JG8TIdkT?=
 =?us-ascii?Q?2CZ9SuvZgN2RJch58aE1Wrw1vcsvqTa0nJicEj+0Cy1bKNanqxLh9SLAOqu2?=
 =?us-ascii?Q?8YgsDG9wR0PSvgJB8hp95nXrUZbTHp2MBI80UI0hg31EQLESMWMHk54BHQ5j?=
 =?us-ascii?Q?RxxflUW2wg2qmUDms2IBpzAyxAncGB80pPevX56F+XYnHchnYCona8iqIQ2b?=
 =?us-ascii?Q?wPmT/AAIO+0lGG1rln7hLiXS1j2QlWzKmgXDGHgoxZU7mDQmbFKlcHIRKV89?=
 =?us-ascii?Q?Fdik2aVCfpLED8LABpFXXOnYQUVURJN+sWyjmrYf8i1rZQpXgZ6+b1lqlnai?=
 =?us-ascii?Q?oPnIdwl+g7hV1VouSWne0FJS+oG7FhjHzwiBkA/V7znO5sPqMwkOLMxoX32F?=
 =?us-ascii?Q?TSvLAbwBer3eCxki9XSNKSy3pegn3au1Apztnb4rskQrTCMdWFyMhCuPlTCI?=
 =?us-ascii?Q?sAE74d2VJ2YxgXr/cwpOMfqfi4o6NsmR+qRrIZxFf9ptqKxqtPlIRFnH9nRb?=
 =?us-ascii?Q?Xu7dyMpc5q0HWZxegmXSjYRdcwYOdYf4XpLut3MiH7EUcAaeERQNuxZoi0Rt?=
 =?us-ascii?Q?YOFev1L5yoXwgYsBGwM2ikFL8Ybvzbcf6nDBdlLJ2EZVLcg64L9zFvk9LTBP?=
 =?us-ascii?Q?B1yOvtcYPvJLJAHneL6lsdAzO6pOMaaHN793tkfz3N1DPgaz7oQmjr4MMoKt?=
 =?us-ascii?Q?zT1Y1coq4TFeWdXyjA1GabIOlZbBuU5yVOF4tHk/CiITWJKXCTKUyZFhybG9?=
 =?us-ascii?Q?GpRxw1h2jU8KFRtRZjAA9141wcPYCVTTlaQVv2tgvRTq9oATkaLzOc71ipbO?=
 =?us-ascii?Q?13cfDpayFYpetLCAWVUiLQjAWOkBpTjHhrXRb27wcaUUlRQtNbA0fOpfDMp1?=
 =?us-ascii?Q?r9ldYXJ9TPRqDzUcISZnvvrdZoeCTO1Ej/TctdjUyVgoPBLwXbYe7erczwHf?=
 =?us-ascii?Q?Aq35fxvQepR7vBoaplpcnAgBOdmBoh6oQ1T4ExfvEurdiqFzdd/giQExVfuO?=
 =?us-ascii?Q?MjzFKAuS/Cb3OkMgnY66RvTY0n/9DD17LJfdVPeTb0X91ua0QVS6n9aEFk+b?=
 =?us-ascii?Q?7CTOwMvbiKzpC6B+HWS1iM/YmBz75mKZ3ymIiDxppSEyXYIulw=3D=3D?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYNPR01MB8296.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 79661b01-b9e1-427a-8fca-08df552bf158
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 13:05:33.0598
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR01MB7241

mfypx----OUT++++WORLD=0A=
http://64.176.236.106=0A=
vxmumhuekrdwgiou=0A=
2026/12/08~2026/12/15=0A=
----asbjc=0A=
[45].---bvcjgmnrsokmi=0A=
[77].---jayddidyhurbrnt=0A=
[40].---hnmqzrkmav=0A=
[60]---stjtj=0A=
umsbuxsrpelhryuohpm=0A=
