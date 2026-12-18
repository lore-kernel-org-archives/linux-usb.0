Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797637637;
	b=m0MMPIJYJRLWqJ4LbfuggcM6qHdDnY/s+6qNgUgbxvoZ6DDC6qUI8VrsmqM+okQjw/sI
	 ynBmsXsjgyx+zCx9ARhUb3JzWLL2Lj9OTswq4/jvx6NAzj4LjpOFq2t7RiihUdzUVIRoI
	 E57lK3QtTecmGTqJmf46hDNPgbpEh6ysNHSpYTlHil0ZmpFR28/QOWOzNKnhEA00jUdZD
	 85fODKAjwKVbIYrX9LSba/oiUq63B43LR5kLzUTohwRcDj49OPgukk+M45I190+tqgxdr
	 vaM2sl6mM+eZ8DbfRKrPEfv8PmICAGvI7Z6KiixWEx9JYHgxX0Ee72AQ52NWD768kGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637637;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PrIhaoWGPJfHJy1HhTdyLxOadDdHT5cXzVgNog65sRs=;
	b=RbYw4Cx2l86uuh+HVkhbrLdLRVk1pXZmF4e5iycepekW8ntJhKwFhrZLHvpB1RFooTPP
	 yoGCOUVhYnIrEzVbwJl1cv7QljKNhnms8/7WgN+x6e9v0xDugtnork3FfqGWYYeG2M1DU
	 JRClQZZCEGfLqjYIgDEWjEvhIAeqDpHsiDILysgAS58iLsN3ZHO/B6KDMl17rwTwZxx82
	 c9z3/b2EXiCMzbwqf2GUIGO6XIDwAb+5FLgTLMY4+GbsKnJl3BgAtQAaolWZFe9xKu74T
	 FpVxnszm+b9y9L8+/14cHHCNplfN/1DXqy7mcb39Btsbkt8DCEliqoFXW7BuUPGe/CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=RU0vnh6n;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=BOfzRXsu;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Zi4mneoI;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F362606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F362606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=RU0vnh6n;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=BOfzRXsu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Zi4mneoI
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINTdqe1524478;
	Fri, 18 Dec 2026 15:47:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=PrIhaoWGPJfHJy1HhTdyLxOadDdHT5cXzVgNog65sRs=; b=
	RU0vnh6nSG8o2I/vMzlY+BXC7WK/szAHjhksIzi9vND1iPUPehUS7uGeCQXSNJ+y
	UBgz+gDhpi9Qs2RPsJV+7m2u7KENslnAi8PNH8rjxhtPMk7oqqg1+kZ0KJPNYi3i
	antf3GhsDjbH5CRb2SFX5RAt3K6i8s02gByGIyZwOCgg04y8WMMa23xNhMhEeOOS
	KLLPIddnu7Iv+gcRU40+WXVdB0idjWrJ/f86+HNkY+NyNQDcgsuR5sDw9kznNEed
	2DAOS9D5s/gpX45H2JJb7TXmI5SW3H21OwEYt4lLFqWV/SZ3Ea+gwjnNS/hZXlx1
	BzYtaHYajC4U04Lae9txug==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsjqxq0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 15:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797637631; bh=PrIhaoWGPJfHJy1HhTdyLxOadDdHT5cXzVgNog65sRs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=BOfzRXsuGBvGhyJUZmbVRXMJ78Ztphg+05zhWfqBXyxepb0xDtzeb/cMNO7vrUlUT
	 YGCKlIbQn3ZWv4C7gR3x0nxuksizsZL2nui4AierOTbeg574OOmjWduzXh7jHLxGxQ
	 I0ehs9FIls+h0Bm5aFy3WIQiS1UUYqQpTW6La/8pzV/tRPfXVsTyRPgagAyokhOgRF
	 RyHEzjxeOg+laotNzWM7vOlC1oFnhttX4wQWtFoaC4tfeheF8R/GQefyLTeGdXMLAB
	 rbyyt9AAtsw71yqYwzeBqWZtfu4cMaYgfLpdSKMRaI0XkKn4wYsaEnjgxw5Ka03JSZ
	 nD6p1rJl204Iw==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id CC343401A0;
	Fri, 18 Dec 2026 23:47:11 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 7D084A00D2;
	Fri, 18 Dec 2026 23:47:11 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Zi4mneoI;
	dkim-atps=neutral
