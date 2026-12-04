Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796408904;
	b=w9SDPM27y7XeJ7yOJqnmKsj1g/VtdAYNLvm+0aYaYtNcbm0xXJtsfvdCgcFSdvisHi5i
	 MWXMUNU+VRvuKbHjJVunyGhJUeAeW+uKCUYLzIRsaavyJKO8fTEnINeeuFRnt/w0tI8gS
	 BXMpthM4N4wXyXhHJk5DCzuVgtcgv5rM0xlOKeUK1r07Zh8JRjBmlfxTQ9DJHdtQYBpzd
	 Pr/2XEgRAkRz0SwHpU2rajK9EmCDTify430Rz0AxPrU5XCErWWDQ6xvcP20EZ3Ku4eifD
	 3Nl+Eu4DctbhH8buZM76UMjhwKPYMwOmPbSzL/K5esqjplJBVZXZXoqQlN7nYHRG++g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408904;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnPCn2ZatPXma9UXsBgaVryT73976lclqwuaeKp+ytw=;
	b=Pgr3kfEUUVUFHgrfXL/Luv+AJua3gsm40Lfs+qzk3qp9IFuOfSzeUXAQMee0ZUnU+OnU
	 S8QMdPdO207IHdwNjUu21MOb9u/dqjyoBVkjYs0zcurKQH61vM6WfEyxC/IJGbBn8X+9m
	 391pZoCJeSIm0kUKePLV04SVjk8pyoJRwhPO4YuzOllBZmK57fkIQqa9EAFoMkDogkNbW
	 T0g8kq1daQoDZgS4WO8b5IK0/+nCzo0ZYJBXhjrNq8uOnLJbrcD4GmI65f39locOhJLI8
	 h7XUGjH2OONqwYNvUhTYXiGaQrKO5AhOJ+EIlLhQVuE+JowBioPcmKETDuZPI1GsN+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rBUxk2+M;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=eGWN36jA;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XBYqHZTZ;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338B0606A322;
	Fri,  4 Dec 2026 18:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rBUxk2+M;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=eGWN36jA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XBYqHZTZ
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9PHp126326;
	Fri, 4 Dec 2026 10:27:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=KnPCn2ZatPXma9UXsBgaVryT73976lclqwuaeKp+ytw=; b=
	rBUxk2+MK7rK51K9NyQS+p9+aasmwumk6pEwi9Ed47XC4ipVk82Aev4+1agdUbC4
	9DQSdyM7Ekm4478VqEnwY7p/uWFEO4CBCnyjZ4fX4unXxj8pxzXRKfGsaItGOW/a
	kptt11yjYGJNTnUYG5dOJ5gESd1yNiAVezNo93TdnF6h2nxFEAwalszNKhvFqgjk
	/SnWoph8Fid4nawnFBATzvfWaZHMqr5/7lySkWeMxxMxgSWpo+JYwzGipSuz9TOn
	5Jie7EmVKgVQSUJICQncPVa90u58Ema9zhXh+yUGAOpWvfjVBOawIyancoO7UKSR
	89F/kZZDH1WVYgQ8jchN4w==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9kfgs8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796408873; bh=KnPCn2ZatPXma9UXsBgaVryT73976lclqwuaeKp+ytw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=eGWN36jANby5mPbEDsX++3dYXElKaxljelrx8sL6rgj2Q5UwDx2y6Mc5IeSDdShVD
	 eDqOViivv0bxa5y218J+g7ux1aFrBKgGkuykxxIpZj5ez6cbe0cOLChMzptXzasq9r
	 NdpG9WE5ENJ4ONuEhDOKRaKmNeJ+06MNpq8jT9z/kE0m6+JEfEYbZa7R9CB0uF8e2b
	 t87unyBcykucOsvWqhV6e06E2TGvEGq6q3TQQ8Y/AgJO5SHX1Qtw1FEtGl6+KjgCLr
	 yNPXwKxFJOgVZq9QcQYlbPz+pCnwQXkfQFloZ/PszYpi5OvAOTbMrphhufhtTA52ng
	 hiVBct/IXXnvg==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 49C2340833;
	Fri,  4 Dec 2026 18:27:52 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 44102A00CD;
	Fri,  4 Dec 2026 18:27:51 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=XBYqHZTZ;
	dkim-atps=neutral
