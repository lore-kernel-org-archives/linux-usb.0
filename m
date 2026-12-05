Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796431925;
	b=ZPR49OjKbqd4laLwF9TXJ7arSKU9xeI4PkwQjCk0PyrsIU/+9LlzVC6mRTuUHYiOtK/0
	 HXoca2FDaUvRz+9gimyQEaWn2zxPxosKY3oSr1UrHS+BaKSx4SoKntGU1qQ+fZ2C437ZK
	 BFeXPx0qWpPzjclVcTA9wO0uzUsjWuYwAeO948nrPnUY+PeNjyybXCN2K/SLVd0Xmm3m5
	 QYRNmY74NG++1OxwyFyRMWG0mSgOXp0lnzSAUvqZ/8Czy81Di6D5HIwNPWDdJNlmuzVz8
	 FWVcHigb0hFpPjuDhtnfbXLiEmUrqCBjTnWtFw5be1iXtvWuagWtD7vfANakoMgtYYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431925;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gtNNvn2afVnjtp934+jXQ2+Eesl1D1K8tKehSXX4oKM=;
	b=4X9VBwoyRi3GKnvFKwyw5EWOMZ16cn0Wkqg+vIfx3oMX7DjoezmTqECL9kdfKsw/2VLJ
	 fPfZ0Oq/qlZbM2tVgrZv5x39QetzVfgrIPvOW4vljEsslMHQxHr8z71Y2eAmlBoc69xiC
	 3mVomB4869ic7XpyGCZhWaSMvg3Iud/9XKtLuRNNRQL0kcZAiaCncdJfSEemeIZo7xF7I
	 ZUfKSzflO9yjdLzVA0QpXuEmGI3EaLoXnfrjmgCaZ1Be8jJ51zL8g+zQc3oHW8oaVgYvD
	 ukMvU0KM1MaQ2uQDOQ3paiV92n1E2EeIwswHMGjPh3V3JHqQuDynUHs+ZoVhUpWQ+6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ehJbKG0u;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ciFYDvps;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=IvJ95mvU;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E9606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 00:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ehJbKG0u;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ciFYDvps;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=IvJ95mvU
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ldlo3529899;
	Fri, 4 Dec 2026 16:51:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=gtNNvn2afVnjtp934+jXQ2+Eesl1D1K8tKehSXX4oKM=; b=
	ehJbKG0uNtcJ0Q3MDcRaUwLaBfLntw4zMysJ+jxSYsDm5m60lDoHyfCRn6nNYIZ9
	auzqx5DFsXHLVrI8FBj+E2KWD7/vJZBAeXsnxNYeY/kjStY7/dDCXGScvDTJlBrO
	CJOe/qbos1qgYzhlfj1sLWg2G2CLXHgDfqK6NeEI/uKxdku27jxtsIjVCVzod5NZ
	VUZPfKJdcZdh8vWHsYT1eUbdEYSsfuezu9ytMJN7+4XqIbNXCz4uiG4+gy9O1VYs
	MV/z5qtt3uPKao4j0fmz7Jw1tF7QzD+AeT8CxHP88Rvy22KD2YaZY/QPeFlmOXCR
	uRNSnve7Adxh4CKX29YiuA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vfhhf7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796431916; bh=gtNNvn2afVnjtp934+jXQ2+Eesl1D1K8tKehSXX4oKM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=ciFYDvpsbIdviDC+FrN17B5wzJdFAZatPJM9h+UIlqqgYlxQfhGdwfeYYvPatwCiJ
	 LcfgJeFCQQwtS3h750IasJxY7LwMkJE/I1ZkNqlQd61YWkk1f/s2M1BQuCTDJs7pPF
	 syw0hEMo9rTm2l0iRWi2WC+3c+/I0/hcyRPCidfo0t2eAXDutBodQJi+LvrIFNs2W+
	 bEytkW9YtMVVPtOSstfpQWNKwC+LI6rChlUxl4jFV8pq732odTeDWOh0254XeGpmRY
	 4U95FdoFYdwvLpCDh1dZ/q9GeH25BdT+jqhd3cU0mGxb69mpa/dGa9K6L6rUQ0r/tS
	 6W0ALpz99TMqQ==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 3FD914019C;
	Sat,  5 Dec 2026 00:51:56 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id DBE88A0068;
	Sat,  5 Dec 2026 00:51:55 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=IvJ95mvU;
	dkim-atps=neutral
