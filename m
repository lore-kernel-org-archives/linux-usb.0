Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797383031;
	b=FSvAMGo+iymJq6cdQodMsenX4PgzfxF5DqxT+KmzdQdhCzsAe5ICqg7pGGgY8xkrEDPj
	 DrTXBDic1knCEfkoLX1DO7QhEAoBP2FP3qkF7LU3l6uYn9TDGP02FELAosFVZZF4haRih
	 A+YWQh+/9QMjE3NDRx0+XRE3xqWY09w/P/Kz8DUyjU4nXvVsQnbpMB1rj3CGO9LJ5mk4m
	 caik95aOKL67n2TWEGAOSx+4V+hgUDWHsgB9U53wRKgeIGPgV+ZswVLlRMRw/Y1j6PEzD
	 2SegKhPXOzg614UT7Owk78kD7pVOhn/WXcrFRcPwTnLgHbOIm51n2xCf4uPDC3yvSwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383031;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ug41bbMNNpoAQASp9a/55U1uklEykK88nzd5QhgTOVY=;
	b=i/xEtBPZPUbI8apWJSWUrkniPZ0KPOPanEEg2Nx3I2KvE4GGoAndu1Rs8JlgMBuKC76y
	 9L+zbAOsUBhbEUei+Tqn+xDBFaoE58tw8Fftrqq08rqQugxkciRB/xOB7Otfvoqyf5MIh
	 gYwg8MBWJGkPvzVj0SvpyjSqvBM6eLA3ipl2ZHA1hBDZM+kh+aEnDKjhqSfBaqozxD/ai
	 z7sv3gh3aNvikROx1Y6e2qTBKZIeoIRbgVZUYTqmtZ/y1g1nFmlre/fzKIlZfTazyi/sR
	 J51zK1LIj2rGov00819sGpdKsujFjUMIVkbarKJ9mCU43+QGccje3Tg2+2Vak5PRP+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Gw4hUdql;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dEL+hQic;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=YS46Jv1t;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0B3606A31D;
	Wed, 16 Dec 2026 01:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Gw4hUdql;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dEL+hQic;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=YS46Jv1t
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG05wrn1404350;
	Tue, 15 Dec 2026 17:03:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=ug41bbMNNpoAQASp9a/55U1uklEykK88nzd5QhgTOVY=; b=
	Gw4hUdqldeV10Kr4PolgL7rkySLEQMZaizMhqSDKHt7h7m9PSiZwBwIo5bu9UKVT
	ABvQLopLpEj6hcCu89E6lUHCF3jWRlYg/BnUQlWrVjlEVBbQ0s1B2qZonTl3tlVS
	j60XDuKma36PXfOVf70MFyEXRihJN6mfNvuQxNlW5PjbKbcKLBom4aGkpiFIwgR8
	XxazodMy7YBliwIFBDrxoAUmyBeAH+3iMSzOBxJR3hXwrZwWearYDwbBAJLXnkpM
	arMxK35tDBfBR3JOGGzdLrQt4QTmLiykSQXBjSxVHc6zJ4Vw3Z+44cbTUDdknvUa
	M6/301JgpJ1k3T5n0PzSew==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jkft1r89h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 17:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797383025; bh=ug41bbMNNpoAQASp9a/55U1uklEykK88nzd5QhgTOVY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=dEL+hQicFRoEtBvIU69isD59CxT+2dda6H0BujRtmw3R5xPFLy35gDmOjawEB5823
	 aOLzEkNetEOAll4nzcRMPk8Y8wUnvUXgvjSkhSbWQbYS19UiX8fwOH+ii+kFb4kR58
	 cn5W+QlXyZXoD7LhyzgrKCriPjHxS6Pn+9KrFRt8tc4hjxexzoQnKtnS9LMerlYwwp
	 d2QSiyRBxJVt6zdYTd4uD5kQyZupAnTS75+bBoRwPVXr0F7JrF84gBZkQ/FDj00aH/
	 7rYYTI3iG5foYeqxYXO/IpGn9yS9cPiPxRMvI/+ISR89SKwyiRAhY4MPE0H+1mYttI
	 +pdfFeE2Xgozw==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 6835440134;
	Wed, 16 Dec 2026 01:03:45 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id DAEB9A0079;
	Wed, 16 Dec 2026 01:03:44 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=YS46Jv1t;
	dkim-atps=neutral