Received: from BYAPR08CU003.outbound.protection.outlook.com (mail-byapr08cu00305.outbound.protection.outlook.com [40.93.1.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id DEEDB401B0;
	Fri, 18 Dec 2026 23:47:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvG/aqTveKuWYWX9VRUSWiss/ssOqEuSCXbZtMJ8FSqTUVRyPn8C9UzMm+rBRJDiE3tHz9Lw6DbikjSBDGUQ+xVpY1NNTGb404lUjOHo6L1vHeSUAZZ5QpbVoQ3GZkw5WPiqhJ3BzEN5ot3C2lKysPRERanDHMPgSQhiLAtR68Az8I/50RQqjEJ32Jiz8gXixO90qzSDd767PgtWIt/dlKSl1rqVK9GzxxhOWgSO2QBbQN+gBOp2oKf7+LURwPO3moZiRQoB5Jeo26jNL7ViWGNnx7rquW38a8PBlUOtB/jsyDhs6hvjdT9eLxrESxDVFVultB8ZEuk1DjwdHCnwCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrIhaoWGPJfHJy1HhTdyLxOadDdHT5cXzVgNog65sRs=;
 b=SO2crShP+K2Ct/oFAhNEZFaQ+RnySGH5HE1SbVPV/81+PKuTqGjf2n9f5Jc5pkJN2DWHUL5tWw4vC1DtC+PtXZnyk7EV+ac2bcUQDC0fY3hwqCgVzJECUCuZnYJ1kE28JLO8KqKamMzAde6AQaaqiUoRNj4Nw7B4r+qxA+4FjVOxPoD1PvPiP+DF6s411Z1QaMTzpfCTm4aUDFDOBAKOf77j366fgPvshz3Wcru+Tt19JD9kXS7eZP+e039EXGR4gIg+hOCa/ZU1y7xXSzyayhjR9Hny9lPXCjfnBa7kTzqkeWR3rE+c1mS4QQtLt0/v+2FpS/LyiALZpTJAYuKFew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PrIhaoWGPJfHJy1HhTdyLxOadDdHT5cXzVgNog65sRs=;
 b=Zi4mneoIngI5RckmXmZUV5d5MXFL6eWpyc0Cm94UzGzv8bbeuD2tNczoWvJpanEASztufGTdaakZw5RohK8L3r/vfymgmTItkFerFhZN/NMQX9WJTZSz0HbQf7OYvq3HNUO8Q92ThS+sBWABtTfoJPtULEB6o6eBFuUmAX0yzpQ=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB6319.namprd12.prod.outlook.com (2603:10b6:208:3c0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 23:47:03 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 23:47:02 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: gadget: Check for EP0 enable failures
Thread-Topic: [PATCH] usb: dwc3: gadget: Check for EP0 enable failures
Thread-Index: AQHdh7H4hnNfjcQUp0mLD5lpWSpm/7djhMOA
Date: Fri, 18 Dec 2026 23:47:02 +0000
Message-ID: <ayXAgQRc02LsjWFR@vbox>
References: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
In-Reply-To: <20261209075005.1597795-1-stephen.eta.zhou@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB6319:EE_
x-ms-office365-filtering-correlation-id: d5a09b51-181c-4b61-e980-08df5d6136fa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|261021121427099003|10067099003|261022075727099003|261102123227099003|261009223027099003|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261022113327099003|261026121527099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 JeO/l8gOpAxTR+utCVkNvQiHl+LRe/34BXoGPfhwo/76ekW9kVSA5RQT6KM8gxten78Jfc2aigDWOjYbK3qK03FXkcXpdvIyDyYjWNFVTCxyn8tP2zfPgfxTenO3E5Ei2OP+Y9o1JOkJMCgJLnmfVoKnDDv8p2UtQQMFtYD868G2ls0BEUkiRbJXu8aPrYvPRtjq0SBz9gtpG2RgFsWkcybNt6r2OZmAJ6EWx92jKYpvkGttmmK8+9TPdnfrD47NTUKDvRMVIaTEYZe4MmvEjAG0JRSXcLcuu+0S5tjqEMzR7MxGjmPHPe2T8x0GEkPg38Ev7eHtKI8v74O+m1CxEitni/+FEDShT5iQ+86fnzEMq+f1zOqb1wO59hNdL1w/mN8KLpaRZ3p804dftR/LVbVp7Glvu38b8FYmLOBodL8FnbQQMSyYv0D5Cf6u3rjbYlAvMdzilQsBPcRCxR7In9m2pw1epJOPUi9zVUWkbRZerWrpzcS1HbM7U2TiA7XJFz94WtW7RcvycFZEkVqF6q7tvFFzpnEwpgCKL+komChEVHjW1Kv5W9bp3zpL/3CCjltUTF4+2tDs1bk/v0Ur1qekIBh7ZXK7Y03VljblG7vtqEcSXwj3A+BY6UjiNWAeCYPbcaTd0hAVO4i58bWZwHLg7IIl/YQkcwKC/tIu5hlOhJRpYnPL3JMyN6+i7WtYXfO26mUswapxvD0bXNuEbiawuBQb0vVKXU5pYxoSTss=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(261021121427099003)(10067099003)(261022075727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022113327099003)(261026121527099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S0t2YTkvNTJPL0hJSjZTZFRjYzlrSFJadGlrUHFwWWMrSnM1a2xJdjhiMU9J?=
 =?utf-8?B?UWtleTBoZXlBS0l2L0IzWE5wY0RjZlRGd29HcTlBR1lDN25vM3FmQzRnV1ZU?=
 =?utf-8?B?WThlRUhWUGQ1cVpzSVVDdnZsSW9hWC9kV3JhSm8yNVdpVFNqYlVIRmRGZTM5?=
 =?utf-8?B?VHFId0M4aEFpSk42VDZQVWNhU0w3ZlN2V0FhUFpjOS9raGIzcm12eXg5dG9C?=
 =?utf-8?B?MDg2K3lWa29VTE8wRC92eEIwOXNFV0lWQlhPdTJUbU1CTWpFVk05MFRubmE0?=
 =?utf-8?B?Tk9XeDFZbWZ1QzFtRGNUU1hYZnJjazRON2wvVHl2dEhoQXllNWtPYmJJTUZa?=
 =?utf-8?B?ZVczOWJQaDRWOGVOUm5xZ2xnc1pNaEVGdVc5ampidUxKbmVCRXZNVFNvYktH?=
 =?utf-8?B?V2xkY210U2Z1NHJVYUFhV3h1OUp5VWJ4UlJRQ0ZEYUNSUzFuVjA3TWtjYVhx?=
 =?utf-8?B?SDJBTDhoaVpheEV0bDQzOGlUSng5bFVaRTd3ODBqc2I5S21JL25LZUpSV1h3?=
 =?utf-8?B?bHkvZjF5SkYyUklEb2M0Rks5c05KMXBVWURnaHpBTWdQRWM0VlZZaFh2bVIr?=
 =?utf-8?B?aXN1L1VQZWE4eTJFZzV6QzVVeVlhbXVYM0E2NVJqT2VFZVQwRHZ6ZkhUNWFY?=
 =?utf-8?B?SWlPbGIwQy9jMXRKUFdqRnoxZkozYUpFMGVTSEZvWG93dm9HbzRka2NDR2x5?=
 =?utf-8?B?RUR2bDZucEdNWUtpR21xWWhEejVwWjkyZWprb0NsN0Q2SzMwNXhGbGhaQ0g3?=
 =?utf-8?B?Z0VhL0JYdHRkZkIyb3RmVEpGVTluVnRVQ2VKVmRLNnBDeFBrRkhxYk5jNTEw?=
 =?utf-8?B?S2hkdUpKaUs5cFZuT2pnZnRjN0FxWHRhcXM5SVdqK0haMFBHdjZub211Yldl?=
 =?utf-8?B?Q3F1TmNhSG5FVFFGK2tFUHY1bzl1R1RLWjVYMDVvUnZMNVF6cmFTT1RGc0Nz?=
 =?utf-8?B?cVRoVjc4VzFPZ0VOVFV6ZXJvVFhYRW5Ld3l3dmp3bTJXcjhiZk5rM0tEM1hJ?=
 =?utf-8?B?b0ljYjRHTnVTZlR6SjEyVWE5eE9yeUpSTVNWaEwxMHlUVXYrSmtwNm1KOTBO?=
 =?utf-8?B?R2xuUWJGV2VuKzI1VmlvYzBrcHhYSW9OZU1sSXRDMW1xZHc4bkUxR0hnQktC?=
 =?utf-8?B?c3hFMWwyaHdsUk1nZnpINFQ1U1krMWxFcWt1UXZzQS8vcEJybXlyZjBBb1FY?=
 =?utf-8?B?b2hrMEJuU002RmtLV2kvd3N3SjNzeklleE12a05HVG1pZDA1cEdxc1k5R2Qx?=
 =?utf-8?B?ZnlBcG9PK3RSY0Zxakt0Rll3cWg0Um1UOXJEZGw2ckNUcFVCMkJhQzRDNFJH?=
 =?utf-8?B?NUN5ME1DWCswRXJuMmpQdUhLd3lXd3JCckRLNnk2alZaN1NaNHRzUndJOXlL?=
 =?utf-8?B?QjJoTmVCeUZENGNOcHA4ejJ5eFVSM3lsdWZLTUxaQ1JIL083dlRoM2ZkOTFS?=
 =?utf-8?B?MTRUeXhJQ0s4elh6R2NoNDlYb092YjlROWJrVVg1dFBkdnZqeGEzUnU0aWIz?=
 =?utf-8?B?bXAzKzBFSHN4T2ZYZ0VqM3didjE3aG5QMzExN3dLTE5sQUNCeUxxMzRQN3Jl?=
 =?utf-8?B?WERyTC84ZFUzeTZ5aGE1Y1NCOEEyaVFGQmxmU25paEZLb2dGVVJQcDVmYVEy?=
 =?utf-8?B?R3hUbWtrUy9YOENMOTRpb1pjUUs2OTRRM0g1ZUJTcS9pM3NnZEEyekFSUVJq?=
 =?utf-8?B?YVQ1YXVYTnZwT0Q3YW5wTmdVSVVEejZNRzRYeWVQYWhLYzRSa0NEL2JrV1ZP?=
 =?utf-8?B?bkNyRm1UeHM5OUI0bGM4c0pnYTR6QmV4OVQ5cEFJcStpRXNzbU50ZVBRQTJl?=
 =?utf-8?B?bnJpdUY0T0xCRnhINTZSWkl5dHhVMXB1UXRvV1E2QURub00xMHJDRzhadUhq?=
 =?utf-8?B?Vnpua2ZoU1R3QkR3a2ZvSzBxRDVlNDFVYkN6bEs4b1I1SnlzTjMxZk9IQUNi?=
 =?utf-8?B?d3FCNjhDU0pzTWFMNGxNcVVxdlNocE40SUQ3Mjd1WU1OamR4QlNqMU4zUU0v?=
 =?utf-8?B?dzlDZ2NSTWhBY1lqcnp2cWRra3Y5c0lkeVlkOVExKzI2V1kya0Zodk9KQ1Bh?=
 =?utf-8?B?WS9JbURldndvaGl2eGhqOGZMUy9yR2pwNHpqR2pPZEVIZGcreEJKQ2dxamxI?=
 =?utf-8?B?Y0l3MS9wejZpZ0Q1ZEVCQ3ZldFg2YkQvZkV0UVlWb1ozOTQwM1dZazRCbDZI?=
 =?utf-8?B?d0ZQYW5meitqNHJmVE55a0lqNjhZdzA4eTlrMzdQTVBDSzBXWmpLakdDYXVt?=
 =?utf-8?B?V2RIUDZ0Skx3MzY5STgxb0R0TG95UTJGaE9aM3lSaFlweFRidnFkaXJ1L240?=
 =?utf-8?B?TkdIMkpqWXZWUDQzN2JZbGtCZmdpMlhqck1tQWRvTEQ0TnFBd2w1UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <607F6A80E766544DA99D991985430018@namprd12.prod.outlook.com>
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
	Nlnaktc1Uir8JU77guCVnZ55ukllFxGp4GPyO/b9OBGx4zZjqJu9hu76N97w5DAVL9AMF7NijK3XVP35QWd8fdGEHMH6dQWZ7OvezPXRHYznkx0co0LKzaxSZZkzbanZXpzqM7v+4Nqor/2HIFW7HjSUHz3/Q6cjs1TeI3/RZRP+zeL1oGEBMNs9FWZfjCLslOIEURVSFwMlCmqqKcADcdU6Y92pzlU99yf23TgPnyE/PsQdl0v1k6mj+PgNP+WTR3/0opYkOv2J+2Dpozp+fSgT+kT5179ZspL0YyfUnAwRIX2Uu/SV9vLwsNIgx8VJkCoWXLqhzPwPyHqIkDDidw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BBG4y74z9XXiV28OijAhYgADbFE5xVBMT35owSqraz7S3rJQqTs0hnRoeAL1RX/5jPAsXRsNJc4obvrcvZjUS788i6Q2a9wppdhN9jofoiNBGO+QTfjmEwdKmEDnxTmYjqO+IAlvb2LlFRETTNQL1fn8k72wNpyO+a4hcluP+KstosEkTVHjkdWVQGt8RYdVAbfqwIlh+bRA821cz/l7IVuPf5p/RC2r7JH6ulRLa6l/LH2wg4oNOVPgQQbNnyvGrEEML85ZDCEtgGM1NA9vTURElv7h+8TbtnFUNSt7T85xibL7yQ1QeiT5+CFZbBrFuoixOsKhi0nbsKb5QIPLaE9E/fL/7ux7R6o6tAbNgyK5YQ6TVgyUHrv31cNjCf0sNM6mwwt206u8ZrlcAOYlvLoPJjGmlRcp282UHy92S377D0JQ6C20TV+WJPAx/lC/kPxEe/K1jJjKckdZ5+Eih+5I4PcEWFlU16y2XafkGNrtPZrGCAmdsgVf934LJRhgH3Y88RlAFnnkSFJeirQemOnF2z2FPyBKrGWeqwEmPHMbRA7NTQ5wwUzuyNB69VQQ/Y/g4ck/K0XPSImt/dqd7JrVRaGDgqjzE5G8U2zrha6Nwv2F6Oiv++idNFC6BJgPxlNGWE5qeixk+WLMqK7pig==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5a09b51-181c-4b61-e980-08df5d6136fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 23:47:02.5310
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v/SZCGu4e0q5rgID4cfhVkaVtWIh7htdOs0FgT5mkHO+GtdI9UnWQvLyNP792yaOiaxeIIVKL6jTsawADrx6fQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6319
X-Proofpoint-ORIG-GUID: 2LlAAe-4wAvvEUv78qJdvMjIzRW5bcH0
X-Proofpoint-GUID: 2LlAAe-4wAvvEUv78qJdvMjIzRW5bcH0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX3son4vhGy6QZ
 MDrT3lr0mn8OD//k3vcFkVUvfQ6snDfS85NKobZO6qhSlNp+FePxsw8tda2oGh//kwlJDYzSAqW
 FNecSDeqGa+XIK+t4tsC7CbKRea/h6g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX0Fdo+4fLlNb+
 f0BYenGPbqGHaAYBRn/yiXzT6Vm8bQtikXZZdEmvemyJ/y/VbTqaAz7Qhvm0121bj0jzHV4RE6q
 Cae72yr+uhlskO1S8CvdApr4JVzWrcIC6xorS/MCQm+HpJ8yVBMKajQ/kERcqdMuxSAIDoGjpTL
 t9/CyaPnjsbTV107kGJiGIite9ZHqjh02hIYWmSfPBS2RLtobByBGWuzG+JFAar8PFWrQPZBubj
 ESSe5wqEQcw7ROA/LAAktagmX2WRd2x2Ok6Hv9BWFTpWgjKdpISwA98cJ4jKkRFBAIcjGdXdzGW
 CRDDPYLBk7Ed0Nm8aBkO8cyvG9apFRNAezSC7pEk+WzHgo5D40mAhNGtnsKljF1mh85M77RyMrE
 i+O+qNM1kRNrBmxdkvbCriZKGbIW+sxHx6vdVhev1imWhKrODUch4mg7Z8rvbz+gdwsq7t/xJdH
 7NJc/MZeptZnkVmT1rg==
X-Authority-Analysis: v=2.4 cv=XIOl2ghE c=1 sm=1 tr=0 ts=6b25c600 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=pGLkceISAAAA:8 a=AB9_-c5AzmhMd49kQYkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1011 impostorscore=0 spamscore=0 bulkscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180094

T24gV2VkLCBEZWMgMDksIDIwMjYsIFN0ZXBoZW4gRXRhIFpob3Ugd3JvdGU6DQo+IE9jY2FzaW9u
YWxseSwgRVAwIGluaXRpYWxpemF0aW9uIG1heSBmYWlsLCBidXQgdGhlIHN1YnNlcXVlbnQgcHJv
Y2VzcyBkb2VzDQo+IG5vdCBjaGVjayB3aGV0aGVyIHRoZSBFUDAgT1VUIGFuZCBFUDAgSU4gZW5k
cG9pbnRzIGFyZSBhY3R1YWxseSBlbmFibGVkIGluDQo+IHRoZSBEQUxFUEVOQSByZWdpc3Rlci4g
IEFzIGEgcmVzdWx0LCB0aGUgRFdDMyBjb250cm9sbGVyIG1heSBzdGlsbCBlbnRlcg0KPiB0aGUg
cnVubmluZyBzdGF0ZSBldmVuIHRob3VnaCBFUDAgaXMgbm90IHByb3Blcmx5IGVuYWJsZWQsIHBy
ZXZlbnRpbmcgdGhlDQo+IGhvc3QgZnJvbSBjb21wbGV0aW5nIFVTQiBlbnVtZXJhdGlvbi4gIElu
IHNvbWUgY2FzZXMsIHJldHJ5aW5nIHRoZSBzb2Z0DQo+IGNvbm5lY3QgY2FuIHN1Y2Nlc3NmdWxs
eSBpbml0aWFsaXplIHRoZSBlbmRwb2ludHMuDQo+IA0KPiBUaGlzIGNoYW5nZSBhZGRzIGFuIGVy
cm9yIGNoZWNrIHRvIGFib3J0IHRoZSBwcm9jZXNzIGFuZCByZXR1cm4gdGhlIGVycm9yDQo+IHRv
IHRoZSB1cHBlciBsYXllciBpZiBFUDAgaW5pdGlhbGl6YXRpb24gZmFpbHMsIGFsbG93aW5nIHRo
ZSB1cHBlciBsYXllcg0KPiB0byB0YWtlIGZ1cnRoZXIgcmVjb3ZlcnkgbWVhc3VyZXMuDQo+IA0K
PiBGaXhlczogYTEzODNiMzUzN2E3ICgidXNiOiBkd2MzOiBnYWRnZXQ6IFJlc3RhcnQgRFdDMyBn
YWRnZXQgd2hlbiBlbmFibGluZyBwdWxsdXAiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBTdGVwaGVuIEV0
YSBaaG91IDxzdGVwaGVuLmV0YS56aG91QGdtYWlsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3Vz
Yi9kd2MzL2dhZGdldC5jIHwgMTEgKysrKysrKysrKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMCBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91
c2IvZHdjMy9nYWRnZXQuYyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMNCj4gaW5kZXggYzdk
ODJhMjU1MGY1Li4xZDJkZjg4MDhjODAgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMv
Z2FkZ2V0LmMNCj4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0KPiBAQCAtMjg0Myw3
ICsyODQzLDE2IEBAIHN0YXRpYyBpbnQgZHdjM19nYWRnZXRfc29mdF9jb25uZWN0KHN0cnVjdCBk
d2MzICpkd2MpDQo+ICAJCXJldHVybiByZXQ7DQo+ICANCj4gIAlkd2MzX2V2ZW50X2J1ZmZlcnNf
c2V0dXAoZHdjKTsNCj4gLQlfX2R3YzNfZ2FkZ2V0X3N0YXJ0KGR3Yyk7DQo+ICsNCj4gKwkvKg0K
PiArCSAqIFRoZSBjb250cm9sbGVyIGNhbiBsZWF2ZSB0aGUgaGFsdGVkIHN0YXRlIHdpdGggRVAw
IHN0aWxsIGRpc2FibGVkLg0KPiArCSAqIFByb3BhZ2F0ZSB0aGUgc2V0dXAgZXJyb3IgYmVmb3Jl
IHNldHRpbmcgUnVuL1N0b3AsIGFzIHRoZSBob3N0DQo+ICsJICogY2Fubm90IGVudW1lcmF0ZSB0
aGUgZGV2aWNlIHdpdGhvdXQgRVAwLg0KPiArCSAqLw0KPiArCXJldCA9IF9fZHdjM19nYWRnZXRf
c3RhcnQoZHdjKTsNCj4gKwlpZiAocmV0KQ0KPiArCQlyZXR1cm4gcmV0Ow0KPiArDQo+ICAJcmV0
dXJuIGR3YzNfZ2FkZ2V0X3J1bl9zdG9wKGR3YywgdHJ1ZSk7DQo+ICB9DQo+ICANCg0KV2hhdCB3
YXMgdGhlIGZhaWx1cmU/IFdoaWNoIGNvbW1hbmQgZmFpbGVkPyBXaGF0J3MgdGhlIGVycm9yIGNv
ZGU/DQpQbGVhc2UgYWxzbyBzaGFyZSBob3cgeW91IHJlcHJvZHVjZWQgdGhlIGZhaWx1cmUgYW5k
IHByb3ZpZGUgZGV0YWlscyBvZg0KeW91ciBwbGF0Zm9ybS4NCg0KVGhlc2UgY29tbWFuZHMgc2hv
dWxkIG5vdCBmYWlsIG5vcm1hbGx5LiBJZiB0aGV5IGRvLCB0aGVyZSdzIGFuDQp1bmRlcmx5aW5n
IGlzc3VlIHRoYXQgd2Ugc2hvdWxkIGxvb2sgaW50by4gUmVjb3ZlcnkgaXMgbm90IHRyaXZpYWws
IG5vcg0KY2FuIGl0IHNpbXBseSBiZSBkb25lIGZyb20gdXBwZXIgbGF5ZXIgZWl0aGVyLg0KDQpC
UiwNClRoaW5o
