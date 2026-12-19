Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797642311;
	b=OrbkeBQnMpLMyREU8DR/g7asGQlURkfC9XdNYYdhOOi4xJsn9B0DiQ1G3FcxF45ZyM8/
	 IcBOHFvpERolhAJQ18wOrj97uWq93YLnj9hQa5X4YiwQgxuXXfdbYliy4k+H3gK32cZCf
	 ElsBzYDYjxurYZL1lraVlEpHFqXOE/bvj5gZX+3BtsSRBoMXP3T0HdAgWHLidZ+7hg+jg
	 dIAv3KmNcuG7H+yFWQTcC7sMsTI5ROgvCVUPgKrNvCaUZZ7B9YTrkhXCWYp062eR22n9q
	 +a7S704U1mWVIJgX6N5IPqW7p5IBZf6OFwU/diSh6kSlR3blC0jq618ZlV5/cws6tzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642311;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dDwoX1u8VgMcg3FXCyMvmKTgX4O7/G4W0YY2epXZuUY=;
	b=MHH7IvqRfJ6eChdFIIw8T7QFZwY7UeXDtbfTC1tT+S+2um1VYjcZnrF7zkTdYldHWTzU
	 T1RfT2wkALfLT2T5irsGkFuoyzHV1AwfKfouaMgyDSNFk6boL3Bpc1ITJloAnrODMnH6a
	 ixF3D0ebxWbjFhsWYysSbSVKg/+EGGPUeIMjJUeOoNyvneyOLiDCYdhncCtRrkAMFRwB1
	 XoOWJlHjkOHqEhmI0HlyvC7eXPgFqrzWxpQhF0dIGRdk1D1ChT92wAgd8Q1qGBB8h+aDn
	 wMsgsXDyusP2Llendaz9GlYJPzZ4CPabidT99LTiMpqFftlvxXIexLVsB8ySsrLVyLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b="Za8/BAbx";
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=LuytoxxJ;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=A8em6VbW;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78253606A32D;
	Sat, 19 Dec 2026 01:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78253606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Za8/BAbx;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=LuytoxxJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=A8em6VbW
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINT8k7130079;
	Fri, 18 Dec 2026 17:04:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=dDwoX1u8VgMcg3FXCyMvmKTgX4O7/G4W0YY2epXZuUY=; b=
	Za8/BAbxUcxf027BYynySOO8EHk5KCXPcJ/AgtdnlVEUhr+bcum4oMoGltSqQWGv
	AsKkwrbKMQA825aAVvTVncRhIm0yCy73z2DS6kHWPrF+P1JfSeT04ypxD/AggOGO
	7H5V+e8m0tABLLtoclj2Nt7dlQnJnth2tTtDVOxORgKYfh3n7JHr8b0DZrMoyB9i
	n0BJsdTzXROsh/RDfJ7JXD8tm/MFG2RoSm4Zp9VoNVbQ9PeUMoxYxEwt8bOrqx0T
	nJblQf5sENuOArWGWvpI2UhYA6gB2iXR6fb5UQattw5mFuqq7TqP3L06gbMR/nak
	AGUqr5Lj1xmcGN+VWFXyQw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsbby1h0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797642298; bh=dDwoX1u8VgMcg3FXCyMvmKTgX4O7/G4W0YY2epXZuUY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=LuytoxxJPJa1UFOmA815jCj6N1GRqygkdBTQx4+uUks0KuegPgnVJEWcRDZ4WX3fi
	 1dcW0hkM+srbfRLSDeqM+VQFHpJ65i5/u0xy17k8MIYHfeS/0kpBPmYXr3pSRsyCOo
	 8g/VZXkSJIYrLebqAWszlIqLAxEdHVOSNB6Jj0fQ7kqp+5FfYs+OuLtrOPHyoVWnds
	 MybmMoba7mKH2EUIvVwiP6KYIgke8YaYqsqvOgl73j9Sw/ZNLT4IdfF3jD2pVGsL4G
	 JUJDHLNqlfiIZHvkIyPmrJDF/zyafH6nbs5k4ap7qjbaCkqL4RkXKL+N1BX9fpYJPi
	 hgdQCRibX9+7g==
