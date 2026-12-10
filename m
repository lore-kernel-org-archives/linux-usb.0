Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887324;
	b=BzJiOXRCcJ9oTyVEJjCrGSo7qE1kYcZve+qyGpWJsYsjK6eoV8ijCLk+/arB7dqmAq/Q
	 moNlTXNFyt4LN3+B0rHMsR6/oKzqFKLQ0EIQvWQ16YkeGlqo5Cw5FnmlYaYcUfL45ya/2
	 FIczRlqEcF8EBoWWr8p5g3F3IxzxAOlt/51bsw3m9kHfSkp5EJFDOUJ0fHj8dPBZa5+LC
	 yXygXBzUar2bZLtr6qS16y9Bpk67xDEfuogzWd+3T/dfBY9w1/HoaX3a31PhaIlRWFQUG
	 c8yTJUWs2J/gxrNXaVeEilcTfeA1ZtgEI+2D3bBItppMm9OJv24QxNsFdKX4m0mxCDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887324;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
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
	bh=M8D5lMGNcUOGdidibwz2qdioocRMY8PXNhQl2eW1B5A=;
	b=nMkpxhdjyCWoMUIPL5BAOH7IPK5lugfUmnSJ6mqkTKUFNWaM86OMgs40fS47U524CkeT
	 6PhSmOdsC8y86kxS6V3fPUskas72fkeOxXm4EAYL/bL3VmdPoUtTtzYEY6IenSEoSoNGr
	 GDGAsED5ASINScr1u76h23fGutFang2nUWTfK1aEV4UNFLixgoR5e8gaQRkP0yMnAlaLn
	 21R0h3+aW90FOczptoIYQqTzaLBvuZ48vvy4BPrOj8Bba5GVqkgMfyHm2BkCWlPUT/6aG
	 HBuH+UaxhqbfrUimn7evxiMbHjU8iIZNciog4rYRcfTjm5KIXDx4KVQrVQW3iZMfMww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Wt8IRhWB;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=eWJovPzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E82D606A31A;
	Thu, 10 Dec 2026 07:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E82D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Wt8IRhWB;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=eWJovPzV
X-UUID: 61105fb4f46a11f1a7aecdb2598be72c-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=M8D5lMGNcUOGdidibwz2qdioocRMY8PXNhQl2eW1B5A=;
	b=Wt8IRhWBmuY5QvFK7pQBjqVLH7MXY0hXDlRB3rU1TF3MQrCv8dXIj7cU1rDBb4C7V+uYZb/jNbBbr0ui/PGJLXp2nDJM3EokLDeq2RDwnWix0zMdgIONv0p0SwvCym+VtH3XfSJOOwGLIOq3mfnJsJE8qq8BABoMj53JO0yu15Q=;
X-CID-CACHE: Type:Local,Time:202612101521+08,HitQuantity:2
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3dc9710b-ffc2-44ff-8baa-f79c7cd93b32,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:38ee9f65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 61105fb4f46a11f1a7aecdb2598be72c-20261210
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1327956138; Thu, 10 Dec 2026 15:21:55 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:21:54 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:21:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ugWngVK6oosNdcXafKA81H/X5HKQSDw0UUWR2ERrwZ1c00kmIl5qOtea+KndCWu7yVGnrhBmQ45qT4rCdBrUXCx3MYKNH4BqJ8Adzte9h8+L9cKR1OiXV8w1pMKnJ0CIYp2ZcgHT8VQtlTZfvnPFO9L4Tc+0MqRfiH1bt1SwQe1PXy6+f+RvVgMH4fDte+amKH9cfhAamxnOVgatYimTrZpwpA+mWKP3seOiArjR/wJ2X7HQrml6Mqy+wYgbqDwmYmMaozmcCfAe6Vu0An1BqVFzVhaTvF0vyflepSeSJm5PkV3tnuCWmGqlXQn62ZJUUx5cMFrHagS2Kd6MIMULBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M8D5lMGNcUOGdidibwz2qdioocRMY8PXNhQl2eW1B5A=;
 b=MlhFu/8TUEGN25t8asuY3N8GMz5KT3mJVttxOKcHjq6bilpveTnjkWCTsrsfZgF94zOAbjtQ00DQ9PaBDvyA75e2yGPAdSUPOOq52Pz0JKOPDSk0aIVImk9eJhyuZpDYElhbVi70SjQVIbnD7fY5QEq9H+HMXub3EA2msn1W25BCnQhTjGz6ThQ64GmQHnSRKT5C9s1lzYoZUkSBab6TrR20JclCk5onKYqZNG5VvntXeS6T3/lO2OFs/knUWACqP5sBilFnN+tIzRyrNjcmnvHkyZVSOQAxAPQEDywpKhONwiRwycOeQkdMdX+YJhD2bb/WlYM8OAOJgMkGWod2SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M8D5lMGNcUOGdidibwz2qdioocRMY8PXNhQl2eW1B5A=;
 b=eWJovPzVEXmCxaGEKoCzvVsv3ke5I3rwbTiEC8UJoKxJxKn5Jymv1xUoMmC0GZcUXesRR5bJSQGTG0SZ2dSi0ZUKocBpLCTq3ui62dCqiDpg/1HYSFe20cRwxLr0ajx/gUYv+FJaubPQOv3j2GbznROpHHJJYvtSyC9yT7YDJZo=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TY0PR03MB6631.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:21:51 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:21:51 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "westeri@kernel.org"
	<westeri@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
