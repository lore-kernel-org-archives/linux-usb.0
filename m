Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796438258;
	b=0jssoLP9tg5HY89b8coLeMSn4MpyFsHoYk1s+6snsqMVStZipiqdBJ4fAoOTwmnoNq05
	 L42rngWBNPRJCp65HGezHoWwi2RCJzp4yPTp8cV4WKd8L1YqkDJc4SnM1Q5L/YsrZnP9d
	 y0xI68/fGv/JPN2Zn/EczfvI5vLqVuN+y2LW1iwV1d6sMQ8iBRf0OEq9PQBhi5Di+hF3Y
	 fW699vy1nER7XvCAd6kYv1D/nuC1mft4DTX3CKf/3nNHzjsxQyxuAIVhPkn8TCQU1hK7q
	 qNEf2kWSL77DTyuk+vfFRUtXKOnVUFeBh356IZ/llGubphFMt+okkwX3/AC7VNGzIcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438258;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wJDA7ZX3pJwD1JPTXLs6NjMJCH0cQwj6b7Bc21l/KNw=;
	b=kC2xqMsW0uvnRFf/1wA3v071qLgk7PERAwVGtAXrYSTzn0dr/5OktgcqD4n+T+bEPofr
	 NLdLQx7GUuM5/I8coHGBc7+kJdYmLP92zv0zVsJxV90/R/ATHvuM5vnFi0EjngzwAoBpV
	 wVrrimekVUN6TwakGyY9040usjwBT3Uf3MhhmQ8t+FJmc9USiQQxVqsQ6Oa1OdIMT/KcJ
	 UxXlOUB1biVga8B2lVq2Xw2KMH0PAsxX04toAxuCyFSFMw/BcE5Ih721csLwHlxE4I2dn
	 THiiZZUntoyRTvhi/yzP+id9NuzE2CF+lp+1Fj8so3AAxCoV6MzSNr9Q+UfvdEA8VqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ga2I5u52;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ciGC933w;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=R2N3k59S;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A83606A322;
	Sat,  5 Dec 2026 02:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ga2I5u52;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ciGC933w;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=R2N3k59S
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B51TZXa772987;
	Fri, 4 Dec 2026 18:37:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=wJDA7ZX3pJwD1JPTXLs6NjMJCH0cQwj6b7Bc21l/KNw=; b=
	ga2I5u52piry00rt/yG6GPbczWiLb8k3MfdP7GykfWonLMXlsTf+WFfE/9sU1BKG
	hYrEFb/c219cex4NKMwiGg3T6CSgjGXsj4w92o6Ew4IgMqg5FrKBEiGQAJ+uaPN3
	8eHSuEA76ugfiBgt2cypt892CdgF+3VQKatADtdm4PvVMDLM1jwH626jGNfaG7+4
	ICrUI0JLMdAGv9OrHR1X6EgUntqPHQAfo5ZOMIlaFGfLCtUyRml9tN9yL50zzuCU
	di/phzLV4EY3PXyE8fQUUqBtH/F+J9g8OrpCZyJlpe8+Tknm4THrwJeanGmMiEca
	Sj62SxL3trk2ZwuETviJdA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg1wxr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 18:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796438251; bh=wJDA7ZX3pJwD1JPTXLs6NjMJCH0cQwj6b7Bc21l/KNw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=ciGC933w7D31BBU6LwQlf+hplEX9NRYKAaeLc5m+ejipfxs9uU8jv+snrfKGwgNyu
	 alKxOhw40JsHmVfvVdr7dslgTWRNHvduoIEooxyFxRFmp/YIA/Kc+e+A5V1GxoEkJ+
	 y9wesr+/4cfuLErR9EJDtrWkQxvgX91NodXVRyUZnYnMQ9UW5m88vaRy+o/vQDWmGp
	 Ostk1anhJMYqoEFH7mtBhELITRUgEVVegNeFuTZZkMou1L4CSVNcJ6G7PLCXFncfIt
	 GkPlUs9dA8IOvdk9j2bUVOMPmbVYbZUhQ5ZD/kUI1+kSv5v04kprxevcP4RZXqzXXt
	 u9tudhCVqHmNw==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 43F9C4014A;
	Sat,  5 Dec 2026 02:37:31 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id DD933A0299;
	Sat,  5 Dec 2026 02:37:30 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=R2N3k59S;
	dkim-atps=neutral
