Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796430012;
	b=F4aoTUADb0AiMlnFEZm4cNi/uIaCQEsTZJn1jLrc6AL1Br3cGwvWrlPZ7JWhpgVtbqo0
	 xacLjs/RCmyu/Oylu5w5AzEFb2IRf3r/Pnp7NAjH/j784fUZ6fYIw2PRWv153EkJKW0dI
	 jP1WWK3hIrIyf/NtPltb50NnXT0RuNui9Jz27L3v9UKc+qSRsBIrnZ6xmpnM6welULe+c
	 9VaemX9pgf+6TXS+Ut1JxOKqWJTqEEmblPBscm/GO8Uv1QK7l2LCBK6TVm4YOVOz+UBR2
	 LdJCWoIojz/NAOI6PH7Q7WZ/MoO8U4QG1DEjk6+3NazIthPear2ttXWMAenHFMATyqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430012;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ayRTdTDzOEMb13WjB55SHw3EAevZn7LFRlPQ8tRK+hU=;
	b=aGr1THH5NMUZFdBvUEzoZpSZH512pjTUEYgds0z6gz9uEkpnYEnrtHA8AQKlHrze6mv5
	 8lWm0LsmS2dJPF6HvE0OdVMsZbrYPXDD0QHKPpDgdpHYeP4vByEGEV6Ulb0Ts5w2H6GVN
	 59r34tWzmNVbR7IzylqbcYRvCirvskX6uIjuzt9+xH/4BaTMnQguTUBdi8plMXqztzoHZ
	 vx3uU32D/zLEEuV4kcue1FYPcgJbLWTVXm9hTewDKCpK+qj9cFZfI/OzxoOABXE/jtIxK
	 pAGveKNVYMTtft+bpymZ648ha/kRLRpXUmOPElD219vMLuuo2nEvnPzUb41/9gbHbRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IqIKWvZm;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=S7QLnk5d;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=GI6G1hLg;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893D8606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 00:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=IqIKWvZm;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=S7QLnk5d;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=GI6G1hLg
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LdYZ13820205;
	Fri, 4 Dec 2026 16:20:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=ayRTdTDzOEMb13WjB55SHw3EAevZn7LFRlPQ8tRK+hU=; b=
	IqIKWvZmFisEZ9xOAiPSvutaPgIta4K5PFSPrEOtlxWB7HDA4ayKNqqoe0LgInbN
	pxzU0Jcn1AgNlH03oEojUNPg48lXXah5xF+0Aen7+wxW8jzJDiLHBcVd30gYfrQq
	04vXYTeEqzfY9icljFopq2hNH7AQvDMAYfxgBInKxgoTpAxlA1Repd1zwIBt/VsI
	t8mH3Gvau7vCCX0CBZPImBuetFrzGjMC578PRRlG2lkp+FKfC9JVlOrucSnT3LyU
	yOP0LqZOkl98O+fgqKXgFamwyXc/PwLtxfrhriShS7Jr+tnqx2ZUA173mrpvJIdS
	7mqa3MrAyLOCM83AY6hADw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vg1chw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 16:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796430002; bh=ayRTdTDzOEMb13WjB55SHw3EAevZn7LFRlPQ8tRK+hU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=S7QLnk5dfzgGNu0uDndNJQW7e47r1b0VUCC8U+ETnttzkXsSbrpRjdfgobeQHPjlr
	 vWust0Dky6whsAo10T8ODnK9H2ZbfnTzLbC5QZ2VI6EwlxJPsxs7KL2mLSpeTS64iu
	 p7ReSLkTNZpD6yWLNfgJTmM99LFU5RsUVz5tV/5SF4/HaQY5IavEH8CeCav9SYR87b
	 TCDvzFgb2AA654xc9nKm7RWvAhLVwX38sb9kg5a5buMsORjuEDomrOwU7H72iTN40O
	 Tuq3WKScL2jmpXseLEjtVNLTpdZBKXGElCKBkLAPQPMlC1YLYjozpIKP4hYsE2zfdI
	 BM3wMHpoeB6cQ==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id A2816401A0;
	Sat,  5 Dec 2026 00:20:01 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 444EEA06DB;
	Sat,  5 Dec 2026 00:20:01 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=GI6G1hLg;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00306.outbound.protection.outlook.com [40.93.13.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 7811F40137;
	Sat,  5 Dec 2026 00:20:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xlq2q7ehJntRT7K4vkRZnlCSznwGWxDbesKmHT0dcLF5HnBV8jChUD3mICSxoDHWmLQ3wEa8oZtjBxxPCXCQoYMu3vKdQaMMAzD/F80PXy4mR4ib/cCcknD1VhWqO5UgknqR4J1qhs8N0qt99f5pdnSlPOziMN6tU5FhIbnHdnPIo7BkcvIIc6tb518qghJL7xX6hNrjssGaCNjmHxw3tSNMhum9m0/3MOunygqSP3AY2oaN4Mj2FckdziuYaGUeZmtvBIOzfb12GTjqOTGDBI+SzEQvHNSATt2/GxBTaW2F3B1Ywt9Ic25DsmwFaj8xu1UQBob11+AOQ4+ZKZD/iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ayRTdTDzOEMb13WjB55SHw3EAevZn7LFRlPQ8tRK+hU=;
 b=TVQDEWulXm1hKCrjUTns6eA6wVvJvxMKW3ZAInVB76pFxAAjzns45ha/e9FddO7xZoudwVu33PrPvvh82zayJMYdfKs0+EDgjucoy/j21q7v0fC6C7O3G6isEjBrFPnzLyVnPhJGVcLhIWi2HwBsxQiWDeioNsZs/Q3KIPpSPaJ8aAf4mV+8j1YUPXOaDUR30GmEMwft2wtgc6qJMehMmBCJvKm9+IfvztAXuyK01HgDz/6zZJKmpwpBJ1IFFB/craszwKYhB+fV2lsOe+O5Vz4F/K1r5sdF9SAKlR524BdgKc0/wx1egRzLkOViKlE2i8ROizCHsoMFJpZS+sP6ZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ayRTdTDzOEMb13WjB55SHw3EAevZn7LFRlPQ8tRK+hU=;
 b=GI6G1hLg0kcKWPPJJmJT0IDjMD2s3NZ+e3NCaUWQTL9haIEES8NKbX6ZzfxgbJ117gBNsuTtMD+esh3oulAfaPVy+euSLISzbStjrcNX0iF3nrTnJh+oekt+ynBedFiJeNC4QdMOGK3ZyhGO1l9ApAEK4GBEphJnQMmTLWEktrw=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM6PR12MB4059.namprd12.prod.outlook.com (2603:10b6:5:215::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 00:19:54 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:19:54 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Konrad Dybcio <konradybcio@kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiazi Liu <jiazi.liu1984@gmail.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Felipe Balbi <balbi@kernel.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/4] usb: dwc3: gadget: clear softconnect on stop and
 failed pullup
Thread-Topic: [PATCH v2 2/4] usb: dwc3: gadget: clear softconnect on stop and
 failed pullup
Thread-Index: AQHdfaZTn8xOqf1FcUO6tbaepUqwuLdNoT+A
Date: Sat, 5 Dec 2026 00:19:53 +0000
Message-ID: <axNDXh9V8uw4doEM@vbox>
References:
 <20261126-topic-usb_dwc3_fixups-v2-0-c0cc2b75c518@oss.qualcomm.com>
 <20261126-topic-usb_dwc3_fixups-v2-2-c0cc2b75c518@oss.qualcomm.com>
In-Reply-To:
 <20261126-topic-usb_dwc3_fixups-v2-2-c0cc2b75c518@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM6PR12MB4059:EE_
x-ms-office365-filtering-correlation-id: 9af751a6-2b2a-496c-23f7-08df52657c45
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261009223027099003|261009220027099003|261009221727099003|261009221227099003|10067099003|261009223327099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006|38070700021;
x-microsoft-antispam-message-info:
 CqixT+666sk8SG8009H5b1L/ePn75WgX0PzSEj7924rmTrT7S+tjIqvrWgMvnZ+PzFgs+iHNjwHstSTLWadNCoK/dHXZirVamehu0gD6eTbbmXkPP+hJUMC8hbie6cqsf3WafI1mfawp13vtWShD7s3uBi9jLvRQVd535zfKCsDEDOeSWeWtA6Cbsvl/bVmnCMqreZr9YYDoRndmvrJfXqnnUXcuCN2G7hjjMt0ZuPxH6ib3/keQGznoEKjQ7O16PLOLyeirK5CXlQOd0Wlpz/UCYdRmOB8fi0449R6A1IHDZRVvOtCgTY3GwwTifRvHnlz7zlXziZ2luw4yuhf9qky/blpDiKp28wHySoKkP93NkITCVvyRIHvPmYljlOsJ6MMmK/Ct6JI8hil1Bh3/3mHuU4VvemLppycn3xQDOj0+956YPaw/XCeOk6lXtEpzp/kC6yzlHH233+Uf85qV5DXS2KIybTDKQL3fvzb8ejcLaSiLVM6C2lnCEPHbdg5C7cSqUUbQPWEKBJ15vFCp8DqMxWNgnD11PktiNzIp1Uj65ffsg6xDvEeigrjvzaffAM6vv/X6iR2cZL+7/ULnekbN2QuLY8zg/05ORJ9Ncrer0RYxjGqsEpNzTmyayQ+ahF/mE3TtZtcgRw0a7Y7Q3bDdhUb87wzfTlX3gMPWcntF1YJNxvW9E8OkzikyrWQPheCIq4+khkTD0zvbQSxScCxIEKLhOyDcr363WlbccHY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009221227099003)(10067099003)(261009223327099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cEZjeTNubDU5a3ltSWpXSnJqb2ZMeHE1VE1nZTlNSzgvSnRIdDdkSDlFQzFM?=
 =?utf-8?B?VmFrWjFJMUg4Q3o3T3hhMDQzeHhML0hndjRSMGFLa3lCbHp6R21ycDFhdGhi?=
 =?utf-8?B?Sjk1UnozbW54L2pVY2RLL2ZCZ1A4WHNvV3hQazc4V1FqTGhyV1lONFV6cy95?=
 =?utf-8?B?bFcyc3o3S0djVHBLOW5zTEJiSVBGNENIMkdaaDl3UE40cDhIbXpocXcrZENX?=
 =?utf-8?B?a01qZjlBSEVKZkxJekVWSklDcTVtVGRELzFoYlIzYWlJWkJoUHNhMUdQVC9T?=
 =?utf-8?B?ajNmcytXeHBMRDBFU3VTeVdsVi9FWi9sdVdKMmoxMkxncmNmdnJxM2JOZ2FZ?=
 =?utf-8?B?aE1OTmFuRGxJaWFQMUNmZDVnYVFJYTd5ZG9NZ2NqOVo5TDYwcHFqSXdTekZR?=
 =?utf-8?B?dElCZThHTmNhMlRRTUhLd044bmRRejFmbWZWaGxYem5uci9YSWxjZGFOd2c1?=
 =?utf-8?B?QXVReFJNUmVQbUdUdTR4N0tHWmNQZEIvRmRBcEZiRFJEVnJOZzdlSjJ6dkd3?=
 =?utf-8?B?bUdwNGRIeG5xT0kvaTBFWkxBbzk5bmw5WEJ5b0h1U0FJcS9ONTd1SDVieE9I?=
 =?utf-8?B?NUZrRFh2SWdpYlhRd1JRMldOVmdRS09qR2RzNFlacUQzaXV1LzRkTlVKSUFC?=
 =?utf-8?B?T1VSUHhDSTNTbkJDQ2p3OGt0cWtsWUFpRklVejdsamZFMHdGUlRSMkhVMExk?=
 =?utf-8?B?anRXYjF0b3JVZ01YMzRBK2daclJ6cGdnaExKRW1URXRqTEtVYU1ob0l3S21z?=
 =?utf-8?B?NHhnYXZKNzF5a1hwVUtZbnBpakpmNGZ3eWIzTCtVZzRDYUlOekFMaUVYb0x5?=
 =?utf-8?B?RWMzU3ZNcjdvQnIwd1JtdERiRElleDk4NGs3M2R1TDlCS1NnRktXSXRNalN0?=
 =?utf-8?B?dDVROTBPTXJWR3VuaWV4UG9QdmthVG9LTHMyQnhmOVN4TGpCMGI5OFdDSmVT?=
 =?utf-8?B?MExnNHZFdEkrQnROalBPTk5CdU9aLzZoNnFDMm1ydHZ4Zm9iTWtNZm9DK3JU?=
 =?utf-8?B?bm9tVXNyS3F2RDJQUnF4MThqdDh3RERhMXcwRlNQWTV5NzdKd0VacXR2R0J5?=
 =?utf-8?B?dWxoS2FFbGlFRkF3R01lOXJ0dGF0Ti9VTXUzREg3ZWR6aHBadkFnd0M1SXdI?=
 =?utf-8?B?SzBBR2JtTG5vdUgvczhzK2d5TVdrajA0K1o1ZERaZjdEaExEVVovZTdFR3Qx?=
 =?utf-8?B?ME1hNWlBbEI0ZEdpK2JHWG5CMXo5Z09EV0xnOEpsaFY4MkIzOG9hZ2NGTFYx?=
 =?utf-8?B?VEZnS3cwOFQrVUhzb2dkajMvWHpLL0VsSXpPZVRmRk5SVmZETHk0aWN1YXRy?=
 =?utf-8?B?ZmljS00xaldxc2dvMkl6Sjg2blpybzkvNFVwUHJmWkFTUitmOVhFR3dPU3Bl?=
 =?utf-8?B?OVJ4empUckJqY2FIZVdQZnJ6bk9jM1pTNWRYOTMyb2ZuditoanVpTnhoVTRJ?=
 =?utf-8?B?WW1zVWZxQVBMS2liTkplTlFJOWdNOWVxRlJkWU1UOGVCZHN4dmNVS29GM3Vi?=
 =?utf-8?B?ZUZFcDZRRW5NSy9SNnJGQmlGZkxCSHkwNFBWbW4wSVZod2QzWnJDdEZVWmM1?=
 =?utf-8?B?MmxqRnZZMjdYbDErY1FvMEJlZDBMLzdsOVRVdUFDbGZ1VmErcC9oWG1YT2o0?=
 =?utf-8?B?aE5lUnJxdkZ2dnUwcWZKZ1pvWUYwU0VVQjgwbW5Ecm5qeWdHSnJ2Y21KWkR1?=
 =?utf-8?B?S2NucjNnaGhURE5IQjBDb2FEK01TMVZzUnl2ZFpnSCtjUUJmS0FEU2J1bWhW?=
 =?utf-8?B?YWt6enZqbjBpeHd1VStUd1VrbmhaODdwYnE4WGppR1FVQ3owSm1JRGFJVXFw?=
 =?utf-8?B?WHh1YXppUyt5UTNYY3Vua1YrTkNDUitwYlV1RUhPcjFFVm53TTUyZ2Z3NTBj?=
 =?utf-8?B?UXAzL0JKV2xOQjBWWGk0Rml6QUZRMElsVCtxTHNYSVlNczVwdDNHU1FxZlhu?=
 =?utf-8?B?QUZtOS9ua2R0V1RodURPU1lSZUF6bStDMlZRWlNIanNBcjZkcVJlcFJzYjdR?=
 =?utf-8?B?MUgwZ2xUeUpiclV4YlpZeFFQeENqZXo3bHAwSTVuenJmc1hWS3RiN1VhcVl0?=
 =?utf-8?B?M1VwRmVZbzUxWVdKUmZLMVkzY3pQQm5JR1JaMVNDS1FLZ25ZYWpPSk14VExk?=
 =?utf-8?B?ODU1WTE4Rm9ZZmJEWThuSzVTd2t0VGdSdHUrVjRLZGdTRWxBWEpiVjVpczBq?=
 =?utf-8?B?b1VSZ3ZkaWNGMGpnQzl4NE5SZ0RqQnBRY2VZZjdpR1VhSG8rR0QrQWFaa3BH?=
 =?utf-8?B?VDBGR00wNlJWSlBwSWdlaTAwd3BkdnVVNkFuM0VTTE11elAzdGdSQ0VEYThS?=
 =?utf-8?B?aHRqVUh1VUZ3YjlaTFJBYkN2VkkveTUwYVFsTEVqVk1SaTIyOHY1dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <06109DED1D3B424896EB1EA8AF597DC9@namprd12.prod.outlook.com>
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
	lzRcCOEvyhKbKIxzTvLFKq6l21snoCyl6RrPjIO+NYTjyWbS5v+fcT2RZEADTYrkENBoQJIzXbiI7VrCGQR8c6lOYbZTwZSVFpuGwBasrl6+GbAC81E2ctxu2sUw6+ooujDt5ceUIVJGHqzVJmETIwTvYLsKiJLsEH7JlNaZfwiDzdwTVne6WYsRUSIkJ1qd2aaNRwzNnJI3EoiK9Xwcn72J/bP80XTafiKYO7AIjs+5cbI2lhBrA1QY2XKTjgxWxvtyiU0CRRpmQJUu+MdhyyBXDDLASQLILsp6T5sQUFlhHdZ9idlPedLuwXjYnuTobFED+USnkELjYsT4QbpD5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HGN4B56uHxmeeHgUhi+ouDmxM+9YSfEzGPJn8lnOFpMQjHPKOO7AJvn7cfLvGs0tZXZRx1Es7yr7fxx+7Jhx89lrwzBLQa7sONhbSr8eIKHVbDWdexTVwsl1kMH4woXTE6eEqPdkU9z5kvW2pP2ZWhTFm/mPnswmV+nQOHVpYZ4HC1/S4osW43lr5zs/3KT3mlZUEdU62LTuyrO5QH7NvC7vWY6kDVzh7qG4uPRfLik0Ic4OAxK2lI99lExo/Sgj4KgjufLC4Cyl2RSSvBn7e+wt+bg4QWiSn75EE6UtAjEI55BLs13p3v/8tVbrtDmVMGpTxcbDSfgQheu2ivPc+UJj3oEzOr6/TMLyRkX15Q5Erp3FVXvD1ockixbw2N3J9ZB6mtA45RwHmijfBiqEGGVhC9q0DvZvP/jekpe4H9hnwg6CLR6CKAdTNWRkgLLNy8y83gYBfBf27Ri8h/DTOHXoVnuQxCsDNA79oCr09bACiImuD+sMl6yWYwlcvLTMC0/uamnznPrwCC5eRYyOE95Gsdz8X/QGu33P4xYXypg/kg21KQoqwea/n1VLte/HShC9BglGUe5FLbvMu8Ry2xa9piMgWq1EDzabA9D10l4mYFst04bnnYjytc+knbcZ7OEaZOWiZoGxEFtAl0sO3A==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9af751a6-2b2a-496c-23f7-08df52657c45
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 00:19:53.9463
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HEVr0kgMkr3+qkfrd0kYl5HkiRNPdNirkWYypivDvC7/e1eB7Lrct+yhsTpUtdVA6vkiHogEQ1uO/8/xDjez1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4059
X-Authority-Analysis: v=2.4 cv=KaRHIgYD c=1 sm=1 tr=0 ts=6b1358b3 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=EUspDBNiAAAA:8 a=gfiLnuOHIZRYJc2-z9wA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfXzKhMDCRNCyht
 Vbm6tRPeSslSUz2TzD3148raQpiJ7qpD8/Q+o4mgcikKtWKbPm4A1U/D3xktFCn/rm5Hq+YxbRu
 DxmRGQKXFfPfn6gkyuHXbQtsC8/dwMI83rZ3WAOyc9BOJuHRk6QdY8qbTf3OOtvHQdeShkXXv1A
 VeKSRVIs5KlUTP3JMql/2PzZ3mmJ2iQ6yUFRBIXHs4r01wWD6cU3Tu3QGsbShfB4IxStFQ9HW8+
 zq6nT8Oju1u1opwC3d4ESx0diqxWo0mihYQ9HsWaPzD3p4mRDZxc5IWrm/jrD6IcBBpDWIOQ6dR
 UPUVIW8KaP2lFd9aeM2t6Ei+jDOjy07cdpaJ8MYNPHDPueSFt28UsaL9HnnAM8b6JpLC1WWJ9Oe
 V3sVAb+YBP48ZuC+qxEvQPcsjMyNACyC+oTdW7Qoqs1drtOekJQMOH2d3sqzABAjnqZu28/qlND
 Rsb0WQtmT6LaneN4ADQ==
X-Proofpoint-ORIG-GUID: LXKugdDHdZe-Xc0p-M5YbDkOHZJdQhz4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX6EeiQs/YmUbl
 YRlISbXq8wobUjZFMpTmYzSf83mJVtpMEuM21orsXTXOV2r4kSn40Q5ZWkAQt5abxP8yjiFsTWt
 +nGwUNpMEg7IEAoHVs4cVqh9lRb63k8=
X-Proofpoint-GUID: LXKugdDHdZe-Xc0p-M5YbDkOHZJdQhz4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 bulkscore=0
 adultscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 phishscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050001

T24gVGh1LCBOb3YgMjYsIDIwMjYsIEtvbnJhZCBEeWJjaW8gd3JvdGU6DQo+IEZyb206IEtvbnJh
ZCBEeWJjaW8gPGtvbnJhZC5keWJjaW9Ab3NzLnF1YWxjb21tLmNvbT4NCj4gDQo+IGR3YzNfZ2Fk
Z2V0X3B1bGx1cCgpIHNldHMgc29mdGNvbm5lY3QgYmVmb3JlIGl0cyBydW50aW1lIFBNIGNoZWNr
LCBzbw0KPiBhIGZhaWxlZCBwdWxsdXAoMSkgbGVhdmVzIGl0IHNldCB3aGlsZSBnYWRnZXQtPmNv
bm5lY3RlZCBzdGF5cyBmYWxzZS4NCj4gVGhlIHVuYmluZCBwYXRoIHRoZW4gc2tpcHMgcHVsbHVw
KDApLCBhbmQgc29mdGNvbm5lY3QgaXMgbmV2ZXIgY2xlYXJlZC4NCj4gDQo+IENsZWFyIHNvZnRj
b25uZWN0IGluIGR3YzNfZ2FkZ2V0X3N0b3AoKSwgc28gYSBzdG9wcGVkIGNvbnRyb2xsZXIgaXMg
bm90DQo+IHJlY29ubmVjdGVkIGJ5IGVycl9yZWNvdmVyeV93b3JrLiBUYWtlIGNvbm5lY3RfbXV0
ZXggYXJvdW5kIHRoZSBjbGVhciwNCj4gc2luY2UgZXJyX3JlY292ZXJ5X3dvcmsgcmVhZHMgc29m
dGNvbm5lY3QgdW5kZXIgdGhhdCBtdXRleCBhbmQgd291bGQNCj4gb3RoZXJ3aXNlIHJhY2Ugd2l0
aCB0aGUgc3RvcmUuDQoNClRoZSBzdG9yZSBpdHNlbGYgaXNuJ3QgdGhlIGlzc3VlLiBEbyB5b3Ug
bWVhbiB0aGUgbXV0ZXggZW5zdXJlcw0KZXJyX3JlY292ZXJ5X3dvcmsgZWl0aGVyIGZpbmlzaGVz
IGJlZm9yZSB0aGUgY29udHJvbGxlciBpcyBzdG9wcGVkLCBvcg0Kc2VlcyBzb2Z0Y29ubmVjdCBj
bGVhcmVkIGFuZCBkb2Vzbid0IHJlY29ubmVjdD8NCg0KPiANCj4gQWxzbyBjbGVhciBzb2Z0Y29u
bmVjdCB3aGVuIHB1bGx1cCgxKSBmYWlscywgYm90aCBvbiB0aGUgcnVudGltZSBQTQ0KPiBlcnJv
ciBwYXRoIGFuZCB3aGVuIGR3YzNfZ2FkZ2V0X3NvZnRfY29ubmVjdCgpIGZhaWxzLCBzbyBhIGZh
aWxlZA0KPiBjb25uZWN0IGRvZXMgbm90IGxlYXZlIHNvZnRjb25uZWN0IHNldCBmb3Igc3RvcCBv
ciBlcnJfcmVjb3Zlcnlfd29yayB0bw0KPiBhY3Qgb24uDQo+IA0KPiBGaXhlczogODIxN2YwN2E1
MDIzICgidXNiOiBkd2MzOiBnYWRnZXQ6IEF2b2lkIHN0YXJ0aW5nIERXQzMgZ2FkZ2V0IGR1cmlu
ZyBVREMgdW5iaW5kIikNCj4gU2lnbmVkLW9mZi1ieTogS29ucmFkIER5YmNpbyA8a29ucmFkLmR5
YmNpb0Bvc3MucXVhbGNvbW0uY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzMvZ2FkZ2V0
LmMgfCAxNCArKysrKysrKysrKysrLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2dh
ZGdldC5jIGIvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0KPiBpbmRleCA0ZmFiMmQ1N2U3ZDMu
LmQ3ZTIyYjU1OTg3NiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy91c2IvZHdjMy9nYWRnZXQuYw0K
PiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2dhZGdldC5jDQo+IEBAIC0yODg0LDggKzI4ODQsMTIg
QEAgc3RhdGljIGludCBkd2MzX2dhZGdldF9wdWxsdXAoc3RydWN0IHVzYl9nYWRnZXQgKmcsIGlu
dCBpc19vbikNCj4gIAlyZXQgPSBwbV9ydW50aW1lX2dldF9zeW5jKGR3Yy0+ZGV2KTsNCj4gIAlp
ZiAoIXJldCB8fCByZXQgPCAwKSB7DQo+ICAJCXBtX3J1bnRpbWVfcHV0KGR3Yy0+ZGV2KTsNCj4g
LQkJaWYgKHJldCA8IDApDQo+ICsJCWlmIChyZXQgPCAwKSB7DQo+ICAJCQlwbV9ydW50aW1lX3Nl
dF9zdXNwZW5kZWQoZHdjLT5kZXYpOw0KPiArCQkJc3Bpbl9sb2NrX2lycXNhdmUoJmR3Yy0+bG9j
aywgZmxhZ3MpOw0KDQpBZnRlciBjaGFuZ2luZyBkd2MtPnNvZnRjb25uZWN0IHRvIGJvb2wsIHRo
ZSBzcGluX2xvY2sgaXMgbm90IG5lZWRlZC4gV2UNCmNhbiByZW1vdmUgdGhlbS4NCg0KPiArCQkJ
ZHdjLT5zb2Z0Y29ubmVjdCA9IDA7DQo+ICsJCQlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZkd2Mt
PmxvY2ssIGZsYWdzKTsNCj4gKwkJfQ0KPiAgCQlyZXR1cm4gcmV0Ow0KPiAgCX0NCj4gIA0KPiBA
QCAtMjkwMiw2ICsyOTA2LDExIEBAIHN0YXRpYyBpbnQgZHdjM19nYWRnZXRfcHVsbHVwKHN0cnVj
dCB1c2JfZ2FkZ2V0ICpnLCBpbnQgaXNfb24pDQo+ICAJCXJldCA9IGR3YzNfZ2FkZ2V0X3NvZnRf
ZGlzY29ubmVjdChkd2MpOw0KPiAgCWVsc2UNCj4gIAkJcmV0ID0gZHdjM19nYWRnZXRfc29mdF9j
b25uZWN0KGR3Yyk7DQo+ICsJaWYgKHJldCkgew0KPiArCQlzcGluX2xvY2tfaXJxc2F2ZSgmZHdj
LT5sb2NrLCBmbGFncyk7DQoNClNhbWUgaGVyZS4NCg0KPiArCQlkd2MtPnNvZnRjb25uZWN0ID0g
MDsNCj4gKwkJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmZHdjLT5sb2NrLCBmbGFncyk7DQo+ICsJ
fQ0KPiAgCW11dGV4X3VubG9jaygmZHdjLT5jb25uZWN0X211dGV4KTsNCj4gIA0KPiAgCXBtX3J1
bnRpbWVfcHV0KGR3Yy0+ZGV2KTsNCj4gQEAgLTMxMzAsMTAgKzMxMzksMTMgQEAgc3RhdGljIGlu
dCBkd2MzX2dhZGdldF9zdG9wKHN0cnVjdCB1c2JfZ2FkZ2V0ICpnKQ0KPiAgCWlmIChkd2MtPnN5
c193YWtldXApDQo+ICAJCWRldmljZV93YWtldXBfZGlzYWJsZShkd2MtPnN5c2Rldik7DQo+ICAN
Cj4gKwltdXRleF9sb2NrKCZkd2MtPmNvbm5lY3RfbXV0ZXgpOw0KPiAgCXNwaW5fbG9ja19pcnFz
YXZlKCZkd2MtPmxvY2ssIGZsYWdzKTsNCj4gIAlkd2MtPmdhZGdldF9kcml2ZXIJPSBOVUxMOw0K
PiArCWR3Yy0+c29mdGNvbm5lY3QgPSAwOw0KPiAgCWR3Yy0+bWF4X2NmZ19lcHMgPSAwOw0KPiAg
CXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJmR3Yy0+bG9jaywgZmxhZ3MpOw0KPiArCW11dGV4X3Vu
bG9jaygmZHdjLT5jb25uZWN0X211dGV4KTsNCj4gIA0KPiAgCWZyZWVfaXJxKGR3Yy0+aXJxX2dh
ZGdldCwgZHdjLT5ldl9idWYpOw0KPiAgDQo+IA0KPiAtLSANCj4gMi41Ni4xDQo+IA0KDQpUaGFu
a3MsDQpUaGluaA==
