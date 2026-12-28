Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798446640;
	b=QHblrW1yHfNEG9OJiVZTwcS5lyblCeVGQbXZrYOiFEbui3UJpDEdQF2Mx+lrdUPgrIgO
	 buIJJ6E4l3nGA5ijcHbFFK+2QNyPhmjdCyo7GDaMF9IdzKWYq2FKiuS7nSRNb1LD8byxj
	 1jHoPnm1sEDXlcioa7SI+hjcp4v6XItE9dryDdytQUnYJTPFROh9cAsBMOnKjTzYc6MQQ
	 6HkVkSYljc7rutmxRmiaJCLcOlie3kDAcNdgPAURZFxYpA9OGxoxZYe9OurlUmoyiUgI+
	 hhP1jTqS8Si3H91QJV2WEjF8h9lsw6zolYfImzPUwOdnLQq0piCyj6Y7bYvDage04Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-dg-rorf:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uPQs0O2JKLU1tvdNx94Ri3q4TOEmUyBUjtApHU7I7g8=;
	b=a8ZqTpEIdgE0yFTap1wL3KgdMa+QXwjgko3IV93LyYoo41tisqYVF2zjUH53Ogdnqv4v
	 NHrKGImsZNcDP1YkTF1OtEw1nWKGwe+Kn164xq2KLZP7SUwbeJKymVSgAMB7E+S3x6Wd1
	 hAYePh1ZrdD2bUhCKwiO8EmhoueqMwu2iVi02xz07KtQyxgX4c5G4eZgTOXzvUVbdetO6
	 c2oR1n6V0fD2oBT51kXOHLOMym0xgbCiEUr9XmEHQZEFlMVhExj2yXu+M0y5LtJjesaUe
	 DgSYC8iVXdv+HpAQ8jdzZZ4V7S311e3Qm39KkNqn4a0XeHYCbuMsldBODx0RE6x/w3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=mM82CAuj;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=zsCEMGRe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com [208.84.65.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D66606A682;
	Mon, 28 Dec 2026 08:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D66606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=mM82CAuj;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=zsCEMGRe
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
	by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p94U2641467;
	Mon, 28 Dec 2026 00:29:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=uPQs0O2JKLU1tvdNx94Ri3q4TOEmUyBUjtApHU7I7g8=; b=mM82CAujmsAX
	t1p4ClG6qlMWX8nQbGie22XLNJPBj6onJ9ARKr5g0ixX1LmbdUNMqegxuP2vyfdX
	UlEQ8ggrACKQG6NEXPR9P9qVNdmfgqnHqo3UoH6mEz0ZGWsuwizFq0kFe1x8ZGpZ
	JiseH0SyQ+A0FioCcuTgO58VsJDOZtDp1PyuehjHkx8Aw8izJoYdDh0cXon3NVPW
	AjvIOZYQTysfTJ0aYn/BYXWuiVPr8/R2e+6NxQtT3hz55MB70PQx02nbabO4iPMm
	JJa3WCLOXXOsL5toJ9BpNlUGhouFfy0t0gwGhPfYCFOdsermnVicTDQBz70QGcoj
	gt0Q3/PLKg==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012054.outbound.protection.outlook.com [40.107.200.54])
	by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jtb0yd89y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 00:29:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LU8oTn0RDUX1LvFOZVfzkF3BXjDWDqvXBQ1jLJrpgNNmGzq9/bGRIuUaERgHR/Q9iNT1yjvaisb/mwEyY0Jd2PYWcOcrtO5r2VDJ5aqyUYnwhS5sRKPPlyLa4NBcJUIdSzv2waSUWjF3BEMf/sf3vZh7LDjZprxqDWsf4Dh8syCUq2TY4ijyCBW1l+9DM/b9UpC5T2KmoVtY712pqHPHo2aQNlf5KR47Rc7I4x6M0h9h88rIOnAVp+MFKb5LW8NE53baAl/giaYc3XU2SFbpdh2k/aF3cVlndYTIyFrM4vWwDIFokKpw2juB1qFesU+q64AwwZkrqP/xMSk8YvYj9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uPQs0O2JKLU1tvdNx94Ri3q4TOEmUyBUjtApHU7I7g8=;
 b=N5o+ik+EC1zbhs/oeLGqX4e8cXWhg0t142SoXZIrkW+tS0WTz4A7oyERJIhnFTYnG6C3m4RfwfGxLunHzWUsJ/lYFyVH0zS4nnMapfM6rLXgWgS1OY49yuDBSzwIfQgBN7UYxMkR+r6IL7fBsMvg2qpTlLep3O4mlwiioUQ0vUVP0HJ0RWql6zvGEBnk2Nc/6sUJ1A4pRLAyqSPNc8ITyiERkJnHuigAu61pd2oGNvqDDqLr3qzxhQ/2BTRfgkavdjOvsKXy4aiioRAp3F1RnSYE4nTCPdO1wuKIsml4764UgwNtwebBqSPxkZ2LtJ/GdhGVBtjwldM2fn6vBCo5uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uPQs0O2JKLU1tvdNx94Ri3q4TOEmUyBUjtApHU7I7g8=;
 b=zsCEMGReZB6mqU90PhHJoaJUBJPBFN8HjsA2qXVuhOHXlRimUv9OqIoSGaAgUOjEh4hrNb3UEdzrw8vU6nDNckOwPARbTW6EbAXy+4LeAo/54069G1iBXLa1q+UED9P9hNFnBZKTNo2mQU2ATxTPEdVzjZEa+xTuKA55iKvhgi4q9ShXywwJmbKPirf8dP39Ba0SGjv8Rh2SP0Rx1t/EJARPI6OvC6REkht7K5q6KihpuF02NDc3MBMACnHvduaSg8WWZd7ubR6N8zDdWq5Ur7l1fDBI/NtYXQxHHLuv2LCO0Uq9gom6HEygTbcTonvD+KFiwRzknISdGC8etugIyA==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by SA1PR07MB11896.namprd07.prod.outlook.com
 (2603:10b6:806:4bf::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 08:29:39 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 08:29:39 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Alex Guo <alexguo1023@gmail.com>, Peter Chen <peter.chen@kernel.org>,
        Roger Quadros <rogerq@kernel.org>,
        Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: Frank Li <Frank.Li@nxp.com>,
        "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3] usb: cdns3: fix the wrong mult value for HS isoc
Thread-Topic: [PATCH v3] usb: cdns3: fix the wrong mult value for HS isoc
Thread-Index: AQHdk3trW+RdX3EXqUehFm94rtmVNLdyI8rg
Date: Mon, 28 Dec 2026 08:29:39 +0000
Message-ID:
 <LV5PR07MB113546F38F2E386027E44A881DD22A@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <179809860491.3835015.6063333525004404164@gmail.com>
In-Reply-To: <179809860491.3835015.6063333525004404164@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|SA1PR07MB11896:EE_
x-ms-office365-filtering-correlation-id: 3988a4b5-17fe-4872-ba98-08df64bcb6c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|261102123227099003|10067099003|261026140227099003|261026130827099003|261022105027099003|261026121527099003|261022115727099003|261026135527099003|261022113327099003|261022075727099003|261028144727099003|261021135927099003|261021133027099003|261021121427099003|261021130227099003|261021123027099003|261009223027099003|6133799003|11063799006|56012099006|4133799003;
x-microsoft-antispam-message-info:
 wE9YpxvK+5MnUA/IieyplK0cTjMEXwDFtdWGt9W5dJrEPADqVpJMG3UxyFQmYbJOTCBT+BUTFyM/BnJswMFhd7cMKBoNJdWPTgzvtVS+MC3UjNEeYYwjjYrOj8a8xND09gH9WgZ4mttfI5FNTo2ELiSRRLowJMVN2CvQ6PP/cUbDBmlACz1QP5vGMWeJh47VtrM8dnvteI8uMYqpIxDS1tj75W4w4uEVnvKKvZm6J+sqNMwcq5gyskrrcIQtKnYCfzJPndLzJ+LFIyTTUJzB0N97yPkzs/4uYjYxbxAMchCbuwQHUoUusSDPKTNWNI2kgUSYTSxrYqxlETaf9+s0O1vEVUtIE9QH782fvG4kq6xUAp8HoBQYlGO+nvoLI+a3f2mFcmedWExVrzNlSZkGrSCVwfkGNCqfcmIAqmoOOtLEA6a57zLKhkBd2xDDIHwvJh/C2JPJyxWOvyCHmJFCyx2CxQ6hOYh7N9JXE+B/skJgEku+xZIUlAFyUAtZzP9LIFUlc+pXY0OSlI4ZusPQkqVlZ9c47vovx4VI5GOFHvptXJk4TCLgFOSQMDeW4wywdrLfkHquzaUTR3BlAeGI6E546I1kjKhNcPpvMLpMYzJ+DXeooOLJ3MHbXu+5znysVqe5DDlJtZTev74D8r9xknkDrJ5Zbco+kS0XI32GLmc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(261102123227099003)(10067099003)(261026140227099003)(261026130827099003)(261022105027099003)(261026121527099003)(261022115727099003)(261026135527099003)(261022113327099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021133027099003)(261021121427099003)(261021130227099003)(261021123027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RDd3Y3RsR0p3S1BoaGxSRVV5ckVtd1dna2hQcXNrZUJIVm1UeFh2U25KSW10?=
 =?utf-8?B?RUlIVGg5ZDdOeEs0Zno1V1FrZCtGckJQYjc0Q2c4Qk9mM2ZPZW9rK1Q2NDRq?=
 =?utf-8?B?TGMzVkk3cWU3RkV0Q2U5d0liNmZkVHV2eHpoVVVNSk9mNTNSZ0dHVENKcjFC?=
 =?utf-8?B?clZxWUFMQk9HcStnRVlYbVgrZXltdzExUnU3dG1mbVUyUHQxOFZzVVRab2Z6?=
 =?utf-8?B?Z3B5VXl6RmdQczhYREFCSVFzQXpneFV6Mm1zazJobGh6SHJtNFRqUkdoMkhL?=
 =?utf-8?B?UGc3QnJHUHUyZnczcU9zQUpyQUFWRjczWlA2c2JZZGhLdzlyOUw0WFFYaCtz?=
 =?utf-8?B?V1FkTEx1R21yZ041d0NWMGVVS2RTYlhiUzcrdzlOTWhaRDJMeE5SbTZESlZY?=
 =?utf-8?B?dkNYQVpNYkxna1grcTFXSm5uaW9YdGtzUDlzWlp5NkNrOHY5eUhnWHNhNFha?=
 =?utf-8?B?NWRFeG9MSHdsNWM2RGdyT21DbURDcTg4ZE5raXZ3L0ZrWVl1WUVhbVZXUitw?=
 =?utf-8?B?UlFEeDY4NUs5VFBJOVlXL1VIaWM5NmF4ejlXZEhvbFdueFd4SkVLMFpvQU1T?=
 =?utf-8?B?eThYZEREdzRwZ21XN3p6SlExREttWFdGZGg1Q1hSR1dZVjdTSyt3a0VQSWJj?=
 =?utf-8?B?UG5JbTRhUmIySEIxTkVSR2ROT0hYdzI4YTNSMXAvRmtEZ1pvVXFkOElQbVAx?=
 =?utf-8?B?T3VRTlVBRjR2ZWYvYkUxeU51Wk9IQlh1NDN0a0ZEazdqaDNYdjdkbDZXQVQy?=
 =?utf-8?B?T2xrWXZpNGdWa3VPTEsrV2c4MWE5WGlPaUFiMDRLUTlnSTNGNDZTeDdOb2tR?=
 =?utf-8?B?NWNpV1Nya2gzRXRZdit6bmtla2NZUGdPMlJWVHIzWGs5YXhoNzZtWGNMTGFJ?=
 =?utf-8?B?bndyODJ0bUF6c0MyMzhZKytNSDJ3N2RCYm9yQStERCtYZWI5c05NYkMvaGxp?=
 =?utf-8?B?V2UrQ3dibitUNWE1MEYyblI0SmVvemNoMjRjakMxbU1GczBUa1RlOHVSaVVY?=
 =?utf-8?B?MENsMTA0a2hXYXFjOVpQMzBBMFZ5S2lROGNRTWRwL01tUWNLbnZMWTI3VnBp?=
 =?utf-8?B?NTFJSTZoT1VDVXVwcEt2c2M5NktMNzJXR2RoR2RXaE11b3RJb3ZhWHRCK21Y?=
 =?utf-8?B?TVhTMHN3VGJSVnAzcHloYWhGOEpwak52b0Z6WndPMXZ3Ri9odTRGUU1kUDRW?=
 =?utf-8?B?SmtkNGJIRTBIZnJ0Zm02S2E5SUdWcEZzVUsrVzk5aGd6SlZxVGMvbVhEQTJS?=
 =?utf-8?B?WVlSdCtLdEdlWkN3Z1RXd1F1QTNIQ0x6M092ZjBiaktkWWpacFpoQmFJTDIv?=
 =?utf-8?B?anVJV0VyRGhsMk1zc0U5UzROcEpHSlZlOXJEd25BQittbTVjdTVRT0tDRU9B?=
 =?utf-8?B?c1hyU1o2cWNyNElia1pmakVwMG8rclJ2ZFJUYi9yaDJOaTRidEIrR2g2TENH?=
 =?utf-8?B?dmpjSnVhaThBZ21hbndKZGJKYjVqUGIvOHI5WjVGaDdyRmF6eU92VWZ0WEkz?=
 =?utf-8?B?Z0lNeC94Z1F3Y1dKNEI1VGRiemRjVGF5enp3QVlneWdzeWlvcFl3V3FzMnNy?=
 =?utf-8?B?N3FwSStNNlJ0R3ZpdW1VVEFVb3VzM1pRTXhrc0k2OUVReTdqTzNYMjA1T0Zv?=
 =?utf-8?B?SG1FcnlOYk5pRTFQQi9EM0ljdDR1YUlJMm4wcnduNGhMdThYWHBtdlpmUFhW?=
 =?utf-8?B?T01peTRWZzN5WXY1UXlieGdFTjJpcy9Yd3RWNG5KbEVXSEtiaC9ONGg2QVpQ?=
 =?utf-8?B?c1VvZU9QQ015Y3ZWZnUwWDhkQUkyQ3VpdHFuR1FNYzVtNkVKZ3RKZWVpUFRn?=
 =?utf-8?B?d0xKa01SY1FxdWNaN3pEdWN3RFhxejJzeVViaHJrTnhSdmFGTnZIekpsT0Ft?=
 =?utf-8?B?MVpieTJWNG0xTi9nSnAvMWZvNlVyS0VxbDl2OTFRR3J5d2xLU1hCbENraENi?=
 =?utf-8?B?U2gwempHczBoVFF6cFJqcXpjMDcrZDdEUlBGQ1luaTdnbUhFRURVOStNOU1v?=
 =?utf-8?B?TWYyWWxDekpuSUo2dE5wSGE3eFpYdTQyZS9qTXZSQkQrcUErOHZ3RHBxS2JI?=
 =?utf-8?B?THkzdEtFRmZFM1h1TGVtWm5lVVdLSi9zT3czOW1JQksxM3Jva1pJdE1UMEp5?=
 =?utf-8?B?eWZoc2N4MVlqcGhXSHpZUHhFWVFwR3hGR1kvL091TW9JbmFPa2FCdlNMRzhn?=
 =?utf-8?B?amJZTUJPb3Bhc3ArUmZxQTNLUkswYnJ6NkhzbGs0aTVwZC9pZUVVWTFRV1Zx?=
 =?utf-8?B?QzFUcDRvam1XYWhnSmd1bnJhOGZsaXgzWm5xaG9LeGczdDVpOTluM0ZwWVpY?=
 =?utf-8?B?TjhnS1ZpOXBuanlYK1hycS81RXBtRFRSRnk5eWs3d0xBdUNHek0rZz09?=
Content-Type: text/plain; charset="utf-8"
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
	k+H45e3hoYwiTKbpPQli++V3D4YjPQw+418x+4VvwtI0PLLwOy4HUGC1ssEyDGOsz1MEpq5nftoXum2RSHExW/7v/oZjmtPnXu5hpmDKfGMBYbew71GNYcln0dUlp69uR8/anjKslzji7L1lHHikTWEgD8idGJJE70oAFzbmkv5ZcaiXYVpmuMu2rXJQ9/I1E7DELABqz3OoYkcYeeQMB9VNR+Au40ruEI1R+0baYUEZ2EsGJdSNnXGRmMkmZSd187ihQf2OtTINshUUALIAso9V5JJRwYBR21niJzNAYeDjnwCQklJ2RI0ImhqIoNg/MmibuSZ5NLmNoQaNk3GBig==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3988a4b5-17fe-4872-ba98-08df64bcb6c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 08:29:39.2900
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Nw3wuXaMtjTLfn44s5S24TVZNymPkZjXGl9Mze3JNDIKwTw/iIyHEpsQg4BO06c2+UduNLbFMDEts58XtgOpgnJCNIDTCE6B0TQh9SqE1/g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfX1AkGT9JP8RQL
 u//ctvqx0zMRtMi4SuRiQDzxi0RIGD+JHgdC0c9kSd/LqCeEFGu6j2jU+TaHPjBUTgRJ4sRO1zf
 DKRdmfZGlbk3iIzSiAuBaAclm4zd78nzS0ziLBPMonIVsCtDGFRICqumfv6QIR6NRJxXKbm2h8j
 KOC5kCOypYikTSYfQv8CHJDo4ddQYX3xFBBI36/0HQ05ofy3vOg/3v83ixNJorRwXI3BiUeAOA1
 EIf2/zxjB4baeU5SCSK098h3zAS/59z6PPdLUyeNPfsHjX4CeDs804GljbJpRZklWtrCfHFgK9f
 lejU7rlG/2i1VdpRxAPVwD2U6gStnceG/luS9piqrKrd8uLY0329PWnh9WPAaPzyh5i6kQ0jp7Q
 yJy6Cx29MlRZCgszKWU+8hN5ZdunFm9/5S6OYWYZefmPSWWBSuGeN1sqnuHcYP12BaDOE4Wt3R5
 SmZ6L5OJ4ApEel+xStg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzMiBTYWx0ZWRfXzi0SBw9wLzPf
 C/JCip41KkNHUe280dQol7Pe3qSMPH/SgD0FvhrATyozB3leOhkvaCWBJCbhpWyJVviu9kSc21g
 EckQY21pxqKM3LkLTD+TZ/ip4Pozi4YBIDi05+Lsaig1dXez4COy
X-Proofpoint-ORIG-GUID: IZXwQcJyyd5gxGx5ZAS2O7bOiV9T9IAQ
X-Authority-Analysis: v=2.4 cv=TqdzFzXh c=1 sm=1 tr=0 ts=6b321df6 cx=c_pps
 a=tYoGMRiLV1KbapjTPXDBcg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=uherdBYGAAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Br2UW1UjAAAA:8 a=UXca5wfo0ipZ_f2u_o4A:9
 a=QEXdDO2ut3YA:10 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-GUID: IZXwQcJyyd5gxGx5ZAS2O7bOiV9T9IAQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280032

DQo+IA0KPiBjZG5zM19nYWRnZXRfbWF0Y2hfZXAoKSB0YWtlcyB0aGUgbXVsdCBvZiBhIGhpZ2gt
YmFuZHdpZHRoIGVuZHBvaW50IGZyb20NCj4gVVNCX0VQX01BWFBfTVVMVCh1c2JfZW5kcG9pbnRf
bWF4cChkZXNjKSkuIHVzYl9lbmRwb2ludF9tYXhwKCkNCj4gb25seSByZXR1cm5zIGJpdHMgMTA6
MCBvZiB3TWF4UGFja2V0U2l6ZSwgc28gYml0cyAxMjoxMSBhcmUgYWxyZWFkeSBtYXNrZWQNCj4g
b2ZmIGFuZCBwcml2X2VwLT5tdWx0IGlzIGFsd2F5cyAwIHVubGVzcyBhIFN1cGVyU3BlZWQgY29t
cGFuaW9uIGRlc2NyaXB0b3INCj4gaXMgcGFzc2VkLg0KPiANCj4gVGhpcyBtYXR0ZXJzIHdoZW4g
YSBmdW5jdGlvbiBhdXRvY29uZmlndXJlcyBhbiBpc29jaHJvbm91cyBlbmRwb2ludCB3aXRoIGEN
Cj4gaGlnaC1zcGVlZCBkZXNjcmlwdG9yLCBlLmcuIGZfdXZjIG9uIGEgY29udHJvbGxlciBsaW1p
dGVkIHRvIGhpZ2gtc3BlZWQgd2l0aA0KPiB0aGUgIm1heGltdW0tc3BlZWQiIHByb3BlcnR5LiBj
ZG5zM19lcF9jb25maWcoKSB0aGVuIHByb2dyYW1zDQo+IEVQX0NGR19NVUxUKDApIGFuZCByZXNl
cnZlcyBvbi1jaGlwIGJ1ZmZlcmluZyBmb3Igb25lIHBhY2tldCBvbmx5LCBhbmQNCj4gY2RuczNf
Z2FkZ2V0X2NoZWNrX2NvbmZpZygpIHVuZGVyZXN0aW1hdGVzIHRoZSBtZW1vcnkgbmVlZGVkLg0K
PiANCj4gVXNlIHVzYl9lbmRwb2ludF9tYXhwX211bHQoKSBmb3IgaXNvY2hyb25vdXMgZW5kcG9p
bnRzLCBsaW1pdGVkIHRvDQo+IEVQX0NGR19NVUxUX01BWCBiZWNhdXNlIHRoZSBkZXNjcmlwdG9y
IGNhbiBob2xkIHRoZSByZXNlcnZlZCB2YWx1ZSAzLg0KPiBLZWVwIG11bHQgYXQgMCBmb3IgdGhl
IG90aGVyIGVuZHBvaW50IHR5cGVzOiBjZG5zM19lcF9jb25maWcoKSB1c2VzIGEgZml4ZWQNCj4g
cGFja2V0IHNpemUgb2YgNTEyIGZvciB0aGVtIGF0IGhpZ2ggc3BlZWQgYW5kIGRvZXMgbm90IHNp
emUgdGhlaXIgYnVmZmVycyBieQ0KPiBtdWx0Lg0KPiANCj4gVGhlIGRlc2NyaXB0b3IgaXMgY2hv
c2VuIGJlZm9yZSB0aGUgYnVzIHNwZWVkIGlzIGtub3duLiBUaGVyZSBhcmUgbm8gaGlnaC0NCj4g
YmFuZHdpZHRoIGVuZHBvaW50cyBhdCBmdWxsIHNwZWVkLCBzbyB1c2UgbXVsdCAwIGluDQo+IGNk
bnMzX2VwX2NvbmZpZygpIHdoZW4gdGhlIGdhZGdldCBpcyBjb25uZWN0ZWQgYXQgdGhhdCBzcGVl
ZC4NCj4gDQo+IEZpeGVzOiA5MmYwMmVmYTFkODYgKCJ1c2I6IGNkbnMzOiBmaXggaXNvIHRyYW5z
ZmVyIGVycm9yIHdoZW4gbXVsdCBpcyBub3QNCj4gemVybyIpDQo+IFNpZ25lZC1vZmYtYnk6IEFs
ZXggR3VvIDxhbGV4Z3VvMTAyM0BnbWFpbC5jb20+DQoNCkFja2VkLWJ5OiBQYXdlbCBMYXN6Y3ph
ayA8cGF3ZWxsQGNhZGVuY2UuY29tPg0KDQpUaGFua3MNClBhd2VsDQoNCj4gLS0tDQo+IA0KPiAg
ICAgQ2hhbmdlcyBpbiB2MzoNCj4gICAgIC0gVXNlIG11bHQgMCBpbiBjZG5zM19lcF9jb25maWco
KSBhdCBmdWxsIHNwZWVkLCBzbyB0aGF0IGEgaGlnaC1zcGVlZA0KPiAgICAgICBkZXNjcmlwdG9y
IGRvZXMgbm90IHJlc2VydmUgdG9vIG11Y2ggb24tY2hpcCBtZW1vcnkgdGhlcmUgKFNhc2hpa28N
Cj4gICAgICAgcmV2aWV3KS4NCj4gICAgIENoYW5nZXMgaW4gdjI6DQo+ICAgICAtIE9ubHkgdGFr
ZSBtdWx0IGZyb20gdGhlIGRlc2NyaXB0b3IgZm9yIGlzb2Nocm9ub3VzIGVuZHBvaW50czsgaW50
ZXJydXB0DQo+ICAgICAgIGVuZHBvaW50cyB3b3VsZCBhbHNvIG5lZWQgY2hhbmdlcyBpbiBjZG5z
M19lcF9jb25maWcoKSAoU2FzaGlrbw0KPiByZXZpZXcpLg0KPiAgICAgLSBMaW1pdCBtdWx0IHRv
IEVQX0NGR19NVUxUX01BWCAoU2FzaGlrbyByZXZpZXcpLg0KPiAgICAgLSB2MjoNCj4gaHR0cHM6
Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMTc5ODAyODMz
MzA5LjMzNzkzDQo+IDQ4LjIxNTM2NjQxNjg5NTI0NzQzNTdAZ21haWwuY29tX187ISFFSHNjbVMx
eWdpVTFsQSFIRkhDN2RfOEFrd0YNCj4gd1prU2hVcXZlX1BmbmVIaVQycDlTclltQmpBS01UNkxH
cTVVLQ0KPiB1a0VFZmZpSW0zU1FqWjBuS05pOFA1SVVrM1NMMk5QV0NFJA0KPiAgICAgLSB2MToN
Cj4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Iv
MTc5ODAxMzkzMDQ5LjMxNjY3DQo+IDkwLjExNDkxMjUwMDk1MjQ3NzYzMDIzQGdtYWlsLmNvbV9f
OyEhRUhzY21TMXlnaVUxbEEhSEZIQzdkXzhBa3cNCj4gRndaa1NoVXF2ZV9QZm5lSGlUMnA5U3JZ
bUJqQUtNVDZMR3E1VS0NCj4gdWtFRWZmaUltM1NRalowbktOaThQNUlVazNTMjBmeHp1byQNCj4g
DQo+ICAgICBOb3QgZml4ZWQgaGVyZToNCj4gICAgIC0gRnVuY3Rpb25zIHRoYXQgYXV0b2NvbmZp
Z3VyZSB3aXRoIGZ1bGwtc3BlZWQgZGVzY3JpcHRvcnMgYW5kIGZpbGwgaW4gdGhlDQo+ICAgICAg
IGhpZ2gtc3BlZWQgb25lcyBsYXRlciBzdGlsbCBnZXQgbXVsdCAwLCBiZWNhdXNlIGl0IGlzIG5v
dCByZWNvbXB1dGVkIGluDQo+ICAgICAgIGNkbnMzX2dhZGdldF9lcF9lbmFibGUoKS4NCj4gICAg
IC0gY2RuczNfZXBfY29uZmlnKCkga2VlcHMgYSBub24temVybyBtYXhidXJzdCBmb3IgaXNvY2hy
b25vdXMgZW5kcG9pbnRzDQo+ICAgICAgIGJlbG93IFN1cGVyU3BlZWQuIEl0IGRpZCBzbyBiZWZv
cmUgdGhpcyBwYXRjaCBhcyB3ZWxsLg0KPiANCj4gICAgIFNpbWlsYXIgZml4ZXM6DQo+ICAgICAt
IGU5YWI3NWYyNmViOSB1c2I6IGNkbnNwOiBmaXggdGhlIHdyb25nIG11bHQgdmFsdWUgZm9yIEhT
IGlzb2Mgb3IgaW50cg0KPiAgICAgLSBlZWIwY2ZiNmIyYjYgdXNiOiBnYWRnZXQ6IHRlZ3JhLXh1
ZGM6IGZpeCB0aGUgd3JvbmcgbXVsdCB2YWx1ZSBmb3IgSFMNCj4gaXNvYyBvciBpbnRyDQo+IA0K
PiAgICAgSG93IGl0IHdhcyBmb3VuZDogYnkgYW4gTExNLWJhc2VkIHN0YXRpYyBhbmFseXNpcyB0
b29sIHRoYXQgc3RhcnRzIGZyb20NCj4gICAgIGV4aXN0aW5nIGJ1ZyBmaXhlcyBhbmQgbG9va3Mg
Zm9yIG90aGVyIGNvZGUgd2l0aCBhIHNpbWlsYXIgYnVnIHBhdHRlcm4sDQo+ICAgICB0aGVuIGNv
bmZpcm1lZCBieSByZWFkaW5nIHRoZSBjb2RlLiBJdCBoYXMgbm90IGJlZW4gcmVwcm9kdWNlZCBh
dA0KPiAgICAgcnVudGltZS4gQ29tcGlsZS10ZXN0ZWQgb25seSAoeDg2XzY0IGFsbG1vZGNvbmZp
Zyk7IG5vdCB0ZXN0ZWQgb24gcmVhbA0KPiAgICAgaGFyZHdhcmUuDQo+IA0KPiAgZHJpdmVycy91
c2IvY2RuczMvY2RuczMtZ2FkZ2V0LmMgfCAxNCArKysrKysrKysrKy0tLQ0KPiAgMSBmaWxlIGNo
YW5nZWQsIDExIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy91c2IvY2RuczMvY2RuczMtZ2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9jZG5zMy9j
ZG5zMy0NCj4gZ2FkZ2V0LmMNCj4gaW5kZXggMzgwYzRmZGU4Mjk4Li5jYmQ3MDM3NmE0MGIgMTAw
NjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2NkbnMzL2NkbnMzLWdhZGdldC5jDQo+ICsrKyBiL2Ry
aXZlcnMvdXNiL2NkbnMzL2NkbnMzLWdhZGdldC5jDQo+IEBAIC0yMTAzLDEyICsyMTAzLDE3IEBA
IGludCBjZG5zM19lcF9jb25maWcoc3RydWN0IGNkbnMzX2VuZHBvaW50DQo+ICpwcml2X2VwLCBi
b29sIGVuYWJsZSkNCj4gIAl1MzIgYkVuZHBvaW50QWRkcmVzcyA9IHByaXZfZXAtPm51bSB8IHBy
aXZfZXAtPmRpcjsNCj4gIAl1MzIgbWF4X3BhY2tldF9zaXplID0gcHJpdl9lcC0+d01heFBhY2tl
dFNpemU7DQo+ICAJdTggbWF4YnVyc3QgPSBwcml2X2VwLT5iTWF4QnVyc3Q7DQo+ICsJdTggbXVs
dCA9IHByaXZfZXAtPm11bHQ7DQo+ICAJdTMyIGVwX2NmZyA9IDA7DQo+ICAJdTggYnVmZmVyaW5n
Ow0KPiAgCWludCByZXQ7DQo+IA0KPiAgCWJ1ZmZlcmluZyA9IHByaXZfZGV2LT5lcF9idWZfc2l6
ZSAtIDE7DQo+IA0KPiArCS8qIFRoZXJlIGFyZSBubyBoaWdoLWJhbmR3aWR0aCBlbmRwb2ludHMg
YXQgZnVsbCBzcGVlZCAqLw0KPiArCWlmIChwcml2X2Rldi0+Z2FkZ2V0LnNwZWVkID09IFVTQl9T
UEVFRF9GVUxMKQ0KPiArCQltdWx0ID0gMDsNCj4gKw0KPiAgCWNkbnMzX2NvbmZpZ3VyZV9kbXVs
dChwcml2X2RldiwgcHJpdl9lcCk7DQo+IA0KPiAgCXN3aXRjaCAocHJpdl9lcC0+dHlwZSkgew0K
PiBAQCAtMjEyNiw3ICsyMTMxLDcgQEAgaW50IGNkbnMzX2VwX2NvbmZpZyhzdHJ1Y3QgY2RuczNf
ZW5kcG9pbnQNCj4gKnByaXZfZXAsIGJvb2wgZW5hYmxlKQ0KPiAgCQlicmVhazsNCj4gIAlkZWZh
dWx0Og0KPiAgCQllcF9jZmcgPSBFUF9DRkdfRVBUWVBFKFVTQl9FTkRQT0lOVF9YRkVSX0lTT0Mp
Ow0KPiAtCQlidWZmZXJpbmcgPSAocHJpdl9lcC0+Yk1heEJ1cnN0ICsgMSkgKiAocHJpdl9lcC0+
bXVsdCArIDEpIC0NCj4gMTsNCj4gKwkJYnVmZmVyaW5nID0gKHByaXZfZXAtPmJNYXhCdXJzdCAr
IDEpICogKG11bHQgKyAxKSAtIDE7DQo+ICAJfQ0KPiANCj4gIAlzd2l0Y2ggKHByaXZfZGV2LT5n
YWRnZXQuc3BlZWQpIHsNCj4gQEAgLTIyMDAsNyArMjIwNSw3IEBAIGludCBjZG5zM19lcF9jb25m
aWcoc3RydWN0IGNkbnMzX2VuZHBvaW50DQo+ICpwcml2X2VwLCBib29sIGVuYWJsZSkNCj4gIAl9
DQo+IA0KPiAgCWVwX2NmZyB8PSBFUF9DRkdfTUFYUEtUU0laRShtYXhfcGFja2V0X3NpemUpIHwN
Cj4gLQkJICBFUF9DRkdfTVVMVChwcml2X2VwLT5tdWx0KSB8CQkJLyoNCj4gbXVzdCBtYXRjaCBF
UCBzZXR0aW5nICovDQo+ICsJCSAgRVBfQ0ZHX01VTFQobXVsdCkgfAkJCS8qIG11c3QNCj4gbWF0
Y2ggRVAgc2V0dGluZyAqLw0KPiAgCQkgIEVQX0NGR19CVUZGRVJJTkcoYnVmZmVyaW5nKSB8DQo+
ICAJCSAgRVBfQ0ZHX01BWEJVUlNUKG1heGJ1cnN0KTsNCj4gDQo+IEBAIC0yMjkxLDcgKzIyOTYs
MTAgQEAgdXNiX2VwICpjZG5zM19nYWRnZXRfbWF0Y2hfZXAoc3RydWN0DQo+IHVzYl9nYWRnZXQg
KmdhZGdldCwNCj4gIAlwcml2X2VwLT5mbGFncyB8PSBFUF9DTEFJTUVEOw0KPiAgCXByaXZfZXAt
PmludGVydmFsID0gZGVzYy0+YkludGVydmFsID8gQklUKGRlc2MtPmJJbnRlcnZhbCAtIDEpIDog
MDsNCj4gIAlwcml2X2VwLT53TWF4UGFja2V0U2l6ZSA9ICB1c2JfZW5kcG9pbnRfbWF4cChkZXNj
KTsNCj4gLQlwcml2X2VwLT5tdWx0ID0gVVNCX0VQX01BWFBfTVVMVChwcml2X2VwLT53TWF4UGFj
a2V0U2l6ZSk7DQo+ICsJcHJpdl9lcC0+bXVsdCA9IDA7DQo+ICsJaWYgKHByaXZfZXAtPnR5cGUg
PT0gVVNCX0VORFBPSU5UX1hGRVJfSVNPQykNCj4gKwkJcHJpdl9lcC0+bXVsdCA9IG1pbih1c2Jf
ZW5kcG9pbnRfbWF4cF9tdWx0KGRlc2MpIC0gMSwNCj4gKwkJCQkgICAgRVBfQ0ZHX01VTFRfTUFY
KTsNCj4gIAlwcml2X2VwLT53TWF4UGFja2V0U2l6ZSAmPSBVU0JfRU5EUE9JTlRfTUFYUF9NQVNL
Ow0KPiAgCWlmIChwcml2X2VwLT50eXBlID09IFVTQl9FTkRQT0lOVF9YRkVSX0lTT0MgJiYgY29t
cF9kZXNjKSB7DQo+ICAJCXByaXZfZXAtPm11bHQgPSAgVVNCX1NTX01VTFQoY29tcF9kZXNjLT5i
bUF0dHJpYnV0ZXMpIC0NCj4gMTsNCj4gLS0NCj4gMi40My4wDQoNCg==
