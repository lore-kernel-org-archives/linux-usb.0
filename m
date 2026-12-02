Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216287;
	b=M/wDz7zMEOqr1RH0k/W6s7pWAaV/cNeHby4V6FceZ5uXPLbwylj2T4z4mvBWGlL13V5g
	 5wXgEgkJcUTCDeJayR+wG5um5TQB5ENsa5cqJb2nLPG0q6DrJvCE4xFss3Ek9JQGsjURq
	 tCZ/EcEbBt+GJpJj7pAZXK1coutUWdpkVJfnHBsuVcSqNG5Ad9ylUWDIwOMGGGvLMQHRr
	 AOJxQwyHhLi1CTQ0/oJFD41KRkjKFSo4/HeN1/+71vh2yMRuNFVRJz3OowkSXUks6IAnp
	 O6qSrh7k6gPRLXEYZ9KhZtlCCy8rgxS7JWpQD512ao0bvgFo5W/QowuxtphTW0DFlEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216287;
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
	bh=m/R5A+RH/FXITi4PkdI0y6AKdKeG5OCyjra8KX9CzB0=;
	b=sUa3GgK0B1neSXHAW7qnh+r1pr5FSas6HywMs6tlgg/h780ZvfG1B+rYZgLcXyoCZJve
	 2lisuiRkuDzlJsj54ucShnmwBpq28hW44DgU31dh1qjThCYQc6MaP38h1qc+ywkvUFQdL
	 jXgchfKEb0Fiy3sBOzcDAEPj/eaGJiaK4Jc5GK8mlC5YUnISi13slBUZKOf1DCQI/M5E8
	 38qRx4zJMmy98l7Mx+Fs8pXpX9u6ReiZfYA2ywEx4KHfLZkeKHCSAkMlkIuYAlx4ycZ87
	 PK//1BxLaD8n08CY3sZpOXjLoojNA/DctjgqaYvN8gsT8YcW/WSx1pGhHjqFFBahUXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=fSFCbD1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.37
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011037.outbound.protection.outlook.com [52.103.43.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BB7606A31A;
	Wed,  2 Dec 2026 12:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=fSFCbD1C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TiBIh3fyynHIWqd0JW6SqK2tiZjaUx7aGcx5VIa3/rlJZLvtnkbuW70ttS911FUCKIzcEis+2jbuXtGEdzZlrcX7AuAIIjH1tLFc9mPQ4+RVkbwHRc9bAi78GNzL/A5wDuqy1vO5tV3FTRaXdq8ueW/pJknFjdbpwRA3w/+Ffl4AQiTqfxJ8NjlIrAashHjYJdO81inZ7Vc5eUns4+kbWN3Mybkbu0qo0QUJwW8tHvkMwHUiRlzXkGZ0V2rVeLM9saYM2uFXgA/vvEVKT52/Kykgdxp+Ot+g8OhylRSlZ+Sx1LzaxASrohub7fWUxT0cJT8KGVYdJGRtc8rqkdjDdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/R5A+RH/FXITi4PkdI0y6AKdKeG5OCyjra8KX9CzB0=;
 b=pnPB3fFLV87lOxnwLu8ZdX6mXk1NuErmQR7GZGj8Y1ifz9MLG7UIfMieSeRH//ngzPQdQcBDeotgY/8o30SWsOnt6Vo5YrW42Tjkd4muSuvFsgWld0yobJ4Fx5QuYz25ZEUyzoC070efK5CEjVKqfe3l8IOQZ83z1SNCBmcWXkkgmgc96QSyJbXV0spwvp10egY3lf4smHepbDYGDdOtYMd/yYBT/ZVtNosZlC0Z5B6/s549nwv/lS+q3wQPYeWOPIh4PXHO1ipEIJLgzjixR4dnd8tHzGlwqW6lQAb+w3OMo/pYVw3pIxPtvxVphIVjQAQQ3u1/X6qWwJVVLVWSig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/R5A+RH/FXITi4PkdI0y6AKdKeG5OCyjra8KX9CzB0=;
 b=fSFCbD1CXGkWckNwH41ePvyiXtHy3APe0i16HXRRWitOLGNyFcTX/NbrBzMgYl6QSwC79OvZWmlJE8C4WfhHZGcJwRAmNkAq3FqHGD537nwJgqeDS4I2PiWPMj2RFGYCXoyLqHdpIW93OaeIypONYxBML7H9nNCqiEHeyY6zvS6GAtqYHU6pBMhCOLkcHi43so+3ZaMpfdCWdrz6MvylsDPp0yBzYh7hj2meaNzWV0g9CQfcq2cIzjKIT2A33vb8QdhwCaOZJOnN4/fPBlDUhLtLJttryVoIks8FcePA8KWFb7iYtgnIK4YvYod8obnHAHd3oyL7H2gti+liGi92OA==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OSZPR01MB7067.jpnprd01.prod.outlook.com
 (2603:1096:604:119::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 12:58:01 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 12:58:01 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: Saad Varshani <varshanisaad@gmail.com>, Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"syzbot+300213c2b5b55c0244f4@syzkaller.appspotmail.com"
	<syzbot+300213c2b5b55c0244f4@syzkaller.appspotmail.com>, Timo Joannin
	<timo.joannin@gmail.com>
Subject: Re: [PATCH v7] usb: gadget: uvc: Fix deadlocks in uvcg_configfs
 attribute callbacks
Thread-Topic: [PATCH v7] usb: gadget: uvc: Fix deadlocks in uvcg_configfs
 attribute callbacks
Thread-Index: AQHdglzDDypoHvOuIEe2WtkMypUW4w==
Date: Wed, 2 Dec 2026 12:58:01 +0000
Message-ID: <20261202125757.48196-1-tkdkei@outlook.jp>
References: <20261106020727.6055-1-varshanisaad@gmail.com>
 <20261122013844.4743-1-varshanisaad@gmail.com>
In-Reply-To: <20261122013844.4743-1-varshanisaad@gmail.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OSZPR01MB7067:EE_
x-ms-office365-filtering-correlation-id: fa1e57ac-58d3-4a8a-eff4-08df5073e5c7
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|55001999006|25010399006|4140399003|31061999003|38102599003|8060799015|19110799012|8062599012|25031999004|15080799012|41001999006|52005399003|40105399003|102099032|26104999009|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?Ty9NWUJEU0huc3NhdWhnWnhyMFBZYmwreHY2MXkxWEZERVA5eUFBV0dPUTlC?=
 =?utf-8?B?WEoxZlBhNTZMbWNIbDFPcGhOeXRMeEJMZ2tQSFNlT2FBYXVvMkhwT0FDVGxn?=
 =?utf-8?B?WXU4eFNGcWw4OXB3ZzBoNGJtaUpUelIvOSs0NWphM2g2b1lHVDZ6SEViT2ky?=
 =?utf-8?B?WENmcUdTaWpJeU5wYWR0ZEJMYVlVNzhWTEFGOGZ3SXNiMGI4ZVhwNk5tUEZE?=
 =?utf-8?B?RGt2ZU5WN1ZTNlQrdEVDRUhndEdITitZZXY3S1NnZWhiQ3ZseDltekt0S0tZ?=
 =?utf-8?B?QkJ0YVY5eG9YbW9kZU5JTEQvV3dlRW9jQ3lOZVNuTHJGSk50TWhLTUFnekYy?=
 =?utf-8?B?Ym1KYjJSRHhDYStoUjZtYjBCV3ZpUkNZeWFuMnRQbThTaCtJTmpvUmhCUWs4?=
 =?utf-8?B?VXJ6czlScjRRUUprN2djdW9YT3BIdzcxazZseHpXYk9JSllVY2ZJeWMyM0Vo?=
 =?utf-8?B?ODBqUVhpL202RmxjMEtKQWlVVTl0aVYyQi9wcUdlNm5rc0pXdE9qMjAzNTY1?=
 =?utf-8?B?bTltUzN0Z3c5cHlwNm5vWGY0OXVxQmMxNXBDZmQ0QWhFekllWVBuak9VTGw5?=
 =?utf-8?B?clVVbXlEZG5rOTlJbmZDRUxKbVFLcEo1NzF3MnYxUkFUeTgrL1JXN3FwaUZa?=
 =?utf-8?B?UUYxMWhJdi92NCs1MU40dVcrNlFHb0xnSllPSC8vMGo5Q3BlN1JQRUNhL2ha?=
 =?utf-8?B?TFF3TmJtTEFSZERqRUdXbmhWL0l3U3c4enVXWEVnVW50RjBMNHBKeFhyUE02?=
 =?utf-8?B?RmRJcVRHU1o4eXdTOHoyL0ZYbUFiSVl4Ry9ldWplSGYwMGo5V2k5c0tIcDNH?=
 =?utf-8?B?OFJSWGRSa1RQcjRnbXA3QndRRTZqdFREYS9ldGdncFVUbng5RVo5T2dNRVJX?=
 =?utf-8?B?eFJkaER3UklwNzdmbjk3Z2ozTlJuWFVLbFBJcGtsQU5WV1YxdmVtODN4M3pi?=
 =?utf-8?B?ZmdlTzRnVHorYUw3Z21NaEFSMHFEMjBibHJ0ei9BWHVOZDFqM3JDK3RQaDAr?=
 =?utf-8?B?ek9DVmNyQWRsZmMrak8yWnNMYUlBQnlLUTI4VHZENHZtYVF3RUVWWURnTzVZ?=
 =?utf-8?B?QTY2WTY5Q2daK0dySis3R1g2VjFWNnpCdjlLVVNFSUNjL3A4UnBWaEMyVkto?=
 =?utf-8?B?N0ZRV2QrRmlLR1R3dFd1SG1BUkJzaFgrOEFpV2s1Rk5zWkZDTHl1RFRYZDla?=
 =?utf-8?B?dlpRU3JmVkwwUU15YlAxRTJZMkkyZVU0R20zeENXWWk1TVpmcEVrUHVkU3JT?=
 =?utf-8?B?UTFiODJuanZxVlRSbTlQQVI5VlBaSjdBMnhGM0dWaGRtV015QVlod0lCZEVL?=
 =?utf-8?B?YndSdndsRmZBVHd4ME1zekp2akpTdWdYTjZZS0tPb0U4Mmd0TmZHR2diT3FC?=
 =?utf-8?B?OGI1NFhoM0xWU1JZbUU3V3BoeGUyL0dIbGROMGdORnRMd2hyU3hsZ2xJS3Nx?=
 =?utf-8?Q?OAOMDl+y?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YWxneTBmeVdNU3paN2l6dW9raThqTWZ1ZUdxWVdwWVdJQWJveGtaemlxdjJT?=
 =?utf-8?B?dVk1V29KTEZDZmJRd0tWUFY2MlYvRGpkRTRVTUUrZlJZZEhMb1NWV0U3MWZR?=
 =?utf-8?B?b2tKakJXQUtGSlhaSk1yZVNJemVrQlUraDZPLzJ2T3piT0x5S2ZLenRDQnRI?=
 =?utf-8?B?d3k3bGUzQ0hWTHZTRS9JMm05cGhOR3N6dklMTVpkQ1N3VmhQSWFFcU96WUlX?=
 =?utf-8?B?YVdCdk5qa2pJQ0puekJId0g3MFJuQmU3T1ptMEx6NERpcTY0STYxU2RnMUpE?=
 =?utf-8?B?dTYxNlJoNE9HK2VoRFdNSFNmcmIvNm1oU2ZqVlBxT3F5QXo5K0RSbDlBdFdz?=
 =?utf-8?B?TW1VQzR5QnpsTndab0taNUxSOFVZRGh4dFpQTE1lU2I2TDh5MFAzb0k0Z3J1?=
 =?utf-8?B?WEJ3YzJvbTFnUWJMbkwvenlSblhMNUpXQ2JiTmJFSTJrcmtldVFIdDJrbjdK?=
 =?utf-8?B?akpwRzhzVG1LaDJLcVVmMmFqNFJoQ2lXUEpQUGgxRTltQkthMm9kbnU4VDNJ?=
 =?utf-8?B?amc0MlJxRjNrbnpyMDRpTXdJRzRnVmUxMTh4OGl6MWZCOTI5S3dhZWQ5Q2tz?=
 =?utf-8?B?Ym04clN0QTkwSWN1YkFPbXFmQmlxK2E4V2tQeVFKZGZKcHdka0FlNHAwQ1lp?=
 =?utf-8?B?S0pCSjJhenpVdTczUzU3SnoyeUVYVjZ3S0EyUmdkY21qNmJ4VHBXRDFYY2ZK?=
 =?utf-8?B?SFBqU0laRWZsLy9HdGxxRFA0aDkxQlU2cGZUalNQbkZyS1dRWWd6d2FrcDBL?=
 =?utf-8?B?MnllS1dXa1pPWFM5aVFaQlJKS09oMnp5YnovQUVFVGYvZVdZM0pIYTFZT1FD?=
 =?utf-8?B?cnpVR3FwZk1ZdlROb2k0aUdNcEs4Z01EOWZFa1FCOUxaZGl0ZDhpbDhMMWlp?=
 =?utf-8?B?cFpLUGhic2Y4YTFBb3FzUW9Kajc3VmZDbUNBOEJacDBYdXVCUGp3dzlVeGxC?=
 =?utf-8?B?THh1OTdVekFDNXg3UW1PSnl1TW90cU83Tjl1aSt3bzVKVTFGblpnMUxzc1k4?=
 =?utf-8?B?UG93OWdkMXptTTAyZk5kRXZYeEN5MzJndC9Sd0lMdjNPa0o3bFRhSEZ2NjYx?=
 =?utf-8?B?VTB3YXVnUzNtVHFCY0JwU01nSEc3UndKNS9kak13WHJ2Y0pieEcvaXM4aE1u?=
 =?utf-8?B?OFFSalozYkUySFFERXBXYUQyeVlKcUlUdFlrTGxvZGxjQUJ5NXBaaGovTWZx?=
 =?utf-8?B?ZEJEd3hhS2ZJcjhaZVg2ZlV2TlNmRGxpeVNLdGZqTnpxTmN6NXF0WHQ0L3lY?=
 =?utf-8?B?WHVrMjVUZnhEQStweGFKeTBPWjZSSmV5YXlQTXNDMnZjZVFQcVViREx4MUFF?=
 =?utf-8?B?cFo0LzU4TjJ2Q0duNGhUUmxTVVNGV2IweFFZNkZPdVp6Ry9qblEwVXVaNW9P?=
 =?utf-8?B?Y0R6S3AxdlpFSS81RkhhUGxwT3FldjdOc1BITG5ZQlc2MnowM0tabnZSMEpa?=
 =?utf-8?B?NFdwMzdrcFZVQjdhQ0NNOWpBdWJ3cmE2LzdjMG1wQzJkdXR3WVFxZmsyVUtM?=
 =?utf-8?B?dTV3aWQvQkhPOVBNYTFkL0ZHdVl4M1g1RW5zVjZjQ0pIZDdVMHl2MGdHUFVC?=
 =?utf-8?B?akJWNXRGRFljK2dmaGpiMnZmRVFReHN2R1lwQ2JUZFE4eWM0U1p0N01hKzVa?=
 =?utf-8?B?ZXkybkl3QUZ2aCtGMXpma0pzV2VYZDF2cGg5TUd3VzFmNTIyNTY2SmRBVjgy?=
 =?utf-8?B?N0RJK2JvYVFVWGcxWXZLeGdXUExnYnpQZGlVZU03cW5BZVNpN1R4UEE1aEZQ?=
 =?utf-8?B?eEZyQ1lhM2FXYVVqdk1aRkNwYlhtVExXd1EyQXpqaXpSRCtBOVk3c3BHenkr?=
 =?utf-8?Q?0LjGH2bkNgu3WYZm8uj7ONQcCCFV7FfAuL6MU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3F411EB4B032434C83657A4EAD7BAE0E@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fa1e57ac-58d3-4a8a-eff4-08df5073e5c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 12:58:01.6337
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB7067

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgMTc6Mzg6NDQgLTA4MDAsIFNhYWQgVmFyc2hhbmkgd3Jv
dGU6Cj4gVGhlIGRlYWRsb2NrIHdhcyBoYXBwZW5pbmcgZHVlIHRvIGEgY2lyY3VsYXIgbXV0ZXgg
ZGVwZW5kZW5jeSBiZXR3ZWVuCj4gY29uZmlnZnMgKGZyYWdfc2VtKSBhbmQgdXZjZ19leHRlbnNp
b24gc3VfbXV0ZXguCgpJIHJhbiB0aGUgQyByZXByb2R1Y2VyIGZyb20gdGhlIHN5emJvdCByZXBv
cnQgaW4gYW4gQVJNNjQgUUVNVSBndWVzdAp3aXRoIENPTkZJR19QUk9WRV9MT0NLSU5HPXkuIFRo
ZSB0ZXN0IGtlcm5lbCdzIHV2Y19jb25maWdmcy5jIG1hdGNoZWQKdGhlIHByZWltYWdlIG9mIFRp
bW8gSm9hbm5pbidzIHN1Ym1pdHRlZCBwYXRjaC4gQmVmb3JlIHRoYXQgY2hhbmdlLCB0aGUKYm1D
b250cm9scyB3cml0ZSByZXBvcnRlZCBhIGNpcmN1bGFyIGxvY2tpbmcgZGVwZW5kZW5jeSBpbgp1
dmNnX2V4dGVuc2lvbl9ibV9jb250cm9sc19zdG9yZSgpLCBhbmQgZGVidWdfbG9ja3MgY2hhbmdl
ZCBmcm9tIDEgdG8gMC4KQWZ0ZXIgYXBwbHlpbmcgb25seSB0aGF0IHBhdGNoLCB0aGUgc2FtZSBy
ZXByb2R1Y2VyIGNvbXBsZXRlZCB3aXRob3V0CnRoYXQgd2FybmluZyBhbmQgZGVidWdfbG9ja3Mg
c3RheWVkIGF0IDEuCgpUaW1vJ3MgcGF0Y2ggd2FzIGNvbW1pdHRlZCB0byB1c2ItdGVzdGluZyBh
cyBhM2YzZTEzOTBmNDcKKCJ1c2I6IGdhZGdldDogdXZjOiByZW1vdmUgc3VfbXV0ZXggZnJvbSBj
b25maWdmcyBfc2hvdy9fc3RvcmUKY2FsbGJhY2tzIikuIE1vc3Qgb2Ygdjcgb3ZlcmxhcHMgaXQs
IGFuZCB2NyBubyBsb25nZXIgYXBwbGllcyB0aGVyZS4KSSBhbHNvIGNvbXBhcmVkIHRoZSByZW1h
aW5pbmcgbG9jayBjaGFuZ2VzLiBUaGUgZm9ybWF0IGxpbmsgY2FsbGJhY2tzCmxvb2sgdXAgY29u
ZmlnZnMgaXRlbXMgdW5kZXIgc3VfbXV0ZXguIFRoZSBtYWtlIGNhbGxiYWNrcyBydW4gdW5kZXIK
c3VfbXV0ZXggYXMgd2VsbCwgYW5kIHRoZWlyIG5ldyBmb3JtYXQgb2JqZWN0cyBhcmUgbm90IGxp
bmtlZCBpbnRvCmNvbmZpZ2ZzIHVudGlsIHRoZXkgcmV0dXJuLiBCb3RoIHZlcnNpb25zIHByb3Rl
Y3QgdGhlIHNoYXJlZCBjb2xvcgptYXRjaGluZyByZWZlcmVuY2UgY291bnRzIHdpdGggb3B0cy0+
bG9jay4gSSBjb3VsZCBub3QgaWRlbnRpZnkgYQpzZXBhcmF0ZSByYWNlIHByZXZlbnRlZCBieSB2
NydzIHdpZGVyIG9wdHMtPmxvY2sgc2NvcGUgaW4gdGhvc2UgcGF0aHMuCgpJcyB0aGVyZSBhbm90
aGVyIHJlcHJvZHVjZXIgZm9yIHRoZSB3aWRlciBsb2NrIHNjb3BlPyBJZiBzbywgYSBwYXRjaCBv
bgp0b3Agb2YgYTNmM2UxMzkwZjQ3IHdpdGggb25seSB0aGUgcmVtYWluaW5nIGNoYW5nZSB3b3Vs
ZCBiZSBlYXNpZXIgdG8KcmV2aWV3LgoKVGhhbmtzLApLZWlzdWtlCg==
