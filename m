Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796406787;
	b=EIJ9gZtMjent0ZEG/c+9sav2j0MMHDQNgsnaQzGYaHFrDYhY9Ycjtb2FGnu0TEWRyROA
	 uQgvd6t1LIA/vdhmSmsBdOdDcs0tZ7+HQSVsMWh8vjFiYaCd3b1EEJpEDaOliIHSgTZ0B
	 c1MGY0rpiN9mRtJr3WvqmUMw/7A2zwCIpZQaRlKA91O0R9bsdHns2olzlQ3AEbKPNQ+uQ
	 cLA6JTuCmBpp2ChMn/6BDWWiBBB73M7WXSd4jOZIsVzKc7jt1uxHcht0FGflhSYmLaq1N
	 z+1VghGrUttWJyUsFawLeiO4FCwv7OTjHCbckINvLSDC6ANyNYi8PB6ZBdBKEJnug0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406787;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UP0e6Lx7MbLkm5AOpz6maBsU/1LZqKhFIq/69PLD4sE=;
	b=ldcD582gCa980UJCiqr2wERMpsdcmUbOcrKf1WCSnGSFTuQy7rOBxsJJ7OxW4PP17Z5z
	 4RvONiBj3pOhO9ZBm5tx3IqQg5kWOTGxNCR/FlPcrefX7NXYpCUvctVgNwlLnLvbjL7QS
	 eAPuAULctRQf5CkNQ5sVzQd5CS1vQnxKPLqBGPYtF/wsmeYFpWbeP5UqXwSdrO+A8gEJc
	 L9S5OGNRQh+oREwiwIVohRqN383rPUQrPwEmuItZzo8wVFvAXq5L9brMEMPjxFVSPcIYG
	 Ndo1ashJljcq+yvrPTGm0wSUz57XYJhPnzrFBwKuWucFYlBqyMaWtnFLw7r2AbolgZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JjGFFUCk;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=bn12X2lC;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=avNaD7K5;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEAC606A32D
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 17:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JjGFFUCk;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=bn12X2lC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=avNaD7K5
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EpHRH3021340;
	Fri, 4 Dec 2026 09:53:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=UP0e6Lx7MbLkm5AOpz6maBsU/1LZqKhFIq/69PLD4sE=; b=JjGFFUCkhDOp
	UGFdycbItAj3SdyKHiyUc2w2nPIymX3l9tmN3JBLVv975jLZtqOpa8bEsDA5nSz7
	KpbwtAe8Mas846ic9BeGmFhf9eTiqY886dtG/bZ716bI9TNN15gxPRg06WabjZ3p
	l3XfAJeLNwBHp9MfLhbKQLGiZOht26024c5vSAY16nt40/1WswWfyRrQHr/0J+Na
	VSl/oYrEbxLNh1fUgAg3q029okAyeRYpjv2aT75iUzmSdc2Xkk9plkdJ1Z0Gl1AH
	AeX8UJASFiVdH3Elohp9ueqeNd9tKCzq21j+V/u2ao8Vr9Og1/OJIEekxi2s2uFT
	SlL000sxOw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9ff68n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796406779; bh=A4D8jcofKYmp8/HV+qpZD95aA3ndzPXUvzZHxHhlY2s=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=bn12X2lCCzdXZYMCRS/h9ocuRSKQ/A8i0y02W3XkFjV7FzLgb9jTOFJE/ch5gABb1
	 +okkrzPB7rAeMvVTIIu/CIzMpHyAdhFTWsf1qmuExdElMjZ0tdtfPPtD8wQJjMzH+c
	 Sw41FgWdh0nA9WRbVij6GAaMCBsvGM7QokUSqQOj4o48hVEtkIbxLrMmEHoMY3aXR9
	 Q0kTnrj8cYTkSN5XDjsy/odcdLxo50BxV/QloKsPSH5+pxvjXTepg3FbUzc2GDzvSV
	 xuLUSv8mX6yJ3C79JQXBmrDaP7EWKmzqNGRTeInKiGobOUGffyr9g8p+U+d8b65zbT
	 cJbYpQg8G+DSw==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id ABA29401A0;
	Fri,  4 Dec 2026 17:52:59 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 3A43FA0097;
	Fri,  4 Dec 2026 17:52:59 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=avNaD7K5;
	dkim-atps=neutral
