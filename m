Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796265734;
	b=3rCSEL4LU9f8KKzGXKg4fNsfnQS8HyxRYgJDbo7ClJlEn0NadFyWfw5CyB9HNv7M9mjk
	 3zGj09b5vykZc5CrbCzi5vye7rDJeQhx5iVrNpwpixLKpZFpiuBC6KQELKixe/4e9DQXD
	 tMcS96W5PP4u8n430CPZ0Aazg1+5GfM7iPMmCKNJjmcagcWiluKH+NCGnDKg0tsTZKfUW
	 rmhGFiT9rsk3xydtRltnZz5AO2pYSXBB6x5lXqz57vrpc3qB8CUiERjN+Gqx2mZx4Zu1k
	 FPQp2y3eWihfFzZZnSpNdGm5lfi1iVA9SKvNYAFnNnU3/CMjOYvBjNnFC5cBq8G/MXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265734;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LTMESwSgpKZ7DRLWPC4xWkZgHxw3OaWCgyMfa8cfaXY=;
	b=K3LnHVuVIbqcE+Zy3QjllBE5a9AF9BeYLV1cxRxgfvoNHlWAdwM0GO+sSgncv86JE8IA
	 opRRCoO6GR6M5tpjo4BppDmN+JkNUmQSUeFhOEv5PZ4I93IGC0FhOjcYnlY4bjQ7Kds8i
	 MhzDqZhTII6GGtbEU1kDaFcbSwGi5Bj7Mi39bS0Zy3D2OoYZC3mJECbgZObsaWP2DMhrs
	 iXe404gcy75rU5PYlkn4jnYT3I6wJENoeAOPwirVR2wmGu4tYV+ZW2ipsWrLf2l9Xj1kz
	 W5jzgtIMSR+tPZV/q77wwYz4gUrbKWHsUxASYPS3uNmzceyDJDAbLFSVHgVHaITaNXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=EB1LOTAQ;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=IO2kOC0V;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=cjptU6mR;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE77606A339;
	Thu,  3 Dec 2026 02:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE77606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=EB1LOTAQ;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=IO2kOC0V;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=cjptU6mR
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B304dJt2737155;
	Wed, 2 Dec 2026 18:41:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=LTMESwSgpKZ7DRLWPC4xWkZgHxw3OaWCgyMfa8cfaXY=; b=
	EB1LOTAQQuEelrm/Ksd9exYdBj5ixdRGoZVw4b5opOKZFaojMq/FIuNtiVgKqpEv
	TFISvVo+wzRSYwBC1T++/9wYZHc2usGvB58BtzucY3Rx0zhITA9Xl5vNRH4kbou8
	KPi1HYKGIU5oWqruFCVUaB8sKL2MajTI9L72ZFaZYv75bZA/Hc0NzHJjjnimPHi3
	oB8JAvKe5G3VMZULe1Cpawvk3XtCzV6CrqjqVpRv+MJKr4+AsnYzrBcVTWnCQ6FM
	mt2z4sx1w0/jwVc5qhu50eqja2trNxtCSsHBzQv1gy+9kCxVBfZ7PwSKqTduD3+7
	6DqZI3b+DTWvOH6tQW4FfQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jaf02t0f0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 18:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796265713; bh=LTMESwSgpKZ7DRLWPC4xWkZgHxw3OaWCgyMfa8cfaXY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=IO2kOC0VzWCxy4tWZkcuUCjyqZj/b7LPZeFXHRouoiIIA/sNMR+CGuimeVXu5o96T
	 IxCl9dNJdnud1+PwNU6bQoeZW4KVDbMqFibpaqL5zldCNnVvBWZmmwNi50g/TFNouS
	 JWNwETs+fGMr8YBBpZKpJDsPeKSi1bjhStUA29D6UGMU3TfNfAwf/CCP5Bm8kc5k6x
	 g8YLIbuyJ0qObHaEXh8NzprUBkdYKIH4YSdygkHStkf6gw8+8Mm1cm9fqhNKj+akYa
	 pGyIgQ7nenT/wNx1PI8AfVi1S+tCYO+qObsJHZLulXvzTJbMcd2q5hGEjI+Ic0BsiB
	 vkVMBxUgpieuA==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id B3C12401FA;
	Thu,  3 Dec 2026 02:41:52 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 4175AA09F4;
	Thu,  3 Dec 2026 02:41:52 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=cjptU6mR;
	dkim-atps=neutral