Thread-Topic: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
Thread-Index: AQHdhJNpW/Et48z9VkGml2LZJcMHnrdUQgOAgAGjE4A=
Date: Thu, 10 Dec 2026 07:21:51 +0000
Message-ID: <a52ff54a4272ec1ce1f64f239dd15f85e1a1d730.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
	 <20261209062153.GE210128@black.igk.intel.com>
In-Reply-To: <20261209062153.GE210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TY0PR03MB6631:EE_
x-ms-publictraffictype: Email
client-request-id: 510da973-83ee-4439-8993-eeb5a81e404d
request-id: 97b8e8dd-b673-462f-d7b3-08df568e42c2
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|4143699003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|261022075727099003|56012099006|261028144727099003|10067099003|261021121427099003|261026121527099003|261021135927099003|261102123227099003|261026140227099003|261022105027099003|261021123027099003;
x-microsoft-antispam-message-info: pZR+yjjZ3zErNRF7IK34QWxhOHiAvDBNg2DJC1ffbhDgwqeOMmwIQY43FNYHneC8rur/pdWy5+xy6Agf+2wM6XNrbzV+zteGB3+k65rwyFzx7lewIBpR0Ro3Vsi3frCi4YNKkhEjMgQ/v9Zhx0Yhxs1PnqhE6IcYXjFYNTDe3rUaTZ/qYaUSA8VardEYwQrYUKHrNT7tpBB/mlR51O62TxgHZJ9hT1WIKPvdu0xOv50FhVvb4lHPE2BmCZ7ecYRdj3XV2cMjtfYNlBn92Sa3Py4Vo3T0cWj9rxwpTQXN/k5BzMbF6g4V3DZJIhEey1HUImLG3zDt12Mg2JWGOozIBceKFuX/lhcM7uLQr+mQQEGTLrR5CJaXkPTQLI4LXgRHTUVGTaOX12/lKupVXJ8/GuEju/7jQ2MVGa615zW6P3vJoKnuqiel2oupfSRSoPPck1KC4UyTD1+gHxykkytG5uCF6+TuRBpNr4t0gA5mlzHNtTbu7BvKCDQAj3wjpYRl99y0CuQutTsiW1vSHngw2sbjRPAe2O+PvHqWveJw2J9y4lrL0zh4jC97j8LUDubkcgYrcllXIg1nuPwESh/+iJVjcrmD5UA5ERdtvczg59YGv6nY/Yslfn2uhQz6ygSRxFbZV/MAbA9HeH3vygO0mg+sYbz7xjGc9OZsPlbZ2EI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022075727099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261021135927099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cldwSUVMRE9xZHovZEk5TFJMS3pkdlptMkJSLy9DdWd5Z2xJNGY3NGUyZ1N2?=
 =?utf-8?B?T0t1VUtHYzJMekdSc0V4SXJnOVlHSjlEVjUwWVRIZ2pCUkJpYkZYVTNTdjQv?=
 =?utf-8?B?NGpMYWZTVkVSK2RIdHhyYnZvaUdzVzYxcEMySzFUd1oraVZxN3FCRHVGeWlL?=
 =?utf-8?B?R09ieGhWbWk0bEpQdTk5dHYrRnlxYVEyUzRLSlY4REdXSGlrTkh5bmxwVUZr?=
 =?utf-8?B?WDJ3S2NOcWt5ckhUbzNOL1hpS1BSTXlZUHhVd284WisxcEovbkI0aEZmK2xs?=
 =?utf-8?B?MVgrSkUxVlZLY2RFK0l2OC9FbnVMS3UwVmFzMlI5R0xvTzNQelozb1JJdTIw?=
 =?utf-8?B?Ky82ZUZyZEU2M1R2Z1ZtUWZhdlh5aG5TNEZQV2lNc0JLK0JOdDZ4OXE0eDJq?=
 =?utf-8?B?TmJGQ0NrOW5Db1ZOaUFPZ1lQd1NtYS91b0lQY1dwbnlqN1ptZ1ZacDVjeDhr?=
 =?utf-8?B?VDd3VXJzSzVyRFRpeDV1TUZ2WktRdlVPazdqWXhuYkY1MjdacWZwM3FybUFn?=
 =?utf-8?B?VytXakQxU2ZUa2J1azNZVndUMzJ0S1pnMG5PRVR2WTJJeVhtR3o4aGV3NSs0?=
 =?utf-8?B?c3RzN2svYzBBU3VQNjNIcURvUW9RTm1aMmtsVVczY2t5ZU9VUkJjaTAvRGVj?=
 =?utf-8?B?OVlvUXBzRjh6akR5YVVaRjMwWlBFVEVaNi85aWlCbEpTYTVsYUJteU9qMU9n?=
 =?utf-8?B?eTAyTkJzRVhGdG1JSGNUMXRpVmtEeS9ReFRiSm1hYmtYOFZpb0xhRFhBM1Rk?=
 =?utf-8?B?WmdVZ2t5UjFrWENWckJuSy9KVmNYM0diSnV1Z2I4NEVIMjl5MHZ3NWlrRm1Q?=
 =?utf-8?B?dmRDQVFOaGZzT2NlcUxIb2l2QnFoZGRTZDBIeGlQbVRQMVV0ZTRVeFNZNCsx?=
 =?utf-8?B?bk9jd29UbmpiUTYrSVBzZDhqT3ZSZ2NXWVJoQWh6d004eGVhcU5JZ0lMSk1T?=
 =?utf-8?B?cDVKTlZ4UTArb2RsTFdhSXBKN25LTjN4WjZ2NzNlY0oxTnAyeHNRMVJ1cktY?=
 =?utf-8?B?ZVlTbFZFcGltNk16SUtUV2ozUkJkZEpvQWRQTCt5ZHNkTHkxYzRCZE1tOUlJ?=
 =?utf-8?B?VEM4eTRORHhnZHJQbjdJbnhlSFk3WVdwcFcwN3BaNStPZ29ObEM0WDJFaWdp?=
 =?utf-8?B?RWQ5SzlxS0NJK3Zsa0kzVlRIWSs3MTdUZ2NhNUJuTGFIV3pJZ2xidGVFaXVu?=
 =?utf-8?B?Z0FGd1ZEYTF3MER6bWh6alB4L09NNUowQXJKamlRcDJOV0xYeTBoQTdFUnlS?=
 =?utf-8?B?Y3ljSkovdCtsR3FJY2dXUkFOaUdIcWREQ2wycDRvUzBNRzdtOFJ1WW8zZE1u?=
 =?utf-8?B?RHJOMkdYYnR0RjNEL1FMY2FpMWFSb1V4TElrOTNPQTFyNmIzVEtGQnA3WEtP?=
 =?utf-8?B?dkdrU3BPU2pMOEhWeUZXc3dvZ3AvdEJ3RkFRU3ljMThNTTJlTnN2S29aV1Bv?=
 =?utf-8?B?N3phLy9GQ3VTQlNXaVZRbzZSK0ZrblJpdnY1eUR6czYrd0RvbFBPZ0VnU0Yz?=
 =?utf-8?B?YWhRemNGdWtHUlczNjBMaXcyR3Jad2tNNUw2Tk1Hdm9MNVh1QXRmZURoeHYv?=
 =?utf-8?B?Q3lDQUpCUHVXU3JMY0h3T3JIVndqWE10MDBlY2daaFR4RGFHMmNnMGl5VUdS?=
 =?utf-8?B?UWZvR1JPNEJMQUYyK2lUeGE3UmxVeWdaZzQzQWFOeHppSHZqNXZ1NTZzVWZM?=
 =?utf-8?B?TFBFak5tSk9Zanh6TFRKZWVpbE9OK1VtWWhSQWMwSHNpWXR4QmFYVHFWYzdz?=
 =?utf-8?B?Q3ZvUWJUeHRxbSszTFFBR3dMVUZPb2xBLzc4bE02QkdiN1dvS0Z5QWU2REJz?=
 =?utf-8?B?NFNXODB1TTVVSHBWQXIydWtOL0JBUElmRjdtdk11bXNqbXJRckEzcXZURGhY?=
 =?utf-8?B?WGxpcWxsanJzS0xTTGJnRHpLWVFYSkVMSFE4MTV1UzZJemE1NW1RRkhQNjlq?=
 =?utf-8?B?VDlSdDc3WmtScElrRXl4TUVEaTFaRTBNRERzelJFLzhvSkJhcWwrdVExaGxl?=
 =?utf-8?B?NmdBQjJSd0pkQkJ1KzB1Y0dXV0JIUWwvSTRKWC80NHR4Q0hxK2Vua2RTZFZa?=
 =?utf-8?B?SEVRTXVQcG1MOE9yS25YVjhRaU11S2ZZUDl2MzJNSStHS0tCc082Vkp5NXNm?=
 =?utf-8?B?bmxKaVQvK3hIRmRrUWpsWGpNWkduNFg5bkttQmg0YWtBelRORHNSSFUrbzBl?=
 =?utf-8?B?SExoZk1hOWFTNnh2ZmE3QnRnRkpMc3VnM2traUFKVXdUVVk1R3FkbS9OS2NM?=
 =?utf-8?B?VlZxY0RpR2IrZ3JCb2w1M3ZWMERzd2NXLzRnM2wyWUdheTJLbmNjcjhrMnNn?=
 =?utf-8?B?RVZtcGplbnJ6c0xMWFlJZW1wU3A1Qk9FRXQxTllnd2FDOG9HM1l0TzNXQWpB?=
 =?utf-8?Q?8jelaOaZBJQfVcqc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6FCF024D3B1DB44F97E3DD8641B2D88C@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: hNmGWXX7DNXtLhXSUEQ13cFTMzOfYRcYq7P+wet7Fox/8Utx9I8FzQblAtoctMepGrDFej6JFiQu74mG3XyAFlfnYTTuJHQXPk8BX0ngCzXHclvt2+Ma8qCpOi72/MlEyecPFh0zfOu88JbCrvsL63ch1aog4ERbN14RbqOkrHgz7WMU3XZPGgmrODXky4T+8Dua6L9g0Nclvv24XWv3qUTk03yC3wkjt73dFJqeQKQIX2gVLnBFng+NmEmuqBuRsDQvnunnnoiktS6BwtrwYJvYFI6BQTlbtnwDQJNQ8DFpd/ASxUWergyfOHG62CA3UeoYyy7PtSln/uFAtj5eGg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b8e8dd-b673-462f-d7b3-08df568e42c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:21:51.4797
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1RA6cjC2A2jhahqqpRU1kuUi5c9KdupHfLKgXEktJ27YEve0xiKYcR9+LUXb93OuheinccP7VdsVQVNZZ3jgIh0z0Dd5B1OBwVQAXZYoZzE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB6631
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDA3OjIxICswMTAwLCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6
DQo+IE9uIFNhdCwgRGVjIDA1LCAyMDI2IGF0IDA0OjMzOjM5UE0gKzA4MDAsIENodW5mZW5nIFl1
biB3cm90ZToNCj4gPiB0Yl9kaXNjb25uZWN0X3BjaSgpIHVzZXMgV0FSTl9PTigpIGlmIHRoZSB1
cHN0cmVhbSBQQ0llIGFkYXB0ZXINCj4gPiBwb3J0DQo+ID4gb3IgdGhlIGFzc29jaWF0ZWQgUENJ
ZSB0dW5uZWwgY2Fubm90IGJlIGZvdW5kLiBUaGlzIHRyaWdnZXJzIGEgZnVsbA0KPiA+IGtlcm5l
bCBzdGFjayB0cmFjZSBpbiBkbWVzZy4NCj4gPiANCj4gPiBIb3dldmVyLCB0Yl9kaXNjb25uZWN0
X3BjaSgpIGlzIGludm9rZWQgd2hlbiB1c2Vyc3BhY2UgZGVhdXRob3JpemVzDQo+ID4gYSByb3V0
ZXIgdmlhIHN5c2ZzICh3cml0aW5nIDAgdG8gJ2F1dGhvcml6ZWQnKS4gVW5kZXIgZHluYW1pYw0K
PiA+IHJ1bnRpbWUNCj4gPiBjb25kaXRpb25zLCBhbiB1cHN0cmVhbSBwb3J0IG9yIGFjdGl2ZSB0
dW5uZWwgbWF5IG5vdCBleGlzdC4NCj4gPiBGb3IgZXhhbXBsZToNCj4gPiAtIElmIGEgVVNCNCBy
b3V0ZXIgZmFpbHMgdG8gcmVzdW1lIG9yIGlzIHVucGx1Z2dlZCBkdXJpbmcNCj4gPiBzeXN0ZW0v
bGluaw0KPiA+IMKgIHNsZWVwLCB0aGUgZGlzY29ubmVjdCBmbG93IG1heSB0ZWFyIGRvd24gYW5k
IGZyZWUgdGhlIFBDSWUgdHVubmVsDQo+ID4gwqAgYmVmb3JlIHVzZXJzcGFjZSBkZWF1dGhvcml6
YXRpb24gcnVucy4NCj4gPiAtIElmIFBDSWUgdHVubmVsIGFjdGl2YXRpb24gcHJldmlvdXNseSBm
YWlsZWQgKGUuZy4sIGR1ZSB0byBsaW5rDQo+ID4gwqAgdHJhaW5pbmcgb3IgVHlwZS1DIGhhbmRz
aGFrZSBoaWNjdXBzKSwgdGhlIHR1bm5lbCB3YXMgbmV2ZXINCj4gPiDCoCBlc3RhYmxpc2hlZCBp
biB0aGUgZmlyc3QgcGxhY2UuDQo+ID4gDQo+ID4gaXQgc2VlbXMgdW5uZWNlc3NhcnkgZHVlIHRv
IGl0IGRvZXMgbm90IGluZGljYXRlIGEga2VybmVsIGJ1Zy4NCj4gPiBGdXJ0aGVybW9yZSwgaXQg
Y2F1c2VzIHVubmVjZXNzYXJ5IGtlcm5lbCBwYW5pY3Mgb24gc3lzdGVtcw0KPiA+IGJvb3RlZCB3
aXRoIHBhbmljX29uX3dhcm4uDQo+ID4gDQo+ID4gU2luY2UgLUVOT0RFViBpcyBhbHJlYWR5IHJl
dHVybmVkIHRvIG5vdGlmeSBjYWxsZXJzLCBzaW1wbHkgZHJvcA0KPiA+IHRoZQ0KPiA+IFdBUk5f
T04oKSBjaGVja3Mgd2hpbGUga2VlcGluZyB0aGUgLUVOT0RFViByZXR1cm4uDQo+ID4gDQo+ID4g
Rml4ZXM6IDNkYTg4YmUyNDk5NyAoInRodW5kZXJib2x0OiBBZGQgc3VwcG9ydCBmb3IgZGUtYXV0
aG9yaXppbmcNCj4gPiBkZXZpY2VzIikNCj4gPiANCj4gDQo+IEkgc2F3IHRoaXMgaW4gc29tZSBv
dGhlciBwYXRjaCBidXQgRml4ZXM6IHNob3VsZCBub3QgYmUgc2VwYXJhdGVkDQo+IHdpdGggYW4N
Cj4gZW1wdHkgbGluZS4gU286DQo+IA0KPiBGaXhlczogM2RhODhiZTI0OTk3ICgidGh1bmRlcmJv
bHQ6IEFkZCBzdXBwb3J0IGZvciBkZS1hdXRob3JpemluZw0KPiBkZXZpY2VzIikNCj4gU2lnbmVk
LW9mZi1ieTogQ2h1bmZlbmcgWXVuIDxjaHVuZmVuZy55dW5AbWVkaWF0ZWsuY29tPg0KPiANCk9L
Lg0KDQpUaGFua3MNCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1
bkBtZWRpYXRlay5jb20+DQo+ID4gLS0tDQo+ID4gdjQ6IEFkZCBGaXhlcyBpbiBjb21taXQgbWVz
c2FnZQ0KPiA+IA0KPiA+IHYzOg0KPiA+ICogTW9kaWZ5IGNvbW1pdCBtZXNzYWdlLg0KPiA+ICog
UmV3b3JrZWQgc3ctPmlzX3VucGx1Z2dlZCBjaGVja3MgdG8gZGlyZWN0bHkgZHJvcCB0aGUNCj4g
PiBXQVJOX09OKCF1cCkNCj4gPiDCoCBhbmQgV0FSTl9PTighdHVubmVsKSBjaGVja3MgaW4gdGJf
ZGlzY29ubmVjdF9wY2koKQ0KPiA+IA0KPiA+IHYyOiBubyBjaGFuZ2VzDQo+ID4gLS0tDQo+ID4g
wqBkcml2ZXJzL3RodW5kZXJib2x0L3RiLmMgfCA0ICsrLS0NCj4gPiDCoDEgZmlsZSBjaGFuZ2Vk
LCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvdGh1bmRlcmJvbHQvdGIuYyBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvdGIuYw0KPiA+
IGluZGV4IDU3YzExYmExMzQ1OS4uNWY2NzRjMzA1ZDQzIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZl
cnMvdGh1bmRlcmJvbHQvdGIuYw0KPiA+ICsrKyBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvdGIuYw0K
PiA+IEBAIC0yMjY3LDExICsyMjY3LDExIEBAIHN0YXRpYyBpbnQgdGJfZGlzY29ubmVjdF9wY2ko
c3RydWN0IHRiICp0YiwNCj4gPiBzdHJ1Y3QgdGJfc3dpdGNoICpzdykNCj4gPiDCoAlzdHJ1Y3Qg
dGJfcG9ydCAqdXA7DQo+ID4gwqANCj4gPiDCoAl1cCA9IHRiX3N3aXRjaF9maW5kX3BvcnQoc3cs
IFRCX1RZUEVfUENJRV9VUCk7DQo+ID4gLQlpZiAoV0FSTl9PTighdXApKQ0KPiA+ICsJaWYgKCF1
cCkNCj4gPiDCoAkJcmV0dXJuIC1FTk9ERVY7DQo+ID4gwqANCj4gPiDCoAl0dW5uZWwgPSB0Yl9m
aW5kX3R1bm5lbCh0YiwgVEJfVFVOTkVMX1BDSSwgTlVMTCwgdXApOw0KPiA+IC0JaWYgKFdBUk5f
T04oIXR1bm5lbCkpDQo+ID4gKwlpZiAoIXR1bm5lbCkNCj4gPiDCoAkJcmV0dXJuIC1FTk9ERVY7
DQo+ID4gwqANCj4gPiDCoAl0Yl9zd2l0Y2hfeGhjaV9kaXNjb25uZWN0KHN3KTsNCj4gPiAtLSAN
Cj4gPiAyLjQ1LjINCj4gDQoNCg0K
