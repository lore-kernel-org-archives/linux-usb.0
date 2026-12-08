Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796690073;
	b=Bx6QCuHwrYFv/RqjMYdirr1KztLfOguirxttFwgte5fef5uulyVcNO7DGChEAATtBGKq
	 3jh1vMs/X/7mz3Y5WpuKp9lIqa+0y0EZ1//Rr8Ovqz5OvpMEvzxJR7Z6Q6GVuR3m+r4zu
	 beYeWg+/UEUeOnRr0tXg07iSvks0+Ks66QFpYdrjtG9VSJIs+FSRJZpbkEOsLBeL4PJn0
	 kWU6WdTrDq37PW2xsgxhogeoBuyGYcyxghH519JyXAyNDEH4OerCqh24EkEB6ApvqaCrd
	 fzEAcNdul6w0EBjZkKMRczogHXCTqfmRDPXm/wd8rTn1/Dm7zK7LDpOnFG2nQdC5uMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690073;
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
	bh=bWchiJNoXCrZHrnmNGzyteMygoadnbY4hW8wVxGc6l4=;
	b=sDbKKI6KXEZLNso2pSNxBOg6ZIBDK5M47KDFfQ5BqGqiJaSoVjK5Gt7S5GX8HKKfvwOQ
	 y2lWeo9UmamW5eG9OkA5zChLFaTS5R9i5NFhcFuEexJAtZJET7IfCjmdlOEmfRCrw6jud
	 Zu5FsvoLoFYweaCd/zaRpo1RBF1t7SxA5FjuavIJyIBIxgEMiAHTBLsKWtgXVIdZjy2n6
	 oaiOzQgAgh9XvB/IVPXmaorU9MU55JJZdr1gykY+9YlbhUgjnqVgY8k3StEYCRMwrQGC8
	 /MJS0BXs/6LGXC5OfWBXSdFyxUEMyUS5+pgttxPkJlGqghWJ+SMIzGy1XbTWloOcXWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Tt7HjxUV;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=DYMu9xnJ;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Br76vqVr;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63463606A68A;
	Tue,  8 Dec 2026 00:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63463606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Tt7HjxUV;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=DYMu9xnJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Br76vqVr
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUHdw3941694;
	Mon, 7 Dec 2026 16:34:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=bWchiJNoXCrZHrnmNGzyteMygoadnbY4hW8wVxGc6l4=; b=
	Tt7HjxUVpG9aBEDgq0tyYwSVFr5Cin+6feitVhhL09aEKD4dHCjCeqyahnBwC44A
	3Acyu8TPOW4LAFflyl8vUxKfwGHwUYZc8LVytzeLt7u4XqERwDPq8KRcRrrqgCMJ
	mp/1vp6gP6YSxiz6H/JHYGbGTg54Ox1vRd3v9n/kqrcyGQECXpya9Str2t/Zxgd6
	I4Q39IwU8nDFHINwvVE4nva3lCjPdPMLk5fWloco7vM1oyzkyO793Qa56nVKYDvR
	ozwu8/zNeTG/i/fy+XLUBN6iwKx1SI+KbIoGdoQfuvsR7F6J+h34P9yFr+EJTxuD
	UqGgPSXlVVyvNTihfdZsmQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4je187jd1r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 16:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796690057; bh=bWchiJNoXCrZHrnmNGzyteMygoadnbY4hW8wVxGc6l4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=DYMu9xnJT5ADH0LjHBx8DeU0Bx01R5KG7zKM7VR9j/kZxWPUB/a/A+uxUUmhQXGGZ
	 VUMGS2Bub8vCvMus2hXOkZzJ40lgac2K0YCpm/PZUYqe+UB5Go/zDMLMYs4suVBkEm
	 QTGTVDpqS+JGkjQKuzkgKaz4x4dk89Qq/1O6BTL/E5YwixMbCzjDnrmiLSRjq4BcS5
	 rb7PAaiGf+w2nvpfq6QfQ9nszAwD/A1DstKJwngNzV467u/qMOGVqx3QJJIZ3UR6X6
	 Pu5lXy6kNwhgkfeyMSAPV9IW8MCkdj9CEkobLbr96tVSYwCxK9BNsOROVUQs84SWFA
	 yclA8LgCZdfGQ==
