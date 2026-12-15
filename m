Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797297971;
	b=PdZSbOqthv2ScwLr3NxkzVLwMeVaU5kMWhWN03UUS8YW+VM/O2A3+XTMPlTyXK45nQpK
	 srnmrQ5r7HAJ9v0HlxrKoYcafZH94I0fvpM3jlOnggvN+MTBTBUeHlpm4Ze0oISpQ/aI6
	 y1GERBdO1HHTWDnyxgZS3o9vOdwTVUBkCM+bteNxhs9UxgBUWMIM6MQOpl8eDaRQDBgJs
	 ezuuZAgLcEofos/tfqw4TonzEd+oZTdhTRABAjZaWfqi2XRa42fX4d+iR/IkM0vuTNpqX
	 eYC7oIClRF+fmgBIxYH73kN0F9iLy35AvebBrxgVOLd/ddcwDHm63aYllmzBTklIgEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297971;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VoIaz/BpwxvDIjJtpK9KrktBM7YHGf8Z8E/5LGda4/Q=;
	b=rfgJj9i3yWU0N6KA4m5a3i0GI4Kjh6mFwBrvmn1PkxBT0OL4EVq6r/Yz63r3FMpq0VUh
	 IGWbcbyZuO4wBuyOzvA2MSWIQmrEki3Ak8EPyrw5L3y1ehPRiQHvw4WbT1r5ZFSGunfBC
	 /55oufMmPxJKxMCtmfTI7V8Kh9ATaffzMcsC1wJtOTqjpIBX5SGJpEGrk7ukU4KG29xAQ
	 bGOEupu2EGQbcAu6rL55XVPjp6NXOttEwx+s4MvjfIjZHLSS7Nu4s/XePmfyTTUY+NmVh
	 A6+IhzA39yuiEhHmNrB/yjOEJw3X4Y1bmCwXi547eWP3SlAJDJm8j2sRETuiZaiThuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=iOa2psMK;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Y2G+LWRr;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b="PwKK/AY5";
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A67606A31F;
	Tue, 15 Dec 2026 01:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=iOa2psMK;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Y2G+LWRr;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=PwKK/AY5
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN7Hkn1406427;
	Mon, 14 Dec 2026 17:25:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=VoIaz/BpwxvDIjJtpK9KrktBM7YHGf8Z8E/5LGda4/Q=; b=
	iOa2psMK1uxezZYe8lt7UN1sQaUtayJtm10bs4qaG9BrDkDqeEYrGRXheF/srLjs
	tw6aXj1S9nc1kM7vLrqXtloveEmSTqdNCv2R8Yjskk0VI/YyTBlfWVCnZm8SJknm
	zGjVVAgbNheWB6yc0/yz6DV/SCDKTQM0/YNMyFc5Fepd4P29Xe8ciPdxyxtchi/h
	6w9xzKIGOuTtEngV7Qe0NxrP5qjtbjwkJkwnLy5E3VN/ifl+zpUAkaimlO85yV3g
	aIEqqgKrSvSWBRkjTBolR26Pdd2D5NKiSet755uHYlCcXCEtvbgKeSooxkYAJCU2
	rDw827uLjF+/EatQpEDypQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jjkyhjuuh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797297953; bh=VoIaz/BpwxvDIjJtpK9KrktBM7YHGf8Z8E/5LGda4/Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=Y2G+LWRrGZxIO/4rOUoRchvctrA5JkZtiA3yw+bSiLVjYl4M/P7qsFgacQ5PXL6LC
	 4PuHw7QC2/EfQTLjVK4UBCrOjzFUhw5pPcovvShNVrTrjnp+GWxUkfmWMJMsvB0q4A
	 gaG7TaUbJhGpFTEBQIeAWecKZIKkaN3o+r2FYr/luJdK+tzAiXdMvejuiLCVdlEYqp
	 kxL9OcCZV+3C6owNMCqSwDgEZ1A7dFgZGmiYxbmBBnPKyLivo7H6jSWIrmDt+hi75m
	 fof9weoF9FPzKvzdkrqfNpPnE2BVgagZwfyodfXOGW1u9yS754Rjp5Iz+7ytwArlgZ
	 z8H4qNfMFNXrQ==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 15A724019C;
	Tue, 15 Dec 2026 01:25:53 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 94CC4A09EF;
	Tue, 15 Dec 2026 01:25:52 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=PwKK/AY5;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00403.outbound.protection.outlook.com [40.93.13.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id A9BB622044A;
	Tue, 15 Dec 2026 01:25:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W4Tl5b7f7MGOWCrvoEo/hElfFRU09q3kNgplLqh4NBHTnxC2KzTzwlysk97C20NC3WzjLFm/jEh/ud4wxZcoIXjfkO/EBSPdn1gE7IPVfL0fwam7u9asJ7mdfhk3Goe7crTSURctRCy69n2g9XB+COPeerVkf6pGXFe5TintnnVygsfnN1yMEmjkM4DUWJWYWqYQO5PE2imjRMjVktRIc9Ji0PA3JcziPIgOhCyzZGC0BfjYymeBI5ov6piXhb3pTSIkJBuCELKepe42uZYStFWimDJUNSlw9+unaNMxqLq3Hm3T9sUg8r9R1VOzA+fm/kZpdCRXvMT6koxpk2+viw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VoIaz/BpwxvDIjJtpK9KrktBM7YHGf8Z8E/5LGda4/Q=;
 b=FSXEyHO78kXwPa36BkxcfpWe/asLTJqO2Bt34mEFLbpfNsJWORMpuV0EQEzKJBBOmjqi48Tre75b35JmIkh2UdBmISKq6qaG8Hp639jBal04HDvr5NlYlBCn3lRPMjQqWs2EeUjuXN2u2DE8fYiQXLRs3OTZxUJW53uO4LR3cfcRIaRvigC6GZosbgceIjxxJOm2TGHahGoyWa5D5y105ScCszeecqDWI6XOZ9mL+5QJOCkBCTcwuLyBkENFymCvVHgoxy3pQBPlVDvhElxswgqPCCu0E1XFsfP5yAAvHonLDnA1PgHYT00mFM1MFEFHMAj80Rj/dXDIZsFl/ekO2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VoIaz/BpwxvDIjJtpK9KrktBM7YHGf8Z8E/5LGda4/Q=;
 b=PwKK/AY5P1SIP6wC+3KBMDL9aYRx8XJIGuB4aH9vpIu9ZODsFcB+WO4sQihfBQ1c7zl/hKVZmQQOlMVe0f72RtF2sPnY8EyuXCeLywUYG0fACCwsKBpmlf1mDxDS+6MMk9t+0yRye0f/L3Oe+x8s93R3383bSQ/4e06R+g3TYOQ=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by BN7PPF02710D35B.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6c4) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 01:25:43 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 01:25:43 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Minda Chen <minda.chen@starfivetech.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Rob Herring <robh+dt@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor@kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device adapter
 port enable quirk
