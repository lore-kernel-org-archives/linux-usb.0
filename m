Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796417008;
	b=YQAVdJi+M79gHCD+TJ3e8SkFM+xSprQ2+zkg3axhxBrvkU1cUM9Fz+8UrTa5Ny+8KC3a
	 1C4AWJf97KOHVjLva6HDv4jJ3nx3iYkkvmfGl3pYg/DPC8EQ+Iifa7SPwFUY7Xavx2DBM
	 6hoXSP/hoPjBOcMVg2XW11vEHO/GFz7FtRqWN+sLVIq5CcXNrNlCKAM6bsK9UGy8xlabG
	 YowoJ9ATAsKeNpZCzU3sIfC2u922h2D46zRv7OjYzTMaw68KAADrmsOJi1Viv1p5NzOof
	 ajfohSFH5qdMzdbCpRlczyGAJRH3COLw+AR2auil2wLY7J7kb3+h3h98hyrfUFlMdng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZPpJWHptHF928XoCtbFfN4wCCltIfL114qKxgLb/lIg=;
	b=WqilxZUkThxD4pc5KeiFKfzmPTbwtuKYnDbeECMk0WEpu5AVKrr9v4ohM/lA4rzILnCe
	 dg4ISoo+znuLOmdZK7jsdB4TTeO0sCecWu3JFMd3cyZrBFnVSDed4FjN6kltBJVWnl3Bt
	 i+3qZglQOfHSRSWD7WpHA6pHFroiO+D4jyrJospnL+tGr4W4MRYKsgMKkpGADC5JfBCXm
	 D3C5a8sNFgV7hZ/XJoTrm1yD4Q9e7ygS0gkuLtwFRNCBcJMAnyDXHGoJDc4UFtfXYvs/Y
	 GXQHKc2KPEtPqSTLZ1k8Hur8acmCn3fSgDYBXXrQ6QC4AUYS8TqX8xp65Wm1IJad6eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=eDksGxpJ;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VB4SWPdn;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=ssDqWwAo;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E047606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 20:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E047606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=eDksGxpJ;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VB4SWPdn;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=ssDqWwAo
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Je32s3591070;
	Fri, 4 Dec 2026 12:43:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=ZPpJWHptHF928XoCtbFfN4wCCltIfL114qKxgLb/lIg=; b=
	eDksGxpJ8GODSrZRiiWeHjo01lMF9PVV8P35mq4WnELkd/iKnwsnszGsO+zww0J3
	0SEiGeheqgyqBGwsJ8wN9B7rvgDZ7TsO5+BwSIiZYwpdy3YVGwcvImoX5yEmphOf
	HyzTiP6i4dIzenIOTb5EpQFbhmEeda8PEbRBPlOarba+OL1k4G2A/Sh0x55UghYU
	WWYMiuD6XvC/Pda9tiy+5f7c/7eq/ujnXSSVAlrPgxV7qIfVaWFjWDkdhCgAAPwc
	VQyO/mKfNzzis9SwA7sG8ppUHiIT13eynEaBG+m/MwIOSaHtXan0rqYn7cu0x7nB
	7gT4nKVYOMhO+GBA39HW+A==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg0c5j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796417000; bh=ZPpJWHptHF928XoCtbFfN4wCCltIfL114qKxgLb/lIg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=VB4SWPdnZzza7SDu9Yr0FqD5WWlLaYs9k9fMTuWg6ang1v9MqeumihCfmLqycS4gF
	 k39jifpyPZCAiANbkuVre2rsSG3Bfyza58CS4QOmzvJwVd1EXURfAAcL8Wv63PodEF
	 4DwWcSbYasNAGQD7Z/3rLwwZBpIPYMnFjwma4KWyO/Dft4lgkdxx5OF1Fo9jImD0Se
	 +jjKsQDUv+PN/VRyJwlZtm32i2dQYw+QdpFjswsGy49E0/7Ha1oyx8LKqaYXAPNn0o
	 vozwSI8iqkC8dgLT0F9WhIspPceuM+eo9kEX+mqAQfz8joldXc5AocGtw3g9dGCr97
	 gMAWnsa0otK2A==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id EB39340136;
	Fri,  4 Dec 2026 20:43:19 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 6D2BDA0070;
	Fri,  4 Dec 2026 20:43:19 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=ssDqWwAo;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00401.outbound.protection.outlook.com [40.93.13.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id B89A0401C5;
	Fri,  4 Dec 2026 20:43:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eXaBhfdwTVqKYbUrVyw7GifwfvYhUPsDDMtKGUabOV3m5bPJ2iRwV0bbZ2ePrZ29s2riB8ZH+NfDIN8ZcWMwXh+tWB9qap48ucQd0xAmKXij0gW0Q44sWEL+MiZPolInCxFz9tRJiT/ZKWsOV9A9XbKOt1UNjqrzErvxP3Axj5QBeMSYGZE3tbo8E5rG9AgWFOe+lK/AeWynH24xe1eKciNAZDqgUwVl1jw5F4N0yf+/NTvJBOZEZ0CkLp7Ss0wPALpPG5hP7O249DcLaIyLLpElJs/XntdozUzeftRNTiTJ78ACS3mDOn8zSgmHWwDIq2+L9SVSQY5NOcdHb6REcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZPpJWHptHF928XoCtbFfN4wCCltIfL114qKxgLb/lIg=;
 b=kQrqBXTxXIRstO1KJuD9/W3vcFDKQMqtRR/wBhMGrn7nMIkquV5OVNX7JpZPFk68JnpPSC6VuF1CnWouMCWFz2N0eWtyxTx4hCunmKEAs7PUtC4W7pU2npZXsx+Gxq/h3aIl8FXqu9hZl4xoqoj+BWcQKOugTvRr+DoT0FDHMlo616cTqkKarM3QA4Xq85QZqAVyj0yq/bW3PHWbGVx2+DQuzgdY8e2RyY2vJ8gIQ9OEu7ebAWL+Vge9TLwhjAq+yYhUcwrTGV9vWRAdSaHYSm75YnbOIs17TaHqgpNgYSvbgAv9/iBo4gFKXQQ/l5xN5Wy9/BXJCcvmFgknmRRlwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZPpJWHptHF928XoCtbFfN4wCCltIfL114qKxgLb/lIg=;
 b=ssDqWwAoCnC+vy60ss9U4Wyrx5ylFwUiLfBrVDck25J3AXr53cLPGkJsf4PoE7S5MJ+SgW6aogQ4s1yss4ZVNgzJKDnCYVyIRfctRfmIjKW/8OcvlzLWg8UESRgvbHH2Q7QEDbZ6TaUs/tubTBCzQz0mUIlExXrWMrIM2O7crww=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN2PR12MB4174.namprd12.prod.outlook.com (2603:10b6:208:15f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 20:43:13 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 20:43:13 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Konrad Dybcio <konradybcio@kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiazi Liu <jiazi.liu1984@gmail.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Felipe Balbi <balbi@kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/4] usb: dwc3: gadget: serialize connection bitfield
 writes
Thread-Topic: [PATCH v2 1/4] usb: dwc3: gadget: serialize connection bitfield
 writes
Thread-Index: AQHdfaZQVAa6p3cR8USd8Ha5LzcfjrdNZKYA
Date: Fri, 4 Dec 2026 20:43:13 +0000
Message-ID: <axMYY_wcDy-kNSJB@vbox>
References:
 <20261126-topic-usb_dwc3_fixups-v2-0-c0cc2b75c518@oss.qualcomm.com>
 <20261126-topic-usb_dwc3_fixups-v2-1-c0cc2b75c518@oss.qualcomm.com>
In-Reply-To:
 <20261126-topic-usb_dwc3_fixups-v2-1-c0cc2b75c518@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN2PR12MB4174:EE_
x-ms-office365-filtering-correlation-id: 14390f9c-1ff1-43e0-682f-08df52473781
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|4143699003|18002099003|22082099003|38070700021|56012099006|10067099003|11063799006|261026121527099003|261009223027099003|261021123027099003;
x-microsoft-antispam-message-info:
 oaQLb9iEi4buN+s1SwDbeF9Q9Cg8NYjTU0d9GZcDsX0av+pR5lvR/bxRTM2/apt+QMvnPmTgo1DVGXb671FLbPQdDmTb/ZOPWgNiMk7dt77GXwZiwQkwEWVxfNDUlY6UkupTIQZ2mb6AkAIUaZIoxTUdbTnSo0YNaWo+xyKxYCs+nBy+7caWy2uIC7gcQDtrStMi4yXP3lHKV+ncQFFeel6xM4v9grb8w+wwgetbjXQBTRdz3v6qv/piTWUSPIkXTfngzvGMpGRux50Ut0qUg1Wf0mgUDBaipQPteZ5M/6E/rJ4hHMe3ANnRf37zee7LU1e3x/4WUnEOHaPUsSy/MblN82bOHFuJJZP9vwZibUW0ryoUHtnzJOO25If6S4gO/sqaF6ujJZ9eSye8LOWUE1IlF5hlCTAzbq2TbfeF4DN4bcHao3ei4SeTVuCmNK+WG7WSq7CA1z8dh3eNJyoQZb/aFxLKnGhx8NewLHp5W3mBC3vnfW18POoGds+Ek0IwH8YVRd90V1bJ0bR9euEt2LmXJD73uMlJR7eb713TSiaPW98Slg1yVxx66q2HiDy788xB6ulQ0uafLg9vqUWqVYKGNw/h29+rdql9sRJdqd5jd0zUoNwF1bZPGN7Xjp8pGy/iI4gGEXAJ6Ula++evvMTD0cJXvxsFe7XUkjZ/HoPf7JTxL0NDKtuwjvD9v/fD59c96cbia0KIsk0u5ufS4yBeoGXHtX5YFV5Lo1/RiJw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(18002099003)(22082099003)(38070700021)(56012099006)(10067099003)(11063799006)(261026121527099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RkJWK2R3cmVaNnFsZnB6dDcrRmpKbXFjSW1mQllIcGFlL0NwY01kV1FkaEJv?=
 =?utf-8?B?d3ZzZ1J2OUJuRlJ1cllEYmUzckJ1U0VkQkNYOGdnZWVQUEEydEtQb2dpMzhB?=
 =?utf-8?B?bjJLUDNCc21UZlEyamptelovbVVjdkZmTS90UlZuL2hISWhJZlVTMGkyRFRk?=
 =?utf-8?B?cE5qcy9CSjQ2VnJkTzV0ODIxcjZrRit0aThnWko0TWwxR0R5WXdvQ1ROazlD?=
 =?utf-8?B?Q0JnS2czVm93MnNtUUNFa3dHNHBmU3dxSzhHcUt4SHo2RkREemdEZlpIQmI1?=
 =?utf-8?B?MS9sMzhIUTcyL3ZVcUF3R1J6S25ocS9jWmVVdGZCTWExMVNQWlhoL21QNWxL?=
 =?utf-8?B?L3FoTUZJWUJKcXpHZHBKNUdtalBMQzR1QndsckpEY3diK2c3cytBR1hKVFR0?=
 =?utf-8?B?WGxjcTF5bGJITUhBZllJTU5ZQi9CbGsrbEJyK0I0akpVamswb2lwVlcrd1c0?=
 =?utf-8?B?Tm9OemxONnNtTVZmZWhhTnlVaVdNZ3I4TU90REZmZWduRXpMWmxKcHl3enI4?=
 =?utf-8?B?U21hUlNQZm9ucC9BWTk0NFFCWVIrbEptOUJka1pUL09kbVVTa3VPOVRDQ21V?=
 =?utf-8?B?dEE1VUxJcGN3dHFpOUIwTG9keDduV3BnY3E4S091OTlLS2x2T1BJTlhTK1VY?=
 =?utf-8?B?ZG4za25DYXhoMjY3cHA5OW1XcXRLRGFWcVZ6THpuZGljalBOamdtRUpJNFVR?=
 =?utf-8?B?SzBxVnlMTFRhRi91WjRCWkdmbklHNVgvS0FpdHVHVTZsbDdaUWlZQnFRbCtV?=
 =?utf-8?B?RzdnK0hBWUlwK09oLzBkNmg5QklHc0hRQitjVTdMTWN2UW5ZZnk1a3lSaFll?=
 =?utf-8?B?YVVoM2xPLzdXSU40dnFUU1NmMVdHSmZaTGFraWNIUHkyWXhWTDVWN0JnSjda?=
 =?utf-8?B?NUtLdWFYVngxc0t3bWJWRTVIVDZhOVR0SGZQUlV4SE1hSGYzK1dRRkQxOVRD?=
 =?utf-8?B?SnlJYVAxT1RwRDJKZFNVTWZPNmd5bkpIUkI5cWJLYzgxTEY4KzFvZFhGZmlh?=
 =?utf-8?B?dGpxR1lTV2VOWFVwMFZ5STREcnZIR2tGZVNPS045ZUNHU203N0I4eDlIc0pD?=
 =?utf-8?B?aWJmTDlsN3dQK3BDdXB3TU1xQ2ZOVlFIK0V1TG1TV3NDL0dkRll4QmxkOWFZ?=
 =?utf-8?B?RHdmcTVkZ1RNWFpEdEJ1OFFXU1Z4MTBHZTZiZnh5eHNWZWlRMUhFWThrbHNX?=
 =?utf-8?B?cXl4bWdoZDZReDl0QWw1REFidXovalpZM1kwS3JGSmZXMktZY2JhTGFmOERt?=
 =?utf-8?B?TDlGbWdjcGhSSDNWZjFJa3N3d2UzQnNCK3I1akhQNGF3emphRFJGbmROVk1O?=
 =?utf-8?B?c1Z6OS9YNnFxREIwSXR2WmxHUk1mK1pRdFBkcVlmL0d1VU1EY0l2S2VMUDVH?=
 =?utf-8?B?b0VEVDBNZ0R1SmUxR2lsNTVzay9UWTNCRjd1TC9xaDZQdmFXaDF2N3B0UTR1?=
 =?utf-8?B?V01xMWpYbHVwNkY0QXV5dUx6a28rYnBzU0RuektibkQ1QmpXZmd2UWt3Vm5r?=
 =?utf-8?B?TTFJaGR2YzdXMFE4MUZQS21ta0p6aWhLaGErR3RtU0NVUGVNVXJWcy9yZ0Jl?=
 =?utf-8?B?VXVGK2tFT2UyRVhJMmgwcnA1NldicjhGcGRtaERLUWp5ZzlHT3ppek9JQjZj?=
 =?utf-8?B?bXpTRGhBSTdVNjQzSFNPQzFEU3dJT2lwZVRxcUJkQXlDUFNCY3p2SHdmQlcv?=
 =?utf-8?B?Q2U4NlJFTy9UNDFCWHhaUWJuejdOTzJEbUFvMEU2SGVRRldNUmloa2l6R25O?=
 =?utf-8?B?RkJhanJwZ0lBZXIvdUQ5bDBzQkpJMGtmN043dVZSaUFMWThmdkZwdUNqbm8w?=
 =?utf-8?B?N1ZJaEYvRHVkQ0xQczJhOGhjSXhaRElLTi9yeVJ3dUJFUGJpdmd5TUh2cEdz?=
 =?utf-8?B?Q3FRMzJFUmVuVHJjOTArL1k1ZDVKejJQWVN2ajNBUHNldk9uY3A5RlZhdzJ5?=
 =?utf-8?B?aGhzcUQ1enFaRmFhWlRzc2k5Z0xGdVdhbzFmWWJtYVZnMEdibVlYV0tKQXND?=
 =?utf-8?B?OU5xSVNudUhsS0Y1a3ByTmZHNktnSHJPU2JIUG9maHFNU2lnVEhIRmdaOEJG?=
 =?utf-8?B?d1NuMHdaTlh4S0JwMmVwQVdjRWRrdzI4bXJ3Z29NblFoWDRHREpPbHJQQmQw?=
 =?utf-8?B?OFZRcm1LM0I3RHA3R2VlYmhkaWU4MWk5czRRSWkvWno1eXBiVzJraDlVN1BE?=
 =?utf-8?B?eDVTcTJWMjNTd2ZRUXpETHFkQlNUTk9SczJVeFZxck5IbS9nQm5RWlRKcEZZ?=
 =?utf-8?B?YWozMXpyWVpISW50cVV2MDZ3TWlJZ0tDQzJLV0lNYXlmYTc3a2dqbDZRbUM2?=
 =?utf-8?B?UGkwY0p2Q3gyYnJQQ090Nmp6TE41ekoyVlFKVmQ3UnBnUFM5Zzdwdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <299F338C56623042BE704398C40C8ACA@namprd12.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked:
	TgtqIKnQl3/EQ0gxpffutEiNN0PXun76EaWf3hIb1MU9dZOoXH2yyd9vk78jWN+d80R4ERZsma1y7ccynE/pdYMAXrntcT/q6Vs8waI6BzZy8SHmqSueW0sHLL90v3mAhYf0owz9ynXjbFOKdISW9zrs33G1hEUYI/isvAabXon5ghxXi0dI1tL25ccaz+Rif1NNQOVDOxz6fe795HDcrHf9wAycFfwtA05puZLYO5puhiVZ7EyiQMlBKmWHvUBiz6sSs/E9zhTu7Zh3yvwaJfd1jmgm97JGfDZCOuNc6byNjhVjO2Q4Qye5xhBQFfOYcIPeCSCJg7ONEtZ1bAEHTQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	K1WyHtoiDmUGGeP5anw2ARESJvIwPM58hL2WBrUvkbk7xQaSctbfoeYaykc1UhYcVEVIxrxmR2JEX8yfDlujUNaV7xTC7QQgmHAQ7pCzfShASL/g+wckJHaGbtiqF4U8jv+OYZM83zgpc+p0ivuFugrf7rBCAGHzeUXZ0zrmn+TBqaZgQqbm1dLEeVspJebMrEc18s5ow/k3t8RuxpwTFBomtpAdqrFDo1flzrpMNc6DcH6DdxPOgjZSTW6mu6SULywBTTl/RuiBFsFV5m7e5bIuAn4wQ17CNmGnc+damPCbgu8dSOmTTTFaJfo0V2AouINNm8Ldyk/1++VSwgnt4jUv776ImIy7iphpi1nAh7MN6B5+rjBRhnwhVxCRGDttest6XbXP7uEG3uftLg1mne2ye4UQXKHR3EvIJ/lNixH73dReIEP0nocx5S16+4qSDhoJB9yPed3VBXzL2EaMFdWRQ2ob+Q2Z2d0ffwje775LBtd6yu1QK6jOaFQyFFyLjk8R08ZUe/GE/hbZ93EJNk5mJHVppwpsZkLJz6XJD/+XrIHEbsSMd4F1xaUrUCDWO+nFNQNK93IkWmw8CWfCK48UfAZh902AScK6eFzpS96naHmYodVuRtbUvILD1QZsuXSraIgMmoPn4pqfo88o1g==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14390f9c-1ff1-43e0-682f-08df52473781
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 20:43:13.7044
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YJ/SAsfkTB0z4v4+3kRInaOGkXAdr0LfkxDzhM+psdCOkCA7e8JfgNf2+k0aklMnI9IPsGwQ7Hj5fK5LsdKkLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4174
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b1325e8 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=EUspDBNiAAAA:8 a=sYD_HHKQvDpyLkvjmCsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4MiBTYWx0ZWRfX8f7GCJxNqffm
 GcVEn342oz4Snkx80qyf4PHXKbwS1aB0Ahweb3MzX/j1dmaAI5Oppj+2gU+L2NhZKsfKA147HEL
 L1pWzaB9u2hTrv2BRPCplZwyei3aZaO4NrLG55VhY+ISZJDAX+nJLkvyjdolnBLtz2rp7ZsXz2u
 F2OPJVNdshfyES95J2AvFr01NoFsXgSPJSOPDNCOZ8ylmZ9dH4fUMC4AMOogOv5Wylo9r68h5C7
 918R4GhL4wb6ULXtVxLqs1IDLU9XDJms7FuAveaT7w0nUTjqJFIZwQwk04aKr7USR3X4V+ogYVg
 NTsqPK+qP7OEAkPNA/WEr/gArigCYeQTn+i9nyefkDPMPY28jCU/0g/YC31Ddkx8lAI+mHVtBt0
 XpM+xBqYsDd8W47H8cs8h3x0qPUugmKtLCJGB8mfnxRy3kz7WRRseYceYG6hfYQkNGjrXy0xW7Z
 VDmUBbpEINVOvYEaLYQ==
X-Proofpoint-ORIG-GUID: Q7M4MUkUg1x80OXhQt5t2y7SGvgUr9VY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4MiBTYWx0ZWRfX77HLXPSfx5Cz
 gvFvqxQlQs2fyOW/wJhgZScTtpppjBFUxySVBUDiCcXg9kO4rYWZtKERgOTO9/y+SMMA3luTGIZ
 TwY+SumNuiTANvVaneBol2BSrvgyoa8=
X-Proofpoint-GUID: Q7M4MUkUg1x80OXhQt5t2y7SGvgUr9VY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612040082

T24gVGh1LCBOb3YgMjYsIDIwMjYsIEtvbnJhZCBEeWJjaW8gd3JvdGU6DQo+IEZyb206IEtvbnJh
ZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3NzLnF1YWxjb21tLmNvbT4NCj4gDQo+IHNvZnRjb25u
ZWN0IGFuZCBwdWxsdXBzX2Nvbm5lY3RlZCBhcmUgYml0ZmllbGRzIHRoYXQgc2hhcmUgdGhlaXIg
c3RvcmFnZQ0KPiB3aXRoIGR3Yy0+Y29ubmVjdGVkLCB3aGljaCBpcyB3cml0dGVuIHVuZGVyIGR3
Yy0+bG9jayBmcm9tIElSUSBjb250ZXh0Lg0KPiBVbnByb3RlY3RlZCB3cml0ZXMgdG8gdGhlc2Ug
Yml0ZmllbGRzIGNhbiByYWNlIHdpdGggdGhlIElSUSdzIHVwZGF0ZXMgdG8NCj4gdGhlIHNoYXJl
ZCBzdG9yYWdlLg0KDQpkd2MtPnBlbmRpbmdfZXZlbnRzIHNoYXJlcyB0aGUgc2FtZSBzdG9yYWdl
IGFuZCBpcyB3cml0dGVuIHdpdGhvdXQNCmR3Yy0+bG9jayBmcm9tIGhhcmQgSVJRIGluIGR3YzNf
Y2hlY2tfZXZlbnRfYnVmKCksIHNvIGxvY2tpbmcgYWxvbmUgaXMNCm5vdCBlbm91Z2guDQoNCj4g
DQo+IFRha2UgZHdjLT5sb2NrIGFyb3VuZCB0aGUgc29mdGNvbm5lY3QgYXNzaWdubWVudCBpbiBk
d2MzX2dhZGdldF9wdWxsdXAoKQ0KPiBhbmQgdGhlIHB1bGx1cHNfY29ubmVjdGVkIGFzc2lnbm1l
bnRzIGluIGR3YzNfZ2FkZ2V0X3J1bl9zdG9wKCkuDQo+IA0KDQpDYW4gd2UganVzdCBjaGFuZ2Ug
dGhlbSB0byBib29sIGluc3RlYWQ/IFRoaXMgYXZvaWRzIGFkZGluZyB0aGUgZXh0cmENCmxvY2tp
bmcuDQoNCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaCBiL2RyaXZlcnMvdXNi
L2R3YzMvY29yZS5oDQppbmRleCAyOTRkMjczNmNkMjguLmU5ZDE3MjdiZTIzYyAxMDA2NDQNCi0t
LSBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5oDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUu
aA0KQEAgLTEzOTQsOCArMTM5NCw4IEBAIHN0cnVjdCBkd2MzIHsNCiANCiAJY29uc3QgY2hhcgkJ
KmhzcGh5X2ludGVyZmFjZTsNCiANCi0JdW5zaWduZWQJCWNvbm5lY3RlZDoxOw0KLQl1bnNpZ25l
ZAkJc29mdGNvbm5lY3Q6MTsNCisJYm9vbAkJCWNvbm5lY3RlZDsNCisJYm9vbAkJCXNvZnRjb25u
ZWN0Ow0KIAl1bnNpZ25lZAkJZGVsYXllZF9zdGF0dXM6MTsNCiAJdW5zaWduZWQJCWVwMF9ib3Vu
Y2VkOjE7DQogCXVuc2lnbmVkCQllcDBfZXhwZWN0X2luOjE7DQpAQCAtMTQwMyw5ICsxNDAzLDkg
QEAgc3RydWN0IGR3YzMgew0KIAl1bnNpZ25lZAkJaGFzX2xwbV9lcnJhdHVtOjE7DQogCXVuc2ln
bmVkCQlpc191dG1pX2wxX3N1c3BlbmQ6MTsNCiAJdW5zaWduZWQJCWlzX2ZwZ2E6MTsNCi0JdW5z
aWduZWQJCXBlbmRpbmdfZXZlbnRzOjE7DQorCWJvb2wJCQlwZW5kaW5nX2V2ZW50czsNCiAJdW5z
aWduZWQJCWRvX2ZpZm9fcmVzaXplOjE7DQotCXVuc2lnbmVkCQlwdWxsdXBzX2Nvbm5lY3RlZDox
Ow0KKwlib29sCQkJcHVsbHVwc19jb25uZWN0ZWQ7DQogCXVuc2lnbmVkCQlzZXR1cF9wYWNrZXRf
cGVuZGluZzoxOw0KIAl1bnNpZ25lZAkJdGhyZWVfc3RhZ2Vfc2V0dXA6MTsNCiAJdW5zaWduZWQJ
CWRpc19zdGFydF90cmFuc2Zlcl9xdWlyazoxOw0KDQpUaGFua3MsDQpUaGluaA==