Received: from CO1PR08CU001.outbound.protection.outlook.com (mail-co1pr08cu00104.outbound.protection.outlook.com [40.93.10.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id C242440682;
	Sat,  5 Dec 2026 02:37:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G+vFh1NO8dualbKMcSVJK3vJYMs7roox6Bt39ClQXP5HJKxGzKxGx8KLY3gXWu/mFxq6raBcepDviGfA8IJrJ7ikdMCFu7Z5rtBJR8f3S64dnKkeHWpfvn3wgGGlIzDiHnxP3IZi/NVGJB1LiznKj65FKyo/KzN4QH6knFxPD+4/8jNyilzoHR9+qvLZY0OAIjB4y0T/cR8mELJy5D/vwcHyIdBtTgMFLSNquaKOD2jiWM7IXoGtJYSdAYE4bWNnxYlSuK2l/fA7LTTrY3P/bT5in3pJU6H37dpx3y0g288/RHojtOFP/4cKTaT9CIZOu8vh1BeSm0VeFRXiCyILwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJDA7ZX3pJwD1JPTXLs6NjMJCH0cQwj6b7Bc21l/KNw=;
 b=KjDuRNuqCZSBgOEsHAp/MdqJm/Wc1s86vLkzV39t3N8nA51zTlXiqDGqBMHqwD3kLdhWTLyw5Sje/qtm9gSuTHWyqBnM4KHzHpgdkUPAA0fK+eHW23+mH76IbGXc1st2HaJHudkfgmTK6v8gYayIjB73tO8fyszjsBPx+o6SJdNP1fOIprHh4QpNvIirtnixcedJapKX7jgfFHOoxwk0EME0qmO270hQHtR9iD+QetDDLDJJ6dVeYmjl4VR7fCq8IGVXG7Mt0Opf/G5iYUsq+sRVtBh1PWmRNCFvtSBvMYRJLNJ17nZkbRLe+CRLDpccrY9jQ6Uj4hWdbBu6Mm92tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wJDA7ZX3pJwD1JPTXLs6NjMJCH0cQwj6b7Bc21l/KNw=;
 b=R2N3k59SvMq39eR+JCBRNWkQvxMS0KGIrI0EtgeVutPIDGlWWOHyG9t2367hjRXENtYNrBh9ddY/QrXypUVwuBvaR74De/ePDbcKv0+tMUsjz1M+QiGYDHvQhckmt+8MzP9q/ZZsRIZkelYFULT+4MQVp2m7X39aDT8vgCNvlZU=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB5906.namprd12.prod.outlook.com (2603:10b6:208:37a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 02:37:21 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 02:37:21 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Felipe Balbi <felipe.balbi@linux.intel.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/2] usb: dwc3: gadget: linearize SG requests that
 exceed the TRB cache
Thread-Topic: [PATCH v3 2/2] usb: dwc3: gadget: linearize SG requests that
 exceed the TRB cache
Thread-Index: AQHdfATeLCe4erI/k0+qB0snymgklLdNyu4A
Date: Sat, 5 Dec 2026 02:37:20 +0000
Message-ID: <axNzLg9xzeGbZGjY@vbox>
References: <20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com>
 <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261124111321.2731905-3-faisal.hassan@oss.qualcomm.com>
In-Reply-To: <20261124111321.2731905-3-faisal.hassan@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB5906:EE_
x-ms-office365-filtering-correlation-id: 11bee814-2561-4d33-148d-08df5278afe4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 fVYR0iJgstA/FLknfVrzmsSAlfoj6pKl/Es3snOcbar5vgQCwtvR08gakEaELtVhMy7Qp82e/YH7sS7cMD+aIv0pGc0rfVtjkj7k7yhvLsUW50V3wGpxXY+KCdWRfy80vJaithZYLHKh2FFddLRNHJ8WYItykVmYe5GH8UzAHhuBgFylijTzqTAcFIvvSRCAHhNGb4RlUW0o/AGldVdbG5owV2GyrCsC/4sAYkN29CE6Xqv15PE9HjvbXh0DPN3ywdba7wI7zPRytXOqns7ULhzlV+RdFCAdbTJkLV0HAy+Jq9zp09rnN5ptjNej2848x7D1MikUxrtJYYWM3Q7Kq514/paTrhd1jkUi6eQHJ4ZWtVm0Q9UpyIOnc0c0xiComnkKeGUGm2hJrLgtnfvyPYUbSST9nl9yCRPG67F5Kld71/OipCQHo0hiecZU0x7bLmkBLqSyl+OxSub4nv7g2/CduT4pOcmK/kWzeMMbUmJB88TxzEyYnZRSJju6GOll5QWzsnEA615aBSgdxknpx/fBxs7WQ4pdYjCK6rRzZNaPP5wUp0+b1INx2xjmXuYyH6qL1BEutgcQSEVRk4K6PDJ2zyRBiBe6bmKrXQvg/5dPRr1QbaVOQmA/5v3k8D/ZyponD49b52bZIreT/qhLWM3HzI4c5LAt6vv/3WdA+QSPpiKtE9h1MlhJcr+F2J+h47vKs9flN11FnrTzPfrKQaKeCeJlSVxTLSMH8TDvUbo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OU5BUkp0eDZUVmUxaGtGb0VkNXZIWmk2bWQzUlZHOGY0R0VGZDREOEIvNlNE?=
 =?utf-8?B?SDZNK1BJZlp6Y3NFeXBCRVp2UGU0VERKakt0L3FrUFdDelAxckxqcDRCKzlR?=
 =?utf-8?B?VW0vZEhjbEdIbTRmUHlTTzYzcHdCZERWa0VLdXpuMmRqcGxYZDJkUU1DYjYr?=
 =?utf-8?B?dHFJK2d0ZDA4enZ3K282cWk4LzNGSlMrYVpuVW5jK0E1MnBHVTFuc0xSa1ht?=
 =?utf-8?B?Y1czNTR5ZGp2THRmUjQrT25HWUxaT2JJQUUrRFJNN2N3dFlsbGlDMXdrQk43?=
 =?utf-8?B?ODVFTnJTbDIvUEVlcFN4Rnd0NzlIVUJ1OGt2OXNCYjk4cUIyRlVGRENxcVVh?=
 =?utf-8?B?OFVlN25MeGJnQnJOUEdmNTFOVHl2YUZybXJxaVo0NnZ2SnQyaTB5VG85UjVE?=
 =?utf-8?B?Qm1PNVZyTnY3QU1vcEF1aWdsZ0VZMWtQbWVQbUVrZ1huZjdTYVhwVjFaT0l3?=
 =?utf-8?B?cmdiOEZBVW5vcml5Y3NuaTJ3WTJ6djVwU1NDbERyZmZsOXlQVndBWUJCVXpl?=
 =?utf-8?B?UGlxdGxsbFlGMzQ0aUtQOXFSZUdkY0E0OW5sK2pldUthakNZcUlNK08yTlJv?=
 =?utf-8?B?ZnRFRzJrUFVWRDVkbjk0WnlobUlzcGlncFVjcmc2ejZFdFhRZjVXRndpcFNp?=
 =?utf-8?B?WitGR1JDR0plN1J4MDdyS09sN1VYcjZoVXE4S0hLT0hVeUwvQjFib2JaQ3lT?=
 =?utf-8?B?OTZHRC9WNlcrSmhzRVowV0RCL3ZDTktlQ091RVNaZ0JEY2dTellFRDZ3T09i?=
 =?utf-8?B?d01wVWxJSm5pbDQ4SG9CaUt6cE83empRTENKRjlNa0hUMUhXY1p5TXNUSVcw?=
 =?utf-8?B?VENRTVZuZWVtTzNtSHNtc0lhQmZ5cStyd2JEL3FRSUxISTQ4QlV6RHVLOGZ0?=
 =?utf-8?B?TkxJc0VIc1lXZXo2WHB0RElDQzdZUDY3TGVpUlNUV0k0cjZQYnlEZ2d6T2dC?=
 =?utf-8?B?enAvQWYxVk05Y0ZiTjIydWdpN2pJK0kvT3MxMzZTTUpOQk9WdVJRb2FvM1Vo?=
 =?utf-8?B?WTJXV3hqWURaSldkelNRY2dJYStvK3BOeE1BWlFjYUZyRzM3VFNTd0JWSkZ5?=
 =?utf-8?B?TG1xN1pPTG14SHphQUI1cGlSYTJsbU8yYTJoWmx5Y0FSaElJZ0RJcytOQ3lL?=
 =?utf-8?B?MEVDWEJSaGtsOG1DRjduL1drR3VyVmtSaFg3ZnFRK0RFU24vZnJWam9ZeHVj?=
 =?utf-8?B?Q2Y1clVNQ3BUaGhXTXM0ZmRpcG9xeXRyazlZOUQxL0d3ek5Wc0xuNU40RnN5?=
 =?utf-8?B?YUFZcVNMTTVpYXZFWVFhb200bUJlUWFVSGN1by9uSGRsS0E3Q25nTGRGVURw?=
 =?utf-8?B?clQ4YXRyM0U4SkY0QU9rVWl3L2duRHVtc0ZXcDQ0b0hORWlDRlQ5UjFXTVlE?=
 =?utf-8?B?OGd4MFdqNHFJMDJoSGh2bUh3NWF6LzlSY2xsbHVFVWZzRDErNFpFZkJjSTR4?=
 =?utf-8?B?Q1lxc1JKTXk2UFQrd0RjWjZQVm5MeEVKYUYxWGYvYjhNMXJnQ2FDUmdWYjhi?=
 =?utf-8?B?cURkcnV5OWUwUE1mVHQ3dnZFRktKekVOR21aOTZGVld3L3hGMmVjT1B6d3JZ?=
 =?utf-8?B?YVF4WW00U1VQZmhkS3B4RkFUcEVLWm5iM1ltdVJOUVNkTEorbUs5VnNsM2dX?=
 =?utf-8?B?TTRvdVJyL0RPa3ZOeXNFalBpaXVLVHIzNTk3QzBlcVpTTXVXY2lESEhqQmNz?=
 =?utf-8?B?TXBCZytGVVFDZ2tDN1h0K3BZcjFvWXFrZW1oTndYQWRJby9kcnprY0FWUElX?=
 =?utf-8?B?WTRGQkxpMWZWd2plZWk2b01wY0VBQnlmR3ZtWU16SktYN3ZKaW5lSDFMbSs0?=
 =?utf-8?B?ZkV3TUFGTmpZU0JjRGNiNkh0RXR0THBuK05BZHRobGpUeWVyODVVTFY0b0R6?=
 =?utf-8?B?N2p3UDdHRzFNUGh3L3F3YU50STBTWmc1VHVlUmlaMlBDeXcxbjBHeCtVdkp4?=
 =?utf-8?B?VDBySEZVWVZkRnJEOUVDaVFCQ1ZncFpSTmFzbU8ycVhTMkt5TzBTMU9JTTli?=
 =?utf-8?B?WFMxL3dMM1FxbGcxTTMwNy9UYWJDR0NNQytHelh0TDZ0dFB5KzFjL2VqZkxN?=
 =?utf-8?B?aXorMkpaZlJhUXF5ZUlJOGRMSlVyWk8wY09jNXYybjcvRC82cERzNHd3OWUz?=
 =?utf-8?B?NUNoNmoyWDhoZzlyZVZaMGFNS0tVSDg0a0Rjemp2QjRnai9OTXd4bjBQdmlu?=
 =?utf-8?B?enE0SXAvV0NkbFd2dThsbStIcGl0TUxadDZLVDlUSkhScml6RzhKdmZTUFJE?=
 =?utf-8?B?TmhrVGpZTTN1NXlDSkUxckM5YmE3eUY0OUhLTExCcysvM0N5aXVYS3U3czNO?=
 =?utf-8?B?N1YrM0ZnZ0lDY0tKaEFsaEpqbnNwQzlBN3ptRG53SkdhNS9zQlpiQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FB6BF501ADA0E544BAD86FD5075A3A3C@namprd12.prod.outlook.com>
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
	Jvh0h03FVoYbnhC0s9k1E1ZAL/jlEbmCzsDYN+OIBzPTaG37n6WpGp9GWOSynGj8Nv9DzgNl0fB0hUjoKIWF0J969cMQpOGX5NEmZtyvT+mf69BKuqdjXXANpldycDEf/ZrMXxuBspegwu/yWUl76V5Da/JHtddV9LBSOHW2fSZtrBDpNXvFMoAvlsiW+I9MLA3wf2n8QUkmA3WaDnvVi1LSqTo/dizKTqvmDHi8R7oqYBelDOqi/f/RDJfLzBibwGX3xurwM3cj3DqbecvsNfvmAAo22CIgxBTneWU4TnKgIAfKJMsFbRb1W6tIOQyjHcq8aO0iMmnuleHpkENshQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OcBqb1r9oHJyO1ujKJOFhhw84tEc3bjFCCFM7V4uWojA0Ns2guB/bA4IZ539jRn+JrUC3htEfCbgFxaYymwkVdHQ9yg/d9qZp9cyIDGcCqYzYQrU1oyU0nAHIqZzmu8k98LyLHg+P3WHjFvlnXgTloDw85G+PST3joRAqpDydbr0kKMobCCXDpB7PSeqkO4nhkRmGdVs8eghhjfRwkC9JHApp7DZi026hanr9pebiWl8mys94xYWPlYjq08qnLBKtcQ47Nl4IEcVTejt60kL4n3waslG1lPGZB2uhUliYs5cTqgdaHAWlligOshpo/xTaDyR+VJP+0ByFk6BGtyoz3Rzmsj3sT5MGGWoxTnVnyEAKobfK4/FZsQYyu4lt7dqb3cVQk2jusDS/055779JUxgRaKsQN7r2MkTQs6a0tMJ+Ue7nEag8ZPpOoPoaFRTpoiT/97fvob28XP2ytFMfG+8dvpqmH/tBRr3OCFKXVqyLsMjbXeLK/iqpF+D544Abs4NfVKUBMcLVIZSnZN/yE11LlreGzIINKGEbiAjzLsKPlV4tMWjaEXY2LB3YE1IqPMq1C9I2F035Y/OuwR5sGEGOT3drPXj8/em1PaIlC/n7keT3VgKFDtzDu8ARBZ5eAewix7d77nDC6B/xcwnHJA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11bee814-2561-4d33-148d-08df5278afe4
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 02:37:21.0226
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NxHcVyphEB4YJkV3McGysTi7dO+NDp30D6DbPaPwiWgfL4IdR6PeD61pxHhKvHCM7IjSx3mG9E7oRJhkfRaQ6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5906
X-Proofpoint-GUID: is59v2w5Q-Aa2okYHDjanpk-6XXJTjyV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfXw0SAlWfWMhy+
 nMS3pGYTuwrwZ0TH2OMkQt2iMu2iW3BxztSdFZDevIqKkH0JKs8QVncnnEN/0PY5RPL9LL7ClKW
 jKEi7eaSIz8jw91zneAVGdFWh4VKxep5qKM5B7kZqsOYnT1M5EkZoXe5lr7s3DzsT4AFEd4TwK3
 GXfhGEYEtjTSguOJr3in75eSDj4NtihUBsvbkscl8/qs/XZp/AuhxcLJEeP09eS8EePtkNwxlwy
 kES8E/4zBaJJBJOb00jih/+W3W5Rc/Xkx2yPL+h34OyxZl8zJWSlQtlz3Hl1E2mAxg0TnJIiI+I
 VtmY193cf3QtrDtE+DYX0d2436Be1zFvj/TMnwcRsIEat6ZRxF8sbBiI1whjNLErV416hg0Shkm
 IRqpDYvZuNAYvATMiiDb3De+wxguCdMnsnLhAo/cSfyaRFhM3jB98mnA6jaC7JvJ4a62vBAUO0t
 MvCU7Od8LZ+tlgUauQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfXzzbBNaIZHd/4
 DUE14Z31yy9rqIWJuvgi5g1jipbrqt1ytquhPE40+rr5l1KxyDF2XzOtvUdaZ6qbvk24q4Nf4Bj
 KobHjWwmO6uVADPFzwkeMvaWANLz3Ec=
X-Authority-Analysis: v=2.4 cv=aIBlOr9m c=1 sm=1 tr=0 ts=6b1378ec cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=SuGLlFtnuCv2lXVwCyMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: is59v2w5Q-Aa2okYHDjanpk-6XXJTjyV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 adultscore=0
 impostorscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 spamscore=0 bulkscore=0 priorityscore=1501 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050010

T24gVHVlLCBOb3YgMjQsIDIwMjYsIEZhaXNhbCBIYXNzYW4gd3JvdGU6DQo+IFRoZSBjb250cm9s
bGVyIHByZWZldGNoZXMgdGhlIFRSQnMgb2YgYSB0cmFuc2ZlciBpbnRvIGFuIGludGVybmFsIGNh
Y2hlDQo+IHRoYXQgaG9sZHMgRFdDX1VTQjNfQ0FDSEVfVFJCU19QRVJfVFJBTlNGRVIgZW50cmll
cy4gRGF0YWJvb2sgNC4yLjMuMw0KDQpXaGVuIHJlZmVyZW5jaW5nIGRhdGFib29rLCBwbGVhc2Ug
YWxzbyBtZW50aW9uIHNwZWNpZmljIElQIGFuZCB2ZXJzaW9uDQphcyB0aGUgc2VjdGlvbiBtYXkg
dmFyeSBiZXR3ZWVuIHZlcnNpb25zLg0KDQo+IHJlcXVpcmVzIHRoYXQgdGhlIG51bWJlciBvZiBj
aGFpbmVkIFRSQnMgbmVlZGVkIHRvIGNvbnN0cnVjdCBhIHNpbmdsZQ0KPiBwYWNrZXQgbmV2ZXIg
ZXhjZWVkcyAoRFdDX1VTQjNfQ0FDSEVfVFJCU19QRVJfVFJBTlNGRVIgLSAxKSwgd2hlcmUgdGhl
DQo+IC0xIGFjY291bnRzIGZvciB0aGUgb25lIExpbmsgVFJCIHRoYXQgbWF5IGJlIHBhcnQgb2Yg
dGhlIGNoYWluIHdoZW4gYQ0KPiB0cmFuc2ZlciB3cmFwcyB0aGUgVFJCIHJpbmcuIFRoZSBjYWNo
ZSBuZXZlciBob2xkcyBtb3JlIHRoYW4gMTUgVFJCcw0KPiBob3dldmVyIHRoZSBjb3JlIHdhcyBj
b25maWd1cmVkLCBzbyB0aGUgdXNhYmxlIGJ1ZGdldCBpcw0KPiBtaW4oR0hXUEFSQU1TNFs1OjBd
IC0gMSwgMTUpIGRhdGEgVFJCcyBwZXIgcGFja2V0Lg0KPiANCj4gRWFjaCBzY2F0dGVyLWdhdGhl
ciBlbnRyeSBvZiBhIHJlcXVlc3QgaXMgcXVldWVkIGFzIG9uZSBUUkIsIHNvIGEgZ2FkZ2V0DQo+
IGZ1bmN0aW9uIGRyaXZlciB0aGF0IGhhbmRzIGRvd24gYW4gSU4gcmVxdWVzdCB3aG9zZSBlbnRy
aWVzIGFyZSBzbWFsbGVyDQo+IHRoYW4gTWF4UGFja2V0U2l6ZSBjYW4gZXhjZWVkIHRoYXQgYnVk
Z2V0IHdpdGggbm8gd2F5IG9mIGtub3dpbmcgaXQuIE9uDQo+IGEgU3VwZXJTcGVlZCBidWxrIElO
IGVuZHBvaW50LCBhIDEwMjQtYnl0ZSByZXF1ZXN0IHNjYXR0ZXJlZCBhY3Jvc3MgMTYNCj4gcGFn
ZXMgb2YgNjQgYnl0ZXMgbmVlZHMgMTYgY2hhaW5lZCBUUkJzIGZvciBpdHMgc2luZ2xlIHBhY2tl
dCwgb25lIG1vcmUNCj4gdGhhbiB0aGUgY29udHJvbGxlciBjYW4gY2FjaGU6IHRoZSBjb250cm9s
bGVyIG5ldmVyIGFzc2VtYmxlcyB0aGUNCj4gcGFja2V0LCB0aGUgZW5kcG9pbnQga2VlcHMgcmVz
cG9uZGluZyBOUkRZIGFuZCB0aGUgcmVxdWVzdCBuZXZlcg0KPiBjb21wbGV0ZXMuIFRoZSBzYW1l
IHJlcXVlc3QgcnVucyBmaW5lIGF0IEhpZ2gtU3BlZWQsIHdoZXJlIHRoZSA1MTItYnl0ZQ0KPiBN
YXhQYWNrZXRTaXplIHNwbGl0cyBpdCBpbnRvIHR3byBwYWNrZXRzIG9mIDggVFJCcyBlYWNoLg0K
PiANCj4gV2FsayB0aGUgc2NhdHRlci1nYXRoZXIgbGlzdCBvZiBJTiByZXF1ZXN0cyB3aGVuIHRo
ZXkgYXJlIHF1ZXVlZCwNCj4gY291bnRpbmcgdGhlIFRSQnMgZWFjaCBwYWNrZXQgd291bGQgYmUg
YnVpbHQgZnJvbSwgYW5kIGNvcHkgdGhlIHJlcXVlc3QNCj4gaW50byBhIHNpbmdsZSBjb250aWd1
b3VzIGJ1ZmZlciB3aGVuIGEgcGFja2V0IHdvdWxkIGV4Y2VlZCB0aGUgYnVkZ2V0Lg0KPiBEb2lu
ZyBpdCBhdCBxdWV1ZSB0aW1lIGxldHMgYSBmYWlsZWQgYWxsb2NhdGlvbiBvciBhIHNjYXR0ZXIt
Z2F0aGVyIGxpc3QNCj4gc2hvcnRlciB0aGFuIHRoZSByZXF1ZXN0IGxlbmd0aCBiZSByZXR1cm5l
ZCB0byB0aGUgZnVuY3Rpb24gZHJpdmVyIGZyb20NCj4gdXNiX2VwX3F1ZXVlKCksIGluc3RlYWQg
b2YgbGVhdmluZyBhIHJlcXVlc3Qgb24gdGhlIHBlbmRpbmcgbGlzdCB0aGF0IGNhbg0KPiBuZXZl
ciBiZSBzdGFydGVkLiBUaGUgb3JpZ2luYWwgdXNiX3JlcXVlc3QgZmllbGRzIGFyZSByZXN0b3Jl
ZCBvbg0KPiBjb21wbGV0aW9uLCBzbyBmdW5jdGlvbiBkcml2ZXJzIHN0YXkgaW5kZXBlbmRlbnQg
b2YgdGhlIGNvbnRyb2xsZXINCj4gbGltaXRhdGlvbi4NCj4gDQo+IFRoZSBob3N0IHNpZGUgYWxy
ZWFkeSBhcHBsaWVzIHRoZSBlcXVpdmFsZW50IHdvcmthcm91bmQgdW5jb25kaXRpb25hbGx5DQo+
IGZvciBldmVyeSBkd2MzIGluc3RhbmNlIHRocm91Z2ggWEhDSV9TR19UUkJfQ0FDSEVfU0laRV9R
VUlSSy4gQSByZXF1ZXN0DQo+IHRoYXQgdHJpcHMgdGhpcyBjaGVjayBjYW5ub3QgYmUgdHJhbnNm
ZXJyZWQgYXQgYWxsLCBzbyBhcHBseWluZyB0aGUNCj4gd29ya2Fyb3VuZCB1bmNvbmRpdGlvbmFs
bHkgY2FuIG9ubHkgdHVybiBhIHN0YWxsZWQgZW5kcG9pbnQgaW50byBvbmUNCj4gZXh0cmEgY29w
eS4gVGhhdCBjb3B5IGlzIGEgR0ZQX0FUT01JQyBhbGxvY2F0aW9uIG9mIHRoZSByZXF1ZXN0IGxl
bmd0aCwNCj4gd2hpY2ggcmVhY2hlcyBvcmRlci00IGZvciBhIDY0IEtpQiByZXF1ZXN0LCBidXQg
aXQgaXMgb25seSByZWFjaGVkIGJ5DQo+IHJlcXVlc3RzIHRoYXQgd291bGQgb3RoZXJ3aXNlIG5l
dmVyIGNvbXBsZXRlLg0KPiANCj4gRml4ZXM6IGVlYjcyMGZiMjFkNiAoInVzYjogZHdjMzogZ2Fk
Z2V0OiBhZGQgc3VwcG9ydCBmb3IgU0cgbGlzdHMiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBGYWlzYWwgSGFzc2FuIDxmYWlzYWwuaGFzc2FuQG9zcy5x
dWFsY29tbS5jb20+DQo+IC0tLQ0KDQoNCjxzbmlwPg0KDQo+ICANCj4gIC8qKg0KPiAgICogc3Ry
dWN0IGR3YzNfZXAgLSBkZXZpY2Ugc2lkZSBlbmRwb2ludCByZXByZXNlbnRhdGlvbg0KPiBAQCAt
OTU5LDggKzk2MSwxNSBAQCBzdHJ1Y3QgZHdjM19od3BhcmFtcyB7DQo+ICAgKiBAdHJiOiBwb2lu
dGVyIHRvIHN0cnVjdCBkd2MzX3RyYg0KPiAgICogQHRyYl9kbWE6IERNQSBhZGRyZXNzIG9mIEB0
cmINCj4gICAqIEBudW1fdHJiczogbnVtYmVyIG9mIFRSQnMgdXNlZCBieSB0aGlzIHJlcXVlc3QN
Cj4gKyAqIEBzZ190cmJfY2FjaGVfYnVmOiB0ZW1wb3JhcnkgbGluZWFyIGJ1ZmZlciB0aGUgc2Nh
dHRlci1nYXRoZXIgbGlzdCBpcw0KPiArICoJCQljb3BpZWQgaW50byB3aGVuIGl0IGV4Y2VlZHMg
dGhlIFRSQiBjYWNoZSBidWRnZXQNCj4gKyAqIEBzZ190cmJfY2FjaGVfc2c6IHNjYXR0ZXItZ2F0
aGVyIGxpc3QgcmVwbGFjZWQgYnkgQHNnX3RyYl9jYWNoZV9idWYNCj4gKyAqIEBzZ190cmJfY2Fj
aGVfbnVtX3NnczogbnVtYmVyIG9mIGVudHJpZXMgaW4gQHNnX3RyYl9jYWNoZV9zZw0KPiArICog
QHNnX3RyYl9jYWNoZV9vcmlnX2J1ZjogcmVxdWVzdCBidWZmZXIgcmVwbGFjZWQgYnkgQHNnX3Ry
Yl9jYWNoZV9idWYNCj4gICAqIEBkaXJlY3Rpb246IElOIG9yIE9VVCBkaXJlY3Rpb24gZmxhZw0K
PiAgICogQG1hcHBlZDogdHJ1ZSB3aGVuIHJlcXVlc3QgaGFzIGJlZW4gZG1hLW1hcHBlZA0KPiAr
ICogQHNnX3RyYl9jYWNoZV9ib3VuY2VkOiB0cnVlIHdoaWxlIHRoaXMgcmVxdWVzdCBpcyBxdWV1
ZWQgdGhyb3VnaA0KPiArICoJCQlAc2dfdHJiX2NhY2hlX2J1ZiBpbnN0ZWFkIG9mIGl0cyBzY2F0
dGVyLWdhdGhlciBsaXN0DQo+ICAgKi8NCj4gIHN0cnVjdCBkd2MzX3JlcXVlc3Qgew0KPiAgCXN0
cnVjdCB1c2JfcmVxdWVzdAlyZXF1ZXN0Ow0KPiBAQCAtOTg2LDggKzk5NSwxNCBAQCBzdHJ1Y3Qg
ZHdjM19yZXF1ZXN0IHsNCj4gIA0KPiAgCXVuc2lnbmVkIGludAkJbnVtX3RyYnM7DQo+ICANCj4g
Kwl2b2lkCQkJKnNnX3RyYl9jYWNoZV9idWY7DQo+ICsJc3RydWN0IHNjYXR0ZXJsaXN0CSpzZ190
cmJfY2FjaGVfc2c7DQo+ICsJdW5zaWduZWQgaW50CQlzZ190cmJfY2FjaGVfbnVtX3NnczsNCj4g
Kwl2b2lkCQkJKnNnX3RyYl9jYWNoZV9vcmlnX2J1ZjsNCj4gKw0KPiAgCXVuc2lnbmVkIGludAkJ
ZGlyZWN0aW9uOjE7DQo+ICAJdW5zaWduZWQgaW50CQltYXBwZWQ6MTsNCj4gKwl1bnNpZ25lZCBp
bnQJCXNnX3RyYl9jYWNoZV9ib3VuY2VkOjE7DQoNCkNhbiB3ZSBkcm9wIHNnX3RyYl9jYWNoZV9i
dWYgYW5kIHNnX3RyYl9jYWNoZV9ib3VuY2VkPyBXaGlsZSBib3VuY2VkLA0KcmVxLT5yZXF1ZXN0
LmJ1ZiBpcyB0aGUgYm91bmNlIGJ1ZmZlciwgYW5kIHNnX3RyYl9jYWNoZV9zZyBpcyBvbmx5IHNl
dA0KZm9yIGEgbGluZWFyaXplZCByZXF1ZXN0LiBGb3IgZXhhbXBsZSwgd2UgY2FuIGRvIHNvbWV0
aGluZyBsaWtlIHRoaXMgaW4NCmR3YzNfZ2FkZ2V0X3Jlc3RvcmVfc2dfdHJiX2NhY2hlX2J1Zigp
Og0KDQoJaWYgKCFyZXEtPnNnX3RyYl9jYWNoZV9zZykNCgkJcmV0dXJuOw0KDQoJa2ZyZWUocmVx
LT5yZXF1ZXN0LmJ1Zik7DQoJcmVxLT5yZXF1ZXN0LmJ1ZiA9IHJlcS0+c2dfdHJiX2NhY2hlX29y
aWdfYnVmOw0KCXJlcS0+cmVxdWVzdC5zZyA9IHJlcS0+c2dfdHJiX2NhY2hlX3NnOw0KCXJlcS0+
cmVxdWVzdC5udW1fc2dzID0gcmVxLT5zZ190cmJfY2FjaGVfbnVtX3NnczsNCglyZXEtPnNnX3Ry
Yl9jYWNoZV9zZyA9IE5VTEw7DQoNCj4gIH07DQo+ICANCj4gIC8qDQoNCjxzbmlwPg0KDQo+ICAN
Cj4gKy8qDQo+ICsgKiBFYWNoIHNjYXR0ZXItZ2F0aGVyIGVudHJ5IGlzIHF1ZXVlZCBhcyBvbmUg
VFJCLCBzbyBhbiBJTiByZXF1ZXN0IGJhY2tlZCBieQ0KPiArICogZW50cmllcyBzbWFsbGVyIHRo
YW4gTWF4UGFja2V0U2l6ZSBjYW4gbmVlZCBtb3JlIGNoYWluZWQgVFJCcyB0byBjb25zdHJ1Y3Qg
YQ0KPiArICogc2luZ2xlIHBhY2tldCB0aGFuIHRoZSBjb250cm9sbGVyIGlzIGFibGUgdG8gY2Fj
aGUuIERhdGFib29rIDQuMi4zLjMgbGltaXRzDQoNClNhbWUgaGVyZS4gUGxlYXNlIGFsc28gbWVu
dGlvbiBzcGVjaWZpYyBJUCBhbmQgdmVyc2lvbi4NCg0KPiArICogdGhlIGNoYWluZWQgVFJCcyBh
IHNpbmdsZSBwYWNrZXQgbWF5IGJlIGJ1aWx0IGZyb20gdG8NCj4gKyAqIChEV0NfVVNCM19DQUNI
RV9UUkJTX1BFUl9UUkFOU0ZFUiAtIDEpLCB3aGVyZSB0aGUgLTEgYWNjb3VudHMgZm9yIHRoZSBz
aW5nbGUNCj4gKyAqIExpbmsgVFJCIHRoZSBjb250cm9sbGVyIHdhbGtzIGFzIHBhcnQgb2YgdGhl
IGNoYWluIHdoZW4gYSB0cmFuc2ZlciB3cmFwcyB0aGUNCj4gKyAqIFRSQiByaW5nLiBUaGUgY2Fj
aGUgaXRzZWxmIG5ldmVyIGhvbGRzIG1vcmUgdGhhbiBEV0MzX1RSQl9DQUNIRV9NQVggVFJCcywg
c28NCj4gKyAqIGNsYW1wIHRoZSBsaW1pdCBmb3IgY29yZXMgYnVpbHQgd2l0aCBhIGxhcmdlciBw
YXJhbWV0ZXIuDQo+ICsgKg0KPiArICogV2FsayB0aGUgc2NhdHRlci1nYXRoZXIgbGlzdCBjb3Vu
dGluZyB0aGUgVFJCcyBlYWNoIHBhY2tldCB3b3VsZCBiZSBidWlsdA0KPiArICogZnJvbSwgYW5k
IHJlcG9ydCB0aGUgcmVxdWVzdHMgdGhhdCBleGNlZWQgdGhhdCBidWRnZXQuDQo+ICsgKi8NCj4g
K3N0YXRpYyBib29sIGR3YzNfZ2FkZ2V0X3NnX3RyYl9jYWNoZV9saW1pdChzdHJ1Y3QgZHdjM19l
cCAqZGVwLA0KPiArCQlzdHJ1Y3QgZHdjM19yZXF1ZXN0ICpyZXEpDQoNCkNhbiB3ZSByZW5hbWUg
dGhpcyB0byBzb21ldGhpbmcgbGlrZSBkd2MzX2dhZGdldF9zZ19leGNlZWRzX3RyYl9jYWNoZSgp
DQpzaW5jZSBpdCByZXR1cm5zIGEgYm9vbD8NCg0KVGhlIHJlc3QgbG9va3MgZmluZSB0byBtZS4N
Cg0KVGhhbmtzLA0KVGhpbmg=