Thread-Topic: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device
 adapter port enable quirk
Thread-Index: AQHdhtmJjeFS6v4G1EiCxqCPtNp1t7dcV94AgAEA1QA=
Date: Tue, 15 Dec 2026 01:25:43 +0000
Message-ID: <ayCUeOtPJBUkxgOK@vbox>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-4-minda.chen@starfivetech.com>
 <ZQ0PR01MB1111ACA8CBB2E7555F04020CE6502@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
In-Reply-To:
 <ZQ0PR01MB1111ACA8CBB2E7555F04020CE6502@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|BN7PPF02710D35B:EE_
x-ms-office365-filtering-correlation-id: d5643fdf-b96a-49dd-4e80-08df5a4a5667
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|260925021911599003|260925022911599003|260925021311599003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 jxzTk9BFoooSFWvJr9ze1KJjn9UgFIT5wZcF9eJYcOboU84v6RMsuMzIbzSae6iZjmwLgx9ggdHzeIBpVSzsNBzy9BIyUBFRwv0gu9LD7DPEYBwtbumUsmdQMu75cJfG/0kw1u1IUes8swj2CZn5mwQaKOZYEQjk69We5YXhJk0yT5OIOjM6O2yekNdKRVVBDzPCeT68WjipY4W3CxXC/UbbctB3XCQpXmQUNZ+JhLcQN4OexgZSwY95vTfES2I2z2YFIjBVyVuqx8z0v+E+JDdCDK283cbekWu/SEO5u0iqdWw9uKVZSue1NvNnNXcTam/EubmkgRv5QBSHRlSjUbzOXuKPoFLrkfsYOwCmL0Eiy8mMj/2wtZRh3hen7zqn0QICrRhhxin9YBCpKYjKmNmc1Bvc3AbUEbuKSBGehLUpIuJ7GiTgC3cHrdOgIo7jGWS9jI8AK2IyYTj+uaeaI9zzbWxfzDfqT504zERNx/LITfBW1KRsWUOiy3w445HpbQc5od2J+IcWr8j16EcsVkLummuZuNVemuAW+pXZDPE4u8Q53oWcgFlHxiZRNPwBLLDOAVwQELTq2LFzIUD/mQpP2h03LJnIpdGYILJlYLyyzqWZwIs32/RhQNnRTQcwxTnuriRQl7RvcsJdEBkdLdGYrnV62GAKMJgbcBMOcQOmew96a/0EwQv+mgjEbtcL
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OE5wQk9VWXRpbzZPUHJBL2hkcENuUlBFUjkwME1oVk1WRkgwcWpBTEhBclJs?=
 =?utf-8?B?QVc0REFBZE1vQW1rdkZZVUNxakdDZkZVRTh0bGp6Z1F1R0JJUnppZ3RtTTZq?=
 =?utf-8?B?WG5nSytUWmVmcmg1OE1CZ0NIaGVNMHhZWi8zbXU0WkZld3I1bWhZOGxXZ1oz?=
 =?utf-8?B?WWM3N3hYNGh5ZXNKaUxxSEQrc0R6MEZtK2NDMURzb0xxaEM1ajlsa3pNQ2xK?=
 =?utf-8?B?TmkrZ0xQV1UzRDdFRVFtUk5DWm9vVEhHUzZUTUduTmxNOUMzbzgvVlg1NWpT?=
 =?utf-8?B?UWZpazNjclZMSFg3RG9pL3E2MEw3aVZBWDd4MDMwOVpScHVwZHR6a2dLMld6?=
 =?utf-8?B?cWtHNy93TnpCVENzRnJQSUhJSW9OY2JyMFlNU0FoVVZGQ25Fam5nUDVYcWRi?=
 =?utf-8?B?Y29pRThJVGVOVysxK3NIbmg1NWZVOXA2K0F6TkFIQVlSaUlCUjNVb0hWNzlJ?=
 =?utf-8?B?bHFtOWVuNzdYYVRXSVFGdmhxcWF5eEFQWHlZb2MzeHpDRXZyUmhzUGpYamxD?=
 =?utf-8?B?Z3pPVW9tSStQUnUyM1ViVEF0Tkl4TXdqZ0tFL2YvMi9vdysvaXNIdjM3cjJz?=
 =?utf-8?B?TmdzU1RDYUlVNXJqb2EydkFJaVl1Z0J3TVlrTVhneUZXREdVcFFVNU1mRVRI?=
 =?utf-8?B?Z1JLUGROc0pBeExvNktzMXlCRXc1RlhudS9wanlLalhyQTFsUFdTV2VFaWhY?=
 =?utf-8?B?TDFBc3k4cUt0Y0JTTDdWYlRwRzV3ZVJ5OVA4OUpvdDNMK3Z5OVIxMDRUR21S?=
 =?utf-8?B?TFEzRDBybmJrZ2lJVVNoVXhCSWNveXRDd3BNSE0rdEhjRzdvMVZHRER0bUU4?=
 =?utf-8?B?b09MZ3BtK2VBNUZLSmtYRElqL2lzRUF4WGxrVklxL0l5TDNERFQ3eU9mVEhx?=
 =?utf-8?B?aTJYb0U1SlJBSFVNZE41T2tJU1RXVm9sQisyL1hFZ082LzFwZ2VZYjZFQ3Fx?=
 =?utf-8?B?VkVjcDJTeWdpK0dycm9LVzh6bWVIUngvQk1TWVNDTEwyakx0REVhREpZYktB?=
 =?utf-8?B?UWp2ZFh0SzJpNWRLaHFPY0UwMm55QStUV3FUbWQ4K2gwUVdkRkI4OXNraWNh?=
 =?utf-8?B?S3p1dmZBMjcwbWFWdVUzWjM0MzFaTVZkdUpQdStZbmtCOUdObUdMRk53NjZh?=
 =?utf-8?B?eWpxMkVrUTN6bWhzWFVKSWFUc2ZMdm5sV0ZNWVA4SFhFdUJKdDU2U1Z3RUtQ?=
 =?utf-8?B?VHloZVphdUtIbXVSem5DaHpvZXV3SlYwNnpQd21vK0gxblNKSGpNczdOS1Np?=
 =?utf-8?B?M2Q5d0w3TC9TS3REOXlPbkJ1QUNGUFQ4RmxSSXEvVGhZZ2NqMDlzR1pvWGxz?=
 =?utf-8?B?TmZtUzJ4ZHhCNFVGVVRFZmkxVFB4OHJXRExpK3d4UDhVblYrVkhYelJEOVdO?=
 =?utf-8?B?ODF3ZHdobzBGOEE3K0lvY0FBVmprYXFIT1pBUnJsM3pTUGdINkptTTZ1QWR1?=
 =?utf-8?B?NSt3M0NWdm81UnFpTEEyMzUycjEvWmpkMjloR3JKV2w2bUhOVndobUVqMkdG?=
 =?utf-8?B?RFNSK0JBK0xzYmV3dUJ2Nktyai8xaXVPOUZhVks1UVBTSjB4OGVRZWpDN2Na?=
 =?utf-8?B?ZFpyaStzNjRRWUpja3laODl6SE1ZVFo3ZHUrU1cvZk9JcWhlQ3FKYmxmdWs5?=
 =?utf-8?B?ZWp6MnVvUU9XbmJMNCtBZGVWTmxLMlpaODI1QXpVa2ZSWGNvbjd0S3dZL0NN?=
 =?utf-8?B?OGR3akk1UWlLSThHV01ENVBhLzB5REtCNmkxb1B4Y1N0QnV4WGJScnhVN0NZ?=
 =?utf-8?B?cXpwOVk1eEN4M0NVZG9WM3BBOXJ4YjdiUWhheEZXZlk4RUdCK2hMbnBTcFA3?=
 =?utf-8?B?SExTcFdqcS9NdVY4Y2xOQlNyTjNpcHRXcVJhZU1NYjdoKzV0Uk1qUnZHNWhm?=
 =?utf-8?B?ZHd6UTVvcDdHK2JxT2ZOaEJ3TzlLMWlndy8zWUJnMFdPSVVMcmVZYit5dVVK?=
 =?utf-8?B?VEdKS1paM0tvS0prbVdWTHhBZnRPZUYwNVQvU0FFbS8rc1RZSjdDN0M2YTJG?=
 =?utf-8?B?Mk15aGl6SFFnSGZVUDVQL00wWlZtZ01ITnI1Qkl6WG1TVUNMT3R2R0I1Ty9T?=
 =?utf-8?B?OXNEeDRiQUFlMm5HOVg5cU54YXlHYS93bXBXZmdFNmRBRHFNWkhBem05NWFL?=
 =?utf-8?B?Rkdrd05TT2tSOHI5b2gySDE3dFJ3TFBwd2lTd3NhZTdUcEc3MWRleTQvMTU2?=
 =?utf-8?B?NUFVWXNiY3FaV0tnbHdLTlBzdlBCQlBMdWlNeWd4enVVdzFPNE5YaCsvM3Ny?=
 =?utf-8?B?Ukk1TlAzSzM2Zmorc1psZjQvZlZXTURudGhUdkdrMTloL2dXY0VwTmdGQ054?=
 =?utf-8?B?Vk9GQk44R0RtR0MyRW9KUDZkUjBUT1hsRDhPdGJXQmlmdHVrekdXdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F90450F983CAAA4CB77D3FDF3521FDC8@namprd12.prod.outlook.com>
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
	mkH+4DWbqbcHZNnBzLVmbC6bNeqltIlvyFUWlaNOGXtL1sACxRI5X4RzTFmU1/6sjRwus5s83R7I9Fwg5JgXqp4G73QueX2rsY3AAFKWM7qK/ejKZ6iDxF1/qXoH/ME0H2i/DlOyej9DrwtHlzF1p7DYctAWdDmdQEayGp4M5Xl5KFebtaQLVyVI/igIvjXQSu0PW3ay9v1rTUZNT7/ZW7yceUlyTQ98mn85WZdD2Fq/x+1mrrriLtlnuW3YbSksizFu//W2nn3JMhGXYCCMaravNyJw4OJlGbhALjVytSMiW4LG1kNJ7u20S+fyL6oNNyhkOfevfH2DVN7ccxTA8w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	bB+6r+hsT1HliG+NK259MkYKELZr2JybncJlhXL8/ZGUrsQT7grdLkQw39yZdwd2Q+5aj/GSf4ocQv0X64SS/++7N9hwKe4ruzX2MorobDRRkaqou5WjMrY7VPgucned4ehc+BnmC0SQo9ZW/5bxuiDAZOGXq6F0rIEBvIrtQ96D4m/Zjg/IMRUdHPjH9EU58elIR5Vc2QE4mA6jSD97yjmqZKY9FpJeLZMck6lsKFqLu+QnIddc1emLrfb3ozxF90P8M8OrxEWVu0QRzPjiEaWdL/SEv3fCL7U77xT6xJ2RdWSBD7JGfCUUoHp1/0uJk1FKM+NyOgzkzB9PwoUOdpr0/b8Wl/wkNT1105IAdcpbd7eeyd5twhpuTAfkiTExGRlCoQ8laNB1ygfc1taAbmtaqEded1C4ld5IYUTsIzSoLiu93wZ5FdXDbzP6MIVGVMPJbYPBpKH1Xvx1/cZjNDblAR38Ee+S99QHrfVZJKc9AnA8kTxQj1C7JVHRb+56rPqzsjfGcmXTDoWy+yEihHFruLMASsFdVaGpyae4vKEIO+XtA6NQhxSqb7pucgWcByzVxtlthyTHkDMUMBscKpvXAwoFmQaFYtrGjEeyOuyL7Ht/8Z3RLeoQNNOWnhJUtpjw+WNN4OjPqecyo+GJIQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5643fdf-b96a-49dd-4e80-08df5a4a5667
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:25:43.3252
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RRPQSW2G0ZE4HjLNPPmrGitw1EsPEQR5pS1AFPrhGxWBKqhaEsUAyLbhZOtIQyRi+VsTn0oywfnfNCk6JcQvYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF02710D35B
X-Proofpoint-GUID: UllCwa9Ru5DOdGQnrQof9_HZQMjTaWtd
X-Proofpoint-ORIG-GUID: UllCwa9Ru5DOdGQnrQof9_HZQMjTaWtd
X-Authority-Analysis: v=2.4 cv=KftHIgYD c=1 sm=1 tr=0 ts=6b209721 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=Bq6zwJu1AAAA:8 a=uDqZteJ-FJioMH51lgwA:9
 a=QEXdDO2ut3YA:10 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwNSBTYWx0ZWRfX2PP01q3iCi2z
 M+Vv5s4VoCVoWyCInfa4IZtGE3jQtrGpad2wJRyIfSpjERlSSpyXSeiIiLBUMA4vsKe6mb+hnqv
 XqnJMHmc0//HLjR5uuFMwGF2ytkJYHU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwNSBTYWx0ZWRfX8SQ9f5GXjVFd
 2gu0qgyA5h33o+cQoSlihY9jvAe3w4m/74i7QEv0NbjZa8IKwnAgH6Rv4NYw/8UCRPkc2i1hkJf
 UWStLhcXFGA5SsC0duT87bL3e7UFZzxwitXfuUrHw2gRd9djQvqGyIyb16yecRC/NC9B0N7Y093
 DaU2oHskA/bQs20Yp/MFf5ZWEYpnY1B9ulXZLq6eXJenqjl13IIEP3U6Zm8+73Q1PCfZpL6g4XW
 luHsetp9ktElb1EoQc/zEF5cKWA2OkfCzA3ulr570fCZDeQPCnv/32BKt9KC8foYjFWeKkqR8cX
 5wP9ejAgU3+uAGedbvk5CQSV8xIdiZSuMTcN6YCpsqS5V7dsHOP7N+F7Hmu91vJFzKdrbM/7eTj
 cBrtM9mDdrohmmrR2ArLzvoTLbNAYadYYW/W+dtyUlKkTDiouxpBOLfDKbPXk79tEH/UiTDFjyp
 ur77ZPN96LFHM+hR4Iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1011 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 spamscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150005

