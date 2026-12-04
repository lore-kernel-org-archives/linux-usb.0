Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796411877;
	b=aQr8ta0j435x8vdCF1e9aDpPVssSzjx8K3Kjp/m5NJJDWzbb6+Dzrr1ndc6mUDJjBf+6
	 nJROo0VWqMYp8GnTzkefo/jaeFd6IH5U/tgWCj6TpO5utJCSUwif+pKp+htC5w0ngwmQD
	 zDbkTE6wnzgdg3+dFBNfX0RAlpcGfkEElzswTUHq+nPLJRAqkjJLhGuXLLIJXHDHzEK3o
	 jm17tU7wOFoy0fPlLNpe6TRo7XZxdTnxOZuQ3glyJvgdsK4HKPLIQbVVBqst5WcyAZP48
	 LHDEVjcUXHv7/pQIvAEnRkBMT0gZYL4o9w0k0XpZijwvsTvmghdx2A15KPnpowOO6fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411877;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EzPMuYcFRwTkicfo6B1kD4Wzf7hCcFFtlgfe6CDvt/A=;
	b=HdXGQx7dRma6qmGCaPKomkVqc+PnLHTiikOOgPI5C8Y4L9JOpho0aGgNB/lZeCqgVRd0
	 lSrxjPF3VrfpAJolyoL+2L2H5xETfNTrSmPtwZ3PjxWa87qUyOt0jIg5PADASGLWAnT0k
	 0O/f5EJP87J3Q3IeupNZ+MHSdrYkUpCZKh2Gx+1TrB9jMbS98EuuZlmoiQsLskoDwUdJo
	 UE6cWb2h13V1CZacSe53p0T7GPu7sZJu6Wy8l9ASCtFOSevyc05+UnJnBjEsxgvUAwqsE
	 yzGhNCXr+gvYybQN1N0THbTE16r2pj738lqnXpa0MM1s+oNlaPehZXHGi2UEECtiDHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Me4lcuGV;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RkG7gbIh;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FOeGU4j4;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DFB606A32F;
	Fri,  4 Dec 2026 19:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Me4lcuGV;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RkG7gbIh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FOeGU4j4
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9ZmL4121911;
	Fri, 4 Dec 2026 11:17:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=EzPMuYcFRwTkicfo6B1kD4Wzf7hCcFFtlgfe6CDvt/A=; b=
	Me4lcuGVIegLTWEnjVvLK8fyBGBZm+Q8hHYKRSbkwqsg72P7GfZBdgicF+m8GFjP
	zy2PMP+x59iwRnKwLE6RsLnbs8SMTNICJi5Y1d40Pl6qz3HjLFkVsKX9EOHBqdQL
	+3NRHHHnqsGk9zkcOS3dOaTBmk+W7H9uSvHSzSTssWh46J3hoykNosKb+t7ddmmy
	y4GqYBtPUNLHHno4vc9XqbSVMohq+qRfmFaBIO4GdxOzIIHc+vH9XNHDbDb8L4K2
	j+BwAUpCd6uHAWb9P/xx/pnhcoDeZGDvGT/3CLJtEjbHuhOzqd/KB4xksmW5oc9e
	OLUl/H9wVpyQOHHIz12Gig==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9dg1r3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796411865; bh=EzPMuYcFRwTkicfo6B1kD4Wzf7hCcFFtlgfe6CDvt/A=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=RkG7gbIh8qFcLE+wvme9bfzHcKk629Fs0wO6reWjBHGI0Qpm4bdX3X7gKQirrD4bu
	 VqzpsIjkLxyL5q21NiMU89CEZ7xd3J3fOuXSMl2pAiSap/aJUjAxwF11/Bh2OCmmgI
	 d/8tBFhQkmCyTBm06u4k23SMnf+5EtJAO70mpV0DKre1FLqQDAUIJV03LFXJY5pfpH
	 aBMxpVgKH41StysNDZoUTPCfF7HoB9acHoYiqR87sPRMKGqgGZM4niRibVe98WE/Te
	 cWJSy4Dmgl+pwUEiM5pkDzShTyFX3EyhUa6cmtZdY+jjnpBq115YUMYpFDhygMCsRk
	 +S0CTslvB2AUg==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id BE7B740136;
	Fri,  4 Dec 2026 19:17:44 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id E0E06A00BB;
	Fri,  4 Dec 2026 19:17:43 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FOeGU4j4;
	dkim-atps=neutral
