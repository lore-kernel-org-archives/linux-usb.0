Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796783312;
	b=otpW6YJ0nQzXHsrEOM6mxDbpghWOzIowbyUMoxyWvZuz43FRE8ySgPv4QVAUmKxhHY01
	 88NOyTKs7EgswljcYDIpslgxgD72jz+bXS8QD0INV42VdrxKGicouUMOnke2fNxnyGi9s
	 XFlzi+tTzLrI1ch9stYICSI1qV3nMSIcZ2ADysd15+RdWsSjC3/jeWQrhcRzhpq+bghqC
	 oWU5FMExeBTrsS9gfGcX56wPllrMtxOVDBuJWfHUqrIYWrrZ0/zT8lepfISgGpYAIgRHW
	 JvKZLYhqk1bzScvBoaGM9HdvUYaQDcHXfZ6zsXSZ6nosEjGzjCxxVD0XoehROuMGe8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783312;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MRgk+++hhihemDayCiLjjyK+wRRt70dNHAImHrd+jCg=;
	b=ZiSzIAXlCithdNVQoPHcoSogE7QjCduQiBd79NVWTkzVX9BH9kch49aNdmuW/9ao03p2
	 FH3GGTewb0kwHg01vTH6p/z4ZO+3tx2boA6R8lLi0oP6hMZv4xSrVrWKpanDJSuzTV3+D
	 9z2KmqYIEvMEVSkkrcAqWcTfuyBCOCXTlMWBmfO98AL/MEjcrV7OFrhHJEmyrUc0K/2WW
	 oTyjOGW60DmZyc/pNJe9HvOiDsIfqMRFxMaCF7RwGcUpdUuywMJFt55otdkFwGFe8waj/
	 79N7QqlrpTdKXuki+652ar0vlI0k5ycvU/z4spDJAT3xGH87+CfHRzRKBDe3EN4SCKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=jU6ArWnG;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=NrmJchCW;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q2SBmkMO;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671FC606A320
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 02:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=jU6ArWnG;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=NrmJchCW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q2SBmkMO
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8NAJ582285086;
	Tue, 8 Dec 2026 18:28:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=MRgk+++hhihemDayCiLjjyK+wRRt70dNHAImHrd+jCg=; b=
	jU6ArWnGMd/lRZEaGR607V8iqHs5NUYJETrBW2lxCR00geDvFD01O2n+oHmRHfBW
	EuDDvZYzlXpay3yL2DXNTRFQ6fsRuM4wFBkwckbmH4g7a+3AV14Iig2T9oh5QkwO
	RVd3pdG+3pwV9begJEGNQfjKl6O8cnUG6sHckaVmGsU8xAPdLLue09I5304735KE
	0A7U+T1BNpMWumn7dDz8mWVw6pOGFuiVNfotnSD6ZFFLfpS92Tv2/CrwCQYxkxDG
	O74pUj/CmpgQh8fjkI0RExDoeta7i2YBx44YT/GUPGwkxWtwR9ofZjtHnLA7lOCJ
	eIR//PGfooYInTnKoUT5GQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jeuayrue2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796783308; bh=MRgk+++hhihemDayCiLjjyK+wRRt70dNHAImHrd+jCg=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=NrmJchCWxqmtKFEyfK0Mib2ftkrQhCsfh4fsNzf4fMOSJaCiYdBnMILS+Esx6S0zM
	 w5o0CeHrQEFnxAXDgl8Ve2r+VN3NXBf3sQRukwQFDyuMcoCYzUFIrd3i0Fxjuspzqi
	 +DjOmqRU0GhMqpeN8uu31D5ANBhbKpB+qGqR3tLE7frc8VIlyhaiogW8XJEopMXzAB
	 23YM4LqtBzFLm8ioZxIhYEkRfhn5dG20XEvyYHFXyak+0M0oRX5YiZZTJ9HoCuks9Q
	 J7iBDdzZcxbF+TKTUmIsttF1KELDYWV+C7DDAYTnXKr28wuZWqrR/AmgtgjIfD/30f
	 0xH1uzoksOKUA==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 583BD405A3;
	Wed,  9 Dec 2026 02:28:28 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay7.synopsys.com [10.202.1.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 1774DA0076;
	Wed,  9 Dec 2026 02:28:27 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q2SBmkMO;
	dkim-atps=neutral
Received: from BYAPR08CU003.outbound.protection.outlook.com (mail-byapr08cu00304.outbound.protection.outlook.com [40.93.1.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id E0C6922009A;
	Wed,  9 Dec 2026 02:28:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DPfD7E+wm93WIUuRaBJoFfWeL8ZuoEIv8IEQHtwupkilJUz0hLJPPILLrB/QycrKDA3UMQ6sW5e8whxPfc50TXtperNNFKPMaI+M/KRTWk/gVis2j8iE7EE1W5kfIxdKulDu0rgnJEOZQGu118/Tpy6jSqguNs/zFuC22c9PDvUN2/rt1GtNVEGOtvC7xxZlowi2pemLQfOkZ+q6mnP9ZiCApd2EnAaAmyeNA8SgojwoNjXy/mvK9/g97E1xr9Wqe0oZXeIyD5+PiXZUw0evvqC2BfKzPWGHEeq4p0hWb8d/nCxY5oUyR/nMj+Jn+RPVP78OTaGLLIkMSTfoGRW9Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MRgk+++hhihemDayCiLjjyK+wRRt70dNHAImHrd+jCg=;
 b=kIj1fy+qv1WDb7NbIvMuPTJThdrYTDq2xNnKwqzQ1+d7uJMqoucPaN50dCulM3WBl2cLI6hP7JE6nYIAYx8Vz94Vkm/9KcsmDvywV4IyiBzGSgfSUp257vGH9lNdE3MgFoIWqDVOGt3e88XmNORLSunuRCovZ3beZsdLVj0weZPrloOHox9dIWOGMBj3g6XfW6efuVkuQ+vKtX47D85bUlrv7IHlgE4jyhvMxJ/U4L8QzHFqw1xyvrEQLi0Ux2eLNnJBQQpN8a/2bkohZSX1yBnlZW3kQGDt38uHFwqLoTS0m6EUP9efnCSb/YdkbNOLtHqTUWcFdKRknAOPUfBKbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MRgk+++hhihemDayCiLjjyK+wRRt70dNHAImHrd+jCg=;
 b=q2SBmkMO7qdq92u3oM7p+BXdlHMq9PKSHy8v55bVpgxOsmkAJT2VWlrRzE2HB/O6hiv0QUfvdfhHWnoo1EqrhESGZiXuh3oGE0m7Ms1UnK1qTHYxxNyXf4yzPij1d7JV3MnrSOpu4Km8KUCSU90vn5KA3Feai08I/9GTNm30rx8=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB6079.namprd12.prod.outlook.com (2603:10b6:208:3c9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:28:21 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:28:21 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: host: fix props[] overflow to accommodate
 skip-phy-init
Thread-Topic: [PATCH] usb: dwc3: host: fix props[] overflow to accommodate
 skip-phy-init
Thread-Index: AQHdh0+tzq1xBRaJO0+8CRYR5F+pnLdT+0AA
Date: Wed, 9 Dec 2026 02:28:21 +0000
Message-ID: <axi8p0_sUcsGRUUF@vbox>
References: <20261209-dwc3-host-index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com>
In-Reply-To: <20261209-dwc3-host-index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB6079:EE_
x-ms-office365-filtering-correlation-id: cc6d6e91-5f2f-4d9d-8ad4-08df559c1805
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|5023799004|11063799006|261009223027099003|4133799003|18002099003|22082099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261021135927099003|261022115727099003|261021130227099003|261022113327099003|261021123027099003|261026121527099003|261021133027099003|261021121427099003|261028144727099003|261026140227099003|261026135527099003|261026130827099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 nPvA5h6pZT5Ar0CBTr+yvTk6xp/f43gPym5qjFa93NCY2y7I+htzCABeStqEgaohe6SeRC9TWkLinp49ToZtEftDBzQ6KqRHWwUiFq/MboXFZ5Y337vLTXWdxWmJt8uZ+UuQUWtw8VYyeMLszh3CyEQqIJUgNaA4ToInZAVna89yUdHP4HSimKiSUk/On4lWdcQczQP4gq+1qRdu/oqmBqOHBMpfgZRDl73XuWT6KYxHDBL/HkOpAO1vWgC5eWL8941c7JbclpGklvmvSXCVFkqoBJkEGS7u+LQLaGM3O4ChJQ9J5uA4pib98T9Rk2zRyioYUupckhMfDXfA/n8G1XWsrl7d5uBQQB7shA8d7729BxujkLc+6tetSnywa/PigcntCGt2sTOfccFTH0KBMnSsV13XXyKGaEWO0ApX3/rItQQeXLteW0gm5IdxKj2nGOBlyB1Ct0veAR0Bo3N/Pl0/jHGG5c//OgZtS0/HYGnalRcOrXSIMPsp12CeMrppCCuwJW/XcUI0Cptmye4FccVU7Mw3nZ5Dno3z6Lv/HlEyZhyzVWLtjOtjZMM5VmpucbaTu3i631gVKQ+zDn4f989iTUG8h9GZ0yq180dfpUTytBXv0AbBWPLTy8gCBKlDdeAURmgdS2E6FRBkQOosDJV9jUKMsyOE2IpJt6xkdwuyvLiF610eaph6OZ+kx5jC
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(261009223027099003)(4133799003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261021135927099003)(261022115727099003)(261021130227099003)(261022113327099003)(261021123027099003)(261026121527099003)(261021133027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026135527099003)(261026130827099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SWxKeXo1WWQ4dmc0ZW9KaDZmRDhSdEtZK0pMVi9GUjlqaDFQdzk2VlM0cC9Z?=
 =?utf-8?B?VWRZZVljdFFCeUI0YjFsSk5Fdnd1WlIwcVRSN0tJQlNRUnRWdXFqbWVOTUtj?=
 =?utf-8?B?TTZXZUdDd0l6MlBTblBGYlc3YVkvWlZDWVBnVFJIcThGTTc5U2FSTzV5SW1x?=
 =?utf-8?B?ekJlTU50bE9YU2Z4TTYxTW9hZ2d6YzVtL2FtU1dGcCtDTXhNVmsxZ25ieDZp?=
 =?utf-8?B?OVZUVElMZjRtSFFJZkEvOHJ0WkdJajJKQlZRZnJMMHRFUU1DRkNlM0JOQmZU?=
 =?utf-8?B?dVFTZUw1b0w5YjVKTTZGWWFIbHl2TDVjWjVGbnVTMHBoS2FFelltZkt4YXVN?=
 =?utf-8?B?dGk5anl0NHoxTU1ncmYyWmJKYkxlNXRyMHRNYzB5VmJZWDdzZ25jL1R0LzRp?=
 =?utf-8?B?R3JVak9jTVRlVW1NMjRPY2hDS0JwR2ErQWNFVVluRWJtS01CRnM2M2pKbVI1?=
 =?utf-8?B?akpxSkZ0OFFRaGg5VUNyUGQxRmZGVmxOb1FhUHVCcm9tUnlUY0tEck5KcGdq?=
 =?utf-8?B?bThNcytWOVUrRy9RQkxBLzhTTjVnbHFyM0V3MmVpOVc5OVd0K1AyeUYyWW9S?=
 =?utf-8?B?VHM1UTlWWXZjK0hsUVlFWXR0YlJ4ZHNNU2V1NFJQbHdaWjdKejgrQXZZMzdq?=
 =?utf-8?B?VUhaVlhJYnJ4d1IyNWVhbldyVG1IcTR2QXpGZEtDTXpyU0ZKSS84QXBEeXA0?=
 =?utf-8?B?Ky9JWnRiSlgrWlVmNHM0UlNtR1E0WjkwYVJFSUlOa0pQdU1ZTW90WG1ud21C?=
 =?utf-8?B?SzVkRi8vVkdwSzBqU3pDY1lHVTc2SmUvRjAveXIxZmpBYUFGckxLdUJtMUM3?=
 =?utf-8?B?b1NVL3pUQVBHc1ViTS9YcXdqbWJRTXpZajhuUC9pdzhLZkNSUWwxOUpLRitm?=
 =?utf-8?B?d1dGK2l5OGR1ZXpVUkhIemk2TWs5SjRvc1lxQ2M4RjI2dURVWFIyekl4NzFN?=
 =?utf-8?B?QTVQZnlOVktBb29TZStoOXkzb083NGQzNkxiV3RFZmdxYzhjV01TOFFud0R0?=
 =?utf-8?B?dmZIRW9wWUxEWm1SZDl1b2U0SzFjalp0VFpROHZ5WUtuN2RpWjVlODNRRlNw?=
 =?utf-8?B?V2JFd2VvbWJVZjlodzRMZFd4Y2hCNVZNemRpTjlNK1pxMHFWc29CUlZYSWNx?=
 =?utf-8?B?dnFuYkNCd1o3a2ZiNThhdTErUWtnM1FFdnJSd3NYMDZZdHlxWlVJelBIRG10?=
 =?utf-8?B?N3RWYmZFbVNEQng2amk4bDJnVlVUY3pncUVMTTg0SUFqZjJham04WmU1eXN3?=
 =?utf-8?B?QVNMYUpZdHludmtzL293M3ZmMVNPdzJDQnNtdzlSS3FLVk9YRzVjVEoyYkgr?=
 =?utf-8?B?c09VSFo0ekExZkhyVFFpYmswQVNBWGlmT0JYakduSmlKNHgwbERNaFpONzkz?=
 =?utf-8?B?amlseE05TndIZTdocnJqYlBxcHJTN1ZrZlp6MDZjRzJCU3YrREVOTlRrWWxF?=
 =?utf-8?B?MEsyeE1Jb2RTMjBFdzRxdHVmVXBXa1YyT21EaWsrRmFsNnh5eW1YR0l1UEl1?=
 =?utf-8?B?OTNLUXJrQ1M5WGxTZ1VIVkhoZnpXZzdlSjEzOU5NdysvSGl2U2dEckFOaUlK?=
 =?utf-8?B?WENQUFZqWE16aERyOGtZaEI2Q1NURnpaeG1TU1JxM2ZQRW0zeVg2VlVFcjFB?=
 =?utf-8?B?bzZCRlZJY2FoU0tjOURjV1ZNOW9WakZxcHNPR29LNlBvcWZhRlp5NXpTWEJX?=
 =?utf-8?B?VnY4Vm9NQWs5cWlQN0w3UTQyVGIyNGU5elBqaHd4RlArYXRnc3V6VHJaNEF4?=
 =?utf-8?B?Qm56OEhjSHlHNkdVZWpxM1dxdlZrTjlKUFk3SHY5Nm9zM2owUW9WZ0w5bUtZ?=
 =?utf-8?B?N3VkckFNakpKcGRJRjR1VTd0VDRScVJZWUs3clpZeU5lR1c0eHpuQ0pKdXVm?=
 =?utf-8?B?RkEwVVk5SjBSeFloZm1pS1hyZW5qbkJCK3laSlFlRUo3LytBZ1Z4MVFLZmlZ?=
 =?utf-8?B?WWJ1dmtjR3dXUFdrLzBDYkMxWEtBSERlMXNhelYxZnZRTUtkVlFPOWgvNy9M?=
 =?utf-8?B?YWNEOFpzQUhqU3l5YkNiS1k0djczUFpxNnNNN1g2K0dhM3NEeWFET0FJZ1ll?=
 =?utf-8?B?K1lsUEZWUjA3MVVrZG13WDBxaWRGcnlPdXBHdWdPU0dJa3JTZGlyT1RlRG9R?=
 =?utf-8?B?ZWpJTFJXTGRiMG1VaHRzbFExQ2dpK0Z3ZDFlTDdQSGEyNDd1aFVRNmJuZm1t?=
 =?utf-8?B?NTU1cWoxOGNIcmZCcThHWVVZUjVJOTFZVEMvNVFxeWlHdG0zYnZOSlErbGxq?=
 =?utf-8?B?cmdJQlVWY0dHbkVPbURZc1dqNTE1UFpwZjgvSDlpakZ3REdJWUlWakJIVURt?=
 =?utf-8?B?T0F2VVNoNDdaRDVXd2loS3RHZnFwSXk2b3Nmc2d5ZEM0R1NFRlJVdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <59FDC959DD346742A481BD4BA06F8708@namprd12.prod.outlook.com>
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
	VotL2b793V0tuUcDFeajk32Q896zq+N9hm7Rvv7/tNXZf466nrLxqHTOuZ/mBDIfcF7j6wlDZQgDlvHBe9uaLTx7Jjw9xzMZLSGsKyOPmVCc05qO9qzGraenMNh7gBc8boI4ocfPEzTbtdcBuB00gjA+Z82GEG6L0DpFFE+i2eSVF7PH3tpEL3NhtCWmSDYJ/ui8yaNc8kbrzpvu3poaxPagCT8dPrFVtznA4Cg7RxJlYBVViopTYa3ujmEHdlQi+BnoJVTcCSZShIrF55g6fqTcCp1xZz1eNcbBPnJKMhBSZM1qG5d9Q/mMs5CKN01q+ODcNcpD8zKJ3J1wgS8+2g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	6plt2KezjY00tM0wwbLNufy/wpqh9jwPA4ayTwilkwFCAm9IM734Jb0DISSn1ghwAN1+L9DzBJSUhpt4f+EylcNpSOoVCZQR9HmB7Gt+rCYaEivTdShIuBG/2UW2v75QeyXO9ETOISy22WNyFBLoE2WMJ6wMKLLjatf6uITgkpLYjGSe8yxlPnMJwdSmJqJBAJIYVq1joK+yfJ5zmYIwwBg/ii2xzDwTpoIas76x33ypYga3Yeyds8oV3uJqjMogvwHXavJ6d3FhUUxWZaXF/muYt5Rw2iK89P2LC5difru5LZF/Aw/E1NPzmSpZuz2tfHyOBdcuoyu2THTBhRRg0itI4OsI4HorkzeEVGkEqZ+ubBc2GL5T93ywxYNe3x+lARXUJBug0DWQV49ognpQKgVSt0/Cav9Ivi5QlumiJPohgqEBlMTJbuCX7yVrnlcjLE5pm3XEaBK4mXG0yAA/Zt1oU4nugwHZDplVjKdPCBNi4PbOaNp1G4t0LsKgIY+evVfe1izbrGTwbig+ljKbAWZkTxU8EUwDArOTlUvGtjN1sVwfIsUyI1yKeBGl74b5ALRwHhDXMUnAhnvKKWrAY3bCeSBJffP0mkPA0yua/4xAcx66KYY+URtRPWnQN7cXi1swiWGm5fXZK41si67L2w==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc6d6e91-5f2f-4d9d-8ad4-08df559c1805
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:28:21.5389
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6m8HhZpEGcg2FSMDxE4fz+BVsylr9KeT4IwTI4KoMTovdzZlCrvGFT4AJrPN58m1aLEnOONWsfHHnHGhpfs1JQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6079
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2j38MUtd9vcR
 OsrmcR6roAJePkFb2QkN38AsUMTMoXL81XFd4Ai+QUEh/PaOkE/UrkMyictmnLBThwIbeLhHEYn
 CHzfMKo6/ysjhgkxq0xwRTWGdkGnaF0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX2jI/+UF95L8I
 xgjoy/7NVNo3LhTNqdnxVnaSn+BNi7c8A3CIJ+bV7FkKHKeupIMTm6YXXvkZPH263l2D3cPN53n
 FOLndYQrcTMdH/+jyLV01e8lz150rmFZUQGPaDeKOIl0ihzsv1mrO0wL11w+tiD6JDsO70jp4u/
 G06a1JQ7H3HtmTTcYwZZGvJyzgrU7Qbfqooq8w6OILVJwvoVIB9gIhVeKF34n1tvB+6qXHxCsey
 CjIyb6GK0q4EMRMD4t7oEdfMIOayru4VIZG0b8GjnHm+MAT0dh6w/kNdE5/A92RE7L+1SOwNFOZ
 NPTs6hWG0D8eO3SZY1QmLEcMBtlC0K0sY/UrgC43K0MHPqFtzBQ5bSLxCYsTlSym0qQ1aVptPtR
 v9P8nvVphIsVVKnY+IibNY3y0GN2o8tOWzmSw4yTTGeiIk2466/970HOV71/WGWM/R1Lwa/bXoW
 KLBiV1cqG97sdusabeQ==
X-Authority-Analysis: v=2.4 cv=A5/5rKWG c=1 sm=1 tr=0 ts=6b18bccc cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=kgsQnhZzZGwTHo25bqEA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: y9ov3aQu3in4MWFbIsqqJZv-7OjVt2we
X-Proofpoint-ORIG-GUID: y9ov3aQu3in4MWFbIsqqJZv-7OjVt2we
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 phishscore=0 bulkscore=0
 adultscore=0 suspectscore=0 impostorscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090006

T24gV2VkLCBEZWMgMDksIDIwMjYsIEtyaXNobmEgS3VyYXBhdGkgd3JvdGU6DQo+IHByb3BzW10g
aXMgc2l6ZWQgZm9yIGV4YWN0bHkgdGhlIG51bWJlciBvZiBwcm9wZXJ0aWVzIGR3YzNfaG9zdF9p
bml0KCkNCj4gY2FuIHBvcHVsYXRlLCBsZWF2aW5nIG5vIHNsb3QgZm9yIHRoZSBOVUxMIHRlcm1p
bmF0b3IgcHJvcGVydHlfZW50cmllc19kdXANCj4gcmVxdWlyZXMgd2hlbiB1c2IzX2xwbV9jYXBh
YmxlLCB1c2IyX2xwbV9kaXNhYmxlLCBhbmQgdGhlIDw9My4wMGEgUEVEIHF1aXJrDQo+IGFyZSBh
bGwgdHJ1ZS4gV2hpbGUgYWRkaW5nIHNraXAtcGh5LWluaXQgcHJvcGVydHkgaW4gWzFdLCB0aGUg
cHJvcHMgc2l6ZQ0KPiB3YXNuJ3QgaW5jcmVtZW50ZWQuIEZpeCB0aGlzIGJ5IGluY3JlYXNpbmcg
dGhlIG51bWJlciBvZiBwcm9wZXJ0eSBlbnRyaWVzDQo+IGZyb20gNyB0byA4Lg0KPiANCj4gWzFd
OiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxs
LzIwMjYwOTE0LXhoY2ktc2tpcC1waHktaW5pdC12MS0xLTljNDZiMzFhNWEzOUBvc3MucXVhbGNv
bW0uY29tL19fOyEhQTRGMlI5R19wZyFmTm53T0JiRTB6cUZwWFFfMVlSYm5YNmc5S3ptTV9NZy1r
R3VzVmtsQzRVOWtLUzVSOFp4dVFIbHN4bGdTY0p1eklZc1lFWnQtYk85UjVqZ0dzWnhWZ2tRZE1q
dVhBaDd4YlBINGckIA0KPiANCj4gRml4ZXM6IGZhYTE1Y2Q3M2JmMSAoInVzYjogZHdjMzogcWNv
bTogQWRkIHN1cHBvcnQgdG8gc2tpcCBwaHkgbWFuYWdlbWVudCBieSBVU0IgY29yZSIpDQo+IFNp
Z25lZC1vZmYtYnk6IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3VyYXBhdGlAb3NzLnF1YWxj
b21tLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2MzL2hvc3QuYyB8IDIgKy0NCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvaG9zdC5jIGIvZHJpdmVycy91c2IvZHdjMy9ob3N0LmMN
Cj4gaW5kZXggMmM2YTdlZWU0MDcyLi5jNDdhOGVkODA3ODUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZl
cnMvdXNiL2R3YzMvaG9zdC5jDQo+ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzMvaG9zdC5jDQo+IEBA
IC0xMzksNyArMTM5LDcgQEAgc3RhdGljIGludCBkd2MzX2hvc3RfZ2V0X2lycShzdHJ1Y3QgZHdj
MyAqZHdjKQ0KPiAgDQo+ICBpbnQgZHdjM19ob3N0X2luaXQoc3RydWN0IGR3YzMgKmR3YykNCj4g
IHsNCj4gLQlzdHJ1Y3QgcHJvcGVydHlfZW50cnkJcHJvcHNbN107DQo+ICsJc3RydWN0IHByb3Bl
cnR5X2VudHJ5CXByb3BzWzhdOw0KPiAgCXN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UJKnhoY2k7DQo+
ICAJaW50CQkJcmV0LCBpcnE7DQo+ICAJaW50CQkJcHJvcF9pZHggPSAwOw0KPiANCj4gLS0tDQo+
IGJhc2UtY29tbWl0OiBkNmVkMmMzYzViYjYwZGMxNzNiMmVkZjM4MDQ0Njk1YjZhZWZlZGQyDQo+
IGNoYW5nZS1pZDogMjAyNjEyMDktZHdjMy1ob3N0LWluZGV4LWZpeC1iNTIxMDEwYjBiM2YNCj4g
DQo+IEJlc3QgcmVnYXJkcywNCj4gLS0gIA0KPiBLcmlzaG5hIEt1cmFwYXRpIDxrcmlzaG5hLmt1
cmFwYXRpQG9zcy5xdWFsY29tbS5jb20+DQo+IA0KDQpBY2tlZC1ieTogVGhpbmggTmd1eWVuIDxU
aGluaC5OZ3V5ZW5Ac3lub3BzeXMuY29tPg0KDQpUaGFua3MsDQpUaGluaA==
