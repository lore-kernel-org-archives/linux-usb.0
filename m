Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479398;
	b=K4TkWxiFSUaIoT8hzTu0TZuQINOq+zwHrDvg3fjrAWkeFv2niDnpta+vjIKOs/ugkcsU
	 9bSnAgPEX1uRq7oTxlUtWSw8iDSK+u9w9oRl0S5V5z1gJ1c473Difx4+37oDjukeq9OCN
	 N6Bk5EBcp+gViEMRPZrznSn4qYcZLHaI/+BNiLDb/bVvAPWwpGmBn+oUAIK+NuFH3krmj
	 Nrfxfvw94uJn6ga0Z3u6CYiSK8h09LIJJ6i+7/jNk6SVXGPi25c91NPELPgk1HKL/LU0H
	 J/zvebpSrb3yNlg+sBgjm+42Bo4LuUp50sCDoCh+laXgj4aWzbfnKg/aOt6DUtBtNrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479398;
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
	bh=e+iBYM1R3Bu8iYUuGNWXTg8L+FmuTYqktBoV5iYn35k=;
	b=1mTkH8xRwTARG3vW8VGdxK/VrSiLzvtnaNLBA00fnsVt4JnfbuMh3LWTYViq5Ps628NB
	 dvxJh97KC0BWi1jy2eGxqtl897Ns5IEyECzNOZ24oeTRUNktjl7/tawzYMijxE1FKmdrz
	 5j8Jx3jL62R+sxwrwTHaWSVMJcGh459asFOvVUuT+ghSfN+6tVEr2GVhqn9ItBqpMgl6f
	 dt+RdX4Xn9WFpO1MpSCP9Cv0+8IKkHfV+KnixcZKtqPEXpmz8liu0q2vLJ2Dhahh95Xvf
	 NTGbfxAbJlbZF0YF3XtfpikoVSIJ1NVtzHBYYhVqUIuTMpr5bodt+1oST6oUHSGKx1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=VgYyrQVA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.15
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011015.outbound.protection.outlook.com [52.103.66.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A380606A322;
	Thu, 17 Dec 2026 03:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A380606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=VgYyrQVA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rJcY3rX69ud8nEP9p5lHhggH0LqGPIFPJgmDEdK0QRt6WeVCRWXk2fj4JMgtTWS2wQjCtYl6AeQSispPUfFQC5NRuyFuLBvb2FAQxa6VLXbUxSPJ2xFYHU2DS2xNttJKVG1a9AQBcLUTwc1sfwo359IB/tdWY7EH08U3RqJvkKXc6WvL4HtaS0IkOiesxWRH8Qyh00IjpYWvhHLLX8ky6Vdw1TEWxDhEYMTlPDSBssxxJPKsinSzcIiimlM/0BC3tE6khJ7D22Es3XvJrTcKrUXY+0LuMQU4s7KU6Qss8JN35Uogr+/V4upO+3N8PVEH50UgGMD9IlRFWS0Y464+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e+iBYM1R3Bu8iYUuGNWXTg8L+FmuTYqktBoV5iYn35k=;
 b=SBFY58LL9r1hG0iY5V+DHMSSweBNyGjUYj6NJuPLVBYVVNkha77KWFSxgMD+a+Io+jz3HHwWkM+KboSQJ1i8X5jXDiLHpUAzkFxbNf1gtXyKURoXmWVLqIzX8bI+sszbjlGx0nszDuFNFQNsUWJ/5pmzCOTZVS98SyhZpXsgM8exXKUIv2NfaYIZqFP6XTHbp4f/8mVsUT94/jBvWChgReQUgHSutzRpoAkNGpyPt3KdHqf9nIfMk82eBTR5uSPm4O+CciD8ZMEuqDmGU056bG5LKj2DVSAJDtakwWNiEyMLaEJ6u5pTW5DPMbmoWONs5f05dSLwUkHJAnGQeH9aCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e+iBYM1R3Bu8iYUuGNWXTg8L+FmuTYqktBoV5iYn35k=;
 b=VgYyrQVAOrkL8IvkTC/in/qEo01fP1VMsvZmUcdPGZ9lOzZlA+hzfEjVTnK+uT8UxVeO67dT7ETyqaUUVCoCLl0vwLzQHaDK+cVMr569m87tj1bh4woBuzeKlTtkf9kPJ/tI/gfxSy1RRXRRkbMobUJZSXR1AA5T0XC67mtlwmnL/+1faHhy/57mLA4N9GbRVZUPfoQWLBIlXlpzvpvW++dUr48SSgB9YLd3Ur+Ufjg1NCtGBsQOQmCiICzhFFp//rerrtPDUkNz0bgV7QEUp0tocZQ7X6DLSUzTckS3cGdEWi5JkIxazuM+JpSOxyId6JTv7d3jYuOVTnHEGImyWQ==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB440750.jpnprd01.prod.outlook.com
 (2603:1096:604:82c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:49:54 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 03:49:54 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "26031212468@stu.xidian.edu.cn" <26031212468@stu.xidian.edu.cn>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron
	<nkapron@google.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
	"syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com"
	<syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com>, Vineet Thakran
	<vineet789thakran@gmail.com>, Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at
 bind time
Thread-Topic: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at
 bind time
Thread-Index: AQHdjWWNMTNsxIXlJUSHvNr65thNZrdgmIuA
Date: Thu, 17 Dec 2026 03:49:52 +0000
Message-ID: <20261217034951.59871-1-tkdkei@outlook.jp>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
 <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
 <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
In-Reply-To: <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS7PR01MB440750:EE_
x-ms-office365-filtering-correlation-id: 178ce28d-4a1c-4f14-c535-08df5bf0cf5e
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|4140399003|25010399006|8060799015|19110799012|8062599012|31061999003|15080799012|38102599003|25031999004|24021099003|55001999006|40105399003|102099032|3412199025|440099028|26104999009;
x-microsoft-antispam-message-info:
 =?utf-8?B?bVIyZGc2WTRYeHYvbmFmbXNGUzJkeEdJcjNxOG9zK3J4aFpyQjFOV0RaVzBn?=
 =?utf-8?B?RmZjT0hma2pqQ2xaWlF1QXA1NUJucWdIOWE1ZHRtM1EvUXpsNGNtaGFZRFg2?=
 =?utf-8?B?U0NVbEQzU1ZXMGZjdGJLYUdEQ3FzNVpkZGZjNlhnYkl2aTYvMzUrUW9iNGN1?=
 =?utf-8?B?NmRhMGQ3RERpV0xRT0JjRUl3VVNjRUFMMkNESnVkcGRrNlZvbkMxcTFiZytK?=
 =?utf-8?B?YjZiYS9wb2ZVZXpGQ2Fad0sweDIyMVBjMEE1REFRaGxLc2ZDZm9QV2ZvZ2ZX?=
 =?utf-8?B?bnowcHBhVTFnenRkTlNzbGl3aTY4RUFhS3FWOFV1dUtDSDVRN01hNFFUOUJH?=
 =?utf-8?B?VDVMNTI5eFp5bDJiRUFlSENyQkxJMDVNVk1BTkNvcStubWp6MUx4MTFRdFNv?=
 =?utf-8?B?MndSUWo4NXBtanh5UVhicm82NS9DWnVSVmE4azkzeEZjeVVORGlOc2R1ODYx?=
 =?utf-8?B?d1l4YXNLNE9TOFBmcWFpS0NDZXl2OWl2dTZDb2pUanZqaG5zazB0dEZSNFg3?=
 =?utf-8?B?SDdGdUpsRGhabXZ0aTBUTmF6T0kzVlFVckVHZWQ2Qnd5eENmTjRPOUh2UVBN?=
 =?utf-8?B?ZDFHMDMrTWRhdURldDFQWlJ1c05UbmRxNk5pU0FUNjJFc2d6MlpDS0xiMkQy?=
 =?utf-8?B?K0JqN3RQQmZjOGxDem5BbFVUNWkrTjBRMFFBM1puU1lwQ29mRUhzOWpyS0RP?=
 =?utf-8?B?azh6V2g2Zm9OQU5Gc3VoYlhYWE5GZUNkanlkMmpSYzExL1NuUWY1VnRtSk1B?=
 =?utf-8?B?K0pyUWdDdS9LK3l0RXpCeDlmc1dyNk0xM1hXM2tiZ3FCTldKWHJGSHlTV0FQ?=
 =?utf-8?B?aUpVTnZMZlM2bHdqdHFabXFtWjZEcmpjS1BobE1HdHd0K3BQSW9lNnFxRm5v?=
 =?utf-8?B?T2wrZlBxVlNDTmZTdVpRSG1zeXFiOW1ieVFUQ1lDbVppemlyN1NVRWthanFY?=
 =?utf-8?B?cW85d2R6aldiM0pRd21aZzdQRk50U0psVXFnREhYZE1Od1c4THRHZ1lwTUxa?=
 =?utf-8?B?c1YwSlYvVlk5ZWR4bFVyNHhQdXhCZW5FMXFhTVY5UEJ5WXFFcEp6QjFlRjhn?=
 =?utf-8?B?a1p6ZDcvWWlMSVE1YmpLV1hhdnZtU0hMTVdsQWdDZWVQNDllcllLbGw4MC9t?=
 =?utf-8?B?YzZIRXpCS251UElEL3gzeklHbHpqTHNXUFNLU1d5dG95TGw4a25DaFNCcFNS?=
 =?utf-8?B?TmtZL0hKVTRKMk94d3F6R2hEMjJVNFhUSkF0VlRscFFyZ0tTY2IxNzlLVjlE?=
 =?utf-8?B?R012ZllLRVgzN3JQT1VnMTFTRFkyNjBGWnJBVHV6NkdHakJXSHk1MWdZcC9y?=
 =?utf-8?B?SnlqVE5uRFd3OXZPYkhuK215b2FmWE1ZYU5NczA4VERmZzVBaUJOd212MXdk?=
 =?utf-8?B?SldzTTNCdzNrV2c9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L3FUV0Fnc0k2UVFYVGdqUWVPeGVUY2Z2OUp5TFZJVjJzQy9pMHVaTWpYK05x?=
 =?utf-8?B?bmhZZ3lrbXdLVkwzRFpweXlYay9uQXdjSmVKenQrUllLTnkvMzdGbk5ZeTcy?=
 =?utf-8?B?bTcvZk5aWDcvejYwWHZ3RlFyNjVabkxFTjNxZmYwZlEwQ2gzVXM3dzQ4Z2Zz?=
 =?utf-8?B?MXlwdGNGWnZDdmVKOUQ1VmVRQ2hobXorcFE5cUp6NVlpMVg3UGI3WlRic3k0?=
 =?utf-8?B?K3FJMnpIbUs3c2k3cjN6NDdVQW9uU1RQOElVTVdBN0hKSjhaOWwxdkd1aHE3?=
 =?utf-8?B?ZzBtaGZsRWtUU0t3NHlpcy9XanZvbktHN2o2SmxyS2U5ejdab3o4WUU5WjRj?=
 =?utf-8?B?QlNWNzZLNGYwY1V1UlhaN0JEbVpyWkRvUm81K2QzZVpDV2xPZ09kZUtZMVdX?=
 =?utf-8?B?VVduWVMxY0dFRzBocTBDNmVWaTJUZXF5bXdIMVFKbERYVDJvUVRyV1FSUWNu?=
 =?utf-8?B?cW9Dd29TVDhlaGVUU2J5ZG5BMU01S2VocE5NbzBYZk9UTHRPQkp1TE9qd2ZQ?=
 =?utf-8?B?ditMUnVycnEzRHJGMjB4eElRRW9EME9IM3l0UnYrS3o4bEVjTG9CN04ya2E5?=
 =?utf-8?B?N1BJL2hkZldlWEI4Rk5VcFlDNVloSDhGY0g3bTcrL2RVQUhNVXRwKzkrRGY5?=
 =?utf-8?B?UFJncVZrbGFSYUY2a3dSREUwQ3ZWL1BLbEt0SGp5ZzNFQUhmajhEUmpsUjRM?=
 =?utf-8?B?NFpLamlzR3d0azBlS3pWQm9xeFM3Mi9xbElSRHdod0VSTVIwUytqOTJjaG9C?=
 =?utf-8?B?dkIzUldYT3BDWnY5Qlo1NE5tQU50eDFCU0dJUHpKc3dhNDRLZW1YamJMRDFQ?=
 =?utf-8?B?akFRaVp4WEhQelhCbklvNWd1VXpFdUZSdVVXeW1STlpIMk0xdDdFVnFQTWlN?=
 =?utf-8?B?Y1ExRzZVeUMycGNXWk8xSjU2dGl0SmlmanFJOFBWWVh0bjViVnZoNTFnN2sx?=
 =?utf-8?B?cXY1S1ZnR3JlY3VyYzBCN0JucC8vVWJYS0xVNk5udXlrUDhrelhOWlM2RzBy?=
 =?utf-8?B?TmVRR0loa05abi8vbHZRS0NWNStHdXIwOEVaVjZsVVkvTjJaMVgyaXpxckRm?=
 =?utf-8?B?WVM2c2YrRkxtak51Q282YVUxei9icHR3NXByNVdaMG5NcHYzRGl0cDY1RXBC?=
 =?utf-8?B?bjI5RTJpS0x2cVdpMEF2UWNwMEM2VFY0R3pLSlV6Sk9ZOGRwOXZ2VWNZeGhl?=
 =?utf-8?B?dm5OU0hoMTB3MTlCelhVYVUwK3MwRjZlemNIRGg5VCtJMG9aZm9OTkZBTEZR?=
 =?utf-8?B?bmc3YzNtWTdqa054RGkrc1BTTmc0VmdvNktsS2wzTnlVRmMwYlU3Q3RoL1Ey?=
 =?utf-8?B?MkNKdm04VytCUDgySkh3N3AySlRrNkpVd3hUTE9jZEwwMG4wNDNoQUxxay90?=
 =?utf-8?B?aW5WUUMrb1VzUjlhOXloMkp5Q2VvbktkYVEwQXZpWHRVdzlYYkhRQnBSVlk4?=
 =?utf-8?B?ckt2WE9tMzI3d1gxanUvMnovcTAvdlROUlVnU2FiWWZSNHpSeVNIbDlsc2gy?=
 =?utf-8?B?cDRRL2w4Z3U5S1FDWjVVV1d0bERlN0ZhSVFyaTNISHZ6ZFUyVFJ6cURLa1FX?=
 =?utf-8?B?Q0djekpOZmxPbjFrUkNGQUpvOEVNeXZ5dW0zbGcxVTAxUXFuWXdWeEVUVEg4?=
 =?utf-8?B?U0U1L1ZzYTVmR29pY2NpOTVkS1ZUbmRBV0ZqZjBCRC8zelZyMVp4ejZPMWJU?=
 =?utf-8?B?MFpCWUMyYnBhNWJBL20wWUdWWlRDNjJGcU92MGFkY1JuSkZmSzg4NmNNODdp?=
 =?utf-8?B?ZGM5RFNLVEUzbEkvVklNRlhhUmRRRlRpS2hwaEpmbXNScEF4NlpPTkUwV0Q3?=
 =?utf-8?Q?/0dAhqiwcXJ03x+Ks1N1eCc33meazQDVx3IuE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <43E7B024D1B5BD4EB50C48A8627FFF5A@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 178ce28d-4a1c-4f14-c535-08df5bf0cf5e
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 03:49:52.9580
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB440750

SGkgSGFvbGksCgpPbiBXZWQsIERlYyAxNiwgMjAyNiBhdCAyMTo1ODowNSArMDgwMCwgSGFvbGkg
Wmhhbmcgd3JvdGU6Cj4gU3RvcmUgcG9pbnRlcnMgdG8gdGhlIGxpbmtlZCBzdHJpbmdzIGFuZCBy
ZWFkIHRoZWlyIGN1cnJlbnQgSURzIHdoaWxlCj4gYmluZGluZy4gUHJvdGVjdCBwb2ludGVyIHVw
ZGF0ZXMgYW5kIGFsbCBYVSwgSUFELCBhbmQgVlMgcG9pbnRlciByZWFkcyB3aXRoCj4gb3B0cy0+
bG9jaywgYW5kIGtlZXAgZWFjaCBjb25maWdmcyBzdHJpbmcgaXRlbSBhbGl2ZSB3aGlsZSBpdHMg
bGluayBleGlzdHMuCgpJIGNoZWNrZWQgdGhlIGxpbmtlZC1zdHJpbmcgbGlmZXRpbWUgYW5kIHRo
ZSBYVSwgSUFELCBhbmQgVlMgbG9va3Vwcy4KT24gYSBUaW5rZXIgQm9hcmQgM04sIHRoZSBMaW51
eCBob3N0IHJlYWQgdGhlIGludGVuZGVkIElBRCBhbmQgVlMKc3RyaW5ncyBib3RoIGJlZm9yZSBh
bmQgYWZ0ZXIgYW4gdW5saW5rZWQgc3RyaW5nIHdhcyByZW1vdmVkIGFuZCB0aGVpcgpjb25maWdm
cyBJRHMgY2hhbmdlZC4gSSBkaWQgbm90IHRlc3QgWFUgc3RyaW5ncyBvbiBoYXJkd2FyZS4KClRl
c3RlZC1ieTogS2Vpc3VrZSBUc3VrdWRhIDx0a2RrZWlAb3V0bG9vay5qcD4KUmV2aWV3ZWQtYnk6
IEtlaXN1a2UgVHN1a3VkYSA8dGtka2VpQG91dGxvb2suanA+CgpUaGFua3MsCktlaXN1a2UK
