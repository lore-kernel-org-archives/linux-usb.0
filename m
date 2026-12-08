Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796712210;
	b=Lcwr+H9GvP6cJxS3uF164yhzCwWHHYsnhX4jPv3hr0cxH+/LF6WJTsy1yyOTuiXKWSfD
	 LAE/a8u3LKHJqh3az08b0rsayPPacFmNQHu1yeW5cdlgI8w1PnM/eHsvSLQkki1HMiAWm
	 NBEK0hzeu1+Hgk5nXehhoLAvvMfwkuyfL1BTWWIi2N7+3DnHxZt6izU5UJXcS2+ZQGY7h
	 5B5YFoX38OFqOWAsl/OTNZ5aVP0l/l+wvHismqivAoXUHLcaC0X9ajaNUJAu5ldF8m8rO
	 zTD2thHMJ2i/2NaqaxnSxBZ3fufRgAliqy65z70eLvePt4FuSiWMAr7Hf2NwkCi1qKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712210;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=cVTuB2uZTYd/nphKf2gePoMdfpEfzqO066dfcigXm+o=;
	b=UQzvfgZh0yqOPU++WFdqPPdxOQOeadnoSNTPWOB4p/WRyBZ1a1djz2g+uFr/yD6JHJ0t
	 wV/5cqEwjShUni/GtvNio6/uLLuQp8k/NgR5CoKi+1HCZH+jRlkfKAnzYcB4Y2YeUlbLn
	 G9iwct3SRY9Pk7ZQUvUjDcGxqS8DA1nPem1GJkUTq73a5yEcsVwcXst0xBM4hmGn1C7Tw
	 p484bdftRz4Mx+qZREgvkxDAlRcbrftBAVQH4z2D+nNjU0Kj9zt+1vakHvoKKpa4c/HRn
	 yj7I52hwtc1/c3K3X6mr8RteFIlyz2dldxUV2pAyEvTVnd5YDW2dYTiGHPaBINv9fEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=e5WGhn3J;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=XJaTZ22D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B080606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 06:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B080606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=e5WGhn3J;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=XJaTZ22D
X-UUID: aa5bd28cf2d211f1b9cf3d4034dccee2-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=cVTuB2uZTYd/nphKf2gePoMdfpEfzqO066dfcigXm+o=;
	b=e5WGhn3JZwRg7teNsgegyuDYQi0Cm8Tcx07Hsh2QObyS3hB8+3w28PLoo5UivZXCDz/29nVfxwRWAmDfW7MK/1BnyHuLjUDMTA3TnCkKHnSmYS59i1bFWndZqHhWZD6b68mPh5yf+Vu2yUNizEHiuzOWeoJvLVq5kLYhf6Diht8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:b49168b7-b633-4f4d-9014-dde8c909d27d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:80759a1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: aa5bd28cf2d211f1b9cf3d4034dccee2-20261208
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1622395825; Tue, 08 Dec 2026 14:43:24 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 14:43:23 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 14:43:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iY5LvCZKz5/vDflzy7QJCgmw55fgRF0aotcvEB6Hkbe0MXS/deDfXb9De1rbg7IKoWchA6DbY0aBG8AIdd967asS/XucnJN0SZpSKoOjP0TRmgg+B5DppGnajAUSFu/eVUdzBV4CEjFa/TfI6xVICwYix1APDe2Cqoth1qrPeOnFyUBJvqMY+ysB8q5bYSTX+9RFCd0fvCv/iatnCau+uMsF38mZeF1wNTPxuiy/EXT4YQ35YHDMgmdSAZBnJo/oxJA+WttI+xxRx3pvVwNLNysBWAROj+HpJTo6/FOlgNoSTiE7XVOhN7KotThYZpz30qAznn8VkDN+ywdK+bC0mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cVTuB2uZTYd/nphKf2gePoMdfpEfzqO066dfcigXm+o=;
 b=QQA7+VtQr+3W+3hazi1+lxfh1SSbv2nPM2/HzPPQ/MYCyPU6nvs+49cM7F8AekwpPANQ5x5+P0GrgpNo83E26idToY+/55cOapOuJF8IA0OJBr306/U/ath8jk+zPQZDmbMZbCs24t4GQX1MqJ6krVbxWIBwLvApc+Uz8yMc8bsszfEVAqgbmC6rFtMkcgWkqNuXapljh+fNVl9/NK+tAF2CQeF2w7WuImXaKN7dbYsm/q1O5HwWE3E/xLnHu0NGweANHyXt4el11xnxxcQnS4Rv54vue16YtAMzVRUIZsSfJEooHHah0QIQvVL1OagORD07NYYjNyUDk4gBLUUXxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cVTuB2uZTYd/nphKf2gePoMdfpEfzqO066dfcigXm+o=;
 b=XJaTZ22DvImopgZO4fgVCxOzS45+PQSqXknIzn4LG6WczMtaRb+5+1oGAre9WJDmObYafkcuk4n5LBjGOsbo6s9R52m0UBgf2R/eGV6mcUCvvPhILrINbBHUZC30GGUy7xte+A1/wNgX08mGUgOJwec9Ro7Sc0ExvwY94q0LOhA=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SEZPR03MB7900.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 06:43:19 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:43:19 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 01/14] thunderbolt: Fix error handling and unwind paths
 in nhi_probe()
