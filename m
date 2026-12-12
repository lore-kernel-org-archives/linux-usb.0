Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797039351;
	b=c/1e9Rp/GaB3TVdJ6sbxSUJuWv7ARzUlVm1LhGrUPxtTf4jY89RIgy+cnKQhfpOP9bAv
	 iXXWzmWAyt6KA9LkzkznF7I7bc7B2mxg7dIh2r2/0TJ/DVO2lb1JBWIz0lthnyo4TAIi+
	 ut/5xzIYAKgOwCX6fIjGP6nB45SiOIt8sT1A4/8B2JWx1rSLoEscVPYnVcr0t5wTOc7sa
	 dpbaqkmmh7FJfLof/OC00QZqigfhx6qUsS9dgvmzt27wg2fA411CirQqAmjO3oZjbjkwR
	 oOwYZeysVFkxYPWPGTzct5T3fRQqk8MqizzWW98m7AZLAFgTS2nKIzoUQ9F+NSlF5ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZvoFM0mwjgquhS/q5HcVtArPiAP+8dlbwvHdLJXoroA=;
	b=NnBW0DlsyYqrGHyDwJuIVa07DIft4qM+8IvAoaMALxDjFVXTfwgKfkOihng0Xy1AdKXz
	 ns0pMBz6/leb+s7J17Hdd/MCDP4c1KCR4zmGkjYYTlTTIhO99XtZQ582jHTCocOQQmz0/
	 TVVMMOOxX8GbB88CLm4zJq4X8Hc/d13l26gsOFnmINcqx38z3WkaUjVH5AS/ehFX8FDjX
	 3dw28aDRXrGOFPZum8XSu/Z0OpiEwfIYRvpJEk+SKrdSLeXMisFPW5kmTfMw+iaCs1zDF
	 MhobWM42zVH1jB9SGhOF6A9d/oYzmoUYSBtypXCxJw96slS6/AC37yT/uU1nIM8WyqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rO6IpMzA;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="J/kDH+BC";
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=UnR8RE0s;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08EC606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rO6IpMzA;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=J/kDH+BC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=UnR8RE0s
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1Uf763364821;
	Fri, 11 Dec 2026 17:35:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfptdkimsnps; bh=ZvoFM0mwjgquhS/q5Hc
	VtArPiAP+8dlbwvHdLJXoroA=; b=rO6IpMzAgO62lsbd+G36B80D8w6RAqdwvhF
	pWP8p1wvn0uo6YWWCJv56g49rIXVgc1+QoDrLG+cUFA+cRe+azMbnYaEwNLInMHA
	1pJNkhijyEeN6gI1UwSK/rM1BYaBXHuaKdksO1GLSCQoMOi7Q1WL9J8C1prRrGMc
	qFb8GhLFH4BmXtEOvIogENxKayL+vIKy3JFMh/4DtOcrjUYGIY/eh88e2JuHd6TX
	VpKaZydConkCRl+q56ULzoRb9l2nrdszh50CJ6gThu7u/QKeSRpHbVUP3bAUeCCp
	YXvUSureT9sMGc860XQLY30f7Suo/8D/0+TmpankmJZj717wEZg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jg3y9q94c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 17:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797039327; bh=ZintR+xsno65r3q5m6Sn/E3mIgzhCCO5jvUCtTcyupo=;
	h=From:To:CC:Subject:Date:From;
	b=J/kDH+BCETcRa3cBa2TFYyNxdYEf1mYPGpBNkP7EmMMhrWx0Zi5QIYtGzYxeQ8jjY
	 ZtSt31hCa2AIHwKEZBAXMQNK/lmj3o866WBzubvYTv4SsHmdJ9hzPeS7kVIEy0COR6
	 QQbmcHoRYLtZBaGASi8FLKzqm41OJBxtmnfuDtGeBbwdGnEwtQCZ+0zWeA9zHPfHFI
	 NQA1l+Ppc8P1fiHRYAN93qDghc1gXeiEJW2b21sd4w4Ks0uwIl8uyBZQe4LziwwZWc
	 0JOVm5happ9OSga7Qbv936WQSzmFqd4XW24j2x7AcXIczMKd8PRezjDb+iJ2Ck0st/
	 ZMOA+45fMQckA==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 78184401DA;
	Sat, 12 Dec 2026 01:35:26 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id C43B1A09C0;
	Sat, 12 Dec 2026 01:35:25 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=UnR8RE0s;
	dkim-atps=neutral
