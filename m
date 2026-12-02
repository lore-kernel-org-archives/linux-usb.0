Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176147;
	b=S/G7alP3El9yYLqnGL1XgphFSfKP1p6bpQmxrGpWiM/HcRnE1vPUV5bnfbr3HZbmtNzj
	 Si+Jt4OJC9on2+DqpY0Vm/DQeW13rgCUpgqWYcmFQPNAZk9yJ4HU0z/qtq6reiQTc0/VM
	 XnLn5A2IIzLRkQyIXFtLj1mBPB4260pWA0LCohwP/FkcRvDUHFIfwXe0tf88/igC+E95G
	 0ccLD+L4hVr514+2REoPkQkeJpGF1KwPgNi6GnziwwsL1vhNHOcqTJiUP4aG7HbIAlgvw
	 MkFuTbh1qis+KoGhUqyOyYTpBqLzjXShBttMuMih11O8El031K8MlpRtyZaB7M9df1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176147;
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
	bh=3UrqASnQFejSdzJ0UwQ9TFr6IiBLLQRVSzDVHPcfLr8=;
	b=qpJXCtrj6iOgDIGNuxEuci5DmtZBm4Qa61lw0vJDK4etSomm+S8ahJOogHhc3HptHjw1
	 lsrEpXN2cRnWC2LogH/nT9SsWrLJaU0qwuHlocc+DmDWVyjCEqfbjwbCNbRW+5aSPDdBT
	 /9iH0nl3IK7LJUFmOmQUIsGCr6x22A57XXcs8hxlOerZ5XTzh1fQgV7QWnXWW5nZsD4k3
	 1ZpBjjos8THza6K3GJyqUUukFZ4wEhEDjOn9rWLjddXNXVV8zexhN8ptjV8BZse20LRqH
	 sQ1pZY3T6dmW1+qf8jZUXYeoQDyTbazpl7vB42a9xUB6epWFCIOye3Q1ZMZq+FQQI1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=QzzoiWDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.27
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011027.outbound.protection.outlook.com [52.103.66.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4B2606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 01:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=QzzoiWDK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v3cktqKTWOFd5yiPxkuMdffA+09bGGvyydnY05R+3velIAr2lNoVgXK8eu8tJbWvQXdu5Dl0fE5uwTocRUZNv8LjjRYhYxzDqF0qGvJ/xFFdAYbRbBkHfTZAzgkUpM9iE5V7G2aeG7WOMB5eh475PdFn1UezY3yJffGI5LzFNZrA/a0wXY/8GfgT2pLDyl7bCrhayrNf8xgXZA25+AA118IfmIVqnFdRYxsCqWRm026k7dHZ960Lxpyhy8NsRqPQU8TamAIXJJP+XzD8bu4zoQ/+5tNjWaH1NpOtNSWX6t1bKT+UM766B2hwWQV++WdkfjCauLwpBsPE0wptyUpcSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3UrqASnQFejSdzJ0UwQ9TFr6IiBLLQRVSzDVHPcfLr8=;
 b=kDMad9sGqxIoxfFE0zafvbAbaNgC0nptlLUWffrAZeV8UB/55fSrKt5ESYraV5jszt4lxQB+pkH9nEX4gfswOrh+RWii4zc2Gn0iFPkBtm5iF+MrGUnkjhtPV77HCXJz6XWGvo6txyp9E3/hhN9dzjm1afDETdXKPGb/PGL3j8FmxS95w2QUvYGxokPQqJCwZfprlvFxXibjVAX4VcIT9CLz4xK4q3dWRugFoe3IPCR1y2dYvNI9nIQfwSpsVU/klWGz7uDMoIprXdrQlCr7E10HBVb6Y01ryKMAHxyLT+iLAPicUwC2XCMmBEItVjaSQpBabNLBsdykaTahHq9cWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3UrqASnQFejSdzJ0UwQ9TFr6IiBLLQRVSzDVHPcfLr8=;
 b=QzzoiWDKyVdoevUztVCx+WfTqfR1zCs2kx0gcAqyES1iYE/O0NIIlPY0nsQBr/y9nBcsvW+5qaDKUQrPNrnwtw2d+6AevhY586gXZCTfv9DXQ75aRi4oz4sve7/K/bUPvPsXejAQqned3rlzKxkvPXzhSzXrVJOmuPLKB8qtHXwnUy66ITLCqch3vEX9ar13pgzXRDEJD4iayc5m7THNx2hYGH8tYyUApnarGKn9sLhOxK8i4JdOIcHlfhdaafKvHPisrrx8l2RvjLzHBhRwRw1WO5yqYMurdg3brI2e83hFYUwCRVsnd/yUDs4sor0Ts1pmkr9gEn9vG/WOLGE63Q==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OSZPR01MB7114.jpnprd01.prod.outlook.com
 (2603:1096:604:119::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:49:03 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 01:49:03 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: Dmitry Antipov <dmantipov@yandex.ru>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Andrzej Pietrasiewicz <andrzej.p@collabora.com>, Jeffin Philip
	<jeffinphilip14@gmail.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "lvc-project@linuxtesting.org"
	<lvc-project@linuxtesting.org>, Neill Kapron <nkapron@google.com>
Subject: Re: [PATCH] usb: gadget: uvc: fix massive leak of configfs objects
Thread-Topic: [PATCH] usb: gadget: uvc: fix massive leak of configfs objects
Thread-Index: AQHdgf9OxAc1BFgkREusXNvtlVZh1Q==
Date: Wed, 2 Dec 2026 01:49:03 +0000
Message-ID: <20261202014831.79448-1-tkdkei@outlook.jp>
References: <20261001063333.488091-1-dmantipov@yandex.ru>
In-Reply-To: <20261001063333.488091-1-dmantipov@yandex.ru>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OSZPR01MB7114:EE_
x-ms-office365-filtering-correlation-id: 7d2ee08a-f345-4b07-71f5-08df50167156
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|15080799012|19110799012|24021099003|4140399003|25010399006|8060799015|8062599012|31061999003|38102599003|19061999003|3412199025|440099028|26104999009|102099032|53005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?S1BjNXZEWk5XQ1Q4SW1mTUpVZzlMUVhJUm1EdWRob05wTXV6c2lXeVFQdEZP?=
 =?utf-8?B?U3NDT2pJL1NwbTdoWXJvdXBKQUs1QjVyYjRhSlVEZnFhdU14ejM5UkdGQXBj?=
 =?utf-8?B?Z2ZEaldPV0lKQ2VmUDFlaDlLSWV4dS80cnFsZ0FmVHVEY0c3VHJLZHRxSmI0?=
 =?utf-8?B?Tk9SZ1lrTW5qRUhqeVJ4TUcrYmRiRDFkQnlhUXdIekZrbXRRcy9FajVmWHV4?=
 =?utf-8?B?LzNVbGtOTHdOYmpGSGZrb1cxeXNGU0JYWFQ5L2xWMkVZMGt1NEs3OUQ1TVBQ?=
 =?utf-8?B?UUk2Mm9KWmVJQTBqaUFydGJuMVZMRXBVa05oR2huUk5Db0ZOQ29FUzNwQjNo?=
 =?utf-8?B?SCt0dkE2OWtSaktrUW5XaWJ2MDBGeFNacGRHdzY5TW43cElKWFR5S0FjdkNz?=
 =?utf-8?B?UmJ3VlBEc2tNL2hRVnFWd1JGYjl2MkNxRS9Bd2tWSE5DYm80T1I4RERPOVRZ?=
 =?utf-8?B?YXN0QzdIQ2FubnBSeE9YWk5HREhaN1FkSnpvWWVVdTZUekhhV3JML1RUbzhn?=
 =?utf-8?B?ajRFWUhSZTB0TDVVNnJlbHBQOWpRV0RZMm1ZNEl1cUlRblVzTDN0bGl4VVA3?=
 =?utf-8?B?WUpuKzB3bHI1eUxhTmVMQlgyTEdZVE5CNzBuM2cyeWJMODZSelBLOUR3a3JF?=
 =?utf-8?B?NmVGY01YQ3MvVDVCSDJSUzNpQ1VOVjNMZERsT2FsOGJCTGZrVTJ4THBhTExU?=
 =?utf-8?B?ZU9JaE8yMFNLRW9IdEQ5YjIyTzIwMTFBelk3M0RZRmkzUU1UbVZtOFo1ZURw?=
 =?utf-8?B?Wm9TTFlLOWZnT0xBZzI4Uk5xZjNnNDlYR2tSQ1FnbHYvNVVoNU00VDF6ak9u?=
 =?utf-8?B?Slo5NllXeXQzVElYcjlhb3Boc2taSHJlQjIyZkg1OEFKckcyMGtoMTdONVVl?=
 =?utf-8?B?VllITlhSY0ZpRkxHd1lrZk9kSFF6ZnRBT0VBR0RZUk4vb2JFVjl3M1duTlZr?=
 =?utf-8?B?RnQydDJNVTdiZ2cvRFRWY2R2Y214em5oUERoYkFPTndVOHBsY0hobVYwdUVD?=
 =?utf-8?B?NWNiclUvRlJBWFA3MFFuMmhwZUhKNTJaK09jcnhGaEtiMkkyOVYxamRRbG5n?=
 =?utf-8?B?Y2FxN3hxNGs1VVYyVjBjNU1sVEYvc1MzaXZDV3RyQW1WK0pqSWpzQnpYOVJW?=
 =?utf-8?B?cmJRK2piUW45YlA3S2YvdHdXVWQ5ZFdJNnFVMUJ1R3BycjVnMElVc3Uybm5n?=
 =?utf-8?B?YUROTE1HUFpMLzdVTDVWOXF3ekRmaVlJcHBDYlRBMEEweVNCMTNZTDh4M1Fn?=
 =?utf-8?B?bXhNWXZvaEthblUwUFM2UXhER2tWUDc4Z0F1cHhLZzNSRmQxT3pVTmhsa0Vy?=
 =?utf-8?B?WlZaWUlTaWxySHFsOVZabDJxbU5ENG92M3pvVVRNWVkyN3dmK3UrblpnN1V4?=
 =?utf-8?Q?G8ptaK4lw2vWR/JVWp30WbUqYtp79oo0=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dTJId3p0TEFydTVTdWRhTERwUjNkT0w2RHVWSFNhTVZKMTc4QzlhWGorQkhu?=
 =?utf-8?B?bmViVGVLLzA1eU8vZGluRVJKdFg1cUYwci9sVDBiczZIU21rR3B0ZjRUbStp?=
 =?utf-8?B?TWJXcEw5MEFzZ2cxY1R3OHhDNThQRTg2TEJ1bTRIN29QYVhkQnp6cXJRbVBO?=
 =?utf-8?B?TnMxMDFlQ240dy9qMlI2R0llaW5mVWwvWldsZTl1ektOc1lrcERqbWJHL1ZE?=
 =?utf-8?B?V2EvNmVlT2lOTXlMQmdvY2JwQzZTbnlzRUlKTTBUQ21TQ3cvUmNtaUZqaExU?=
 =?utf-8?B?UTlEa0JEM0FLQ3dYdWV4VU9EWGNZUENDdFpnMEl0dXNTTmZNdXFlZ1pFY0Vl?=
 =?utf-8?B?akRPNDlCdnF4VUcrWFdkK2xzb25TWWpYdkY2cUFSKzNic3lnUWEwMlBRc21t?=
 =?utf-8?B?bStVNnFEMUFBbG5FazQwcG9BK1ZWU1Q4bVVjbmxscng0UHY4U09hOUcyQjZ5?=
 =?utf-8?B?NEt3ZWoxK3V6ekIyK1k1STgwSkpXeDBBOUZMRGF6eklyT09CU2I0VE5pN1Nr?=
 =?utf-8?B?MEZBbUl3c1lZdWhvMjhGVmR4T2Z4bHkwZFk2RmRzeFlEY1RpWGx0TkY0NE56?=
 =?utf-8?B?eDI2VTUrOVQ3OGZGN3AvTWRRcERLY2VWWmM4cHFpbnZrSEl1S2syckNjODk5?=
 =?utf-8?B?Y0JHL29vNFpZOWpKUHVrb2hQNHlHa2JGci9RTnlWdHZBaTRYVUhib0MwditG?=
 =?utf-8?B?MmFTSjhUTkN5YWZNbnUvZGdobnJVNlJGZnNtWUlxUFhrdTZVRjRQbWNCblB0?=
 =?utf-8?B?ZTVPY21ncXBZNTBHZ2E0Q2FleWpyTVUxK0g0NTVodWhUWlk5ekRYNTJSeGlm?=
 =?utf-8?B?Z1hkZHJ6dWJFbUwxS01yN2hwOG5Td0JWblkxTmpRMW5UVzJXS2VmVmZ6cXZT?=
 =?utf-8?B?dXJjRDNzcHJ0Tm1hUm4rMUlQekNRc0VOdzNHNXB2SWlJbHVEdk1rcElHaHNL?=
 =?utf-8?B?cjdVcGJOd1VOcUJvMjdXVE5nY0t4MWhkZlhPWTVoL3BTYVUxVTYvMUlFK0JZ?=
 =?utf-8?B?ajJWdmtmVktib0V6WlR2cDFoTi90QWFvSHM1SkpiU1JwcGVXem1TRWRxUjRB?=
 =?utf-8?B?ZDN0dFg4U0Y2d2JlR0pPSnNKazRXa2U4QnpFNWVCMk14Y0VRZjFSYUFKUFFZ?=
 =?utf-8?B?eWVaSXpKOWZ5M2s2dStNbFgxTjluYVZiMlFkUG1FblA0cEtCbjZGUGVDSGdK?=
 =?utf-8?B?ejVkTi9xbmNEREZRVnA4dVdoVENBRHkzVUw3Sy9EZFdYRnJNTjMvWi9jOTNT?=
 =?utf-8?B?ODIrZTJSM2ZULytGcUZkelNtblFaSU5jM1R6SEdSZFRnRGR6VSsxUk9DWHY4?=
 =?utf-8?B?eVZLUHBsRUcvcUI0Z3dUNnJmc0pMbCs3QWtXeVYrYkE5WmdCNndnQ01RYlFM?=
 =?utf-8?B?cG12d1JGOUxBSmhlakphZW54VzYwbFRNNU5IRzFmbUZkak9PZG5sZnFHUi83?=
 =?utf-8?B?empKZVFWWDRKekh2N1F5eXc3TU9WMmpBemc5c2k2eHJjRCtyOFBEcER0cmIz?=
 =?utf-8?B?L1NNMXJlTE5Dd0d3N1FsaXdFWUNJdVFCeUZ3cm5RN1ovWHltOGRiVkc2aWd5?=
 =?utf-8?B?bEE5MURLM3FtZWtsUWk0dys0OWtTbUxSVm1uQXhCVjljaGlCSldIV2xyRE96?=
 =?utf-8?B?cW1teHBUa21LVGI2clAwdU5BM3RBOVZYUXhnRCtLbkpuRytEYTBpNGtaSzlB?=
 =?utf-8?B?aHNhdWxVREJoSTRndFpJYjZ5cDZFeUx0aVNFQnB1UUFmejdyNVU1ajhCS1J2?=
 =?utf-8?B?WVFkLyt1SjVKcEJISC9Gd3c2Y1dJMld3T1VqaVV3UExuSkROUFU0UWE5UjQ5?=
 =?utf-8?Q?3qhBmkXP85+z1NQWTs/imnJdoR6md3jjGzow0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <452D124570D2D144834C95A8F149FF59@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d2ee08a-f345-4b07-71f5-08df50167156
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:49:03.0694
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB7114

T24gVGh1LCBPY3QgMSwgMjAyNiBhdCAwOTozMzozMyArMDMwMCwgRG1pdHJ5IEFudGlwb3Ygd3Jv
dGU6Cj4gIHN0YXRpYyB2b2lkIHV2Y19mdW5jX2l0ZW1fcmVsZWFzZShzdHJ1Y3QgY29uZmlnX2l0
ZW0gKml0ZW0pCj4gIHsKPiAtCXN0cnVjdCBmX3V2Y19vcHRzICpvcHRzID0gdG9fZl91dmNfb3B0
cyhpdGVtKTsKPiAtCj4gIAl1dmNnX2NvbmZpZ19yZW1vdmVfY2hpbGRyZW4odG9fY29uZmlnX2dy
b3VwKGl0ZW0pKTsKPiAtCXVzYl9wdXRfZnVuY3Rpb25faW5zdGFuY2UoJm9wdHMtPmZ1bmNfaW5z
dCk7Cj4gIH0KCklzbid0IHRoaXMgdGhlIG1hdGNoaW5nIHB1dCBmb3IgZnVuY3Rpb25fbWFrZSgp
J3MKdXNiX2dldF9mdW5jdGlvbl9pbnN0YW5jZSgpPyBmdW5jdGlvbl9kcm9wKCkgY2FsbHMgY29u
ZmlnX2l0ZW1fcHV0KCkKd2l0aG91dCBjYWxsaW5nIHVzYl9wdXRfZnVuY3Rpb25faW5zdGFuY2Uo
KS4gV2l0aCB0aGlzIGNhbGwgcmVtb3ZlZCwKZGVsZXRpbmcgZnVuY3Rpb25zL3V2Yy4wIGxlYXZl
cyB0aGUgaW5zdGFuY2UgYWxsb2NhdGVkIGFuZCBvbmUgbW9kdWxlCnJlZmVyZW5jZSBoZWxkLiBh
Y21fYXR0cl9yZWxlYXNlKCkgdXNlcyB0aGUgc2FtZSBwYXR0ZXJuLgoKSSBjaGVja2VkIHRoaXMg
d2l0aCB0d28gdXNiX2ZfdXZjIGJ1aWxkcyBkaWZmZXJpbmcgb25seSBieSB0aGlzIHBhdGNoLgpX
aXRob3V0IGJpbmRpbmcgYSBVREMsIEkgY3JlYXRlZCBhbmQgcmVtb3ZlZCBmdW5jdGlvbnMvdXZj
LjAgYW5kIHJlYWQKL3N5cy9tb2R1bGUvdXNiX2ZfdXZjL3JlZmNudC4gQm90aCBidWlsZHMgc2hv
d2VkIDIgYWZ0ZXIgY3JlYXRpb24uCkFmdGVyIHJlbW92YWwsIGl0IGZlbGwgdG8gMCB3aXRob3V0
IHRoZSBwYXRjaCBidXQgc3RheWVkIGF0IDEgd2l0aAppdC4gcm1tb2QgdGhlbiByZXBvcnRlZCB0
aGF0IHVzYl9mX3V2YyB3YXMgaW4gdXNlLgoKQ291bGQgd2Uga2VlcCB0aGF0IHB1dCBpbiB1dmNf
ZnVuY19pdGVtX3JlbGVhc2UoKSBhbmQgaGFuZGxlIHRoZQpnX3dlYmNhbSBjbGVhbnVwIHNlcGFy
YXRlbHk/CgpUaGFua3MsCktlaXN1a2UK
