Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797069275;
	b=GvwaFdCD3PzkSJSuECqrPgekdYE62zWS++nj+1ZCr4xBod2nrjSVfVn8H5F9ymihXYAV
	 FH5elX/iBOR1BOYd6qAeKM8UKeRqGvmz4No2pNQdUNGrgxSWQx/LmKIs33WEuxoUgL4km
	 JbiVaHynV7XeVLydxRP5T35W4ZdgQbVMC0qSY4I/Y549R7sf0ahHXhcqNnCtmHPNa9kJL
	 2bVH84rmXYxqeLDgdkzQ9mNhoiZS9/jxAR4volWdR7t54ltz5IDf8FdJd1Cj9QDNRibAx
	 UszUA+SmlI4gaO8ei3/Oncec1o7XuyepQswNXwSLyEH9vT1MZVLJIO+Qj1nfLZL2dxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069275;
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
	bh=kd+e+1U73RViMY70dNfbTPekfi+hewjOKFiHLWVgK4M=;
	b=uNzet6P1cC18E0xO9ubAO9MCEtXL+5oNjL4dAz6fWGX3Hu8xtwLVZEPPNfwaiar/5OAt
	 57ZpPiLCSD1MqPNc6bDy/1/XaemlPBbetBL97DbndO+F6QoevHWr6w7WWmD5d+EGzIX64
	 nh6jXLhPld3smn46C44z7a/w/zX6XucI0ESUx5/j5xtknj1YMTvLo7i0k5t/1s9NlF27E
	 DcWUcJpAJ9kj4+jwZImGxwZEmsO3UN/zxF+vIREGeIIQprYqBFT8vDJ1UHv2gKKrjNZG0
	 bNXH/Ku4x8o/iVJngPPfPO6Yfz21S0V6iNY+m0K6oR46fz8yuHc4FRFf25PJwvN9Tow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=kRkUmCSY;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=n8W7Ua+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71739606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71739606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=kRkUmCSY;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=n8W7Ua+U
X-UUID: 02a11df2f61211f1b9cf3d4034dccee2-20261212
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=kd+e+1U73RViMY70dNfbTPekfi+hewjOKFiHLWVgK4M=;
	b=kRkUmCSY6oFydsoV+Nxpf51V9wfiCifKqmxbWLJtONuPFmNFzxOUCrnng/Gtco6ECnxQc3dWnR5h4ztxZ1aQE1tItQDZUgTYgcw2pZv7z0odBktv8OrSqLBtUptDYbrwjUJ6+IGueK2vDy475ExnZJ2dmjBdLnGRBctHYMGcq58=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9f5f3cda-c603-4f4d-8a6e-f9cb8342e3d5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:3887b5cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|160|836|865|888|89
	8,TC:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 02a11df2f61211f1b9cf3d4034dccee2-20261212
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1526723062; Sat, 12 Dec 2026 17:54:23 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 12 Dec 2026 17:54:22 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sat, 12 Dec 2026 17:54:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WTwaqa5f9Enu3fj/dwdlDId3BIgpzWjU810BmA6lQ23Ym/qhB1hAW7l80VWaiKCuqE1YRj13I4kPaHkLd3iD59JTex5Ki5n2zBbu6DeP5/Crfu+qWub8ikqFNDt1CuB+uSdUbV5cduDcOYgcrZZ2E8K5qq4unrhBlpVz0Xkw4QKhtuvXmWoGkWHjcxD0U2eO1bC65Cu+zbLMl1e2KoUsR6MIg0fqj/JazKeUeuxFtkggggJwF91wT3iJCDi7Q+D8M1eR+6A4l06js4iFtEfxF2FKe3/yMesF5p5CFfirN+XJ/DLuje8MKxX+wko5e9wy6YMHeUgBbHBgIj+H8sQ6iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kd+e+1U73RViMY70dNfbTPekfi+hewjOKFiHLWVgK4M=;
 b=DZW0Wd4ljlQPovs8fKHKLR/NyuMX3CvH4ML9G4ey1aWqOUWt301/UwKsGa8W/RrpBTw7/O8qWd4/Hl6m7hw0CUEwQ/l3M/NzE9W+uTBiDCyzlPdZ2YVXpksVmBvbeRXYpuvweKPjUWVOK8+hO9+YEbd0zl6PwXJnVF6DZtdL0yjR4gmQYArPRxcrCziNk+YKqIj3swt7kzkJXYQGikjpWmGmxBk+5YK7mXbvrep+NOV474LTPkYm61V6Cq1WfH/zrfrbh6DZbbmkYCGI7uSq0EjJ+yOT8L5To/nrn8lDlbrvDIWFcoPZVyOjN7ouzANIx1T5npz/WJcwmFyvR+rfTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kd+e+1U73RViMY70dNfbTPekfi+hewjOKFiHLWVgK4M=;
 b=n8W7Ua+Ue0QsVqdtHUxC3UKdg6r2QsjEwCZmIdshW0DYURrDSt7dDgbAqKLQ7QjMAvinfcuiT3iglSsyKiExhP57QOhd20hMBMspJXC6pNX+4hfnyo8vuNlgX8F8TZwiZkFl8jAyQzqFOsMtPb5LZuZ3h1iGDEItSInKkUSgrnk=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SEZPR03MB6617.apcprd03.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 09:54:17 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 09:54:17 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Thread-Topic: [PATCH v4 09/14] thunderbolt: Make PCIe NHI support opt-in
