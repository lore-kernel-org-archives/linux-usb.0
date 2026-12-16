Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797383736;
	b=fbogF+uia0inIMBFNjlhvcAtROO1GyCXd9fVln8yDs+qk68hDWOAGq8ihX9reyb3k9MX
	 grVPLsxGS/v+UpqNcqTjUXWAqn0icJTGajHhHHM72WJ5jCwvfiV9sRAPojAvBpHAns/pf
	 PdHVAaroub3mmSW0B01J2eLoKibOrRZ3/fDOnRhzyS2H5NrkK+L26rmyEqomRdkFUgV+y
	 TLMzHlxqptWxQizOA/EFdYY2vdvGIVe2cduJk5kDc9h63pzD8X1rz1pcSCPzo1wlE8WCa
	 wEqbMtRU3PCaiqV3Y1NOub4nN5qX8M8Zmctx7u8/664aRfdl5HOqQ6QbQCgAmO2yDHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383736;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VwW+g/blIxux8ycyDJ1vUpV/CLxS4oCJXr/EPRPeTYI=;
	b=axHzTIAqJUA7IIKIo1scOAaOdJg0zBRY86vmIG6sft4gSdjmxyPf2ZAtigchg4tGSTsD
	 nJsTdlhK3l5iKdHzwTKIGgVucHDZ06O4aiYQbUm0VYQMTZ63DNOTbqX67F0jC9UrH54Cx
	 Qbe456jufa91hvBe7SwNRBs1wKuCxYII15fH18A1IeHyBEviBnAITSc82lpxvvatTM5dX
	 gPihlqcovNqi/wAnArKxmwxnsV+Bl9rfU/lbC77/DfV+1FbYq7S4gZcJ06zSZbJ0I0JqD
	 r4Ymtu3eScp8bXuzmKeAHl5TJ123JpopZlJaYi6dSQS+iD+W6uCl/KRvujUrkmZtxVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=abAoBPbz;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=MVZyKMze;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=gt6rSCUX;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23703606A322;
	Wed, 16 Dec 2026 01:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23703606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=abAoBPbz;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=MVZyKMze;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=gt6rSCUX
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG19S1L1567726;
	Tue, 15 Dec 2026 17:15:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=VwW+g/blIxux8ycyDJ1vUpV/CLxS4oCJXr/EPRPeTYI=; b=
	abAoBPbzh5jDmGJ6w4WnT+VESR5166Ym4DNux2aksLcYm0IJXjFDsEe0ncd1ZrWA
	xEQ+/3mKmTjqY2iG5+osdfgwiUKvRF1vNSFPm5a06TKTfkk/mdSpLPtoOzNFubl+
	gJZq1YVa3UKm191GtUaih8p3kq4wyDDk+B+jQMaTHsGCLl9Y6iDA42rpvgFCQml9
	8alb8ioVUo8Hc4VTwbyMLAEB+hgLY52glGyUpYT3bLqy4UWf2iodfbOjsWTfg0OC
	Fz/Xl+KqovjLYHBEjsdChmKSZ4XuM/ZMtft5diSosBT+DT5Bw5DNX1cKhEhsCgDI
	+spmGV+X/0OeIsKtXE2ARQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jkgr100p8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 17:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797383717; bh=VwW+g/blIxux8ycyDJ1vUpV/CLxS4oCJXr/EPRPeTYI=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=MVZyKMzeM5Yy0hDcG9kRmesA833+ZLhgT6wuzRJXk2Yd0Q0Elz63HYcr7RAfhBBD9
	 xQtCkwiu6a1gtGbiH0w3pTf+lfSZfXTbm5ahVeIUSj9CugkaC7vUakxBSiNMExzSFO
	 q3FRaxttcKqkKm0UtSmaTh6PDgjl1zX5xqUd2StYLEK/s11aE+l1TlGjdZZW0dBTLd
	 Lptg5hDcdAEf/ooTmXHwY1d7CQ9+lnCsPAzL6eppR9nJ7LOA7w8RIrPmb+Vof2PZDM
	 M/fuc39p9nq5UmyeRbPIFaaKB2Lhnn/He4o9QGtbLQ6XClDjA7kJPaWb4lAcBH1MtU
	 HXyFcL2ZuVzgg==