Received: from CY3PR08CU001.outbound.protection.outlook.com (mail-cy3pr08cu00100.outbound.protection.outlook.com [40.93.6.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id D0DE04014A;
	Fri,  4 Dec 2026 17:52:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qsepmsPBN7nDSBoMes+kbrW9l9PnLbo1bmpdRjwcMXELCGYpk8JhQWf4xva/pnOTnJL6Moo0uMpEl9/m4K0rmSB0juslEr8P1+QPE5izdDetiBX0hrDJs5gVbnMgv7ZfRDsxLVnOWYCCLvzRMqo5boyjJhoaKdiRgwpQBn9h/65NRJvZohSgCUN+yN/9QMEmZnibbdglPqkdkxK+Np5SnEM7zWTMGaPeTpsFf6diL79b9qrtT5rvlLocaiGl2rRofsDpgktj55IQYPwezH6TL0iJ9AuENpqN4ERChj1VWCubTJEutJueyzkg119Zv2eynQGZVH7szmzZllI7LvfFCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UP0e6Lx7MbLkm5AOpz6maBsU/1LZqKhFIq/69PLD4sE=;
 b=NcmGyQ0l+QDfLgQ1g6N0pdrXNR/gnE4/aToL9l38N/cWI71kNVTQInrPEjRCvbT3G2P3PSk8OPN4NDd3XkJFeGbyfK5fCFU9NZotf+fiNWm+z3OKpEkABdCn+134pRDlKh47hrEj/PyWJPFlCLKeK5u7X1o2iEfaCu1UqZZ7vrd2G8jrzmvXJAxriaQuPHi8X7nR4B5cm0sQ382HNBBXtQFMtdRZyKDSczbH3GEC4rYPHK2kGIZEgDc1xzl74GHtj8YzXHaqGhc2kxHjuooDsqg7LYO44NVrcXz1nuNlW2OLdGahSSYyU/ib0hNukCqtedBEquMaec4ArtsYMBJcXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UP0e6Lx7MbLkm5AOpz6maBsU/1LZqKhFIq/69PLD4sE=;
 b=avNaD7K5PpgOU6ZWH0lKwUceCcWRuosdBqb4UBqLbeCk+64S9gFwKlYTwz2yuo2aBaIS5VmH/Caie1rsc1gV9VfsD4Sm2bjqxt9Dgxr0Nv0BiWqEBVQRrif99n2MGj7uPsB1ql+0MBHNrYwlVzQpr7ctt1UO3lDReKqWnPQpJAE=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DS2PR12MB9749.namprd12.prod.outlook.com (2603:10b6:8:2b9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:52:54 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:52:54 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Frank Li <Frank.Li@nxp.com>, Xu Yang <xu.yang_2@nxp.com>
Subject: [PATCH v2 1/3] usb: dwc3: Group glue-overridable properties in struct
 dwc3
Thread-Topic: [PATCH v2 1/3] usb: dwc3: Group glue-overridable properties in
 struct dwc3
Thread-Index: AQHdhBhJHxoxNCqTv0Ct9WOHBMV23Q==
Date: Fri, 4 Dec 2026 17:52:53 +0000
Message-ID:
 <4c7693d6e902f1b0936fb001e11783a5f1892e3b.1796406074.git.Thinh.Nguyen@synopsys.com>
References: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
In-Reply-To: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DS2PR12MB9749:EE_
x-ms-office365-filtering-correlation-id: f4cbaa9a-e770-429d-5920-08df522f6c05
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|38070700021|261021121427099003|10067099003|56012099006|5023799004|261022075727099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|11063799006|18002099003|22082099003|6133799003|10086099003|3023799007;
x-microsoft-antispam-message-info:
 pKiy+Ca/UAApMJCNsGTc8ARcJAmROK/QevUG06Mm3IlnHYNyTGapD2z+MsTxnSDuazhVomUlsXGtRvO5n+zOo+Ccg3HgR1Gov4BPQgXm1fkTrEhJ6KPt1MaU0QxS3GzHlVoFUun3NyDGVrkz589xXErQwiZBsnC+zahgho0x1RpJLHbQoVZNBhGU7HzVH60jAbxaksmzADKAJUyYlnLexZVKUGw7Su/vnLmv4vRn5F+0UYdF1+o2GHh9VVydZHiSbPMjnGuKST/Olay839jiWydRmEAFKBNwzH8fEoEySMQylEG3b24q6gVv/hTIojSxFu1CWKx04bsHuNRLnRBcLSEFW2OL4YcXUyQqubhJZ7Jl8buekN9ZAZmpVmpOPYgCKjl1dnL5jnk1Q68jhEXs6mTMNhIipHJkO8XruA2pU3oUtvXg5+xgc7vIe2ZlP64fga/Ul6N6GIXr4cRQ8tL5gju9R9Ppyq3RvFXS042T+OBENds4EfXZVd1cYtBw7q/hwblJlS+YKTluCfZdp69DepGM8F92DpimQNs2izLEU4qwaD7D/mkXYwv0Kv2Dvbhhtfcv1rVCP+Q7yBujS5h/qY9naXEVU5G2B0CRbERcfGcg8srzHGZH+16QZzfkDjMkcgNgNooEMEZ6HMl4iai+ah3T0xSJD+r5QoIXaH0OCQARAPUPfsYvCc3dsSDqcpBK5kxoPAlDF4+cRAnpVnRCJyhMlY8ZpkLHuir9mAP9/Bk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(38070700021)(261021121427099003)(10067099003)(56012099006)(5023799004)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(11063799006)(18002099003)(22082099003)(6133799003)(10086099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?DZFDrt43rc0koII+ASEYpj02/VwcGVTNGIviyGGLpn1IwaBFr4nAeM1VLO?=
 =?iso-8859-1?Q?MeeVOt18ngSvRB0/kyRe1UReQdGuO9toxLdmmRcOKJs8nGQCIqmyHifBCI?=
 =?iso-8859-1?Q?Z3WDLAR6pNLN9B7ddOoxfIrlNAIYD7SF/4JbBVkOfFEDjbUH7Z2qp++3JC?=
 =?iso-8859-1?Q?s/9aBGzunk6G7XrTKbEWwEsou66/CvlnFWokHLS0XwKWU6BKKLXm2jOnIW?=
 =?iso-8859-1?Q?IM/UHA0Jb82TjpBTADeJEt45TlM/VZeDrr+WLsynZ1Dq2UkvEVVgjgPLgt?=
 =?iso-8859-1?Q?4Bak4qAeGh3WFm89lnEe8EvowV+VFAJYe6XGS2V/BwoiiVJTw4qblCmJ4p?=
 =?iso-8859-1?Q?5Pj55aUVlMJfAarmLWqcfrGXF5t7DfZWUp5dFFHZ5kbNZVcMiPTqJvXv4t?=
 =?iso-8859-1?Q?qcw9SkurpHdz/YkJbw0FFSqqU57PMjULCDL43bDC13uv2OWuYlofxlHxyp?=
 =?iso-8859-1?Q?eL/0bVV9NJXXXj25i6gY+bnNfgHIqXLqvjQIaJDgxJCzS/ru3FDHUmdveV?=
 =?iso-8859-1?Q?5JH1e6FxuiXLwyhaBJzyJ1AxnMLPKmE5hrHqs5yZP4a0mPZu0LRRUoFDJ+?=
 =?iso-8859-1?Q?iB2bh9K1PAVrwFDVP/pvWD4ytJab7WZGsIjzItjFooxTu+8sKjnlhF9huq?=
 =?iso-8859-1?Q?qe9E1Iiq99k0KncVEGs4r1o8bfs6Ng+swsynee2YXAa+AThDGNdHd98qN/?=
 =?iso-8859-1?Q?rHMRFqwQzpWQq1/bLDswp2yNVBMTnGXho65aXS3e7Zdd0MWMnE4hQioKfz?=
 =?iso-8859-1?Q?2il4skBWsv0pn3q7n78SMXs3814HeibEVV7W8Q2qXl4bPyBm4BzS819NpD?=
 =?iso-8859-1?Q?9gWpdvLtU36IAG526JyKE8dRKieSvkz69+hyQtFCper3IK9a9TiA1VAlj1?=
 =?iso-8859-1?Q?86YlUCXeljE7ecSskvGq21notiWvwEOIfL+fn9Gcr6T1nti5KIm7OlL4kD?=
 =?iso-8859-1?Q?AcqcZVo90vSVmQMnZoD2LBykKtXbyi4qw/i+EY0khT8w0W2W5rJb9zmq7L?=
 =?iso-8859-1?Q?3ZoJ/MUEHry6u7Lobh01X2wMUqh1Y7+Zg8w8mPaL4IjYKKehFyVcVIE2oq?=
 =?iso-8859-1?Q?qb4UuwcLEFuRr2BlEnf56KCP4L22OAgQ8stMUTUdiyS5BW78jG4BClCo1H?=
 =?iso-8859-1?Q?kdMMhSQCUbPG9VaWrwZtIOzENKaMMK/cBAFZbVQU8JZ9WRaDq9YeI4ALGq?=
 =?iso-8859-1?Q?rgsMslXchYDRTfFhUssC9w/Kx+E8LrHmF5mPEUmVP/LbTbvKTo4hgC9+YQ?=
 =?iso-8859-1?Q?XTIOOpIwo2pMUtIOfoXpS93dgsKrWe2ZlcUu8DMZF/PQyyh5jNjaSRsfU7?=
 =?iso-8859-1?Q?7A3Q2+3czAH07qxHCxq9Ql9f5eiM4fHqxryD9cAUEk6azEkezPjFYIUxm1?=
 =?iso-8859-1?Q?5I+I7W2rSRUa0lrNC+XW//Uy9K8GCkBy1CVZ0SttG0yRFezgtQUy03qeWA?=
 =?iso-8859-1?Q?y7YicrmeLoWDF0Sv8xT7DtqxxtT2yRyTY8l7FBHLAxsLvu5hDgbtCd/y43?=
 =?iso-8859-1?Q?OgAWPxJRuDxOgG3Do25lBn+EYk7JPgiMTau9LNqc3zICeXZFB7cf1Pl4wA?=
 =?iso-8859-1?Q?tHitfN6cPGDy1VVpB1UYrjQa4zmi7t68CeCmNONPRQogHvamcQgeRe/S82?=
 =?iso-8859-1?Q?jEz24Q3NvnFZ1EA/xvlu5KkFsNqBMF03CJNnVnj8bTBhVmU7Mx/h9DE+Yf?=
 =?iso-8859-1?Q?2qgL+TOomH228KfqCDVCiWj/Cyx8PnJ+6zTfFeH1V3NDEFlUzcCIxS8pc9?=
 =?iso-8859-1?Q?9p9jopvHhObj+F7TTj4sh8Zt6tXffxxILKMCJ7cVJKjPysgIEljza3KKNu?=
 =?iso-8859-1?Q?3YIlUCP16g=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	IELCjazK6nMZowJozI0gawxKZ2/+J0OKAQOoRMddEmzEbvfwKDUSt8wEK1n2N+V4KCro0rlv5xPoU5ZIE8rkWF9JlOfCAjkFOPGNUnd3Nny03UjPiXdqSeqYc3TPZANxlVN09I9el+T1P6woCQPHsxpRHN2CrSOwRtGJ/SCoySAvQkONm8nOjiGSXshz2UeFj77SAMpJvj4yIk9WRgsyD6KlZ+Cg6tvNHsrCHODAWx7oSxyTF+S84GY3I0s/b+HmnuDXCQsfZBnH+KVL1T0Zaqadk2r5M8UwDCm/3ZimSj4ig8jpmbUZ1PPus+/5qcZJjcZeDFtQRKZIjddHZiE3XQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yQfxfKB3E60iiwGC5mS/BFb7LtPB83P8jAWBFHRWVTEIkQOYG8AMlHE5z26aWbyQZA4zhnxys5O5FfAPNCFfEa4KcByhyr74tZ4y1UVjHL+8s+RNqg5LUdC17SbMxNaF9aCzutYWChyfUremzvegHeGYVQ7zUj6CoUCWk7xJYwUej2BclBLviuZYf78G/LeE80hHea5TzfpWdHcwbeyQM8tL0msRqWxp246ISKxm4UWouS1Sau8n2LCZVXOSlixJvVclSCMzpopQhpkVFsp/73euixdCn3movSGgcY6gQ/2h/YX++jWjSTwc5o6ieExkKlkDpxxNmr3+tTvd8suLScdCAKvTzr/P5R1/qiksPWJQNIC065CZq5jXD8jEnP7yKUfSR7xFk3rzVUpMpn9f1f6i6X9QnXOQrez+J3vPw/bKf7yFb/xnq5IzwhSur/HxeZHvel+k/KVZAAgxMntTRssNNc5z9EoNSjbYm7UjTSsYGzJFA/C2i2dyq1uJsxQWfj8InvcKR8C0vDLmXTtQ0C+iKI0eyGJ6hG4OACB2lrtLn+pvsSmfyQfzPlE3R7c5VxZLW6UQ+DYiQa5Dx85nVE8P8OxHlAB853WtiVdrLJcJve6lnpXiJ5EivsgGQ8pMCWERHeUtJDxueDQL5w/SYg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4cbaa9a-e770-429d-5920-08df522f6c05
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:52:53.8130
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oyh+PABWzJqEtlc/dpSO92YHEglZKzZ/08Zq+4UIJbhpt+R4BThmarJiZr2aX52Y3ZaGHEXGxZnGc+N+h6DOjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9749
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfXxjLbueO3YYXK
 rMuQKA6n0h/WODMj63X6Z33SS3Dc/Q5tNEIAeB9ZQiKRcx51fcWGwtIlRMtv7qFe9LxeFBgwUfl
 +PZVgx7B9y3jtNNyBv3j6dvynEyOX/xhlDeLs7R65okRts0urEQmRUcT50XhUjTTny1s7GSDnsw
 WBU7R2e6X7imyOq23uay1498y167DAqbrsdMreP8TEto7dDlfYjnaRshheZYcPxQ07lKiGPpoTI
 jiY+SY1O1BNVVL2kQ2IzhvL8XD9SboWkPtwO0IuxZsD5wy/LyIGgID3Vn450fBvYlHFGSeK5jJR
 tPw+oW59ASTmPQdGlRHOWX9T/7M0cn/FysOGxdkd3j2mvevAtK+pzHl1YJ65b6MHU4JDOpOGsTN
 A/f28hn7VnkuFHIXRifg+pTEBgnaDPyTLR6yeQTHgYsfw1plfWwAzJ/7uFypbybW4pifBluxZ2M
 bRlTH+sDBeIoDIIckMw==
X-Authority-Analysis: v=2.4 cv=ErJHPicA c=1 sm=1 tr=0 ts=6b12fdfc cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=jIQo8A4GAAAA:8 a=8AirrxEcAAAA:8 a=z1y_PoXBlQqyGCzh6uwA:9 a=wPNLvfGTeEIA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: aom-EDasv8uhPjak6gRsmVLvTb961c03
X-Proofpoint-ORIG-GUID: aom-EDasv8uhPjak6gRsmVLvTb961c03
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX+c0bF1RX/l4r
 nhsQEV/on00pO33Kz2/ukfITLT4Rxr8ymTRaunzPKw+K33D9/Sp9zxcQ71vFs5csm5sbmOF6AZz
 FxD5PDwNbaAZld8iOzwgSPK92ZSTS5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 bulkscore=0 phishscore=0 lowpriorityscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040071

struct dwc3_properties duplicates fields of struct dwc3, so every
property a glue driver can set is defined twice.

Define struct dwc3_properties from the matching fields of struct dwc3
with struct_group_tagged(), and move the remaining property fields into
the group. Users of dwc->X and probe_data.properties.X are unchanged.

No functional change.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 Changes in v2:
 - Add the new skip_phy_init property to the group after rebase
 - Fix del_p1p2p3_quirk whitespace (Xu Yang)
 - Collect tag

 drivers/usb/dwc3/core.h | 166 ++++++++++++++++++++--------------------
 drivers/usb/dwc3/glue.h |  13 ----
 2 files changed, 85 insertions(+), 94 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 294d2736cd28..57eeacce72a0 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1043,23 +1043,18 @@ struct dwc3_glue_ops {
  * @reset: reset control
  * @regs: base address for our registers
  * @regs_size: address space size
- * @fladj: frame length adjustment
- * @ref_clk_per: reference clock period configuration
  * @irq_gadget: peripheral controller's IRQ number
  * @otg_irq: IRQ number for OTG IRQs
  * @current_otg_role: current role of operation while using the OTG block
  * @desired_otg_role: desired role of operation while using the OTG block
  * @otg_restart_host: flag that OTG controller needs to restart host
  * @u1u2: only used on revisions <1.83a for workaround
- * @maximum_speed: maximum speed requested (mainly for testing purposes)
- * @max_ssp_rate: SuperSpeed Plus maximum signaling rate and lane count
  * @gadget_max_speed: maximum gadget speed requested
  * @gadget_ssp_rate: Gadget driver's maximum supported SuperSpeed Plus sig=
naling
  *			rate and lane count.
  * @ip: controller's ID
  * @revision: controller's version of an IP
  * @version_type: VERSIONTYPE register contents, a sub release of a revisi=
on
- * @dr_mode: requested mode of operation
  * @current_dr_role: current role of operation when in dual-role mode
  * @desired_dr_role: desired role of operation when in dual-role mode
  * @requested_role: role requested
@@ -1103,6 +1098,25 @@ struct dwc3_glue_ops {
  * @dbg_lsp_select: current debug lsp mux register selection
  * @test_mode: true when we're entering a USB test mode
  * @test_mode_nr: test feature selector
+ * @clear_stall_protocol: endpoint number that requires a delayed status p=
hase
+ * @connected: true when we're connected to a host, false otherwise
+ * @softconnect: true when gadget connect is called, false when disconnect=
 runs
+ * @delayed_status: true when gadget driver asks for delayed status
+ * @ep0_bounced: true when we used bounce buffer
+ * @ep0_expect_in: true when we expect a DATA IN transfer
+ * @is_fpga: true when we are using the FPGA board
+ * @pending_events: true when we have pending IRQs to be handled
+ * @pullups_connected: true when Run/Stop bit is set
+ * @setup_packet_pending: true when there's a Setup Packet in FIFO. Workar=
ound
+ * @three_stage_setup: set if we perform a three phase setup
+ * @dr_mode: requested mode of operation
+ * @fladj: frame length adjustment
+ * @ref_clk_per: reference clock period configuration
+ * @maximum_speed: maximum speed requested (mainly for testing purposes)
+ * @max_ssp_rate: SuperSpeed Plus maximum signaling rate and lane count
+ * @gsbuscfg0_reqinfo: store GSBUSCFG0.DATRDREQINFO, DESRDREQINFO,
+ *		       DATWRREQINFO, and DESWRREQINFO value passed from
+ *		       glue driver.
  * @lpm_nyet_threshold: LPM NYET response threshold
  * @hird_threshold: HIRD threshold
  * @rx_thr_num_pkt: USB receive packet count
@@ -1114,26 +1128,15 @@ struct dwc3_glue_ops {
  * @tx_thr_num_pkt_prd: periodic ESS transmit packet count
  * @tx_max_burst_prd: max periodic ESS transmit burst size
  * @tx_fifo_resize_max_num: max number of fifos allocated during txfifo re=
size
- * @clear_stall_protocol: endpoint number that requires a delayed status p=
hase
  * @num_hc_interrupters: number of host controller interrupters
  * @hsphy_interface: "utmi" or "ulpi"
- * @connected: true when we're connected to a host, false otherwise
- * @softconnect: true when gadget connect is called, false when disconnect=
 runs
- * @delayed_status: true when gadget driver asks for delayed status
- * @ep0_bounced: true when we used bounce buffer
- * @ep0_expect_in: true when we expect a DATA IN transfer
  * @sysdev_is_parent: true when dwc3 device has a parent driver
  * @has_lpm_erratum: true when core was configured with LPM Erratum. Note =
that
  *			there's now way for software to detect this in runtime.
  * @is_utmi_l1_suspend: the core asserts output signal
  *	0	- utmi_sleep_n
  *	1	- utmi_l1_suspend_n
- * @is_fpga: true when we are using the FPGA board
- * @pending_events: true when we have pending IRQs to be handled
  * @do_fifo_resize: true when txfifo resizing is enabled for dwc3 endpoint=
s
- * @pullups_connected: true when Run/Stop bit is set
- * @setup_packet_pending: true when there's a Setup Packet in FIFO. Workar=
ound
- * @three_stage_setup: set if we perform a three phase setup
  * @dis_start_transfer_quirk: set if start_transfer failure SW workaround =
is
  *			not needed for DWC_usb31 version 1.70a-ea06 and below
  * @usb3_lpm_capable: set if hadrware supports Link Power Management
@@ -1141,6 +1144,7 @@ struct dwc3_glue_ops {
  * @usb2_gadget_lpm_disable: set to disable usb2 lpm for gadget
  * @needs_full_reinit: set to indicate the core may lose power and need fu=
ll
  *			initialization during system pm
+ * @skip_phy_init: skip xHCI PHY initialization on host init
  * @disable_scramble_quirk: set if we enable the disable scramble quirk
  * @u2exit_lfps_quirk: set if we enable u2exit lfps quirk
  * @u2ss_inp3_quirk: set if we enable P3 OK for U2/SS Inactive quirk
@@ -1156,8 +1160,6 @@ struct dwc3_glue_ops {
  * @dis_u1_entry_quirk: set if link entering into U1 state needs to be dis=
abled.
  * @dis_u2_entry_quirk: set if link entering into U2 state needs to be dis=
abled.
  * @dis_rxdet_inp3_quirk: set if we disable Rx.Detect in P3
- * @async_callbacks: if set, indicate that async callbacks will be used.
- *
  * @dis_u2_freeclk_exists_quirk : set if we clear u2_freeclk_exists
  *			in GUSB2PHYCFG, specify that USB2 PHY doesn't
  *			provide a free-running PHY clock.
@@ -1183,6 +1185,7 @@ struct dwc3_glue_ops {
  *	3	- Reserved
  * @dis_metastability_quirk: set to disable metastability quirk.
  * @dis_split_quirk: set to disable split boundary.
+ * @async_callbacks: if set, indicate that async callbacks will be used.
  * @enable_usb2_transceiver_delay: Set to insert a delay before the
  *			assertion of the TxValid signal during a HS Chirp.
  * @sys_wakeup: set if the device may do system wakeup.
@@ -1200,9 +1203,6 @@ struct dwc3_glue_ops {
  * @num_ep_resized: carries the current number endpoints which have had it=
s tx
  *		    fifo resized.
  * @debug_root: root debugfs directory for this device to put its files in=
.
- * @gsbuscfg0_reqinfo: store GSBUSCFG0.DATRDREQINFO, DESRDREQINFO,
- *		       DATWRREQINFO, and DESWRREQINFO value passed from
- *		       glue driver.
  * @wakeup_pending_funcs: Indicates whether any interface has requested fo=
r
  *			 function wakeup in bitmap format where bit position
  *			 represents interface_id.
@@ -1266,7 +1266,6 @@ struct dwc3 {
 	void __iomem		*regs;
 	size_t			regs_size;
=20
-	enum usb_dr_mode	dr_mode;
 	u32			current_dr_role;
 	u32			desired_dr_role;
 	enum usb_role		requested_role;
@@ -1285,17 +1284,13 @@ struct dwc3 {
=20
 #define DWC3_CURRENT_UNSPECIFIED	UINT_MAX
=20
-	u32			fladj;
-	u32			ref_clk_per;
 	u32			irq_gadget;
 	u32			otg_irq;
 	u32			current_otg_role;
 	u32			desired_otg_role;
 	bool			otg_restart_host;
 	u32			u1u2;
-	u32			maximum_speed;
 	u32			gadget_max_speed;
-	enum usb_ssp_rate	max_ssp_rate;
 	enum usb_ssp_rate	gadget_ssp_rate;
=20
 	u32			ip;
@@ -1378,71 +1373,82 @@ struct dwc3 {
=20
 	u8			test_mode;
 	u8			test_mode_nr;
-	u8			lpm_nyet_threshold;
-	u8			hird_threshold;
-	u8			rx_thr_num_pkt;
-	u8			rx_max_burst;
-	u8			tx_thr_num_pkt;
-	u8			tx_max_burst;
-	u8			rx_thr_num_pkt_prd;
-	u8			rx_max_burst_prd;
-	u8			tx_thr_num_pkt_prd;
-	u8			tx_max_burst_prd;
-	u8			tx_fifo_resize_max_num;
 	u8			clear_stall_protocol;
-	u16			num_hc_interrupters;
-
-	const char		*hsphy_interface;
=20
 	unsigned		connected:1;
 	unsigned		softconnect:1;
 	unsigned		delayed_status:1;
 	unsigned		ep0_bounced:1;
 	unsigned		ep0_expect_in:1;
-	unsigned		sysdev_is_parent:1;
-	unsigned		has_lpm_erratum:1;
-	unsigned		is_utmi_l1_suspend:1;
 	unsigned		is_fpga:1;
 	unsigned		pending_events:1;
-	unsigned		do_fifo_resize:1;
 	unsigned		pullups_connected:1;
 	unsigned		setup_packet_pending:1;
 	unsigned		three_stage_setup:1;
-	unsigned		dis_start_transfer_quirk:1;
-	unsigned		usb3_lpm_capable:1;
-	unsigned		usb2_lpm_disable:1;
-	unsigned		usb2_gadget_lpm_disable:1;
-	unsigned		needs_full_reinit:1;
-
-	unsigned		disable_scramble_quirk:1;
-	unsigned		u2exit_lfps_quirk:1;
-	unsigned		u2ss_inp3_quirk:1;
-	unsigned		req_p1p2p3_quirk:1;
-	unsigned                del_p1p2p3_quirk:1;
-	unsigned		del_phy_power_chg_quirk:1;
-	unsigned		lfps_filter_quirk:1;
-	unsigned		rx_detect_poll_quirk:1;
-	unsigned		dis_u3_susphy_quirk:1;
-	unsigned		dis_u2_susphy_quirk:1;
-	unsigned		dis_enblslpm_quirk:1;
-	unsigned		dis_u1_entry_quirk:1;
-	unsigned		dis_u2_entry_quirk:1;
-	unsigned		dis_rxdet_inp3_quirk:1;
-	unsigned		dis_u2_freeclk_exists_quirk:1;
-	unsigned		dis_del_phy_power_chg_quirk:1;
-	unsigned		dis_tx_ipgap_linecheck_quirk:1;
-	unsigned		resume_hs_terminations:1;
-	unsigned		ulpi_ext_vbus_drv:1;
-	unsigned		parkmode_disable_ss_quirk:1;
-	unsigned		parkmode_disable_hs_quirk:1;
-	unsigned		gfladj_refclk_lpm_sel:1;
-
-	unsigned		tx_de_emphasis_quirk:1;
-	unsigned		tx_de_emphasis:2;
-
-	unsigned		dis_metastability_quirk:1;
-
-	unsigned		dis_split_quirk:1;
+
+	struct_group_tagged(dwc3_properties, properties,
+		enum usb_dr_mode	dr_mode;
+		u32			fladj;
+		u32			ref_clk_per;
+		u32			maximum_speed;
+		enum usb_ssp_rate	max_ssp_rate;
+		u32			gsbuscfg0_reqinfo;
+		u8			lpm_nyet_threshold;
+		u8			hird_threshold;
+		u8			rx_thr_num_pkt;
+		u8			rx_max_burst;
+		u8			tx_thr_num_pkt;
+		u8			tx_max_burst;
+		u8			rx_thr_num_pkt_prd;
+		u8			rx_max_burst_prd;
+		u8			tx_thr_num_pkt_prd;
+		u8			tx_max_burst_prd;
+		u8			tx_fifo_resize_max_num;
+		u16			num_hc_interrupters;
+
+		const char		*hsphy_interface;
+
+		unsigned		sysdev_is_parent:1;
+		unsigned		has_lpm_erratum:1;
+		unsigned		is_utmi_l1_suspend:1;
+		unsigned		do_fifo_resize:1;
+		unsigned		dis_start_transfer_quirk:1;
+		unsigned		usb3_lpm_capable:1;
+		unsigned		usb2_lpm_disable:1;
+		unsigned		usb2_gadget_lpm_disable:1;
+		unsigned		needs_full_reinit:1;
+		unsigned		skip_phy_init:1;
+
+		unsigned		disable_scramble_quirk:1;
+		unsigned		u2exit_lfps_quirk:1;
+		unsigned		u2ss_inp3_quirk:1;
+		unsigned		req_p1p2p3_quirk:1;
+		unsigned		del_p1p2p3_quirk:1;
+		unsigned		del_phy_power_chg_quirk:1;
+		unsigned		lfps_filter_quirk:1;
+		unsigned		rx_detect_poll_quirk:1;
+		unsigned		dis_u3_susphy_quirk:1;
+		unsigned		dis_u2_susphy_quirk:1;
+		unsigned		dis_enblslpm_quirk:1;
+		unsigned		dis_u1_entry_quirk:1;
+		unsigned		dis_u2_entry_quirk:1;
+		unsigned		dis_rxdet_inp3_quirk:1;
+		unsigned		dis_u2_freeclk_exists_quirk:1;
+		unsigned		dis_del_phy_power_chg_quirk:1;
+		unsigned		dis_tx_ipgap_linecheck_quirk:1;
+		unsigned		resume_hs_terminations:1;
+		unsigned		ulpi_ext_vbus_drv:1;
+		unsigned		parkmode_disable_ss_quirk:1;
+		unsigned		parkmode_disable_hs_quirk:1;
+		unsigned		gfladj_refclk_lpm_sel:1;
+
+		unsigned		tx_de_emphasis_quirk:1;
+		unsigned		tx_de_emphasis:2;
+
+		unsigned		dis_metastability_quirk:1;
+
+		unsigned		dis_split_quirk:1;
+	);
 	unsigned		enable_usb2_transceiver_delay:1;
 	unsigned		async_callbacks:1;
 	unsigned		sys_wakeup:1;
@@ -1450,7 +1456,6 @@ struct dwc3 {
 	unsigned		suspended:1;
 	unsigned		susphy_state:1;
 	unsigned		xhci_power_lost:1;
-	unsigned		skip_phy_init:1;
=20
 	u16			imod_interval;
=20
@@ -1458,7 +1463,6 @@ struct dwc3 {
 	int			last_fifo_depth;
 	int			num_ep_resized;
 	struct dentry		*debug_root;
-	u32			gsbuscfg0_reqinfo;
 	u32			wakeup_pending_funcs;
 };
=20
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index 83a095fccd4a..b7ce196e84ea 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -9,19 +9,6 @@
 #include <linux/types.h>
 #include "core.h"
=20
-/**
- * dwc3_properties: DWC3 core properties
- * @gsbuscfg0_reqinfo: Value to be programmed in the GSBUSCFG0.REQINFO fie=
ld
- * @needs_full_reinit: indicate the controller may not remain power during=
 system
- *			pm and need full initialization
- * @skip_phy_init: skip xHCI PHY initialization on host init
- */
-struct dwc3_properties {
-	u32 gsbuscfg0_reqinfo;
-	unsigned needs_full_reinit:1;
-	unsigned skip_phy_init:1;
-};
-
 #define DWC3_DEFAULT_PROPERTIES ((struct dwc3_properties){		\
 	.gsbuscfg0_reqinfo =3D DWC3_GSBUSCFG0_REQINFO_UNSPECIFIED,	\
 	})
--=20
2.53.0
