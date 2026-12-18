Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797553390;
	b=5NcgtR5MEufrM8HNJFpS6a5r+hvUiPV9bihiYGTAGzWNVhOzjl+Lt2pIdGwcJ4PUeXmT
	 0gxfRHTEcWfc8r9UL4Xd3BrQ2Zrt2IRZ7y4tJByVl0PKPO6YuX4FLgwkRg+ynYPKcCNDp
	 z1JM8kqEI03LFiJI8jlEysVIDihQUmXWWG7IhJNWPtTWbmlJB0uOgl2EoGUjUFEeG7cqh
	 BMbVButk5a2m7Bkpq9MBGiz+Quo6HO/jgxKo0CDF2gByXez7PSUK2lHBc8QZ2e5uwRRM0
	 OsE0CO9vvYjx1VwSeYIgSEUlRzB1PUQMdzaT1xM7OMYipWedKXx4faULgUA/z+X048g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553390;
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
	bh=O/QvWJ7mjUfC4SeGuLO6709FDOJymQ6Kh09XwfFGjvc=;
	b=Qqj6y9ZED4+n9qET0RclJjO8Sw9DDj8r71d4crZa071u4bQeYOy3atIVHykZnUs4DTQR
	 LRf5WsvcL+FdTMIjTdlxm9x4jOg3Hm/uiBXnpvbnsi3jUbp6BHQUxWcROoiUQ6tmyYwog
	 eSJzntMLql9tLLWOZjMKPWrKs5351fukW1fgKMiKG/yIbosQjbBYe5Fquy6TOtqYTqUes
	 Cah7VPAGPakyhn9ZNT60BxjMhwFp4n/vOxKDeRwVBoUHrlEyHaTKQj0f9hEOWrkx3W4E9
	 NnEsu6o9DJhM2mnoLxJAN4z1IUQsCzbxbc6OW00Pf6rGK+hJSSSnZc19zY7qat8Lvqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=TKYNRqWO;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dl497unC;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aq2XMMNs;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B83606A31D;
	Fri, 18 Dec 2026 00:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=TKYNRqWO;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=dl497unC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aq2XMMNs
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNsc8B2967562;
	Thu, 17 Dec 2026 16:22:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=O/QvWJ7mjUfC4SeGuLO6709FDOJymQ6Kh09XwfFGjvc=; b=
	TKYNRqWO29wDaUQHqMHfxujktm8PFiN0AQi6Dfy0sEkD9w+JBqhu1RgtcaCjq0c4
	otBW9oxDBgNJ+x/MIqH7cBmxNnDXj1RHk0Pwth3KuRheZUJrGynUk4SX+Vp6tcrJ
	EoiKG7xG5fAQUtXkUecGnf70ngNLMULTup8Mz5LSKn0Ppz7XQLy7ofF/arOmDARV
	Wjnqodx+1QDRbOQuZFeKPbbst961cS5Jt1azpdf/qPEzolFNP/7QCqzQYp3U6Hnz
	Tdkg2ENk8obWjkih+aFBEpZfO6Znh9i8v5Qn5CWUuS683+4MD4jAjxZUt2r9pNfp
	2N4iZw1pe1UJRtJULfNKjw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsjqr7sx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 16:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797553363; bh=O/QvWJ7mjUfC4SeGuLO6709FDOJymQ6Kh09XwfFGjvc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=dl497unC6Q+0ZC6SmVUPXIX/6isnBZohxJJbpqFNXisNZ9P/l7XLCpp1Zb2JrnfHw
	 NPa8yBie5ogtt6AnJDkoo4jje897ZR04kL1J1N7Lfcs3YPYEoRBtU+7Owv8upreVGz
	 PYikQzbmRXnrFZBEo+0gw90uh+TRSaUW0gDB8g8vbe0hrna22/l+oUYI6kkJAIwvpE
	 k2XvnNMJ+4QTdPCNS8SYn+hKBZu21+XPyOOrtg1FpWU6NnjK5iKuWorCiebjlF0zwK
	 a+PEIMly3EBK+ZgKBIXf4c7DVTOffqvMOdsCQ7koLNeGAIadFLfX/9D2CbL6494nPH
	 37ZbjYC7DrefQ==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id C43F2401E9;
	Fri, 18 Dec 2026 00:22:41 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id A6F46A0082;
	Fri, 18 Dec 2026 00:22:40 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aq2XMMNs;
	dkim-atps=neutral
