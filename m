Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622182;
	b=NW+HUCe4Ly8b3vtaSDKMjdOkNg5I09XalRXyY2mMXLzIBAJuoWd2DKu+qgv19QOs3Upt
	 eEpOuOs82MkYs2GVMInidiYYNq/MI7bKpAHZ2NhW3qbpKql7kGki4p/K4oDuRr1sV+qMS
	 dyH4UYOAk8MU5zBJ+C1WoydjjylTZKSkPM+YX8wMzjx3q8N66Eeevc5yp+0L6UiW/VRUj
	 HkTEauhOW1Jqm61AIMD6vGjJusrSWPUqofwSqRhNQLL55uF6z4fiqu3BY/3veNmCzqzU9
	 tQXyCP++1Uk0uXVgn7i1u37MmD385Cgtnj52GY3BEJgthel6UpHJUtrtbLTrUuiB54A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622182;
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
	bh=oK2n2OjB5Hr/KZifylg+Y72eUFd+gySyAUuyfmyXPrw=;
	b=e8enZxG9WuQy/YKEKylYyTRRWbd+b3NAA3oQ4F5inTBjJGM59L4P0s175HqrjOutBwCt
	 z8naCDM9nFWfv6ZRmYgsf0YTMSdHfyFccLdk2JMo3N9IKCM+AXD1Iv2ICNUrppwramL6b
	 UzNUgLhvuns3uHxepTxUs9QsufbPnSzfe/XgWYWJVsisGqCBhKJrlU3v9leumt66nVl/W
	 P3w+XTUwZHJ6kQDgypPB/bPlW+2COaMu2+RFK87sZ2giDXZi/WAjGIF+G/32EzH9NNHup
	 mfSfi91c2j3bAblOUkRVwFQNku7Wc/Y1EvGH3rOXzCYl/940koKxJkdarCg/pk0fXHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=ObThbpLm;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=gra+FB8n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com [208.84.65.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC3E606A31D;
	Mon,  7 Dec 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=ObThbpLm;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=gra+FB8n
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
	by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73RZnl687642;
	Sun, 6 Dec 2026 21:42:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=oK2n2OjB5Hr/KZifylg+Y72eUFd+gySyAUuyfmyXPrw=; b=ObThbpLm+2Gr
	vxmjDQZhhH5AXtY0F2esPWz8IKL4kEICSW+ZqZ2f4Xwyln3KhzKacqLpt2fK609P
	jM33tyEopWPPfB6BEVjI0EssVs/Ua1Xg+ceV61grlY13nj1+NxkEYO2eE1Tt/O4j
	0jVe9pTkhDH3ew2MqB+RzPpwgidSa8XREzzRv5Pbs80JOd26qcGuNCHaUwCaBu7A
	FrGPha0VC6OmwonwWJ3wFBuesBolBkwM0IGNnwjr4jJugZg9DOOdjMkylcHiwAlG
	2FfSD3J48KJxmsI/PEBtiKiFAuXf+6utMMixNYxlIEOeba4gzx9jkD4oA6VymEfQ
	I67upa+YpA==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010047.outbound.protection.outlook.com [40.93.198.47])
	by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jcg1wx6yx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 21:42:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTAR7etUaUvOndIS4zgUYMKCBScwXiSRhzd3KXBavpALCPd5em4vC5Zy8mjcHqNsw2xLVuY5SokLzposrpFGgnIysZQZM6xLHai0IjuUFqOJTZwpXnuAAtRlnq5S6VbTXmdmlPR1c5kTMiCfbybi2ycnzH1S8FfPbatu5mRPMlCDe6UD9j4OuAUh00ywq0dttsEBJUxlNaPMZ6G+VUmxE59Ac5CHMWe1wVd/WPbP7gXeHNMAZbLaOx8Ie/daMk+1PFJpSht4V1csOBipNX8RUCzRH/cnakGE0/xO63KpOL/U1wyUgz4Lf6OG4B9NNUSz4dykDjGSHVF9YnLBnvAAvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oK2n2OjB5Hr/KZifylg+Y72eUFd+gySyAUuyfmyXPrw=;
 b=p5nRQqDzX4jyVbnHXeN1pD80u5QsxWldqYKccZpbASfp1u2PDSk34a3yarP41h13lblWp/LHKkRzGt7uj9kn5+5055ZLDNM/+Qn3kMzKh9VcxNZbLuO6hJhfNIZOmf1GN4IxA0HT1w80UccTsqV98JgPvqhD9ZhfPlPWjQMSiJTSE825tKXBdmCrT5S1uyskachwaliqPdzXxa8tUgzdPE29b3m+naBofjBtrkEHKY6N1WrGz9tsspbsZ4/RcpESgVpGF4WhGEQddSu20GUWx2YMHJlxxpJk6UWFm57xrCMNaOqsKTmnnnJdZF6+0QgfgjjVEPr4X+k1zE3Z52drJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oK2n2OjB5Hr/KZifylg+Y72eUFd+gySyAUuyfmyXPrw=;
 b=gra+FB8nq9w3ZaYNiDLpMEt9BDW9b+xvL13lqBU9GkIuQ1pBO4pTwwOwXd+wZZsr4ZpdOKQnbVJu6mnSXMCkX/ikwgDQISYlgdBAhawO76HWK1xXRp0CnKLw669W8IIDdJn7Jjwm5ThUeG4Vh+wiDWXHZnl/ElqmrJLINZSrsdHgwY1sZsSo0kLBEQLNzAMw+nZEX9k+dWCkjwAuO1TsVNU9cjRyNa0Q+G1PIMRK2brx5Xc9PozPA0GUSJ5wLE6rEbU0n95MJ04eMAafptA+MPevtxVfZRmPtyvtOS0NwGSG51T9cTr3Rgf+MJuaalonEKBSHjSwjiLahoizGv9KpA==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by DS0PR07MB11000.namprd07.prod.outlook.com
 (2603:10b6:8:201::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:42:45 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:42:45 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Peter Chen <peter.chen@kernel.org>,
        Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] MAINTAINERS: Move myself to reviewer for Cadence USB3 DRD
 driver
