Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622527;
	b=rgVSJRA3dFesQu1w3dd0pAB424l3v4NNnJbF2uBTbxg6V6zISAlxXSbI2gepSIstMJor
	 DUvan5NRnlK+nqZU5KQ/z1N4mjzdTtUmXjFCb+Sai74vZeePvpMqyb7bqBwHt1mSvDw9t
	 qfRQYKORqjSMoqhAUsHbMIxtBOr5QWDsjXBJ/0dH0ZdCEO0YWND1AuDOAOAP+5brtgSCi
	 h1R/KbpTgIhCmbrD5O7GjLEiRhLmTNErLT3mtEkGqlTiT13lCwRJMBCbas6J6615KGUSS
	 KZ94dhHCWxTsMSRSj+wvUElzodMg9Q1sgwvDb/8ZAfnuggghElNnUZN5zzUOWgpiRzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622527;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vJIE3+PpB0gW/l21gPDSvPwZ9DnxOXatRPKWjlbp7dM=;
	b=Rqr3Ntg3AFwPz1AD314CNAUqtGpXlW4FIALrEtE6T74RsZkcFIOSZRFiigrJg6yyBexu
	 SEcUk1rzcjOSyFWc6w6M+tGXLZlvRnx3xVCIOiays++f9ku1E/E1e5A00jscWu0SV4a7/
	 DCfpZ8XUr+5Ck8OqIs7kF5d3taGqNW9axwktzolzReccbdnsrYBuYi/Rc75AIu1rCYBoN
	 ntRPiIapDxR/1slGy4KAx7WTtViHnPFJ7nAGZdmBEbM509UFcRUJpC30ikdiDo01H2qeL
	 1TEvdG1fsxNBibWOBu8gJqAoOqa/M+gNt020rm0vM1uvA7n1lI9xtoZg3Hyz5s1Oo8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=S+lzXcqP;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=44loDFI4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com [208.84.65.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6220606A330;
	Mon,  7 Dec 2026 05:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6220606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=S+lzXcqP;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=44loDFI4
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
	by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73RZq3687642;
	Sun, 6 Dec 2026 21:48:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=vJIE3+PpB0gW/l21gPDSvPwZ9DnxOXatRPKWjlbp7dM=; b=S+lzXcqPZakg
	FKNGBN35Rrlm7jD5NGEeoDF0jkBlT6k4/n0afU1zoE4qZqwqRhyon8q+Wzm9y2h8
	cW4NJCkirM/SXADYYrc27/EI42S3+pjUZXxsq1+5xUTKLQLRD+tJ8GFEGi7y2TGT
	chfkoNYy39GiT27iR3M17zo6704THA/OsDV3wYt7wDrHKiGcvvaHlGhvNid7nJcf
	SALw5fqKeAm7vtZeYk83YhqU0nUrP/mdYUTtnMWK5dNcVegQfvdu4CAt1qGXHpd3
	IDEkVJLcqYukANiC45RvGRwx3S5DKKEn0tEo0AQgec1rA1rN2X9d9zos5E3njzY6
	4SSkDdY8IA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010032.outbound.protection.outlook.com [52.101.46.32])
	by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jcg1wx7qe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 21:48:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n2N77W6KxuOclGkH2rCmpjBfga9iSJHbrTzMthsQscC0/B7eG60XkkrEEwWzEwzhL/xMSWuslyaUjmzZpM1gXmogpuPP7Q7TcSwFQJ8T9FaagDKzGEzEIA7ihkme0Dy14JX4lcr0FQnvaK2BZDfrXSGe46b66NoR94o6oagPa7V4hYhs0w4wcWgE8d0vm0HzTGOe+2IV957zVdTJYugs16EXqn6M16RrjpY/H25/uJvfEXR4pO/lOL6kkqNoX1IszGReE0DHWF9CrJTl54Jf65A33PGOMVgVig2vZ1l7kEI2B6TEsDQIKWydJFH+FAikewcdxLAyA+lKQsC+eAmvew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vJIE3+PpB0gW/l21gPDSvPwZ9DnxOXatRPKWjlbp7dM=;
 b=A8NimUlBfAHZO96X1wUBBPT82QnoqtcoDrfgaDDlZDUhXN1FlbGNAp4BpqbCzIC8lz0Qewv3XYESnXQfXoPY1o7+omTNOBQaZTU907c8N1XKcWtxjmMZJ0dsXTh8IHR/U58H9dYyITD3DGbuQJgTAAzDXnzTHjIR/6yq9mEFp0+dg6dqXXGIQN95gAOgGGxzWMTIX/72ZTcIfrWKYWL+L+TmbO9rPTMf/tit3F1ddkmTmt+PaqO0UgDqWfTyrE777DFtst4T+F+VrhKFuO3j4UXUMPyBHwW0VF0nzT8msrcLBUwNUeVhrW4OSs9uY2zIIueLbec6KcxX6PWF5CdH2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vJIE3+PpB0gW/l21gPDSvPwZ9DnxOXatRPKWjlbp7dM=;
 b=44loDFI4c9dHwzukvnJ4VnuUctdCnu1wJeRuwdQQheLlGpWtAHUr7poCFWHFw6sDxuSaFz1lLG0ARt9clfrA94FNjPAbPJzW8QRNZoklxof6aQgPZaGiO/1KLwI8oCYHuFXoUfoATWds+49FSDts5tFd7/jfmhJWFVzhjEHfWnz7XdZnCQ8MmADLWva7iLSAXBQD2Eh2cfT6E+/9/vJ2Dg9oMcgwPQa6zQE11njJCruQ1zWytzQ49ObUrp5oDh616RxfRtU6ZpOgMaA4NBkORvDoJSlLMyc4MzabVCoWMj9pp0nfUq//JmnZhdrNGe0cpajm/X+jHG3zpnZU7omdjw==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by DS0PR07MB11000.namprd07.prod.outlook.com
 (2603:10b6:8:201::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:48:37 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:48:37 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
CC: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "peter.chen@nxp.com" <peter.chen@nxp.com>,
        "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] usb: cdnsp: Fix potential ring leak on stream allocation
 failure
Thread-Topic: [PATCH] usb: cdnsp: Fix potential ring leak on stream allocation
 failure
Thread-Index: AQHdhSMcuXMiJ0XHTkmNRyFi5mWMqLdREpXQ
Date: Mon, 7 Dec 2026 05:48:37 +0000
Message-ID:
 <LV5PR07MB11354B12D5798E4C4F2EE3751DD572@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261206014241.3413283-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261206014241.3413283-1-202300460064@mail.sdu.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|DS0PR07MB11000:EE_
x-ms-office365-filtering-correlation-id: b5d22bc8-ea0c-4e9f-3b82-08df5425bd3e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 wy93Utz4tP/71Gzv+Nc83BmxOXhLV2iE7kn2kF1DmZrf9zUaQgS+rYi9c1g60Pw74w9X6xL+HI0iE+yNb7isllb/DUKBkPT8GOP6slYRLQgcttpmBRta+PnCzrNTtsmE89gxEobkOqe73U3IvIg8wdwMa6AUTmSQmb/+nIFeHm2YbzHmhx7pB4i4UV+VulMSRdDZEflzHGg/8S+/lTu5wadlnoVqBRG3i/skmDd042oGuhDMFP5ycYAlOZjvx1HOE13jHAwHD2wizzSxxMWP6xsLpJExaUJVUgRl/zStI19E/p11S4/uDtb8IH+HKs8luN2qCz7mroXd8KcVNzHXSzPG/yrIO4z+BQwyqrg8uJppnnxT61HqW/J09AJlX9D5RbCEjIafpsBrvBOxYE6UcAqXTxGVhovL50zMGz5ddWj95xqQGKMLX+TNOq9fLU+3Pnh8y4G+8zt+8diBtffOwCEkE1uAz6QyBmh31wuP3GU1iVm+B5HuHnptrmlExOZnqfd0Vo5WeQlC1xVTl+OfKT1cnRTokiAjfp5gV29zWVDadkyai+ZbTq7NsDc1hc+k/KicvNHvS361Ue9GsaDsjLbu2JKKyZhtrDjiQw+S78AbKk3lyOexwdP/E4KTQiWrAe15hYaWulEtxTnKvcEZ4/vcOE7s3aVUmFpNRujdonmUokBxpITOrMTZogpFC6U0+qnXIETVmo+WwI0NZWBAtgveDVpbPq+lUKsz9J0Bbx4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QmljczArcWp5TXpQNUlJdjhzNXpnS1lBQzZ6c2RDSmZTcDlNendianU5NUdJ?=
 =?utf-8?B?N3FQTzVVd1ZRdUlDSnVJVUh3NnpuR0Z4UmhVRlZuQW4zVU1WOEVEdXpOS1Za?=
 =?utf-8?B?NWVvaXM1bjRqL05kczd6OU45bUs1M0wzem0yQTVVRGxDUVdxZXB2NEFUNklQ?=
 =?utf-8?B?UEd3N0FHdFNhUGdZRTNlYkx1R2dKZ0xJa08yOTQvY0lieFZTOTlRc0srck1h?=
 =?utf-8?B?cmNoaGI0UjNabGhoWHlOdHZVNmNpM2VDYVlvdVpUS0t2bGd6eHZTSE9jSm0r?=
 =?utf-8?B?MGk5dEtlZFY3ZWFnNzVnU3JHUkRLRm56N21Wd0lUMndzTTRzaFl0SVpTY2p3?=
 =?utf-8?B?c1B0VkhiYWlZM2VIQ3BlSXA5eXozYVIxUldIallPNHRPT0dwSGphcW1QSUEr?=
 =?utf-8?B?YWhGb0dzYUV3M1Iwc2h0TE5HWWdCR3pENEtnSHVhTDlrUklXRnNKSXk2SjdI?=
 =?utf-8?B?OHQvRVNxZGtOaTJER2lsNTY4RWxUU2hvS0JMOFdVTkFscXMrOGxCbEF2TEt4?=
 =?utf-8?B?WnNqK3hma1hlc01tZFdDOXowWk5ubUsvU1BydTVPbE5NT2xZR2dTTnhNdW4v?=
 =?utf-8?B?WTdKYlN2OUhCL3lZRGk5SjFJaDQ4TmhobDBnUUpUc2p0QWFteW5mdmltR1N0?=
 =?utf-8?B?cFpQSVFvcVpmM0ZvQjNyOEdIZEltTWVtL21UR1YyenJMVkVXU2FUVXUrV2pp?=
 =?utf-8?B?WHhJZkZRUngvRW1MOEg2aElIMFNXNThGZ2k5bm53VFlLOWR1QUFpUERpcmFI?=
 =?utf-8?B?MEQ5Ylhzb3hZNUJwZnJGYzZpdi9NM0ZnL0pHRnJOMjFZeEFiRHY2KzhlT1hh?=
 =?utf-8?B?R2FlTTV1WVVuMlRnMUZvL2pyc3l2NmUwTHQyTXJ5VkpIeWo3VDg4YUhrR1l1?=
 =?utf-8?B?UVBwVEErVlZjT2hxbzgwVlN3Kzc3SzFBK2pVdW1BbFJ4RGVzd0hOdERqcEw5?=
 =?utf-8?B?ZTZTcGJZRWVidFBBU25sbElwbjhERXljZkhuZ2NHTldDMUxLS0Z1d3hzYk83?=
 =?utf-8?B?NEozaVF4dzVXZmc1WVBJZHZUVUhqYm10U2R2eEFxZTdmNXdYNHRKRHp6c1JY?=
 =?utf-8?B?UHJvRGhVUnlYblVqOTRKVE1sTkE2YUZKZHlYM0RrZ3NybW5mdGFubm5pTkZn?=
 =?utf-8?B?TTg1UkRwQUFzZk1UOWp4Q3h0bXlCcFVHOW42V3BPeHY3cW9pVWxDb3psZTdG?=
 =?utf-8?B?TE1mSzIxOTY3T252SnNDbXdvMEdHQi92SDhCOWFuZVF2bWU2dUh2RXlYK3hl?=
 =?utf-8?B?YTVQcllERFg5RzYvWU9FUHdJMHZIVTZwMytMb0dlMERmZ0JzeHBzaWwyVGoz?=
 =?utf-8?B?M2IxRlNYL2d3SlNiVndaei9obk5RTk1reVgwR1lCNU55VXBsZlN6VTM3QUQv?=
 =?utf-8?B?RG1Mb0JqMy81c1M5ZUE1VC83SjZHcnhsTHpZNWZKK2F6ZEdoTjhaR2IvdWtD?=
 =?utf-8?B?NmlVS09IdnJZWGFGQmNiR1YvRGpWR0Z4dGdKRjBMSWdLR3VsanMvVUw5ZGg4?=
 =?utf-8?B?TzBrRXlDWHV5NjBwcStrSlM5VGU0UGxWWjRhbmZmUytrL1pIQnBaMHNFd0c4?=
 =?utf-8?B?NFNPb1FuaFdlendjcktTN1hEUzJYTHVIeUdNaEtxdUxTZmFtc3IvL2Q2dDFo?=
 =?utf-8?B?TWZRQXJjU3VDcitJUzRtdEpremNMVlNzTWh2QVNXbkNQcHhtMGV6UkVRclNF?=
 =?utf-8?B?YVhYRUl2UkZuU2FUUlZDUTJ1YXRpTkV0NjNGeUNKaURTTzNlMTdreEt5QzdK?=
 =?utf-8?B?Rm9BZFZkemdkWmhva1V3RTg0UHJaSkVJaUJRRzJWWHdzK0h2cFk0blI3YUI0?=
 =?utf-8?B?TXkwQ1c3Q1RUbGFFUFZEY0NMdTdrSnBmSmV1aldwNDQ4SzU2bjhlU1JMcExF?=
 =?utf-8?B?eTJ1NzB6OThTQ0R3MGwxOWR6cGRKVGlFeVZWYVZZREFVSjR5aVoweEttTU9s?=
 =?utf-8?B?SnR1U1piTnlIM2toSUhNZWRWNnVtM2V5bDdjRGx0dmRiWHQzeE02Uy9DODhx?=
 =?utf-8?B?ZEM1TGtkQlVibTJJZy96RGlpbG5rdUpuOVdqbFJubko0aFhVV1ozWmxNYTZs?=
 =?utf-8?B?OWVzbUg2NnlGKzRHZmxNSE4vSDZNeEx6QVdaWEFvckEyL1pHVW5odHJ6VG11?=
 =?utf-8?B?TGp5eW1UeGl3S1RlWHNpU3RGMzJrck8zcDNjK25ob0dJMzVwV2oxbXd5ZVYw?=
 =?utf-8?B?dk5IN251NStzMDlVNTJUOWQ2RmZtc3JkT2JQaUM5ZmxGbGV6dFdhSytXa1hG?=
 =?utf-8?B?QTVnU2RNZHJkZVBUMW9WN3RQaGFveDdsNlJXVWtaTFdjcjBXUTVVbk1wWnpE?=
 =?utf-8?B?ZmJuWXlHQ3pZci93MnhTeUJmNktDZ0dqekVVS1hpVWo2VllWclFUUT09?=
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
	OBn+K1NIOMZfqP+GGMUuJzYGQ3eNqg4QclwZ5Y3GW96cS9Vw4RBviMn2QKgs7RiA6gXNqhh1hrBoN8CoxiDrTSMFcIM3sbkFkJvnoXfTHoDZXqj7/mgNbBsAZVu6ajjiSeR0cysdyVFB1Nls6Az4mLD9EFYzZxkqzZYZoIU/d9FTyJwOuHRNym60kUCQhJp5vhLcGLE9tk1IzYBA75VKxCVSosbZV4TwqIsya2V7rH02wnPt3d7mCtfsEiOB+fgTHWLMvju9ydtVqDv2sgqDc7eJnrHvU2edRfbYOlyYoztkR9CnFIAQ+DxNH/Bx287yrRbWezdLIUFYKAFOJzS5hQ==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b5d22bc8-ea0c-4e9f-3b82-08df5425bd3e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:48:37.5278
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YKiCrDy34pgWqgqAyKXecnCTDFKPhkx+zoJQefPrBZrufQ3UAM5eB4r3Iz41cj5dcbT3TD41w5RVQf0hZDib3GsTRulBliVYUw1BifJBzio=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR07MB11000
X-Proofpoint-ORIG-GUID: EJR95SrEMJ4DmINeauoJwDWvO97-11IL
X-Authority-Analysis: v=2.4 cv=QcLzLcbv c=1 sm=1 tr=0 ts=6b1648b7 cx=c_pps
 a=aSTqfDprWv2neSIyXEkWYQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=Br2UW1UjAAAA:8
 a=pfbvUv1nGpQEFYnx60oA:9 a=QEXdDO2ut3YA:10 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfXz8P5puj8TePm
 /w0pvxrFgxuJu2Y2BX02ApKaJqCWMtBASOmwM89A2q+e6euOM3bHl6iJu4r2bz+QBrishLGo8Cw
 pWnAtWUp3AIc9UxD1m2lsZaQMGH2Qj7H7kHV0W1ncNml8fUkpVTq
X-Proofpoint-GUID: EJR95SrEMJ4DmINeauoJwDWvO97-11IL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX67vn+gIB00tx
 OfTuwJefGceYem7ZvVv7PyVAtopawNry5YngC0GqU0x47KgXcYZa4YCawymFvGCbSHjGLmr5Zbd
 njwvHkZMGYqC5UMj7D3B3/aGdme1zhXfqRx46LgSCziTJYQ4ZrxJSJvqQLpwX0/e5EyynVhN7/x
 JP2jVA1UNK7j7KL/JowDr7EaKWCiCW7RdXU2zLfllQTVbrIwmagImv+sEzAGw+jGxfO2liZV1/z
 kfMjicRqWBGgr4shYu+eZQHvhTuLRdeH1zXXERobXSOL43OvEsHPY5wPJCBl3zuhm6e22sw0dlF
 5RUrY/yq9KQfBvlHydHWeZ2OW2op9nD2BYRJ5wroFXgA/bg+8KT6ne5bgLign5to6ruKbTojSza
 K5FnxJf/khleSP4cejlL79EWwsTyvaiQKRzMLZETXXcVQshOAJ3oQf35Z3fyU/k6KLTwbP1vjM8
 KukxxNphGLMJ6BPE64A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 adultscore=0 spamscore=0 clxscore=1011 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070012

DQo+DQo+RnJvbTogVGlhbiBYdWVjaGVuIDwyMDIzMDA0NjAwNjRAbWFpbC5zZHUuZWR1LmNuPg0K
Pg0KPkVuZHBvaW50IGluaXRpYWxpemF0aW9uIGFsbG9jYXRlcyB0aGUgcmluZyBiZWZvcmUgaXRz
IHN0cmVhbXMuIElmIHN0cmVhbQ0KPmFsbG9jYXRpb24gZmFpbHMsIHRoZSBlbmRwb2ludCByZW1h
aW5zIGRpc2FibGVkIGFuZCBpdHMgcmluZyBpcyBub3QgZnJlZWQuDQo+DQo+RnJlZSB0aGUgcmlu
ZyBhbmQgY2xlYXIgdGhlIGVuZHBvaW50IGNvbnRleHQgYmVmb3JlIHJldHVybmluZyB0aGUgZXJy
b3IuDQo+DQo+VGhpcyBpc3N1ZSB3YXMgZm91bmQgYnkgb3VyIHN0YXRpYyBhbmFseXNpcyB0b29s
IHVuZGVyIGRldmVsb3BtZW50Lg0KPg0KPkZpeGVzOiAzZDgyOTA0NTU5ZjQgKCJ1c2I6IGNkbnNw
OiBjZG5zMyBBZGQgbWFpbiBwYXJ0IG9mIENhZGVuY2UgVVNCU1NQDQo+RFJEIERyaXZlciIpDQo+
U2lnbmVkLW9mZi1ieTogVGlhbiBYdWVjaGVuIDwyMDIzMDA0NjAwNjRAbWFpbC5zZHUuZWR1LmNu
Pg0KDQpBY2tlZC1ieTogUGF3ZWwgTGFzemN6YWsgPHBhd2VsbEBjYWRlbmNlLmNvbT4NCg0KVGhh
bmtzLA0KQmVzdCBSZWdhcmRzLA0KUGF3ZWwNCg0KPi0tLQ0KPiBkcml2ZXJzL3VzYi9jZG5zMy9j
ZG5zcC1tZW0uYyB8IDYgKysrKystDQo+IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkNCj4NCj5kaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvY2RuczMvY2Ruc3At
bWVtLmMgYi9kcml2ZXJzL3VzYi9jZG5zMy9jZG5zcC1tZW0uYw0KPmluZGV4IDQxOTMwOWMuLmYy
YTE4ZDIgMTAwNjQ0DQo+LS0tIGEvZHJpdmVycy91c2IvY2RuczMvY2Ruc3AtbWVtLmMNCj4rKysg
Yi9kcml2ZXJzL3VzYi9jZG5zMy9jZG5zcC1tZW0uYw0KPkBAIC0xMDA2LDggKzEwMDYsMTIgQEAg
aW50IGNkbnNwX2VuZHBvaW50X2luaXQoc3RydWN0IGNkbnNwX2RldmljZQ0KPipwZGV2LA0KPiAJ
aWYgKHVzYl9lbmRwb2ludF94ZmVyX2J1bGsocGVwLT5lbmRwb2ludC5kZXNjKSAmJg0KPiAJICAg
IHBkZXYtPmdhZGdldC5zcGVlZCA+IFVTQl9TUEVFRF9ISUdIKSB7DQo+IAkJcmV0ID0gY2Ruc3Bf
YWxsb2Nfc3RyZWFtcyhwZGV2LCBwZXApOw0KPi0JCWlmIChyZXQgPCAwKQ0KPisJCWlmIChyZXQg
PCAwKSB7DQo+KwkJCWNkbnNwX3JpbmdfZnJlZShwZGV2LCBwZXAtPnJpbmcpOw0KPisJCQlwZXAt
PnJpbmcgPSBOVUxMOw0KPisJCQljZG5zcF9lbmRwb2ludF96ZXJvKHBkZXYsIHBlcCk7DQo+IAkJ
CXJldHVybiByZXQ7DQo+KwkJfQ0KPiAJfQ0KPg0KPiAJcmV0dXJuIDA7DQo+DQo+YmFzZS1jb21t
aXQ6IDI0YTE5Yjk1M2UyYTNkMGVhNWE4YzQ5NTFhMGFiOGYzMjcyMGM5MDcNCj4tLQ0KPjIuNTMu
MA0KDQo=
