Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796713393;
	b=ZafchmJLfyrJ1pPIOk3q9ZdxxNHi890TInba3zqEp8cYJDkvG4pnmktQ9DnclY9FZmbo
	 +deHwBpsEtqYwi6aIbz8s+6b0DFKB+bGICueKj54vzAVZW/gLyW7Cr2LAY9qOOAMlbuuP
	 Yq53kyMDAg0+BtiFWUGTMCa5HWz0XPVeooDNsCWzrt0Y+5nsk476NnDRswIX/W34Ml4Wu
	 HW8X5e65mgKilL5g0YS36K9jvirvfGvSmdAEbHrnFYL5uJJfOGfcoKK+cImyWV2tWA3+I
	 hpXn0weYfn1KwIchWskAlEHUXy8jk/A7tZKnZgTcsj4MELMPmzZl9K97HPjsCzNE6nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713393;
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
	bh=XCDyCiRDQ6UUJzEORJwmIhqAVQamErqZ7jBSCcYAw9I=;
	b=ueZuw4WVbhvLQMsKnQ0hzCV1y704K+HDWDd2JDMCkU8rYEOhmNOr8hhOofoUP+3zf0KV
	 MperVj3cuypgPkxEq916IAHu8mIpvVRdyMuJTd0sk9Qkz64Ex0w0fRMDEzvF+kV8sFIL/
	 30RHPBFOUhdrpRjX2blnUsdw/cnUF36XgL8rP0lqxnCoSkVwy7OjZ46GyRNIidf/7fas/
	 OxgdQtuDFOz6sjSb0PzO+YYk8PkZ66uXjNxlzU9pOskxqfr6oR4rU4pdIOV0YBvXsAECV
	 BAzwRCwiHLlwWWyVNG5LibQ9Tr1vES8hiOfacHgUdJ/ycWsMFcDYJj6GxS+mr1FxvGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mW6etOCm;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="jx2W2/dv";
	arc=fail smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FB2606A33A
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FB2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mW6etOCm;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=jx2W2/dv
X-UUID: 694ab166f2d511f1a7aecdb2598be72c-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=XCDyCiRDQ6UUJzEORJwmIhqAVQamErqZ7jBSCcYAw9I=;
	b=mW6etOCm2O3REFF9oq+tN8yQC7rT90pfuWyurLqz+FNLvqRzoTKZl3XKeBnTJjR74GMTwj+6Upc/wF+4CODvOXvRIvohP6efezoaSWmazS6BoVwBqWNecwzK1iwuaPW9UPMo+lovVxUPmRveWmpOcUWunZFTabqHyL/Ad63FgMw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:cbf37d01-775f-4bfa-8335-84bc0b5533ac,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b5a29a1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 694ab166f2d511f1a7aecdb2598be72c-20261208
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1823953083; Tue, 08 Dec 2026 15:03:03 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:03:02 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 15:03:02 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gZPwD1RX+rFAVavDGKkHj/p+kAeDMgtHwEn9M0+SDEhC+6LtYL08HaMaEtd9pV33pppK45A0pReAj4sE7/nwg31fA2X2i/gTj+BDW/Zt+ffJHo6WkmmUR7JhvwxGGqIIYXpI0WbzPAB+K7+5am6Xr/e3+/ZG8EtTQpuvuTnXtqLNLAfBDThnPztC5kMvnuuOqDr8Y/d5i+71PkgV7lt6QBguZp+gkVF2YfvvVi9ki0Qqf0p3wlP72Dofia30P1vq4XEovgZukdwPCmrylWWuaFZT/5ws2nYxjCQqKiqfzPGfXWdjhtnpjlcZGTT4mvauLHRGRjQyfsNjGqw/PoPz+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XCDyCiRDQ6UUJzEORJwmIhqAVQamErqZ7jBSCcYAw9I=;
 b=stLXeO0i+5nbhnEMinAhFVrUNGYnqk7sv9gHHXyTJtU9Kz4/R/Idz4Pci9t0qGbp9ojaqlrZ9Rkh55FIui0cEL0soqYt02AykfZulbOkhm5y0PvQUXhZX7Nrx4hBVc8qWcse/Hv3y1aaXaMBYbm9FTP3JV/rUeuCVjpe9JLYGH58Z2vJxjvcNFL2hJgyd9MTkNIStC5wPyAzw/6HaVRWpsl53FttMh+jUohOoejRACo5HKQ4bcyY6hsaUZiQVysFfz8rx2QMhiYcFDkrIGzqD3ISpVft5eCTqE32ZmCyhw7zlr7bAI/N2LZ57AvFGeszcYTMQc+AIC6qBBHVsJxvTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XCDyCiRDQ6UUJzEORJwmIhqAVQamErqZ7jBSCcYAw9I=;
 b=jx2W2/dvMJL6JR8PlW548IfybLDR73J3HWTcTLn3MK2ig4/gpDbJGfJglSAfwb6SzI/vbZwMCO4sl6TBV18xDeAXM5Xps4Rp7U3Nd0J5h1b+P94GChGPFs5ikbx6/jP13jnKMGoG7p6YfGFxicrL/mDv60BJvrORTYrDRxFFXm4=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TY2PPF080DB0AC1.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 07:02:59 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:02:59 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Topic: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Index: AQHdhJNlM+GMwJEeoEiZisdkcyPCPLdOIoyAgASYewA=
