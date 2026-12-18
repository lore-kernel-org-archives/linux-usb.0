Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797635944;
	b=zUpop9vQM8TAq8DlbmW1n8zwwUfj7d0GwvwedU94dK9k06Y+CwrvtSGyFZIBgC+6P86X
	 K9eRFiXzUeSlyLVOp6R/kHfhH1xTJXNiR+vSmZ0bfyQddEbmBFYwaEjG57FCz0TqfLXVj
	 5o4IxE+CH+M5zwK50aZ1YOvJ5udQWSSYfTzh4lRnwlCCqeMobIRbJgQJ+bI6q8OcebAh7
	 4ruQPBZX5rQSN8UT829cJm9ejc9fsQ1rNe5eRVv1mkfzEgUcMAXzJfVQud4ziidIm+8NB
	 CNuVGmWKCNucvhGkJpWIi0T9wlwlOMzbxkQhLXg9lCLulhUhpDfJ6PS06OCZGYEXwIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635944;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WeyBLACvABdcAzwHvC3VekosW+LXbM4VEU6O6f5BuqY=;
	b=iRvQ9jYeIvf7sxwjvPf4u1HC5DMUfMlwmL8UOMVXgpD0621iVmmSQKBHOSDjwDcTO4i0
	 /R6CAo+BNlCVXD0HFYho8EtbPXzhlFUvG34EpTlLSUcYfOSPg0ezY90Vj8sUxCqlWAebO
	 YrVPkmhWNSyPHsKUcTieH5Bhl8O8k10hQk5aIRvWfIRvaO6X6NJbgz8vzZyYeidiufD+3
	 mUWk+F9vab5ksSdywCma0DTNTBFShcUIgYgjeWSWHIHVr1xxN6cw4cd0FEbm+yYaqNbp/
	 LCgFvPFM/JfupyQ+1zyqVh4I4ZEDduqYV1XNDGnVvEamhWBXNx2pqtCq6oYfF1Ha2Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="VxE3/g+Q";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=N6Mfkwxk;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=rN1eNBNm;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52DF606A32D;
	Fri, 18 Dec 2026 23:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=VxE3/g+Q;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=N6Mfkwxk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=rN1eNBNm
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIKApGO1154834;
	Fri, 18 Dec 2026 15:18:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=WeyBLACvABdcAzwHvC3VekosW+LXbM4VEU6O6f5BuqY=; b=
	VxE3/g+Qjo9LGupDD57HE67cQ5h5WzqicA9h6D/FH0ufP3yiOplqqxGc0vCwZy2Z
	XNih40vGbhYsK0+uj5rJ2KdPxSXFCYWa4i/+frICB1DiebbFgzFeSPkOyV6NOAyk
	JnkGVLoHe4dUIN0YpP2EYRswkg5/ntYSqA9FG+srjcssPlMairGxcF+nsYVLLrTb
	3+M52UngohGcziKc92AUTnyeg3p+SPi+NVfNoT4ZpBNo+QAg/5Aw+o5MXapMWSUt
	FFGr/lBAfl+IiatTdJ9dMlOkUNhabxbNlESuk9wQK4eh33S5vTS2QVHsRMHe9H02
	4GI86w54jOV8CHBZfRYcHw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsjqxkj4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 15:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797635933; bh=WeyBLACvABdcAzwHvC3VekosW+LXbM4VEU6O6f5BuqY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=N6MfkwxkAa1UG//qXB7R3OMaSMCwF0UXsLX7M8aOYtSGhqdrugsQ8b3tkA5Zj5oG+
	 ZDFCTJoBY5t+Zamr2+09tbLWF1x52IehZ7Jw34hOMmIeIFtGG00t0+Wc/cxdo0GJsi
	 8fFGntaUu4fQr3tKLJbOkWKIaTGF3bGe+jTZ6XBYHGtzlEXCtf5fofKCnYHE16+gXy
	 jy7rLrdq8DS3XYqfSKza4gVHd5W9X81h5sFjyhQcYOo74JyX+iq8dEtWu1TlMELFsD
	 ZyZ6mkIsyLIgRtHstBicLqR3+nrBmJXJ2BS00seOql4QWaoqXZVQJFQo7XdJQPKwYj
	 35LPzEe2NuhWA==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id B0678401A0;
	Fri, 18 Dec 2026 23:18:52 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4210AA0089;
	Fri, 18 Dec 2026 23:18:52 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=rN1eNBNm;
	dkim-atps=neutral