Thread-Topic: [PATCH] MAINTAINERS: Move myself to reviewer for Cadence USB3
 DRD driver
Thread-Index: AQHdhSjaONsdBWaOFEebNzl4z/lH97dRERHw
Date: Mon, 7 Dec 2026 05:42:44 +0000
Message-ID:
 <LV5PR07MB113547F9467493DB18825885ADD572@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261206022353.2969462-1-peter.chen@kernel.org>
In-Reply-To: <20261206022353.2969462-1-peter.chen@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|DS0PR07MB11000:EE_
x-ms-office365-filtering-correlation-id: 8ef297f1-8e19-4647-fa0a-08df5424eb16
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 tmbXDGcA5dfi/yNOomTQqarZSIlsKvFko19q6KL1Rmzd5GnLl7HA0+oeSp//jkBwFM/Ljdy8A28nRXscApYu767VfeWnAQ/nDBmAB4xOMLUENP5bgxPLe9C4Pwt4bVd176p9HSzvBuW4DcCJJWwjxcWItK05gC4smGkmx3G6q0EFZ6nkOHiVbQasd72bwNT6ZTzbwS9dblrdKoAVaMyH69iQtC0sEwtFP0ElkDz10LuPueBblOhxkwxMybstkYnFKHoBR2i6gl/BUFqOis3H/vYNcKE4mKnR7HJJ6fxMEBnWVHFvvTDn2EBx/VSE55T3uuCHMn9gDctwWJe+Bls6CyCCJ3Im+DBNifStQ75AwgTxTpMG/BCtVAFTwK9h/jkkRHq8QwRo1cIPwe1DrDXqyXPiFDUM427ShoUkMsW5oFX54ysJp5CxcpXEIfPS14YJFavPNzLmV/XL/teABr/kQSSblXfuRP2gkTKAzYwK+5KYh/6sJ2BJECjITE4m/fpRBDlBRCxlOd9P99G/Hsi6F2C+gOVPYYvhICwkIhYya91fE2Gl2WGge3yJEvJ7Y3alKHlumPadSqcVwWqSxid/Xk6dXxWQFZMJdM1Vb8XVY6+aVn16jrFDWFvNh6Z5stBoctzyHJy0wzogZph18eZ2IUi6jvugGFJykLA8ZZmd2LqDZcrJVb9YtxCDW1oxLuu9dim6kohSGeVFI5rQkzPf5fVKbZ66em6u2g7uDRYEvhY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c3NyZUVTeVBwY1NDelhlakhrRUZXblBaR2pIczVzRlNIa2cvbUs5djBQVGlL?=
 =?utf-8?B?ZGdENXgvUll3VWoxblpUYk1lVkV1bElsdFVxYXBDdnI3aHRDTkFtWVdGUFhN?=
 =?utf-8?B?V1hyRlpGc01SR1MrZ1ZWTS96TzBGMTNCdmxzQ2VWM2cvY3l1ZzFURyswUHND?=
 =?utf-8?B?RTlLbC8vMGM3c3hNQm5QdTNmR1lNZXdPbFY4Q2pWTHVRRkxiLyswdnNPSzkx?=
 =?utf-8?B?ck90WUdRc1pzYTNIeEFTVjUxNGZ6VlNnQnBBNXdES0tuTEpCdHF1RGRKbi9U?=
 =?utf-8?B?VXkwS1hLd2ZiOStEQlBCTk53eXVVLzRvMDFSQkxSTG1rbzRpRlFBSFc0MTFz?=
 =?utf-8?B?WkRpZEV2MkljN0ZkNXR4VCsvVGNMN2poRVNqV0pBUnppZXJmcldaK1dEVm5q?=
 =?utf-8?B?WEs0LzdwdzVZYUs5KzVRTCtRbWNlTE9WcHF5VUt4ZWczbTdad2ExWWhncWNq?=
 =?utf-8?B?VjdWVEpmczlVdXlTNjh3RUsza2ZZYUJTL2lycE9vUmp2N29EaEd0ZEFwMmNh?=
 =?utf-8?B?MnJjbUVmZUs0SlhFVUJ6cVE1enRtenRqU0t1SXI5SGxSRzNmQVpHS1kzbU13?=
 =?utf-8?B?Wk5kQmFhOW9hcjZteERHaHVwT0lBNVMrcEpsSnRKcUcra2tBY3RKekNzakhk?=
 =?utf-8?B?OGZxN2VXSDYxTjNWMTZUM1lML1NRZGZSalNYUXRxcXEyN2FsWUFsQ2RLNmNP?=
 =?utf-8?B?RmhiZzlxMmMyWGJkc0NpblpnRXlYSmFmeWhNMmU1U014VHJiNG5GZzgxUU9l?=
 =?utf-8?B?d09OZ09jWDdLTERrTjVsNVJGUXVPMnZzUXFGUWxPblRxRlhuVVhlN01xQytu?=
 =?utf-8?B?V0txbWg4R1ptMW9lMGdnQjl2bHVXM3NCVnFpOXNra2sxVGN6SGNjOTZ4ME8z?=
 =?utf-8?B?QVNCTmJGbHN6OXZSSmFlSnRKT2lBT2dTVTQvSEZZaU04MDFOMUp3eC9tcFFn?=
 =?utf-8?B?bGF1NUFVbFFZcDRHemloeE9PRmUvdlhua0crSTkxQ0R6ZjVkTFpIZ1VST1RT?=
 =?utf-8?B?TFhmUmkzMzlZdmNiRHZqaGl5YVBoUk92OFpDYy81K0EwK3FMU3c4c28rb2Zp?=
 =?utf-8?B?MThkcjN4clNpdmVDSjU4b2hnUUF4WGZpTUErMW1vbHdSSjBGN1c4bWNiSXZU?=
 =?utf-8?B?allkakk2TG1HclM3dDRxS3NBTWk0eTBDbm8xVENxeW5hZ1JxYTN6d0phc1U4?=
 =?utf-8?B?OW4vbnd1amJZU0pqeG5MMFlGaWlhR3o0dzc2TlJpVE9wN3NCUkhubmc1aU5v?=
 =?utf-8?B?eHIyUHBKejVBUGp4QlZHUDJnQ1Z3ai9laXBNVStaT3FyMFJpSGRqbXBISWRB?=
 =?utf-8?B?czVnWmJRT0FRbHBpS1VMYTVkSVJrZko2VGgvcDFFMFUzazBpM042Ymk5aFpo?=
 =?utf-8?B?NWhsS04zM3l6UjlCUkFRNmlDM0tLcGhWU2NNVVBGUkFmRU9QR2Jjcis2UDZ5?=
 =?utf-8?B?NTUxRVZwa3N6WkY4R3NHNnNEeTNiS1VDNDZZbE5lQzZvQnBZazk1MERWdk90?=
 =?utf-8?B?SjhQYUxsbHFXY1FlUy9jeW5MTnhPVzFETityYzZ1S0g4dEIyRFZEcXNLU3pC?=
 =?utf-8?B?UWNhSko2bDJsaVlpT0lEdVVvcHBqWmxOL2pIREtibFVVS0syQzBlTERXeGs2?=
 =?utf-8?B?bnBPVkxYUnp6cEhJUURuWHN4V0JSc0FUclNLQlZmVXFQV25HOC9CKy9paXky?=
 =?utf-8?B?Rm9WNldnUlFsdmpzaFdibUJhSFc5cWc5V1laMXZJeG5vWFZpS0NMWGs0Z2Uz?=
 =?utf-8?B?OTJJQ1pNSm9wSHk2Sk1CQmV4S0JpSmp5Z2xPeEt0dkhwanlJaXN0RjVjanhx?=
 =?utf-8?B?SnpSSUxpREZ3SVZmRmNlVHVqNVp5eFpESUlHdGFETmVDcTdpL3NOdkhtTVlv?=
 =?utf-8?B?ZVgrSHVNVVVNdXYzMG9MOWFCZ2ExaytrNGo5dEdoSHY5SHVuUGFCSlZMSHB3?=
 =?utf-8?B?QlRvSm1na21tdWlJN2tuWlZZVlB6MzRuMWFtYkVXMHN1SUdBK0I3ZWllN2xR?=
 =?utf-8?B?SmtPQ2Q0NCt2SEUyMGJGZTNXS1BhYVJlMy90UG1XTEtEWHhEdndVMlY1U2RP?=
 =?utf-8?B?RnVkVFlTcHpDa21MNEpiemZMQVNDZXptTTlsRkxnMWp0NGgxeG5vZjB0R0xM?=
 =?utf-8?B?ckkwOXhqYTdlcVV5ZStEcWhVcHZKM1Jnc0ZCaXMyeDEzS3ZaUHZZQjF4ekFr?=
 =?utf-8?B?Tk9XTEx1ZHhGOWsvYnJ4NDRBT1hkMWdBakR5VkNta2NsNVhGcUR4alNzU05n?=
 =?utf-8?B?aUVnY3ZsWXlXTW01Yk1jdExUU2dhWDVBN0prS3ZYTGJqbWRYOHA5eEVPRzVs?=
 =?utf-8?B?V281Tkc4VU9CVHc2eU10SStOa0hMZVJOU0dIQ2hJVzhmcitScWVzUT09?=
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
	MFy5Y64QgZg4S6Vu85Q3s7aD4XxhZLFsAidXyhjZvJiuGyVztY24uwkbLUGOvZ0EudRi21sswOsW8mviEETSsxj37GSgLbMDy35Z+dAVc5BW7+UzyqTHUySGCOyLxQfa+WGZ+UmwB2Jm2GM5AIuj6XFoBkeP3XP7MCUydOn8028WGOgxPAwSL7HjV3fJcFsuiSd0hOhW0lhQAGwZJnCUQ8FWm5eDp0yEArwr8FZl/7W2voTOfsheljm+ASwPCDK0D90/1a9Wp2BFaQ03ozKJDyn07Tr5FGDzPJFUEVJZ3OJMhv+TDxWG3pZ4RjXUIHSS2EXZF56DuI7cY8MYnqeyqQ==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ef297f1-8e19-4647-fa0a-08df5424eb16
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:42:44.9528
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sP/enVEn0hli0P6ihLb8FA1AQb5uiKIi5GXDD24r279G0MkFuSOwTTIB6lzC7bPpBjRJ1b72w5nvGJzGvJIiW9l913sknPA340mv/OsIYBk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR07MB11000
X-Proofpoint-ORIG-GUID: ge9xeT5AYEGtVbzNcxc5jvKLMmGCwKq3
X-Authority-Analysis: v=2.4 cv=QcLzLcbv c=1 sm=1 tr=0 ts=6b164756 cx=c_pps
 a=NlF6qXdsITzFGNsd7EO88Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=VwQbUJbxAAAA:8
 a=Br2UW1UjAAAA:8 a=hmT1xspAp48ahSbo6K4A:9 a=QEXdDO2ut3YA:10
 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfXxisXI8oKJrr7
 +0P/yixMSKo06HsvCQRiEVROZpGdgaDFj2xY/CfDmKS6DfZwRrynAcjs0aJdQUwfLvNUxpUGMlt
 23gPy1Xfnz8VyFQ+dH1v5nqrmoVQ5BoT6O1ZH75rtH+T6a5IU9Yg