Received: from mailhost.synopsys.com (sv1-mailhost1.synopsys.com [10.205.2.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 20ACF405A3;
	Sat, 19 Dec 2026 01:04:58 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id D0067A089F;
	Sat, 19 Dec 2026 01:04:57 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=A8em6VbW;
	dkim-atps=neutral
Received: from BN1PR07CU003.outbound.protection.outlook.com (mail-bn1pr07cu00305.outbound.protection.outlook.com [40.93.12.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 4A74540148;
	Sat, 19 Dec 2026 01:04:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LJPWUq5vdpUs/MmIUbvgej9tiNJrerAaJ6aUh2fDW7kTchBf68XD3l2sflLXo5BWgsZeB1/49zkf1A7iAkO5Mk2y4HBgyBHrFBHZq6WxRQJu1Ty8Y0SfEyJD5gyS5stMuO6k/Zr7z2rT59t3vXyd2eXnPBbxoiML3Ru82K+1/X9EUAG8AsVfKKqYc4WFyOkCs8JNKWoW147KNpwsbh9ZbisOu7G7N/+VBc/7ukAwzXtYRmWA6PHc1ynG0q9XvrL6FJ+bULD6UKCPIWMAeDyo+p9TH0R5IETcN20UzDaz7bcQn6mFQhOL/B26yd15X/nyT19vmDxXVDcpG/28dpTRTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dDwoX1u8VgMcg3FXCyMvmKTgX4O7/G4W0YY2epXZuUY=;
 b=JdGvBiE0VrTCb8NzH1cRoIgziqO1J71ngFo0CoI6/VSAlz394QiOWP/dpioiocgNvaAu4oFc1Laa8cObmI5TvEFLTG7IEto2Vi9dRXaLC2U+Qm9GsjG/v3epuwsicTXlXRRAQRXieGBWIzfdQOKDk7vqLOVb3Aufgd6X3QzYdOPB3d+GArvX3pY3fSBmcVL5ku5a31SLlEXdUQsMfgsJWV5XIjaZ7Y1+JBTeZ2gnbypFd9e7fVnqLrdLvSC9/8icBDY76Tz90a+YzFR/wF7hLmlsnrjtj4olo3ZLgPu3gJqYrpUpAeIN6gGDgoLZ8AX/hiuGzxzMn2xtrxQ4DQHtyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dDwoX1u8VgMcg3FXCyMvmKTgX4O7/G4W0YY2epXZuUY=;
 b=A8em6VbWgarMFvRZgPLlXNVMpjBnU/DpzqVboMr/Wz5If4t1a6WjluPQgorWpoqegJkHj4UHfr2PcByadyO6m13suQxCkaID1hudxJpytw34AHrMv/vMpWGASULRvNUlAZuIEsKAwUFWfYhyrkP5Is5rRYkVgEj79WH6y9/T+70=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB5882.namprd12.prod.outlook.com (2603:10b6:208:37a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 01:04:48 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 01:04:47 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: "Adam W. Willis" <return.of.octobot@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "konradybcio@kernel.org" <konradybcio@kernel.org>,
        "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with
 suspend
Thread-Topic: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with
 suspend
Thread-Index: AQHdi2TRCcPVFLCGwEqidk6QGO46tbdbtxEAgAAE6wCAB9cZgA==
Date: Sat, 19 Dec 2026 01:04:47 +0000
Message-ID: <ayXH88Zg_cQZXG-z@vbox>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com>
 <sashiko-outbox-267555@kernel.org>
 <20261214012104.2171729-1-return.of.octobot@gmail.com>
In-Reply-To: <20261214012104.2171729-1-return.of.octobot@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB5882:EE_
x-ms-office365-filtering-correlation-id: afc8cd65-e6ad-4c89-7452-08df5d6c1391
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|6133799003|38070700021|22082099003|18002099003|10067099003|3023799007|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|56012099006|261028144727099003|261022113327099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 2SFIai7u3Gtx821a+fN8BPHNjF3J/yIQiUJBwmChXAOYrb1B/CdEsFz9WSFSfYeQ4uYwsi3PUdsonNCoXKMcc0iD8MMGgptYvoP2t43n7PNyEcMzFCVijCcLlW8eNza79fN5zGYZvzhFiBBjYO6gVM4y6hcMItNlM1MbG6BJxovpf2/tJz8My599J1Hp5FtO0IzMgv4Ha00QoEUwc0ERxoHaP0LG5e1sY9zWVNOI6kW26W+xuzWQXOWbtw9LMGc4wGzRW0WoNxS+xzULDxdW5KXUsw6ek1h7n+4a3YZwV0Hmn6C/8DQVj0K/A1O81q/1OgfROU6e/hhAVZ/JOQH/ycCC/7REY4DBnszcAwYuCW6PhDkkf7QGJ3RTrdmFzUywpdRBXo6bXxdL4nUeun2mUEZ9VG97BLiYjGdcbQ3XgWDCJ+zaEkz29RHcMJ7Nr2nrnOu40XFyvN8IDs6pm88sDI9NzgXfVcKzMzm0O472ehax3RCylI04FmQeEJVjnpP88mz2UI+wi45WW2MqVK/FMoHUU5BUlieOqisifwovfSihgN/G348Ism+U9rORlA8zi8O0AjDwnUu7gYPdyghMIcIRnf6reVjv0pHIUlLEjM2+uLlXHcSBRlZHGzIe4+xi00yO1T4c2bvnXFCUbkjmmdw4eXxYXFrB/2d4yu9juWl7VyjwthFrKgX2lOizDCXtbhEQbhEiEwHALwM38u1ORaHAlL2GdL7sE/1AAJbGQ+A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(6133799003)(38070700021)(22082099003)(18002099003)(10067099003)(3023799007)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(56012099006)(261028144727099003)(261022113327099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dzMxWHU0VnBXdEJmMFhyRlFiVUdMTFlXY2Z6ZlBxUTFwQ2ZEZ3hMejNPOVFx?=
 =?utf-8?B?OTZZWlJnNmc0dTNpOUp4WU1hQ3ZYeGdxcXVsVzhYcjNJS1NoTVY1UG9GSFNW?=
 =?utf-8?B?RVE3enJUSVBJYlBRcy8wU0dDWGJsY0lzV2V1dTE3R0hZUGx0ZlRvR3JHVk1H?=
 =?utf-8?B?cVFHb3NWMG5PbHpicHpCdUxZL0V6a3l5cW1qVjM3R2dOT1doanpXM2k5TlhR?=
 =?utf-8?B?dVBocHFNdUhqWE1IRjBWTW5DblBkTDlyU3hhSWQ4eDVWQmc1Rk1PeThrYk1s?=
 =?utf-8?B?dWk5a3BBSDBwQU5PcWxzMkh3Z1hFZDZqUmZjaTBzZnhxRmo3SHBTUXphYVNX?=
 =?utf-8?B?YUl0Y0FwNGk0ak9SNk54ZDhld2dkNjFLM3hWMXI2dkcwaElVL2pJWms5bVpq?=
 =?utf-8?B?dS8rditPQWJtUTNDb2I4aWZNOUFVOVFiZ3BUQnR4MDJOMGk1bEFiaWJJK1pV?=
 =?utf-8?B?VlRDMStRYlNsTGxDRU1YMGNXMTRDKzdycXYzT2VZNnVxbkRnc0NpWUo0TEdj?=
 =?utf-8?B?R0dvSDNINXo4dVJYb3FobnBpdWQwM0Q0L3Q4SzJoMUJXSVVSVjVqOXh5S3V2?=
 =?utf-8?B?NW96TmhyOVg0bkN6Sy9ZUjExRlZqbnJFU0kyK1Jvb3BoWW9sRmtGVDZJdW1l?=
 =?utf-8?B?dEFqakkxUTV6T3RWellrb0FGazMrY1VSblF2M0VySXNhNFoyeE02L1JnRS9p?=
 =?utf-8?B?VnNTK3AwUlF6dERuY01nTEZVWmRSakxMb04rYmxwK1Y3dWluMS90Um4weC92?=
 =?utf-8?B?Snowa05DNm5JdGpOcStTMGlVcWFJR2kzYU9sRi9tK0ZzZ0lDM3NyT1h6WGpQ?=
 =?utf-8?B?K0E5SFZqaUNVNHlFWWZ4dlNOamM4ZWh0LzhJUldNMktNVTdXcHA5UERiMmF6?=
 =?utf-8?B?eGYxQWxmaUNNdmJMOHpqMEE0Q3A5QS9rU2hjMHZxVzExQXNPbE16Q3NXNnFz?=
 =?utf-8?B?SzdMUjBYUnBQb3Jtdmc4anc5RWl3MUppY1kzRngvNUpBSytKRlhNNnMzdVBQ?=
 =?utf-8?B?M3pZMEtIRmNtRW1TaGFXRjRibFZkaDdudUNIcnJRZ0U1VXlkNThKa0xWR1RN?=
 =?utf-8?B?eWFvT2x2MWdiOERJY2hHekk3QzloQ3E0aGFQVWhrNmYwTHZjMS91OS9Sa2hB?=
 =?utf-8?B?SHhjZm9rWnlKbzRVRU1hZWlRaXJwMXdIL2lFYVpNZlRiN0s0RE84T1l3RVl0?=
 =?utf-8?B?eDZpKytBaWJxK1IvTnNNM0N1dlY1WHhZNmc0ajUrTW5kRTFuOHE0cEYzSm5F?=
 =?utf-8?B?MVIwM2Z4b3RoTWlMZE84cjJDbmxWS0N3OVRWSVFwaFAycE5BdEsvTHUweHJJ?=
 =?utf-8?B?d210K3g0WE91bzVpZTE1eXZCLzNKb3liVzlDYUhZWUV4bWNtbXJrVm5kVGtM?=
 =?utf-8?B?THZYcXBGZ2hHNUc4bk1TUUJCZmhyNVJUR2U1R0dqV3I4d3pheFZHRHAyUkVR?=
 =?utf-8?B?ZlBTZjVBNi9MMjVWL1d0ZGV2K3kxdmRwTTZFZE1rNzhNVjZPYjJqSWhwdzFN?=
 =?utf-8?B?c01kcEJHUXUrbmhkcjJNMzdxTk1yaThzdWRNS1VaZVByb1JrZ0R3OTBiRkJ5?=
 =?utf-8?B?UzFPL29DY1VtSTBncnlvMUJCMGVBbVpJNE9tbytxUmFpMHJybEVnVFpMbm9P?=
 =?utf-8?B?WUsranozL2cwQ0RJRHNxTFFGRkkvcTYvcE1CWk5Cb2Ixb1RmcXZJcmp2akZT?=
 =?utf-8?B?VVBDNWZ6RFppRytncnM0L3B4TXBUOWFidWNIRVFCZVg2U2wrN1puZHNMenRZ?=
 =?utf-8?B?dDFXTU5xQjVjd1RFOGlzWnZmUUVHNTM4N3VlL3pKUnVDZitRTWRiWmd6NVVU?=
 =?utf-8?B?OXJlczBkZUdwS1RUNjlmTlU0QTRRcFhPOXEwQmNGSnZLcC9yZ0paeE1aY1Nv?=
 =?utf-8?B?ZHMxTTNCNE1LL1c5am41K0xqaGtxWkVhODJ6UVNkSXcxclh1MXF6QjFMdFJO?=
 =?utf-8?B?WW9XTURXSTdPajJya2IyLzlTUE1qdkpzV1FHMmdNdkJBdHRBYXdnSFk2Und0?=
 =?utf-8?B?RUhQbVJIQWRRZTVtR1hjY2JxWTlRMXNnOEpBbThqOHJNUG1aQ2VYclJXUUhu?=
 =?utf-8?B?NVNFcXE5TkF0Mlhad0EyL09ybkxMR0lHUEtXWjYzSUVMZkhDRThKTzQ1dWtS?=
 =?utf-8?B?NmhpU09Kbm5jSVRaKzg4QWRJNXpqV1lUZ0dLN3M2dk5pOENWMkNGOHIvVXYw?=
 =?utf-8?B?cGpSTEtqUklpY2lpSS84RG54ZkJMdzZzbUVXQnVNZnpZUlJ3K3l0bVcyWDdk?=
 =?utf-8?B?eTBhbllqSWM1SUQ1QTFsYTRUM1d0Q3lzbDFQd1lzSjBsUzRPR3dvaHE3cWRK?=
 =?utf-8?B?Y1NpaTRvWllWZXMxZi85RkpoZWxqR04waUloTUNWQ295T0R4aGVydz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <379088938C725F438B8E2AAE55092620@namprd12.prod.outlook.com>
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
	GNOoV7w3GOucBhuytfrk1DTs61NvIQW4qVaJJgOqoCLcuwZ2DEwqW63TqDvWibtj3N6bnUNhpH9+abngOU+P1kn7+I8HWe+rNKMvGyMY7UxMvHQP8s7mGSiUcPeMMhy6npoPPA54hqsQh62YzsWaVX2Uk4FJEtxD2uB5sm/d32TblOnggsqv3AiYYMJ8ox4zBH+SQ0y4IFq0iGZEIzkMnNu4ji4TgACakKXAs+5Z2V0pFtYDmS4EFUHAlmRQkXuJo+i07emhhP+7vOOUYnqHLAYDM85fQLCOQO23tz3uAx6CeXSa+3m3nEa/5Kbn0FcyFzr+2zXQUQqUiFszFiys9w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	m/RYkiLZKG5ElvKxZsmZhwnYvWdk7tAZi7+GMTZm2k1uSCemRrA5syJ440rBETJoYZlKLthQohExSx5lYDV2mAfPCT47RU+kcfDaNl+OMU+G5PewGUIT21mdFw2TAf5PpQCp0enOyVmxjsk/GNX2MtHIepNyJF9AaYshQeaEuYQgiROaKtapD/Wea40GzTO04u68iK2R4lHlZMG3V0pkxxcx9VeyQ0tfXF4o5yGAxIPKh2TOShs6741dYUjK4QqE9fpvW1R12ANyiq1kziFznJCHGu7XOccOd2cM/hw5m3GfP9FjRcDoCWnMK1yIhHTyVFNo19RkcfjmBENwgdpBDLtIYo+L77CL3YKKD1k0ZltF8oNtXpgah3vNBMli4g/zN/OU1FOweJTbaCJmpWjjsiFjO3rflF3ymYeMYiwupK+R1rDfidN07k/0qKN8+QG5w5yfVYb2srzf8lLNNY41M1CdjybAOc5A/pU5iYDWRolQ0/JhWUwljIfihZowB/3alGmXB3tjfZWTh3vpegaZeD6Nc1Z82oB946Vp/lA+INUZBUKD7mteUTK5+6w2qrGXduRiUqDTtl8CnNiswjbHOlRF32Jr4a83E7iMNVL8MIAgIFd/xwhCjDRuhNo4hZI1hliqr4qnrpmkiCrtdf026g==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afc8cd65-e6ad-4c89-7452-08df5d6c1391
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 01:04:47.5554
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9BCYPC8fLvSj3mLywVC/IiKJ8KHZKfZUZ/l/RtibXYS8lRmnghKYqVws7Ty/Xnl+q0wBTbQDsjHUYjVjx0lvQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5882
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX9oGWIIwY2cWZ
 HftbgGjsex4cNMZmALBo8gPvaaPyIrpvOGUHxw+dehmzQQVbdGaqpXRxAGJ5MicMnF7LrgjmBzG
 F8KWNhv8AHvpI0absaI/fgNuQyOAFvg=
X-Proofpoint-ORIG-GUID: 9wlpUfugHoomNaSKo21ykAFsEaSKSiRt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX/R5EE/v0jUES
 5jUbt5sGixWOwWVkob1Tm6GIY2gRYDbWxoJHCkSCYhcuO/UqkvStJ3Wnw3wVI1SbA24Ze2SovO/
 75EYbQtfo2kS74lRLzN9WNORIR6q9lnq9Jab58A2IKLkTLcXFei0ihRK2uOW7tFgzUgutTS1pIh
 SOlizBOQtM0C0vmUybpNmCAlt8e8P8Zf8xj7CsBJw5oyr5MbuOiVKh6QI519RGWf9ZKc+5YF8h9
 Mqu6gVkjnhD6g3N6IJzRnE59xr05dTg4vuhozbl4lhJRU488W2FHsK3aaGRMtCxfGm1s7VEBGSV
 odWySp3gBi0rri1GGeEAXLXNRt5g8anbpwRii4DudZXTyW6BH4YRM8OfKRlPc/Oqyx5/Cu9+Tuc
 r0N5/2dmL5Fnen2091jhzp4vlFNufrCyp38Kh4MfvKAe8+IeVUcPiH2oLXzWIR+L1ArxdTZC9Ij
 sNctV9CInVSGG6taZkg==
X-Authority-Analysis: v=2.4 cv=JoVkP84C c=1 sm=1 tr=0 ts=6b25d83a cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=VC2egA5bvF6UpZAWVtwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9wlpUfugHoomNaSKo21ykAFsEaSKSiRt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 impostorscore=0
 bulkscore=0 adultscore=0 spamscore=0 clxscore=1011 lowpriorityscore=0
 suspectscore=0 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612190004

SGksDQoNCk9uIFN1biwgRGVjIDEzLCAyMDI2LCBBZGFtIFcuIFdpbGxpcyB3cm90ZToNCj4gDQo+
IEkgc2VudCB2MiB0b28gcXVpY2tseS4gVGhpbmgsIGJlZm9yZSBJIHJlc3Bpbjogd2hpY2ggc2hh
cGUgd291bGQgeW91DQo+IHByZWZlciBoZXJlPyBIb2xkaW5nIGEgUE0gcmVmZXJlbmNlIGluIHRo
ZSB3b3JrIGFzIGluIHRoaXMgcGF0Y2gsDQo+IGNhbmNlbGxpbmcgdGhlIHdvcmsgZnJvbSBzdXNw
ZW5kLCBvciBub3Qgc2NoZWR1bGluZyBhIHJlY292ZXJ5IG9uY2UgdGhlDQo+IGRpc2Nvbm5lY3Qg
aGFzIGJlZW4gc2Vlbj8NCg0KUGxlYXNlIGhvbGQgb2ZmIG9uIHYzLiBJIHRoaW5rIHRoZSB3aG9s
ZSByZWNvdmVyeSBmbG93IG5lZWRzIHJld29yaw0KcmF0aGVyIHRoYW4gbW9yZSBsb2NraW5nLiBD
b3VsZCB5b3UgZ2l2ZSB0aGUgZGlmZiBiZWxvdyBhIHRyeSB3aXRoIHlvdXINCnNldHVwIG9uIHRv
cCBvZiBHcmVnJ3MgdXNiLXRlc3Rpbmc/DQoNClRoYW5rcywNClRoaW5oDQoNCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaCBiL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5oDQppbmRl
eCBkNTUyZDg2ZDRlMmUuLjQ0ZjBjNDM2ZDliMyAxMDA2NDQNCi0tLSBhL2RyaXZlcnMvdXNiL2R3
YzMvY29yZS5oDQorKysgYi9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaA0KQEAgLTg0Niw3ICs4NDYs
NiBAQCBlbnVtIGR3YzNfbGlua19zdGF0ZSB7DQogZW51bSBkd2MzX2Vycl9zdGF0ZSB7DQogCURX
QzNfRVJSX05PTkUgPSAwLA0KIAlEV0MzX0VSUl9SRUNPVkVSWSwNCi0JRFdDM19FUlJfVU5SRUNP
VkVSQUJMRSwNCiB9Ow0KIA0KIC8qIFRSQiBMZW5ndGgsIFBDTSBhbmQgU3RhdHVzICovDQpAQCAt
MTEwMSw2ICsxMTAwLDcgQEAgc3RydWN0IGR3YzNfZ2x1ZV9vcHMgew0KICAqIEBjbGVhcl9zdGFs
bF9wcm90b2NvbDogZW5kcG9pbnQgbnVtYmVyIHRoYXQgcmVxdWlyZXMgYSBkZWxheWVkIHN0YXR1
cyBwaGFzZQ0KICAqIEBjb25uZWN0ZWQ6IHRydWUgd2hlbiB3ZSdyZSBjb25uZWN0ZWQgdG8gYSBo
b3N0LCBmYWxzZSBvdGhlcndpc2UNCiAgKiBAc29mdGNvbm5lY3Q6IHRydWUgd2hlbiBnYWRnZXQg
Y29ubmVjdCBpcyBjYWxsZWQsIGZhbHNlIHdoZW4gZGlzY29ubmVjdCBydW5zDQorICogQHN0b3Bw
aW5nOiB0cnVlIHdoaWxlIHNvZnQtZGlzY29ubmVjdCBoYWx0cyB0aGUgY29udHJvbGxlcg0KICAq
IEBkZWxheWVkX3N0YXR1czogdHJ1ZSB3aGVuIGdhZGdldCBkcml2ZXIgYXNrcyBmb3IgZGVsYXll
ZCBzdGF0dXMNCiAgKiBAZXAwX2JvdW5jZWQ6IHRydWUgd2hlbiB3ZSB1c2VkIGJvdW5jZSBidWZm
ZXINCiAgKiBAZXAwX2V4cGVjdF9pbjogdHJ1ZSB3aGVuIHdlIGV4cGVjdCBhIERBVEEgSU4gdHJh
bnNmZXINCkBAIC0xMzc3LDYgKzEzNzcsNyBAQCBzdHJ1Y3QgZHdjMyB7DQogDQogCXVuc2lnbmVk
CQljb25uZWN0ZWQ6MTsNCiAJdW5zaWduZWQJCXNvZnRjb25uZWN0OjE7DQorCXVuc2lnbmVkCQlz
dG9wcGluZzoxOw0KIAl1bnNpZ25lZAkJZGVsYXllZF9zdGF0dXM6MTsNCiAJdW5zaWduZWQJCWVw
MF9ib3VuY2VkOjE7DQogCXVuc2lnbmVkCQllcDBfZXhwZWN0X2luOjE7DQpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYyBiL2RyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0LmMNCmlu
ZGV4IDkxNjQ2OThmZmZkOC4uODlmM2FhYzBmNjVjIDEwMDY0NA0KLS0tIGEvZHJpdmVycy91c2Iv
ZHdjMy9nYWRnZXQuYw0KKysrIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0KQEAgLTE4MjEs
NyArMTgyMSw3IEBAIHN0YXRpYyBpbnQgX19kd2MzX3N0b3BfYWN0aXZlX3RyYW5zZmVyKHN0cnVj
dCBkd2MzX2VwICpkZXAsIGJvb2wgZm9yY2UsIGJvb2wgaW50DQogCQlkZXZfZXJyX3JhdGVsaW1p
dGVkKGRlcC0+ZHdjLT5kZXYsDQogCQkJCSJlbmQgdHJhbnNmZXIgZmFpbGVkOiAlZFxuIiwgcmV0
KTsNCiANCi0JaWYgKHJldCA9PSAtRVRJTUVET1VUICYmIGRlcC0+ZHdjLT5lcnJfc3RhdGUgPT0g
RFdDM19FUlJfTk9ORSkNCisJaWYgKHJldCA9PSAtRVRJTUVET1VUKQ0KIAkJZHdjM19zY2hlZHVs
ZV9lcnJfcmVjb3ZlcnkoZGVwLT5kd2MpOw0KIA0KIAlkZXAtPnJlc291cmNlX2luZGV4ID0gMDsN
CkBAIC0yNzY3LDYgKzI3NjcsNyBAQCBzdGF0aWMgaW50IGR3YzNfZ2FkZ2V0X3NvZnRfZGlzY29u
bmVjdChzdHJ1Y3QgZHdjMyAqZHdjKQ0KIAl9DQogDQogCWR3Yy0+Y29ubmVjdGVkID0gZmFsc2U7
DQorCWR3Yy0+c3RvcHBpbmcgPSB0cnVlOw0KIA0KIAkvKg0KIAkgKiBBdHRlbXB0IHRvIGVuZCBw
ZW5kaW5nIFNFVFVQIHN0YXR1cyBwaGFzZSwgYW5kIG5vdCB3YWl0IGZvciB0aGUNCkBAIC0yODIy
LDYgKzI4MjMsNyBAQCBzdGF0aWMgaW50IGR3YzNfZ2FkZ2V0X3NvZnRfZGlzY29ubmVjdChzdHJ1
Y3QgZHdjMyAqZHdjKQ0KIAkgKi8NCiAJc3Bpbl9sb2NrX2lycXNhdmUoJmR3Yy0+bG9jaywgZmxh
Z3MpOw0KIAlfX2R3YzNfZ2FkZ2V0X3N0b3AoZHdjKTsNCisJZHdjLT5zdG9wcGluZyA9IGZhbHNl
Ow0KIAlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZkd2MtPmxvY2ssIGZsYWdzKTsNCiANCiAJdXNi
X2dhZGdldF9zZXRfc3RhdGUoZHdjLT5nYWRnZXQsIFVTQl9TVEFURV9OT1RBVFRBQ0hFRCk7DQpA
QCAtMjgzMSw2ICsyODMzLDcgQEAgc3RhdGljIGludCBkd2MzX2dhZGdldF9zb2Z0X2Rpc2Nvbm5l
Y3Qoc3RydWN0IGR3YzMgKmR3YykNCiANCiBzdGF0aWMgaW50IGR3YzNfZ2FkZ2V0X3NvZnRfY29u
bmVjdChzdHJ1Y3QgZHdjMyAqZHdjKQ0KIHsNCisJdW5zaWduZWQgbG9uZyBmbGFnczsNCiAJaW50
IHJldDsNCiANCiAJLyoNCkBAIC0yODQ1LDYgKzI4NDgsMTEgQEAgc3RhdGljIGludCBkd2MzX2dh
ZGdldF9zb2Z0X2Nvbm5lY3Qoc3RydWN0IGR3YzMgKmR3YykNCiANCiAJZHdjM19ldmVudF9idWZm
ZXJzX3NldHVwKGR3Yyk7DQogCV9fZHdjM19nYWRnZXRfc3RhcnQoZHdjKTsNCisNCisJc3Bpbl9s
b2NrX2lycXNhdmUoJmR3Yy0+bG9jaywgZmxhZ3MpOw0KKwlkd2MtPmVycl9zdGF0ZSA9IERXQzNf
RVJSX05PTkU7DQorCXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJmR3Yy0+bG9jaywgZmxhZ3MpOw0K
Kw0KIAlyZXR1cm4gZHdjM19nYWRnZXRfcnVuX3N0b3AoZHdjLCB0cnVlKTsNCiB9DQogDQpAQCAt
NDcxOCw4ICs0NzI2LDE4IEBAIHN0YXRpYyBpcnFyZXR1cm5fdCBkd2MzX3RocmVhZF9pbnRlcnJ1
cHQoaW50IGlycSwgdm9pZCAqX2V2dCkNCiANCiBzdGF0aWMgdm9pZCBkd2MzX3NjaGVkdWxlX2Vy
cl9yZWNvdmVyeShzdHJ1Y3QgZHdjMyAqZHdjKQ0KIHsNCisJaWYgKGR3Yy0+ZXJyX3N0YXRlICE9
IERXQzNfRVJSX05PTkUpDQorCQlyZXR1cm47DQorDQogCWR3Yy0+ZXJyX3N0YXRlID0gRFdDM19F
UlJfUkVDT1ZFUlk7DQotCXNjaGVkdWxlX3dvcmsoJmR3Yy0+ZXJyX3JlY292ZXJ5X3dvcmspOw0K
Kw0KKwkvKiBUaGUgbmV4dCBzb2Z0IGNvbm5lY3QgcmVzZXRzIHRoZSBjb250cm9sbGVyICovDQor
CWlmIChkd2MtPnN0b3BwaW5nKQ0KKwkJcmV0dXJuOw0KKw0KKwkvKiBEb24ndCBydW4gYWNyb3Nz
IHN5c3RlbSBzbGVlcCAqLw0KKwlpZiAocXVldWVfd29yayhzeXN0ZW1fZnJlZXphYmxlX3dxLCAm
ZHdjLT5lcnJfcmVjb3Zlcnlfd29yaykpDQorCQlwbV9ydW50aW1lX2dldChkd2MtPmRldik7DQog
fQ0KIA0KIHN0YXRpYyBpcnFyZXR1cm5fdCBkd2MzX2NoZWNrX2V2ZW50X2J1ZihzdHJ1Y3QgZHdj
M19ldmVudF9idWZmZXIgKmV2dCkNCkBAIC00ODMyLDUyICs0ODUwLDU5IEBAIHN0YXRpYyB2b2lk
IGR3Y19nYWRnZXRfcmVsZWFzZShzdHJ1Y3QgZGV2aWNlICpkZXYpDQogc3RhdGljIHZvaWQgZHdj
M19lcnJfcmVjb3Zlcnlfd29yayhzdHJ1Y3Qgd29ya19zdHJ1Y3QgKndvcmspDQogew0KIAlzdHJ1
Y3QgZHdjMyAqZHdjID0gY29udGFpbmVyX29mKHdvcmssIHN0cnVjdCBkd2MzLCBlcnJfcmVjb3Zl
cnlfd29yayk7DQorCWVudW0gZHdjM19lcnJfc3RhdGUgc3RhdGU7DQogCXVuc2lnbmVkIGxvbmcg
ZmxhZ3M7DQorCXUzMiBjb3VudDsNCiAJaW50IHJldDsNCiANCisJcmV0ID0gcG1fcnVudGltZV9y
ZXN1bWUoZHdjLT5kZXYpOw0KKw0KIAkvKiBzZXJpYWxpemVzIGFnYWluc3QgZHdjM19nYWRnZXRf
cHVsbHVwKCkgKi8NCiAJbXV0ZXhfbG9jaygmZHdjLT5jb25uZWN0X211dGV4KTsNCiANCi0JcmV0
ID0gZHdjM19nYWRnZXRfc29mdF9kaXNjb25uZWN0KGR3Yyk7DQorCXNwaW5fbG9ja19pcnFzYXZl
KCZkd2MtPmxvY2ssIGZsYWdzKTsNCisJc3RhdGUgPSBkd2MtPmVycl9zdGF0ZTsNCisJc3Bpbl91
bmxvY2tfaXJxcmVzdG9yZSgmZHdjLT5sb2NrLCBmbGFncyk7DQorCWlmIChzdGF0ZSA9PSBEV0Mz
X0VSUl9OT05FKQ0KKwkJZ290byBvdXQ7DQogDQorCWlmIChyZXQgPCAwKQ0KKwkJZ290byBlcnJf
dW5yZWNvdmVyYWJsZTsNCisNCisJcmV0ID0gZHdjM19nYWRnZXRfc29mdF9kaXNjb25uZWN0KGR3
Yyk7DQogCWR3YzNfZGlzY29ubmVjdF9nYWRnZXRfc2xlZXBhYmxlKGR3Yyk7DQogDQogCWlmIChy
ZXQpDQogCQlnb3RvIGVycl91bnJlY292ZXJhYmxlOw0KIA0KLQlpZiAoZHdjLT5zb2Z0Y29ubmVj
dCkgew0KLQkJdTMyIGNvdW50Ow0KLQkJLyoNCi0JCSAqIFdhaXQgaXJxIHRvIGZpbmlzaCBiZWZv
cmUgc29mdF9jb25uZWN0IHJlc2V0cyBldnQtPmxwb3MgYW5kDQotCQkgKiB0aGUgZXZlbnQgYnVm
ZmVyIHJlZ2lzdGVycyB0byBhdm9pZCByYWNpbmcgd2l0aA0KLQkJICogZHdjM19wcm9jZXNzX2V2
ZW50X2J1ZigpLg0KLQkJICovDQotCQlzeW5jaHJvbml6ZV9pcnEoZHdjLT5pcnFfZ2FkZ2V0KTsN
Ci0NCi0JCXNwaW5fbG9ja19pcnFzYXZlKCZkd2MtPmxvY2ssIGZsYWdzKTsNCi0JCWNvdW50ID0g
Kytkd2MtPmVycl9yZWNvdmVyeV9jb3VudDsNCi0JCXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJmR3
Yy0+bG9jaywgZmxhZ3MpOw0KLQ0KLQkJaWYgKGNvdW50ID4gRFdDM19FUlJfUkVDT1ZFUllfTUFY
KQ0KLQkJCWdvdG8gZXJyX3VucmVjb3ZlcmFibGU7DQorCWlmICghZHdjLT5zb2Z0Y29ubmVjdCkN
CisJCWdvdG8gb3V0Ow0KIA0KLQkJcmV0ID0gZHdjM19nYWRnZXRfc29mdF9jb25uZWN0KGR3Yyk7
DQotCQlpZiAocmV0KQ0KLQkJCWdvdG8gZXJyX3VucmVjb3ZlcmFibGU7DQotCX0NCi0JbXV0ZXhf
dW5sb2NrKCZkd2MtPmNvbm5lY3RfbXV0ZXgpOw0KKwkvKg0KKwkgKiBXYWl0IGlycSB0byBmaW5p
c2ggYmVmb3JlIHNvZnRfY29ubmVjdCByZXNldHMgZXZ0LT5scG9zIGFuZA0KKwkgKiB0aGUgZXZl
bnQgYnVmZmVyIHJlZ2lzdGVycyB0byBhdm9pZCByYWNpbmcgd2l0aA0KKwkgKiBkd2MzX3Byb2Nl
c3NfZXZlbnRfYnVmKCkuDQorCSAqLw0KKwlzeW5jaHJvbml6ZV9pcnEoZHdjLT5pcnFfZ2FkZ2V0
KTsNCiANCiAJc3Bpbl9sb2NrX2lycXNhdmUoJmR3Yy0+bG9jaywgZmxhZ3MpOw0KLQlkd2MtPmVy
cl9zdGF0ZSA9IERXQzNfRVJSX05PTkU7DQorCWNvdW50ID0gKytkd2MtPmVycl9yZWNvdmVyeV9j
b3VudDsNCiAJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmZHdjLT5sb2NrLCBmbGFncyk7DQotCXJl
dHVybjsNCisNCisJaWYgKGNvdW50ID4gRFdDM19FUlJfUkVDT1ZFUllfTUFYKQ0KKwkJZ290byBl
cnJfdW5yZWNvdmVyYWJsZTsNCisNCisJaWYgKCFkd2MzX2dhZGdldF9zb2Z0X2Nvbm5lY3QoZHdj
KSkNCisJCWdvdG8gb3V0Ow0KIA0KIGVycl91bnJlY292ZXJhYmxlOg0KIAlkZXZfZXJyKGR3Yy0+
ZGV2LCAiVW5hYmxlIHRvIHJlY292ZXIgdGhlIGNvbnRyb2xsZXJcbiIpOw0KLQltdXRleF91bmxv
Y2soJmR3Yy0+Y29ubmVjdF9tdXRleCk7DQogCXNwaW5fbG9ja19pcnFzYXZlKCZkd2MtPmxvY2ss
IGZsYWdzKTsNCi0JZHdjLT5lcnJfc3RhdGUgPSBEV0MzX0VSUl9VTlJFQ09WRVJBQkxFOw0KKwlk
d2MtPmVycl9zdGF0ZSA9IERXQzNfRVJSX1JFQ09WRVJZOw0KIAlzcGluX3VubG9ja19pcnFyZXN0
b3JlKCZkd2MtPmxvY2ssIGZsYWdzKTsNCitvdXQ6DQorCW11dGV4X3VubG9jaygmZHdjLT5jb25u
ZWN0X211dGV4KTsNCisJcG1fcnVudGltZV9wdXQoZHdjLT5kZXYpOw0KIH0NCiANCiAvKioNCkBA
IC01MDE2LDcgKzUwNDEsOCBAQCB2b2lkIGR3YzNfZ2FkZ2V0X2V4aXQoc3RydWN0IGR3YzMgKmR3
YykNCiAJaWYgKCFkd2MtPmdhZGdldCkNCiAJCXJldHVybjsNCiANCi0JY2FuY2VsX3dvcmtfc3lu
YygmZHdjLT5lcnJfcmVjb3Zlcnlfd29yayk7DQorCWlmIChjYW5jZWxfd29ya19zeW5jKCZkd2Mt
PmVycl9yZWNvdmVyeV93b3JrKSkNCisJCXBtX3J1bnRpbWVfcHV0X25vaWRsZShkd2MtPmRldik7
DQogCWR3YzNfZW5hYmxlX3N1c3BoeShkd2MsIHRydWUpOw0KIAl1c2JfZGVsX2dhZGdldChkd2Mt
PmdhZGdldCk7DQogCWR3YzNfZ2FkZ2V0X2ZyZWVfZW5kcG9pbnRzKGR3Yyk7DQo=
