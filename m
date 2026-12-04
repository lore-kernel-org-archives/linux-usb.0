Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796412111;
	b=R0pCgBBr7rcifYtsKcm8aDe0ojA2FNoBr1jM2KQUNYnNv1gePrxr6pnhpiqE4cD2pkgB
	 8FQ7r9qeW+qRE5vk5wrSz97A6maydVgHhG2Ulf3JlEB1X+NK682NPEC7/2OY1cxNtPDln
	 4pNxCIm+yU1INcJ3BbFtkF02teqqP1jpa75C/IopckSa5NxVkA3ju+Ide+Tvuc70N1j+j
	 f9x6elRPn1Eholqn2iSnwdMCIPU/WNk4Cjtbcdi7yQOIVuac4iJr0QGqNJjg9u9rAPlts
	 /ERUriD/pSNKmFZGarNz5XP4LqAwlNqGllEx3shDJwO+3hiKn4kLEpV6CPADs+7jeQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412111;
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
	bh=lAJSYo8rzsbJI+bgkeouMESGhfB77WcCyQwoKHOsdBc=;
	b=w5P2kEUevwlGu6DxEX48ae+uu+G25vNWUA6XYZB8I7BS9IaID9VbVvlEoK5A4pKd/wx4
	 iNZbIRLxvgApFgPydYN2NOEjvFn1HjO88YrgZgZe/mtvwRsbWAaZ30fetaC3QN0//p8Qy
	 YcHwpYuKY6m16SxqrtmDqjgS+hf1F5Pza0ND4rHQWyi/WE9pE6X/NiAkCuBP4IR4i7FVI
	 GdG7ltR/77wLKxPDWgNcmiLQXwaoy295CHjA5kl+EBKOz3fwlUcwOxK/VcG82ZB61tY1v
	 JFhL6h6L2NSdcq0iVZA4qyHQMM9iTh+Iv1lruva5K9/07d8JZRzb/mBX6Bo7aQjBDyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IvV5Cjjl;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VRnuwY1U;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Qrw+KBHr;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8335606A322;
	Fri,  4 Dec 2026 19:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8335606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IvV5Cjjl;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=VRnuwY1U;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Qrw+KBHr
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I9QF5126338;
	Fri, 4 Dec 2026 11:21:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=lAJSYo8rzsbJI+bgkeouMESGhfB77WcCyQwoKHOsdBc=; b=
	IvV5CjjlK+nVSRg5CwFYi3ehw5+gFel9s8ezlnRdHo0yNCckUc6BeIkYmENUtd+r
	v5giNbxq6I+FviHBZcJZ8VXaAhyG93IbS/Gs1PtVPjDk+q9UGFHbO6ZGWjrlA27j
	68dYj1Y6sBbfbl1zfSnRTwPkle3zZ+4z+GYSJX4qec3FE4htYauvV8RwIpge4GEw
	hJd2FDCbJAJUC5yvgSMuuGl7YpIjzKtRD3rxQdWpGLbVEZ7LsjeQocY8NDjJxqy8
	JR7S1xDefcJtWeaQRm61a5MTmrJmPiMS1WHXirRpEZTQLNJlUH10AxNSUAXukN0I
	AxR7xzk5uY/SizVo+tJKdw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9kfyd9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796412105; bh=lAJSYo8rzsbJI+bgkeouMESGhfB77WcCyQwoKHOsdBc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=VRnuwY1UwoRwRJB5C45dJNjWw7J+qvw0IBhcimXedfCbKvXf+Ldgq/hG3WdZjQbTX
	 LoT+kh6flPl0rMfnzUxA9kkWmm7taxpOLbtdyMa/z0KYYfq/GvHh2N7HIKrvaNv5FI
	 L8Lqc197bophnNvtVa4sACNKu9VMBBOwkNn2TMma0Im19Q6fcpoBWwOoCL5UJvy3gC
	 lx1A8LJ5Kpwjl2BBNB/4WgI8y2/1Ejnr0e++wb2LUQ0DR2RFGroGxyRiQ4NBPjR+i/
	 MNkzKw5P+chH7npKftYO/hw5EmUyX0A1ibsKlEOMf1t8f3UqBwkq4Q4nTfUPC+35lN
	 zyyt7td1MB1JQ==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 429184019C;
	Fri,  4 Dec 2026 19:21:44 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id B1C17A00B4;
	Fri,  4 Dec 2026 19:21:43 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Qrw+KBHr;
	dkim-atps=neutral
