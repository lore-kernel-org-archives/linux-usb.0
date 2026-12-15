Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315630;
	b=u+Sqo6Nrzrd8/dYpLdttT2wAMgm++bD1dImY172nB9QZn/TwLZhnveDvrilNN59aXE5I
	 pgsMBc6FIknqpDz///A77cP3BRK/lcTaGQwIuIT1J7bwDltb97cx8G/t918+NYbG730I6
	 UetorVwbyz+NDcR+MGo/hvrPlPsPfVfSQC7VNIthQUwQofwEdFa+EhH4Fc+tIiLU3q6bU
	 quOIJC4l2XX8gQ1rqHSfUgNObTZiaxkPbCVVeSa54mlN3q8Z/71bCLFm9e4YQXiVDxAPZ
	 MGRFspKv785tfVKQ1gUm6X2z3A0Rh2q0UEiNkjzgNte5k7tvdBdM6AgNzllyxOKdgeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315630;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=RtoxHPTVHwrxB/CpbVEK8Mw9SSS03SV/0GFpDtBuWHQ=;
	b=pVPbyC6dwBoblhuhq8/PQo2l62lFyK0yclxcuMrwAvT+dkrERUAgsyiPO41gDEvIJ1DK
	 OiHDPib+4Dhj4Y6cuqw40on94S//6BLtzulHg7QeXUPLWu7HStJ+qB91YVT1jqx3LT76j
	 sLkawRMBn4oTkMUslqaYZ1RCr5N6Le0tcOUhxpupaMcj59w/Fr7vrSY8mupLSxPFSZ8XH
	 oHR7wNh0lLJu52yiKQIStlD7VqGMYK4cYozn/5VcCLzmTXRyMc2TS1z4fSVotqDfvFkvG
	 AwPs29mOk2gsrZA+FXbE50lRxK4VCnFg9UoefevZ8TFRZFKwZy3t21vOwvhQdLb+mqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="Dmwjih/j";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ZDQWnTTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BDD606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 06:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Dmwjih/j;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ZDQWnTTX
X-UUID: 97f15b62f84f11f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=RtoxHPTVHwrxB/CpbVEK8Mw9SSS03SV/0GFpDtBuWHQ=;
	b=Dmwjih/j7xSqnEpyC3wX5rdjO0RdMbFNlEFpzPPoxBWbfkhAOUVQYPeQz7rrIVprwskl88kZEp9FlnRxtPzqxEhScPqJ2vN3EoU9/l3tDsp1fSLjE09/32ZpYqFwfwgKkKIYTKFIWbgjdZVCPa23XjiQgpWIsTsJ1Bviky0zEfo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3b3451e5-ebd1-404a-8c84-9b4945503bc8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c1fd616a-7a5f-4891-819c-f7c36dcb0b8c,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 97f15b62f84f11f1a7aecdb2598be72c-20261215
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 987531011; Tue, 15 Dec 2026 14:20:16 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 14:20:14 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 14:20:14 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ud8yR5xcDLnOsa6waJduaMWyFpeQg+J1PP4cSq7jSCGQZRIxF/lfIC2rxS/OTYk1r9tEf6AJ1gwtQQgR52o8ZIzGVbOH0oKG6VsQ9B5MKjpY5s+NX7f3oP6fBkHx5H0vsU0SVUn6/u8TUwIIrLkpauU9u2ZSPxGU+jsopPMY7dRTLl4QXCtMyvadjsOyTBh2Zwr1QjV98RAYkYBNEien0ujVFyNoBvZQWQ2tDuItv5ckMZehAmy27LXtKNKPPzeq1ReYxhfKYOmCZewQnArD44su0cUsj+zFZk16u4sd+v8YGulX6lEw4QOLhJpj2bg2KFJ/oynhMXpQSpXqWt5oEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RtoxHPTVHwrxB/CpbVEK8Mw9SSS03SV/0GFpDtBuWHQ=;
 b=NNvmHYa14KcsIs5wfP6lbedjb6tq6+r4+psRaTA7WZXJBhUUemhAHJgBM/KVyNHE4OMemv0n2WvrMJ3P/PrsbL7H0XXup1I1GnlpRA1wMjEn9+sRetd+ZCmi76v2hyy1q4MQtphKSDI4Y0+tbFC5geXxDxmWoaVvAU/4moa4+n3SIswh4KRXSFZdZOn51iMFiq9OZlK+/f1rm1CTkOn7ODgfx1eFpsJJUGswpu3Hqr+A+mU7fD+PQPIfSZYj37h1ZZ6JIBw5Rt1OIsbvAWyGCcYUitf+PV10uYELQZgOkM8EHKOkosEFS1J1el89ZeFW58W6wLp2XPbGT8SgpBTKeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RtoxHPTVHwrxB/CpbVEK8Mw9SSS03SV/0GFpDtBuWHQ=;
 b=ZDQWnTTX4yCi2NTvEL+Joif9EG33PFC/BPQUeHMmMB3+G5mUYtgd+58hv//RIMBroBPfLw0z0hif/2c2zqMGz4YV0XEZdIWvRaOFWYp3kQkjrjzMU4n2PbFvobSyTix4b2ScqJ9q4GIX44K/u/La4/P26uT+m1lXh6ZzHo/4pw0=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SEYPR03MB6903.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:20:07 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 06:20:07 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 11/14] thunderbolt: Add platform NHI driver
