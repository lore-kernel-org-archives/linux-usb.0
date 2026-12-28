Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.86.201.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798440481;
	b=XdkJS6gqa4DhVCGV2I+bcu5xcJrOJMGyQmbkV7NHx+XHwFbQnxQk/yeZ00gG4C9rPEn+
	 POwQ44+pRCO91fOE1I0NzuT2zVO5f3k20WLsqTHQTVrXzqqLXWwSdqWJa5JOYEkFZZHBz
	 XRXWuiA8kAjELrMKsJnvp+F4zswm2kJVaZQZf1U70S0mtO8ehvu60WL7wHJd3o6IVQ6lY
	 u3vjqwj/3wOLoYDuHF8xmf+mIEf09gARFnN4lg4iQxqlTKRsAEVrN0QfkrRAtId2Dw+j+
	 jrrn1bxUgD/NG+BCcTNLay5hE2npgx9iQiZJW+ssbMTSu6eHYcEycOSDhuKeXxgXwAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-dg-rorf:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z2WjVyE34E1s6m4VqFaDg7MIzwsgJrYmuYf0ZsJEHXU=;
	b=WmU8CHHKnSfN0P+e45SiaGZN/8N7kFahrw8toTF6kqc44BAQ0cyjRWivBL+DD3/U+jKN
	 2dyQMD01vMX1T4fVL3tk3CE809i28H2zIuDHKql3CQEP/XJqSV3CFRF6GXzIYsKe3eYUU
	 u0yFWphFtkaI057B0JQbIIQqeWyde9ZQyXP4jzmK8UKHrxM4VbAAGK/PEjbZ2ce21Tm6T
	 o6jtVhCesMGqppdBaaPxfn+Y9nbvv0vW7v+r3fQtKhjn5TaQirWe/QGqSrxaQleacmaiw
	 9EH/K7KsSsmWT9LT1raWpndUYT66btbLJ9YSJGFnDhdS6l/IcfKd8yaEesru+TNf2nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=BNEtF2lC;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=9Kbuf5Pd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.86.201.193
