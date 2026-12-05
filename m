Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796436620;
	b=x1O2I8BqEYmZ7SN/iCBH5j0XqdJSr4C/KcLmq3i3i9dlRSE/qApEI2Pgj4pHEog9JePV
	 bpx8IoSVyNNaRX8VWdQcPyCprNr1FBCuuvCFqzb1+l8MFaCA57aPUSgosxx11vUIv4qb2
	 faxsZ3fGkmc5u4aQCLsyZlePXopEHYTIMcia8NFtMIxrh1JsKavdQIAJWtvVYpqbxEGyS
	 qzd6siaVSFMtev8JeIYUFD4vNU5aN5G0VyD0vBQK0XZgQNWD4nDhZz1jVrLi+aWnGBPTX
	 EpxVZtVFbHJR2timHa7y4R8z3eplGueOZsIt7aVtG4wgZ37bF9HzK23oAcBDMPOFhjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436620;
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
	bh=LntgOKGy0F7GszfymTOk4zfy7ZuQhvuljKLsROV8Q18=;
	b=vsiJ+NbbmCffOkzP7S9u30Lgn9EK+CgQIgvflASjsmMfhVxZr2pBhKnUrzEMnMCzk8jE
	 AGb1Hwq7g5n273/chb8W5qVO+HrhGvggvXyNt+PYESQyqLxezy1TIQrwaLZ2aApeGm2/y
	 t/iAjjFKKjTwyYXZpyoEV1HjcLwo/BRR1QL3HNttB5Xrx8rtGmL+wL0j1ZoL2GQOKuNQk
	 hf3u/4HerteBvwbT953xp+OKu+cBZmc9S4jDoSyuYgPVdLVLR/cY48kV7jDdjqyIct9Pu
	 db42b2z9WgjkJSYabAOGM7mKAiX2dOGAVafo8OnULTktXBDAIDSg/sFfFOnHr5HGgxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rZGpNB5x;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Edgi48ys;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b="jGbLF/PW";
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA340606A322;
	Sat,  5 Dec 2026 02:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA340606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rZGpNB5x;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Edgi48ys;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=jGbLF/PW
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B51TCVS056510;
	Fri, 4 Dec 2026 18:10:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=LntgOKGy0F7GszfymTOk4zfy7ZuQhvuljKLsROV8Q18=; b=
	rZGpNB5xKO8hphG0n4khJEMW0CkoDc9PjGMyrggChzDXQGmnAYw3G/wH5fyWkV3I
	7Hl5GEc/qIVoRa3DjovWtv9TTg72L1CCsWlmHM1Bfw2ACuNrl7PSLzMs4uV46mMB
	e3WSQ8z5/PoTO4dumMVKmbk0pb+3gysLPPIy3QMQFBeroAYgmHnk56ZvHWYjJkoE
	B9+TlzsZRj6ejwqszF6auyMyvQuqyJcTPgINkUUIGUzfGlhDGYwIJPxGcLcnB1BP
	wYFuiR4CYa5xJ5OxEH45PLbVk+CDmxNv/PXJq4BRIxeHcOlTpQsiOPj72xJcevfq
	CcjEi1EkLKyJs5f91QGRqA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg1rut-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 18:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796436614; bh=LntgOKGy0F7GszfymTOk4zfy7ZuQhvuljKLsROV8Q18=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=Edgi48ysmE9ZsQXmaY2jssbVqw+mLvdHCCU+j+p+zcQ6Xjy+gzT+qpPaa0U+xgX1H
	 QA14DIDL1zbt8uCApF0rrHsc4HWLpft2RTLMaY0CJwKDQN9/LwpPuGkvoYfUxrfmwX
	 bJPlGQRzjEMgMKnX6/Z7DCjzFVouG9KS6Uc/bP0mxMwlzBCWCvtMBr4wVyPJEiQFgr
	 ZiAa3cKrBovvMhKww3xxC8UMnqiqBMGqbHPv+SjbTCjUBnEYWZRGbMi6nGx5c0wVbI
	 9zh7lCum6zLbaTS80M42WHD5e5efLHFCx/3lkkU+4wjGYYe1M6szdiJEc0COPLJtMP
	 uQEF5JuanCRKg==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 10E0A4019C;
	Sat,  5 Dec 2026 02:10:13 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 2FC36A009E;
	Sat,  5 Dec 2026 02:10:13 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=jGbLF/PW;
	dkim-atps=neutral
