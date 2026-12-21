Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855015;
	b=3m3Dw8Nf/Q3p2dd7PHGfLISwzSaoq/bWfu5VaPWjPXrQvk+SdP9golkQVKy1kdu8lpJq
	 wB586aS/ZG02W7HFDUUrEDgPPuyZ45rSCK7I9e1+RXniS4VOzkqxN6IeD6U6hq3GcAs+/
	 a5AYvxyVEwk26Q2eGhiH0fErxDVjYzeB4Zb2P0oiL1eaxkzm9VpaTcSPFjN7cJ9Rwkx/x
	 fV7tx01eb2lDi2xaCFVfkFbAk1MkRcDUwcYWhNge9bhpD5gVSu+hzutaTqv6zEG7YSkZy
	 5G425808ifOuVNyy49JwS5Z8dtS0KNSX1SfxtfL3aB8IpMTCRGBImiWc33hCRyPCQ+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855015;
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
	bh=fxggZYfJgzmRjvCZ/vKEEFIr0nCtc8j+jgyxhO92DiM=;
	b=E2jEpTSGx6SvInGqUwWchDCTQsjQWL5FA6zDuGLr1/wivn9k8qe5fGPXJQVLJX2L8pPK
	 frrAD6CMUTW3Rkj6uIC1IBh1ydj/9er4uXx8/dHHt3DARyy6g2CLMiu4gFRg9jSAjtzdM
	 4Z+47CsvJt/FfpZQJJqP5vG8Efhf93ejB5tSoua4J3Gecjt/0kNVrjBJWCZqF/J6x2EQt
	 GX7aNjpyM24my6oy0/g3gFgEBEjTiL5ewCoGPvjhRVoLhVPvoHTmNRN5WGa+FJIhz0VLu
	 umxue1/wEgJlEv3wEiEM/VKcGyn4PPoc4JtV3oOMorl4XHDCuTw/29JTVlo6jup+DkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YdScsYJw;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=RQpHAqh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A725C606A31A;
	Mon, 21 Dec 2026 12:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A725C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=YdScsYJw;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=RQpHAqh7
X-UUID: 73f8df04fd3711f1b9cf3d4034dccee2-20261221
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=fxggZYfJgzmRjvCZ/vKEEFIr0nCtc8j+jgyxhO92DiM=;
	b=YdScsYJwGVw2udGIMOWM2EQrSDKXZ19cJsByvvjhwLsMmWzXeKgYBP+9l0ChVzcDpxa9whJcQTSaoZnuv2BvuyfFH93RsHLNdOi83fGOj/jS9rqhw9wmBvjc6U87O1HX+pWqgeHylpDuQAE5wIqAjvJtwPpBqPj5ZyhSmF2Xvdo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:6de23766-037b-4453-ba0c-45940c164b2f,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:076cb738-fd43-420b-8d3b-9ffa86b11dda,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|160|836|865|888|89
	8,TC:-5,Content:0|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 73f8df04fd3711f1b9cf3d4034dccee2-20261221
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 760468885; Mon, 21 Dec 2026 20:10:03 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 20:10:02 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 21 Dec 2026 20:10:02 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RvsF8sKW2y03QqkntBvVbUOwDW15kfV2g0tqQx82foYxtKoqG6hWIQTCuYELPkTfFDHE4rLr4TPRdo/FuZdUukR1yVH9e4OfzcnuLBTSDXdqmgRg6dpMnOO815SQ28dDJ6qUjnak/zLnsIjEXLJtP5s5vHxpMZK2z/m3BSyPwk6W7EsKsUvODJlwhlDh0L3AIUfh37GkEnjWlIEbNfXQC545SNr6qKFGEhQwq3L5rYypZ9h2AmDRLDk8+oZP7Lcvum1BhIJkdPxx6cQvYZl1C3oHSpb5itPglQylSu1ETWUDq7mc2T4o6TYF4JTMOkxXq5LcKwI5qzdSNIPtX2WVnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fxggZYfJgzmRjvCZ/vKEEFIr0nCtc8j+jgyxhO92DiM=;
 b=uExATkifBfYVU68d+ITlYfWesSceqU7KUuxhRG+9JdX3P77yxtc4EYk4lSC+JSlE0DP0H97fyrPVuLP49pzYOYSNXjR6Um/ebtmD1oAR9hITjRsIJiBdHgTEH8SoFlmEn38s/Go3hVtoTjkPIv/Wv4Qw/SxDOV1QgHdWm4wankH44QhWVkDWAO625ehVsUur/Ok6gFjv3cWox3ja1eMRsdBjJ+9slVVEGe1O0WOvjQucq8A8j2tySGhWZKzzE8bu+6768ujTblyjhhRcOdJz4gaIbNzXbPdPrPZzEVou8dxwZY1kKa+JBc3dp2OYoOxGp0/FUdy+YsHvPB6kDI232g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fxggZYfJgzmRjvCZ/vKEEFIr0nCtc8j+jgyxhO92DiM=;
 b=RQpHAqh7BBV+LnbRqv4jy+3LzSt++TaSWdW9/QTEFmvrN7q8GI04x2p2WQlFj9s41tHrHuZecb2qiWxYSkNevFw/NJ44pzmdYq67d/bYf7A+/KjYiEIdFD3SXOphObfBPYvaMTXIcsGI9FBtZYwY1eMOnwDHr9x/DL8SuFgLAI4=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by KL1PR03MB7971.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 12:09:58 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%4]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 12:09:58 +0000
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
Subject: Re: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Topic: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
Thread-Index: AQHdjrcLmz7Fs4aEYEmKSLI4xq0n9bdig1oAgATnm4A=
Date: Mon, 21 Dec 2026 12:09:58 +0000
Message-ID: <9b38f54d9a43e315f7a5e0142494f0fbe6c4597e.camel@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
	 <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
	 <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