Received: from SN1PR07CU001.outbound.protection.outlook.com (mail-sn1pr07cu00106.outbound.protection.outlook.com [40.93.14.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id E2E70406D1;
	Fri,  4 Dec 2026 19:21:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SMTFEgdo7jxa0tfqJ9qUwIyWP23ZsqKBRh+pFQ0q+1dM2O2W2hh9jzICp2vuIh/io/2a/s70faHI4dlBMJTWe+ND5a2OjJ/FksG++mKLNzfalRE3RU9dAyC7TcYsfHOD0ZbKvtLgSN3z55RT+TrUnuGtGloUw1fkGm43QBK8lx27HaFun6ShhBunYORc9cy6v2QHM5uB/c2sR4ZfMzn/OIDDiuZtVZ3TksD6Y4RJKIMWUSbDMIbRUJhky/ImnWEyD2wYsvvv2MwZmYI6KhwZhg3SXYFKH+mKFrYB0d2rvZcUT1nsJcJRM5LEOkQWCAelhC9N51TNdHT75JjbzWd1/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lAJSYo8rzsbJI+bgkeouMESGhfB77WcCyQwoKHOsdBc=;
 b=KtWpgX/S78CggNLugsnvzRhs6HVKmCbyumikC3UPTWK7nbET5+dhtoorwtX4X7hqxw37OlOWsD9+D1IAHlLXvAlIcoeT+B+guLn1DJeWdkL1ZJ3IMrktjPZUqBkuxOsmZNAnkESXLCQi3mtw8HLy/wSazF4IwOfgGuXNxzz1XI/JuAoJqHKgwjcg1ckEamH0hktEm6+X0a0HsFWp7+ZkIEBQY0buNakWwdrT3UIDjuzpa1NG5nGvHGXygHla3GDfNIV8oTe4GtKICOu6jvUaZNqdIh0P0y6nbm+8dIp5Avk5GOzs3Xt4kP+dcs39qalhALPlsSKEqIMSWYTDkhfx/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lAJSYo8rzsbJI+bgkeouMESGhfB77WcCyQwoKHOsdBc=;
 b=Qrw+KBHrqU/JAUElOCX7GavyaVxXwqoHhWZ/GGHFq0MFxIHpv3OLItUbB7eIXrM/vgVUJszHCEGMFio/bSzw05b/+rQpmXA/lGpmxoyFbakixt09WuGTQ+lGWNOAlhvpXs+nBD22Nhia3V4uaEwfa2JNgYX1FfLc+OLtnjfTUgU=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SA1PR12MB6895.namprd12.prod.outlook.com (2603:10b6:806:24e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:21:31 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:21:31 +0000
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
Subject: Re: [PATCH v2 2/3] usb: dwc2: drd: Sync the generic PHY mode with
 role requests
Thread-Topic: [PATCH v2 2/3] usb: dwc2: drd: Sync the generic PHY mode with
 role requests
Thread-Index: AQHdcaQ94eJMwyxPrUKclb3Kw+qHi7dNZdGA
Date: Fri, 4 Dec 2026 19:21:31 +0000
Message-ID: <axMSY4jc_2T1xnJb@vbox>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-3-inochiama@gmail.com>
In-Reply-To: <20261111055628.183891-3-inochiama@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SA1PR12MB6895:EE_
x-ms-office365-filtering-correlation-id: 4b9e50ca-66ee-4505-a6c5-08df523bcd5d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 boc15L9hJkp6C2TFwRCTQSMmalojs0abLuD4zN5kyWobrOlsawmuFIkaDqornWVu5GwUOoHjEfs+mhU8RE7r7pFFpG8KvcVqO9p2AgeGZvhicq/3kRbm6JarYXaAlZj6RKa+LbjYh/KyzyLCc3V1a7HxOmx8I4qH550tpu7y+g0qRpryUXBY3CwXxwsUDcQzT5HJcl6aAPBmPnM+dR0/RaohKj/c/rT8u8hFEFWIhkg372tpDkUWhPpPgtCrPi5hAb5GJhCyfTFxNRObx+3bezyOXzuXbCDOx6Y182JQZmb1+i221iYrEp+WR525wnBHdV7U9r26gMUsTVqmwBUAhfA31cjpGXfuKrdLGd8IK6USAbF06Xv20o04iGSsbXWb3T8sgdbggE0FOSY0QZZsuTGSvBUt4BpLjAp2tyd8K34mIivKNXEPwAts2veLgRarhrj/0aU3G+RScpV951CAyWv8zIBcNN39YftNa6w7DIk3wCgUdsr+M9Apc9RUTkrPVE7XiGoQZACc+yTMyUw2gzl0IeSCqjrFeQcrbDcQMmLc6PSwPH74LnzOpKk0t19EAGMrRfdxVz3Et24DF3S+wWwBjvE89npCwekizvoN6qB3CxvqLw0yl3lRNYq77pGbhKDL2IWxuSQvU1bPjds0pO+LRpsqRPD1LnCxc9PVIRE4ua58ry0Ji3mL+RLPg9ZQMG2QnPFv19okmVvHjcethUWoUCUZKhYAtxPs242vxj4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dDVhay9qUlVkR2Q3NUhJK25KTU1uUGNiOTZTa3JhSDYvazl1aHJtdjNxNmc3?=
 =?utf-8?B?cVpBTjRYR3dYdVArdy9CZ3h5d2c4RktxWDBCQWEya0p2M2VKM21RYkxINmk3?=
 =?utf-8?B?bkJJa1l5eHVhcS8xRnNMTlpvd0ppL2dLNS9qRE5HWUE3QjZ0NVBTYjRPZWEr?=
 =?utf-8?B?VnhwK2VkZGVFL0tLSFBmYnVQY2M0dTVLckw4bVpucWpYMzU4bVc0MG9DOG44?=
 =?utf-8?B?bGhVYWdxeVhTWG5YeFpqa05qWkw2bHNDcHR4OHJCNU9oY3NPUzdhUG1aZXBk?=
 =?utf-8?B?MmhUajZvMXkwZjV0TWtKcWEyUW1sWVFzN3BHZTdOWGF0a1ZZWmhiNHRzbi91?=
 =?utf-8?B?Ylhvb2JxVmlxaTBDbXJEbkMzdUNCVGxkcStmZWZjZWhlZWt4VGJrRlByQjNH?=
 =?utf-8?B?QkFka3RYTVFvV25nZ0hVUlBUU1hNdm53Y1dvUm1Yek5WT3ZVMFZUV1B1NCtW?=
 =?utf-8?B?VzJJMEhRRHpjRXNvSDBXbjQvaVpzWnJsVDBCV3EzNUNIK2YzZTBid3ZVVis5?=
 =?utf-8?B?UjVidjVBRHFXNWRwUTNjMDZWY2VTQ3Q2MVl4ZkxvM0pBZXYxV3NSOUUxZGo5?=
 =?utf-8?B?bHFnanBDeFRkb01KdHpNanl1bGJjdTBDVHBUYmVUbVBNUlVXcSt2ZGdOV2JK?=
 =?utf-8?B?SFRKQ25iQVRaRkVCNEhXYkxRckp4ZmZUT0hMc3FiKzVFWTFEQzI2ZUNxY0hV?=
 =?utf-8?B?VkR6SlhnRlFCT2RXTW0xckdkZG51anAxdVNVd21keEw2TFFCT1RCS1lBaWdo?=
 =?utf-8?B?dXh1cld5dnhzRjRJN1I2Uit1SlRJZGJabDFNWkNkME9qcW1WbVNORTJkSUZh?=
 =?utf-8?B?TUJXczQ1dXQzMi9COHF6K1grdFFuVEM2UzNhZ2MzaFo5WVdrb2JXTmVXaWJt?=
 =?utf-8?B?dmoyUktmVjJzZk1DaWY1MG5JaGdUc1ZOd05OaEdWTGQ1c2NHYjg0NHlSZ3pE?=
 =?utf-8?B?R01RaXFISGl1bnN1UzEvWkpNZkN6dGRvT2NlZDI3ZE9mWFpDUjlCa05tV3E0?=
 =?utf-8?B?ZitHazFsazNjV2VCRW8rdWw4cTBMVG5GZUVNSUZmbXlEUDJ0SEhuVUNkSUht?=
 =?utf-8?B?K3h1aE5mYVhnN0lsY0NEb1lRSmVvY1N1ZDNKSTlMQXNocHJrcEUwTkJBYXBy?=
 =?utf-8?B?dVJaVC8vL3I5bWNzZG9ubit2TDlUQlpRMlNsUkN0ZjNXWnJncGNVNzAwWTlk?=
 =?utf-8?B?eDFqK2JJQTdaYlpkZmNFYVdZbVloZWQ2eXB6bVV4ejVsaFEva0VHaytIU2hr?=
 =?utf-8?B?RTZjVENTUHdoRjRiSHJxTWN1OENmUzFJVzlwMVpHaVM4Y3FkbUdTa1NQeUM2?=
 =?utf-8?B?RWQyak54VXU5NEk5MXk0T2UvVWcwREg1K2tWYXZzbUpSaitMUldQWnVHMjY1?=
 =?utf-8?B?ek1ob25XM3RkZkdyOHp3S016QWpYL2c4NTF1MlRYekpnZk5nSGRLaXpsS2Qv?=
 =?utf-8?B?aG1NZ1IvMnVlemZHcjMwV0FqbHF5VFdRdVl2Qm5WQWdDRld3eXlGZmRvc1Ev?=
 =?utf-8?B?NnU0QjBtYi9PNGVOUURYTjNkb3FuQitScmkvQk5xenhmTW9iclcxY0J6eGtK?=
 =?utf-8?B?NEZONUNpV3ByWjRTNmhuQXhFQ05kRnB1czRxbWRYT2JFT3FySkJJWGhwRVVZ?=
 =?utf-8?B?cDlpNHo5MVkvVFlKSnVNdHREZGZnYXZETmFSa3oxYlIwanFOVlVQVlYrbzFx?=
 =?utf-8?B?MCtRZ21DbkdXVDBTNWlOT1FVeUZ1elU3WVIyeHM2aGM0U0JwdXN5TDRTWElM?=
 =?utf-8?B?WllHcHJXS3VURkoyblAvNS9jVXZCWmlyZHFwdmkvbDRMS3ByNFVqY3hkblQ4?=
 =?utf-8?B?ellFZGpmWWV6cDN0QUc0RHVxdW9QcVBQQUtRQk1pd2NLNWFVSXlaRWI0eU52?=
 =?utf-8?B?elZ1Slh3SGlHUEppc0RxK0lKTDIwdmhIWGtPS3FESlkzYWtraHZmWDRxWVQ3?=
 =?utf-8?B?V0c2cFB6bDBhc1JWalQ4Q25VdU80dWwvamdsVmhhM0tqdUVidVZWYU5xam9n?=
 =?utf-8?B?MUQ1QXFYbCtOclNTV3VHcy9hVmdpd3BON2c0dEFnRjR5OU5KdFZqbFRPT0Iw?=
 =?utf-8?B?ZjVOZ0tMam1kVVR1K1ZGVFd4NVkyejE5dnAwd2FBd0UrMUUwREdTWlZvWmZE?=
 =?utf-8?B?QnNmeVNHWEw1N3Y0bFg0VHpGZjh5dUpXNkYxTEtsRXRCZkppQ1paREgwYzMv?=
 =?utf-8?B?T1dBMm1hbi9yditJVVNqUWZHN3JQMmNnbS9hTlE2WDNlR1I4Zjh0M1FKSi9F?=
 =?utf-8?B?dm5RNVVIY0hGMDJvRTlmMWpObThkcW45OWZxQ2VQektybnFTczBZWjFFbGRt?=
 =?utf-8?B?NFg3WUhwZ2JUcXNUOCtrVUNkdVViL0pUMDl1dzNTbWZEeVRQSWJWQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4DBF0BAC93D43141ACE3C5EBD80066D5@namprd12.prod.outlook.com>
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
	VVo//JeM47k2q4MFsS+ndAi6UGnSpi5qzHytM2YfC1MfwPbZO8WKsR5GbrdSrqtHHk4qp333xuzL1KoJXvJ14r3NZ20ZclWZFH/pwO/ox3ozbMCI9sVyjHvB2bxNaF6QE+y9MKC14QLi6BwQo6LP49kW3yXlB1IcijA4ocm+4KHs4YpmFmdVsfbVKGJ1IdPU91muujCSfWb6ogUZUuRq5tovI1ufBVs49R1z9jngrYMv7Upwrr5lWHY7ADWf7jABwvxTGMjDsIwgQaSAuITjxo12vos2Vszn3u9NHkiLz50TRHCeu9bZIV+jtPCnUJmEceaDVJZ2R8IO+tUjSCI0Sg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	etupky/X3kvG3NTUc/fBVJ2hKHoneGAD4NO5WIFcwdj8xNTo/tyNkO1Ty2KUfWFUQhizUlU6BSkspfOfi2cPPUCfm+A/9Ov70wHp7D4yZcPr+qsRScC7GbnkakMAHMQnd5twoIBWdvddiiE2yBpBhTdD8G4WWeskk1IkhtN45S1eHCz4C+XuPOhAt3igcl04BY7/3TEd26VGyT6/WCLc22+FOmAD1WUoPLSp+P0nsB8ANJF87tpRIbmLjXUVv+/NDqjcO1DB2yEy2LS0UkecpT8aebO3RS/5FYu0YMdfHS/qlMVw6Nt9pZvPdhA/rYM1F8AAL9Bu1meN9jcEAenjbj/IMLEe4YPNP+V4CIWu7TgYFe3luFzBNfGFVPZfcLP1DMaE/Lf/GD0zt0YFU8owrdPMUKUHjWX4r+t+sGjzKE9nhEPuCSaWP3VRvnTPBROHiN7/R+4ghyGKiNGY+wzZH4FzrVdyfmL0heSMJ2iN5V88Kc3pWLiFC6LUfPLYhTo5J1Bv2bylLOX2UPBdpWI0lbT7fx2i792l7KTQWoANEnC+Zi5imOxvK2F1UtD2q+wpZ6CfVQF6LRVWJ3TC81ZtvIm1Y+Ujznnn9K0hCBTNnvGEB841hVMljWcQIazrs0AiepQMN004+uuz+Gwmev6A4A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b9e50ca-66ee-4505-a6c5-08df523bcd5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:21:31.1714
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NWRVDdV/3vNW+4xw9Vw5MDa91pTF85SvF30ysZ6S87socoE9JeakQ9SqrUNrVskcJRXknXmS0Bc/zxK3/chFyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6895
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfX6pSwnFSakKjm
 4b9IO6QxqR6GfAMRx+lhEmjhEpaIn5+QFTjsEeUj2fGqw63v3KyhE1sQGbLN3PUQlvy1laSkN+g
 QfJ+0fW49ZCQqOd4pXWUOH6/w2tbKkoA3qrAsewaRR84Gk5UHfgnwvVIP4URaV9Lx0xjxGKkIFT
 gQUjn/NRGA2i6xkp3EEKuVhMqqBR/dgcARVF+Vq/xVawnAd61VHJJsAIe4ZgYEX36lsRFEMqHQQ
 em23PQFjyoLRXLOyvX7Ls7FW5Zn3q5ntDPlQDqMxdY+QstzzHmDXt8meR1UyMRqOw2kiIFNyYXq
 Vb2ooqcngjG6HFesYqkFrdkHThoxdOgnSMgrTkXOXiDrkXk5T/aR1/gyh6CQM2L0GmTjAOLf0jT
 r2iJ9bTKHQ+JgeirGk5vJLbUgMIdR/n7CXeTunf0m+IXlpk0iNLqTETLRGzyq49LzDJBtEt6VCh
 7/rzACxypkuNCpbHtdA==
X-Proofpoint-ORIG-GUID: 3CuYo2fboDx21yqJfSXa9H16Lx3DTy9c
X-Proofpoint-GUID: 3CuYo2fboDx21yqJfSXa9H16Lx3DTy9c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfXyweaOVOXk5Ic
 CJ8sg8aroWafmzCmhR4jNtAXITagOsv1+JJws8pTI7JE9/SfQrLE6m9apeepz+qFmV//d7T867O
 oPoj72bojXeNmGaXdtak2t0A7Hr1pVI=
X-Authority-Analysis: v=2.4 cv=T5IZ3PKQ c=1 sm=1 tr=0 ts=6b1312ca cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=pGLkceISAAAA:8 a=NDS8PqRKP727ga9a1VwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 phishscore=0 adultscore=0 suspectscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040077

T24gV2VkLCBOb3YgMTEsIDIwMjYsIElub2NoaSBBbWFvdG8gd3JvdGU6DQo+IFRoZSBVU0IgRFJE
IGRvZXMgbm90IHJlcGx5IG9uIGEgT1RHIHBoeSwgd2hpY2ggbWVhbnMgdGhlIGNvbnRyb2xsZXIN
Cj4gc2hvdWxkIG5vdCByZXBseSBvbiB0aGUgc3dpdGNoIGJlaGF2aW9yIGZyb20gUEhZLiBJbnN0
ZWFkLCBpdCBzaG91bGQNCj4gc3luYyB0aGUgcGh5IHN0YXRlIHRvIGF2b2lkIGEgYnJvbGVuIHJv
bGUuDQo+IA0KPiBTZXQgdGhlIGdlbmVyaWMgUEhZIG1vZGUgYWZ0ZXIgcmVzb2x2aW5nIHRoZSBk
ZWZhdWx0IHJvbGUgYW5kIGJlZm9yZQ0KPiB1cGRhdGluZyB0aGUgY29udHJvbGxlci4gQW5kIGRp
c2FibGUgdGhlIGNvbnRyb2xsZXIgY2xvY2sgaWYgdGhlcmUNCj4gaXMgYSBmYWlsdXJlIGFuZCBp
dCBpcyBkaXNhYmxlZC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IElub2NoaSBBbWFvdG8gPGlub2No
aWFtYUBnbWFpbC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy91c2IvZHdjMi9jb3JlLmggICAgIHwg
IDIgKy0NCj4gIGRyaXZlcnMvdXNiL2R3YzIvZHJkLmMgICAgICB8IDQ2ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrLS0tLS0tLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzIvcGxhdGZvcm0uYyB8
ICA0ICsrKy0NCj4gIDMgZmlsZXMgY2hhbmdlZCwgNDEgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRp
b25zKC0pDQo+IA0KDQpQbGVhc2UgYWRkcmVzcyBTYXNoaWtvJ3MgcmV2aWV3Lg0KDQpUaGFua3Ms
DQpUaGluaA==
