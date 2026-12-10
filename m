Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886557;
	b=pJ3Zg8j5CLZY5C4aM3S2EtVmdACfks10gGlV3DblCn8ibMLMNehBOzoY4w/9rDsmVi6K
	 nL5AqlxywwlevSNBl8jddnexlcac4MM49wRsH92lYIq26jvOisVXztt+2aYpqXHzs0UVq
	 MS/QjINJdn/M4bG6Er4ms2FQ7rhsa9zkJEljgnjEGTx+GiFk7Z+BAhqmEM9dV+U+nhRVM
	 xm51o6FCzJ+WF4KcZ8oAIatxGZNxYPhJcJwISsCbfPZpiuGtZhstnsfvU+9dfQZ9KsvHq
	 clgK/cu5Q4lM2eNQ+3cVIv9TDy4/Gy3p2ZBk57LrnwEaKj+2BpN7vnZAjF+cXwRgHNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886557;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=pgIIjIG52vue8aF2mW2IItMUSCWiMkL/QrodHKTKU70=;
	b=m1xqR/RhcStDyCeKY/jOyWPrw7qqKDDMLXy73929j7yEvqkdnIXlpvNTCUl8a5HMjdZ8
	 bX78Yk0qjzawVpfcg3tvwvB1Uw7XXmPCKLXaKumW4h01+hZxgoNG4PBPYMUC7NW6/Tzzo
	 Azx3L3unb9a8wOZapaRD5tJoV2sPjVhbLQ4k40wIXqCTTh8ssOabS1PnD5CBItgJ854WI
	 /S/f3AFQNfXNFhk5EHDu/KU90HI0nWH/YkPaBwUWjTMWXE3DTdFHX9YDZyCHFsQ03NLk0
	 VEPi/S/FMXisOr0VITbKKPzqXA4TBShAS0T4yDl2Qee8OpRQlGYKV35rbpfoaN9lN1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=imVeMGiK;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=h7LdJkYt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E09606A31A;
	Thu, 10 Dec 2026 07:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=imVeMGiK;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=h7LdJkYt
X-UUID: 986eada0f46811f1b9cf3d4034dccee2-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=pgIIjIG52vue8aF2mW2IItMUSCWiMkL/QrodHKTKU70=;
	b=imVeMGiKh+r10EgZoFAcxU2gJ6INgcasWtU73XDNSSzGFGToWf00DrjRT+edlcgFcRl/iE0N6I9KNiz/Pk6fUXRPXtEQcLmFLr1EhNEoamBuLWnIy0JCJVPuX+EB5SpINk2O5HUKP43L3C5kWg/jyAYcG71f6TFSEo7HyJW+J6E=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ccec3697-f65c-43a0-8464-ec08c2e2fce9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:13acd5cd-ec13-4375-b529-2a2a9a49d3a4,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 986eada0f46811f1b9cf3d4034dccee2-20261210
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1318853904; Thu, 10 Dec 2026 15:09:09 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:09:08 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:09:08 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ja6Z3fT5a8gTvpr9Y0nlODroG7Imrfgqcb/vJYhrUor9qBZIgYuPMbYQJPNq1CuepclyV/qggIa2jkwYzhG/LvdAmwQnIXd5S/y7d9Rcf16MjrB5jZjksUJzZtehSG0S8/8vJX3EK7k8zaFdrG7SEANJq5B/Q1zL0lBu3v7eZouR4TuPASKgYHtjR2pi79TXPHY0rdQGtdEYcQ764QPcxMal0inhQK6B8isEl5XutZCDfnyAErCeSOLMrGMsW30U1ZLhtl1m9Pg2RIzuIAJdMD9/RXju2l+FmPks056nXSORXU1CQ6kGaiVyq3vSRCCX0BaKpCie4Ucm11b/OLvXJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pgIIjIG52vue8aF2mW2IItMUSCWiMkL/QrodHKTKU70=;
 b=L67Mz30kyH/TsvAfDDf7/qrNu+E0jlBa9dikPPWbwryZLYc6ENCPANqZMKQIxwYS3qoVCEH8ih0AGUDtyQ2abWHn4alt6NLx5Q2M8cl6qMei/G2bYY+W2p2MZg5vd94ZkUyDX5QfuKHJgFBZeZOEKGngJwN0/OdtjlEBGmA+H17VxRB55Z5Gg1OCB2M2bZa8PfceOTK3QzZM8Bmn1NCzcr+MqpiJln2GpkE2bm7w8RYQiBWUarXBvYkWro9hqhUhyEznKsGEHw42Or1jgyOIafNqZp2XjImoRlPUvAPTKgc0b6c3/FmDi+zhLmnyfi4okiDs8o/OJ+cRB9JsVVD+IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pgIIjIG52vue8aF2mW2IItMUSCWiMkL/QrodHKTKU70=;
 b=h7LdJkYtm6q6IAwyvx8xOXTqTlYdk30CewDq6F3F2uaqjTy80f4DBOCtxnQfqPHCGAnTK79udWqgO3Unrw4Im7Rt95mSfDwhSrwbEhWsSOxMgFJwhHe5Cld0gfKaMsJ8ynanE76lsfAOWI9SFsLf0oL6CAnGFqoxldD8cYAxOaY=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SE3PR03MB10440.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:09:05 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:09:05 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"westeri@kernel.org" <westeri@kernel.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
