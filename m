Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797377834;
	b=S82oyO0pLqZpMjRE/ay9RZQtVcZ6JOEsPX0mjnivxrR4KyxY5JUV0+s+kCAgGl4J5XWg
	 tF+v9IFm89WmFXZCkykg3T2i4+Nn7kWwQzMBXhMTB6aJ7/THb34/l0FGWtlCc+2c35r/u
	 88bjPpSUhe9IcExmlMZM/bezoYOCjym2dvd//gQO3qYmUHi748Me6ZqOLm67DHGoPTh80
	 wHdiDgae0LT82ynUTxl7ubpPOswwYwE6M3j4czW06ijodhQrJ/+JiMgtloOkk/lww+4Du
	 NzRmm82TCd1Rd/h8K3BnOlCth2THVXkA53c5h203BYyLNSjbE1FR1ndTVGq18Kq55uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377834;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YHR4mTjwOk4Nb1rzFZeVdlKYBKM5/c4ROzhowqD6sS0=;
	b=iDoCt5UyTBVsk5KSW2IwgJ8dvq59E7ouCnmcHKFaRKv5PFQeJDVypapSN/5sbt5wX3Uo
	 LD0jCM4cuJMXgMFNcRpukpgBGIg2QF7pIiidGdNn+RDu0PgxvO0X/RiE6XWEJrfpQZVaU
	 VIxMzv14cWNQC3UGoKs1ocoQO0HmFOLNd12RUzpx6I3NXiemG2hL7nKvw92BcLBDxVOC0
	 KB3v5RG7iLAEKzfthQ5XAXJAoH9yfrT1JLim4GFHjQAQxP8Iy0vgsyyDRSAmYINwsWQuZ
	 HKkPx/51BCQM+dFS8PrXbQNmjKf2wvo4OaspdnLBVOKo372KZyApy/AKZ0S3qAjiurw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=QN3wtwaR;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RS1TXI47;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=hMszwa47;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158F4606A31D;
	Tue, 15 Dec 2026 23:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=QN3wtwaR;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RS1TXI47;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=hMszwa47
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFNPHSo058489;
	Tue, 15 Dec 2026 15:37:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=YHR4mTjwOk4Nb1rzFZeVdlKYBKM5/c4ROzhowqD6sS0=; b=
	QN3wtwaRQcxCcKgxgoiClK/2YfVzEQyZYuuQUMu479pyrduyzjMj+Ua5X5pHCcyQ
	cPsvQgNu2aaUzF9EE2FrAaCOtbRp8JDuit3JUl6V2C0+1wJe3PKsGk/9uIem+ynP
	yviOmfoc6tS0OhDdx11xR2g+PkEsb4zsIYryWY0iwjs5ZGVKmFQSLWwtZGLe3YYc
	y9obDdq8K3MCUIMtTteciRYlo6jxT6Gph287EL5YYOp4V85WHp6QG5YtvXBqUbXG
	Wg8lPsTQvBlLWPyG9+rNZEY15Pa+csDSJSIRB1detk6cfBQjOZ2jNYqCo0ddJgIX
	ULhtvgCvMT0ma0AoA2hAkg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jkf7301pg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797377822; bh=YHR4mTjwOk4Nb1rzFZeVdlKYBKM5/c4ROzhowqD6sS0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=RS1TXI477rTAnNPoy6WAXs6FoQ+y+rCy+ldecJfjNbYM/Xea6jwog0f+b2zM74nno
	 YSLh1m+uDjDLKm5szmtJGFFtZzozMrZnGJachAQAbJ3an9mkSUY87uc+nShfqTAV3C
	 E5F1HAFJv0JzaYOenR/H6qWnhZhfvmgE9KkbNI1StyChHkcgneMt5JJJkJEQmAC2cC
	 iKAkj/ODSjw9ViH6UhuVzc+0b4yJD2hHlRVjCWvztNXUfBiX+csiab+D6S0VXQB9d6
	 +SIk7k8tjtwIsqBhwofLlvScs0qjY25RfWxsvx97i0hIylY4B2n9tMJkXFSdeZ69Tt
	 4zWvYw3BB0NWA==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 16C2240561;
	Tue, 15 Dec 2026 23:37:00 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 759AEA0802;
	Tue, 15 Dec 2026 23:36:55 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=hMszwa47;
	dkim-atps=neutral