Received: from BL0PR07CU001.outbound.protection.outlook.com (mail-bl0pr07cu00101.outbound.protection.outlook.com [40.93.4.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id BA6664014A;
	Fri,  4 Dec 2026 18:27:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LxEFePSk4ckmyZz8qJEKJVBVlPXX076Krv3iMAaXoQI/LD8HNTq2EQCoXp/jDYqe1FzygVIkUGa7+NQ4Ha2yTvYkEAsNJkTh4SUj7h8ZzrZ1045Q/KOK8gJVWrkFC0tkHg8V9bCO0P/Qo00ExX3MT/AFXZAYYHWrA70YeRWCZ2/pyLAQpA9CAS0yGVfUSl7tlGPkSfGBmkqegzEAXdd6sGR/vuXftf49EflRMEnbJEq9Iv0+6+2erre0TeHWgXe1tjve87mEw8RBS6Ey3gpZ5Jxfn1I7J+DsfbxLz9veyMfX9tLGc2l+rfT8UbyyObrhFpUw7vVYdi33MlOlikhtrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KnPCn2ZatPXma9UXsBgaVryT73976lclqwuaeKp+ytw=;
 b=AJWgLU6/3dTaQ0VDddE144jJOyCYfFq2SKQAXnqa/tloGnfasEHKesrpz01TGZrOvDbFWviJfWQXcR30uh4Cnd1MFqw2gVqI90ycNAs25mc5Q2BUruKbpEAbNebeQWcqQ0NOnVJ1cjE+RgyebVxRCTMbf4UhwQ47awem98RbGgAqLzOXjv9nIMC0z2A0ZZGqsPluvm2bELpxR5vE1FzCs1btJaCCptG8LVr/69gYy85z7PY71mYmiomzu8DfvMTFYQOH5xVycMfbFOrgK+41F734wrTvchEpn0cLvn2zsFOsQhwaYg8bF3NyiwVuZLqOKTDEQ37TsVHvVhP1MkY94w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KnPCn2ZatPXma9UXsBgaVryT73976lclqwuaeKp+ytw=;
 b=XBYqHZTZ7KdBaZYmc/kDfOPZXcc/OWlciiDhacAKMbYfAj3h3PovvA+T7xmc6V7GjATGQYMwQ1lVfn6PCkjc7ZIRi1ERU9E9g2Z5TZI9uBmrq3kQhzlfi7jh45kd4SuVhdsrSQGxvFnUjg/mlIax9aIi0Wj4kZeSSauEfnQ45i0=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by LV3PR12MB9332.namprd12.prod.outlook.com (2603:10b6:408:20f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:27:43 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:27:43 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Subject: Re: [PATCH v19 3/6] usb: dwc3: rockchip: introduce glue driver
Thread-Topic: [PATCH v19 3/6] usb: dwc3: rockchip: introduce glue driver
Thread-Index: AQHdc9PiclVeOycPw0mnKCvDX+wqKbdNUmYA
Date: Fri, 4 Dec 2026 18:27:42 +0000
Message-ID: <axMD6CbxsIyfsnol@vbox>
References:
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-3-b79fb5f4b42a@collabora.com>
In-Reply-To:
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-3-b79fb5f4b42a@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|LV3PR12MB9332:EE_
x-ms-office365-filtering-correlation-id: f9e174f0-646c-46c0-0a4f-08df5234493e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|10067099003|261026121527099003|261022075727099003|56012099006|38070700021;
x-microsoft-antispam-message-info:
 yxIwto6To/uXO8cnaIHb8enHq3lyGfIT7oWoYrKIqmWyDR/gmZ+sl0IoEWjDsnmC5EN72ViojOjyEtX+CqwmePhbWKBU31Y15yCNrIhNjQx/D3ZNtTnYclGK1Uwh5vyYc5/fU/cDWD/rQKeofR/ooue+ue2sKJcSgTlHxZxdOTEVp+eGxeVQ/5Kkz4W5NJG0YiRbeqw654n6WrcZFcx9yf8VfwGSsQzYkg7Nqfv8qkWObM/0Gev0ylTSF7kEVeDiz6PUz7qqFB537so09thLsHd6sEbkXpDcNuqvh8ceEehflxOAwU0UJnbTUZsDN4okxtNmZ//d/KZF1SnY+oQLiCmBxFCYba8fDCgWylxNloZsuHBrSGM0ouKIWhlO1YYOsA3xCaMlKmo+pqfaB9Xtg2K2G9hgNKHGHIXABpxFvF1rmGk4///B279FCdCakyHPCUZQsUSrKl1ImvdbV1VaVaav003XpFrQEF8sJJLgYMTdQ3seULrACNzKr8jI+cDVhRsXRPaBXqHt2Umf4C+1HRMKD8Vy/YZt7M4pgkxjquRYy5jfd1k1YRH9HgkZwyozd+Zrh9z+pvOk6mz8ycBQflsjQbHU33tfQ8mIlIMkZpsrUOgT0LWcmsZetHmq3f10Z01AZcK+XdEuY6h/sc5E5jT4PLH1m2rxyEeveXHMQSV0xKdt7R+QeisC0VXNcsaC
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(261026121527099003)(261022075727099003)(56012099006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RDkvVlpIbW8yQWxDSE9SYXdIU0Z2L0ozMzlpZ1ZtcW1hRTdJbWZWNjV5Q3gr?=
 =?utf-8?B?bCtadGhJbGNIR1hlQnNXNE56RnZJT3dGWVNoZGNqcmlaTldEZXhqcllnVVhx?=
 =?utf-8?B?bDRGYldLUEo4Skl4UFU3VVVhUnVuT3dOR1NQZGYya21rcWRRZi9jbEFlTjhm?=
 =?utf-8?B?bEdNamk3ZDB5N3pHSUhUYXE1ZnZtTmZBTEdwTWRIbjJXaXFHMUFDMHV0bHlD?=
 =?utf-8?B?TXVMTjV6TENJcEhFakhrcytpR0REcGNCc0FBN3F0bk1TbU1MQW4xUVJkNkRy?=
 =?utf-8?B?VTBJZ2hOQUczVU1mNkVHMFN5K1pSdEV1SDdHb3o5ckZBUzFwaS9IeEM1cG4z?=
 =?utf-8?B?VmNqN3BzRU5rQzlXbEJJT0pYYXZXUHFXRWZpOHRrKzMvNDZXdURJNFdKQlJF?=
 =?utf-8?B?NjBueVN3cjRpQnJxM3pkOEV3Snd5TzhxcktXVmZjbVhXTjFlMEFUUENaajNF?=
 =?utf-8?B?U3BoNng0QkF2bkVFNWFPSUNkeWR2d2l2NytrdTJFcm1JNGpjbnpZTG5Edkx6?=
 =?utf-8?B?ZGkyaVBRVzRQTGdHcEpCK0taTFEwWUN0elcyQkRPTEViOHZ1ZnpYdWZnbFR2?=
 =?utf-8?B?TllwaHYyT0NtNkRXWXRjcmJSeUlraW1UQS9qbVBVQXlCTVBCMjkzS1IwbTN3?=
 =?utf-8?B?Vm05L3lBV2I3a0tOY0xyRmFydGs1N3dDQWF0TDluVndoRE5uVlQ4SWM3SDNq?=
 =?utf-8?B?ODJrdlZ2NS9jbEhsR1ZRSzU4MlFIeDVPWlBJeFYxZXZHSEwzSlBHN2lFdU9K?=
 =?utf-8?B?NXFsK0VIYWN0Ni9JQS9xdkFCMU52enYyNzUvZVZNeUtjNnd1MjIrL1lQZmps?=
 =?utf-8?B?THE0SlFIaTFqeisvQXA5elJHTk1LOTJQclZDekVKZVFYZ25FSU13WGkwdmtV?=
 =?utf-8?B?UVRENVpIazlrVm1QN0ozS2J5RTJBRGxiSjNJd3g3OXc2SzJZcFJoT0pGQW5C?=
 =?utf-8?B?Z3NOMVFxc0hmcVFRM2Nmc01RVGZ6ckphdWRLemdmTWszcGlSYkw4ZjNrT3pR?=
 =?utf-8?B?VGRFRHVPdVRhU1NzMitTbVZJbGtQd0xDendlSjFUbWVSaSttTXZEdDVzd0cv?=
 =?utf-8?B?eGtTQW4yQkxEYnl1SnlaOGJld1pBY2w3MGhwNEtmVzlnWmJiRzZ0WG9QbW5p?=
 =?utf-8?B?elUvcVZ1bktScTFkMEphRXgrVWI2UHdQU3NZOHV6SkMyWlV4UkVrdGhnRzRW?=
 =?utf-8?B?RXpra3IxNzZseXk0djVlQXAzdVpFdW5Jd2QyOHYweGNmdFA2Qnd2dHBlUjk3?=
 =?utf-8?B?OEcvV1hxaEhDWm0reWxIR0Y1K0htUDhZZWZLZzlzbk1DWmxxbnM3SFBnSVBs?=
 =?utf-8?B?V0pudDBNM3lxY2xWRWNzTUdYQllkRFMzeHRnN0hhMVgvT2hmc2V3SkNPZHdo?=
 =?utf-8?B?WDNtMXVhbDlIdWRHRWFrZFp5OTQ0cXVQUmJZdlFMMTBVOTJmL3Y0Y045OEZm?=
 =?utf-8?B?VFV4dVhualExaG9hb283cFo4UExZSmxJR1NtSkVWeTlST3B6ek01bEJ5R01P?=
 =?utf-8?B?MUgvT1BzMmlraGVOYzMwV1lkNVBmeTA1bGY2bmpleWVLZloyYTl0WXozM3F2?=
 =?utf-8?B?OHduVHZzenBUMDNEQndRcVhValV3STVQU2tabjN0YUliWVRMd1Y4c3VHNUN5?=
 =?utf-8?B?RmVVZ09vNWpqamNUQ1JiVkhocmhwb2xsOGRmUDNmVUxvcmhTYTR6R2FqRUpy?=
 =?utf-8?B?Tkxyamx2WUdjYjlXQW5MS0t4UnFSR0xZTTEwNFVNWUdQSzNnbEczYzZxQmZQ?=
 =?utf-8?B?T1d4cU8zY3M4R2FRK1VBd2svbjdrcTh2RDQ5bFhXM1R3ZDJKaUlYQXFETjk5?=
 =?utf-8?B?Ym9FVjhSNWVFQU11T0diMk8xellsTTFnWVNaSEZVSE9peVlOV2Z5eGhib1Fu?=
 =?utf-8?B?OGFUOFYxQWZBdXZGdkhFc0hUQUZpQmUza28zRVEwWTlBQUdwbWo3RVowY2Ry?=
 =?utf-8?B?Y01SVlJzYmVWYVdrSlhqcXNhU0ljcElHVjRLVldYYldJbkRwRTVETk1qeS9I?=
 =?utf-8?B?S0grb3pOcmM1b2Z2UWIrendCVlROOEIrVnJ1cnRtQ0F6ejJxMzFqRU80MWEx?=
 =?utf-8?B?SlF1ZmdRb3NMQ2RRM3BoR0VERllFUnpqU0ZpMXMzeUZNcHVmYjJ5NlBnN1cv?=
 =?utf-8?B?cjg0eXlYV3ZQdm1XemxWN05NOW90NmhjM3gyb0RFaDUvcm5BOXZYU3NSV2N0?=
 =?utf-8?B?ZG00VDBDQ0hWb0x6dVJRdEU5VWJ1NEhvN0ljWkVLMWpYSElLYjc0VzE1ekZS?=
 =?utf-8?B?M3dPT21xZGNFWEUxRUxJSXFTdFFkblo1dmFSNlkrOVdnOXZFT0RZaTA5MW9W?=
 =?utf-8?B?cVV1RGE4SzNYSTZnTkRUWVhabUNCcUhJckE3dGhYNVY3NXRJNDg1UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <66F412D5EB27D9458BDDE540F5FC14B3@namprd12.prod.outlook.com>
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
	Q1jdcpI1uW8LIl5C1XnBrz3oXxw984wbT3F/5I+hBGKGDKjcTC12qu6V3Bmz0SI9UyeWV3M42/2W9hwhp9/gLJ53i8tdXw0h5mMp4Sk+Tkso+P0aq6PNpgQxYFyGnFe21O8HMd30D71Fsor6+tW9Rl979jzwLH8AkjHjt6glWjDd4KY5j8/zjtE8aYYjUHwhp3bwycwnNSb+4u91OIQLTN3SWfvRVQOHpDeB4zxBWQ7TvVe35ZnnR7DNridePdz41da3sFP6SYjI7oJ1N9VjLozQBqNFw3CZVTz5kB461LTUMsTRV04DPCuS6k1A5BcsiBSnKAI3RAKJV9krD9mMOg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YTmDYyJsstRFv7yS2WQl8tlZy8SsevfnSgVvnkADqXZgifzMf9zlQ51as/rZUAX2S11VWm0igDXJ9JMG5JUvV9ko8haXxLG6SsTv1VzYZLlCczGZ91uL/rl/rhBAVeCP+QBxUUc7xCkt7L1+Z/Annx3HdHxAu/vgb6/SHsDRUbjPFvOk8I4WK5m4mzVvhF62JA9WsRZHYuCGEE19l8xUrYe0VqwaLYYy86IPyxHRBhawKOLRh3LClpaCdCbf/8Xuo5ZeQJprj8N9nKKFbQqARJ6d90vdQXZ8AQT16WLXPFXJJPNkrLQuMf0tvu6e0E1yBK29bufCgUgH8no6NM6UNYimzoukkn4imxWvcQ3cTFfGg+48aUJ3rMD55ZFoSIGBTEI521fymh2zCqEXzlEY3Ke+DLCrRL1HqTYKRlsi71O8BTJXWU5dOzQc/gAPJhf5Iu1Bt/aNBlK2zbByJ+ylQHdliy7rfbzndFhzPCpspaRvjNcCmtF0qbRnKDBonwUIk35ZCqiu5I9kNFh+U20tKG8Argv7SXNv4EmJ0OWchfMGMOcI1XO1I6YYpyzr/iggmoQ95qGuKZMYI2Y3DcrXaSgqRfmx+UUXgBfCSOIuXl4AYZHGL0gGgvDVRC0s+Z1BDKyQWQRiC/JKQ/YnzJXvMg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9e174f0-646c-46c0-0a4f-08df5234493e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:27:42.9390
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zR+CqRacSaZZ4G9PgLaHmQlTgGc/y1KtgijXpKJKTbShQ1CZFqad+7FWK3NNuYGZaCVahlIna3vm8XTThL6/jQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9332
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXyiIRQcPCA5es
 QtGlAxN1PTAUbsg8zxduCr985m86Vkti+WX6c9jlSGeB6jQlOonmS30Xusu3jevyvyy8MpxsRIJ
 hZFs+6E5ygwbBL1fev2P83OjXE7vz1CdzLAJnNlgB/IIpACRdPtnJAxmzuFtb7pwi3uQs0a+rQm
 lWSfEincqdgt4msqkGwmLatNnwMN5N8d+AXDyvQJJ65vNYyfau3FbhTrIZUqcOReSAp29pMJ4wS
 SzadxQ/ZR2st8SIyWIoE08IkALj5F4Z4zZl0CWqyWwcsVUr4nVXa6ZuqRDYEMMuo+UciOpGm8o7
 tnRcswbZdo7tL458+B0+l3iphkt4TvXr/L9GbjaSR/o1b7vvwxTTw68xhkSxxAYOgGzeC+lRnID
 PAXRgOstnvcpXsl0T/ojOYYejppIGlVpXoWmAgAC5SUQPETTPIaUYLYKwcsX/BPfeRzKtosiiIk
 Em4eM6gV5YzDmdZ2oCA==
X-Proofpoint-ORIG-GUID: pCttZmSg2GSxNDJiuRRWAAXVeuVxgCIM
X-Proofpoint-GUID: pCttZmSg2GSxNDJiuRRWAAXVeuVxgCIM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX9RY3KfmfxpAe
 mTSIdhAK7uSchkZmSLRpskUbpRJnkLZifjMmH1fM0uN1itDd0TyIpNccC3t+QVMK4Hl61pGL+Xx
 V8GtcQNApgXOaViHym8PcRXo+wYWphs=
X-Authority-Analysis: v=2.4 cv=T5IZ3PKQ c=1 sm=1 tr=0 ts=6b13062e cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=VwQbUJbxAAAA:8 a=jIQo8A4GAAAA:8 a=pGLkceISAAAA:8 a=s8YR1HE3AAAA:8
 a=QX4gbG5DAAAA:8 a=MRKSmyAL5b2b4vzqCzwA:9 a=QEXdDO2ut3YA:10
 a=jGH_LyMDp9YhSvY-UuyI:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1011
 impostorscore=0 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040073

T24gU2F0LCBOb3YgMTQsIDIwMjYsIFNlYmFzdGlhbiBSZWljaGVsIHdyb3RlOg0KPiBJbnRyb2R1
Y2UgUm9ja2NoaXAgc3BlY2lmaWMgZ2x1ZSBjb2RlIGZvciB0aGUgU3lub3BzeXMgRFdDMyBVU0Ig
ZHJpdmVyLg0KPiBGb3Igbm93IHRoaXMgaGFuZGxlcyB0aGluZ3MgaWRlbnRpY2FsIHRvIHRoZSBk
ZWZhdWx0IGdsdWUuDQo+IA0KPiBBZnRlciB0aGlzIGNoYW5nZSB0aGUgZ2x1ZSBkcml2ZXIgaXMg
bWFuZGF0b3J5IGZvciBSb2NrY2hpcCBSSzM1ODggYW5kDQo+IFJLMzU3NjsgaXQgZG9lcyBub3Qg
bWFrZSBzZW5zZSB0byBmYWxsYmFjayB0byB0aGUgY29yZSBkcml2ZXIgYXMgdGhlDQo+IHdob2xl
IHB1cnBvc2Ugb2YgdGhlIGdsdWUgZHJpdmVyIGlzIGZpeGluZyByYWNlIGNvbmRpdGlvbnMgcmVz
dWx0aW5nIGluDQo+IFNFcnJvcnMgYW5kIG5vbi1mdW5jdGlvbmFsIFVTQi4NCj4gDQo+IFRlc3Rl
ZC1ieTogSWdvciBQYXVub3ZpYyA8cm95YWxuZXQwMjZAZ21haWwuY29tPiAjIE9yYW5nZSBQaSA1
IFBsdXMNCj4gVGVzdGVkLWJ5OiBDaGFveWkgQ2hlbiA8Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5j
b20+DQo+IFNpZ25lZC1vZmYtYnk6IFNlYmFzdGlhbiBSZWljaGVsIDxzZWJhc3RpYW4ucmVpY2hl
bEBjb2xsYWJvcmEuY29tPg0KPiAtLS0NCg0KLi4uDQoNCj4gDQo+ICsJcHJvYmVfZGF0YS5wcm9w
ZXJ0aWVzID0gRFdDM19ERUZBVUxUX1BST1BFUlRJRVM7DQoNCkZZSSwgdGhpcyBjb25mbGljdHMg
d2l0aCBteSBzZXJpZXMgWzFdLCB3aGljaCByZW1vdmVzIHRoaXMuIEkgY2FuIHJlYmFzZQ0KbWlu
ZSBpZiB0aGlzIGdvZXMgZmlyc3QuDQoNCkFja2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5n
dXllbkBzeW5vcHN5cy5jb20+DQoNCkJSLA0KVGhpbmgNCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2xpbnV4LXVzYi9jb3Zlci4xNzk2NDA2MDc0LmdpdC5UaGluaC5OZ3V5ZW5Ac3lub3Bz
eXMuY29tLw==
