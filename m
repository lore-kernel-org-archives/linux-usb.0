Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796259022;
	b=mF9M9vrRkyisTFbbPNc6PcMFueJA4RhKj9i85XQf9U+jB0ONYvbBPO7bUnCAm3ARfRjD
	 CvpkVyhQHVpkb0Qsg8F/vuII7ei3vVv+V/kTKBmIA8lTz3dplUgh1/JRSPFfOAvrywqA6
	 +aqHrE5rFDyOgLaBptHhFXIWqJTfz71sbPWiiIO6hvicTPpHPesqP+1jBwe4tvuh4GW/d
	 sxM0PDwZJWY1XYch1NSwNs91ILYdpmGi0kmMJHAo9AboPj5i9LpzSXqLzu5nBHUdzXb8U
	 PVuEvJuFwmhbjY4l7vShOxZbqR1o7s85zNpxmYuGOwcCWaWeCmn2NnSaQofWvZVNOVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259022;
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
	bh=uwWESi49yw9nQjQ+IECXfC6fimLHA28QgoXOjCf27RM=;
	b=YQWKLjLVSU/mVxsUg1lPiHHQTZFaSPWjgHxu2K/fRnPxROD7P4xE1whIUIkEDEF2Ctqa
	 6EDF+RknFQDumY7HzfbT+58IUQTMQI/o+gsJ3SmUuoqoKJOCvsqpztlKwrjtmkNof0hvh
	 0FCh549QCbG/a0EaZIc4dK3AFvawCs8zuxeesNuKim/YRafaMTghgMDy3udtQdwWfBcgR
	 EBVlowW9lADIKRrpIlpnpKTt7qV3OKoYgPsBfOSs/LVN8FA35/2jfiCX48Ol6gKd948wP
	 JHne50lvCFN9kgcJ5qAKpQILlIhmRyDiId9fgUO/xD5+0i0xcEoNdlXa5nUpqyDISTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=HDNa4gMV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.29
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011029.outbound.protection.outlook.com [52.103.43.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9340D606A322;
	Thu,  3 Dec 2026 00:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9340D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=HDNa4gMV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=unErfiNirFMniM/PWNaINEHllW9HPgzWh8nN594OXoVC15BG/XGFtk7PqE1WzEKZfiBAQFisoyWYgcn4FzWm6UZq6VjAIAuBHvv7vzczCIOTZF7X+9UCF8RH5mxpl0VtsZGfBOB/lQ79WfZfD9cBiZuhSl9GhQG0Pfdb5FJu7/KyjVvyK2Wp8vTzEruG2bRsQK923dXM6JqToPUc9fi7WNfK2pzNMw8OqRBpbtxf52NUjuxzX6/SQOQ3BzOhawO1oVXHkdnV2BWzCIHKAVVmh3kiXahThQY/sCi7Aoasg+E/bg8zqQ2+HDIT6lT2mjJyF8D3xcrC8aTTmEZTcVumkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uwWESi49yw9nQjQ+IECXfC6fimLHA28QgoXOjCf27RM=;
 b=vgqYl/mMi8JWwP9t4vJ2tNoLRtgmcqn1Md2lMl6cNleXjrR+6emoNaMx/6YxHLMULEBtsJZn0Bj//gW9CCMHXZf5vgNWDXMIa3wJuzMrzDnh7OIpNo3ODUpcIcj77fzt6UW08JTdQlMA1HvxOB2GSenT3dKh5M06CfyP+mMgB8gIx5ggdke4tWf72I/C45EGBpiKJiu2djRZxm19YSxI3rQ7bF+nurqiw6eG/RdiCYfMHwj03fjuzcuSnPQHSBrUj2pLQUfV4tlc+b30Vm0Fr5brEoDRbzKoIA3URYaZN1egMngF/3/Q5sUYtwP/oJEwXDwaZaSjsBeGR2yGEB4AXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uwWESi49yw9nQjQ+IECXfC6fimLHA28QgoXOjCf27RM=;
 b=HDNa4gMVKedbYR7TlnUfDvrknzFzBwfEtufE5CixNKj6kxcSdrk03H0q7m+iEUgKEFhty+UGrAyemK/NTfNDDHWgm1W11m3W1r61S0uYRJYy+rmHI30TLax+CjKuHexzd7YYeG0Y0uUXLj1iUXT2+fy+aF2+4/q2OIg2VlVahOTlGzMeu+wpa26mQqQruOUnUyWrWQj+Vdi8xTHgIW0CGrbc94QLCrWbK5aSl84n3Pmxd8AUr4Rben8zydiEDUgkz3FlOovEElgWkrpeXLaj2RZXaryofOXtRWJ2Ygaw0gVSj5DQk8+F/vTgJyO59ULv6df9kej9b2DVZ5N2Abmavg==
Received: from TY4PR01MB14364.jpnprd01.prod.outlook.com
 (2603:1096:405:23c::10) by TYRPR01MB16464.jpnprd01.prod.outlook.com
 (2603:1096:405:13b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:50:17 +0000
Received: from TY4PR01MB14364.jpnprd01.prod.outlook.com
 ([fe80::a8e9:98df:8239:8b9]) by TY4PR01MB14364.jpnprd01.prod.outlook.com
 ([fe80::a8e9:98df:8239:8b9%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:50:17 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: Daehwan Jung <dh10.jung@samsung.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"selvarasu.g@samsung.com" <selvarasu.g@samsung.com>, Avichal Rakesh
	<arakesh@google.com>, "jchowdhary@google.com" <jchowdhary@google.com>
Subject: Re: [PATCH] usb: gadget: uvc: reserve frame interval headroom for the
 zero length backlog
Thread-Topic: [PATCH] usb: gadget: uvc: reserve frame interval headroom for
 the zero length backlog
Thread-Index: AQHdgsBDLAuREkk+EkSRghWZhGTbag==
Date: Thu, 3 Dec 2026 00:50:16 +0000
Message-ID: <20261203004939.88424-1-tkdkei@outlook.jp>
References: <20261012034018.3193146-1-dh10.jung@samsung.com>
In-Reply-To: <20261012034018.3193146-1-dh10.jung@samsung.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY4PR01MB14364:EE_|TYRPR01MB16464:EE_
x-ms-office365-filtering-correlation-id: 2052f342-5716-407c-213b-08df50d76615
x-microsoft-antispam:
 BCL:0;ARA:14566002|55001999006|24021099003|4140399003|31061999003|38102599003|8060799015|25010399006|19110799012|8062599012|15080799012|25031999004|53005399003|40105399003|102099032|26104999009|56899033|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?RUhOYmRRZlRtUTgrNGkzTVkrMHN5SEJ3dGRGTlNqUDEwWjFMdTVqalVTcHBU?=
 =?utf-8?B?N000cm9XMngyeHU1MWU2Mk5MNnA2UHJ0RFVwbWZBYlpSWVF2RGloR3dIaFRG?=
 =?utf-8?B?dkg3NXNkN1NHNDU4aFhtam1RLzBSZlZBRy92emRWRDBlWGQ5MGdNNnk4VnFK?=
 =?utf-8?B?bGtodDNSbnZDNGFTbW1yRml1Z1lCQVNYbDhSY2pKcmh4NkZmU1A3WlpORTBp?=
 =?utf-8?B?ekJCNkE4SnBDa2tzcUdlOUFHcHRybU1hS2RITWtZSnpWQk1DZkJwWEhRdkpN?=
 =?utf-8?B?U0NvTEZvYjFSTm9xcFo4Syt0R3JkZC9qUzUyQ3l0c0FPV3JNVUhMRGhPdDh3?=
 =?utf-8?B?YnU5ZjZDTDV2TGlWb2xUbVM0ZzdoQjk2UTAxMThvcDUvbUFDT3hnN1BQSEJM?=
 =?utf-8?B?TzE5cTdQV0lTckVJY1dCaktCRGtRdXkxc3MzQ2V1a2hYd0NYVWQvZTdIREhF?=
 =?utf-8?B?bUxYMnZCMFVrRWZFNE40Q0VzR3JCNWQ4NnNqR2I3T3ZpYUdwSlRXM05SS043?=
 =?utf-8?B?aUdOUCtmWWhpRC9nZTN3UHA2TmI3cDltN21RbnpTNExZSllybjE3RkdNMVlQ?=
 =?utf-8?B?Ym5HQjFjWXprbUovQmhnOTg3ZGs2dlVXVXVZaTRqQ0hHTVg1S2pvWDBvcVJo?=
 =?utf-8?B?Y3dBeWNiMlFhdTAvWSt2OUhSN0pMR2k1TFllTGp2SlJMTEdTL1lQTnU3MWVI?=
 =?utf-8?B?UWp3SUZ2NXEvbHcxRjRscjVaTHFGdzA1UXdhTzIrRkc2dlZSZVNSakc4bUc1?=
 =?utf-8?B?ZENpcllLMityWjI0cGU2SWVsYzIzdjY5NDd6SEl0a1F0TU9ZT1hNQTNyNVl6?=
 =?utf-8?B?SWRBdG1mNkpDbEdBUU1rTDU4eFZlZFdVTWxOQitKbzFqMVJ3UUJpR01xVDc1?=
 =?utf-8?B?K0p5RnpRZGZETkRBYzgvV3kzamlFcGR1NUdOSUVvdTdXVXFRMFVkY0YwYk5k?=
 =?utf-8?B?WkpZWnZraWo1NmhGZ1BzR0Zycmd3L1p1a3N6R09MUVlmc21LajNyZjFzbWxD?=
 =?utf-8?B?ZjFTend3by9Td0IycWNvU0lXY3EyTTZUdUd4bXhvRXJiM09mbWZLZ3Q0Z2Nj?=
 =?utf-8?B?a1VUMUE2Z1lTRGo5VVVRY1lQbGZWNXd0TE9kSC9DQk13YkVFSjExNGpSb0Ry?=
 =?utf-8?B?aWJZSXhsaENzYkNia3FrVGdkbkhZYkxvSm44Y3BlMnhhRXJ0cUEyc0RSclRX?=
 =?utf-8?B?MzBtNGpNZk9EclBUMHYxbzArQy9JYmxwcE9CcE8zRDljSm1rUnE0Y3ljSHBp?=
 =?utf-8?B?UC9aWmJJV2krMG9IeXkvRlZvWFcxRXRCMXBWT2tEaWNFTzE0YTRUandNemkz?=
 =?utf-8?B?MWpCOXBHN2QzaDcvZXhhbE1pK000Z0lzZjA5RmxwZHBJZ2hqUEVYMVorblo1?=
 =?utf-8?B?Ukd5RTZVd0lValE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?THAxYnhpemNGanlmbkV1cm1CVzBuMnRPSDZXTDYzQWNTZkd4QXhZOVpGemlr?=
 =?utf-8?B?MXRTOWdiekdwWTkzcFJtdkFVUEdycWtqeDBMNFVkd3JOZXo4akp1NXBnN2J4?=
 =?utf-8?B?TTFSZzJCWHhzQldjUG5DSTNIUjVselBXNkUwRytiK2kvSEl6eVhCdGpFTWYr?=
 =?utf-8?B?Z3hwLzJXTGkydWpLbVFORE5YY0JQR0NySkk3WnQzVklJcHNYTUZQY1cyZ1ov?=
 =?utf-8?B?RHBHN05ka3U5b3I0VUdzbnFuYVlYai9RZGJ1UHZMNnZOUGE0SjF5dTk0Skk2?=
 =?utf-8?B?WXNRVXFUSHkxNkJFRjhRVjU5YzF1T1pnWUdoVlhoMkV1ZHZGdElaWFpTd0Ju?=
 =?utf-8?B?YWpwYTV6TTROOWhrTlRnbEkzbGVJeDQ1bmRiWmEvS0F6dUJMZlBlTzhsSEpv?=
 =?utf-8?B?eFNFMEpGNHFRQWpYc0txeklKOUVwancwYytwMUpMaUx2UmV1dGtCUUNDak11?=
 =?utf-8?B?WFRLNUlGbG1ma0ZTRDhZencvKzBSWklBRktSTHMzTkRXRG04V3d5SnB0WHdr?=
 =?utf-8?B?YVEvbExRQnVUaVRvY2VMVEMxT2RNSERwNUxBWWtLQnd3dGFSMU43WVVJSlYy?=
 =?utf-8?B?NWV3b25sQXZRc0ZFLzI0ZTY4T3dBTVd5bktaTUdnUXJPbDdBYkFSaStHTlhI?=
 =?utf-8?B?TmUxek9RVndHWkl5V255eEZ2U3hEcDNTMUplSlJvai91Mm1ROWhkZVZIMW1i?=
 =?utf-8?B?Yi9scW9YaStTbGlZVk5kRjg2YnJ0dVRUeDBtcHRmTk80T0J4bndsRnhtQkdB?=
 =?utf-8?B?WHQ3Z1lvSGxyY2R4MC95dXRWNWx3R3ozcUY5aWxnYkJETStRTmRid3JseDVI?=
 =?utf-8?B?cVRwRWlSQ2tvYnhHUVJJR2N5WDRSY3RBTjVnNWtHalBxeTkyMGUrVWpGL0ZJ?=
 =?utf-8?B?V3R3S1I1bm1hU2I5U3NOYVo4Z2kwZlVqMGNKeGlsaldiZGsyQTB6c0VEYlBs?=
 =?utf-8?B?Zllyc0dnaURxdncrWkJlZ21hbnpHa1ppUzBYV3RUb2tUcWdrbFZ2Nm1BUUc2?=
 =?utf-8?B?dm84R2ZVeDBOS1VWditwMjdNWGo1OTM1RE00NXFlSzRrZ1liZmIyY3FXcy8z?=
 =?utf-8?B?bnFTSHBhT1MyZjNyVFBsOExVK2JzNktpVnh4KzhuTTNocHpmd1ZnbU9zNlI3?=
 =?utf-8?B?ZHp1cXJRMmNPeXZpYldGbjQxMzZtdXZtZnhNTzVyOGlteVVqZmdPNVFiVkxt?=
 =?utf-8?B?dXVDSmdhTHF2Mk5JRjZpV0xYNXBRTXE1dTI5aHNyZVFBNnNFN0FaYXppb0FC?=
 =?utf-8?B?RmdxYldBdUN4ckxnQ0FPdm9xVjhhZ2lMeXI5NnpBMGRzNHpXTEZyOW95UjN2?=
 =?utf-8?B?RUNkVEJ2UXdOUzZKYUNlNWFlMlVDLzBLU3ZYQnVSc0pXUWlyaWVUSDVmZGxF?=
 =?utf-8?B?MzExTTFRUmhURjZBYTAvRUtiVkVsZXpUZjl6aENlVzEybk9rSzFXMFhNYTZV?=
 =?utf-8?B?aFFmMmpLa25WbENrRkZiOCtSelE1UDJFeXdGb09aOVM4ODJZbVk4YzZJelZr?=
 =?utf-8?B?TzhiUVdSbW9kaG1hMTBKV1BtZXlkRzJtMTBIbVc2RFYvYmVYaG12ZzBUQ24w?=
 =?utf-8?B?VDI4UW9vbEtwTjh3Y2ZZUWdhckNiTkpPRnpuYTBVWUMyVlpiWUN2R2IzMnph?=
 =?utf-8?B?azZpUjc4SUdKL0hUdjhTUHhsczF4NFNmaVZYcWVEWUQzTm0yMlc3cUdWSE5C?=
 =?utf-8?B?S3A5MUwwaUhFeHl4V1pnVUhxOEVWWEJOMi9EMVduSmJ2WGtPVGR1NjRnRSs2?=
 =?utf-8?B?VDY3dm56NVJ3RUlZWHA2K3ZPU0tkeDdwUFRSK3d3UU9HSVRVOGdmcENUNGZT?=
 =?utf-8?Q?ZRqTMUGJ/lTu9m4cIoXEA6+L0JhyzC/rQDBMQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A8132DF5B770E54E8368F8584B7670C3@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB14364.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2052f342-5716-407c-213b-08df50d76615
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 00:50:17.0708
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16464

T24gTW9uLCBPY3QgMTIsIDIwMjYsIERhZWh3YW4gSnVuZyB3cm90ZToKPiBUaGUgZnJhbWUgcGVy
aW9kIGlzIHRoZXJlZm9yZSByZXFzX3Blcl9mcmFtZSBwbHVzIHRoYXQgYmFja2xvZywgYWx3YXlz
Cj4gbG9uZ2VyIHRoYW4gdGhlIGZyYW1lIGludGVydmFsIHRoZSBob3N0IGFza2VkIGZvci4KCkkg
dGVzdGVkIHRoaXMgb24gYSBUaW5rZXIgQm9hcmQgM04gKFJLMzU2OC9EV0MzKSBhdCBTdXBlclNw
ZWVkLCB1c2luZwp1c2ItdGVzdGluZyA5MzU3ODI5YWM2MDQgYW5kIGEgTWFjIGhvc3QuIFRoZSBn
YWRnZXQgb2ZmZXJlZCAxNjB4MTIwCllVWVYgYXQgNjAgZnBzICgxNjY2NjYgeCAxMDAgbnMpLCB3
aXRoIGJJbnRlcnZhbCAxLCB3TWF4UGFja2V0U2l6ZQoxMDI0IGFuZCBiTWF4QnVyc3QgMi4gSSB1
c2VkIHRoZSBzYW1lIHRlc3QtcGF0dGVybiBzb3VyY2Ugd2l0aCBhbmQKd2l0aG91dCB0aGUgcGF0
Y2guCgpJIHF1ZXVlZCBmb3VyIGJ1ZmZlcnMgYmVmb3JlIFNUUkVBTU9OIGFuZCByZXF1ZXVlZCBl
YWNoIGFmdGVyIERRQlVGLgpUaGUgaG9zdCByZWNlaXZlZCA2MC42IGZwcyB3aXRob3V0IHRoZSBw
YXRjaCBhbmQgODAuMCBmcHMgd2l0aCBpdC4KVGhlIGZpdmUtc2Vjb25kIGdhZGdldCB0cmFjZXMg
Y29udGFpbmVkIG5vIHplcm8tbGVuZ3RoIHJlcXVlc3RzLCBhbmQKdGhlIGdhZGdldCBjb21wbGV0
ZWQgMzAzIHZlcnN1cyA0MDAgZnJhbWVzLgpCZXR3ZWVuIGNvbXBsZXRlZCBmcmFtZXMsIHRoZXJl
IHdlcmUgMTMyIHZlcnN1cyAxMDAgcGF5bG9hZCByZXF1ZXN0cy4KVGhvc2UgY291bnRzIGFyZSBz
bGlnaHRseSBiZWxvdyB0aGUgMTM0IHZlcnN1cyAxMDEgYnVkZ2V0ZWQgYnkKcmVxc19wZXJfZnJh
bWUgYmVjYXVzZSB0aGUgZHJpdmVyIGVtaXRzIDgtYnl0ZSBoZWFkZXJzIGZvciB0aGlzIHRlc3QK
c291cmNlIHdoZXJlIHRoZSBzaXppbmcgY2FsY3VsYXRpb24gYWxsb3dzIGZvciAxMi4KCkkgdGhl
biBhbGxvY2F0ZWQgdHdvIGJ1ZmZlcnMgYnV0IGtlcHQgb25seSBvbmUgcXVldWVkLCBwdXR0aW5n
IGl0IGJhY2sKYWZ0ZXIgRFFCVUYuClRoZSB0cmFjZSBzaG93ZWQgMzMgZW1wdHkgcmVxdWVzdCBj
b21wbGV0aW9ucyBiZXR3ZWVuIHN1Y2Nlc3NpdmUKY29tcGxldGVkIGZyYW1lcy4gVGhlIGhvc3Qg
cmF0ZSB3ZW50IGZyb20gNDguNSB0byA2MC4yIGZwcyB3aXRoIHRoZQpwYXRjaC4KClRoaXMgdGVz
dCBzb3VyY2UgZmlsbHMgYnVmZmVycyBhcyBzb29uIGFzIHRoZXkgYXJlIHJldHVybmVkOyBhIGNh
bWVyYQp0aGF0IGNhcHR1cmVzIGF0IGEgZml4ZWQgcmF0ZSBtaWdodCBiZWhhdmUgZGlmZmVyZW50
bHkuIFRoZSBwYXRjaApzdGlsbCByZWR1Y2VzIHRoZSByZXF1ZXN0cyBwZXIgZnJhbWUgZnJvbSAx
MzIgdG8gMTAwIHdoZW4gbm8gZW1wdHkKcmVxdWVzdHMgYXJlIHF1ZXVlZC4gVGhlIGZvdXItYnVm
ZmVyIHN0cmVhbSByYW4gYXQgODAgZnBzIHdpdGggYQpzZWxlY3RlZCA2MCBmcHMgaW50ZXJ2YWwu
IElzIHRoYXQgZXhwZWN0ZWQ/IFNob3VsZCB1c2Vyc3BhY2UgcGFjZSB0aGUKZnJhbWVzPwo=