Received: from BL0PR07CU001.outbound.protection.outlook.com (mail-bl0pr07cu00104.outbound.protection.outlook.com [40.93.4.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 92EC022064E;
	Fri, 18 Dec 2026 23:18:50 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YVB/g1mXALRLR+krdnbpCcjPaEfRiouU1PhL+W2Oil1US3kR/XI4zckC+BKJfFluCzEFya1k/+5y5vb8QKB3nXG0xIum1QHxi5m8jCbpLIaDRW/iYZtudzNxNwnt1k+HCTu8CslKnUHQLwr9IFQwp5n/T2jaLjTRHBhoftQtVFTFvugqpzSa7WjsmEK/6TZ+tQ9yX183FbJhN5TVJhaujm2qIxTuqoBdDmN6I6a8jkemYnwv68gvGkE3sN99tDzHH6qr7WM9xuJxJjH9sqdzYcqI1Li21eZQv8Mm+IcvZYbFE+j1egyyf7WfYNJD4rQxhISTwWE7lqTl9o2DQ1eoJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WeyBLACvABdcAzwHvC3VekosW+LXbM4VEU6O6f5BuqY=;
 b=vzILvYpzCE7Tie2gQS8dSFRB4RjB6xCjrO50WBzhikx7kJa4EUPIg6iKbNQAYjeZKfyUozpY16+jrzA4JbOLOaVIfG72K1CPDdjY2z7yS7JKYGBL0PtClevhBurIHTSlYLj+bhIHdOpE1gq8pDV+np7TJBlItbI+0HHBDiQktsgkJvkPB/G3TPMKUhTLDHPvhEIjMREdkk7GkujFMrXuutVb7x4iSntWVWCM4mPhEc0hCDpYqPKH6ef5NLxv/kSYpQZGtlejdw2/z8kyvaa52eu44eXae8sgFdz9vA92FBVzBHjT1X6klznDwxEuFpsPYKMUsqSwC1Z9u5ywFcjdMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WeyBLACvABdcAzwHvC3VekosW+LXbM4VEU6O6f5BuqY=;
 b=rN1eNBNmAsQPw/5tc3u2ocu8UfQ/NeAiypxb0YbSJEE+6Sv+9hFFOvFeaHeYuIdQPO38ZIgQSUaSfO2/YB+BNOEp3P2bbMLurjIhgNuM5RdQ+Eo/ddFSbeBdqFW6po61frO6ACikwhwb2Dtj+4hSQudkZaYKVTmlbegKaW2ps1E=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SJ0PR12MB8091.namprd12.prod.outlook.com (2603:10b6:a03:4d5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 23:18:44 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 23:18:44 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: "sariorkunemin@gmail.com" <sariorkunemin@gmail.com>
CC: Minas Harutyunyan <hminas@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Haofeng Li <lihaofeng@kylinos.cn>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc2: don't drain one word too many from the RX FIFO
Thread-Topic: [PATCH] usb: dwc2: don't drain one word too many from the RX
 FIFO
Thread-Index: AQHdhw0gxQrmVlNHa0+1MZ2UmImwm7djfiSA
Date: Fri, 18 Dec 2026 23:18:44 +0000
Message-ID: <ayW_OsKQdtRy4ixX@vbox>
References: <20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com>
In-Reply-To: <20261208-dwc2-rx-drain-v1-1-8ad7a9051cd6@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SJ0PR12MB8091:EE_
x-ms-office365-filtering-correlation-id: b03ad5ac-ac46-40ed-e0a8-08df5d5d42f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 d1ljR0Ca/XlK23wGUgzb1eRD20hd6f5wpcuJpcQ9DPkbyC6pB2TBsOG14i5Upm143DsPexovGEVJq3qQKoRQ2x5f6PFhQlYr1XOJJ+zSz/vskLcW+p3WVWHBTST4aaYBL8Rmio/MBl1kjewpggrFt4McpLJM3aW1ZbBXFHQL2aLVwkD4/YwWfDIEnIGsYPc69osriTMhrLNLCPfJm6tz1AWy32m0NyXXCtcMui3PODe7h8w49Sh1/Na4lxl08uSrrsDw+iB2XiDcKKRWkuQBi8b21v+ghr2WetdVF4gwP7j04qYNMPR4nk2msWWOXQl3ZTNS8iN0wrY4zIy7BWR7oft9rm0aX5+GHFtszNZxj9CpEiKg73CCXMjzTGtcKbw7j0RhzZpLyhk6IqN5TwEOGryGfbPNdYIAPOkM6HPcxIVHm1+rPNpeFKwfJ1SsoZToVwrN1B1JYFJff+VwzKUAVaM+/t4hpwYID752jHvhaTjTd/LfaiGqExb8QnDqWgnedv925+p7NX2xNoHpUFOYX+ZCvvAfWjLnTDHw2tUeYzgxFNzDCa3RLC/8fjSmiLrZY8CJ2IIIsjCNXC7phUsrqA9iiJerPPQixq9ZvNPrBZW2FJ10f22CTTQHtBGJtjyZpcf4x21TFrqk3PPEIW6KSL0S8Tv/1em0x+lK0OyXVpURCVCde2IYzZT4gllZhw2c/jQpML3DF/2mamCFP7/acrVvpusEkDLuS0ydesfZFJw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bXNENFVHM2l5MVJQVStlb3BWbmlHa0JUc2VYZXQxcHNpOEJCa0lNSXN6SFYr?=
 =?utf-8?B?WVZmWHhKN0lCYStKQnFYMkxpbmZyLzRNb0w2NXh3RndCejQ3cVh6N21BWGZq?=
 =?utf-8?B?aktPNCs4Vnk1cDVGaGlYRzVhbUsrbE5sb1lYb3E3K0t0MWlXQm02S25GNmJt?=
 =?utf-8?B?cE9zU3pSUkpLR1JJbThFSlZzT2NMMithMEt3eENuUWRyVTFBc3Z5SFFTVDIy?=
 =?utf-8?B?eEliNHdXNjFPM1VTN1NFZmVtVlpZRmZnR0gyZ0wrTUF3SGJqWDkvTkgyMGZ5?=
 =?utf-8?B?N3hIdFN4by9SQVovT1hqNUlhM080bk42OWRHY3NyNTlkM3UzZWI3TEtrd2Ro?=
 =?utf-8?B?cXZhNG9ZaVN0bGJGM3I3SU5WL1hsK0hHNGNmdDJwaEdZN1ZkZloxMzYwL083?=
 =?utf-8?B?SmpkWVlKUnZzakNkZkVGN3QyT0ZzU0ZCRXdLamQ0WDBLODJZMElRRkJmZ2l0?=
 =?utf-8?B?WFFnYUJxdGpzbmkzYk1wVTl1ZzJRWUVCOTZtb3IzcXVVejlVd2RSeVhPYkJa?=
 =?utf-8?B?WUs2SGxIQStFRE1GRFJOOUZMajRCVFZGTm9yUElQZTdNYVJ6WCtKbmc5L1Qv?=
 =?utf-8?B?dXI5MHFJRXhJb2R4RjRpRExGb0NzRW15UDFDWFI5ZGRzNFJraVV0SFRtVVZs?=
 =?utf-8?B?cWQ5REdaTlE5QjdQbzFORzMxR2QydDFkWEs4ak9TeVpGMVc4ejRHS1RJa1Zi?=
 =?utf-8?B?ZDFENkg3NjRzT0d6N05ja3lWM2R6aWFPZTFWSlhTa0JYUkFkTkY5SnhjeHJZ?=
 =?utf-8?B?bVVqaDNsM0U0aWtmaXhTd3pOVlpGWHRLWTlEVHZmelFHeU01YmFDam1yYWt5?=
 =?utf-8?B?TUxOa2cydXl1N2lZeVEwVWw0RXYvZTdNVzBNQS9yenEzVkU2RVhGQThFTUkr?=
 =?utf-8?B?TFg1YmQvM2JZQ0NXZ2QyRm9mVTAxMGdQKzMwZW5mZ1pwcUtCeFZJTkIwNytX?=
 =?utf-8?B?dnB0SUlLQ0V2Wlh4Zm5LcjlCaUdEem9nQnN4Sms0QlBBN3lDbUpvaGF5YUlm?=
 =?utf-8?B?OGd5aCtUTGMvNjRKL1FINE9OTmVGTXRPUW1CdGZjSFJnMC8rRGgzclcwTWdH?=
 =?utf-8?B?TU1yMk4wUFRlQ2VsdkE3NkRMZm9YQlp5aUc1dWRBd2Vmb24rV3owcXFFYWJK?=
 =?utf-8?B?RWVWK1VaVmtYUjlsTlZ5MkFPQ3dwODFRVUlUZlZDMUtBTk40V1RLZDFBRGV2?=
 =?utf-8?B?N3lZWGNVUHd6eXdwMEVrdTlvcFhVTnBRdFZMOHVxbnh4dHMwL3plVy9Rd2JX?=
 =?utf-8?B?TkdTU1lpWG1SSFVBOTM0bjFGbkRGNDFXZmhPME50cUNiSlRwS1ZqcDJZN1pM?=
 =?utf-8?B?L0JmKzdtNWZDN0o2OVZlTVZYWUo1VUpOeTIwMklzWjh2TUNVTVJXQkQyWWRV?=
 =?utf-8?B?akVhR3BQY1hyVlJSN002V21ZZkd1OWNaeE5RdW54a3BiRzR4Q0xPekxyNjZt?=
 =?utf-8?B?NGhJU1ViaC9PRUMvYmozQlZYQ1pKQmJPMlVQUkcvQ0RBMkJ1UzlBWHpqVVFl?=
 =?utf-8?B?MjE5Zzh6a1c2bTZPUVRKb3YwZFdkTGhwOUNuRktQd3BiR3RhMWtoS0VNQ1kr?=
 =?utf-8?B?YmJ4R0pjSHk5QmNLVXdwL1B6UFE1NU4vbWtoS29jWGZpZWNpNTdVRzR2dEN2?=
 =?utf-8?B?eng5aHliSzVkbFZtZEV6SmxLbVhWdWkvbnF1M1IzbXVkQzIwQ2orOThNUCtI?=
 =?utf-8?B?MEljd2VBNFAvbjNjMmpYZncrNm9Mb2JlRUU2Q1kvL3ExNG5Wa29IVlcyekRz?=
 =?utf-8?B?Z1ZLWDBLbEwyMnBHTnZrNEdLeUMxdTFuK2tKMWlrQldHQjhFUEFpYjcvTUlZ?=
 =?utf-8?B?cldDdGtHNWxDY1lkMjdBZ1VRWG4yZHcyTURRaS9xVkpVRk5qeTMyTjVXNGw5?=
 =?utf-8?B?QVJOSzN3U2ovY1FEYVFBRlpUU21CMWdGUmlTWkZIS3k4TmYyNjNOQS9Tbjht?=
 =?utf-8?B?QW9qYVM5ditUNitCYXRZd3RQVlArRnNGRWZzZlhNbHpad3ZLYUNOanMyN0Vk?=
 =?utf-8?B?TEZrZ1gyM2ZTbGUwYnFiNXlTTWRqSzZlNS9aRjdSdjBOdDBlYkJLREhwcWQx?=
 =?utf-8?B?bHpuSFovcFd2TlJTblZrcWdyVmJWOGZORXNoSmZsQjVRU2k5WHFudmZHQldK?=
 =?utf-8?B?djNMa2pFRXc0T0Q3eHQrSXhrSEE0NDU1eWxGeG40dVpjQUtTWkVIWFNRRnB6?=
 =?utf-8?B?K3YyaUNxVEYyTCs4dW9IditoblBYelQ0SFh6bDRJZnBReFZtVENzaTUrNko2?=
 =?utf-8?B?QzliR3JNV1hRTkhPVnQrM1cvZGVEU01SQkMxY0tPUjQveXpvWDRTdmJuNTJt?=
 =?utf-8?B?NHZ4YktvdUV5d1VDNk5wTWtUd2NDNGdLSEZmdmVTeEVIZzVtZmJtUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0B1A78D0BEC6D24C9D94F5BBDECD42FD@namprd12.prod.outlook.com>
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
	kXRII/Jd95fa1AIeBf5U1i87mBHLo0OysgdtdHIXqBHDVvYb8YC4OawLvckYJEjRB2ol31ES3O/0x/WW+/TYrNmn8VLQLl6TWImvRI38OdmF7p8ZQT2e0S8v3QDi9bFd/gcsl4PjpQh4VXfxlsxFDTjbG7wMxrNnT5XgJZN5eUE+CD0tUde+855NFd2tM6rOb5zYO73IUg6f5hJQG5u9jnjoQkbpErgTwrrqEsrfYUSZ5AiMtIkvRtZE+xtQUh+2vn38X0g+3mnksOZuye4koZtAFWuuLrGH4hrUwonlXRF/wuZDpuCgFkCB7krP7ST0wtyIP3E2xUu3StS8xkoc3A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	z3dSzJMczm7DeSszfKthyJikX2pb6rgajJSLgJ/7sawbvRPDPYy/TVffB5m4lG+zewyL/Flqk5576+AMDD39q/Ihi2G9ZN3eZv264OPmrTAvdjSbN92ZbOs2QlxBh0TfyCLubEn95yxcypTqSTZucwT5TUSBMw+Iuhr9eVo2TMrIdhBmOs6AsorLPNxmtXOpUCJ8Wh3GaneeAnlG8kxt3R5+eUmN6hxKvJlV7VHiO2ZAmxVBi1HY8bFnU2Gn/mFWq8btOxpfS7FSKLmcDwe4kDmOMrmeRrPMGk0EeiWljMLUHQbW/q+rgIc/bHGKVcUmwvtO2hum7qOIR9u1lDNHQv36uRPV8WTjDe8u2JMphC1Yelr5nX77vcWU5+zcjKen6MicUTfKE2sekUE2UJHHL8XpP+yq8yTcwcRrb7Kkii6JCWulbsc/D7Z+ucaIFGKnbZ/dOwHKeADsyCWAHYf2juLWeFD+R5ZUSpvWk59+VdlVR4awhJcuFhSO+gaN+4IdCdM/2ZhCAhZIEXHJAWp0UlikTXatdwwiOyUAdH7FQzB02YVdpWyqqHM3UcU7dDF0yT2aBIVABcy8KJTqyHSE8f0zup4Unu5S2cACJ0MISWsOvnQuPKmxW5gXQ3hdKD9xKKpn2Jxci6QR1Z75e3/VHA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b03ad5ac-ac46-40ed-e0a8-08df5d5d42f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:18:44.6895
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OT9SHPnmCHgz0CA2dtqyjvG+Pvu7ZNmuYg0LJPVTwOyi/y4hSQ4sRsd/h1cAabH/McgEYaG5Jm04YOQGn/B2Lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8091
X-Proofpoint-ORIG-GUID: XJg-FlvFx0gyIpSYv11JHnIx0qNet0tt
X-Proofpoint-GUID: XJg-FlvFx0gyIpSYv11JHnIx0qNet0tt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyZE+L5m8cyR/
 aWgqkdT3QG47yqA+myrWRIGLFWs8tdsYX7yWPfjwOGgY3NuRu+MkSgOhO7EbfMTehDEUKZGP4Rs
 JQgQDBwQExjmNnVWU/HUyY6AlBkM8R8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6pShxHsSC2xp
 AXMsAvR+/FwmnoG/xw+Vqaw9CdaW69jDtxBpQLppzpt38spb0AXtAGDI+//mn5CeSbiaLZMQAoQ
 sdo/ULueoSVxI83+RNfbIGauJ1nGs7BoJ/dy9ITE3igSWZCFJdi21JQeUozejvkmfrtRrmZLY6w
 pdboGKzGZy8wNPDmc7mkLOWFuMpzmA6oLDBBKFA2AMP+tjH190KkX65YM9FlxeqoacBjLlqwM9p
 jaB7XuGcWcG7QbPlMie82/HRppH3CShniZEncpOQ+Y5+eA20rJGrjC21ayMunZqg3m1pgkWWMky
 RBQUBAvXrbqW8isAw/mh4tiB9DTAKyQbCfRTy2n7RsP7PK/A/k8idKAkWaMB/WNVUMS5bQ4ZzYb
 T8fBp7DTZEHGfyuO+1m4WYHlHUzUkuZGM6g29LOqri20T40fh7F/o8WzxJbA2ZMk79dCw4osTek
 cI2iaTdDlVCWnrxEJFg==
X-Authority-Analysis: v=2.4 cv=XIOl2ghE c=1 sm=1 tr=0 ts=6b25bf5e cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=lp4-9GjWFr0mREL6:21 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22
 a=-4-sGo8i1FcW4KD7_GeR:22 a=pGLkceISAAAA:8 a=jIQo8A4GAAAA:8
 a=gCW7mXhtulZbHn0fkvAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1011 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180092

T24gVHVlLCBEZWMgMDgsIDIwMjYsIE9ya3VuIEVtaW4gU2FyxLEgdmlhIEI0IFJlbGF5IHdyb3Rl
Og0KPiBGcm9tOiBPcmt1biBFbWluIFNhcsSxIDxzYXJpb3JrdW5lbWluQGdtYWlsLmNvbT4NCj4g
DQo+IFdoZW4gYW4gT1VUIHBhY2tldCBpcyBsYXJnZXIgdGhhbiB0aGUgc3BhY2UgbGVmdCBpbiB0
aGUgcmVxdWVzdCwNCj4gZHdjMl9oc290Z19yeF9kYXRhKCkgcmVhZHMgRElWX1JPVU5EX1VQKG1h
eF9yZXEsIDQpIHdvcmRzIGludG8gdGhlDQo+IHJlcXVlc3QgYW5kIHRoZW4gZHJhaW5zIERJVl9S
T1VORF9VUChzaXplIC0gbWF4X3JlcSwgNCkgbW9yZSB3b3Jkcy4NCj4gSWYgbWF4X3JlcSBpcyBu
b3QgYSBtdWx0aXBsZSBvZiA0LCB0aGUgd29yZCBob2xkaW5nIHRoZSBsYXN0IGJ5dGVzIG9mDQo+
IHRoZSByZXF1ZXN0IGFsc28gaG9sZHMgdGhlIGZpcnN0IGRyb3BwZWQgYnl0ZXMsIHNvIHRoZSB0
b3RhbCBpcyBvbmUNCj4gd29yZCBtb3JlIHRoYW4gdGhlIHBhY2tldCBob2xkcy4gRm9yIGV4YW1w
bGUsIGEgNjQtYnl0ZSBwYWNrZXQgd2l0aCBvbmUNCj4gYnl0ZSBvZiByZXF1ZXN0IHNwYWNlIGxl
ZnQgcmVhZHMgMSArIDE2ID0gMTcgd29yZHMgZnJvbSBhIDE2LXdvcmQNCj4gcGFja2V0LiBUaGUg
ZXh0cmEgcmVhZCB0YWtlcyBhIHdvcmQgZnJvbSB0aGUgbmV4dCBwYWNrZXQsIGFuZCBsYXRlcg0K
PiBwYWNrZXRzIG9uIHRoYXQgZW5kcG9pbnQgc3RheSBvdXQgb2Ygc3RlcCB3aXRoIHRoZWlyIEdS
WFNUUyBlbnRyaWVzLg0KPiANCj4gRHJhaW4gb25seSB0aGUgd29yZHMgb2YgdGhlIHBhY2tldCB0
aGF0IGhhdmUgbm90IGJlZW4gcmVhZCB5ZXQuDQo+IA0KPiBGb3VuZCB3aXRoIEFJLWFzc2lzdGVk
IGNvZGUgcmV2aWV3IChDbGF1ZGUgQ29kZSkuDQo+IA0KPiBGaXhlczogNDQ5NjllOWE0NmZmICgi
dXNiOiBkd2MyOiB0cnVuY2F0ZSBQSU8gUlggRklGTyByZWFkcyB0byB0aGUgcmVxdWVzdCdzIHJl
bWFpbmluZyBzcGFjZSIpDQo+IFNpZ25lZC1vZmYtYnk6IE9ya3VuIEVtaW4gU2FyxLEgPHNhcmlv
cmt1bmVtaW5AZ21haWwuY29tPg0KPiAtLS0NCj4gTm8gcmVwcm9kdWNlciB3YXMgcnVuIGFuZCB0
aGUgZml4IGlzIG5vdCBydW50aW1lLXRlc3RlZC4gQnVpbGQtdGVzdGVkDQo+IHdpdGggTExWTT0x
IFc9MSBhbmQgVVNCX0RXQzI9bSwgVVNCX0RXQzJfUEVSSVBIRVJBTD15Lg0KPiAtLS0NCj4gIGRy
aXZlcnMvdXNiL2R3YzIvZ2FkZ2V0LmMgfCAyICstDQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9k
d2MyL2dhZGdldC5jIGIvZHJpdmVycy91c2IvZHdjMi9nYWRnZXQuYw0KPiBpbmRleCA2YzhhOWYw
NWZmLi5jYjNiYzkyMGE4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3VzYi9kd2MyL2dhZGdldC5j
DQo+ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzIvZ2FkZ2V0LmMNCj4gQEAgLTIzMzQsNyArMjMzNCw3
IEBAIHN0YXRpYyB2b2lkIGR3YzJfaHNvdGdfcnhfZGF0YShzdHJ1Y3QgZHdjMl9oc290ZyAqaHNv
dGcsIGludCBlcF9pZHgsIGludCBzaXplKQ0KPiAgCQkgKi8NCj4gIAkJZGV2X2RiZyhoc290Zy0+
ZGV2LCAiJXM6IHBhY2tldCAlZCA+IHJlcXVlc3Qgc3BhY2UgJWQsIGRyb3BwaW5nICVkXG4iLA0K
PiAgCQkJX19mdW5jX18sIHRvX3JlYWQsIG1heF9yZXEsIHRvX3JlYWQgLSBtYXhfcmVxKTsNCj4g
LQkJZHJhaW4gPSBESVZfUk9VTkRfVVAodG9fcmVhZCAtIG1heF9yZXEsIDQpOw0KPiArCQlkcmFp
biA9IERJVl9ST1VORF9VUCh0b19yZWFkLCA0KSAtIERJVl9ST1VORF9VUChtYXhfcmVxLCA0KTsN
Cj4gIAkJdG9fcmVhZCA9IG1heF9yZXE7DQo+ICAJfQ0KPiAgDQo+IA0KPiAtLS0NCj4gYmFzZS1j
b21taXQ6IDY2MjhlN2Q0YzZiMjVjOGQxOGYxMzQ1ZTNhMjBkMjE4MjlhYWU3ZTQNCj4gY2hhbmdl
LWlkOiAyMDI2MTIwOC1kd2MyLXJ4LWRyYWluLWUwNDQ3ZjczYWQzNw0KPiANCj4gQmVzdCByZWdh
cmRzLA0KPiAtLSAgDQo+IE9ya3VuIEVtaW4gU2FyxLEgPHNhcmlvcmt1bmVtaW5AZ21haWwuY29t
Pg0KPiANCj4gDQo+IA0KDQpBY2tlZC1ieTogVGhpbmggTmd1eWVuIDxUaGluaC5OZ3V5ZW5Ac3lu
b3BzeXMuY29tPg0KDQpUaGFua3MsDQpUaGluaA==
