Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796954326;
	b=AvlTo7Qc8D7SI04WQHVsuRYjIVBwFKXeGCqbWYYO6he5Cu0B8MLi02CYB3RqAC2sXF7+
	 AdRtR87+h29wqjpgewo5NrIFC07DteuLjRt6zBEo/ui5fWGnLAGiF4tRhOpNNPbk/gdHv
	 yVxL1CNjvob6QpxKJG/MBFzDXdxlq4Nu49jSB/0yhXtpoRNPb3f5BJtG1NEs44CFOsMLA
	 BUagCkNlTC0jfjkWS3LDyXahCgfG6ugFYDCRh1zjJ+KvTEBcE42b/3o0Bjc5iIRoLUq6B
	 IS7G7HooqJxUOGMjYEFPcXnilCTdUejM3ho1AqTU5cysOV78VCM0ji6/v8EfgocztaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954326;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tht2XdgT0X7Q4pvUmIM8PvU5M+wLlhOnMYcmeErnpUk=;
	b=CN+DkfNkRNpdM/3jBXaEjpfC2FJ65tJymAdnD8joENFxZV4A+fUyunhr8VtZFPqq57aR
	 NyAKMuzjkmJ/YpknVyKXLCZdbNrH+8WUbwIheUi1RfFoCEZBIwCdb3yFjulkbsOLlBm01
	 /uyEkV6SX0WHxAeRJXmH3Pupt6nCqxD/cwNXKuhy+9WjEyw0Bpse115JwR2mYhCOyuw7X
	 jRlJ+gKcSUnYieSSAH6HRH6iH8UxMA52j6JqAYi2U+uAOoRPbpGkn0Tb5CsxxfXY266d/
	 1v7zMzrAQcNWEanXY+XDxfaT2p87IUOeZ/UKqIctNgCfdY8Mg2bLkVTIX9xcbwRB4nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Qzh+N3WW;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=To79vdJP;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dP5MCpo5;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86B7606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Qzh+N3WW;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=To79vdJP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dP5MCpo5
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BALO5oU149727;
	Thu, 10 Dec 2026 17:58:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=Tht2XdgT0X7Q4pvUmIM8PvU5M+wLlhOnMYcmeErnpUk=; b=
	Qzh+N3WWl1bnst1FaGg+DpxDR7PXF9w9hgrKucifZfZgvlGn9tICTV6ywOA3hKvS
	yzb999xftUrKvg/MGL7a2evm8U9pjPXZghycV1l+FPBSLmbXUnnicREsJ/c5I7xX
	6kScxRkGUuacTgtUIbW6RrnyDZMoC29Y51uBzZbvO0u3qAKIporp5LpuG+PoXk9J
	i7slKYCcw1dk0JiHWZ0FKQS4+GVJaYMY0CnRsmWzj+9RCEzcQzrU4P+8CsBTpW7U
	2c2nNwdph9bT87dBzM5SqEACXbCNIEgwIdZQSf9NTwvJl9F3AxV427CqTEjF+AiY
	1O/NpceNHk0sPFN9ooHILQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jg3y9h8xw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796954305; bh=Tht2XdgT0X7Q4pvUmIM8PvU5M+wLlhOnMYcmeErnpUk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=To79vdJPqiswHqaLfQr/hM0cmdpJgMbFdIeQrN1sfYjv6u30OYfWQWyn+kaoZ6KRu
	 6h3YFr0y/UaEachrZSyu8oeaQ92+CeCoqmljZAk9DiTDlOaIbgpzIWK1ijvc1kAvk+
	 yNGZKIepwhiAyiUcG8ePpV5dBOcjHAIggVBK4MNO9fZmssLarOmpoKFMas7SY+V9lu
	 5Nt+mqvgvE48EDmA8EmaO/O3+H4jZQJ8J0eDzp2wH/2gXf+eYvQaku2yqr64XHQd7e
	 R2whFnPgpmvWavPcZzktYi1/bGIHKiNdPsw3iGDA3iK5uCcju+YF0Yksf9dZ2TtYKH
	 yFsD5tO2nQbOQ==
