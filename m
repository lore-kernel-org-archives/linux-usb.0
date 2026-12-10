Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796869132;
	b=RkYG7V7zd7gsTz2Rky5R8GBR3L9mHXOoMeCqU5oasQcofaN/nNiMI6lNmS7d6DQxgLbL
	 xNby4mw0QZR+6nfzM7Surswj94UQ+w/k+IMc/Ajf4BlczuMfZ5D0lOfZlTYaTT8jfZcEi
	 WHnXhWzeLAGa1D2ld/ZnHLB2m78r4brDzCeOc35j39dtZkqUNghI2q7qRyHMhZt/lutuy
	 J9BgfmbGsBF7F4TVwLxwXJMYIvy8g58Hl773Zb8raBfLb3n3Bj2O47lPexY0IjpFqcp6f
	 RKoWO3L9YFcLR6C9KluhnyN53sbAxiwROPMFk/0/RjGp0PQW2kyNiRYfECWPqo1AppA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869132;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WK5wIcs34la38QxUFuyGVxF51fervVv3y6wNMbu+m3k=;
	b=3oaVMxXXncWYBa5vF+SHk10dNe1N7uHjeD9guxV6391dq7MSuuryqKyBLIJrTywN9Va6
	 x5kfgJmb4Nno13BjwpwdbQGGrYYKb/fZ1knyuSQzwKWw6NSkHhCCC1CtIfXKJYfLttk59
	 heO2pComKrMBhDKxA/S/DYMqZ9URbbPDXvm3Iy1CEH7CMrR/BS6/LY8B875CA8f+ZrAM6
	 4vjF2fxOB75xQtRn08vj0j7ChJLYviWN3qHika0VhRKQWmzlDdtyPrhMe2+Ath0OsgkIh
	 ewuuDqcNq1psyao/0LgCFcCYqB+v5wtB6ykWLANBzxxFhi8Icvoudh2PzCKVxeqF7uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="QZVv/UNr";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=BEh3NgWG;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b="RWEf9/N0";
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F41606A31A;
	Thu, 10 Dec 2026 02:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=QZVv/UNr;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=BEh3NgWG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=RWEf9/N0
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1ErF51891091;
	Wed, 9 Dec 2026 18:18:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=WK5wIcs34la38QxUFuyGVxF51fervVv3y6wNMbu+m3k=; b=
	QZVv/UNrMA6KL2V8PVNYaZ8fTn/S4Nr0qODTc37w0XujeqbUZ8FF5VhAvnqW5pgv
	BB40TsvPJU25edUaixusT0xVgwdHoIdztCjLGor8TU0lj+p9hjjt7fPIlrpQ7jxf
	1PaBJb086RbViUxQXy9TR0Q6pB/WtKUmqAag+OEYT+CQ+P08dGrfm8w1TFyxoQbD
	lnH2kIdcyvW68NHXw+FNXYCJk59thsSZGLOTK1pYuhH/vNz1FvPwUHb1I0HFCZlB
	I5IWnDWXWgxAJomOGohCt40T0nM/ANnYRiH4QSQzUiedu4c+s5RQysx5Ig9r0tnV
	h84lBVlAGOpmD/uJalq5EQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jfj8jr72g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 18:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796869117; bh=WK5wIcs34la38QxUFuyGVxF51fervVv3y6wNMbu+m3k=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=BEh3NgWGgJdz65PyxBdk72p0fvYObXu/Zy6zBymjl2lbVm8PLeQVUUhfFHITKP6Qb
	 8Be0Ls6pRtFX4SLU0su3MrNLRNOBc/rHAxJCbCF1H4UBGZndc++ryZkW+T8HJDiPqZ
	 1vVB3YYp2el2zJklrDZeVE9Gf07Xs0LIzSChAb59n1dqrjlxqJqDdpTJ0mCBJ7uhcH
	 W6xVg0KrL3vg3DZ/6QYuwGmoJjrEBbAlHXzMypNIlYF++X5hshchRtvKluU9uFltlI
	 Gd2zY/lrGeO/An1Hoof3zSvq3f9/ngdKbVh22L5/U6HyASHCaQEAN1M9S4YRGb9p6M
	 QAqctOq1LgWuw==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 543254019C;
	Thu, 10 Dec 2026 02:18:36 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 94F42A0A0D;
	Thu, 10 Dec 2026 02:18:36 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=RWEf9/N0;
	dkim-atps=neutral