Received: from CO1PR07CU001.outbound.protection.outlook.com (mail-co1pr07cu00102.outbound.protection.outlook.com [40.93.10.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 2BBC1401AC;
	Wed, 16 Dec 2026 01:03:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thkioh26qsFdxQxaAIpal8CJLdsGuU1DwQ83khmYH91reGidbTEQntQyehVuDPKU25HxATEv7POAcukjvM/o4ecKUeDCQvHSG8Znryc4HWxX9UkMhUB4252dhHwWcCGJwUsY7u8Ned4nakOfnOEVDQD411/3+N8dIHTO75UjSS8juJxECkQqLbkBsXZ6neD52dXSa3+PRL8TLS6m8cvSrasRr6nrfIKIe1p5mZU3Mjes1fOi+TM7ep7in734LyvAuSRejYgReX6t9wWmigP7YGmBkxBkwa1WsuBA4+QipaWafuG0zz2jITZ1sKFFFGfVZaWXuv+m8mAdp3CyOYztAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ug41bbMNNpoAQASp9a/55U1uklEykK88nzd5QhgTOVY=;
 b=UNGs9c5c1TI5pRcHB1lgzFuc9NUoZ7RzNEKG6Qnmgm8K3gjKH7EmVq0wBIdpcJw89SZbNt5Vdm3M1Y4YKRjVCxZGjBQFwAfQuUOgYOyZrk3BNOrZnsywKeWpTj+XwUVuWU+iRguTC0s7cBGMG4P5W6xo8IHJBNAlQEBJ9otPBiIQkMTl9tP4WFSSXru/Jq32Jj0n6jF/DiroGS1BO8d1DKECHiWckhb5wMJa2KZCM0kJT6xvYhPbllcS9R1YV4+xZCjG6FqgJktJ3dXHbu8DkK5xCodAytL+1s0wy8NeLNyjjcGt7qezQJiwJKERC9Ew7wWDGbwVPLdqiQOhojGAoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ug41bbMNNpoAQASp9a/55U1uklEykK88nzd5QhgTOVY=;
 b=YS46Jv1tS8Cjc8/a/ONhxhFdNfObSV445Xjjh1LC1430Jaz3M4Mp++zkp92wpZ1cMs+giawet1Obw9GosRW6cfywojG/BosCR/gLvVpQwzUZhz/63MBLLt2hn1JKeeBtVj889MZqndXBlbcdzc3ZiqveiDCFxZrA4iDSpZeuZwI=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by IA3PR12MB024753.namprd12.prod.outlook.com (2603:10b6:208:53f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 01:03:41 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 01:03:40 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "inochiama@gmail.com" <inochiama@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
Subject: Re: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is
 used
Thread-Topic: [PATCH v2] usb: dwc2: Skip HCD PHY setup when a role switch is
 used
Thread-Index: AQHdhhC4ARrvfIwy+0SLQFHVS384u7de5nCA
Date: Wed, 16 Dec 2026 01:03:40 +0000
Message-ID: <ayHiqiWa-ruEQOgZ@vbox>
References: <20261207060320.56248-1-chenyou910331@gmail.com>
In-Reply-To: <20261207060320.56248-1-chenyou910331@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|IA3PR12MB024753:EE_
x-ms-office365-filtering-correlation-id: 8a323bdf-9718-429c-f8e8-08df5b106c77
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|38070700021|22082099003|18002099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 aDr2nTqNBwhq3vMIU5Q/9ZScZyYG09zK92d6khkxtMe3gpr3r0cvt+eXWO+WxG8RtZl2iLpHyLYEUQJkn/5zGUDD1CjovoRlzX/qmmLbRwL7fA3dWogQ0nZ1LWu6jd0ZCHJ/MlvSvFyK1/y6HLNMNwZQIoUhbGL/W1iytaUOBwTDdyITMeHeAequ8/rgCHdOEqe5eriGlJ98pTu8Q3pVYnw0qx0TFmCdY3Ie9SJUpke0Adb2f7AaNWgBIAUKw8zpB7Uw6fioLuxcebCCjcCdU5cOouYAv00SazqSHfc+Tq+G8/2Ax27DMRoD+/ug0Ql15/HRlS2H6GCq3/M6zPPrsxteBQL4IChlbIETenAFl0bLrUwbJCvkHMm71YKl8Mp1/MVWFb9Wtpe7seDTSoWh+BJctkGPQ5WA5SOH1+zuHXrwuaKELIOIstv3CaDUPR1tjXZewf4J7XzW2KTRxks1a3902O5o4tMuSKTC71jw15+rohZ5zmoniVEfZME0wk8BGLCzWY+mAW0pQ4oE+ulhG/h7shbdRoY5h9pewvgITS1kdCb2VKn7tennHLsPK33MgULmxJr1dXR/YZGCnn4MIxzK728+8hXQp0Eea5GWVA5NeX8jwR2HHzuOgYmbtdTOxgNMVHIZYcPj6y3vOd0jusHjClpdTMPBjU0BQTr6XmPdkZl8stIm1y/+BOl1o3You0vU7Ey4SFSM6b5/LZdqYyGQWZKEmKcFub+9teYsD1c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aUd3RHFiUUdMcnFacGlZT291SmQySEFpbGgvWmEyM24rdFBMTjJPSDlRQkR2?=
 =?utf-8?B?ODRGRHFJY2F3NW9MOHlnN2hndGZpOXFZUUhLNFJYM0JuR0VOdENlcE5iTUxC?=
 =?utf-8?B?SVRNYnRMem9qdDVpYUpnUjNlbklFQ2c3Q1BMejJaQ0RWUlNNdzNFK0xXUlEz?=
 =?utf-8?B?dWd0MlEzdTk4S3Q3alB4R1llUGlURlB2QjExYjRiK3R6QUVoYjVrWEtEdW1a?=
 =?utf-8?B?OVpJN0NSUmRyeGRTb0hiVkxWNWNzTnBvUlBCeFdNejFZSjR4eWI5TXBuemdy?=
 =?utf-8?B?Q0NvTFZYSmV3RkVnVEhJWEV6em41ZDdSL2FicGNoSXVzSTNZaXJ6ZWlZWW1z?=
 =?utf-8?B?TE5uK1p3Qm9OWkoxVUg1ellHak53R2xhNmZDZFdZeCtlSkVEbEU3RGVxTEp5?=
 =?utf-8?B?UjB5cE9heE5OckFpeHZwUDJtajJISGZiUG9KVFFYL1RqNVFKdzRMclh0d2RW?=
 =?utf-8?B?bTJMdDBVUGdOZVFoT2dFQmtWNTB2OXlzUFB2K0RCTmZOVFNoVm5rREl6SkM3?=
 =?utf-8?B?dmI0VVo0UDVuUG1WY3gyVXVGRXI1REorSS9QamQ1c0tDZXJ6Qk9mNld2Y3Zw?=
 =?utf-8?B?V3pUQTBjSnRjSm5ESDlzVzZJSjdRUEpCNWNVUnJVK1k4MkdWUndDRmFIbFNB?=
 =?utf-8?B?WW5DSWE3ZnhMTStNazJJc0FLQ3RUUDJDbFFGRGpPa21GU3BWNEhDWi9TOHEx?=
 =?utf-8?B?QkNreis2b1pGYlkzY0xJZEV4bTVpNkRGTWhRT1FyUG4vK2xka1AxWmxJVUJN?=
 =?utf-8?B?YTVXWUI2a2gvamJHRGhJTTNOWnlMWStpWTkrMTlmKytxRUlDWmZkeTYzWjdB?=
 =?utf-8?B?cEJwREZYWW1mRkhCNSt3VUVDNTA0MEIybitFcXBmYis4V2w2QW5MbXFXaHc1?=
 =?utf-8?B?SCthNXc1WW8zYUhheHlKUzlBYm5mTGNybWRKUDZnbjNJem9PWWQ4VElPQTdC?=
 =?utf-8?B?QzlPRDdvL0VxRnRCWW1UQmJabWVpRUlwdklMTmM5eTVSSWk0Ty9qTThCajRE?=
 =?utf-8?B?WTBDMFBEdm5Fbm9rRU5EV2loT3NjZFQ5SW5yZDhJNHZvZXJXb2N1OWNRVGQv?=
 =?utf-8?B?ZXFxb05RU3ZxWkRBOG9WTnlXRG90Zm5iWEl3RWJXbEl4eHRERXV4Zmg0WDR2?=
 =?utf-8?B?aWpBbHoxZGpoejh0N21OODJRUjAzZHI4UGZTcnRxUzVodGUrKzlXaGVXMWdo?=
 =?utf-8?B?QnlqeXNVNGc5NGxIQXRwUk94bW5DanFBZjRzTGVSRkR1dnhDTUtZKzExOG5X?=
 =?utf-8?B?d05GY3F4SGo5MlRqNno4TEd5RnczKzMvTWt0NWZUeHp5THZrNnZnaWN4ZXlv?=
 =?utf-8?B?dUdDV3ZBdG52dDFNdGZON3FhcS9Rek9VSHpYYlZ1eWxsU2V6YjBXZEdLSGdu?=
 =?utf-8?B?QVlORXdVRS8wVWVETkVvWnBScmxNTUR1UEpvOEo0VHNnRzcxNVlTaVB1b0p5?=
 =?utf-8?B?ZWx1b1VXZG1pTW9tVkdYTW4vV3VKUVE2NStSZ1V3K24veGZpV0JaODR6cEpi?=
 =?utf-8?B?aTdGUmxVcy9wUXpHSGdCQjJ4amdjcUx4cUdyems1TmJFYUMzbm1oUTdtV09s?=
 =?utf-8?B?eWRIaGlCZnArbUYzaVpmMW9qaytJYnVFMmU4QjZLT3UvYkN2UVJZc0RmdklJ?=
 =?utf-8?B?WXpUUmtXSjdDbGdPOW4wSWpMK1lxdTZCU1BIZ3BJNFdDSjJqRXBibjk0dHVH?=
 =?utf-8?B?dmM3MVIyR084MU1vSlUzWm5mUUFRcnUyZDNnYzBSdldVMTNlckY2S0RRcEpp?=
 =?utf-8?B?KzRxSkNsc2JBSU9WdElvaGVBSlZNSllSTS9ZVjZrUHE3TWJiQW1peWZCczQ2?=
 =?utf-8?B?bjBaVUVsT1ZWQjI4YTU1d2FrZkdxRlJ6Z2xlcUdKR3NRQWdTK3VhdDRYV0lr?=
 =?utf-8?B?SlZoeGlVTEg5UGRLNk5TamVCeFBuR3lleWFGNnB5aUJ5TE1TTzNrNnEwRjVL?=
 =?utf-8?B?eXNoQ2dUSWJkc3VDVStXWjNrVGlILzlxZEFOdE1Vb2MrWGdqV1lWVm5LQjZX?=
 =?utf-8?B?UlhNUURFVElvdW5SRnREMVlKblpxS1phWmErMWNSb210Yk1RUVVuRFVFQ0NX?=
 =?utf-8?B?ZmZhNDB0UDFEeVM2TC9hY0VpTDl1ZTIrbUpYdXpqRERUd3ZjVDY4c0JHNXRL?=
 =?utf-8?B?VTRmL1h5VmFHZE51OFU0bjFZMFlQNWVrSExVL1RCZWpmR3ZXWFdiWS8rQTd5?=
 =?utf-8?B?YXNVUVMrT2VMNXJuN0NVUDZuTXZobHRLL0oyVjV2NVlpM20zTHZGYnEyTHpE?=
 =?utf-8?B?NGgwSGRrTFdlM0lwbkRVRmJ1djgrM2NMMlhicHBnOEoyOWQ0a0F4WmZCMW9U?=
 =?utf-8?B?NTFUN2FoenhXYnpyUHM0Nkx6NzNCRVRmRVdPMUdXRklRaExGQzVRUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <268ABDA506D933468F4DB9BF7134AFD8@namprd12.prod.outlook.com>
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
	Qvr5ll0RkIUATIXAEusFputvHB88cST43OCzsEO6kMV9CF7ihpDCNXy6nlvujCdFGRzHpxP8k804Dyddvp3iCSQ3HGlTVhKJ91ESMCR4DurjK6zV+TWsG7O5Wc5pCeMh65xu8vxgXQImfIxyDqgWAk7/JcZh4f5ENYfM2PWbwtxP4K++qN9THqDeCjS53xKdNOfvWrKm2Qe5AqIDzSDdU+mj+gsKFcgMOB9MgYomjzPV53f/vWfRlCippX8Z8KquZgW+SellXDsRokRRVqY0yaqsQojVNmYdHofZWgQVZRra7RToD3Mx3+NUw/HUPJMmTWZrKHDlzNEtak432fkl2A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HyXYtU7a2dgRXtUYJKGZYs4WslHDAtYXrEy99KeYHzXIdf/yUtACO+M55/f0KK79mTKL79+M8vkz5PMHc65n/XYONkVLhRppM0/PiyyRv3xMQdhwGA4v7GR8WBpCUYffoifdZJr1GoZj4TCs+iiBIQGEWlDipqpHGBz3JpQa682wkeek9TE7Yy51+63sftWlRuO2Oi1JA15SqFFA9tTI89hdrnT29QM4hlprHCRolE4ijEALsIlQu6FcQRE0+oVf42cyY4TmeoValkZsLaxFIvZSvXk996g2avPLx7iS76viDrADLlOC6yOgoK4CQRNeb2crjoccFYSDn/BJE6PbQUfezZhbl++xaaMrSUWrHydlNE7J1IFy3S09U439FMXEV+tJzaP/kEZNoB+SQBYQ+HEEjuH37P00VBi8sb9OPhPjLfmx0xZ7q4Z8zvuBHEwGty6k0wjv8yU4KN5kjB9GZFS8U/bhBGnX8c88sd1hTAL+ZycmerO9KzjqtdPs11Zg56hX/H0aHn5uSF7BhO5EnoO6Zd0kwqf2A8yl8ItYtVfrrbS4T3ABkKY1vSndunnPZKH+C7BkU0XyZ0Y6tMLpfy3yCjGO66TQveiprPIYFoBOAxQar/q/yFuXAhiwg2j62Crr6hkXkPP0uNCxcodOQw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a323bdf-9718-429c-f8e8-08df5b106c77
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 01:03:40.6932
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +3c5D290CG8U0qM/ci44Uui3KTBJOw8hkw1L/yeuNu4bHN+m4pWbiJuFDyRcCVXxd7kqim+CvpFMG4R+c3ndFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB024753
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMyBTYWx0ZWRfX7CWG/OEQ5jUu
 00PZF3camUT8d/veOiHOcd5CGUg6HtbZlP5cler1vrFZ8tO1bVpLN8lNhdnry0ZMh7qbMIcfL06
 5hSusoZ/GeaBdQF40yL5eqpwkJiUpMa8MI7b9sjtRHneHbrhL2oZFHN0BIRd1cwX7WGbvuGcDIw
 eeMtsrGVjsikXs2cgltNpe2cOnkoqTZ3ZsghEwmp3/wLWro/3IQhrY+AtfzaRdK235M9+1cfEDp
 gR4CLf/uTcBACGSUwwHgodJ1rxoG4UBBNrpivSLwkOLrSk+W9dSvqoJnadB6IGEZzr3iPQ5lFNR
 be15crjjYptbFkRhQseaWyqBmhhlS9mGBSsfoa/U1F+LGQY+7QejD3dcDnAdq/dyp8WNTsrjJcS
 +II936xZoy3rCDZuNuB4oWx3Dy7aZPQTnoZfx5KTWqtjMDOM9jDkrhN07MwHd986mPzWgucP36z
 qGwG+owigq9Os+BlDeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMyBTYWx0ZWRfX6AZbr4ncMSir
 xEDlsmDzmjHKE39UbLC61Jg4S26Qwm12mf8DJhE2aufn/nFgBf7meojSDQjEgJAqwbQ3bgh4+WN
 eWKxQ2ir1vORiPt7pICFWEdMUdAh1/4=
X-Authority-Analysis: v=2.4 cv=d4VgWhjE c=1 sm=1 tr=0 ts=6b21e372 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=CAq4vaKB-_sFmlpV41wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: VhXlHyzIG2wdH0kTUUGjVaavlu08gNJW
X-Proofpoint-GUID: VhXlHyzIG2wdH0kTUUGjVaavlu08gNJW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 spamscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160003

T24gTW9uLCBEZWMgMDcsIDIwMjYsIENoZW4tWXUgWWVoIHdyb3RlOg0KPiBOb3RlczoNCj4gICAg
IFRoaXMgYXBwbGllcyBvbiB0b3Agb2YgSW5vY2hpJ3MgIltQQVRDSCB2MiAwLzNdIHVzYjogZHdj
MjogQWRkIFVTQiBEUkQNCj4gICAgIHN1cHBvcnQgb24gQ1YxODAwIFNlcmllcyBTb0MiIFsxXSwg
d2hpY2ggaXMgbm90IG1lcmdlZCB5ZXQuIEdyZWcsIHBsZWFzZQ0KPiAgICAgZG8gbm90IGFwcGx5
IGl0IGJlZm9yZSB0aGF0IHNlcmllcy4NCj4gICAgIA0KPiAgICAgVGhpbmgsIElub2NoaSBhc2tl
ZCBmb3IgYSBjaGVjayBieSBzb21lb25lIHdobyBrbm93cyBkd2MyIFsyXSwgc2luY2UNCj4gICAg
IHRoaXMgY2hhbmdlcyB3aG8gY29udHJvbHMgdGhlIFBIWS4gV2l0aCB0aGUgZmxhZyBzZXQsIHRo
ZSBIQ0QgY29yZSBubw0KPiAgICAgbG9uZ2VyIGluaXRpYWxpemVzLCBwb3dlcnMsIHN1c3BlbmRz
IG9yIGNhbGlicmF0ZXMgdGhlIFBIWSwgYW5kIGR3YzINCj4gICAgIGFsb25lIGRvZXMgaXQuIERv
IHlvdSBzZWUgYSBjYXNlIHdoZXJlIGR3YzIgZGVwZW5kcyBvbiB0aGUgSENEIGNvcmUgZm9yDQo+
ICAgICB0aGF0Pw0KDQpObywgYnV0IHBsZWFzZSBhZGRyZXNzIFNhc2hpa28ncyByZXZpZXcgKG9u
bHkgc2tpcCBmb3IgVVNCX0RSX01PREVfT1RHKSwNCmFuZCBsZXQncyB3YWl0IGZvciBJbm9jaGkn
cyBzZXJpZXMgdG8gbGFuZCBmaXJzdC4NCg0KVGhhbmtzLA0KVGhpbmg=
