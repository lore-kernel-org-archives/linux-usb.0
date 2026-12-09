Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796783183;
	b=GTYMVT0ITEpch9NCa3WWQRgkF4R/834KtSl2ZepW4lOCUDvaZBhgLZR68KkUsm7m10FX
	 ZDSI902QHr59iF71s587E2y3yDb0b3ZyTWEmy/WPxiwrEc/5RXSlod/5ijwDQrd5BQ7tT
	 NuO8LTqU2cgpOy/Ojx5LZ+8MzNY21loU+5IM9RVYWtbR84D5hRx+t9KFxKOnvKhFNUCBM
	 vNDGsraCG71dzDc1f9Moxk0zAdvouJR/1UaYQQEJCaDzaEqsukm77fbOlp1SVNKYPa7YN
	 nUypKE/DdLZB1xJUbaoGIJdcCcLkkP9VTKddPpq2frqDl620cwr50zHhlF7VJuVnwXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783183;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fty8/8QopvhXNsoN1PdT1DNDvahlkpoOsgWXDo7C8Uo=;
	b=lf3s2vgdmwIIPtn20VKWbCuDLo83X5j2oZhWa9v0IXanSgEov3+LSUTqJJyMiJFoCLvA
	 hJf6F5C2hDn8TclAI4qji/NrglnLqN0mm+cIS1GioluNzsmFWd7T9z+VRFTRJfDk1TcmX
	 6YRI1VhtxaZ8GXVmWyGxOKZ+Na6yCKhpvLRMlBW9mK8gVVz+bBg510BFBbxVwbuRGLNXX
	 JDwKS9wKba1ogociENJyK615ym1wCVuJ5U02lVStjI3wC8k/ANmQv/0IiB2cpiKbYgLjZ
	 JYubMhJjVntFu+cjHIyxOmS7QLlPXodaISg0quh8VQj1j8qmpbJHHr1a+bvy/dXpqgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=N9O1Txm2;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=PuUYq31l;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=pnGfnQ7c;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB720606A334;
	Wed,  9 Dec 2026 02:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB720606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=N9O1Txm2;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=PuUYq31l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=pnGfnQ7c
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8LnN9e2959426;
	Tue, 8 Dec 2026 18:26:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=Fty8/8QopvhXNsoN1PdT1DNDvahlkpoOsgWXDo7C8Uo=; b=
	N9O1Txm2L3DYs6uNVJOFpVwJOJmdjtqMSixstzLi43bZOYzLMOrQAStgHaf/d096
	Pqtat7ZtcZdTwxWwOUIVIjFzFMnqN93QQIbEVoRZvne02BlCS7kuBkyWokKJODa0
	aDZllZxaj/PqpQ+CvgBIRLoaKHGbAdun1HibVhuLsClroGPUHzI7Q6/Y4Zx2o1ZS
	KVcPsxv7K6YUhci/U9qwVJ/NU43djjgIhTRfC8wGjqYn8MNYNXcxw1mmIwNsNV5g
	4Yg7SEiKMm89x4LgcdcsyWHIeUFJNu6/R6VUru+j4z4xfMZ5oows8u+/9508Eb/i
	MnP5aPQOHZNyZ+0tK/kmwQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jet56s6sf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796783163; bh=Fty8/8QopvhXNsoN1PdT1DNDvahlkpoOsgWXDo7C8Uo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=PuUYq31lqbe3au9CqlFOvU6skBdWmjIlCSICaRLH3f6NuEsl47ZeKqsfNBi41G8Ja
	 a52pyaGEYkqkI95kMJGzdkYsymce3TK8JVWiiQ6VmIrg2y2ZzNQpfSReWlnCadxfYJ
	 BOrhoV/CV3oHOSXag7dH7Lk10zTomlcMLY3GIKhhe62xxVD8exQKEeQVS2tchTSJHx
	 En7eDL7+d9EDlh8M4R/ivWzbZJPfoGf9RWB1xKrMM66+wR5kjeTg0hnFz4PJWPiv3D
	 4VmIeOb6Z/MPr1Z3+b3M8l5UIE+sjO9z0BClMQJ6FncX+rBALp2MgtD1t5+/lZAy5T
	 41/aRFIlcDJ4Q==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 906AE40654;
	Wed,  9 Dec 2026 02:26:02 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id C70B5A00B4;
	Wed,  9 Dec 2026 02:26:01 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=pnGfnQ7c;
	dkim-atps=neutral
