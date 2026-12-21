Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848433;
	b=rkiDP0CHD4Qi7MLoXwqUBGYrjhG4EqsoegQDvO8gT5uPw7wKfjUUJAc7FwRMIZurm2g6
	 UsG/I88yH5foVAVdB06iPqV88Mh9wmBSuKbh/ExSu/4IUq9iPHKm+VHUqet+1+sReJB35
	 lqLfAsPoH4eAXPVGFXFLRyUP5xoW9LNSlN1yFeKisnT5CnC+xvIS006hJl+5kYEnvRfVI
	 HWloIkz6EuY2bCOv51Uc9TqpH9B66TZfUu4qIUK7w9165ZL5OOvIXoacruj8FzCdK67Z6
	 3dflhtiHnXxj8hJhTXBFlib+GBQq5KUMLfmu6H8DtjIqTqcRqLM/3tddiMIuNU7+QiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848433;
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
	bh=DcgMMv7nBjOnnnXuE/U5tO99otKxY7NsgaKNKt0UwVU=;
	b=cKhSYcgJwFODa1j9K9Aj10N60MhQpXj4ht7QSNrIZp3O7kLRM4wnpZvEZqm+1qK2gmM2
	 zNkRtMIjI1wt6pQB7hauwBizo8ysUMzzZ858b6dYpYPgTGFpApBXWvO19erT1rJWAyo8d
	 bqZpDJ2EIzhw/yupNcDKvJ+f0/Rn9X13JyiR1cLg9P/JEIbnyS+kccecm5GHhmOjiaJHM
	 wxHsQ7LQwxFTjaBtO8+Ym8T/K2Zj6UTz54RYL6/0If2uACFDYLJI/OnB0GxELE6uyzWQ1
	 NZCzvru0q8kdGKZjGTng6dKDVyFXnb1PMuC6P4tr/YMInq+ufrqaNqdodNAFA9/OKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=DGfDgSha;
	arc=none smtp.remote-ip=170.10.133.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.133.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F31606A334
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 10:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F31606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=DGfDgSha
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1797848430;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DcgMMv7nBjOnnnXuE/U5tO99otKxY7NsgaKNKt0UwVU=;
	b=DGfDgShaD3cSbAkt28MoQuUBms7yHvwsjFQSub9iY7R3WgCXmo90MhmvLDIGf5KrPbp3ya
	Xh8Lj+7opHl2VaQjCzOF3mS0H59v+7CE9m1R5RVCTuimu4NAPCpZuwzfqyJU+lJYO6ONoH
	V9YQLg8JHV4J707Jolo9sI4Zx1ofUCtR1CLO90evxyiHRvvfrPPpFn+bRvv+XLOoQ1CktF
	yLp7B4K0+nAmiEdlUs8Er2M+E1YzhGV7lBKVXD/HmQYA8DkYyGm2XbseF5afoZJ27E1V34
	IL1/klqgyRG8mlOclnCuTrG9U0aTSpcUudoRNttqsExKDABT0xS58BgHolaYAg==
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012017.outbound.protection.outlook.com
 [40.93.195.17]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-118-9-wsG5hIPKSD-OFpOsvT0A-2; Mon, 21 Dec 2026 10:20:27 +0000
