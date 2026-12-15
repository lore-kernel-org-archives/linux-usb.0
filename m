Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327680;
	b=jwBWbfRucwamZmKiCcpv55BipjUpX/rqVTOsPrOO/WQM23K9D9yk4BQRuAOUyOFkIQ+b
	 2Up4wQI3hgrsvdfqrDs2FIuQGqLJ1GtKnNkyfCj43wM9elO6f2xZFys3PsebrEqFHe3qN
	 WIL2K6NFIx1AQLNBZkNxCSPnR+Sqqy57pwpNGHOqrtZj0AsacNN0s7wJ5FardmgSEvBRm
	 705NGYJExBiQpf01YJ57n1dT1JpkcsjVB0kDf3KDWubsM6UV4kCP7nXjFkvc3FBS54t24
	 xKEDB6rdfvYPoyC/j7AeKRHsnWeolFrsXCWWZ4Ndfx7d8yUBkh2/7QKG17lXDoiRMIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327680;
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
	bh=oVhBFua9cj0KkxAtYooBIQOJPps8trazJ609WYPcJN0=;
	b=JTz1RQvIBnv5xbkQMZ6SquziJWDRhKU1SzWUJqH1gC4w8FvJQtsumndJHdht6oPwtt5R
	 B/0l0viEzPAiRF8zJ7475GIi9XldQ8Pe+QUpwRHvCkU7j3UCu324cHn8zFB6cMW4h/EhX
	 t7SHntXN4ABDT8h04FPS/Juc1kWWSFnFwZPYrBoj+ePaV5MT3l0HQpR21Rxr5tEyeF3bk
	 g7AARqIMVBmSIjxOhzNMda5+mrXGqvNP21PIqqBVsyzynS6VeAp3NfHVFYG3m5xFzrnsJ
	 +aak34BwUBCQhcBchJHqL38gKGF1Rbdn1363sfsdxhYG85QgaRXdaDzmtVweaX3W+Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=bv+6DuMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.13
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011013.outbound.protection.outlook.com [52.103.66.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1130E606A31D;
	Tue, 15 Dec 2026 09:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1130E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=bv+6DuMp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Opy8SrokvlbWhDMeeXUjQMA5yrCo4ZPKiUzYXSjIRcKrruZtUpZPdiBJ6/BA4be9+x+Kr5Ixk1DqfzavhpsECSwKSwKShPUxlyeS4ZZBPs+SWXke4EuCY1hkBYwgtGMdrFC7635OzFV4vEc2MLgyEv2uMd4Wr3kr2Cmu1+nOGXVRuHFpdDPSipMdH5dohAcUZQNkp0fxRC0opBJrzwdP/NPXDt4zSTRKbeS3RkVYGTHPlwklCKeK/J6QjIxdWPZnjTXYXcB8uDYvSlVZGfZOp/IlzU/+vTrPQ0YXd/gWJYBWkhtF7rN+be3F8DmUgpTJri2YIxR8IV+WMsvmX9zigw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oVhBFua9cj0KkxAtYooBIQOJPps8trazJ609WYPcJN0=;
 b=PxCQAVjh2XHEhb4dWgTjsF3ukGCB42+JsqyCTMkfvfxpLBc/RJsXDIA9KOYRi1zReUA2wVksHAXfpxFulkRqt9VLvL31/IFPruCSWsDni4esEmKErUIIHHUQfDn6FuqZ8RQPylPZKynK7DDtYzBP+bR2uUJMxBeUHSE4ZFLqqxym+nosNgBIWtaICHK+bm2OEG7ENFeux5cLybM/UxpFngIq5t5hT1KEZtcAcUgzU9/xYMnlq9IWr68cO2EAOSg+WFyUCh/sAG7JB+IXdHTgLWDEe933s3HAWTPpW7yr/xC9hiLNi0ZU9GjaPkEh5VUw/aAn0nEeseiRKnGLNOAuPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oVhBFua9cj0KkxAtYooBIQOJPps8trazJ609WYPcJN0=;
 b=bv+6DuMp4fKblIKKDegcBieXZSq9UkROtDn6+aRyeMANXuluiVFr4U2ERKyBNtm/8NLtw2azr3qX7iP5dnetrfHfFsbMiHjSo/WWKtoejkydHKICCFySk+gXn/WdOnyuIz+pW2NUqOOk4jhB3LFC5VaY7fM8LX0/chZC2H/HBNIa7HwMOWsJ/PDMmVx5aXRtGQuunTjc6So68DQS9VQ+0UJM2ByiCzdTMRsepDNL6ha5katf5hG/XZ3RFvToVvvryaYH1umu2UcYFi1MeW6TVXpndmpf/ZcdSxOuZjUzRMQd7IhIzaf/p9+m9OYLpmd7kR3x3adTheEAm2JSeqGtrQ==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYCPR01MB10492.jpnprd01.prod.outlook.com
 (2603:1096:400:304::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 09:41:15 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:41:15 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "26031212468@stu.xidian.edu.cn" <26031212468@stu.xidian.edu.cn>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron
	<nkapron@google.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Vineet Thakran <vineet789thakran@gmail.com>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>, Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH v3 0/2] usb: gadget: protect configfs strings across bind
 and teardown
Thread-Topic: [PATCH v3 0/2] usb: gadget: protect configfs strings across bind
 and teardown
Thread-Index: AQHdjGiEZJ3NXIOXVUCENd50n6t0G7dd2ASA
Date: Tue, 15 Dec 2026 09:41:15 +0000
Message-ID: <20261215094111.20760-1-tkdkei@outlook.jp>
References: <20261214152141.35250-1-tkdkei@outlook.jp>
 <20261215074701.2410546-1-26031212468@stu.xidian.edu.cn>
In-Reply-To: <20261215074701.2410546-1-26031212468@stu.xidian.edu.cn>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYCPR01MB10492:EE_
x-ms-office365-filtering-correlation-id: 3dc6c34b-fe12-4ded-ea73-08df5a8f9036
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|55001999006|4140399003|24021099003|8062599012|19110799012|8060799015|31061999003|38102599003|15080799012|25031999004|40105399003|102099032|440099028|3412199025|26104999009;
x-microsoft-antispam-message-info:
 =?utf-8?B?WUJod0F6K1FzTlBQRHpnRDJWWGk2aUdvcUtTamllL1VNZFRiNXhCVzRIdklq?=
 =?utf-8?B?K2JGLytyTm9SS0F5bkFIWmN5MStkNDBXZ2lsMjh3by9QN1lzZWdFUTR3aUR5?=
 =?utf-8?B?dE8yNGdBUnJRWi9WbDd0d1dwUXpvckx5bEw1QmxqY3lYYUYxSEtWSDQ4S2xE?=
 =?utf-8?B?Tm10bnBtakI4L0lpNE5NKzRjQXFkWkxoamhlTDVoRG9JS1ZMcDRDaVU4QUFF?=
 =?utf-8?B?bWxySmhNcHJtZ2Z5bjFyQmpJRmdJSkhYQm1tU3VoYU5La3dFVTdQZXRnUE1X?=
 =?utf-8?B?UWNlaTFGaGJrZ09DbitCazhDYlFCb3o3eU13T1QzSHhFTWtPeHNhLy9SbzVu?=
 =?utf-8?B?L2VoTkhYUU4rSkZGUFRYMEhWTlBXVWlCN0Q0RXpvZzkwbGhDNWllbHZFV1Vu?=
 =?utf-8?B?cFp0dyt0U2NuVW5JWmtVMU5ZL3JiN0FiZUlBRWlTdCtoNGJjRDk0U3BRU0xx?=
 =?utf-8?B?dUp1a2NMbjhhU0l3NG9weTZ0NFNRdERTRWlCbzBGc0ZUV1p4YnBjZTJRRGd4?=
 =?utf-8?B?VFRHYzRWU2VxWHRrU0tmZkhzWHRPNFBRRnhMZmJaNS82RkxzWDNaV3FlQ09X?=
 =?utf-8?B?VU43M3hUSnovRDJ3cWlhQkZkVktGbVE2TFRxMG90MlhsdFRKZ296R2FLREh4?=
 =?utf-8?B?WHh2WHQ1SWNkZlFtLzBFN0pJbWNxSDZ5QVNld2R1T2c2cHdkK05YMnRlTkZs?=
 =?utf-8?B?d3J1MXZSUlVpR1owQjJQaXd5eW1tVXFMaWlWVkJTTzVLTEF0c2EwTDNOaVd0?=
 =?utf-8?B?Q1hES1grUE9aMXZCbEpvZXQxU29aMHZoNzJhb1JqdXFWOHpIS0k4d1F1Q2Y2?=
 =?utf-8?B?RjlpcE9ubmxBL1NFdnJJUjdGNWgyZUZLYjZXaW1rbnNveUhPTjl4UHlzdWZv?=
 =?utf-8?B?b1RYT2sxTEpaWWZoaGdqMlpGUGRNdy80YmQzSk1FZ0g4OGhGR3JOMFJsRlIx?=
 =?utf-8?B?R0xKbi9LeDZGZ25tYThQU2NheGJ5Y09GQnNxcmZQQzJlYUVnWm5rZWNNZFZM?=
 =?utf-8?B?MkY4S3IwQ1JSMVJBaGFBWlZnTWlab3ViYVIxdkR2Slk0NUR4MXhZeHBGeU1W?=
 =?utf-8?B?K3E1c3pESUdST2FwVkFhcmdOY3FKbnllUXRtME1tOWw3V2Z2bjBBd1RHQTRz?=
 =?utf-8?B?ZWFPN2M2R09QVG5aVDM5RFFiMVFaTndhbmQ4Q0JGeXJwdnlzK1BKWFNoWDVj?=
 =?utf-8?B?THdVSjFUOFVNNWxrVWYxMGJhVjBhUHI3Z0tLbHpDL3dsbVB0UHhkbXZVMEI2?=
 =?utf-8?B?TXBWaWtUL3F5NzIvbHJVZ3RnOGY5MFhleHZtU1RjZXM5U0ZhY0owblFhSDdW?=
 =?utf-8?B?cW1kSG9HYkpua1hjbHZuTHR4WU1PNmxoWjBvRVVxT05jUTFtYjVYb0dxTkgr?=
 =?utf-8?Q?pKqLzTP2R3kDur+XsktuDO9L0j7j7AKE=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UXQ3T3F2MDBVN3pkRFBRc3YwWmxUL1lYckFyaVZsWWVTbXdmOVZwOVU1bVVo?=
 =?utf-8?B?VkdpWkp3akR6UERCNXFYb3lPUXdiNDJLOFFpQndnSHVOMU1CRFRtekhjeDEy?=
 =?utf-8?B?OWpBYkVxc1JGaHkzbzE0VG8yL3QreXZaSDFreFB0TXhQaFdlaXllM1MyZ3Fl?=
 =?utf-8?B?ayt6b0RrbndRRXBSN2w3TlZmYVZtTi9rN085WUpBTFFrUWZYMGl6RjhJaEJW?=
 =?utf-8?B?NVNnQ01HdFBPcS9WWjFDOUhEbjdHTldvaTVCeXJFcXlRdWxjOWF3UjlLVUR2?=
 =?utf-8?B?WnBOL1NSV2J0K0Y4TUV4QnluNXJRS2szNWtkWnZHQVVRRUEzU3UvdmlTVjJl?=
 =?utf-8?B?cTNVT3NVWGhLcU5RYlRrVGl6cUVTV2xTMzZKQzV6L1laU1JqZGRxNHhSbHl3?=
 =?utf-8?B?M01HRjRBZ20yYVNQRjk5MUs5MjR2TVVwUGw2eWRtUlhyZFcvWlphdzVPY0Zy?=
 =?utf-8?B?VmJyOWRCaEpCNFFaWWphNTl5dXgrRjFCL29LWjJld20rUFNkTVZ1VDVlc05t?=
 =?utf-8?B?Vkt6N1RtcTYydmVIaTdlWWs5V05zWW5NNnVESXFYVUR5Qm4vSWQ3UDVZb3ZI?=
 =?utf-8?B?dzZoYWNTL3RBVjV3dDV4dDJ2VEd3WURnd29HSFhaOG9QQUNVMUlzVjNTY3ZE?=
 =?utf-8?B?MFRycW0vN2tTVnNVOHpETGVhdTA0ZFFTbFI3a1lSc3pHczZBVXdCeit5d2RX?=
 =?utf-8?B?Wnh5dStseU1xR1h3amt4cmRVNmxyM0FueTN5ZzVjZUptcXdDVWMrYklRTUJY?=
 =?utf-8?B?VjJpWUlhTjU4MjFicjUzaXJtNFQ2bmJpcmlPSWF3UjBQT1BmczExWFJjcDZI?=
 =?utf-8?B?MXlNMy9HZUgvclkzYnhBVDJSekdWNjlLWjExQTliOFRUa0M5OUVzd3dxaXY5?=
 =?utf-8?B?bExsM2tGOENDTi9Kc05xc1pmQUg1Q3ZubEV0SEFCc1hQUlZOLzNNZGhzM3ZP?=
 =?utf-8?B?RnpsQnpzN1crdGZqbXZJdUpqQng3d0wzZGZoeGM2eWsySDZ4MkR0VnNJdzZu?=
 =?utf-8?B?V0hhNllpRkVGbWdZajdoUGtFZHNpdWhZRlhDQW5kSXlIVTRqSzExa1dPZzZG?=
 =?utf-8?B?aUdtUUtzSUovQXMzcWRJRDdoWHFacUw0UGNWMXFUcnlVTHQwUTFRZDFKbEZq?=
 =?utf-8?B?MVArd1V0N25YUjJ2TlFmVzBKRzdRb01ZbjJKeUN4NGp0V0JRckhnanNJdXRJ?=
 =?utf-8?B?YWZoeVFEN1dBejFKblQ0dGlMU2YyN1Zhcnl1TTl5TXVYSGpGQWFKUHhiUGY1?=
 =?utf-8?B?T3VvUWc3c0xGbWJPQnNzUGR4MzZYLzhkclI3TEpIOUN5TG81bk1nNTJsK1Zz?=
 =?utf-8?B?Q3lBK2UwVmtrMG0raWJjNGs5SEZINEhaZ05IemtMNEE2TXF3UGQ1NTY2dVlo?=
 =?utf-8?B?WUlidmVwYUdtb29VRHRPT1VUanljZDZxSXZXVzJqai9WdUNZN3pJK1VlUTNH?=
 =?utf-8?B?dHRrTTFJSXZmYk45NllBaksveGs5Qldld1JJTmxyK0ljT3puQjN4QmdpN2tO?=
 =?utf-8?B?ZzRxMlNXc0xuSHVHME9wQm1YNUVWeTBTTG1DNTBuMnZKSzFrdWFOSXg0NDJ1?=
 =?utf-8?B?SldCcEZTL3g2Wk44d3Vxek9nU2VPN2lieUtvQWFmMmp3NVhtbEFiM1lXZ05S?=
 =?utf-8?B?MkRodkplSDJ6MXptN1d1cXBIbGd5bDgzWGp1a1JOcXBzazJ5KytlRnRtWDZI?=
 =?utf-8?B?Nnl1ZTRuV3h1MHZRVEY0eVNjR3ptRGwxeUdyTGdoaFBsZ3pPWTJSdmVRc0Rx?=
 =?utf-8?B?Q2sycXNtNWU2VkQ3MG5qaVR6Ukptc2hJTDl0STFsbzJFRU1PbmtGOEx6REdY?=
 =?utf-8?Q?kFiQHmIZQ0+HkoOYmmZpWFN6pJYGdV3+fnchw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C4A7ED3B3BE5154DABC7B8EA78C8E73A@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dc6c34b-fe12-4ded-ea73-08df5a8f9036
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 09:41:15.6108
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10492

SGkgSGFvbGksCgpUaGFua3MgZm9yIHB1dHRpbmcgdGhlIGNvbmZpZ2ZzIGFuZCBVVkMgY2hhbmdl
cyB0b2dldGhlci4KCkkgdHJpZWQgYXBwbHlpbmcgdGhlIHNlcmllcyB0byB1c2ItdGVzdGluZyBh
dCAxMmE1ZjA4ZDJkZjAuIEJvdGgKcGF0Y2hlcyBhcHBseSB0byB2Ny40LXJjNSwgYnV0IG5vdCB0
byB1c2ItdGVzdGluZy4gUGF0Y2ggMS8yIGZhaWxzCmFyb3VuZCBnYWRnZXRfc3RyaW5nX2F0dHJz
IGJlY2F1c2UgdXNiLXRlc3Rpbmcgbm93IHVzZXMgYSBjb25zdCBhcnJheQphbmQgLmN0X2F0dHJz
X2NvbnN0LiBQYXRjaCAyLzIgZmFpbHMgaW4gZl91dmMuYyBhZnRlciB0aGUgb3B0cy0+bG9jawpz
Y29wZWRfZ3VhcmQgY2hhbmdlLgoKV2hlbiByZWJhc2luZyAyLzIsIHBsZWFzZSBrZWVwIHRoZSBJ
QUQvVlMgc3RyaW5nIHBvaW50ZXIgcmVhZHMgdW5kZXIKb3B0cy0+bG9jay4gSW4gdXNiLXRlc3Rp
bmcgdGhlIHNjb3BlZF9ndWFyZCBjb3ZlcnMgdGhlIFhVIGxvb2t1cCBvbmx5Owp0aGUgSUFEL1ZT
IHJlYWRzIGFyZSBvdXRzaWRlIGl0LiB1dmNfZnVuY19hbGxvd19saW5rKCkgYW5kCnV2Y19mdW5j
X2Ryb3BfbGluaygpIGNoYW5nZSB0aG9zZSBwb2ludGVycyB1bmRlciBvcHRzLT5sb2NrLgoKQ291
bGQgeW91IHJlYmFzZSB0aGUgc2VyaWVzIG9uIHVzYi10ZXN0aW5nPyBJIGNhbiByZXJ1biB0aGUg
c3lzZnMgcmViaW5kCnRlc3Qgb24gdGhlIHVwZGF0ZWQgdmVyc2lvbi4KClRoYW5rcywKS2Vpc3Vr
ZQo=
