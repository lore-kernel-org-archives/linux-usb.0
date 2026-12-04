Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796353987;
	b=cUYq7KZzdmet+vK8m9ikq8zxrIeC59s6FdtudIRrLhh6cRB+iptUMQAVtkM9gsowqPO5
	 Y5le/5UjZUSAf0Qr851eWMmkzCQSKL4mJzecet6LVIQyB/Fm+g5o0oEfD8IH4NK86Y9vm
	 aYUluCjRV5QprIHvzNrNxew/PZo7bFlNO1bmIv/aNnK/w4mPKys4M1mrf7EcnD9Q37WaN
	 UaaXKWPc/JJ/Q0oPmbE8pAc9cKA+m5MVXIqYTO0ncxsgYqu8BTEzZBOyefmtiGAI1EMKa
	 Xp5kdVdCKLv9XToh2FmRVeLhVRH++7zcykDiGRIMMOgHjbKeC2jKblvzsniVlqKYGkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353987;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H/CqdrOQxiyQqkKeUm7q02Tqx+AGSXMkbjT/FzrJm/c=;
	b=IX/pq1ClednLIXpP3b86geVa+UniMTEzjCjJH0TEEDWd7CMaiHhyczEfykGNxCriOgUe
	 i/MkZIOu4Wml1dsLl4v5ymzzGb86wwdzgnmccREnWf6cqECezgNRjZbnLuZvrOEP0vZNN
	 J5jmanvVDd/O/k4SoQfMNZgH8K/v06Y4N2mwXc5kdcp17yLVbbT0nHXO03vMIcAyZAoKr
	 6c3xYoaTEoGOHDByHlo/UrLLnVzLHwZmWVPq4buZFbyuayXEnRd7a6N0HVDsRKyAsXc4C
	 tH7k3D+BJLaMoEYuv0x1+h74I4J9VAIBZBHCWnbK4bbJt/w+v8dDZMyonlR9S7H/8gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kDv97A4Z;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=E2Tj0CAv;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=KKmGS6ki;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317E4606A330;
	Fri,  4 Dec 2026 03:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kDv97A4Z;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=E2Tj0CAv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=KKmGS6ki
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kkYN907106;
	Thu, 3 Dec 2026 19:12:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=H/CqdrOQxiyQqkKeUm7q02Tqx+AGSXMkbjT/FzrJm/c=; b=
	kDv97A4ZGR6foqZQ3Hk5h/7IzFUHKeuPrkrEiuONIJwdHcjhGFscakpRY26e36JH
	qqs8lEU2ZhXux+cKDrPYww5hi0yeP7A6ZdiDQwCXIFUwN9QD/BUpRT5YP5No2tPm
	qou5zqrlJvMBvHB/5MdenhfX2JUyK1x/pTNWcN5qpdnBaMWbW/d4n598TQ4maxgE
	6FeUxdtxAtPfNaQJirOdXWVgNa28dHnoyzZQUVDVAOhk5mJOuIbhSLMcvxBB+W4E
	BWjsgjVViiX8jb3XAvRnBQ96ulHgmfOC69zUHTiNlt516HYkwqIMrtiQIr9M222E
	fRIDgHoJ/3SQ+bkvlhjrnA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbg3pq6fb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 19:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796353965; bh=H/CqdrOQxiyQqkKeUm7q02Tqx+AGSXMkbjT/FzrJm/c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=E2Tj0CAvAcrauOmgL3+akx0k1lbh3GTk3EoX/8Xh8tJNmsjX1ZSszFNipW/7+tL5p
	 p9YJ7PrbyfgX/UPNrUbCzvVAbhP0F7ds6oAXi2KusQ0LBm46yF3yqEdn8lE+E9odpx
	 N4OnxpH6XMCjUGoPmlRnNcdrLXzHLNpQcZgViF+5ut3WNZY7TxzznnwpSRxHmVhg3x
	 KSEXNRlULutHu/ISwJepS8eeXNfDRZNKvYuvKjI2BAx88znRkGh5U+wYoSHXiaoYXl
	 j9mDK5b+Lx2ht49aYMlHLHji8j9/8ZtspxDtb2Jle2P0JVKeVhe4X+rXDwUUOOQoq0
	 IJNoyaH22j4FA==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id CE8AE4019C;
	Fri,  4 Dec 2026 03:12:44 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 169CFA00A9;
	Fri,  4 Dec 2026 03:12:44 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=KKmGS6ki;
	dkim-atps=neutral