Received: from mx0a-0014ca01.pphosted.com (mx0b-0014ca01.pphosted.com [208.86.201.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CCA606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 06:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=BNEtF2lC;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=9Kbuf5Pd
Received: from pps.filterd (m0042333.ppops.net [127.0.0.1])
	by mx0b-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7oo1434593;
	Sun, 27 Dec 2026 22:47:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=Z2WjVyE34E1s6m4VqFaDg7MIzwsgJrYmuYf0ZsJEHXU=; b=BNEtF2lCeZNl
	V6KRD+2ZnT6pOHgyJqQQyUY1InT//CR5EvF33A54CgNnaCGNTH/jexpkLEKYQQxu
	Sx8ifLic+r8kbkS+oikrBCHwDNMwo22IXG4rrKD+O387yJOoosTy+Pjecs0bXtfD
	RE0mYJGYNRlzhyhZSu40q9bIdY6FLEXfoU77pLVkrWJRWyoWWJ4GSwOTnjb6jI6E
	pkanzeed0glsWmKKH1TWhzKwPC/TTlO38FKQJwcelwofIy4aMdCN2dsF44gsYtHr
	c2Wa3oUktW0FwXtg7GLNhbVoLlxuAQYcs6bfugO1DC0CTYSAgjWbYuf/QvFm9EvP
	vY5//8nQiA==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013062.outbound.protection.outlook.com [40.107.201.62])
	by mx0b-0014ca01.pphosted.com (PPS) with ESMTPS id 4jta214nvx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 27 Dec 2026 22:47:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cnZvwZewja5Zf3ftIe3Fic6gm7J1m4GIdHPZ+pyaNV7OWJ3WIxmR3t5vj0uBcrVVHoCpa1z1e+DONf3eH5e6k9w5afBfFBL45E1N3g6V8oVcnZ1lNaY3yRnBBKaF5nX4XDGmQNBcwQfXKFKNj3MBj6guqx5QzAKqtFdjENT8GBF1/WRL9SY89od4gjPg+11gKsQqxdZawblKuthipCtcKyXGpRUcjctwLil2nR1h/PwV1FM58KdP+R9rGOUhw4D8qBhV/+QA1x4Czw0DcVe4ZxLrDgrFcyYgGB9Lfa4pbaMxkqBzxg55QYlUWqfJdGfYWDB9Lfvr2e1+mllOtnM+tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z2WjVyE34E1s6m4VqFaDg7MIzwsgJrYmuYf0ZsJEHXU=;
 b=krslGmMmaITg3yKny5u9Ay2NA2AHdarHXCbUsJnBqFXHRenOlR/itt3hKgNrPCdHtSGfcitBrKN2k0GZ7F6/HQbed6mJCiNUAE0Vp3ef6al1IXvCuctz6Uhc6VUlGrEGs5t6vNMRmnfG4/Cnw+IO4JRX0B5mr9kgVPoCFSEFL8XD0+CuDX9DaE31xgC8voo0DAeQ5ucPV9bqj5L5BgDle3ykA/ZoeRiBA54T+RwRbjwISD1haalen4TAP5M5bPVbr3+AAVl85wS1f3+QSfsTQ9COd2hu6/GiTGxf3Gkx+F5Hm2bK/Tmu93xR6UgR/hwg8Y93nBEDIa3o7AVyBV4oZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z2WjVyE34E1s6m4VqFaDg7MIzwsgJrYmuYf0ZsJEHXU=;
 b=9Kbuf5PduiAmFz51bF3DOH5QJSTUZA9Aw2aRtXWrJ3xwU7fWYmqgPkhzl+mnhd58jy8NpZaBx0uRVTVZAViziR2+zn3F8awkgT01LT87gvFg22dncN2GghF5f+uwkWSIlhG+pSU4wF1k3DCSEJ3AxtGqpXKAFkrZQ3fd1hdxL8rfv0YXV/s0iYd5RSAnVdk0FIpwluEbX3GNThaDpGsxfPKZBaL54kS/UOoAaTIAAcpyxjBVB0YRWRmzga3G+FgGu9F5dqHifP/uGfBEIC4Xzv5oH5PPSVnoi43/3dT4csvkXk2Cgjcjs/PfuDBmmvgBsrKL4pBR0U0K9We4wsJhbg==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by BY5PR07MB6885.namprd07.prod.outlook.com
 (2603:10b6:a03:1e9::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 06:47:43 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 06:47:43 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Yongchao Wu <yongchao.wu@autochips.com>,
        Neill Kapron
	<nkapron@google.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: RE: [PATCH v2] usb: cdns2: use 32-bit write to disable ep_ien in
 cdns2_quiesce()
Thread-Topic: [PATCH v2] usb: cdns2: use 32-bit write to disable ep_ien in
 cdns2_quiesce()
Thread-Index: AQHdlUm7LC5aGdwq/0uxue3hCMdVXrdyA9JA
Date: Mon, 28 Dec 2026 06:47:43 +0000
Message-ID:
 <LV5PR07MB11354E2013DFFEE79E288F015DD22A@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261226145912.1347188-1-yongchao.wu@autochips.com>
In-Reply-To: <20261226145912.1347188-1-yongchao.wu@autochips.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|BY5PR07MB6885:EE_
x-ms-office365-filtering-correlation-id: 7ab8fa9f-9003-4fca-61d3-08df64ae7951
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|376014|1800799024|366016|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 5L3mPXQXkpLnZ7ne5U+h5r3vcn8O+JUUXZG9K1YmAsZbl0Ml1I9Swc8l/xCneOfCWff20vXuP388UqHNgL7KmZHUAMo+t2o+8QiXgMprBURDaIrTymWzTQd7z9KjBTpEvczFUKP5K4Whmva/5MRf5yPac7q5EFkehRluUSDtqi0tk76y0hHg/UwYn3WH7f+jbgAZ96uEeoqm+GcNpXgfj5unkTMGq6VFxP/MDti7KVzqHu/82yKYwvU5Bvm1/DaHefvKo8pRovyjVk8sQqXRavAif/1ZrlSokJCrHCQ/Sn94xPh4mdMKuxsXfrqN9K1D1a8xWbu0ZhpgKXhLWi5u82Zs2iXZZ+5eC9zunaAX0e+WLMYxEbw7gcoZ09GqIBSIO/DnDg+PCRY25/wzTQxu3we/s2bnDWrHPeKfgWyoF45w2HCY2kRR8MlgQova4fdBA9MZbzPszT7cu2XnNg7L8dDmtRZLhb6CTdbiJj8LbiYghWEPNkY5ktgrCsB2fpeBrutXql8sOlEPpq9Y19vgUAe8rdrxDR3FsHEVSFjnoRmhVVAakeuIabdbHJClZWJk+pyByGyHUMIkfPsjg1KF/+fgVIR/ylUQefm4tm0okTUAMP4yTf8fbBLwuHiyQno6ZFbhaYW43l0udlswRzPaC8vIABVyFepu7PKMPkiQV/2vkCsDas30cCQh0vJEgomd2lWeM3yRPdsfmh7CheGTX+HZqpishlsgMBFky+N6vrA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UjZSbnNnQ1A0YWdqcWVaczExYUdjQzN2WlJlZ3NibGwrK0k3N1NSK3UwR2Vy?=
 =?utf-8?B?NnJMRHBVa3U4MXA2eDRqZ0V5dVVoWWxpWXdXcXRybzEwbVFYdHpyVVFmTGVF?=
 =?utf-8?B?NTErWWxZS3dVV3doaXRyV3JrYjJrY2FoSURPeTBlL2NDTHRrdVBrYnRQNFU5?=
 =?utf-8?B?T2lGMitFcTZtSXFaWGw5MXFRS1pqdElBQ0JWaUgzQXI0RDd4ZXZnYTloZXkr?=
 =?utf-8?B?bmJiY0w1VmY2ZUpYMXlJenVDUEVFQkhTZ1ZJeTBWMFhUZm5GOXFQRlVJN043?=
 =?utf-8?B?Z0F1VTU2TXoycUMrLzIyWUxPakQwZVlMbEp5SWZUUVJKemdkWjIvNlUrRjNp?=
 =?utf-8?B?Y1oyTnRoOThSeFNJWWwxcUxQOWJJbXloRmlhb0dUSFVnSE0xYWNFUDc2Zyth?=
 =?utf-8?B?bUU4VzRHWTgwWWtFWnVmcTFMZVBzMk5LeFF4N09nZ0djS0FQRldjL1U2dUhF?=
 =?utf-8?B?TWxHd2ZBOTduamVMMkw5M3ErSld0czRLQUdFR0tYaU83VDNGeHpWemZpdld2?=
 =?utf-8?B?eDdFbTJRODc1M3o3eWNXZVA4aEFRc3FUU3dkemIvU1krVFRlVDNLeXdMbnl2?=
 =?utf-8?B?UW5tK3hnejZuY0htWVM5SjFtd1VvTlczZzFUZGNnU2x0d2dmZmFZd2JkZjlq?=
 =?utf-8?B?MEh0T0tlVnBvSHVTNkpETDgxTi9TRFBWVmhQNWZRV29DNVBxd1N1eVJWdERn?=
 =?utf-8?B?MkpEd3I3eTFoSkE2eTdVdDBENHFsRVdrd0Z1R1pwNllkVkZkVjdKcGdYbGwy?=
 =?utf-8?B?R2FBWks3SmpsSnAxc0tpaE1BcHQwbzNNYk1GUjZQVThzZTliNURkNEJwSXFp?=
 =?utf-8?B?Y3NtYTROdTBYTS8zcnFhdFdBalZ2MHFldzZhZkNqZWNqZzJYMzRFSm5QY2xa?=
 =?utf-8?B?cE5GN09GM3REZXFwTnhwYVJNRFNNOHpRRGJoK01CRzlFaDV0Q1hxK0E4eE9L?=
 =?utf-8?B?ZW1UaTdObjNxVmkxZE8yTVdpQ0lwaVBoSjc3bk9RNjJ1RHczbUpPMFJPRlBt?=
 =?utf-8?B?c0FCeWxGQkFSNEhUZGhIQUV3a3plelNKQnNMdVdwU2N2OUpVcGYrYlJ6bi80?=
 =?utf-8?B?cHJWYWQ0aXZ1QS84SGEvdGd2Ty9OOGExVTMyN280RzhWSUVPWWNuUEdqUCtD?=
 =?utf-8?B?UWhOaFB2ZTRjZWg5bjdPQWszQnZaQ1Vqdk9CSTZKN0Qzb2V3RnUwU2Nxei9a?=
 =?utf-8?B?QUZZT1FBaXNURURMZ2dyWFFSVHVudDJ2b01MZWkxbm84VnBFVVBTWnVhdmpt?=
 =?utf-8?B?a0dMdE0yQy9kaWJqb3Y1aWJOTTJJZm9iSlFnZ3BwZS94V3FGTnFNMTR3cTg3?=
 =?utf-8?B?UVUzc0Q3Q0pwUzlrLzNwcnAvZXAzeHhoMi91dlhBb1V5Q1FCWk9JMjh2TGFP?=
 =?utf-8?B?WSs2ZithY0NMQWxGTHp5VDFGRWxoL3h2WDR3RmRNcmJ2a0tGZE43WUhtWGp5?=
 =?utf-8?B?djc1azVuNWxSQVlUSWtOdlVrczlwZ21lODZhY0ZtSUdjdXFocVdKRXg2SVpK?=
 =?utf-8?B?QUVZZnZUK29vUGw1Q3hFN09lSUpOOGluMVpGQXVqL3lMT281SnlYemhGWGZR?=
 =?utf-8?B?Zm1ONFVkRzNKT0RTTWJOU1RkUEhyM0lMc3RLTXByNG5UekJ0TXZadFhaUUdH?=
 =?utf-8?B?RXIra1ZOTFdVMTduZ1E1ZkpFbzdzYVJTcURKSU1rT0NoNmhXOHpZY2loVDBW?=
 =?utf-8?B?NXFVQ09DdXYrK05lcXZ6OE84b2F3bTUrWUI5YnM5VVhGd0ptb0ZnMEg1RmJB?=
 =?utf-8?B?WEY4SEY3SEl1S1g0UGZFVEcxN3VyekRhdHhVOExNQWsvZEhieWM4MEd3OFhs?=
 =?utf-8?B?M2dyTjRxVGFmTmdaUXVHOTlyN2lRV1VQNmJMK2Mya0dTY1BqVFhqek0rTkRo?=
 =?utf-8?B?VXFaeVRHcDhwL0g5emVheWpVOHBSb0JkR0REZGNXWGdmS0hjcjdON2NZSGlm?=
 =?utf-8?B?bXhVdW9OUWd4OWtCZTJTQW9lS2tFcFhkblJnQXB6YURZMFFQYjlyRUxwbmUy?=
 =?utf-8?B?NnBJUjZ3a2VXbFY0MkV0cXBlcElmck53aGM0d3JPOFp1aXNWalh2S0hkK0ZF?=
 =?utf-8?B?RUw3WC9VWk11RGRjcnFRamhIS3J6emdpRFVtT3FzcWVxa3BZRnFHOUoxL0xY?=
 =?utf-8?B?V2hldXdKNVFMa0JjK1VoRVRGRGozYXNLZC90WkMzN0VxZE9WajcybU9xRzFr?=
 =?utf-8?B?dEFlbDk0a3crRUh4N21VRkVqY1pVT2JxYytSdm1JWm53eFlGdmE0MmpNckdS?=
 =?utf-8?B?b1hnZVZTMXhNbEZFSy96dnJiSWZkTGRXb0NkQXNNbVlDU3lDSVpIelNkS0dI?=
 =?utf-8?B?R0U0SHlUaVRPazhDVG5QZjFHVmlZWXNxUzFsaUZPUXZDYWRSVTdEUT09?=
Content-Type: text/plain; charset="utf-8"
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
	kpvPRckaz+lwV5W8dkNegOkO1YlqDa2+hsQvDI4KejwxZ3eOzFrGl6Kn1ClL+5jWKqclQvfLwDAYBGhDjEb1lNzvj/g1mVeFMe0vmseWi9dnDSNTzWuN1SsEbKCvuaQPzTrSqqMZtydGeIUVfMeze7fu3IRIUeTDxQrJP1Eky6Xl/19Yru1mNXm5hbyUOqJZNOfXBR+0JBFEVWxTMMcGTo9nxOCjqn1d6ohRbkUuNJGnPGJZMhMnUYgUwt+Lv91V48RZlUwsyjilpfu7/m9/cI4CaNIqAVp4rbep/D+Ca2o5sLUl1U3tS2HVfdsIYvPYncPRZGIrnhx4cs2gvfckYw==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ab8fa9f-9003-4fca-61d3-08df64ae7951
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 06:47:43.2224
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pKfbp9ppRyC/sQ6TLVjm5K1ZyTLozgEm2ksFAUfeK1ZcD9fcN7zjpAtrhvh+Fopb4rJb8MVRu4kcqy2TckrLFaWaKb9gLDS1+Rm01V/T4x4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR07MB6885
X-Proofpoint-ORIG-GUID: Q9mcURM64G4usO02_MNhV9iZVDG6ENGc
X-Authority-Analysis: v=2.4 cv=AZEkjHXG c=1 sm=1 tr=0 ts=6b320613 cx=c_pps
 a=2HCcruDS7e3rZRcUQV6B1Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=tuMieXAyK57eGGFK7xkD:22 a=VwQbUJbxAAAA:8
 a=qu68bWSyAAAA:8 a=Br2UW1UjAAAA:8 a=YYp7H2vBKsdhForvuZcA:9 a=QEXdDO2ut3YA:10
 a=rzdfeMbXz1BmwJd4iowZ:22 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX0GzjBFendrHk
 sqN1phrTs+mtkh+waYLIp8DV54qoeq2qjfAkj+RgnluKhJ7pzazEIYDKY/vZEMawoQsMALH/y6O
 l8hMQ+Gge53LoHUtbTuM4yZ0RnIAW54dLjldIro0Rg63VLSsnzej0CfqCp2mwY3IMxcjr7MaM61
 jv/hDFPSaqBf9m4CYJZumyRr+rebUVz2WRXkm2KKZCnGgvB/k33mINDjxN04JGUAm2bJCQbXA5X
 VNVf33q974TCuQ8s69gfskW0zIjx6C0QtZCdH/7sgVAmqA1UkVh8El9Mitg1tGOX3E3n17LnuZC
 gBDZL/v3+O1CFMU7FPbrBch4WIzLO2bzCxtj3MMV1DwxW8bwCJXEDEs6S81JNVfkaTxNqftmBNP
 yQThZW1D2fYd0YyGk3NpLofRe/YVh/hMqHyhMNbN8JD2wYRMwt8Vwxcu9nRDCTG0d77QskbBclZ
 M1NKmqRQZt+1Gk5Xodw==
X-Proofpoint-GUID: Q9mcURM64G4usO02_MNhV9iZVDG6ENGc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX9w/K/iEDlKWt
 jBCxWuVFaqiv4s7fDIAx1/nudhomKD0ewp6FJj7R9C7mkdH+HA+jzF6yBmET0RkWulRhfIZL63o
 yDBv6QQcJnC08hN+S7QAQdOxiu5wS6Gj0x8Tz7uYBHitfbjwl5UQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 clxscore=1011 lowpriorityscore=0 malwarescore=0 spamscore=0
 suspectscore=0 adultscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280025

PiANCj4gZXBfaWVuIGlzIGEgMzItYml0IHJlZ2lzdGVyIHdoZXJlIGJpdHMgMC0xNSBjb250cm9s
IE9VVCBlbmRwb2ludHMgYW5kDQo+IGJpdHMgMTYtMzEgY29udHJvbCBJTiBlbmRwb2ludHMuIEEg
MTYtYml0IHdyaXRldygpIGluIGNkbnMyX3F1aWVzY2UoKQ0KPiBsZWF2ZXMgSU4gZW5kcG9pbnQg
aW50ZXJydXB0cyBlbmFibGVkIG9uIGRpc2Nvbm5lY3Qgb3IgVURDIHN0b3AuDQo+IA0KPiBVc2Ug
d3JpdGVsKCkgdG8gY2xlYXIgdGhlIGZ1bGwgMzItYml0IHJlZ2lzdGVyLCBtYXRjaGluZyB0aGUg
cmVzdCBvZg0KPiB0aGUgZHJpdmVyLg0KPiANCj4gRml4ZXM6IDNlYjFmMWVmZTIwNCAoInVzYjog
Y2RuczI6IEFkZCBtYWluIHBhcnQgb2YgQ2FkZW5jZSBVU0JIUyBkcml2ZXIiKQ0KPiBDYzogc3Rh
YmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBZb25nY2hhbyBXdSA8eW9uZ2No
YW8ud3VAYXV0b2NoaXBzLmNvbT4NCg0KQWNrZWQtYnk6IFBhd2VsIExhc3pjemFrIDxwYXdlbGxA
Y2FkZW5jZS5jb20+DQoNCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9nYWRnZXQvdWRjL2NkbnMyL2Nk
bnMyLWdhZGdldC5jIHwgMiArLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZ2FkZ2V0L3VkYy9j
ZG5zMi9jZG5zMi1nYWRnZXQuYw0KPiBiL2RyaXZlcnMvdXNiL2dhZGdldC91ZGMvY2RuczIvY2Ru
czItZ2FkZ2V0LmMNCj4gaW5kZXggODcxOWYxZjg2Li45NGRlODMzMDQgMTAwNjQ0DQo+IC0tLSBh
L2RyaXZlcnMvdXNiL2dhZGdldC91ZGMvY2RuczIvY2RuczItZ2FkZ2V0LmMNCj4gKysrIGIvZHJp
dmVycy91c2IvZ2FkZ2V0L3VkYy9jZG5zMi9jZG5zMi1nYWRnZXQuYw0KPiBAQCAtMjAzNiw3ICsy
MDM2LDcgQEAgc3RhdGljIHZvaWQgY2RuczJfcXVpZXNjZShzdHJ1Y3QgY2RuczJfZGV2aWNlDQo+
ICpwZGV2KQ0KPiAgCS8qIERpc2FibGUgaW50ZXJydXB0LiAqLw0KPiAgCXdyaXRlYigwLCAmcGRl
di0+aW50ZXJydXB0X3JlZ3MtPmV4dGllbik7DQo+ICAJd3JpdGViKDAsICZwZGV2LT5pbnRlcnJ1
cHRfcmVncy0+dXNiaWVuKTsNCj4gLQl3cml0ZXcoMCwgJnBkZXYtPmFkbWFfcmVncy0+ZXBfaWVu
KTsNCj4gKwl3cml0ZWwoMCwgJnBkZXYtPmFkbWFfcmVncy0+ZXBfaWVuKTsNCj4gDQo+ICAJLyog
Q2xlYXIgaW50ZXJydXB0IGxpbmUuICovDQo+ICAJd3JpdGViKDB4MCwgJnBkZXYtPmludGVycnVw
dF9yZWdzLT51c2JpcnEpOw0KPiAtLQ0KPiAyLjQzLjANCg0K
