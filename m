Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350373;
	b=jQOqY0GU0m7HzID1RT4sKOwqs0NeT/yjFXvPqpuS5j+4eqW2LEM2sSskiX61ClwrmTTI
	 6QMgp5M1KVhg7ePLhVoZhBkjpCeDbrqro6aHKCkvEqIv77yDIE3lPwkRwgcO7WUXO5aQA
	 uUy84bh2/w54rGSqUWFBRP1TwrhwGNE6P1vseXjtjDPdo0b8TcEuSSOqPc0gaSllGDkjG
	 7efH/cAtdnaC4L72+sByvDUvKyzGkDsQhZrDRvVaseTW1DJiJYuG17S9MNBdYdzz2dCoz
	 fmKglkWY7WQCrFqaA1UhOCndJe5tZMJVS3QvYq+yKZvJ+zpGpMylFH+NLjyV+0b1Mug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350373;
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
	bh=a+15FfbQB0/9k82u2TwiQYlKYgw0C9mFA4bGUlVkNNk=;
	b=qlvOHGeQ9GLkvS1q89djm6qDt4BmB5fKVhxrtN1wtjgnk9R1989ICFlN8fVbzv7wOIxg
	 9v4tzRFbvkVhYPE6F0wHHNhG10ps7i63qhlWRNhHf/D4fZ98cc2pRJpG0ADJT7xy/E1IQ
	 27ygSZLxtPNVEV8n7kpefU09csOD8LBs4uOVKpDnnoM4AFgLXu5DKDnLmWSISSTj82FUo
	 qBO2mphI39rHiPbWarrwPswCTWO/2O/HLxX1V7Q1q65XvSs4omdy+PIsfMe2KTE7l6LBY
	 AWBTLwciNbwnqavYIqlMRHlmBx9m3YYGeAyccvFKJbh+QrARBGAK56MZks5IKI6bLfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b="XhrWm/Wp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.28
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011028.outbound.protection.outlook.com [52.103.43.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF71606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=XhrWm/Wp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HeJSBEpAT41i5nGbvrKq6JIk44e/WHvvv+KQTWbhg68bhoxAoFcjARxs4/wKBQMG4LsQ7Wl3zNxL1Timhcw0Djw52vn0J8GEbJxzw2ehG1zctwUe2UevqdJfnZXa+r6LGGIm1gGllrlIlo7dwP7WBwFImieBZzC4qJwaYLJvqtk04p4AaDezpgaHThEOs93/M2OSiG1c0FcT3ggf7NelXbO9t5+5lQ+0dRG9JIopgvsj8nHfzQ0AcmuhQkxJRhLg0P/BggHvOrT2T4R9s8efEOMjmjeyIYyCoJbs4YKoIxHtqI4OS1vSRi6ExxaysecgyzjXm2QmTFeqAYdIgEN3Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a+15FfbQB0/9k82u2TwiQYlKYgw0C9mFA4bGUlVkNNk=;
 b=RgFCfNabqPTxe5Z/c1oXFF3KuWhcB3kBiHb9xGajzGi1PcaMpyZxy/mBiGzbxrEn4/X/6rRTGZpTcES73Wm/X7ZQn9LxuI5GYjqfzP/Zhuzy9h98a0C2ipbrIka3GsaWseEGDdfIGoASsl6uzJSDb/6WoQHJP6rFXc6N5zpwxEng1MF27jFk/y3D45JVZeeLR3SDFBdxsadsBGwsBF1toYjvQabZZE2VWW91BS40iheUv4q89qxSjqfxeQXLHTmZlbjylucoRS6q9ftHmLe+IPmfDK9uIaI+z6jefOTnGr1x1zK9FV+trd3SF9GUEwgwauzfMWGmWcDPOioWOuc1XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a+15FfbQB0/9k82u2TwiQYlKYgw0C9mFA4bGUlVkNNk=;
 b=XhrWm/WpYW7/uxhMtpec/YJwxf7vOGgZbZBCg7eR8tWQ0lgmT0+GpwfsYCQST6T8SydxSV+KN8420L32dI5G3hJU/DedKhoWUWnTDTJt44Qe591P/M3D9YnWdnKwc0B9+ECrr0Q66rzcMzxUGWS1QBQmbt+dScCiU4RbSn9T5OBOp8KyECdz7XwyXFClpIcKmj/OO/MiGlWiCE9M1nSm9DCxKY+LiQmlBDtu8V+Z6DW5oZJMtR6L1kQI0jH0ewGRYxIsCU8N7IM0SyoIx04xx2xbyRBiMCsstvhzcwI1Nep0cpSku4Ygw2I9yIRhaIwKqnSSPFgBzv4XWygQBs+znA==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYRPR01MB12743.jpnprd01.prod.outlook.com
 (2603:1096:405:1b9::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:59:28 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:59:28 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
CC: Deepanshu Kartikey <kartikey406@gmail.com>, Neill Kapron
	<nkapron@google.com>, "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Thread-Topic: [PATCH] usb: gadget: uvc: don't take su_mutex in color matching
 show
Thread-Index: AQHdjJ09rerjqRaRHEyo4Nme66YAcQ==
Date: Tue, 15 Dec 2026 15:59:27 +0000
Message-ID: <20261215155923.45700-1-tkdkei@outlook.jp>
References: <20261215050653.14315-1-kartikey406@gmail.com>
 <20261215140443.34675-1-tkdkei@outlook.jp>
 <2026121543-deputize-appendix-49cc@gregkh>
In-Reply-To: <2026121543-deputize-appendix-49cc@gregkh>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYRPR01MB12743:EE_
x-ms-office365-filtering-correlation-id: 41f0d5c3-3b5f-4e35-293a-08df5ac46603
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|25031999004|8062599012|38102599003|31061999003|8060799015|15080799012|25010399006|51005399006|55001999006|24021099003|10035399007|26104999009|4302099013|3412199025|440099028|102099032|1602099012|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?OGVNRDBaMllhTmFqNHorVUZVNUhqcG0xZmtwRXZWdkFJRUNJRFFCNER3OVgx?=
 =?utf-8?B?SGxLT2ZhU1AzTmlXZjAxdGtza2ZCZk85Z2d4V0xiclJHN2JTRzh6YlBEek83?=
 =?utf-8?B?ZFNzUml6RWRpUVJiUERyaXVFMHEwSjRiQWg0TFNzNUJ6VlFNc2U1NUxOTjBx?=
 =?utf-8?B?elFEMW91N2tPWldnNjBiR2RyR1hKVy94Z0FCZ0dWd1FlbEo1RCs5eklXaUxG?=
 =?utf-8?B?eEVzTXBJaUVhdVA0VHVDQjgrU3dha1FmRzI5amRLM2VIWnFXSXlpMEErK3Yy?=
 =?utf-8?B?QmNUSWVPc3FVQ0F2T2R4T0c3S09HVmY2TlNDUXFjK3lCRnBuUjkvYjVuZzlq?=
 =?utf-8?B?eTZRU2ZiZGhOcnlkYzRsdS91MUxxN0tQR0R5QlViN3pzb3FRMi82NlFLQnJU?=
 =?utf-8?B?MEJpQ1VucmY4eFE4ZGdITXV3M1BiOTMrZDNsNUdGaFhNeXIrTHZRS2g3RDNx?=
 =?utf-8?B?cVQvQXRNSk85NXA3eDBlQ1VDaTRNblpXSlQzWmdoYVdJTlNpY3dselZQUVdZ?=
 =?utf-8?B?UWVyeS9zN1h4V2wwYjArOWdLMWs0L3hXME9mdUFSOG9SSW1BTWUrd0h4ekJY?=
 =?utf-8?B?RlJVOW9XSWJGRThndGlQWFMyYTlXMmVRazlHS2kzYU8yVHFVK2JGTXJKTmpj?=
 =?utf-8?B?b2JDMnh2RWRrOEQ3bWhtWWg1eUdabzFkZE9ldTRkTituNmpnaG9VR1NqcnZV?=
 =?utf-8?B?NVB0YUtNckJXTk9DZXJGRC8zcjRrdStiL0pwUysyNThXWXlyTnd0ak85WWVw?=
 =?utf-8?B?cW1QZkJPSmFNUUdxTG91SlZpK0JIR3pCMVRudXJTSTNLbG5vbmloZWRKbVVG?=
 =?utf-8?B?RG9jTnljVnZyMGFuUmhhSUpNOUowVkwxSmhCNnlaWE9OR2JGcjcxdWhrWENk?=
 =?utf-8?B?U1BUZkl0MG05T3hTT2E3bWsweEk4WlYxaTJFK3FBOTduT2NRZ3hsNkRvNlV2?=
 =?utf-8?B?U2Y3b29oN3pOVVdXR0NUS2tmbXhPQjRwRE51MEN3Q2xlL0NqaVMxOFIzYUJP?=
 =?utf-8?B?bWZUL0tPdUsyQTFIM0wrQ2VLQTFNUlVEcmJvQ3U3Mmx6Q21tM2NNTVkyY1hI?=
 =?utf-8?B?Z0NFZU85ZjJ0Z2xGN2pFSHFEbTlWa2RSK3pIbkFFckkzSEF5NnBEV2Nac09x?=
 =?utf-8?B?NDBYczZwR1E2Q1ltQ1dUdzVnY2FtM0ZMYi94aFVxeEVwdXVNRVpyVW0vS0pt?=
 =?utf-8?B?STJSaG5BWFFmVmJHR3JOT0tPYmoxYXdDTmJIWEdxYVZXd01haVR4aDM2L3JC?=
 =?utf-8?B?SzVUZE1naldXVlZvOFI1ZVRDZUw1MUJYUGpqdDgyWXRpN0k0OVdEZ3BYSjZH?=
 =?utf-8?B?aFJsZk9DMmNaL0h6VUp2V3RrcjFnOW1ERDA3TGo2SFpMMlVJczZ1S3ByL2Rs?=
 =?utf-8?B?NExqMitTTFE4TDBwWlhTbnN4WWIyd24vYU1BR3dLUWp0ME5zWEJUaVZnSWZL?=
 =?utf-8?Q?vsmKMxhZ?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?azhSRW5vSkhXZDdnb2xya29EdXRDdFFiMkcxMnlRSktxUmhYYmxGUG85aktG?=
 =?utf-8?B?NEdsREg5TTJxdnNBNnpzeVFPSTR4bzNYK01hVjF5TlRZU0ZmT0V6ekNDWkJB?=
 =?utf-8?B?cG5ndEU3WGxSd3lSUDBpZFQrd09sOFhZNTdhN084aUxUZnlPQUU5Mk8yZ2gz?=
 =?utf-8?B?M0dEL1d1M21GeGpCNDBsLzRvdHRYaVF3eUJlaXJxSndNSXgvdzRDTTJiOCtm?=
 =?utf-8?B?cEFtL1Rubk5NTDNCYjBwZ1RmcTNHK1ByQ256MlRjWk1XRUgyam45cGN3dzBy?=
 =?utf-8?B?aEVSY1V6dHZIZFp4Rk42ZjVEVUdoZzZ0Rm5XeHJvTVMwWmROQWgyR01QYUNV?=
 =?utf-8?B?UHUyZTlUSmsyNy9BYmNBNkJmVmU2RWhvVXdYZjBJRHVydlYxQjQ3R0FtQytC?=
 =?utf-8?B?ZmxzVGVxS0NhY0toVmVWWUZ5bEVlSGFSajhjbkFZWWRGZEdxZHdHVVNrZVZu?=
 =?utf-8?B?eWdjQkNZODQzeWRoNXNGNzVaSHU4RlRuTEZRVFB3Q3Z4U3FFN3pjaldlU0lY?=
 =?utf-8?B?MElkUWtTcHZrcm0yZ2JiSWRyWi9malp5OWFvRE5ub1VTblhjVHhXeUNRVjlk?=
 =?utf-8?B?TE85Q3dITnN4YU0zdWZkanF2WGdqcDJCWm1ycVl6MnVQNHhZejRVcGtIWnI3?=
 =?utf-8?B?MHAybkVEZE9CYVNSOUpmNkovSmhlRTVyRGVzcVRTR01iZVpyUUhwbW4rRmtK?=
 =?utf-8?B?UklGcnd4bVYwc2Z4eFhqVGFBZlMrZk5vaHBaaHRTQTQrUDJ3aFRsaUg5ZFBl?=
 =?utf-8?B?SEwrNmFZQUQ2ZGd6Z1BUUHFodlBSNHJ4SHJuQS8vZDFzd0tJYnpwaUFBS1J6?=
 =?utf-8?B?MCsxd0dGUFcrWHZ2bDZQL01tZkdJem9ER3NsV1hBc1hSNHFQTFlwTWFlQ0hs?=
 =?utf-8?B?NnFzeVVmYmVqT0pkb1p3RmZQMXJQRkZ1bU1rQlNUMGxGOWQrdGtjeE1kRS9Q?=
 =?utf-8?B?RGlRZFdnTFRsc1ovNmZYQUFLZ2wxSlM4bmd3Qyt5ZS80N0VlTVFJNStCK1ZC?=
 =?utf-8?B?ZkNUTEtTakR2UVJpdTF0YWlvYU1JVWxUQ2syb1kxS2dYUUpBZVNqSmlKTGNp?=
 =?utf-8?B?eEdjT1dlMTAyT1hSV1Z0cHB6Q3prRUFqSjZaeXN3SDZLRWYyYXVXbk5qTmZX?=
 =?utf-8?B?VGZ1TlltcnNZSmxTTVBaOXd4NjArc1prS3lHaFF3Mkw0Wlc3ajZWNzdjNHlG?=
 =?utf-8?B?dUIwMFpudXFwc2VsdjJqN3BRVVg3ZUlrM0VTMVJmdUhyMjNGQ0JMOWR1Ty9t?=
 =?utf-8?B?NmhZallGb3dYc1lVNDZ4QmFWSTdNbVFtZHg4M1ZRc1Ayc1BPSzBQWEV2bEw3?=
 =?utf-8?B?RjZnditINC90U1NjcTBBMGc3YWQ2UyszUm5uWXhmeW9QcFk3d0lXREkwZzNi?=
 =?utf-8?B?THYvSytaY2trWG91NTFPZVZmcUsyd21nYnlzRUkwMHBhY2JMUXFDMk4vMThE?=
 =?utf-8?B?cXowUm5uWXZMRVY0dTJFZmVrckVpRXpGcS9RNTdjNkpyMFlyU2VuMVJxT0JR?=
 =?utf-8?B?REJLMWdXT3IwaXNPSjBHVkk3dDJOUmM3TXJhS2RvTVhtOXEwQS9wTkZHY3ky?=
 =?utf-8?B?aGpLLzBtNmg4ZFRVUUs4dGlLZVNmVk45bWcyRHM3ZjF6QnhJc1ZwL1FIdFVj?=
 =?utf-8?B?a0svQVdyWWxlMzhMZ1ZqSmhSMjZ2SHg2S2dVUzAxTWoxd1ljdzlTblpLQ3Z2?=
 =?utf-8?B?bzNqMXVUNlZybU82OHJkeEJEYkRJeU5VbEczMEo2NnpjalRhYXhWeWQ5WGdi?=
 =?utf-8?B?K1VSZ1RMdXJ4K2oveEk4YTc5Nmt2SzNCcmhqUjZIbGZIQ2s4U2VZOUh1V1FR?=
 =?utf-8?Q?yfAlMfJhMaB4nyH17sHBs2BLBqEelGdwGsTOY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C1F4812A01D3B44691D2E902FBC3AD1E@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 41f0d5c3-3b5f-4e35-293a-08df5ac46603
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:59:28.1433
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12743

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMDM6Mjg6NTFQTSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0
bWFuIHdyb3RlOgo+IHRoZXJlIGlzIG5vIGNvbnRleHQgaGVyZSBhdCBhbGwgOigKClNvcnJ5LCBJ
IHNob3VsZCBoYXZlIHF1b3RlZCB0aGUgcmVsZXZhbnQgcGFydCBvZiBEZWVwYW5zaHUncyBwYXRj
aC4KSSB3YXMgcmVmZXJyaW5nIHRvIHRoZXNlIGRlbGV0aW9ucyBpbiBVVkNHX0NPTE9SX01BVENI
SU5HX0FUVFIoKToKCiAgLQlzdHJ1Y3QgbXV0ZXggKnN1X211dGV4ID0gJmdyb3VwLT5jZ19zdWJz
eXMtPnN1X211dGV4OwkJXAogIC0JbXV0ZXhfbG9jayhzdV9tdXRleCk7IC8qIGZvciBuYXZpZ2F0
aW5nIGNvbmZpZ2ZzIGhpZXJhcmNoeSAqLwlcCiAgLQltdXRleF91bmxvY2soc3VfbXV0ZXgpOwkJ
CQkJCVwKCkNvbW1pdCBhM2YzZTEzOTBmNDcgKCJ1c2I6IGdhZGdldDogdXZjOiByZW1vdmUgc3Vf
bXV0ZXggZnJvbSBjb25maWdmcwpfc2hvdy9fc3RvcmUgY2FsbGJhY2tzIikgYWxyZWFkeSByZW1v
dmVzIHRoZXNlIGNhbGxzIGZyb20KdXZjX2NvbmZpZ2ZzLmMgaW4gdXNiLXRlc3RpbmcuIEFzIHN1
Ym1pdHRlZCwgRGVlcGFuc2h1J3MgcGF0Y2ggZG9lcwpub3QgYXBwbHkgdGhlcmUsIGFuZCB0aGUg
Y2hhbmdlIGl0IG1ha2VzIGlzIGFscmVhZHkgcHJlc2VudC4KCkRlZXBhbnNodSdzIHJlcG9ydDoK
aHR0cHM6Ly9zeXprYWxsZXIuYXBwc3BvdC5jb20vYnVnP2V4dGlkPWQxYjE2MWVkMDkzZjMxNzMw
MWNkClRoZSByZXBvcnQgY2l0ZWQgYnkgYTNmM2UxMzkwZjQ3OgpodHRwczovL3N5emthbGxlci5h
cHBzcG90LmNvbS9idWc/ZXh0aWQ9Y2FmMGUyYmQwOGRkYTc4NzAwNWQKCkJvdGggc2hvdyB0aGUg
ZnJhZ19zZW0gdG8gc3VfbXV0ZXggbG9jayBvcmRlcmluZywgcmVhY2hlZCB0aHJvdWdoCmRpZmZl
cmVudCBzaG93IGNhbGxiYWNrcy4gSSBoYXZlIG5vdCBydW4gdGhlIG5ld2VyIHJlcHJvZHVjZXIg
b24KdXNiLXRlc3RpbmcuCgpUaGFua3MsCktlaXN1a2UK