T24gTW9uLCBEZWMgMTQsIDIwMjYsIE1pbmRhIENoZW4gd3JvdGU6DQo+IA0KPiA+IA0KPiA+IE9u
IHRoZSBKSEIxMDAgQk1DIFNvQywgZWFjaCBEV0MzIGRldmljZSBjb250cm9sbGVyIGlzIGNvbm5l
Y3RlZCB0byBhIHBvcnQgb2YNCj4gPiB0aGUgeEhDSSBjb250cm9sbGVyIHRoYXQgaXMgZXhwb3J0
ZWQgdG8gdGhlIHNlcnZlciBob3N0IG92ZXIgUENJZSwgdGhyb3VnaCBhIFBIWQ0KPiA+IGFkYXB0
ZXIuIFNldHRpbmcgdGhlIGFkYXB0ZXIgVVNCIDIuMCBwb3J0IGVuYWJsZSBiaXQgYXNzZXJ0cyB0
aGUgY29ubmVjdCBzdGF0dXMNCj4gPiBpbiB0aGUgeEhDSSBQT1JUU0MgcmVnaXN0ZXIsIHNvIGl0
IG11c3Qgb25seSBiZSBzZXQgb25jZSB0aGUgZ2FkZ2V0IGlzIHJlYWR5IHRvIGJlDQo+ID4gZW51
bWVyYXRlZCwgb3RoZXJ3aXNlIHRoZSBob3N0IGZhaWxzIHRvIGVudW1lcmF0ZSB0aGUgZGV2aWNl
Lg0KPiA+IA0KPiA+IE1hcCB0aGUgb3B0aW9uYWwgImFkYXB0ZXIiIHJlZ2lzdGVyIHJlZ2lvbiBm
cm9tIHRoZSBKSEIxMDAgaW5pdCBjYWxsYmFjaywgYW5kDQo+ID4gc2V0IG9yIGNsZWFyIHRoZSBw
b3J0IGVuYWJsZSBiaXQgZnJvbSB0aGUgcHJlX3J1bl9zdG9wIGdsdWUgY2FsbGJhY2suDQo+ID4g
DQo+ID4gU2lnbmVkLW9mZi1ieTogTWluZGEgQ2hlbiA8bWluZGEuY2hlbkBzdGFyZml2ZXRlY2gu
Y29tPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL3VzYi9kd2MzL2R3YzMtZ2VuZXJpYy1wbGF0LmMg
fCA0OCArKysrKysrKysrKysrKysrKysrKysrKysrKystDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA0
NyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvdXNiL2R3YzMvZHdjMy1nZW5lcmljLXBsYXQuYw0KPiA+IGIvZHJpdmVycy91c2IvZHdj
My9kd2MzLWdlbmVyaWMtcGxhdC5jDQo+ID4gaW5kZXggY2E2OWFjMGViMDdjLi5lYmNkNDM0NDJm
YzQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMtcGxhdC5j
DQo+ID4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLWdlbmVyaWMtcGxhdC5jDQo+IA0KPiBI
aSBUaGluaA0KPiAgIENvdWxkIHlvdSByZXZpZXcgdGhpcyBwYXRjaD8gVGhhbmtzLiBJcyBpdCBv
a2F5IHRvIGFjY2VwdGVkPw0KDQpIaSBNaW5kYSwNCg0KTm90IHlldC4gVGhpcyBwYXRjaCBjb25m
bGljdHMgd2l0aCBHcmVnJ3MgdXNiLXRlc3RpbmcgYnJhbmNoLCBzbyBwbGVhc2UNCnJlYmFzZS4g
SXQgd2lsbCBhbHNvIGNvbmZsaWN0IHdpdGggbXkgY2hhbmdlIFsxXSwgd2hpY2ggcmVtb3ZlcyB0
aGUNCi5wcm9wZXJ0aWVzIGZpZWxkIGZyb20gc3RydWN0IGR3YzNfZ2VuZXJpY19jb25maWcuIElm
IG15IGNoYW5nZSBnb2VzIGluDQpmaXJzdCwganVzdCBkcm9wIHRoZSAucHJvcGVydGllcyBsaW5l
IGZyb20gc3RhcmZpdmVfamhiMTAwX2R3YzMuDQoNCkFsc28sIHRoZSBkdC1iaW5kaW5nIHBhdGNo
IDEvMyBzdGlsbCBuZWVkcyBhbiBBY2ssIGFuZCBLcnp5c3p0b2Yncw0KY29tbWVudHMgb24gaXQg
YXJlIHN0aWxsIG9wZW4uDQoNClRoYW5rcywNClRoaW5oDQoNClsxXSBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9saW51eC11c2IvODFhNGVmYTIwNTM3ZjllMTM0YTgyZDQ2NjRhY2RjYTczNTI4Yjhi
Yi4xNzk3Mjk2ODI3LmdpdC5UaGluaC5OZ3V5ZW5Ac3lub3BzeXMuY29tLw0K
