Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006666;
	b=Zup73lUUWQPahNQg6Yusn8yly717GmaCQz1ovsDdK0CZe3BYqg7O/JpykIxKH3+hp6Uu
	 uBJPni978Rgpq8QrcpPSXSePbQPOAL9ik+ob5T0hxEZHx5w4m5imR9wGQa7vhV29BDAkd
	 1HHutBZMAO2JcuOr2VJni3hsHCfevbO7WPM+t5PQWU6reh2gtv7r0xcdeEuXvjnlOHLCO
	 zjmN2Ive96GW3wzw086E+VOQ73ILiV/R56KAAdo4dpU0TNpgNXmOEpBxZus4627vzsdwF
	 VIoGrWzN63j6ho+xLIHBPbeGAFVHd0CAe7qnsgFLLdCyrOZonjC+BxPHKqKr0qxJJYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006666;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=wKZ2d/qycRyh5yo5n9jSaTlkcS4v2d1jCSzbHOKFVgs=;
	b=sAPYMUypu6md7/ym/8YFsf+CzOzxp+tyVgqzORk6zWdxh2mjpF6GASFLEcx4aMvWIo3z
	 5VmDm2hxwZOO25dYoA2oxGAndIBBx1eVKhAOQg/nP6MPBRQ96dHqjKbVM6uXMen+rQD7R
	 R4DgTX8m/oz9Bo7QUfrf4DKRfzGVLNJL/SuUjJP3mkgMtyn/TEBSjCnASrCMefxzb5P7P
	 GqzNSP9NSBYZ+deeVSfcb+Fj7EQro8oDk6v1XerdLBCGe3yK1AA5FIA5O05JZfCrHSfO5
	 iqMC0UKy9pyAYOV+EsB6vovXCl4F0Jqmlqdaz+wf8HBJvv/51nL0b/akCtNTixakhMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=E2tqe0IX;
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5225606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 06:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5225606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=E2tqe0IX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1798006663;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wKZ2d/qycRyh5yo5n9jSaTlkcS4v2d1jCSzbHOKFVgs=;
	b=E2tqe0IXim6cmCGVOrxGeobXOYio0XUdxB3OdRmYk5rS2FK2jrReYwlU6wauieKTlqGkhJ
	U9mkCtyqvL60pazm6ED6N0EsxvuUgzUJ+4NeUJsV3z63Fto+OtvmUl2fSLCdPC9c7m+M57
	rnOhIPxDlCUsotznLfXxlf2r/VXa3Sw8/Q4GWkEgV0cjWvrlg2KTZbeNstUTRJ15C192JW
	rF/ECh9qBW66GMSf+06UDAcJQGR884uemLxgi2CdoEtYNX7cM1m6O66LDJejyUNItTpC8a
	IgVDI8gOKE5IXXj7sSEyMBhw9l/oSf/MYIRKSh8w3/tJQhAqTCQQUdzbZbqgtA==
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010021.outbound.protection.outlook.com [52.101.56.21])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-rJuDOL_3MX-fWy6jujdxmw-1; Wed,
 23 Dec 2026 06:17:39 +0000
X-MC-Unique: rJuDOL_3MX-fWy6jujdxmw-1
X-Mimecast-MFC-AGG-ID: rJuDOL_3MX-fWy6jujdxmw_1798006658
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a4::6)
 by SA1PR84MB3566.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:806:3aa::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:17:35 +0000
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410]) by MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:17:34 +0000
From: "Hu, Yuran (CW)" <yuran.hu@hp.com>
To: "westeri@kernel.org" <westeri@kernel.org>
CC: "andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "chunfeng.yun@mediatek.com"
	<chunfeng.yun@mediatek.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Topic: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Index: AQHdjgPC1QzS7+M2tUOms9l8mD2GqrdixSGAgASIdjWAADHkAIACrr5k
Date: Wed, 23 Dec 2026 06:17:33 +0000
Message-ID: <MW4PR84MB1369C866E77FF3D6073D9F6DEF27A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
 <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261221131824.GA11385@qnap.lan>