Thread-Topic: [PATCH v4 11/14] thunderbolt: Add platform NHI driver
Thread-Index: AQHdhJNpJVIepq7J00OjSGyj9wKHMrdOI9iAgA+Lp4A=
Date: Tue, 15 Dec 2026 06:20:07 +0000
Message-ID: <63f9d2f2ff7da8175af01afe03d0c8b0205f5318.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-12-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251319@kernel.org>
In-Reply-To: <sashiko-outbox-251319@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SEYPR03MB6903:EE_
x-ms-publictraffictype: Email
client-request-id: f695121d-8b97-4112-aa5b-95a74e1e121b
request-id: 40e85486-9624-4c9e-478b-08df5a7376de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|56012099006|5023799004|11063799006|4143699003|261009220027099003|261009223027099003|261009221227099003|261009223327099003|261009221727099003|6133799003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 1FQ9Ww1iE2JMiNXWx3EZ+95yxYInJNABpwljGowOqrrfFqsDoCnLuxD2vd3I526XUsU4rmfKbM44Y6MtJr4d8dvmjZLZBq41KWwifzStiJSJBuQKC7SJKO6RvdNMP87ua9t5EudLcjYyu9yec/ivUygAP34C1X+GbaMTFy25n2yncv/rgR19NoVyAcxKX0/5IgJuKLpCSDg4xGK0BlEN8TIks/qt5FWXoCq8Af9MCJ4o5b9fCPN0VldwfV34SDw4I59RLnQsvaSTvZfvM/qVTtWNpOFBBsAVTIhzkrXVRYjC9ZLqIrzR0g8EKe/lonu4UdArfthvU7KfYnMgEd69n2Zsv3s4QYvimXMf7xBf4IkaK5bBuuTdeHsBqqNioD6gHM5uh59QW1Cag4jr1/7y9nomr0t4tfAAtQhE/NgMJH3asn3Nh67qIeeXwRmYPunrwzE3SHr+y5rQW7A5UlXlkikuqTvIFwrX630ZEKRM0nOPcpU9SQDHwWrbUrCArOB+f3AmvXHpFBklb8uJ9LrOb9Q5IRVHW1SrpgegmQZJGrJ4Ws5UnUyKeQ/i3ewmm7onHJTIM8nTRtttb0+IMrfwSm2vKIr7AMEDS7+KmZbRSg6j1Du9MRfEcjIXKTMPGndmIi2RvIVenIlWJoWFGJ5fK3fkErZ+cBc2k6enpnFZFBY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(56012099006)(5023799004)(11063799006)(4143699003)(261009220027099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009221727099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S1hlMWc5K01GV09zYVM0Wm16UVRkNlNOWGIxaWtDQzMvS0hhb1ZHaGY1by8r?=
 =?utf-8?B?QU5zTDFTOThVbHBBYXhrZUtEUTgwRll1Wmp0d1pSV2RYQUpkN2dNNHFIZFdB?=
 =?utf-8?B?YXFJb1FjM3VvdnlhR2VjZUJhM2VxRnVPOWJzaE1QMHY1SzlCdG1Vc3IyTmJj?=
 =?utf-8?B?YytxTGo1SXluQmZrUWxCYVdQQVBXQjJrRGVTWDl4eW5GK2tJVUZGQXJXb3dX?=
 =?utf-8?B?RGNIRktMcVBIKzQ1cUxXRTNQMCtUajkvR3gydDlRSUNqQkhaemh1UmRjWDZD?=
 =?utf-8?B?dWhUVGhyTFhSY2FnVjlVd3JNVEZLZU9GOHppVDRyZDJMQkpjSlFvRHNXcC9x?=
 =?utf-8?B?bno3cXBza01NZDcwb255TkhQRFNIMVJJLzJBN0x2Q1BCNGNiOGtSNytCbkU2?=
 =?utf-8?B?ZXJ3Z1M2dThLZFhmdWlnUk50UzZncmhHMUR6d3k0NWVheEg2SExjVWFHMGd6?=
 =?utf-8?B?ZDVFSEZQcTQ5WXpaazB3M25DNXZuMkw4aDhMa1pMdVB5MnZBdXh1V3hlNHB4?=
 =?utf-8?B?QlVtWDdTRlBOL01nUlAwMzB6U1d6c0lBSGxnWnJncnpHTGlxMTJMR1k2eGE2?=
 =?utf-8?B?bDUyWFdYeC9NM0NRMjJrY2dSZlFzcXQyUGJiOFplK2FVaWZ0andYYUc2OTRC?=
 =?utf-8?B?VytZU3lwL0t2THVzZGtZY3VwYkdIeXg3aWtJSEtvL0RialplMk1mM0g3UlF1?=
 =?utf-8?B?VWdMcnhISE1FN3ZnYTFWMUQ0M1BEb0NPUnI2YXFESytDTHBqZm5ET3ZJb1Rs?=
 =?utf-8?B?bXdEOE5ZVDhvRjVwODcweE92R2JBcjNVdml0OHF2OFhyMitOeGg0cEx0UTg1?=
 =?utf-8?B?SURrY0FERmtyamhicWxtdC9OeWFYNVpsdlR6MGVPWmY3b3JrOG9hNlVWbTZy?=
 =?utf-8?B?eHJ4NVM1T0hiRzhQNjlmNDM5V3h2OVo3TE5EM3BkaXhUUmc4K2w3SWMwWUh6?=
 =?utf-8?B?OE1CeVFBY3FJdW1WQXJqZEV4ZGZYOWhvNzdwZ0dUWTlYeDVMRTVIZ1U2VStp?=
 =?utf-8?B?aGNpZWV2cnZJbUc3QmxSL0UyRFpjU3hnWjNaYkF4NnFONDdnTkdZV1NIZ0tu?=
 =?utf-8?B?QnYxbTNxaWREL0dWeFcrTnpkbTZ4YXBCbWY3bzV0UWplMEZEcGJxU1NwRXlr?=
 =?utf-8?B?VVhRTVlnV3RIWEljY2tuR3ZBeVdqUUVMekFTYVN3Z3AzeEc5RFB5UDJwbVpG?=
 =?utf-8?B?Mm84MjkyMUx1dmVjUElONEljcUtyZ3hCbFlWZ3A0aDZCTGZ6ZnBWd1paQ0Ns?=
 =?utf-8?B?S2lVWnJRSjNtNWtJRDR4ZEpGSFJmNm4ydGdRU1V1T09ObFhPb2JZaEpaTkhM?=
 =?utf-8?B?T3krSVVuWExLNlVzTlpCNGpXRjZXN0pBS0h3N1lDUkxKTGRvMis2RFozMXhQ?=
 =?utf-8?B?NUFTQlhWMjRFU2RYeFpqajg2Njh1b2hudUNQeGo2dTM1VEVwZFFpT0pLQjQw?=
 =?utf-8?B?SGs5Mko3Z1dUQ1U5OElkRS9NMzdBWk4yRWxSQzFHekhDQUk0Zk5QaE4wNjcz?=
 =?utf-8?B?THljcXFlZjMxZFN3S2E4aEw3bWVJaU5McHRkK3VxRFFVUFVGQWVLZE9Fb0N6?=
 =?utf-8?B?ZFlsSThHcFQzZHltVno4RmkzVk1jaFhMMzMydFZuckFSck9xRXY3b2NUM1hN?=
 =?utf-8?B?TFplWFdYa3NCM1BNL1hWVjR3K211TjFiOWsyQUtRU2VlcTE4b1RTaSszWGpT?=
 =?utf-8?B?SlBzTU5FSDE4TVM4Y0h6U3FHOVcrTjBCbktsc0tNTVFRSWlxczR1dlp0b243?=
 =?utf-8?B?RENzenhMc2NkM0M2UWRBci94WkptU3Z1NGtRdEVPZWxFNWlYWnBPNENRaE9D?=
 =?utf-8?B?QmZ4V3Fkb2FCbXFjeVBQTUV0cjV1TkNlT1JvVzNJaDY5blhqWUVEelhhT0kr?=
 =?utf-8?B?eXhNM3huNjl1TTlDR2NINjVyaUtzMUt1TWExRlFMM3JmTVdPeEYzcHhRTElB?=
 =?utf-8?B?amtDZ2huS0NRNEFTMVM4UklBUWg0UlZTS2c4TE0xcG1teW5vZXFWU1lFLzhM?=
 =?utf-8?B?c2trQ3B0VmlZQjUrRzRhN25pc24xU0NvNm0xNGFxTmVhd1VqODQ3dEZ1N25N?=
 =?utf-8?B?NUlhOUMyd2ZlMUJtbjAzbTlRaDBmSHR5cEVKT0lqdklnYmM5MXprQVZhMHJR?=
 =?utf-8?B?VzQ1ZlZweGNkOWNmTzV5M1ozYTJnYzFkWS83YitoQ1d0aVk3cnkvallHSm55?=
 =?utf-8?B?bzJleVpWTEVwaHB6L1FBWWVycFBVZmpDTGFxTHR5TkJOQnZKU25vWGRuaDk3?=
 =?utf-8?B?MUJQUGZlZUpueis1QThubUF3WmNqWkxHbk9BYWJhdzBDUzZ2cWhjcEJJL0J3?=
 =?utf-8?B?UmlyMC9kcHZpdnRVbXZ3RWt0TDdhdnBjTmxUWDJlQnJleGFnMFZxaExmKzl1?=
 =?utf-8?Q?HShJPBafQAYIZVuY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <390A0286B4C06A4EB62BEE6E8B0785B4@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: NE+EJprt6+w4ZhwjxOb62PcULBurYVERzCyhZ/t13lhv3fPdJ7Rdd6v9y0ARt77hXWj/R34OUK9gWIzHtTo2nN1vRzG2Zd/ssQTZ7Us4D+j66ADTQP7kdNPWJOAYNhFWupXTfXc2gLqbSB0urwI18KM8jWBgL1m9YXMFvW7Ku9Nm1vKzGMXI0T7NfMx0bH5KjjWsmnDa4DrEUgqdX4Wz1HyxCGeUFn/8hCNxDNdN1R5882N+mD2JFxqWzVwbvr/i91DIBS2wJL9O5kA7xyrJvrHbf/PLbI7dCRhQmcQwxFq/8yppO19oauJBZ+LPhB9A36Mij8wPXROci5BG8j3lsg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40e85486-9624-4c9e-478b-08df5a7376de
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 06:20:07.1368
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LyPAYE8lYX7Mbh0KTyfMNyGFqot+00ox0tQF24j5xUhll/8FZGTBkcZpwgz0fvrzrDXXkZnisBqiP54eZFumIfSAXusAXNWbpmhxjxPSiH0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6903
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjU2ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCA1IHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hd
IHRodW5kZXJib2x0OiB0Yl9uaGlfcG1fb3BzIG5vaXJxIGNhbGxiYWNrcyBpbnZlcnQgQUNQSQ0K
PiBwbGF0Zm9ybQ0KPiDCoCBQTSBvcmRlcmluZw0KPiAtIFtIaWdoXSB0aHVuZGVyYm9sdDogbmhp
X2lzcigpIGNhdXNlcyBpbnRlcnJ1cHQgc3Rvcm0gb24NCj4gwqAgbGV2ZWwtdHJpZ2dlcmVkIHBs
YXRmb3JtIElSUXMNCj4gLSBbTWVkaXVtXSB0aHVuZGVyYm9sdDogbmhpX3BsYXRmb3JtX2RvX3Jl
bW92ZSgpIGxlYWtzIHdha2V1cF9zb3VyY2UNCj4gb24NCj4gwqAgdGVhcmRvd24NCj4gLSBbTWVk
aXVtXSB0aHVuZGVyYm9sdDogcG1fcnVudGltZV9wdXRfbm9pZGxlKCkgYmVmb3JlDQo+IMKgIHBt
X3J1bnRpbWVfZGlzYWJsZSgpIHJhY2VzIGRydmRhdGENCj4gLSBbTG93XSB0aHVuZGVyYm9sdDog
bmhpX3BsYXRmb3JtX2RyaXZlciBhc3NpZ25zIC5kcml2ZXIucG0gd2l0aG91dA0KPiDCoCBwbV9w
dHIoKQ0KPiAtLQ0KPiANCj4gY29tbWl0IGI0NDJjNWViZmVlOGJhYjMzOGM2M2RmMzZkNGViOTA0
MWU1NGY2OTQNCj4gQXV0aG9yOiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1bkBtZWRpYXRlay5j
b20+DQo+IA0KPiB0aHVuZGVyYm9sdDogQWRkIHBsYXRmb3JtIE5ISSBkcml2ZXINCj4gDQo+IFRo
aXMgY29tbWl0IGFkZHMgYSBwbGF0Zm9ybSBkcml2ZXIgZm9yIEFDUEktZW51bWVyYXRlZA0KPiBU
aHVuZGVyYm9sdC9VU0I0DQo+IE5ISSBjb250cm9sbGVycyBtYXRjaGluZyBBQ1BJMDAxNSwgaW5j
bHVkaW5nIG9wdGlvbmFsIGRlZGljYXRlZCB3YWtlDQo+IElSUQ0KPiBzdXBwb3J0Lg0KPiANCj4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9wbGF0Zm9ybS5jDQo+ID4gYi9kcml2
ZXJzL3RodW5kZXJib2x0L3BsYXRmb3JtLmMNCj4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0KPiA+
IGluZGV4IDAwMDAwMDAwMDAwMDAuLmNlM2JiNjU1NDNjMTENCj4gPiAtLS0gL2Rldi9udWxsDQo+
ID4gKysrIGIvZHJpdmVycy90aHVuZGVyYm9sdC9wbGF0Zm9ybS5jDQo+ID4gQEAgLTAsMCArMSwx
NTUgQEANCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gKwlyZXQgPSBwbGF0Zm9ybV9nZXRfaXJxKHBk
ZXYsIDApOw0KPiA+ICsJaWYgKHJldCA8IDApDQo+ID4gKwkJcmV0dXJuIHJldDsNCj4gPiArDQo+
ID4gKwluaGktPmlycSA9IHJldDsNCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4gQ2FuIHRoaXMg
Y2F1c2UgYW4gaW50ZXJydXB0IHN0b3JtIG9uIGxldmVsLXRyaWdnZXJlZCBwbGF0Zm9ybSBJUlFz
Pw0KPiANCj4gdGJfbmhpX3Byb2JlKCkgcmVxdWVzdHMgbmhpLT5pcnEgdmlhIGRldm1fcmVxdWVz
dF9pcnEoKSB3aXRoDQo+IG5oaV9pc3IoKSwNCj4gd2hpY2ggb25seSBjYWxscyBzY2hlZHVsZV93
b3JrKCZuaGktPmludGVycnVwdF93b3JrKSBhbmQgcmV0dXJucw0KPiBJUlFfSEFORExFRCB3aXRo
b3V0IG1hc2tpbmcgb3IgYWNrbm93bGVkZ2luZyB0aGUgaW50ZXJydXB0Lg0KPiBSRUdfUklOR19O
T1RJRllfQkFTRSBpcyBvbmx5IHJlYWQgbGF0ZXIgaW4gbmhpX2ludGVycnVwdF93b3JrKCkuDQo+
IA0KPiBQcmV2aW91c2x5IG5oaS0+aXJxIGNhbWUgZnJvbSBQQ0kgTVNJIChlZGdlLXRyaWdnZXJl
ZCksIHdoZXJlYXMgd2lyZWQNCj4gcGxhdGZvcm0gSVJRcyBvbiBBQ1BJIFNvQ3MgYXJlIGNvbW1v
bmx5IGxldmVsLXRyaWdnZXJlZC7CoCBXaGVuIGENCj4gbGV2ZWwtdHJpZ2dlcmVkIGludGVycnVw
dCBmaXJlcywgcmV0dXJuaW5nIElSUV9IQU5ETEVEIHdpdGggdGhlIGxpbmUNCj4gc3RpbGwgYXNz
ZXJ0ZWQgY2F1c2VzIHRoZSBjb250cm9sbGVyIHRvIHJlLWRlbGl2ZXIgdGhlIElSUQ0KPiBpbW1l
ZGlhdGVseSwNCj4gc3RhcnZpbmcgbmhpX2ludGVycnVwdF93b3JrKCkgYW5kIGxpdmVsb2NraW5n
IHRoZSBDUFUuwqAgTWFza2luZyBvcg0KPiBhY2tub3dsZWRnaW5nIHRoZSBpbnRlcnJ1cHQgaW4g
aGFyZGlycSBjb250ZXh0LCBvciB1c2luZw0KPiBkZXZtX3JlcXVlc3RfdGhyZWFkZWRfaXJxKCkg
d2l0aCBJUlFGX09ORVNIT1QsIHdvdWxkIGF2b2lkIHRoaXMuDQpXaWxsIHRyeSB0byBmaXggaXQu
DQoNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gK3N0YXRpYyB2b2lkIG5oaV9wbGF0Zm9ybV9kb19y
ZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldiwNCj4gPiBib29sIHJlc2V0KQ0KPiA+
ICt7DQo+ID4gKwlzdHJ1Y3QgdGIgKnRiID0gcGxhdGZvcm1fZ2V0X2RydmRhdGEocGRldik7DQo+
ID4gKwlzdHJ1Y3QgZGV2aWNlICpkZXYgPSAmcGRldi0+ZGV2Ow0KPiA+ICsJc3RydWN0IHRiX25o
aSAqbmhpID0gdGItPm5oaTsNCj4gPiArCXN0cnVjdCB0Yl9uaGlfcGxhdGZvcm0gKm5oaV9wbGF0
ID0gbmhpX3RvX3BsYXRmb3JtKG5oaSk7DQo+ID4gKw0KPiA+ICsJdGJfbmhpX3JlbW92ZShuaGks
IHJlc2V0KTsNCj4gPiArDQo+ID4gKwlpZiAobmhpX3BsYXQtPndha2VfaXJxKQ0KPiA+ICsJCWRl
dl9wbV9jbGVhcl93YWtlX2lycShkZXYpOw0KPiA+ICsNCj4gPiArCWRldmljZV9zZXRfd2FrZXVw
X2NhcGFibGUoZGV2LCBmYWxzZSk7DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gRG9lcyB0
aGlzIGxlYWsgdGhlIHdha2V1cF9zb3VyY2UgcmVnaXN0ZXJlZCBieSB0Yl9uaGlfcHJvYmUoKT8N
Cj4gDQo+IHRiX25oaV9wcm9iZSgpIGNhbGxzIGRldmljZV93YWtldXBfZW5hYmxlKGRldiksIHdo
aWNoIGFsbG9jYXRlcyBhbmQNCj4gcmVnaXN0ZXJzIGRldi0+cG93ZXIud2FrZXVwIChhbG9uZyB3
aXRoIGl0cyBjaGlsZCB3YWtldXBOIHN5c2ZzDQo+IGRldmljZSksDQo+IHdoaWxlIHRiX25oaV9y
ZW1vdmUoKSBkb2VzIG5vdCBjYWxsIGRldmljZV93YWtldXBfZGlzYWJsZShkZXYpLg0KPiBkZXZp
Y2Vfc2V0X3dha2V1cF9jYXBhYmxlKGRldiwgZmFsc2UpIGNsZWFycyBkZXYtPnBvd2VyLmNhbl93
YWtldXANCj4gd2l0aG91dCBkZXRhY2hpbmcgZGV2LT5wb3dlci53YWtldXAuDQo+IA0KPiBCZWNh
dXNlIGRldmljZV93YWtldXBfZGlzYWJsZSgpIHJldHVybnMgZWFybHkgd2hlbiAhZGV2LQ0KPiA+
cG93ZXIuY2FuX3dha2V1cCwNCj4gZXZlbiBkZXZpY2VfcG1fcmVtb3ZlKCkgY2Fubm90IGZyZWUg
dGhlIHdha2V1cF9zb3VyY2UgbGF0ZXIsIGFuZCBhDQo+IHN1YnNlcXVlbnQgcmUtcHJvYmUgZmFp
bHMgaW4gZGV2aWNlX3dha2V1cF9lbmFibGUoKSB3aXRoIC1FRVhJU1QuDQo+IENhbGxpbmcgZGV2
aWNlX2luaXRfd2FrZXVwKGRldiwgZmFsc2UpIGluc3RlYWQgYXZvaWRzIHRoZSBsZWFrLg0KQUNL
DQo+IA0KPiA+ICsJcG1fcnVudGltZV9wdXRfbm9pZGxlKGRldik7DQo+ID4gKwlwbV9ydW50aW1l
X2Rpc2FibGUoZGV2KTsNCj4gPiArCXBtX3J1bnRpbWVfc2V0X3N1c3BlbmRlZChkZXYpOw0KPiA+
ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIGNhbGxpbmcgcG1fcnVudGltZV9w
dXRfbm9pZGxlKCkgYmVmb3JlIHBtX3J1bnRpbWVfZGlzYWJsZSgpIHJhY2UNCj4gd2l0aA0KPiBu
aGlfcnVudGltZV9zdXNwZW5kKCkgYW5kIGNhdXNlIGEgdXNlLWFmdGVyLWZyZWUgb24gdGI/DQo+
IA0KPiBDUFUwwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIENQVTENCj4gbmhpX3BsYXRmb3JtX2RvX3JlbW92ZSgpDQo+IMKgIHRiX25oaV9yZW1v
dmUoKQ0KPiDCoMKgwqAgdGJfZG9tYWluX3JlbW92ZSh0YikNCj4gwqDCoMKgIC4uLg0KPiDCoMKg
wqAga2ZyZWUodGIpDQo+IMKgIHBtX3J1bnRpbWVfcHV0X25vaWRsZShkZXYpDQo+IMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHBt
X3N1c3BlbmRfdGltZXJfZm4oKQ0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgbmhpX3J1bnRpbWVfc3VzcGVuZChkZXYp
DQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgdGIgPSBkZXZfZ2V0X2RydmRhdGEoZGV2KQ0KPiDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIHRiLT5uaGnCoCA8LS0gdXNlLWFmdGVyLWZyZWUNCj4gwqAgcG1fcnVudGltZV9kaXNhYmxl
KGRldikNCj4gDQo+IHRiX25oaV9yZW1vdmUoKSB3YWl0cyBmb3IgdGJfZG9tYWluX3JlbGVhc2Uo
KSB0byBmcmVlIHRiLCBidXQNCj4gZGV2LT5kcml2ZXJfZGF0YSBzdGlsbCBwb2ludHMgdG8gaXQg
dW50aWwgZGV2aWNlX3VuYmluZF9jbGVhbnVwKCkuDQo+IERyb3BwaW5nIHVzYWdlX2NvdW50IHRv
IHplcm8gd2hpbGUgcnVudGltZSBQTSBpcyBzdGlsbCBlbmFibGVkIGxldHMNCj4gYW4NCj4gYXJt
ZWQgYXV0b3N1c3BlbmQgdGltZXIgKG9yIGEgc3RhdGVsZXNzIFVTQjMgY29uc3VtZXIgZGV2aWNl
IGxpbmspDQo+IGludm9rZSBuaGlfcnVudGltZV9zdXNwZW5kKCkgb24gZnJlZWQgbWVtb3J5Lg0K
PiANCj4gVGhlIHNhbWUgb3JkZXJpbmcgaW4gbmhpX3BsYXRmb3JtX3Byb2JlKCkgdW5kZXIgd2Fr
ZV9pcnFfZXJyIGNhbg0KPiB0cmlnZ2VyDQo+IGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIGlu
IG5oaV9ydW50aW1lX3N1c3BlbmQoKSB3aGlsZQ0KPiBkZXZfZ2V0X2RydmRhdGEoZGV2KSBpcyBO
VUxMLsKgIENhbGxpbmcgcG1fcnVudGltZV9kaXNhYmxlKGRldikgYmVmb3JlDQo+IHBtX3J1bnRp
bWVfcHV0X25vaWRsZShkZXYpIGNsb3NlcyBib3RoIHdpbmRvd3MuDQpBQ0sNCj4gDQo+IFsgLi4u
IF0NCj4gDQo+ID4gK3N0YXRpYyBzdHJ1Y3QgcGxhdGZvcm1fZHJpdmVyIG5oaV9wbGF0Zm9ybV9k
cml2ZXIgPSB7DQo+ID4gKwkucHJvYmUgPSBuaGlfcGxhdGZvcm1fcHJvYmUsDQo+ID4gKwkucmVt
b3ZlID0gbmhpX3BsYXRmb3JtX3JlbW92ZSwNCj4gPiArCS5zaHV0ZG93biA9IG5oaV9wbGF0Zm9y
bV9zaHV0ZG93biwNCj4gPiArCS5kcml2ZXIgPSB7DQo+ID4gKwkJLm5hbWUgPSAidGh1bmRlcmJv
bHQiLA0KPiA+ICsJCS5hY3BpX21hdGNoX3RhYmxlID0NCj4gPiBBQ1BJX1BUUihuaGlfcGxhdGZv
cm1fYWNwaV9tYXRjaCksDQo+ID4gKwkJLnBtID0gJnRiX25oaV9wbV9vcHMsDQo+ID4gKwl9LA0K
PiA+ICt9Ow0KPiANCj4gW1NldmVyaXR5OiBIaWdoXQ0KPiBEb2VzIHVzaW5nIHRiX25oaV9wbV9v
cHMgaW52ZXJ0IHRoZSBwb3dlci1zdGF0ZSBvcmRlcmluZyB1bmRlcg0KPiBhY3BpX2dlbmVyYWxf
cG1fZG9tYWluPw0KPiANCj4gV2hlbiBwbGF0Zm9ybV9wcm9iZSgpIGJpbmRzIGFuIEFDUEkgcGxh
dGZvcm0gZGV2aWNlLA0KPiBkZXZfcG1fZG9tYWluX2F0dGFjaCgpIGF0dGFjaGVzIGFjcGlfZ2Vu
ZXJhbF9wbV9kb21haW4uwqAgVW5saWtlIFBDSQ0KPiBQTSwNCj4gYWNwaV9nZW5lcmFsX3BtX2Rv
bWFpbiB0cmFuc2l0aW9ucyB0aGUgZGV2aWNlIHRvIGxvdyBwb3dlciBpbg0KPiBhY3BpX3N1YnN5
c19zdXNwZW5kX2xhdGUoKSAoYW5kIGFjcGlfc3Vic3lzX3Bvd2Vyb2ZmX2xhdGUoKSksIGJlZm9y
ZQ0KPiB0Yl9uaGlfcG1fb3BzLnN1c3BlbmRfbm9pcnEgKG5oaV9zdXNwZW5kX25vaXJxKCkpIHJ1
bnMuDQo+IA0KPiBPbiByZXN1bWUsIGFjcGlfc3Vic3lzX3Jlc3VtZV9ub2lycSgpIHJ1bnMgbmhp
X3Jlc3VtZV9ub2lycSgpIHdoaWxlDQo+IHRoZQ0KPiBkZXZpY2UgaXMgc3RpbGwgcG93ZXJlZCBv
ZmYsIGFuZCBiZWNhdXNlIHRiX25oaV9wbV9vcHMucmVzdW1lX2Vhcmx5DQo+IGlzDQo+IE5VTEws
IGFjcGlfc3Vic3lzX3Jlc3VtZV9lYXJseSgpIHBvc3Rwb25lcyBhY3BpX2Rldl9yZXN1bWUoKSB1
bnRpbA0KPiBhY3BpX3N1YnN5c19yZXN1bWUoKSAod2l0aCB0aGUgc2FtZSBpbnZlcnNpb24gaW4g
aGliZXJuYXRpb24NCj4gcmVzdG9yZV9ub2lycSB2cyBhY3BpX3N1YnN5c19yZXN0b3JlX2Vhcmx5
KCkpLg0KPiANCj4gT24gU29DcyB3aG9zZSBBQ1BJIHBvd2VyIHN0YXRlcyBnYXRlIHRoZSBOSEkg
Y2xvY2tzIG9yIHBvd2VyIGRvbWFpbiwNCj4gbmhpX3N1c3BlbmRfbm9pcnEoKSBhbmQgbmhpX3Jl
c3VtZV9ub2lycSgpIHdpbGwgcGVyZm9ybSBNTUlPIHJlZ2lzdGVyDQo+IGFjY2Vzc2VzIGFuZCBj
b250cm9sLWNoYW5uZWwgRE1BIHdoaWxlIHRoZSBjb250cm9sbGVyIGlzIHBvd2VyZWQgb2ZmLA0K
PiBjYXVzaW5nIE1NSU8gdGltZW91dHMsIGZhaWxlZCB0dW5uZWwgcmVjb3ZlcnksIG9yIGJ1cyBm
YXVsdHMgYW5kDQo+IGhhbmdzLg0KV2lsbCBkb3VibGUgY2hlY2sgaXQuDQo+IA0KPiBbU2V2ZXJp
dHk6IExvd10NCj4gVGhpcyBpc24ndCBhIGJ1ZywgYnV0IC5wbSBzaG91bGQgYmUgd3JhcHBlZCB3
aXRoDQo+IHBtX3B0cigmdGJfbmhpX3BtX29wcykNCj4gc28gdGhlIFBNIG9wcyBwb2ludGVyIGV2
YWx1YXRlcyB0byBOVUxMIGFuZCBjYW4gYmUgZGlzY2FyZGVkIHdoZW4NCj4gQ09ORklHX1BNIGlz
IGRpc2FibGVkLg0KQUNLDQoNClRoYW5rcw0KPiANCg0K