Received: from mailhost.synopsys.com (sv1-mailhost1.synopsys.com [10.205.2.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 89BE440561;
	Wed, 16 Dec 2026 01:15:16 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id AB15EA07FC;
	Wed, 16 Dec 2026 01:15:14 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=gt6rSCUX;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00102.outbound.protection.outlook.com [40.93.13.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id A998C4010A;
	Wed, 16 Dec 2026 01:15:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8oS7/yb/V2b/b3wUMQAQeGy6O1WNvYzsrRgOkpdKgEOJr1NCS45zOnsUoHn3DrC1YNn/FzsPieNX7knVUojW0i9ToQm8oITxhl690Le766Qc8T+GNu5rm251d3a2x0fmXtwWP6IJVlVIhJ8XnSIR1GtjPI/iF/6SG5HP5laNNid9Pii2UBqSirsIe/2FZEIH7f5FIqM2znlaAoRKcdXBMX92nMZ8QhSM76S37k6PRh4ag4K2PcLF9cQWCmALqr3eA17oSUCtcdQUkwBfaoQGiI0aVGbtLSYGzdHoAMerOJORuYhtA0Ph3FbVHaEktITSvjSf3YiXLFO2OtZDj6+gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VwW+g/blIxux8ycyDJ1vUpV/CLxS4oCJXr/EPRPeTYI=;
 b=oMgnrf08z3RaJheBkvoHCpFjaE/UVpwbhgaITRa6mRbO36TPlP0J3TBN6TMpgoIwvPW6h66CkKf0Ui3UO+udMRI56L1Fe1v5Z/C2oC0r5ohDt13o6tsQm+7iV2qlFuUOtFigqpohfmVUQ2gRlUfPLrLnf0E+ACxtTb/x0ZtlOLdZcFFJLPw742I3EkLDdencVxIpe4vx6Qx0wOoLysYJb8tV3tTbPmx7TgcmpMEm/6TQcJgi9a6jQopJZXhDhjXId6ns+baLvdyebO51zzH5L4Rq0PWnsdJHOLKKopbcRu4MF+zp2eixMV05oGzSFOLKFdO+VVX9b7M3cex95hHV3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VwW+g/blIxux8ycyDJ1vUpV/CLxS4oCJXr/EPRPeTYI=;
 b=gt6rSCUXVGhBKmOPeE8Cx3iX6g5RSehFtxiRhLKtSqjrh9lf3sisROuZCmN5QWZzu1PK2T14Kbv8Ln0o0m6n+eRyhkxqi1FXSI4gGobAw/vFrDURI5vq1sfChApBtVwwClCNnByvFz5UqI/9HpkUaaonAIYz1gy56fp4a5vzpt0=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by IA4PR12MB9785.namprd12.prod.outlook.com (2603:10b6:208:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 01:15:06 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 01:15:06 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] usb: dwc3: meson: g12a: disable vbus on removal
Thread-Topic: [PATCH v2] usb: dwc3: meson: g12a: disable vbus on removal
Thread-Index: AQHdhhrqKMkdv9pphEa41HcR5fxavLde6Y2A
Date: Wed, 16 Dec 2026 01:15:06 +0000
Message-ID: <ayHlM6_6Q-mTet0I@vbox>
References: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
In-Reply-To: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|IA4PR12MB9785:EE_
x-ms-office365-filtering-correlation-id: aa00c1bb-bd31-4283-896d-08df5b120553
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|11063799006|38070700021|22082099003|18002099003|261021121427099003|261028144727099003|261009220027099003|261009223327099003|261009223027099003|261026121527099003|261022105027099003|261022075727099003|261009221227099003|261026140227099003|261009221727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 bj3k2DBw5hvw0V0y6ljhIt3nGcz9mLzAJNrpLzatHHRcW1mbUM74acHxCUmLlcdQe5/Qe71KqHpnS8zKXtKT/2rLOFlTMNHOZhdCZmo80vk9BAda3UqK4w0H76TjDOmtnIG48xT9AZyUU5iynBYoUI7VTjyOG72YVZKy5A/9xzabyE+GfqoG8Ilys0bQXSB9aqrdYGnDsvCwVyxcbpgHRDDRCS5Fa5cJkwTAl8o0iEnkB81m5UdOu3u95iK5MpDnAnKS2hiErpCrA1ugAo9O5x8SgvX1+nSRneuwLt67+SJp1+2/+lsUAGTFfNDgkOWR/2zj8EpnJWRP7fKTui+6EqhB1xaz88yFN1u9wDZl37mV19jq6fkeH0Trg1ZJSTtowL3EO1DIVjQkuUTkljdCCLHAi87qLQXWkfrsqt863PqR48S1MNV6QABR3B3N/BLlOxmMEIB5GIqbMgMEhzL6VB1RcDEE5feiHXL0eLt9yixKBuer/jl2In5BSWjyH1+f5GvPRd0oP2NvlgRfpzOA/hMn4UT5AGxbtCBMTJVtyFjmxc2PY0kgy5EABp2vAzBoX1Sh5oQ0Vackm3I9ZK8cjW6nLZ676PIMTXFAj9fnXUQ/6q9KQz00f6ABDXEiAJbN9uVLVjXWmXyNtQVt68aUMY9bs2pyXPL+ABKDBJ1HbZAxWu7cMR/K3KoxrWeuKevIC5/t9HcbY92AJ0wpVvKrdB8/kAXUAuGSTHt86pp3NDU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261009220027099003)(261009223327099003)(261009223027099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009221227099003)(261026140227099003)(261009221727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eGdNREJHaEc2d2w3V2tVZ2xud05wWkYxWUdwckpRdjNYOGcya0dhUmg0Z3ZP?=
 =?utf-8?B?RjVQUXZPdWdKbHEvbVlQL08xOUpvVDAvK3loeE5jamc3RUJ3bUlDdlRwWTlo?=
 =?utf-8?B?VTQ3bTJHekU0eU1DOEdUakR3Q1FtWUJIRGs3bHJHcys3cFJtQ3M2SGc5cDk5?=
 =?utf-8?B?RnFkdUMrS3l6SUVRMlFucXU5K2ErZFhKS0pCSjd0VWlhRGRLeG1LRWJ3TEZt?=
 =?utf-8?B?VFpIVDRUNElXRks4Undkcy9uSkk5ZHVqRGpMVUZyakswZEp0bERwb1ZFQ1Zp?=
 =?utf-8?B?cC9Nc05TTnlDS1JZRlVSR0t6ZzRzbUFFcmRFWExpaWZNNFMzUG1QRnRxbzB3?=
 =?utf-8?B?U09jdm56OE9CTU1LS2pTcHpDbGY0aGFVRmxNVktLem1rRjVOUFREV1NBT3Ns?=
 =?utf-8?B?eHdzVGdsZ1Z1bldxQXB3VHZqUmFZT2xJbnNmMVp2eHpqS2ozbnpKQ2N1OTF2?=
 =?utf-8?B?QmJJRkpmYjlDOFJ2ZjhPdytYMUVVZW94Rmp3cFFyTkRVbWFPc2h3TTU5SW5T?=
 =?utf-8?B?NmlVcGl4V2FnZkdNcGZkaUJPbW9ncmdRbHpyWUZZanQwQnhaN2NJcVpKYmR0?=
 =?utf-8?B?YjBzQlQ0cHU2TGMxNXRRdnhYMUU3cjRmZWFpaTFvam81ejJldTVDekJyZklD?=
 =?utf-8?B?aThYY01qd2ErV0lIOWJFSy9nQ2s0UXh4ZG92QitjalQ5dC9vNmM2b3NadWJz?=
 =?utf-8?B?Z2hCZk1JeXZJdXA3TXBSaG1RNTZsQ25TVXFYQTk0SnIwUzBRbnRHbWp5R3RL?=
 =?utf-8?B?dlJ3ZmJYdDdpcEROa01mZk9uVW9ucXlhRzhFUHNvSjRzS2NTSDNsRXIrelNK?=
 =?utf-8?B?aFBJKzNSNnNMWU1XWURUYUNJOXZZZlRnYlZ0dFB4S3ZCd3dpTllRZXdNZVlp?=
 =?utf-8?B?ZjdVY2Zkd2hTRitWbjhkVWliOU9xR3Y1NTVrTW1hMGZ0NTRLczcxWml6T0ti?=
 =?utf-8?B?NzlsNlZhbHpNc0VQM2pKcVV2ZVlBdzJOOUNpSGVJbHFYakJhcVVKb1B2dG9L?=
 =?utf-8?B?UGpNdnBZVWZSLzl4c1o3NDJ0bHN5ZnFienRybCtVQ3ZhQU4zN2hlQ2VvODlp?=
 =?utf-8?B?Mk5PRkV2WlN0QTFIY0ZmdWFxOVV5dExkdWhiMzZQK25abFF5bk5heC95SFRx?=
 =?utf-8?B?T3UxTld5MUNRRE5ELzJqaWtZcFlIWWJTalB3WkEzT29XUWJ3U28wdS9HNVdv?=
 =?utf-8?B?VUNCcVd2SWNjSm5oOXBMUnRNZGc2bUtEVE9xeVFha3FjUUhBR2ZzVi9ZMm9S?=
 =?utf-8?B?WGQ3UmlSZGtZK0JzdU5vc00reW1JQXRVUTdUQzMyTHR1eWhQaTVJcnBUMG9q?=
 =?utf-8?B?QlRrZ1UwUStNWkIyZHBwemNJbktJNm9seHVJUld0c2FKUDVVRlJJYXFvcGQ5?=
 =?utf-8?B?T3RPQmd5S1JwRVlGRFBRc05vS1pxVTRwTnUzUG16Q2dHL0w4VTV4M1FtOHBs?=
 =?utf-8?B?T3ZQdzJTZGhYbE5hdGlHNk8rNXlMUmUzU3k5cGwyQUoyMTZTd1BSTWo1c0Fp?=
 =?utf-8?B?UVZ2aHUzemI1b0NGbCtsRjg5SlBuQVhtK0ZYREs5YXN3amFTZTVQMlZZU0ZH?=
 =?utf-8?B?RFZxeGZuYkFSQ0l0SDlTcDNvdmdHZ0JOYTJBaXhVancydGhFLzhQeGQzMXhn?=
 =?utf-8?B?WGpFUDY0cGNxNnRwSW1rbTU2c09QYnFxWlNVVi92dkZhaU9ubGNaQ0s0VXNB?=
 =?utf-8?B?MGFGdGVmbENrL0JLL20rSkt0ZnBac3VJK1BHdlVSWjBzdG1jOHMvNElYYXdF?=
 =?utf-8?B?ZnUxMjBXRW9nUndaUmRSSmRjVFdmUnpydjE1bHJBV1pjdlRGUUlKNlVlZDJ1?=
 =?utf-8?B?WllSVVR6dlhzOGJ2c1orTDhmVElZZ3gvS29uQVZsRkI5bXdPK3ZwbFRrTHpE?=
 =?utf-8?B?Mm53S0N6YkFZWnRnMXlIczFveWE0U0toT05zam1ZTGkrejdXZm9pRVVBUzFn?=
 =?utf-8?B?Ky9EdGdyNGp0aE5qc3d2RXZsTFpncVRFUE00SkZCamxkb1g4a3d2Z2hKcFhD?=
 =?utf-8?B?MkNkTEQxYWtsS0RON3pzaXNjTi9oSXBuVk1tempVWEQ0QXhtVUtDK0ttcDR1?=
 =?utf-8?B?d2xlMFNZYjlnUlpiOVdNaUFVR1pyVU1yVFBEUnU0bEdheU1weGZPZFk2YXlZ?=
 =?utf-8?B?anpEVVVmRG92ZkpyV200eE1yVU94Tlk5cmI0VjFkSkZYN3JubXdXaEsydXBF?=
 =?utf-8?B?SU81bmxxcnVyaUVUUUdYR2NwSmZBNStSWStyK1pwV2FBRWtPQUxZTXRhOTAr?=
 =?utf-8?B?aVNzYUxvVGlnZTNDWFczaS92VEZxYjNFWnJBUnZlaW5aMzBnR08zZUdWYTNu?=
 =?utf-8?B?dkk2VWV1WUxLdVloMjIyRWowVlRaRk9BY1YydnJiSytRTktIUHVCQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F2CE50871DFC434B8C3E153616A5B241@namprd12.prod.outlook.com>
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
	YdPQltsOFudVBWVsYEmgnvsYZjUXP1Lknq9NVwnLBVlb6XDZ5EPudCjC2P8yEljWm0FJtHbAWrnBTZgFrsfAYrepOfOzSZkS8G1ddrmazS2ZohQZqJ20xjMLW/mdDNdr845SagRsbg5dXmQh5tATnpwd7rTtN2+4uo80BPy3WKXiWTAp04yVaGHgWuIpVh6K/EIyO7C+szlYpcsbuqsYWwf3hiNH4efjF1tAmR5F+a4GRYP2BctipKnJKJlLuK8u2ypaXlj3VQu9k50OcAAZdNF47/hH6sDs3VfQI0K+f31VD20qift9BSRbCEYNRk8Y/DVgJA5KCmmX36D9nBqQBQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	LVkHSvQPTjEx6Af0+bIrOU4mrEUyWbnwg0nwnV3zLJk/aUFqz3DFV3e4nMwmKQJJwnoxjeZ2x30pziT8HIekZXHXTzun3flt2e1unQdIdHgT5PpvDSvyyu/I8GnzDEYuupthJT8F/LgZkHJ8TcpA8lvHvo3kyBu0R227OdpLSmjeJ0QHrhiGCMMaSDDnbPIUUK6SyXBaqNN3OgZMVuecC6dzp8+AtUgvRRqzZFNMgSuLOqCBg+90P/ev4D7IvXKMjEWwyaUW+Q3ACWun6yX3bTDUnS4yAYx0R+nDFqsBpl7bS5bfWgCr9v/QBOpFlM8EMoJcOQotKrBrvKqqEfjwvDGzjsMHHa6M0LTb4FssIQ+MKogkSxk+wZROyJ2zBRhx8eXh8Xoyy3GyhiCwClevl6jYLE610N2pigvxep6tIkjIc+gDT6tNdOlO/ceHKSwwYBsn8dQL0SJKstrrdTFU5cYXVeHN2ek6kUBYsFggazCbzyJs+BpNFcmepKBaCZUxAdXF8Xg+RfZsS22QVIgwIgqM54R0Lj/oYENcFSS2TfUAN3j5GN0HEdtAKWNC+5myGRCxb8h039J8jng/G5U0PYVAdivDuUcx8pLdqBqVGQxSqiQRrDd3OP/X6hswnp5RGFaz/+dyrJSTGm4+jQHTqw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa00c1bb-bd31-4283-896d-08df5b120553
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 01:15:06.6546
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IB35cX1X1B2vpif3b5/8J8bh7+lFTTpo/8nF0FODsrQ5zl1sl10MyfhZb1pQ9xbScDCcyEMbrmXP+58dfqS4xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9785
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNCBTYWx0ZWRfX8G7bTPt2N0KG
 qTB3lP7MSeaKUp0/QwkVMb/Cf9LsU9MA4AT8iH46iAsy0+YqjGegP71QxhGbKZsJv80yD3EleNy
 D71faWLcfdBud6vvbPSjns86uvmkx4c=
X-Authority-Analysis: v=2.4 cv=JsVkP84C c=1 sm=1 tr=0 ts=6b21e626 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=YMNFMn-GZ_Jq2RZCbuAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 3rj6FPBPhCN40p1Iql5MMZbge-MMHwmc
X-Proofpoint-GUID: 3rj6FPBPhCN40p1Iql5MMZbge-MMHwmc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNCBTYWx0ZWRfX2p4KRl1WuNv2
 GPvzHJSjm0AJIt1zDb1iNEXF2NZ/7AuEIhB0rAkGa0Da8NppHeEb7y0bjaIVbSqyD7E2dTkPQLL
 menRUtJbX8YvZu721ELONxTIt0JSVmETrZdGUPfIuJoC9bnK6cN1iPEkoZZFAEa3z8ipJgrPauG
 flAvPPiquJJKq5sQ3GtdkRND1zIM36kNl7yKp1KXo8+ZHlAQOODNSEGec3mGGoJIuhBTXej54k9
 dPpt+qA/chfKUfTknprvBPvf5LjASsxd1ZL/ixyJkJz79mtxM/iJOyutzRs9KireOuFETZKJxHf
 s+f3PBTbk4yMHwZMGSwikEDy4KhiehPSOlEM5IweYcMFdbxa2X0397ae/JzoGaa9YSgFZ1Cbi6E
 czfYQhbR16ghrYanX7mE8AueeATrXeQ2BWoTW4M23+zma0HDN6YsjWJoBVfDE3rU4gVjTwqaQod
 s/ES6GbD7oJTrXaAEbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 spamscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 suspectscore=0 phishscore=0 clxscore=1015 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612160004

T24gTW9uLCBEZWMgMDcsIDIwMjYsIEhhb3JhbiBXYW5nIHdyb3RlOg0KPiBkd2MzX21lc29uX2cx
MmFfcHJvYmUoKSBlbmFibGVzIHRoZSB2YnVzIHJlZ3VsYXRvciwgYnV0IHRoZSByZW1vdmUgcGF0
aA0KPiBuZWl0aGVyIGRpc2FibGVzIGl0IG5vciBydW5zIHRoZSBzdXNwZW5kIGNhbGxiYWNrIChw
bV9ydW50aW1lX2Rpc2FibGUoKQ0KPiBhbmQgcG1fcnVudGltZV9zZXRfc3VzcGVuZGVkKCkgc2hv
cnQtY2lyY3VpdCBpdCksIHNvIFZCVVMgc3RheXMgcG93ZXJlZA0KPiBhZnRlciB0aGUgZHJpdmVy
IGlzIHVuYm91bmQuIFRoZSBwcm9iZSBlcnJvciBwYXRoIGFscmVhZHkgdW53aW5kcyB0aGUNCj4g
cmVndWxhdG9yLCBidXQgcmVtb3ZlKCkgaXMgdGhlIG1pc3NpbmcgY291bnRlcnBhcnQsIGxlYXZp
bmcgNSBWIG9uIGFuDQo+IGF0dGFjaGVkIGRldmljZSBhZnRlciB0aGUgZ2x1ZSBkcml2ZXIgaXMg
ZGV0YWNoZWQuDQo+IA0KPiBPbmx5IGRpc2FibGUgdmJ1cyB3aGVuIHRoZSBjb250cm9sbGVyIGlz
IGluIGhvc3QgbW9kZSwgbWF0Y2hpbmcNCj4gZHdjM19tZXNvbl9nMTJhX3N1c3BlbmQoKTogZHdj
M19tZXNvbl9nMTJhX290Z19tb2RlX3NldCgpIGFscmVhZHkNCj4gZGlzYWJsZXMgdGhlIHJlZ3Vs
YXRvciB3aGVuIHN3aXRjaGluZyB0byBkZXZpY2UgbW9kZSwgc28gYW4gdW5jb25kaXRpb25hbA0K
PiBkaXNhYmxlIHdvdWxkIGRyb3AgdGhlIHJlZmVyZW5jZSBjb3VudCBhIHNlY29uZCB0aW1lIGlu
IHRoYXQgY2FzZS4NCj4gDQo+IEZpeGVzOiBjOTk5OTMzNzZmNzIgKCJ1c2I6IGR3YzM6IEFkZCBB
bWxvZ2ljIEcxMkEgRFdDMyBnbHVlIikNCj4gU2lnbmVkLW9mZi1ieTogSGFvcmFuIFdhbmcgPHdh
bmdocjIwMjZAbWFpbC56Z2NsYWIuZWR1LmNuPg0KPiAtLS0NCj4gQ2hhbmdlcyBpbiB2MjoNCj4g
LSBHdWFyZCByZWd1bGF0b3JfZGlzYWJsZSgpIHdpdGggcHJpdi0+b3RnX3BoeV9tb2RlID09IFBI
WV9NT0RFX1VTQl9IT1NULA0KPiAgIG1hdGNoaW5nIGR3YzNfbWVzb25fZzEyYV9zdXNwZW5kKCks
IHNvIHRoZSByZW1vdmUgcGF0aCBkb2VzIG5vdCBkaXNhYmxlDQo+ICAgdmJ1cyBhIHNlY29uZCB0
aW1lIGFmdGVyIGR3YzNfbWVzb25fZzEyYV9vdGdfbW9kZV9zZXQoKSBhbHJlYWR5IGRpc2FibGVk
DQo+ICAgaXQgd2hlbiBzd2l0Y2hpbmcgdG8gZGV2aWNlIG1vZGUgKFNhc2hpa28gQUkgcmV2aWV3
KS4NCj4gDQo+IFRoZSB1bmNsb2NrZWQgcmVnaXN0ZXIgYWNjZXNzIGluIGR3YzNfbWVzb25fZzEy
YV9pcnFfdGhyZWFkKCkgZHVyaW5nDQo+IHJlbW92YWwgdGhhdCB0aGUgcmV2aWV3IGFsc28gcmVw
b3J0ZWQgaXMgcHJlLWV4aXN0aW5nIGFuZCBpbmRlcGVuZGVudCBvZg0KPiB0aGlzIGNoYW5nZSwg
c28gaXQgaXMgbGVmdCBmb3IgYSBzZXBhcmF0ZSBwYXRjaC4NCj4gDQo+ICBkcml2ZXJzL3VzYi9k
d2MzL2R3YzMtbWVzb24tZzEyYS5jIHwgMyArKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2Vy
dGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtbWVzb24t
ZzEyYS5jIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLW1lc29uLWcxMmEuYw0KPiBpbmRleCBjYTA3
ZTgxM2ZkNjQuLjFiNWJkMDg4NDI3YSAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy91c2IvZHdjMy9k
d2MzLW1lc29uLWcxMmEuYw0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtbWVzb24tZzEy
YS5jDQo+IEBAIC04NDcsNiArODQ3LDkgQEAgc3RhdGljIHZvaWQgZHdjM19tZXNvbl9nMTJhX3Jl
bW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiAgCQlwaHlfZXhpdChwcml2LT5w
aHlzW2ldKTsNCj4gIAl9DQo+IA0KPiArCWlmIChwcml2LT52YnVzICYmIHByaXYtPm90Z19waHlf
bW9kZSA9PSBQSFlfTU9ERV9VU0JfSE9TVCkNCj4gKwkJcmVndWxhdG9yX2Rpc2FibGUocHJpdi0+
dmJ1cyk7DQo+ICsNCg0KUGxlYXNlIGFkZHJlc3MgU2FzaGlrbydzIHJldmlld3M6IHRoZSBwZXJp
cGhlcmFsIGRyX21vZGUgbGVhayBhbmQgdGhlDQpPVEcgSVJRIHJhY2UgKHdoaWNoIHRoaXMgcGF0
Y2ggaW50cm9kdWNlcykuDQoNClRoYW5rcywNClRoaW5o
