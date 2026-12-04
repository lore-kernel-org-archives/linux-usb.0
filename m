Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796412143;
	b=UbXvXVZ/DQcOgeugUdZevqzSy7WYt8m3YmJxADGq/jm0JIO/tf9pHtL0IrOnnTvqY+I2
	 /51s6Baf5jO8yHQ1a4XjzRUu1vTDB2mY0u6N0HIlBEq+xsIx3TFCpmhXpxLFdM9TgHO1n
	 +nHEBtxzlmDKWJVnYwAxJtck0ga0Q4N/J0QJVEsdR5FM98oxs+aBgPrsj5wZqcvO8DZFV
	 wP4enrqUtDyqwqbSb91iOjhbYoix3NpnSugAZlm7cwR7ptP4EuH94E6x87RmFLa+oHNdQ
	 N6sTkLt5JLkH6BStudytJsT0PaxhXXcXQFYNg1hs2N8dppVExFcosIdw5oV7ccSsIFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412143;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yBtQUfuvY5L+9CMtq0kwvy2L2RHohjAZWs0lbFPbCVM=;
	b=MPDUfK9HmTZ7HDlMu2gyrrE/i0jiyrWINDG0HYVznD1BxqnSRFdTU+bjdS03sFVRjzUd
	 t4tNJpVJ912UZo0iY+QZY5fQ9DlE8u+5TMgEl+yBIx6FAxuc+BcyyrzO54TzbtK6VfwtY
	 ++CjRkA1xuWTNUdQvJBArLHiRqsu9+1xxqnhrl+BtRRpoZIq9NMIgGhvSl0sicsa0HQIp
	 SzuYuB6016vu9gCzZwZfozE0LJH0SVN17jcOgI5ACpJe9EQz3JQHoukZClSV1KODTMwlw
	 Fso9LyapGto0JQ04tbssepCd3TYN2seCQ4r7SdAmN7b17z+Zt6gzuuAwLkyXTFwpEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=DlU5kqDu;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="KXrUPa/i";
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Gtl0FQ17;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F5B606A322;
	Fri,  4 Dec 2026 19:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=DlU5kqDu;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=KXrUPa/i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Gtl0FQ17
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4IAStu4123835;
	Fri, 4 Dec 2026 11:22:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=yBtQUfuvY5L+9CMtq0kwvy2L2RHohjAZWs0lbFPbCVM=; b=
	DlU5kqDuCKt9aXnDIi6tlZaWHaHfKsFqfUaMqSF5FHXTsyUUUx33x68nuTO4cA7I
	x5UHDCQf1gsBVdeedggpytkjj3Dkoe6wL4kDXQVSg2ljbQzmPUT7pfCjRb//s0Zn
	f2BfTFx0yEh6hJquZgu7kdEinO6nE4AvVBykuCUz91j8frkwdgCUMnr4f6hgvtDe
	ZswEColj14gYdDby8T9Ke4g7R+Xv8KN74C4GMubUeKieKTXjxN6+964cwoOqWngl
	MEmN23w7ZMlNPiPCg15uiwUlgQ7nc12hjIVNHmIkEvONSCpJAXOv95RZSpY30ctr
	LuzaejP5lxcvnBvdkzoJuw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9dg2us-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796412138; bh=yBtQUfuvY5L+9CMtq0kwvy2L2RHohjAZWs0lbFPbCVM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=KXrUPa/ipC0z+XoSAKGgLGS9QNQdR4LHnhM+BgAseZd7T+54WoZEsMQ6dUxVkCXSE
	 +7lqjlH4HfMjOyMakMrNrL68cB0ukPXzlCFaXJOYM+t4BpRKxWwz9lG71f4FSuWkiG
	 I0dOAuzwq/RuHW+dJnNBTekbAqkyVKy5Eehnu7M4AZLqsK0uqCn79fwQSd1zeAwvVt
	 k3BJEpLvenSGnBU6vKgpUfrJsinbGdNO3qNUmI+HfphrAdKr4n4Pjimc2GbanWdkd7
	 yCDi4/rRf8GgFnk/OxP22+8vBYpylGJ1slxF/ZEut3827cgqBcXwMy0Fd0/PGQ9+0t
	 tnUZjLs/zbxaQ==
