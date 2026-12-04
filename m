Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796410422;
	b=DvrY84CaHdY7uzFHOp8K7dNnCmZBRkdC1uSXwrDKWjccMNa/detJMA5npx2WGnnUnNAN
	 FLrr6s3dTRGbJxJVSaJxqrSo4Qu0v557jSOJBQrkS0MB/F/sQkpa4wabkI4srg7ZnBk5T
	 YYzxLO1pWKhG2UUDYEsuffNc7XZVdL+1hie+Rfy+se3Co3ScMjHUps9oYcrpvAFYic/3M
	 VlHV0RItxPObLkbkOnNTr2vuHVG84JYNyi8aaM95Uc9yXL3ljFp0TMFvXcEsCMnOPmFpP
	 rSsLzd6BDtEHyDh917PrJgYv2xn0kRLrZhRtFGHtk10oe2V+M0gn8fCfaXW5ZQ3RUgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410422;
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
	bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
	b=twPyk0bC+U025Hn7ngl9+VGPWXaVK/Z7uOl+7qHADfsyCJKPO1qA1MeI4qBAYIESwJcZ
	 t54tw4x0mYEtEa5AJaqrWMJQklQOqFSs9rf8GtQK92/Gzv+BRXmZSvrbqkmL9/xKZokHZ
	 LY+j7OBwBP9scAnpJIRP6QraiuzC3L0npl3z4FieKgTZQqv7JPry1wDr8Mqi4cwxSxR5S
	 8mjGiP7RrYODVvIldNJmPZfo7sveFPGmbCYq2VfmJoermzmPWJvIWn/XgSCMH1SMLaoEo
	 5ISP6BcXIrDWdTypCzP2GqvzWPczSAVPtGNbf9DhJcAHpvqajuFGRYdnMavASW1r/Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=AmfLVlyC;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=K9Wje3oA;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=LdEjANmA;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77530606A322;
	Fri,  4 Dec 2026 18:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77530606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=AmfLVlyC;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=K9Wje3oA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=LdEjANmA
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9JSn3411332;
	Fri, 4 Dec 2026 10:53:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=; b=
	AmfLVlyCgS/4lbw/aMcGRMMAQVtMAyoEDAmqT1IZAs7UrzCdQoTunPj8KQPIdj5+
	akudBtdcf/IwfZMkYU1pJG+fxBdk4egvIOHPt4n23B91dZU+MZjzIgIir6oIX1o4
	zBuRHULMOQgW08sdih9L2TPxqqFltIgxCWa6M5NumHSIpRogtdVNguryYp+0C6aA
	BVGzEHtCj/AvIBX+x9rEqUNsjXNmfH7ClI4cfv6LEPmSA7/Ub1XJtIMWmSI+a3+5
	nK/QRFVwgTYCgRFERCQuVjHLSz2jVB8hajYUyfPZzgA66DGrX0OMPODVei1Qx8cV
	jEnhdXewnh49rNcrLOwlvw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9ffnra-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796410394; bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=K9Wje3oA7uKYlnmGLRvPbZVEiXzMISeA1ifYe8K5cwBye1PoQPO1J5wbgdguD4O+2
	 6g6RYxRIHNQg5JhbDJ43PMWnhffSFtGBMsTcz0Kndq83aIoGX3b+VBN2DZZunVZd2/
	 HPah+ezZmsOW2m3bqE0DsMnI6NAHDf3pgC8tuSyoJQGaah56paChIfsGQ/Ck7bs0/C
	 QeM8XZluRIP4oEtv/ZEZ7Q6UvkVWfzTpu61R2p47tQOs4okCmGAxUD485spd7KUHTt
	 b3SKS2CvgxPc8Cw7BPJfH57ioMB7lnpT7z/qasa6/LN5KsDdf0OtLvGof9RRXzd7Fm
	 1Gjmdzr2RboLQ==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 3763E401A0;
	Fri,  4 Dec 2026 18:53:13 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4BF76A0385;
	Fri,  4 Dec 2026 18:53:11 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=LdEjANmA;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00100.outbound.protection.outlook.com [40.93.13.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 917AB4024D;
	Fri,  4 Dec 2026 18:53:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FJcfQfw08sGS4lIWzq2Xu2YEp2e46uIN53u/he/HjY0psIkc+Gji634J2yONXvyVNFXSvJJ58+iHwgVEpVbGWwnOFaY9ebtYHzWoiAZi9NMDlRAxwJsD6VJqsRUe507cRA+rQ5OwMkTpOIX7e0ff9VnxH10aXXP4PLTCXp0LsV+Bh3hqtf/6ptC28HbNT/3GpchrNpaY6S+qronoqEKFIAWg/97MDretJ6qdPKNmIlU/zvuTSQCxtheBpNbgyPHgKM/pZny556/6eYehATBP45cHqDswx9sdkAYPO8qE4fKqYNi8XMTMCEmwqSFNhsfPa5HoVKa0kibna5RLAIL/ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
 b=gS3PzyasQTgG/ywplED/VkmtlfdA1fjeUPkPS8PmiIf4IInq8ty5wjv8He+pe5uts+fX+gG87gFx8IIT0pz0Agul3xtEn7N+EuFlti/n4rAsSWFo/h7ovZjZmkIhrCmZ2cuUaKzO+jbUrlde5mpPqYveoAWO+zkGNOaoNPS4Wh75+JAXZ8z++NsCq8vpeQnUd2IfnOlTGEbG4iTQQkutrqZ/uutATa/312xnHCSQLfIkEWvgQ2RAq+EECPsFfnukjeX/97AGIuTDVRWz1G42sIsMk1gSeizox/6drC4jOT9gwBukid7UHmA+8H5wO2/kK0TJ1I9CJ1D64hSrZqBYAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WTZgZZimDedANjjVplGv7e9RRjDCwxHVhB42FcxcKhk=;
 b=LdEjANmAoT+IPT2p/fGsrMSzGAFF8apTjhobSlEXPaEhhag5lbaT+oDdT+J8gXIuvQoKPk5mtRcbCQcR+KGPUyvB3cGv9+qx5QAa/2WkdD4JAtV52tfjeFEbtMpnpAltHPKkXXjEuQTXAqB2gOuwiUv5Nqssyzuonp3denWfNVo=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS4PR12MB390639.namprd12.prod.outlook.com (2603:10b6:8:50f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:52:57 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:52:57 +0000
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
Subject: Re: [PATCH v19 6/6] usb: dwc3: rockchip: add USBDP PHY reset quirk
Thread-Topic: [PATCH v19 6/6] usb: dwc3: rockchip: add USBDP PHY reset quirk
Thread-Index: AQHdc9Pp/5mbgrlcpEqBP9t7bXNLbrdNWXSA
Date: Fri, 4 Dec 2026 18:52:57 +0000
Message-ID: <axMHmj2a3X0lkRAs@vbox>
References:
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com>
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-6-b79fb5f4b42a@collabora.com>
In-Reply-To:
 <20261114-b4-rockchip-dwc3-rockchip-glue-v19-6-b79fb5f4b42a@collabora.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS4PR12MB390639:EE_
x-ms-office365-filtering-correlation-id: cda2c916-f09a-4b6c-ee46-08df5237cff6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 rSlGdvREnegnEY8eSLBYDPx2zPClouf9T4XQ5UQGx6c5egMTNsZecaz/nz8LvSIJdejOxsW6WHktnuyNk/64UgMtUKRFVQhq/5ibDKcQqxUYrUlGGs8H4Crr28y805Qijt9fMC8rPWhe3e0xYU41pZHO4ukVM11a3Uf7P6m/uTRB0HGYBTc9TqP+9T3Pa8PaGV8qvBffs0S/JCAggItlPUu8isEVQGixgQ7Z3QWIrlAwv1XqQ2FU/jFn7121rqkAKGh5QGeSMSlChjAjQhTnew6sjexyGNsOsTLa9FGwAqgxuZ1bl6uEGuovvoehav4bsdDDiLHg9I5oBDrvZhoipcXldJuLAfEdqZ6poFneN+68P73Se/BIYZqNrXsmf5Jq2U65v9gaLArJoHtTrkLw6KJq47GjjH8JMbd8l+oR7rF9tZtBW+aG5hhArKeFX2EAAM8dlC1osfI/IuZgqZQp1BFO6yLBL7654n9cK7lNyZ9F+sgq9/ApzKXP6PRy+CfRvFXrC1gk7l6AKHolt69H4vMDHXQM0e5OukGSw9sA4/YJP6AOS7nXb+0GLcO1gRmdquZZKtk8nb5KE1JdMFk49W6g31vOfW0UIux8AZzzRoFssC9P2VlxkGMpNVL+3Y3NoZIYZHemrhd2/cpazMnAJjwoJ0EVnyePmjU86YWavNxm7SOizWPzs34LGwhmkjLalPJqWIM1v8U8GKUAxl+i1NvMqQ8lvwo8f3peLEPuuLw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dWt0dDJ0VllDOGR0V21rNEFmRlVGVDRIY1A5dUt3VXBDanFJTlQ1VkdFVHNH?=
 =?utf-8?B?QWV0REgvcDhveFRDaHZLV1Q0c2c2VTZuZUtrQWMwRHpTZUhQNGw2OTZ1K25j?=
 =?utf-8?B?NmkrWmJ2MG9HSW5oQ1NvZkMyY25DK3BwVWU5d3RyV0FHSXB3d1dSOEJJbHkv?=
 =?utf-8?B?OEVtY2dXRzF6V2NqSjlGK1gxdWNFMmlqMDB0dnlqMi85eHA4M0kyR2o2Rkdq?=
 =?utf-8?B?Y2R6cHQvSVFaR1dkUEl2cFJnWnVEZVFoZ1Q4VlRKR0FMMGRPaUFjY3J4SU9K?=
 =?utf-8?B?U2JPREdkTEYwbmErcDlCazR1eEphclFKMUJLQ3M4OHBRbGhLc2pDZW9zemkz?=
 =?utf-8?B?RUgySkxwbVhnUDd3bkdONmRROExZM3M1UGp5Syt1RUdXZkN0cGhhV2oxUUF3?=
 =?utf-8?B?U21xbUZkV1A3bDhMNDhxSjNGbFU0NVB0WXpQZU1YRnVVaXlvUXY4YlBQT0pN?=
 =?utf-8?B?dHdEMXRNbjNTOGE1a0NGSDVzSm5aOGZpcUI0VXNNOWZOZVlKUjQvUlc1VXF1?=
 =?utf-8?B?S0FTenVmVVZRdUtkSFpLQzdtS3pyL3VGT3p0cHpOT0tKSzArZ0xaRHV6RXNi?=
 =?utf-8?B?bXJtOWU2bTBVejRxdHE4N0ZYYnExOXhFazFEaTQ2SGlNUGwxRitoUm5iYWdE?=
 =?utf-8?B?cDZVdlFsR0ppQ0NGVms1VVJsRFFSNFQwb2YxQUtDVFdLTlJ3OWE1UjU1SXRW?=
 =?utf-8?B?SFZEakplOW1XN2NpTlg1RFZBbFRhZlVlc21ZMU92Y0lxdk53WkFZYmg3UWdD?=
 =?utf-8?B?UTRTOGZKMUo0bE0yNVZuWmx1UXpveTFqV20wakhSYVJEZjRxamhZL2NidkZU?=
 =?utf-8?B?UzAvQlJaZU00RVlCTEh3cXhVVzJCejNIa1d5VXVFdVppM0hGNVZOOHRQWUFK?=
 =?utf-8?B?NTJDQk1IZ3U5VjM2ZnZoYVBMWXkrb0NUZDY3NUMxR0JPb1lqWS83Mk40czdq?=
 =?utf-8?B?YTgzUjMxRW1oVitTVER6N2xlblNiMUp6N3BjVFN0YTdDamZMdjRjSmNTaExu?=
 =?utf-8?B?Qy90Q1MvMTFlb2RhbVMzUnpRZ3JFLzN5Y0QwVjVKaDBUbldDZWFSZ1FEUEha?=
 =?utf-8?B?M1IveERIdzY3Q0JwaFBXWWNHclhWWC9IYklJU04rYVFQZ1ZnQUM2aFVwWDNi?=
 =?utf-8?B?Z01PbUlBZWo5ZEVNbGl4cS9SMWd6RXZxbDFMeEdPUUY5cTQzc0MySkNuOHZB?=
 =?utf-8?B?eVpNZUtyNXFZdUNTdmhDMFBjalJRcXU3cGVuaWNpYjd6UmFXOXlxYlFiMW01?=
 =?utf-8?B?U01QeTJPKy85WW1yWlAvYUdwcXNaMHhLY1o5cDlmT2xYZU9VaUlNdkJzSVM1?=
 =?utf-8?B?NUovZGZBN0RFRW9VQldUVjdsSm9TbktGTW02QWRIVThWS2U3K3ZsdEozUGcx?=
 =?utf-8?B?Yk85OE9hdDl2SWJSOUhBRWhQMUVCVTlncGZMMFd3TlVKSFVDZE1JZktPTW0y?=
 =?utf-8?B?U2hPL2V1WWlnYWJiOW05dk5jcUxGN1BZMlN1VmNkbGFhbFNxNDJHRU80SFBD?=
 =?utf-8?B?NWFpTnNZc1o4YzlaNkY4bUhnaHBaNUdMNVB0dkU5cUl6NXdJT2gwNWlMS0ov?=
 =?utf-8?B?UWxnN1FJWmFjOUtmUlBBNlQrOFFqRzBYeVdEUms4WWxvWHJtdWpWbmtBeUky?=
 =?utf-8?B?Ujl0SmhrYlBiVlBJSURJS2RIWXJScWlsR2VXaGlVY1FjMks0b0dldUgyZTVy?=
 =?utf-8?B?YXhkNWoraEx4dXRmdTYxT3RVWU1KRktBSmZZR0xscHZvdnd1bGxIa2RoZVh3?=
 =?utf-8?B?Ti8xbkovSDBZUXdJbFhVdUU0KzViNVQySTJhTXA0Uk5TSFFQL0VoekNOdE5p?=
 =?utf-8?B?elBhNEg1eEtvaGdycnVXWVhnYk5mb1BRaDVaL0RnblY3QmE5dStRUUZQeVZ1?=
 =?utf-8?B?RitDbTYzT0h5cXEyN1U4VU9raEF1aW0rSUFGVG9SSGVOajdnMjAraDdObDRP?=
 =?utf-8?B?UVFjQ2Z1Q2NqRWErQ1ozbDRSODRGa1I1QTZDTEFKQTBub2F3aTA0dmRUK01w?=
 =?utf-8?B?QTk3eFh2cng2UHM4WUV4MEhmWkNWRllyMGg1bVBwVlFpQ1Bra1QrUDZxMVBQ?=
 =?utf-8?B?cFluOUhxZVpEalpKRGZpY2MvSDJ6S2xRaVdOMk4veWZsVjd6dktjSER0NmhK?=
 =?utf-8?B?T1Y3NWZ6YmRmZ1lCY29Sc1JCMFh4NDNiM0NoYXZLWjBOZkUwRzlFcDV3aW5W?=
 =?utf-8?B?bVArMjF2bFpZcGtNbHNBcDl6dm5sR09aZk1sa0taWjgwbzVERU5ZejFHZUl6?=
 =?utf-8?B?SVVibm9Hb1ZGZGNiemtaRGs2Vk01UlBRL3FWOTZlN1hTeXdob3QrVDNzSzNK?=
 =?utf-8?B?UmtxN0VtNTJyN0NCdnZQQktlOUEyZi90eFNYeGNsZmhRSnpVWGl6UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B2365C2429DE08418FCB4768A3F8596A@namprd12.prod.outlook.com>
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
	eGfyJltjWAZCZfO/e8BuZnUzui9ZElM+AbtOeeiaz7lzswwK8VhsQKRqN4SPSuibOK4MeT955dwxMq8XiS0094dkKYFDf+iGl2IYxzJ9cjqxS8WEJHyrWkL4uJs95UyhK+6t4D9klL13gE/w5SsO7YwhcqSz9rKnt9f2uX5ziqwJjnyUynaQa+Ii5kVEhGKqI8Fsyo04ysENHN5qRoiQIfz4pX/KDYb4EoHHHw6wNDXgQRXcfQNPCnFMZDObx+sA8+7NGK4cyj/J4ghRFBHxhuPZToqzkpIw6oenmzWsg8kJcXeHJZoYlPkbHtya5lfmL+LrBuvgEtuB1gTDrBL/3A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rWSrdKYq+6kvxKFSE4XFXi4uS3xD8tJ7WlWVvvEUZWI1rhOcF7QUIUe5ekScp4Nh/6v2Fu1BbOF8tXTAYtnAMdRfbMrJVo/FPSoeCakaCgSGhnntNxGcOvUyvVGN4yWhgI7XIzshtp0WsmaLFADIRDlqdKsK8kZVwAJabwJwFTC0U9K094ERKmtr6a7arpbtgkB6I9JF/vbj/Y2QcKmDC4vuO8T0pi39z0IesysWHmJUaCmytlBobAEGCU0N1+Pj9fisHOm5FRXMMB942bNLVhMVyAivhvPm9Ubq75vPZo+OS9kWhYkaZ+mLitLbfwQhCtZ51PeVS0pUZSLCK8tRiX0i1V0EWjc+BSzjoDPXbgZd67HZ3dR7UJfKsHd6jKLKsvIITZxa1oTqTz1CwMebg4j1qWZL+93IdPG7UmLGGvfmhZUUR7nHmvk9WdEyrZew6j4UCjWEzr0/arMbSmA+7pr1KCi9BMSQMkTmHWKljtnB9/G6lgrNj+IIT/3GvQcdtgHALkqCvNVv1eWoVJAe9xzfve5NOFRZGhfhn1vpM8k1GwPARw8zXzyk09bl1SHOZFtPIao69FScj1umCsvp/q9ZMYHmfQjUoO0KPNMIVwd5HPsm6IAw8ELc0Jju67jMc0bBXVy9IrzRrEoQ2jGRvg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda2c916-f09a-4b6c-ee46-08df5237cff6
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:52:57.5455
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MxYGkln51Wz2TN4QrrQOXmEK+QVSLiv6gkwq6+ornYSKePa1Q6A1m4JvUJZhFjcg/SxkVFMWI5Eq1Cq9pS3M8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB390639
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX7sRbffmeAuEN
 MfXewhtpOg5m9fNjzXo0NzZG5fHA4NSMop+RHfXw9MRdtB4xMYD7HJG+pRhiXATroLa/ix7at1E
 GRu3cQbenViKmKYaOCuhb20WaIr4psicnIakNkA8PgNpuuuV9ZCJIApmCvpnKasyoh4BYJIkDjp
 8jw9Kf/hVRiAD3uH/uoL0282oMoakFNtYpYvdadRZDCz01xPxKFGns0vgMih8Jk23XBEKvFRD7y
 PgXxhfW0VVNtEU68Jtc/nISW0tRZkJJkVhQgeFXMaeFVghS4ccnWll3ncOwVyHR6ronNXHrS+Y1
 Gh2HnMzkaDgGK7M3+wfAK2ZdyOQCuVS37UrDEagRAG++nYk8yj8H/TIbsJhq8AfV+1uICSHtHF9
 qkHU4vToEgkflpGPEfsKhHELjLId9dOr/S9NkIEAKQHzunvdUnnXegE03qhSL35kWB+foEDHbQz
 fpUzdI7utccHk5Ek3tA==
X-Authority-Analysis: v=2.4 cv=ErJHPicA c=1 sm=1 tr=0 ts=6b130c1a cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=QX4gbG5DAAAA:8 a=jIQo8A4GAAAA:8 a=P1QTfc0qGQmePpzoA-EA:9 a=QEXdDO2ut3YA:10
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-GUID: q_Uz4EjdNqmKvBJ2kVgD_fs0EWLCTAqC
X-Proofpoint-ORIG-GUID: q_Uz4EjdNqmKvBJ2kVgD_fs0EWLCTAqC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX+FuTPeN6s+QG
 zc4fntX8CgVqRpnshjtHWbM4f9l8BefM4n4pDtVZ1a9GC5UeVHroBndz/+1B+X38pBaCBMmNh4C
 GvrcGX8RSxUMowqJ9IIhjzG8rArqess=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040075

T24gU2F0LCBOb3YgMTQsIDIwMjYsIFNlYmFzdGlhbiBSZWljaGVsIHdyb3RlOg0KPiBPbiByZWNl
bnQgUm9ja2NoaXAgcGxhdGZvcm1zIChhdCBsZWFzdCBSSzM1ODggJiBSSzM1NzYpLCBEV0MzIElQ
IGlzIHVzZWQNCj4gd2l0aCBhIFVTQkRQIFBIWSBwcm92aWRpbmcgVVNCMyBhbmQgRFAuIFRoaXMg
UEhZIG5lZWRzIHRvIGJlIHJlc2V0IHdoZW4NCj4gdGhlIG1vZGUgY2hhbmdlcywgd2hpY2ggbWF5
IGhhcHBlbiB3aGVuIHBsdWdnaW5nIGluIGRpZmZlcmVudCBVU0ItQw0KPiBkZXZpY2VzLg0KPiAN
Cj4gSWYgdGhlIFVTQkRQIFBIWSByZXNldHMgd2l0aCB0aGUgRFdDMyBJUCBydW5uaW5nLCBpdHMg
aW50ZXJuYWwgc3RhdGUNCj4gY29ycnVwdHMgcmVzdWx0aW5nIGluIHRoZSBVU0JEUCBQSFkgbm90
IGJlaW5nIGFibGUgdG8gbG9jayBzb21lIFBMTA0KPiBjbG9ja3MsIHdoaWNoIGVmZmVjdGl2ZWx5
IHJlbmRlcnMgVVNCMyB1bnVzYWJsZS4NCj4gDQo+IFRvIGZpeCB0aGUgaXNzdWUgdGhpcyBhZGRz
IGEgUm9ja2NoaXAgVVNCRFAgc3BlY2lmaWMgcXVpcmssIHdoaWNoIHdpbGwNCj4gYXNzZXJ0IFBI
WVNPRlRSU1QgYmVmb3JlIHRoZSBhY3R1YWwgUEhZIGlzIGRpc2FibGVkIGFuZCB3aWxsIGRlYXNz
ZXJ0IGl0DQo+IG9uY2UgdGhlIFBIWSByZXR1cm5zLg0KPiANCj4gVGhlIHF1aXJrIGlzIHNraXBw
ZWQgd2hpbGUgRFdDMyBpcyBzdXNwZW5kZWQsIGFzIGl0cyByZWdpc3RlcnMgbWF5IGJlDQo+IGlu
YWNjZXNzaWJsZSBhbmQgdGhlIGRldmljZSBiZWluZyBzdXNwZW5kZWQgaXMgYSBxdWlyayBpbiBp
dHNlbGYgKHRoZQ0KPiB2ZW5kb3IgQlNQIGVuYWJsZXMgcnVudGltZSBQTSB3aXRoIHZlcnkgc2hv
cnQgYXV0b3N1c3BlbmQgYXMgYQ0KPiB3b3JrYXJvdW5kIGZvciB0aGlzIGlzc3VlKS4gVGh1cyB0
aGUgY29kZSBqdXN0IGVuc3VyZXMgdGhlIFBNIHN0YXRlDQo+IGRvZXMgbm90IGNoYW5nZSB3aGls
ZSB0aGUgUEhZIHJlc2V0IGlzIGdvaW5nIG9uLg0KPiANCj4gTm90ZSwgdGhhdCB0aGUgc2FtZSBw
bGF0Zm9ybXMgYWxzbyB1c2UgRFdDMyB3aXRoIGEgZGlmZmVyZW50IFBIWQ0KPiAocm9ja2NoaXAt
bmFuZW5nLWNvbWJwaHkpLCBzbyB0aGUgUEhZIGNhbGxzIGFyZSBwcm90ZWN0ZWQgYnkgYQ0KPiBk
cml2ZXIgbmFtZSBjaGVjay4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFNlYmFzdGlhbiBSZWljaGVs
IDxzZWJhc3RpYW4ucmVpY2hlbEBjb2xsYWJvcmEuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNi
L2R3YzMvS2NvbmZpZyAgICAgICAgIHwgICAxICsNCj4gIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1y
b2NrY2hpcC5jIHwgMTU0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQ0K
PiAgZHJpdmVycy91c2IvZHdjMy90cmFjZS5jICAgICAgICAgfCAgIDMgKw0KPiAgMyBmaWxlcyBj
aGFuZ2VkLCAxNTMgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9kd2MzL0tjb25maWcgYi9kcml2ZXJzL3VzYi9kd2MzL0tjb25maWcN
Cj4gaW5kZXggM2MxMjBlYTk3NDZkLi5jODZjMWFjMjkzYmYgMTAwNjQ0DQo+IC0tLSBhL2RyaXZl
cnMvdXNiL2R3YzMvS2NvbmZpZw0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL0tjb25maWcNCj4g
QEAgLTE5Myw2ICsxOTMsNyBAQCBjb25maWcgVVNCX0RXQzNfT0NURU9ODQo+ICBjb25maWcgVVNC
X0RXQzNfUk9DS0NISVANCj4gIAl0cmlzdGF0ZSAiUm9ja2NoaXAgRFdDMyBQbGF0Zm9ybSBEcml2
ZXIiDQo+ICAJZGVwZW5kcyBvbiBBUkNIX1JPQ0tDSElQIHx8IENPTVBJTEVfVEVTVA0KPiArCWRl
cGVuZHMgb24gUEhZX1JPQ0tDSElQX1VTQkRQIHx8ICFQSFlfUk9DS0NISVBfVVNCRFANCj4gIAlk
ZXBlbmRzIG9uIE9GDQo+ICAJZGVmYXVsdCBVU0JfRFdDMw0KPiAgCWhlbHANCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jIGIvZHJpdmVycy91c2IvZHdjMy9k
d2MzLXJvY2tjaGlwLmMNCj4gaW5kZXggNDEyOWFlZmQ2YThiLi4yNWJmMjc5NGMxZmMgMTAwNjQ0
DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jDQo+ICsrKyBiL2RyaXZl
cnMvdXNiL2R3YzMvZHdjMy1yb2NrY2hpcC5jDQo+IEBAIC0yLDExICsyLDEyMCBAQA0KPiAgLyog
Q29weXJpZ2h0IChjKSAyMDI2LCBDb2xsYWJvcmEgTHRkLiAqLw0KPiAgI2luY2x1ZGUgPGxpbnV4
L21vZHVsZS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L3BsYXRmb3JtX2RldmljZS5oPg0KPiArI2lu
Y2x1ZGUgPGxpbnV4L3BoeS9yb2NrY2hpcC11c2JkcC5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L3Bt
X3J1bnRpbWUuaD4NCj4gKyNpbmNsdWRlIDxsaW51eC93YWl0Lmg+DQo+ICAjaW5jbHVkZSAiZ2x1
ZS5oIg0KPiArI2luY2x1ZGUgImlvLmgiDQo+ICANCj4gIHN0cnVjdCBkd2MzX3JvY2tjaGlwIHsN
Cj4gIAlzdHJ1Y3QgZHdjMwkJZHdjOw0KPiArCXdhaXRfcXVldWVfaGVhZF90CXBoeV9yZXNldF93
cTsNCj4gKwl1OAkJCXBoeV9yZXNldF9hY3RpdmU7DQo+ICsJYm9vbAkJCXBtX3N1c3BlbmRlZDsN
Cj4gK307DQo+ICsNCj4gK3N0YXRpYyBpbmxpbmUgc3RydWN0IGR3YzNfcm9ja2NoaXAgKnRvX2R3
YzNfcm9ja2NoaXAoc3RydWN0IGR3YzMgKmR3YykNCj4gK3sNCj4gKwlyZXR1cm4gY29udGFpbmVy
X29mKGR3Yywgc3RydWN0IGR3YzNfcm9ja2NoaXAsIGR3Yyk7DQo+ICt9DQo+ICsNCj4gK3N0YXRp
YyB2b2lkIGR3YzNfcm9ja2NoaXBfc2V0X3N1c3BlbmRlZChzdHJ1Y3QgZHdjM19yb2NrY2hpcCAq
ZHdjX3JrLCBib29sIHN1c3BlbmRlZCkNCj4gK3sNCj4gKwlzdHJ1Y3QgZHdjMyAqZHdjID0gJmR3
Y19yay0+ZHdjOw0KPiArDQo+ICsJZ3VhcmQoc3BpbmxvY2tfaXJxKSgmZHdjLT5sb2NrKTsNCj4g
Kw0KPiArCXdhaXRfZXZlbnRfbG9ja19pcnEoZHdjX3JrLT5waHlfcmVzZXRfd3EsICFkd2Nfcmst
PnBoeV9yZXNldF9hY3RpdmUsIGR3Yy0+bG9jayk7DQo+ICsJZHdjX3JrLT5wbV9zdXNwZW5kZWQg
PSBzdXNwZW5kZWQ7DQo+ICt9DQo+ICsNCj4gK3N0YXRpYyB2b2lkIGR3YzNfcm9ja2NoaXBfcGh5
X3ByZV9yZXNldChzdHJ1Y3QgZHdjM19yb2NrY2hpcCAqZHdjX3JrLCBpbnQgcG9ydCkNCj4gK3sN
Cj4gKwlzdHJ1Y3QgZHdjMyAqZHdjID0gJmR3Y19yay0+ZHdjOw0KPiArCXUzMiByZWc7DQo+ICsN
Cj4gKwlndWFyZChzcGlubG9ja19pcnFzYXZlKSgmZHdjLT5sb2NrKTsNCj4gKw0KPiArCWR3Y19y
ay0+cGh5X3Jlc2V0X2FjdGl2ZSB8PSBCSVQocG9ydCk7DQo+ICsNCj4gKwkvKiBEV0MzIGJlaW5n
IHN1c3BlbmRlZCBhbHNvIHdvcmtzIGFzIGEgcXVpcmsgKi8NCj4gKwlpZiAoZHdjX3JrLT5wbV9z
dXNwZW5kZWQpDQo+ICsJCXJldHVybjsNCj4gKw0KPiArCS8qDQo+ICsJICogQXNzZXJ0IFVTQjMg
UEhZIHNvZnQgcmVzZXQgd2l0aGluIERXQzMgYmVmb3JlIHRoZSBleHRlcm5hbA0KPiArCSAqIFBI
WSByZXNldHMuIFRoaXMgZGlzY29ubmVjdHMgdGhlIFBJUEUgaW50ZXJmYWNlLCBwcmV2ZW50aW5n
DQo+ICsJICogdGhlIERXQzMgZnJvbSBpbnRlcmZlcmluZyB3aXRoIFBIWSByZWluaXRpYWxpemF0
aW9uIGFuZA0KPiArCSAqIGF2b2lkaW5nIExDUExMIGxvY2sgZmFpbHVyZXMuDQo+ICsJICovDQo+
ICsJcmVnID0gZHdjM19yZWFkbChkd2MsIERXQzNfR1VTQjNQSVBFQ1RMKHBvcnQpKTsNCj4gKwly
ZWcgfD0gRFdDM19HVVNCM1BJUEVDVExfUEhZU09GVFJTVDsNCj4gKwlkd2MzX3dyaXRlbChkd2Ms
IERXQzNfR1VTQjNQSVBFQ1RMKHBvcnQpLCByZWcpOw0KPiArfQ0KPiArDQo+ICtzdGF0aWMgdm9p
ZCBkd2MzX3JvY2tjaGlwX3BoeV9wb3N0X3Jlc2V0KHN0cnVjdCBkd2MzX3JvY2tjaGlwICpkd2Nf
cmssIGludCBwb3J0KQ0KPiArew0KPiArCXN0cnVjdCBkd2MzICpkd2MgPSAmZHdjX3JrLT5kd2M7
DQo+ICsJdTMyIHJlZzsNCj4gKw0KPiArCXNjb3BlZF9ndWFyZChzcGlubG9ja19pcnFzYXZlLCAm
ZHdjLT5sb2NrKSB7DQo+ICsJCWR3Y19yay0+cGh5X3Jlc2V0X2FjdGl2ZSAmPSB+QklUKHBvcnQp
Ow0KPiArDQo+ICsJCWlmICghZHdjX3JrLT5wbV9zdXNwZW5kZWQpIHsNCj4gKwkJCXJlZyA9IGR3
YzNfcmVhZGwoZHdjLCBEV0MzX0dVU0IzUElQRUNUTChwb3J0KSk7DQo+ICsJCQlyZWcgJj0gfkRX
QzNfR1VTQjNQSVBFQ1RMX1BIWVNPRlRSU1Q7DQo+ICsJCQlkd2MzX3dyaXRlbChkd2MsIERXQzNf
R1VTQjNQSVBFQ1RMKHBvcnQpLCByZWcpOw0KPiArCQl9DQo+ICsJfQ0KPiArDQo+ICsJd2FrZV91
cCgmZHdjX3JrLT5waHlfcmVzZXRfd3EpOw0KPiArfQ0KPiArDQo+ICtzdGF0aWMgdm9pZCBkd2Mz
X3JvY2tjaGlwX3BoeV9yZXNldCh2b2lkICpkYXRhLCBpbnQgcG9ydCwgYm9vbCBwcmUpDQo+ICt7
DQo+ICsJc3RydWN0IGR3YzNfcm9ja2NoaXAgKmR3Y19yayA9IGRhdGE7DQo+ICsNCj4gKwlpZiAo
cHJlKQ0KPiArCQlkd2MzX3JvY2tjaGlwX3BoeV9wcmVfcmVzZXQoZHdjX3JrLCBwb3J0KTsNCj4g
KwllbHNlDQo+ICsJCWR3YzNfcm9ja2NoaXBfcGh5X3Bvc3RfcmVzZXQoZHdjX3JrLCBwb3J0KTsN
Cj4gK30NCj4gKw0KPiArc3RhdGljIHZvaWQgZHdjM19yb2NrY2hpcF9waHlfdW5yZWdpc3Rlcl9y
ZXNldF9oYW5kbGVyKHZvaWQgKmRhdGEpDQo+ICt7DQo+ICsJc3RydWN0IGR3YzNfcm9ja2NoaXAg
KmR3Y19yayA9IGRhdGE7DQo+ICsJc3RydWN0IGR3YzMgKmR3YyA9ICZkd2NfcmstPmR3YzsNCj4g
KwlpbnQgaTsNCj4gKw0KPiArCWZvciAoaSA9IDA7IGkgPCBkd2MtPm51bV91c2IzX3BvcnRzOyBp
KyspIHsNCj4gKwkJc3RydWN0IHBoeSAqcGh5ID0gZHdjLT51c2IzX2dlbmVyaWNfcGh5W2ldOw0K
PiArDQo+ICsJCWlmIChwaHkgJiYgIXN0cmNtcChkZXZfZHJpdmVyX3N0cmluZyhwaHktPmRldi5w
YXJlbnQpLCAicm9ja2NoaXAtdXNiZHAtcGh5IikpDQo+ICsJCQlya191ZHBoeV91bnJlZ2lzdGVy
X3Jlc2V0X2hhbmRsZXIocGh5KTsNCj4gKwl9DQo+ICsNCj4gKwlXQVJOX09OKGR3Y19yay0+cGh5
X3Jlc2V0X2FjdGl2ZSk7DQo+ICt9DQo+ICsNCj4gK3N0YXRpYyBpbnQgZHdjM19yb2NrY2hpcF9w
aHlfcmVnaXN0ZXJfcmVzZXRfaGFuZGxlcihzdHJ1Y3QgZHdjMyAqZHdjKQ0KPiArew0KPiArCXN0
cnVjdCBkd2MzX3JvY2tjaGlwICpkd2NfcmsgPSB0b19kd2MzX3JvY2tjaGlwKGR3Yyk7DQo+ICsJ
aW50IGk7DQo+ICsNCj4gKwlmb3IgKGkgPSAwOyBpIDwgZHdjLT5udW1fdXNiM19wb3J0czsgaSsr
KSB7DQo+ICsJCXN0cnVjdCBwaHkgKnBoeSA9IGR3Yy0+dXNiM19nZW5lcmljX3BoeVtpXTsNCj4g
Kw0KPiArCQlpZiAocGh5ICYmICFzdHJjbXAoZGV2X2RyaXZlcl9zdHJpbmcocGh5LT5kZXYucGFy
ZW50KSwgInJvY2tjaGlwLXVzYmRwLXBoeSIpKQ0KDQpDb3VsZCB0aGUgcGh5IGRyaXZlciB2YWxp
ZGF0ZSB0aGlzIGluIHJrX3VkcGh5X3JlZ2lzdGVyX3Jlc2V0X2hhbmRsZXIoKQ0KaW5zdGVhZCBv
ZiBoYXZpbmcgdGhlIGdsdWUgbWF0Y2ggb24gdGhlIHBoeSBkcml2ZXIgbmFtZT8gSSdkIGF2b2lk
DQpiYWtlZC1pbiBrbm93bGVkZ2Ugb2Ygd2hhdCBwaHkgdG8gdXNlIGluIHRoZSBnbHVlIGNvZGUu
IEJ1dCB0aGlzIGNhbiBiZQ0KYSBmb2xsb3ctdXAgY2hhbmdlLg0KDQo+ICsJCQlya191ZHBoeV9y
ZWdpc3Rlcl9yZXNldF9oYW5kbGVyKHBoeSwgZHdjM19yb2NrY2hpcF9waHlfcmVzZXQsIGR3Y19y
aywgaSk7DQo+ICsJfQ0KPiArDQoNCkFja2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXll
bkBzeW5vcHN5cy5jb20+DQoNCkJSLA0KVGhpbmg=