Received: from CH4PR07CU001.outbound.protection.outlook.com (mail-ch4pr07cu00102.outbound.protection.outlook.com [40.93.20.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id B9B75220400;
	Sat, 12 Dec 2026 01:35:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NuLfLCa1jGq7CYOjz0uDGXHQ3jd8WcfQH3kqgMKcO4pGVrVRSE8pI1fIfhOptznouAgfANDVgX//BzIDYRkLpl/GFAeek7kInb5ELginoricC1m1vZNGbFZXcIZ7+MeGPkxoOFEbFEL9DmCSHZGoqbim1pYfbtXMEaJN8iATUK0/jAfGp4AU3jD48LYguR/kZypZgNyUrCmI/KqB68NUNvOH3nmdeY3OTr9SUsPrCUjWzr5fRAfwdDhhDIa7A9O7rAtpISAT6LNTlir6rhFlVVBJOJOjeNJr3VfAMdFn1lajjMOYqQ+vX0diHdQ5BZgtuncK0kQ6zB5UrVAG3/1f9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZvoFM0mwjgquhS/q5HcVtArPiAP+8dlbwvHdLJXoroA=;
 b=xnTkEF4yx2TtJUWGd4cifpHSAXS+xlcoXx8UF6jW4IdS3FB5kOdvnYC8L5Et8l/IUzs7FCJyrVlgNaYMt2Df8BwY0nSfBDFCUCubhGeX3GzNsS76nRhaA76mpWsheVAUhQ7ZCYF5cO9xjwNFm94iBnI/ol8SXfZOVgIFq1YCTcXnsokSAVAKERetZMdgGKGSrCghe8cTConfQ03tSzasdXt+ktPYNf8F4Yo/ivhMfvO5nk1xJjUcJqTPYCUI1Esm1ImgBXrQNh58eg4ijBViE1CShJOd9OBHB2GYIBYSxlaBCBR3YKQ5Wj3E1suJKegQz0S7qBRia4iwbZ6ryWUzmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZvoFM0mwjgquhS/q5HcVtArPiAP+8dlbwvHdLJXoroA=;
 b=UnR8RE0stktbu2KKpHl3/QeJqq4Tdp5d5oC8TWEnOyADSsea142tsO5A3sBT56nRpozZ1uje9IKxaFLCeBIglOUdIXxm4PZD5lykm/Pk9zVV1ihf9Th9YkgRo/CxtFljR1HEEz7p12JWCV0LBVqePtg6dlcOdi45FnuE+jwj3go=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM4PR12MB5937.namprd12.prod.outlook.com (2603:10b6:8:68::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 01:35:15 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 01:35:15 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Randy Dunlap <rdunlap@infradead.org>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Frank Li <Frank.Li@nxp.com>
Subject: [PATCH] usb: dwc3: Remove duplicate skip_phy_init kernel-doc
Thread-Topic: [PATCH] usb: dwc3: Remove duplicate skip_phy_init kernel-doc
Thread-Index: AQHdidkJvooLnRtfskq2QPOyvlIi+Q==
Date: Sat, 12 Dec 2026 01:35:15 +0000
Message-ID:
 <80563f5054d60e49c18094864a2f954f1ba996c8.1797039247.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM4PR12MB5937:EE_
x-ms-office365-filtering-correlation-id: d420e034-a370-4c52-f102-08df57f02c2b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|38070700021|18002099003|261026121527099003|10067099003|56012099006|261021123027099003;
x-microsoft-antispam-message-info:
 nvhfNPNmQYXo3p+OQbnQZwrDCxnNJMtiB5nswH+vsFMPSIvTIAabGshayPcj3w7zjbPeIjvSUnLeDTk0qrq1mh9/k07Ayn4CNikPC32xgs8xxum1CgumGjeBrEz5LGxu2JA5Twk5FJnY5nOZ2JQWxczz3n44he9EkBgiAfmmUvIA1c7jDHS1Isp1WO9mqOmvOF4eXotW/zNSqEHm2MoYS4T1K3biGoa4mls0C8Bhu8N9V+XiA/BICY6Zgm2Bx2QmrYnYtvONIlDP6b+RGSqCHTGlW6VUACWe1TPHHTV5Ob4E+IwpsvvX/TXD1S1sJqH0EZgC0dxtGTQojDvZQlK9O2a9BCj5AxA7Bb8nzpVUKc1zQ5J42xDUdyegXkWBMFMnoYeffjNENj3S9wOXVc600I56VsYRG0+v7dkyrv/ygDQUpy/sTS1tCCuI18hG3sKLq2yRRrUrJwhycd2+0L18SOvvg8h+TdS+rcRi2czOsGVxWNKZLNJcDSvkRlePtCiekCq61heHyb5aQJXFIgbUO2tc/qdKCiwkj+0j6jMiL0mRrCSUQioBERFZTkb4DPikA2PSPcgHtcgnLizGerjJ+/i7U2L1t8MCpl+MGqif2TK8WS6/+kxdlAo+A4Ki050oCYidfXEMQSpPEHgApDDlNs4ES2SkMV3gqIGsHsNqPuqXpiHZ/QT+xfSiZka5OmaRsvtiCGKG4JdOaxkPxHxzeNCgKybGhcMljkDfl7STzy4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(38070700021)(18002099003)(261026121527099003)(10067099003)(56012099006)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?XarauEwaBXaP5+XsXh5dzTIpqMScMRuqqx++mT7cCvPI8Pa+qAsOwVL30Y?=
 =?iso-8859-1?Q?RstgqUiSVR25EM6exX1DQZgmiomWbhSIlUo5nS+xiNK0fSAmFLwvafcNa8?=
 =?iso-8859-1?Q?WJql0/GnX8v8g5PSAAR+uNC82f6Ih8Uv6NuDBkXO65AJovGEmRyW1Uu5gC?=
 =?iso-8859-1?Q?FT66HyIqjBBrOhQgLnwjz3ZmmxNB3sbG6scbcYb1XMaQ2Szf23ffQR1ww1?=
 =?iso-8859-1?Q?VVmBTlukCi0hwxBq8Qx4Ywt7vTtiqrVVal0NEr6aOoo7iVuFs6OlPIKqB4?=
 =?iso-8859-1?Q?pXOJGAaIvsOLUtFwpbPo71/K2zN2BP8+DM93DTOy8lRglp655Fhh2dppVk?=
 =?iso-8859-1?Q?Ua7PHU29/Q1NkwqoRuClXeh+i4RAPtJf8AquacmREIswlV5e7kaM6TtSBQ?=
 =?iso-8859-1?Q?fvth43S1Fm1sQshmlvrZ8M+fNKo16W/1sZxc9nplzl8MnwUhdukor8T8R0?=
 =?iso-8859-1?Q?w4Y4mqJsqVpn6B9D1NwNTvj6GsKHtrkxuehiTUNjeL9ZzL/GTvlQA4K2oI?=
 =?iso-8859-1?Q?gLhHdJK9eeah4DqOkIxLY6kOwleMbUHiscbf4LG4LceKGjKX0Bet0T/Jd+?=
 =?iso-8859-1?Q?XZQLgHwN7sml8JSXE3WlWWShvn1nP/wgKIX7dRur7c81RksY0UTYybMc76?=
 =?iso-8859-1?Q?hdUtEQnAi2nrNKEsTVuus58qZEHHYK/xLTIynOkJzDO+ka0mKWOJJu7b60?=
 =?iso-8859-1?Q?GyNhX1d4oZ0whVIXGQbPdb9O/fdLd9wRVmehltQ2tsrydO0ZYaRYYOoQMX?=
 =?iso-8859-1?Q?Wd8tSBu9Is5xg9bnPWswEbGTZiSxx8zRhIsix2rwtEvXx5vjZwEKsMbHyE?=
 =?iso-8859-1?Q?LSj49CIOjoRNOicsPSNlNVTfOZ/ucd3oXIKu8rtllyecj4sGUzwndLdHAN?=
 =?iso-8859-1?Q?CEUzu9Gwmm1n/DCA1n24ZMgGaaI7qxlyhWAD1VEMbaPteol1J+sQ6IO9A6?=
 =?iso-8859-1?Q?RyPd6rsoh3crI1IDloBfymfU/3CElwQ/oc3sPHmLmJfXjK6lvYEEAiR5DB?=
 =?iso-8859-1?Q?gVuwilYIzHYO4dZhifAf7gOMdNveIbozrNzRwuEmvw1gyiiuS0/ao2EhQY?=
 =?iso-8859-1?Q?9qJGSry0OhAQsqZYmhdsng/mDGT7KNL84OvD2LmbNr1S0kKSkJJJDZn1Tv?=
 =?iso-8859-1?Q?l1+G8gKckkgbX3ZRw8p2ccVHfq+feYTKlNYP1P3ubWCupPzQvhk7Mw67De?=
 =?iso-8859-1?Q?veU3+RyRM8QYQxbbbxoPRKHkjeOLU+8ti2bfZ8FzA81iRVXOc7xZ/z9cv4?=
 =?iso-8859-1?Q?QURBuBx7HRR79ZP4CDcW0Momtvmy4EnXkX1tBhAo7zcSkpowJKdNTdf/Rx?=
 =?iso-8859-1?Q?cGAXPz1tyaMeyrNwT6jDQ6MBPmDWO6BcxgE3GPFnVn/f67meH1U1eBh8bp?=
 =?iso-8859-1?Q?rdQRURAs71NjUVMoFTaKzs/ira01UQ6EgtWcpon6s5JSqMwreTcQ4rrBtD?=
 =?iso-8859-1?Q?s9TzxzLWWrVbrO2XNcb78RSokjwnRFiu5A0zBPaV9vfYSwsuoTkq8ZQ7Zv?=
 =?iso-8859-1?Q?COh+AT1nnelsfEJpQJ3BYsU/YDuWu5r1yZGwS6DA6R+DAGcocp4m0GZIvP?=
 =?iso-8859-1?Q?Az+JHGstAHqK/eEkGOvqWIAd93XEibaS4LKLa+Au5j7qNBT9NvwpeRqpGA?=
 =?iso-8859-1?Q?/qD/fgMiMeqcMDNA+FXDkEQ3oIo8Z9OFayZ8B3OnnUC/7zBjtW6BEJZ7F8?=
 =?iso-8859-1?Q?Pg4UEBRsu9WlYz5uxkI3AWhrovCzpDKgzq7nuqRuxiX6c4+rG09TSYxcNY?=
 =?iso-8859-1?Q?iufoqqH8S2Ro7VvJ9R+Y2u4I6FlPGnhdx5i33+f1EVKwob7IkR/JS//3AD?=
 =?iso-8859-1?Q?F7f8f8kVjg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-Exchange-RoutingPolicyChecked:
	RexZQsfqX64LBuZcsu+1DfI+0KaR0EmILSoHtFkSj2u4k9PGrliqgyOSuWEJcqrLStKnNN4ZGZhFlUW/FBY+TVM5vGuSP5QKCnlLDnIy9kPADNi4sbaPDHWhYeqRUJksMOFMTUJTx5NyoZM1maVm9/yPAJyEd/VsQOr27cPw3rthj8sylg5PGGPU4QT4rQmqir63KotyXsF5EiecJuWxMpDD82Z2LYULIFQZxJ2EX9fC0jroJwFBItGi3lw54pmj+sB2qwaOZRcVWoI1vaXPxSA61II9yjQP14fdiA8V5MA6I3CAPSy7r+uaDFNci+dqi2omjZ60aeRTGN5xyRZZ5w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	sUWYzOg/t3tJuiiyKBnyhDiBCbnnLEifc7yNw58QB2t0IuypZwk2eRwnDWHHCKPBgmeKiwh6y5MQSIlcd9umgZE0ngoLXbZ+FrkQoylwAWKapscBHMPiOSffG+xWtKDdJwGwr1lGVTtVM0p6wQC9cBNflqxSGQpDQMAIq9u0sQ/Jsyzb3T+nD/mdUZN6g47AgjBBG5qbC767dFtUiA9TI0LXFT/B2Qa/GpAkCdPyq3lp6V5KQsjeo/kjJ/bheTM5htSYuGRoqBxO1/QDInWKgrdTyC7yHHpeGNCbC3+Bp9tqptB8yf7EJfG9Y2fDpedhhmF71k05fZfwNIr/b7iycOty3r/0s6jEQc50XJuy/zoGcL9GxTM0JOB78wsXlCo2g7Br/rORFxKH1fv16zxZy1j7ijSCaV3gXM9PRfNI/6DFRwza9a1PTh3YdGGP3VIavsqivE896wIrsH5ip4sn5rV6CBGs8cyga0QgxuuyXKgmhc0xwsc2F61UjJ5clCLRjZECG/6Did2+8Xm8b4dQ0yoMdynqB91VHKji9fllwvqMU4EdZbbwJ+ZiPuOQ1LBFo2/euBJoauaP82tsdm0EQHzIRhcV6nIOZJWr4bzcQrUMAqf4wxaDIdMnu/tbWVAjwlhjVvlsH3xTTV3ofCMzAQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d420e034-a370-4c52-f102-08df57f02c2b
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 01:35:15.4149
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: S+jpdd2ZPjtq9TlcEa2szFEWsNlKRXFWYGnPJLkToPB5arYFXg1FiwHL2Po2XHPLVD7PD/fIqdg6SetvUJRgQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5937
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwNiBTYWx0ZWRfX9txCVEPP4mDJ
 lSlHOhUHjmg/LueYtmGAcDKUU+uIb3PSb5oHshMgcILUybEb1NFWOw8PUw5S3ty1DoByPt+0qqo
 vozJ8aIKUldagh92iVuqzBfUIiEDHKK+fQRbml/8t5fkO0Xz6NCMC6uHJlId7pMd72sh1+Zypii
 T73RZOg6cJ6YkXiJsNJYZPnf5uPCKuzuWci7FQc/iRXW32Y5gGwGRFFpXtGBafpNSUiEczb9SIg
 4g2CXFg3sIL7yuUFIpU3sjWJKSTqgxhgATtqP66zwpy7X5aRgI+VJHBVU6yxbH0G6ZMmqMuxKMF
 jNP1JFmQczH0NPGyvtKLN5MTDux8AW/snNuSdQcS3ubWJgEQTyPnamtXwB7gCWY6yIWY9IqhWXA
 VmW58pVt081mkRmCoSkBuQoo4/CVweAlg3jiPhSS1UnWJp4jKA1THZYcqbX2FW3azItICM+tJY5
 CIoy2A+oWmLlsjaXRIw==
X-Authority-Analysis: v=2.4 cv=QaLzLcbv c=1 sm=1 tr=0 ts=6b1ca4e0 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=jIQo8A4GAAAA:8 a=K0VXp5IdrEaVuA4ZpT4A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: 7vnK0uEVFW6_QqbBVaLQjiF20LM-0N0i
X-Proofpoint-GUID: 7vnK0uEVFW6_QqbBVaLQjiF20LM-0N0i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwNiBTYWx0ZWRfX2Te4v+2HlIV3
 TLscRY9E8A/eESUuu8D+u6o1KxNn56MScFxF9OD9tp0nksVrkXKf8ZMEqFU05UuNLYkB9tAp3gG
 h1bTBF7UTqjCxKYCruZObA/xp/eKnJI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612120006

Commit 8f25dd774768 ("usb: dwc3: Add description for skip-phy-init
property") was based on a tree before commit ac04ce682154 ("usb: dwc3:
Group glue-overridable properties in struct dwc3") and added the
description at the field's old location, leaving skip_phy_init
documented twice. Remove the stale entry.

Fixes: 8f25dd774768 ("usb: dwc3: Add description for skip-phy-init property=
")
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
 drivers/usb/dwc3/core.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..28dcd587ad9c 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1195,7 +1195,6 @@ struct dwc3_glue_ops {
  *		  before PM suspend.
  * @xhci_power_lost: the core was powered off for system suspend; xHCI
  *		     must not try to restore its state on resume
- * @skip_phy_init: set to skip phy management by xHCI stack
  * @imod_interval: set the interrupt moderation interval in 250ns
  *			increments or 0 to disable.
  * @max_cfg_eps: current max number of IN eps used across all USB configs.

base-commit: 07c25043b233834ee0c407f41875161f4fea1bb6
--=20
2.53.0