Received: from BL0PR07CU001.outbound.protection.outlook.com (mail-bl0pr07cu00102.outbound.protection.outlook.com [40.93.4.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 70092401ED;
	Fri,  4 Dec 2026 19:17:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9tSgRaVXIg9T82PP7zfjaaccoLl10x+9WJj4jOtSVCH6OaTqbhlp1rzs52N9hIz6JI4SQqZknYRLPq+fJGKaHrMayHTXW/gD0pTrUmRdTzMBKGCCMbom46HNCy6ZToSWNSm2MG3O5d+uNgDLgKXKqJgRs+Bhtit5GP97D6c+j5MrgW1vboIJXpAFT5gZoLKknXgKOPm896hUjo5lfZzEhH55WQT0CwS3dAxxTV0xl7ymHqDZ0t0iIUnEg+uFHjuZTLB/OtGxI1pYX0gpFYHxELJN6qf5iGghh9rc+0h0JJPypSu7VyEz/gsdY18f1J3Qvr6eDMHz6II5bojxM4bNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzPMuYcFRwTkicfo6B1kD4Wzf7hCcFFtlgfe6CDvt/A=;
 b=mABY7aGAxf5RBZvEGgBKhUfVwSuI46kuQ8Z5530j1MTC2KzHh5rERK2R5o8bH6CRSuNHn+Sm1nq42Jl2fcHiufn1ACtJ0RbXZ6YKk8RA17NsliPu7giTgXyruA9kUxMu4NCAsEEox3JtUmO1R5bnwVwFiwYr9I+Vo17K2EebMBujjAvN4wyVIUYSqM71gqu09eXbHsiZZL+LFu7xU8aXCiXUOIILzKZnRmGdqSwVgDhmmtNg5Tw5QE7cHZDSeCEn+fKJdjdOGd5sCEtdunrCUlU35KgB1mOSo8ehtM7NIim3oYW2YeRaMnJT+nVEz6nIjunjYEmNbe7Bep2t0QhjGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzPMuYcFRwTkicfo6B1kD4Wzf7hCcFFtlgfe6CDvt/A=;
 b=FOeGU4j4g7xIB+qZhnZ/2rAMDVVooEqMB5GEnskw94oAgWuQiPBV/lj73zgXebqYJFJCFSenctrrojK/GznPRdSo/IBBOhwN8PbQHp8BcsSn5goOdmjIELE3GQ3gaM+iv0xanVKZc6Pg1ShTP9WjVcumWiQvycN+Sn1WR2MvJ1Y=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB6606.namprd12.prod.outlook.com (2603:10b6:8:d2::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:17:31 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:17:31 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Inochi Amaoto <inochiama@gmail.com>
CC: Minas Harutyunyan <hminas@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Felipe Balbi <balbi@ti.com>, Paul Zimmerman <paulz@synopsys.com>,
        Dinh Nguyen <dinguyen@opensource.altera.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Thread-Topic: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Thread-Index: AQHdcaGi9VmLE8X/DkmVgRzGyhTpvbdNZLcA
Date: Fri, 4 Dec 2026 19:17:30 +0000
Message-ID: <axMRKl7Cmflc4dmh@vbox>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-2-inochiama@gmail.com>
In-Reply-To: <20261111055628.183891-2-inochiama@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB6606:EE_
x-ms-office365-filtering-correlation-id: c16b9e65-59cd-46ab-4e17-08df523b3e2b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|3023799007|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info:
 ZdKG0PemXUbcz4mYGRVNF51svoRYaVAL1dVemKDtu9vCELlD/XdMB93VsP9rk14SWnwv6s81jIT38uLh9A+xBqTP6g3+js4bamRnukljvv2d6KWOV5O3pwKe4+hI0FxNIjpHAo/M/HZnBUnDagquQgBMGlJZ+dfu3fHzhVDnkEI4AUK2P04HxFTEGG4d4lq5UdeRewnp1CINqtIBpJ7/d7He5pRPxm5vUggsU0aESgqg2uf9qGn4KGS3sGER3Vp/ImjlmiZcQQgxLjIjvl/5Way0jWTNoWrTeTGw23AAcvXFPSqXp9SeCyowADD51c8FS4eTyTvKQ18CLM7q/f1FTIKe+qfreAD9/0dnNnwpoD72SXnrnZk82n49X8Org8Oyd/NyL7i0P/glGXdcGA8qDCjfW2JH1DyA5OxD8kbGEz8qDmXQjRBgXO62WHljWFKRLt1eFUOAieJ/grpjTXhnx9Bif0BymASX8RL23AeDLVa/mQ2sJqomsSf1+QmN+jAu3K5O8bb+Egz1aG2a0CmepOhSDe6SRGmXfuqP255dV8qAChBotSH98eTA8JRLPLagSVw7znHYFUzT71EeghW/Kzt3PrKbbFwX26rYbkk483lacidoZCugbLEIY83g7xuw0pf1otqJzVok/zbouIZ2MkX17gEHsoN8xSvroVktdIoYjisLUIwExRAQusPzzb+YxnuBUQ7Jx+SycqS8nA6EKngd57FTJ9jhdLYJfDbFcUI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QnJsQkpaYzhFNmpGZm1OTzM1Y2ZLUG8zU1pNZFhubmx5MXYxZkNxMUg2QlBv?=
 =?utf-8?B?RU1qTXlYSVdnbnNMaE9PRWhQbEp0d0NBTmNmajhaUnMrTG1TRVYvck5teTc3?=
 =?utf-8?B?U28wNjZ6SyswQzY0emZFTXBqMDJSb0EyVVJsVlhCK2lqdHU0dmR3eE5KMTE0?=
 =?utf-8?B?SjErZE1WOGpXcExuK0s1QmV5M1FGVTZiQm55QTlNMUVZWXIwNXlGaDdqSGZI?=
 =?utf-8?B?QVN3dmxwcDFOL0pDOXZNQzM5SWVVUml3YnBFNWs5SDAwc3BiRjlrUkQ4aExs?=
 =?utf-8?B?ajNIcWh5Z01xa0JvUWttNzN4MngvVGhaT3BIZXZkeEtTcFA3NE9DbWpyMUtn?=
 =?utf-8?B?cFpjL2hBb2oxSTVFa3pkcTZRbjBub002dHZPdTlaTUV4MWgxM29XQUEvOUxt?=
 =?utf-8?B?MzRuQUQ2czg3cGoxRStaZFF5VnBqZnJFcVNiYWRYcXpmZkhrRWhNdHByTnU1?=
 =?utf-8?B?QzRLNGFQV045VUx5V3ZTNXhsbnRaN3dDdGNkVUc3SC9kSjJ0M2NlVHFQZ1RS?=
 =?utf-8?B?b2phcS9YZGgrTmR2ZnpaR0dhVlBhNEl6dUNwRGpJKzFQcDRFVEppM2dWQnpW?=
 =?utf-8?B?Y01mV042SWtkeVEwbVc0MFp5NjJyUEs3bWZYR1JNK3hHY1lWS2FoKzc5b2Er?=
 =?utf-8?B?OSsyRG1vN3Y0bndDV2tkTk9ubTU5RVNid01XOWxVTEhwaVh0RlFTMmVJbHdw?=
 =?utf-8?B?ZTdsRUpyNTVBd1J4ZE4rUHpoeUFjNGFHWDhiTk9CM0krOEFvY0ErMDZBdjhG?=
 =?utf-8?B?S3R2S0lldEFpUU93bG16TzBVYWhVZ0lML0wxV1JBYTIyYU9iUWMyQUR1bzkz?=
 =?utf-8?B?Z2p0VEY1dE1mQktoMHUzdTBzSllXRFFRSXVpeWdpVk55TjJhcGVSUzdkM3pG?=
 =?utf-8?B?cG1DOGpiRS9rRk9ESHNZYkpiTkN0TnlNUzExUUJoVDEyTmFZckNZVjduckoz?=
 =?utf-8?B?cUd2V010N2taaDJ5NkJoMVNweVJib3AvdTVFQm8vMFNWMzVTNW45NmtLd2cw?=
 =?utf-8?B?ZFYydWJnbERzdjlSMW9TeUJSbGR1ZVJYQjg5V3Nob1gxUE5CZHQzSnFrQlZR?=
 =?utf-8?B?M2VjeUx1cU9iKzltekQvTjJoSUY3bVovR0dQWm1iWlpoTTRSR0FHcVNsRlkv?=
 =?utf-8?B?S2orMXFkeEdCdUFVbS9HUzQzbkl4VHJxN3I3Qk9sd1R4aE1LeWYvLzJLTGpO?=
 =?utf-8?B?WG5VT05reTNOV0dKT29MWGdmVTBFN3diUklxZHNJYXBNVDdDanpBbUhLN0lB?=
 =?utf-8?B?bFVYSUY3MmY0TytoTVVOelMxZW1zM01sRVRQSEtRTmhWR09rV1lEOHl5MmF5?=
 =?utf-8?B?TFNxeThMSTIrZlh4b1lWV1lZeGxIenFIeHdwK0JKWUdHVjdiOHRVeFJlMkFP?=
 =?utf-8?B?T2FiLzBFMmYzeDhSUitGaU5kMFdYU1M2c1psSVdIbHFjVUhaZGJVUkdEczRz?=
 =?utf-8?B?TWxDUFM4dHp4T3BWaERpQlN2MVd3LzNlSmltMlQ1RVZrOU5YdUxXdXZjb01F?=
 =?utf-8?B?WVRoRWdQRmQ1RWZIdytYc1ByczBDZURLdjZEb0RteFZ6RlZkYU9WbnBkZ01V?=
 =?utf-8?B?bXpPN1RIbjcxSUI0QVlYU3h5a0wwRm01Rys3NDVEQWJ3MGZlNVoxVUFCVHFB?=
 =?utf-8?B?R2ZxeG5LZXR2Rm9ENW16dk5HYThtcGNDUi9sckR3Tm5LZVI2RFhkNUR2cy9I?=
 =?utf-8?B?bmQ3ZWh1Um5zNEZ4TzhtK0VObFQybkx2bTVuN3krTVFTdFV0KzdHQ3VFQ0lW?=
 =?utf-8?B?N3NSQnJweU9PZVo5R205c2M3WlpkM21LaVh4OWxtQ25uQWNWaTFFcGlLUmsx?=
 =?utf-8?B?aWZKQVd4UjhuamxhU3I2RTBPdXRkVWRVR0xMcWdEc29HcEozQkloVGMrQkds?=
 =?utf-8?B?RDZsbFJEb0V0ZTJONUhHWGZLZmJWclBINk9EUHVicnkxQXJWVVpqektPOXJj?=
 =?utf-8?B?MnQ0aWl4QVJKVXdrMXhqcFBNTUJlWGRIRTBxU0YvSXFGK3hSUkxhSEVTbU5M?=
 =?utf-8?B?Wmp5b2VOZENIREtVbThCNzBvdkF3cDNCc2hDMlpYT0F5YlV2R25ybnpuRlk5?=
 =?utf-8?B?N2p4L2VCd2lsT0dYQWluU2tYVFRpVnNkNDhocFhvVEJ2b252azltMXJhN2RY?=
 =?utf-8?B?bWtZdnZBUnEyVTFhWkdIa1ZCTWRKS0RTbzVYQ1hVSEFLb3cybE5EeDBEZ0J1?=
 =?utf-8?B?bEFjQlptODdBZ1JyRUtncFQ3aU9PdWJMbUlCa2p1aXV5cW5qM3lCTXVKVUJm?=
 =?utf-8?B?OGpJR3FBOE1ZQk15cm12eHo1QkkzRC9aQWQxWHYya1c1Rkl0a0FnUFBlcGFK?=
 =?utf-8?B?Q29LS3RSaHF6ampkc2hVRXZGVUpDUU9uOTZQV084ZXVGUlFhSUdMUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <514B0B98A2DA09498272EDE508341E21@namprd12.prod.outlook.com>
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
	ATGfdWvGRArCyYEPYOVO+75AF2kXmVVGVADQMr7Ch7M/ZXAx5EyMQGLRYkxDgaNW/4zI9NcnlKBxB+oa8TPxfP1KUp4vmpHdZCAG0znsabJFNUjKYyuNDzItpdwC2Tot85JRYS7RkoZ7QQspXxJOVqC4DO/hYwI1B9k+Yxpl0nTNYUbUFFlJvWOTrrBBZXJa6wpziP0fKVCTZtgCq1ZVE2wqrhEiXhcriycECoxjZ8aBwQAWKDbZmNE3VptDrAxo2ErcbidTZZdh9e78vzByvTSiizNKjC0fQmvRHCz806P0/32hXFmG3rFDTdj0kSgsJorkAUSetya5YM+3nZt+Fw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	B17nLHdlFkivJhBO5xgC+w8nYzltTrv+fdt38x/ZobxcKawryA2+0z/ufi8tjFH8hKyAUAlbhHnbvScxJM9CicXZNDuFJHlo+8b8GM5VIElPVbWZKM1ws2vJWXp+xhfds5p6hOhFnvWBLTaA6K9pUyYIKWDBD0Q7/wnx6cQKILtLhYpKNua3iNDW5wGZQql95xYCh+7IUm4qvXTGrk078xpX3MRXKZ748hFH5IjtUGQUmxxcRJYGAfBEwIjFc0EHlDJ7n0jh9jAE2nbaK2X0xBzbkIFcyq29kjJ/WviUhaxlMT3PiIY1KT9evdQ6UWtj9obBcdrZQrRnjlFu3GF5cE0z1utYRIIrLQact2AFf5EcqAPPkowlAK+Yq/SPaYuRoo7MHX/E0vrayOl+MmLJ1VPWzaHaqUWtW6medqbCFpYD5hqo2PSE/o2gDPwq04MDnnTDhSLdt01Q4gFw2cDjuPzbf+/onrkdYeDXeMNMkJjQNBekzvL5N/C6Tq736uDVDMfLrlxTLu/hgXTAMXGuDO5jr+9ekeryZZxavGVgw5PcWx4evyAhhp8kDX3JVhAzxSVmd8bDOECz513sp/u92maRemkbX8lqQGw8D/0F0IzLkCmdPtt9ugazUG3XnRxFqGV8JmAHwa2rqA3kXT2NYA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c16b9e65-59cd-46ab-4e17-08df523b3e2b
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:17:30.9232
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8dAeTnAcRMHhhClOWT0UFr70nkd0EwLGaFgCHKCcQSMfM9BjtbfiEUNAEeiz9JKuMiRot47RnIxAT2pfd2A3dQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6606
X-Authority-Analysis: v=2.4 cv=JsFkP84C c=1 sm=1 tr=0 ts=6b1311da cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=pGLkceISAAAA:8 a=jIQo8A4GAAAA:8 a=Wax-Lx7TSizGCJGL-u0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: GB4x1d9OH70IRxJSXgLZyFyL-a2jTym2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfXwO9fTrF4xsCL
 FAk4XrHoPrF0CMPjtp4W4AGAPXSEulLn933CzXGbfb8K/pAjKtEDyvNqTq+bPvfx+cibYb9bK3D
 9+f1wg8d8do3iunb4eJinq1TqWTxQI4=
X-Proofpoint-GUID: GB4x1d9OH70IRxJSXgLZyFyL-a2jTym2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX2u+XjxQi/QlX
 c5Svwy6zRKq/iAljFImTxjJveIt2WcKwSEaNgdSemu1zXD2LVaVISCbKYWI9wuDfrYM2pGun2fD
 ZUYH41ugKH4/hFdhiBnre0zAb26pxK/ZjokScby6cHERWRO7GUNGay2qfgsNuXxYTjGW9VUez0e
 3WwY1sCQJ+ylWIcy1GBg4PQh0DHBIh/dVnvEgBuuucz9yRwFWuuNOFcTHt0PJ9T78IMAiuTWcjo
 sgpOtY2MSqTRjfna1wBgWjUzADWHUTgRczmz+psINSlk2QOVrLpy6UfG+fI+ECcAEiQQyDcv5pf
 ZUfodwAH9BNpI9azGSYjjNwNnKS49osxBdUSMyN09nTCcqAMFz2egLMoMx2HDhI45j80LKY3ZH6
 SGyp2BMFZ7bSTO+NyUpukhuPdFRida/zXnHnBDUx2trF8S1kBcUMD3S7WjCyFxm8OPmR4qixBAf
 HDQ3J2nfNCqW1k8oTbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 phishscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040076

T24gV2VkLCBOb3YgMTEsIDIwMjYsIElub2NoaSBBbWFvdG8gd3JvdGU6DQo+IFRoZSBjb25uZWN0
b3IgSUQgd29yayBpbml0aWFsaXplcyB0aGUgcGVyaXBoZXJhbCBjb250cm9sbGVyIGFuZCBjYWxs
cw0KPiBkd2MyX2hzb3RnX2NvcmVfY29ubmVjdCgpIGV2ZW4gd2hlbiBubyBnYWRnZXQgZHJpdmVy
IGhhcyByZXF1ZXN0ZWQgYQ0KPiBjb25uZWN0aW9uLiBBZnRlciBhIGhvc3QtdG8tZGV2aWNlIHJv
bGUgY2hhbmdlLCB0aGlzIGNsZWFycyBTRlRESVNDT04NCj4gYW5kIGxldHMgdGhlIGhvc3QgZW51
bWVyYXRlIGFuIHVuY29uZmlndXJlZCBnYWRnZXQuDQo+IA0KPiBDaGVjayBlbmFibGVkIGluIHRo
ZSBjb25uZWN0aW9uIGhlbHBlci4gU28gdGhlIGRldmljZSB3aWxsIGtlZXANCj4gZGlzY29ubmVj
dCB1bnRpbCB0aGUgY29udHJvbGxlciBpcyByZWFkeQ0KPiANCj4gRml4ZXM6IDUxMGZmYWE0OGVh
YyAoInVzYjogZHdjMjogSW5pdGlhbGl6ZSB0aGUgVVNCIGNvcmUgZm9yIHBlcmlwaGVyYWwgbW9k
ZSIpDQoNCkNhbiB3ZSBDYyBzdGFibGU/DQoNCj4gU2lnbmVkLW9mZi1ieTogSW5vY2hpIEFtYW90
byA8aW5vY2hpYW1hQGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2MyL2dhZGdl
dC5jIHwgMyArKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MyL2dhZGdldC5jIGIvZHJp
dmVycy91c2IvZHdjMi9nYWRnZXQuYw0KPiBpbmRleCA2YzhhOWYwNWZmZjAuLjVjOGU4NTQ5MzI4
OSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy91c2IvZHdjMi9nYWRnZXQuYw0KPiArKysgYi9kcml2
ZXJzL3VzYi9kd2MyL2dhZGdldC5jDQo+IEBAIC0zNjY0LDcgKzM2NjQsOCBAQCB2b2lkIGR3YzJf
aHNvdGdfY29yZV9kaXNjb25uZWN0KHN0cnVjdCBkd2MyX2hzb3RnICpoc290ZykNCj4gIHZvaWQg
ZHdjMl9oc290Z19jb3JlX2Nvbm5lY3Qoc3RydWN0IGR3YzJfaHNvdGcgKmhzb3RnKQ0KPiAgew0K
PiAgCS8qIHJlbW92ZSB0aGUgc29mdC1kaXNjb25uZWN0IGFuZCBsZXQncyBnbyAqLw0KPiAtCWlm
ICghaHNvdGctPnJvbGVfc3cgfHwgKGR3YzJfcmVhZGwoaHNvdGcsIEdPVEdDVEwpICYgR09UR0NU
TF9CU0VTVkxEKSkNCj4gKwlpZiAoaHNvdGctPmVuYWJsZWQgJiYNCj4gKwkgICAgKCFoc290Zy0+
cm9sZV9zdyB8fCAoZHdjMl9yZWFkbChoc290ZywgR09UR0NUTCkgJiBHT1RHQ1RMX0JTRVNWTEQp
KSkNCj4gIAkJZHdjMl9jbGVhcl9iaXQoaHNvdGcsIERDVEwsIERDVExfU0ZURElTQ09OKTsNCj4g
IH0NCj4gIA0KPiAtLSANCj4gMi41Ni4wDQo+IA0KPiANCg0KQWNrZWQtYnk6IFRoaW5oIE5ndXll
biA8VGhpbmguTmd1eWVuQHN5bm9wc3lzLmNvbT4NCg0KVGhhbmtzLA0KVGhpbmg=