In-Reply-To: <20261221131824.GA11385@qnap.lan>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1369:EE_|SA1PR84MB3566:EE_
x-ms-office365-filtering-correlation-id: 97bcfaf5-97df-4134-51de-08df60bc6ed9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|22082099003|18002099003|10067099003|38070700021|261022075727099003|261021121427099003|261022105027099003|261102130727099003|261022115727099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|56012099006|4143699003|11063799006|3023799007
x-microsoft-antispam-message-info: kEt53Xns+V3hvrGfqRvouhIGIOru/CrlkgfNBg6flIB83V7mX0FweLX1MebtIy5k95FFFr43cWeb6lLEQltn9Z2fX5qZmrd1cCymtIF8QN13qyDU3uw845rfVu1/EkVimnaeLgI5/2dwxwk4KSN6T9kndyBbQK08M2emr+5yi27Le/G8O4pF44QoKkMrTnrn25rJExJEsngU8OW3huqOr0CKNvmne2tJcXnWlTOHadbaaj++qIrLVoWegahC0LJcpZK2NHHcYbv04XbWw39XS+EAqcNmYfHtWuABiTGa6SqYB47von3yEdsKq/i1XJU05SeP3QyeAWJwFt0QRvKpWzRuqn2p7eT1hseaYbzHEdcPSOMWcYeubLSERTKy5uqWqrB1ifjY1Qe6z0ccUcIdXHQtNjjZmC/OoGN2QOHMYo4qPCHVIhQGMhOy5/0QUiRVLBsT9TXp2ncKMg8wH13malwJXtHQuJ0BMZiMnQ747+JlcqR75pXnKCgXn3XhyLMqFwnHNaPT4QHXGDT+icfaczzVCXkDVHj7X1l9e5/Urxy7dYnKxiYalSQyRWmdIX80LvnkpLi0yfPDXqD23VwWO6l1xq1WGI7b8mt8NslrDsLkfYzZBk87uzciaoIjsjEZmfEgzdA5iwe7J6TGrGk+LPbd+PEbwGSiLnGEqGdgbw4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38070700021)(261022075727099003)(261021121427099003)(261022105027099003)(261102130727099003)(261022115727099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?thsDZNs97lz7koRWe2LnL5JoOteN+Eq7m9GV+tPsoPmLmY8fObsdsftPxP?=
 =?iso-8859-1?Q?/EClHVXNotvy5fC4lYRla1srIcL1tJsMO0XGDglLLqA2MPgunWD4QZucVS?=
 =?iso-8859-1?Q?T4PSjstDHYjuMezM3bN+cJU1k2wGjNhlXV3LxFT1jCAKCbMHC9DNt3m3iH?=
 =?iso-8859-1?Q?L2Kslht/+8g2sbADAl+BGofS8Vy1UzQiHGL+tqik48dJ6mrKubi/Bn/25B?=
 =?iso-8859-1?Q?Lhd7EKxswmD2Hl7M9jMoB0xHPqMtNIdDF6OSoDhW9ByiuL9Tosp6/4WMjc?=
 =?iso-8859-1?Q?7REVTHAfIpfnVJ1QzLtDIAg86KFpIxBt7/DNL4ERQHLR+usYHfBquukl7f?=
 =?iso-8859-1?Q?HkXiYPuwQv65uARxQJaga+kCKsIzaSjhbA/ctaSePh53BkI+iAfRD5WvGa?=
 =?iso-8859-1?Q?jjtUCiFa7vhfoT23yKZfM6L+lYs2G7dFUyr+DE1vqV0T+esGCEqe3PnCQz?=
 =?iso-8859-1?Q?CXIBiNIkFjGKmGvsMyzqh0DSRKK+OIZYx0U0Tg39ypnrKHK3kvoFUQlBjw?=
 =?iso-8859-1?Q?xC3ontfa/aDBkvsEEOEjdSpGfDLioNy6qWHy6pASdlNuaaP851URlQcpA3?=
 =?iso-8859-1?Q?RjsHKNWmwBksSoNlRQtoD1V78+96WgbV4+dCizYJ+5T2cNyX9d82uPi3Jh?=
 =?iso-8859-1?Q?Fb1yLyl8945mlqoeIwWdySDp0FuvjlNbNqR4FqQRpwZ45otTfn85XemNQX?=
 =?iso-8859-1?Q?8PQp4BlwWCBH7F4ENKwp//bZCvDtLMEC1mavjKazZwByGJSeAReyZ6j3Vv?=
 =?iso-8859-1?Q?rZQEMqIml3QM/gBgzSOszCT/rbIeNoJpsRbI0Vx5jdQXio8oznB7BR9dLZ?=
 =?iso-8859-1?Q?GlYXDlGiAXWHvVTTTMjFCp5WoYcLYMMZaUdtMTnK8w5pWRkC1Gc8Xosrxu?=
 =?iso-8859-1?Q?wo3keZENJmVlQYqEciMPZ5wl1E7xbrr7s+F/yoplaRylN9jqMXON3a01cB?=
 =?iso-8859-1?Q?ZV3WmrHIMFbYkaSxGH4NP4nRQBvTVQY/DwGgSWTTqUhoJFIdXs9VsOQ4Uc?=
 =?iso-8859-1?Q?B+gxmt0xS7Q/XYSyZWKt4CnzYHPo4vCtjv3kdN6ONaIn5jn+LJiiWxdBOm?=
 =?iso-8859-1?Q?r9eQPXefuHOqgVmT2x67FxJVc22yn+0NnuJ/uFMmvxY9XgqXXh19F1uV9X?=
 =?iso-8859-1?Q?xZ0z2sggRGoCIB0DwbtW/zcKjvHpQ+BprSnBKdO34GlPUCkeKsv4/xjnsy?=
 =?iso-8859-1?Q?tRr8Hyn29P9aTRFowPstsr+A/NNXXzNYhh5CqwkKKtQc3zzriGxpybYN1Q?=
 =?iso-8859-1?Q?Rh/AayfyLsbWMo74XYP7O+g9HYLZBdRRp6t4DIKKWIO3oC+eEXf5kwN6nr?=
 =?iso-8859-1?Q?znJadLot69rL/2nCZLpe9OQ2FQUryW0yaTJrJa0KutgCS0Gw+12KOJhDRy?=
 =?iso-8859-1?Q?+w/UPblo9tSSaSOvwfuvYpREWGG06iG619GA9A8Qn5QQr8kntrIP6VzGJY?=
 =?iso-8859-1?Q?J6KQ+uhk1B1dxfaJ8tS6h1+Qhk2axKPHqSp7XEowGvF7v+liJ/JO/sUBYl?=
 =?iso-8859-1?Q?RWO9MTmLLHLi1P7ttmBmNJBrQV2HGLtGZC7V25K/gGjPjx1XINk5CzZ0km?=
 =?iso-8859-1?Q?9PonShahenueFX4BjKTF5UozL7VBZ7+asX6jsSdbaFIr+AtQZFWD1SLrpn?=
 =?iso-8859-1?Q?KxIGAEtdnQDKfqqVC85QlBk5jPOqz32BMxyYmgLs68AKpjt7ZO3KrpdV9E?=
 =?iso-8859-1?Q?18DDVXTA3KP5GsNkdOoQNWrchoiYGtXaUY23x8daOv4pTqvHWumpqKN+/Z?=
 =?iso-8859-1?Q?hM/rSfF6hY3P/4yBahtrAlBcxqUgOGRGUvexlPxbnO+oH2?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IklhGqaqN5gKglPnAdUvTtMXwhpvEIZnuo/XgCTpcUf86v53OHZC7pZsgiP5LQfTZlx7jaHoMfWN8xXFxYkJY1Fpx/mMJi0trfZ7DZ38mtB0eBclv93ubgUrSmI7YNyRrGTbt/buuiLleuxHgTK78W2MO/9HyFvt9ZFeU9ii3Iuv/MbnC7jbiTBDvmVJgjCBZJwLeaGCEqq3pYX9cJkrY47w7VkpJNPkYAG5EPt6G+a0E1yIY44qUgPYcWZbIY+ggXskZmdazbq40hC8122Z9120lbj+bnfzEqmAEjHbIUSwltHP6GkUhkSpoQfYH7nTSl1H0GH+besTUuWx7m5Ymg==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 97bcfaf5-97df-4134-51de-08df60bc6ed9
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:17:33.9617
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PMiYYH1td+GPAzCR2gbQo9H1H8NIOD4gJCS4TBsCr5XfnouWDLU3MB5v/omVYSUC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR84MB3566
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: aKagU0O-X0xywwOihs9IV4jlyuSqufQtprQak4uvdPE_1798006658
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Hi,=0A=0A> Do you have chance to try Intel host as well?=0A=0AYes. I repeat=
ed the test on an HP Elite t660 (Intel Gen12 host) with the=0Asame HP Thund=
erbolt 4 100W G6 dock (NVM 45.83), using the stock Ubuntu=0A7.0.0-56-generi=
c kernel with thunderbolt dynamic debug enabled by=0Areloading the module. =
On one boot I ran 11 suspend/resume cycles: 8 s2idle=0Aand 3 S3. Four of th=
e s2idle cycles and one S3 cycle were the first resume=0Aafter re-enumerati=
ng the dock. In all 11, the link was up on the first=0Apoll: no "link is no=
t up" samples, no "lost during suspend", and no USB=0Adisconnects during su=
spend.=0A=0AThis is not a like-for-like comparison. The link runs at 10 Gb/=
s x2, and=0Athe only retimer enumerated is on the host side (vendor 0x8087,=
 device=0A0xd9c); the 0x1da0 retimers are not enumerated.=0A=0A> This one h=
ere (usb 8-1) looks to me that it's the USB 2.x that goes over=0A> the same=
 wire, can you check?=0A=0AI checked. usb 8-1 is the USB3 side: when the do=
ck is re-enumerated the=0Alog shows "usb 8-1: new SuperSpeed Plus Gen 2x1 U=
SB device", so that is=0Athe tunnel over USB4. The USB 2.x devices are on b=
us 7 ("usb 7-1: new=0Ahigh-speed USB device").=0A=0AIn the failing resume n=
one of the bus 7 devices disconnect. They only get=0Afour "reset high-speed=
 USB device" messages at 342.8-344.2 s, while the=0Afour bus 8 devices disc=
onnect at 344.49 s. The other failing cycles show=0Athe same pattern. So th=
e USB 2.x devices stayed enumerated while the USB4=0Alink was reported UNPL=
UGGED/CONNECTING. I cannot tell from the log=0Awhether the USB 2.x link dro=
pped briefly during suspend, only that those=0Adevices were not re-enumerat=
ed.=0A=0A> I would like to see the whole dmesg (remove all the identificati=
on like=0A> UUIDs if you don't want to share them). Full dmesg is important=
 to see=0A> the whole picture and also what people have in their command li=
nes.=0A=0AHere are the full sanitized logs (MAC addresses, UUIDs, serial nu=
mbers=0Aand hostname removed), both starting from boot:=0A=0A  AMD (HP Elit=
eBook 6 G2a, Ubuntu 7.0.0-48-generic):  https://sharenotes.dev/safe-fly=0A =
 Intel (HP Elite t660, Ubuntu 7.0.0-56-generic):  https://sharenotes.dev/bl=
ue-pigeon=0A=0ADynamic debug was enabled by reloading the module with "modp=
robe=0Athunderbolt dyndbg=3D+p" and re-enumerating the dock, not on the ker=
nel=0Acommand line. Because dynamic debug filled the kernel ring buffer, I=
=0Aexported the logs from the journal using the original kernel timestamps.=
=0A=0AThe AMD log covers two failing s2idle cycles, the D3cold unplug/replu=
g=0Aand a third failing cycle. The Intel log covers the 11 passing cycles.=
=0AAll runs are on unpatched kernels. The AMD kernel command line is:=0A=0A=
  BOOT_IMAGE=3D/boot/vmlinuz-7.0.0-48-generic root=3D<redacted> ro quiet=0A=
  splash crashkernel=3D2G-4G:320M,4G-32G:512M,32G-64G:1024M,64G-128G:2048M,=
128G-:4096M=0A=0AThe Intel one is the same apart from the kernel version. N=
either has a=0Apcie_aspm option. The AMD log also has an amdgpu WARNING at =
273.2 s during=0Athe module reload that I have not investigated.=0A=0A> I w=
ould rather figure out what is going on and hopefully fix it then in=0A> th=
e correct place, not add workarounds that may hit us back later on.=0A=0AAg=
reed, I would rather understand it as well. Two more data points that=0Amay=
 help:=0A=0A- With a locally modified module on two of the AMD hosts, skipp=
ing the=0A  retimer scan done at enumeration made the first resume after=0A=
  enumeration take about 0.2 s with no disconnect. With the scan enabled,=
=0A  the ~4 s resume and the disconnect came back. I have not narrowed down=
=0A  which part of the scan matters.=0A- An HP Thunderbolt Dock G2 (TB3, no=
 retimer) on an AMD host did not show=0A  the problem in 7 resumes.=0A=0AI'=
m happy to test patches or additional debug output.=0A=0AThanks,=0AYuran
