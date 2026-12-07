Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796687839;
	b=gxNztxKqp2YaUvrd96WLqJCfA47JVSPg5ERNzPPa6jh/ubvgeU47C+b1PfuHpfk1cU9N
	 Y73ZyOZa6GBoWEPqHqmc5WJKy+o/ZnsYvjZVWc4iJsdvUsbg8x2MSdTJltHGbIDkLi7ch
	 AXzR7QrJxxk9NCUDwLQhdioBUQDXmoBfxVqvAOcXKdDiGUnUfC9jO7LhM6utY7Y6gLxoX
	 7P7cOWb4xCDZAoJdL5MBZXJSn7CeCmKwqlF0dySnv2J9K5gmMcRBru+4+YPpGLZr0sSVY
	 io+eNeadww+zuJWOUWpQ3IIjumkpTzfnxgHTWwKAjkrRMdJFNz0rmffPaGei5toKXzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687839;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=reI4d1rvtgzaOVas1n4n7MP7omMrX4FgSlLhoBL6vjo=;
	b=wqZvDXaOPdQGGa0hrhanzu5g9uLeXkbE8sJmo8ZPa9u8mzGBeMBiXY6ljFQl3VKJQs8F
	 l/hVoxMv+7ILFbBQ04yLs0cirCwdX8uVkzL5/pu4VFf4w5tZzY57OC9lM0tXwrOOv1/KP
	 CPE9tOvRusmpylU0hCewC0nLTMgIEWSzG2RoISUGl7KLEc/hheO5iHJ+KE0GdRmzOt4Pl
	 sz+BadFuaAlKWKGXOl9jDmceV6s6/CzAUzbdGNUqn9uRPnoz4m1trGmlJJ4UmuOLX6VBt
	 VCjCAlL7Np3kg1xGVW182VgwznlSNlbxfzZqmOox4UJ335noox/j2T9XDyuNl14CA5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=WaBqnDwX;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JYkG7LbL;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q1mM6Z6p;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD12606A32D;
	Mon,  7 Dec 2026 23:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=WaBqnDwX;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JYkG7LbL;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q1mM6Z6p
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUKlj3941732;
	Mon, 7 Dec 2026 15:57:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=reI4d1rvtgzaOVas1n4n7MP7omMrX4FgSlLhoBL6vjo=; b=
	WaBqnDwXDG3slt86w4s9tJqoO3eqgbaGekDNZ/ee4fD8pCBlLnD7xI1emmUsn0lc
	j8p4/ghAcQUokafAh6UDRgyCBjCfMIWAiY7my8Po56YpLvE7Qye3tAXYV+B5CzJj
	oMQRkUBqCZ/HmY+Ni6DowKlykd3Z7qYO+/wEjB8bsJq5SgQm1dxHaZKBoz9O7bXN
	k+DJC95QvDLXnB8mpCR4eQMSiw9aGBmRL8zudc8szEoegksKZV+E9gqo4F2CKdPF
	xjNPXowywu/A3W8LZMXzXhgNPVH5d+UVRhmryaR/xJpQodjI7897qPCEB9hq9W3P
	UsJSGuU9Ah59jm02Vp7G0A==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4je187j4kq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796687827; bh=reI4d1rvtgzaOVas1n4n7MP7omMrX4FgSlLhoBL6vjo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=JYkG7LbLvuvHXZ9DIargbaytM1ZQMCAmeUaC5I1fNNjdgXqMVg+TBv5o6zHoc97/I
	 o58A0E+KRabU+U/yHpHqkX3wcqhbG2Ksf9545AhtiFybddNYyJJIevWWyLiKowG+C5
	 waUBkYQmAf75A2MlU9z0VKGMFoMYxDMk3ekJUZNa5sgaIS0YhAMiuB3YZCiqTmofW/
	 dnN4clIuR5eRfIq6uiG8dtakOFMYscpJFhejwST2Rsg9WKzuvEoTFWVdDQK7wtSl4E
	 2pFyXaav0az8trCJPGwj0DvTnsdn/yUAPOdi7bLEsbR4U9bmEaSnCx371ZJV1gTcJ3
	 NLmE3rPKWerIA==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 1846E401AF;
	Mon,  7 Dec 2026 23:57:06 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 7A673A00C3;
	Mon,  7 Dec 2026 23:57:06 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=q1mM6Z6p;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00304.outbound.protection.outlook.com [40.93.13.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 7740040109;
	Mon,  7 Dec 2026 23:57:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCvFKyZiChD2GpsY30NHc811x0YBQy+1V/p5IBiVot/uuNmOWZh4qIqxw1b0AYaViQ4uhz5M6CeOY0wqRFoO5EhdQRyRZ6lyOUtx+BUMwqBNABuHSPywa22QcMHqVJOizZeYDG29JO2kuSyiwgU/b2wyDJQUukbnG30EchJGygEOQ/C8jVbSMaaFLx7f9Wn7fe9+kOs953V+Oqo0/TXBPuWfr08W1LPKaKF6znVBKKbw1IK8yhweiVaKjq4QhdTOM4xGorBSxVEl782B/iLhkJuVA7M2WNLQkhTtYNHJyCyN58iwnIKWDFrRiYSR7N4uMe1oojk8+dKatJ25jy4isA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=reI4d1rvtgzaOVas1n4n7MP7omMrX4FgSlLhoBL6vjo=;
 b=EpzwwnVkrq1B5RZi/YUMH6UIYRm4i+Y/f7x2FdmKy7areelAajMRAzKl2H7Weq5wsf2OEkVB+kgIB+if8gZsAszrtXDLUyqxrqWw6WZJ7Jpn3+iGfQ1DJkPjnFaqIJYJM1pTUlOzrp6/Rpg4Grjfvk48h3ovsKGoQzYDPdAzUWaCX6MRMAn7nwId/Eyu5lU0rDEae1oXvU1oB4/pILjzVPSqLRiP1kIOzuP1JfrGX0EctG9+zoeIFX34piDMMLzqTBic0DMwe+3DtG0caxzK32FHNf+L6Mw86BJmHQH9TwHMOnyHReDMzKsy85DwB7JBmno242SfY9fTVpn84BzPuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=reI4d1rvtgzaOVas1n4n7MP7omMrX4FgSlLhoBL6vjo=;
 b=q1mM6Z6pc+yOWjtcgkFjSQ+UdMKiDaOD4cYbZ9dNT/w7EODUsFillvJOBLbVBPBqs8OfN9tALCNWmE8hyHt95NceZHju/XfpRG5wlYrqvsNpKpT35P8ijctobO0TD63V9XIvOlMWJAN7VpXs+H2AdnG91fGq55RhLOMpo/8gR+k=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by BL3PR12MB6426.namprd12.prod.outlook.com (2603:10b6:208:3b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:56:59 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:56:59 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
CC: Konrad Dybcio <konradybcio@kernel.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "usb4-upstream@oss.qualcomm.com" <usb4-upstream@oss.qualcomm.com>,
        Raghavendra Thoorpu <rthoorpu@qti.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] usb: dwc3: Resend full Data Packet for non-compliant
 USB3.1 devices
Thread-Topic: [PATCH] usb: dwc3: Resend full Data Packet for non-compliant
 USB3.1 devices
Thread-Index: AQHdRUUCjgSZNeoy60WWZoJ6YXjaMrdSmc2AgAAo6QA=
Date: Mon, 7 Dec 2026 23:56:59 +0000
Message-ID: <axdGirbiL30ouQ3W@vbox>
References:
 <20260915-topic-usb3_tunneling_fixup-v1-1-61264d3103cb@oss.qualcomm.com>
 <CGME20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0@eucas1p2.samsung.com>
 <97c447d3-0577-467f-bc38-7417d0909623@samsung.com>
In-Reply-To: <97c447d3-0577-467f-bc38-7417d0909623@samsung.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|BL3PR12MB6426:EE_
x-ms-office365-filtering-correlation-id: 17070d74-daa8-468d-3933-08df54bdc858
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 n+S5sQOHd3GXLxso9O2gpouX7G50fyP6sUfIZ04iGsjVHeo7VfimWNay768oezbgjglES8NP5hMVEC06begXFSCRlBszGVe9kmaemdA2n1n6HoLa75qK3Z3tBTAVeguN6uKGUBzR7sa6VGf/jwOxMmMIKIOwm6pAp1yg096Nq76nL8w+DHd0awK4nQhFmqTH+DmNkr9sjdCPArSCi+lP8jUQRAO4wA/Jkpe/tZ/l3W7RD2OqhVBeJY26cPBw79FaLnV9iSQcMsiLF/rZQt0ZfqDhK7QczArFFj1Aua6rzF+fWCKYYkE1o/yWhuWrW7jHV5t9vaJDD7U66DRzs6+cCckXzjbxS4QD/ZNHWuLg0QKktjFeKoRNs/Uy+sQWQ891zoAEMllXZTFElRHvhKOgudWbIGOgxBiDwToVyN20pHMEUC/ExS0+jV4Xmwj9XtSSO1qvd08J5+S+WzNqMDemNR1nR1Mt8se20E2T+Xq0acyPVIzD2262foiVUjhZbRR7+z1EIXCbJKROMTipdxB5AKVD3c9kkLLlkDvEBY91xhwffdCXbIf+MGo4arsEtt9lafXBKwAbgnDz9F9BV2qnWmMl46ds2d7IWDrG+y0Xhmkjka1zI36D2jkgqecPnBdvWlwwDsZiLdU+I+C4t71UEBp4RatU+CtKkXqiCPIyBIyPHMlyC2kBR0D/VnrdqFF6Fen0k8XybmqwUzYkipCKllI8h2rQKdxocZwNDnIxqqo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SWtKY2tuOWZabk45eE9BeHlqT1BLaGp2UkNORGtoYUF2aGd1VjluNDlxSGl2?=
 =?utf-8?B?VHNNU2lIR1NoZkhZQlZzQWxPanE5UUlPWWM5MHMyajJYRCtyV01RbFczWnhE?=
 =?utf-8?B?Z1V6cUd3U0doM1R4VWlBekdaYWJPZVhqZHROZE9oTThqSFhVVGRENG80Um9I?=
 =?utf-8?B?NFNlQjFLZWZSM0tLWHJjL1NyOGZJVlVRTC9rcXhDQmNEcXZ0L1lkUDAyRS9U?=
 =?utf-8?B?dWtyTE9uMTg4ZVhpZXAzbnI2cGhxNXMrN29lTHR2UHlwWkhIQTJHc3h2bzR1?=
 =?utf-8?B?OHo4TDhQbWxOcWZjdXVDRXVoNGppMUYwb2REOGpzQmF0clZWRkQ5N2llWmRG?=
 =?utf-8?B?L01UdWE5ekg0ckVhYXJ1dVp3Qi91cGQ0MmRxcmxVanVTc2YrTnJKTXdQcEx1?=
 =?utf-8?B?ZkdDVkFQdmZrRXhOd1pkZURWS2FTOFBEcktlZWE0dlZsZFpyTit6OWcvZ2pD?=
 =?utf-8?B?WXVhUkk1TU9JZjRHK25HcUN3b0EwRnJIbXlCUll0ZWRHTmZuUlVZY1N3VmE0?=
 =?utf-8?B?L3RLd2t3dVVBRkJabVVNSDk4N0xjMFkzWEsxc01pN29oaUYzTmpXQys3UnNa?=
 =?utf-8?B?UzFqUy9BWnhMUlhTazFBdHJFTWlXQjZXOWhWamVuaysyd1pvZUxETERpUVNX?=
 =?utf-8?B?T1BWeG5HbDk0anhFdHYyclRhVHVuSnk2elVwS3U1NFgwcWtuWUFxcHpIUjhY?=
 =?utf-8?B?TnZWaFJsTHY5NFVLY0JTNDJVd28zRUFndjBQczVJTXMycWhDc3pyRCttU1lk?=
 =?utf-8?B?eWM2TUtraVpzM2xZZVI2N25VVXl3ZURUbFlhang0QkxkeXp1YmVhTHc2UEoz?=
 =?utf-8?B?dDIxNkEzdXpjV1JGYmJYc0praVlxODRmazM1K1dud0doQnB1cjdSVkUzeWI4?=
 =?utf-8?B?bnA2SEVzZTUvWUxQVUlHVTY0UTJWS1Y2WXFtWEQwVFB4aXZQaDNteHdVVDI3?=
 =?utf-8?B?bStYMlI1Q0lNNVdPeHBHRTlPRFp6SGgzOE55WjVFZC9zWlRjTHdLT1Q1Z21w?=
 =?utf-8?B?M2N2UUZWVlhZNlVzZTZiQmRTYUYzOWhFeko4NW1QaGg1V21YWXcxeHo4aFI4?=
 =?utf-8?B?Y25jaW9jaGhWdWJRUFlaREk0Y0pldGg5OFpvVzBHTXpBaWZ1bGtwRnJZUWkv?=
 =?utf-8?B?Nlp2TVBxNmpsckFmeE5JUEJ0dmZPYlJPU0RENU5LbFAvbnVnZW1maTFRS2tZ?=
 =?utf-8?B?Zk93eit6NWF1dVNDWWw0UjcycURBN0ViQ0dnUmJzTjBIZ25US1ZUZlhlQ2FC?=
 =?utf-8?B?OTU5d1IwZlZFMjB2V1VWUDhaVVZxcCtwN3JkQnlhUmx1TmR6WHBjSDdoUGwv?=
 =?utf-8?B?dWg3WnhBR3NXdjVJUHBsMUFnRnltRysxc1RibHNqRXQ1MktsWWgzR01naTM5?=
 =?utf-8?B?SldxRGN3SloySjlGckpmaUpVbzdUem92eFNWY3BvN0lrdEV2UVpaeHJ4UGo3?=
 =?utf-8?B?dFRpSWlDbmZ1dGxFQU1HOVpuZVhkcUNwckEwSWIyK1crNnlmRGE1V2lSb1lu?=
 =?utf-8?B?T1Vva1VGWkpGakdzRk80MDN6Z21KZkFldllxWXlhYURmVEc3UmlyclgrcUx6?=
 =?utf-8?B?QjA4WXhMT2N3TzRIU1FMd2V4bkQ3VDdWMVRMZEhVeG1mWDZWZXhVS1lWVGM5?=
 =?utf-8?B?VGNMQ0gzVnhpaSttOGsvdi9xdjg4RTQvcG84aForS051OG5wd2FNOHo4NFZr?=
 =?utf-8?B?ampWa0lnQTVCRWhzbGFMU2NxMS9tdWJzemlCblVkNEdqSEpLMzFGcVVJaWli?=
 =?utf-8?B?ZS80MGd5MlV6MnNKVnpHOFJLRHU4Z1I0TWJzZ0J4SVcwTG9SdFhqVlRUWmIw?=
 =?utf-8?B?eTNMNXJNZ2xnc3puVzFVeDkzZWFta3VzVkhmLzhjakdNb0U3eDZyNlFFRHVH?=
 =?utf-8?B?Mm0zU1VjSmVuUUkrQ1FxY1lpbXRuL1UreWRZbGNTUDkrUFRnU0JGMm5uWFlU?=
 =?utf-8?B?M20zWEFXUXdUMDQ3MWxaY0VYUVVaYlpEYndVeE1zQVN3aTRsaC9RUmhzMTZR?=
 =?utf-8?B?TGFlRWFQUkE4UTNUOGFkS2VLeEI5b2VoQUp4WXd3bHFMMC9sTUtFb1lSbWha?=
 =?utf-8?B?TlNjb2t5bU9MeE1JUTZDTXRiVm5Zem9PWHlPaUltcWU0UWM4UVZBNXpzN3Iw?=
 =?utf-8?B?d3dob3M0MlhYU0pyL1luS3ZpY0w4WEk0OGpkMGxhbDkzOXd6bUR0eit5ZkM1?=
 =?utf-8?B?THViaFpZRWlkMW5MQkd3eDgvUlRUV0ZxZ3ozR2d1UXJVekZhV3FpT25sV1Fv?=
 =?utf-8?B?enV5eTB6Wm0vMkpWdGIvVEQxN3lzS3lmUmxWWExHZ1R3cXFqbEkzWFhCbng0?=
 =?utf-8?B?aE8rQVdWcCswYnNHVEJLTEVIWndLTjlmMUZ1cGJ3ZGJzek9TaWg3dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <62E0901B6ED2094DBCC5F3A4C78DD4C7@namprd12.prod.outlook.com>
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
	U0FWFBukRKgdmPFQ+XcU5rdKi1xCqO+T9kM+qgpk54+zCbXJMRpLDaTLwHAMlRRlMWkyL0L+bzOMJOCXHorlKGndgaBqCDQlf7gPBAUjptEtXRR7rnDNTBRQcJUDTiB1HMNvYZ9v4uRhCMc/Zc2kzcLYO3zcC4SggFVr/O7XJ7Fwv8rPBBM8xgdojXgMrlZ+VcG9UhdC1yOT125nkXYFfLq6v5XgU5GfWnPZ2yyUQBQOv2gZv2WYgnhkf6JNY5/64D7baJ5SczPypD+oXIDJAat3JSU9CXROuIZ8CPpns2tG/JNHFN4Ovf9fLAulXr1WZBYOfPh4ACIWxoOOF5LuWQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nLhiuNLG2pCIMhNp6i6zFAfjXGvE+KRiTWwUQ9i4pzclwEbIwl6QM0xKVRx2l/2DK6hoR7CURKxyTzrwMhLM0LNMbI/7a3SR9vFGdc0rA2ODiI+SpwZnYvTqS90pXMKanjzSZNAoK88IjzkYtMkh7J9YzI3bokJgSk5DkrmSPpNLSX5dLQo06N/iUOzi+1IP7nenvocwwQ7pwikeZMnveRu1+pdQFND9fQwpVPA7Kp3H4aFp4K5iV21K9d8Jnsh/cSnwwYSxaB2/d6e9/26aWIXP+HxafQqerkntPqiiHbUoeY7KwHKryig4kWu0z9PtNC/gW0FcN4VV2Wdq7K+WFaKVse+DEA680RNqgcTuqY1sueojouN1a/NUQycKaQKuzalUlAje9nMUI57B5v9YS7jmKqBAg/YjN1fJiW64j4Dh0MqgIh2ic1SxHwjVYvatHjqrVNA0VNuAwvGL+JsWfodg4EyA3/PflRdRyyrF0asWh9vSqpwjZX398hI+cq2dzJwxEUwP4pVVgwxk9VZ3lBWVEdBKyGbkAAioZonfITwQ1X7xDmlwtrNRj1e40UGLWmko5khUWvs5YtNeVEYQaIJ1iDxcwxsnXwi9Acfc0xc1BXmH3Ttdb/wDMkS3qsYrLjwQG2mA3+sJlHWiBaEmPA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17070d74-daa8-468d-3933-08df54bdc858
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 23:56:59.6409
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VgFfAjrSXLXiHK3n/HNfN8BfMYCs0eW6q5ksFx24WeHNdpqiTNmyx7YCjSz8ETwSo+g/2kkcnjJFps0HCJyyPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6426
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX2va+IDpdf9nc
 m8xQ1PBvD/CzDR/a2axmsEJ47Guos97pNq0kCRiHOi5+hLHFth105W18s39USEy4fvHkmAEjn+A
 06sVHw40kcVaKXdrnaATv7qmrigZCDk=
X-Authority-Analysis: v=2.4 cv=SqkFe/O0 c=1 sm=1 tr=0 ts=6b1747d4 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=EUspDBNiAAAA:8 a=9B5STSKkHQnMbx5a8LwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX7DIRFQR2WJgS
 D+212UVmeoRVQkTF9qXb4o0lsl4KWdvbxBph7GN/VlLQh0IvySS0Qb/kGi9xU/+B8eO5bBBz+P8
 tQusJAemQnSkZZuTsrmYJq5Kj2vTbXoFWyNAcTM47BiGDTzYVCaEugTpvHcFmsEdPLJplTncr5B
 U6q792+BAy6fFQngg3MeYOpDl9UfiXNNJ2HJTZ2CyBc3wCIcCcIuDN7MIUPjOsszsyzWcyJx9X7
 lV93u8XUOjX+D5oKxAzr7fCWyoGBz5OTl69HC42LhIBaExz+lqyrSi7qmLLXZntk0Coz8RT1XFr
 8fLsnF2N18vbTR+4J3QMWIDpRr0QJOqBKEY45nKWlkhezy9VVgjasu3yTIjnAXy6TLrXFjT7G3+
 VLe11Pk21gfJpXixOI0u8ryDmqQRchkMOZKsf7SwHTc8QlCMybjqF1eQMiuxlmKjEhNhQJfSJpP
 w75zgcwNH5hHDY69vwA==
X-Proofpoint-ORIG-GUID: clKSLRknBzRCxSpCcRSmrUvtWK91XstA
X-Proofpoint-GUID: clKSLRknBzRCxSpCcRSmrUvtWK91XstA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0
 phishscore=0 malwarescore=0 clxscore=1015 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070085

T24gTW9uLCBEZWMgMDcsIDIwMjYsIE1hcmVrIFN6eXByb3dza2kgd3JvdGU6DQo+IE9uIDE1LjA5
LjIwMjYgMjE6MDMsIEtvbnJhZCBEeWJjaW8gd3JvdGU6DQo+ID4gRnJvbTogS29ucmFkIER5YmNp
byA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29tPg0KPiA+DQo+ID4gU29tZSBub24tY29t
cGxpYW50IGRldmljZXMgcmVxdWlyZSB0aGF0IGEgZnVsbCBEYXRhIFBhY2tldCAoYW5kIG5vdA0K
PiA+IG9ubHkgdGhlIGhlYWRlcikgaXMgcmVzZW50IHVwb24gTEJBRC4gT25lIHN1Y2ggZGV2aWNl
IGlzIHRoZSBVU0IzDQo+ID4gcHJvdG9jb2wgYWRhcHRlciB3aXRoaW4gdGhlIFF1YWxjb21tIFVT
QjQgcm91dGVyLg0KPiA+DQo+ID4gRFdDMyBoYXMgYSB0b2dnbGUgdG8gZW5hYmxlIHRoYXQgYmVo
YXZpb3Igd2l0aGluIExMSU5LREJHQ1RSTCwgdXNlIGl0Lg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1i
eTogS29ucmFkIER5YmNpbyA8a29ucmFkLmR5YmNpb0Bvc3MucXVhbGNvbW0uY29tPg0KPiANCj4g
VGhpcyBwYXRjaCBsYW5kZWQgaW4gdG9kYXkncyBsaW51eC1uZXh0IGFzIGNvbW1pdCAxYTZhMjVk
N2UwMTIgKCJ1c2I6IGR3YzM6DQo+IFJlc2VuZCBmdWxsIERhdGEgUGFja2V0IGZvciBub24tY29t
cGxpYW50IFVTQjMuMSBkZXZpY2VzIikuIEluIG15IHRlc3RzIEkNCj4gZm91bmQgdGhhdCBpdCB0
cmlnZ2VycyB0aGUgZm9sbG93aW5nIG9vcHMgb24gUXVhbGNvbW0gUkI1IGJvYXJkIChTTTgyNTAp
Og0KPiANCj4gwqAgVW5hYmxlIHRvIGhhbmRsZSBrZXJuZWwgcGFnaW5nIHJlcXVlc3QgYXQgdmly
dHVhbCBhZGRyZXNzIGZmZmY4MDAwODA5ZGUwNTgNCj4gwqDCoMKgIEZTQyA9IDB4MDc6IGxldmVs
IDMgdHJhbnNsYXRpb24gZmF1bHQNCj4gwqAgSW50ZXJuYWwgZXJyb3I6IE9vcHM6IDAwMDAwMDAw
OTYwMDAwMDcgWyMxXcKgIFNNUA0KPiDCoCBXb3JrcXVldWU6IGV2ZW50c191bmJvdW5kIGRlZmVy
cmVkX3Byb2JlX3dvcmtfZnVuYw0KPiDCoCBwYyA6IGR3YzNfcmVhZGwrMHgzMC8weDE5OA0KPiDC
oCBsciA6IGR3YzNfY29yZV9pbml0KzB4YjkwLzB4MTE0OA0KPiDCoCB4MSA6IDAwMDAwMDAwMDAw
MGQwNTjCoMKgIChvZmZzZXQgcGFzc2VkIHRvIGR3YzNfcmVhZGwpDQo+IMKgIENhbGwgdHJhY2U6
DQo+IMKgwqAgZHdjM19yZWFkbCsweDMwLzB4MTk4IChQKQ0KPiDCoMKgIGR3YzNfY29yZV9pbml0
KzB4YjkwLzB4MTE0OA0KPiDCoMKgIGR3YzNfY29yZV9wcm9iZSsweGQxMC8weDE3NjQNCj4gwqDC
oCBkd2MzX3Byb2JlKzB4NzgvMHhjOA0KPiDCoMKgIHBsYXRmb3JtX3Byb2JlKzB4NWMvMHg5Yw0K
PiDCoMKgIC4uLg0KPiANCj4gTExNIHBvaW50ZWQgdGhhdCBvbiBTTTgyNTAgdGhlIGR3YzMgbm9k
ZSBoYXMgcmVnID0gPDAgMHgwYTYwMDAwMCAwIDB4Y2QwMD4sDQo+IHdoaWxlIHRoZSBEV0MzX0xM
SU5LREJHQ1RSTCgwKSBpcyAweGQwNTgsIHBhc3QgdGhlIGVuZCBvZiB0aGF0IG1hcHBpbmcsIHdo
YXQNCj4gY2F1c2VzIHRoZSBhY2Nlc3MgZmF1bHRzLg0KPiBUaGlzIGZlYXR1cmUgaGFzIHRvIGJl
IGVuYWJsZWQgY29uZGl0aW9uYWxseSBvciB0aGUgZHQgZmlsZXMgaGF2ZSB0cCBiZSB1cGRhdGVk
DQo+IHRvIGNvdmVyIHRoYXQgcmVnaW9uLg0KPiANCg0KVGhhbmtzIGZvciB0aGUgY2F0Y2ggYW5k
IHRoZSB0ZXN0aW5nIE1hcmVrLiBXb3VsZCB5b3UgbWluZCBzZW5kaW5nIGENCnJldmVydD8NCg0K
SGkgS29ucmFkLA0KDQpDYW4gd2UgcmV3b3JrIHRoaXMgY2hhbmdlIHRvIGJlIHBsYXRmb3JtIHNw
ZWNpZmljPw0KDQpUaGFua3MsDQpUaGluaA==