Received: from mailhost.synopsys.com (badc-mailhost4.synopsys.com [10.192.0.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id EDDF44014A;
	Tue,  8 Dec 2026 00:34:16 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id C7A06A00A8;
	Tue,  8 Dec 2026 00:34:15 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Br76vqVr;
	dkim-atps=neutral
Received: from BL0PR07CU001.outbound.protection.outlook.com (mail-bl0pr07cu00107.outbound.protection.outlook.com [40.93.4.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 5E91E40189;
	Tue,  8 Dec 2026 00:34:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzOXSp6LKn0PDYNDussm2WuYE6tPyXSe35mir4i8/53JqdJ2dI1GzCBx+wLRxslfPlfjcVumbndfHombVYLLougnDQpyDQ74m8XYYJBroT6U7TuFGNodPzZkaN79Wrrr3Zhltmqm8Y7n/0672FrahWgbeGkKMgLW/aviqvOry0LA3cpPlO9vNW1TGL2XFGTgP5Okc5kDJjRz66sLEry01pRMQHTs56LloyFLxeXihIID4EyMVpQSo12hC/jh7/eJpw7P+ThWLJpFxtZ/K11bwCIzeyLbOHyju6XfQeEO55OcaNlQvYuLyQ+59eV+rfzhskZZWG65AgC9YF2/ZYvLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bWchiJNoXCrZHrnmNGzyteMygoadnbY4hW8wVxGc6l4=;
 b=yOmbhP5ygiOPx6/U/ov/Sw/Vx4XLPTtw+hTdX+0pIgLKUnqFVnbBJcRqW5DFBy80S9CI8oYNi8zsKknYN6MGRt7k1FuUV4WjNGDhGj4MLs+lSICGq44SRBue7uGuPtmKukAStBTffyHC49Rxd0JKA0/DX8Yv/6ISKfr71yrQdFEB9vjiMx203uVdfP12G9WqgsN/i3zbqB7fqPiP6Wsr6eWrIq/w8lgI+/ZfFR7rwkDPK48/XO7L0HpfbNqT+aVosrNfvIos0JYCbxaPJB83UZC2q0nyJxby1GxonQL+O1szXK4lJffOyoER5vMsuFW9/z93gL1cfxc69IPpGCqcCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bWchiJNoXCrZHrnmNGzyteMygoadnbY4hW8wVxGc6l4=;
 b=Br76vqVrIo6FTmmNusWamN6WQAsY8ywtzxUwG4V10yX7DYbUoxdZxsu+kWkTqB/pPogTHzjkZEXS0R1LgYevjelzx4rHHoHbHLE3OCbI25jqot7CUPandD5W/RVHDpNhtu0bAsTYkxGHtKh4PZSF6s5onRLSRjvxd9yJa42o9Ss=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SA1PR12MB8163.namprd12.prod.outlook.com (2603:10b6:806:332::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:34:07 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:34:06 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Inochi Amaoto <inochiama@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Minas Harutyunyan <hminas@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Felipe Balbi <balbi@ti.com>, Paul Zimmerman <paulz@synopsys.com>,
        Dinh Nguyen <dinguyen@opensource.altera.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>
Subject: Re: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Thread-Topic: [PATCH v2 1/3] usb: dwc2: gadget: honor pullup requests in
 core_connect
Thread-Index: AQHdcaGi9VmLE8X/DkmVgRzGyhTpvbdNZLcAgAOF9ICAAYmvAA==
Date: Tue, 8 Dec 2026 00:34:06 +0000
Message-ID: <axdQCbpinUYgIExf@vbox>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-2-inochiama@gmail.com> <axMRKl7Cmflc4dmh@vbox>
 <axYFtYRjhCMj-9gi@inochi.infowork>
In-Reply-To: <axYFtYRjhCMj-9gi@inochi.infowork>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SA1PR12MB8163:EE_
x-ms-office365-filtering-correlation-id: 211eb1e2-7eb7-4dd8-5df1-08df54c2f7e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 XDvf6aWtgE/fiAgNXPSVzZ3Qef7KWjkfzMlCU/ElssgS8/9pQnZd0o913Z92gx2cFx56n8ySSV2JNVjzp6+h2xdklJ1KkvpFcDXVisLJqwR7xe3CGuzZMwtHqMOKHejKb5CQukX9DBLm0NkSg22qZV3hyH8qxdiP3tUfwl/2MbX7ViIyZm/Tn6xFFNjh+A//p89VOuPF2dlmjm9aW3OwR5RFQDL0polK3A5YprRNamqDXrn3oDS4P9iONaUx8pPEi4+rIkxPoXObexPJE9CmKAFyzHpJASeaDVE3MrNQbfMLewLom7VbGe0UYt5IpU+DoFZVj8/OZdMgWA9VtBq3ZmONSlkhXC6pAilH83wBBImNkmGjvuTGv1chfVSbQhyYN4VnQkPhHmHvmmdv6/GSEM0Ych6cDBGfGu3dcgOJV0m1mOqy5eUvFpMf/08yB9FVRg6ML0V/INrjMxCP+460WIu479ULbWSQBp/MLiXxoiRfZ3/QKPDi/naOPx0Y1QR84+hiBhG2XN7BpL2KnYa5J53jIRDAZZJuR7mvebHz0DN2Uwt7qRIgk+RyqkszROZzrBssW06s+moRZ6k1kx0R60Vue45oKBNTrwMwbYAuepUdfYsnW7Daus7z1TBMFOwJOqWLbnKIFZHRebLT4yW9bSr3auiNXLm1E52ZSpmk0bmC9F7LsioLwqyqYFTuldK6LedaFU5yGhaBStA4+ZdJM9hIYIhDT8wF5LM+Yyde1p0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MitSZ1IzSkNPVmRlb3NhRkowVURHOGhOWXBOY05xdUc2aWxYcCtJSURWZ0J1?=
 =?utf-8?B?Vmt6K2haZitGWGEyZzhxMnZwS0l2YTczM3VJY0Z5K2NtdHlraVBDN0JkQmFo?=
 =?utf-8?B?TG1qa3c0Wi9Qc2lsVVpJRDVKT0w3Ym1SMW1JbjFOWUJYNmpFVnkzWkRxTnd0?=
 =?utf-8?B?b2FmVjFQL05XaldrQ3RrRTN2MmhxNzRxc2QwZzNwRjVXR1hyQVFYSFI2MzhP?=
 =?utf-8?B?SGFUZzVuWGNldnNoYjJMSzBWc1lZaGRqOVR5UEdtMHk0K09qdzVlQzRZYmpY?=
 =?utf-8?B?OUI1THdBWE9DWnZBbk1XcHdYcnBNUS9WOUIrSHdGKzRiREp6ZXV2REtiSWYw?=
 =?utf-8?B?T0FwMmx4SWhZbFQ4Tmx0Q05SNGJra1R6b1kzUmJUL2tuMXl5OEdtUHhLd1pN?=
 =?utf-8?B?Tis1V3paWXNQbFRYVUhPbFJMekdTdGM2SjZGTmk3d2N4YytPSCtRVTlCa1ZK?=
 =?utf-8?B?cXBCTWp6VnRIY0pzSnNGTDNrdWI5Ri9pZG01Nk9UVEpqSzdrNzhQbE1OemVH?=
 =?utf-8?B?aDlpcXlYakhhbkJ0TkZVKyt4Rmx4d3IwQnFTVGkwWmlQZlJGRnFvdXlOZTRO?=
 =?utf-8?B?b2hjR2o1bTlPaVlCTXdSN3FIODA1ekZIbE9mZnVOY3BlcEVHeDI3MHZLRFAr?=
 =?utf-8?B?UGJhWUxpTFp0akR4azRKbUI4MU1ZZHFCcnlVUU9LNVdQY2pOSDFlSG1CU0J2?=
 =?utf-8?B?UUo0N0lWOGFhODlPeDMvU1MwZXNPVDc3RlRvOTZnb1pNUDVQRTJaeGwvczlS?=
 =?utf-8?B?aG5jM0RFZlNpYTVZenIyVE5kMkxKZ1JjaEFwMWlsQzFWem9GcUxwaUR3T0tN?=
 =?utf-8?B?YTVLMzhPa3FxdHNxclpnK2ZDdS9yN3kzTW9UOVlSeFBVZFVzYndteGdhM05i?=
 =?utf-8?B?L0M4Y1NONWQ2Y0dwQzFYNkNOdXdpRHhhWkFPTU42RGorcVRWVWtMazIxLzdL?=
 =?utf-8?B?UW83TWc0NnNrMUgxV3h0b043UE1OVjRLOW96NHNSdDNkaDd3dCtmQ2g4bmhr?=
 =?utf-8?B?WjRCRDRyVHZLMmpzS2phYWlOWTZtU0pRRFZlMFhqUmozS2xDUDkrbHE0NmMr?=
 =?utf-8?B?ZjRXNFhBbjIySkpjeFVWMXVHaGVjTVZKMSswNGwrVXBZMEhmUUFTU3dZRmRW?=
 =?utf-8?B?UmtYNS9aQ0ljemY4R3ZSSG9CZkdpMEp0Zkp4QjM5THNQZUFzU3ZWVWJobDdP?=
 =?utf-8?B?MytDcnRNMmZ6MmdIN2Jyb0JFTnhIQXVDSnpZN1NvWTJlY3piOXZiY21kbGRB?=
 =?utf-8?B?VkU4VTFLc2N1anEwM1d1dVZ2VUt4NjJDcVJvOE9wVHNvd0pwWUFqLyt0cmtS?=
 =?utf-8?B?Q0tya0NpNlcxY2wwcVk4MTNNNE50cXVwcGkzaU9TMmgyVUNrREcxR3l2WE1i?=
 =?utf-8?B?YXUySXYwaGsvRjl2a1B3eDNQRVI5VjFwNTdyUHJMdFhKUWxYYm41VWxCU3ZL?=
 =?utf-8?B?eG1TVkFTeURmRmVVWEE5YzNJQTRtd28vaFdad1hYeSsycGxLbm5UaFYvYlhz?=
 =?utf-8?B?QzlSbWVuVU5ZQWlpYjFoMmlqbUZwamt5Nm5UNUpBWmVUNXVzcU9SV1VTV1RQ?=
 =?utf-8?B?N2U2S0xUWmZXREdoUnFVd2RtTmNaSTIvK1dhd1N3aEUrL1orNVdrTHJzTHJS?=
 =?utf-8?B?UHNjeEp6L1VSN1V2VndXd0Z0OTI2OGNoRUJheHBTMXpMeCs2ZzJtRmJoalRy?=
 =?utf-8?B?QXEyZllYcWczU0FoY2pmbnRrb2JOQTFpa0d3Z2czY2dkSmJ4MmdQZFNFcGVz?=
 =?utf-8?B?SW5KNjV0TEd5N0lST1lJTGNsSk5Hak1PS2NVNUgvV0F0QjJlNHZ2M2FzS3Yy?=
 =?utf-8?B?N3dGRExyeS9lMEs2STByZXRGcVZIMm5WNHgwSld4Vi9EZng5VEZLU21pSTY4?=
 =?utf-8?B?SzZ6NVhSeDN0OTg1QXVsQ1ovcGlDUnFGVjJmNHoxWEYwQkt3K3lTUE14dDRh?=
 =?utf-8?B?SnppaXc3TjQyY2pqSSt2VHBJQnFoUkFnYmRTWnRla0FDL3pkWm1SUFRKbEpF?=
 =?utf-8?B?WjVjdExRUjZwd2wwUHduS09BOXo4RUM4T09YWGI5Y3hDTGlaNjBUZ0F0dytr?=
 =?utf-8?B?UXRKT2hGSGJEMEFsRzBQaWR0U25rd1E4bFRNVDRhZURiek5UbVFHdVgrZVpP?=
 =?utf-8?B?cWFnQWhiZTFITW5CQlQ5bUR4Q1d1TnBHU05sdnJLN3VGQ0RRT0U1SGNmVlA0?=
 =?utf-8?B?VWtKRFFPZjJFNmxJc2dvRzZ0RmtFb3Zpakhkd2pEdFRxTkJmd25aYXRxNEhr?=
 =?utf-8?B?VktzdXJRSVo0QVYvaGdWaVIzdUo5d1dxb2duZEdjdncwL081TVhuQ3VoU0xT?=
 =?utf-8?B?ME9DWmw5dExZVmsyWER2T2JUMHlzMGtQQXlFUGNIc21xZGw4Tm9Ndz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6A2A08E3E752C3478EC67438986606C2@namprd12.prod.outlook.com>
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
	on2/sZkSHF4SWloFLUWUhfIhkNoD9ZJmp2VDHmvj/MAE0dQ8WnSNZk0w6OihygaslnIuQUum4Skb74KNy1OilclcTJUaDEcGjcEtNQtaMigcJuzdgVHK/yZ7gI8Wb4AavLAM5S4W90R3YT72KdzDmuEeq3LL7pTcf6xarGJdxqx9vpQrZBKG6vTM2kNmwuYSOKZVxrj6FdPBeMrCY7COsCEFYWGlB++Id2QRRub+w+z81CrDrGKUY1OXAOioGJJ/HbCsOz8OvXmcKA1IqLiseOZBO7HWmMTHKgwCBUusuPOnhN3odVDdoLQm1MdtoufiV51lofVs7mWbVJya21LQBw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vVf2m8uxmHnmex0vTMpTqMYDGnlWfBeIBYHaW7OFp3K1ZOL+Tjy/cO1hYuXntggllgrQWvHkqEzYOtWfbF9HuZdooYbw8hf0QnL1U2ESgzw0W+rgyCFjDoYe6OphueIaU5XvgQWOjTqs/5alyeOw/D0xaZVGzC2xRY4NxuMflbIwh2p9U/TXbau7JMbdUB1y9P9nGrVnsd+6k/qQ/vPaK1gBhhHAMCC/e2SbuT8dnjsBR0Ep+wqb6oixEt6vzSRxDpLd5tJ/w1hj9eWCyxYdAMvs9kvh4pnjg8Riv1C+u9gtRqKCyg5MEwu+vSwl+EhWXRL4ZgG9uAfdxlmzM7h4ZTqcUN02l/oTMnk2AfACRLmd1z/2UiPGAnMnSe+e6rirQzokufWRgNYYrMu8h3BrrQIRUWKxNavT5OtNuPqsZufLlKwi2Sq3JyGwhGBlbBYrEIkozzIFkz//nP+l+qoiplL6vMGiLk3ulQzWXz7DJZM8r9I7G5zQ0PJ9RZlTUHc/+5eH4XVYZVRZGTayjr32j30JNhr+1ciGSSEZl8Y5IvaoVBCCTW0FlMsj1mnzEcJnol1lwBL/Dqh4Aiy1t2nHGWB+TR/lu9VHh4+h4QpQFSd+bazSCNo+X/nRa9Y7lgQ39BO57PgleU1k/UKIyopuDg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 211eb1e2-7eb7-4dd8-5df1-08df54c2f7e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:34:06.8522
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gg2vhPnH/oFU6aftrwhUL+EwOdfbo1OF9IOVvSYacacSnIV0LsEjukajAmcFUelmPMMnQdt1GpStcTwTRVRxDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8163
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMSBTYWx0ZWRfX93qAX8b8HSVP
 fnHiXq3tbyMQidg6JhyEZQQEBBsyvWatM49m6ayoxN32ExgkRBX3YGS/4DxCr0VZboL4Jpbj/w9
 7JXVzvbVslGdC2n3umjxbnKnPW+LfrE=
X-Authority-Analysis: v=2.4 cv=SqkFe/O0 c=1 sm=1 tr=0 ts=6b175089 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=pGLkceISAAAA:8 a=jIQo8A4GAAAA:8 a=e7VPP5GhX9G3kKV8IAgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMSBTYWx0ZWRfX0MWKRmE7dehS
 Ff/RwHfjTkeN3UhDxXERn81xjmBehLaa64YAm6Hq/Zi5e3ex/xnLJZjdY70mot6SSynFvl/XxN4
 8ZHYnunk09pbYqBKobXg0uap3/dAAKTkikwjPUj+N4jZpb18dyp+TiqCVmCdA7mFdk9i+pJPFr2
 FMwOZe0EzcsZZoHhFlUpvmeqlt5ssgt2Jh0lNbCE8ZG8svWhH9FG60DVtlP1BQMXdMDtSQCmDem
 iR56DRc/AVu5M5/ysHTp2AE95vI9HHfuIK3p7cOGaIGf97Mo7uLjUWagWEFwrje6TTQ1m4pBVhO
 vxf9fj1dWh8t+/uUEN8D7B7TXp7poiS18b4A6FD4loOl5txgUxqLf9/pxVE9xotGNFoY0RjpIgQ
 9vpVmRFujeWutIhYa6J/PQL5oP17Enc3yqas6crMv+1sefly7r4p0bkym8TwgqX2bS5TtnXWOhM
 ZY3gwFwXNc42qdBsWCg==
X-Proofpoint-ORIG-GUID: nB79oX2m1aqL83AU1hLMvALHzERweptF
X-Proofpoint-GUID: nB79oX2m1aqL83AU1hLMvALHzERweptF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0
 phishscore=0 malwarescore=0 clxscore=1015 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612080001

T24gTW9uLCBEZWMgMDcsIDIwMjYsIElub2NoaSBBbWFvdG8gd3JvdGU6DQo+IE9uIEZyaSwgRGVj
IDA0LCAyMDI2IGF0IDA3OjE3OjMwUE0gKzAwMDAsIFRoaW5oIE5ndXllbiB3cm90ZToNCj4gPiBP
biBXZWQsIE5vdiAxMSwgMjAyNiwgSW5vY2hpIEFtYW90byB3cm90ZToNCj4gPiA+IFRoZSBjb25u
ZWN0b3IgSUQgd29yayBpbml0aWFsaXplcyB0aGUgcGVyaXBoZXJhbCBjb250cm9sbGVyIGFuZCBj
YWxscw0KPiA+ID4gZHdjMl9oc290Z19jb3JlX2Nvbm5lY3QoKSBldmVuIHdoZW4gbm8gZ2FkZ2V0
IGRyaXZlciBoYXMgcmVxdWVzdGVkIGENCj4gPiA+IGNvbm5lY3Rpb24uIEFmdGVyIGEgaG9zdC10
by1kZXZpY2Ugcm9sZSBjaGFuZ2UsIHRoaXMgY2xlYXJzIFNGVERJU0NPTg0KPiA+ID4gYW5kIGxl
dHMgdGhlIGhvc3QgZW51bWVyYXRlIGFuIHVuY29uZmlndXJlZCBnYWRnZXQuDQo+ID4gPiANCj4g
PiA+IENoZWNrIGVuYWJsZWQgaW4gdGhlIGNvbm5lY3Rpb24gaGVscGVyLiBTbyB0aGUgZGV2aWNl
IHdpbGwga2VlcA0KPiA+ID4gZGlzY29ubmVjdCB1bnRpbCB0aGUgY29udHJvbGxlciBpcyByZWFk
eQ0KPiA+ID4gDQo+ID4gPiBGaXhlczogNTEwZmZhYTQ4ZWFjICgidXNiOiBkd2MyOiBJbml0aWFs
aXplIHRoZSBVU0IgY29yZSBmb3IgcGVyaXBoZXJhbCBtb2RlIikNCj4gPiANCj4gPiBDYW4gd2Ug
Q2Mgc3RhYmxlPw0KPiA+IA0KPiA+ID4gU2lnbmVkLW9mZi1ieTogSW5vY2hpIEFtYW90byA8aW5v
Y2hpYW1hQGdtYWlsLmNvbT4NCj4gPiA+IC0tLQ0KPiA+ID4gIGRyaXZlcnMvdXNiL2R3YzIvZ2Fk
Z2V0LmMgfCAzICsrLQ0KPiA+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkNCj4gPiA+IA0KPiA+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzIv
Z2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9kd2MyL2dhZGdldC5jDQo+ID4gPiBpbmRleCA2YzhhOWYw
NWZmZjAuLjVjOGU4NTQ5MzI4OSAxMDA2NDQNCj4gPiA+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzIv
Z2FkZ2V0LmMNCj4gPiA+ICsrKyBiL2RyaXZlcnMvdXNiL2R3YzIvZ2FkZ2V0LmMNCj4gPiA+IEBA
IC0zNjY0LDcgKzM2NjQsOCBAQCB2b2lkIGR3YzJfaHNvdGdfY29yZV9kaXNjb25uZWN0KHN0cnVj
dCBkd2MyX2hzb3RnICpoc290ZykNCj4gPiA+ICB2b2lkIGR3YzJfaHNvdGdfY29yZV9jb25uZWN0
KHN0cnVjdCBkd2MyX2hzb3RnICpoc290ZykNCj4gPiA+ICB7DQo+ID4gPiAgCS8qIHJlbW92ZSB0
aGUgc29mdC1kaXNjb25uZWN0IGFuZCBsZXQncyBnbyAqLw0KPiA+ID4gLQlpZiAoIWhzb3RnLT5y
b2xlX3N3IHx8IChkd2MyX3JlYWRsKGhzb3RnLCBHT1RHQ1RMKSAmIEdPVEdDVExfQlNFU1ZMRCkp
DQo+ID4gPiArCWlmIChoc290Zy0+ZW5hYmxlZCAmJg0KPiA+ID4gKwkgICAgKCFoc290Zy0+cm9s
ZV9zdyB8fCAoZHdjMl9yZWFkbChoc290ZywgR09UR0NUTCkgJiBHT1RHQ1RMX0JTRVNWTEQpKSkN
Cj4gPiA+ICAJCWR3YzJfY2xlYXJfYml0KGhzb3RnLCBEQ1RMLCBEQ1RMX1NGVERJU0NPTik7DQo+
ID4gPiAgfQ0KPiA+ID4gIA0KPiA+ID4gLS0gDQo+ID4gPiAyLjU2LjANCj4gPiA+IA0KPiA+ID4g
DQo+ID4gDQo+ID4gQWNrZWQtYnk6IFRoaW5oIE5ndXllbiA8VGhpbmguTmd1eWVuQHN5bm9wc3lz
LmNvbT4NCj4gPiANCj4gPiBUaGFua3MsDQo+ID4gVGhpbmgNCj4gDQo+IEhpIFRoaW5oLA0KPiAN
Cj4gVGhhbmtzIGZvciB5b3VyIHRhZy4gU2luY2UgSSB0aGluayB0aGlzIHBhdGNoIDEgaXMgZ29v
ZCB0byBnbywgY2FuIEkNCj4gc2VuZCB0aGlzIHNlcGFyYXRlbHkgd2l0aCBDYyBzdGFibGU/IE90
aGVycyBJIGd1ZXNzIGl0IG5lZWRzIGEgaGFyZA0KPiB0aW1lIHRvIGZpeC4NCj4gDQoNClllcywg
eW91IGNhbiBzZW5kIHRoaXMgcGF0Y2ggc2VwYXJhdGVseSB3aXRoIENjIHN0YWJsZS4NCg0KVGhh
bmtzLA0KVGhpbmg=
