Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796945395;
	b=tkyO6/oQ+qGvsc0iBzQJ6zgLzPHWWjyZrJ2lqsgCFMR9pykAfcoXtb+PY/wnIjVI+TmG
	 fbzwcDhZxwfUsDXvCDovm+WR2WVUssm4OYQxyH0X+fkt+zkA9LYa0b2joKw8hj5aBPEAS
	 gPz1sgSX2r9pyGzXfZjzCrfCE/yZ5PEnWtjLV/lWd1I3XzKzgSfiZdOsXiIHyXTVZw/qO
	 twfaKQS1pKU/eRXJrJC0GRkzV7eiLRs0XLn2J8/vNaFshi6K6v84q9EXIp+NGe+K6TD9Y
	 FvoJZjF8TaseRoIzWkYZDaPApzqv25IG9Mgx6ppKZM39EYk3Y/GeeBVFI5vhejt9+Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945395;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AmH5iRXZkvYmpQwbK2Vn00JqHyEGtb7IZoV9s69CbSM=;
	b=K0ELDKu2ebYCc3EagiX2eSwWl39FpgufnFphSavarKIX8nXFztIaMgH7jKwz2DQUzXGi
	 mW2gEny6tfskI9VxwC073wlUy7133bM8S6YmrMtkdC09Py1255Fnamk3Xq3wAeQkUpsWz
	 aq1DuS+ufNqtXzhrUm242wUQ1DkTbgwQDVz5QYHh3+TKiSU8QPmc/NdM3/r122KFnNSZS
	 ZDOjK54m3KfS5o9ABFQvouviN7SaHfChTnxPCmBVZd9i3MMQO2XVz9e1JRbszgtapgz6v
	 RaPewkjlakFM4glkRJ0M3Gv019b1Hca4ZJIOFfey6Fs7sVPuUucmq/lhJ0km1tFTZMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=d7jmppbV;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=j5o5QIN3;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=u+MAemx8;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D12606A31A;
	Thu, 10 Dec 2026 23:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=d7jmppbV;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=j5o5QIN3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=u+MAemx8
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAMVIsC3214926;
	Thu, 10 Dec 2026 15:29:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=AmH5iRXZkvYmpQwbK2Vn00JqHyEGtb7IZoV9s69CbSM=; b=
	d7jmppbVqUpsr6wmeExjdluxLMmtwfZNnR5x8wxkI+HQk8eGfaNM3k0dT5h66H9w
	dbpwo1rVfNrHshjlUQg/b7f5OGp3H0mzz1hzsqETWLgVW6VJSE8x+3Vqf9HyU5/g
	NcFjCxlucG6ksEmryUfLTKiSKjPICNvketFV+2OTcL4qYP7YhWsA9x4K4qf3AJFd
	T3ftkPM4+JXqk3PdOGm2kSH2zp0oQyps4KfLhkhgbS7U4jzk/IgUMtMWY/0FYBDr
	EbxUWp0c7DLNQTSgkXiRVKcx56LVlvn0v3qUyqW/CgqO1vjGNdl5qFd8LcYlUpoY
	0EM80ejMD+AvZAIEzB3RLw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jg4xvg83g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 15:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796945381; bh=AmH5iRXZkvYmpQwbK2Vn00JqHyEGtb7IZoV9s69CbSM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=j5o5QIN3xx6K7YNlWI+GuWFIttUNj6Rx9vQ8fJb6zp0Du7rk738GjubALM7yNV9d5
	 Sla4INbPD3Ws7579wOQbnVV2O7handypbFIPC6ZmoIaaApfNo9YV7aNgkpnCOsw7gH
	 VwIi3uX0wxuwWEBZGR39tk9G7E729LyPSgYqOsTZKwzFJyPg4gLg6aIEpjuSAP3tOY
	 FKE7wmnMd1xoZt7SAifOlNfC6zPPL6BfQdDyG72LNFwIVlfAOxQKo6SeMZAL38uark
	 tlxv/QmOV0+fR9VYirT6bQ935t6ohpgEoLsx53WtwqEo/sbwatr+oxQxCl08K/5VgV
	 /4cZcK52gx94Q==
