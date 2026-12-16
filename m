Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797387023;
	b=Pe5dtd7jggDjVmCLPtkgveAUEtrcP/eKDPgxUlxlNcXCvQKI2NwRGLRoFWe2Qn1nqB3h
	 6pMcf3ph+DjKHrSTEJCQgRicdtqiMtY42WrTA85s1JrnhKKppsHKyWZdz6Ujf5kabPFDx
	 f7+Dq3fCY20NoBsHhUuUmbozP1Mv/zX4Fg/lOkekVLs2Y1gzt/BzH2M3py9RjYsWjh5Pt
	 81pfeYA8aIzp3hYF2c6GPAcVShoB6HLZFAE+SzGYiYu7Gur8uizBk54p0gtT9AJ0LHSaf
	 t+VIhZDbe+HMqPIz79gyY61A91PTU3fCnnb+tqMWGlmpiuYG3gNkSz8Afu2d/VDV5/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387023;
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
	bh=6CmIhlVuSutvbPklXO9rdGyIlrzRxwynHL7e/lN7t0E=;
	b=Gb+6nqL8obTj/KjBNvbRLHruMF537GX0x8rphWtyLPC9N3jv61HcKkdSraL0XaXnNUwt
	 SZGaScd36rQh8qOgWxinQbjUybb5AC4tRgm/l07QtnRA11UxFI/MgLEKLMW9CBBaaE5Cm
	 Q84eLAhxKamTg6QxNgfQ8C1tAgSNdoIarsGJ54KAjbi4AeL8dScl9tShw9JmlFJw0HH6I
	 DvvCP7bJ5xsksSSpA/uRrYpb73lvhIWisgqbgh2jnR+VUs+3dz8vRx7Zs3lDx58YS592L
	 72MNVk9jUBXdvLhgp1LW3AJazbm44bPSlVBRSko+Q35ZvaK5/p04SCuUMJHC1cSVLSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=GOcKWxs8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.14
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011014.outbound.protection.outlook.com [52.103.66.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C9C606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=GOcKWxs8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V9bbdT0TFekbI3UBTwMW5/sg8BGPnZBNLkC9Jk2Cu5pgJI3JdYN1K/c2EXU3Z7fZwQPZnC06HG2LoLZFOD5ut3QxDwoeKSyPYVxi0WODjOoFvUd0zNSEre5wJJHMHCMfcD6vXZcVzqBhDdmPcCwE63wjx4v+rHD83MbaJ1knhBG0cYqe4zzIW6EVonDgrwoYBIhmXYQFJ+MILURyx9z9MANAXM0zWBiI5oghp3dRg3FDiNr/6buhlYJfK63tzvNU1wvFlrFAETQg69mJ3d7WLUyIA7OgXXxs3BoOFbzoLb7rnPDfkvBNC45SoSZ8fY4/aY6R4FPVKbAKdwElLZHjhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6CmIhlVuSutvbPklXO9rdGyIlrzRxwynHL7e/lN7t0E=;
 b=hag5pgWtAyRk+3jQt5xQf6Zr8Qbh1kGRUpUbb86MsE+bZDZwaAWXDBFFlO3RhxbOKVbYxO+7/cilE4ihOoieqejoqu/G368e56pCqNSXU5C+fx5n8wKvOnBA6uopfaxDbL3JrMiooZ3lRbTwXHdU2/D/tiXFCwbAwehTrpCB840Ifpbq1Boi4HrnDE7GYlmFE7Pv45v1gZK5eprzIBdQz9AvY97LiCQ/HotCvdCdnST2vVsNs1xM6C3FOaEMJl37FVwUFR27VjXiGeHXeqa3aHJbOsBbxRKtAPsOfesAslGx6bab54pVjaAk6IuWT6B3sMVk3f0fED5Q7kzuJxSajA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6CmIhlVuSutvbPklXO9rdGyIlrzRxwynHL7e/lN7t0E=;
 b=GOcKWxs8S6ZTr7nxNWGssz6GQW+tDBQWTvmJCEO8Sa/v2+ukNtDT7xtosYgRIGID1Be+shUg5kmH41xfIEL4grrnNn9GjpVqxGPmHc0JsliDhsog/WPAXIuimhHBnmEoS4PK6+4PrtQnwoi6UaKULXQHEtu0cuXa6JBSpMWQYV66NVulMfuF4GXeXp3vWV2pf6ibcwBl5GG24oBAQ5xNGLNeJOinnhe1eRod4+e9ammnh59q0jMkgzC6QJXokUQsLq5TJTn86EKjk3Kj6V3lL2GP5yDKjBCl2qtXX0SIPiDn3n+BbLq4CCVsdOJyNoWQ+w/ZsS0nx6TmzpHsqfL+yA==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS9PR01MB18032.jpnprd01.prod.outlook.com
 (2603:1096:604:46b::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 02:10:19 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:10:19 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"nkapron@google.com" <nkapron@google.com>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "mgr@kernel.org"
	<mgr@kernel.org>
Subject: [PATCH] usb: gadget: uvc: handle scatterlist allocation failure
Thread-Topic: [PATCH] usb: gadget: uvc: handle scatterlist allocation failure
Thread-Index: AQHdjQKZD+fY7imAz0CbvMp3Pop8Ag==
Date: Wed, 16 Dec 2026 02:10:19 +0000
Message-ID: <20261216021015.72213-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS9PR01MB18032:EE_
x-ms-office365-filtering-correlation-id: 7368ea3a-d854-4113-281c-08df5b19bbbc
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|55001999006|25010399006|51005399006|8062599012|8060799015|25031999004|19110799012|41001999006|5062599005|31061999003|38102599003|15080799012|12091999003|1602099012|40105399003|10035399007|102099032|4302099013|440099028|26104999009|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?Y0JFMEIvU2NxSDVDQmYzcHNjRUJjKzRtbXBraXJhTGVDa0l4MUN5ckNXN1F3?=
 =?utf-8?B?Sk44UDJQRlQxOENxa3dHWFdvVVFoSHZtcWEweUxWcHpBOWkxY3N2T3RwS2pk?=
 =?utf-8?B?RklsVERxMHlKT21CSDRWRmdLdGRxaGpsanRzTXhUT0IxZmgvV0N3UmptdWp4?=
 =?utf-8?B?UnI5NHR6Nld6bCt0bndjWE02dlNSUm91bkJhcWNwb01BdmRQTStMZnAyVjcr?=
 =?utf-8?B?eUlLN1dvdnBHdDFRdDdGYkpod3ovdWsrajBtbTh1NFhRRlpScFFnMDhvNkl5?=
 =?utf-8?B?MDFEcERjOUpvSkxKUmUwY200UUMyNXNkWnZTbFVlT2VOcmEvclZReXFuMFdX?=
 =?utf-8?B?bGR4akVRSDJ0Y2NWVjdZWFNzckJtamJzUnAybk9nRmJvc1lvV2VMa0NKcDlR?=
 =?utf-8?B?TDNIZDdHamo3QWdwZnhRdWwwNjJrZHQzVVpaRUc5elhsbU0ra3BYTjZjRkxs?=
 =?utf-8?B?OEV5RlVDdm9xbEVhVkp4SlFxem9PQ0daVjBQcFp0SE9GZ1l3R09qcVpPTExk?=
 =?utf-8?B?RmVYdHNya1k1S0hjOGFYOUNhb21PaWN2Q3J6cE1sSlhyQ3Z6Qjl0QXcrZjN4?=
 =?utf-8?B?eldYM2tFbVBxc1hlQmtIb3dHWWVWbVd6R2lDN0g1S044dVpKR1hkSXlGVXVl?=
 =?utf-8?B?NVhOdmpBejhRaUJ0czVzSFJieVprYnNyV0FKSnZpbEZZRHBJU2o2T1lxZGxa?=
 =?utf-8?B?N3ZvMWxvTGtkY2RkRWZFeW1ORWxwNmd3RmkySXpWMlR2a294MURaYW1vcWgx?=
 =?utf-8?B?VllCRzBxMTdscWFDN0hMbTEvUWZzOW5NUHpXZVVzeTJzelY5bldtSDlGSG5W?=
 =?utf-8?B?Q1k3UkNXQjlHaUdwVlVjWUhzalZKS0dsMHNjUUhLYnA2NW53RGMrVG1wajZq?=
 =?utf-8?B?YjJVQzhaTHBEbUFJUmFkbXR4STRMTy9zOFNxOHpBYWJuU2tPRFdVTnVBU3F0?=
 =?utf-8?B?NS9zVVFvOVEwZVd2MjdjWUMwV0FpVWg2R2M5N0d6MnlXamVjL0t5N0FSVXhR?=
 =?utf-8?B?NEx5Q3g3Wkdqc3cwUjU0NHFnV3VIaVplT041Mk92M0xrbTZIalFxbklKYkFz?=
 =?utf-8?B?RnE5YmpXb0R5ZzRYRzBjZWYrT0w4MkF4ZW1oNGJ0NGt1eDhPa01WUzE2N091?=
 =?utf-8?B?MngrNW9hYTdCOWk2ZDdIK0Njemc5S0pxQ2QrYU1HQTJRNDJyYi9iOElldTZ3?=
 =?utf-8?B?MEl4NW44RzNEcTZGS2dLckgvbTdTM0F4VXE0SHk4Nmd5THllZ0tOR09PQys1?=
 =?utf-8?B?dG8vR2VLTERKRVJPdWFJWk5kaEFoWlFtdDFKU0k2eVh6UFdRczlIdDFDWVdV?=
 =?utf-8?B?VVlTN3VuakRza2ZQL1dmZnR4am01bEUrMkMzbjJvaGJsTlU5SWl3cWNSWGZx?=
 =?utf-8?B?K08rREovV2JpV203M2w3czhwdGZWcTJ3NmdqNC9ONVREVVhqVjBDRHY2aHRE?=
 =?utf-8?B?MmhoeHhhS0hlUy96Smx3czYxVHlzeWNHQjhCbmJ1dkhCNkR3b3R6OTh5QUxa?=
 =?utf-8?B?YXByMWZkMER1TGt2UGlEWDRaL09CWUpucVBtNXViNTlhblMwSGxNbkpqTnYx?=
 =?utf-8?Q?BYybQm8asHxgMZYnTlYdBA/7c=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UG56ZkducHZNbTVaeVQyYUJ3dHZwaklVRmNpM0JwT3YrUW5qUHNKWXdCVmdN?=
 =?utf-8?B?UjluOVFYbE51K1M2T0dPUVJwdTFSb2RjWVhSSTNHa2d4Ymk3bUY3WWkxY1BT?=
 =?utf-8?B?cldERlZBamVmOUY2dzNGTnRrbllUTGRVVzZleGlPUW9tN1MwTkVjcHFKT1Fr?=
 =?utf-8?B?RXpYS21PRGxxclF6bUJsVUhNRVVQQjRhdnl3OTF0Ny9JdXg4NmNodXkxSkpJ?=
 =?utf-8?B?RmNXWVhuL2xYRitTN2c3VTE5dVo2UWtOckxQUFZXYm9NRjF2Q3I3NzFzL05N?=
 =?utf-8?B?OGQrclNLeTJhY0RpbUtVUWx1eHZPQmpTbDdqL2FBb0NHTzQwL2lVd1lTRVJR?=
 =?utf-8?B?eXhzVnF6QzNsZzNZRnZHNDN2Y3Y5NlhYdHZJOE5Wc1lWNkVIOVZLTUhub09Q?=
 =?utf-8?B?WWhzQ05jYUZuOTlYNTJIOFYrOGdqemxMQzEwTk8vVUs5dkczT2tPWjhpWVlD?=
 =?utf-8?B?OVNqZWxITldGVFlXVzkzaEFVMzI0VkNmd1pXRy9XRUN1RnU2bHhrd3IySm94?=
 =?utf-8?B?b09UamE5UnBwSXhRN2tQYVhvaVhIc1JqM0pSdHNBa0Vnb2VSQ3drZkpMdVJR?=
 =?utf-8?B?NGNibHdxTjZaUFN6ZXdxckVYMUQrdVVJQzc2a2hScTU5SFV5OFhXc25haHZo?=
 =?utf-8?B?d2F3Nk5rOFBGME9idkV1czJrL2NCSVlrek5LY3BRM2lqTWV0U2xSSVhZSVc0?=
 =?utf-8?B?TmZZd0lyYWEwNXF2dXcxaVc1T2dMbFJiVXJPeUdnU0QzVzVUYjNXRkJJSU9I?=
 =?utf-8?B?VnVmNXBVbnNZM3cxd1Z5S1p6NjZMczEyTFNTd0o3R2lmc0Q5U0wyT0VrdHJR?=
 =?utf-8?B?Z0l0VmhSNDhBbTJEYUFacml4Uy92RktxM01VbzkwTzUwdFdnSFYvSkE5clBh?=
 =?utf-8?B?TlkyVWNXRDhuWjg5VEgzcVNBc1o0VEhBTWVkaFpTT0pxQlBmU1JPWjhCT0RV?=
 =?utf-8?B?dWNKVFczZnpmbnpMYnkvZkQ3MENESlpOaTlVRUdXdXFLV1RrakxDZFJpTnZQ?=
 =?utf-8?B?ZEhpZDhFcWVMYXpIZUE2L0ZJV1Q1NTFVWjVQVkgzN2ZRTUFzL1JuZ0l0T3JW?=
 =?utf-8?B?eWpHWEkvd2dYSWRaR1RmdGpBekwyc3NoUzJKY0FNWUhRZkxMZ3UrVFJBbFVj?=
 =?utf-8?B?V24wMDlDdkphaXJ5bDlVMGc4bTAxdC9HRmxXbk9walYyWDlaQnNnTFdHSnZY?=
 =?utf-8?B?UGRrSzNEeHcwMmMxZDd3V3pNQTZEdHVYbjlrZitNa0ZBYmk3NjJWQWdiYWVa?=
 =?utf-8?B?TElDTUZyMWVuVkVjU2NDdzBiclZ2NmwxOUhCZC9ibVg3WlZFcnJudzlWRDVJ?=
 =?utf-8?B?NDNCbWdPMkt2TUYzSFNjSGdRdFhWdFZvM05lYnpSRVAvdkwyTTVwRm80NzQx?=
 =?utf-8?B?alFKWHlwd2tPNWtWaVYrQ2g3dTJsK00zaHpQOGdzM2EycWR0b3YzZUtKR2lF?=
 =?utf-8?B?cU43a1UwbFd0ZkdxL2U3bmxYcHdjOXErMDdpSGhyT3g2a1dQeDlQWVRoZC9B?=
 =?utf-8?B?aUYvUXN3ODRsb1FvaWJReW5jRzl5YWxxSXVYcjVXM1U4T3VYQkE0NmdSQTIz?=
 =?utf-8?B?eGQ0bldpdkI2ZnpQNXBKNDNXQmdtbGlxdm1hanNmZkVpWUljT3RiTmI3SXVB?=
 =?utf-8?B?dzNqcDlLK2IrajhwQVpsNGxwYytBL2VmMVFRM21SNGZEenowV3hvbHZ2QlFk?=
 =?utf-8?B?ekR0WlJRS3lUejFoUktuR1Rwa0kyblhBcjVlajdOWHcyRlVVS3ZaTVUwbW5j?=
 =?utf-8?B?SlV3ZkRuaXk2bmxmRXBEVWRQSXN1QURXRGUxU0Z0d2ZoYTRtbUVzOWhMd3B5?=
 =?utf-8?Q?OpeZ2+Aqn3QIWt3EIoyKScCVdEVZXytljMTAk=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7368ea3a-d854-4113-281c-08df5b19bbbc
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:10:19.1574
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB18032

dXZjX3ZpZGVvX2FsbG9jX3JlcXVlc3RzKCkgaWdub3JlcyBzZ19hbGxvY190YWJsZSgpIGZhaWx1
cmVzLiBJZiB0aGUKYWxsb2NhdGlvbiBmYWlscywgdXJlcS0+c2d0LnNnbCBpcyBOVUxMIGFuZCB1
cmVxLT5zZ3QubmVudHMgaXMgemVyby4KdXZjX3ZpZGVvX2VuY29kZV9pc29jX3NnKCkgdGhlbiBj
YWxscyBzZ19pbml0X3RhYmxlKCkgb24gdGhlIGVtcHR5CnRhYmxlLCBjYXVzaW5nIGEga2VybmVs
IGZhdWx0LgoKQWxsb2NhdGUgdGhlIHRhYmxlIG9ubHkgZm9yIHRoZSBpc29jaHJvbm91cyBTRyBl
bmNvZGVyIGFuZCBwcm9wYWdhdGUKYWxsb2NhdGlvbiBmYWlsdXJlcy4gT3RoZXIgcmVxdWVzdCBh
bGxvY2F0aW9ucyBhbHJlYWR5IHJldHVybiBlcnJvcnMsCmJ1dCBsZWF2ZSB0aGUgdmIyIHF1ZXVl
IHN0cmVhbWluZyBhbmQgaXNfZW5hYmxlZCBzZXQuIFVud2luZCBib3RoIG9uCmFueSByZXF1ZXN0
IGFsbG9jYXRpb24gZmFpbHVyZSwgYW5kIGNsZWFyIGlzX2VuYWJsZWQgaWYgdmIyX3N0cmVhbW9u
KCkKZmFpbHMuCgpGaXhlczogZTgxZTdmOWEwZWI5ICgidXNiOiBnYWRnZXQ6IHV2YzogYWRkIHNj
YXR0ZXIgZ2F0aGVyIHN1cHBvcnQiKQpMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yL3Nh
c2hpa28tb3V0Ym94LTE2NzU4N0BrZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IEtlaXN1a2UgVHN1
a3VkYSA8dGtka2VpQG91dGxvb2suanA+Ci0tLQpUZXN0ZWQgb24gVGlua2VyIEJvYXJkIDNOIChE
V0MzKSB3aXRoIGEgTGludXggaG9zdC4gVGhlIHBhdGNoZWQgYm9hcmQKa2VybmVsIHN0cmVhbWVk
IDEyIDMyMHgxODAgWVVZViBmcmFtZXMuIEluIGEgdGVzdC1vbmx5IGJ1aWxkLCB0aGUgZmlyc3QK
U0cgdGFibGUgYWxsb2NhdGlvbiB3YXMgZm9yY2VkIHRvIGZhaWwgd2hpbGUgcXVldWUudXNlX3Nn
IHdhcyAxLgpWSURJT0NfU1RSRUFNT04gcmV0dXJuZWQgLUVOT01FTS4gVGhlIHRlc3QgYXBwIHJl
cXVldWVkIHRoZSBidWZmZXJzCmFuZCByZXRyaWVkLCBhbmQgdGhlIGhvc3QgY2FwdHVyZWQgYSBm
cmFtZS4KCiBkcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZjX3ZpZGVvLmMgfCAyNiArKysr
KysrKysrKysrKysrKysrKy0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyks
IDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9u
L3V2Y192aWRlby5jIGIvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y192aWRlby5jCmlu
ZGV4IGIwNTcyMTExYy4uYzgxNmEzMWU2IDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9nYWRnZXQv
ZnVuY3Rpb24vdXZjX3ZpZGVvLmMKKysrIGIvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2
Y192aWRlby5jCkBAIC01NDgsNyArNTQ4LDkgQEAgc3RhdGljIGludAogdXZjX3ZpZGVvX2FsbG9j
X3JlcXVlc3RzKHN0cnVjdCB1dmNfdmlkZW8gKnZpZGVvKQogewogCXN0cnVjdCB1dmNfcmVxdWVz
dCAqdXJlcTsKKwl1bnNpZ25lZCBpbnQgbmVudHM7CiAJdW5zaWduZWQgaW50IGk7CisJaW50IHNn
X3JldDsKIAlpbnQgcmV0ID0gLUVOT01FTTsKIAogCS8qCkBAIC01ODMsMTAgKzU4NSwxNiBAQCB1
dmNfdmlkZW9fYWxsb2NfcmVxdWVzdHMoc3RydWN0IHV2Y192aWRlbyAqdmlkZW8pCiAJCXVyZXEt
Pmxhc3RfYnVmID0gTlVMTDsKIAogCQlsaXN0X2FkZF90YWlsKCZ1cmVxLT5yZXEtPmxpc3QsICZ2
aWRlby0+cmVxX2ZyZWUpOwotCQkvKiByZXFfc2l6ZS9QQUdFX1NJWkUgKyAxIGZvciBvdmVycnVu
cyBhbmQgKyAxIGZvciBoZWFkZXIgKi8KLQkJc2dfYWxsb2NfdGFibGUoJnVyZXEtPnNndCwKLQkJ
CSAgICAgICBESVZfUk9VTkRfVVAodmlkZW8tPnJlcV9zaXplIC0gVVZDR19SRVFVRVNUX0hFQURF
Ul9MRU4sCi0JCQkJCSAgICBQQUdFX1NJWkUpICsgMiwgR0ZQX0tFUk5FTCk7CisJCWlmICh2aWRl
by0+cXVldWUudXNlX3NnICYmICF2aWRlby0+bWF4X3BheWxvYWRfc2l6ZSkgeworCQkJLyogT25l
IGVudHJ5IGZvciBvdmVycnVucyBhbmQgb25lIGZvciB0aGUgaGVhZGVyLiAqLworCQkJbmVudHMg
PSB2aWRlby0+cmVxX3NpemUgLSBVVkNHX1JFUVVFU1RfSEVBREVSX0xFTjsKKwkJCW5lbnRzID0g
RElWX1JPVU5EX1VQKG5lbnRzLCBQQUdFX1NJWkUpICsgMjsKKwkJCXNnX3JldCA9IHNnX2FsbG9j
X3RhYmxlKCZ1cmVxLT5zZ3QsIG5lbnRzLCBHRlBfS0VSTkVMKTsKKwkJCWlmIChzZ19yZXQpIHsK
KwkJCQlyZXQgPSBzZ19yZXQ7CisJCQkJZ290byBlcnJvcjsKKwkJCX0KKwkJfQogCX0KIAogCXJl
dHVybiAwOwpAQCAtNzk4LDExICs4MDYsMTcgQEAgaW50IHV2Y2dfdmlkZW9fZW5hYmxlKHN0cnVj
dCB1dmNfdmlkZW8gKnZpZGVvKQogCSAqLwogCXZpZGVvLT5pc19lbmFibGVkID0gdHJ1ZTsKIAot
CWlmICgocmV0ID0gdXZjZ19xdWV1ZV9lbmFibGUoJnZpZGVvLT5xdWV1ZSwgMSkpIDwgMCkKKwly
ZXQgPSB1dmNnX3F1ZXVlX2VuYWJsZSgmdmlkZW8tPnF1ZXVlLCAxKTsKKwlpZiAocmV0IDwgMCkg
eworCQl2aWRlby0+aXNfZW5hYmxlZCA9IGZhbHNlOwogCQlyZXR1cm4gcmV0OworCX0KIAotCWlm
ICgocmV0ID0gdXZjX3ZpZGVvX2FsbG9jX3JlcXVlc3RzKHZpZGVvKSkgPCAwKQorCXJldCA9IHV2
Y192aWRlb19hbGxvY19yZXF1ZXN0cyh2aWRlbyk7CisJaWYgKHJldCA8IDApIHsKKwkJdXZjZ192
aWRlb19kaXNhYmxlKHZpZGVvKTsKIAkJcmV0dXJuIHJldDsKKwl9CiAKIAlpZiAodmlkZW8tPm1h
eF9wYXlsb2FkX3NpemUpIHsKIAkJdmlkZW8tPmVuY29kZSA9IHV2Y192aWRlb19lbmNvZGVfYnVs
azsKCmJhc2UtY29tbWl0OiBlZDMzNTcxYmUyNDY4MzNmNjNlNjM3ZTYzMzNjY2VlZGU3YmUyYWIz
Cg==