In-Reply-To: <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|KL1PR03MB7971:EE_
x-ms-publictraffictype: Email
client-request-id: 988fb181-a18d-4a94-90a1-13942faa9a07
request-id: 8aa31ffd-a8b2-49aa-d0a6-08df5f5b5503
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|366016|376014|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|261026121527099003|4143699003|11063799006|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: 66bnqwrBomekEFdjvtJuk+nq9D5CBog32Ck7kv282SaFcqWD/UgobPIdSniBwSaMW1nZ4ie1AVDN7Ukf103GLNv9p+KppgtpqRAn1MraU+ciTrXvNIv+UHrV3udqVn6BDJxXx4lIXsrzehIsJc4cMz6a0MsZyrHiCcgAhgXHKlP7F/w++obV4GeQvdfd7AGJYDigfjbGh/NZmBq6L2QzODYkhuRn/idKAG1XSop3Nv1sXewxQuNGevpyK7EsZGm4CwLDxbjDdrwbpGjUOtJ/0iqfwvv1FdDC3DW/ovUHlYhPntVFKpqryG99OpNqAsFo5vDZQI0KuO1bnzKPnn/yUXDs4/Ky21cEzzTVSpE3H3L7Rf2lyInjM7YV0SZmcdW1kj/v/8CcneyPfH5rCN41rWNFVn+/+4yx7vU1n/Byw8KkC9xzcsKeghbbpjbpH8gyWZpcLZxthAxdANs+p9NJfd1snRgXFEXjSW+STLfx6eYJdNW2c5ODsqI8qxxFnFbyX4p29iMsNtvHWf0kc2fwvLilSLMOdD5184lsGEu/5mpz+8tl2u9XYxh8tY3isNUQleuin9U7RiaYUitg3ZJS70h411aR6NpSCZ7O6OIZRdgAlIkV/Mda50WhGEFgiUPku/eSd6PLfsfZmIzVp+SqgKgKkuYyhRASRY7mp+zMoko=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(261026121527099003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VUw1U0p0c3VRQUpNUlhwVXYrSkFRdFF3Yks5RG51aWk1cmxJQWRtcmJQeUkv?=
 =?utf-8?B?VFI1bTRNZXp2MGZKODZGdWRQWjkxdjk5a0tvNWhHYStGR2s5VzVTUVJ1c2Zy?=
 =?utf-8?B?cjgxdHpNeWhGWlpTVzlyM2pJb1d1TFZ3dmFuUVdTY285ai9sTFNSNFlUMzk1?=
 =?utf-8?B?OEh3OE56Z2pUSUJIbVVsOVJEbEtmYmhNekd4TzdwbHBGRHh1TytJZW05OGVI?=
 =?utf-8?B?ZUpnemhNaFJtdlN3eFNzSmxJVmZCb3ZtWTJmTW1qUjFDK2RRclBUZjFKblNR?=
 =?utf-8?B?TlRtK3VNYVZaa01GR1FxMys3Y1FmSlFCOGx2eGJkTmNqL05VTzZEcDEyWnNn?=
 =?utf-8?B?cjJMVkw1eUNyNFJqK3A0bms1RDM3TmxIK0hlRWNrZXV3dkpBZjNteXh6MXBV?=
 =?utf-8?B?SFlwUXZLY1owRkk2SWc3ZkJMY0tBN3diRGlMMzlMaWxxR003b094ZGFsQ1R4?=
 =?utf-8?B?V3Z5cEZzYUsxQ3dlMEc4UEtNc2MxZ0J4THMxZzRUNSsrUzZmK1BpM0l3NXdM?=
 =?utf-8?B?NHJZbE9HWmNoMnRSTW5aSjExZmJVS1pEeHlFSUFMeUthV21TdHcvVlk2bmcx?=
 =?utf-8?B?eGR6K3NwZEhzQ2piMVE3ZTJ5cHptckxFWnRrQVQxVG9mR1o5NFhoV0RZZVJ6?=
 =?utf-8?B?NmpZeVNOUXorR0RlMmhUblk5NzNiUGcyVWpQRU1LR29PNXN6bWIwZTA3bFo4?=
 =?utf-8?B?d1QvaGlWaW9JR1NYejFyamQyOWs1Z3AxMUlranZtZ1lVaFN3cWRXSEpTVExB?=
 =?utf-8?B?MVNtdU9lZ2FITVNoYU9jMS8yZnBwdXdZSHoxRzRmZ011dkxaTzR3L0l4cEVL?=
 =?utf-8?B?cUU0MzRYNDZWLzZUWTZpdi9sN3dNUG84Z1Y3NFd6S0NKMU81Rm81NThONy9E?=
 =?utf-8?B?bWdLZnQxbFV2cUROMk9HOWh1NnFhNG95NkxTeFduY2ZQNHdweW9ld2puVHJn?=
 =?utf-8?B?Y0lPOExGN0tXZzdCbVdDa2l3UXJYQnFZN09XeGpEdXJZVWVpVzNOR0NqdllK?=
 =?utf-8?B?bGVIUWRmU2hWVGFaTmtvSnhvZk9oUFNlK3pjVGlXREF2U29Lc0RyeXkwYWVW?=
 =?utf-8?B?QnFaZzlkRmQ2ekpxTnFtSXJJL0JLcUFnMGhDMnhGcWpZNDVZV1pUY2s1WFJk?=
 =?utf-8?B?cTArWTV3UnUvbnQ1dDlmL0lpN2ozL2grL0NGUGdZTElDTDBERXM0dXBuRWI3?=
 =?utf-8?B?N29oa1ZwTEM4Qm94dFVkU2NJc3VkYkdScHJJaWlCdTFwekt1R0d6d1ZxYVFl?=
 =?utf-8?B?UWIraVNRL1BQVTlpWmZ4c2RKR2JYZU9yTWtzWmVCdllXQ3dWVVF0cWMrQ3BQ?=
 =?utf-8?B?QkFOaU5KYUFJUTNMZ09xSTg3dEIvZTdIc29mbTFZczJ5U3p3Mmg3amZPSmFk?=
 =?utf-8?B?Q095dWM4TGxpMVBMWW1pb1ZQV2NLalpZT0xlajVTaDRxNTdhenpLK2d2QmVa?=
 =?utf-8?B?NXVNNzNBTkRWUDkzOTZZTmVhbVdvTnRpSTV4YVVHaWROL0sveGVTbE4vbFhP?=
 =?utf-8?B?MnU5RndtSlFZcVdJa2pJL1RRRGJEVk9WakRpWFhMZVJNZENHOWQxRWxVVHg5?=
 =?utf-8?B?STE1UUV6cENlL21XTjc3cy8yYWFxMHNMdEF2bEZ1eEFFQlhoN0prN1o1a0tk?=
 =?utf-8?B?UmJRRUpTLzMrRzJObnl3MGM3N2xHTXJpeHpoQnlZQmEzSkwrdFR4UFVjNHdJ?=
 =?utf-8?B?cTRWK1JkZnkyTkQrTWhNSGlnbFUxaHhzeFhJSHR0bXcreTJQUjBHdk1CT29D?=
 =?utf-8?B?VUQ0OFJEQnh2NmhvTDl4T3VpbU5PVkVkQjVWdzdTZEJxMGk2bHl4MEt3aEc0?=
 =?utf-8?B?ZkN6T0hiMjl3ZVdWVFNwZ1VUYUNjT1BXazk5c3lENmcrcGV3cVlwVTFaV3J0?=
 =?utf-8?B?Sy9TOVBSVUN5NVo1WXR1MVVtaXM2alFEdzdjQW5ralYvTnl3dG1qcjJzRXFQ?=
 =?utf-8?B?M0l3MEhZN0dNeTZFanhKQkVQamY1MWFqZDJadXMrSzdCSUk1MjA2L29WTnhh?=
 =?utf-8?B?RFcySVNXVjdPbVp4QS9TRVdsNnlncGRmcFJvZ1hseHlxZHdoYTM2bitJc2px?=
 =?utf-8?B?ZWV4UWwzaUZHOGkxOUlpZytVVm1GNkRLZzRCZGt0S0VrdktMZXVnc0lqSVpN?=
 =?utf-8?B?dEVFVWQ3eC8va2RwMmFOWGRWSUdQOW9TSFJZODJZQVg3NTF5MVNGTnJmOHpU?=
 =?utf-8?B?THRObm50TjEvRmE3eHFzSXd5bHcwcCtrb0p6ajRyRUVXRkxyQ04wK2FlS0ZE?=
 =?utf-8?B?MTcxZm9aSTYxdlVXWWV1S1NrdnBZOTAreVZpdGhucjR3WnZIM0xPNjZleWFU?=
 =?utf-8?B?MzZmcjMrUFY3RVJqMGJlaXFtaWpWelJaNVZzbURCbTFzQWJROEZHblIvZitO?=
 =?utf-8?Q?+RdNsCK3Q3XAwyps=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1B454FFDA597764787CCAE06C8B2D575@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: VEQn5acRIilbf3KIKxCL2/3gv3H6ylfu6ydWiUAWtz4UCoIVaNZIxgV0zkU61i6+XElYn3+AiIM24wCiXnaMnI7X5zT/Wrf75ZK2HlCXnpBT66qC00Sv4pw/Wm3vDCbSMwR0uEfsIY/z8Re6sg/y9Kcw1zbpJLaJM3oOl+bz2gs31iorgj7rDkT+f2IowK+rySr3FDf8CsFyOrxlXI/hro75eeM5aFfJgqe3bfg0gJEU6x6M/gfBvbuVYOoZPur3aBsyKe3ESQShvIgyhjX10+GlxEnoW19js5emu8b33lUHGpDAChx0gefkiaFhepJY6mah9bg0aZdqrylxuMkxEg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aa31ffd-a8b2-49aa-d0a6-08df5f5b5503
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:09:58.2589
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3cEiXVk1et5UaghAVPUXCuTtjrxnkppUr6FvkKyBghy1S28vxjhuV5ejR1L5lobc96hPIpg8s2SHEapYKA6p9CjwTO4KwfXEfQ1sjoKo1jU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7971
X-MTK: N

SGksDQoNCk9uIOS6lCwgMjAyNi0xMi0xOCBhdCAxMDoxNSArMDEwMCwgS29ucmFkIER5YmNpbyB3
cm90ZToNCj4gDQo+IEV4dGVybmFsIGVtYWlsIDogUGxlYXNlIGRvIG5vdCBjbGljayBsaW5rcyBv
ciBvcGVuIGF0dGFjaG1lbnRzIHVudGlsDQo+IHlvdSBoYXZlIHZlcmlmaWVkIHRoZSBzZW5kZXIg
b3IgdGhlIGNvbnRlbnQuDQo+IA0KPiANCj4gT24gMTIvMTgvMjYgNzoxMyBBTSwgQ2h1bmZlbmcg
WXVuIHdyb3RlOg0KPiA+IEN1cnJlbnRseSwgdGhlIHByaW1hcnkgaW50ZXJydXB0IHJlcXVlc3Qg
YW5kIHdvcmsgaW5pdGlhbGl6YXRpb24NCj4gPiBhcmUNCj4gPiBoYW5kbGVkIGluc2lkZSB0aGUg
YmFja2VuZCBQQ0llIGRyaXZlciAocGNpLmMpLCByZXF1aXJpbmcNCj4gPiBuaGlfbXNpKCksDQo+
ID4gbmhpX2ludGVycnVwdF93b3JrKCksIGFuZCBuaGlfZGlzYWJsZV9pbnRlcnJ1cHRzKCkgdG8g
YmUgZXhwb3NlZCBpbg0KPiA+IG5oaS5oLCBhbmQgcmVxdWlyaW5nIHN0cnVjdCB0Yl9uaGlfb3Bz
IHRvIHByb3ZpZGUgYW4NCj4gPiAuaW5pdF9pbnRlcnJ1cHRzDQo+ID4gaG9vay4NCj4gPiANCj4g
PiBTaW5jZSB0aGUgaW50ZXJydXB0IHdvcmsgYW5kIElTUiBvbmx5IGludGVyYWN0IHdpdGggTkhJ
IGNvcmUgcmluZ3MNCj4gPiBhbmQNCj4gPiBsb2NrcywgdGhleSBjYW4gYmUgbWFkZSBlbnRpcmVs
eSBwcml2YXRlIHRvIG5oaS5jLiBCYWNrZW5kIGRyaXZlcnMNCj4gPiBvbmx5DQo+ID4gbmVlZCB0
byBkaXNjb3ZlciBhbmQgcHJvdmlkZSB0aGUgSVJRIG51bWJlciBpbiBzdHJ1Y3QgdGJfbmhpLg0K
PiA+IA0KPiA+IE1vdmUgdGhlIG5vbi1NU0ktWCBpbnRlcnJ1cHQgaGFuZGxpbmcgaW50byB0aGUg
TkhJIGNvcmUsIGRyb3AgdGhlDQo+ID4gLmluaXRfaW50ZXJydXB0cyBjYWxsYmFjayBmcm9tIHN0
cnVjdCB0Yl9uaGlfb3BzLCBhbmQgY2xlYW4gdXAgdGhlDQo+ID4gZGVjbGFyYXRpb25zIGluIG5o
aS5oLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IENodW5mZW5nIFl1biA8Y2h1bmZlbmcueXVu
QG1lZGlhdGVrLmNvbT4NCj4gPiAtLS0NCj4gDQo+IFsuLi5dDQo+IA0KPiA+IC3CoMKgwqDCoCBy
ZXMgPSBuaGktPm9wcy0+aW5pdF9pbnRlcnJ1cHRzKG5oaSk7DQo+ID4gLcKgwqDCoMKgIGlmIChy
ZXMpDQo+ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gZGV2X2Vycl9wcm9iZShk
ZXYsIHJlcywgImNhbm5vdCBlbmFibGUNCj4gPiBpbnRlcnJ1cHRzLCBhYm9ydGluZ1xuIik7DQo+
ID4gK8KgwqDCoMKgIGlmIChuaGktPmlycSA+IDApIHsNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIHJlcyA9IGRldm1fcmVxdWVzdF9pcnEoZGV2LCBuaGktPmlycSwgbmhpX2lzciwNCj4g
PiBJUlFGX05PX1NVU1BFTkQsDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgInRodW5kZXJib2x0Iiwgbmhp
KTsNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGlmIChyZXMpDQo+ID4gK8KgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmV0dXJuIHJlczsNCj4gDQo+IE5pdDog
dGhpcyBpcyBub3cgc2lsZW50DQpEbyB5b3UgbWVhbiB0aGUgZXJyb3IgbG9nPw0KZGV2bV9yZXF1
ZXN0X2lycSgpICh2aWEgZGV2bV9yZXF1ZXN0X3RocmVhZGVkX2lycSgpKSBhbHJlYWR5IGxvZ3Mg
YW4NCmVycm9yIG1lc3NhZ2Ugb24gZmFpbHVyZS4NCg0KVGhhbmtzDQo+IA0KPiBvdGhlcndpc2UN
Cj4gDQo+IFJldmlld2VkLWJ5OiBLb25yYWQgRHliY2lvIDxrb25yYWQuZHliY2lvQG9zcy5xdWFs
Y29tbS5jb20+DQo+IA0KPiBLb25yYWQNCj4gDQo+IA0KDQo=