Received: from mailhost.synopsys.com (us03-mailhost1.synopsys.com [10.4.17.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 34EE940114;
	Fri, 11 Dec 2026 01:58:24 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 8CD7AA0070;
	Fri, 11 Dec 2026 01:58:23 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dP5MCpo5;
	dkim-atps=neutral
Received: from DM5PR08CU004.outbound.protection.outlook.com (mail-dm5pr08cu00406.outbound.protection.outlook.com [40.93.13.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id B428D220538;
	Fri, 11 Dec 2026 01:58:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nVmRUI1rZrh38kItK0wtiqP3Lai60RgK2Dha44E9ex42IRb1BKpGNq7vZz1+v7Z9hNuKvewPBZYSJhCj+g4hguSnzs2KhF1Uofbtlp6Kyd/yGR9/MmBBj+ALrMOz63OS3VKBzi1WFAW49a6+pTkQlMKga3edPkn9AaPmwog6uPGA2ipjWFVyFeqpK8AcoRpwH8/TskwQUTX3cpGfhAShs0g4QknTxtdFIwq3AEknBYaR8K8+Wd27FC7BhQ2XK+ybPkk3CDUn5fWJ1JfzDKBbrRMQWb2RdaCaL93esUYHu8k0TqE/kaejtbGn2Q+GVTFAeiDHBLDSR3vAfaktuVZUBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tht2XdgT0X7Q4pvUmIM8PvU5M+wLlhOnMYcmeErnpUk=;
 b=RHf8CktuBCuI9WEiHOxhcoWzVqmB48cS7X8zcZCbSRTo/uOm8eK10LX5V93cUTr0agIKVlalpy9Ppg5bM8RihOCSedY7G2Yfkx+2YBFUENOUwfWIkDcqylRS+Mt0eqK6T+vNqTVF9NfTpF2cVCZ3ATaagmKPXQMr2lodyLSZpFvSSQTVLy0T8rYxnTMIIE9wooXLgPqXoYym1lpnrGCzuEJlHTX3HnM3lCipK6lVSyPl5pXZs5n0X6AoCD87UCfGbx26Y3okUYHSsQYl6tAgpqjXFOwHWG/0QQBqHgvMhjzE6zK/EM4hP0OS6qEt8kkOhajWF0d9+SuwDNlUcqfwdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tht2XdgT0X7Q4pvUmIM8PvU5M+wLlhOnMYcmeErnpUk=;
 b=dP5MCpo5Q3S/UOiWsdTDisnWi7SmaMl4H1qn0bxuacca8Db2KAeqV60A763tP7i4+7DpeTS6x86YTsCw3G5EKz110lvNpwaL6PRfD+Xnx3bbo24R0F/r8Sris1pEPEO17zRVpONhgHbeuPlkUT0Xj2POXhoTPQEDs3mM2TPOqRc=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SJ0PR12MB7081.namprd12.prod.outlook.com (2603:10b6:a03:4ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 01:58:14 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 01:58:14 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Marek Vasut <marex@nabladev.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-stm32@st-md-mailman.stormreply.com" <linux-stm32@st-md-mailman.stormreply.com>,
        Pankaj Dev <pankaj.dev@st.com>
Subject: Re: [PATCH v2] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
Thread-Topic: [PATCH v2] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
Thread-Index: AQHdiMSuRQf6jSe0ekGyUhUmYnqjdLdXFJOA
Date: Fri, 11 Dec 2026 01:58:14 +0000
Message-ID: <axtYWrxJOCaMS1Wy@vbox>
References: <20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com>
In-Reply-To: <20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SJ0PR12MB7081:EE_
x-ms-office365-filtering-correlation-id: 7ef9d440-c9a6-4683-b328-08df572a3787
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|11063799006;
x-microsoft-antispam-message-info:
 t4PbyJirEbMxguZ8NRnD9girUZyVmaTznA4Fxl6dAa8sltTPj7amZ+1qzjnv5sWwU7Qbfg/BJr8DF4fld6LQ+zlUq5XnS4Pnm3DCbbmz59kuy6Sp9hnW3PlQaBc6pnJOxv8ax4e6K5RTclnCdwQPFuB1eD8veUtKc7noAbWtzYCXdkbh05hoUwaEuDpM1pVEuWJNQZ5kzaYD0mdc5Yv1g+7cxvA1xfXbP+ofGsgauWtgoS+VPbiQ9c7KiI1bK1LLQp7S3EOfILl9HMj6OpX8hVDwyIlmxBwIqn6xPP7RSXp3VrSryuvE+DYw7op0eCN82yWthc69pgMMOBOiGeBpHziXafKaPqOXsOXcTP0GFkWsaGIU02om1DkhqRp747bj2pcCbAmoZXvIIv+TqupgAAeHkDazjBRq6BajfipxzyXPN3dUuu2K+7N3QfooUxZW1z/8iz3ZTMI2HmFrSzICepWTrHttRM0blpB5dNlBQP9lKJN4cfdZbLIZ1Ew71Qs3leorD83a02VvvdsqWjvwC+YSoMNwwTEqPfmZ6lW+ss/vJ7jcc3iuixSGQTR1zGLO8bce/30ZVKAjeNRFcndmtMo9ScTlE52vmz5zY3LCVXQEiQvYZPLm7AylhavzOSioamKozUWHM0FJgpWbbDG+dbSHSNCEMQga4AF/pLOWyXklwDpkALy+XBd5sKbJVZc6GmK5sEmYnc7rKKIMYnrvP/bEaTXetGnrfp2NDHHmgL8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QmdEUkRiV0RTVTBVdGxMZWhxRDU4SlgxbEF6WThSWTJZU2k4RUpucFJoenRq?=
 =?utf-8?B?bUN6bDRTRlZZdHZZOXpPTFdoM1hWalY0MHZMcno5azhlVWdBelpNQ2RxTUsy?=
 =?utf-8?B?SWhnWHU0UWlzNGpNOWNGQTgrMFhldU5NZXlXcVphL09zMm5JdWF1LzdGUFBj?=
 =?utf-8?B?b2daVVNOdExUZDNlazY1TUVUdnJXc1Z3U3FpVlVZNEppS080N2IzQXhHeFYx?=
 =?utf-8?B?dyszRW91cHFJMUo5YjNGRk9oWDFrMzNZL2RTYzlTQjQ3T3FuTit2MlE3Y1Za?=
 =?utf-8?B?ZjBPNE1yN2xPUUp1aTB4MG9qaE55ZG9vOXhtWTZ4YWFweHBjQkk2bDdrVnJR?=
 =?utf-8?B?VGxBaGpseE5TL0d6MTd3WW1KaVFBS2NISWRUTkJEeHlXQXZjVFpscExpWmNU?=
 =?utf-8?B?Wkk5d0o2eUpSWG9pNlNTektPQXh1TWRlMWpxc2ZrNE9odURGTDBSY3M5Wmhn?=
 =?utf-8?B?TjJFSTR4MGwrUEhkeEtWdGFiRDlsYXJQMFZhWmg3SGdJdk5XTmkvYWJ2V0tU?=
 =?utf-8?B?RDcwYUlrRCtiWjVRdS9IZTdoVGx1TlJTUk5FdnNhTkpEZ2ZPN3FJT0pXcG8r?=
 =?utf-8?B?R1preUdBeW9RSE1jNjMvaWpIQ3JudXBodUlYZ2F1RVlKYXlrQ3FDTS9Rc0Ru?=
 =?utf-8?B?SHJTaVhxSFB4NW9NNFd1QzhsSjZRY1ZTaE5NQVk3VTVZSXFUejR3YmVlSUpJ?=
 =?utf-8?B?MHUxRWhOSjFaRU9oY2NMbmlHQTc3OG82bFZFL3BEdVprWUJibWpQM1VKMU40?=
 =?utf-8?B?UWR4anNNbEViUmduUXpHZklnWUJJMlJ4MExZRklwcDlTNDlOc0E0QmxGUWtZ?=
 =?utf-8?B?a2hNM3k2WTBxcFhZR05kNkg2WWgyZ2RHR240TGRiYjhJSWRUdlhTOGRKRWVy?=
 =?utf-8?B?WEdwejZiOXczVFdHNlhUTnlqU3BmTHVaV0FGdVdjcjFjMU9BamY1QklTc1Jn?=
 =?utf-8?B?cy9WUC8xRU1JQW9OTVpySER5L0w4b2ZKYnFpeFdVRkRwYzl2QVppSm5TWmg2?=
 =?utf-8?B?N3hFOG51N0tERXBMeXg2djFFRU93aDFUWGRJL3BKRjlFa0tWWHUvZmdDWTRJ?=
 =?utf-8?B?KzdGSXYxWk05YnhUUmY5Ti9va3laa3R6VkpVZmEwWTF2Umo5VjltSnhGNkJE?=
 =?utf-8?B?SGV4d21QbkR3YVF2OVJCUUpvcFcvSy9xTDdickNEWDd3QjFubVFCak5RTGQ1?=
 =?utf-8?B?Tlc0bXdKbnVkY2RYbVZPNTBTSkl3MUN3VlBJMEJ3NGlKTHJybE5pdUUwU2Qx?=
 =?utf-8?B?VGFYNDgvR1haZWlsa21ldkpDYUpXSVdkTmt1NFNoZjE5OFR4eUhXSERYS01H?=
 =?utf-8?B?a2hMY2laOHF0UnJLbXdBN2oxTHkvRjlEREhPL2lKd0x3Y2p2MVNGQkZ5UzFL?=
 =?utf-8?B?QkF4VjEyN0dVRWp2bHNBZnQzVUVVM0p6VVJ2Z2pwcUJXc24vN2lQQnhsV0VK?=
 =?utf-8?B?S1FleGc3eFBNOVhzamJkam91OFIxdE1jbDNrZkNTQTNneDJCUVFieW90Y0lV?=
 =?utf-8?B?cXN0TDRtTTBHZHpsOUdkb2kxc1ZYckZvcDJrSkQvWFljUnlUWUJubFVBaENK?=
 =?utf-8?B?RGZQcjdPWlBBeEo4RXFCZDQzUWVYL043V0ljNGI1QVJzQmx4bU93cFhXcjd0?=
 =?utf-8?B?bkFKM1Q2Z2V1ak5JUDhTWHpNSzgyZTRqNVQ2RlBWNXJ2ODNlc0lnZkJPOFhk?=
 =?utf-8?B?Mjc0Nm9mYnhZQUVFdFd5TXZob2lMM09vMm5zMkUwYXBmSU1EWEdZaTkzZFg5?=
 =?utf-8?B?VEVPbno5KzVDckxjbTdBN053VE9KQkJmeDU1aGU0K0xGNTBhUXZWSjcrSUE4?=
 =?utf-8?B?aEhxVVEyNSt6T2JuVW1PMjJFTDNkUWJNazZ4enRUNkd0eitPallCdXc3MlZI?=
 =?utf-8?B?Z2ozdTBXUWFHY05ycDJiT0tDVXFwaG4zeFRJZGx6am0zaVZQT2F4VmFQeVhM?=
 =?utf-8?B?bTVEZTY3QWY2SU9qSUs0Zzk0KzhBVThGRGJGQmZ2ZStHRWpLeVYvYVd2MTQ0?=
 =?utf-8?B?M05iM2ZJeGQySnZCRUl2U0gxOG5zdVRQZEJhZUJnRGE1SnEzQktuTXRHaUk1?=
 =?utf-8?B?NktWbTJiUjVxWWJubWNEWXd4aERuUEptNGtJa1dTbEhFbG9UcTBVSWh3bEE0?=
 =?utf-8?B?OE8yR1FWTGRsWGdlOGZLeUR5bitkS28wbFRHeWJ1ZnNDb0hYbkw3MFpVVFBo?=
 =?utf-8?B?b3oxVG5TQTRKeXZjQXdOR1RYZEhnZ3gvT1o5TXZ6SUdHQklDNUprMjVMdTBS?=
 =?utf-8?B?YUoxZm5yZEhDQkp3UUNNdW1CQ2RPY0xtbE9JNlB2SVFmeGJDNVlZRjJxQ1RF?=
 =?utf-8?B?M3l0OVhCL2dVUkxnTXFTZ3p1Tzc0ekVlMmdQR29oUmN0K1ZtN0dQdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FF071FB885EE0B4D91D0348431EB0413@namprd12.prod.outlook.com>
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
	fCXf2aEagurAifanYnRd+pyZA1qlIU6aCB2u9xw1HyoBnWikqGjvNjaBAzXPPYQ6OYTWrPMqgOy7FRq/286NvNvkeFmNi9iaX4rXqUVywrLmtaLptoeHKXGELHGAQUFi9R4Y9Zt/n64fJ3zC0iCXXqxyE75wvmUhcxWnIB63KvxBrqDJzdRHWldqw3/aMiaU37dcyXuHuJl/lc+OUuWQcYUO+Ij1OHwaEWTw00QA/GwMBIl1MFErINSBJiVnAvboudgBN/Gn5giUl4558LK5vNkz0yB3nFVvh3fQKq3WpjAaRMEbsbMXXSoK4UkmVwwBNn8yWGQmr6Q0pS1/yFnTlw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	B05qqYd72xuWjssj0xQQTXsWrtc9F4Ln2kXmfF+h4dHQkUZcjlQl8Wr3TBtgck9f+4RMRVrCvbVfb7uXBOagklLejY4Y0PhiNl3v+dO25EqB9k1jn6Wy1BkzpFHpqNpOfmxzt2Ng46Lt+2u/Ijf3V9BqtHAHSqtOhcJb9Z77C93ozHgbGq6j9N21ZfuQD/M3ubKPtLVlTP0PlVH7hfxCliZnFc7OliafMWydZ6KEbitVkrAXBc1nJbeWCMhmccW1JvjLOS/7b7nWaQ1xWduvfxjnPx87ImITza0qEk+GXcLBIo+Paw8PIYN5aYIVrwDcfzxMiaZlxinOPQ09VSbTmSa6nyLyce/IYVBMIgsl2OGJxxzdbTaH/gyUOU3FqmsAxAvn24+Xf63CEXujzbY1HQqFYSXfvrgW9K1ezDZxYkfwbIeqnYB5riGPsC+ihCImLj1qGVFt7ctdfs1B3k6a3zdjKr5eXbo9H1G50C/P6njmFEHiXbcJnozykRuNwcoMwcIsvSWheRRNOYmwcnl43yeFz6iwnC38Wq6uQX+nN+OkfDQMBcPaCWfGK7wR2v4eoO0a8jlKaRSqamgf8OsWCBopndXpy5eKsNOaVr4WcKLoVZvj3ouFGJ2KcbF0FMtn+nsATatzpvmocstmznE28Q==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ef9d440-c9a6-4683-b328-08df572a3787
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 01:58:14.0707
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xJAft+cY1rgpcwovw7QCdNmP0IS05kBihrgz1lLJCSZkfdB3JZ68eI3p05biLhDl45GL9vknpuBOGYr8zyof0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7081
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNyBTYWx0ZWRfX3dNJkY1+yJ3p
 u+SI/dwtLlIJt0tZKFul1lre9rYvungDF/TOEoWSYb3Ia6pQM2JwbYir9YI5ZjupcXyMjo3FSc6
 fiZyH4cZwWiRHB56G3JnamFF72eAjDQelnv3m0LYnQQsVvD2ENsHBkmoyKWiZbN/w2OcpW0Wxrs
 dxyzBTwkyw/WFT77wn/Reder8NlJShujleHtN9A+EAT5Nyfg/3ib4iIFaNJC+yZcm5hSodKHJN9
 VbLSaMF6p50UQepv3QZS63zqnDx6k29q0AOy8nhhbTXJhJfWQT4JqG7+IuX0FgbPaEBVUItypdm
 dh3SHNjslodClY3TM+KZPIaTh7C5zeVlt8E0+xksoNxj/rmol41B8quEbsyffB41eBRqZp2G32a
 8rv/FJ+U/IYQu06XN6YO0KJU2932unBSdlrzvdyDhjGEoBLAi78zS5J96Xf9dw/0hR0tj1GZw+h
 /wiN/mD0XSwT1jhkhWw==
X-Authority-Analysis: v=2.4 cv=QaLzLcbv c=1 sm=1 tr=0 ts=6b1b58c1 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=8b9GpE9nAAAA:8 a=pSKkSer3LRFZ-H1FR0wA:9 a=QEXdDO2ut3YA:10
 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-ORIG-GUID: L3oxNke9DODqGHeDHPJfv9XevLoGNiwz
X-Proofpoint-GUID: L3oxNke9DODqGHeDHPJfv9XevLoGNiwz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNyBTYWx0ZWRfXxjdMEQ7tMj6n
 YOwHlm9hZVUmStjUVnSwVtVFtHIGsdbKK+Z88oU3SK33w6KLtc48oDWq0xN9JtsHFpUgnC5X+B2
 ZgQAxUUTSLmJbof1UCC+1tokg/elp4s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 clxscore=1011
 phishscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110007

SGksDQoNCk9uIFRodSwgRGVjIDEwLCAyMDI2LCBGYWJyaWNlIEdhc25pZXIgd3JvdGU6DQo+IEZy
b206IFBhbmthaiBEZXYgPHBhbmthai5kZXZAc3QuY29tPg0KPiANCj4gUGFzcyB0aGUgVVNCIHJv
bGUgdG8gdGhlIGdlbmVyaWMgUEhZcyB0aHJvdWdoIHBoeV9zZXRfbW9kZV9leHQoKSBzbw0KPiBy
b2xlLWF3YXJlIFBIWXMgY2FuIHVwZGF0ZSB0aGVpciBzdGF0ZSBvbiBlYWNoIHJvbGUtc3dpdGNo
IGV2ZW50LA0KPiBpbmNsdWRpbmcgVVNCX1JPTEVfTk9ORSB3aGVuIHRoZSBjb250cm9sbGVyIG1v
ZGUgaXRzZWxmIGRvZXMgbm90IGNoYW5nZS4NCj4gDQo+IEZvciBhIGNvbmZpZ3VyZWQgaG9zdC9k
ZXZpY2UgZGVmYXVsdCwgdXNlIGR3YzNfc2V0X3JvbGUoKSB0byBjYXNjYWRlIHRoYXQNCj4gcm9s
ZSB0byB0aGUgUEhZcyBkdXJpbmcgc2V0dXAuIEtlZXAgdGhlIGV4aXN0aW5nIFVTQl9ST0xFX05P
TkUgZmFsbGJhY2sNCj4gb24gZHdjM19zZXRfbW9kZSgpIHVuY2hhbmdlZC4gRm9yIGRlYnVnZnMg
bW9kZSB3cml0ZXMgaW5mZXIgdGhlIHJvbGUgZnJvbQ0KPiB0aGUgc2VsZWN0ZWQgbW9kZS4NCj4g
DQo+IEFpbSBpcyB0byBzdXBwb3J0IHJvbGUtc3dpdGNoIGZvciBzdG0zMm1wMjUsIHRvIHByb3Bl
cmx5IGVuYWJsZS9kaXNhYmxlDQo+IHB1bGwtdXAgb24gRCsgYW5kIFZidXMgdmFsaWQgZW50cnkg
b2YgdGhlIFBIWXMgZGVwZW5kaW5nIG9uIHVzYi1yb2xlOg0KPiBVU0JfUk9MRV9OT05FLCBVU0Jf
Uk9MRV9ERVZJQ0Ugb3IgVVNCX1JPTEVfSE9TVC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFBhbmth
aiBEZXYgPHBhbmthai5kZXZAc3QuY29tPg0KPiBTaWduZWQtb2ZmLWJ5OiBGYWJyaWNlIEdhc25p
ZXIgPGZhYnJpY2UuZ2FzbmllckBmb3NzLnN0LmNvbT4NCj4gLS0tDQoNCkNhbiB5b3UgcmV2aWV3
IFNhc2hpa28ncyBmZWVkYmFjaz8NCg0KVGhhbmtzLA0KVGhpbmg=
