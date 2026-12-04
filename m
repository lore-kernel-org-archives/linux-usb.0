Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796412722;
	b=R14HbgBOHjX2JLVg9xe33vT1ZY3YWyDFVnYyU93VFvJ0VREIwfR6ViPP1JvgV7pa1zHS
	 Y27kPmoii2VVQSidx9jtkYe5FHBPcaBMWDCk2KAArdVXdKAGpa0Lnq+eT4K0m7xpbEXQK
	 ZcFh70OkD0nqhpzwN+ktPWukAqm7QUNNt3JPoeQvVHXwbcoIExOOypvs8XJjFktZuapZt
	 ADG5xCXdl77btAUbadCBg0UfE/olZsQCABeaH+9Au/sNzS33BDyJBDD45wVvH/I4Fl5LM
	 R24WyKYWm0nt0iKaLiWzoo+Dmm3rz5aW5mjfKGIDH7vuUETODhqjlyj1pnUi3nFS58A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412722;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ubYnOHL8AdmFkPgzsO+L7NW4V6GA/axMQZk/b8DKfmk=;
	b=crnW0k/M3/lTxQtNRUrCxmJfUI+RDu3IwMondjdhU2P/KlEBzy3DYiUreFcGAOMtiiH4
	 9XrLu6mit/rYgdZBINTlZOv+C4jF979L+x5r3wnYriDA6/EmTFLSJSkJYYporvB66g5D2
	 UtFvzI/l0CJB3Nj7dB6c8XaZGPv0T3dByfj6oo0vJvzm4getrrSWOGL3igdzqsUE2cwZq
	 CUAw2U2alpKSKv7OdhHYvvcLTwkDRf2uwKaGNs9hRDsuWUwZmCPkawp0C3B6gfC26aaMV
	 iO+OwaX4+LfTVhpTZl6O8l0auwYfnJlAXeLOhc/Jch9plyeUpnOV9LjX/MH6FGlfsjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=HvrBGWId;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VkTdGDGO;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=c6Jv6YOw;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F5E606A334;
	Fri,  4 Dec 2026 19:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=HvrBGWId;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VkTdGDGO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=c6Jv6YOw
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9R5s3412040;
	Fri, 4 Dec 2026 11:31:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=ubYnOHL8AdmFkPgzsO+L7NW4V6GA/axMQZk/b8DKfmk=; b=
	HvrBGWIdDHu34VkiCRcY1yNY5vVdggefaPUbx9DxkdPrTjFEuZ8Nyjmctn2vAwZI
	RkJ70L1Wz3A+4oORixmGe6fspA/oISY4JLCrWSgvVWRgrN+buip+D5e1+NKICV/k
	W1lQlbcGjaCUNW7RS3su502eJs6ffkowxbx4usgUotl9zVArq469HyN8c8ItZQpH
	KZYxg5OvVEWKoNBYK+NTM9+FQtAQ8uZbPT7MuzYSr2oz773WwKJnSI5Xge7V3X7C
	YreE48ongW8If8GdYA4SoxcQAmZlpSe230uaq9FsukXT0UNgvXCnv8FmXeuoeECy
	THQrQq5iQTpcxpPMQhdL+w==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9ffyva-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796412703; bh=ubYnOHL8AdmFkPgzsO+L7NW4V6GA/axMQZk/b8DKfmk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=VkTdGDGObpMA2IXuyqN7t7L0/4Bc9KdOCtkzIR3aspfAUDl/TST78D8uueyyX7L4N
	 od/St2TSlHX6CCNOHdao7U6ZLtBokayK2ymNNCI0R15Sr3FofO+1qClpU6yBF1VQ61
	 ysfcJY8HOJiHLJhv6xDi3+kJDzqxht1k60G1IMywFOPBKBx0vpbk0UVPVJ1IfACZ9m
	 k8nWlBtyQih9Xb/1/YO2Bpv4s1kBR1dY3Qkxc6+zsWXy1CPfokqRZekfmguCebZiQj
	 p+SwWxXA6eRnqZRE3jY3w8+eObFeqxg/qQoUxtrmii5DeR/NVIhLSyhj02lxvEf7UP
	 kN49FMmfU05LQ==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id BB42540136;
	Fri,  4 Dec 2026 19:31:42 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 98A6EA00A8;
	Fri,  4 Dec 2026 19:31:41 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=c6Jv6YOw;
	dkim-atps=neutral