X-Proofpoint-GUID: ge9xeT5AYEGtVbzNcxc5jvKLMmGCwKq3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX+HaLyU+E/Pyb
 Oj0gqCXjq95YBBIstPqQ8czW4+ySkx2EnuWrLOKOCgq0Akrj2nm9c3qmXhsjalHaX3/u17rma7N
 KvtYiT4WA0+c9RSLzXmlxIzVZY+jK8/hrvCKD0RhYJyllVQW7du/5Z2xjMALr0DiJVsPwD83Z9+
 ll1Kc/bAGGPQ1P2oW8n4DSl8caQ6AiIow9W41mOCGi1kTK6pJAXVLm9Iw/tdn3lVeSMDeXpZxvJ
 dOYt59en92nwB14yIVIqTdGF53PlQYjBgz7IZLUT3ApD7gPmcS37EiXpSSKN3K8nEpaZAl7PGhH
 gmDD5/Iy+6w5OH6HyaMecJyhJ66e0WvQh6gUV3miPfx/b6PuXUud7LMcb3ND63Upo5A/fov+wXe
 vETZOsnh/VCbOHH0hsFSoHO2bgPgyTdJCXD3h3aNC2aB2ugqwX8T/BQSD/M62Iq0jAFyTVYIaSl
 EaXBCqjnmyc/Sft4jRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 adultscore=0 spamscore=0 clxscore=1015 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070012

