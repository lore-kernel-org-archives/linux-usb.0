Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796369847;
	b=wGSkrgQs1gG6AwgDIJrtWcrXF6Ks9ZeM5bB5+yTFyXEFFyfWX/ay3dVo2Ff/OJ61lAqa
	 /TjkpYmORYpFNz05cACaiYjL26kSX7LrDj72QDAoYy64TOczgqFyPWfwwxJPvNJ90Mmvg
	 HVQzQEdlO/AoD9HIJ9J7bGjfExBN2uC6qvYAYm6X+n1rF64frDxW3CBDzJbcH8jK1Lzrr
	 4rSGYacsq10xrwhmZfS9UOSOPwTmTllNryGI/XYUX839huwykS8uVWif8MQiyIOkOYGOA
	 CK9PPWx1ntqElZ0SEz67tdbbgLhI70JZdlm94os5dO5ekCY0iYrBse8oQiSb/CiXx4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-dg-rorf:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k4KoZcYeM8aqBAMgwgnIN9OVRqNLzJ0sA5cQ7cSKusI=;
	b=v8CfRsX/9KdW/78JRHQ8Szo6hZAHmrgbOy5vIonOKXUI7rbfFceVfMyLwwUAZthe84Wf
	 BugZQ/jBFuD2ihE15ygBabb1TCLLoams4V3fKNlg+DKRvSNmNYisrs7/G5dVE6da2BFxx
	 bE/ExV0lo+jdeWgqT5WyPeuXyiEjCoAD7OrpuYkelA/3sGE72MM7PepdQlu3XLXIKiu//
	 qms1DCqdE2NvmM5sLN72fUDb5tq5aTfth9IbYUAKzqdlIWoeXE4zDZpQ3id0XLK50AGA6
	 xQ4563Nd6Ww3uxUuAoNbjlOSvW2KvToDOD/I0ScOQrLujPowHXYUU7xcnNbEfaHzuKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=MC7vtksx;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=b5f5FYKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com [208.84.65.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7136F606A32C
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 07:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7136F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=MC7vtksx;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=b5f5FYKL
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
	by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B47M1Xd368546;
	Thu, 3 Dec 2026 23:37:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=k4KoZcYeM8aqBAMgwgnIN9OVRqNLzJ0sA5cQ7cSKusI=; b=MC7vtksxJGzB
	glSebv3sswes6lZTfwFiVVg9igWIY3kgQVLh2vDOhcqsOW0rtoEyhZaR0XAGBtM2
	mL5eem0CeSKChEt2VdQ4hWZzq3G8eEZpU1I/hWEuejFEO14ag0dUTmyUsqlMuY4I
	E0vJX6sfJ+OR1TA5qFGVrAeYlkxj+g1Ur1t0VO6mtzrUF2ceLow6ewmeHdawZpK2
	aRXEgNaIP9kh9ssYbdGQ+HfSxli8+4kEXc4UUZD5b6iavj9Wi/hNzCds7TP+3ifd
	YslkjWIC5Ulo8gCxUCYJ0+cQ1LpWjmED2nL3OZZHG/8yNU+u337wuAQcfBqDRL/9
	rpcqeR0Mng==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013015.outbound.protection.outlook.com [40.107.201.15])
	by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jbq7t8sg3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 23:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i8wByZiDB0Ksy04hCd7TVJqYtcWZ8DIVZXBIIR/g/EyDLCtgY50/YI2RZ7FRn15LCmkXScnl3JjceLlL2YDYyPKHTaiPN9YjdAYdSl1qqnZIsT9uhILuUgos1Ka/COCUaEGCG7WqQ4z2F6c4QMlu9heGQPG5VRpdiZzm/O/VWpNsxIMSMxvjZgnPD6DjfF586h7UZXAC9n+zLyIuGpy0MtITJel6/zet0gWyUnas79EAI3AjscYGXEx6fLwolaMjrLZLOUWryHP9ukqo1RWkMp3RviXsBSD1Pouk6EunSWjQ+UFmwn888a/hv2Kfr7oVn4XLuo3cn0cnVFr8RgByTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k4KoZcYeM8aqBAMgwgnIN9OVRqNLzJ0sA5cQ7cSKusI=;
 b=fP5YUTZ1pfBEyZg5+sdbr9oOZVMRYscSw3Dma3cOkhxaUC2oB5iF7a9xd0gxXKTgghmjE/oLXlhBfYnineUwRVB82t9U41CV6bgPiQQZoXcElvd3e7KU9tGEGgvxvJmyW6GCPgfTLjEud8//NFpiSU8sWVAdabcjtDRAi/zgUyHvlU4f0FDAo4KbOV67+KYor5oPwe8nPfv3XA3cgBsan2q9GUv0q4oWEeVmz+lYqQSrCtATBE1MI4CXtpZSgWAaiIK3Amg1V7B6cpKFial+SzxoxQx6TyLc4oR3b0Ak5JjPwMDjgfqJ7JOWKPMQCa9mX0+kAfCpVpsbkdRGJhmuXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k4KoZcYeM8aqBAMgwgnIN9OVRqNLzJ0sA5cQ7cSKusI=;
 b=b5f5FYKLCwyCsUKAMnRawB8FfS3BSv3fnH/UC4cIfEOSNhOB8IU1rv+bY3enNvo/UIIfvS/5zQTfzt6dTxhRDmX5/zVHUHbar/M4+u9mMtKlt2CRRjN3wTRk5z9WOjA0EV+Kk4lWyfL08Ye2ZFVvIFRZRb+T5y2Imc95mrjivdUZ9DWoThRg0zEsLlGy73YwF4TzLVITdGE9wsCUu/1eDqgZH54p2Db+PGTMXPmdex7aAYS7IUj0s01fwch3CoE3UimErpcxQCijiFUXYF9cNTg16rT+QzusfNshGx84US1JY2vn+mV9mz/HqXYkq03Vy6+uNTyGi+grv8qrk0cB7A==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by SADPR07MB794564.namprd07.prod.outlook.com
 (2603:10b6:802:10c::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 07:37:07 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:37:05 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Yongchao Wu <yongchao.wu@autochips.com>,
        Peter Chen
	<peter.chen@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Roger Quadros <rogerq@kernel.org>,
        "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>
Subject: RE: [PATCH] usb: cdns3: gadget: fix missing ZLP for ep0 data transfer
Thread-Topic: [PATCH] usb: cdns3: gadget: fix missing ZLP for ep0 data
 transfer
Thread-Index: AQHdgz3x9E8LaO6qr0+S9SXGsTsuhLdMfbqg
Date: Fri, 4 Dec 2026 07:37:05 +0000
Message-ID:
 <LV5PR07MB113544CA50D8EC16544854FD6DD4A2@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261203154939.1039614-1-yongchao.wu@autochips.com>
In-Reply-To: <20261203154939.1039614-1-yongchao.wu@autochips.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|SADPR07MB794564:EE_
x-ms-office365-filtering-correlation-id: ce4f47ee-61db-4c27-5360-08df51d9652f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|38070700021|56012099006|10067099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 6VB4ihrJzCqQiUIZItCnAy7HxN/WGFuj2Aj3efuvKrg3JwfxpE+PgiFyroU6UwSYpc1mNwkF5XJ1FZxGAkEUl/9P57k6BMAO2yuWjyjxnKPsM06pVayPiEymRsTjw0iznodiWIx/UzRo6mbYGYG2sOmxjqU83HPPclh0IjgGY8RS4Crmzfv+fqIQckNXh7LLogAXUPeDIVzzVVDzvbxSkKar1e+OZXEJZxwSrr2+bz6CE3zRHtXxne/lsXT2DQhH5RFNEo7Dbp0n9Lytwg9NACfNQt/9pk1CQldyhJERsmfSghwBu05CzY3mr42bRJfysSnJ5dfl3cU+w/aRib7k/9kZV6Z7+1FpchVx0IELfVSgcaQ/yyaPUQ1SeOyIlL8a7h+gdqtb4JLlxOeDagd5psnbCxpmym/R2+i1n4DAW0ehqARdourqNIOiyG0+LyoyTdE8wBqPXs2+Yb+XLCxfr6SnzVBGJprIfCi83ao08jGP+JZ4f5jlyBsgZ6peJJBpZBVYRWgPVJ0yh1/A/VcgQDziQy/Hxv8jH94zUgs5fa7FJ+dlXIcsmefqsAMnVrh9hmftgXmdN2bvuW+yGO9crLkzz2GCAsK+ewZ67UNuN79I9pLqXTyWQu0CnxZJIiAFqxs2Ie/Eg10yRQ/IlE11A8QLsY9wYS413xEE/7+vSe83kiOwHbcaN+zyFSeVr1VTHDgKQ9PfUu0YDf43aA/s80wVjeFyaErVrIesol1avlk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(38070700021)(56012099006)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?d3dxQytpV2dJbi94QysvbllNRUlyTWp5K2MweFRTNGI5QUEyTUViaUZSWWRW?=
 =?utf-8?B?QWdsS09vdGRTVUEvUnFLOE1tbUYxdy9qV0d0VVJEYmV2WFNBZkdtSDdlWDVz?=
 =?utf-8?B?RzlQeHF3dkZKUWVocWpiTTh3cEhFODgxYWQ5TllaYXZmYVhmdWNyd0dML2hF?=
 =?utf-8?B?RzFOTE5XQkxLZUVwNldobTBvZ3pjQjQ0SHRnd1hQOVlSaGh1Qis4TkI4Ukpv?=
 =?utf-8?B?UWxOVnpIODZLaFVBZ2ppaVdob2prZURNVzVjc0ZWMGI0REw1TjhRR2RvdjVF?=
 =?utf-8?B?RFlrMlF2aWpaL3cxbnNiVi9ISXhpK2svMDAvU08xaFdPeUljNklCTU4xbVNT?=
 =?utf-8?B?endQMElQcHhhYUJUWnR4Q2R1Y3cyUEowK0dtNk9wOSt5a0JCVGU3TVliVHhw?=
 =?utf-8?B?L0tJQVhtMlFFUWNKaVVaaFpVSnRMdUNJRmo5MWhITnlVdjFnLzBweVY1NGFO?=
 =?utf-8?B?N0NKQ05tZVY1OHBHc3ZpZ2VubEJncHcyNDRoYlkyM1NwZG82OTRqMWRYS1Nr?=
 =?utf-8?B?YnVtM0F1SDBZQlRaK3BOb0l2ZWRRNUgwd1lJUmpBc2hNVmdpL3BiRTFNNnRS?=
 =?utf-8?B?M2tLVnVQQ0l1UDhQZkNHK1RETUc1NURRRzlkb25kM0pTN3hqSGpzWWpXdlk3?=
 =?utf-8?B?MEpROGxrUFFiR1NOUDV5NXhyb3lsNFN1Q0NuUTRPR1FrZlE4aXRyczBIVHc2?=
 =?utf-8?B?MjR1VHZjbHpWRTJWbUdIbUVwV2tWdDFNQUgyMi85L3BtVWZCWHR5cTdvR2xM?=
 =?utf-8?B?c0hseTBlVzJWQ0FPMEc0UElkeHFxd2dqaG1iRjNaYjBTd2NESFd0ZURqOWk1?=
 =?utf-8?B?UUNDQ01PUWV2Nk9TazRWb3FEWXJVZ1BWOXFXWFZSY2xOb0tVVVQ5NXg0ZVNJ?=
 =?utf-8?B?SzFSU0ZUT0lOZWFoR3U0ektFLzk0WDV5TEh1Qm16bTZIQkR3eFdUeVVJTDhQ?=
 =?utf-8?B?dkFMbU1VU3ZZNDdxcnRqUldhSmRUUXN3Yi9FYjVkdlpYZ0lEb01SQnhyb2ZS?=
 =?utf-8?B?a1gvL3ZxQ1B5cHpCWUtWNE85UW1Ld0pvd1BVeGZMVjlQRHZxc0cwSUpLbjhi?=
 =?utf-8?B?SlMyb0FPTXRLN0NPaEIzODBLRXFjTHprRy9OdWV4cllZWC9nRGcxdXBQcTll?=
 =?utf-8?B?OGJvb1RlMEdiRWZHajhhRG16dGdTYmZDYmU5Nlo1bXRSRytDTi8ydFNDcWR6?=
 =?utf-8?B?UDE1VHdsZmtrb016MS9OQWRSV2xtbzUwVW13QUduTUFCenFvOEpORkNDSDJ4?=
 =?utf-8?B?a3U4NWZ6c29qRHNUcDAxN2tYSHo3bVpXNy9qN2VmQzIwWkdpbUkrQ2lKWHZj?=
 =?utf-8?B?Q1BxRFhHdzVxUWYzNmo1M09oejhmSE8vcjI4L1dESVVkU294MEgxVGFIbCtZ?=
 =?utf-8?B?a3hGZjVTNmNnSGQwaTRwNlJQVVVEa0huSzBYRFl5aG9ldzNYTGxrNmVnbFUv?=
 =?utf-8?B?amhoVS9sWXF3ZmM0KzhJV0JvWmZOUVVwRWp2d1p4UllubG9Pb2Z2L0lieFdD?=
 =?utf-8?B?S1JCRk5pVjdaK2dSTWhBeXZURzlUQWVuV0Q0WTlkbEZMMVB3WmQrNFZhdTE3?=
 =?utf-8?B?c0cwd1U3V2RmdEdVdzdvbVZtMkkxNitMWnh0Rnp3WGF3TklPc2dmQXpXVVRB?=
 =?utf-8?B?am9oR09qd3JDSWE2LzNlQWVFYXdVRjF2TFJDRnhnVjJyQmpkSEVtdXBzNTMx?=
 =?utf-8?B?S2F3bUVNa05kTFpGVGdyMGJ0VmFVdWxDbThoVzJjQUJtcHVsY09yL1AxTmdx?=
 =?utf-8?B?UGZVNCtSWXF1aENDd2lWNzExZTBiVTJkSW5qUW0vdzBiTUV2WEg0WnJUN2lj?=
 =?utf-8?B?V2Vyd0FGYVcxUkUrWUZDc3YyZXFGWG0wWkVVSUZHMGc3b2NLVmNXRk43VUkw?=
 =?utf-8?B?QThMcGZZbE90REhmd2swd2xDT2VtZ1EzTmVEZmYydzZrY2F1ajlxZGNNQnV1?=
 =?utf-8?B?RURyOTFBQml3RExpbXVNOFdhQWZiOG8zUTNrYzg3T3pwTmtUUDQvWXFHNlJC?=
 =?utf-8?B?c3J2WVhQNFBvdVhzN3hnRUpyenBUU1V5a2tEVTRmS1lzNWNUbDJiUkRHd2R6?=
 =?utf-8?B?OXVzaVZlUnBidkI4Y1VXTnp0Z2s0Tmp4c00rWG9jN2djR1U2S3plc3FFZnhZ?=
 =?utf-8?B?S1VXbnhoL1RVWDhTS3pPb251NWEzcjJCZlZMNktTZ3JtWUtKRWo0OGJhQTdI?=
 =?utf-8?B?VUdoNEZOMVFManJnZFEydGp1MElaL2o3MUczdUI5bEVRazJlblU2U05nYXlM?=
 =?utf-8?B?ajJxRFE3K1lzUEdJdTRMQ2ZHeDhvSjlNTDVQWXovWnR3LzcrMERDNUl6UlEz?=
 =?utf-8?B?aUYrTDVnYlBWLzhyV1pETGVwN2ZlS0s5L2pJdHlSWGJGbXRyREhEQT09?=
Content-Type: text/plain; charset="utf-8"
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
	JztZtKYBAvOt8iIbq4IScvt2g1+ZdCcVMw720Q/rMZhJuZYUoPl/sHcAVhQR27y9DNfqot3WPjAifbshV0Sfug6NNbhqO9wvyza7LKVFuc8S2z2oHXRZX1ZTi1JbtlEBMIZshXzmEQKb4auzkOawy0zNvPlmsLoWKlOUqxCcrp4m882AK1vqIns38jPY4osTmns6ZW/A9lFJJFrg0as1NSo8U7weY1NP8q6N/zjVNDPj1LWcWiYqVykYHE36w0qJBPZ8rvy2u6GE5AxQj9jncnG26PvRxjiQqIf+H/hrPe+GavOd+IAvyfkSyifqXWUKq7P2m9rn3kXqBPUEZbomgA==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce4f47ee-61db-4c27-5360-08df51d9652f
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 07:37:05.6777
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /YoJcHH9AWM4vOaKovxyEIqU9PG/a8I8mGzFSfLN0Jfq6DX3LKANZ+4MDSx5yVfkmuFxj04/UG8EjtWt8BmwFCktyaV3Wa0lIWuRejHGlwI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR07MB794564
X-Proofpoint-ORIG-GUID: HxzPpMceAXudLE2XbXspVq4q-9VOTjF2
X-Authority-Analysis: v=2.4 cv=LbmpeTfi c=1 sm=1 tr=0 ts=6b126da5 cx=c_pps
 a=ar5COM9M0msGq9wDbiNjNQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=Br2UW1UjAAAA:8
 a=VwQbUJbxAAAA:8 a=qu68bWSyAAAA:8 a=3YjIkBAY_Lzk5J0gS5MA:9 a=QEXdDO2ut3YA:10
 a=WmXOPjafLNExVIMTj843:22 a=rzdfeMbXz1BmwJd4iowZ:22
X-Proofpoint-GUID: HxzPpMceAXudLE2XbXspVq4q-9VOTjF2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX1hxTH2kToNPH
 l/HXIVlBEJVSveWQ+OmHOa02CxHVGrpSmMNKxnxHsuDo4cCN4icIEIJyW9qnxwr+XdOtxhuLD71
 Yz/QnQKw+RjO2aEe30gxsfyj4eOu4gLY4UL9Olg33hV5/iBDl4QbWZlxJR3B0Vdm+reb2T+y6ml
 0saZvFZZJ+25+P0sCxWemcRRcoiSj/iC52w/ojKcSO8VSlLwQn5KLPMdC25hsCGZMvupBYDdBQz
 bkN4RgIxbbGnLIPO0pznEdX3pq0e1fqlggPR9lZBlzJ2jGBc0Vu21elhE9jEB9RXp0pWeZK6Vde
 SFjlvbPEn64gVHtkVpia7rndBei+fokgDefoWRa+iTYS28cUsiOad0KDcB748uQQqvB4Fo7hty5
 FRBqKXkLJMTKssikXJteZxr2Q0MqQqpNV9HvelEtq8RRGjMIZcsNxkgkRGJZ7YrArIqyKImfJ0E
 VITYjUgOcrpK62OBjfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX9KU+M0T5rDIq
 trKUo3ABvt+UJSiWQmwuHn9pJUhjE4nrtydcwisk2dhvtht4lB1JvLP1QCUgM9idp/bIwbCM7+I
 +Bdp6ydDJgQ+sk4sAD3kH3H5WdHDVHvDFnECmj41crzW3lUNMzBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 clxscore=1011 adultscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 phishscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040030

DQpBY2tlZC1ieTogUGF3ZWwgTGFzemN6YWsgPHBhd2VsbEBjYWRlbmNlLmNvbT4NCg0KPg0KPldo
ZW4gYW4gZXAwIGRhdGEgc3RhZ2UgSU4gcmVzcG9uc2UgaXMgYW4gZXhhY3QgbXVsdGlwbGUgb2Yg
bWF4cGFja2V0DQo+YW5kIHNob3J0ZXIgdGhhbiB3TGVuZ3RoLCB0aGUgcXVldWVkIHplcm8tbGVu
Z3RoIFRSQiBpcyBuZXZlciBwcm9jZXNzZWQNCj5iZWNhdXNlIHRoZSBkYXRhIFRSQiBsYWNrcyBU
UkJfQ0hBSU4sIGNhdXNpbmcgY29udGludW91cyBJTi1OQUsgdW50aWwNCj50aGUgaG9zdCB0aW1l
cyBvdXQuIFNldCBUUkJfQ0hBSU4gb24gdGhlIGRhdGEgVFJCIHRvIGNoYWluIGl0IHdpdGggdGhl
DQo+Zm9sbG93aW5nIFpMUCBUUkIuDQo+DQo+Rml4ZXM6IDc3MzNmNmMzMmUzNiAoInVzYjogY2Ru
czM6IEFkZCBDYWRlbmNlIFVTQjMgRFJEIERyaXZlciIpDQo+Q2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcNCj5TaWduZWQtb2ZmLWJ5OiBZb25nY2hhbyBXdSA8eW9uZ2NoYW8ud3VAYXV0b2NoaXBz
LmNvbT4NCj4tLS0NCj4gZHJpdmVycy91c2IvY2RuczMvY2RuczMtZXAwLmMgfCAzICsrLQ0KPiAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+DQo+ZGlmZiAt
LWdpdCBhL2RyaXZlcnMvdXNiL2NkbnMzL2NkbnMzLWVwMC5jIGIvZHJpdmVycy91c2IvY2RuczMv
Y2RuczMtZXAwLmMNCj5pbmRleCBlMjk5ODlkNTcuLjIzY2ExYmIxZiAxMDA2NDQNCj4tLS0gYS9k
cml2ZXJzL3VzYi9jZG5zMy9jZG5zMy1lcDAuYw0KPisrKyBiL2RyaXZlcnMvdXNiL2NkbnMzL2Nk
bnMzLWVwMC5jDQo+QEAgLTQyLDcgKzQyLDggQEAgc3RhdGljIHZvaWQgY2RuczNfZXAwX3J1bl90
cmFuc2ZlcihzdHJ1Y3QgY2RuczNfZGV2aWNlDQo+KnByaXZfZGV2LA0KPiAJcHJpdl9lcC0+dHJi
X3Bvb2xbMF0ubGVuZ3RoID0gY3B1X3RvX2xlMzIoVFJCX0xFTihsZW5ndGgpKTsNCj4NCj4gCWlm
ICh6bHApIHsNCj4tCQlwcml2X2VwLT50cmJfcG9vbFswXS5jb250cm9sID0gY3B1X3RvX2xlMzIo
VFJCX0NZQ0xFIHwNCj5UUkJfVFlQRShUUkJfTk9STUFMKSk7DQo+KwkJcHJpdl9lcC0+dHJiX3Bv
b2xbMF0uY29udHJvbCA9IGNwdV90b19sZTMyKFRSQl9DWUNMRSB8DQo+VFJCX0NIQUlOIHwNCj4r
CQkgICAgVFJCX1RZUEUoVFJCX05PUk1BTCkpOw0KPiAJCXByaXZfZXAtPnRyYl9wb29sWzFdLmJ1
ZmZlciA9DQo+Y3B1X3RvX2xlMzIoVFJCX0JVRkZFUihkbWFfYWRkcikpOw0KPiAJCXByaXZfZXAt
PnRyYl9wb29sWzFdLmxlbmd0aCA9IGNwdV90b19sZTMyKFRSQl9MRU4oMCkpOw0KPiAJCXByaXZf
ZXAtPnRyYl9wb29sWzFdLmNvbnRyb2wgPSBjcHVfdG9fbGUzMihUUkJfQ1lDTEUgfA0KPlRSQl9J
T0MgfA0KPg0KPmJhc2UtY29tbWl0OiA0ZGNlOTdjNmMyNjU1NDQzNDJlNzE2ZTYyZmQyNGJiYjIz
MjU5MGM1DQo+LS0NCj4yLjQzLjANCg0K
