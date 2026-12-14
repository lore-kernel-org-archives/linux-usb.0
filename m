Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229412;
	b=yiOmKP/CMuwkjftHr7wtn/WSw9u0l0Ox+8i38ECAdu9JT2aWi0nfGuRZdv9CzCa0pssQ
	 QsTwBOfbv1+UxsXNIZcuZ5OL6C2DNFURHtcVE2XOmiKbkRroR4orx1XL1ZyeQSNVta17g
	 A3stK8j64f8QE0AquNQnvzdnxIyHjAqz+K6WyxD3tA2RfFQyu1zJr5Kv46d9/hhoOG8Le
	 FBqMHyGCUAeBDfc/hQnKYr9kjGssVUNzXCjnh9P7T0fKckTohDmrdzGQlEGtY4dLpSr8o
	 exJX3wWSwqami3/CPym9BCIuLTO6R6Abckz57hzJTp+xJddbVo6PAcOtOkRoO4rGGmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229412;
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
	bh=ct5cui/AazIoFj0SCUYZb3rZosuj7LJzBieMGPopEM0=;
	b=QwBMf1a3a+wNezrvgH+MHv8U7gHbaxINmQsemYjMCaThdzpn8n+sxfAftmunM8rnX0da
	 hAwRXcuB3fwH6IPOAo9B4MW2yRoUmIsIbBy1SZ/FWeoxoLJj4oSsCnEimvysBwEbYuGx4
	 ykqtfzXZNkRCHYnDCNQloAPaQToYvMcaUG2v9qYz5acB6tOzxXFm+ju8wSrya4obdRchl
	 CIcmHwttQ5xztWlzCNOtxmw3cqo1oCuY8HiZ3hYa5971p8Pyqknk1zpmc/Re3o93SeirX
	 Nf108eoY7TJy3FYeQSlSjEhh8gb5uGvLLMlQ7cAtowugq9N2O/8QjMZNzk8U4sqjSug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=YQZoNgaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.2
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010002.outbound.protection.outlook.com [52.103.66.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E64606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 06:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E64606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=YQZoNgaX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IYWh31oG+RSG42O5EXnV7QS/1rF6cCeGd2VGOymIGAsUbqkTnBIgqyWnn2Ub4HOZ4Sb4cpBb6RroI3AIig8kIhgjxABnuyCJjjwgb4IKtZDTsg07sBv/ZOG9VWhlyd1l0obQQnCQ/r2+GIUeLGskHNZ1ScwXc/YsmTXGJhTdHXa0JuVj2ezn0G/wZGN6qj0KMx2Pw6wAUouI9lzCeHhg+5RFUt5DWgDniWt8CKDMDpgF/PY6jeAXNBXXHgFZpXmmzC2VQnRpFF9/CSSEN6pGMbQRZnyOo8aucqOUuQNLLp5ND++CtOptod+HtZTMJtM2tPlozenfTeJzBWHzCAumig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ct5cui/AazIoFj0SCUYZb3rZosuj7LJzBieMGPopEM0=;
 b=ZHzFOFqOnoB1ehNakLvARn5r/H9kIRpvCgValzbjtVNneVwAM7gttFptwdnAOUYnP/mbSXrCjo8gbp1Aq2AOm2obxdIQWJfFiGs3rZNTbVv44BD+QrpkXZ19X65GbGzJkE6GddJULXZRZ+PPKlqzzpt1RZ72v4RC7XoywOuoFbqL3EbSkItHKRmXUWNZePc+4TdE9O8MQFgmquFD8iV+8IEIm3wIt2X7OOYm4yliVkYZkYRMb/IpgobOVuXNL2w4xnurTgOO5sF5l1pWYoNpasJvrZNPfOSjzk5RO1CAp9QD3Ptz4pY4jD+p6YV9tDIVdecsdeqOSZKH/R0ZLvzlBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ct5cui/AazIoFj0SCUYZb3rZosuj7LJzBieMGPopEM0=;
 b=YQZoNgaXlFUD1PW0QuOzn52gEbp8UF1Ob8SgewaL43J3nzt/xzfn0+tUdsLXagjDLlDf622UkCmIl3Q87n70zDd/mCkzznGGrTwnwBzoq1MNj2hJlgiRBcOB42OHceIDrQnJTQ1HfFO128kDXZMRebIyEdrZIxGQ+yvhwRaB/ddPS6ejgAuudmI2bWAomXKL+x3QuR7eW2haB09ZkuUe7o1e6y6brhrNx+8eeifrOPkxk8lEP2RKltP0ZaxiJV1NZ1mGHmHVIj+6nQ9sJ4r04XMKlDih704MkcQnD2H5gf9qyiGUVje70xLc3r7gYSGxUlvu8/ImdelgcaE3i7Uvqw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TY6PR01MB17515.jpnprd01.prod.outlook.com
 (2603:1096:405:360::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:23:27 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 06:23:27 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "vineet789thakran@gmail.com" <vineet789thakran@gmail.com>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron
	<nkapron@google.com>, Dan Scally <dan.scally@ideasonboard.com>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH v2 3/3] usb: gadget: uvc: look up the string ids of the
 function at bind time
Thread-Topic: [PATCH v2 3/3] usb: gadget: uvc: look up the string ids of the
 function at bind time
Thread-Index: AQHdi5OhWyiF+0pje0yOhe4UIbLn4Q==
Date: Mon, 14 Dec 2026 06:23:27 +0000
Message-ID: <20261214062315.93369-1-tkdkei@outlook.jp>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
 <20261213121723.416792-4-vineet789thakran@gmail.com>
 <sashiko-outbox-266766@kernel.org>
In-Reply-To: <sashiko-outbox-266766@kernel.org>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TY6PR01MB17515:EE_
x-ms-office365-filtering-correlation-id: 1bb2568e-1626-4f08-b2fc-08df59aac3f6
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|38102599003|8060799015|8062599012|31061999003|4140399003|25010399006|15080799012|55001999006|24021099003|25031999004|52005399003|40105399003|102099032|26104999009|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?QktrT3UzYlZvTXpoNE40WlBCSlo0Tmc1cVVyUlYvSHg1aENyQmdmNUtqeU44?=
 =?utf-8?B?Wi81ZE1QZTNnOHEyUEU2SzBIdXloRFdZQTRIV09qZjAwNU1mRHBYOHB2Mm0r?=
 =?utf-8?B?eUtPaUJwenFwWFBMdlN6TnI0b0ZiaFZqVGZSSTMwdXVnOTVzeHVDZUEydXAw?=
 =?utf-8?B?SVF4R3RYMjhUY3l6Zjk5cEZaYUdrR1NDNXVWUjZjUkMvazlhR3A1RERhZjlR?=
 =?utf-8?B?V2ZjU05PTm1TZ0JUVHpoWnZFSDVyWTlZd3BMZ1lFQUovRlBtZ2x3djdZbkhm?=
 =?utf-8?B?eTFNQTYzRFVXQWRybFBhVHcvUXNwMURvYWJnMFplczRLRDgzOHhJclN5Q3Aw?=
 =?utf-8?B?ZnBOMVBZY3V1aTUzbllGQjY5Z2dxY0Q1Y3lEUjVBNGQzMjBzelBwaFdVTDZZ?=
 =?utf-8?B?Ui9EKy9Lb2JmZ3VBTkdJaDdZTTcvVVVUVXptOTZNVEVIUE1OdjhyNEh0UEpE?=
 =?utf-8?B?V3V3emtKZkpLSXJLc2QzS1dQMWVxM0dMMTJzLzgrWWNiakZqVUJQV3pCZmNE?=
 =?utf-8?B?RzR5dEg2WWFpZHM4ZGRzaFV0T1V3bGxZZTFjY1ZKQ3hRY2hhSFFJd0VUMFI1?=
 =?utf-8?B?RWM0bGFnYmdsSmZQYkp2L3c2UUc0dzR0YjNiR01qNmlJYkZCVG80c0NpZXcw?=
 =?utf-8?B?SVhmdFlyeXh5ZkhPSG90dmVuWXk3TVJrOEI5STFRU0RvVEJVNFp5L1FteG5H?=
 =?utf-8?B?VzNTdk05Y2NidVl0Y3F2T1AxVTFQOW5GaTFkLysvd0IyU1lHaHJ0Y2d4WlRK?=
 =?utf-8?B?bE5tdlBpSnV2Nm5uV3Y4cjE5bDZFbWhHeXEyeGJoTVpsdkVzK2NlWjNUVCt3?=
 =?utf-8?B?eUNXTStTTlFIV24vT3Q5WVhLN2lpdjNNUG5HR2c3UUwycUtLSGtrbEVWK3Ra?=
 =?utf-8?B?cndxcG1JcENoU1BsQ1JXNlBQeGFGNHZEMTk2VW1IK0RScnpBK09ZUS93cTl5?=
 =?utf-8?B?UFdYd29sRlRmZDFhSHdUVnZCci8vYUpucXdTMTltNmQzU21LOXlRUElyWjJh?=
 =?utf-8?B?cGV1OWJDaHVGbE9objYzb2pGWW9kVHBBTEFTYUIreW0venhzRXVCQ1Y0bTdo?=
 =?utf-8?B?RmVWMzJPWnhpZnRYRnArOG5XZWdra2hteXdXdVJvVDgrL3liUVlEaWFDZGJL?=
 =?utf-8?B?cVNLQlVpbm1HN3h0SXVlWGNOcksvelFuMnJKWUoxUTQ2amNnMXJBaXhLZE9K?=
 =?utf-8?B?VTk5cDJYNnhHUDVuM0FsNElqY2w4NWJBdmMwNmdJc1FWbFJvVjhUNmh2ZnV3?=
 =?utf-8?B?c2RYQW96a295SUc3anpkNXRML3FqVDFJOU1ZRWFvdzNSbGJQRUJGR2E0OVJK?=
 =?utf-8?B?ZkZ4NWt2SC9zSFlxbEt6eWQxZmJRTEd4R1VKV1lxbDAxeDNMamRibFdRcXFu?=
 =?utf-8?B?OUNRUkoveGVvRXc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bk1MWFFOK3FRQmpBWW5UazZ4a0JEV3VIQi9GaTR1VVNQdWQ5Ni9pdHpudmlh?=
 =?utf-8?B?b0h2eTZzWU05N0t6ZmtRZUZKdFdmYjVLUFRUZDVnSGdSS0VPSDAwS2o2dVpn?=
 =?utf-8?B?NU81K2h2ZnZ4eW1ZVVRNOHVUVHBiN1pIUEtmV0xZRDhxL20rLzNlWHBPNVBa?=
 =?utf-8?B?b1pKK1lRQ0lKWE5vOE1XZUswelkycG5FQUZZR2oweTh3UGRaVEdTeXhQS1B3?=
 =?utf-8?B?aUZhWFFhWng5dzVPNmxOcXlsSkkyZWNHSU1LdjZZYk13ZDAzeWJTNWpvMEF4?=
 =?utf-8?B?NENtK1RnajhwS0h0RlhZT3d2UWl4Wjh0YXNXVFVHem1BVy9HaHVaSm9zL2Vi?=
 =?utf-8?B?QnQxdGUwRE5TZU0xcTdrOW5CTE1rWWxLNVNPekRzMWg2dGF0VHVkMTVDSmRD?=
 =?utf-8?B?NEJ0N3NDZFBqUWNOR3NwNnRKSnA4WmIyNFo4ZGJ5Mkg5N1FpYllzTjBmeGEy?=
 =?utf-8?B?RXBLQStXMlZMcmU2cWQ4bCtnb1lrMlgzOFR3VS8zTTRwU09RZjNiaFdTYW5Y?=
 =?utf-8?B?MmJPUHZBMXFKckY0aTdrOUVxSk9yL0I2Q0tkRTRqODFwV2lNNDFjYUlSNURx?=
 =?utf-8?B?ZTRITVJCTG5SNTI3d1pEVEF6bVFSMG1lWjJ5eDI0Wm05Y0FZZDJDUVF0Q0xS?=
 =?utf-8?B?QVYxVVNKWksxTEpWeEtCdSt0enNNSC9EcnJLMTZWbnVyN25zditVZWVQdnlp?=
 =?utf-8?B?UjE0Rm53WWZzbktJVEU2bU5LWTBDU0VUWWJZM3cyRUZsVzFmeVcybXFqYlNK?=
 =?utf-8?B?ZWdMWlp5L3FhQXhyZ2JnZksybUtaSHloLzh1aFhRUGF3Y0F4djJXaFFwYWJ0?=
 =?utf-8?B?UzJYZVBXalhTd2VOc2k2eWsveFV4QnhCMURLell4Qy9idlFNVko2RHNacndR?=
 =?utf-8?B?ZjZsc2RnME1sLzdSRTMvbERaVUN1WEwyVUdpbDRQYXpXWlYzbll0NUpCZ3pK?=
 =?utf-8?B?RHdZZ0psaXlZNFExT2ZDaERSNTNKY3hEdlEyRHdPbk9WZC82cm12eGdEemk5?=
 =?utf-8?B?Mmw2K2haa2hGcVo5VDNsemloRDkxUlVnbkluSGYyeklBTmtOT2lpbVU0TVNx?=
 =?utf-8?B?Z2xmdXRwODFTcTRBVCtlV1pVRDVTd09IQjEyeHBOcmhZdnFyVkdwWVhLOVdM?=
 =?utf-8?B?SjZoR3AvdGdpQWMrUFR5OXJxNGRFcEpkMTUzakZNeVRLSzFQdU9jayt0clRJ?=
 =?utf-8?B?ekJ5WUtsY2VydXZpa3hCYjd0dUlsTDNDZTRtdk9YRzFPL2dRR3diZHgyVm03?=
 =?utf-8?B?OWZOSDRyVVExaUQ5ZkkzM21JZ3hFZmVvc1RCbkRZSUF6NVpBd3lTVUJKMjFv?=
 =?utf-8?B?VTF1M2FQSnRsWnRaa0VZRlBZQWdJaC9xWjUyM1kzeVExdFdQcy9ES0c3Ynlt?=
 =?utf-8?B?ajRWZEdrVktJd0dsZ0pLUndCS2IzcXVQeWtUSkszVHk4ZndOdnA2b2VHOVJ5?=
 =?utf-8?B?ZVRJRC9zOU92YklNdi8zdTNXVjNTY2VDSzlFWkNWS00rK0kyTUJlZ0NNeXRq?=
 =?utf-8?B?WExHbW9zRWFiL0plNTVBTXpuVDMxVDMzd2N1Y2hZK1NvemxFTk8vaTdtRWZI?=
 =?utf-8?B?cWxpS2NlajNZc2dMemFIYk1vREFCMzczbml3UTFyMUxobHErTEswd3RkTU9u?=
 =?utf-8?B?TzlmNFQzVDV1NVRSdGFmVjBZRFJ3My92cmRaODN3QTJ3U1QzL3QyL1RBWVZV?=
 =?utf-8?B?L2VDcDJGNEZHMzR3eUpHWVhIWXYvb2E3c2lKZWlqQk13dHpUQkJmSzlXNWJz?=
 =?utf-8?B?cFBzRlhRNyt1VFhZTmdmcTdrOFFyb2loZ2twUDVxR2lmTzJIRnFoZXV1RWc4?=
 =?utf-8?Q?M11w1Y42dk+JkaUO8FuxXFY2ZJGn21pYTdwbI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0004EAACDE009E42B561F3FFB77A0FAF@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bb2568e-1626-4f08-b2fc-08df59aac3f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:23:27.6348
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6PR01MB17515

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MzA6MjMgKzAwMDAsIHNhc2hpa28tYm90QGtlcm5l
bC5vcmcgd3JvdGU6Cj4gQ2FuIHV2Y19mdW5jdGlvbl9iaW5kKCkgc3RpbGwgcmFjZSB3aXRoIGdh
ZGdldF9sYW5ndWFnZV9zdHJpbmdfZHJvcCgpIG9uCj4gc3RyaW5nLT51c2Jfc3RyaW5nLmlkIHdo
ZW4gYSBnYWRnZXQgaXMgcmVib3VuZCB3aXRob3V0IGdpLT5sb2NrPwoKSGkgVmluZWV0LAoKSSBm
b3JjZWQgYSByZWxhdGVkIGludGVybGVhdmluZyBvbiBhIFRpbmtlciBCb2FyZCAzTgooUkszNTY4
L0RXQzMsIExpbnV4IDcuNC4wLXJjNSspIHVzaW5nIHYyIHdpdGggYSB0ZXN0LW9ubHkgZGVsYXku
IEkKdW5ib3VuZCB0aGUgcmVnaXN0ZXJlZCBjb25maWdmcyBnYWRnZXQgdGhyb3VnaCBpdHMgZHJp
dmVyJ3Mgc3lzZnMKdW5iaW5kIGZpbGUsIHRoZW4gc3RhcnRlZCBhIHJlYmluZCB0aHJvdWdoIHRo
ZSBiaW5kIGZpbGUuCgpUaGUgdGVzdCBtb2R1bGUgcGF1c2VkIHV2Y19mdW5jdGlvbl9iaW5kKCkg
Zm9yIDIwIHNlY29uZHMgYWZ0ZXIKY29uZmlnZnNfYXR0YWNoX2dhZGdldF9zdHJpbmdzKCkgY29w
aWVkIHRoZSBzdHJpbmcgdGFibGUuCgpBdCB0aGUgc25hcHNob3QsIHBhZF9hLCBwYWRfYiBhbmQg
dGhlIGxpbmtlZCBpYWRfZGVzYyBoYWQgY29uZmlnZnMKc3RyaW5nIElEcyAzLCA0IGFuZCA1LiBX
aGlsZSBiaW5kIHdhcyBwYXVzZWQsIEkgcmVtb3ZlZCB1bmxpbmtlZApwYWRfYS4gVGhlIHJlbW92
YWwgY29tcGxldGVkIGFuZCBjaGFuZ2VkIGlhZF9kZXNjJ3MgSUQgZnJvbSA1IHRvIDQuCkNvcGll
ZCB0YWJsZSBzbG90IDQgc3RpbGwgaGVsZCBwYWRfYiwgc28gdGhlIGxhdGVyIGxvb2t1cCBzZWxl
Y3RlZApwYWRfYiByYXRoZXIgdGhhbiBpYWRfZGVzYy4gVGhlIG1vZHVsZSBsb2dnZWQgdGhpcyBq
dXN0IGJlZm9yZSB0aGUKdXZjX2lhZC5pRnVuY3Rpb24gYXNzaWdubWVudDoKCiAgdXZjLXRlc3Q6
IGlhZCBsaXZlX2lkPTQgdGFibGVbNF09QiB3cm9uZyBzZWxlY3Rpb24KCiJCIHdyb25nIHNlbGVj
dGlvbiIgaXMgdGhlIHN0cmluZyB2YWx1ZSBJIGFzc2lnbmVkIHRvIHBhZF9iLiBUaGUKdGVzdC1v
bmx5IG1vZHVsZSBjYWxsZWQgdXNiX2dhZGdldF9kZWFjdGl2YXRlKCkgZHVyaW5nIGJpbmQsIGFu
ZCB0aGUKaG9zdCBkaWQgbm90IGVudW1lcmF0ZS4KClRoaXMgaXMgYSBkaWZmZXJlbnQgb3JkZXJp
bmcgZnJvbSBTYXNoaWtvJ3Mgb3V0LW9mLWJvdW5kcyBleGFtcGxlLgpUaGUgcmVtb3ZhbCBjb21w
bGV0ZWQgYmV0d2VlbiB0aGUgc25hcHNob3QgYW5kIHRoZSBsb29rdXAuIEJ5IHRoZW4sCmlhZF9k
ZXNjJ3MgSUQgaGFkIGRlY3JlYXNlZCB0byA0LCBzbyB0aGUgbG9va3VwIHN0YXllZCB3aXRoaW4g
dGhlCmNvcGllZCB0YWJsZS4gSSBoYXZlIG5vdCB0ZXN0ZWQgdGhlIG91dC1vZi1ib3VuZHMgcmVh
ZCBpdHNlbGYsIHRoZQpzZXBhcmF0ZSBhbGxvd19saW5rKCkgd2luZG93LCBhIGhvc3QtdmlzaWJs
ZSBmYWlsdXJlLCBvciBob3cgb2Z0ZW4KdGhpcyBvY2N1cnMgd2l0aG91dCB0aGUgcGF1c2UuCgpQ
YXRjaCAxIHByb3RlY3RzIHN0cmluZyBjaGFuZ2VzIHdpdGggZ2ktPmxvY2ssIGJ1dCB0aGUgc3lz
ZnMgcmViaW5kCnBhdGggcmVhY2hlcyBjb25maWdmc19jb21wb3NpdGVfYmluZCgpIHdpdGhvdXQg
aXQuIFRoZSBleGlzdGluZwpjb21tZW50IGluIHRoYXQgZnVuY3Rpb24gYW5kIHBhdGNoIDEncyBu
ZXcgY29tbWVudCBhc3N1bWUgYmluZCBydW5zCnVuZGVyIGdpLT5sb2NrLiBvcHRzLT5sb2NrIGRv
ZXMgbm90IHN5bmNocm9uaXplIHdpdGgKZ2FkZ2V0X2xhbmd1YWdlX3N0cmluZ19kcm9wKCkuIFRo
ZSBzbmFwc2hvdCBhbmQgbGF0ZXIgSUQgbG9va3VwIG5lZWQKdG8gYmUgc2VyaWFsaXplZCB3aXRo
IHN0cmluZyBjaGFuZ2VzIG9uIHRoaXMgcGF0aCB0b28uCgpUaGFua3MsCktlaXN1a2UK