DQo+DQo+UGF3ZWwgTGFzemN6YWsgZnJvbSBDYWRlbmNlIG1haW50YWlucyB0aGUgQ2FkZW5jZSBV
U0IzIERSRCBJUCBkcml2ZXIuDQo+TW92ZSBtZSBmcm9tIG1haW50YWluZXIgdG8gcmV2aWV3ZXIu
DQo+DQo+QWxzbyByZW1vdmUgdGhlIFQ6IGVudHJ5LiBNeSBnaXQgdHJlZSBpcyBubyBsb25nZXIg
a2VwdCB1cCB0byBkYXRlLCBhbmQgQ2FkZW5jZQ0KPlVTQiBwYXRjaGVzIHdpbGwgZ28gdGhyb3Vn
aCB0aGUgVVNCIHRyZWUuDQo+DQo+VGhlIENBREVOQ0UgVVNCMyBEUkQgSVAgRFJJVkVSIGFuZCBD
QURFTkNFIFVTQlNTUCBEUkQgSVAgRFJJVkVSDQo+ZW50cmllcyBib3RoIGNvdmVyIGRyaXZlcnMv
dXNiL2NkbnMzLyBhbmQgaGF2ZSB0aGUgc2FtZSBtYWludGFpbmVyIGFuZA0KPm1haWxpbmcgbGlz
dC4gVGhleSBhcmUgb25seSBzcGxpdCBieSBYOiBleGNsdXNpb25zLiBNZXJnZSB0aGVtIGludG8g
b25lIGVudHJ5LA0KPndoaWNoIGFsc28gYWRkcyB0aGUgcmV2aWV3ZXJzIGZvciB0aGUgY2Ruc3Ag
ZHJpdmVyLg0KPg0KPlNpZ25lZC1vZmYtYnk6IFBldGVyIENoZW4gPHBldGVyLmNoZW5Aa2VybmVs
Lm9yZz4NCg0KDQpBY2tlZC1ieTogUGF3ZWwgTGFzemN6YWsgPHBhd2VsbEBjYWRlbmNlLmNvbT4N
Cg0KPi0tLQ0KPiBNQUlOVEFJTkVSUyB8IDEyICstLS0tLS0tLS0tLQ0KPiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDExIGRlbGV0aW9ucygtKQ0KPg0KPmRpZmYgLS1naXQgYS9NQUlO
VEFJTkVSUyBiL01BSU5UQUlORVJTDQo+aW5kZXggNTM4M2YxMDcwYzgxLi5hMDFmZDY1OWZhMWYg
MTAwNjQ0DQo+LS0tIGEvTUFJTlRBSU5FUlMNCj4rKysgYi9NQUlOVEFJTkVSUw0KPkBAIC01OTM2
LDE1ICs1OTM2LDEzIEBAIEY6DQo+CURvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9t
dGQvY2RucyxocC1uZmMueWFtbA0KPiBGOglkcml2ZXJzL210ZC9uYW5kL3Jhdy9jYWRlbmNlLW5h
bmQtY29udHJvbGxlci5jDQo+DQo+IENBREVOQ0UgVVNCMyBEUkQgSVAgRFJJVkVSDQo+LU06CVBl
dGVyIENoZW4gPHBldGVyLmNoZW5Aa2VybmVsLm9yZz4NCj4gTToJUGF3ZWwgTGFzemN6YWsgPHBh
d2VsbEBjYWRlbmNlLmNvbT4NCj4rUjoJUGV0ZXIgQ2hlbiA8cGV0ZXIuY2hlbkBrZXJuZWwub3Jn
Pg0KPiBSOglSb2dlciBRdWFkcm9zIDxyb2dlcnFAa2VybmVsLm9yZz4NCj4gTDoJbGludXgtdXNi
QHZnZXIua2VybmVsLm9yZw0KPiBTOglNYWludGFpbmVkDQo+LVQ6CWdpdCBnaXQ6Ly9naXQua2Vy
bmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvcGV0ZXIuY2hlbi91c2IuZ2l0DQo+IEY6
CURvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2IvY2Rucyx1c2IzLnlhbWwNCj4g
RjoJZHJpdmVycy91c2IvY2RuczMvDQo+LVg6CWRyaXZlcnMvdXNiL2NkbnMzL2NkbnNwKg0KPg0K
PiBDQURFTkNFIFVTQkhTIERSSVZFUg0KPiBNOglQYXdlbCBMYXN6Y3phayA8cGF3ZWxsQGNhZGVu
Y2UuY29tPg0KPkBAIC01OTUyLDE0ICs1OTUwLDYgQEAgTDoJbGludXgtdXNiQHZnZXIua2VybmVs
Lm9yZw0KPiBTOglNYWludGFpbmVkDQo+IEY6CWRyaXZlcnMvdXNiL2dhZGdldC91ZGMvY2RuczIN
Cj4NCj4tQ0FERU5DRSBVU0JTU1AgRFJEIElQIERSSVZFUg0KPi1NOglQYXdlbCBMYXN6Y3phayA8
cGF3ZWxsQGNhZGVuY2UuY29tPg0KPi1MOglsaW51eC11c2JAdmdlci5rZXJuZWwub3JnDQo+LVM6
CU1haW50YWluZWQNCj4tVDoJZ2l0IGdpdDovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vbGludXgv
a2VybmVsL2dpdC9wZXRlci5jaGVuL3VzYi5naXQNCj4tRjoJZHJpdmVycy91c2IvY2RuczMvDQo+
LVg6CWRyaXZlcnMvdXNiL2NkbnMzL2NkbnMzKg0KPi0NCj4gQ0FERVQgRk0vQU0gUkFESU8gUkVD
RUlWRVIgRFJJVkVSDQo+IE06CUhhbnMgVmVya3VpbCA8aHZlcmt1aWxAa2VybmVsLm9yZz4NCj4g
TDoJbGludXgtbWVkaWFAdmdlci5rZXJuZWwub3JnDQo+LS0NCj4yLjQzLjANCg0K