Received: from mailhost.synopsys.com (badc-mailhost1.synopsys.com [10.192.0.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 6309440114;
	Fri,  4 Dec 2026 19:22:18 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 3B4E8A00C4;
	Fri,  4 Dec 2026 19:22:18 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Gtl0FQ17;
	dkim-atps=neutral
Received: from SN1PR07CU001.outbound.protection.outlook.com (mail-sn1pr07cu00106.outbound.protection.outlook.com [40.93.14.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 15EA2401C5;
	Fri,  4 Dec 2026 19:22:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ag9oqJAuxJsZif35SHH6UNImHoQwQBnCrdQE+FyiOLlo44AD+ptWk/ibJm+q2/jtOEFGv4+r5EVzf+PDZmpocjoetVCDK4WoWZoZXzwycUeRrtGvWeVhC3u4Fe5Y9w+MAI+kob7/2qGb28lE0cjJlePK/MK9rw3TSQnyglI6ZEQgoVnUX/TnRvvnVnrDGISt1UCFvsVWfUeeVGUtJvvEJW+YxLvXIM50AS40rxiaRxoYbHJ1kDHUNayw0qQlgsOQDBW7Adg2QGPbZOqOHnCK0jp+UzY9lIKdGDyQJF8suWVIAszSKuBWUSzP7nbYcVBHQ59/8DT5Z6lpUdlEwd/Atw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBtQUfuvY5L+9CMtq0kwvy2L2RHohjAZWs0lbFPbCVM=;
 b=NyVMWSFRlPZiEbjHMGjbzznkvnhz1akvgiPAHD3KFfvANxpagKIYMHeH4+1+3O9SGxD7mgX7aPiIpU/jnAb1ntBgIyjbsGvsLZEQJqTiBy/OGjgxv2Hic8tns7h5YrUPXq7lbf9lBghCwYvNYl7k9mtl92Y8Zs9gFJU7B0kzEY87l8BK1k7bgtYH96sL8cmIAlqQrgAgNAGPHvrLjsPdhTRA69j0qSEYwehPqm0jze9nNzoaMYuPXx3hyMu7awvj7WEGnzFH2YlhEY52NAPOaG1aVUXoIQjSVu9uaHzqyFiZvMmfNRezLjVtZ6GtsihvZGhjYyHPSld4j0IjsS9QWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBtQUfuvY5L+9CMtq0kwvy2L2RHohjAZWs0lbFPbCVM=;
 b=Gtl0FQ179a11TjHQRz3kHOewpApdQqtOx+XJGp0cwMfk6oq5LCir9UIiOBDvE0VMUAcd+dm48OnM3TSTbdbI+L9E7/KKrZv3Cq6fO3JqbYhG8PejezqtLS3nvU5XyAmdGIS+OMqHBa335YUNktSNUe/8f8rvVRU088+rjvGzVoI=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SA1PR12MB6895.namprd12.prod.outlook.com (2603:10b6:806:24e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:22:09 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:22:09 +0000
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
Subject: Re: [PATCH v2 3/3] usb: dwc2: Add USB DRD support on CV1800 series
 SoC
Thread-Topic: [PATCH v2 3/3] usb: dwc2: Add USB DRD support on CV1800 series
 SoC
Thread-Index: AQHdccExEo2qXG8RiEie3b97JLWMZ7dNZcSA
Date: Fri, 4 Dec 2026 19:22:08 +0000
Message-ID: <axMSom64bqxsXuW9@vbox>
References: <20261111055628.183891-1-inochiama@gmail.com>
 <20261111055628.183891-4-inochiama@gmail.com>
In-Reply-To: <20261111055628.183891-4-inochiama@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SA1PR12MB6895:EE_
x-ms-office365-filtering-correlation-id: cad188c4-00cf-4321-94c8-08df523be3e6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 nkIMxyKLYJpRjqxChcyol5r6dLW0xfCAXz/70kUnOHCnFvIzxbEjgxreWBpWakq9SUY566nc0IM8lrQBcSrGt1qLc28KbveRZaBt98xk1GMLrEJCYCGybAURY/HQ2SdLPJpY0oyRDKkQSqEQblF+rpIIxUWelh/XVg1KlUhjznGjnnxzQNleH/rY9P2ZHHeNkx1SW3JUrksh9XjY2DZGsGajeIkPSC8Q4izFezqDqM2xeww0a+5UMu5n5+vRwb5EIUm/WGeV5ENwmmDbWwQ8y8zfz+k6UHOXnaCIDcWtMf4vlJhPSnLkL2OtNr6trzauSO3PbT2VtMwrzCtKPwvYyhEcC1gzu0na/appQcLna18aDs0UUiD9IhLtCjGckD/l+v0HRofntaqw6IhxOcGOq0KEXcuhHyJYkgWtEI0UtDj+jSYEJVzKcUZvwAK+gC3F6ljn1Irf2On64pl6++68+/DJJN8b2s6pVEP5SMgafFcsIaZ+zna3Dq9e8BvcSU2FJxsN1+p1sSpdaFRqj5EgrLHoqUN1c7lvFB7D5EfhdRruCZKdswEGYbUPpv+XplNbXVxdGLUsw/oA6nDwn4w4ISVMchkR+qiYL9hPq0PJjaNLCCPG0jvhx+tkBiTuahDxikzt0Wl8spI20MeAHkqqLAI/SxmFVmuJ/UrqOKqSq++9Fe2Tq3yxdihDoRrQ+ln5RMEOtX+XVyDDAX2OLP9eoNzLf66sd0mQ/mRr8q+CQqk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Q2NVSVBSb0hZaHl5alVkS2dXSTd2cDdlZ0h4R3E0N3oyV2p2L3ZGeWpNL29W?=
 =?utf-8?B?b3c5VWFFTjR5eUVJTFBrNEZuR3pWeVloN1JZcTdhWlNrZ2I3a0FVRUpLaXN3?=
 =?utf-8?B?b0Fmd2ZSNVVCR1FQSkcxQjI1K0paeUd0RmZzNThqSHJRdGV6dFFmaFIwUWVF?=
 =?utf-8?B?aXlXdFp5MGNSQTFxZXJVZ3ZvSW8valR1aEtRNkUvZzNLSjBDRnF0dDFhRHdT?=
 =?utf-8?B?ZENNeHpxS3g4SXVOWTkwWjlsUC9mdzBOU0ROVHA0UlNydE9wR3JFK1NLbDZj?=
 =?utf-8?B?WklzTCtmK0pIVWx0QVNqUGY2Q3ByV0cwV2loNjA2SlQySEc1dWMxL2tDaHRJ?=
 =?utf-8?B?Yk1TS0g3YThwSWtkWEFLUnFZUWlIT1YxT3ljRnZxZjNkMzhhWlZ0MEJLenhM?=
 =?utf-8?B?M011bXorelFSdnBobmtHRFlRWng5OCtWUkJ0azIvZFZicnpmQWVqVkg4Zmg3?=
 =?utf-8?B?MCttUlNKRVZka293U0J5UjAybForSmd2eVVZcS81MmxOZTY4ZmJKYjNwTWtm?=
 =?utf-8?B?VkM5QkNXYkhEODcrcjBvaEQ4UGhBN3lyN1FrNEtPbkhYMzZOWXplcDVFK1lT?=
 =?utf-8?B?UUZqeHU3TVA4ZGo2UHNJT3M3OURldzA0K2d5TU9ES0x2UWpIY2dQZ2ludUlN?=
 =?utf-8?B?d25nUjFrWUJYRm0xVEFBRDBiTWMyVitmcUdqT1VkcnpDNFd0ZjVUUGRwcW1K?=
 =?utf-8?B?Qk8rY0FhRVVmclk1Ymw3YWU2bk1NUXJiK2pQSmNDUGJML0ZBdmtYMmhLZ0xv?=
 =?utf-8?B?UXYxMi9yWXVkQ1Q0ek01ZjM3T2RkRW5VOGNWaTlVeXFpcGhYSmRWM2JFYUpJ?=
 =?utf-8?B?UUxkemtib0VIQ1VCcURCV1hObXpMcStuRkZ0dm9JT2RPQ3NtZktTNVVSNzdC?=
 =?utf-8?B?M3FlMHNSUGlueFZuZlRKMHZDa0xCSmR1NGVSYmtKNmY2T0pLcWJMT0phZDN3?=
 =?utf-8?B?Mi93WnFETUVhRGp4V2ZBOEVHSG92ZEtjVTFJU2laajF5ME1EOGVvcndBYjV2?=
 =?utf-8?B?SUxaeGYvQXRsRGdaYjdYN3R2cFREUDBRc0NtMlBaSW9iWVJYZnJvelR6MFpU?=
 =?utf-8?B?eXNmQ3F6NS9qUFIyeEN4VUx4NlFMMFBVWlFlV3hQTTh6bzhkVEdLWjhnZWh3?=
 =?utf-8?B?enhvYkxFTUlVZE5UajlLODA4SGpRcklCakJKNDEyZTU4NWh3RkowMUdiTFMw?=
 =?utf-8?B?M0JKRnAxUXRUWjNiczNvbGhGQUxEdW1XQU1FWnRDcjdJQlFYU0hVTHVTcjN6?=
 =?utf-8?B?ZnZ4b0RTVVcwTk9xMXA2VklHYmN1d2l0dVlLYk00UWJIRTdmOEpSRW1NSy9u?=
 =?utf-8?B?TW5uQXdwUmJ5aSt3aU53K1Foc3BTdkNNY0VNaHFtVWs0aHBsL2pEd0wwVmJz?=
 =?utf-8?B?YzlhWUdRMG9KRWdFZFpHQ0RBQ09LUG5pTlZsM25TL3hKMlh2QnJDeEFmODl3?=
 =?utf-8?B?aktBNTFEejZDM0d0MTVoOVBTMWVPRk13TWtOYVFaMjNjeUFzWUVkTFczdXFD?=
 =?utf-8?B?dlcveW1HemtISjAydDJsSHFNcVpzalNzR0k0OVV2RC84elBpaUlhMnpycnF5?=
 =?utf-8?B?WnhZdmtNcFN6S2Q5RVhHam1KZzJnWWZuY2hVZTIzZml4bU0zeWdLcG9VajJv?=
 =?utf-8?B?V1BYcTM4Qk9DeUhwQlJRYThpVGF1ODQ3YlloT0Q4RlRRSFhwdXltdGUrc2pB?=
 =?utf-8?B?QnhyK2FUWC9nTm1CenNTQlczYnZOU0ZiV1RvTlRyby8xbkNuMVdUWStnYXYz?=
 =?utf-8?B?WFVBL01DcEpLYmVFWUQrQTNHdmwzbzRianhvQS9TdW1DOHVPa3VZVy83ZkNx?=
 =?utf-8?B?WlVjSEQzSUhrY3pvdmd3WHpnd0ZVdHpUSUxQUzMrR2l4QkVpcFl5dnNJQnRq?=
 =?utf-8?B?RC82OS9EaUdLRHUvNVJIVkFITEsrRkFHaUc2WEhMN1ROQ25ORFIvYUkvM01P?=
 =?utf-8?B?cC9PWVJ2L2FLSU9ycHlQWVlvYURDVUJXc2hPNTdUd0JjdjBIZHdDUXRYUUUx?=
 =?utf-8?B?b2tYa2tsRzdCM3h5S3NDZzVDU0UyNjdUMnhtQnZKUHIxSG9Vd0ZoK3lzaTFw?=
 =?utf-8?B?clI4WXlTTW9FNGdERUpYcXNIcWJ3NXhSWmsvT3lIeG1CVUJMdnFIdHQ4T3k0?=
 =?utf-8?B?SGhtUit3blBna2JyRGZUSFZrMnhCMzRQYkhsUFhJRlMwbDhGOEZrR2hwT0hp?=
 =?utf-8?B?Y1RzQm5DVnJ5YnJoMDY2S1ZPdG9PeHNMY1JFa25rQkYyN0NmTGVSa0VVMTFW?=
 =?utf-8?B?Q09MaW8wRWtaWmpYR1hHNjN2YW9vZTRZQjV3aUd4eTdSU3o4VTJtUENtS2lE?=
 =?utf-8?B?QWFmTDNIb3ZHU1FMbnJxaEdpaXVhRFdGK0x1RFhzSjVSOGl6WTNKZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B9A65A16DC05EF419EA0396709065845@namprd12.prod.outlook.com>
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
	RcIdxpZv03CkJJlIMJ59ENEwnzniZuiAx32/wrwEwbXPYo/ypUcrPF1jQNXsxJ0d6TrsxSbsVlrhqYvaEuzH90jfueMuLY9JulVLcDrh6DHlU6mbFAl4YbTvZFyTzmoFO5Q4DmjO2VvognpLSxGD+7sQsKPl9hggH0jZu3APXDKKaymRcQ5r6TwXxeCYhRGsvX7cQQd7N7ejXW6mWWavzMfBrhytGeyNZqTavN16BF7VpAo7WE6sRZBP3whJaaR0kk4iULkk4upkncodblueW/Y6oicPKogf1750XlpEcSaL2ejKZF52NtU6ey/aPuObe8tWFBF/08L2JwfLLOXpEQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	5dPI05gaRNAFgaDLXyiYiwxpFYU4rmirBNtyjiuryOR/1wI4z7Le+KKo3ztT2p+7pLIbzkssTWVBrBaMBOyV7rEh1lD0P7+9Nw4HQRwdhwnzishahNYx4O7yvHVAQV9DThvvUinNixiDg5Fuk3N7kC38x1MIX7vQm4Gv7H3rWRCxjoqwHkT5h+Ek1vFLsvHnZcTHkI/m2VUb9WoXiih4hCHSYnWHnQDeYe2WRz3AWM0X5QYvumHRpOL6P5rxnqiyO1TgKoZOgTcBy/sVNX+ufGE6oVDOcVNpa4mJv2jPdOIixFnTZSUd6U5FTfyUDNhQv12DsBPTZzEJ/1EVUgaFTAtDeOq7ynZYumaa15KTqAwJMRdWG3aV6L/Yxhd9bDw5FVICfUloxbCLWzlFLuncCXbTqXztcGqnvIpdWWa/eI+HKk6Ih/KtuQ9lJ+/51KIe9QzbTHpY3StJY7VVGZAgHB4Xdbu2hDzAIb8b2WgKE1pMi9INqZOJYeDtKyHE+nobxbtVKf8mSXXkPgT4U0t4AK4mzQKDwID/gG3a95VoZ0VLPwRc9oqKFl/kAS+OOsKe8eKsDqFYiXLJlTyAEdMiLuAwva+5quA7xXGdK2YJqzEhTN3TleMX+ZA+pECQgcuhGcldXWgHBurLKSwqID7xIg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cad188c4-00cf-4321-94c8-08df523be3e6
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 19:22:08.9501
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vJf3xj3gFous0eDiu6u5BX51M9yH0qUfefH1n/COljpxrZyUFHmfmMouI+cwyinjs9PRFHofwifcFDpRgsSwmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6895
X-Authority-Analysis: v=2.4 cv=JsFkP84C c=1 sm=1 tr=0 ts=6b1312eb cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=pGLkceISAAAA:8 a=LSlj9PY-cGFppVUF4wIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: V6l-R8ywWAL__cI4DGS8DYsdy-zTwQjI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfX2+0HOkadn35v
 OA06qmfXZF5jcPLlgZZcY4vGXjERyeKwcuvQIhAKzM+uXnzupnDYlGv4Z2xcKlzCOs70MxKzr7/
 HvujnJuYUKsd0igBJEUIGLSox5iZ868=
X-Proofpoint-GUID: V6l-R8ywWAL__cI4DGS8DYsdy-zTwQjI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NyBTYWx0ZWRfX4A305A2Qp8Kc
 OoE+9wKluupFqtL8JK0MX4ztBsdsO8LpVi6GrH1gJDWPcSv1Cf9eCq4C0ooN69AQYn7q/N9q4/1
 46yAKfJmheKJaN4RyzK+Sf0jBHYX4zahLw/5IbDmkzYK9s55RjIFMIfdbLdbgoS1OP8hxXHtLRt
 QrTLZjWsxWyy05V/gEJL7PPn7xEP2kgPQ5sXtfZfZ70tq85DolwldMD0LXOGvHQ7Q8GEp16ucVX
 28grH8Ip3mM2IKAESKwi0+jneQU/IGfBVqgmMHii9JYcAfe7eawtFo6ebtnJtr8cC8RIlyr9eBt
 I0NLiARvpkbv6D8SQgUbwSo41ilbH2VJiGrRvUDzDzvIY1aFq14MiP7NCsF49iUc+fdoOHbQKfu
 cmr8J5r5jSlcEPIvNt5fueTn9nwOZkC9Mqd8Azmsej2AIaGJ2k+/CbpfahUI7ugvvW56sslP7Vw
 QhOPgIWCRO8FGvKXoBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 phishscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040077

T24gV2VkLCBOb3YgMTEsIDIwMjYsIElub2NoaSBBbWFvdG8gd3JvdGU6DQo+IE9uIENWMTgwMCBz
ZXJpZXMgU29DLCBpdCBoYXMgYSBwcm9ibGVtIHRoYXQgaXQgZW50ZXJzIHRoZSByb2xlIHN3aXRj
aA0KPiB3aXRoIGEgcGVyc2lzdGVudCBTZXNzaW9uIEVuZCBEZXRlY3RlZCBpbnRlcnJ1cHQuIEFz
IGEgcmVzdWx0LCBHT1RHSU5UDQo+IGJpdCAyIHJlbWFpbnMgc2V0IGFmdGVyIHdyaXRlLW9uZS10
by1jbGVhciBhY2Nlc3NlcyBhbmQgcHJldmVudHMgYQ0KPiBub3JtYWwgYm9vdC4NCj4gDQo+IEtl
ZXBpbmcgdGhlIEJWQUxJRCBvdmVycmlkZSBhc3NlcnRlZCBpbiBob3N0IG1vZGUgYXZvaWRzIHRo
ZSBvYnNlcnZlZA0KPiBpbnRlcnJ1cHQgc3Rvcm0gd2hpbGUgYWxsb3dpbmcgaG9zdCBlbnVtZXJh
dGlvbiBhbmQgZGV2aWNlIG9wZXJhdGlvbi4NCj4gQXMgdGhlIEJWQUxPVkFMIGZpZWxkIGlzIGRl
dmljZSBvbmx5IGluIHRoZSBkYXRhc2hlZXQsIHRoaXMgY2hhbmdlIGlzDQo+IGFkZGVkIGFzIGEg
cXVpcmsuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBJbm9jaGkgQW1hb3RvIDxpbm9jaGlhbWFAZ21h
aWwuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzIvY29yZS5oICAgfCAgMyArKysNCj4g
IGRyaXZlcnMvdXNiL2R3YzIvZHJkLmMgICAgfCAyOSArKysrKysrKysrKysrKysrKysrKystLS0t
LS0tLQ0KPiAgZHJpdmVycy91c2IvZHdjMi9wYXJhbXMuYyB8ICAxICsNCj4gIDMgZmlsZXMgY2hh
bmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkNCj4gDQoNClBsZWFzZSBhZGRy
ZXNzIFNhc2hpa28ncyByZXZpZXcuDQoNClRoYW5rcywNClRoaW5o