Received: from SJ0PR08CU001.outbound.protection.outlook.com (mail-sj0pr08cu00103.outbound.protection.outlook.com [40.93.1.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id DCC46220156;
	Fri,  4 Dec 2026 03:12:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uXw9ksFLZgDpQDtql4j9fqts9vao0MGMf5ESQtXEFANvraRu47ZlgJ7oXRaPQ7V+heYMvlRBSXq92vSIwJ1U3YA/N1j8ILLqZRdPwTDEbt4tVQL8+K3jHO8ZdBuUT8aJmRWOIuVZ/vNc6HSHs6KdTvd6evt+lid78s3f3ID3o5WHRZ9z0wHnnvkmrv4PYFl98X7KR32vRommY7UTbVfpe4C9KwBA7ZpHg0V5pBRr+5dxfPB9WxHHCuk97IUpARdUmxUmeXUxSgeOKPYRtVJmNUM7bo/oYVMrfqTw/Akm9j9hqYzJSN8dydmFWQZszSbg/hG9BZO0hB1h+P1nQ+xebQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H/CqdrOQxiyQqkKeUm7q02Tqx+AGSXMkbjT/FzrJm/c=;
 b=yC0A4kZsB51oYF8P9oQCQjvxh6EJxZVVdeUGXbZ4jYcfSVYkdmPzGv6PaUxAqC0d0zKIBp0JdKAbH+On6U9ugWlEFyJ69klap1CrAM2rV1sM5EsShwDfa1SE+gtlWIyW/hPAiQaQJ0MPPeW3Yg3yhf0DWx5sLKE4musyxOTwOv3GAW8shLtnpWJF/BiSff9/ERc/EJ3PznyzmZ129hK1gwRAbQ8ltXjS9HqcOOFvxaPiEwmJHxqQUABo5PvTwC0gzDlVs5e6nGL1ehkI+nZ9TWSd2Mi3szIievRl9EMsM9b/AoK9MyXNpk+GR6B15Rbrz6mJofF3I8JRfQUjFJ/ZFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H/CqdrOQxiyQqkKeUm7q02Tqx+AGSXMkbjT/FzrJm/c=;
 b=KKmGS6kikXLrNqusi5OGBzfoBLgQnXYOXDEZcDU2AhVB7BH0li5jc7sTyWPm/9zM1azzGyrICX1DkSkIuW6hdRSRm+NXM5UGv1iscMQ40zvcBAWs8oG1TNM6rQR87c4kxANSr8AavHTwoaY8hmipNZ0jz06ZoMXUq7Std6Wp1Ck=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS0PR12MB7582.namprd12.prod.outlook.com (2603:10b6:8:13c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 03:12:35 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:12:35 +0000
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
 AQHdcPT3jDI2RZxA1kqryJC1NkKLu7cppHuAgAB0FICAEohVAIABrWAAgAxvfYCAAJaSgIABBF6A
Date: Fri, 4 Dec 2026 03:12:35 +0000
Message-ID: <axIqBQ5A2xrEd4XD@vbox>
References: <20261110092157.2989350-1-peter.chen@oss.qualcomm.com>
 <avUMs981FKk7Kr3a@vbox> <avV0Y5dLG0HOD1ny@hu-petche-lv.qualcomm.com>
 <awT8VH-ZccQXmw-G@vbox> <awZoaJ6Wlfuxvuit@hu-petche-lv.qualcomm.com>
 <axDSf7Fdaht9Qd9D@vbox> <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
In-Reply-To: <axFVN1Hexh9T9WmH@hu-petche-lv.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS0PR12MB7582:EE_
x-ms-office365-filtering-correlation-id: e37a4ba7-6ed7-4797-9dc9-08df51b47191
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|6133799003|22082099003|18002099003|56012099006|261022105027099003|10067099003|11063799006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 Fi5Hrb6iByaVUq/VbFHECCZ/QSAZrVcpAFN6vGY6SWTbqgttYBYlpdmhjtfLngmg2cD97i/u90a5MnrNUS6+ddPIKKL6xLhgB/LN1UbDtyfG8/gJuw83ga2kWK1TeTC06RiWq7IHAmbS9V9vSG3fN3NbAWEAVEjxsmDoKVrSSzVL1e4Plm38+IAdCaukr0brw4pAnu2qwTf3Ej5+JfLP4qIJVPMTW+8G+UYI0NS5md+UOzvQgH4vQajW8sHJZ4RJAxF6UTxnFpNXly8S+JeZ+ZEvcUPjK7HsKKJHxjC8MyFDyGnBsEs+aZrybYOb1LPWDyUVru/paKdIKh6YEsLijRh8y4ZHtWGjI5FF2mNE/QdNEO3EC70LoBXIkVqvbluYu7RjO4HWAvHF5R/gA0PAHy+6EopenjAhPPwDYPWuKBacHgqLc252MJnXNSt+YzUKUvdnL/AvxF1SyJtYvKi/7RaKRvWTquemvIShQhnKEVCfEmL1ks28kFFfpU+ePPd//GgRGSgM5rEShGPVyZ7nAw7ZX0fomT2s7JyMvJAZUtwZAZuFqAHo8L2ojbP2//iA/bLirZyMM5jbd4l3nHivLKV+GAODKGZXlOBgPxvP875SK76IMf2oyncIjE8rjRbaNGTLSMpYEVoeymWCkl1YyrGjTge5hRimPXoBn6/GxsdkvGOK22FA5vm3Nj/KbB+uK/nkimAMmzNqyFOdD3t2UWAkI8fRQF2JHea6wwASJLA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(261022105027099003)(10067099003)(11063799006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VGlJY3VzUnRhZmw5WUptTmpDTVFqSElFbWlIRTBmcW9iZmtVZm9tMnAyUnZz?=
 =?utf-8?B?MUtuWUk2TmJOcHk1MEczWGIwZmgyaGFIQkd1T09jc3VMOUFKMG9WdHN4K1lY?=
 =?utf-8?B?Tk5ZaTAzc2tXM3YyUHBSMGFuR3hKQ3lqVVZEd2JsS1p0MG4xeVRsa1ZBNHJn?=
 =?utf-8?B?VjF6dmVCQ3NyemIyVDJGM2UxTGxXWmdubUZrRExiS2VINXBuQ0NWLy9acW1K?=
 =?utf-8?B?Sk9qbWVEZlpBZFh0WllIQlV1anRZNnp4d2p5QnQvN0E2dVJxSzYycGpENE1i?=
 =?utf-8?B?R29Ra1VUcXRJbGlDWnBuM3hvSXJBdGJvYkZOREZJUjFuWkFrN0pkS2Y2TE0w?=
 =?utf-8?B?L0F3VmhMM253SWY5d2hNcTJXOTdmVlE1MzFaVHQrNXg0WVJXSDgrVncycGND?=
 =?utf-8?B?clk0MDVXLzBjR09ZbDVKYlNtQ0kvdFZzRGhONzlCeVQ1bFR3Sksvd2t6OFo2?=
 =?utf-8?B?MkRWdXpHc2ErNWNjQkZoTENEbnJCVEZHYlRxVzBMWlN4N1l1QmZDVVYrWHEw?=
 =?utf-8?B?VEJrdE9sNUhieFVyOEZyT3U4TVNJTXU1T1RBTk9nRWdvblhHN2FyTEs1ZTVw?=
 =?utf-8?B?eXN6b0I0bGFlWTFGMng5eGNQVzJETVlNSkFkaHhBRmhnNEFjeVM1a241eHhQ?=
 =?utf-8?B?MUhScHQvdTNncnVkT1NpblZPVGVHTklwZFpYTytlSTd2cTFBYnYwblV3OEhZ?=
 =?utf-8?B?U1ZwOXdXYzRneGRocTcySytXVTZ6MTBsc015WXdWYm40bnVLMENqbG1VaHMx?=
 =?utf-8?B?OEZkd2JydVdIOUl4R2YrN1BJd2U4NVg5Snd0WkxWVnc2NWQ2dnFBbGdkWCtr?=
 =?utf-8?B?YmFiNWU3bmc4aUZ3VkdFdERVZC9mZ095ZDZRditKRXJlclE0T2c5YnV5SVdI?=
 =?utf-8?B?aUFSdFU3ZkZLL3JyZkU4NDhKMnNDZFpuWTRudlVJOFV4MFN2dmxseG1Jd0lk?=
 =?utf-8?B?ZkU2bUJIUC81eHVJRThuRjBIejdubk44SnlTUkJGWko2T2FUNHRNcnM3VUt5?=
 =?utf-8?B?ZkNCVjd4Rm9CeTUwNjVxUVRIR0dyYlVIcTBmRFFwanVhSS82YzJKWVRaTlNn?=
 =?utf-8?B?WkxrV2t4RnlTMEZOcGdDb2QwVVZtdEI0UEF4cDlHSHdScE8wK1lwZU5EbnN6?=
 =?utf-8?B?elhGMnJmejVZdVpGb3pBb24yVlBXamNqaXFwYkRJQUluRzUyT0dJZ2wvTXFq?=
 =?utf-8?B?eWRCMGpmWFQ4eW8zMnJad3ZxZGZucENTdm01VnZyY2xUUlJrUVowT25WZ3hM?=
 =?utf-8?B?enBpV0Zod2t0OUlCd2xSeERRbkkyRlJWQVVpaXRRazdoS3lieE42UjNEQko3?=
 =?utf-8?B?T2Rnb3BHbk5zYzlnMkhHV3Z5OG9EMzVIY1B5ek5OTXFqZmMzVkkxcVNGeUpo?=
 =?utf-8?B?M2pRQkFKcmFuRTM4dERpNlc5Mlk0ZlRKUEx1cmFiRlVrTFljVUJXSnVNYVdq?=
 =?utf-8?B?NU5Gdzl4RitPNG1SbUlIRUhUWFhlbVQ2WFozRkRUK08yeUZRQXZ0bDRCRTR3?=
 =?utf-8?B?bEpLWmgzZlZjT3dVY3NBRkE3OG5Kc3hXTlBRQlg4Yi9LVWowUmFuUk80Qnhl?=
 =?utf-8?B?VHpqWE5ydmt0bEIyekNxa0I5dE54VHZWMS9CWnF4QmUvK3g2ZTlCSjJnelJl?=
 =?utf-8?B?MHhaTmEwNU42SXc5Q0Qxc09YVkNEWk9SU2tLcHloZTQwUjRLY3dCMXlDZzlU?=
 =?utf-8?B?ZzR1ZXlhN2ZNd25iV0k1OXdqaExPc0FmdHpDQVI2TzdPQWVoVmFGa0wyeEpI?=
 =?utf-8?B?UWQ3RElYaEtqUGpPVXdyTTRZNXpqZjBHU0NUdHhYRUx6MlIzRmhtb3ZhUkwy?=
 =?utf-8?B?cWpvcVpjVmozUTNQKzg3N2pRQTFTdGlpNmduSWcvS1l5eHduTCtaWHBsQmVl?=
 =?utf-8?B?U0JmenV1OWtNemhNRFRMbTNtOVlxZDFxRVliR1RyUjR0WldVK0w3MTZFMlRD?=
 =?utf-8?B?R2FkTkpkdjJoaXNNSnJSWm5KNVRiK0tmUUZlU1NsaGhaRVRyM29mdktOdG9Y?=
 =?utf-8?B?OXppY25jcVVrUHU2V0k1aDdxNVZHVDB2cjlVRjFZOWNqS3c2RG0xajNSWHJN?=
 =?utf-8?B?VWlDZnN1SzBiSG5vN0xaSjhBMEVISmVaZnh0ZlMraXBhMXl6UnErMDZQZjhr?=
 =?utf-8?B?RWtaWWZsR1VRUmU5bmE0N1RKRDVPWFphbTExWWc5WVZUMmc4T2VuOEk2dVlN?=
 =?utf-8?B?ODlyeVZwNU1UY3gwamlJVEF5VXZZMTRSL3o4MnZpTzl0VW9WTHh2dWlYTUU5?=
 =?utf-8?B?SHNmWktVdGpQVVZGdjhwaS9EZWpIUnNXZmVSbWhQYU9yZW9vSG5wSGgvR2E5?=
 =?utf-8?B?QjBzbGNRcW90RHZRK1AwNGJvblNtcFoxN2Y2ZG1PeG1qYnJNUWI4QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <76C0E4326585D647978B721F8166162F@namprd12.prod.outlook.com>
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
	bmoG5+8mnuNhAizzhlb/F1NWG6uInlkY7U84HeLKiEOPMCMhFm1Y5ihy6MOvlFoE5w7fW3PL1ETUBM0w6nhHQBies9OS0FdBdyglbv0ACddYCA0hYXZ9HSiPd5WrFJClZXra2yrV8gIdJtFWBNulrj+Z+/wl2fPml9FnXtkjFJ3BaJeTVzRKKHNgwUVvXsGbsJcaOd5cWHsSKK8AxO8KTL3JrY+WABYUCOOB3l2ZaXQGTsjZN4Ztw7S2aFtQIGqMTnPz8HXcfpVBTK9b1cOuys9ANjnWVWKRgaUn3i93R0HtOiEwQg2YaAnaHkMtqSBehDirscTucKoAWn6mVizQIg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	bIJXwjxdIxdGUv/EQVXiYtA+DAB1GlhPX4H/nzgRYSI+VkCpi/we6f6sQS+mATn6lCRTJt7CVOAbj2vLQvt30cbm8ki/PQx5EL5/GETMzlpPuInRW8KiELajdqnIDrW5mLTaTidCTbKWlbY4C28A6wyQ9k/kkGydGcSdMjFEXBgtNyNwVLOj1gsEc5dXLfFUayYQOiE0mQD+ZHBCYhL5D3c0AoufRl/WVjWVCRrjpFNaDyvOdkkKxIPhO+UxJL+Xjpqfcm+ZYalLM/ytL2yBkzpQwGn9acuhT+nWXQ1HcwCMkrzKtGE2mJ35mmpS2TVZfgJlxb0zEp+TqyMpFdKFD1Xl2Obdq5+bu5fuEF+P/Ah04GnuDu7oOngDTlmPVtx+68NjmNc4f66lDNHANIrX53To6cGMoYs5Jy/VrN18Odr7my/I5zbUsNsG2NVfrAOuFLTwWZi3TZ73pLa0u3julvScglmfuAM7HURMQE9DF9yetyr01QIKj8yJVWLUOLmCy5JYBdr1vmeMaos1YYUggxtLpBFfonGmyTxcu3eIej1l7NUzoPSZ/eI8m5Mo3YJJLTzBNI1SMn0joCxefRF7xleapytGo8kO6tmYMMmz0GWDo9TOTe6+vVqQqjUO0QkqZHix6JgeE9W/sx/jpxpKCQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e37a4ba7-6ed7-4797-9dc9-08df51b47191
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:12:35.0826
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h5sTG8Edt861IBUDgEz/VYlcmst5Ca0LPwVTeNZZ9f/Hu1fTjwe8LvHTVPfYE3C5KRr/iwRe5XgpJnqx/RsLVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7582
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxMiBTYWx0ZWRfX4x5M0GpA6AZX
 erYxRS7ai25mw2EvKnLJEAV9EYBNf2p3/xBZWKsnyG8I8aSixT7g9xPbcVqbKEWH2frPiNTUXVD
 XMaERovyn6TUG5GxFiowrhGfDhSBBoQPM+1Mhluu6gkCz94PjpZFXDQpjwPdJU2oz3TNiddYl7Y
 fzNjv6/XMwksS16SrzQCTaXxTQSJjWytflwiZ11V5jaeyOlzkBnTj7AFuo4GMf5JG/uA9ej7R/8
 QxQZTY9w+7Ld7/QlwPdzP7HjyIobH6QRlEH3nz5kLqdeou4KaSdZURvmcJvCnBr1+kEe7RsjRyU
 5jcbmidGATOAdgyK1vNr4d3LMxheIzPx4EBsd7E6DpQHFHaSIEyOeOU6J2IXFbW72UcKqbrkAR1
 hf0ebQIBU3TS014TFCpdqSijiLRczE70rOXu7hdiiGN1ekoPLJwcXx+bQtKQqJkOFtoiX36StIl
 uH171T4swHELCSc4nvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxMiBTYWx0ZWRfX6XzcODwNVV6l
 nOB6eMVs/Zs/BdUFnZ74rFNBieNCo1v38wCM8CZJABfCJSQSi/O7RaTLn57cJvNFnlsAx7j2G7w
 z5SEOZKccVTmEjqXJB/fCYrv9CN0tX8=
X-Proofpoint-GUID: S47bsEWfrojMv0UNdhCci3pU41JqWzD4
X-Authority-Analysis: v=2.4 cv=VbBir1p9 c=1 sm=1 tr=0 ts=6b122faf cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=8uvdMrQI-aC8_FJmSmYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: S47bsEWfrojMv0UNdhCci3pU41JqWzD4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 priorityscore=1501
 adultscore=0 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612010000 definitions=main-2612040012

T24gVGh1LCBEZWMgMDMsIDIwMjYsIFBldGVyIENoZW4gd3JvdGU6DQo+IE9uIDI2LTEyLTAzIDAy
OjQxOjQ3LCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4gT24gVHVlLCBOb3YgMjQsIDIwMjYsIFBl
dGVyIENoZW4gd3JvdGU6DQo+ID4gPiBPbiAyNi0xMS0yNCAwMzoxMToxNywgVGhpbmggTmd1eWVu
IHdyb3RlOg0KPiA+ID4gPiBPbiBUaHUsIE5vdiAxMiwgMjAyNiwgUGV0ZXIgQ2hlbiB3cm90ZToN
Cj4gPiA+ID4gPiBXaGVuIHRhbGtpbmcgYWJvdXQgd2hvbGUgc3lzdGVtIHdha2V1cCBjaGFpbiBm
b3IgVVNCOg0KPiA+ID4gPiA+IGR3YzMgLT4geGhjaS1wbGF0IC0+IHJvb3RodWIgLT4gZG93bnN0
cmVhbSBkZXZpY2UNCj4gPiA+ID4gPiBpdCB1c3VhbGx5IGRlcGVuZHMgb24gdXNlciBwcm9ncmFt
IChwZXIgdXNlciBvcHRpb24pLCBidXQgbm90IGJpbmQgdG8NCj4gPiA+ID4gPiBrZXJuZWwgZHJp
dmVyLCBjb25zaWRlcmluZyBzb21lIHNpdHVhdGlvbnMgdGhhdCBVU0IgZGV2aWNlIGFyZSBkaXNj
b25uZWN0ZWQNCj4gPiA+ID4gPiBhbmQgcmUtY29ubmVjdGVkLCBpdHMgd2FrZXVwIG9wdGlvbiBt
YXkgbmVlZCB0byByZS1zZXQsIGFuZCBvbmUgdHlwaWNhbA0KPiA+ID4gPiA+IHNvbHV0aW9uIGlz
IGVuYWJsZSB3YWtldXAgb3B0aW9ucyBiZWZvcmUgc3lzdGVtIHN1c3BlbmQuDQo+ID4gPiA+IA0K
PiA+ID4gPiBJIHNlZS4gTG9va3MgbGlrZSBkd2MtPnN5c193YWtldXAgaXMgYWxyZWFkeSBmYWxz
ZSBzaW5jZQ0KPiA+ID4gPiBkZXZpY2VfaW5pdF93YWtldXAoKSBpcyBjYWxsZWQgYWZ0ZXIgZHdj
M19jb3JlX3Byb2JlKCkuIENhbiB3ZSBmaXggdGhhdA0KPiA+ID4gPiBzZXBhcmF0ZWx5IHNvIHho
Y2kgZm9sbG93cyBwb3dlci93YWtldXAgYXQgc3VzcGVuZD8NCj4gPiA+ID4gDQo+ID4gPiANCj4g
PiA+IFN1cmUsIGJ1dCBmaXJzdCwgd2UgbmVlZCB0byBhbGlnbiB3aGF0IGJlaGF2aW91cnMgd2Ug
d2FudDoNCj4gPiA+IDEuIFdobyBkZWNpZGVzIGR3YzMgY29yZSBoYXMgd2FrZXVwIGNhcGFiaWxp
dGllcz8NCj4gPiA+IGR3YzMgY29yZSBvciBnbHVlIGxheWVyIGRyaXZlcj8NCj4gPiANCj4gPiBH
bHVlIGRyaXZlciBzaW5jZSBpdCBkZXBlbmRzIG9uIHRoZSBwbGF0Zm9ybS4NCj4gPiANCj4gPiA+
IDIuIEhvdyB0byBkZWNpZGUgZHdjMyBjb3JlIGhhcyB3YWtldXAgY2FwYWJpbGl0aWVzPw0KPiA+
ID4gSGFzIHdha2V1cCBjYXBhYmlsaXRpZXMgYnkgZGVmYXVsdCAoeGhjaS9jYWRlbmNlL2NoaXBp
ZGVhKSBvciBkZXBlbmRzIG9uDQo+ID4gPiBEVC9BQ1BJIGZpcm13YXJlIHNldHRpbmcgbGlrZSAi
d2FrZXVwLXNvdXJjZSIgcHJvcGVydHk/DQo+ID4gDQo+ID4gSXQgc2hvdWxkIGJlIHVwIHRvIHRo
ZSBnbHVlIGRyaXZlci4NCj4gPiANCj4gPiA+IDMuIERlZmF1bHQgb24gb3Igb2ZmIGZvciB3YWtl
dXAgb3B0aW9uICh2YWx1ZSBmb3IgcG93ZXIvd2FrZXVwKQ0KPiA+IA0KPiA+IEl0IHNob3VsZCBi
ZSB1cCB0byBlYWNoIHBsYXRmb3JtLiBGb3IgcWNvbSwgaXQncyB1cCB0byB5b3UgYW5kIEJqb3Ju
Lg0KPiA+IA0KPiA+ID4gNC4geGhjaS1wbGF0IGhhcyB3YWtldXAgY2FwYWJpbGl0aWVzIGJ5IGRl
ZmF1bHQsIHdlIG9ubHkgbmVlZCB0bw0KPiA+ID4gc2V0IGl0cyB3YWtldXAgb3B0aW9uIGFzIGRl
ZmF1bHQgb24gaWYgZHdjMyBjb3JlIGRvZXMgdGhlIHNhbWUgdGhpbmcNCj4gPiA+IGZvciBxdWVz
dGlvbiAzLg0KPiA+ID4gDQo+ID4gDQo+ID4gVGhlIHhoY2kgc2hvdWxkIGZvbGxvdyBjb250cm9s
bGVyJ3MgcG93ZXIvd2FrZXVwIHNldHRpbmcgYXQgc3VzcGVuZC4gV2UNCj4gPiBjYW4gZG8gYSBj
aGVjayBiZWZvcmUgc3VzcGVuZCBpbiBwbV9wcmVwYXJlKCksIHBlcmhhcHMgc29tZXRoaW5nIGxp
a2UNCj4gPiB0aGlzIChub3QgdGVzdGVkKToNCj4gPiANCj4gPiBpbnQgZHdjM19wbV9wcmVwYXJl
KHN0cnVjdCBkd2MzICpkd2MpDQo+ID4gew0KPiA+IAkuLi4NCj4gPiAJaWYgKGR3Yy0+eGhjaSkN
Cj4gPiAJCWRldmljZV9zZXRfd2FrZXVwX2VuYWJsZSgmZHdjLT54aGNpLT5kZXYsDQo+ID4gCQkJ
CWRldmljZV9tYXlfd2FrZXVwKGR3Yy0+c3lzZGV2KSk7DQo+ID4gCS4uLg0KPiA+IH0NCj4gDQo+
IEdvb2Qgc3VnZ2VzdGlvbiwgYW5kIEkgdGVzdGVkIGl0IHdvcmtzLg0KDQpUaGFua3MgZm9yIHRl
c3RpbmcuDQoNCj4gDQo+IElmIGJvdGggd2FrZXVwIGNhcGFiaWxpdHkgYW5kIHdha2V1cCBvcHRp
b24gYXJlIGRlY2lkZWQgYnkgZ2x1ZSBsYXllciwNCj4gdGhlcmUgaXMgbm8gcmVhc29uIGR3Yy0+
c3lzX3dha2V1cCBleGlzdGVkIGZvciBkd2MzIGNvcmUsIGFuZCB0aGVyZSBpcw0KPiBubyBnbHVl
IGxheWVyIHVzZXIgZm9yIHRoYXQuIEJ1dCB0aGVyZSBhcmUgYmVoYXZpb3VyIGNoYW5nZXMsIEkg
YW0gbm90DQo+IHN1cmUgaWYgdGhlcmUgaXMgYSByZWdyZXNzaW9uLg0KDQpXZSBzaG91bGQga2Vl
cCBzeXNfd2FrZXVwLiBJdCB0cmFja3MgdGhlIHBsYXRmb3JtIGRlZmF1bHQgc2V0dGluZyBhdA0K
cHJvYmUsIHdoaWNoIHRoZSBnYWRnZXQgc3RhcnQvc3RvcCBuZWVkcy4gVGhlIHBtX3ByZXBhcmUo
KSBjaGFuZ2Ugb25seQ0KYWZmZWN0cyB4aGNpIGluIGhvc3QgbW9kZS4NCg0KPiANCj4gLSBBdCBo
b3N0IG1vZGU6IGFueXRoaW5nIHRoZSB1c2VyIHdyaXRlcyB0byB4aGNpJ3Mgb3duIHBvd2VyL3dh
a2V1cCBpcw0KPiBvdmVyd3JpdHRlbiBhdCBldmVyeSBwcmVwYXJlLiBCZWZvcmUsIGl0IGNvdWxk
IGJlIHNldCBpbmRlcGVuZGVudGx5IG9mIHRoZSBwYXJlbnQuDQoNClRoYXQncyBpbnRlbmRlZC4g
VGhlIGNvbnRyb2xsZXIncyBwb3dlci93YWtldXAgaXMgdGhlIG9uZSB0aGF0IHdlIHNob3VsZA0K
Y2hlY2suIFRoZSB4aGNpIHBsYXRmb3JtIGRldmljZSBpcyByZWNyZWF0ZWQgb24gcm9sZSBzd2l0
Y2gsIHNvIHRoZQ0KdmFsdWUgd3JpdHRlbiB0byBpdCBkb2Vzbid0IHBlcnNpc3QgYW55d2F5Lg0K
DQo+IA0KPiAtIEF0IGRldmljZSBtb2RlLCBjdXJyZW50IHdha2V1cCBvcHRpb24gZGVwZW5kcyBv
biB3aGV0aGVyIGdhZGdldCBzdGFydC9zdG9wDQo+IG9yIHdpdGhvdXQgYmluZGluZyBnYWRnZXQg
ZHJpdmVyLiBJZiBkZWxldGUgZHdjLT5zeXNfd2FrZXVwLCBpdA0KPiB0b3RhbGx5IGRlcGVuZHMg
b24gZ2x1ZSBsYXllci4gRm9yIGNvbW1pdCBmOWFhNDExMzBhYzYgKCJ1c2I6IGR3YzM6IFByb3Bl
cmx5IHNldA0KPiBzeXN0ZW0gd2FrZXVwIiksIGl0IGRlc2NyaWJlcyBhIGJ1ZyBvZiBlbmFibGlu
ZyB3YWtldXAgd2hlbiBnYWRnZXQgZHJpdmVyDQo+IGlzIG5vdCBib3VuZCwgaXQgc2VlbXMgc29t
ZSBvdGhlciBwbGFjZXMgZW5hYmxlIHdha2V1cCBvcHRpb24sIGFuZCByZWFkIGR3YzMgd2FrZXVw
DQo+IG9wdGlvbiwgZG8gc29tZSBzZXR0aW5ncyBsYXRlci4gU28sIEkgYW0gYWZyYWlkIHRoZXJl
IG1heSBiZSByZWdyZXNzaW9uDQo+IGZvciBwbGF0Zm9ybXMgd2hpY2ggc2V0IHdha2V1cCBvcHRp
b24gZGVmYXVsdCBvbiBhbmQgcmVseSBvbiBkd2MzIGdhZGdldCBkcml2ZXINCj4gZGlzYWJsZSBp
dC4NCg0KSXQncyBub3QgYWZmZWN0ZWQgaWYgd2Uga2VlcCBzeXNfd2FrZXVwLiBGb3IgcWNvbSwg
ZGV2aWNlX2luaXRfd2FrZXVwKCkNCnNob3VsZCBiZSBtb3ZlZCBiZWZvcmUgZHdjM19jb3JlX3By
b2JlKCkgc28gc3lzX3dha2V1cCBtYXRjaGVzIHRoZQ0KZ2x1ZSdzIHNldHRpbmcuDQoNClRoYW5r
cywNClRoaW5o