Received: from mailhost.synopsys.com (us03-mailhost1.synopsys.com [10.4.17.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 76FCC40235;
	Thu, 10 Dec 2026 23:29:40 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay7.synopsys.com [10.202.1.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id D9D58A0070;
	Thu, 10 Dec 2026 23:29:39 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=u+MAemx8;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00107.outbound.protection.outlook.com [40.93.4.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 9C16C220194;
	Thu, 10 Dec 2026 23:29:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UZt04yvn1WJqIhdbTeMUuPf9nqbaDar+taesMr/s8I31uXI02l+2BVFp7vSAvfyUDkHId32kFvg9rL2nREe5qD9WW/WKJyAT5he5VW2jmjcmYRuk1vUV9SHSBaByH4TFsRB7djfEg7AMEXs2k2/S3KD4A9utiulNf2qq7Ak3/zL+7FgcGtnSvpVAWxtELktinWXk8U1QRu9mPLN7oq5HeIxrw/gS8G1IewslCN8jTEQotsk9YbxWZyo3VdbWKpJYy2OtYsZmKYEogH1bNtoZRt3tdVq7fWLrpY+EIVTwdH4bSis5VhA/eSo0Cb87i65lSFvUmWAuAlHzPk+gDbptJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AmH5iRXZkvYmpQwbK2Vn00JqHyEGtb7IZoV9s69CbSM=;
 b=H/z8Xvys1WkV8Y4LVOr1f1YpZhy6fKRz4LqfgZQ5Kl3+yl72VBolr68jO2ZWh1Oc3Fbt9/0dRDiSAwRP5JCQRmIBYAJ1B9Vjj3WiSWUIRT7wEBrVmAtplBeN+dAQHYB3Us1fTGPLWm6IjwmUYFrsNNLGBpO2AI74bZazyg7RCWsVWS801VXCnZkSkH4ZF1YWe09b+9M/3dP5cmJ9DcC/hOok0nhuGfvyFyjtA/d2cHG0lvPH0kQYjxqRCj8PcQditb4TzgLUiHUEsVolLY2YRyxIB+b8gUxN/eNzMNfh6WY+xwDSdqpBqqNColwoNKUwwwwFE3KfY6C1UbIdwNrz3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AmH5iRXZkvYmpQwbK2Vn00JqHyEGtb7IZoV9s69CbSM=;
 b=u+MAemx8hip4i1AF5cUePDDdGXw8QQ+hcB+mfF4LQ3pcfs8iYFH85UzwnBmmf5LzsHihAecPWbwrd4u1rV9mzm+CiCqlkcIiKArwJxehMeF7TGGOHbetDYpYc+azFfAZAsNbFa3OBDo3lwsWW1jA1aR2GIG3JXqZfU6XtrjAYCs=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM4PR12MB7693.namprd12.prod.outlook.com (2603:10b6:8:103::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 23:29:32 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 23:29:32 +0000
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
 AQHdcPT3jDI2RZxA1kqryJC1NkKLu7cppHuAgAB0FICAEohVAIABrWAAgAxvfYCAAJaSgIABBF6AgAM4QICAAtRxAIAAmCAAgAEpvACAAfl2gIAA+fWA
Date: Thu, 10 Dec 2026 23:29:32 +0000
Message-ID: <axsuvhLSHacp7sva@vbox>
References: <awT8VH-ZccQXmw-G@vbox>
 <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com> <axDSf7Fdaht9Qd9D@vbox>
 <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com> <axIqBQ5A2xrEd4XD@vbox>
 <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com> <axcyYOwVbbxyQfiF@vbox>
 <axfCYColv0KJx9YJ@hu-petche-lv.qualcomm.com> <axiumpTbLkCCiywh@vbox>
 <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
In-Reply-To: <axpkJd66_QLQirsM@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM4PR12MB7693:EE_
x-ms-office365-filtering-correlation-id: d1206287-fca6-4135-0951-08df571571e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|7416014|11063799006|4143699003|56012099006|18002099003|22082099003|10067099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 +dpqmSY7UlL23FfKgKRCVEE+oE/ydd8aEYir4xJrvmR0odhMHoERyccCHVfKewlgxwSm29wjig+JezmMIHnqm/m3xmGHXwiy/DcDiwAoMapslYn9JLwPOaQshT/BwzN39TPcpKxKE31rjJZ13S892lgLsU+7JVGk/Ke5cQwhoVwN2UubUj1XiKpuw3Y3gVDvEGQ+DzFAQpXVLaR+qAMHSBaTnclfBya5M9p002RKGGSgR3pdFr0lmykC9fL16r4amiHBItpIqs+AEQU5/qJ3DG8yoClbn3Gz2lgZ6KO1QiVmTbna6htWZNFlsBQmo9A3/ng38/gKC44wQZJNYfx1QUCLJQzn5mujDA5X9WSFp2aDzR29uB42jr4nPi9+oyviR1Cf1jw5GL+aUBcRk0CVRJMfeECGFLYDqPSi756wi+7mXaWV4xNv9zTDVzvj71FteVroyoFBLuaYHPQQPJzZWVnUsK+QQlwv55n0Bobxvt6JAnTY+xfVr0vKnBgeUVgHxVMqj83t8H6cHvjnyXH3vvqesNOZI/SlWvz4aJQqSElPlEwGkrtIK0wNt9B2ymsyEPYOI41LIeG/Ord0ygvpr719a1A/jH2oZvTBQQqVyPrd6JDBTFGnijnLLZtjnX5FxH8PkW8rQvTfzB8ROYydwCm1qNgm2/cC4EhWYv6ccbkeuVQ382deCZVekeiCa0h8MXPLmgEtK+qY71jKb6zfu7k0UZJubkfNbYHiByggFsM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(7416014)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z0dCTHhmMjF6V1NKZW9xOFJMSThsZjZPaFJ5WllKbFIzVnZpckNvTm1DeTlq?=
 =?utf-8?B?Z01vSHphMW5SdDNUemJUcXAvdEZ4ejhIaC96dXgvSE9YY2Q3SUkyT3NOeDkz?=
 =?utf-8?B?cjg3cE1rQ0JxcXF0TGFGdG1pZ2loY0V1djFWanFlSUFDNUZSRVZEaitnYUN0?=
 =?utf-8?B?R3NLd2ZHME5hV2xxaWt1NW1keGV1cGs3YTFMMGgwams1WEZCQllTRElSYjlC?=
 =?utf-8?B?bWRZNEh0UDBIMDNoQVd0YUMwd3JHYTNBSXVxbW1laWc5OFJCVDhMVHRHOTIw?=
 =?utf-8?B?L01XMlBSU1NwY3BwRElOQlNUNFZESzVzd0o4M0tDNG9odXhQcGY3TktjRlgz?=
 =?utf-8?B?TFpvK1ZGSFRRQnJFZ2l0U1dmcWdzdHc1NlRhNnRFWHE0RmpHUkgvVmRpb1dj?=
 =?utf-8?B?ODJkVnczWXJyUkorTkNrQzFsRDRDcTFIbWtYQ3RvaFVOYk81K3BxY1Yxc0Ra?=
 =?utf-8?B?V2hVYlhiYnJuZmRSRFBtVkxUVUxVeTRIV0dtV3JwQWsvWENOcWRkZWtpcldW?=
 =?utf-8?B?VXBrYUVBZ3dkVitGZFpKRU1xK09uZUF3Y2MvTnk3NTdoMHlXRUJvVWhwSkRp?=
 =?utf-8?B?NHNmRkI3dGkxTVozek1DcG9mOXBGN0pVT0ZZdjNxY1l5cmRQekNiRWgyZnVl?=
 =?utf-8?B?akdNTmR1RVhITUFpY3hPdHNzamZMM09Nemw3N0hDbHBiUFRrc0IxS1gzUTBF?=
 =?utf-8?B?OFNzS2FlUXVUc0hzNUhKWHhQQ3BJQ1NCRnUyMHF2UDJCbXdyZW5tUjhGS3FT?=
 =?utf-8?B?SXdVeXI4VUlReGdYd2ZTTkwxMWdIajhDUUxaNDB2R0czRkVTNkhzRGZueFhV?=
 =?utf-8?B?cnVtaXVzVW96QUIzSGYwUU52Yk15YSswbkdIdXBkeXgwNDlsK2RGb3pMTjVN?=
 =?utf-8?B?U2pvdVJjMFk0SFJJMXZMOWs4M0psdWRLTTlRYnVSdE83Ry9ONDVybENINFA3?=
 =?utf-8?B?eU4wMTF2TE1RYmJYSFZ4Q0FmZjVVS0Exdys3R0xVN0pCSXJ2K0hZd3FHOVRa?=
 =?utf-8?B?Z0FFaEIrVlZJaEJ6c1QwQ1htY1F0RS9lTE1Fb0U4WTdxU2JaeVRvZG9XREVO?=
 =?utf-8?B?UU50Y3NhNTUzTmRkYWRBZ3hHR3JkOGlGL0tYcmNxY0FhbUVzYW5naUNhOGdj?=
 =?utf-8?B?bFhoNkRTaWcrWERyM3JJODFjZG1WK2srZEdQYUFoU3NjLzdyeXhTTWU3TGt6?=
 =?utf-8?B?MXRoeFRWRXhFVWpXem5VVlMyOTJkcUd4MmZLQ2Jxem5BL3ptZ3ZTb3QzWmxj?=
 =?utf-8?B?UXRsZ2tWSFBLVlJDRjB2N3pKejRuRXRsNjZLZ3F4YWxWajVjb1ZKMlJldWt6?=
 =?utf-8?B?bTdML0ZNNENQTW14eW5OaXNtNWFOYWdmalZUeENKekNLRDY0OVpORUtmODNB?=
 =?utf-8?B?aHVHVFU0cG12aFdZbHFmUWgxMjcxM1JOQ3pQY1Jla0kraHdVem9JZGQwY3pj?=
 =?utf-8?B?eEo1TVNRcjVwSExpWnN3VmtyTHJxNGhoMDJuc1VQZ1pJcXZLNHM5cVdRZ0VF?=
 =?utf-8?B?TmdLVzRDQnBkZGxQNG9xclE4ZnNNNGc3Z0tObVJGQ2dPd3Z1b1NKVE5LVlFt?=
 =?utf-8?B?dVdlc3htbXNtSWRwaW83bVNTZkhpRys5SmpFL0FTallXQ0trdEFyR2tqZmxP?=
 =?utf-8?B?VG9TVzQ5MUdoZyt5VFlRMFIrYmhiMm9wbk9nWVJ5Zm9HMW8ySk1KNmYwOXla?=
 =?utf-8?B?MzNLNXMxM3NFU2tOVWJialczSmxnYWNwYUJHbGVKZ29aZDRnckN5KzJrWmRD?=
 =?utf-8?B?YlVWa1BYVmRhZVE0ay90dm1yRk9tTE5UWGdtbnhHd0ZHWkdiMmo4NDNjUXJz?=
 =?utf-8?B?KytVLzl0RUpSYmV3VE44akpIdFJ6cVJTRWg4QVgyK056ZDdXNURHUUtoRisz?=
 =?utf-8?B?UU04THFJdFVoM1E3V0VkS2RSVHE1RzZYRkxjM3QyRnk4ejl2dmp3S2prSVJZ?=
 =?utf-8?B?V3VHdzFkdGtJM3F6ZmRxUXNnSEludXZDeGFIS0tBTHJqRmR4QmJHZ0N4N2lE?=
 =?utf-8?B?a0VHRStBUE5JWm91MXBDbzNDckkvZHFaOGVNY3A5VTlQZzN4WG96K3dQQ3Rk?=
 =?utf-8?B?RVdBVjBoT0I2NW54VUpwWFFyY2trcDlTdGxhcXI1UHlnZjhrSEFJMGxNVXlY?=
 =?utf-8?B?cjR1ZWhtSjhxOCtOc29zNzAvTURTclJIc2YxVVVoeFNPd3k3aWtVMk9oejgx?=
 =?utf-8?B?SFRLNkI4S2drSzdhZ29IaGovbFFwQU4vUy9jV0dSM09aRWJ5SlpGTGpoR3N6?=
 =?utf-8?B?dVA2QmFGMHNPZmJuWWtSNmMzOTBpNmg1NXZZV2ZhNnFmTjhJMVduUjIwdzZF?=
 =?utf-8?B?Q3FHRWp6bDBQRXhLQm85aEd0djkzUEF2K2NMNVFWcFFsWnE4S29wUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DF6484BB08EC774BA768AB9C70788E9C@namprd12.prod.outlook.com>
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
	kGzBKsJfqi2UcNjHHVAoGYl/d/7b8ARxP0tGPamkoxAiRrTUctwGDUvquM8Yw07ELjnTmrV+2QR7JEFq7Usjn2uVFGWnbnIxGgPI32B6igWJ92xuhuhFJ7F1wgLeopHYj+0vHKYTSk6SVStnO0fjyS9TgOvS5cLAoHoYJFBdVkbh3xRgPVxvxFfpfn1HgpfSER0zqJlQ8RKtdZDTvzTdZHNNMAZz3fslhH/acmzfKgcji8v/FdaBEu74mbVSXx5UFbEz5OSS8dfSzlqYlTDaBr3MZoDFkHt4DfskI1UjP1d6Mlz2tbqXVK6ywY9s5JJyUcRJyHuwf5dakX7igARy7Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	EfQs7sX8/W7RkDl+U+z8WbW+xiz80exfZFrzjE/aq52Gpk74LKrjnecdOYb4Shk+cVzkR350Gxq+18Rkwy0M+cDXNGn8BlZtl1/4TLwiNKHl7bkuq57dOoUHkq8pejkOQf6o+z5vlOyoCcHP7rb9kthvhi8Hq/V5NEhD3whBrgYwSgZU9pFCQJYH2yEbJGxd1Nn5WBVm4oAkbC7u8ueDg5ny376t+k8c4+dGsHmFMI/ZADuuezoN4a/cwzxETm4vMjh0eqcLOGb9QM6kVsdaKv2CcQ2mNx6Pd3jbLOvw1wfr+tDleEDC+OQZ5BxuZzlmnXHFxc0bCkuDpm0TYU7r343Mb6CXntCUuom4Ykta5wjGBqz9LFvlZmEbQgGKxxD7wN89g9JCOf069ijqTG136r8ssw2QdJncCYm5noV9YsFWp3vZMGrXz3X+pZC1OCEu/eTX95fHcb5JKUx0OJgq83k0iDKZZBU9EQ3OLlNSsP/zaz3BSDPYsuDZb2AY1UacIHcv/dR4/D6FOQBQBUuT8GyAxjn5+WWJ20Oj2s9vIVmbnwtvuiyevmkdvp/IV3RzFv/dD9xLRFahpBjpkXCQouHiA9Snrw/R9cJcqkVZh2Xi5Z1fDP14GEEke7NYK427UKHgSchkKZC0Z5vb6CHiTg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1206287-fca6-4135-0951-08df571571e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 23:29:32.6199
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +HG5hP6gWYOPKIilefeVJHAB173uoYjOCI5SiU4CoeMDRB41lTJXiKK4mXT1bunKsHM+Uri7gLd5Ww8CBXI8pw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7693
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5MyBTYWx0ZWRfX4iN8PjH469YU
 gOk/B7JruUGkMJ7KVZCYaBsTR++iyyF7zfaqHpVFlKeDJxFS4yTI/IXNSd5cGR231JZ8SW2OcML
 dh0LkP+HxjGqQxAPuqKPl00nP3imAPZc59nLmDElpwxHYwCRgIDOMRyYImb7ClObBCNyJme/qEj
 OFnfbVwNCYOXc9LKrBolBD95DZmW7tqIQfAuINf6BaMudiA6IlTtlVsMdu+5mxzC+0CMKLXq3Eh
 EEDEe2iVIE3kbud7O4tK58imMQrLx19y/WT4Yi5DOWeP3QrAbbrHVb1G6lRLn7zzM0/FD3HH0Kc
 nlCVnibQYHlOUgWbFvHVOMm5x9alZsolKqMKzy7dJPPUsjHPxGRccFffTXpSA74oTEQ2nXDAJjU
 MFW+da+UNZucISMFiiIxFTYNHXXQcx6ozMdyMdAB2Djv1jzgZGRZBIZoPbwITit329KLfhy9/sn
 kptWuoRtJqJ1ZIwYHqQ==
X-Authority-Analysis: v=2.4 cv=aYf0Dhot c=1 sm=1 tr=0 ts=6b1b35e5 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=HwrOljBQzaR_1f4U8iwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5MyBTYWx0ZWRfX7A/mGKnxYfi0
 PCQUvdOjRYp3oius3PreXKDv29tJeKfRmBlZ66EP04oYd1O8seqgfWRPEK8A05VVPkqa3rLyPHl
 dr8ZCo6p6sOvOQiouvkt4BBAlExo1Bw=
X-Proofpoint-GUID: PLv-Gssj3xNfaO81znzpRXBx--_UPJyp
X-Proofpoint-ORIG-GUID: PLv-Gssj3xNfaO81znzpRXBx--_UPJyp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 spamscore=0
 adultscore=0 impostorscore=0 suspectscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612100093

T24gVGh1LCBEZWMgMTAsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTEyLTA5IDAy
OjI1OjQ5LCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4gIA0KPiA+IEBAIC0yODgxLDYgKzI4ODQs
MjIgQEAgaW50IGR3YzNfcG1fcHJlcGFyZShzdHJ1Y3QgZHdjMyAqZHdjKQ0KPiA+ICB7DQo+ID4g
IAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBkd2MtPmRldjsNCj4gPiAgDQo+ID4gKwkvKg0KPiA+ICsJ
ICogUHJldmVudCB1bndhbnRlZCBzeXN0ZW0gd2FrZXVwIGZyb20gY29ubmVjdGlvbiBkZXRlY3Rp
b24gd2hlbiBubw0KPiA+ICsJICogZ2FkZ2V0IGRyaXZlciBpcyBib3VuZC4NCj4gPiArCSAqLw0K
PiA+ICsJaWYgKGR3Yy0+Y3VycmVudF9kcl9yb2xlID09IERXQzNfR0NUTF9QUlRDQVBfREVWSUNF
ICYmDQo+ID4gKwkgICAgIWR3Yy0+Z2FkZ2V0X2RyaXZlciAmJiBkZXZpY2VfbWF5X3dha2V1cChk
d2MtPnN5c2RldikpIHsNCj4gPiArCQlkZXZpY2Vfd2FrZXVwX2Rpc2FibGUoZHdjLT5zeXNkZXYp
Ow0KPiA+ICsJCWR3Yy0+d2FrZXVwX21hc2tlZCA9IHRydWU7DQo+ID4gKwkJcmV0dXJuIDA7DQo+
ID4gKwl9DQo+IA0KPiBSZXR1cm4gMCBkaXJlY3RseSBoZXJlIG1heSBicmVhayBiZWxvdyBwYXRo
LCBidXQgaXQgaXMgdHJhZGVvZmY6DQo+IC0gUmV0dXJuIDAgaGVyZSBsZXQgZ2x1ZSBsYXllciBo
YXMgY2hhbmNlIHRvIGNoYW5nZSB3YWtldXAgc2V0dGluZywgYnV0DQo+IG1heSBpbmNyZWFzZSBz
eXN0ZW0gc3VzcGVuZC9yZXN1bWUgdGltZSBpZiBkd2MzIGhhcyBhbHJlYWR5IGF1dG8gc3VzcGVu
ZGVkLg0KPiAtIERvIG5vdCByZXR1cm4gaGVyZSBtZWFucyBnbHVlIGxheWVyIG1heSBoYXZlIG5v
IGNoYW5jZSB0byBjaGFuZ2Ugd2FrZXVwDQo+IHNldHRpbmcgYXQgZ2x1ZSBsYXllci4NCj4gDQo+
IAkvKg0KPiAJICogSW5kaWNhdGUgdG8gdGhlIFBNIGNvcmUgdGhhdCBpdCBtYXkgc2FmZWx5IGxl
YXZlIHRoZSBkZXZpY2UgaW4NCj4gCSAqIHJ1bnRpbWUgc3VzcGVuZCBpZiBydW50aW1lLXN1c3Bl
bmRlZCBhbHJlYWR5IGluIGRldmljZSBtb2RlLg0KPiAJICovDQo+IAlpZiAoZHdjLT5jdXJyZW50
X2RyX3JvbGUgPT0gRFdDM19HQ1RMX1BSVENBUF9ERVZJQ0UgJiYNCj4gCSAgICBwbV9ydW50aW1l
X3N1c3BlbmRlZChkZXYpICYmDQo+IAkgICAgIWRldl9waW5jdHJsKGRldikpIHsNCj4gCQlkZXZf
ZGJnKGR3Yy0+ZGV2LCAiYXQgJXMsIGR3YzMgYXV0byBzdXNwZW5kZWRcbiIsIF9fZnVuY19fKTsN
Cj4gCQlyZXR1cm4gMTsNCj4gCX0NCj4gDQo+IEV4Y2VwdCBmb3IgYWJvdmUgY29uY2VybnMsIEkg
YWdyZWUgd2l0aCBvdGhlciBjaGFuZ2VzLCBhbmQgSSB0ZXN0ZWQgdGhlIGNoYW5nZXMsDQo+IGl0
IHdvcmtzIGFzIGV4cGVjdGF0aW9uLg0KPiANCg0KVGhhbmtzIGZvciB0ZXN0aW5nLg0KDQpUaGUg
cmV0dXJuIDAgaXMgb25seSBuZWVkZWQgd2hlbiB0aGUgc3lzZGV2IGlzIHRoZSBwYXJlbnQgKGUu
Zy4gZHdjMy1wY2kNCm9uIFN0ZWFtIERlY2spLiBPdGhlcndpc2UsIHdlIGNhbiBzdGlsbCBsZXQg
ZHdjMyBzdGF5IHJ1bnRpbWUgc3VzcGVuZGVkLg0KSG93IGFib3V0IHNvbWV0aGluZyBsaWtlIHRo
aXM6DQoNCgkvKg0KCSAqIFByZXZlbnQgdW53YW50ZWQgc3lzdGVtIHdha2V1cCBmcm9tIGNvbm5l
Y3Rpb24gZGV0ZWN0aW9uIHdoZW4gbm8NCgkgKiBnYWRnZXQgZHJpdmVyIGlzIGJvdW5kLg0KCSAq
Lw0KCWlmIChkd2MtPmN1cnJlbnRfZHJfcm9sZSA9PSBEV0MzX0dDVExfUFJUQ0FQX0RFVklDRSAm
Jg0KCSAgICAhZHdjLT5nYWRnZXRfZHJpdmVyICYmIGRldmljZV9tYXlfd2FrZXVwKGR3Yy0+c3lz
ZGV2KSkgew0KCQlkZXZpY2Vfd2FrZXVwX2Rpc2FibGUoZHdjLT5zeXNkZXYpOw0KCQlkd2MtPndh
a2V1cF9tYXNrZWQgPSB0cnVlOw0KDQoJCS8qDQoJCSAqIERvbid0IGxldCBwYXJlbnQgc3lzZGV2
IChlLmcuIFBDSSkgc3RheSBydW50aW1lDQoJCSAqIHN1c3BlbmRlZCBzbyBpdCBjYW4gc2VlIHRo
ZSBtYXNrZWQgd2FrZXVwIGF0IHN1c3BlbmQuDQoJCSAqLw0KCQlpZiAoZHdjLT5zeXNkZXYgIT0g
ZGV2KQ0KCQkJcmV0dXJuIDA7DQoJfQ0KDQpJZiB0aGF0IGxvb2tzIGZpbmUgdG8geW91LCBJIGNh
biBzZW5kIG91dCB0aGUgcGF0Y2guDQoNClRoYW5rcywNClRoaW5o
