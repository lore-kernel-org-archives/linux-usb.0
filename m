Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797079437;
	b=fSwPdScbbgoUf52rEIGl99M57FMu0FXzxPFSQu+dIgh/gtTeI9Jpxu8SdGU/db2TSsHx
	 HC/3pQuwi+0bQb1Cz5pVPy5giMiM7tnT+CMbl0eswo/h3p7AJi4LzEjfsqCLPAE6GaCgM
	 LaN/S2XXp1iKMICN0p+ERzNNeM42VTJVT4Zhz2X5/R/AclWufIEbKsiR0PBzXdHJm/NHw
	 pEOSTe7sLuFjMufPxSI1uDsCxKrs02H4HcDA7RzBhGtUavyAomzSdYMfzOp8e/rSn+DyF
	 RtiYwzMJP1kPYvfrlS+Z65DYp3Lejz5+IarBI70668dqclINfsk9b9bNYnce6OLY4iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079437;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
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
	bh=BdDKVrYQ0Snz8cGnopptrbnRsIxx0wS6CkTEKo+eLt4=;
	b=BoD635P81FzDyKIrxCBoKodaPaG7W1XS9Mx3vzQo0Gr1D4lk8R+5gKWCA2pfTDDpt7/A
	 PO94+AdedeSc8eSSFaKg+SliqUKhxYhUq6G0oTCloWaWoYzHb+5j61PmMwePYcM6sfQll
	 yzGBskKOhyECbird9GTUp7NuteEdiR3mBAVQdrDQ4E8MNnqjMM/TERaz4Lq0wZ+5rDbu9
	 rj+Tl74KQnX6hR84U7CwZQNjewgkoO+n39OOhlQYWQjaJPLYfwewmTjbC7w2dvqYxdS9m
	 4dD/uwN+pE4WUvGXlWDKeTCX7heaCrQPaw9Yl0x3SDyLX6UDZfDiuztRkY2/Qs6gG5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AapGh2Ye;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.91
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013091.outbound.protection.outlook.com [52.103.20.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7E9606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 12:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=AapGh2Ye
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQ0C1qjnsWwFx0QCWqCttk0XpJAYipN1Ihoca7awJXbf3N/rIG4/Az1AzhVkBFgTtsJISXdS8crp2znxhjnkeOW+iRDnRvu7oKEBja+FJSSBGS5jKjBoDXGa76cq1BGGur01BiEuZwlujdSwGVSEKMEOOAWpW7/rHPmeYF3Lrh0tSLCrQi7oZT9AIBK+KvvJDYNw19HS8L1eSJ1FkJFJ08j1e4coq2ACegf3WqCTHbN6I+GbIDWfU6kr3ZfMAMiMGVH0OdSh54DiDKLrp51Ynrad9I0OxEAF6Ap2SX+nFnY+Ra3ngC4K3I2X7IXve/kn/nif+TQNm17NEl5j9k708Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BdDKVrYQ0Snz8cGnopptrbnRsIxx0wS6CkTEKo+eLt4=;
 b=n0+o2ELXasYO1ZsOmHgmyw3964xQ1aZbOxGjLwPDlhcdtmCgxbTZJ5Aw3zDO88BpChTZtNycfr9UIqc4icaJEerWdvcJ9z0UUHSxUooo/18k2lacUNPsodW5SxsrpJktyTPTKilP7tfDSKp0k8Pc9i2tDi+wA9s5lDtHBQxHXuPbf3IOICSCoEfyKcpLvS9Dt6J3ENW0OIbU0zl+4qQwh+5AaFmRm5t9hXtY9Z9Y0oAPHTc1magEf+4eRkIyAd8Ub9PuEDCFHYtS2ZsU847OHROM5ZKIcHTyMNoUQx3VRmQZGg1xjyhzHIFAPIvt2juNhB1NzbJUCyqw/qQZKbCbdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BdDKVrYQ0Snz8cGnopptrbnRsIxx0wS6CkTEKo+eLt4=;
 b=AapGh2YeMqhdnIWtlLIMp6LkV0BaTi3vPvYOuSxcottZHbDtxqmPv779uUemXPqLMxHrzZEZ590ZwKro6qz6ueCXAb2inus376fbgpoE4+G6PCEzRULoyKVFZWmTY4S7LSIumwpg/dJzUjjwHzPU68li+0QPkeYvvbLybIUNt1PXGBuxcEgl69UkbMWnQtkyPyIYvLN88T9oCfVt/gWrgkE5wIyhS3xDBKLyzyk8yvwEXEMfjDlZcFwYIwBguDPB0B1Kjj088Y4V6Mhf0+R1pwsAAeQ/Kj+AaiIOwyEoIUb+71VVu6IYm82sqPh2pYfuBGm0MfR3tBji4kC4YFQvmQ==
Received: from SA1PR19MB8021.namprd19.prod.outlook.com (2603:10b6:806:389::12)
 by DS7PR19MB5998.namprd19.prod.outlook.com (2603:10b6:8:81::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sat, 12 Dec
 2026 12:43:54 +0000
Received: from SA1PR19MB8021.namprd19.prod.outlook.com
 ([fe80::d06:7558:d407:b2f3]) by SA1PR19MB8021.namprd19.prod.outlook.com
 ([fe80::d06:7558:d407:b2f3%4]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 12:43:54 +0000
From: Lisan Darrouj <lisandarrouj7407@outlook.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: slnjitxkvpcjjwgvfdjx
Thread-Topic: slnjitxkvpcjjwgvfdjx
Thread-Index: AQHdijZykH6iBJRHm0e3cCRr4PvyTw==
Date: Sat, 12 Dec 2026 12:43:54 +0000
Message-ID:
 <SA1PR19MB8021E2DEF9FF2FB74BC1058BD4522@SA1PR19MB8021.namprd19.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR19MB8021:EE_|DS7PR19MB5998:EE_
x-ms-office365-filtering-correlation-id: 4b250eec-8c96-4085-2d85-08df584d9508
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|39105399006|4040399003|31061999003|38102599003|19110799012|8062599012|8060799015|20031999006|22091999003|19101099003|24121999003|24071999003|15080799012|14065499006|10035399007|40105399003|261007181701699018|261005200801699003|3430499035|11120399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?qUnvcY16BKgYVRtIWm3SNSk+YU84PePqyM769S9br7sVIB/m+ARtK2WaQoCk?=
 =?us-ascii?Q?wGOn4VZj3Rf2Jc7jVnkjVusFjOQ70XSlgyyF/Z9Pzf1Tj7uIGJXCoah1L04/?=
 =?us-ascii?Q?5EVRinhqFP86FwlySm869pgHo9lKAuKvPCuXrS+xbyY0+LNQfbXDaIYmeQ2j?=
 =?us-ascii?Q?zSAWeZFZN0lpdEdl4pgn0yfx1dSdo4aJLkCDWzSmBExnKPQFdRT8zk8dd5eF?=
 =?us-ascii?Q?h7MdkSpUaqGI8f7stoUSTCgYsWHplSuZ9EC4EYLQGzcPHNQ6Fs0feRl9tb/3?=
 =?us-ascii?Q?zEsZQsC4JouGpjhJFYfacYqZ0S+bJy9tD/4yEPMqfo9E+XBIqRMN9Nz/mTbn?=
 =?us-ascii?Q?yVmox38TF2Umv+/bPSwiSAYaFOP8taYHZ/5WRLGFKJcf30D92QMpBFnrwyU6?=
 =?us-ascii?Q?peQKopUgCHyHXZwVfRr2zxDgUpS5R8f+oFWLPTiRYqV0RHXDY1DqhFLIlh3v?=
 =?us-ascii?Q?5j+kxMl21jSJAQZylbt6Tg5Lw9ECZYE8qwm0NKZTH6NWGBt05k5rajd/IA76?=
 =?us-ascii?Q?hv2VG90245RvgHdKQmEQ3Zwtqznas6HoFP4I4Fsd9fupXibAp/gVMNtJzMo4?=
 =?us-ascii?Q?TT6VhSw7ZhgisMd0WI0bsiO0nhPyIQtTGq+0UqpT2+AbBDa9BdSpOapO3jOH?=
 =?us-ascii?Q?izaoNB4CT5C2O13usiLqTQNIynIPiFsv2b7qxcxRiM+aXJdCPDxOQIFUjdbR?=
 =?us-ascii?Q?HEpMr+PpCbD2CmWC5e8Pl1qctfNk4xuF0kvb4EDH3jKYhZVa+ISvbwDw2F5B?=
 =?us-ascii?Q?XmMiSNeEJyN7H+EEJF2KEW9TZXXR8rdOVvqxRqMXzhBOv9n6Fehy1N32JWNa?=
 =?us-ascii?Q?Noz/AYXUWniQD+46cao8EbgxTGJFrgxtJtrEv5gLpNmtYCLHPLvy8BV8efhC?=
 =?us-ascii?Q?FwOn8voaQ5HcpvG13GZcF04yRV4ebp9q2j6FYLh2P73Fxa4MjAt1mDC82DZ2?=
 =?us-ascii?Q?f2XzF8vSayoEjfN76VX08b0EXBW160vNh86HbBnBmaoB1bLwsJ2ypvFaTy8i?=
 =?us-ascii?Q?4xx6fqBX8fCa2n4qwKcFdsy5pHDfvwNIGkFIyfaHU5SErRQpjRG3S2MLWDDL?=
 =?us-ascii?Q?nJmMsSMTHri2FVkr3ISLUrbB7e2mX3B5UX6nU5VqL6M+HsO5XshYVbany4zH?=
 =?us-ascii?Q?1COHgVMU0ZHgvxy2eq6Bo2bfzYHO+hLHZg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?PChGybCOUNiOd57tROn1Qwtc8KgrYk5kZfHkQ4gGc5LRt5Patl3qyX5jSzJR?=
 =?us-ascii?Q?d0BLgKTasopz9nxRB7oUOz+jlt4bv/bmejvxio+Du5oj+ozoID6osmjX7ENC?=
 =?us-ascii?Q?vd3dCKFaTBUnj0EFB04AKv9gpQJnbniY4tV9IHE4aXMO0eKTr5UDbvihCMOO?=
 =?us-ascii?Q?Ce4Gj4EWKZLEUJxmSxTWKw+jYEGkOoEnpxXyUljJEOiRDL+551TYjj2ZiXCs?=
 =?us-ascii?Q?j89ACtiBgK53nwAo76bKoDGCX28hqX+wdP2gr0aXcfLViXPD0dA6guRP2lKO?=
 =?us-ascii?Q?Z/+Zn/7w9hG0y7x/s8S7uFDaq1I98tNQYz5CINijp1kZoCd6cCXtbfwkzu98?=
 =?us-ascii?Q?DIRkJ9KFVdCgvxuFZqRMGocs1kjzP1/RtKjYOd9fIFwPT0ihuLpleQ/J+InJ?=
 =?us-ascii?Q?ULHUiXLOsUQFlm0SnoPO86sFcDL2YgA2oEhmNbowUs/541t4nB9NS0WlIHW5?=
 =?us-ascii?Q?oBySc9I8UiMBUWQkRmYFiPuqbHiSDI26KiKJCno4MGY+HtfkLHdOIpy2w0+y?=
 =?us-ascii?Q?nE1GOFG19xlFc72yefKnL/RstnsINvSK0+Z8A+CIdomddTp7+UsMPN6uQNox?=
 =?us-ascii?Q?tixB+3q29dFET3bPwVDlyepzqVh4Hbfo+zE/lNVKXIdqz2uaNBFAvwKAOmPS?=
 =?us-ascii?Q?UHNl2TvqNZ8Zx8s3V4vwFhKS82NU3VCfgE03e5/HzPkAmgW1deIB1dTVUDwf?=
 =?us-ascii?Q?8Vvoc1x6rQRhTdF7tnN5TTLooMsZdDpGAvYYWHmHwiutgHuz09MTyA4hOHcL?=
 =?us-ascii?Q?USaKlSsbyAH2I56swVMPudVzxKEX4ZkMVnmE2W8eDDpQIc3Y4g/FLRyurxHg?=
 =?us-ascii?Q?9yz0hdX2UifLE8L60fJlBvKu0uWklRj8OmXW+gXJS7i6/wmLX4Cd4AieYO3U?=
 =?us-ascii?Q?hmDGt+rAFoWBgXbzq7YcKp7r1sUZzQ6ZYCkUlUCwEwoxCoq1LgQ4R9FJds1m?=
 =?us-ascii?Q?VoWakS6k2MyZoD6QJS4/X6pa+gdB86jINm+eVpb6jxmaridjw8AaG4wUgLES?=
 =?us-ascii?Q?1RLxVZnfTPIoRoX7js+HaZ/HP0JqAs/bSbJ+Aq6H0CC80Q2c80Ve6x+EFrTt?=
 =?us-ascii?Q?QZivgiv91vslvrtPPCr3YhITzUDYijzIvXc74Ml90KD0y8tSfhmxYkuqYqBw?=
 =?us-ascii?Q?OZhGndtYA+AQVtJCdJIAwE/ZCZfyeyMIj9RCFwxH+HNbKA0pUQukb4s78dec?=
 =?us-ascii?Q?Xr0MFY+OwYgE8Fq/RRJpvEDopQeTN9GoUtD0KNHsJrMDXqSmdn7RcvPZM7e3?=
 =?us-ascii?Q?dTObOsrhRRYiSdHkaHD9wzlFLAWGX6cSfXkjaVKhrOPA47p6wJo10aqFzwXX?=
 =?us-ascii?Q?EJefGRzEKLW12RoDnf83i7f76Wr6sV9ybyhTMzpRRXIgvysF6D6NMRnygEKn?=
 =?us-ascii?Q?HONDpyS8NJMyRTchwheC1gBYQCL1?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB8021.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b250eec-8c96-4085-2d85-08df584d9508
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 12:43:54.5465
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB5998

rjvbv----OUT++++WORLD=0A=
http://64.176.236.106=0A=
jbjjxzniyaoezopva=0A=
2026/12/08~2026/12/15=0A=
----ayaajzzrfmouiio=0A=
[45].---zkkvd=0A=
[77].---omvacogpcfmwmgjy=0A=
[40].---kpqhjhvbmuw=0A=
[60]---ceaaovkxrdoosdum=0A=
ertwfqxttoxfmyvlkd=0A=
