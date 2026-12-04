Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796424416;
	b=a+2pGODrG2U+OiMQYyu/NGt4/nNkGdohpmjKoQE2DTcRDKujIGDmkMFxI3Pm78D+aGF8
	 0fs002EwRZUY85HhtPlwy9B8VgMCj93w+7GXryYknMHDcTVV2nEDE145UShIVWXHEDA6J
	 PlNzu6c/3/Fw7DVRZoNJB6xsF78F9PGaUvozWCyHWGluow/JZJ++mdPN10wXFmWH0DdoZ
	 1hzLkDlJsI4QEBnYwb0KDg/wePKPkzA4ErnUQvoluCrYsCBA5o7RB04JksDjA9FkHRCi6
	 iTzYFrSBNj54wKCbgXFyb8sV0CftcKiiH9tn1KuijDhbEYYWSVXhVyN6Cqa5Bvj97jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424416;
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
	bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
	b=0NvkfeCtUUxJKPewCYNluwGMQ/KPL7iQ7r5F5Bh0ddi09yfYBGYR6TGYE5f5TjvUiyNt
	 060j4XtlM5XSkeSqpQjRte5y0OJZ8oF+SRcl2ppnOFOvG1R3UwTugsBSVti3OZqQZK5Qb
	 U2uWRwqa4OqLoxMX/4rJ/Ers5tbDYEP7X8ENfUv5kO7njGQsaGy9rkpYf+FX3AVttwRW6
	 tfy4qWC4bnccPHAuixwKJ2evQtobipCWAd6Tq1ZYvbD1MGZalyBnAifgttIeG50PDyGHw
	 XInO2w35uGaQ1q4dJMkXlniRSYhbDYyMmWzVhciENPhXasJratoXWrC5hLvjSHquhTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=udmQPXqw;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=AgU3slKH;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sTPkrpyU;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3487D606A322;
	Fri,  4 Dec 2026 22:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3487D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=udmQPXqw;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=AgU3slKH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sTPkrpyU
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LdOMp3818989;
	Fri, 4 Dec 2026 14:46:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=; b=
	udmQPXqw9g6AEW8lOCf0erPmLs9qAoJoB/oVUvg27K5pwJKopujrWCGE7ZNppi2w
	lEux3PYhwrmWoGs5Ls6QdDUW0a6zJqkxuIw9BJXKgEyI70d8y2y9lRYXMyjlXmlo
	g+3P21k59Tvf87moIdlbxAeB8r3TBBj6qUrEPNtWb7RLXHHmkAAPUSMxj3NV8eQc
	tF0l6JEfMzyQXDiTfAkjJrem8HG2dIDGsXIDekU03PSKKr/5uazBX3TBQ6wem1Lm
	tj/zxyYdrhKHeM71AG9xFzg6OyQ85pQKSHcncJWCC44uV0fQ7kvYKvKX6tStQSRY
	B3McpzNPyN5rmh5HyKBrRA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg0xka-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796424361; bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=AgU3slKHl4bQjxIH6fTLF6K+7Cv45UsvzABZO9lIVJcsgB3Mby+FjU7QCJ+aNVLD/
	 q8UnX1s8quJqhaE8SotsV3Dxu/wpkDkrBfbiUTdv+osjMgMbis3qPqQxDUDTKTf0qZ
	 V3eVwWz8F0SMI2ZDZXFh6hZ2KnnF/d+gaSCBkCqBl2Ud5anbV7+ppITftbR4biBTGA
	 0KSU3CGnOQL4goa+KKTxpcbzoMQcUsEqEqmvbyZgWRhz2QjoGZDalMnJIXD1vmgM5Y
	 Txw1aQKgbRluxweH/K+OAL2DiQTSBSVtLypzL0uWNQbxFw2OaIyuPnTu3AqkcYeWSr
	 poQZbqopy9XKw==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 1404F4019C;
	Fri,  4 Dec 2026 22:46:00 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4DED6A0076;
	Fri,  4 Dec 2026 22:45:59 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=sTPkrpyU;
	dkim-atps=neutral