Received: from BN1PR07CU003.outbound.protection.outlook.com (mail-bn1pr07cu00307.outbound.protection.outlook.com [40.93.12.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 204284034A;
	Fri, 18 Dec 2026 00:22:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RH15mgO795DxOliAZs2L9dZfQbK+3nv8OFxdwxvXUM4TXrz0QmNxeUDwq4ILyw6j8blMharBdX+YUnn8ozU83FQqAudgyhR9gBq8a58659mspieKM/9o2lYGfYtRzuWWRmeig1gcQ5bt97xwm1zjiSCHs/ZCxLMBy/sNAFbeAnRAt4DF7ySzBHrvKFMTmWQs9CqtPovyqt+QmfJT6Cmug/lVqGur7kFLnB8OT7AiYB/alBE+W5VnEz8t+2ESOyxkRB2lTUQdcEu6JCW+nRNcuzaNgp/4Qm8GGxfdS+/hiRRpOtflNe/fx2pLUPYMizH2ZknN1GvXv4pjIK33tJbHLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O/QvWJ7mjUfC4SeGuLO6709FDOJymQ6Kh09XwfFGjvc=;
 b=XWnB+ft11qA76CtqVeuu2HVAJ+5YxP8+zVQSsFoYhrL9k93qjVqvyfml7pj/oIOWCwHqm1c2ZotPiPbs8EZozhWowlp0TUHajlHkdpuTPJsIyidV824umt8z3Gi5z8AFIf8qaI3yU2VDLXaqHc6qGpjRz3IxDKu36v4EhrubgsREpZu1UMyWMvrsi4X3lMzg2yDdG5Vl2dbWLCK91n4jARvx17i01J2C/y5IJS5PkvodEkDV5djYd464E77sfM7IPdjGRNJrmVpo1rFjolH+dshdeKORxkQ+Zz4GQKyJEeXtHNjomAPm89eIKIbqr/bduUxoV9pC2wtpzxR+cr2+UA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O/QvWJ7mjUfC4SeGuLO6709FDOJymQ6Kh09XwfFGjvc=;
 b=aq2XMMNskOGDKJLu1Wy46X3Fl9sTCm0jmvTzwPCVceTrNWWxLgN0AMVrZeOOHGUnfRj5Ir4e21LTrfpMH6Xvuhw0CSYG+ojrD0vbAzS/pHP0lztgbi1QTagsXdH9y0vPreiiFTVebsUFfFZD3n9Lqke9pLadCcjQL/K1sv/eO6s=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by LV8PR12MB9713.namprd12.prod.outlook.com (2603:10b6:408:2a1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 00:22:31 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:22:31 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one HS
 data bus
Thread-Topic: [PATCH v17 0/3] usb: dwc3: support two connectors sharing one HS
 data bus
Thread-Index: AQHdgGnQEvA+1LbzyU6IrAVgp4MTRrde2XMAgAC0SICAAn0tAA==
Date: Fri, 18 Dec 2026 00:22:31 +0000
Message-ID: <ayR69kwk7o5kTlHi@vbox>
References: <20261130012603.189458-1-xiaqinghuan@mail.ustc.edu.cn>
 <ayHJ_BFwMt5vPJWV@vbox>
 <179741651757.1960954.16349034616052317199@mail.ustc.edu.cn>
In-Reply-To: <179741651757.1960954.16349034616052317199@mail.ustc.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|LV8PR12MB9713:EE_
x-ms-office365-filtering-correlation-id: ae58d5db-86b2-46b9-b110-08df5c9d0177
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|56012099006|11063799006|4143699003|3023799007|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 sWQJl5EzhD5Al+EgpfQzzoqxPtbcaoqb4Gw1XLY4hxpPyKM3dEBRvDtXT1SHi5hGgEqQfqEx2a014RZDqcEniLFgPRgr3CHWQSuyCXIAjkO2pncDLpFsgREyNcOoEmdZ05bIcWqIZ4biLSjcLQf5gGUQwnjoukpT7nn6kgcATs07mCpr5A6SvtZedw2G/SRO6w/7Lanhpi0RsOAKRpjsaZ6hsHpISuXuJzs9HAL+Mnqaq7/cKGZ4BDtjcHhomzdCnDUHHJq7q5IiJoXhXRTiUDj16/AR/m6j267TeGCEF6ayv48na8yfHsTPH49alyCiSihK99liPDIGWD2MPz/2/VrSBaRrlZta+aWAeN5pydkELgqC9fk9CQo+/4f0ZW0NLEmuGnpQL7t0cM6INoGoFg22E4OTjk2EYgncedxFPcmoMBtRiM91Uu+MCYZ/v4u4G13IcIMjPSZHWsSCUDwfl8+ux7mNyrCi+IsT9grYkB5krN73xHSswKhaCOFOV42iG4X2vZsYa08q/9VUJ6L9JMewWbG9/jPy+VC9OOCDgzGHAL8w4Ee0+gVj5TAIhow8vM7gq/lVXmNoWrTwSDpRhCESDAlZpUuVpYwrjgg4nKE8Ja2eJ+SuJYvRvYG8xtCOUlov/l2cAIawehzS3k5KZaW/H04+BD9M1po7q923LEKXG/ITYSdXgR+6EngiH6ukNZyCuhaeDZNlJ5e+ekiVaPjGfzEkHKKk/u5dXDvauO0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L0laVkNabWI0UkdMdWUvRXJibFpJNzA3QXM5Z0lRR1gzWGRDQWIxeXdSZURP?=
 =?utf-8?B?V09YTFV1RE9UTFdFeFlMSVRJUldYdkY1UmNrOWhObzVVYU91eEhNTEtsdUxH?=
 =?utf-8?B?ZHB3OVFiTHJMZUV2OG5YSDdYdmdmYWlZVlRxQnF2LzA2UndnUzR3Nkg1RVpo?=
 =?utf-8?B?M2Y2QU1KTlRMeFVVSVNPNUgvQkNVYWh2TXZ4R09DUml4UXdZM0FNL3pBYTFO?=
 =?utf-8?B?c3hCbGpXdk5ndGs5UVN4cHdGVEVFLzYrOVg3K0JtTnV2R2paZGEydDFNN2xX?=
 =?utf-8?B?L3JnMnhWeUQ5YXdVUkNsd0ZyS1pvTG12VUg5K0UwYWpHaFFvTUVmWnpLQ3Zt?=
 =?utf-8?B?ajdnM2kzZXdhbnY3V3pOVi90WmpjT0N1Y2VheWkrYVZuV2kvWGJIdlduait6?=
 =?utf-8?B?MjVicFIvTHozZUtPK25TbTZzUlB4bHdPVVhtZlRtU1pyb0xsU3lzOG53Y3JT?=
 =?utf-8?B?NlpGY3F4YTZqRkxlcUtTV1pxLzdJT2x4YVhadmtYd1lEQ01sK3FJSnZ0MzZ3?=
 =?utf-8?B?YTFOOVhzaXloSEozNmxza0RHdU4wU2hWK0pRbktnN3I0dWhRaEs0K2l4alp6?=
 =?utf-8?B?MFpBVlhlL08zWWhERWRPbVJTb1RrVXJHTXBYbWxxM2MzSmxXSDdzNzJVcXJ5?=
 =?utf-8?B?VEJWdlk4K1BJbFJpdmFwb2NnLzV4UEJtelZ2bnhWakNsQjR0NnVKRmJwUEUr?=
 =?utf-8?B?OXVqeGd3cXEvVklFKzN0ZEpoR3dzVkM0OEU3L2F6clJhTVRBQXo1aklSYm1o?=
 =?utf-8?B?ZnIvcUNrckNHaVBTQnQ5YlBRMVh1V3NZZGZhUFN2aUhVbVFoUEZYdWplWDFH?=
 =?utf-8?B?SWJ6TVdKcmZwemM0ekp1VGxRbEcwR2QrZURPb29XS2FhL054Y2lwaFVwTjNx?=
 =?utf-8?B?TzdOaGNENzVJdTJkbCtDWDRsZUQvOUVpamNhMVJaUlBTd0Nsc09XQmFwVTEy?=
 =?utf-8?B?LzdmN3VoN09sSUR4MlVzUmRCVmFuYUFaV2NRU3Z0TFZ4cWFTNE51UEZGN2VC?=
 =?utf-8?B?V2d3eGcxUmRxSldKYTNzQU1nVm40SWFJRW9DdkRJMzduVzJDaHpkZFNJaXN4?=
 =?utf-8?B?QnRWaDB5cGZlL0xMWS9OTUlqc1ZBL2hkcWxJY1BUaE1ieXV0eGNWVExDTzNJ?=
 =?utf-8?B?cG9Pa04vcE1KSXB6TWVOSG4wQnRmaUZDUm9hdU5leUdRcmx3b3RWZHNOVlhj?=
 =?utf-8?B?OWJiZWZuaittQlRmTFBHNEJrNzA5eFM5Q0YvN0RpZUhmMy91eDlSMnltb3B1?=
 =?utf-8?B?cE9qQzZPaGRYVXV0T1ZKWUZOSFUwSlB0OVJ5QW9FaVFYdGt1OVZCOGlnTmtB?=
 =?utf-8?B?Yjh3Mi9RU09tVUlRRUkySlI2amY4LzMrSmRvN1prbU5SVGFNQWJ2dFZLaEkw?=
 =?utf-8?B?bkdEeGZVTWMwQ0hFNE5nK0RSd2FmU1B6WFgxdTZDb2wza0twL1JCZjFxSDdY?=
 =?utf-8?B?TUxhUExZdlkxN2hQWGtQc2kxalZSTkRIOEZOOWtibmpxS3ptb3RkNWtXNVZH?=
 =?utf-8?B?VDZDWmg4UER6amY0UHdVZ2NmeURKNys4N2lYTldlSTJOTlVLM3ROTUFPQkh5?=
 =?utf-8?B?UDA1ZXJNblpJelZrMkd3dGk2ZVNzSGVNZ21JTkNPNTRMMVJlQkxmaXBHNlZs?=
 =?utf-8?B?M2p4ZG9KZjV4T0FEM0wxcEcwTU9XY3FVdTB3UExBOTd1YmcyUm9IdWc4aFNx?=
 =?utf-8?B?V0h5b0JkeWs3RURQTVVwVkJ1NDVhRHJDdExwcTB5N1YvemZEdFExWWxpNFND?=
 =?utf-8?B?dG1hem1tVHRXNFd2VVpRWXlLZE5WOEJGQSs0c2hpV3VsYnRlelFGNkVWTHdR?=
 =?utf-8?B?cm91R2dXT29Eakl2UkR0bkxvUktIQ0ZJd0RmNzg0ZW9Wb1c4QythZS9qdjBG?=
 =?utf-8?B?MHJxNXdPQXZaMnZDdXROWU4zU1hzc3FjVHM1dGFhREJLdVRaNEg1K0UyZUEv?=
 =?utf-8?B?NHMvUC9IZlhiRmszdERucjlCT0hHdnJ3MGN5OW43Q2hQeTRGL1V5K3kzK0RO?=
 =?utf-8?B?QjhxbVU2WjRkRm0wL0ZVem5yTEFBVkxFQ2ErcytvRzdBQSs5R0s3YXd0THNX?=
 =?utf-8?B?cUZvRURNajRMbEFlanl6M2hwLzludFlpa3hoU012WTRqK3dSWlM4Y2R0NzI2?=
 =?utf-8?B?dXBzVGcvTS9pc0ZBSVZaN1lwWXB5ZWJEVmdZaVMwTlhmNWNQMFhNUnFsY3hr?=
 =?utf-8?B?WWZMazRDQVIwTWNFdGp1dHRIKzE0czErcUppUEY3cXp2bDNhaHRYbWEyQ3FL?=
 =?utf-8?B?RnhGQ0Foc1FSVVZFaVFXWnVHd1hPZ21PTFB0UUh1czZlMXlUSHUvNVRaZXBY?=
 =?utf-8?B?TzNrNmZUaGVyY0YrWENEbGNsNUViYlVZdS81QzhnMkdnaEEyTkxYZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <410D584FF93BF44993A84BEBF1CD0B4D@namprd12.prod.outlook.com>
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
	e4DWBEjlfvVMkGdPCChMeDPRlejn5ypFjw4XEzldxYPeMxynvoyFQEv2KKFVDiyU8rNQIOyQnPGIBkqdbx173lYpiXsYiNSGaNTqLftKqfV7eGZeVqIQFXTSt2q7+JAVTYx6zlp7dECQbUHQYX4+Nwqtxmiwk0XIrkfDCs4xV5YsEZ5E+6Vbw3PWjZnuHVjUqewTiqIhHfqUzo+Hc2umDX1i/emSCk5n+bCPP+6rsY1KRIaUs460155prrj2PpimvIgDf7niIOMfxyGdtp/EvdIDR1hEGifreus6cpn6jtlK6U+uDLHkyfqF7HVs8t0JlyILmeyJauiTAml8uMCfSQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1TNDUmsTqBewcuy8gWyBKRAnOu47vPUYn8skWYBsrm1D4zNchZPfMBjhiToweWgjcvp7Jy2ky/Fk6TSB/B2BVbJqF6l12sNc4nLQQFnMXMuZUhs+dwKB55IqT+Ohyo1Pu6kPAAMMAL/xtNazpCWR4HjgsVa4UfP+PjjKA50YuppSwTlKXP95OscbiTNnLSON6MEF6QZ43ndeUQQPNqU+rmNj64xVSKj0UmZnxf9y773wi0N36OgDHAUaKwvuV9hN8bleLFtqn+KKdOcjVax6dXR3hFLFi/Ik3lYvsh2gFE0Uu/Df0Lrxd0vyIxG89e0KhvRmWv0nM59cTS/Pao/dUu/tOvUuGD9gOt7oZSZ67hYbHRMvFUhlSONzaMK+qMrjktRUXUR0pURuABN/rHkeKoy+Ha2cn1nkgTWZaZ/i8nyTOD1baAkNJ/ufy1X+CCRsw00bRDa59wGrULHj6CkiSjay5CSESGghMQZpaRpOj2yMCQgXA9HpietsBb1FNaaoQ6O4Rd+DSJjuJoC4haJ2IujSu/z8++UVttvINedcgU5AUiJewbCVjU1rQTKndVxjVbN4C4JZYW004PLf6784CDZ4yOPMo4l74C37+FRT1qEp+vbQsxvPiSwnzwi0wMiIJO7e7onIuL8cIoZAcbj9VQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae58d5db-86b2-46b9-b110-08df5c9d0177
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:22:31.3723
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EVd5m3oPWWDjEIeW5O4O9F7/pyQYSpCMgM5GJaVlSkylEjrhcO4E8ETtuCU7S/ChiSsJ40gXJDpyiiKRcx8FnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9713
X-Proofpoint-ORIG-GUID: dGt7YEPtICLjpaoX2lxvNH1Abm4umVkE
X-Proofpoint-GUID: dGt7YEPtICLjpaoX2lxvNH1Abm4umVkE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwMSBTYWx0ZWRfX0E2IrjizLAFM
 T5956lc7o4D76XoiCgD6zs2eRNl5zPRcWMvesTOzDGptcArOnCl4qSldBud+KmhbEr5YOXf7WBy
 tWPwk80jYua3tv0MlSRPgkwA+ES0j3A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwMSBTYWx0ZWRfX3o2Wv3Jyfiqy
 AFFhxHy+S3xg9X4WEbNFqDzqpsZ2PcgYVa3SMJ0IMArYOfOB+hNUrOP8je1RdVuY7LU+Kh10lPG
 6XKKMTB7JKH2VItA7vg3abNbEfr6j5eoc71+Hjyq2MeIZ4gmcuijKdog4AKB0w1QbZb1OFA+kzy
 LOhyWYJuAahQtuuJKTyf7NfQ2jRWJ75nvFXXcdVU18sQp0thfAdjo417mFsrCr6YVfCMdEqFUno
 yErTKppfb9ZrIOfMCVfGg+uaafirsmmfuOpb9X56wBscylS/yaSE5+FBqukg/5fXO0iDJpuliz7
 ghv0H92GPBbqxnfG2IGZDJjGhDEFyYcxFP2HgBjXMPSEbIerdQy05odDCwi50pFvMOx2MOBtg6W
 ugiDGfJnEtE7hLaj4JXHZZgYzTWA4Gdo4qDYhxX/GM0Qwy84+AxzBVGVKeoSogbXOfspzh+UzCt
 I5l0j17IyMnNxpK+GUA==
X-Authority-Analysis: v=2.4 cv=XIOl2ghE c=1 sm=1 tr=0 ts=6b247cd4 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=dncea7P87J1-1wiuoegA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1015 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180001

T24gV2VkLCBEZWMgMTYsIDIwMjYsIFFpYW5odWkgWHUgd3JvdGU6DQo+ID4gMSkgZHdjMyBzaG91
bGQgbm90IGhhbmRsZSB0aGUgcmVjZXB0YWNsZSBtdXguIFRoaXMgc2hvdWxkIGJlIGRvbmUgYnkg
YQ0KPiA+IHNlcGFyYXRlIGRyaXZlciBmb3IgdGhlIG11eCBhbmQgdGhlIDIgY29ubmVjdG9ycy4N
Cj4gDQo+IGRyaXZlcnMvdXNiL3JvbGVzL3VzYi1ocy1tdXguYyBhZGRzIHRoZSBtdXggYW5kIGJv
dGggY29ubmVjdG9yIHJvbGUgc3dpdGNoZXMNCj4gKDAwMDMvMDAwMywgY29tbWl0IDRlZWRhMmZj
OSk7IGRyaXZlcnMvdXNiL2R3YzMvY29yZS5jLCBjb3JlLmgsIGRyZC5jIGFuZA0KPiBkZWJ1Z2Zz
LmMgYXJlIHVuY2hhbmdlZCBhZ2FpbnN0IHVzYi10ZXN0aW5nLiAgQ2hhbmdlZDogMzI3IGxpbmVz
IGluIG9uZSBuZXcgZHJpdmVyLg0KPiANCg0KLi4uDQoNCj4gDQo+IFBhdGNoZXMgb24gdXNiLXRl
c3RpbmcgZWQzMzU3MWJlMjQ2ODsgY29tbWl0cyBmOTZjYWIyZjksIDQyZGVjYTQwNiwgNGVlZGEy
ZmM5Lg0KPiANCg0KSSBjYW4ndCByZXZpZXcgY29tbWl0cyBpbiB5b3VyIGxvY2FsIHRyZWUuIFBv
c3QgdjE4IHRvIHRoZSBsaXN0LCBDYyB0aGUNCmFwcHJvcHJpYXRlIG1haW50YWluZXJzIGZvciB0
aGUgbmV3IGRyaXZlciBhbmQgYmluZGluZywgYW5kIG1ha2Ugc3VyZQ0KaXQncyB0ZXN0ZWQgaW4g
Ym90aCBob3N0IGFuZCBkZXZpY2Ugcm9sZXMuDQoNCkFsc28sIHBsZWFzZSByZXZpZXcgeW91ciBy
ZXBsaWVzIHlvdXJzZWxmLiBSZXNwb25kaW5nIHRvIHJldmlldyB3aXRoDQphZ2VudCBvdXRwdXQg
d2FzdGVzIHJldmlld2VycycgdGltZS4NCg0KQlIsDQpUaGluaA==