Thread-Topic: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
Thread-Index: AQHdhJNpKnoQsAKwc0CvZYhRSNimErdUdzYAgAFqT4A=
Date: Thu, 10 Dec 2026 07:09:05 +0000
Message-ID: <f2e409ad6ea51a98c694f323d221c9bed6c9f9ed.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
	 <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
In-Reply-To: <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SE3PR03MB10440:EE_
x-ms-publictraffictype: Email
client-request-id: 542afb23-d525-4fb6-9dd2-a1d103402cb0
request-id: 2156a9c5-6af2-4db7-c169-08df568c7a06
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|22082099003|261021135927099003|261022105027099003|261022075727099003|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|18002099003|11063799006|5023799004|4143699003|56012099006|6133799003;
x-microsoft-antispam-message-info: dU10bdTFeWQCiZY3Ki7JLQ+pYqRPT8B+zYpZnIX4La3G83vV/U9vMgL/dVa3Q8sLE8ZRomtLvowMeD6tUHs+XD01KyyUPsrfTA0EvA76angyYvs/g/711T0k50cvZOPXNPWP1i7Ds4r7QUl+rGQGOqjgI0UOZoYjCiG8vDPQJ+o/j5spBZbG2UyTCETVAGUG/PDuHsnJJKslgllRoP/Rhv6qcWre2GQq2T3wgKWfycPsyEyBMmTVkpeoqUS1kJVGwq2HLNRFBQWWqdJnEEg4X6Tx+UFhQQtAhyJqDIYkC332u+nphLkVVxMW55Dqu7wFI8I/6WpoKqAZua4+wTs4r0BcMMGG44N74yAtjA/KSnwhRfu+vdBoJPJZpkAfLv+j7ZUethllGYOBZLTjx92F/ZxP8xuT5XcFZB6C2pqzTRDK+f4j0HNS9fE3xiZw3q0j2SqESboWqcfVZ34VInGigcOItsYxa79G/0OFya/W5hmdeljM8nj7cWb06e3f50uRXE9dYfpkMy1QVOyBgtR2xEEKN88AcN1L7jxycQ4jSXWEtpzpGhdGspiQifAuAC3rt5D1W2QtT4BBUL5x5Aa8XAx9SyhqMSZo0rZFObbw/nge4XR6Ptx4zXUnqis7lj58kgPcHiFRLA+3Pa70kMFeq7B3meoiydb6yzsHvF/EpFo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(22082099003)(261021135927099003)(261022105027099003)(261022075727099003)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(18002099003)(11063799006)(5023799004)(4143699003)(56012099006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OVFqY1E0ZVNrTG1NRTYzTy9XVURWbUxVL2RZYUpwanV1ektyN1JIQW5mbGNL?=
 =?utf-8?B?b2ZXcUdaVzNQTDhNYUFndjAyazFCZG03S1c3a25xN0hkZWkxTlJqR1ZGbXFK?=
 =?utf-8?B?RTVEU0N2aDdQUFpRUzJQRHpkd0FUcDA0bmxHc0JIK3VYV3VlcjdOT2VldnNM?=
 =?utf-8?B?cXhJY0xuWlNoU28rUGYrZzJoM2g2bzV3eUJoSURPY20zQjVjRms0Zm5JVWp4?=
 =?utf-8?B?bFhxdHQ5dUEvT25yZXVBb21temNUMTRsTllqMTlwL0QxVzhScm1BTWdiTENB?=
 =?utf-8?B?R0hXa1NGdUc0TnNVVXBHbmU4TU1JOVRmdmY0VlBBU0JJVzdzT1FKN2dhOHZG?=
 =?utf-8?B?QmdQR3BXYnV6OXNJcUNXODdpV1lJd3VMcEFPYmQ1dHgrWU0vcjQ2RUtQZ201?=
 =?utf-8?B?VHF0YndvaFFUSGJuZVF6dnpBQkNsYmlnVnpJMUZrcWVzZEVlekhkcDE2ZXZz?=
 =?utf-8?B?VGRRNnB3Z0pnK1orcjBuMFZBdU8rVDJkWStMUGVYeU02L3grYVZ3OXdKeE9Q?=
 =?utf-8?B?QktZRHdPaStQNEpuMDQyWm1ZcndhZWNlMHhLdWpUdjJvTzBBWk9PMDBXanFu?=
 =?utf-8?B?dS9pTkE4TDJaTHZZL0JYQzVmV3o0Yk1LOTVqVGxhaEtSRGMwKzZvdUtwUDNV?=
 =?utf-8?B?Z0VRTTRXVXRQZmpoeGpUYnZhdDZUUDRab3NSSEMrUkhoMEhVbE9DOXB0MzdP?=
 =?utf-8?B?dFhpNlEvS0tETHFDVlMxSU5NQkxBOEEzQ0ZYYzhVZ0F4VzZXZlpvVkdVMmZE?=
 =?utf-8?B?cjF5bFlaVkF1b25iaUIzQjl2aitQb1NqYTVaTzUrNXAxT3JWWWpMakJhcERw?=
 =?utf-8?B?RUUvdXVCV0haODAvcEljRkdlVDdpY214ekFoWkhRRmNwTnlITFhzSW5yY2Vx?=
 =?utf-8?B?aVBESkZSVDRkdzRXVURITEswMG4xMjVFTkRDZU9ZZ3pFQk1xSHJPdU9kcUNy?=
 =?utf-8?B?YWtlTm5lNWxpMnJkajFlY0VGMkE3RThPYjM3OUlkTStSZXVRdlJiby90dk1U?=
 =?utf-8?B?RTV0N09aY1JhU3JtK0FKbHhTVmNab29KajlmT3VOMjgxSXowQk5yYmFQdnVU?=
 =?utf-8?B?aTh5MDRBT2c1OWlDL0ZWWG43YS9Nb2RsTEVOQlRFcmo1VVpERHdnaHNXcU9R?=
 =?utf-8?B?QWRJdy93TDdnN0tyZnVobDVVZVBJS0piV2N6MG9PZksxTzNkMGNyODlqUVhF?=
 =?utf-8?B?cXhHbW91ZmNtNGR3Zno4Sjh6WFYrR21MK205cTA3VnhiNTU0UHNkRE5saG1j?=
 =?utf-8?B?NmYzQzBveE5jbEdCdG1va3hwSGwyNWFkQ1NKMEpVWjRiM3kwSWZDUmFucUdn?=
 =?utf-8?B?K3YwWFl3V1Q0OXlZdFdQQTJ4aHl3dmN5NWh0Qy9rODZNT2RGS2Z4Vk8zUUVF?=
 =?utf-8?B?Q0JtYnhOekJQWHhqRXhyamczRWdtdXpldEVXSkJDTFZILzEyUzQ2RDBhKzVH?=
 =?utf-8?B?SlJGV0lNYkEvTmFscG9qaWRjRHY4cVV4RlNFa1lmTEtpYjc2MWFtOFFic1Y0?=
 =?utf-8?B?Y2ZSMWt3aENvNlBIMVp4MHliMHJEbkY4UEYvNkJ2UGtFWjRqWGlORnY3c1B4?=
 =?utf-8?B?NFJxcVlDSS9FNkM2eTJVOFBXY3h2VnROeUMwdkYzNldHRTZJbXRibkFkTThj?=
 =?utf-8?B?Y1hjZ1k3cjFlbHUyTEJjQTVVUnN4Njl3L3hlSXJzNWo4QjJHZ0NQdWxOYXNj?=
 =?utf-8?B?WXhzU1YxQ2hXV3QxUHFrcG1ZcEVDSEt4TmZBSEdxN3F4NWpGcG03NFQ5UWVq?=
 =?utf-8?B?b01vWC83T1RpRFRab3dZWHZxbVc5RjNQMm9IZEkwcFlGY2dpOXJObGppZVFa?=
 =?utf-8?B?RmQ3UTNjTlc1bDlIQ0xrN0IvTDlRcXJqdVU5MUgvYVpNaUh6QS9RQVVvR1Mx?=
 =?utf-8?B?dUlHSlprYkk4L2JIcGlFLzEydE53aHUxLzRTTXJ2QkIzd0o4UWRWUlRZc1Zp?=
 =?utf-8?B?VEIrbjhkak82dlJDVjZaRDFlYXRnRmlNZHVDUDJpRXgwMndZOERhMm9lVHp2?=
 =?utf-8?B?TkVVWVVJM21YcXh0Y3NXMW5OdjE5Y28wTUt3V2Y1TmZXTmREeE9FTzh6M24v?=
 =?utf-8?B?UXNOamJCYUlWSWxMajBpREpJQWJFb1cvMnZ2RE14U3l4d2dOdmdyTE5OYVU3?=
 =?utf-8?B?cnA0RkpwOHh1dHZpTE5vNnRUZldraE95THQ3TUJKYUdMd2FRM0UwTDJucUlF?=
 =?utf-8?B?eXNxY25GRlpaK3BtTmxyTExoYkJUN2Y5SzExeHV6bjQxV2UwcGI5emhXbGFG?=
 =?utf-8?B?Y2FWYVNJeXJBeHJxbmNhanVzUmF4M0l4bnN3aWxOQlpkMU5od3NlVGR6UjJi?=
 =?utf-8?B?RFJWbnlPbDhQeks1a2hiVk81VnRDcTJ4RDJGTmh4Y3Ezc0FEbzlyTFRRWVJh?=
 =?utf-8?Q?SrCF0iYow5RDdGAk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <200430336A305B47AA5DB82E14424EC4@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: V0jpPp3L8OSXYE1/andLqT601w4WMGg/tFCVgk6pdvuGUxVa9rFQ6o0OjdOuQGBpVivKAnh9JLGdm/UY0Eu/lchsn4C6mfe3ifkTxO6SnwJV/JsiezvlWdBLf5lCT6Z7C2L9+hnrbcemv1pyk4vAKYnzgaNElEtBmU+Heq1Sct3FZNuQ4Z3ranLWeiAr63Qh+nh4ky9UwZ0bYagLXvq2ygs9DV0rV8TwvPxWJte3HQrewLQL/4WPoyL+sueww/f9hK/o9hBLDkHQmpe/oVKOhAOtoIn6yXite1ctD7YVU9sjlny9UNkjPch8W2K9Yf9vOCZ16VChtdKdz4+Vf26B8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2156a9c5-6af2-4db7-c169-08df568c7a06
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:09:05.2400
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: a8LOXXp5evPGoDAaJ4EU5CcX/yjSRruKA0gC3To5uuPORZtsiwTSHXqHxJiTsMC+Z5w1g3xywvgLdL/zRyimh89XkwrhcyA49kyml8nSM5U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR03MB10440
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDEwOjMyICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi81LzI2IDk6MzMgQU0sIENodW5mZW5nIFl1biB3cm90
ZToNCj4gPiBDdXJyZW50bHksIG5oaV9zZWxlY3RfY20oKSBpbiBuaGkuYyBkaXJlY3RseSBpbnZv
a2VzIGljbV9wcm9iZSgpDQo+ID4gd2hlbg0KPiA+IG9wZXJhdGluZyBpbiBub24tbmF0aXZlIEFD
UEkgbW9kZS4gVGhpcyB0aWdodGx5IGNvdXBsZXMgdGhlIGdlbmVyaWMNCj4gPiBOSEkNCj4gPiBj
b3JlIHdpdGggdGhlIEludGVsIENvbm5lY3Rpb24gTWFuYWdlciAoSUNNKSwgd2hpY2ggaXMgc3Bl
Y2lmaWMgdG8NCj4gPiBQQ0llDQo+ID4gY29udHJvbGxlcnMuDQo+ID4gDQo+ID4gVG8gYWxsb3cg
dGhlIE5ISSBjb3JlIHRvIHN1cHBvcnQgbm9uLVBDSWUgcGxhdGZvcm0gZGV2aWNlcyAod2hpY2gN
Cj4gPiBvbmx5DQo+ID4gdXNlIHNvZnR3YXJlIENNKSBhbmQgdG8gY2xlYW5seSBkZWNvdXBsZSBJ
Q00gZnJvbSB0aGUgY29yZQ0KPiA+IGZyYW1ld29yaywNCj4gPiBpbnRyb2R1Y2UgYW4gb3B0aW9u
YWwgLnNlbGVjdF9jbSgpIGNhbGxiYWNrIHRvIHN0cnVjdCB0Yl9uaGlfb3BzLg0KPiA+IA0KPiA+
IE1vdmUgdGhlIGljbV9wcm9iZSgpIGNhbGwgaW50byBwY2kuYyBhcyBuaGlfcGNpX3NlbGVjdF9j
bSgpLiBOb24tDQo+ID4gUENJZQ0KPiA+IGRyaXZlcnMgY2FuIG9taXQgdGhpcyBob29rIHRvIGF1
dG9tYXRpY2FsbHkgdXNlIHRoZSBzdGFuZGFyZA0KPiA+IHNvZnR3YXJlDQo+ID4gY29ubmVjdGlv
biBtYW5hZ2VyLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEtvbnJhZCBEeWJjaW8gPGtvbnJh
ZC5keWJjaW9Ab3NzLnF1YWxjb21tLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHVuZmVuZyBZ
dW4gPGNodW5mZW5nLnl1bkBtZWRpYXRlay5jb20+DQo+IA0KPiBUaGlzIHRhZyBjaGFpbiBkb2Vz
bid0IG1ha2Ugc2Vuc2UgYXMtaXMsIGVpdGhlciB0YWtlIGF1dGhvcnNoaXAgYW5kDQo+IGRyb3Ag
bXkgdGFnLCBvciBrZWVwIGF1dGhvcnNoaXAgYW5kIHRoZSBzaWduLW9mZi4gVGhpcyBpcyBhDQo+
IGJvcmRlcmxpbmUgbWVjaGFuaWNhbCBjaGFuZ2Ugc28gSSBkb24ndCBtaW5kIGVpdGhlciB3YXkN
Ck9rLCBJIHdpbGwgY2hhbmdlIHRoZSBhdXRob3IuDQoNClRoYW5rcw0KPiANCj4gaW4gYW55IGNh
c2UNCj4gDQo+IFJldmlld2VkLWJ5OiBLb25yYWQgRHliY2lvIDxrb25yYWQuZHliY2lvQG9zcy5x
dWFsY29tbS5jb20+DQo+IA0KPiBLb25yYWQNCg0K