Received: from SN1PR07CU001.outbound.protection.outlook.com (mail-sn1pr07cu00103.outbound.protection.outlook.com [40.93.14.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id CDE1B401C5;
	Fri,  4 Dec 2026 22:45:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UAEEyjTJi3kOWkuZzaWYXTgGq4lGQurV4T4Nn2O5aJlY3BZPiUUzAr5NHwR+imdaaDwUXcfFN77P7kRsF3odoJPgxgSO1ApJTfN393esLCJtEaS/9S9hdqVvwKPBQ05P3fPIK/syU4csc2ZP5v88HMzXBHOAkhzkFqNvmVpOiDGxhbKqR/yDxB0Lg3S5MjNiwTAN2YZznofBYIrKcJ3KamY99C1xuYG8KAwlTl/ip+3+Nysnub1o68ZdJCtUsBLAxNC0OnQLkW/XcoIAwslU2n6zQtX1hMQ9jj44c59l0lG1Ucbg5qbKcMXv/SO7tPm7uFmGNOXrFZ5lgp9iSGDObA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
 b=r5sYKHFwYkexpzUPhwQyMCN/XceLlMT+f6A/qfeMyhRK4Mu4IoxzaXH5r4bWLD4zmJRvx7HwIaVTz0kwG/vacQ1JUVgIi6UtAz9YR6qgBZmIwmfdX2KYGQseg72BtXwiJwm6Rq/qN+zZmjsoodM4wMyWrbH08Jz3KPoScpDNSpGUcSmjUipOTf46H7u/Dszh57XCwRf9eFQblG16ed/3eFFnNqjTu9nCF3czaFIwsyqKSjN7b694obCqOFkm8cQro70qwIRJsSIJc71oTmTjbZiG/GjTMMWEtySEA0C5rEyCkw87y59gUAA/Qnwp4P0HX6tmPZJgWIUG79cgYsHUzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=53M5/nYAwU6bB3sIR9xOsVa+ZIpE6jdQqceTib19A7s=;
 b=sTPkrpyUEHPRdtRhiEvrPKOYsazAI9xVb5jvsVnFa3T5kw6n+st0F4HldcfyrEnfAnOXgSZED32UJVI0G+n28NOSZCFScXiyW3jJ7jFDXKZYmlkYNG6u8jOV4D+sKyTxZskaHysNLfhp2kjVYsz4VmNq8E1iPlhJJtzPCeztzbs=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB6653.namprd12.prod.outlook.com (2603:10b6:8:cf::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 22:45:46 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 22:45:45 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Heiko Stuebner <heiko@sntech.de>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        Igor Paunovic <royalnet026@gmail.com>,
        Alexey Charkov <alchark@flipper.net>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
        "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
        "kernel@collabora.com" <kernel@collabora.com>
Subject: Re: [PATCH v19 5/6] usb: dwc3: core: only access GUSB3PIPECTL under
 lock
Thread-Topic: [PATCH v19 5/6] usb: dwc3: core: only access GUSB3PIPECTL under
 lock
Thread-Index: AQHdc9Pk32LkdelSTkinviTE+u26cbdLpLOAgAGVNwCAACK+gIAAPeiA
Date: Fri, 4 Dec 2026 22:45:44 +0000
Message-ID: <axM_nFg9Ob8hmrXA@vbox>
References:
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-5-b79fb5f4b42a@collabora.com>
 <2026120340-designing-playroom-0d07@gregkh> <axLsanr0m83u7uEd@venus>
 <axMMyT5G4TPrGvO5@vbox>
In-Reply-To: <axMMyT5G4TPrGvO5@vbox>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB6653:EE_
x-ms-office365-filtering-correlation-id: 9a92a7c4-4e3a-45a3-8198-08df52585538
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|18002099003|22082099003|11063799006|56012099006|10067099003|261026121527099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 eRjx2ND7sbpynXywc9cl00is4tt603KxKDfpsrcxeY51qx7KGaL3IQE0YiN0rw4mq0+FTH/cmI+etqUSK/WMisdiE3d1Nzi8Oxw1Ow+cmgrmU0HJaQippGIuhrLSHeEL+pR71K44SIfV9TgWSvpgoHM4yyxSO0cIm5n5CGAIg0u/n/pWkxVhv/aqvJowCeG43SjN/mT54kIf710zT0X2oZnz9/xeTBy5GOxqT7LWQqELyrzP1bc6I8/Wu/FHi7/G+C2M64tLP7hZKxAP5j4wNSyM2mL6NeqamrtRYtYZqaIoUGEh0bEhSUriJNGrO+9Al0iCXJjVRLD48u3yLPHQzAXx05rSbIyfJVU3fYeUpYrpk4wOKSb9tBJA7+vaOyDiGa74lzvxSNWNO8ehI45puR6yeBkgWhEXOW98Z5rj94raiZ5YheyHxMF8Ioe8sKAh8mMtL6R6SdASQPd45jKoFA2to17nmmqgE2ZC8kpocdiMu1oJWn1aBDo6y35J/xo/PzWGTMZQVBVHtD6IEWBYG/8EBPkHKFjkzTnQqPWHs5/ikUqRGN2lOFVigEOObqoRHlvQa2eZj4Osi04IbtSxVuQmvUJHF+DrBwB+gYMENM7uZgVHwJzlk6vzqixCqVX49q93V63DVfUCkOiM3o35P5/1sPPH44UIQ3neRpzP76x+j2rqaxiQL4UwOcz75Xc36dXsZOeiaIS3JliRG/9t74FCTMX3RzRC7MHUFI7R94k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(18002099003)(22082099003)(11063799006)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eHh4ZE9OTXpqNUJvMDFpSjVvbmp6YXo3cmNacHRkaFVjelVEb1g2dlFKMHgr?=
 =?utf-8?B?d0hpYUxzMncwQ1NrWm1QMDZoSzN0V0tmL291VExRNzVhL1piUHhoekRoVkJT?=
 =?utf-8?B?OE41bUsrUXVqNmQvRHUyOUtqYTZXZXZBSkV4UWJ2NStQNUUxYld5aFVJNmxq?=
 =?utf-8?B?NVBxaDdCT28rUERMUVJJditCL0tYclhVZzBIV1dvRmZlV2ZVYUNGNllPMGtW?=
 =?utf-8?B?N2Q1SitGaHVCZ280QUdFMFE2cWRqWU8yZWk0MW9EaFE0bkpZMTRnUXcxWjdE?=
 =?utf-8?B?KzgzRWZ5V1lrc0JvKzhGdFhlVE1RUlZHUHhlemFEOWVmMXNIOS9lZ1RyRnpB?=
 =?utf-8?B?UmZtcGJFUkp4NkJPT3Z4ZzNSRXlOa2lVM2VQSUlDajh1WUJpN3pyd1N4elpI?=
 =?utf-8?B?ZEpHcXpNTkNCRWNvSCtPcEVIQ2Zsd2VybjEvRHZ1N3RTZnVweWs2WmJBQ21J?=
 =?utf-8?B?YVc5cXB6ckRRWnIvS29pbG8zZ082L1hlQ2tlaXh1N2FoeTZrLzJqWksrOTNF?=
 =?utf-8?B?Zlp2dkZpTHRlZkZOL0k1VHZnTE1FV29qZEJiaTBsMW0zY0wzWXNHNHo5U0Ew?=
 =?utf-8?B?aldtaWpUcm1XY2RHc0ZHVTUrb3hUU2dLUFNabkNCWmh6cjFYZWVZckFnSk9k?=
 =?utf-8?B?MkdONWF3eDQxSVpUcGZpcVorcUEyQ1ZNZmhZa0U4N0Y5bFlqeHpkMFd6RDFL?=
 =?utf-8?B?QUJ6TVpKVEo2QUtPZUZjbTRLTmZrS3NFUlpwVVBWalByYllub0RnMkZ2MzNh?=
 =?utf-8?B?bHpzSGRNZk1XVlM3Q3hUVlU5RmtZWnA3SGlvOUozeU1EdlpWZmVQWU5QS1ox?=
 =?utf-8?B?NndrbjY0aUxuN1Flc3B2YUZyOGJEem93Qm82M3oySERIQkdmYlorNHBLckRO?=
 =?utf-8?B?aXpZU3pDQ0pOc21MT3A4bmFrYWEvbGVRODVlYVc0ajdSczhoaGQ4am96MXpW?=
 =?utf-8?B?QzNnREJOemx5Ris2blVkb3AydGVqT1ZFRGR1eDFicHdmcTM4MU93U281emZC?=
 =?utf-8?B?OGJ3Q3JrQlpsWE5rMlphREx1Q0QraFphanExYTQyaEtTbEN1WXpIbnhva0ho?=
 =?utf-8?B?UjExaHpXa0NROTJYZnNzRDdxcXhSWkNscVh2SFlkZi8zSzdJNzg4Z08rMk9L?=
 =?utf-8?B?MzhSOFp0ODF0TlhwdEsyMXdSUkhLdVNqQXVyWGVDaDFXT1NpMVF2cHlkUitE?=
 =?utf-8?B?VWtLRGhwZHU2NW5wQW8zeHphYXhCejU5N0p2ZTVpWkFubTh3ZW1hS0ZtZFln?=
 =?utf-8?B?V3ZyTmY0cE5xZ05DZ0orMEJxaHd1KzhwRXdCSUowdUFmN2NoT1dGT1Q4ejBI?=
 =?utf-8?B?MFlVTUJneC9peEh2S01WNUcyZUltN1YySTdFSVFSWkNLeE01V252WFRCL3Nx?=
 =?utf-8?B?cDBlcmxvdUY2MGF1R21xWEJ6TXZIa2R2bENZRmVjV3hqVkt5TENyMjFISlFN?=
 =?utf-8?B?TFA3VE43Vmt1Q3B1N2ZmVW8zVDA2TTlJOWtYT2M0M2thcFNvd0hIcDJBdmtR?=
 =?utf-8?B?Skx4dkwwYWxDMDY5NzBmS011SXhFaUt4NGV0SFpCb0JWV3pYay91WCtZa3V3?=
 =?utf-8?B?b2xaOFJiM0p3UUxjMml2NFcySStSRmtuN3N5RVZnc25CZm8ybVJXUnRVQmll?=
 =?utf-8?B?b21PM2NuRGRPVWZuVTF5TE9XUXRhcnlyaldReUhPSXN6WVFQMzZlS1ZqNW9Z?=
 =?utf-8?B?ZE1Vb2ZMZnJqL0dIeWdEcjJJZkVXTnNJVzUzK0RBRXAvckhtY2xjM20wQk1K?=
 =?utf-8?B?YWROSGp4Rjhvd0hEclB0Vk5CemlYTXNibHFMU0xSVWV6OURmSkVpVEFxakVL?=
 =?utf-8?B?SFhtVEZHM1FYZ05oTW91QnJjUDVDWGVHd25qdDloTWM2NEdlMlRuMkk3dnI1?=
 =?utf-8?B?ZkNIZE1HQ2VKK2hycTl4TzV5QUIydFhFRlNFdjM4U0lLcXpnVm9TeUZjYkR2?=
 =?utf-8?B?MDJCbHhPczMxcDU1RXBobTVGZE9NNU9vamRVK094QVREdGZDZW9KQk1OUjNU?=
 =?utf-8?B?aFR0MkM1bFhmR2Z0SWQ0T3NQcFJUSHlyUzI4akZJblFocTNuL0wwbTVQZFFZ?=
 =?utf-8?B?N00vS3lIYkRnbHpQS0ozYkZvYkFMZEx6N0haSFMyMlJBVGxiNVVxY3hTWGlE?=
 =?utf-8?B?ckpZcklhVGlrbXVSam9IL21oeXB2RXNHUExnanNsYzF4NXhjVGN1ckFnZkRa?=
 =?utf-8?B?VzNDZ0QxQ2FkM3NzcjNPemp1d0NJRllBQ2xPaUc0TnRjQWF0YlJiYjh4WlFP?=
 =?utf-8?B?eU1aZXdBQmF4eVVpVnltcnRoY3lkUmlEbFd4VllldWkyZEdWRHJVVzBIUDRK?=
 =?utf-8?B?cnIxTnl4dXhJelRVLzlGcllwZVJkRUpFSHYvTlY1cGtxOU4rWlRkdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <646F2350F5F0FF4182886C3DCBE26182@namprd12.prod.outlook.com>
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
	EqcGvkYScuK+MqQLxOqbvUnodjip3DjGBA18H7rVxA58W1JtExDWO6S4USL6YeuXSwywihIeVEktmw4/VE1aBJLxzJODF8DSlqfYt+8Kdeb/6FskqKvRFvcvdQJkhTWDGDowzkEvHH2ft7oPN6uvxauKAC7dp064FF7ZTOBlMReFIEZjvkaSIckOVT9q9xphCSZS6cTBrmZt2+JYcieQ/gMbzRfh6BO14S6wE/iOZQkXslWQ8IMze/+Eesnnuk1t19NWn8znHGnRKQdrs6k80f8AFb623t3oBnJYLtdZ5FI30ozUbgsUggtClz/xpk0Kag8a6UOviVEm6qwIDn0Cdg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	eFYqrPAemhSGxxxrv36gG7s8G14ZsgsboCPwf90Fb42TLtXbqfcJTl7kFbQXpyJZ5+D5u4iZSlM5nUHJQt/eNphJJ+10oygpbee1m62WOIc83ir/77G6HaLPjIrnRcaFdtU4zND1RJR2cd1819Fbr2XX/zCn/eFXAGQLcBTDDDRuNyFMl7RtTogOzg1pU4c6xWM6mivlJYSUCAxWfgFrpJdJ6HXDc0GRvC0hgW4v3p0FHcC68XL2kTszYD3ZcnbngXf1WRWyVF7gS/nfaz4E+cIB0CJ6xrsZfWpnQR1UYGVgderLoPW/z2QBBfeuF9vOmdkI+e3vg95HXW6BOpaSSeK9FEI3MMo1bcOSYi+MUP7BbC3Ee1So9QzHdMO1ToeH4hGXXsoomQBDzGLGYiaPyZ58WsTni/dCJjNZQdYsIe0/NtwQh24C2JULZf+joIPn1QalQB5H8SOupPDOAHr2JO6taKbRhqIxIBgZlchJ+lUkvaSLEwFTsMfykapnhK+duM+3Ym+qd3mQ1Cma9kVjZ2idbEP2vGY+iTG/yq5ZS4RdQ/C2GJXUETdrt2D+IOCNVN3/gDBqcWwzkhYDQy8C4zkFOZfuWL+OygzweUH+iLFVX5EuJ37tcFS5n2EuLnocquM0QBO0fZaNOGKPH4jo2A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a92a7c4-4e3a-45a3-8198-08df52585538
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 22:45:44.9796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kB/dppxoe240pZZJ+xudmquVk581hoboDIfcmRwJfoBLaB032YHjmsQ0WRg/lxFUxlPSnRszyIrae6BC7lwPvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6653
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b1342aa cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=QX4gbG5DAAAA:8 a=jIQo8A4GAAAA:8 a=W79rZ8JsdvZQ-bIloNUA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5MCBTYWx0ZWRfX0jQqkNbSIsbk
 iDBP/9jCdFVH+4hdoSIplQSMjFa6sM5d/cHusBfzMopoPbjwixY69H8ImLorpkkNwqmCySUpyuh
 VJy/2mzFSbdPv7MPCtU0/6AcSaMPzcWK6MKtsQZ+hx0BAeEx2A3cA4c0WHikLl8v+LQkwaGsEwq
 D0gmRDWDtfFgcjYw2ziFKnR74iv1bkly/NEwIbJ9yUjiEj2rUgM2kgGIXlrgSDyNoLWNCbpe4LE
 eBEVZFvX2amImGXASKohWnLI0DMKrkU/9KP8U26hpS+avhBenFp3gcL98O9E7GM7A5Y1A29zJ8f
 XeP14x4WG8+NytUtp+Ez/xailHtDjBB+KbonejJm10GkLXUkKE7iGiOi9G1wz/rF6tj6YksoaPl
 cnmgTuGQ8zgnd+juqUicJ50xk/wgXMQVV7MPuWsYxVNGFafPnlVP2EkyIjG/j2dBG8iy1B5T5QM
 XolRIKGp2JrRYLb2b+g==
X-Proofpoint-ORIG-GUID: lQ8jM48sfSCZqALgxEh20U8ry2nU6wGG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5MCBTYWx0ZWRfXwMF/sEGfGM+S
 PbJFR23oFuuSDjPr1neDVTSeZbAsne72kAVBvSFasS99FJJD2QChRtqi+Wq1c7gRWCNFeuHKzZK
 WBZq/rYjGh1fCXrItnTsDpx9HS5hSqE=
X-Proofpoint-GUID: lQ8jM48sfSCZqALgxEh20U8ry2nU6wGG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612040090

T24gRnJpLCBEZWMgMDQsIDIwMjYsIFRoaW5oIE5ndXllbiB3cm90ZToNCj4gT24gRnJpLCBEZWMg
MDQsIDIwMjYsIFNlYmFzdGlhbiBSZWljaGVsIHdyb3RlOg0KPiA+IEhlbGxvIEdyZWcsDQo+ID4g
DQo+ID4gT24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDU6NDg6NTNQTSArMDEwMCwgR3JlZyBLcm9h
aC1IYXJ0bWFuIHdyb3RlOg0KPiA+ID4gT24gU2F0LCBOb3YgMTQsIDIwMjYgYXQgMDI6MDI6MDRB
TSArMDEwMCwgU2ViYXN0aWFuIFJlaWNoZWwgd3JvdGU6DQo+ID4gPiA+IFVwZGF0ZSBkd2MzX2Vu
YWJsZV9zdXNwaHkoKSB0byB0YWtlIGR3Yy0+bG9jayB3aGlsZSB1cGRhdGluZw0KPiA+ID4gPiBH
VVNCM1BJUEVDVEwgdG8gcHJvdGVjdCB0aGUgcmVhZC1tb2RpZnktd3JpdGUgY3ljbGUgZnJvbSBv
dGhlciB1c2Vycw0KPiA+ID4gPiBhY2Nlc3NpbmcgdGhlIHNhbWUgcmVnaXN0ZXIsIHdoaWNoIGlz
IHNvb24gaW50cm9kdWNlZC4NCj4gPiA+ID4gDQo+ID4gPiA+IE5vdGU6IHRlY2huaWNhbGx5IHRo
ZXJlIGlzIGFscmVhZHkgZHdjM19zc19waHlfc2V0dXAoKSBhcyBhIHNlY29uZCB1c2VyLA0KPiA+
ID4gPiBidXQgaXQgcnVucyBhbmQgZmluaXNoZXMgYmVmb3JlIGFueSBjYWxsIHRvIGR3YzNfZW5h
YmxlX3N1c3BoeSgpIHNob3VsZA0KPiA+ID4gPiBoYXBwZW4uDQo+ID4gPiA+IA0KPiA+ID4gPiBT
aWduZWQtb2ZmLWJ5OiBTZWJhc3RpYW4gUmVpY2hlbCA8c2ViYXN0aWFuLnJlaWNoZWxAY29sbGFi
b3JhLmNvbT4NCj4gPiA+ID4gLS0tDQo+ID4gPiA+ICBkcml2ZXJzL3VzYi9kd2MzL2NvcmUuYyB8
IDE5ICsrKysrKysrKysrKysrKy0tLS0NCj4gPiA+ID4gIGRyaXZlcnMvdXNiL2R3YzMvZ2x1ZS5o
IHwgIDIgKy0NCj4gPiA+ID4gIDIgZmlsZXMgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgNSBk
ZWxldGlvbnMoLSkNCj4gPiA+ID4gDQo+ID4gPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9k
d2MzL2NvcmUuYyBiL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQo+ID4gPiA+IGluZGV4IGRhZjVh
ZWMwN2ZiZi4uMGNiMWIzM2E3Yzk4IDEwMDY0NA0KPiA+ID4gPiAtLS0gYS9kcml2ZXJzL3VzYi9k
d2MzL2NvcmUuYw0KPiA+ID4gPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYw0KPiA+ID4g
PiBAQCAtMTA4LDExICsxMDgsMTMgQEAgc3RhdGljIGludCBkd2MzX2dldF9kcl9tb2RlKHN0cnVj
dCBkd2MzICpkd2MpDQo+ID4gPiA+ICAJcmV0dXJuIDA7DQo+ID4gPiA+ICB9DQo+ID4gPiA+ICAN
Cj4gPiA+ID4gLXZvaWQgZHdjM19lbmFibGVfc3VzcGh5KHN0cnVjdCBkd2MzICpkd2MsIGJvb2wg
ZW5hYmxlKQ0KPiA+ID4gPiArc3RhdGljIHZvaWQgX19kd2MzX2VuYWJsZV9zdXNwaHkoc3RydWN0
IGR3YzMgKmR3YywgYm9vbCBlbmFibGUpDQo+ID4gPiA+ICB7DQo+ID4gPiA+ICAJdTMyIHJlZzsN
Cj4gPiA+ID4gIAlpbnQgaTsNCj4gPiA+ID4gIA0KPiA+ID4gPiArCWxvY2tkZXBfYXNzZXJ0X2hl
bGQoJmR3Yy0+bG9jayk7DQo+ID4gPiANCj4gPiA+IENhbid0IHlvdSBhbHNvIHVzZSBfX211c3Rf
aG9sZCgpPw0KPiA+IA0KPiA+IFRoYXQgc3VyZSB3b3JrcyBhbmQgbG9va3MgcXVpdGUgc2Vuc2li
bGUgdG8gbWUuIEFzIHRoaXMgaXMgdGhlIG9ubHkNCj4gPiBmZWVkYmFjayBmb3IgdGhlIHYxOSwg
d291bGQgaXQgYmUgb2theSB0byBzZW5kIHRoYXQgYXMgZm9sbG93LXVwPw0KPiANCj4gSSBkb24n
dCB0aGluayBfX211c3RfaG9sZCgpIGlzIG5lZWRlZCBoZXJlLiBkd2MzIGRvZXNuJ3QgdXNlIGl0
DQo+IGFueXdoZXJlLCBhbmQgZHdjM19zZXRfcHJ0Y2FwKCkgb25seSBuZWVkcyB0aGUgbG9jayB3
aGVuIGlnbm9yZV9zdXNwaHkNCj4gaXMgZmFsc2UsIHNvIGxvY2tkZXBfYXNzZXJ0X2hlbGQoKSBm
aXRzIGJldHRlci4NCg0KT24gc2Vjb25kIHRob3VnaHQsIGEgbG9jayB0aGF0IGR3YzNfc2V0X3By
dGNhcCgpIG5lZWRzIG9ubHkgZm9yIHNvbWUNCmlnbm9yZV9zdXNwaHkgdmFsdWVzIGlzIGEgYmFk
IGludGVyZmFjZSwgYW5kIHRoZSBHQ1RMIHJlYWQtbW9kaWZ5LXdyaXRlDQpuZWVkcyB0aGUgbG9j
ayBhbnl3YXkuDQoNCkFzIGEgZm9sbG93LXVwLCBwbGVhc2UgbWFrZSBpdCB1bmNvbmRpdGlvbmFs
LiBBZGQNCl9fbXVzdF9ob2xkKCZkd2MtPmxvY2spIHRvIGR3YzNfc2V0X3BydGNhcCgpIGFuZCBf
X2R3YzNfZW5hYmxlX3N1c3BoeSgpLA0KYW5kIHRha2UgdGhlIGxvY2sgaW4gdGhlIGNhbGxlcnMg
dGhhdCBwYXNzIGlnbm9yZV9zdXNwaHkgPT0gdHJ1ZS4NCg0KRG9jdW1lbnQgdGhhdCBkd2MzX3Nl
dF9wcnRjYXAoKSBtdXN0IGJlIGNhbGxlZCB3aXRoIHRoZSBsb2NrIGhlbGQuDQoNCj4gDQo+IEFj
a2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+DQo+IA0KDQpU
aGUgYWNrIG9uIHRoaXMgcGF0Y2ggc3RhbmRzLg0KDQpUaGFua3MsDQpUaGluaA==