Received: from BYAPR08CU003.outbound.protection.outlook.com (mail-byapr08cu00306.outbound.protection.outlook.com [40.93.1.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 8609C4015C;
	Sat,  5 Dec 2026 00:51:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DlPxOVtiOkC/KDWrJ7kYQdArGBWj87/RfA5ZuxjG5ox7mK77EYUn23tLsT/5nm+VOTGPR9pHRv+PF31M7xOMqLZy6sESzP0V5iBa8VvCC4C3zHw/Z+VjZAwO30e3SRGEtos9muxvPR9IvPpcze7FIBO2HtnPF1g0F7K2XRMxpHLdzOxOgFffu3gKEOxEE1x29aM24z8smSP8GS6dkybYd9JZg/enXwD0IuL3+PXwJD127JwZZtapA0jazIpLDuyBq6kI61nNJZG7gEGj6D6PfiT6hkYNfq339X1EroMoRAgELA/TRiP3H/vykFgGZPnOZ97KsIEUhrItemI5NU6xLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gtNNvn2afVnjtp934+jXQ2+Eesl1D1K8tKehSXX4oKM=;
 b=oB4A1cnvCDBA3ImcK3grU4sBOF26VC5/5pAtzeVCplUxLYmSv3id8NXwf++Kz3Hc45v2bF4xqEwoPSqPjc1B2JKTUaOm6EUEUuYVKKTQgtZk7omemJDZETDS5i2lA3f9NzrxOLruPrCFiLRqSvEnhROwhCKuGMZe53lWhl0k71/HRV8W4OAKyXhWTLO8X+L+jDMCCf69T7gVL3N/BNm8gzV6zaD4XP6iRgqcdDxgH9onNk51GFk1zI4UPae1QzyLIv/PTAfIN8Wm7rlGiBjlV4AXXk4+8c9FP78LGoo3UM0bDQlsjclyA14aOLTOslVnF/MqzMEVXNOG1i4y56C3/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gtNNvn2afVnjtp934+jXQ2+Eesl1D1K8tKehSXX4oKM=;
 b=IvJ95mvUh7+k6TuRy0GdOB6iQggCifFmJwGf3RF5Dv75GvlpG2BNj2DFmdONiebcGAJZeflBs3OzPfRyPt4QJAxDsyUTtXj5cWF+cxx4K/Qe9BYgzy15bAxeftlwsQrNEcdJwkYBI6S1MFCm2pKejln+63aHECngMUukJiGitgc=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM6PR12MB4091.namprd12.prod.outlook.com (2603:10b6:5:222::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 00:51:50 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:51:44 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Konrad Dybcio <konradybcio@kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiazi Liu <jiazi.liu1984@gmail.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Felipe Balbi <balbi@kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 3/4] usb: dwc3: gadget: serialize resume against error
 recovery
Thread-Topic: [PATCH v2 3/4] usb: dwc3: gadget: serialize resume against error
 recovery
Thread-Index: AQHdfaZTYiLGa8lfw0+CZ/9vpn6OX7dNqiUA
Date: Sat, 5 Dec 2026 00:51:44 +0000
Message-ID: <axNb5k_VJ8ZQp301@vbox>
References:
 <20261126-topic-usb_dwc3_fixups-v2-0-c0cc2b75c518@oss.qualcomm.com>
 <20261126-topic-usb_dwc3_fixups-v2-3-c0cc2b75c518@oss.qualcomm.com>
In-Reply-To:
 <20261126-topic-usb_dwc3_fixups-v2-3-c0cc2b75c518@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM6PR12MB4091:EE_
x-ms-office365-filtering-correlation-id: eebfd2fb-b208-473c-933f-08df5269eeed
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|4143699003|22082099003|18002099003|261026121527099003|56012099006|11063799006|261026140227099003|261028144727099003|261009223027099003|261022105027099003|261102123227099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 rnKxAIL3RcUUT3C6bzgzU/WlVwnVFklPt+gaYkmWtwtYHCPJZB7gO6MEGQ1d6s1bR++pf5LZYfbBXniloERlIDI77HhKgWPITzyM96mFGtU9Q9S4uGdxF7EMmXIJuLVt6AWYVMaHiUTa/TVmRPQ88g3dun4xFWYqjTQlwup0cjly9EucwQKDA0f3RKc/+Y/SuRrtynMEEv3CkHEs8eMsxQf1FSJ5zNSJ/TCzXo3D5lO7QEQL1GTecAhM76/ANjqtisaf2ZzMBKCIU+T2CghOD27I2IFDh7pNi3PPzxXqqeCxFQeJ1HQquTQDazuvBdvYkvrbUbLXbcT7kY+qvLIpHNVbYZQpTljN7z2btorlz5RxRh7WStf/pft591o15Gi/nmDf61197LZvqIc8LKQQKVzip08/4/57kE5z7Rq9CFwAHhc5S/SN1vWFOK+5y7jLeECOD3g/vDhhS3eqL0UU+tN/wmZaf6mmSaBZTUp1oVSnonx0I7tLIXm88P3O3/mkppajPSAvVvFpIk6BaiUwf/EeOH2BAo7iqO1h9sy7YxKXvuZUwfz+a5TwJjdu7qw1QU6oE7VaN48+b/bbQ/dvZqqt0z7JKKJ3+TU5X0yAeexntITi9W0cddFIkazKwh7pmR2wNWZlA9STWumAWARi09byxmkYY1S/xJNUIeYJkyQRnRDgjqCDcQ7voDUxtSej4nwr8r3D/J0xgA2EwlsO0iycZb3pzLSQjhzFmR4wSP4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(4143699003)(22082099003)(18002099003)(261026121527099003)(56012099006)(11063799006)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VFo4TTUyTW4ybmdiMG1CT21PU3VxcXNPZmlNdFhhY1JZbWhaRVN0ZFJTWDl6?=
 =?utf-8?B?eEhudXA4WXRTMDhSSlBHcEZXZFFncUZUWlRzajJEeFl5NmVHVnBqd3ZmZkZq?=
 =?utf-8?B?NjNIQ3F3eHFhL01PcXRJK0liVkNwNnJjamRRUWkxR2pxc1Z1TFFxWENuVGRq?=
 =?utf-8?B?UDgyQnVxL2JoZHZLRTZMdWhQM3VrQmFoamJ0QVF2WjhPZGtwMGNaWldxUGZX?=
 =?utf-8?B?bzd3VHlrcVh6N29WZmZSMG5tQjhFdVBnSmQ3RVRyaHRqeE0vUi9uMy95OHE1?=
 =?utf-8?B?SUZnVzRQaWx6OGZxVHVDWVZUZC9Ec3RmN1RlS3RFM21NbU92NGpZRWhyQlps?=
 =?utf-8?B?a1Y1V1EvQnJ6OTg5NlVQTDh6YjZpRWI5cHRaeU5DclQ2Y1BUNEhuSTFBS0N6?=
 =?utf-8?B?TXJQVEtxR2lBSEdzSU9JajEwOXpsVW54NkVuYU5OWE4yRzM0OFNjY1RiWTI0?=
 =?utf-8?B?TkQ3QWV3Zk1BK3RxSXB4NUhoc2VvdjZoM2NacFJWbXMwRm5lKzE0eTA4Y3Zs?=
 =?utf-8?B?bFdOdFFOUnpDUXZCcm0xenZ4aTFwbUNQQ3U3WXNCVXZNN0JvS1QvZXdXWGxI?=
 =?utf-8?B?d21MdU5tcndMWGtyU2lsamFDZ1FNbVFJYno0QXNLQ1kyL2xKN3FBYVZUS0tE?=
 =?utf-8?B?Rzhtdk1OcXdkb053T2VLbGlCdHRRbEhPaU1kWnJjMisra0Q4SS9mQTRhMmJ0?=
 =?utf-8?B?N2VDamRjZFViUEVVdjFaaVQ2c3M2dG9saUtJakRkdTVUN1prcHhDZFRqaUNn?=
 =?utf-8?B?U2NVOWFNNVlocnpJM2UzQVpiQmJmbkd4b2tNR1oyVC9YNTdlNmlyZ2ozV0NY?=
 =?utf-8?B?aWF0SGVIL0VRMjJCaWQzY1pEL1g4bjlHL3R4NXRkMFgzV1JmblFXWExNTTJW?=
 =?utf-8?B?Tmh3QldpcytGQlJ3aVVnQjFUSW9EZVMxaW1BQXNuNjFZNmlhR0ZNNENjN1dn?=
 =?utf-8?B?WGV5NzN6YkJLNGpHR09Lem1mUGRyaVV1SC8zT25sVWFva2dzYUxqbnNGbjl6?=
 =?utf-8?B?bDNZWVI4Ym84NXhNeDlUOTRFNXNOWnpsUE9PaWZ0MFF6NEEvbEVUY0VQaTZC?=
 =?utf-8?B?dXk4dloyS0p4azJGcFkzYkJqSjNvR3VzRXdXeWQzRWtrWjZ2M082TjNIT2lF?=
 =?utf-8?B?L1dTc3B1R0Q3V3ZlOGwxcGVaYm9KQU9CcmVvNDBUb201U0QvUmdlSnNKNFBh?=
 =?utf-8?B?SFMwYlJRdFZKNEVNYURaMTc3aDdrdXhmUUhpODRRalBqcHRseXYza2NSeE9V?=
 =?utf-8?B?ZDBpWmc2WFhoWmFUUjdoSkVMWU8vYm82RDdwMlludEdEZXo1aS9ibnZlSGx3?=
 =?utf-8?B?dEVNU2g3azc2c1BMV2k3OWhZZnZSVFJBTXR4SlpuUGRMbWh2dUhlV3ZINk43?=
 =?utf-8?B?RlRySm96cUxpQmsrbHdpS2t2VG9iNkpPOVVkRkF6NTEreHVTdmxnRVNqU3pY?=
 =?utf-8?B?TzJwUHdKdWx3SFBxZ0RuK29ndVZjRVhUd0ZLR2JTcXRyR0JzOHZiajdqUFpT?=
 =?utf-8?B?ZnpQQjh0SnlZMFR2dFZCS21tTDFBM2t1R0QzYjdPWDVGVWFEdlNCVXFkdG9p?=
 =?utf-8?B?VXpxRWFBQkFRUk1NNWFpQ0hKYUg2aENHbVVhTXVwcUh4b3Bma1lUTkUyUEZ2?=
 =?utf-8?B?QTErbnZPSTJjc001TWFBS3hIWVBMSVpzYjNGcFJPWWtuc1JzR0J5Y09mTWJN?=
 =?utf-8?B?aFN3bjdPMmY1NXhOZ2ZVbGRjbHdRaVlhblA0N1p4RHk5TVIzOTlkRjhaYmps?=
 =?utf-8?B?ZXFIQlEySUErcUhHci9wd2NGcVNGOWxRRWxBK1QwaHgvSEc2Q3lJelo5d1Ry?=
 =?utf-8?B?ZkpVVjlKODVMcUw3N2o2SEQ3d1JwNjBiYmFHWTNabEFxUVNsVGFRcUZNM1pr?=
 =?utf-8?B?MEIvWTBLUDVPSUxaM3UxYlRCVUsrNnBHYnJ6VXc3cEJtOU5KK0JqRDI3VTZz?=
 =?utf-8?B?ZkNWOTUrTTlhc2hqMmViSzFDSzJzQnJ3TXNLakllSGgwREl0RjhOODVMeDJI?=
 =?utf-8?B?bktEYWRYcUlsSlhnNkpFRnVWWFJ5MTBuUjU5MDJvQ2U2MWZFMWs5YXNQQzMv?=
 =?utf-8?B?cllXTEpHdXo3V3Uyd1ZIRW1mclJMbm1pREN1RWM2SGhYWWlpSE90UTVYK3l1?=
 =?utf-8?B?L1NodHZabHZJQjhMVDRtM3JZL1VZOTFheHRCMDg1dUdSSk54bUM4czBUZlA1?=
 =?utf-8?B?NExsQWc2MFdxYXJJS1dIUlFUYmliYS9kdUtsTUp6VkVQcE5mdldpOXcveVd2?=
 =?utf-8?B?TXozV2p2RjVqcjhkM3VhV2dFNWt6dlF1WFMrMGU2cTBTQjBjTlcvV3lyZ1Jm?=
 =?utf-8?B?aExPclk2dGNyMWRtY3FsOVBnN2hScXJrTEFERHB0MDR6d1k0Z1ZoUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <45731F3A17164E46A3E1D525DFF31131@namprd12.prod.outlook.com>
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
	MifvgoiYuJPkTuOaZWvvPSCwi014dejZZYEppHf7DPnvyEh8ykT5EAHEKgi43RmwFFJcYg5CBQS5aEdq91i6lLFnCc/zHyLk9Sja4SM7gc7uaLHzbAyxXKX0cJJqA2l86DcU6tCYOAZPtdZisIP1K1g4e8lSPTO1I3duxkqu/XFcHXirDJfmlMKwiOlExS/ggmU8mqrAQm+wUDxDfAZTUImhbvKDAL3HklOCtM7uCDbxARwPIM+P4rq9Wd+yyL/QxPrVytSMEPuA8QvdIcQS6Ef2c8k+QIsD5lPAmLU6kMHxziHZVf9Be3S0a+nYX6lbU5mA1cznBmB/EZk2ABO8kw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	bqvHIVSB/HiTBUVzm2jXUJC6ny7kLEc5dSvICyJJ6vhNaH01FpTUeaXOGOTkHz8GQPbnBw3VilCvW9az1TVjCn3N27Ykm1R7YvCdKP2EOM5BVn8URnlXTr0ft+G9G5lrXvqyBsfkafwOFlt8XSjDSTuyZKPJuO23cZ89tch1mJg+ZYFTIYaBW8Yx1LqfFBa1uRxBt7xoAAykToByPTUXr7Gj7QJcJGNIrYKPgHjScCy46vwntNYPXtdJ5x/bh2vFybrEgjku4p4FNCEqhZrbdyU6Xz4w9BCaxceM9yztGzIhzuzDsxqSJA+ldjcvk1Qpm2NQXcfSUdfbfs0GoV3Epzs3DgqMpjDMs0Hmw+5K5DxzumSDneWvwzQ6OnZcsYzye2qZsSOxbGAG+cM0Xl4uNF+2eJ8Jpgo4Qr5lilLDre+3IAfWc5xnzc2pH7hiEBTfJNV/CZmIIZvCKfpXpGpE3V71Tn9oPhm84ZM4TQr2V5rm6GF6Asxv1JuTJXRczQE3vzoKqFBEoZt1uE/S5O04EpA+49//ZPPSG2iKdFqxnrgjQlYaN5Q5e/QllOI1AfJeSluQgjzZLDAxSGZgipidq46eo4uP6r6LwWU1M38mxAIr6KYLSHv1r1zwDA6btWuiqwT6efSGzWFROdSGz2+lwA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eebfd2fb-b208-473c-933f-08df5269eeed
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 00:51:44.3443
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: za7NruSejcJ86xjYvMt8ZDGx1CHB6XXRSJaCxR+OeW8LIHzZqjTtk0djfEZlTDg72ka3ZVu64gQICRS6LGrYfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4091
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMyBTYWx0ZWRfX3LOg5mfGHy6Q
 N4SsY22p+Xdr/zopeXARhXvkYQqdfp273eLwlBS7LD467lNXIm17WPEu4t9aAJWkC4X4ZKYte3Y
 IqpFF9lCcYEmNKfFXkz8QpfbIYVkjzA=
X-Proofpoint-ORIG-GUID: 5sAVfT8d63FXkxgTCJC0YnEZxn6yaYLv
X-Authority-Analysis: v=2.4 cv=N8W8hG9B c=1 sm=1 tr=0 ts=6b13602d cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=EUspDBNiAAAA:8 a=RS4dt7IS4p7CmmhuQK4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 5sAVfT8d63FXkxgTCJC0YnEZxn6yaYLv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMyBTYWx0ZWRfX346wnMoK7XB6
 ORkmGYsVzAisk2Qnx0IcZ9L5NVPMrEzu5YSHpuSRWzwwllWMV9T4T0WMIsRccv9F1FxDC0HnStn
 qRZI3q5JgnrM0ev8fQIf8EMGTkYegUqODLw896liZZ+RqgFLFMcycnzFMxKCbbs55HBqU3w73SK
 AgsyB4BnDCRU65eVLP5fpgw2wKue6YPv+vS8gxsfuFjxwQjFUwT1FZiJNnKw8vroYJzGMgYxIsI
 EfvXbPy/ZNh7pvJ+zWpIDiKMg1VxKyk3UJONmbf2YLbzCkulkC+zxNKii8D0MM28nqca1B2Htqa
 YTisUl1mtMnXOoI1PuJpBDb2ciqz+VL25eEZlLoedkRel4PxRZ5icagMhioiBnCjjsNAaihjY1U
 v+3a7PghJFQOdqjmr5Gz35X0roI438SFV+CMJoCv26xxpPTdOJ7Ju3bPGavP9ZZwQ7zyPP7SZQw
 l1vkDDsatZT74/aN7+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 clxscore=1015
 adultscore=0 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050003

T24gVGh1LCBOb3YgMjYsIDIwMjYsIEtvbnJhZCBEeWJjaW8gd3JvdGU6DQo+IEZyb206IEtvbnJh
ZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3NzLnF1YWxjb21tLmNvbT4NCj4gDQo+IGR3YzNfZ2Fk
Z2V0X3Jlc3VtZSgpIGNhbGxzIGR3YzNfZ2FkZ2V0X3NvZnRfY29ubmVjdCgpIHdpdGhvdXQgdGFr
aW5nDQo+IGNvbm5lY3RfbXV0ZXgsIGFsbG93aW5nIGl0IHRvIHJhY2Ugd2l0aCBlcnJfcmVjb3Zl
cnlfd29yaydzIGRpc2Nvbm5lY3QNCj4gYW5kIHJlY29ubmVjdCBzZXF1ZW5jZS4NCj4gDQo+IFRh
a2UgY29ubmVjdF9tdXRleCBiZWZvcmUgY2hlY2tpbmcgZ2FkZ2V0X2RyaXZlciBhbmQgc29mdGNv
bm5lY3QsIGFuZA0KPiBob2xkIGl0IHRocm91Z2ggdGhlIHNvZnQtY29ubmVjdCBvcGVyYXRpb24u
IFRoaXMgYWxzbyBzZXJpYWxpemVzIHRoZQ0KPiBzdGF0ZSBjaGVjayBhZ2FpbnN0IGR3YzNfZ2Fk
Z2V0X3N0b3AoKS4NCj4gDQo+IFByZXNlcnZlIHNvZnRjb25uZWN0IG9uIHJlc3VtZSBmYWlsdXJl
IHNvIGEgbGF0ZXIgcmVzdW1lIGNhbiByZXRyeSB0aGUNCj4gcmVxdWVzdGVkIGNvbm5lY3Rpb24u
DQoNCklzIHRoaXMgcGFyYWdyYXBoIG1lYW50IHRvIGJlIGhlcmU/IFRoaXMgY2hhbmdlIGRvZXNu
J3QgcHJlc2VydmUgdGhlDQpzb2Z0Y29ubmVjdC4gQ2FuIHlvdSBjbGFyaWZ5IHRoaXMgcG9pbnQ/
DQoNCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEtvbnJhZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3Nz
LnF1YWxjb21tLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jIHwgMyAr
KysNCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0K
PiBpbmRleCBkN2UyMmI1NTk4NzYuLjhmNDBlOGRmYTNmMiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy91c2IvZHdjMy9nYWRnZXQuYw0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQo+
IEBAIC04LDYgKzgsNyBAQA0KPiAgICoJICAgIFNlYmFzdGlhbiBBbmRyemVqIFNpZXdpb3IgPGJp
Z2Vhc3lAbGludXRyb25peC5kZT4NCj4gICAqLw0KPiAgDQo+ICsjaW5jbHVkZSA8bGludXgvY2xl
YW51cC5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2tlcm5lbC5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4
L2RlbGF5Lmg+DQo+ICAjaW5jbHVkZSA8bGludXgvcHJvcGVydHkuaD4NCj4gQEAgLTUwODEsNiAr
NTA4Miw4IEBAIGludCBkd2MzX2dhZGdldF9zdXNwZW5kKHN0cnVjdCBkd2MzICpkd2MpDQo+ICAN
Cj4gIGludCBkd2MzX2dhZGdldF9yZXN1bWUoc3RydWN0IGR3YzMgKmR3YykNCg0KU2hvdWxkIGR3
YzNfZ2FkZ2V0X3N1c3BlbmQoKSB0YWtlIGNvbm5lY3RfbXV0ZXggdG9vPw0KDQo+ICB7DQo+ICsJ
Z3VhcmQobXV0ZXgpKCZkd2MtPmNvbm5lY3RfbXV0ZXgpOw0KPiArDQoNCkNhbiB3ZSB1c2UgbXV0
ZXhfbG9jaygpL211dGV4X3VubG9jaygpIGhlcmUgdG8gbWF0Y2ggdGhlIHJlc3Qgb2YgdGhlDQpm
aWxlPyBBZGRpbmcgPGxpbnV4L2NsZWFudXAuaD4gYW5kIGNvbnZlcnRpbmcgdG8gZ3VhcmQoKSBz
aG91bGQgYmUgYQ0Kc2VwYXJhdGUgcGF0Y2ggY292ZXJpbmcgYWxsIHRoZSBvdGhlciBwbGFjZXMg
aW4gdGhlIGZpbGUuDQoNClRoYW5rcywNClRoaW5o