Received: from CO1PR07CU001.outbound.protection.outlook.com (mail-co1pr07cu00105.outbound.protection.outlook.com [40.93.10.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 36C0C401AC;
	Thu, 10 Dec 2026 02:18:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ohWykjbb3EJerzHZXInNhT7AcQANfDsFGjN0LnSUVdRcbU5EDcatMnEP0EqdZLi0baPiPAaAnBOwVkwOvo2St0xKlLb0ZC0JUThpxW5H5zyWkk3W00uhgssHk6mc6XZXRZ3LTssjeU3wTw0JuSspLtAROf6Omppl9gN58dQNPPwT7HMr+lKOjkvMFhx1u55pdgSGbHiufesSTqqVUmd4EaTVYqeao5ODrbxlMLn2o38p0AM+xXC+ySJWYZcgJXw9O2s2X8nfiwx3pP/pmFnyWlhnDyFG65xXihJkLchHSc2KBx5WeRgRE6mc7mhK2oRGv7YHNYCvCGmM0fTtrIQwxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WK5wIcs34la38QxUFuyGVxF51fervVv3y6wNMbu+m3k=;
 b=BlxvREwUmAlaCtLqwJTPbrHPYT6bCpzjZraJGsuV05sgztyQyjc9m12ghsrIgfeWsfaUiWRRKRkxlayfl+QRQZKe26wbfXG4mzUdvmum8yMfBlNHCor5ZhEHU86ZG0Zo56Vw411uW/x3l3t3k3335rxkBfXClET7nw7qM/ObC7vRHZH7zoQNh3vdwZ486AOajiS0BaBJUM/PYiun6m43avL+pnG3YgTRSxmPLhuc+3sqjd9mT8xhyeMhxbFEQab7zfEpnMfD9lcUmODT5unUtbO1IypEQYiIgwowNx+z8QnascZJnmbINvPnPNbNXDJplJZqfECpekmn4qf1wPxECg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WK5wIcs34la38QxUFuyGVxF51fervVv3y6wNMbu+m3k=;
 b=RWEf9/N0nEdggl2kRju8XlvLIfvEtYNUb2/xSYVeQxsCqyhAsq5LJ714i5aW0pES63M84CJ8Qse/wdyUZG1AHNjGGDuSduSm3Gy5NWdlucjavc0LNXeTnVB9FIo99aLPgbnf4a0YRDOBzD79TI06U60VFD00I3LXnAZocSFSeNc=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by IA0PPF95ABFC125.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bdb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 02:18:24 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 02:18:24 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Marek Vasut <marex@nabladev.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-stm32@st-md-mailman.stormreply.com" <linux-stm32@st-md-mailman.stormreply.com>
Subject: Re: [PATCH] usb: dwc3: cascade usb-role down to the phys with
 phy_set_mode_ext
Thread-Topic: [PATCH] usb: dwc3: cascade usb-role down to the phys with
 phy_set_mode_ext
Thread-Index: AQHdLmXjnpB2U6EtP0+8X4vCP5GCq7dVY62AgADY5YA=
Date: Thu, 10 Dec 2026 02:18:23 +0000
Message-ID: <axoKdWUZQUHU5xSE@vbox>
References: <20260817163101.6203-1-fabrice.gasnier@foss.st.com>
 <00df3c67-e70a-4aa5-9dec-c5d5709f9cd1@foss.st.com>
In-Reply-To: <00df3c67-e70a-4aa5-9dec-c5d5709f9cd1@foss.st.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|IA0PPF95ABFC125:EE_
x-ms-office365-filtering-correlation-id: de34c540-51af-4bec-38dc-08df5663de3c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|38070700021|261022075727099003|261022113327099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261021133027099003|261021130227099003|261026130827099003|261026140227099003|261028144727099003|261022115727099003|261021135927099003|261022105027099003|261026135527099003|22082099003|18002099003|11063799006|4143699003|4133799003;
x-microsoft-antispam-message-info:
 joZ1MTxhfcBLJHngiNKrypX3tbS6nWKd3xmWdAKf3L9hfeJ2/tlxlH6IwyyR01oRq5bf/wPZcMLrwLoDppdhq13p1eJ5KDZCijOK4LQCYxXBFDJxG0aSHFL2Jei9BWdRSMlTcduGBJo7fJXh9uCjzwvANtsV33w1qPLGK2KjRVIP5sWNS9znuBOISWYbvPJ5sKbND7F++iaQPLrNo7I9ReutkFRlmCV7ppa03kTsiSOor1qIOsKzQYNnejZbnPLjzIprRWUmDfn50sD6Fr4AMpzUhYU+wP1AEOIXF+7a1eHG14bzd2uXs+h2d3KipO/xOo4KR18FHN+HL66KwodIAHeWVyJvbog3DUnSytkOBX+CU34NZDoX+fZtfUelPop9cE1Le8hIFeV6gg1azkxLDqu45u4Ac2IVXD8rZIXxQllktapAl8pjoQ4niz5/pa4Zgh6N6nm16fG4BQruwIVj9qv+BOtL2y2B6iRJqM94hPspYEXjLzyXnjepbZz0DzR2QJCnaugCr01914X0DUQ+HtFzepzMCje22pa0wNF+bW5JSkKPTo6Ckzq2ru6mKS19o5MSLU1D9IHCOz4Q8WvY4hzwYgWWWIkNgnQC2/oUeT7X6v2ZdKg68FGZu21mkCsuHgw9YghbAr6m4R2XTEbG3y5WKNWpJfz+erKzOdvjR26OWxoY/IhNsmbi1DT0o+Ko
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(38070700021)(261022075727099003)(261022113327099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021133027099003)(261021130227099003)(261026130827099003)(261026140227099003)(261028144727099003)(261022115727099003)(261021135927099003)(261022105027099003)(261026135527099003)(22082099003)(18002099003)(11063799006)(4143699003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2pDTmZack1yVDB1RXg2Q1dRR0dZL3JIaDQxUDdvQXJucFlGZlRORlN6OTJj?=
 =?utf-8?B?NTVvZkhIN00xMEc4dGVrWjVsNWpGQWxTRUpyUXFtZlo3SDZ1cEYwVlExRy9H?=
 =?utf-8?B?a2s0NlZBajI1amNXcFZZYklHOTZVbDk1TUcva2EzazZESTJ4ZlVYdUlDSUJI?=
 =?utf-8?B?NTJ5SFNSdTdhbVl6VWhNWGs4VDJyUEovTWJWNThCdVlIYzYvdEI3MklDeDRY?=
 =?utf-8?B?ZkNrMGw1aXRjcVRSQktXblJTOHV6VVVpV1FnZUJyUmNVZjlSS0h3MjdOcDZP?=
 =?utf-8?B?cVlScDkrNkdmNmwrZUNEeU96eURqcU5rZDNMYVhaOHdvQlFMZnQ2TEZXbXN4?=
 =?utf-8?B?aWl4M3VvU2E2T1FaK3RVRTd4d3VzMnk5S0JPNG1YNmM3MUF2Q01TN0dCUCsx?=
 =?utf-8?B?a0JBeEhtbWxjMW45UHlRYXJpZy83S3pKK0l4QWVmT3lhcW5kMFVQMFpTVGdi?=
 =?utf-8?B?cDVzRFlsU1FWVTBONW5qcUkvNU0rVmNKU1pDVnNlY2gxM1RndmhOTTlPYW9w?=
 =?utf-8?B?dXdqdUF6MXZaN09kMzJ3QlU5Zk1RbVVzdk9ERmhKWEpibEZ2RnYyQ3ZXLzRO?=
 =?utf-8?B?ck5pSEQyNFZnRURqL0JBc29vYVd0OTVGczJkK0dmOHJQSU0rODZXQjRKZUZ1?=
 =?utf-8?B?dWNSR29KbTN0Qk9GUXgwd0R1TU9LTU5DNTRrZ2Z5N1VhNllIZjdwdmhtMzMx?=
 =?utf-8?B?aVFjYWQzeWhicUduV2MrZ3luYU01TllTUkJ6c2dvMGRTTFBCTUxhdUNvNHFh?=
 =?utf-8?B?WE44WG9WRU1UU2RwTWpUQml2aXdKRXh2L0JYaTVwNzB6VC84WmhHRkRSUDlM?=
 =?utf-8?B?QmdDbGlxN1ZESFFyWk1mNTQxTWFkNWVPRFAwWldFTnVGaC8zLzNSajcvbG9h?=
 =?utf-8?B?OHJpMHBCeERpZjVHWk1CMzEwRUZCWUlHM0sxSW1TQ0pHN1h5SC9wOC8wM1A2?=
 =?utf-8?B?TXRZS1Z3emhQMnM1b0dCZlVxQTRaTjY0bnFESmlXK2g2VHdsN1RXWkVwRTk5?=
 =?utf-8?B?S1JaNVZtV3VuQVRNMGRCcnROZjQ5TmpNdyt2ekZOaVY4WEorN0N1bEZ5dEFj?=
 =?utf-8?B?VTJaQWNvd2Q1RW9Ub0w5MWx3cjNDNURRcGMxdEJVSkxLS2hwOHBqVTFZbWRB?=
 =?utf-8?B?OVVxOWlMYkh4RlhTSEFENCtIS283RklTd2FQa296QVI1ZGhQRjNVWHJVN1kw?=
 =?utf-8?B?MjJEYW45ZXZGQjF1aGtrZ1RzUkMzK3FMdS8rODA2SzNyRWdCcmtQRU9tZW83?=
 =?utf-8?B?aDVXaW53UVdOUnJWd0F2eVFTWmlmSXRJQkhyTU5ndWpEV3doZ0ttUFhyUndI?=
 =?utf-8?B?ZlYzQUZhOXVYeXQwVkRiM0dpRlIzVld1WnFQSUphMWRrbHVubUpER3V6R3FC?=
 =?utf-8?B?QkxLa1dsU0s2OTNTVXZUV1NXN0RqOUtPWnExaGdtWHVyTzViTURhNldjNm5M?=
 =?utf-8?B?ZTF4a1NtTVBwdXBFbkloeTNyT2p6ZEljT3BrY1NuVWpPMUVvQTNJYWJQZG1a?=
 =?utf-8?B?L3MyWkhXVlZUSmE4aW5sUnE4SW1zMDJLanlRWWx3UmF6d1pqeXBpSk1aQ2xa?=
 =?utf-8?B?aTc1RndRd3JGajBrYXdMMkl3RkI2QkxtaXQwYUdXVU1rSGZHME85VTg5Z0lj?=
 =?utf-8?B?dmJjc0c2eXoxL3RNV2UyRGpqb0gzSGc1R0MrellmZkVnVFNSMFh6c0xUdkcr?=
 =?utf-8?B?VjFQOW93UTBoSnJnYTUwU3pMeHhidUMyUE5OSi80VHdqUUk3UlJhclRyQWYy?=
 =?utf-8?B?d0hhaE14bjNKSmloYUxIQlRnTC8xSXZNSHdZR0lwcmExMU9McVNRMzQreU1D?=
 =?utf-8?B?d2V3STBldmRLRmVzdk5hdCt6V0wvVlRrWFA0UUc5UFp1YVkxMVdXcUNMcUJE?=
 =?utf-8?B?MWxCOHVkWUNDK2JnWHpiNERjVjlWYXlVOUZhRXNDYzRaUTJhRlBQYTZWUkNO?=
 =?utf-8?B?MVlTblBrNzlNRWNKdzc4SDZFcFVFL1BFMVZRemdPSlZDSWpnbURmMUFjQjdS?=
 =?utf-8?B?SndMOVRVcmZkNFVIWExQWWdWOWhMS1Rlb25kT29UTGFFVkpJRURTN3NCb2Ja?=
 =?utf-8?B?VWthRmxhT3ArOGw5WC9zRU5maGkzVE5vUEd3S1ZReXFRM1ZucU1EMldQeXdo?=
 =?utf-8?B?d0FmcFgxU3dZbGM2amN5cDd3SXY5ZmVBQ2wxOURwTXFyMTgyNXFUallNbXo2?=
 =?utf-8?B?UkVqVTZPVGhiVnZCV0U0YStzZ0czMi9BSmZRc21ORkZ3VU8wc0VtR1FOWWpY?=
 =?utf-8?B?RnRtd2pzTkFmNzM1V2VXS2ZFbEIyRG5zbzRXWlJ1VDBqNkUwTm5TQjZMOW1h?=
 =?utf-8?B?T0tBOUIvNUg0b0hhcno2WDl0SFBNSGVTVmM4eGo1czBUNE8vRU9udz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8DC501E26251984EBBFCAEDB2D136569@namprd12.prod.outlook.com>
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
	SkqMXL7njwtDo1HY6sOilCFKiTSZaYp/DLRe+IBry1b/RztDkwwqYcggTY2HbBzH8skYwDCvvd6m1AL7AjXyo+9TLVbLgz1ussG6pxoBEAy0r88iyHcB7+/R6h/oGH22ZgqmgNp7f6Dh2TyN+n6graZeA6xXyvl0CF/5gHq1NyypHYVHsNfq8nSc1YioYrS1qOT1A7MSCSTw1Fh1CM4ynSwl7TN9RQsF98QX+86u/P0CGtTvRGwgLy8bfqd5ZKsO1WBWndNeYmQGCOOYSop9QqTv5Md8RxcU4qg1Yg8hGOb9oItOGeX9UK2Mkv751yDpUs4fDfE4srG9NN5y78ivlg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	AbCI+jKIxFdnJI3/O4dYoyP/vUnQrVxDj+PsD0xfs3guDCwZrYbasbg+b+ZsgkhVaXbJ3cldUPNtQAEIAGDiC+Cb34ia4VBz60XLrN7Wg2+C1fKrZHhreQFrg54y0RJ1VSr00WnsfbNRsa1BHSdmTMlX94Qav6EE0T60ggeubK/We7kWjPf+99stVATZmUIHKumbeTxMSbPLcVDTJ+CjrSGZJaL6fgpzHZNb9HBK9Db4XL3uBK4ju8SPSCgq37d2y9GAy/3R3WbUVZKyCqEMEaGm3LYnUqLe7I6uQub6tFtgYBDOCT2bXxpAg4sn3omJXAF1IAejAJvG8+H0MJzDql0YEnLe5xFqlsCGz17m2aG+sJpzu34Ne6qI8oeAJIFxt2ZU33nFQmeYIorjkML/TrRCbsyqzhskhCx/7npCJoxx8rizdHQb+MwABGF4QhlAQYIlPmYAma2dP5ZyyOIYEop9UGFfPTDqHnCQ+Bq+t3wBZMgXu00OzCzByGU48EDjq+ZfA/l4hJK5JrFymPA8lX4BbFLiRuGymCgmzKkizrQaH8oUCNREyy+TH76nafXlbvkNUQUJt0uhVwkrxbh/fxTUbmxgmvtDypEN0A72KgRZurimMyzUhDZAL6vusgVsUeEQ9jEdRrd3lu58ppRo7A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de34c540-51af-4bec-38dc-08df5663de3c
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:18:23.9228
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GLvGs8a7MEUOwVnjXCtS+TIrhMO7DB6f3J4hZ2iG5QHNsEY0G3iCxHqRNgeK78sn5AcVthHQdCb21oVMj2B9Hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF95ABFC125
X-Proofpoint-GUID: D9Hefdp8oFRLqnNcMpj6WlfNdbCDvpUa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX/UjM1QLu3LJz
 TtFL9y/7XBrBDxjo7542ni/zOrmA61YHSEOUZE6HI0JDmhoYoKpNNPZEWQp4zH/IkeKngAeIlb5
 S4DMaD2wCRcr+T1h/Tc0aGBu7O2Ff4s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX+1NmgTmrap9+
 YSfukZaxtl/T3L2znbnrQJMCwCU0dr6SvLOVJ1evbqYTsXcNMvMzk1KI3H8aDXOtn8AHetzZtgN
 u0v1/SpG6C8WowpXQq7I+W8XVmX0vlc+HDo7qdtldGDd0ifc8UgqedYIZquag9Z812F67jeAb1Z
 0HBvq1YAh53ut+LIax9txMtcjfEnqAMDeT0ykTDZdhs36pgBCegQKY3zpnbuEGsBPhKZaJPyIXK
 MaRRQksSYlXpIONns78BRHmhQMaCyTPYKdW0mFgTZRCPqcOUvJajMjmts0NcAKhKGQWtE4pXPil
 DSQ3ETl6hoUvXNpLz/kYVMfncfNN6B8OYiBkl9ykO7GNC/cLEBK95in1/Yj9ITZlkbuv6pZOyKl
 3blbdeROGw+9KMxuKVcAGwqNATwsrhPHXuxlE9tSLlObR2zsCyxkwq1Jfmn6Fv8vQG/TuXb38e7
 Qbbbrv8rYwUkFnQ1Zkg==
X-Proofpoint-ORIG-GUID: D9Hefdp8oFRLqnNcMpj6WlfNdbCDvpUa
X-Authority-Analysis: v=2.4 cv=Ye0odARf c=1 sm=1 tr=0 ts=6b1a0bfe cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=p-LfKV-GAAAA:8 a=8b9GpE9nAAAA:8 a=Y6ZjgG06WdklkAytZogA:9
 a=QEXdDO2ut3YA:10 a=97BuGM4RKn6GwmfqMd6i:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 clxscore=1015
 malwarescore=0 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 adultscore=0 bulkscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612100008

SGkgRmFicmljZSwNCg0KT24gV2VkLCBEZWMgMDksIDIwMjYsIEZhYnJpY2UgR2FzbmllciB3cm90
ZToNCj4gT24gOC8xNy8yNiAxODozMCwgRmFicmljZSBHYXNuaWVyIHdyb3RlOg0KPiA+IEZyb206
IFBhbmthaiBEZXYgPHBhbmthai5kZXZAc3QuY29tPg0KPiA+IA0KPiA+IGR3YzNfdXNiX3JvbGVf
c3dpdGNoX3NldCBjYWxsYmFjayBwcm92aWRlcyB1c2Jfcm9sZSBkYXRhIGZvcg0KPiA+IGVhY2gg
Y2FibGUgY2hhbmdlIGV2ZW50LCB1c2Jfcm9sZSBpbmZvcm1hdGlvbiBuZWVkcyB0byBiZSBwYXNz
ZWQNCj4gPiB0byB0aGUgcGh5IGludGVyZmFjZSAocGh5X3NldF9tb2RlKSwgZWFjaCB0aW1lIHRo
ZSBldmVudCBoYXBwZW5zLg0KPiA+IA0KPiA+IEN1cnJlbnRseSB1c2Jfcm9sZSAibm9uZSIgaXMg
bm90IHVzZWQsIGFsc28gdGhlIHBoeV9zZXRfbW9kZSBpcyBvbmx5DQo+ID4gY2FsbGVkIHdoZW4g
dGhlcmUgaXMgYSBtb2RlIGNoYW5nZS4NCj4gPiANCj4gPiBNb2RpZmljYXRpb25zIGhlcmUgcGFz
cyB0aGUgdXNiX3JvbGUgdG8gcGh5X3NldF9tb2RlLCBhbHNvIHBoeV9zZXRfbW9kZQ0KPiA+IGlz
IGNhbGxlZCBlYWNoIHRpbWUgdGhlIHJvbGUgc3dpdGNoIGV2ZW50IGhhcHBlbnMuDQo+ID4gDQo+
ID4gQWltIGlzIHRvIHN1cHBvcnQgcm9sZS1zd2l0Y2ggZm9yIHN0bTMybXAyNSwgdG8gcHJvcGVy
bHkgZW5hYmxlL2Rpc2FibGUNCj4gPiBwdWxsLXVwIG9uIEQrIGFuZCBWYnVzIHZhbGlkIGVudHJ5
IG9mIHRoZSBQSFlzIGRlcGVuZGluZyBvbiB1c2Itcm9sZToNCj4gPiBVU0JfUk9MRV9OT05FLCBV
U0JfUk9MRV9ERVZJQ0Ugb3IgVVNCX1JPTEVfSE9TVC4NCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5
OiBQYW5rYWogRGV2IDxwYW5rYWouZGV2QHN0LmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBGYWJy
aWNlIEdhc25pZXIgPGZhYnJpY2UuZ2FzbmllckBmb3NzLnN0LmNvbT4NCj4gPiAtLS0NCj4gPiBU
ZXN0ZWQgb24gdG9wIG9mOg0KPiA+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczov
L2xvcmUua2VybmVsLm9yZy9saW51eC1waHkvMjAyNjA4MTYyMTM4NDkuMTA0NDA3My0xLW1hcmV4
QG5hYmxhZGV2LmNvbS9fXzshIUE0RjJSOUdfcGchZGxKZmdCaU5IdF9UWGtCWkZXTEZiOXhUZFBo
SXRnRTJ0SXR6aWFCZ2l1VnFIVHlyMkhUQ25nMV9nNnFnQ2tCRHhsQ2IzWXBCUDAwYmdyX3QtMTMx
ZGNZZlktNy1OcUNiJCANCj4gDQo+IA0KPiBIaSBUaGluaCwNCj4gDQo+IEdlbnRsZSByZW1pbmRl
ciwgY291bGQgeW91IHJldmlldyB0aGlzIHBhdGNoID8NCj4gDQoNClNvcnJ5LCB0aGlzIGdvdCBs
b3N0IGluIG15IGluYm94LiBJdCBubyBsb25nZXIgYXBwbGllcyBvbiBHcmVnJ3MNCnVzYi10ZXN0
aW5nIGJyYW5jaC4gQ291bGQgeW91IHBsZWFzZSByZWJhc2U/DQoNClRoYW5rcywNClRoaW5o