Received: from CO1PR08CU001.outbound.protection.outlook.com (mail-co1pr08cu00106.outbound.protection.outlook.com [40.93.10.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 55261401AC;
	Tue, 15 Dec 2026 23:36:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CWkuGyXpY4QQb6cJIkFNOpVvUwl5OoCEMnrPmpDWfuDVNF2WencRI89vQzmBkpfIvDVSsLW0WcDlNOdgHfaSOcw+dCp9fhSxdinKiRm5+GJ+y6hCmPMYF6imcAGRuYkd8CPykbzRAvJVsTPMYkNFlI4wI6REuWYx5w7aYATaeld22hG5rCeqLek5U3kN7EW08WzFZTavDrHO5C8qR0dHaIoxvkkJEtUVzVoEcvzZXK9xQveL6nOfgF8Uf9uHGl80ckeTLNiR3be46QYRITcJ6XBjf3wWQP+nTbmLonDudt5ABjvhtgfdq1eGcPZd6voBktCfnFJlW6X9kMB7M6B4cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YHR4mTjwOk4Nb1rzFZeVdlKYBKM5/c4ROzhowqD6sS0=;
 b=xqmyWGGcKHjvnKwaj3S974jwc2jhfupiiruVh823OtcnX2lhYddzpdrKjOnUzu4FOm+d7We6IHdSLA2VVJrVLmVZyBJc0UptFsUwEEgrLbM0NQUppcm07Td1xTozrD4UB47EyyaRY0f+3XwNNH0r98nlBHeIZfrkfqyYFpkqL0dREfvrS09Mx5TPs3l5su2ALR1NUN1tRsTEEnp68EUfOcRc78U84NrSO1DXdV56fBTJXP2RzFmOIdK4WUpfYkm/AbBu3qg/+5d6JgITgb4CYD+QvXeKxM/ai1ygXImH0fGZIzbkTsThSVLEI5yRWbXbZEAwi48LgLXzexr6+UHutQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YHR4mTjwOk4Nb1rzFZeVdlKYBKM5/c4ROzhowqD6sS0=;
 b=hMszwa473M+s0I7TjZJN6R3SbXey+1EueAcG2FOMRh/hwWOqvWX8YzSxUfkAuYx9I/VXLqv/8jtvP34Av5vVVvYha1cFfl3vZPLhIM7+qCbPy7+l/ozUMejrAKCIg73DivHSEdoTZDJMKRLApTXQf4JCw8qGxcxP7rAQ6yJCbWg=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CY5PR12MB6106.namprd12.prod.outlook.com (2603:10b6:930:29::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 23:36:46 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 23:36:44 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "robh@kernel.org" <robh@kernel.org>,
        "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
        "conor+dt@kernel.org" <conor+dt@kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one HS
 data bus
Thread-Topic: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one HS
 data bus
Thread-Index: AQHdgGnQEvA+1LbzyU6IrAVgp4MTRrde2XMA
Date: Tue, 15 Dec 2026 23:36:44 +0000
Message-ID: <ayHJ_BFwMt5vPJWV@vbox>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CY5PR12MB6106:EE_
x-ms-office365-filtering-correlation-id: 13c7dc90-427f-4400-0696-08df5b04478a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 dt/g1FrRtKNED5KVRUsFroCC7MMDKcuvU+QQ3Y7oYei9W4tPum8tRYZ7Lm1d5NvaQFE5msKUUF32dzblZA3xUvWgeHB+CB0kQ2JMtGvskqxeGtSI5UPtmxofs9QEpccm6AJwUVVqthjfm0sqAoERhG4z/JQ9jjrj1xcR9AtAqAst89nFxuRrm02vkKgBbOKoiuxrIkmSWIi8ecYX0ukVd0JdDT7kGskIJ30li8jkIvRKvrRFm5KDMp5o7k6IjLmNXijeGy6OvSsr2IcBKz6HiEiS2q99HblFvPdOFL0Qvrx0UUwMW5Yha/6JUniCZe09iRsx+RtC2Z9YwLTXiMWMnnvnGadJlXjSZEc8ZMXdddJj7AK2yjlo9fD4fTrJITlfMla75mIW6KFND4RzJ//VLAJvOLe7KAVpGtZ8C6wB4tIa0v7gA3rZUzwMD7OMpVZ5GbmMw2FBqaHdhwTPl3U14Ht7X/pXVAClWfvNxBhwXt9HekBf1O9LxcECX6SKWkGneKi1DYmfb9PLvlDZXl9rkdqHAaNo66Xhxxwavo7mS9VDjNjUTWQovvQw3DWaq4/Jk6unktHMivYI4z62rUpYVIULSqYo57ubLleB0HaZtojV6SojBMggaIW96Z9mOaOdgXjyFISyR6md/3iZQnXd0tVYAapPAVLfYA1Evvf+9PGnl1rMTi+O06M/wTFNHX41e2oe4xEn4NNt+BewN2mlXW/mp0R9scvTrQwJiQF2Mms=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cE1oNWN1eWgvZ1lRQjlzM2FuSWFnZENhaHU1SE9vWTBrblloOVlRVEpUeHha?=
 =?utf-8?B?WXFxRGkzN2lldG1PemY1SmJXZkhJMHdIU0hiZ0tYeGl6eTA3MUVPbkVJY3Y5?=
 =?utf-8?B?TTVwM21UZlZla2RzQVJRL1Y0UStGQ2RFT3R1L3BRK3o2SndpVGpJK1gzRXRI?=
 =?utf-8?B?V2NqUlVEYWRDczViVlN1eUI3QXdlcGVFdGhZVjZkL2YxcWk4QTM1SGd5VVpK?=
 =?utf-8?B?dEcvb1JxTHJVRXB6VkVjTExxcUFRUWV0SWlsMkRtMUNVeTQvOWxvZzVUNHFu?=
 =?utf-8?B?cVZtd0dWcitmNkJ1SElTS1VkUmp0SWFuOUNwenlHWEpwYjVMOWFJcDNwWnhR?=
 =?utf-8?B?YldGekZ1NzVGZmJjSlRveGREQWtKQ083OFFQa2ZWYURuN0ZsNFdWMW9LYnhp?=
 =?utf-8?B?STRXN2NmQkVxOXdvN1JJdW5XZmNkYXFtazhuUkFZV3F0ME05RFprQjVkMU5k?=
 =?utf-8?B?MHhJTDlmNU5xWkdHcS9ZT0JKRTBIU2VJN3R1emVieFFtaFlBaXM3am1ZUDhB?=
 =?utf-8?B?bkY2K1g2TnV5SkxsMHM0NE9GWjc1enhkSlZCSWdLUWN6eGhDNUh5SVJ5OEdQ?=
 =?utf-8?B?bzNaanUwaW5vdEpYeWJPQ2RVMXRDVnArS3p3aC9pSG5KR2pyaWd2RFY4WU84?=
 =?utf-8?B?NU5xemZnMUpVTWtRRmtkVzhYSTBQb203akJaWmR3bS9IWmJRcUV6Z1RhSFpI?=
 =?utf-8?B?YlErL0hmWjVmS0tWdGx6WllzaGtiMmV6QmVLK2Y0aGVYZ1RQWXFUOXdHdytq?=
 =?utf-8?B?bzRTYk5EeVI0NWpCNkg3YnUzOWxaMFhkdC9wV1NOd0huRjBiVysyU2tjU1kz?=
 =?utf-8?B?Rk9CZk9uUGtLQUwyemRPeUlZSGN3TmljVzBaZGNBVkswZzdtcUg1ZFJ6R1ZR?=
 =?utf-8?B?Zk5uV05wZnFMcU4wQzNmdStMdTRaWTdyaW95OWhnTFEwRjFuR3J5eUI4bExu?=
 =?utf-8?B?T0lRZGViYUY3VFM3K3RWYVhTUVI1SFNsYWlKZitqZUNGTTZCZ1pWSHJyQUtR?=
 =?utf-8?B?by9hTmV5WEVnRnVyM2tOVjJRYUc3V0I5YjBlck5odTVNVTJFdWFDK0VhSDlv?=
 =?utf-8?B?dWV0OWRneGRSWFJHOHIrYmZDa1NjZVcya0JMRXNMT0lLQklWL2VydjhpbzI3?=
 =?utf-8?B?TW5LUlpPU3puOVc5bzhXbnNKVzJhY1gvR24xejlZN3pTa2Y0VGVLVFBQYThP?=
 =?utf-8?B?S2JxU0JybWNnY2o4OHArMy9WNGJZWlQ1bm0xclRSaVNQZHcydVFia214bGs2?=
 =?utf-8?B?RXFQeTZHMzZSQWJKWlcvMFJ4ZVdlZkJIYWhRNFU1eHFrOEhJTzh1V2g4MlRD?=
 =?utf-8?B?dk1nTWJEZEUvQTU5Znk2UjdLVTJXakprOG1TZlplQiszQ0d4K1JscW4rN0Jv?=
 =?utf-8?B?NEM0c0NheUpMV2cxTSsxaW8yNWFhQ1ovOUc3K3I3WE9UR2JNams4UVZUclhn?=
 =?utf-8?B?dEVaVm13SW5Jdnp3NHg1NjR2NHpOeUV1SzZ5WEJJc0xvUVV4cFZOMmNMNHg5?=
 =?utf-8?B?VzFaQ3BVM0JhQXRvWElzckVqNS95cUFDbFdDakJXSkdGOGpPQkVaM0tTTEtQ?=
 =?utf-8?B?bGtvdnl6bWVUS3NRcnY3VVdKVC9laDlnMXRhdzA0NER1UHRyeXJHMStlOUlj?=
 =?utf-8?B?V2lqdnIwWWs5SkFhSjRmWFowYnF6OWpGZ1lVa2RncjFUd05lL1Zpakx1d1g0?=
 =?utf-8?B?a0kyekNiTDdWTWVLRytYR2NrL1FoRjVVTlZyaGNhaThpNzdLSDhPclV0Ymdn?=
 =?utf-8?B?ckM3bDE1UHlOeDhvL1FsNWg4Zi9Zd0ZZWTh0S2N2L1BiZ01GWWhMK2ltT0lY?=
 =?utf-8?B?Qm1oZ3JJM0szZzVQKzVZRitkUHROWjBXWlNraW1RdXpBT0tDL1N0ZHhUMmdk?=
 =?utf-8?B?N1ZHWEp0eXRWVVU2MTU0bGJwMUw2Zk9WRXcrMFdMQnZKVXZ4WWsvcE9IS3N1?=
 =?utf-8?B?SFNka1UvRVZPK2RyRUYzcnFwT1p1SkhjbVVlL2ZHeDJkaG9JSktnWDJsVlJn?=
 =?utf-8?B?T1JpOVJOZlpvck9mK00zUmRYeHZmOUVyU2hlQVVyK1ZKRVRWZE5MZlBXRXhi?=
 =?utf-8?B?OHBuRTVrcHFTbUxTMElnR1ByNzRwVWhvNTl2UW13S0dPc3BKdE4yNHZZWmI1?=
 =?utf-8?B?UzQvMThsM3o0Qi93SkRRc0d1MzQzcHovSDEzRGwxL21EaU9LRC9LenBDdExo?=
 =?utf-8?B?TzV6dHE3d1dFSjlUV0NYLzBvTm10N1lyZ0FhWS9XL2VyNm9pZXpvbytEQW9p?=
 =?utf-8?B?TmFDOEU1cTZYSjZWZnIwSlR4a3BtTHNTNW0vcldMSlFuSW9qYjJoREhHdHFF?=
 =?utf-8?B?TCszaytiWjlsckdxams2OUY5SnFpM3lneGZBNmpPQ0sxaDR4SG5mQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DF786A86E9F3EA4FA298463C07135B4A@namprd12.prod.outlook.com>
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
	j0/Lt4OBV+uikOztWAAZQTAuV//6vRIH+T4ghFbbUNOON4MTJn9YtdJ3aos1sUBEhxKH4+5ieqC8I0WFGXIG/dwTd8KcL8hVGBMBdF8wUDX40jGsP+qv2JzxB2hOPWF/qKxyTqDZ1u4rd/Mm7b9+qXvnEE25esPtq9yvFmLhAMYjoAcqhjWGRGl1kxva1waN4qMBwDVuVocTKyKv0opaNys0Y1MYje7U506eALyhSGAbS5BOiHP0IHQ+LzfBk3LNKWXLX6C9M6tp2ZJR4PjpemIqjCpfCMEFNHvBIvxISnpDOourNmYda5lWDgVjPCNZjVW3i9C3SolT2JMeChvhuw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	p7SoWHCtZiRMsrqGyh2ykUjY0QBkQtGfBz9yBJXpemb3D+emMKeZs7TvyMgKm72WtFYAG1DvphGksrtSgs/Diks7NxTXb0T9SqPal1FcecPsmM+S52yX+VYPDfJKLOVkcu1ALAws/ciCJZjSwpwj1CHxB3qsG6VAb+fgz3zu+QekINRdfBzef7/TD2lPcWEA5wH5H2EM4marEclPHbqzqlfVmry9LQaiqdlx3uxHZP9D/Os1itQa7s+BLS1hAf6fEO73d8c2WLqJ3kHTH0rkECFpIg/1HCcYxZh+z8V0XAP0dREgq+0mHKArAPtp1h7iVBEej/EvZPuyvYqVjcIGB5y7yBFUpUBdn7l/4hiCtr9tVTqcxJaZQiMlJSwwUt+04qWGz/Ed0WEqjjF9MLhUcA+TNEQCfmEXpMQLjT+2rqAZWWb2ayRLcjlEHWtcmJQHX3ow5e7lX7cL86705j0u224snzCkB45prz+8gxniRf4MJdhJ8EhcOb/U5C75A+VGIKaBt1E3iBtVFB3f9QpcHyDHwEiE2Vu/9NwVSPHXFecO090ln5O135hoJYSL1psASciMJabg+gm/t+BzqyiaoqlCOlorU+rIn96OiIzroQ8ugWHrQL9qOX95QOhBtbZPTpjlz5NQuP6zL+IwxLfmww==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c7dc90-427f-4400-0696-08df5b04478a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 23:36:44.7759
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: isYsSFW1RsdTVod/xt7kvRKU10MGSsNR5tuuM2Ptuo8gnXeiPPf0/WWHRemlIR9bFvMSIoowqg1tlBg7Vv3mzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6106
X-Proofpoint-GUID: pH9HxNDlJ_hIjMfjD_jVDej2m9p250iA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5NCBTYWx0ZWRfX2z+Pk9ESqF9d
 cJlOFOyLDb8JVZJMOHSPYAUW+RwQwng2X5YkZJEDhEuYWe991vpwmk2Tq1h3pQKB2T6DUeccxQr
 h55j0BLD6IW5aHFehYEG3elgAK5rxXq90NGBgMZmzdgPu/fL4QHqlS0HjsA2q1vu6cuVm5jgr3F
 VGQF5oi0Eg0jESnFRE9rzJEjnqdt99nL60KM6AnPHiRFIJdQfV5vinm1OjErpztTo4VF6sI65vb
 8ldXH5n1+wa38c3P0jovezatcPXBj8E5R/qOaCDHrVvBC8cucCYSiJnk1XSzIeeGTQpN4PCr3gP
 LZuEZqB9Hj/6wGOAoXsTmTm2vX76kcWj4tclQ0h6uF7Z+mYr56Xr0/09RXwWsNpFcdRIV2pR+Yl
 ry7yj6kBQGbNMoHtnsB8okKHD6hKVeJH4I9nKxuh8JDKcPTx+XikMlqtCLTOdLVFNqtmXp2po0P
 tqare3WLjeTd69tu1Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5NCBTYWx0ZWRfX4TlAeMWtGuKT
 C/e/hS2SEW4UC9oc2hvWuArZHVCSE4p+ri+UspG3oFwQURhZXZKWQrcDsBtWzq4wmKnhH/kurM8
 aQhjnJBii0jVI4AoNVLpnnYfV7hsd+0=
X-Authority-Analysis: v=2.4 cv=Ccidd7rl c=1 sm=1 tr=0 ts=6b21cf1e cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=G3rUsSigc9ouLwnlRIQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: pH9HxNDlJ_hIjMfjD_jVDej2m9p250iA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 clxscore=1011
 priorityscore=1501 phishscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 impostorscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150094

SGksDQoNCk9uIE1vbiwgTm92IDMwLCAyMDI2LCBRaWFuaHVpIFh1IHdyb3RlOg0KPiBUd28gVVNC
IFR5cGUtQyByZWNlcHRhY2xlcyBjYW4gc2hhcmUgb25lIEhpZ2ggU3BlZWQgRCsvRC0gcGFpciBp
ZiBhDQo+IG11bHRpcGxleGVyIHNlbGVjdHMgd2hpY2ggb2YgdGhlbSBkcml2ZXMgdGhlIGNvbnRy
b2xsZXIuICBUaGlzIHNlcmllcw0KPiBkZXNjcmliZXMgdGhhdCBpbiB0aGUgRFdDMyBiaW5kaW5n
LCBhZGRzIHRoZSBlbmRwb2ludC1zY29wZWQgcm9sZS1zd2l0Y2gNCj4gbG9va3VwIHRoZSBjb25u
ZWN0b3JzIG5lZWQsIGFuZCBkcml2ZXMgdGhlIHNoYXJlZCBkYXRhIHBhdGggZnJvbSB0aGUgRFdD
Mw0KPiBtb2RlIHdvcmtlciB0aHJvdWdoIHRoZSBtdXggY29udHJvbGxlciBBUEkuDQo+IA0KPiAi
Tm90IHRlc3RlZCIgYW5kICJLbm93biBnYXBzIiBiZWxvdyBhcmUgdGhlIHYxNS92MTYgdGV4dCwg
dW5jaGFuZ2VkOyB0aGUNCj4gaGFyZHdhcmUgc2VjdGlvbiBub3cgc2F5cyBleHBsaWNpdGx5IHRo
YXQgdGhlIHJlY29yZGVkIHJ1biBwcmVkYXRlcyB0aGlzDQo+IHJlYmFzZS4NCj4gDQoNClBsZWFz
ZSBkb24ndCBwb3N0IGFuIExMTSB3YWxsIG9mIHRleHQuIE11Y2ggb2YgdGhpcyBjYW4gYmUgdHJp
bW1lZCB0bw0KbWFrZSBpdCBlYXNpZXIgdG8gcmVhZC4NCg0KVGhlcmUgYXJlIHNldmVyYWwgY29u
Y2VybnMgaGVyZToNCg0KMSkgZHdjMyBzaG91bGQgbm90IGhhbmRsZSB0aGUgcmVjZXB0YWNsZSBt
dXguIFRoaXMgc2hvdWxkIGJlIGRvbmUgYnkgYQ0KICAgc2VwYXJhdGUgZHJpdmVyIGZvciB0aGUg
bXV4IGFuZCB0aGUgMiBjb25uZWN0b3JzLg0KDQoyKSBUaGUgbXV4IHNob3VsZCBiZSBpbiBpdHMg
b3duIG5vZGUsIG5vdCBwYXJ0IG9mIGR3YzMuDQoNCjMpIFdoeSByZWluaXRpYWxpemUgdGhlIGNv
bnRyb2xsZXIgd2hlbiBvbmx5IHRoZSBwb3J0IGNoYW5nZXMgYW5kIHRoZQ0KICAgcm9sZSBzdGF5
cyB0aGUgc2FtZT8NCg0KNCkgU3dpdGNoaW5nIGJldHdlZW4gdGhlIDIgcG9ydHMgd2FzIG5ldmVy
IHRlc3RlZC4gUGxlYXNlIGRvbid0IHN1Ym1pdA0KICAgdW50ZXN0ZWQgcGF0Y2hlcywgZXNwZWNp
YWxseSBvbmVzIHRoaXMgaW52b2x2ZWQuDQoNCkFsc28sIHBsZWFzZSByZWJhc2Ugb24gR3JlZydz
IHVzYi10ZXN0aW5nLg0KDQpUaGFua3MsDQpUaGluaA0K