Date: Tue, 8 Dec 2026 07:02:59 +0000
Message-ID: <c52a7ea785d44b7c12efcf2a4c9a86b0f5107146.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251307@kernel.org>
In-Reply-To: <sashiko-outbox-251307@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TY2PPF080DB0AC1:EE_
x-ms-publictraffictype: Email
client-request-id: b5a4dbf5-4904-4622-8f52-8ca907b0782c
request-id: 3a588d9a-b2a3-4dfe-bbd1-08df54f94b03
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: g3Jh5jlzQXnuZuQdG/w754HGlnj+c4jjzwiAWEVXOL/W1ypEy0F5821B/W4LuPNXY6M8x5fSz2tiDF4SyYyfq1b3C3q6s6w49/CYOzdhXg6f8L3to6fH+wmW/nSCxsHxkoBS9yZoDVLHpHoDQtlU2ZQ931ptjymBR3a7+CBCVARmTKoleK6WI/pBTCgOCVginn+eH03gR3yTqiuUXV/vX9qkt2qfOrjG6Ok4thg19TaDKw7tNtqQ/byvZYQj801slkND8BkTTW3FiAny7Ty6piiAjArCRlDSuHj+u2ytx/2DG8elzwpmYr7s1nPZFMTEAK3oasGpD5a7weyRyEtmPjAFeQcD+FOPu37CO8JEuFZKKqAo50dggsoQazrJUP/qWpNirpLcdRWTBuha7O3dustFlje0zqbDUnArTGWQGGcR9YcgyRbqcktRkGkZz5Nwjxby1Q+x7vGGbp5k+jCtI6PW6o11sBkNWmzPWpmHE2OxXjx5czC8RB9QwtzA3/HcjCKlVgF0I+zllt8bFuxeMxb5D6sNjBM9Aaz+tK14GOchfxMZ73F+b5oG5tJgJJa8AGFtbB3IX831UBf9231j8qQszw31vLjP8khqHjkolkMSUSqIZyUmtBDcVqMCx5valKEXxpCkSzi5BCaWFSnG2dUfxG5SRuTxbfsxKw2y3g0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UmNnRWdxbG1OQ0hqemJDRkZZUlI5ZVYrQUxnNWRoRXhPSU85S3BKTUJQVEtt?=
 =?utf-8?B?VmRxT0JSMzVPTENFYzJIMy9RNEtFZGN4eGFBRGtyc2RMR25maFArZG40cjA3?=
 =?utf-8?B?U0s0MXRCaWNTVlNqYVZJMHJnL0ZhR05VeTFyMkFNQmVXVElqTGxZYlFpOHIz?=
 =?utf-8?B?cFZ6SS9hV2M5TEd3eERFWCtOcG1LSVRhdDdFYU55SjY4aTBHN0FXWGc3QXB2?=
 =?utf-8?B?Q2Q4RnI5U3FzU01rMDE1NUZzaGxKOHAweDdiRTZBSWpmTm1NOVVQcDZwZHlq?=
 =?utf-8?B?ekVKSGxMMVZzdC9pR3dHclNYVmMyVU4ydExjNExIN1pFUzhBQTdpb05CalJC?=
 =?utf-8?B?SXFqUUF0T1hIMkhKc2Y3L2pSLzR2WFE2bzV6czZRRG5pZStlUGdSMnlBTXBt?=
 =?utf-8?B?aUdrM2JHSmRlM0tPeUdKblorWHhkbW5sMlJEVlRQemFLdWJYZTBScGZyam4v?=
 =?utf-8?B?SFh1eTg5Qlh4YkJIV3llVGtuUGtBelV4MXdzWUR3K3ZlTzk0ZW1BcVJFY0xW?=
 =?utf-8?B?REg2MVh0L1daanZSLzRSMHdTTDhiTEVLTTRmQ3hCUHR1VTR6RkcrcDNVWVJ3?=
 =?utf-8?B?ZUh4MkFwa1NML2EyRndPZ21DbGhKbDN2U3FONVh3MDM3L0ZOYjNKUG9qaGFY?=
 =?utf-8?B?Wms0S25IQ1hGY2pMeHJLRGxNbWhxbUdndHkyQ05JMXVRRk9Ldm1BS0FpeUV3?=
 =?utf-8?B?ekszWG1zS2FWOThDTkNvTENVVzhqQTFmeXRkcjczMmg2bklsc2Excy94SXFl?=
 =?utf-8?B?Ri9ka1F6SW5Ga3F1SVE3TDhOL1ljdUVDNk82bGlRaEtibU1CY0NmbjRHRmdk?=
 =?utf-8?B?RE5xWEE4SnVid0ZTQXFVbllrNzBLU3lodGh1Y2pvcmJCT3lPRG8rTlNGQWNL?=
 =?utf-8?B?b21PdTlmak9CMWpSSDZWSlVNbkdjS0lCWFArRTBEaG96SWJCbGp0SUltOUU1?=
 =?utf-8?B?ZzRGRGVQdVRmN3EvWWRWRmRRTVdlZ3dlVERyYlhyUkhKNHpOYWJ6dlJXcFlG?=
 =?utf-8?B?TElEQkE5OE9VcDl6SUlFam4wUXM1c3NvQ2JqbU5Lc091WERQbTVGQkJVNm44?=
 =?utf-8?B?MklZdFFBWENGZStjL1VrRTFPVmViZC9pSEk0dGdkd3ZVNDd4NWRtaDYzRXIz?=
 =?utf-8?B?aVhqY1M4TFNPSzlha2pGZndadzdTcU5ycEgvRzJBMEU4Q2VYQjNGSElyVngw?=
 =?utf-8?B?UFp0TjJtdXJEeEpYaWxaUEpwbzJIdDd5TTlyUVN4Y0d6MGtPZzdEOVg2Qncx?=
 =?utf-8?B?aDNiZEQwdVcrNXp6MmhBNlFOVUhQVURIejlETExGdyt0TG5vdncrN2UrRjlI?=
 =?utf-8?B?c3BvVWl0dmJyWnR6RFVGZ3dmZk4vT01RZE5iRnh4UXo2c05JcStrbHdyekxp?=
 =?utf-8?B?Q2pEaXhsUnp5MEg1dFFJRGJMU0hWM2pVSG83OWppUkFIWUNKN2NDaHcyWEdU?=
 =?utf-8?B?VEdSWFdzbk1QTXdvakNMc2hNd2V1bzV6Yko2Nnp3MHZWTWlFVlJLVTlkTzh5?=
 =?utf-8?B?K3VBcW9KeFhidUhHbXM5UjJMRjF5SlRaazZxTktEMjM0NkdBd3N6ODlLNnlP?=
 =?utf-8?B?dXRMVE1XeDFra21tT01UWHFvdWJ5S1c2TmhERzc2Q2Rqb0EwaXZiTGtJSzBh?=
 =?utf-8?B?dkpRNHRleGp5dHpic3hadVl2M2VkU0ZiTUgrbmxEYytPRDBNcTdxcmV5TEE5?=
 =?utf-8?B?dW5HQStGZjM1SnZwTjVTdnB0ZlNQQ0hBa0pVNlZYVWI0QlVHWCt1aTJaekR6?=
 =?utf-8?B?cldCZi9pZ3pRcVlrbWVibFArcjFldURoYlFEYkxFZ1ZKZXAxUFdwM09Fandy?=
 =?utf-8?B?c0J2c2xpSkpzaXNoQ3pVbGp1TjIyQTVyRHZZM2VKRVE2MzBabEZMSkxKSHFN?=
 =?utf-8?B?RmxXV3g5dHBXWkFkMk9vYnIvSFZTN0xMMkdxRlgwMXdmZ2MvOXYrQ2FwLzZp?=
 =?utf-8?B?OG5TbEt0VXd6NGVYTDZRd1h6MVQ5a3owaG5kdGxtc25nNzFZdDFZU1FLUVJu?=
 =?utf-8?B?ek1pcW02aG1sbWpJdklsSDdOZ3VoL0doeUdjUnRWemFDdTRnL0Fna3NqQy84?=
 =?utf-8?B?ZDZmdys0V3BLci95MnU4Zkhma0tKNUJhVWxFcFhHTHdzbDBPSUYzU0IrZ1Qw?=
 =?utf-8?B?aWQ5bm1xZ2FaSnFiVi95SzAzOG9rd1FOSXh6SW9zcEZZdHhVREJndjBlSFZM?=
 =?utf-8?B?VW85NFYxNG9sdzIwT256NFRrSXBUcEsyZWh0cVAvQUdxMVp2R1JDZmY5V3Fx?=
 =?utf-8?B?QUI5WjUxRlMxeklZT1VoTG03WitTS2w0NS8xRDlocTBhQVZ1UFJYb2N5dzNV?=
 =?utf-8?B?Z3RtbjBpWkdKZGpSMjFkd2NKMVZYU3hkK2FaenF5QzM3ekQ3cUVRK3NWRmtn?=
 =?utf-8?Q?YrMYqdekDHGRHsYA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5D0E95BC814121468C51D1C9BA7B6954@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: G+hDzVJrKwKVZPoT5E2vjVUocos4eb1XOoRzMGajvo6OgfU0/F5KRyUR63r3HoR+hWvkJ/1qQZ+f7YS3syzYZ88Z46EDrSBzP6/yxA1yudf3harRkd40aJ+rcGJKymGS8HP6auRIJgY4jXPJACjRX46CNyYkVxhwZcWs597nxuUeS9/VDVf+T75fkmfODh4noCH0y1CUFT/R7WZPmUalgF0V+FLHc9wSoBZ+dJaq/bOG3L/7PFW6oJzT5H7Cmq8QoE+M4qaU2aZB5YiDaa7SlzOLSs7u0hDe9mN8XzSYexCjIwRSiMnA89ToScr2JTciUgEgucyYukpKMFPjR2IlBg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a588d9a-b2a3-4dfe-bbd1-08df54f94b03
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:02:59.0828
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sfiANJ3/khFREG4+Ghh/yFEk1RnaIoJzp+IZ/Hp1UjcNmHZSEYvdkDmFakGludK55tS5kxzLSo1Oztp9TjKWtHnl+tpbWjBVHtIdXKUsyW0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF080DB0AC1
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjUxICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTWVkaXVt
XSB0aHVuZGVyYm9sdDogdGJfbmhpX3Byb2JlKCkgY2FsbHMgbmhpLT5vcHMtPnNodXRkb3duKCkg
b24NCj4gSVJRDQo+IMKgIHJlcXVlc3QgZmFpbHVyZQ0KPiAtLQ0KPiANCj4gY29tbWl0IGI0MjMz
NjYyYTliMzllZjliN2E3MGRmNDc4ZjQ1MzQxYjliZDRlYjANCj4gQXV0aG9yOiBDaHVuZmVuZyBZ
dW4gPGNodW5mZW5nLnl1bkBtZWRpYXRlay5jb20+DQo+IA0KPiB0aHVuZGVyYm9sdDogSW50ZXJu
YWxpemUgbm9uLU1TSS1YIGludGVycnVwdCByZXF1ZXN0IGFuZCB3b3JrIGluIE5ISQ0KPiBjb3Jl
DQo+IA0KPiBUaGlzIGNvbW1pdCBtb3ZlcyBub24tTVNJLVggaW50ZXJydXB0IHJlcXVlc3QsIElT
UiwgYW5kIHdvcmsgaGFuZGxpbmcNCj4gZnJvbQ0KPiB0aGUgUENJIGJhY2tlbmQgaW50byB0aGUg
TkhJIGNvcmUsIGRyb3BzIHRoZSAuaW5pdF9pbnRlcnJ1cHRzDQo+IGNhbGxiYWNrIGZyb20NCj4g
c3RydWN0IHRiX25oaV9vcHMsIGFuZCBzdG9yZXMgdGhlIG5vbi1NU0ktWCBJUlEgbnVtYmVyIGlu
IHN0cnVjdA0KPiB0Yl9uaGkuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3RodW5kZXJi
b2x0L25oaS5jIGIvZHJpdmVycy90aHVuZGVyYm9sdC9uaGkuYw0KPiA+IGluZGV4IDBlMjFlN2I5
NzM3MWUuLjQxYTZlYzAzYzRlNzQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy90aHVuZGVyYm9s
dC9uaGkuYw0KPiA+ICsrKyBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvbmhpLmMNCj4gDQo+IFsgLi4u
IF0NCj4gDQo+ID4gQEAgLTEzMzQsMTQgKzEzNDAsMjEgQEAgaW50IHRiX25oaV9wcm9iZShzdHJ1
Y3QgdGJfbmhpICpuaGkpDQo+ID4gwqANCj4gPiDCoAlzcGluX2xvY2tfaW5pdCgmbmhpLT5sb2Nr
KTsNCj4gPiDCoA0KPiA+ICsJSU5JVF9XT1JLKCZuaGktPmludGVycnVwdF93b3JrLCBuaGlfaW50
ZXJydXB0X3dvcmspOw0KPiA+ICsNCj4gPiDCoAluaGlfcmVzZXQobmhpKTsNCj4gPiDCoA0KPiA+
IMKgCS8qIEluIGNhc2Ugc29tZW9uZSBsZWZ0IHRoZW0gb24uICovDQo+ID4gwqAJbmhpX2Rpc2Fi
bGVfaW50ZXJydXB0cyhuaGkpOw0KPiA+IMKgDQo+ID4gLQlyZXMgPSBuaGktPm9wcy0+aW5pdF9p
bnRlcnJ1cHRzKG5oaSk7DQo+ID4gLQlpZiAocmVzKQ0KPiA+IC0JCXJldHVybiBkZXZfZXJyX3By
b2JlKGRldiwgcmVzLCAiY2Fubm90IGVuYWJsZQ0KPiA+IGludGVycnVwdHMsIGFib3J0aW5nXG4i
KTsNCj4gPiArCWlmIChuaGktPmlycSA+IDApIHsNCj4gPiArCQlyZXMgPSBkZXZtX3JlcXVlc3Rf
aXJxKGRldiwgbmhpLT5pcnEsIG5oaV9pc3IsDQo+ID4gSVJRRl9OT19TVVNQRU5ELA0KPiA+ICsJ
CQkJwqDCoMKgwqDCoMKgIGRldl9uYW1lKGRldiksIG5oaSk7DQo+ID4gKwkJaWYgKHJlcykgew0K
PiA+ICsJCQluaGktPmlycSA9IDA7DQo+ID4gKwkJCWdvdG8gZXJyOw0KPiA+ICsJCX0NCj4gPiAr
CX0NCj4gPiDCoA0KPiA+IMKgCWlmIChuaGktPm9wcy0+aW5pdCkgew0KPiA+IMKgCQlyZXMgPSBu
aGktPm9wcy0+aW5pdChuaGkpOw0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IERvZXMganVt
cGluZyB0byBlcnIgaGVyZSBpbnZva2UgbmhpLT5vcHMtPnNodXRkb3duKCkgYmVmb3JlDQo+IG5o
aS0+b3BzLT5pbml0KCkgaGFzIHJ1bj8NCj4gDQo+IFRoZSBlcnIgbGFiZWwgY2FsbHMgbmhpX3No
dXRkb3duKCksIHdoaWNoIHVuY29uZGl0aW9uYWxseSBpbnZva2VzDQo+IG5oaS0+b3BzLT5zaHV0
ZG93bigpLsKgIE9uIEljZSBMYWtlIGFuZCBuZXdlciBjb250cm9sbGVycw0KPiAoaWNsX25oaV9v
cHMpLA0KPiBpY2xfbmhpX3NodXRkb3duKCkgY2xlYXJzIFZTX0NBUF8yMl9GT1JDRV9QT1dFUiBl
dmVuIHRob3VnaCAuaW5pdA0KPiBuZXZlcg0KPiByYW4sIGJyZWFraW5nIHRoZSAuaW5pdC8uc2h1
dGRvd24gcGFpcmluZyBmb3IgTkhJIGJhY2tlbmRzLg0KPiANCj4gU2luY2UgaW50ZXJydXB0cyBh
cmUgYWxyZWFkeSBkaXNhYmxlZCBhbmQgbm8gcmluZ3Mgb3IgYmFja2VuZCBzdGF0ZQ0KPiBleGlz
dA0KPiB5ZXQsIHJldHVybmluZyB0aGUgZXJyb3IgZGlyZWN0bHkgYXZvaWRzIGNhbGxpbmcgbmhp
X3NodXRkb3duKCkuDQpHb29kIGNhdGNoLCB3aWxsIGZpeCBpdC4NCg0KVGhhbmtzDQo+IA0KDQo=