Received: from CO1PR07CU001.outbound.protection.outlook.com (mail-co1pr07cu00102.outbound.protection.outlook.com [40.93.10.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id B03B4401F1;
	Wed,  9 Dec 2026 02:26:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rh9JpK3lAkOKEewGR6uz8VNAVwLeoeW1I+pJbtOrGV4U1nq+prJP4KxFwFqefv6Y5rIAjfuXZQmLliyj0clmIi5R1DstomyuUUtFB4vuKmjcUZEkebhjDKX2aAhmwZk3AnTjpg8QCtpa2GksbGSZxDb33Z3E1c3YXFf0ZUG37BWVLogDoiOP2b+Uu0MJyKBTJz8wSrUq89Wp0gqmKLP1JjkLt3O+F+elsrugBo+r9PVpNRADr/CZfitifiUXkz2YbIWllszVqmZLIsur/Sk6J19ldN/qcyeOppQsO35NTU9uUrexYa6MGaWsi+Nl9KYf5EZTV7XrdNRbvB90UtJzGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fty8/8QopvhXNsoN1PdT1DNDvahlkpoOsgWXDo7C8Uo=;
 b=ngnIAstzBCxBcaOM2ph6UYdB3IKkyKuf0jiZntZJD99Y+cBY29udUqXmpt6lK94vEsenFs+Ku6HLMvgBo8NhWDjarqNB2bXETsA3AowIkiQ+6fBh1FR3morDn5pCA6CejBN6JAoxlgTuU2eJERu4/eFmmeKAg4pq0U4vnsLxm0iEFsMOc5sMqXvzVO2H32gIUgeatzMChcdrEQxq1VnHlxVOtHtlBqlmR7Er6L2XQj4pbbjrX64Kk59i9CJyib7gdI29qHCx3xDxB84YidYMcFn/dszwyKBZOtqiTJvgmYdVqLrZjo/91EYSZO4xUAcXQr+NzZYSgSSRmrBqt8RiSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fty8/8QopvhXNsoN1PdT1DNDvahlkpoOsgWXDo7C8Uo=;
 b=pnGfnQ7cPB1m0fsS/2IzyDPDtRTYlQQAMdGhgA19IS2ogpL0hUEDUkDfnu1xsnw8n3J2RxgSvNHJPBY3mXXc+RyjqkgQfRM3iB3if19m4Mki83v1BXJq4xxVv95eW9f81QIToQYDkC4Ei3NQFL1GJBMshNH1OGByetpDXAKT/5s=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB6079.namprd12.prod.outlook.com (2603:10b6:208:3c9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:25:49 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:25:49 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Peter Chen <peter.chen@oss.qualcomm.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Johan Hovold <johan@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Udipto Goswami <udipto.goswami@oss.qualcomm.com>,
        Jack Pham <jack.pham@oss.qualcomm.com>,
        Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        "cros-qcom-dts-watchers@chromium.org" <cros-qcom-dts-watchers@chromium.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Thread-Topic: [PATCH 0/1] usb: dwc3: qcom: Keep wakeup option default off
Thread-Index:
 AQHdcPT3jDI2RZxA1kqryJC1NkKLu7cppHuAgAB0FICAEohVAIABrWAAgAxvfYCAAJaSgIABBF6AgAM4QICAAtRxAIAAmCAAgAEpvAA=
Date: Wed, 9 Dec 2026 02:25:49 +0000
Message-ID: <axiumpTbLkCCiywh@vbox>
References: <avUMs981FKk7Kr3a@vbox>
 <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com> <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com> <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com> <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com> <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
In-Reply-To: <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB6079:EE_
x-ms-office365-filtering-correlation-id: 17ab7d4d-c2e0-4368-81d6-08df559bbd46
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261102130727099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 whwKvox31822wkGTzsJv7/7HAFzgVan4rkE/N9RRCv3VmKPzvpX5vEmvHIh1dscS5X32m5ZqtkHGw46ynh/GxYQB8Emjg6fEXpEP0LNZh2CRmlNOx1Je6n7htDQuZ1MJVZMqEdGoY3VctqKNASABx3klDimNy+Em3eMt4huAfo8ajA232KmOPlctmAzjQy3MIPyf+K0fCyEurHmtSZyEsQSxHmPmhL58JrdzZaN945nGfqstEMAIks97Jre6lnMjXrxZ7kG+kZwil2S+bRU1hTdWL3JSfdMXlSvyMw8QOvkPWM1+/DbXcilH0ck5rxaAU5EwqXNpk6tiu/+sgaJIINB7T76qhMsD1q+LpGSU0JMQV3FgN4Nv/ExgXgWWgWP1Zseg3baWyAH94uPOwcGRq1QSpNixWiQYxQzt9cx53R2WXBY5n7NTPJgVoLKIodDUv5ldEJlu0DttwgijKPS2uaBid0m/1+HTvlveU6YzxfhET78foGVEL7uJWgI0xz6D8I/kzP0mQ6xgt29vRjWiu58xrX4sPQVrDH+IIKOoaQi+H8Y6/1w8eaIN+0jYi7z87vmc1pZIC5John6O1MDOEdcw0IwjRPEu8i2N/xexrOpwvrfMIH7I1KYazrX0N+oervIIADCDxqw242nG0a6x/xi+zzRPno7gAtnlV1r9163JFh4aJSBRTA/QKrqmtL8G/vH6HtJ9HM4SWm2+MzUAWhh8Nbm63jl0Etn3QhFJm/Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261102130727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cUtyNHg1WUk0enJMZDk4N1crODZZYTlJcE83RzJJYWx6cGhxaUIrcVFyZXVL?=
 =?utf-8?B?N2FLcWtkQkVJUVpkT3l0bnJGMW1vM21WSEpuaVJhOC80dzN0bUNrRVVyOWU4?=
 =?utf-8?B?aGcyTVBBaUR1YytNbFFkdk5vRmRZWWcyVm5ndTFTeU1UYjF3NnZrNlViRFJE?=
 =?utf-8?B?T1RMSURxME5TOGRvUDBTbFZxazFqT2tMWHhnQ20rcTlDNHhoa2RZRTFBSkla?=
 =?utf-8?B?OWh2OW1iY2tlaDk3VkhVUjJaYXRCRjlYNldDSEdxUEx1bi9PbFZScDRoNWVC?=
 =?utf-8?B?V1hzVFVlZTZrUmovUndXVmpJUy9iU0ZpaEc5Qis3cWJ6Q1ZLeStkaVdQSWtl?=
 =?utf-8?B?bFJlWXpWUWd4Ump1aVQ1UEU5OW90UGh4SjYzTnV3NmwyclpOY2tWVW1wUzFJ?=
 =?utf-8?B?Ly9uM1A3Vkx4QlZNMHBkZEhPZFVHalBFNVl2a1JiWTJNT1Z2VFYybE94cnNS?=
 =?utf-8?B?OFlsdURZY01QdFQ0em1PdnRsM0VkTjY2c3VoWVdBdWRieFBXcUh4SkxITzVr?=
 =?utf-8?B?TDZEQUV2d3lnUzVzeVRabXhtb1lJMW5BQ2ZSbGx4Nk5EczBIS1FDUko3S243?=
 =?utf-8?B?Rk55YTVlYkJJOEN0MTgvRWVUT2RuNHJCaHNXZDQrYzRESzVJMi9QN3NFbG4x?=
 =?utf-8?B?TVNqVUdzdFNvU1RJRHNwdWNDOGNjR1B1eDRWODRwVDlucGFNa1YwcllsQUtT?=
 =?utf-8?B?dkVuMHVKTUkrb1I3TjJyMURuWW1rL3NYeWJ6NEwwbEdqK1lRRU92N25DZUZk?=
 =?utf-8?B?UDdLK1kwcUJxd21pbmcydGFCd1lTZzEzZ253Q3ZYVThpNmg5YS9acmt4dXVF?=
 =?utf-8?B?YkVmai96RzJPZndraTM5ZWRXZTNHL0RWbzR3Tk94N2hpa09rUDRrMXJDYnh6?=
 =?utf-8?B?S2xpMUlFUXgwSVpFNXVOSDFMRXVzR2trNENJSkpEcWwxZElmV3VFVmZjNjRl?=
 =?utf-8?B?Sy9ScHpoUjBKTEt5RVZuYkpvUVBkMEIwbjgzRHAyOE9ndTBDcjBlcGhkbEw2?=
 =?utf-8?B?elRrcGxtT3cxYVoyVG5vclZGemlYR1NnRG1FY0xTQXhsOXFWUzZZeVB4UFYv?=
 =?utf-8?B?cWRncjNXaklXWlZ1R1p0R0RyUkp3aFlsRDNycTFiQllYbzBQakN2Q3dONmlF?=
 =?utf-8?B?Y3JPYnhQUmVFSXZXTDhyNE9hYkgyU0Q2cWdKOCtEUzYxYkR0Qy9pbHVSQW1W?=
 =?utf-8?B?T1ZGUUlETWdCcHlmdm91KzhZSFlxVlRTUTdWUUZmcmRCMkdGeXFuWDVpVCtX?=
 =?utf-8?B?WkJnODc2OHVnNDVtSXVObll1RzVLaFpKWGZ4YlZwRmhCRVlsbzFENHEwNml5?=
 =?utf-8?B?N1UxMXBBUy91ckhuU0I2YVJ2UnNKL215Q2VWYk13bUs2T2VMKzVsWkZlTlBF?=
 =?utf-8?B?ckcvSlVOZU1jZnlPbFBadVFXV280QjBGM2pIamU2dmtVbE5Rcm1sR1lSd1lV?=
 =?utf-8?B?alZvenh6eXZicmtkY3JteCtENFJsY3JRVGJFV1ZWbU9xYzhMQkJGZnJ6MmEy?=
 =?utf-8?B?bDVSZTBHS05kc29GLzRCTE5TS1E2OCt3UHlISnBzSHBHU3RXOW9STDR3OWt5?=
 =?utf-8?B?SXViTnFRNGxySjk2K3dGWkFweWNBV0liRnd5UWJwVUVHdjFDU3VZUExmYkV3?=
 =?utf-8?B?Y1Mzc2lPZ3ErMFAyNlVYRStFOXRRZ0orMmx4UFFBR2psMElPVEpPUkJ6YjZ5?=
 =?utf-8?B?OVVYTlRmZGtlTkY1MG9taG9oWEpVOXBjMTd6REtnbFlRcll3dnByTXlmeWZR?=
 =?utf-8?B?Q3cvR09xWitlTks0dklFU2hnNVl0bzhIcWwzY0g0S0cvd2JveGVkK1lWUUY1?=
 =?utf-8?B?YWtaUE1mNjJYWFVkQkhWWE5YQWQyWTYvNG9TNUoxWURCbkwxMzlEZEJJaXdM?=
 =?utf-8?B?L1k4VmxTZUpQM3hhREpkQjFKUE9TNStNaEh6NWV1b0xINlRGQ2U3dUVNWTNV?=
 =?utf-8?B?STR3WmVaNnRnaTFndG53enNpbmk1S2RFTVMvdVM5c2t0Z1JPVXJUVENZZjBu?=
 =?utf-8?B?L1NlcWdaRGZiZ1h1Y1IwTDZvK3pwbEFHYVBtZFM1ekd1aTJvWTRrVzZqNC9Q?=
 =?utf-8?B?ekthZWlKOG9QTXhlOUNEaUIydWkrQm9KTkE2ODRSMk55a28rRloram9VNHpn?=
 =?utf-8?B?TFQ0ZGF5bUJKZklKdlVhZTI2R04xVHNrYkcrZmNlUFNDeVI3OWJVWnVURXlL?=
 =?utf-8?B?emY0aWE5QU1Fejd6enJ3a1ErVngxeWtnZTc2aHFDKzk1eG9JdnZ0R3UzODlW?=
 =?utf-8?B?VGZXNVNWeVZyMnZ5Y0JwV0pmYmRhb3paK0U0Uzk5Z3dsTUkvVG9BdTRNYzN3?=
 =?utf-8?B?bnp0bDlrQm9SYUQxYVVmbkpRemJUb1F5ZHFTSDdNbTNyTWJZYndZQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1CFDFDFD2B5ACA48BC26251D04B85ED1@namprd12.prod.outlook.com>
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
	Sa5qfUpqUT4q4cJVfqzIavaKc9yodl/8MGDOXnPWnIWjQ4ios5lt+oQ0yP/RmAavoiQsGAHhgHQiG3ceAp1FK2LyRsdun92npe4jDrF/LQ2Mtr7r4I/Wu2CxHka3Uhc3Ibnc5NPaMRpTiEpY6rHbjXGzevY+caV7kHFA0WzvFMr8D443f6al4HHqFyESw3u14QFG+P1Zk15JhW2UP1lcfWs5CZIjeF6csweLQdAPqkPx8dtrFenX9kh5IctaKjvulFnw+G5Lhbg1rsBnvOyEF13KDxNCCO28t+0ijuauJZfwb4/1Q0MNGz1c654XfWz3G3W0btTacvRKys5gfuls3w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	M881/pLxO74P3f5SBCrbwsfxSIzO1nCrZdOj60/5gyhE4bCV+aLa+8R/FasY+ax9E/er8kzsTZ71tcECHhvjStpk9Wxrb4+GPqNieCf9tVleKrxCZm+P/eyKR8Mb1VTFaRmx8tssdLN8tgr7d/lIUC1vmEKFfURw6DMf9yHRyy+QHi6JiJBzSEMAzUBjX9ifcpcV/bBCc1saiBLjJdTu78VrWVmgWOSew459ob/Zdbx55fj397SXFKl95V+QuS0rVtz5jA9T+7J142AnHdX/UrIl7Icn2UosDHwKPBlwaOiSYtMpeKkLnVA0BJc4A0nTINv7TYr2opAOsmUDNaoLi8rdQvwRrnmjqxB/F4wFM8urr6i0Jj+VLouX2g/Q3WT+Uqm2mP1GbFEw8Shjlc+TOig7xnPiGzuwct2qyvYT4k9MG4Qer0Ailo44MxOwz/HVtZFxhoeP7UWINUXUKtQ6XMd3HfyG4T9S71CbF/Pv5Q2At+dwv/kTjwXH99mM1TrYJ8LLGFsv1xN/EF+3TwZQb6rEb6HrlruKdVBfXM1UIhX9s1w1r7A8kjIXRuRsVpsTlcLSITEEylhNGrmdmyOtLiKT7IdtgoY3TvqeN81yMCHpYCjf7ylTmT0EmcOfjX1+ZdMsZr2RN/OK/dUiBWhh3A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17ab7d4d-c2e0-4368-81d6-08df559bbd46
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:25:49.3246
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O40NJiWyTKYZnOYRr1671GZQUJMShxPpvYuusTC6Js78h4PPZdRe/PPfIxAIklxfkyxrlJLKZJxuBzeWGmmZ0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6079
X-Proofpoint-GUID: RCdXiF1byfAq3AGOPbJPjxmbl2EgNrOm
X-Authority-Analysis: v=2.4 cv=fNysTpae c=1 sm=1 tr=0 ts=6b18bc3b cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=iDwwnsnOTc9h0xukJscA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: RCdXiF1byfAq3AGOPbJPjxmbl2EgNrOm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXw2F+OK129bGP
 fNsptbVhgtA2c9I7CR2J1KamebU117yB+CuxTyOYcAmUokuIpXsvV12XpBecswOurhJ8pMf2dKR
 7Rp0gJDKfcc4Oew+KhjELYTR/WFlFNpar7cMBxAe0Yx6d7MChnJLm1gNrWIqjnGd6DlKfpfgBWR
 8weh3JOQzOP94IiGo14DnmLro1YDNfRKKHEtmWMwa9BaB1M8wOMMZuJB6Vb6cZVK7kPM42p8ycb
 8PozPrkjhA4QxvLxqRI6juvZ9s2dw1HseBRQD/8hUGkg9CLwbEUUybxCA0hNghc2eEl4fyoD87P
 imJQldu2SqgwI3TGkziRepAnDF735qN1tDROSoQ/nxKukAe34WtE+mHzN4dwHdr938Mw5UQnoFI
 s5SeI4RcvT1fxf8IMNOTaOYAq3NLH4S7i457EejQye8ou48zGpj6+LZa1wuONoUblKiBVwz0df1
 JrQx80WLBt+xxvWktDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX5v3jhL8nr7U0
 j+ZEW0Y5NAQVyLg1JEnKsvP3KwXG6gy7hnLggNrA1EdEnvgDIl+6s8iVvWiMttG7fRnxxlAAmA/
 /eBBEXHdYgarBCYC+LlAXJEFLmqYjas=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 priorityscore=1501
 bulkscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 malwarescore=0 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090006

T24gVHVlLCBEZWMgMDgsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTEyLTA3IDIz
OjM1OjQyLCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4gT24gU2F0LCBEZWMgMDUsIDIwMjYsIFBl
dGVyIENoZW4gd3JvdGU6DQo+ID4gPiBJZiB0aGUgc3lzX3dha2V1cCB0cmFja3MgZGVmYXVsdCB3
YWtldXAgc2V0dGluZzoNCj4gPiA+IA0KPiA+ID4gLSBBdCBkZXZpY2UgbW9kZSwgaWYgdGhlIGRl
ZmF1bHQgd2FrZXVwIG9wdGlvbiBpcyBvZmYsIHRoZSB3YWtldXAgb3B0aW9uIA0KPiA+ID4gY2Fu
J3QgY29udHJvbCBpdCBhdCBnYWRnZXQgc3RhcnQvc3RvcCwgdGhlIHdha2V1cCBvcHRpb24gd2ls
bCBiZSB0b3RhbGx5DQo+ID4gPiBkZWNpZGVkIGJ5IHVzZXIgb3B0aW9uICgvc3lzLy4uL3Bvd2Vy
L3dha2V1cCksIGNvdWxkIHlvdSBhY2NlcHQgdGhpcz8NCj4gPiANCj4gPiBZZXMsIHRoYXQncyB0
aGUgY3VycmVudCBiZWhhdmlvci4NCj4gPiANCj4gPiA+IA0KPiA+ID4gLSBBdCBob3N0IG1vZGUs
IHRoZSB1c2VyIGRlY2lkZXMgcnVudGltZSB3YWtldXAgc2V0dGluZyBhbmQgd2UgZG9uJ3QgbmVl
ZA0KPiA+ID4gdG8gYmxvY2sgYW55IHdha2V1cCBzZXR0aW5nIGF0IGNvZGUsIGFuZCB4aGNpIGZv
bGxvd3MgZHdjMyBjb3JlJ3Mgc2V0dGluZw0KPiA+ID4gYXQgcG1fcHJlcGFyZSgpLCB0aGUgc3lz
X3dha2V1cCBpc24ndCBuZWVkZWQsIGRvIHlvdSBhZ3JlZT8NCj4gPiANCj4gPiBZZXMgZm9yIGhv
c3QgbW9kZS4gVGhlIHdha2V1cCByZXN0b3JlIGluIGR3YzNfaG9zdF9pbml0KCkgY2FuIGJlIG1v
dmVkDQo+ID4gdG8gZHdjM19nYWRnZXRfZXhpdCgpLiANCj4gDQo+IFdlIGNhbid0IGRvIHN1Y2gg
bW92ZSBpZiB5b3Ugd2FudCBob3N0J3MgZGVmYXVsdCB3YWtldXAgb3B0aW9uIGRlcGVuZHMgb24N
Cj4gc3lzX3dha2V1cCB2YWx1ZS4gV2hlbiB0aGUgZ2FkZ2V0IGRyaXZlciBpcyBib3VuZCwgc3dp
dGNoIGRldmljZSB0byBob3N0DQo+IGNhbGxzIGR3YzNfZ2FkZ2V0X2V4aXQoKSBmaXJzdCwgYW5k
IGR3YzNfZ2FkZ2V0X3N0b3AoKSBsYXRlciB3aGljaCBkaXNhYmxlcw0KPiB3YWtldXAuDQoNCmR3
YzNfZ2FkZ2V0X3N0b3AoKSBpcyBjYWxsZWQgZnJvbSB1c2JfZGVsX2dhZGdldCgpIHdpdGhpbg0K
ZHdjM19nYWRnZXRfZXhpdCgpLCBiZWZvcmUgdGhlIHJlc3RvcmUuIFNvIHRoZSBvcmRlciBpcyBm
aW5lLg0KDQo+IA0KPiA+IHN5c193YWtldXAgaXMgc3RpbGwgbmVlZGVkIGluIGRldmljZSBtb2Rl
LCBzaW5jZQ0KPiA+IHdha2V1cCBpcyBkaXNhYmxlZCB3aGlsZSBubyBnYWRnZXQgZHJpdmVyIGlz
IGJvdW5kIGFuZCBuZWVkcyB0byBiZQ0KPiA+IHJlc3RvcmVkIG9uIGdhZGdldCBzdGFydCBvciB3
aGVuIHN3aXRjaGluZyBvdXQgb2YgZGV2aWNlIG1vZGUuDQo+ID4gDQo+IA0KPiBJIHN0aWxsIGNv
bmNlcm4gdGhhdCBpZiB3ZSBuZWVkIHRvIGNoYW5nZSB3YWtldXAgc2V0dGluZyBhdCBjb2RlDQo+
IGZvciBkZXZpY2UgbW9kZSwgaXQgbWF5IGNvbmZsaWN0IHdpdGggdGhlIHZhbHVlIHRoZSB1c2Vy
IHNldHMgYXQNCj4gL3N5cy8uLi9wb3dlci93YWtldXAuDQo+IA0KPiBDdXJyZW50IHNpdHVhdGlv
bnMgYXJlIGxpa2UgYmVsb3c6DQo+IC0gQXQgZGV2aWNlIG1vZGUsIGlmIHN5c193YWtldXAgaXMg
ZmFsc2UsIHRoZSB3YWtldXAgaXMgZGVjaWRlZCBieSB1c2VyLg0KPiBJZiBzeXNfd2FrZXVwIGlz
IHRydWUsIHRoZSB3YWtldXAgaXMgZGVjaWRlZCBieSBjb2RlIGxvZ2ljIGFuZCB1c2VyJ3MNCj4g
aW5wdXQgKC9zeXMvLi4vcG93ZXIvd2FrZXVwKSBjb3VsZCBhZmZlY3QgaXQuDQo+IC0gQXQgaG9z
dCBtb2RlLCB0aGUgd2FrZXVwIGlzIGRlY2lkZWQgYnkgdXNlci4NCj4gDQo+IEl0IGlzIGEgbGl0
dGxlIGhhcmQgdG8gdW5kZXJzdGFuZCBhbmQgbWFpbnRhaW4uDQo+IA0KPiBGb3IgdGhlIHBsYXRm
b3JtIHdobyBzZXQgd2FrZXVwIG9wdGlvbiBkZWZhdWx0IG9uIGJ1dCBoYXZlIHByb2JsZW1zIHdp
dGhvdXQNCj4gZ2FkZ2V0IGRyaXZlciBpcyBib3VuZCBzaG91bGQgYmUgZml4ZWQgYXQgcGxhdGZv
cm0gbGV2ZWwsIGVnLCBrZWVwIHdha2V1cA0KPiBvcHRpb24gZGVmYXVsdCBvZmYsIGFuZCBlbmFi
bGUgaXQgYWZ0ZXIgZ2FkZ2V0IGRyaXZlciBoYXMgYm91bmQgaWYgd2FrZXVwDQo+IGlzIG5lZWRl
ZCBvciBzb21lIHBsYXRmb3JtIGxldmVsIGp1ZGdlbWVudCBjb2RlIGNoYW5nZXMuIEFmdGVyIGFs
bCwNCj4gdGhlIC9zeXMvLi4vcG93ZXIvd2FrZXVwIGNvdWxkIGJlIGNoYW5nZWQgcnVudGltZSBh
bmQgdXNlciBzdGlsbCBtYWtlcyBwcm9ibGVtDQo+IG9jY3VyLiANCj4gDQoNClRoZSBkd2MzIGNv
cmUgaXMgd2hhdCBrbm93cyB3aGV0aGVyIGEgZ2FkZ2V0IGRyaXZlciBpcyBib3VuZCwgc28gdGhp
cw0Kc2hvdWxkbid0IGJlIGRlZmVycmVkIHRvIHRoZSBnbHVlIGRyaXZlcnMgKHNlZSBjb21taXQg
ZjlhYTQxMTMwYWM2DQooInVzYjogZHdjMzogUHJvcGVybHkgc2V0IHN5c3RlbSB3YWtldXAiKSku
DQoNCkJ1dCBmYWlyIHBvaW50LCB3ZSBjYW4gYXZvaWQgb3ZlcndyaXRpbmcgdGhlIHVzZXIgc2V0
dGluZy4gSG93IGFib3V0DQpkcm9wcGluZyBzeXNfd2FrZXVwLCBhbmQgb25seSBtYXNraW5nIHRo
ZSB3YWtldXAgaW4gcG1fcHJlcGFyZSgpIHdoZW4gaW4NCmRldmljZSBtb2RlIHdpdGggbm8gZ2Fk
Z2V0IGRyaXZlciBib3VuZCwgdGhlbiByZXN0b3JpbmcgaXQgaW4NCnBtX2NvbXBsZXRlKCk/IFRo
ZSBwb3dlci93YWtldXAgd2lsbCB0aGVuIGFsd2F5cyByZWZsZWN0IHRoZSB1c2VyJ3MNCnNldHRp
bmcgaW4gYm90aCBtb2Rlcy4NCg0KQ29tYmluaW5nIHRoZSBjaGFuZ2VzIGZyb20gdGhpcyBkaXNj
dXNzaW9uLCBzb21ldGhpbmcgbGlrZSB0aGlzIChub3QNCnRlc3RlZCk6DQoNCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYyBiL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQppbmRl
eCBjMDYxZjMxZDRjNTUuLjhmNjk0MTYyYTI5NiAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3
YzMvY29yZS5jDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuYw0KQEAgLTE4MDAsOCArMTgw
MCw2IEBAIHN0YXRpYyB2b2lkIGR3YzNfZ2V0X3Byb3BlcnRpZXMoc3RydWN0IGR3YzMgKmR3YykN
CiAJZWxzZQ0KIAkJZHdjLT5zeXNkZXYgPSBkd2MtPmRldjsNCiANCi0JZHdjLT5zeXNfd2FrZXVw
ID0gZGV2aWNlX21heV93YWtldXAoZHdjLT5zeXNkZXYpOw0KLQ0KIAlkd2MtPmhhc19scG1fZXJy
YXR1bSA9IGRldmljZV9wcm9wZXJ0eV9yZWFkX2Jvb2woZGV2LA0KIAkJCQkic25wcyxoYXMtbHBt
LWVycmF0dW0iKTsNCiAJZGV2aWNlX3Byb3BlcnR5X3JlYWRfdTgoZGV2LCAic25wcyxscG0tbnll
dC10aHJlc2hvbGQiLA0KQEAgLTI4NzQsNiArMjg3MiwxMSBAQCB2b2lkIGR3YzNfcG1fY29tcGxl
dGUoc3RydWN0IGR3YzMgKmR3YykNCiAJCXJlZyB8PSBEV0MzX0dVQ1RMM19TUExJVERJU0FCTEU7
DQogCQlkd2MzX3dyaXRlbChkd2MsIERXQzNfR1VDVEwzLCByZWcpOw0KIAl9DQorDQorCWlmIChk
d2MtPndha2V1cF9tYXNrZWQpIHsNCisJCWRldmljZV93YWtldXBfZW5hYmxlKGR3Yy0+c3lzZGV2
KTsNCisJCWR3Yy0+d2FrZXVwX21hc2tlZCA9IGZhbHNlOw0KKwl9DQogfQ0KIEVYUE9SVF9TWU1C
T0xfR1BMKGR3YzNfcG1fY29tcGxldGUpOw0KIA0KQEAgLTI4ODEsNiArMjg4NCwyMiBAQCBpbnQg
ZHdjM19wbV9wcmVwYXJlKHN0cnVjdCBkd2MzICpkd2MpDQogew0KIAlzdHJ1Y3QgZGV2aWNlICpk
ZXYgPSBkd2MtPmRldjsNCiANCisJLyoNCisJICogUHJldmVudCB1bndhbnRlZCBzeXN0ZW0gd2Fr
ZXVwIGZyb20gY29ubmVjdGlvbiBkZXRlY3Rpb24gd2hlbiBubw0KKwkgKiBnYWRnZXQgZHJpdmVy
IGlzIGJvdW5kLg0KKwkgKi8NCisJaWYgKGR3Yy0+Y3VycmVudF9kcl9yb2xlID09IERXQzNfR0NU
TF9QUlRDQVBfREVWSUNFICYmDQorCSAgICAhZHdjLT5nYWRnZXRfZHJpdmVyICYmIGRldmljZV9t
YXlfd2FrZXVwKGR3Yy0+c3lzZGV2KSkgew0KKwkJZGV2aWNlX3dha2V1cF9kaXNhYmxlKGR3Yy0+
c3lzZGV2KTsNCisJCWR3Yy0+d2FrZXVwX21hc2tlZCA9IHRydWU7DQorCQlyZXR1cm4gMDsNCisJ
fQ0KKw0KKwkvKiBMZXQgeGhjaSBmb2xsb3cgdGhlIGNvbnRyb2xsZXIncyB3YWtldXAgc2V0dGlu
ZyAqLw0KKwlpZiAoZHdjLT5jdXJyZW50X2RyX3JvbGUgPT0gRFdDM19HQ1RMX1BSVENBUF9IT1NU
ICYmIGR3Yy0+eGhjaSkNCisJCWRldmljZV9zZXRfd2FrZXVwX2VuYWJsZSgmZHdjLT54aGNpLT5k
ZXYsDQorCQkJCQkgZGV2aWNlX21heV93YWtldXAoZHdjLT5zeXNkZXYpKTsNCisNCiAJLyoNCiAJ
ICogSW5kaWNhdGUgdG8gdGhlIFBNIGNvcmUgdGhhdCBpdCBtYXkgc2FmZWx5IGxlYXZlIHRoZSBk
ZXZpY2UgaW4NCiAJICogcnVudGltZSBzdXNwZW5kIGlmIHJ1bnRpbWUtc3VzcGVuZGVkIGFscmVh
ZHkgaW4gZGV2aWNlIG1vZGUuDQpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmgg
Yi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaA0KaW5kZXggMjk0ZDI3MzZjZDI4Li43NTAxYzUxNDAz
YmIgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaA0KKysrIGIvZHJpdmVycy91
c2IvZHdjMy9jb3JlLmgNCkBAIC0xMTg1LDcgKzExODUsNyBAQCBzdHJ1Y3QgZHdjM19nbHVlX29w
cyB7DQogICogQGRpc19zcGxpdF9xdWlyazogc2V0IHRvIGRpc2FibGUgc3BsaXQgYm91bmRhcnku
DQogICogQGVuYWJsZV91c2IyX3RyYW5zY2VpdmVyX2RlbGF5OiBTZXQgdG8gaW5zZXJ0IGEgZGVs
YXkgYmVmb3JlIHRoZQ0KICAqCQkJYXNzZXJ0aW9uIG9mIHRoZSBUeFZhbGlkIHNpZ25hbCBkdXJp
bmcgYSBIUyBDaGlycC4NCi0gKiBAc3lzX3dha2V1cDogc2V0IGlmIHRoZSBkZXZpY2UgbWF5IGRv
IHN5c3RlbSB3YWtldXAuDQorICogQHdha2V1cF9tYXNrZWQ6IHNldCBpZiBzeXN0ZW0gd2FrZXVw
IGlzIG1hc2tlZCBkdXJpbmcgc3VzcGVuZC4NCiAgKiBAd2FrZXVwX2NvbmZpZ3VyZWQ6IHNldCBp
ZiB0aGUgZGV2aWNlIGlzIGNvbmZpZ3VyZWQgZm9yIHJlbW90ZSB3YWtldXAuDQogICogQHN1c3Bl
bmRlZDogc2V0IHRvIHRyYWNrIHN1c3BlbmQgZXZlbnQgZHVlIHRvIFUzL0wyLg0KICAqIEBzdXNw
aHlfc3RhdGU6IHN0YXRlIG9mIERXQzNfR1VTQjJQSFlDRkdfU1VTUEhZICsgRFdDM19HVVNCM1BJ
UEVDVExfU1VTUEhZDQpAQCAtMTQ0NSw3ICsxNDQ1LDcgQEAgc3RydWN0IGR3YzMgew0KIAl1bnNp
Z25lZAkJZGlzX3NwbGl0X3F1aXJrOjE7DQogCXVuc2lnbmVkCQllbmFibGVfdXNiMl90cmFuc2Nl
aXZlcl9kZWxheToxOw0KIAl1bnNpZ25lZAkJYXN5bmNfY2FsbGJhY2tzOjE7DQotCXVuc2lnbmVk
CQlzeXNfd2FrZXVwOjE7DQorCXVuc2lnbmVkCQl3YWtldXBfbWFza2VkOjE7DQogCXVuc2lnbmVk
CQl3YWtldXBfY29uZmlndXJlZDoxOw0KIAl1bnNpZ25lZAkJc3VzcGVuZGVkOjE7DQogCXVuc2ln
bmVkCQlzdXNwaHlfc3RhdGU6MTsNCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2dhZGdl
dC5jIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0KaW5kZXggNzAyY2JjODQ3NWE4Li45MTY0
Njk4ZmZmZDggMTAwNjQ0DQotLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQorKysgYi9k
cml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQpAQCAtMzEwMSw5ICszMTAxLDYgQEAgc3RhdGljIGlu
dCBkd2MzX2dhZGdldF9zdGFydChzdHJ1Y3QgdXNiX2dhZGdldCAqZywNCiAJZHdjLT5nYWRnZXRf
ZHJpdmVyCT0gZHJpdmVyOw0KIAlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZkd2MtPmxvY2ssIGZs
YWdzKTsNCiANCi0JaWYgKGR3Yy0+c3lzX3dha2V1cCkNCi0JCWRldmljZV93YWtldXBfZW5hYmxl
KGR3Yy0+c3lzZGV2KTsNCi0NCiAJcmV0dXJuIDA7DQogfQ0KIA0KQEAgLTMxMTksOSArMzExNiw2
IEBAIHN0YXRpYyBpbnQgZHdjM19nYWRnZXRfc3RvcChzdHJ1Y3QgdXNiX2dhZGdldCAqZykNCiAJ
c3RydWN0IGR3YzMJCSpkd2MgPSBnYWRnZXRfdG9fZHdjKGcpOw0KIAl1bnNpZ25lZCBsb25nCQlm
bGFnczsNCiANCi0JaWYgKGR3Yy0+c3lzX3dha2V1cCkNCi0JCWRldmljZV93YWtldXBfZGlzYWJs
ZShkd2MtPnN5c2Rldik7DQotDQogCXNwaW5fbG9ja19pcnFzYXZlKCZkd2MtPmxvY2ssIGZsYWdz
KTsNCiAJZHdjLT5nYWRnZXRfZHJpdmVyCT0gTlVMTDsNCiAJZHdjLT5tYXhfY2ZnX2VwcyA9IDA7
DQpAQCAtNDk5MiwxMCArNDk4Niw2IEBAIGludCBkd2MzX2dhZGdldF9pbml0KHN0cnVjdCBkd2Mz
ICpkd2MpDQogCWVsc2UNCiAJCWR3YzNfZ2FkZ2V0X3NldF9zcGVlZChkd2MtPmdhZGdldCwgZHdj
LT5tYXhpbXVtX3NwZWVkKTsNCiANCi0JLyogTm8gc3lzdGVtIHdha2V1cCBpZiBubyBnYWRnZXQg
ZHJpdmVyIGJvdW5kICovDQotCWlmIChkd2MtPnN5c193YWtldXApDQotCQlkZXZpY2Vfd2FrZXVw
X2Rpc2FibGUoZHdjLT5zeXNkZXYpOw0KLQ0KIAlyZXR1cm4gMDsNCiANCiBlcnI1Og0KZGlmZiAt
LWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvaG9zdC5jIGIvZHJpdmVycy91c2IvZHdjMy9ob3N0LmMN
CmluZGV4IDJjNmE3ZWVlNDA3Mi4uZWI3YmI0YTI2MmIzIDEwMDY0NA0KLS0tIGEvZHJpdmVycy91
c2IvZHdjMy9ob3N0LmMNCisrKyBiL2RyaXZlcnMvdXNiL2R3YzMvaG9zdC5jDQpAQCAtMjIwLDE0
ICsyMjAsNiBAQCBpbnQgZHdjM19ob3N0X2luaXQoc3RydWN0IGR3YzMgKmR3YykNCiAJCWdvdG8g
ZXJyOw0KIAl9DQogDQotCWlmIChkd2MtPnN5c193YWtldXApIHsNCi0JCS8qIFJlc3RvcmUgd2Fr
ZXVwIHNldHRpbmcgaWYgc3dpdGNoZWQgZnJvbSBkZXZpY2UgKi8NCi0JCWRldmljZV93YWtldXBf
ZW5hYmxlKGR3Yy0+c3lzZGV2KTsNCi0NCi0JCS8qIFBhc3Mgb24gd2FrZXVwIHNldHRpbmcgdG8g
dGhlIG5ldyB4aGNpIHBsYXRmb3JtIGRldmljZSAqLw0KLQkJZGV2aWNlX2luaXRfd2FrZXVwKCZ4
aGNpLT5kZXYsIHRydWUpOw0KLQl9DQotDQogCXJldHVybiAwOw0KIGVycjoNCiAJcGxhdGZvcm1f
ZGV2aWNlX3B1dCh4aGNpKTsNCkBAIC0yNDEsOSArMjMzLDYgQEAgdm9pZCBkd2MzX2hvc3RfZXhp
dChzdHJ1Y3QgZHdjMyAqZHdjKQ0KIAlpZiAoIWR3Yy0+eGhjaSkNCiAJCXJldHVybjsNCiANCi0J
aWYgKGR3Yy0+c3lzX3dha2V1cCkNCi0JCWRldmljZV9pbml0X3dha2V1cCgmZHdjLT54aGNpLT5k
ZXYsIGZhbHNlKTsNCi0NCiAJZHdjM19lbmFibGVfc3VzcGh5KGR3YywgdHJ1ZSk7DQogCXBsYXRm
b3JtX2RldmljZV91bnJlZ2lzdGVyKGR3Yy0+eGhjaSk7DQogCWR3Yy0+eGhjaSA9IE5VTEw7DQoN
Cg0KVGhhbmtzLA0KVGhpbmg=