Thread-Index: AQHdhJNnrS9lFEkYhECghNVXb+FR67dOJF2AgAsP7oA=
Date: Sat, 12 Dec 2026 09:54:17 +0000
Message-ID: <c96b9395d49c1bbd9039b5ea6b5906f48c9dfdfc.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-10-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251330@kernel.org>
In-Reply-To: <sashiko-outbox-251330@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SEZPR03MB6617:EE_
x-ms-publictraffictype: Email
client-request-id: 427d0a5d-b1b2-481c-ae0e-eb0004cd2f4b
request-id: 0851b729-d2ff-45c0-b241-08df5835e2ef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261102130727099003|261028144727099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: b2o+/X/O3Ho9jg6/kNVnc3ZDkn+MS9D0BnyxG0+AqgomRU//+9vVFSfmFjZAuoGgjNyBs4TTQ90BlHypTSlBETjo7oDcdUlzPapAYF3BRiQqJlo8UQJYLubxx+qBypW50NmZ5wV2MjtGjptM/6sy2ps8FcWVTEMG23b5shEorD4C6THd2JDoTeLs4YlZ4YHxZVxRLvZthsJE0H58H7HA0LkRlhG7fTlC5iLJquDLVTFtbmy3Lg3ZvNR80+uRsAC+Y+rDe2Nzu+0VdjvlYti272k4PGXG8Pk6KG0SECOwhMk2q3il2KPVNIaXcqvKWMCJ2d7kNKCebOYmxJCLSyPJ7TV5X/ydeZIeM6SQ1LM102o6Ynt22xXjrj4xT7ikqzvbC9LdwppbxpRsbtS2KFmBHiQ5MGJ55caNDD7LU+KH5o3zi1PzVxU/w9jOq3eLtdUr7DIU2Ee2OAI/CH1CR8yLfOmVTvfnwAjKvquJBnAcuacUeSut3jED9HaXWBO5+d01Mz5XdcMretcwvthTnqBd6jZgGuDeeAtFqslxe3c472w7v6cqtV00Seq7nu62t7hLN920WqsbpDI22Bt3j2gnS5C9UyujiO4vNi8JgGJ/jevbglLFZQpJmeJSyjsud1bIPdNWsBcFW5CtYo5i2Wsw2CMLlerMJ7U5/rvYlCS4ltA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261102130727099003)(261028144727099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SmgzQWFNYURCcWJNWHUyVEpQTzlhVTRYRnc4eU9RUEJPeWNPZmdka0V4cDlC?=
 =?utf-8?B?V1pZQytNUUpTbW83Ri9qRnRLNS9YZUhHdXdzNFU1RzJ2YW1jTE5JbFd0VUZl?=
 =?utf-8?B?dXljMWhOdXZuUXJORTZTVlh2M1owWVkrRmRiNVlTOTRRNHdGWlVoMkZUQ2Yx?=
 =?utf-8?B?VDVlSUxOMGNpcUJIempDaVBLTDIwUXFjZjNHRkxxNnEvVEViU29iSGd4a1hm?=
 =?utf-8?B?L0wwbm85aU9EdlRDOCt5dTZnaUxlM0dINlRnQm1aaVFuOG1ibE5HbG8xR2R2?=
 =?utf-8?B?aGgzQis5RlJxQWNlZm5IWWlrZDNhdm5vNitRNFFQengvdnJwWHlqdzVmcmVa?=
 =?utf-8?B?MitKcHNVRnV4MlUyU1VCUnphTllEU25SVTlRTm4vZVZLblFocDI0Nzh3ZWND?=
 =?utf-8?B?SFVabEFpNHRGb3FaM0JjZVR0QjZEMGJZV29LR1VYelFNWEJLODU5ekxRMzg2?=
 =?utf-8?B?dGxWVjBHeC9XSk5jS1JVNTQrQTg2M3krbmQ4bGRrVEM5Q1RheTNxZmhQblhr?=
 =?utf-8?B?cFQxN0dSVE1IclZUOThmdDdVSWNTTVpFcE9sOXFLbUdzcmFyVE93cXpZUzRT?=
 =?utf-8?B?UTl5d0tUNC9vbnNoK1FpTDhYVUhwL0VqazZyMGEvQXdXZEpnWVgxcFNwaVlL?=
 =?utf-8?B?V2pTY2E5Y0R6MEJpaWxGbUtNQXc1UEg4QVFxSjlvRUxmWVU0a2lIVVJtT0tx?=
 =?utf-8?B?SmFoNnR5NDZnVjVMditCNE5UcnJ2SzlDRGhKQ3BLaG9RVFA1NlF6QkJVVlhV?=
 =?utf-8?B?cy9rb3lLNUZVTEZVbFlTQWlzbkp4a0lLMFdQMEFaUWg1VHp3WUlSczdyUnpP?=
 =?utf-8?B?dWtia1REVXJCb01GUkJBK2IzenJyVTBzUi9LMFdUK1F4Z2tqY2JZMDRSTmZU?=
 =?utf-8?B?RDUrL0lWK2NnNDNYTTFVR0pJRHBUanM2OGdaQUZ0QTFQaHlXSXluSVcxaERS?=
 =?utf-8?B?ejhlZGxZcUIrNjU4aUJBQ2J1ZVZMajZySHlldkFWOTlreGxvMXQyMVJSSFV6?=
 =?utf-8?B?RFRRM0hhT0x0WGFoUlRzZDVtZTdZTWpuYXI3M2l5elBJQlFrb3lOZzV1K3Ns?=
 =?utf-8?B?YVVoVFExZ0d4eE5VQ0x6Rk04dTNweXQ5N2J3azVBZm00YzBmMWFqRCt2SUZn?=
 =?utf-8?B?cHBPeEZkRUp5TklySGEzMGEwWldVaklUTDFNUWdqZEtUWnBjcndYZSthUndm?=
 =?utf-8?B?ZEZhMlltUjdGQXNoK2srOGl3c1U5TEpIWkZiZ2ZTMXNhc3g5QytUSW5jYkxL?=
 =?utf-8?B?clRhQWdNUVR2WGpScnpab2hVQUVSZjZkVzl3WnA0bFJVOXRwdDIyNkZXUCtS?=
 =?utf-8?B?VUE0elNhYytFTmlUdzZJcml6THM0WUdiQVBJYklLV3M5SDAxZEhQVVdTV2pj?=
 =?utf-8?B?bi8wSGZ6YUdUQzQ1Q3dhRXpBakUrSllXeWx6K05vZjAzNTBldmNZZlFISHhD?=
 =?utf-8?B?TW9FUWEvQmU3S1crOTg0d09pc2hyN2MxWDEzU29oUTZxdUE4WkNGSjhVMnBD?=
 =?utf-8?B?ejB6Y2I5eThOcER6bUI3YWMvM0VnRkhHK3h4WlNBc3FJWTNiMWZjdzVjeWE3?=
 =?utf-8?B?Sm9jc1oyR0Ixa1FQTHlsQytSU0cxSGtjRzc2aCsrWFd4RlVSMW41eE5UNlFG?=
 =?utf-8?B?K0pFVjZQOUwyTWpZMk5rZ0FDMnpodVRJWEpYbXpmV3gybE5YQk5hYjlZWjVE?=
 =?utf-8?B?USt3VXFVRFRHbFJCWVd0SFE4Yi80T1NuUU16dHlyOTRGWG5UUXI3Y0VYTjJs?=
 =?utf-8?B?TXJRUlhueFpPMk5GcGZLRWE3RWl1czdnYSs3M1dqVldkNFdDNnpLWmhQVElI?=
 =?utf-8?B?RWt3eHlGTHBSSjlrb0IxY0hpSlV1SUxra3NFdkZHcExlNTJ6NFV0MloxYjk3?=
 =?utf-8?B?QUVRTlRiRVZseWRsbEpQN0RvY2g1SDlJN3J3YitZVUFFVTFDS21DN0NuV0JN?=
 =?utf-8?B?Z1dxOXBEVDRxS0tCS3VLb1NiNHVqODU1cDVzVHc1SnV2TGdLcGJDWHZhU1NZ?=
 =?utf-8?B?OE9EcWpoVUJsc3Z4enZhQm1hYVN2WFhvcmh1R043cTNIeFB0aWU1MzlweFZK?=
 =?utf-8?B?N3lGMzErTXA4WFpIcFd5OFVwQW13eXNaQ2VndjREaWtGdHM2RGwxclYxMHRG?=
 =?utf-8?B?b1lORUpGc3BKU3paSVhWc3VJbGxQSys5RG1kTFhUMURjdUloVVBjbGRzNHp1?=
 =?utf-8?B?OFpqMElVZ1JsbzA3alVGczNIWXlkOHNkamkvQUdxMFhaNnUyenVmZkhWZGFK?=
 =?utf-8?B?ZmxvTGhweDNNdytUYzBXSXVWd0d0dXkrU2Rja0wyY0NEcUV6SWUvSmllWFls?=
 =?utf-8?B?R2ZLTnd2QSs1S1M2b2dyblpYblhudDJPbWtNWjc3bWNBdU0xeWF6cjRDeUhm?=
 =?utf-8?Q?f/+ELilCDgJPHxg0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9931E45143AC894093349540D777C71B@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: Lpu5RTotlXYYfcZCY1GMKpDC+n79Zhj1IH62LhgPjLfEOD8UjI4On6xClyP7tJ8ceOoHq+Xm9dFYtpGMgcjGAHoFh+9RkSWHFQAe2pALa6HSRcy2ha1bxk/ezWaFMv45fBvH3RJPI8TZSk6/7/CHeQcEZAc64NmWORsNyOGk2NW5y/fg1/+QKgNTwnhnhHBTRHNQXTUMWD5Lz/btpn6EPVt5SSGfI+V2VdrtuDeZAQ3Ac7Z7tldHQgI2bU1obhGLPNYvVU6A+Yb4BJtem6oYwBNfBFB9xsN26EOgf0RVPZyeIKo1vmlUmfsoAjSyg2z/x3iOLmhXEZwkA/1UycffSA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0851b729-d2ff-45c0-b241-08df5835e2ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 09:54:17.3147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ur8ll3cL+ntSYPsKYOPpnA7TM0Bp8qTfVogu38THVVse0ZUCqLz0LcagN4PMei9pqPqdJbNH11U39/ADpQjW0IiLZua5G+c0/cAkcjb+YjE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB6617
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjU4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAzIHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hd
IHRodW5kZXJib2x0OiBtb3ZpbmcgUENJIElEcyB0byB0aHVuZGVyYm9sdF9wY2kgYnJlYWtzDQo+
IGJsYWNrbGlzdA0KPiDCoCBhbmQgaW5pdHJhbWZzDQo+IC0gW01lZGl1bV0gdGh1bmRlcmJvbHQ6
IG1vdmluZyBpY20ubyB0byB0aHVuZGVyYm9sdF9wY2kgcmVuYW1lcw0KPiDCoCBzdGFydF9pY20g
cGFyYW1ldGVyDQo+IC0gW0xvd10gdGh1bmRlcmJvbHQ6IG1pc3NpbmcgbGludXgvZXhwb3J0Lmgg
aW4gZm91ciBmaWxlcyBhZGRpbmcNCj4gwqAgRVhQT1JUX1NZTUJPTF9HUEwoKQ0KPiAtLQ0KPiAN
Cj4gY29tbWl0IGUwMjZiYjA5Mjg1NWEzN2JjMWZlZDU4MjgzYWJkNTEyM2ZhMTVlNTANCj4gQXV0
aG9yOiBLb25yYWQgRHliY2lvIDxrb25yYWQuZHliY2lvQG9zcy5xdWFsY29tbS5jb20+DQo+IA0K
PiB0aHVuZGVyYm9sdDogTWFrZSBQQ0llIE5ISSBzdXBwb3J0IG9wdC1pbg0KPiANCj4gVGhpcyBj
b21taXQgZGVjb3VwbGVzIHRoZSBQQ0llIE5ISSBhbmQgSUNNIGRyaXZlcnMgZnJvbSB0aGUNCj4g
VGh1bmRlcmJvbHQvVVNCNA0KPiBjb3JlIG1vZHVsZSBpbnRvIGEgc2VwYXJhdGUgdGh1bmRlcmJv
bHRfcGNpIG1vZHVsZSB1bmRlcg0KPiBDT05GSUdfVVNCNF9QQ0ksDQo+IGFuZCBleHBvcnRzIHRo
ZSBjb3JlIHN5bWJvbHMgbmVlZGVkIGJ5IHNlcGFyYXRlIGhvc3QgY29udHJvbGxlcg0KPiBkcml2
ZXJzLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9NYWtlZmlsZQ0K
PiA+IGIvZHJpdmVycy90aHVuZGVyYm9sdC9NYWtlZmlsZQ0KPiA+IGluZGV4IGJlYjA1NGMzMTI2
YjEuLmE1NjNiZjJiMDM0NTUgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy90aHVuZGVyYm9sdC9N
YWtlZmlsZQ0KPiA+ICsrKyBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvTWFrZWZpbGUNCj4gPiBAQCAt
MSwxMCArMSwxMyBAQA0KPiA+IMKgIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMC1v
bmx5DQo+ID4gwqBjY2ZsYWdzLXkgOj0gLUkkKHNyYykNCj4gPiDCoG9iai0ke0NPTkZJR19VU0I0
fSA6PSB0aHVuZGVyYm9sdC5vDQo+ID4gLXRodW5kZXJib2x0LW9ianMgOj0gbmhpLm8gY3RsLm8g
dGIubyBzd2l0Y2gubyBjYXAubyBwY2kubyBwYXRoLm8NCj4gPiB0dW5uZWwubyBlZXByb20ubw0K
PiA+IC10aHVuZGVyYm9sdC1vYmpzICs9IGRvbWFpbi5vIGRtYV9wb3J0Lm8gaWNtLm8gcHJvcGVy
dHkubyB4ZG9tYWluLm8NCj4gPiBsYy5vIHRtdS5vIHVzYjQubw0KPiA+ICt0aHVuZGVyYm9sdC1v
YmpzIDo9IG5oaS5vIGN0bC5vIHRiLm8gc3dpdGNoLm8gY2FwLm8gcGF0aC5vDQo+ID4gdHVubmVs
Lm8gZWVwcm9tLm8NCj4gPiArdGh1bmRlcmJvbHQtb2JqcyArPSBkb21haW4ubyBkbWFfcG9ydC5v
IHByb3BlcnR5Lm8geGRvbWFpbi5vIGxjLm8NCj4gPiB0bXUubyB1c2I0Lm8NCj4gPiDCoHRodW5k
ZXJib2x0LW9ianMgKz0gdXNiNF9wb3J0Lm8gbnZtLm8gcmV0aW1lci5vIHF1aXJrcy5vIGNseC5v
DQo+ID4gwqANCj4gPiArb2JqLSR7Q09ORklHX1VTQjRfUENJfSArPSB0aHVuZGVyYm9sdF9wY2ku
bw0KPiA+ICt0aHVuZGVyYm9sdF9wY2kteSA6PSBwY2kubyBpY20ubw0KPiA+ICsNCj4gPiDCoHRo
dW5kZXJib2x0LSR7Q09ORklHX0FDUEl9ICs9IGFjcGkubw0KPiA+IMKgdGh1bmRlcmJvbHQtJChD
T05GSUdfREVCVUdfRlMpICs9IGRlYnVnZnMubw0KPiA+IMKgdGh1bmRlcmJvbHQtJChDT05GSUdf
VVNCNF9DT05GSUdGUykgKz0gY29uZmlnZnMubw0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
IERvZXMgbW92aW5nIGljbS5vIGludG8gdGh1bmRlcmJvbHRfcGNpIHJlbmFtZSB0aGUgZXhpc3Rp
bmcgc3RhcnRfaWNtDQo+IG1vZHVsZQ0KPiBwYXJhbWV0ZXI/DQo+IA0KPiBpY20uYyBkZWZpbmVz
IG1vZHVsZV9wYXJhbShzdGFydF9pY20sIGJvb2wsIDA0NDQpLCBwcmV2aW91c2x5IGV4cG9zZWQN
Cj4gYXMNCj4gdGh1bmRlcmJvbHQuc3RhcnRfaWNtLsKgIFdpdGggdGhlIG5ldyBtb2R1bGUgbmFt
ZSwNCj4gdGh1bmRlcmJvbHQuc3RhcnRfaWNtPTENCj4gb24gdGhlIGtlcm5lbCBjb21tYW5kIGxp
bmUgaXMgc2lsZW50bHkgaWdub3JlZCwgYW5kICJvcHRpb25zDQo+IHRodW5kZXJib2x0DQo+IHN0
YXJ0X2ljbT0xIiBpbiAvZXRjL21vZHByb2JlLmQvIGNhdXNlcyBtb2Rwcm9iZSB0aHVuZGVyYm9s
dCB0byBmYWlsLg0Kd2lsbCBmaXggaXQNCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGh1
bmRlcmJvbHQvY3RsLmMgYi9kcml2ZXJzL3RodW5kZXJib2x0L2N0bC5jDQo+ID4gaW5kZXggOTY1
OTg4YjE4NjA4Zi4uOTY3MTdhMGE5NGIxMyAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3RodW5k
ZXJib2x0L2N0bC5jDQo+ID4gKysrIGIvZHJpdmVycy90aHVuZGVyYm9sdC9jdGwuYw0KPiA+IEBA
IC05LDcgKzksNiBAQA0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L2NyYzMyLmg+DQo+ID4gwqAjaW5j
bHVkZSA8bGludXgvZGVsYXkuaD4NCj4gPiDCoCNpbmNsdWRlIDxsaW51eC9zbGFiLmg+DQo+ID4g
LSNpbmNsdWRlIDxsaW51eC9wY2kuaD4NCj4gPiDCoCNpbmNsdWRlIDxsaW51eC9kbWFwb29sLmg+
DQo+ID4gwqAjaW5jbHVkZSA8bGludXgvd29ya3F1ZXVlLmg+DQo+ID4gwqANCj4gPiBAQCAtOTYs
NiArOTUsNyBAQCBzdHJ1Y3QgdGJfY2ZnX3JlcXVlc3QgKnRiX2NmZ19yZXF1ZXN0X2FsbG9jKHZv
aWQpDQo+ID4gwqANCj4gPiDCoAlyZXR1cm4gcmVxOw0KPiA+IMKgfQ0KPiA+ICtFWFBPUlRfU1lN
Qk9MX0dQTCh0Yl9jZmdfcmVxdWVzdF9hbGxvYyk7DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4g
U2hvdWxkIHRoaXMgZmlsZSBpbmNsdWRlIDxsaW51eC9leHBvcnQuaD4gZm9yIEVYUE9SVF9TWU1C
T0xfR1BMKCk/DQo+IA0KPiBjdGwuYywgZG9tYWluLmMsIHN3aXRjaC5jLCBhbmQgdHVubmVsLmMg
YWxsIG5ld2x5IGFkZA0KPiBFWFBPUlRfU1lNQk9MX0dQTCgpDQo+IHdpdGhvdXQgZGlyZWN0bHkg
aW5jbHVkaW5nIDxsaW51eC9leHBvcnQuaD4sIHdoaWNoIHRyaWdnZXJzIFc9MiBidWlsZA0KPiB3
YXJuaW5ncyBmcm9tIHNjcmlwdHMvbWlzYy1jaGVjay4NCkFDSw0KPiANCj4gWyAuLi4gXQ0KPiAN
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9wY2kuYyBiL2RyaXZlcnMvdGh1
bmRlcmJvbHQvcGNpLmMNCj4gPiBpbmRleCBhN2M5MjA4M2Y4MjBiLi44NTBjMzAxYmM4N2NiIDEw
MDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvcGNpLmMNCj4gPiArKysgYi9kcml2
ZXJzL3RodW5kZXJib2x0L3BjaS5jDQo+ID4gQEAgLTY5MCw3ICs2OTAsNyBAQCBzdGF0aWMgc3Ry
dWN0IHBjaV9kZXZpY2VfaWQgbmhpX2lkc1tdID0gew0KPiA+IMKgfTsNCj4gPiDCoA0KPiA+IMKg
TU9EVUxFX0RFVklDRV9UQUJMRShwY2ksIG5oaV9pZHMpOw0KPiA+IC1NT0RVTEVfREVTQ1JJUFRJ
T04oIlRodW5kZXJib2x0L1VTQjQgY29yZSBkcml2ZXIiKTsNCj4gPiArTU9EVUxFX0RFU0NSSVBU
SU9OKCJQQ0llLWF0dGFjaGVkIFRodW5kZXJib2x0L1VTQjQgaG9zdCBpbnRlcmZhY2UNCj4gPiBk
cml2ZXIiKTsNCj4gPiDCoE1PRFVMRV9MSUNFTlNFKCJHUEwiKTsNCj4gDQo+IFtTZXZlcml0eTog
SGlnaF0NCj4gRG9lcyBtb3ZpbmcgTU9EVUxFX0RFVklDRV9UQUJMRShwY2ksIG5oaV9pZHMpIHRv
IHRodW5kZXJib2x0X3BjaQ0KPiBicmVhaw0KPiBleGlzdGluZyBtb2R1bGUgYmxhY2tsaXN0cyBh
bmQgaW5pdHJhbWZzIGNvbmZpZ3VyYXRpb25zPw0KPiANCj4ga21vZCBibGFja2xpc3QgcnVsZXMg
b25seSBzdXBwcmVzcyBtb2RhbGlhcyBtYXRjaGluZyBmb3IgdGhlIG5hbWVkDQo+IG1vZHVsZSwN
Cj4gbm90IGxvYWRpbmcgaXQgYXMgYSBzeW1ib2wgZGVwZW5kZW5jeS7CoCBPbiBzeXN0ZW1zIHdp
dGggImJsYWNrbGlzdA0KPiB0aHVuZGVyYm9sdCIgaW4gL2V0Yy9tb2Rwcm9iZS5kLyAoZm9yIERN
QSBhdHRhY2sgbWl0aWdhdGlvbiksIHVkZXYNCj4gd2lsbCBub3cNCj4gbWF0Y2ggUENJZSBOSEkg
ZGV2aWNlcyBhZ2FpbnN0IHRodW5kZXJib2x0X3BjaSBhbmQgbG9hZCBib3RoIG1vZHVsZXMNCj4g
YW55d2F5Lg0KPiANCj4gSW4gYWRkaXRpb24sIGluaXRyYW1mcyBzZXR1cHMgb3Igc2NyaXB0cyB0
aGF0IGV4cGxpY2l0bHkgaW5jbHVkZSBvcg0KPiBtb2Rwcm9iZQ0KPiB0aHVuZGVyYm9sdCB3aWxs
IG5vIGxvbmdlciBwdWxsIGluIHRodW5kZXJib2x0X3BjaSwgbGVhdmluZyBQQ0llDQo+IGNvbnRy
b2xsZXJzDQo+IHVuYm91bmQuwqAgS2VlcGluZyB0aGUgUENJZSBkcml2ZXIgbmFtZWQgdGh1bmRl
cmJvbHQgYW5kIG5hbWluZyB0aGUNCj4gZXh0cmFjdGVkDQo+IGNvcmUgbW9kdWxlIHRodW5kZXJi
b2x0X2NvcmUgd291bGQgcHJlc2VydmUgZXhpc3RpbmcgY29uZmlndXJhdGlvbnMuDQp3aWxsIGZp
eCBpdA0KDQpUaGFua3MNCj4gDQoNCg==