Received: from CH4PR07CU001.outbound.protection.outlook.com (mail-ch4pr07cu00107.outbound.protection.outlook.com [40.93.20.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 94CE42205BA;
	Fri,  4 Dec 2026 19:31:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T6ZMU1Gt5GbkfANOdC0y6evJ1SCR9uSupmN7OhIALpGDNEAV+IeDZdBNrZwKNzVlWAOUKBdvR3KEw4DvNohEVHyNlg55fgEiMSgbZqKNcS1J+WOEUrldiF4EmPQbUjwkw8YESNj6fE7xINdrwsgCCVmbGnSdkdzx4GB/ihPDFFaSBhBK4OoiUbETBRCzvZ+K6BXE2aJbcim/1hHDKkvCYVwDWck7vjbBqE13HUt198y7fXd5Oy705TBbfrXPEql0TS2/NxR+S6OKt6C5SxipFT6grSw12gWXZyD7PbEUf1O2/7CwbMtTH5kj92yEQ3amvATCAoDDYjoEX/lO1Tz7Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubYnOHL8AdmFkPgzsO+L7NW4V6GA/axMQZk/b8DKfmk=;
 b=kDX+0FLrhZIZnYvpLKOS/h/fLWWis89eZ6thwUKS16OEL+pALZLvrLH33Lme/f9FuluHBJdsOOhtfU5N1aHZ6aLzbOH/TbXO+Ulg8HlbzWHXWBt4+bD1XJq+4vBzCEHnhI3jJZPzjP4Je3KCQe+kyBE4i7RzwVdt5met/cKqZtDAooKBbq/WsaCnvT+vtkJ+HfFuHHEa4dzs6gh9nxKntu1Zy9C1lwbXINpM4kgFgsXjvLwMXhzoVKJ1FtfRPzx8QwAe1cmhtEhy8J517JFIOdTploEf/plquqUmC7EF2/006TW7ge0eLIW8gz1022Ojys6duK9mDyxnpibUq3l/Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubYnOHL8AdmFkPgzsO+L7NW4V6GA/axMQZk/b8DKfmk=;
 b=c6Jv6YOwJkw12zO8XPn+yfoKjaR7Utw0ioyWOXFE6nsKqi6KOLWlVq9/Q5mQT9UHXiHdefrSG2UQ3AhJQPgAiAYhfRmryUNGovoK3o2luQJoYhWQtqDrZA30v+tBd3fu98ce49IYxQ1mhH2FIXCOLowhvBTPqdgdSQwHX5lvz8Q=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CH2PR12MB4214.namprd12.prod.outlook.com (2603:10b6:610:aa::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:31:33 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:31:33 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "neil.armstrong@linaro.org" <neil.armstrong@linaro.org>,
        "khilman@baylibre.com" <khilman@baylibre.com>,
        "jbrunet@baylibre.com" <jbrunet@baylibre.com>,
        "martin.blumenstingl@googlemail.com" <martin.blumenstingl@googlemail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: meson: g12a: disable vbus on removal
Thread-Topic: [PATCH] usb: dwc3: meson: g12a: disable vbus on removal
Thread-Index: AQHdd/4l5FKgwpTvK0i0z1KifUY3QbdNW+wA
Date: Fri, 4 Dec 2026 19:31:33 +0000
Message-ID: <axMUztJ3qZM2exWG@vbox>
References: <1795076109480-15-f562c8e5@mail.zgclab.edu.cn>
In-Reply-To: <1795076109480-15-f562c8e5@mail.zgclab.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CH2PR12MB4214:EE_
x-ms-office365-filtering-correlation-id: e75bf3a7-8af9-495b-2be6-08df523d347f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|261009221227099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|18002099003|56012099006|10067099003|38070700021|22082099003;
x-microsoft-antispam-message-info:
 TB1huhbJJg3XLwcHPpvn1RsrMCg5wjSEx+i0ucxoA1V7qAhP5i9/Ak+UX7uP7FvAuC0Dn3orR8BrxtInschUyJiIE4WLEUSEWbdIIIcAKXxgKBiyLTbuFcUrSbgw88MYoOoofrZ2d5aQUc8VNM+8NQGxv0S/+5UzMNNFXXXT0QSgxzWh9/4IYkUY7CfHQ0FKVHVAJ89gDzpUfDPBfno/yVDRW2mqqnaplIso5BxFRFr4RdbuFTvY00O6Yi98tWTa3OUW7RvnR5Lnr+TiZjZNs2extq+T/JimB16p2InU103IBFjgtioGmLI7DHMQA7f9MZITKKALpOt1K7xWbogU1NIkfbJ89hqz++3rYyHPjpWPLsJGcJ6fAkIsVe4CA7i6f1wk/kZ6QzJSLYGJN1OqImlDFRuiXkc80sCY1OIPpvz6mwVz46xwu1VRBNqCRjX2qhcg9oPLk52oHvo1Ljm8EW61vyvDZfl9aeY2LQDQNPAsp5Bu8ywiQ5qFI6Rs08p04RdsUL4kcsn8ZmLBp3W7lUvsWpBJvxCBBigDzw1mjp1HtkKhOz98S7IgN8g7XcnX6Aw0cR+d2GdvKsL83+7doKtKr9SX4tOHFSV8QY+J6xrT+GxWoYOMq7DtpZHe4v4xearMfDKkrRQHJJN8B+5+BL/RvjzhC3hdkR3ZTlH9qRTjg2YRfkBXV0dLzT7ks3rcMf+Svk/UwbA84mzQwCDdjS3G9BayufY9QqwFB1Liwbg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009221227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(18002099003)(56012099006)(10067099003)(38070700021)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aXBVYnJlZFNRbVluRGVEc01zQTlxVHBmajFzRnBlTFY5WUpZMUlkREt5YmtE?=
 =?utf-8?B?V1dWYVBXeGR6NXh5R1pzcmd6WVJRSTdRVWRBWHBtRkpRVXdUTmFNSVhhWmFl?=
 =?utf-8?B?aUl3MEJhZDdVUVJLVDBFZW5CUnpxaXRveW9DQmRLS0pwN3VSdmFWZkNyWG9U?=
 =?utf-8?B?am1sOHNnNm5BeWtGazVhUS9sYzVxQ2JoQ2lZVlp0SXBwZkRTYUhuam5KUDhr?=
 =?utf-8?B?MFRZaWQ2QVcyTFRJU3dqS2NtMjBUelpER1pjelVXaDJDbDVyMzErSHJsUy91?=
 =?utf-8?B?TExWaGk2SFBlNUVvWkNqVjgrcnRsN2lBeWNDdFRFY1ZHTUsxQ3VIaFppWjRn?=
 =?utf-8?B?cEM1czNOMUhvbTk0QkN3QWFuU0lWQ09MTlNTTkVTRGwrQlM5VWNtelJpYUdh?=
 =?utf-8?B?MzcxRUdqWUlMMlo3Mk1LZEt3bWRSTzFlcjBoaVFBbHFzc1FtdkExUHFuUlNz?=
 =?utf-8?B?Z3U4NWRUL2o4SmNlZjlSZ0IzMTcyWEpMdTRJcUdIWnE5VDg2SWUwdTFDZkdm?=
 =?utf-8?B?bytuOXFtZ1NNc2ZWNnJjYUR3NitDT3owM0NrRzdCNmtYTXh1MVo4VSs0Tit3?=
 =?utf-8?B?eTN4cTVQQ2JvMzF3bnYwNmlSY1FUWVFZT2ZjMVJZWWdaNzBBczN4aXJFNmNp?=
 =?utf-8?B?b3d6V1JCUlNsUmlNdkd2N0JuWnhpY2pSRUhaUU9BMzYxZEwyeUtKL2ZzV0FX?=
 =?utf-8?B?NURPRlIwSFBBR1NJNXM1SW95Q3grMWd6Y0N0N0dFcDJKVUREUm9iN25EUU5z?=
 =?utf-8?B?QnF6UWFPd0pSN1hqN1BaSTh3SHFHbDd2T3VEZnhvVFpwUnVBS2VETFUzSWNi?=
 =?utf-8?B?WWZCK3NsdzRUaHUrck5sK1Z4cXpOa1VVSk1WZmJPS2VVRG14NjZRNnI0RGVw?=
 =?utf-8?B?T0RUb0VmNE0vM3NDN3ZGallNTXJLVmczaTdpRHlXNDN5Rnp6OW9VRDZKaGtR?=
 =?utf-8?B?NkVGaUp0d0FPaGQ1aktZSTdWMDh4d1Z3WFZXT1dscTdPNmJlNkVuNXBQeHVP?=
 =?utf-8?B?WTFRZEpYNWdQZ0t0RGhOR1ZtakZlamtKSWx6SmJpaGVYcU42bEtqeTR3Z0g5?=
 =?utf-8?B?eHBadWV6b2cyUjMvc00vOEtKaktKVVBHNURWM2E4eTcvQTZETzJHRjRPMnEx?=
 =?utf-8?B?d0dKTG9PbGhnT210alpIU2J6VU5lMWQwclMyeU9kb0hncmZ5d0ZKeHB0Y1Fh?=
 =?utf-8?B?Q0VIWUMrL2N5QmV5NG1hSVRvQ3BJYlZ0Rmkxdjh2N1ZobWltaVJFTVdpc0Qy?=
 =?utf-8?B?Ukd3MXBSMktQMTZnNzNHYWQrV2RRVlVtTkwwNVVmWkZjeGN6MTRnMGpYMUp2?=
 =?utf-8?B?WVk2RDlKRU1SMjNCOUlXMTRtaUxuV3k3eUFlS1FDanMxS1R0NEE4RlkzWFN1?=
 =?utf-8?B?RmxkWlpaendMdnh6Q3AzeXg1dyt4dzRhZWdOZlRTMGxxZy90RWJhZGJ4MHZy?=
 =?utf-8?B?WTBJRURGR2tWSFpZU01xZC9DZStyd0tNUkhXZ0JvdnpaZGszM0pYTFMyZkxR?=
 =?utf-8?B?N1FRWW11czZqczRQRSsxbzFGdzVJUjlodHprcUxJRnBTREZWc1ZYbzZSMm5s?=
 =?utf-8?B?U2p4OWtDckpud2hEeUNjR1cwRWludmtJNjBXRjNEaGpZWHR3U2RSRHdOWDdU?=
 =?utf-8?B?RmZMSUNVbU1HYWtmVTVkVFFaUU1DWnRqcjBiK2xwQ3FUcG9NQUlKT2Y1ODRJ?=
 =?utf-8?B?bk9mc3d5N3V6cW9SdFhFbjRnUTBCblhsMURHRTcyNnQ5ekczUDF3WjRyRWE1?=
 =?utf-8?B?bkNBdU1HdERJb0JHU3pRSHp6NHpwK2N3MUUvOFZ1RHVDMldSRnBoZG4yZUxQ?=
 =?utf-8?B?MzJ0U0dLLzFTb2hwRVZEUUpMeFQ4Y1FheEdLZFYwb0UwMXYxTGhsYW8yU0J5?=
 =?utf-8?B?UDd3dmZkaTUxejlscE83bkVUV21tRk1XNVpoME5UVXJOWHV3QjB0WHRGZ3JT?=
 =?utf-8?B?Z01idmlzbkRlM0JKNVJJZFhiS2VCRjBhckNtempucHRRSk9Gekh6cm00TmZa?=
 =?utf-8?B?VDJLeC82Qi9oVUlVTXFqSFU2aEZjeUVLa2x2ZGFib2IzYUNSbXlxa2dxOVlq?=
 =?utf-8?B?KytBZWljR3AvSHlsMHJkUlM1dExxUVRkWHU3ejJYQkZ0OHpqYXFzb0tSWUhD?=
 =?utf-8?B?enZUV0svbnNveDcweGZhby9vOVJydjIvQlhRT1lod0FidnlJOXpsUjRnVjEw?=
 =?utf-8?B?Zk9vQ0NIQ0dUYnpHZG8zbUEyTE5MaUZSRzYzbkFmWi9HVGE0NDJyV3lYSDlL?=
 =?utf-8?B?WkNSTUNtRk1vOWxTMm1vRWVqNFBnWGtwTjhwZU5nbTd0cWNIV28rUmtBMXYv?=
 =?utf-8?B?aHJNQ1NPbzRVNlRla0RSRnRiRzBtdVlXYm4wL1FTY29mR3ovdjV5dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8824667ED0EFE745A37A722B861135A8@namprd12.prod.outlook.com>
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
	XWttTmLbmBO2r1foiSzLYhwXbGVQV87T1xSoUXNvt4WemvcaUqQ0gSvZuN+Uy4RDdZWowABYFGBeHDfZHvL+uQNVah0Wcn3t0mtb7npiA+ljklRbZufI5yyfGKR5chZjkWTBljL0rLT7kygzEaJ+bxL6+FolvycESdFTGWmwuJM1wNWVtAjAzVnblKAePxq/dScrzOUiDrB+VQ8/ymOzSuODU1m8l/g+DmShf2mblkIFxkxyZtN29ZdAuwTHJtD7CwGESxRhZRpxaaqZHgOtHdGVLaEIlYdGKnJBp5/XTsjJ06e40Y7WfSkIc9fYJkbiMrIFDRn0u+MsxYr6ZlT6eA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YN6dNtZMsX5tIuUq6LXzps6Ba3Puczy+11jcwwRCz4L/FC4NgxCdUdoTeCnDkY6SZtT+bbo8BauZgbkOjBnr20Gmp0Obe7oqXRA0YgDMIXC2OoTnhspyhRbkUYwXzEzAcK6l2VCdicAiRXGKkCe4gQqViVuBNHo9PgmtMvt1QKPZUgpOuXHjGxEg+wUNlR+oLltobWxC/Uv0vH6Tmam22gt3tV0b3g/zUViIJloosBwE8qW2kUC0R5Vwaxf2vQwlGtRZ1Ov/CWVOeC/heGY+KX7XnWRP5VaiVnNnt7rI6pLpkcaqzwY/PWXduM3Ph9hhFh2xyTNMLkTTJUYHumGCvHJxOjjR6al1BULNPTwbebyTAO8ebAeBA2zVIm405/o0YqHhSY8O6NnzdZrvda3iAR09t8RLBp0A+RkBhUL5bQyYmL6oy4BBtnw0beUyOkYSofkhjBiEe5gJuwK3l36UMJxgATDZAPZqhlufDbKcTxyggnluqAauHUVOGX9YR1Ius4seZAN7UbvFelyOFoaVnRnuKzSG+ulO7qxEeprjiFYKDW+tIFU18vuC5QPx2/8H8QqMHwvzuaj2bGxtNiscGKh0Xhre4vTo/RF5/Opw1+VmprfnL+7WXAm3D7aVO2+hyHvEh3HFuqcuUjM0F8fQIQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e75bf3a7-8af9-495b-2be6-08df523d347f
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:31:33.6592
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3pgReRJaJXAl+AcBcq/nlhDhlwAZc7WkmaXh0vCT92N4wmONijooAeaAQ/dAa1HsSnN1ZYPFvxjCXyI12H13Hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4214
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfXyppk+WWZNbQB
 AIgegw/wmB2itr4LMXUUylPoSOr6yOkv59ct+Nk0oafYU69NfU2nc5Le+Kae3pxQx732IVlafFP
 +dym1OEYCik3qWp6engmrOcdEPuzvDkB3PUe50sTtm1KvWHTp8X3xizya56CZbq9iI4v81AASUP
 xLKcBVCuc4CYqzrKFRG7eWrFm5zvubyj0zHp8HzB20i2bQp65ib+6GPMmTVEVBEdQCohx39sJvK
 a3dvG8ZiFbHMnjSe/bNoI5oyHWEAsl+74lEIGRwdG3ILgc/09mbImzq+hYsqZxI8R9GOLgXzGnK
 GVsbMYCgTzokuN4v3TVyLyY3H5JFb8gGD2WY/BhGLIb4+GbbfYJi0G5oJHJRCI8EHHEATKriSjZ
 kAPkkoWIsUtcEXxk7c5jjgibPuttecRj+gKqpplxGlH+Bq712NSODd45c4ktsjY6+YQV8SxC64M
 IZLhhdFGFt/L2UbryFg==
X-Authority-Analysis: v=2.4 cv=ErJHPicA c=1 sm=1 tr=0 ts=6b131520 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=JxOEOvQHHzqpKFMkDHoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Sbl5HbvmqSwmQJTEwkD3lOxtv846SiTu
X-Proofpoint-ORIG-GUID: Sbl5HbvmqSwmQJTEwkD3lOxtv846SiTu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfXzgO60fQxSYDp
 oJ/Woy8HYrtDTYxlRidZAthggEAQSPY1H1az04w1YmX9H78b+x4hnKXftIl60lzMta9muNbNey8
 7Shk+n2K2XxuyUfFG6h5iFvGYPNZwM0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 impostorscore=0 spamscore=0 clxscore=1011 suspectscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040077

T24gVGh1LCBOb3YgMTksIDIwMjYsIFdhbmcgSGFvcmFuIHdyb3RlOg0KPiBkd2MzX21lc29uX2cx
MmFfcHJvYmUoKSBlbmFibGVzIHRoZSB2YnVzIHJlZ3VsYXRvciwgYnV0IHRoZSByZW1vdmUgcGF0
aA0KPiBuZWl0aGVyIGRpc2FibGVzIGl0IG5vciBydW5zIHRoZSBzdXNwZW5kIGNhbGxiYWNrIChw
bV9ydW50aW1lX2Rpc2FibGUgKw0KPiBwbV9ydW50aW1lX3NldF9zdXNwZW5kZWQgc2hvcnQtY2ly
Y3VpdHMgaXQpLCBzbyBWQlVTIHN0YXlzIHBvd2VyZWQgYWZ0ZXINCj4gdGhlIGRyaXZlciBpcyBk
ZXRhY2hlZC4gVGhlIHByb2JlIGVycm9yIHBhdGggYWxyZWFkeSB1bndpbmRzIHRoZSByZWd1bGF0
b3IsDQo+IHNvIHRoaXMgaXMgc2ltcGx5IHRoZSBtaXNzaW5nIHJlbW92ZS1zaWRlIGNvdW50ZXJw
YXJ0OiB0aGUgVVNCIHBvcnQga2VlcHMNCj4gc3VwcGx5aW5nIDVWIHRvIGFuIGF0dGFjaGVkIGRl
dmljZSBldmVuIGFmdGVyIHRoZSBnbHVlIGRyaXZlciBpcyB1bmJvdW5kLg0KPiANCj4gRGlzYWJs
ZSB2YnVzIGluIHRoZSByZW1vdmUgcGF0aCB0byBtYXRjaCBwcm9iZS4NCj4gDQo+IFNpZ25lZC1v
ZmYtYnk6IFdhbmcgSGFvcmFuIDx3YW5naHIyMDI2QG1haWwuemdjbGFiLmVkdS5jbj4NCj4gRml4
ZXM6IGM5OTk5MzM3NmY3MiAoInVzYjogZHdjMzogQWRkIEFtbG9naWMgRzEyQSBEV0MzIGdsdWUi
KQ0KPiAtLS0NCj4gDQoNClBsZWFzZSBhZGRyZXNzIFNhc2hpa28ncyByZXZpZXcuDQoNClRoYW5r
cywNClRoaW5o
