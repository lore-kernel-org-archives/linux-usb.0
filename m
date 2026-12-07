Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796686569;
	b=KDk+YjMj6SVI6sZo4esVas6PqlCHGQv20rXUFsPU7Ven7DlrtLEWT/L9Fr5yZ7FJVeGj
	 t+NxI0gQUG4XLPprIcfIm9Fl3qlX97xaQeziT6gFAUZ6cSq1T5mov+a8a9qjzNHGectL1
	 2d/QbB8XJ53c2WjPoGiexLJ5y8MxF+s7/gTQUvMPK8eQ5+ek4PmftZB4n/Rvx+ziJHzfh
	 MY18q9+lBS9ykO/BXtQw1nOdpRsoZNBD3Euwz4D966f5kXMgomzuGPtabeVnkLSqIPLhK
	 MDL2IpEl1lssF/VLWll8oTKsIxpxE+7KhnVFSxtXlv+W5mZdmzI9pDUaw8C6ukK/w9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686569;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TqTaRJdDgqTULkLkTPG5UR8h1Gam5adp/sG9yi15cdA=;
	b=yDnGV6kVCRbR+nie50sGYywI/x5Ewx3u0AJhkOB9ltGik2k8aTOaNRrjwGTUI+tiWTtl
	 8D6UQH1pl4oeUypcw7Ob0N+gdR78jTVVz09jmxlP0k1s5D32XyNtr5lG+BAP+Ls6ThCuR
	 bOm2wHavkwhZ8sIiWzeYNnPgJZ7gQ6dR0KgqYiN6z8OKDa15FP6IBwMNw0gQxemZ8WP4B
	 dJ6YPs1Sy2ddh+jMtrcbaPyoaVSNYBWtL7Y8r2ttRmNzIUz3nyNoxRYL4JEbEopf/tKnK
	 e24ocbKTS9EaLArVmHOq2w0YsJzX0q1O3OGey8J+fybTn1elax98dSKm18VZos/O9Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="lL/8I4co";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=HyumkwBJ;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b="A2m/38B6";
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF9A606A31D;
	Mon,  7 Dec 2026 23:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=lL/8I4co;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=HyumkwBJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=A2m/38B6
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUJV52825877;
	Mon, 7 Dec 2026 15:36:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=TqTaRJdDgqTULkLkTPG5UR8h1Gam5adp/sG9yi15cdA=; b=
	lL/8I4coC0qMAQ42U6CpOCPgZCs8IxQpsSD8fNdTUSonAAIRFL3IPrLBKWwd2diP
	lZymPswV3lOi6krLJBf/cBo5jIaSKSw5XgMPYjFTFMejzkSadgxzLQyklwe5CNpV
	VYl/rlZa7oIue2i3RF9Gf4OV3lmlHd72QOhTekec/rZPmfBKqeWtaW4WwvByAdFz
	VGib8OdHGsfPa7x6y2De2TDZm/BF4rAtAWim5jDOHTo5VzEEncbA3uqArAUlbhTl
	qpUXuDRhxDZiQ/3OhJ0znyv7TLbBS2Hc6OBuAQtzWctVZtgP/2kHTTWulxVQUoEu
	IaGoWbAwVxRW+EDpgJX6bA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4je195a2mt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796686560; bh=TqTaRJdDgqTULkLkTPG5UR8h1Gam5adp/sG9yi15cdA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=HyumkwBJ+YvBDCWr9CvLTJn0ora4BAnPtfuZNXZ4LBGLnvRtLVTFfW6fS4f7Iiaby
	 WU3z+cHr9caUTzNRJ6F1qRKAMG28YuZOtEgjgzuGOZZf0IiZn/AF3WAsxrvF9fTTdz
	 gWrfZKgddGq3QrZrqltq3L7uWvQQq69A3N+oDT3YYtVn+2Osy3nYiFR8aycv2Ai9VJ
	 2G/9H0ELvFMCNNzwsG38BogJJttSCna9CpZ6RgtKG9tpyVE1PnBi4TncdKLSjHBbVZ
	 UfrzS5sNvFOdDa76SabgHmZkiLGQsPOmzgMKHfb1nJ4WTM0yzffvvTrKGY4SsE+FaF
	 Qg843Gy72mC0Q==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id C5F76401A0;
	Mon,  7 Dec 2026 23:35:59 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id C2321A00F0;
	Mon,  7 Dec 2026 23:35:58 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=A2m/38B6;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00402.outbound.protection.outlook.com [40.93.13.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id A88AE401EA;
	Mon,  7 Dec 2026 23:35:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UvAbdeTtOGe9/a11nFufoX0In1tvsUttMcGUFaCzlMDd7at6VFFS4SubjWfSvI9JoxwpzDikfbNxs0JY9iMD7Hgk/+uaSNo+xonWs4qWmBlQaYXSQBnRsR7d1KaI3Ls3bok90XLvZgDQot7gyWyQ5NfCyoyzppdE15XUZ67lh/k/XiQXZhSPvdlyL0zYhS17U666fxidIXJt+U6BwIXskUBReUvv5EpO6vtdJSqafz2eeyxvZ2svde84n5ydvSEYYraLOdEMC4u0Bpjtduo8ark2exSHZ/eQssXHh5JQrTqbnBId7x8smhdFku+RxGBDg1XOLsweIibNXHO5fBZBIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TqTaRJdDgqTULkLkTPG5UR8h1Gam5adp/sG9yi15cdA=;
 b=I7B5JAlOR+ILQfNcMmrxqHJYfKjClXHFunxQzVXXVlut3QL26Df1cfmKWcH8Bju1PkWRbn0g7spmzDMxcNhoODfEAXlQWbpPaqX79/2G0qbLAMNjyNk1fM6m6vOoQDZ8N0gSnADzq15wOtWZvPj6PFlDsBOvCqCgv+omT4axibPwrNTrGpxfl8eIbhYU0YfK1pZghcZoXNh+WtqpezGmaeMhqKkxk9Bn10DJBRVkyBTdv+bpUnuuZ062r9+6RBQAqNG4HHjV9ahg8oKLBbMsfqtPuuQf9fZREAX+wIHfpQuCvqdT8yMrbv3h8EzKzfRas/tQZHDkvPr7EBtv45LaKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TqTaRJdDgqTULkLkTPG5UR8h1Gam5adp/sG9yi15cdA=;
 b=A2m/38B6m6FD4mwbG1BUlyk1/Quh/5FaSurtg7WR7ethaEphGcmU3AxFxUaqoxy8gYIS9TsGDxFNA/b/N++dYH/AZdogfJQW4RHl6AXztaktVkY9/DHwIXxCgnL7xWMx7w4sDc8iO9gJLqoQy7zZBj0oFx2DnPWvoKC/DN8OyPc=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH8PR12MB999273.namprd12.prod.outlook.com (2603:10b6:510:425::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:35:42 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:35:42 +0000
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
 AQHdcPT3jDI2RZxA1kqryJC1NkKLu7cppHuAgAB0FICAEohVAIABrWAAgAxvfYCAAJaSgIABBF6AgAM4QICAAtRxAA==
Date: Mon, 7 Dec 2026 23:35:42 +0000
Message-ID: <axcyYOwVbbxyQfiF@vbox>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox> <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox> <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox> <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
 <axIqBQ5A2xrEd4XD@vbox> <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
In-Reply-To: <axTjD5Ha5j81qjRx@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH8PR12MB999273:EE_
x-ms-office365-filtering-correlation-id: c82710ea-47c0-4c0e-75fe-08df54bacf2c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102130727099003|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 jJ4fdAfcJAvpvk3AjJ8UvB9w3XPMqXfThjWInKwU5+o6k/kOQ5XslXS7w+5zG2tTMJvFIY4tgxzIFw0Z9xmxRQpS3cIESwlFktSKgPgQROfS4Mg3q6zeCcjFUc03v4MVV2Tp5Z4y2SGs6FTK6tgaiWHXq3OxB6BWtvGSQ0uDgiNf1Q1dvAgsl57OJje/lIruNMM6nvtBPH8rKLKGNgDRLiSt1mb29g4b8NnRkYMHXMBH3Dn72Ik/2r4BAuJvoaz5CBpWXs5NLBmyu0dJNUtEJyXHYjdcHLAuwjlJ1qa38NZtBQ44tcryTTKpTsHwhe59yJGcGojp18JfLCV12qQmttT6UYQeeT8Wga18Rd7I0W15Rg/gSohbd8TvipLTVt336EMeqb/56XMkPKuixzptDC9TLFlHTSreHDj1TOzOkNyZ3nwrSmtk8Mo6ArTmIRK4lpU3VFo7hKw3Jkgu0Ci/Sw4HWuXCUfyEBEQr7H+JGJaDF36GVPOLaeQwbtgN8S+AMjPo/P8j9za+ZjWnFywFe8DQoRtztosAgCqFQzpTGQiVvA8r1wmgDk0hfrvHTFqbCn78gslEOvSpY9jpe6zqXA7NHVBe4urNhkwc803oH2BmpS9fThTLMS+rktJSjFj0CZ8LyENzglGZahkwCZruywrydi6FmCth+WnGIw4QNIm9jjCmP6V04YmHoez8XbESDeVvY2bq/1czFzdGYMj5cAV0/RUmCIiA6UhkV7Vi4VU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102130727099003)(261026121527099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NGZka3pwbllpU2xQSmxqem5yUXJhdWV4MjRGVzQ3bTJPaHU0YzVZRnUzM0hI?=
 =?utf-8?B?R2VJaWJVRk5OUW5lNk41czZLSzFoRENDWC9QUEd4bnRaZGpIN0JBUWs2dW9y?=
 =?utf-8?B?Nk1JaEhtVjlrMThmemJObG9tR2ErM3I3NXBKUWFtUFpBUXJ5Sjh5c1hwb3dD?=
 =?utf-8?B?UE9RTmNNSGtxT1J5bVNYK2dub3c3cEhFQnFlcE8yUk1QZXZ0VE1TLzJhQWZz?=
 =?utf-8?B?Q3VMSlJRb2szeHQ1RisxWU9KZ0lWZzNaemJqRUY4Ui8wcUcwbmt0STRHWVNa?=
 =?utf-8?B?bW0wL0tMR1laWEZaUUluN3BjZzQ3VEdLd1pUbi91YS9Jc1BQQ05xb3ZzbTRi?=
 =?utf-8?B?ZEtMZVlRb1lEb2trWjdzOHNmbXhBK2U3YTRnZ0JxTkF4WHdJNXpFamsvSG9H?=
 =?utf-8?B?MHhwY1JoclRPcThiNDRNUnd4aXlUY1duQXptdmszbXJaQ1c3a3p2UWsvelBE?=
 =?utf-8?B?ZWl2VW94NVIxMVdVM28vNEdSVUZrSXVicHBjVHdBdVlOQnF5OE41NjJlV2tO?=
 =?utf-8?B?OCtxZ3dEdWVvR05yNG5NYjhZNWRMQTFTRndBMmI4RENGRTZEbFVsNk5TcWF3?=
 =?utf-8?B?T0R0RnJtNGRJdEhzOEtxR0txMThITG5UVitrSjlPZUNJREJSbWRNeGZQY3NL?=
 =?utf-8?B?Nk5NMTlFYm5DM3hneG1RcmdBTE52WG9DbkFUZWxJQWRQdGhLRnhYRzczbUpo?=
 =?utf-8?B?VGZEM2UxRit4dWFEdW9qemh4OEFTSDFTSS81VDgyMDZ2NVR5RVN6dndsc0sr?=
 =?utf-8?B?Q2oxSFlIejJ3TVpCbGFiWXhwVHo2bEY3N0NiaC91RVNGK3h1MVJpU0RVT0hD?=
 =?utf-8?B?Z0JCelUyaEViV0tyU1Z5SGRtUHh1MHRuZldiWFYwVGZoRGNKS2pGL2kyWEI1?=
 =?utf-8?B?ZHR1VUV3RjNFVTIyTzlmdjg3TkdtOXd1dGF5b2xyYldrZVYvRzQ4RytJbm94?=
 =?utf-8?B?Q2JvMzgwMi95UW90NmU2ZmVERndVVmdVQWdQb016c1dzOTBkaVQ0SWl4K2I5?=
 =?utf-8?B?bDMwRzVDa1pRK1hrN25lbW90L1RtT0N0Q0srSUlvVi81YVRaMXA2NDlpMWxK?=
 =?utf-8?B?NGVkOTJQN2UzQ0ZRQTlwOGtFcVhFZEpZM255WHZkb2hwOEl6enBjVTNyM2dF?=
 =?utf-8?B?a3BoUHQxbURsOUxneVRuVmE4TTVoZmNrZXRld2FwSDBSak5kMFpRR0xJNmZ3?=
 =?utf-8?B?SmZMNTY3Um9QWVkzKzg1MGRiRFFVOWdqNHhVMmRNbHFkd25zOUt0YUVKMldF?=
 =?utf-8?B?aENlTXYvazI5K3BEY0gzWGJJTFQ3YkwzKzNrWmwwR3RROThWR0VjZFJkMXY4?=
 =?utf-8?B?MHBsWC9ETFljWFNwNU9Hb011WWFZcFFUcE05VEVKT0ZvUHBSckk5RGpjdGNa?=
 =?utf-8?B?YmdDdUFCcmJ6UDYvVnhkZENRSW84VlBpRVVvUEtCVnd6bE5iTHBrMUJ1eGpJ?=
 =?utf-8?B?OGZHRkZ3eXFiOXN1d0dpY1BSQlU3M1daUmw4T0I2N1M2K0NFSjlyQVBOaG04?=
 =?utf-8?B?TWw1VnlYRnFLMkFWL0ZwMHVxZ0NsQ0QxWG9Scnhua2trUzVDc2xFNFlXcUZx?=
 =?utf-8?B?MzhKd2h4TUZxbHNrY2hhaVRFV25MSnNORzBCY041U2ZIK2VwdW5LMEVDZnY1?=
 =?utf-8?B?bXZlTjFMb2lzZEVzNUU5amJNMk80Ym5EMkJHZngraXdZUS95UzZra0tlM2JW?=
 =?utf-8?B?Vy90eDlwVTFrTkhtckNyenVKWGhIMVVrbmhCaUJ1dTBKL3BtaDRjM28zbDRU?=
 =?utf-8?B?cXQydTdqSkMzZU52STE2VytVeFRpR2VXcFlxUlBIYUo4NXJHRTQvemt5WVIw?=
 =?utf-8?B?V0ltNmVLRUZ2WkpieEpWdFFlNXd3b1dOZjQvMnlESEpsVHRnNEx6NzU4cGhM?=
 =?utf-8?B?TWJHRG1JT0I3TCtYKytXdExzNUZDenhXV0duOTNVcUlmZ2IwN0prT0ZaZFJD?=
 =?utf-8?B?UmxsTDlydUJxKzRWUkZqMmlOa0pMcmtXQ1NjN3pEWGlKWEgwdGdmL1dJK2ZY?=
 =?utf-8?B?RmI4cHBtSFlXQTBieE5XUjlkZlVyVTZEcG14aThUSDVaZXNUc2d2UjN4ZHAv?=
 =?utf-8?B?TEgrSkZsUCtCZVFwZC9VVlprL2hGVDRWN3ZyK2kvVEc0M0Nsdm4xUHZ3a0Rj?=
 =?utf-8?B?QncrRkZhMDVFa3dJYlRSeWpmZFh1WFVQUWY2ZzR1UGFMUWpmdi9udkhKQ2Mv?=
 =?utf-8?B?ckZUeXlHOWptS0J0UHVCcWNPbDdRYVRrMDZLR3JwNDhLU1N6RW9FVGE2Ui9J?=
 =?utf-8?B?MXFRWVFrN1VKWVJXeVpWNmZ5MWR5WTFtcXdsd1orSldENUtWdmtIZ0hWV0pL?=
 =?utf-8?B?dHdBNHpCMHZxZENqdTBNTmZLWEY0OXZoeVArM0N5TTIySHl4T0pBQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <787ECA522F10E9498B28AADE25A08D31@namprd12.prod.outlook.com>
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
	deJ5cPEnd3XQBolQDc03jE2LzAXeWAeN8p4h2+JiluCDEluMBfpuBzL8Z+9Y7BBA9V7S0urR1qS3LDfOr7MiEYWp0XRpfzZ7GYBxfrxkQPlBMu3095B3OePTCUFsnirQM9ejRH0FUcGNL4IQS81hSVlDk2KgipL6HchF9plNiw7smZx9e0hoRG5Jc+Is9z6aeh9t24Aph7WgRasmJCCo7HfcHX3BAUiy6cWwhzmYD/bAFE/HTtoQcmo0X08cUu4AyeUYAGX1clNC03DMev6TWp1RmyQKDLNeEFUUlIn89YeGp0ajmF4Jz/Arcror41qQejXYnMIXKVV1jM5b73w0MQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	I4NS5ojRYj6ZrhTQhzFJMeAczgH2NFoORhavUyOIqcfE2iiQmiW7gRn8+gNacZb+yLfMM4ZP3LQtZPolpioL7G1th75eoeAm07AUiJdJeldznmFlkT7g7sVIYUSmD/vXWja1VfFaoYRmha+opCcC3Y3fvNvKfTnWSxYgzXkJqZqpZyQTrUnx/ptt0g41ObZNECzmAixBsreKNLDnl74s9AL/oSN8dhs4JMxfqvUDM7wKOGiAaEA9sR9+5R9phdLtTYNiNGxHowqC8TetFni76j3+Us9ECt2M1BYPOcGSbTVQSwrZr2SBYUPikZBTIb11zsFW1ZdIqokcb1MFdFcHtaKjSmAZMQMQ0LEA7+Mjv/Cdyvdl+63lQFixvrQcRw+lm5gcubjs28GXtN15CFL7uJjyuoVWhpLkyDFn6cSoVhC5cSwkszjldsdSn5dQnNuQJ3I+O5ToJVleNsVSHlrk7ifYBnwyen5etSVyA/BDJKgFOMufmsYdYdXNRtRdmeHAgYN08ydJc6hs/pOJ/KRA51W4eSFZYdSnWPSWANHQFOXbuQT9fEdAzCF4xGK8APTO86BfqTrtqrF0t8SfJjbnL8yDEpf3TjuG9X+sIH+CO5YxzIjXyvU+XyTqjBuC2j+OKmo7lG35fqmAhSExUs94pw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c82710ea-47c0-4c0e-75fe-08df54bacf2c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 23:35:42.6301
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sGtrL3hXKi79SOL+xWrUgCy7ogSrRnxCrGdd2LRJEHD2haKbe6dIXXRjLtwOjXbcUsoPxf6GfF2LKFfDiG6GTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB999273
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NCBTYWx0ZWRfX2j2xB/QPbChw
 eiu9vkguMYOdvmqSpgtJcxHHKvCCTVbYTDVcDFGBqcgo7Tt6iapq4GxSt7AMU7R4fcP+17pYwLk
 wTPk7giUVh9Q++cyYv1DGaSFwrgGDPk=
X-Proofpoint-ORIG-GUID: RjZNK2hTZp0Ad4AB0bUiGagjFcz95OtH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NCBTYWx0ZWRfXxUUZJ3JnH0/N
 y5T1Ah9l5Ep6dOCoWNTcMZ3TOvUYTTtHft0BiIWVh3M5SS7BNpGiu8QbdSPUscSAjPCG/CpoNBF
 pIJR9X1g8cLBgJ6HGvnDecXYoCo+8PgEBP017Q/NlEG6yONCyJPwjvMD3cSwuLHuyROKn2xKkak
 S0EUPtNWQ8LXO7XHRSg68txYeF76Hg0jzW5xw0+O1PLLOPBvIgLyK+FXaCx+WFD3kpJ5TYl6WWX
 GsqXGb+lJBjijBxj/+Nc3UK9/JN7gCAgvH2jgK525woB8clitEEVHpNUMRDcwMR1/R2Aragc8/R
 eWZCBbuGJbNbP/lo9JHd8d9LTzjHJy/UN9XPXBhgV7PisZ1Jb1l4qdqhxf4DzuyB/TY3pMoKH24
 hRXiKE9dYcTQAulBynrrSDVNB9FwMcXuYLY4VL+yG/6mApf/80gngtuVFkOpwXDEtTJBT1sUra4
 3o53daT1IzsHkqmScYQ==
X-Proofpoint-GUID: RjZNK2hTZp0Ad4AB0bUiGagjFcz95OtH
X-Authority-Analysis: v=2.4 cv=H4hOUOYi c=1 sm=1 tr=0 ts=6b1742e0 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=WdMtLotsRyQgEXYGob4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1015
 priorityscore=1501 impostorscore=0 malwarescore=0 phishscore=0 suspectscore=0
 adultscore=0 bulkscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070084

T24gU2F0LCBEZWMgMDUsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTEyLTA0IDAz
OjEyOjM1LCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4gPiANCj4gPiA+IElmIGJvdGggd2FrZXVw
IGNhcGFiaWxpdHkgYW5kIHdha2V1cCBvcHRpb24gYXJlIGRlY2lkZWQgYnkgZ2x1ZSBsYXllciwN
Cj4gPiA+IHRoZXJlIGlzIG5vIHJlYXNvbiBkd2MtPnN5c193YWtldXAgZXhpc3RlZCBmb3IgZHdj
MyBjb3JlLCBhbmQgdGhlcmUgaXMNCj4gPiA+IG5vIGdsdWUgbGF5ZXIgdXNlciBmb3IgdGhhdC4g
QnV0IHRoZXJlIGFyZSBiZWhhdmlvdXIgY2hhbmdlcywgSSBhbSBub3QNCj4gPiA+IHN1cmUgaWYg
dGhlcmUgaXMgYSByZWdyZXNzaW9uLg0KPiA+IA0KPiA+IFdlIHNob3VsZCBrZWVwIHN5c193YWtl
dXAuIEl0IHRyYWNrcyB0aGUgcGxhdGZvcm0gZGVmYXVsdCBzZXR0aW5nIGF0DQo+ID4gcHJvYmUs
IHdoaWNoIHRoZSBnYWRnZXQgc3RhcnQvc3RvcCBuZWVkcy4gVGhlIHBtX3ByZXBhcmUoKSBjaGFu
Z2Ugb25seQ0KPiA+IGFmZmVjdHMgeGhjaSBpbiBob3N0IG1vZGUuDQo+ID4gDQo+IA0KPiBGaXJz
dCwgd2hldGhlciB0aGUgVVNCIGlzIGFzIHN5c3RlbSB3YWtldXAgc291cmNlIG1heSBiZSBkZWNp
ZGVkDQo+IGJ5IHVzZXIgYXQgcnVudGltZSwgYXNzdW1lIHRoZXJlIGlzIGEgc3lzdGVtIG9wdGlv
biBhdCB1c2VyIG1lbnUNCj4gZm9yIHdha2V1cCBzZXR0aW5nLCB0aGUgdXNlciBjb3VsZCBjaGFu
Z2UgaXQgYXQgYW55IHRpbWUsIHRoZQ0KPiBkZWZhdWx0IHNldHRpbmcgaXMgbm90IHRoZSBmaW5h
bCBzZXR0aW5nLCBkbyB3ZSBhbGlnbiB0aGlzPw0KPiANCg0KWWVzLg0KDQo+IElmIHRoZSBzeXNf
d2FrZXVwIHRyYWNrcyBkZWZhdWx0IHdha2V1cCBzZXR0aW5nOg0KPiANCj4gLSBBdCBkZXZpY2Ug
bW9kZSwgaWYgdGhlIGRlZmF1bHQgd2FrZXVwIG9wdGlvbiBpcyBvZmYsIHRoZSB3YWtldXAgb3B0
aW9uIA0KPiBjYW4ndCBjb250cm9sIGl0IGF0IGdhZGdldCBzdGFydC9zdG9wLCB0aGUgd2FrZXVw
IG9wdGlvbiB3aWxsIGJlIHRvdGFsbHkNCj4gZGVjaWRlZCBieSB1c2VyIG9wdGlvbiAoL3N5cy8u
Li9wb3dlci93YWtldXApLCBjb3VsZCB5b3UgYWNjZXB0IHRoaXM/DQoNClllcywgdGhhdCdzIHRo
ZSBjdXJyZW50IGJlaGF2aW9yLg0KDQo+IA0KPiAtIEF0IGhvc3QgbW9kZSwgdGhlIHVzZXIgZGVj
aWRlcyBydW50aW1lIHdha2V1cCBzZXR0aW5nIGFuZCB3ZSBkb24ndCBuZWVkDQo+IHRvIGJsb2Nr
IGFueSB3YWtldXAgc2V0dGluZyBhdCBjb2RlLCBhbmQgeGhjaSBmb2xsb3dzIGR3YzMgY29yZSdz
IHNldHRpbmcNCj4gYXQgcG1fcHJlcGFyZSgpLCB0aGUgc3lzX3dha2V1cCBpc24ndCBuZWVkZWQs
IGRvIHlvdSBhZ3JlZT8NCg0KWWVzIGZvciBob3N0IG1vZGUuIFRoZSB3YWtldXAgcmVzdG9yZSBp
biBkd2MzX2hvc3RfaW5pdCgpIGNhbiBiZSBtb3ZlZA0KdG8gZHdjM19nYWRnZXRfZXhpdCgpLiBz
eXNfd2FrZXVwIGlzIHN0aWxsIG5lZWRlZCBpbiBkZXZpY2UgbW9kZSwgc2luY2UNCndha2V1cCBp
cyBkaXNhYmxlZCB3aGlsZSBubyBnYWRnZXQgZHJpdmVyIGlzIGJvdW5kIGFuZCBuZWVkcyB0byBi
ZQ0KcmVzdG9yZWQgb24gZ2FkZ2V0IHN0YXJ0IG9yIHdoZW4gc3dpdGNoaW5nIG91dCBvZiBkZXZp
Y2UgbW9kZS4NCg0KU29tZXRoaW5nIGxpa2UgdGhpcyAobm90IHRlc3RlZCwgb24gdG9wIG9mIHRo
ZSBwbV9wcmVwYXJlKCkgY2hhbmdlKToNCg0KZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMv
Z2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQppbmRleCA3MDJjYmM4NDc1YTgu
LmUxM2ZlM2IyYzg0MCAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMNCisr
KyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMNCkBAIC01MDM2LDYgKzUwMzYsMTAgQEAgdm9p
ZCBkd2MzX2dhZGdldF9leGl0KHN0cnVjdCBkd2MzICpkd2MpDQogCWtmcmVlKGR3Yy0+c2V0dXBf
YnVmKTsNCiAJZG1hX2ZyZWVfY29oZXJlbnQoZHdjLT5zeXNkZXYsIHNpemVvZigqZHdjLT5lcDBf
dHJiKSAqIDIsDQogCQkJICBkd2MtPmVwMF90cmIsIGR3Yy0+ZXAwX3RyYl9hZGRyKTsNCisNCisJ
LyogUmVzdG9yZSBkZWZhdWx0IHdha2V1cCBzZXR0aW5nIHdoZW4gZXhpdGluZyBkZXZpY2UgbW9k
ZSAqLw0KKwlpZiAoZHdjLT5zeXNfd2FrZXVwKQ0KKwkJZGV2aWNlX3dha2V1cF9lbmFibGUoZHdj
LT5zeXNkZXYpOw0KIH0NCiBFWFBPUlRfU1lNQk9MX0dQTChkd2MzX2dhZGdldF9leGl0KTsNCiAN
CmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2hvc3QuYyBiL2RyaXZlcnMvdXNiL2R3YzMv
aG9zdC5jDQppbmRleCAyYzZhN2VlZTQwNzIuLmViN2JiNGEyNjJiMyAxMDA2NDQNCi0tLSBhL2Ry
aXZlcnMvdXNiL2R3YzMvaG9zdC5jDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2hvc3QuYw0KQEAg
LTIyMCwxNCArMjIwLDYgQEAgaW50IGR3YzNfaG9zdF9pbml0KHN0cnVjdCBkd2MzICpkd2MpDQog
CQlnb3RvIGVycjsNCiAJfQ0KIA0KLQlpZiAoZHdjLT5zeXNfd2FrZXVwKSB7DQotCQkvKiBSZXN0
b3JlIHdha2V1cCBzZXR0aW5nIGlmIHN3aXRjaGVkIGZyb20gZGV2aWNlICovDQotCQlkZXZpY2Vf
d2FrZXVwX2VuYWJsZShkd2MtPnN5c2Rldik7DQotDQotCQkvKiBQYXNzIG9uIHdha2V1cCBzZXR0
aW5nIHRvIHRoZSBuZXcgeGhjaSBwbGF0Zm9ybSBkZXZpY2UgKi8NCi0JCWRldmljZV9pbml0X3dh
a2V1cCgmeGhjaS0+ZGV2LCB0cnVlKTsNCi0JfQ0KLQ0KIAlyZXR1cm4gMDsNCiBlcnI6DQogCXBs
YXRmb3JtX2RldmljZV9wdXQoeGhjaSk7DQpAQCAtMjQxLDkgKzIzMyw2IEBAIHZvaWQgZHdjM19o
b3N0X2V4aXQoc3RydWN0IGR3YzMgKmR3YykNCiAJaWYgKCFkd2MtPnhoY2kpDQogCQlyZXR1cm47
DQogDQotCWlmIChkd2MtPnN5c193YWtldXApDQotCQlkZXZpY2VfaW5pdF93YWtldXAoJmR3Yy0+
eGhjaS0+ZGV2LCBmYWxzZSk7DQotDQogCWR3YzNfZW5hYmxlX3N1c3BoeShkd2MsIHRydWUpOw0K
IAlwbGF0Zm9ybV9kZXZpY2VfdW5yZWdpc3Rlcihkd2MtPnhoY2kpOw0KIAlkd2MtPnhoY2kgPSBO
VUxMOw0KDQo+IA0KPiA+ID4gDQo+ID4gPiAtIEF0IGhvc3QgbW9kZTogYW55dGhpbmcgdGhlIHVz
ZXIgd3JpdGVzIHRvIHhoY2kncyBvd24gcG93ZXIvd2FrZXVwIGlzDQo+ID4gPiBvdmVyd3JpdHRl
biBhdCBldmVyeSBwcmVwYXJlLiBCZWZvcmUsIGl0IGNvdWxkIGJlIHNldCBpbmRlcGVuZGVudGx5
IG9mIHRoZSBwYXJlbnQuDQo+ID4gDQo+ID4gVGhhdCdzIGludGVuZGVkLiBUaGUgY29udHJvbGxl
cidzIHBvd2VyL3dha2V1cCBpcyB0aGUgb25lIHRoYXQgd2Ugc2hvdWxkDQo+ID4gY2hlY2suIFRo
ZSB4aGNpIHBsYXRmb3JtIGRldmljZSBpcyByZWNyZWF0ZWQgb24gcm9sZSBzd2l0Y2gsIHNvIHRo
ZQ0KPiA+IHZhbHVlIHdyaXR0ZW4gdG8gaXQgZG9lc24ndCBwZXJzaXN0IGFueXdheS4NCj4gDQo+
IEFncmVlLCBhbHRob3VnaCB0aGVyZSBjb3VsZCBiZSBwcmVfc3VzcGVuZCBzY3JpcHQgZG8gdGhh
dCB0b28uDQoNClRoZSB4aGNpIGRldmljZSBpcyBpbnRlcm5hbCB0byBkd2MzIGFuZCBnZXRzIHJl
Y3JlYXRlZCBvbiByb2xlIHN3aXRjaCwNCnNvIHN1Y2ggc2NyaXB0IHNob3VsZCB3cml0ZSB0byB0
aGUgY29udHJvbGxlcidzIHBvd2VyL3dha2V1cCBpbnN0ZWFkLg0KDQpUaGFua3MsDQpUaGluaA==