X-MC-Unique: 9-wsG5hIPKSD-OFpOsvT0A-2
X-Mimecast-MFC-AGG-ID: 9-wsG5hIPKSD-OFpOsvT0A_1797848426
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a4::6)
 by MW4PR84MB3147.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1e2::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:20:24 +0000
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410]) by MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:20:23 +0000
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
Thread-Index: AQHdjgPC1QzS7+M2tUOms9l8mD2GqrdixSGAgASIdjU=
Date: Mon, 21 Dec 2026 10:20:23 +0000
Message-ID: <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
In-Reply-To: <20261218130623.GA13546@qnap.lan>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1369:EE_|MW4PR84MB3147:EE_
x-ms-office365-filtering-correlation-id: f06581c2-905b-4bbe-3eb9-08df5f4c0665
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|4143699003|3023799007
x-microsoft-antispam-message-info: 9ZupPDSLbjKnd8k7szDW1lKqPOf/KBEk0XXVyd5/EfgSABStFPAaRXoVSxl2Pn+7nF/9ywA2OeiChH6ecMITxYDB2kqddkhYI6CbBjLI74pdgqWZdXiaow7RL3PnFpIKGLVmfAh6HRzO1ha50D7UWY4uGcjwPsoHAzy6E+r6DbnHMHBVMMgb+D1/jmj9yYpMOcs0Lmv5OxXjZbSFv/A+AJg8rjVy3yxrNA0wFwYEbspiOUTOj1jnOUPJdiNRYSKIFsKd58WcCUuCzTyWHdMfDjYMohUS0cznuH/+KQD3x6AhdfV1IxVVBZ3r9NAypt3u6iRRuJpuAHcsf3CStvE27N5hhebjQXxsJNeprm14/pSvlNelcqCI5CEpr/IbA6s9A29wCAgsqoqEaRZeFOjcbXowoK6wU5nChJU9TYjvf7XaCdilKmMHcUrcFFkMwoth89/3eflWUboBJEwTSJ2lRSpPePw2Ixdut7fohIwvOt2s09uHTIaWqPgs9TPP2jRy9LUQ/JafB9AW845tuVl0BIIK41QU7a4/e3iEnVVtAV3bbN0TUx1tgh3cwJcPA9UDLejFXWNy0YPISGgK0Kr6ohA+/9uLxLqoQfe7jWd3Mo1U+IMfNm0KQhEkh6udMpaa64El7Ikdn0wbIbyZFDN3zqu+OHeNkyW5HuVi+Z+NLyKq1qLRRRwe6B6maxREJWqeeyk3imhFLgxR9P8M0w6vg8RaVqZ+mMAvhGd2c1WMBd8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?HhAjWuevULM1Ofn1UZ1rOpVDntMXKorxOQMAXqLnh3THkNx87ApOUIsnIW?=
 =?iso-8859-1?Q?kHqr/iYJJGMwd5nbumAtTEseqGuyNKhWyP/N7IHollPcqkqigBUy5Kz7fT?=
 =?iso-8859-1?Q?5DcddyMohPwLCX9w3V8HGBfnKsCTxFgY5ErACtEyS0pUzXX6cD0KX7Yb1l?=
 =?iso-8859-1?Q?5oUIhnZ+ILmWNGUyeYuvrMBsnF/rO1o4PD38CNoFJsRdsWPJBjBXPhIw9w?=
 =?iso-8859-1?Q?62ZJGXWy8jQPyZnZMvjY11Fyu+ILMIyA40xdb0as3rD+aXYpgAWf6vviss?=
 =?iso-8859-1?Q?5/L+PIbK9NnxWtl8kgv26WAPIPFOJs8t6CeyWX1L6NHDD4DDiFyvFE7Fls?=
 =?iso-8859-1?Q?bWGJ32CLyWMtJXHJLpkO0qun5/ejZszfJDtB3LsU/9LZGN0x0Pxf/aSkh5?=
 =?iso-8859-1?Q?15FOCHhL/oDVD10Q4ETb3UtevnYMldhqItbPqSE0h5BBHtPdncZ3a7Gd6A?=
 =?iso-8859-1?Q?WVhlMsdIGhNcupnb39jQeeHj19cnLOajV9cGWRUVbs+nPb1fEoLLs/uDM5?=
 =?iso-8859-1?Q?I7mKnCCRt3s0URrIBT16ljfbf3MnU/tn4EBwKdgNWF3GLGD1fpZoTht77Q?=
 =?iso-8859-1?Q?Sz7FCGtNwUcng3WQo/yLowEOXyNSooWjVEbewHBO+6lJsk/o16RBCiXyxK?=
 =?iso-8859-1?Q?/Zs9GoRaRNXP7uY+uCDIYfGvEQlNvVvST//z2t5oPPbtZsAmb0QlyWoaeo?=
 =?iso-8859-1?Q?/hckAkT6yf1CPSwqC6IQfKW3sM3VYi7gOMwzU0Kilrj1CFKiMV+MP5NBV3?=
 =?iso-8859-1?Q?UdGdSCNZD7YYpHOysDIX5eN1a6KLLP3ZhI++exMfmofLWelwkTePcxK1pG?=
 =?iso-8859-1?Q?KToTWUKA7ySlxrz0yuzjldjbV9l5aXsCFgjxRX2jN9M/LT4P50TIssIt48?=
 =?iso-8859-1?Q?S7h+1awtBJohiuSx0NVCEijs4ubljH61YvGnaF3PXUcwbMhe1AH+Z0xRpA?=
 =?iso-8859-1?Q?PdFMik2wh2ID9DdRH9obQsrEXvvA6ItOio0xqM2FV0yluUkLLAYI1aIy0r?=
 =?iso-8859-1?Q?xNGLzRUx4FBGXRStuLnNcOLvZVah5rzvwM0sF6tM92dc7a4wkO+0S10FUD?=
 =?iso-8859-1?Q?6vKQ9gZa5OWfpRHynFI9nrVi6TpigwNKCwsOmP4SDUF53IF4jSHKa7fIhh?=
 =?iso-8859-1?Q?M8m3B8jVQQ1p+3AtgaItPuN5EowGuxY4RKN9QZ5JH+vFeabb2Pf7l70MYw?=
 =?iso-8859-1?Q?v9r0OJixK63lCGfYaJdT2Qs4vZRXKJBxHaGOsa1akxzoVJuVzp9Cv5DBiA?=
 =?iso-8859-1?Q?Vxj9MnPEJaPrgyujUd3w2db0Au0V5St2pl/q0j+JKxujLyqc437UI/gAsS?=
 =?iso-8859-1?Q?OK0ksjjEkw8khpMg1cCUPOuam5KZpocHuRc2czI6Tbs+O954YWKqYaBh1/?=
 =?iso-8859-1?Q?Xwc7mCjt8TvAqDSrMvwlMIwTkFfYbj8lNFFCUMlcfwfZHE4wdhWKUtmKzJ?=
 =?iso-8859-1?Q?C0UgM1Ft8ct6H6lej6uZj0+a3uzmJe2As2a4tc8f++B21C4zktIVLosid2?=
 =?iso-8859-1?Q?lR8OwHFKXA1CRayfI+xwZH+7fSwFvnhVgBXwUDNaHLUsfpXcHL7dMbPlwv?=
 =?iso-8859-1?Q?lCOmng1mwyPVL7Ir+ov3IAz0+yhltGHEAI+87K18LLOR+T6pnEyihvfd1J?=
 =?iso-8859-1?Q?TsdBGNm223CZvtS4eDrfGPFbJ2Ws9meRPbVPoJl2E/6KHK7HNNBjKxbrhP?=
 =?iso-8859-1?Q?frAdoUsHCFKXjY0t6dILy+tNBrzdSMjGVoYp74HcIv6kleAv8OdzyGCUmD?=
 =?iso-8859-1?Q?k3Tr3EjKjfrXpSxdyEuUPdT4sd/xx5tiqXmLJeDDjGVlqt?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: E9f/qy84igAdLxStGntlfkROC70AW1MFx0Hq5oGt1n6aAKhKICrKbc1W8aLBtgq+T3j4ErFQ6SsBAK0elAz7dgeqsviubbbv0jd8hlC5Ek3Z3N0CWOsvSNL5xGF/NuYBzClAPQd5ijgGG2viLexz7F3H/E0QP1UeexGpiVAMPB0Y2c+hswHawqS8D1GQSL23cc2y/qFP1rjL73ijHXlRVPaKvcDZ29bpywFaSCBQ8pSVrP4fUC0pqZ+PiIzAX9nd2e/LOlV8nrdv1HQihr1c7XUOn1BHwRjyat/8em+jlTCd9BNxQ0H6CJLKbIEK26LfY7bBoj3aeJM8Mr2s0qbhsg==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f06581c2-905b-4bbe-3eb9-08df5f4c0665
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:20:23.8917
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wEpm2x71kTVUWzD2dKJ6wnvKRIypreE1d2CRhqKHjgGgomRpVHGzpp3Aq8HNvUmF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR84MB3147
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2IBnYDRvU27Un-UEZrqj6Zm4xEnq9qfibsPVjVPxhis_1797848426
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Hi,=0A=0A> Did you use the same cables or you varied them?=0A=0AThe cable i=
s captive on both dock models, so I could not replace it=0Aindependently. W=
hat I varied was the host and the dock model: the issue=0Areproduced on thr=
ee AMD hosts spanning two SoC generations, and with two=0AHP Thunderbolt 4 =
G6 dock models, each with its own captive cable. I did=0Anot test a separat=
e passive cable, so I cannot rule out a cable-quality=0Aor PD/retimer probl=
em.=0A=0A> Does the same happen if you put the domain into D3cold runtime (=
aka=0A> runtime suspend) and then plug in the device?=0A=0AI tested this on=
ce on an HP EliteBook 6 G2a with an HP Thunderbolt 4=0A100W G6 dock (NVM 45=
.83), using the unpatched stock Ubuntu=0A7.0.0-48-generic kernel.=0A=0AAfte=
r unplugging the dock, both USB4 controllers runtime-suspended into=0AD3col=
d. When I plugged the dock back into the same port, the link came up=0Aon t=
he first hotplug scan, about 0.77 seconds after the controller=0Aresumed. T=
here was no UNPLUGGED/CONNECTING retrain sequence. The dock and=0Aboth 0x1d=
a0:0x8835 retimers enumerated normally.=0A=0AI then ran an s2idle cycle imm=
ediately after that enumeration. It failed=0Athe same way as before: one UN=
PLUGGED sample, nine CONNECTING samples,=0A"lost during suspend, disconnect=
ing" after about 1.04 seconds, and=0Alink-up about 4.1 seconds after resume=
. That was one run on one=0Ahost/dock combination.=0A=0A> Can you share ful=
l dmesg with the issue reproduced so that you have=0A> "thunderbolt.dyndbg=
=3D+p" in the kernel command line?=0A=0AI don't have a way to publish the f=
ull log at the moment, so I'm=0Aincluding the relevant lines. I enabled thu=
nderbolt dynamic debug by=0Areloading the module with "modprobe thunderbolt=
 dyndbg=3D+p" and=0Are-enumerating the dock, not on the kernel command line=