Received: from DM2PR0701CU001.outbound.protection.outlook.com (mail-dm2pr0701cu00103.outbound.protection.outlook.com [40.93.13.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id C06D140298;
	Sat,  5 Dec 2026 02:10:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AVy4H5b0PQet+tjSq0vshrxZB7Y27rfAvH41SBVbfAMxv2sAuhYGURt8zY0bwnFuKRX6i2CBw86IxZvjqhISsiqZefKgYwCRXm5qrcStjgEiqqlGtKdM0tmn1NDvElrJzxaiVeyxgj3FAtNQLSF6G9LIeVoZOhYGj6NSmgf/3k0UZwtohpE2x4ab56BNRb/8lpR/NXMo7NXQ7MTX8v3JDwglaI+y5Y4AQ88rWDIJM3abNXWCgn4peh8bC0NcLtZYfItsBeG4A4esKtIcPHC43Qt/j4HaY+b9nJlFYGDDwliIe8hZlvGqZ+rfFhbyAyaW4csHLHI6RJ2bgVOQtsO7zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LntgOKGy0F7GszfymTOk4zfy7ZuQhvuljKLsROV8Q18=;
 b=H6N+nX0Ja8bcc0QGaomfrwC2Zf2ip7njhI31SbzhLiW5LK/NlZRQu0O1d0eE7X+O/o5J7bCQdNLLYE1ngrgi+HYDBn65ozhU9sGA2RIIMESZ2c96g1nXLj+87FIS01oeqh4sPW6G5VC7hcoaXlFqPGADxR9YuADbBiuautyOMQcVbLol2dPtCet4jdTF2j+CgeQGtd/Ykrn3giACpRQ3hs0jiJgQq+4XIGiYODkJtGn9FoydICMI9JnjOmX6+Cir8tjZU7HrLbEOOkYU06TBnFfXAQ5VLiaz1FyKRULm4Nyz7MfKKMPNJw0EtYnkTcPWcP+FwzhkltJ2yJC8ZnSLzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LntgOKGy0F7GszfymTOk4zfy7ZuQhvuljKLsROV8Q18=;
 b=jGbLF/PWHlgjnokvryD/MfJYCZU4gO1PVTFwMWyViPXu5mwwKFreAC+7U7XhJDzxZkh8n1PcEEVb2zCk4ZKXhl/H0FA+SETFP4yrvJIi+P65wnguFwwfUKN+Bnd9Iqov8hUOCc/kRYLOGC7vy6aki/7/ABvpGaA3y2uC36rjbI0=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CH3PR12MB8904.namprd12.prod.outlook.com (2603:10b6:610:167::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sat, 5 Dec
 2026 02:10:00 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 02:09:59 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Felipe Balbi <felipe.balbi@linux.intel.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] usb: dwc3: gadget: fix DMA mapping leak of
 requests without TRBs
Thread-Topic: [PATCH v3 1/2] usb: dwc3: gadget: fix DMA mapping leak of
 requests without TRBs
Thread-Index: AQHdfATcuMXjwUmNF0ebpfPKr47w4bdNw0qA
Date: Sat, 5 Dec 2026 02:09:59 +0000
Message-ID: <axNyT-XoDK0_D-Li@vbox>
References: <20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com>
 <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261124111321.2731905-2-faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261124111321.2731905-2-faisal.hassan@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CH3PR12MB8904:EE_
x-ms-office365-filtering-correlation-id: 4c7333d2-3b38-4085-78f0-08df5274ddaa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|56012099006|38070700021|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|10067099003|261009223027099003|11063799006|4143699003|5023799004;
x-microsoft-antispam-message-info:
 6NULHluDDzcJY0njzIkoyWUT9zBKwX21rxwlOAGNPTdd2qevKtvTteIENAur4+rTxg7nbg4Rm4VorZ/+DcQvlGoj4zFSuMhBN/R1FFesIcJCtlSU1eZ3r3tfQHC6I7lhwALUsqSuhKLyAZIc/sqYTNm2JnqydA5d6KWF3AhBYHFhJ6fw9pC1r0KqyQZhIs3LnsfsBYoI2GEmbU7R5gJoGvxUT/PcDQ6z8McVrE+glkJYETTvqaBzCE8GxcO97l8oqeLavFj7DEE8WbDd09T+CwZLRsw7xYpEAeV156TuiArHWUopUlly978IIyzoXcXQXUyxwDRENz138LOo3iGyRZsJ8XLvfSQWKjtF21GG7pQM9cReq6CH1Z/oLUu4qwuIev0YEt3LXDow84h5/A5nmLi06GdxQAEbaBrBL8Z3f50K1nLnbmw+mZlel9trc/i71bL8e6o+khNUFbVqSJoYKRV6ZMCffO65b8BrP1YRxwlhCQmjNGCLqpiYqX4ucrwrjLd3ZK3mE/IcIeidSqocH9M5w88PeT6onjBEkasVGb084GlsDIFDiMVYHy8peAMdHyv7zyp7h8axGv2zAYEXLTyLhQmzwX9as7vh1LdPOPSjsF2+nYKIySUO/kZ3K6WjvjnxbZENXhvcC7QJH0KR2Wl+sBzdkfDl7AuHTkf6jlFsEdxRUBDO7Wk5mnmsjRDoIZi/7XHQ/eGlI5GeuwmKjfPGWfJsj7ndw/VF7M0Q/Pk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(38070700021)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(10067099003)(261009223027099003)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WmZMV0dXREtEWnMxWDJJOUhBc2UyR3c3cW5yNzY5aFIyYllVMEEvYVlWVi9x?=
 =?utf-8?B?aGFrUVE1UFVWT3FyeW4zcSs0SEpYL2JBZGIzWFdBeWhNNVo0SDhpTWpSbUJj?=
 =?utf-8?B?M1FERDRPZ1kxWVArOUlVZGg5K2ExeGVJQlJGL3oyTmM3UDZwNTluWTgzYzNQ?=
 =?utf-8?B?cnhhd2FXckU3WE1vRHFxS2JaQU5FSjBDd0k4U0ZBU0JBQU40bXVJNWtMZGxK?=
 =?utf-8?B?Z3E0dHAzK1pOUktvaGtLaDJrVmdBVkRqelh5NDdiSjl3NjExSzI0dGdCV0Z1?=
 =?utf-8?B?WmRWRDhMVDBwTjlobGJHN2crY2ZnRGIwQjQ0d0JHZTJ0dUpqazNZS1VNR3R5?=
 =?utf-8?B?aDd2RGlGakF1dHp6WUQ0Zk5YOEdtaW5teUpoRTN3QkpBLzIvV2hGUjl1OW5M?=
 =?utf-8?B?QUhWeXBtM2tKbHg1VkplSDNtcUlzWHUzLzBvZTUvcmZ5UWx1V2FGV3BhNEhp?=
 =?utf-8?B?STduYWN6THYwNm1rSGRkMWxBU0V1SzNKaTY1c096UlYyZjlYM21YUktOcHk4?=
 =?utf-8?B?RFZtZWJrMzBSMXEyZWJCVi9qTG5OWE1Eb0pkWWF2WU1TclNlczR3cTd2ello?=
 =?utf-8?B?Y0JHWkhzL2tjeDJMV2piUi8rK3hFODUvTGRWZDM5R0hGZjRQcTlKUVE2VG5u?=
 =?utf-8?B?RzkyMlVoc0xsMk1jMFhQRE9XZGhaSEN6RStOcE1sMHRCUCs5L3B0a0hMeFo4?=
 =?utf-8?B?YnRCbGtPL0w3d0J4OGJFdEMvL1d2Mk9JaEcvcVRuMHZKeGthck1wcEMyWms1?=
 =?utf-8?B?TFFiMExTM01GUmxOMzlVeFRDWDNtZnJ0S2VQcFhSekVSQWVvTys2TTRsZ0hH?=
 =?utf-8?B?MktPN1BhUFBXeXAyZHBmRG5rODd5Lzd2ZS9jYTVEOSt3Kzc4S0dNVGlCUWF5?=
 =?utf-8?B?U1RNYUZWNlpqRFpwUDZtMWg1OTd0SGdZcm9Ic1dOaFlQZkRSMGw4b3kvUEpr?=
 =?utf-8?B?aG1GN0tnYjk3VGRqd0Y5Y2o2cGVZUjVJaW85ekgxUjNHbVhLeDNNdlV5Qlo4?=
 =?utf-8?B?eUNudW0zcEgvZjg0amNweG00U0tjdWU1c0Q5ZEptaEw1RURlVDFMRzhRSTdq?=
 =?utf-8?B?ZEZ4bkFmM3Z0SlJMQm9xRC9IOHJRMzVuQ09zL0dLMWVISVRKY2ZyWEFQWi82?=
 =?utf-8?B?UVZnMitHUEc0aHBaeDZmUVY1TjR5UzBva0wwTnNLT0pxemF0OFV3QnRqbUVK?=
 =?utf-8?B?Q1FwR3gwVU1IdTM5T2E2REVBTHJPQStkT0xDdTYrY01SblZQVzBVYlY4eXU2?=
 =?utf-8?B?dHc4anljT0xXOFlrV2RmdjJNdE4vazVUeGk0Z0pnaEZxNEI4K2xJbytGVzdN?=
 =?utf-8?B?NXIxQ3JnMFc3T3lySEZRWTVvTkpCdlZURGYvZWp6bHdPN24vR0gvNExnV2tY?=
 =?utf-8?B?ZlJ6ZWgxZVNUOGFHdDh6OG03QWczalNEbHlpOTBNQjVFa0RhZUgreVNKcU03?=
 =?utf-8?B?bDF5dnF3V05keGlXc1ZyTWpXQzNYbEJhN0NuSXdtaHh6QWZvdEd2WEV4bW1O?=
 =?utf-8?B?aStCbzFsYnYyTmk3N3JwNUtMbGY1N1hpT2dNb0FpM3ZWUmFQVWlmYWs0RHNx?=
 =?utf-8?B?TCtlcWV5UHNSaGhQeFJRR0xiUUMzK1dnenFuWnN6WHdNY0dEK1VZOTc5aXJ4?=
 =?utf-8?B?QnZtREJDOEx2V0g5bzUzU050azd3UFJOOGh1U0V5SkZ5Wk9OZkpXVHNjZkZT?=
 =?utf-8?B?OTFwaU02azBiVmdvZG5vQWNjSkdmNGRmZTBhVlRIa3E1VU0rdXA2bm95a1lI?=
 =?utf-8?B?bjh0QUpyTlJ3dVg0RWRvK0FINUFnQVN3TWI0WldLTFlUaElhWVhnUDlJU1hu?=
 =?utf-8?B?RGFoV2p6VDNuZmhtRkJ2d2F2enBBN3BDaW0wRWF3VmlBdWZoOFhsMnhGK3dl?=
 =?utf-8?B?QTdsdVBHSmpTK2k3L3lJSDllZHpIbXpoQUJpN0VtLzhLZGxUN0lVa3pubGE4?=
 =?utf-8?B?d3JDVmFoVXA1VlFtS0VKVkVWK0NTNFFRSTg2SDY1U3lma3o3aHB0Y082eWRx?=
 =?utf-8?B?dUFucWlPTmxYTkVvT000TmJkOTJTWnRXb0lNR3k5RFpXT2pLTU1SN0h1Qmd1?=
 =?utf-8?B?QjlKSDlxZmFQR2trZHEyNTFzNS9nNmpTQkxDanB2ZHduRzR2Zm8yVEFYbjdi?=
 =?utf-8?B?TUtWb01DWmkvRlJFcDhGc1d6bkkxTzdHaDR2THRQWlBYSXdQVVhld1BaTTBM?=
 =?utf-8?B?MkoreDBiSURoZ2RnNTB6bThJQytvaWVieXZZclNjS0hkWEpySGZRQVRxWE9S?=
 =?utf-8?B?ZW80c2V4ZVMvYTBnY3h2K2p3K2toUVhUdEg5dkFFT3RUUThqRGtRTGdmYUpj?=
 =?utf-8?B?Z3pERHJNR2tYMEFMK1UxQnoweEVxR0EydXVuNFN1YlJPZmhtTVZhZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CB132CD41CCCE047B6C141E6A6E36ABF@namprd12.prod.outlook.com>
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
	dQYXE7tc3+mYrfeQrJkWeC6iygYbtXHSh100CqkikovO7PtM+YoyHhxrCtkAMF64CUxvVaNREeKYKnXxmtI01G8RxteVdsl2A2b16oy8O0NxaVEg0n+C8tuqwmoZpVJk5BjqX1ll0I8uafPyKAyptOIR1XCXKTXPsOoRLLSkTDlPTtQg7HhU0Q2Z5n1FHmm1iycn8k0EC8le7nEl9ASEWug0ibMpt0ZPUvvrcJk3K1DcTXXHsLTTqUAh1w0r1mOJHcfWkmbTOw7q08V8lfScJjN+NNibnZRiTvsm13VHTC+13fmFJDKI2hU8uuhTCWv/XAul7eDRQmkS/MYJ8kifNg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	IgSWB/Nqic+EjEUKl1R13nsCKNRFVBaPZa01NslNBBMvmPSEcR2ZWuemDIN8Ab0/Mbfd4q0+cvapOxZkaxKnhsvBX8PSrX6H0xOtoH63ApYONu609XBYnJdrIS9plXKHKII5xu2UxbHPLCiz4F8e8l91AhuAOgPjcMYGFuvny33pjqXmYpTnsEcYw4KKT7SvZpuo2nFI7HCD9h3TDLhTNgHt6ZA3bbOBelGyZT9f+8nex7tsRfJKyFU3hYXpV/GwCgYBHD3CKzXZNEfKr/ibsWbuXdPjZBUqLu4N/XALC1rWFbxohuI0+52BtCbaLKwH6bpQQQt8QuhX6VxzwCw3gjtEyO7TxAKnSj56DnqUWsb2lA3KS5b0nDpDQ7U2YCIzIDL/guKZneaecXzKYYHUVwi+uvpAVlyNwyBRkQQo2W3vg7wXvRHh8m9qlUpPGZj/B2ZjAVaENMAVEBirCACW4PtANWahhHSzJS9TvE3TQnHPFmllqcUfs/XGE3Hq5OzPIkgyaB5Mm3IjZ4+yufYKbdvSmOY2AB7rnT762uaGsbg7hVqdaB7rCM091nXeZ28TLuTYI1/xQTMnYR5hJk7cFAj9IbiEvB00jRyvYh0w2AA7UoFR9UOcw/pKqacNXXdqzrYd2ekSF096VkDLH3G1Ow==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c7333d2-3b38-4085-78f0-08df5274ddaa
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 02:09:59.8418
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fKHa2SMYOue1k5TY27Goiq7TAJKveILTb9+2OJcou5ullISSw4tzhgtUwsm651+e7W8TJ7l2y5oJy1R+yDiHTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8904
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b137286 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=xd_7y_htlr9RHl7oY7cA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwOCBTYWx0ZWRfX8dPUwBqx1wJ/
 sgh4mK4MxkfFApWNROWc0OUtXklyqRnFC9JfNqwpjEtM3xMoiRZV+MgjDwL8KDipZkKURhODdHu
 VF1VQ8PdakUc0yrXPiVKh9w1v7oOYAR20QwfO3gxWxKeq/+J4oo51sr7clnB2hswK2ApVvZbxuO
 z/TPyK/y3dURUlqDZgd8qA+FMqfaZPgsrlHVDdRcdUezGxPZ78vgQfvI0daHhkinBYEoZJPS0SK
 fmMlvZLxZxaZn9tdjmDsffJ6Y2h8HAVW43bfbM0IBilsr31oDVmVL+jj8QcY94Y6gZ24QZ7KBOg
 q2h8sS0tq8UNpfGSa9C/GbAnKN6zjWiafxvTObXsTm3IuIinGItBtkclIbP6iVSransFtbfmodC
 JyU3XH80lN3+O+oEIvcXf0chI9/y3ZwM9M2QYNq7MoJWJdqJC7c2usKvTpUoUCig+5sBYNPtra2
 Y5CsGKrZkUMSOlquQoQ==
X-Proofpoint-ORIG-GUID: 7wf-lKIa9U34RkVrVlw50xWLiXxrDNFu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwOCBTYWx0ZWRfX/YsNyO38IHMT
 0c6Ngzp1i2fjlSeMWOhlzy7HnDMQH1bWlPgGLAyw3yT6mJLttCM4aZbf4xojZxvPw+UvPKCZDt/
 jEIuXR0ajTfgO24jEWiAMQnTuIiJBgw=
X-Proofpoint-GUID: 7wf-lKIa9U34RkVrVlw50xWLiXxrDNFu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050008

T24gVHVlLCBOb3YgMjQsIDIwMjYsIEZhaXNhbCBIYXNzYW4gd3JvdGU6DQo+IGR3YzNfcHJlcGFy
ZV90cmJzKCkgbWFwcyBwZW5kaW5nIHJlcXVlc3RzIGxhemlseS4gQSByZXF1ZXN0IHRoYXQgbmVl
ZHMNCj4gbW9yZSBUUkJzIHRoYW4gYXJlIGN1cnJlbnRseSBmcmVlIGlzIGxlZnQgb24gdGhlIHBl
bmRpbmcgbGlzdCwgbWFwcGVkDQo+IGJ1dCB3aXRoIHJlcS0+dHJiIHVuc2V0LCBhbmQgaXMgbWFw
cGVkIGFnYWluIG9uIHRoZSBuZXh0IGtpY2suDQo+IA0KPiBkd2MzX2dhZGdldF9kZWxfYW5kX3Vu
bWFwX3JlcXVlc3QoKSBvbmx5IHVubWFwcyByZXF1ZXN0cyB0aGF0IGhhdmUNCj4gcmVxLT50cmIg
c2V0LCBzbyBkZXF1ZXVpbmcgc3VjaCBhIHJlcXVlc3QsIG9yIGZhaWxpbmcgaXQgb24NCj4gZGlz
Y29ubmVjdCwgbGVha3MgaXRzIG1hcHBpbmcuIFdpdGggYW4gSU9NTVUgb3Igc3dpb3RsYiB0aGlz
IGxlYWtzDQo+IElPVkEgc3BhY2Ugb3IgYm91bmNlIGJ1ZmZlcnMuDQo+IA0KPiBUcmFjayB0aGUg
bWFwcGVkIHN0YXRlIGluIHJlcS0+bWFwcGVkLCBza2lwIHRoZSBtYXBwaW5nIGlmIGl0IGlzDQo+
IGFscmVhZHkgZG9uZSwgYW5kIHVubWFwIHVuY29uZGl0aW9uYWxseSBvbiBnaXZlYmFjay4NCj4g
dXNiX2dhZGdldF91bm1hcF9yZXF1ZXN0X2J5X2RldigpIGRvZXMgbm90aGluZyBmb3IgYSByZXF1
ZXN0IHRoYXQgaXMNCj4gbm90IG1hcHBlZC4NCj4gDQo+IEZpeGVzOiBjZGI1NWIzOWZhYjggKCJ1
c2I6IGR3YzM6IGdhZGdldDogbGF6aWx5IG1hcCByZXF1ZXN0cyBmb3IgRE1BIikNCj4gQ2M6IHN0
YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogRmFpc2FsIEhhc3NhbiA8ZmFp
c2FsLmhhc3NhbkBvc3MucXVhbGNvbW0uY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzMv
Z2FkZ2V0LmMgfCAxOCArKysrKysrKysrKy0tLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMSBp
bnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
dXNiL2R3YzMvZ2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQo+IGluZGV4IGFm
Y2JkZTczZmNiNy4uZTQ0MzZhYmQyMjJkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3VzYi9kd2Mz
L2dhZGdldC5jDQo+ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMNCj4gQEAgLTIwMyw5
ICsyMDMsOSBAQCBzdGF0aWMgdm9pZCBkd2MzX2dhZGdldF9kZWxfYW5kX3VubWFwX3JlcXVlc3Qo
c3RydWN0IGR3YzNfZXAgKmRlcCwNCj4gIAlpZiAocmVxLT5yZXF1ZXN0LnN0YXR1cyA9PSAtRUlO
UFJPR1JFU1MpDQo+ICAJCXJlcS0+cmVxdWVzdC5zdGF0dXMgPSBzdGF0dXM7DQo+ICANCj4gLQlp
ZiAocmVxLT50cmIpDQo+IC0JCXVzYl9nYWRnZXRfdW5tYXBfcmVxdWVzdF9ieV9kZXYoZHdjLT5z
eXNkZXYsDQo+IC0JCQkJJnJlcS0+cmVxdWVzdCwgcmVxLT5kaXJlY3Rpb24pOw0KPiArCXVzYl9n
YWRnZXRfdW5tYXBfcmVxdWVzdF9ieV9kZXYoZHdjLT5zeXNkZXYsICZyZXEtPnJlcXVlc3QsDQo+
ICsJCQkJCXJlcS0+ZGlyZWN0aW9uKTsNCj4gKwlyZXEtPm1hcHBlZCA9IGZhbHNlOw0KPiAgDQo+
ICAJcmVxLT50cmIgPSBOVUxMOw0KPiAgCXRyYWNlX2R3YzNfZ2FkZ2V0X2dpdmViYWNrKHJlcSk7
DQo+IEBAIC0xNjU5LDEwICsxNjU5LDE0IEBAIHN0YXRpYyBpbnQgZHdjM19wcmVwYXJlX3RyYnMo
c3RydWN0IGR3YzNfZXAgKmRlcCkNCj4gIAlsaXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUocmVxLCBu
LCAmZGVwLT5wZW5kaW5nX2xpc3QsIGxpc3QpIHsNCj4gIAkJc3RydWN0IGR3YzMJKmR3YyA9IGRl
cC0+ZHdjOw0KPiAgDQo+IC0JCXJldCA9IHVzYl9nYWRnZXRfbWFwX3JlcXVlc3RfYnlfZGV2KGR3
Yy0+c3lzZGV2LCAmcmVxLT5yZXF1ZXN0LA0KPiAtCQkJCQkJICAgIGRlcC0+ZGlyZWN0aW9uKTsN
Cj4gLQkJaWYgKHJldCkNCj4gLQkJCXJldHVybiByZXQ7DQo+ICsJCWlmICghcmVxLT5tYXBwZWQp
IHsNCj4gKwkJCXJldCA9IHVzYl9nYWRnZXRfbWFwX3JlcXVlc3RfYnlfZGV2KGR3Yy0+c3lzZGV2
LA0KPiArCQkJCQkJJnJlcS0+cmVxdWVzdCwgZGVwLT5kaXJlY3Rpb24pOw0KPiArCQkJaWYgKHJl
dCkNCj4gKwkJCQlyZXR1cm4gcmV0Ow0KPiArDQo+ICsJCQlyZXEtPm1hcHBlZCA9IHRydWU7DQo+
ICsJCX0NCj4gIA0KPiAgCQlyZXEtPnN0YXJ0X3NnCQk9IHJlcS0+cmVxdWVzdC5zZzsNCj4gIAkJ
cmVxLT5udW1fcGVuZGluZ19zZ3MJPSByZXEtPnJlcXVlc3QubnVtX21hcHBlZF9zZ3M7DQo+IC0t
IA0KPiAyLjM0LjENCj4gDQo+IA0KDQpBY2tlZC1ieTogVGhpbmggTmd1eWVuIDxUaGluaC5OZ3V5
ZW5Ac3lub3BzeXMuY29tPg0KDQpUaGFua3MsDQpUaGluaA==