Thread-Topic: [PATCH v4 01/14] thunderbolt: Fix error handling and unwind
 paths in nhi_probe()
Thread-Index: AQHdhJNjVzJ+y17OmkaKp3LLXh4NtbdOIikAgASTgQA=
Date: Tue, 8 Dec 2026 06:43:19 +0000
Message-ID: <a60a5a024b5b4160f54c4aa04703c2b347e61ec8.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-2-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251304@kernel.org>
In-Reply-To: <sashiko-outbox-251304@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SEZPR03MB7900:EE_
x-ms-publictraffictype: Email
client-request-id: 01591bff-53a9-442d-8039-4176ecf4c9a3
request-id: a7b9f75d-e7ee-45f9-cbaf-08df54f68bd5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: V9+8DvPX+zp/JuXrDRA2EMqsLGQgnAtvXETIgghJGH19piK5/4iCF43dO3PUZb9dRaCHGd4fA08bIGI2yk9EXkh1sTr/AL3fFW61V9C9EilD/rpQVa1C/VbgGFnUwsjRGNV9HjxI0q6TxixbZc14QmGe4jtoGN0Qe9munOXdRTR7yCkyKxj2HD7fF+xqkfsXSkj0IGnmi4G0dcYOdvlYS5Xt0nyAYHmph7JTejByo97qk0ChH0LG5u7+588uxLgxdiU1GSRQQ7mYQVsntJ5vLjjVY2r1bTk0qNjPzOmHC754ysk7ffo8myuQ1lLn2FDk37lrR5LiWVNoeeUvT/P0wG+SdSWPyAueFXuhYFduLKd65Rpe3diXhg5+io8pNoKEVdcom4usAuhVwAqGs2vCxoWQRr2kjYQWcsSeAdIPu79uxdKEFusYmn/1Vs9EbxJg/dN5vvGQ0/rdxi8s3BDQH4qawNFfiKleWfgk1hopgPbQxGGgQSz5l/CuxOm5sV79Udgd992IrGtZlfFxgCzdIj+pAh74qmfrFLX2UOaGwiiBiv+5doQZhdJwneb6nJ77Ngnk4PudAj/tJuLgSp/GrQo8jeKnVL69pMKE4e4nmWVuRrtlFQ/KxA7OjFjWR0012E9d/TPiHBuk6N68vYMVo/UkveuF5kkQtBTSgLu3VsU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXBIUzNKUWJKb3ozSnk1OXVLSXAveEI3NkQ2MDZ2aXltZmt5b3IrNFFBQS9D?=
 =?utf-8?B?dVFMZ204NitjSUo2SU9rM3owakdaWGpWZDJkUVAvL3dKdGk5VDEyWWdTWnh5?=
 =?utf-8?B?bGg5ZEErdk5TSWFOZ0dHQ0FiR3hmUEhRVEd5MW5NTkdUUEF0emM2a0VKSE5S?=
 =?utf-8?B?OFZkS24yTFVVVGxqTHJhWTN4QXo0TTdsenZ6bGl1ZHlyM1lVT0ZCdEZUWWRV?=
 =?utf-8?B?aU56MGRuMUVmSzZ0bnVXY3JXV3llalMzdU9WbE9peFc5cHc3ZHV6MDNWTk5S?=
 =?utf-8?B?SzVCSU9CZ05TWmE1eFZ3dFFRQWFmZWU5Q1BwQzEraCt3MXgrK24ycWJHaW93?=
 =?utf-8?B?VGlCYkhZQnR2VWI0WlBrbkJzMEQ5MGlRV1YzekVPVGk3WXU0RHcwUFk1WUFx?=
 =?utf-8?B?ZmsxWHRBRjI2R09tY0I3SFo2ejFkMDgxKzFZcHpCaUNKT0phaUVQZWNGT2Y2?=
 =?utf-8?B?cHBiL0JrYlJRRUFzV2xCcmEyMFE4OVd0YnFMcUQwa2hzOEtXcFRtbjlOWWRx?=
 =?utf-8?B?VTBYYTNBT0t1VmNEMTJzZDJycCtaVm9nVklBUkFWOTNlOFoyNUtxTURBYnZw?=
 =?utf-8?B?bzNNU2hKYUJjdTJwWUgxQWFXM21hS0t4V3BpbXVXYlBERTBiMVVBVFVlYzBX?=
 =?utf-8?B?RmVXaW9QK1VKRS9FSzc1RHdONHlsOWdHK2pvRjkyV3FPTEFSaVJzMFoxVGVr?=
 =?utf-8?B?eWppZ3Z6aHJYRm1wUTlEZ3dmUFBhcVJTMGFFUmVrdTh1ak5sOFdTK2t1VnZY?=
 =?utf-8?B?dXMwRlEveDl3ZkxjUlFHbU9ucEFyYkxIdjhxdi96UGNKL0pnYkxDaUZoMkwy?=
 =?utf-8?B?a2NhamNVOC81UENtek5ESU5nWFk0cTZhSWdyVWlJZ0xPaXJPTWp2SGdzNFhj?=
 =?utf-8?B?dUJ0ZjdVTHJseWNkSUF4YXdQUHVYVHN0R04vTEszYlcvRXg5MWx0Y25PZ2Jp?=
 =?utf-8?B?TFNMajQzN3hoQTljM3JLUDJjVHpocDZaY1hhVGo1SWpqdmJEZkpzeUJZYXNl?=
 =?utf-8?B?T2MxTVNiL2NWaHpmQmkzeHZaVE5HbksrT0NmQlJsWGM4bFpwK200S205dkJE?=
 =?utf-8?B?OUFROVpFVyt6emw4Q2cyMk1Ob3JOQjR4T3YwVlM2dUNQTTZudWtHdmozS3l3?=
 =?utf-8?B?V2NMcWZ1S1dRYXBkTVN4L1NSdlpTZGpXV3duZHI0VzcyU3Bzb0cxbmEyUmJw?=
 =?utf-8?B?cWpab0pDVlk0aDRYRDZaNE1DbXAwdDdWNVZ2Q2pjR2czYnA4dk0zQWcyd3lI?=
 =?utf-8?B?TGJqbkNjN0p1MEd2dlNEVWVRaVZDWnhITkpyMmFpVW9TdWRNaTZ6OFhKZm0z?=
 =?utf-8?B?UVlpVW1KQzV1bDh0dFdCT2pBTDNSVmZjN1pJZUM4cHdvcFlCd1M3bTlyTmlE?=
 =?utf-8?B?VCtsb2gveWxBZzdpRmpyQUgyN2w3WnMra1Jub0ZjbSt5Y1g0dTlqaWRlcXBR?=
 =?utf-8?B?dEZOZ2l1N25zNzZTR0NwQzZhSTE5dWN1OXNFcDlOTFdpWkRrMUV1ZlhQQWdQ?=
 =?utf-8?B?ZlpsTlFBK3R6RnR1d1gra1dzTm01WGNRUVJPY1p2aFowZG9wQjRoNDFreFVj?=
 =?utf-8?B?SXNaYlROK2txZXlud2MveHMzNm1tMlNwRlorWHdrZmM5ME5remdDTitPaFpV?=
 =?utf-8?B?RVVyY0ZmWk81NG1VZ2RZVTRIcERaZXN0dDRWTFQxa0k4cUpFN2dDZ3ZBV1Rn?=
 =?utf-8?B?bnN2TkZHQ0tJTE9OMzBoYTgyWDdZOGdWUURGT3pDdHFyZkZKajVlQWpnY3Yy?=
 =?utf-8?B?YkdXYzJFbUNCcXZkZUR3Mis4ckFwUE8wRDFRYTRYSG51WUZIUUlxVjEySW96?=
 =?utf-8?B?WFVBeHU5cW9tRGxpWXZuZWRoWXRuZnBCZGcxZkJIR1BYODJXamZnZk9XR1lv?=
 =?utf-8?B?N3ZLbEhNMDIybUFrQkw0ZC9ETzRPV0xPaTdZcEZoRUpDOTRFR3NrSWNnNnhL?=
 =?utf-8?B?Z3lxSkxWWVloSWEzWEdiUnlrWlFpOE1URm80WXhOeThMVXlVRUxyalJzc1dv?=
 =?utf-8?B?T25HWHoxOTBYbUdZQmEzeFBuTFBKRlNMSU9yYUZmeFlrMjJwUU9XK0UzejFk?=
 =?utf-8?B?Ync0Sy9pdStkeGVKWnZNWHpGQ2RPck5qTndnTXBDSEZPOWpVb3Q1YmNaVXpp?=
 =?utf-8?B?bThrVHdLcEdmdjhhdlYvNUVPUW9VTS9LL001R0MrbGhuSmR4Mk1KbzM3U3Q4?=
 =?utf-8?B?OERmQU1ab1dxVWxScXNzSWRLQSs4dHNrbkJCTmFDU3dpdWx1MHZzQzBFUFcy?=
 =?utf-8?B?Ulpjc2dhazRYbDMyWHZGY1prT2plNC85OVh6TmtndE0weFlvYmR4enNBemxp?=
 =?utf-8?B?elV4UGJVUTVCczRyOVFmczBtYW1mcmIyTEdKd1NjbVdwM2hOSlM4TnlNN1dD?=
 =?utf-8?Q?2vUNVIEaGvcYE/Uc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E3E9F27B298AE64CA78B281705548CEA@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: N9+qzLif23eb9OJcS370XKHZf3yAaEXlIQh6KxVwcWSuv94dWvsg+q3h2/XQpzZP8qNnwUniXq/mMLv77sojY0mlmlK3CHzp8YuIMrtbnh7lbTPZAvrHmR2ehELAuM1juC8n1+8rOYnIV+u835m6201bwRa9zfsI7Zk9/aSwelYNIao8rKYCDDiFLx85aZGxYh9AIjdAPzxGXNpggjuWeO8X9/1v1/z3paQKk9qj0UlAbnb5iDrDfCx0HQFpYYOAIqUAbbRqzj24VxhHpr4Gyilc3H2o2gxZ4259Qq/kfzT18lQgqgtD4GT2EV9JQ7JU+AIE+BhpDNYVFCiSyoJGEg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7b9f75d-e7ee-45f9-cbaf-08df54f68bd5
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:43:19.4045
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RgAK8p4mkiQsgE8xfcxLKJctHR8qzbp00ktPFe4aARgQbSWDO9Y9Z5cb93p3VLERGqf+FB2VrnOgI+yWKSu3EILgTxsqwGSLuQ4IGR29utM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7900
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjUwICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTG93XSB0
aHVuZGVyYm9sdDogRml4ZXMgdGFnIGluIG5oaV9wcm9iZSgpIGNpdGVzIHJlZmFjdG9yIGNvbW1p
dA0KPiDCoCBlMjQxZDk4ZTA0ZWYNCj4gLS0NCj4gDQo+IGNvbW1pdCBlZWUyNGY1OTUwNGIyZTg2
ZmI0YmRiY2NmZjI0Yzk2NWIwZTA5MTI2DQo+IEF1dGhvcjogQ2h1bmZlbmcgWXVuIDxjaHVuZmVu
Zy55dW5AbWVkaWF0ZWsuY29tPg0KPiANCj4gPiB0aHVuZGVyYm9sdDogRml4IGVycm9yIGhhbmRs
aW5nIGFuZCB1bndpbmQgcGF0aHMgaW4gbmhpX3Byb2JlKCkNCj4gPiANCj4gPiBDdXJyZW50bHks
IG5oaV9wcm9iZSgpIGhhcyBzZXZlcmFsIGlzc3VlcyBpbiBpdHMgZXJyb3IgdW53aW5kDQo+ID4g
cGF0aHM6DQo+ID4gDQo+ID4gMS4gSW5jb21wbGV0ZSBjbGVhbnVwIG9uIGZhaWx1cmU6DQo+ID4g
SWYgYW4gZXJyb3Igb2NjdXJzIGFmdGVyIGludGVycnVwdHMgYXJlIGluaXRpYWxpemVkLCBzdWNo
IGFzIGluDQo+ID4gbmhpLT5vcHMtPmluaXQoKSBvciBuaGlfc2VsZWN0X2NtKCksIG5oaV9wcm9i
ZSgpIGltbWVkaWF0ZWx5DQo+ID4gcmV0dXJucyB3aXRob3V0IGNhbGxpbmcgbmhpX3NodXRkb3du
KCkuDQo+ID4gVGhpcyBsZWF2ZXMgcmVzb3VyY2VzIHVuY2xlYW5lZDoNCj4gPiAtIEhhcmR3YXJl
IGludGVycnVwdCByZWdpc3RlcnMgcmVtYWluIHVubWFza2VkLg0KPiA+IC0gQW55IHNjaGVkdWxl
ZCBuaGktPmludGVycnVwdF93b3JrIGlzIG5vdCBmbHVzaGVkIGJlZm9yZSB0aGUNCj4gPiBkcml2
ZXINCj4gPiDCoCBjb3JlIGZyZWVzIHRoZSB0Yl9uaGkgc3RydWN0dXJlLCByaXNraW5nIGEgdXNl
LWFmdGVyLWZyZWUuDQo+ID4gLSBGb3IgSWNlIExha2UgUENJZSBjb250cm9sbGVycywgaWNsX25o
aV9vcHMuaW5pdCBwb3dlcnMgb24gdGhlDQo+ID4gwqAgY29udHJvbGxlciwgYnV0IGljbF9uaGlf
c2h1dGRvd24oKSBpcyBuZXZlciBjYWxsZWQgdG8gdHVybg0KPiA+IMKgIGZvcmNlLXBvd2VyIGJh
Y2sgb2ZmLCBsZWFraW5nIHBvd2VyLg0KPiA+IA0KPiA+IDIuIEZyYWdpbGUgaW5pdGlhbGl6YXRp
b24gb3JkZXI6DQo+ID4gZG1hX3NldF9tYXNrX2FuZF9jb2hlcmVudCgpIGFuZCBzcGluX2xvY2tf
aW5pdCgmbmhpLT5sb2NrKSBhcmUNCj4gPiBjYWxsZWQNCj4gPiBhZnRlciBuaGktPm9wcy0+aW5p
dF9pbnRlcnJ1cHRzKCkuIElmIGEgaGFyZHdhcmUgaW50ZXJydXB0IGZpcmVzDQo+ID4gaW1tZWRp
YXRlbHkgdXBvbiByZWdpc3RyYXRpb24sIG5oaV9tc2koKSBzY2hlZHVsZXMgaW50ZXJydXB0X3dv
cmssDQo+ID4gd2hpY2ggYWNxdWlyZXMgJm5oaS0+bG9jayBiZWZvcmUgaXQgaXMgaW5pdGlhbGl6
ZWQuIEZ1cnRoZXJtb3JlLCBpZg0KPiA+IERNQSBtYXNrIGNvbmZpZ3VyYXRpb24gZmFpbHMsIGlu
dGVycnVwdHMgaGF2ZSBhbHJlYWR5IGJlZW4NCj4gPiBhbGxvY2F0ZWQNCj4gPiBhbmQgbXVzdCBi
ZSB0b3JuIGRvd24uDQo+ID4gDQo+ID4gSW1wcm92ZSB0aGUgcHJvYmUgc2VxdWVuY2UgYW5kIGVy
cm9yIGhhbmRsaW5nOg0KPiA+IC0gTW92ZSBkbWFfc2V0X21hc2tfYW5kX2NvaGVyZW50KCkgYW5k
IHNwaW5fbG9ja19pbml0KCkgYmVmb3JlDQo+ID4gwqAgbmhpLT5vcHMtPmluaXRfaW50ZXJydXB0
cygpLiBJZiBETUEgbWFzayBzZXR1cCBmYWlscywgZXhpdCBlYXJseQ0KPiA+IMKgIGJlZm9yZSBp
bnRlcnJ1cHRzIGFyZSBlbmFibGVkLg0KPiA+IC0gSGFuZGxlIHBvc3QtaW50ZXJydXB0IGVycm9y
IHBhdGhzIGJ5IG5oaV9zaHV0ZG93bigpLg0KPiA+IA0KPiA+IEZpeGVzOiBlMjQxZDk4ZTA0ZWYg
KCJ0aHVuZGVyYm9sdDogU2VwYXJhdGUgb3V0IGNvbW1vbiBOSEkgYml0cyIpDQo+ID4gDQo+ID4g
U2lnbmVkLW9mZi1ieTogQ2h1bmZlbmcgWXVuIDxjaHVuZmVuZy55dW5AbWVkaWF0ZWsuY29tPg0K
PiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IERvZXMgdGhlIEZpeGVzIHRhZyBwb2ludCB0byB0aGUg
cmlnaHQgY29tbWl0P8KgIENvbW1pdCBlMjQxZDk4ZTA0ZWYNCj4gKCJ0aHVuZGVyYm9sdDogU2Vw
YXJhdGUgb3V0IGNvbW1vbiBOSEkgYml0cyIpIG9ubHkgcmVmYWN0b3JlZCBQQ0kNCj4gaGVscGVy
cw0KPiBvdXQgb2YgbmhpLmMgYW5kIHByZXNlcnZlZCB0aGUgZXhpc3RpbmcgcHJvYmUgb3JkZXIg
YW5kIGVycm9yIHBhdGhzLA0KPiBzbw0KPiBjaXRpbmcgaXQga2VlcHMgc3RhYmxlLXRyZWUgYXV0
b21hdGlvbiBmcm9tIGZpbmRpbmcgb2xkZXIga2VybmVscy4NCj4gDQo+IFRoZXNlIGJ1Z3Mgd2Vy
ZSBpbnRyb2R1Y2VkIGJ5IGVhcmxpZXIgY29tbWl0czoNCj4gDQo+IMKgIC0gMTY2MDMxNTM2NjZk
ICgidGh1bmRlcmJvbHQ6IEFkZCBpbml0aWFsIGNhY3R1cyByaWRnZSBOSEkNCj4gc3VwcG9ydCIp
DQo+IMKgwqDCoCBmb3IgaW5pdGlhbGl6aW5nIG5oaS0+bG9jayBhZnRlciBJUlEgcmVnaXN0cmF0
aW9uIChjb252ZXJ0ZWQgdG8gYQ0KPiDCoMKgwqAgc3BpbmxvY2sgaW4gNTkxMjBlMDYxMDFkICgi
dGh1bmRlcmJvbHQ6IFVzZSBzcGlubG9jayBpbiBOSEkNCj4gwqDCoMKgIHNlcmlhbGl6YXRpb24i
KSkNCj4gwqAgLSA5ZDNjY2UwYjYxMzYgKCJ0aHVuZGVyYm9sdDogSW50cm9kdWNlIHRodW5kZXJi
b2x0IGJ1cyBhbmQNCj4gY29ubmVjdGlvbg0KPiDCoMKgwqAgbWFuYWdlciIpIGZvciByZXR1cm5p
bmcgd2l0aG91dCBuaGlfc2h1dGRvd24oKSB3aGVuIGNvbm5lY3Rpb24NCj4gbWFuYWdlcg0KPiDC
oMKgwqAgc2VsZWN0aW9uIGZhaWxzDQo+IMKgIC0gZGJhM2NhZjYyMTAzICgidGh1bmRlcmJvbHQ6
IFVzZSA2NC1iaXQgRE1BIG1hc2sgaWYgc3VwcG9ydGVkIGJ5DQo+IHRoZQ0KPiDCoMKgwqAgcGxh
dGZvcm0iKSBmb3IgY2FsbGluZyBkbWFfc2V0X21hc2tfYW5kX2NvaGVyZW50KCkgYWZ0ZXINCj4g
aW50ZXJydXB0DQo+IMKgwqDCoCBzZXR1cCB3aXRob3V0IG5oaV9zaHV0ZG93bigpIG9uIGZhaWx1
cmUNCj4gwqAgLSAzY2RiOTQ0NmExMTcgKCJ0aHVuZGVyYm9sdDogQWRkIHN1cHBvcnQgZm9yIElu
dGVsIEljZSBMYWtlIikgZm9yDQo+IMKgwqDCoCByZXR1cm5pbmcgd2l0aG91dCBuaGlfc2h1dGRv
d24oKSB3aGVuIG5oaS0+b3BzLT5pbml0KCkgZmFpbHMNCj4gDQo+IFNob3VsZCB0aGUgRml4ZXMg
dGFnIHJlZmVyZW5jZSB0aGUgaW50cm9kdWNpbmcgY29tbWl0KHMpIGluc3RlYWQ/DQpXaGVuIGUy
NDFkOThlMDRlZiAoInRodW5kZXJib2x0OiBTZXBhcmF0ZSBvdXQgY29tbW9uIE5ISSBiaXRzIikN
CnNlcGFyYXRlZCBuaGlfcHJvYmUoKSBpbiBuaGkuYywgaXQgaW50cm9kdWNlZCB0aGUgZXhhY3Qg
c3RydWN0dXJlIGFuZA0KZmFpbHVyZSBwYXRocyBhZGRyZXNzZWQgYnkgeW91ciBwYXRjaDoNCiAg
IDEuIEl0IGludHJvZHVjZWQgbmhpLT5vcHMtPmluaXQoKSBhbmQgbmhpX3NlbGVjdF9jbSgpLCBi
b3RoIG9mIHdoaWNoDQpyZXR1cm5lZCBkaXJlY3RseSBvbiBlcnJvciB3aXRob3V0IGNhbGxpbmcg
bmhpX3NodXRkb3duKCkuDQogICAyLiBJdCBzdGlsbCBwbGFjZWQgZG1hX3NldF9tYXNrX2FuZF9j
b2hlcmVudCgpIGFmdGVyIGludGVycnVwdHMgd2VyZQ0KYWxyZWFkeSBpbml0aWFsaXplZC4NCiAg
IDMuIEl0IGxlZnQgc3Bpbl9sb2NrX2luaXQoJm5oaS0+bG9jaykgYWZ0ZXIgaW5pdF9pbnRlcnJ1
cHRzKCkuDQoNCkkgdGhpbmsgaXQgaXMgYSBiZXR0ZXIgY29tbWl0IHRvIGNpdGUuDQoNClRoYW5r
cw0KPiANCg0K