. The kernel is=0Athe unpatched Ubuntu 7.0.0-48-generic.=0A=0AFirst s2idle =
resume after enumeration (timestamps in seconds; seven=0Aidentical "link is=
 not up" polls omitted):=0A=0A  [292.094282] PM: suspend entry (s2idle)=0A =
 [338.153681] 0:2: is unplugged (state: 7), retrying...=0A  [338.261141] 0:=
2: is connected, link is not up (state: 1), retrying...=0A  [339.093692] 0:=
2: is connected, link is not up (state: 1), retrying...=0A  [339.197495] 0:=
2: lost during suspend, disconnecting=0A  [342.223747] 0:2: is connected, l=
ink is up (state: 2)=0A  [343.732611] 2:3: is unplugged (state: 7)=0A  [343=
.732739] 2:5: is unplugged (state: 7)=0A  [343.732869] 2:7: is unplugged (s=
tate: 7)=0A  [344.487868] usb 8-1: USB disconnect, device number 8=0A  [344=
.549393] PM: suspend exit=0A=0APlugging the dock back in after both control=
lers had runtime-suspended=0Ainto D3cold:=0A=0A  [1605.006520] 0: resuming =
switch=0A  [1605.780768] 0:2: hotplug: scanning=0A  [1605.780891] 0:2: is c=
onnected, link is up (state: 2)=0A  [1605.822991] thunderbolt 1-2: new devi=
ce found, vendor=3D0xf0 device=3D0xbaf=0A  [1606.557841] thunderbolt 1-0:2.=
1: new retimer found, vendor=3D0x1da0 device=3D0x8835=0A  [1607.396225] thu=
nderbolt 1-2:1.1: new retimer found, vendor=3D0x1da0 device=3D0x8835=0A=0AT=
he next s2idle resume then failed the same way, with one UNPLUGGED=0Asample=
 and nine CONNECTING samples before "lost during suspend,=0Adisconnecting".=
 I can send more of the log if that would help.=0A=0AI am not claiming a ro=
ot cause. The patch only avoids treating the=0Aretraining window as a lost =
downstream router on system resume. If you=0Athink this points to retimer o=
r PD behavior, I am happy to test more.=0A=0AThanks,=0AYuran
