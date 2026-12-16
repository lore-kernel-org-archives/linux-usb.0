Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397722;
	b=c2kkueaEpWZVtX7KfFgJ8OKK75ncrw22cqyU4UZ73BCoRZ28WrFq18gOKfV8fDXovR0h
	 HBbd1tWcJpE936SHV6DEgjIwmaTqVQ+PEcQ0uCuT68/lQsenA0fN36goy687cQv176RsH
	 GxMzfucFjvdFI9k2BCKCFqPNpzfEOCLsehxdb2njde8lWc721eJbtjzFmVptC2kDqMPW5
	 Rpw5hvirsFNj31Ggvf0LzFjaPStSsb+UVrC5iKU6hNqkkB0Q/Q4iDWCKPJfxvAO40HhXD
	 M401lwZrusa0LWfvp839ab+qUnYe2pYJKLhRtADg5W+F8E+NVmboGKwEtots9Wunj1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=eNAmRayGVM81/QAwTAa7DhylRyqGzDZU2PsW2RetO9s=;
	b=GUSn1KjAw04IW1T1nl/1cBSHfNrvSTh4RZUqBPRHx76h93Kb4Lw4St4y2pGZAlxtcDmH
	 zk2LR06iweySsbP/j2ip5UKRsEXQGgS4WAIeI0W1nMYZct6jChmtrg7HYcvdiJUJPXy8O
	 GbFK8vKQVme3tJA4X6QLpQ8ruXKkJJyqE3sHcbLbHYAaLwcut4FENxDGTKpkTR/uFqkM/
	 hzas2RrOjf/NjsEpIMCrXZ8RfiyknioWsVUMRJ5osUHOOL9CPc5xu44ophjybHm3D+gE1
	 Pd/6SpBoRJu6fUag15HXlRwNI6HJP95VrTE6P7E7Lxb8MBe7JZrX1MJZCfUC/QpUZAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=CdxI5Ecu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.2
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010002.outbound.protection.outlook.com [52.103.43.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FC0606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 05:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=CdxI5Ecu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YJSdoG0jw4mLs6V711g1ckvScsoU0WO9V0Z04BB1ZojQNnZ+xRy2EMarnrE2wZBCFoS9sTrvIYNN+OgYUqLaMSSH6lRHtrW2/8IP+9dUDWhNOH3mshaK1BxU9zH7XAHQaDqd68MvsT6o2BRnW3scNw+x+yv5EKPfsemNEVgzZA7kUQBN+NdkPeS4vVbzAq6m/w0Z/Ppl5iLGLVm3FwAsacaEVp9HbI/MRcHTeLY9Uko48iWTA/sJjWnYBgqgHo+ErY/M/wC4pzptjTyN2nYNfq5Q/L2K2Ija8ZGR3bumONOcnHNrxOCZNS/z6/M1UHC8KyEGgjqaLHOwePgDEr8gYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eNAmRayGVM81/QAwTAa7DhylRyqGzDZU2PsW2RetO9s=;
 b=gttfyaxShgBV8JVPKavaVn4XhdAcBUVxXJ9Sfi2nh12c2hC/sqpeZkzNyRPrxMNYW9rkYIWZdfh1n+rbS2blAcBfoH9RboE3+wC9YonGL8QExz3S+cenaNeJv90RcrE707eHXWfed1oGfbyhkQNm1cfIrWI9XGdl7JYsNwyTLu1Hc1S4vfkA3ZwLkLfk4gsb2j8dvWQZjNex3oiaIe+vxrHCIm6qocA1fvfbt6PKKc85U3t8s7viin20eCQGFXYxQMsnItTKy3oAqMwgp5mguBrTZA3nveDQelLoDmdXos4yiGxSupPv7OKx4KgEm72gvKFmmtaUEpahQpSOGudORg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eNAmRayGVM81/QAwTAa7DhylRyqGzDZU2PsW2RetO9s=;
 b=CdxI5Ecu0FIgQJI6QSrNkKc/IYle9dh4P0EPADrFy9hdg+I/S1fiqGxjin0ariHHqhpaj7gW99stdyHIirki5sDgMPTluRffTCSC+a/rX6cnncfxxiQ9yrXi3VECd62MaEwvtZ9ZjCpVwmhrD9lAGNHonXJGFOEQ1H/c4CMzBi1Jsf4t+ptGBht/BKZdHhgA9X/kl6/NkWa6eMBRWkd6W/HK/gImO3OOVAA+dTdcV4lnPXCVZf07HqUVVgf+uAuyMauHoD4Hel55OZ0hjsI/09IkGDnGdZrDXl5aHMunz+tWMCLs3qPQ3ON7BAYKnJK+qRd4XezYd6AjvaCsrbhzfQ==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYWPR01MB10708.jpnprd01.prod.outlook.com
 (2603:1096:400:2a4::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 05:08:38 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 05:08:37 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"nkapron@google.com" <nkapron@google.com>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "mgr@kernel.org"
	<mgr@kernel.org>
Subject: [PATCH v2] usb: gadget: uvc: handle scatterlist allocation failure
Thread-Topic: [PATCH v2] usb: gadget: uvc: handle scatterlist allocation
 failure
Thread-Index: AQHdjRuCktNhWsiVY0qchTkY2D0jCw==
Date: Wed, 16 Dec 2026 05:08:37 +0000
Message-ID: <20261216050831.94847-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYWPR01MB10708:EE_
x-ms-office365-filtering-correlation-id: 4750f9b0-2c19-4bd9-2ff2-08df5b32a4a3
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|5062599005|41001999006|15080799012|24021099003|55001999006|25010399006|51005399006|31061999003|19110799012|8060799015|38102599003|8062599012|26104999009|4302099013|440099028|3412199025|102099032|12091999003|1602099012|10035399007|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?c3pHbWNiSWpQeVVoRXpzTDg5L1h4OXBRZ1FqTU5WeFo2VFBQdHg4dTNPbG9Z?=
 =?utf-8?B?b0dZN01BWjdLQi9qSWdDekxwOHFVM1ZCaEJRbjVHcWRBU0tNTmo5bS9UZmNH?=
 =?utf-8?B?N01NSEVUbjBMQmRMYUpYRnoyRnB0OENHdlViWFBWU0orcXZlWlVKOUFUaWNx?=
 =?utf-8?B?QklWOVJ4bER2V0MweHd6Rmd4cnBFdEQzOU4xUjB4akdNSzNGbVMyYi9mNUdt?=
 =?utf-8?B?OHQ0UHROYndWcGgvYlpOdXVkcE50N0t0ODZSb3VDUnlXY1JWakN6Uy9zZHNK?=
 =?utf-8?B?d3dNYlhjcTYrR0JvOU5JNkpLV2w3YU5PNTQyR1U4eWVHaEp3cCtvWDV1bXJn?=
 =?utf-8?B?K1BCRjNOOFR0M3NqdkZCMUFOaEVzY3RXNTNCcmVjNHNjYTZZNGlsRjVaMEM4?=
 =?utf-8?B?a2paSmFsVUNpTG9QQ1V0MHVZeEpSR1hsMTZMU1VteXQwbEV6RUpQT25RVmxj?=
 =?utf-8?B?MndUUGxsSWEySVBFdk5IdjBldSs4WWE4b2hJUDNOVThUT3liL0hFY0xXek5K?=
 =?utf-8?B?MkpVZXdORW1yL256WGZmYnR0RkVKNjNPNHBnVUVFZmxHQlN4MEVEaWxsVmhZ?=
 =?utf-8?B?YXNMeWxxVDMyY1RGeHV5SmZmTERPNUZzUlZPdzYxeGlsWCsxYmp5NmxZZXlk?=
 =?utf-8?B?ejFwMVRJcUtqVGJPWkxjY0ZYejhLN1ZLVkx3MTZMM1E3bjQzQytJMXkxN1hu?=
 =?utf-8?B?R2JZZWpZWG1mZUJzMkU5MEd1OFRnK3lhMnhqa3hXdjlxYlp3VDlTdlRZY2g3?=
 =?utf-8?B?VmgxaGVnNDlyQ04zMW1CMXYzdUpyYjhKc0FyNW1FUlAyUERNNjYxc09ZQkZR?=
 =?utf-8?B?d1NVNkcwNEpVNldPaEpMaVRxa1ZkWGEyS0J0MXM5bUNEWlE0SHE4T0Z5TFh1?=
 =?utf-8?B?a202Qnl0ZTVMbFF0anl3aEh5Rk1xYlRoUjNIdlU2Y09La3VxdmIyUU5ob0xa?=
 =?utf-8?B?N2Z0bVhUT3BlSDZUa3FmQUQzM21vcVR4TXhaR21uOGNoNU55NG9jZEZEUysv?=
 =?utf-8?B?VTBUR3R0UWVmMnRXUXd2V0M5eFhIV3JwbTRLZVplczFGLzBBdStqUlp6VER0?=
 =?utf-8?B?MlJtY3hzR2NOdjdmcTNvR3Y4QVlVT2hrTVBZWUg0aHo0ZGpyNTBnUVhNclNo?=
 =?utf-8?B?SXk4dnFhcUdUd1FwRnRMckQrOVpxZUxzMUVYNGJuR0J0WjVOWG9vSkQ2ZFZr?=
 =?utf-8?B?dm8vM2JBelBwSzNIYmxrTkVzemUvSFo4bVVvazVNWTJBc0JDSFV1V1k1WGU5?=
 =?utf-8?B?OUNZU3gzL2gxOTUvbjJxNW1FTFdsZWhUUVhkR3ZFbzJGVVBJNGpaSGZidlkv?=
 =?utf-8?B?MG1mQThKWHYwTy90b08wOURvY2ZQYjNsYzRUcUYrc1FSRWtQU3RZVkRyL1o1?=
 =?utf-8?B?aEZTdndISGcyZm5XN3FybktnQXpNU2dXS3l0UjFwQlVGUDRXM0szZ3RWZ01C?=
 =?utf-8?B?cW1VVVJaSlNuUytUOTVKK3RkSVhOQithMS9CMDMydHAzWmNEL3ZQazRJY01k?=
 =?utf-8?B?R2lvbG5WUXo0ZWRZS01ycnJ4RDBGdk1Gd3FhZEN6aHhhRzJIbDN5TDFCVHFj?=
 =?utf-8?Q?qGTOapWS6WFxwp5zKOa4monSY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YUhwZW5Gd2RCS0hHVGNoT1UvbzVuTFo2bjFDbkI5bTBDOW9zM0VBbHl6OWhz?=
 =?utf-8?B?RzdQb1gwTkhqSXA5cThybm50Tk5UVjRqQXNTanU5WWIyUk42dmNKRXl1ZGJk?=
 =?utf-8?B?L0xrM1FNdEtFRWViSmkrTCsxam9TZmRPdGZkeTFQeE5nVDQwR01GeHg0eWx5?=
 =?utf-8?B?L045LzJJSGlBS0lKdnVsWG41Y3Z6ZU93R2d2U1NXZ0dRdmZuTUpORGFsR0NM?=
 =?utf-8?B?NEtTMUcyUWRDK3pxb3NwM2krKzZMdmxSQkFrQSs4V1VXOW5ndFhZMFMxR0hS?=
 =?utf-8?B?eXd6SGxwRG4xL1dYWC9XN21CemtyWlZBa3RXWGlESWtOUENHMEpxS1dRcUNP?=
 =?utf-8?B?QzZyQ0hlZkRkUkxxQSttRU5sOGdWV2lkbTJiWGg3bGtLM3UyazhqRmhGc0g1?=
 =?utf-8?B?WmpkVnNBRnJCVjh6SE8rN2xwSHMycUUxMi8yRUhvem9wc3FRaFpweWRidGsx?=
 =?utf-8?B?ekkzRG8xRWgwTWpla1ZWK3dxa2VHS2NlbHlSNTllOTNBS0M3K2JtSkpwV0ZN?=
 =?utf-8?B?RDUxUEJxT285d3hsL3RhYmNoYU9peFh6RGhqWEhIcS9SVzdSSzU2NmY4UFZO?=
 =?utf-8?B?bFVwamNSNUx3ZE1oWE9meEN5aFhLZmN6Vk14d0lyNDdMeWFsMnlnVGRlNk93?=
 =?utf-8?B?c1ZIaXVEZ3I2S3ZyemtRdUFRUlp1SnVuYXk2dndTeEJrZWJZOXhCZndvOEpH?=
 =?utf-8?B?b2pzWXdZR2xYS1h6UzNhWXRPb3hsL2pQM2UwNUhVU2JkOUMwODBDQ0RDekQz?=
 =?utf-8?B?Wlpwai80b3FzV0NsNFM0R2NESW44Q3BHRlNuUHh2aUNucldrVWZsZklob3JQ?=
 =?utf-8?B?Q1BvMHI5THlRZGtJMG5zYmsxMDYvOVg5SjJtVkNNaWhlLzdFaUl5T3ZBNkwr?=
 =?utf-8?B?SEpRL0lHNks1cWZMSWtCTU8rcmRhdERWNUl6QzgyMXF5cGJyOVRWeW0xSnRC?=
 =?utf-8?B?cG1JcVhPSTVmL2hPTDZrRWoydUtMc2d0eHlhb1FjdDNvbVJya3d4ZWxGMmRV?=
 =?utf-8?B?dURNQXhVcm9qTk9TZUNNOWQwb2VVaFo5ajlmTHd5NnBTYUx1T3N2MVU0ZFZT?=
 =?utf-8?B?a0gya0tZbG1lQkdnak9xaVpGNTlCTFl3YkRTMzB2aXNHckU5Y1p0Y1M1cHZ1?=
 =?utf-8?B?QTB0YU9MWEhmRVhUWGJDRUppYkxCeFVOcTJLYndsSmNEK2w5NTJna1RKclJi?=
 =?utf-8?B?dmdmNEU4dTRvRzR0a3R4bW1pV2tpWXFKVVpQQ1cvbXJTOUhWN1JWTExrSlcw?=
 =?utf-8?B?KzFlNG5pSWtTMWowTzBGSzIrQnRQZDJKOEUwK2ZQODg4emlDYWhnaVpiTklT?=
 =?utf-8?B?RGpSREFnWWFPYW5nT2JnNEZpc2piMFN4VmJvaEsxRStsZ29jWjhCenQ2VDY5?=
 =?utf-8?B?OHF5ckxibHRNRks3R3JNM2kvZFZlcVlzVUNNMVR6L2tNZ3NZY3hMcU1USFFz?=
 =?utf-8?B?ZGJUbk5pZXdIQnZOWXlMeTRGNTNkaWgrb3NQM0RmMmVTQUdRU1IxbXBHYkJW?=
 =?utf-8?B?elRJSVlEVWo2d1NCWFJ6YVRjQzFIeVZWNkdjVzNrUHRqaE9XcUZ3QnFEaGpM?=
 =?utf-8?B?RXEvbFhUdlhiNkFpMEhCS3ZKeFZYR3FEbDV5R0YxcFFRTXYvUkNvckFPeXNX?=
 =?utf-8?B?a0IzaFRVdm92ZUY5aG1SSTFYVGxIbVdBejU5ekV5RzdtZVkrUnpRUkZjQ3ZY?=
 =?utf-8?B?dm1YUVo0NHlXcnQ5YXR3ZTZxS0ExTlBKd1NlcmF1YjhYSTdBd2Jxc2hDdG5z?=
 =?utf-8?B?bHJUVUZaaThTcDB0TjhoM2xITVhXNjlkSDVDQUlpSkZuMlR1Z28vbXRzYUd1?=
 =?utf-8?Q?XrAodRHbS9clLmJdPbql9k3dmaQO/+H8h5NFs=3D?=
Content-Type: text/plain; charset="utf-8"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4750f9b0-2c19-4bd9-2ff2-08df5b32a4a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:08:37.7569
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB10708

dXZjX3ZpZGVvX2FsbG9jX3JlcXVlc3RzKCkgaWdub3JlcyBzZ19hbGxvY190YWJsZSgpIGZhaWx1
cmVzLiBJZiB0aGUKYWxsb2NhdGlvbiBmYWlscywgdXJlcS0+c2d0LnNnbCBpcyBOVUxMIGFuZCB1
cmVxLT5zZ3QubmVudHMgaXMgemVyby4KdXZjX3ZpZGVvX2VuY29kZV9pc29jX3NnKCkgdGhlbiBj
YWxscyBzZ19pbml0X3RhYmxlKCkgb24gdGhlIGVtcHR5CnRhYmxlLCBjYXVzaW5nIGEga2VybmVs
IGZhdWx0LgoKQWxsb2NhdGUgdGhlIHRhYmxlIG9ubHkgZm9yIHRoZSBpc29jaHJvbm91cyBTRyBl
bmNvZGVyIGFuZCBwcm9wYWdhdGUKYWxsb2NhdGlvbiBmYWlsdXJlcy4gQWxsb2NhdGUgcmVxdWVz
dHMgYmVmb3JlIHN0YXJ0aW5nIHRoZSB2YjIgcXVldWUKc28gdGhhdCBhIGZhaWxlZCBWSURJT0Nf
U1RSRUFNT04gbGVhdmVzIHF1ZXVlZCBidWZmZXJzIGludGFjdC4gUmVqZWN0ClNUUkVBTU9OIHdp
dGhvdXQgYWxsb2NhdGVkIGJ1ZmZlcnMgYmVmb3JlIGFsbG9jYXRpbmcgcmVxdWVzdHMuIFRoaXMK
a2VlcHMgdmIyJ3MgLUVJTlZBTCBldmVuIGlmIHJlcXVlc3QgYWxsb2NhdGlvbiB3b3VsZCBmYWls
LiBGcmVlCnJlcXVlc3RzIGlmIHN0YXJ0aW5nIHRoZSBxdWV1ZSBmYWlscywgYW5kIGNsZWFyIGlz
X2VuYWJsZWQgb24gYm90aAplcnJvciBwYXRocy4KCkZpeGVzOiBlODFlN2Y5YTBlYjkgKCJ1c2I6
IGdhZGdldDogdXZjOiBhZGQgc2NhdHRlciBnYXRoZXIgc3VwcG9ydCIpCkxpbms6IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL3Ivc2FzaGlrby1vdXRib3gtMTY3NTg3QGtlcm5lbC5vcmcKU2lnbmVk
LW9mZi1ieTogS2Vpc3VrZSBUc3VrdWRhIDx0a2RrZWlAb3V0bG9vay5qcD4KLS0tCkNoYW5nZXMg
aW4gdjI6Ci0gQWxsb2NhdGUgcmVxdWVzdHMgYmVmb3JlIHN0YXJ0aW5nIHRoZSB2YjIgcXVldWUs
IHByZXNlcnZpbmcgcXVldWVkCiAgYnVmZmVycyBvbiBhbGxvY2F0aW9uIGZhaWx1cmUgKFNhc2hp
a28pLgotIFJldHVybiBFSU5WQUwgYmVmb3JlIHJlcXVlc3QgYWxsb2NhdGlvbiB3aGVuIG5vIGJ1
ZmZlcnMgZXhpc3QuCi0gRnJlZSB0aGUgYWxsb2NhdGVkIHJlcXVlc3RzIGlmIHZiMl9zdHJlYW1v
bigpIGZhaWxzLgoKdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTYwMjEwMTUu
NzIyMTMtMS10a2RrZWlAb3V0bG9vay5qcApSZXZpZXc6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L3Ivc2FzaGlrby1vdXRib3gtMjcxODYxQGtlcm5lbC5vcmcKCk9uIFRpbmtlciBCb2FyZCAzTiAo
RFdDMyksIEkgdGVzdGVkIHRoZSB2MiByZXF1ZXN0LWFsbG9jYXRpb24gb3JkZXIKcG9ydGVkIHRv
IGl0cyA3LjQuMC1yYzUrIGtlcm5lbCwgd2l0aCBhIHRlc3Qtb25seSBob29rIHJldHVybmluZwot
RU5PTUVNIGZvciB0aGUgZmlyc3QgU0cgdGFibGUgYWxsb2NhdGlvbi4gVklESU9DX1FVRVJZQlVG
IHN0aWxsCnJlcG9ydGVkIFFVRVVFRCBhZnRlciB0aGUgZmFpbGVkIFNUUkVBTU9OLCBhbmQgYSBy
ZXRyeSB3aXRob3V0CnJlcXVldWluZyBzdWNjZWVkZWQuIEEgTGludXggaG9zdCBjYXB0dXJlZCAx
MiBmcmFtZXMuIEEgc2VwYXJhdGUgdGVzdApidWlsZCBhbHNvIHJldHVybmVkIC1FSU5WQUwgZm9y
IFNUUkVBTU9OIGJlZm9yZSBSRVFCVUZTLgoKIGRyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91
dmNfdmlkZW8uYyB8IDMwICsrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJp
dmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y192aWRlby5jIGIvZHJpdmVycy91c2IvZ2FkZ2V0
L2Z1bmN0aW9uL3V2Y192aWRlby5jCmluZGV4IGIwNTcyMTExYzI1ODhiZjlmZDU0MThmODIzMmQ5
MTg2ZmIyNmQ3ZDIuLmFmOGEzMzNiOTczZGM3MjMxNjAyMWQ4MWY5NmQ1MmI5ZDRlOTIzNzEgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdmlkZW8uYworKysgYi9k
cml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZjX3ZpZGVvLmMKQEAgLTU0OCw3ICs1NDgsOSBA
QCBzdGF0aWMgaW50CiB1dmNfdmlkZW9fYWxsb2NfcmVxdWVzdHMoc3RydWN0IHV2Y192aWRlbyAq
dmlkZW8pCiB7CiAJc3RydWN0IHV2Y19yZXF1ZXN0ICp1cmVxOworCXVuc2lnbmVkIGludCBuZW50
czsKIAl1bnNpZ25lZCBpbnQgaTsKKwlpbnQgc2dfcmV0OwogCWludCByZXQgPSAtRU5PTUVNOwog
CiAJLyoKQEAgLTU4MywxMCArNTg1LDE2IEBAIHV2Y192aWRlb19hbGxvY19yZXF1ZXN0cyhzdHJ1
Y3QgdXZjX3ZpZGVvICp2aWRlbykKIAkJdXJlcS0+bGFzdF9idWYgPSBOVUxMOwogCiAJCWxpc3Rf
YWRkX3RhaWwoJnVyZXEtPnJlcS0+bGlzdCwgJnZpZGVvLT5yZXFfZnJlZSk7Ci0JCS8qIHJlcV9z
aXplL1BBR0VfU0laRSArIDEgZm9yIG92ZXJydW5zIGFuZCArIDEgZm9yIGhlYWRlciAqLwotCQlz
Z19hbGxvY190YWJsZSgmdXJlcS0+c2d0LAotCQkJICAgICAgIERJVl9ST1VORF9VUCh2aWRlby0+
cmVxX3NpemUgLSBVVkNHX1JFUVVFU1RfSEVBREVSX0xFTiwKLQkJCQkJICAgIFBBR0VfU0laRSkg
KyAyLCBHRlBfS0VSTkVMKTsKKwkJaWYgKHZpZGVvLT5xdWV1ZS51c2Vfc2cgJiYgIXZpZGVvLT5t
YXhfcGF5bG9hZF9zaXplKSB7CisJCQkvKiBPbmUgZW50cnkgZm9yIG92ZXJydW5zIGFuZCBvbmUg
Zm9yIHRoZSBoZWFkZXIuICovCisJCQluZW50cyA9IHZpZGVvLT5yZXFfc2l6ZSAtIFVWQ0dfUkVR
VUVTVF9IRUFERVJfTEVOOworCQkJbmVudHMgPSBESVZfUk9VTkRfVVAobmVudHMsIFBBR0VfU0la
RSkgKyAyOworCQkJc2dfcmV0ID0gc2dfYWxsb2NfdGFibGUoJnVyZXEtPnNndCwgbmVudHMsIEdG
UF9LRVJORUwpOworCQkJaWYgKHNnX3JldCkgeworCQkJCXJldCA9IHNnX3JldDsKKwkJCQlnb3Rv
IGVycm9yOworCQkJfQorCQl9CiAJfQogCiAJcmV0dXJuIDA7CkBAIC03OTAsNiArNzk4LDkgQEAg
aW50IHV2Y2dfdmlkZW9fZW5hYmxlKHN0cnVjdCB1dmNfdmlkZW8gKnZpZGVvKQogCWlmICghdmlk
ZW8tPmVwLT5kZXNjKQogCQlyZXR1cm4gLUVOT0RFVjsKIAorCWlmICghdmIyX2dldF9udW1fYnVm
ZmVycygmdmlkZW8tPnF1ZXVlLnF1ZXVlKSkKKwkJcmV0dXJuIC1FSU5WQUw7CisKIAkvKgogCSAq
IFNhZmUgdG8gYWNjZXNzIHJlcXVlc3QgcmVsYXRlZCBmaWVsZHMgd2l0aG91dCByZXFfbG9jayBi
ZWNhdXNlCiAJICogdGhpcyBpcyB0aGUgb25seSB0aHJlYWQgY3VycmVudGx5IGFjdGl2ZSwgYW5k
IG5vIG90aGVyCkBAIC03OTgsMTEgKzgwOSwxOCBAQCBpbnQgdXZjZ192aWRlb19lbmFibGUoc3Ry
dWN0IHV2Y192aWRlbyAqdmlkZW8pCiAJICovCiAJdmlkZW8tPmlzX2VuYWJsZWQgPSB0cnVlOwog
Ci0JaWYgKChyZXQgPSB1dmNnX3F1ZXVlX2VuYWJsZSgmdmlkZW8tPnF1ZXVlLCAxKSkgPCAwKQor
CXJldCA9IHV2Y192aWRlb19hbGxvY19yZXF1ZXN0cyh2aWRlbyk7CisJaWYgKHJldCA8IDApIHsK
KwkJdmlkZW8tPmlzX2VuYWJsZWQgPSBmYWxzZTsKIAkJcmV0dXJuIHJldDsKKwl9CiAKLQlpZiAo
KHJldCA9IHV2Y192aWRlb19hbGxvY19yZXF1ZXN0cyh2aWRlbykpIDwgMCkKKwlyZXQgPSB1dmNn
X3F1ZXVlX2VuYWJsZSgmdmlkZW8tPnF1ZXVlLCAxKTsKKwlpZiAocmV0IDwgMCkgeworCQl2aWRl
by0+aXNfZW5hYmxlZCA9IGZhbHNlOworCQl1dmNfdmlkZW9fZnJlZV9yZXF1ZXN0cyh2aWRlbyk7
CiAJCXJldHVybiByZXQ7CisJfQogCiAJaWYgKHZpZGVvLT5tYXhfcGF5bG9hZF9zaXplKSB7CiAJ
CXZpZGVvLT5lbmNvZGUgPSB1dmNfdmlkZW9fZW5jb2RlX2J1bGs7CgpiYXNlLWNvbW1pdDogZWQz
MzU3MWJlMjQ2ODMzZjYzZTYzN2U2MzMzY2NlZWRlN2JlMmFiMwo=