Received: from CH4PR07CU001.outbound.protection.outlook.com (mail-ch4pr07cu00107.outbound.protection.outlook.com [40.93.20.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 1B877220539;
	Thu,  3 Dec 2026 02:41:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z22wZzjpuTeZXpvQPpLNe/LmF29fjrI/PvUnYwFLNaeKR6+nQ66WqYRc/ZCGzVHfanWMp5QwmrrXEDo376ABPAzoh/YX8jtCag2w+bSSbII109lua+oRCFta29CoDj0ZOQLh9XeoNuD6tsD/YsZbq+HaW6fPTNSqTRNRdE1y/EOuegUK2lXz9tis3BgFTj2uWOh/83GdYFpntQEz5fZnU5sjIzbhjL/F6j6l/dDgWujC2SA4g1Lg/D00Sv2DIBpGwjFb/BLaJNHOJ1anZ2I++DI47xggS96VhfzayiHzI+Q9pG4mbfMcs8IZWjND0AWPpQcV77k/PWPTtPPqSmFqhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LTMESwSgpKZ7DRLWPC4xWkZgHxw3OaWCgyMfa8cfaXY=;
 b=QsCl99MMzfp4j0CPZivCtiEOKBHG5VaQLITPn3NqV85lF2xi/OdLuQb/twbEWzldY2gv+5lGDdwNKtxYoWCAAg7jhpJEb/+4mUXQlc3Akcd7k4ZFG6iuIrKQsdPKD5ULyxPC4AZEiFrriqYMGrwtStnNlXni0ZxHkMsOcbfn4+M+BJx5zrV908Bxt1yEJJC3ubyiwqsA7VeENgZZwiaICvEGyYBHNjnFLadbMd1uIwKRBslgQos079iDdHjp23sUjLEEo/547WnDBQnTnfSmis4GI4DzDbvJ5r7arhi541HN4fc2jgRHBEyOWpY9HuAyML/UKp+Ug33OGwlVP7MsmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LTMESwSgpKZ7DRLWPC4xWkZgHxw3OaWCgyMfa8cfaXY=;
 b=cjptU6mRvVRWF9MBfoSqCrnrpyXYnhGQfncwfXiXRwBO0RSOaEP2tP9gCYfRpltka8sFiuY5UV+rG6E3uMTlE9ZDjg6Ht1ALUMIr2nZPA6xqSgBZ+R1k9LyeSJNd75m71lcri5zG0j9+DTHCUR/Cc3JDPhd2SUDx4FnNWeTrOCw=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by IA1PR12MB292992.namprd12.prod.outlook.com (2603:10b6:208:5a1::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:41:47 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:41:47 +0000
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
Thread-Index: AQHdcPT3jDI2RZxA1kqryJC1NkKLu7cppHuAgAB0FICAEohVAIABrWAAgAxvfYA=
Date: Thu, 3 Dec 2026 02:41:47 +0000
Message-ID: <axDSf7Fdaht9Qd9D@vbox>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox> <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox> <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
In-Reply-To: <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|IA1PR12MB292992:EE_
x-ms-office365-filtering-correlation-id: d72be537-f09b-4595-33ff-08df50e6f9f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 uoQMELGeRmL3JNDj6tKWjp1RcHxGFcXBgVFBs42ih1itysetWGT0wGUaUimZ2ilsIrbqikhRgzSOU8biIVR/QuzeWFj4CdYcVd6/mXouQaYq89NbMWOOJgNhHVkK//6wyHF18uB9Wj6uyx4EYlgkXrCieoE9yKI9luiaYMCaVWcSv9DPGk6zHLY0zohY5b2jHq/hT12lQhaVfQIoeIqi3jYdcLnmxrCnnorn6NsZVqBst6JL4NOJo8KAChx/0IBnKPVQYdzrH71R6JfLu7Nb5tZKG37GdN/fXk+836HxQc4L4GDijPMIAbZHC3EORcNK5rVSH0eYQ0P/PAaR6V65jesjU+LPbIv6jajeOzo9k5H9X3pOvDu3awBZaBdHDQKwl0EyIZRnE/h+huNJAukqiLBzvZLpOjMvIBQ8CJcLpkQFH8mzWaKLn7nPeRmob6nz+rR00GHtSo4k49+3jcWsQomrJK4fvatlgLTSD/x0o4Uygy+tqIkYkdJ5zQxiB0NC+TFXbDUMRRJjeIXNEMlvLKXOwfmwBFUYrefbsY0wkUUgviMJMbSX+dnXf3uqIAqroCK4Q5hELWWpaC7tsKbjeSYlkoOSr1f6brTMMDiYy4E41x+ufOTycORIdbeW7UPlIewvQKyQlf3fL3mPEPj0LRgq+oxo2LHYo0r+3F3gp+JoHE0fFwoPgqyFdOr09Z3qs9JHY1d1fyEFSXZkcJuGBvCnA8PhoRzUVRCNfqDHq0Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NFROQ21Qc0Z0ZXkzQ0pya29QcjM2TWt0T3hlditDSndycENnUmdqL2p6cG1h?=
 =?utf-8?B?TXEyR2p5YTVLd2tKY0FDQktkOFd3VjQ4N3NNdTd3VEF2OHk5NU5wb3dwa2dB?=
 =?utf-8?B?RGxFZktWMmExME5kZlJMaEZlYkRhenhRb2FDZndNckh2QVhSSVdhU3phejBL?=
 =?utf-8?B?a1Z3TU9EOEtLOGNEN0ZmbEtRQ0NYNlRoL3lNcVZLL3hMSStWdUpoT242T0Ey?=
 =?utf-8?B?MVp0TzhJRnA3cmthWnpYTzUyWkxycnZUMSt1Rkw1YlpldkdIZWI0OXNsWlND?=
 =?utf-8?B?M3A2b3I0NXhIK1E3ZVNOcjhzZWJtd3ZrSjlDckxvTHV4NXA5b1NTK1FXWFFO?=
 =?utf-8?B?d1RnSXF1WFBJWVpNVEt2RzVSUyt4T0hyUWVxYkRZZzROSnBuQ3VRWmFDOEJ2?=
 =?utf-8?B?VVFmWnYrL24zYytzV0hUTTBmdUI3VXpEeEQwYndYVXdCYkxEUHIra09WQ2V5?=
 =?utf-8?B?UjFORjVQZGlPOU0wQi9xc1dvbUlPT0FzUkJ5MUYxRnplV1p1WVJLYm45VDBh?=
 =?utf-8?B?a3I3eEtnYVhyVTdhdW0vMTVkQmpEMzNRM2R0YmFiMXhWK2ZCZXNXRUhrNWZO?=
 =?utf-8?B?ak9lWkpQTnA4bTlzWDlxWXNwYWkxT3hiMDEzQjF4enhPV1hhc3RzeXdFY0pq?=
 =?utf-8?B?Q0dzMzQveG9GSE1qakVFZ0NVMVFFa3JJZ3FHaThaTkQyTXJlWjR1bXBKeXZW?=
 =?utf-8?B?N3d5OFdlTC8xZFpmbnNpVnJ3SjdZZlBQbHl2aVFQTVNJWDRveDBySFM1Z3dN?=
 =?utf-8?B?OGdNV3BmUXpyV2tmOE5mVkRqMi9iS1pkOFNTY1lLQVFXWDBjNzFIWTJ2SDVr?=
 =?utf-8?B?VFc2MDllajcvL2NrQzV1UUhKYkhFQVhCbU9GM0VyTndYczBpYlVUaWcxZGt4?=
 =?utf-8?B?SlMrc0tNVGJseG8xc3lhTU1LMTRpUnVsSXc5a29JMGNNN1ZZdFdSbDZzN3FD?=
 =?utf-8?B?ZDBHL0svQWFNVUxHS2xtMEtnczg4d0JGdzNvWXFCR1Y1aVcrTDlnbjl4Z2Fu?=
 =?utf-8?B?MWhHQnRXdEtQcWVpTEpTU0NxSjJYVVdJcDRNOVdSQmZRYXRTTEs1QjB3V1RF?=
 =?utf-8?B?ZGlZakdDOFJ5akQ2WWtFT25DbGl0aGR4TnBEeXowMWIybzgxaGFScllFNUY3?=
 =?utf-8?B?dzE5UVhEZ0lXQ2pnMVNWSHk4YzMrNncvN2c5Z2hSckZ5MDYxWFpxRUdBNkpk?=
 =?utf-8?B?L2MyNjhLd0VIN0Jqb0JsU256bDhCY3FlZEd6MXlybVFMekVPa2hFUzVXUytY?=
 =?utf-8?B?MzhmaUorSGpHSmlhdzRKWDQ1eWcxeUROdkRlUkhBQmpkWk42dTM0T3hlNlFD?=
 =?utf-8?B?ajZ2Q0QwR0ZCTWJjQjJZa0wrTUZuRVpJaE5TZmFQT2ZtOVNiK25WQk5WbHd4?=
 =?utf-8?B?ZWtTYVVwRnBMblVBRTBJRVRwcXJUcG9FdEN2b0U2TUt3QnlJNkZiVGRTVUg0?=
 =?utf-8?B?bFRGYkpMeE84QzM5K1ZUVXVXSWJsVkVzb21PYVMydTBZdjFOeFdTUE54UzhB?=
 =?utf-8?B?V2FmeG9GZm11anFoRHZsdDJjNEpEVHdpU1p3MmtpRERBT0xhdlBJOWZ4TlI1?=
 =?utf-8?B?Vkk5UmxKL1JsUjl4ZGVZZVBDblFaZmpxNzFpUC9ZUUxMbnEvUjJjVHFjNldy?=
 =?utf-8?B?REw3WDR5Q0ZMUWI2Q3RYelFQTGFNQjY3Q1ViZU4wM1FqSTkwTmp2ZkpJMWVO?=
 =?utf-8?B?cHAvNG5FZkNCL25qMElDWnZJWjJrZ3BDREMrcklYejF5eDVNTW9nak1GVEx5?=
 =?utf-8?B?eUpDdnNIajF0T0QxZ1Z2VDkrM3ROUzhRTUo1ZHA1blNGQUhUcU5MMUNGY0lN?=
 =?utf-8?B?RTM1cUdSTmRmbEhNQy83VXRHTWNQVDBRUDZ2dHY5Vm5mcFVMOHNscE1FZU5Q?=
 =?utf-8?B?Qzh1eVFvUXpoZERYMTVLUzh0TVV0TmJTK1drbnFEVWtDWXpHWSthRk5IdnJP?=
 =?utf-8?B?bFJzeHVCbURJN1RCTVF5V2ZUQWxIYTNZWjMrNFNEVzBCTExmRWRiQXFIbjMz?=
 =?utf-8?B?aXBJbUNidHd0OXhBOW02QndpdWpTaHVOdW1BVWFjRy9tRzZTNFJxRkw3clVw?=
 =?utf-8?B?MFYyREN3eWlKd3U0MXczbWcwSzdMdmQ5LzcxbGRJOVVJakZ0U1RNSHlUWVlu?=
 =?utf-8?B?M2ZIbURhUWMzMDlTWkphR2Z4NFFzUWE3aHBCNjJlQmdIN1E5bThPREdwOFcz?=
 =?utf-8?B?VEVKSHg3d3VscklUWEE0Nm54VEpGUnlYZFBGWFhxTGtPVTV5VXdqMXBpNFNv?=
 =?utf-8?B?ZlVpTlZ6VlRac1Uxd1JoRjNST3NRTi9Yc0RLWTdTMlVCVWlScHhsY3RGSjQ0?=
 =?utf-8?B?eXpkWE5iMSt2NjcyTzZUVXlJb2tXWVdyeUNnQTBtN3RxT0pjd1Rtdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B90A1EFCA7B8CD46AF473B2625BADD6B@namprd12.prod.outlook.com>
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
	GJ9S4hzrRU1a35IxYKz3tJSo8/XrWPId1ptVdmLlGoqJUIaIGsqlzIcVeJ078TFRUtb0SJ+2YRGIi1QGemnv/G0YR50oSswq6tAnC77kSTJrqZEOxK4gIA3sWwtHbDtzSxvn0G6zSpgXc+stJ02rIbCcNTXYdHkFb2w+ivnToB5SlxKwaHh1f+8KTyLnc8BeJUgS6f33OwEk26lp0eTqz7Hiu5X9lgHCSz6mzpJS/gzCRi3hbVxBdSuB1XE4l6TUj/d7CAsFvKUX7E49zvyjZ3RCBbdzUncuFBF4XaQDC/eUV/Gea+tTyg36jAhMrVxwadW9IdgnBmHfr6LY4UD1hA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vKYXJQr9bAFDMpt4goHzS/twBLrBipibBzwPFrCruAaO5SsoYjvUd/v5QRFjyTYo/8OkDyZ0MrP7zdFBwmld1cVcyMBmVgEsl8lWzceZUdMo76en3UV7bhK7y4TD38ZLM/Q52ALj8aR3M6MvGvxg3ATccYPM5K6o2MdNl0q9XsBi6XZ7ZOGhJQhR47zMuNjEwnKSkx+7wGuiGN79MfH+poA7DzJYo7Uc9U9H907gh+Opc3RshFsCwZPZbdAVRgNWLwtuRyyf5Gy+dKaC3cjvDU3uD2gY4q/5YQfCBcfFbb3jS8gP61szHSkG4DMjbUSDbpbTUhA3Uind9dz9S5zIlR8hc84OWdXG2oWCyG/WS1t5Qfe6lLhtkQLAgYB5OVyRpBM0b+GOYS9rqNhWON3ezp67hyejv6JSZSiQtAKtONaY7A1KluIBuJcnFQ1JqD43A8bRZWBc1AIH5g07p/6SYvVOA/a13Y+X6ZY8eLZ9C+Sail26WHk2K734HuiNY5VmL1T48Et5Y6YD/45mbeoNwWI1kGf7j1pJCmKtWpNefPKocz12TWdFDRLMLKCHfx65jLiSRRA0rxPTGNtSgTCIS3ajDF3V5kJDOWvLZAy2HmcKo3bMyQnjjiZJmNAQKj2m59OPOP6lQgJ++zY0gCP36Q==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d72be537-f09b-4595-33ff-08df50e6f9f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 02:41:47.5824
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SUMUS3BKeexAbrwCwCuLxo6zANzDeN+n1SshtiJ4O7b7V1obedEMQCirnRP4S0ziQSrWCbXHX5kmR0bwY/L6ag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB292992
X-Proofpoint-ORIG-GUID: j9MMryzu0xbI0p1Is3TE9_1ju8s1idgl
X-Authority-Analysis: v=2.4 cv=JNWuIMKb c=1 sm=1 tr=0 ts=6b10d6f2 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=IdflNPS47pgepJdkCNAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: j9MMryzu0xbI0p1Is3TE9_1ju8s1idgl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfX/6ulYn7RR4ph
 W4WMM68pE/f94zdBsb64WiH/mbjLhZ3CFpp+DLYinnUcezpZ/1HfNrYDoN2Xplyx96ncWXAjq0R
 Jl1xaZHjF99Io8Id+HfF1oc7/9uL/uQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMCBTYWx0ZWRfXx0LnJvvTbKJi
 78o1gvS/+WhezWKlDKc7hiMzN17tfRXTULxeculZijygXKyPyui9AYG49pIfwgcqAe+73hv8x91
 k0T+eQ3sklKEqFibQoGfsxZYE1aWjQ0n5icjJ2t/ZsdkYqtgOVj0IK1LyIgyGNbMkLq8IIGQYh3
 9wc1FPDAB2Zm+aLyli8mkHKI/cIXMcJVxq7GHM2CGrqz9EbqA84ENXL5gCYHgBxLoZue9DhpnvY
 6+z5vAzEgXwRkXvjOdFngg/OuhXSGXRgv8+Fyn8X+9HQJDOrlhjrSAR6ISeoCK5AewcXy+HI5b8
 47WQz9dc8/LQyAVOKU9RtwHL8rO5zyw/+zGtwns8DTaib8PSGxZAtE7a+91ZPGRtNLyBdMQgA2P
 aviJ5Omi5YNSXf91O3Ey1ItLVWz+T1kahyVS25RBoulsYN4wxgL5nHYtVUbwZwqQVoe78xCOth8
 OdlWKVvOCyxB1VZzg8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 priorityscore=1501
 adultscore=0 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612030010

T24gVHVlLCBOb3YgMjQsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTExLTI0IDAz
OjExOjE3LCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4gT24gVGh1LCBOb3YgMTIsIDIwMjYsIFBl
dGVyIENoZW4gd3JvdGU6DQo+ID4gPiBXaGVuIHRhbGtpbmcgYWJvdXQgd2hvbGUgc3lzdGVtIHdh
a2V1cCBjaGFpbiBmb3IgVVNCOg0KPiA+ID4gZHdjMyAtPiB4aGNpLXBsYXQgLT4gcm9vdGh1YiAt
PiBkb3duc3RyZWFtIGRldmljZQ0KPiA+ID4gaXQgdXN1YWxseSBkZXBlbmRzIG9uIHVzZXIgcHJv
Z3JhbSAocGVyIHVzZXIgb3B0aW9uKSwgYnV0IG5vdCBiaW5kIHRvDQo+ID4gPiBrZXJuZWwgZHJp
dmVyLCBjb25zaWRlcmluZyBzb21lIHNpdHVhdGlvbnMgdGhhdCBVU0IgZGV2aWNlIGFyZSBkaXNj
b25uZWN0ZWQNCj4gPiA+IGFuZCByZS1jb25uZWN0ZWQsIGl0cyB3YWtldXAgb3B0aW9uIG1heSBu
ZWVkIHRvIHJlLXNldCwgYW5kIG9uZSB0eXBpY2FsDQo+ID4gPiBzb2x1dGlvbiBpcyBlbmFibGUg
d2FrZXVwIG9wdGlvbnMgYmVmb3JlIHN5c3RlbSBzdXNwZW5kLg0KPiA+IA0KPiA+IEkgc2VlLiBM
b29rcyBsaWtlIGR3Yy0+c3lzX3dha2V1cCBpcyBhbHJlYWR5IGZhbHNlIHNpbmNlDQo+ID4gZGV2
aWNlX2luaXRfd2FrZXVwKCkgaXMgY2FsbGVkIGFmdGVyIGR3YzNfY29yZV9wcm9iZSgpLiBDYW4g
d2UgZml4IHRoYXQNCj4gPiBzZXBhcmF0ZWx5IHNvIHhoY2kgZm9sbG93cyBwb3dlci93YWtldXAg
YXQgc3VzcGVuZD8NCj4gPiANCj4gDQo+IFN1cmUsIGJ1dCBmaXJzdCwgd2UgbmVlZCB0byBhbGln
biB3aGF0IGJlaGF2aW91cnMgd2Ugd2FudDoNCj4gMS4gV2hvIGRlY2lkZXMgZHdjMyBjb3JlIGhh
cyB3YWtldXAgY2FwYWJpbGl0aWVzPw0KPiBkd2MzIGNvcmUgb3IgZ2x1ZSBsYXllciBkcml2ZXI/
DQoNCkdsdWUgZHJpdmVyIHNpbmNlIGl0IGRlcGVuZHMgb24gdGhlIHBsYXRmb3JtLg0KDQo+IDIu
IEhvdyB0byBkZWNpZGUgZHdjMyBjb3JlIGhhcyB3YWtldXAgY2FwYWJpbGl0aWVzPw0KPiBIYXMg
d2FrZXVwIGNhcGFiaWxpdGllcyBieSBkZWZhdWx0ICh4aGNpL2NhZGVuY2UvY2hpcGlkZWEpIG9y
IGRlcGVuZHMgb24NCj4gRFQvQUNQSSBmaXJtd2FyZSBzZXR0aW5nIGxpa2UgIndha2V1cC1zb3Vy
Y2UiIHByb3BlcnR5Pw0KDQpJdCBzaG91bGQgYmUgdXAgdG8gdGhlIGdsdWUgZHJpdmVyLg0KDQo+
IDMuIERlZmF1bHQgb24gb3Igb2ZmIGZvciB3YWtldXAgb3B0aW9uICh2YWx1ZSBmb3IgcG93ZXIv
d2FrZXVwKQ0KDQpJdCBzaG91bGQgYmUgdXAgdG8gZWFjaCBwbGF0Zm9ybS4gRm9yIHFjb20sIGl0
J3MgdXAgdG8geW91IGFuZCBCam9ybi4NCg0KPiA0LiB4aGNpLXBsYXQgaGFzIHdha2V1cCBjYXBh
YmlsaXRpZXMgYnkgZGVmYXVsdCwgd2Ugb25seSBuZWVkIHRvDQo+IHNldCBpdHMgd2FrZXVwIG9w
dGlvbiBhcyBkZWZhdWx0IG9uIGlmIGR3YzMgY29yZSBkb2VzIHRoZSBzYW1lIHRoaW5nDQo+IGZv
ciBxdWVzdGlvbiAzLg0KPiANCg0KVGhlIHhoY2kgc2hvdWxkIGZvbGxvdyBjb250cm9sbGVyJ3Mg
cG93ZXIvd2FrZXVwIHNldHRpbmcgYXQgc3VzcGVuZC4gV2UNCmNhbiBkbyBhIGNoZWNrIGJlZm9y
ZSBzdXNwZW5kIGluIHBtX3ByZXBhcmUoKSwgcGVyaGFwcyBzb21ldGhpbmcgbGlrZQ0KdGhpcyAo
bm90IHRlc3RlZCk6DQoNCmludCBkd2MzX3BtX3ByZXBhcmUoc3RydWN0IGR3YzMgKmR3YykNCnsN
CgkuLi4NCglpZiAoZHdjLT54aGNpKQ0KCQlkZXZpY2Vfc2V0X3dha2V1cF9lbmFibGUoJmR3Yy0+
eGhjaS0+ZGV2LA0KCQkJCWRldmljZV9tYXlfd2FrZXVwKGR3Yy0+c3lzZGV2KSk7DQoJLi4uDQp9
DQoNClRoYW5rcywNClRoaW5o
