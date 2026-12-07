Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796687495;
	b=INek9b+Ww81GSfPCLz1LpCjeJsV8ANrrMQSCVOZSncqk/wkFAh3TvqaZNMjPCg8arLHi
	 iuYFEBHTwnrXnk5RetruqMoPIsz2op6RI/25T87RTZGoCWb6SJDHNwiAzDgirNCke2N+X
	 V7uBfXrH9UNQJvtgBip03RPO68vlgzvGoaCasMzmScJ5tvgw+Aa0x7mtLqQl9ZQrRunst
	 nRjCc4V57Dwg99yVQK+AyfYwkBjo9YAJdXKbo+13JnDHrdcFhSVMeCYZfqHKhwH/fCmqm
	 3reVBLoaSKrAXSgSOgnpgmwJWWuPiKLUQnuH/NgQlgjkEJhoHPcLXOlXMNGBed1wBrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687495;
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
	bh=RVlSE2GEnUGOGlcjdxaM7XBj2iTOqQr8XF8lTsABg4c=;
	b=z0aINW6OsjHowGL8Ac82C2TbQCWd5i7Ks5IpLZQAwXz+3E+ivN3m4FblxxRNjSuevnNg
	 c3aqZMLvfgw2zZarudFyZ5zpVmqnwEVJEfzG7+izrdJPq9WGe4G1BD+i0GG9e4mO9yq/F
	 KmU4Gz4pNxb5V+4e6LMIls46Y+xWSf0MRva3Dy7Xki/8PqFgzd96QM8ym4eFr1sCP5rNj
	 jXCdYE7MCdvYury2WzdVokFO2WqdYWkEritML8G82cVZeppQsJD4iJKN3FTDRjOkMH00I
	 lDyDBinsolO5js9JCrz98GP4PlYvau8brABbO/b+QFmqhELGp6tPbXzY6KjW3hgD0wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=u9zVjYrT;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ANQYdGkY;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=X7A1eagC;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF82606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 23:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=u9zVjYrT;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ANQYdGkY;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=X7A1eagC
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUGtS3941679;
	Mon, 7 Dec 2026 15:51:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=RVlSE2GEnUGOGlcjdxaM7XBj2iTOqQr8XF8lTsABg4c=; b=
	u9zVjYrT5DEiHzwZyqqsIRqj7O9uDMTOCryv8FmIj8ilg7VdySwnX2+XaAth1Rfs
	Cc0XnP8dM9lxgJcpxBgpQtaqcCEsVmTfjuY28AyUcjA4E1IOsy1C5Lp0eOfxquYh
	GtPZ/YGXrkW1WrdhVLasz3g8iHtK6QtoU4NUoOFDU3QKys6AGmLlAdSkkRXbT3v5
	zljiVxRUoKtQ9qvYPw5HruPgUawqbLXPMTafZKHmpxLOLgThJYVfEnjxBQZtyGRH
	nF3KdFt4uL4SqUkWlxMETXCJ3ez8DSoJDpz3WUzJfXaivxXKszvhQTnoEcujOj5f
	jgOj3/kTj9ujHH8bYFYflw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4je187j42x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796687490; bh=RVlSE2GEnUGOGlcjdxaM7XBj2iTOqQr8XF8lTsABg4c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=ANQYdGkYoYS3r9jp2bY1pZIaMKQvPsHJm/+MS0yayCwvsqrYclLZ4OdToqijYx85z
	 J6ecJiDKAY/KZlw4aIsKbxgPB+DiNlxAYfKSLnua55iyiQb4OkY9WXr5FjXwATA1YW
	 lVCOofK6lZMAFIkNpA1peWj/ARI+lG9dSsUnyUKdxkO0GNZWo0kpr/t4Y865+GpBhF
	 vkm45kv9ddo0/Qon+e3DA4GV9kun+uPDxAUqDvgINRuHO1geVzhM29XIleYuR/4ZBx
	 x1eOnfxyqEnNU+5lMfS/R1bZPJmx1NxdIOxdZXdv0dcXdCX2B7DHNKZNFDKmn54BYy
	 bNgEd5Dd3sMCg==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 51CCE4035E;
	Mon,  7 Dec 2026 23:51:30 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 0B485A00B1;
	Mon,  7 Dec 2026 23:51:29 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=X7A1eagC;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00300.outbound.protection.outlook.com [40.93.13.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 0E83F220246;
	Mon,  7 Dec 2026 23:51:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A0Db1rx2qj+VxLN+w+9ukf9BC6SU45zMKXLS79x6YtIgIry7SVsCvC+lHrxQftlRKbTpQWNFx/rgpxGK5xXP4DoO8nH+B00SLh5RfdRBPE3pNfnRwAigVSiYIlR/VnVLgc/7Sak56dJYlrkdnw+pwhVIVb7Qmpl5chOh8cmN7cIVroiqr6k0sUzSNS5Wuu6/d5hAwWde9oeEsB59YouNVR4kSm9mXFt0fAPEjuLfjk9qVJa414gDgHLJ+UFW80pbh+cwFWjDQh3K7AYSdOMiJ0jNb2eETy4jUIuukJxPITJGRZ8u2ut4uhTRfe+b7ytL7qtg68gNHlHKHqLFpFisvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RVlSE2GEnUGOGlcjdxaM7XBj2iTOqQr8XF8lTsABg4c=;
 b=VsAmPygadbkghkVc/bdgeYPkIBotMcR9N46uaWKvB696NVN1ed/AOwttaCw9x35fUyfI5fvoV5QvMvFoDqd06WTZaCZJ9S/qhoZOQgS2Ssc0NPvwnA7eEf+Nyt4FISZvnhgOUzq316maxS6NspWPPsT2h6VvoAE0QOxBPmOamFbsvOsY5bFaQOM/W2J+gakNAqwxb5MOplsRhMapFrzFFdUy3qqVXXeAgTBndeO5+OzBlhzP9T2Sjeq8Ks9KkY/xZUelWfJXz2OK8JKDso0N6LPUjNjdkVOFi9inrnWWvvK2YtS2KRxIKfLxppDByV3sPeuCvL0+suTIhcaE1bgiqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RVlSE2GEnUGOGlcjdxaM7XBj2iTOqQr8XF8lTsABg4c=;
 b=X7A1eagCBGeuJIJz/x0zRjCbK0KwdXJpIPaphmqeBvWQ1ySYJ2s0oqerNMP+j2K4877K96Ti8DOI9TWuZhimuBtmTElhR5gNWdudynxJzjoGPoaWc6Kq/2IAGvS1UxKulPaacmKcUIkP5ENxLTgMv1Gg4+ABznudvp9xAF+XtN8=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by BL3PR12MB6426.namprd12.prod.outlook.com (2603:10b6:208:3b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:51:22 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:51:19 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: Add description for skip-phy-init property
Thread-Topic: [PATCH] usb: dwc3: Add description for skip-phy-init property
Thread-Index: AQHdhpPNY5+2wcnSUEqwMl3VCCj2lbdSPoKA
Date: Mon, 7 Dec 2026 23:51:19 +0000
Message-ID: <axdDzZE1HDn9Vyfm@vbox>
References: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
In-Reply-To: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|BL3PR12MB6426:EE_
x-ms-office365-filtering-correlation-id: b51d7c85-d92a-49a9-fe9e-08df54bcfdcc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|261009223027099003|4133799003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261102123227099003|261021135927099003|261022113327099003|261022115727099003|261026130827099003|261021130227099003|261021123027099003|261026140227099003|261021133027099003|261022105027099003|261026121527099003|261022075727099003|261026135527099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 bbvOGCw/er0sq3Ilbcfe+1pqHVbfCthGFlZMLpGNwmXZerGwbK2o8NLz5nE+NS/C1MWWS0SN+llGCqWL0T/McRH6m7JeGSToA1+5xNh31IQQwX7Gz8Vb5FXIKF49jKDulJ6GaFKj2EJkXOSEn36WNSsP3EU+9nWMSf30Gl1BKkM0TjoieTHcZMWu52QqxNl5UpP9P4UvRIbzyDNM3NImODdKBWz4PPTwwBbEzzDkIlehiwd0pcM/ORQykDZkM9GHKo89i5tIWeHj1+cXNVry53kXjY2ecWpuv1bbV7N4DX/YcI+rx7UgexKq4rlfhFinoWrmnaewO76+D9mysBs0ylWwdJKvH2xhmotyw8/5lOskrenzDcJnYQD2M2wqtcoQtmX0dNarlvEtUWCF3ED0hpsSznCLT+9WiAwG8EK0IwMO1TraVXvXLypq4GAgHQd5UzAhIqEt43Q/AKsQVqaL3GozMxaofn4He4iDIw7NDJEhx8NRsRAaYWL5v1JPXIw4Ld6Li5IBpi20j2w4NUhe/AXt1f8ImiShtDGCPEhee+Hh/4/dVZhRJVqdMSHf8jEtE2j/pqibLkG95OIcjin/r7cwGaVVobNJDIaB6yJSPHCa6t2kcp1mzbMMr764HTwh3c8ixd6IYsgr+T1uIBy5xFAa0dJiLIzobLDmnyHKMtK1/mfVfvvTaSv/15r5wBQy
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(261009223027099003)(4133799003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261021135927099003)(261022113327099003)(261022115727099003)(261026130827099003)(261021130227099003)(261021123027099003)(261026140227099003)(261021133027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026135527099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cnBYN0hZYlJ5bldkNU9OZ1lEWEx1akh1WktpOXk1ejF4RXlpdElxb2R0S3FH?=
 =?utf-8?B?NTFOZVlub0NCeTVFRnlISTFqRW9GZFB2NGRJeGNVN2ZhaDNOUENpR3g0bWlu?=
 =?utf-8?B?SU4wb2FWdUcvUHRORU9vVVE2ZThrMnNZd0Izd0gzeXBKNEpIa01WWVlZMXpH?=
 =?utf-8?B?MlRSZ1hoUUc3MTl2b0pWdjlDNWZOR3BlM3VURnJob2xrTWljNTlIc3ZaZEJJ?=
 =?utf-8?B?ODRkNlJHWGRxcWlZaEtRUGpES294KzR3S09QZWJvb2tmZjBhNDZabE5sT1FV?=
 =?utf-8?B?eEhMTWt2R1pqeUZLeXAvNTFMMldlWEZXQXNGOVdvU0w4MWg0dnVIbThJVkFk?=
 =?utf-8?B?NU5jTC8xNG9UNEkrT1IvYjd6M2pTTnVvdG5lSHdUbXNvYkE2WktlNk0vVUYz?=
 =?utf-8?B?Y0kvcWczNTdXWDNqd0pqVnUwaHNrRFV5L3RGVGZTRGFyd0QxaUJ4K0JnNS94?=
 =?utf-8?B?ZjE5S3o3d3VvUWtqTzZUT1J6UG14THVFdjNQdTBNRkwzUFBUTllodGo1MEdh?=
 =?utf-8?B?TXRZU1E4bXRJQTNSdjdjSnVycXJZUXBSRmtyc1JIYTBjaExBMWlFcGpRdjl2?=
 =?utf-8?B?d0RON0RjSGNCMks2T3lKSm10RDgwN1pESGlvdVhMODZKblFKTnEyVXJGSjU5?=
 =?utf-8?B?YXUwcVIzamFMazRYQXpqVU9obDdad09PaUh4WElOTDZKdnoxSHZhYUwzc0Yr?=
 =?utf-8?B?YXdlZEVySG9iZG1SbEo2Smw3YUplUFRFN2Vpa09KaUhwMmFEOGZSdUpSZ1NP?=
 =?utf-8?B?WDRNeGZSSEZsZ1htVHFLbDVxTHo1T0FnRDNIM3plQnFzQkZjbzBnN3Jyb05C?=
 =?utf-8?B?RFFHNllKOVJxZW5nanZCczZudjhsZ1B2WTYxbzd0cWJCbGlCVFpRalF0RUNa?=
 =?utf-8?B?UnpwVWlsbmJBSUlLYk1hNVJzdmV3M0JOWS8yRGZYV2RTbmd0UThKS1IzUHBs?=
 =?utf-8?B?elZnRWxGbFNVc1VLbEl3WkQ3NlRwLzhhVnduTDlIR2JUa2VIalh4WW9rc1ND?=
 =?utf-8?B?aFdVdjdNVytGbEJSNktPNUhXL3FYaEpFUXE5VVczSXFFNVlkbUlCUGFjekdW?=
 =?utf-8?B?U29KTVZuOTYvdWxrUjNZRDVweHptK1FMTVYwRTZDcTNOVlV3ZnQ3dXQ4L3g0?=
 =?utf-8?B?dURVVHp6bFJ3RE9mM1pacGNOSncrYW5OODhNWTIzOXN1SXhia3VLaGtNdVZR?=
 =?utf-8?B?blhkZ2svbGp2ZUJhdEliV1dMaUlGemV2R3hqV2ZVdGh3akNZV1NqTU5NamMv?=
 =?utf-8?B?bjZnOVhXTHlEOHhoSVpVcENjMG1vQ0o1SzRna0tubjNqSHlkYTJJemtpOGdy?=
 =?utf-8?B?MFNMTmNYU3FNT2pSRmRMTk9ycFZmYzZoajdKTlBGcWdkOU4xeVJFV2tHZjZS?=
 =?utf-8?B?Wi9YSTg5RS9QdXpmV0pwNWQ4N1BhYXkva0RKVzdPekJNRTRFNGZ0SGRxV0Rw?=
 =?utf-8?B?bmJnNXdsNjdZdU82eFVYekhsYmJFcGhRY3VNWngxV0dZMHJsRnk1V3JWMEtR?=
 =?utf-8?B?YjNMbFp6WDRMRFBiMFo5aE9CMzZrQlgzWGdwbDQ4d3k1d1dBMmcrc2JyMWZx?=
 =?utf-8?B?a3M5d01zcEFPY29TWW1zV3Bia2ZTdDFXSy9UOUJYUG1EZytPMTZWeVFXemdP?=
 =?utf-8?B?KzZSWDZKVXNZQzV2d3l5VWlVVjlocHgwMGdtNU5GSXNQd0NpTlhsQlhHZDcx?=
 =?utf-8?B?a0gxcjc0d0hsbCs2Ti9jWFQwejBndjJ1d045WVhwYVZ5MnUzMTlNVXFzbEhz?=
 =?utf-8?B?Q0RCSVQ3UmZwdXdYa0k4R2RSV0FONjVJWXo2emtqMlZodGFVQXE0WCtZcjY0?=
 =?utf-8?B?blpDaWtQeEJnTVo3a09uTnRLZzY0ZTFGL052YUdGalllbkUrNWJjVlF5MXJl?=
 =?utf-8?B?N2RhYzlHL2h1WXozaGhlQmxCbXd5ekt2ajNqMC9Yc3VBb3Q3OTRSUkRHYTd4?=
 =?utf-8?B?b2ZNbURzMHdZQkxlWHpMYlJiMTZiWEZLUk5jTmExTkJGN09vQVIycnNTZzAy?=
 =?utf-8?B?RWpjd3hoMVJBblg2aVFmaTNiQTh6Vkh5cjZvUkhjT2NBNWdrZEx5QWlXaHQ1?=
 =?utf-8?B?cWdpVTFBb1ZpZUs5VFRleW1sTjBTRTROOEJhdzc5YXJ5SWFseXFUU2JqSTUr?=
 =?utf-8?B?VjNva2FvL041LzlPNUErczYrRUh0TnBvdnJoRW56bGd5MHU4TXRiRHR2TDMv?=
 =?utf-8?B?ZVNVQzlBSW9zczRXZmVZUU02OUw0WGhmZTJ4V0ZLUXRjUk5LbzM3dElGb05o?=
 =?utf-8?B?am5jcHdmTjJFMlduOUV5b2VVNEVscFhKSUVtYUZtMkZZaFpHSE5DZkZxV09a?=
 =?utf-8?B?QTlNLzYrOGhXemZ5S3EvUFZxNE0rQ0F2bU5QWHJ2M3lVTyt3ZDd2dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <631342D87F788445B1992570D77C6F72@namprd12.prod.outlook.com>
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
	Vm46nqHgpqfVCgNRG4vOtjpin2eE6Mj4GdUuMR7AOi8vAybaM6gOT2YqPDTNm21LxhcHGbm7bbDw4BoMAPTU2uDeP6ZoqT+a9lybZzc7xxENKBEpFV5wKNpfw3nmuOuXCaKK8+pC3O4gJEnzN7b9tBYw4o/g+FCSFCdETOwzflnIqLuut305CmG7VXBIU5zeurVH0rDfrcxfLO2eqqi2z2y5YMvSoGbEF72rf3ie3uR+Tx+CeFTi9Jj4KajlR+a70iY0TeDC/OFUaaVCkscIJLtRzq9T0v0T70f9BEy7jFOR0R0fdmuz1Jqj8vHCpJtFZj1vTNmafRysTzOFDrHn9w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BM4JYEHU4nywS5cyBhDrMw7v8ntunQtEVkUE6SsIcbJ1iit1bTktqLQK6DjbiHweFVt2eCS7tE8YpsXdq0bFdt+Gi39wUeiJc6/uyOoOT5JY7B4y6j7X6jmfujDyev2kUZaz6jmRDOSK3mUMmWygHV1AQgBg1vUqyZuJsNWiqumkpGWwGdwKiQOb9nJvR3AXTOJ3pc7hbiXmxSaVmUuIu4/UNK6Ui38JTa1iQzniFgk2Oe/+/KqWRgFhbmps5RJMEK+uBfa7Y+5rWsg41EwJWG/C9J/MdA3dyUTa+SvyZ+2UBWiGsgdQNht/hNugpdRcE0XQkN/TXeAR1HRthZeZrLEZQQ90WNHNnrmWYObRCl7Gg0fhExvNMRScfcFmSYVKKOUXYms34V3INr9gGWmG8vW44maQ/Knaa0Sk+2EBK1mNQGdluL6COIfXr7s/7u1k0xQr2p/POJKi3UsAgV+xCUeJCy1snB5Gm97aIsxfiM3pMXraPFtt49VoVPRbBZ+qVw3xya4Hoe3VFEM2dnJIv6WJQJ6nNmL39f6c4pcTLjy1HW494tfsNhk9803r+Bsp41wlRCHJ4ShGooPmYJQ7jZ+D/TqcVnx6aPymslTQDVCrKQNlSwNmhQdMzOXQi3VjVjxyjXhf1bYylxcmnzq4Yw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b51d7c85-d92a-49a9-fe9e-08df54bcfdcc
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 23:51:19.8312
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NvGQQu/fUv63JrMMNfrBazyhpr8duCzqY7vEtZuJKpugIpCZ3N6WO2xxHv6oiqhi142rUTUW1GaEcke8gH+qPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6426
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfXxgtKBD86zJ/g
 w6MVrftJbdD7WwsKey7hr2xYBuCcDgMBGYerK8ViKw5q2HfpRHwTHb1hvOq8hVFR3MP9SnvsKYb
 4f642QW0hKaCEJFzPPzH+BeHkDmaUyo=
X-Authority-Analysis: v=2.4 cv=SqkFe/O0 c=1 sm=1 tr=0 ts=6b174683 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=s0zIfoY-Od-qHZAKan4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX472L/G24VyfO
 jLw1W/ttebBOdO42ezTuRzPi+wDuJrU4ife5Vem7MLTIhuewxmW/tWp5Sxl4YKebIeksNboV0mD
 1hqcOG4dM2S5eem1b1xpK29MUgfCV46FM+rMeJ+yD0ERboUIwD6PTa/oeVzmbpOVP5JLqUSqs5D
 WRdaoHldyNldFc/72w6Tc4maSPTa4XM+jtQ5hqONm7/AwrHrJdywdc+0zf6iueqgX0Fk3iGtdry
 S5nOmd9BHjAVCGGm7u9ZS+90U7tPI9iKeUGZkMws0206x9NCcwKBDpr8y70/TDifvEf9ILZcrQr
 OEUVtdkRwaCZaXrWq1gdCTLHFyeHxZXx8dFuaKKKxNeriZ8fOo2avHBMchLGGIFbwAJXgFBIWwW
 8ye53aONr7yG3BpVazzNOPSGWa0mAu3tRoDTAiIs45J26QkW9liBto7pr9+8f+IsveYe6w4KNhs
 1lMlHaUzjpp6Yi5A5hg==
X-Proofpoint-ORIG-GUID: gYeXpq6CVhLxMH8Tzo_eUmBDIuQ_j2x0
X-Proofpoint-GUID: gYeXpq6CVhLxMH8Tzo_eUmBDIuQ_j2x0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0
 phishscore=0 malwarescore=0 clxscore=1015 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612070085

T24gVHVlLCBEZWMgMDgsIDIwMjYsIEtyaXNobmEgS3VyYXBhdGkgd3JvdGU6DQo+IENvbW1pdCBb
MV0gaW50cm9kdWNlZCBza2lwX3BoeV9pbml0IHByb3BlcnR5IGJ1dCBtaXNzZWQgYWRkaW5nIGRl
c2NyaXB0aW9uDQo+IGZvciB0aGUgc2FtZS4gRG9jdW1lbnQgdGhlIHByb3BlcnR5Lg0KPiANCj4g
WzFdOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
YWxsLzIwMjYwOTE0LXhoY2ktc2tpcC1waHktaW5pdC12MS0xLTljNDZiMzFhNWEzOUBvc3MucXVh
bGNvbW0uY29tL19fOyEhQTRGMlI5R19wZyFZb3dzMmNVQlh2R0owUl9Bek4wOWpLV3lIUG5jbzVX
cHB2SzVlcS1pU2ZuVDlSa1cwNVpIMXFDemFKVHd6RnczTVdQbTVVcWNRQTZCODE4OVVkSjA5ZlZo
azdiZUJFclA3LUJINGckIA0KPiANCj4gRml4ZXM6IGZhYTE1Y2Q3M2JmMSAoInVzYjogZHdjMzog
cWNvbTogQWRkIHN1cHBvcnQgdG8gc2tpcCBwaHkgbWFuYWdlbWVudCBieSBVU0IgY29yZSIpDQo+
IFNpZ25lZC1vZmYtYnk6IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3VyYXBhdGlAb3NzLnF1
YWxjb21tLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2MzL2NvcmUuaCB8IDEgKw0KPiAg
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy91c2IvZHdjMy9jb3JlLmggYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaA0KPiBpbmRleCAyOTRk
MjczNmNkMjguLjM1MDUyZWQzNzFiZCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy91c2IvZHdjMy9j
b3JlLmgNCj4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmgNCj4gQEAgLTExOTIsNiArMTE5
Miw3IEBAIHN0cnVjdCBkd2MzX2dsdWVfb3BzIHsNCj4gICAqCQkgIGJlZm9yZSBQTSBzdXNwZW5k
Lg0KPiAgICogQHhoY2lfcG93ZXJfbG9zdDogdGhlIGNvcmUgd2FzIHBvd2VyZWQgb2ZmIGZvciBz
eXN0ZW0gc3VzcGVuZDsgeEhDSQ0KPiAgICoJCSAgICAgbXVzdCBub3QgdHJ5IHRvIHJlc3RvcmUg
aXRzIHN0YXRlIG9uIHJlc3VtZQ0KPiArICogQHNraXBfcGh5X2luaXQ6IHNldCB0byBza2lwIHBo
eSBtYW5hZ2VtZW50IGJ5IHhIQ0kgc3RhY2sNCj4gICAqIEBpbW9kX2ludGVydmFsOiBzZXQgdGhl
IGludGVycnVwdCBtb2RlcmF0aW9uIGludGVydmFsIGluIDI1MG5zDQo+ICAgKgkJCWluY3JlbWVu
dHMgb3IgMCB0byBkaXNhYmxlLg0KPiAgICogQG1heF9jZmdfZXBzOiBjdXJyZW50IG1heCBudW1i
ZXIgb2YgSU4gZXBzIHVzZWQgYWNyb3NzIGFsbCBVU0IgY29uZmlncy4NCj4gDQo+IC0tLQ0KPiBi
YXNlLWNvbW1pdDogZDZlZDJjM2M1YmI2MGRjMTczYjJlZGYzODA0NDY5NWI2YWVmZWRkMg0KPiBj
aGFuZ2UtaWQ6IDIwMjYxMjA4LWZpeC1rZXJuZWwtZG9jLTJiNDhkZTI4N2JmOQ0KPiANCj4gQmVz
dCByZWdhcmRzLA0KPiAtLSAgDQo+IEtyaXNobmEgS3VyYXBhdGkgPGtyaXNobmEua3VyYXBhdGlA
b3NzLnF1YWxjb21tLmNvbT4NCj4gDQo+IA0KDQpBY2tlZC1ieTogVGhpbmggTmd1eWVuIDxUaGlu
aC5OZ3V5ZW5Ac3lub3BzeXMuY29tPg0KDQpBbHNvLCBwcm9wc1tdIGluIGR3YzNfaG9zdF9pbml0
KCkgbmVlZHMgdG8gZ3JvdyBmb3IgdGhlIG5ldyBwcm9wZXJ0eQ0KZnJvbSBmYWExNWNkNzNiZjEu
IENhbiB5b3Ugc2VuZCBhIGZpeD8NCg0KVGhhbmtzLA0KVGhpbmg=
