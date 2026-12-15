Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343490;
	b=sH2gvGYb0tL/jPCgtYEKxqkXorVMGsWlSAFtBCDhrpjRcQBdmZQTXPbuQZyhkXXwN407
	 Sml6sS7D8oSWE5dCFnp2y84hfQ53Kz2CUgrbADIIbP5kEkLNHgukPoxIasKkUB8jZXQfN
	 ID+jOpsYAL05MIvo3bhkX+2nP/LOWvRITK7WYh0TM171QZd2xxGnRpYntqvmB3BEICidr
	 x1UgE0ANVqXCuHmPZHRtPmRwfdlU9bTYiniS3/YlTRlEBXB0zeHeOjPU/SXljK+PaF+/I
	 2+G9dC87u/gsxw/XGPPoutDLwzgffiSFBVtFqP2VKQjeD/O0mQ5tuAjCWLAr7jeOy5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343490;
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
	bh=NT1F4SAtnYqsoXwkfSiSvyEEpxdfFAm9nAb5WHBV+UE=;
	b=Q16uODiepxFLkTge4erDtU+WAaKn/VN4tFUGKJ0ycJJULB/Q6Ar5c+MCQlPhgx1+O3y4
	 cmo/cM8Rota3cWaGM7jaqeuXmKE0RJRRwOJAqhYdtfW6rH6m0wG4roAWHSXC0O8QbkhpQ
	 OB5FWFfZbtOyW4EGdMRpUWnhDib0Ie/RUOtxg181B6YIavLJPEnA7zrAk38X8RCzZ4+v+
	 /bYo5G3SZ22YoSyhVhshHkIoTb0sPEimf2/uLB7J5f115kn9mpSod22VH0boTox+WDT1c
	 GRlhA9NZQN2/jNl2tufs4IWTvfLDOrSeEv+Pd+kU88b+dvayyxhfodgty/raSG2xbkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=Ii02ZIvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.17
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010017.outbound.protection.outlook.com [52.103.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92384606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92384606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=Ii02ZIvG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TGYU20oYPZc6/L00ltgfGrLkJu45/rz1ztJS2z0fMvjIp9c4Yz7rbfT6H8PRrqN1JyaplYXcuVnwaE4EgTciJha1zKnKoklcY2MrJ9oe16h3WT8RPu0HL7EkxsSXNpKPewRbcBS5CK/x3UkpQlSbMqltkoY6QxZHpjBRMvHOBVynXvry8WRQtPgJ1Xt6YeuvJ+xX3r+ukXIrMaHRJhP8Nq4hc44euNEZecz915Kdt0uuAZQzUEnwlnUJoTeSS0rC4Umw6sv9AFMaQYEFP00u1TgGCkbZEFSM6nea30VyL+t5FdXauN9Xqrdk1sJMu9Z2vXxy/kxFkhbA9/dE4gWrIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NT1F4SAtnYqsoXwkfSiSvyEEpxdfFAm9nAb5WHBV+UE=;
 b=Lm/jvlg7rPBeSA1nuHSFS9/ZhW9F/Jv5YBb+mV3QfACBGdaZodMlbQg6DIUpdvfJiyJD6fK57rJ+bf+aZ5NaStTIR5dN5toNWwMBLH1j7pw4YSruT0/1QpXqUTQTlK8C7K5O/XoZKiuNQ2+lcL2pEZ/+NCMtBpyPXg24HhskGrD/4AO8GXi7Qwf+P1TyDZZlg2FwBsgITC+cVOZU2HFgjKrFt/bsCUlModbYtMUeUW5ukaRgvk1bk8AokEsXakeNeC7uJHYipYWGRs3Vmr49MIrs2SARDnYuS8/5c+WuJXdU3XCE8AXHlR6ix8eI9KLWf4JQV/Eu2FWw4EULXVBcrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NT1F4SAtnYqsoXwkfSiSvyEEpxdfFAm9nAb5WHBV+UE=;
 b=Ii02ZIvGcmxVKf91z48WgQ55pR1xsOoP61vJ6Oh9yN/zwrzDKrBE5OajgMncBubIJ6SonCAGLi+FmAtSE3leYsDutNdDPswaxPKZPIxIq/CJrno4B8WvoAtDmXYgDbJ7zYNCNQJwVmK7W+wj/coOfP2IPCdKq3lYwe1174QhxaocL1WF2nvgXDmZRZ5CkGc+1o3kvHXd18NMaAIItAbi0y4Ff4UXolyGHZ0FSMvazcdBUVJWXpwTS6tzzRyydkQjnSu82c58uw1F06rFRdxlw4rcdHuLbzWbInZVwVMvGhJnB4AUFllWJlMQDWO0oEDYLCiZTYk6bGzORtLjODDesg==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TY3PR01MB11799.jpnprd01.prod.outlook.com
 (2603:1096:400:3dd::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:04:46 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 14:04:46 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "kartikey406@gmail.com" <kartikey406@gmail.com>
CC: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Thread-Topic: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Thread-Index: AQHdjJ09rerjqRaRHEyo4Nme66YAcQ==
Date: Tue, 15 Dec 2026 14:04:46 +0000
Message-ID: <20261215140443.34675-1-tkdkei@outlook.jp>
References: <20261215050653.14315-1-kartikey406@gmail.com>
In-Reply-To: <20261215050653.14315-1-kartikey406@gmail.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TY3PR01MB11799:EE_
x-ms-office365-filtering-correlation-id: 1309412a-8a8b-4413-21a5-08df5ab4602c
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|25031999004|8062599012|38102599003|31061999003|12121999013|8060799015|15080799012|4140399003|25010399006|51005399006|55001999006|24021099003|26104999009|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?WXZNWjc3WXhSamkvY3N3SGlPU1ZOTEliaURkV20xeEhGVVNKdjQyeXVWSmVJ?=
 =?utf-8?B?K015L3JCVHV6WkxKUGtnOGw4UGg2Yks5bjB0ek5IZ1pBMkRCdmszOXdmcXlM?=
 =?utf-8?B?N2EvL0xiVjlLRkZldi95enRCaTdpLzVJSTZXSnZxWnBCNDlMV1NJbDlicXVQ?=
 =?utf-8?B?aDRqOGNHUWVjWnA0ZGNlbGh0UjM3bXhzU0YrdmtLQ29xand0YkNHZE5QOXpF?=
 =?utf-8?B?T1RYMUluaTMvVk1ieEFLZE9MSWQwMHJ1VWp4NHdvMU5VY3IzQ01oTFYvYnZ1?=
 =?utf-8?B?YVhaMVJFc2lwQ2tUWitxVXBCOHY2ZitJQmszTUZXRjMvYzNyaEtzSjJBYjg4?=
 =?utf-8?B?WXJRVXNFdUsxRlZLS1Y2amp5b2xodE5XNXZjQThBa3BNRHNKVGwrWkREUnVZ?=
 =?utf-8?B?RHhzNVlNbHhIYVVZR3cxUkFyYWM3QWtFNUhvamV5QWVUUHZ2aDdBMG5uQk1L?=
 =?utf-8?B?blk4dmhvc0JIWTFBOCtnVHRZSXBrTzVZSHNwcFdCKzU0T0RhZEphOTFBbldW?=
 =?utf-8?B?d2V4QjB5RDF1cU9FaXZQWFNzUEVGWW5UNldhZDJMZHA5NzFkZVZRRnhBdmtr?=
 =?utf-8?B?eU5MZU1xQnRQN0NQNis0bEhTL093RFRET0tOT2pWaUJaVTJJcUFGMVZPRExa?=
 =?utf-8?B?ZkNMOUNtWDVIV0V5WVVaYXRZVlBUUDMrNmwwQnF1dW5OMXpZYkNNWDN3cHAy?=
 =?utf-8?B?ZzdWanM4c1RQNXphak9JRXZKdjNaejNZUUsyYXBleGpzWDRWRzZzT0dSSTFo?=
 =?utf-8?B?cmluM0xsdHlhc1NENDJlZUV5TnhRUDRvWnZ3ZmRMNnJGYm01VVlKOFVnK09C?=
 =?utf-8?B?OTdJUW9GVWdPM1lSdExOOVhpb0NMZ3pHSHA4aEk4VStZTVpHQnFVcVM1L29r?=
 =?utf-8?B?cWpxQzRZQ1pGdjRDT1pTVWRZcklzK0JQZDhRQVQwSU9BQWhMaVZYbkh6WlpL?=
 =?utf-8?B?djFjV1Q0MHk0WlZNRm1SK01CNEE5UC96VklpRGxLRlVPTnFsdDRSUFNYa2li?=
 =?utf-8?B?Zm9PUmtWSmxJMG01UzQ5NE1MeklaVjFnU2ZYOCtiQnVuckVSQVh4STNQbEtn?=
 =?utf-8?B?Z283a2hXMWxFbUwzNGFaQS9od3BXeFRrVmtYOTFPbVY4RnQ1RDhYeTh2OENJ?=
 =?utf-8?B?YVpXUlNBYzhzM2lxNkhBT2IzSWlET3BCdTliMDY0cFVjVUJXVWdBMHpYdXR0?=
 =?utf-8?B?QlhvbjBRU0dueW9qbSs1a1p1MFdFL0lBVFhRMHNoNjdPK1MrUHZGT00zenJl?=
 =?utf-8?B?c2dudXhGQm53VUx6bFVzYWFlWXNKZ2x1UjRhR05UQXdtT0JxTnExamlYeVpD?=
 =?utf-8?B?Q0dsSTl6SUJhWnZuOWp3UDVoNTZDV1hJOVh3QUhWejlHSlJOVlpLbm9NWk1H?=
 =?utf-8?B?RVptQXJHdkZJclBqUGVqb0tYLzZtNXEyNFhFU3Azc3dVRGFQQ3o0M011bFB5?=
 =?utf-8?Q?YQRpg400?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MUQ3UTJLbnlaMlF1ZFJsQ3RZYTFZRDF5a2Z2c3VqV3BKWmtjVkptR1JNTjJp?=
 =?utf-8?B?WlR3ckZQNURMM2FVVWNoV0xFV0FNUDR3WXhNK25WMHRIRXBBVU51bVdMaTQ5?=
 =?utf-8?B?MzNmMGYrWmkxMEVMRzdLdEtuQU9RRVFsY2FndUwwVnk1anBmUGtidGxOak93?=
 =?utf-8?B?RkxJRGFZWXBUVmtxS1RkTUF1T3FRUFMrNk5lakxubXdiNFp4dHoycGIrdW9Z?=
 =?utf-8?B?cGRGdVZRM3JzbVAxUnUyUXVzOVR1ZVpZSzE2dG5KK2g2V2tMUFAxZ1dEemZo?=
 =?utf-8?B?UFp3V09LNGtoK1JxRTFtY1NQWTM4SWcwQlhDQTBONjF5TUkvQzNLTkNtUHpJ?=
 =?utf-8?B?VnZ3VHRGQUYwUStRbm5vc2xidENQVm56NVZVMElHZTBlSTJJTDdDQmNLUHJU?=
 =?utf-8?B?L002KzRrbnpJdEFGRkFNNmt2Sk1RWkNVOFlGckk3QmI4Vm5tNFRVamZxS09U?=
 =?utf-8?B?eTJvdDBTSmxOTW5zV0dLQ0ZwekNpbTRGVXpSNGVXZU1IREowRmRRbUhNUVNs?=
 =?utf-8?B?ZlZCYTNsUC8yL0ZXTUdzUmh2WVlCTVNOU3ByeXlrWFBWMms3czdPbTFXOHNq?=
 =?utf-8?B?L0pUNWR0YkNqL1lLSDArS21FSHlmdFJzNGxrcGFTdUQzV1QvL09BMHRjeks0?=
 =?utf-8?B?RWk4di9DdXFLRHBZcTRGWDdMdWE3Zm52Ym10Yy8xVzZsK3Vob1liWEdWdUlX?=
 =?utf-8?B?citnYlF6aHlyeW1UOFpnR1N6bTdaZWloU0k5V3pvMFBLSVRNREFJRGxJSjJp?=
 =?utf-8?B?bEsyK2IvWk1kYTQweHlEeVR0SDVhaG8xZ1lhdHZkK3NvOWJXZTZzck56MmZ2?=
 =?utf-8?B?T2cxZE1hZjlVaUFhSjkreDhrc2l0ditIa2Q2eEg1ck9mMFFPUXZNZ0JicVZC?=
 =?utf-8?B?WERjZkVsV3lzZzN0VElFdTdjSGZObGNOc3dNSTFPTnhhUHNOQk5XSG0vaCtW?=
 =?utf-8?B?TktzdmxmK1VDcmk5OWo2Lzh2ZnplaUpsV2dONk82NUJyejlpZEZnT3ZVRlF0?=
 =?utf-8?B?NzJCdmhSbU5DeEpTQTFVOE5yN2x5K0JHUllhZUU3bjF3VVJ1YXNFS1ZNZE5P?=
 =?utf-8?B?bWZOWEpGS1BqS0hMeG9sVUgxRzBzc2U2Ymh6cVJSYkw3UVZmWkk3alI2VW1Q?=
 =?utf-8?B?eldsQWpHbzFtbmF0Z1F3VWNTOE9XL1VPQlA1aytRWVpSOTNBOWZhMGdnQ1ZF?=
 =?utf-8?B?ZndORFZ4MXdGRjNFdWU2dkVoenl0ZXZpdTBSVWV5SSsvTDlPQWtYemFZb3gv?=
 =?utf-8?B?SGtIYWxlM1ROdEdzOWhMUVBDYzFqZWFvbmV6TlZ0UTdab2Z6NmhVSktuMkIz?=
 =?utf-8?B?dW1FVmZ3L3NRdTY2UEdxeHFMbUUwNDVnT0ZRSjh4Q1ZwRHJsZkUzMXhQUVhw?=
 =?utf-8?B?M1FYTWZ3RW1ZWFpTSFgyOHVWNUJMbkthdm9NdmlWRTBHS1hoMlgwaFNjK25D?=
 =?utf-8?B?WTE3MUhHYjhVSVorYVZVckZJbW5ETDdVQmc3M1RKR2tWWnBTbHZKVTRaL1p1?=
 =?utf-8?B?MFJLUkc3QktUS2hJdUw4Y0ZwelFWZjJnU2Q5SXlUNURiR2hSNjVFV3hMejd5?=
 =?utf-8?B?Z0t5eWtzZ0dYT0R3TVFpNVQzNkNuamp3VmFDTjZqZ3p0Vk5FbEFrR1QybDJQ?=
 =?utf-8?B?UE1WVy9oK2JXcDJvclM2TG5FNXM4eE9tL0k0ZG45V2x2TG5Bb2tUeG1pTEhJ?=
 =?utf-8?B?TDdoU05NZGx0eWt0Sk1hcFBuTjE1aWlNUk8yMXQwRnAvVXNaV2lSSzNlaE10?=
 =?utf-8?B?dnlBbE5Yazd0RmpGV2ZEbDhJVFJFbk1UUnpCOXlSc0xaZTQ3bkNhckdMMUZm?=
 =?utf-8?Q?gcL0kx7sfmVqsLCisPrcW+YHY7JLHCzYkLu08=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <783D81F03D23934382DE34F7B4F09952@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1309412a-8a8b-4413-21a5-08df5ab4602c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 14:04:46.2952
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11799

SGkgRGVlcGFuc2h1LAoKVGhpcyBsb29rcyBjb3ZlcmVkIGJ5IGNvbW1pdCBhM2YzZTEzOTBmNDcg
KCJ1c2I6IGdhZGdldDogdXZjOiByZW1vdmUKc3VfbXV0ZXggZnJvbSBjb25maWdmcyBfc2hvdy9f
c3RvcmUgY2FsbGJhY2tzIiksIHdoaWNoIGlzIGFscmVhZHkgaW4KdXNiLXRlc3RpbmcuIEl0IHJl
bW92ZXMgc3VfbXV0ZXggZnJvbSBhbGwgVVZDIGNvbmZpZ2ZzIHNob3cvc3RvcmUKY2FsbGJhY2tz
LCBpbmNsdWRpbmcgdGhpcyBvbmUsIGFuZCBwcm90ZWN0cyBjb2xvcl9tYXRjaC0+cmVmY250IHdp
dGgKb3B0cy0+bG9jay4KClRoZSBzeXpib3QgcmVwb3J0IGNpdGVkIGluIHRoYXQgY29tbWl0IHNo
b3dzIHRoZSBzYW1lIGZyYWdfc2VtL3N1X211dGV4CmxvY2tkZXAgY3ljbGU7IG9ubHkgdGhlIHNo
b3cgY2FsbGJhY2sgZGlmZmVycy4gVGhhdCByZXBvcnQgcmVhY2hlcwp1dmNnX2V4dGVuc2lvbl9i
YV9zb3VyY2VfaWRfc2hvdygpLCB3aGlsZSB0aGlzIG9uZSByZWFjaGVzCnV2Y2dfY29sb3JfbWF0
Y2hpbmdfYl90cmFuc2Zlcl9jaGFyYWN0ZXJpc3RpY3Nfc2hvdygpLgoKQ291bGQgeW91IGNoZWNr
IHdoZXRoZXIgdGhpcyByZXBvcnQgc3RpbGwgcmVwcm9kdWNlcyBvbiB1c2ItdGVzdGluZz8KClRo
YW5rcywKS2Vpc3VrZQo=
