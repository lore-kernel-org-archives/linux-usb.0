Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893076;
	b=OAvR2yB+zH1LLri2Q6PjCM4kIX9ODZKHcIEwVGLneGJzbJtnhIKLck/Sx4ROyMHY0+Bf
	 wgs6job60SF9hqhbZYYDqp4ewbbR5KZZ9OGhI1kqQLVNfOejaSGLrAfnpwk5Wdm62q9Bs
	 KXHGfFcyLVzfKGIJ9yRBP7i/NcgDGkCsoJ3PbcZyQFicn59tV4LvACQo87gMjQ05FmBuP
	 gt2myFWdklRAMrDTY7dYijXacUqarM6Rw8YzCu1yOXS9iodZ6cdJ9sNEjAiHyP7oTt+tE
	 BrwPmqIU+l7ANxBrJl16yutKWhUCK3Vhl04tneUmrMESbbEfEdomEr1pfExPnBWzn3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893076;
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
	bh=D8KqIITSC0zp8a8hx5ndUjDLYJDLtySAh06LOB6YhYc=;
	b=dKo6fv9ozHtF5KMCMoPPM+dPIUPkhCJ3ch96lihiHHPod5jKSUNGoESXpYWY/y6hgYiv
	 VdW+T7m8kngdm9gvsKxnEaPGWnB/9mrzR2UhTwKZoedkyEWchPIBGPEhgrgzJ66q0oEmb
	 ZnEmwwMGBalzL+nhuZxBLkBZNVhuu5aBR7W8B5xui42UeVOpe4fEHxUc6+OSjOCh5LvVg
	 zuIbL8V84DbfK3+evhafm0NSIeMoj8zIdLYxHnIota6CfUmXjZ8Dpj0JtJxV3qXaDbGjq
	 oKBKfe2uhY3Ch2203LWiKGufzoDx6MGN0DRv8++JGvIS0IUl8s+W3jSWBNXbP1aemGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hjtVvrLE;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=hWYswlDm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD10606A680;
	Thu, 10 Dec 2026 08:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD10606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hjtVvrLE;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=hWYswlDm
X-UUID: c6b0421ef47711f1a7aecdb2598be72c-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=D8KqIITSC0zp8a8hx5ndUjDLYJDLtySAh06LOB6YhYc=;
	b=hjtVvrLE8Y2cFvFJ07r+stpsz1ZDcbMKjoERFFw7bfr+dluM8kbrvxNEtwNb8v/KhLjIoU+YccAaiJc7ERs34/K0nGmDST1k2ay0FwsWp2M/mbN/gk5hQiq2MnnEmCGwotbKP0azapUo8fwTzXMcAFXPSGBC0BT+QeWL/G+9Y38=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9ae5001a-c342-45b2-afbf-93ee5cc20055,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d73226d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c6b0421ef47711f1a7aecdb2598be72c-20261210
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 795166666; Thu, 10 Dec 2026 16:57:49 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 16:57:48 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 16:57:48 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EXnqVOJm+cP2Y5kBlGLI1Sud/mSn85qBrmxwT+2P2Uwh3YhMoHez7WqRAYD+uGODX/tEIFrIhncBiepRWlsZDdbtLHs7p/OVq/wsPb2whnECxZHZ7JUTsAcMPqiY24IiNZrbPnf9RN4pDKmGJnjQQLWlwWLP7PV635N4jBqZZ7kKwaQHa9VBqPPydwh+jGl/V8FWzmfbPqD+WSKMvlaol78cLspDFW+dcPgrYu8+KyWSkuooN18PKBocJ+5wT083eZkVsoIGsDZIsvMswfwpqNQPDGnH/h7ATVWZ2Su0Vf95P1UEiUH1a46MA2swAWqUQJtZ5qPvwuwJAN4obgBFhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D8KqIITSC0zp8a8hx5ndUjDLYJDLtySAh06LOB6YhYc=;
 b=OieWccElUnk82jPFyBnwB9iaVy0sHVDcAnA71ghnMgHV4lWsqPBft+2lolB16BtgsNF5VBe2dZI0krRI7rTnfAfr+IE0AkYlqPz+Ug+x/6ZoQKNFbRiZBEm/XFpUWMT+RYgSbfrkvW/Q2LXma1wPUW2l/T0X8XHOsMrRPThX3+smX2Qd8OHvzuZvIBes6A20nHOAYlJb7CC9I662kU2/UPqYB/TaPAzev9kcDI9ygcGBTjhyyXCVkuf9mhF53qLL0DK3Mp/irSkXwr0EldUjbfDC12xedyCK6bpwT3icqrV8K1OedpuW4yGEMEl98wxiMJRV+Dbx55weH/4Lwh8Lng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D8KqIITSC0zp8a8hx5ndUjDLYJDLtySAh06LOB6YhYc=;
 b=hWYswlDmBt3ykfDTJb+6EPZS1WDx95A95MrJNgjQdpqkWuYJPqByWPYaWANW27g6urD7iCDgvR/U9YHgFQJDD0l79ew4z9tyqJkPpo6S/W4+IOIHpu+Gx2rKK9yQBsH+VxqP2X50SAEJsEsFj+Xv0xshTDoi5B8EbfwTV5OVlps=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TYNPR03MB9948.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 08:57:45 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:57:45 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"westeri@kernel.org" <westeri@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Topic: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Index: AQHdhJNlLIqgd+g4T0yM/bJaKFvbIbdUPO2AgAAjJoCAAAX8AIABfu+AgAACDYCAABjXgA==
Date: Thu, 10 Dec 2026 08:57:45 +0000
Message-ID: <c2e98bd0ff4de6f07347ddaa66993132df6cfa37.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
	 <20261209060341.GA210128@black.igk.intel.com>
	 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
	 <20261209083054.GJ210128@black.igk.intel.com>
	 <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
	 <20261210072849.GO210128@black.igk.intel.com>
In-Reply-To: <20261210072849.GO210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TYNPR03MB9948:EE_
x-ms-publictraffictype: Email
client-request-id: a0cd7173-d4a7-49b3-9cd0-c5107dbdf815
request-id: 65565e73-6851-4e7e-0d20-08df569ba84d
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|18002099003|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: a1Cms1aSs6mTWjtzxjXPltuyhE4+T/oTXF76aZPhE93lTkWVvwmewGJe1ksjvJfGmVxzyf6VsxR8pzPU4YcrtDo1Um6mFpsE72h/AoijG7f4YdZ7dL/AMCNkBZ+riQEqFPTvLPGak5/BbuzIh/t+Yi8lAl57vkt8ClpT4yiMvtdlLzP8deuE1rQfoWvcdqs6pplLNtJngY44Yyuk7FIlFV41hJZVAI4Ny+V9zu+XFJ6OE5AIUTkyAGs68r0q/erIHeOrsiuUEZMDK8ZXg21UIHXZ4f1TgsOxSUH8xOCYd9hWuMeORb2JXeQ/pzcZk347c0vAZWfHzXt3DdvFEaI0o+SKA/y56JbrkhqwrtZgBcPzj2ky3HZuatut6DpZIOEY6kVv/NbhZ//rzjiAtDOtn4AMd6lDmAEzj+WzGsTNWv6pjzj9IpL4PaXZIdSeqlweITqCLsy4pXUd7KeI1ffMyulZRqOdDLXoHaKChyKOKPIWrMVeWmC4BBTflrbwsxvoy6WEb8BYw9WUrloiCBZNTnA4E7pXk/fva1v3tPRHSFg7J0KDwzD7+qRYWzJWGDteMQgqtpfe/sd5oR0BohzB9dKHQ9UGRzKIvVc1tGblolLQUaiF9pk/vEV02myUytRlZ2HGq6hbaDpALI5Znre009f97FpvwQuVmQi5trOxrio=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amtyMUJXL2trbFpOWkRBZVVIZ1I4RmZYcGluN3Fqam82K0JqM1FKdHlhWVRx?=
 =?utf-8?B?UXdEWFhuQjV2VjBLU0I3ankyWUQ5eDFaMHo3Z3dWeDZQWG0yS3ZCU1p5RjFx?=
 =?utf-8?B?N0xnbG9tdll3dnBvZ3R2N1JaVXVwOVp2T2FUckFPZzVydnVJcEVjMldwVCtj?=
 =?utf-8?B?V2dMR1dVSkYrclNOWTA2QVhZa1RaSkt6RWtIaFNTQmkrVTRrQmJ4S0pYT2xG?=
 =?utf-8?B?YWZiOWx6Q3ZkdlEzd0RSU3J1dFJ3bmlFdk93SU9NdTcrdEpCb0dGQkR0Mm9N?=
 =?utf-8?B?LzVwa3pTaXJ6RnN0YWkvTFRyeWtzYUl5MXR6Y1pUYXNoY2Fxd2FkV1RYdnVS?=
 =?utf-8?B?bW9XZXFYcG9vMmpDTktWNDJTMytMMkRIVTVxd2NQVVV6WHlBakpvTnV5alZp?=
 =?utf-8?B?NnRUYWdtSEZnNlpkMUhyTU9jR0ZXdUNlcTd1T3hIOXV4U0pGRWwrZTUzcmVL?=
 =?utf-8?B?Y3dGeUtPZ2I0ZWhIM0hpc1ZFekxJSkVWQmdxb0Vxc2pKZzNDbktQQ0xaUVNm?=
 =?utf-8?B?bG8zeStmQ0hUczBWRnZOVU5QZHJnS09ST2xDWWRvbDdIZFRWd2w2b0JsY2Fx?=
 =?utf-8?B?NElDbzcrV0JtN0lwbDFtcTVqK2JVTXFNK2orWkRFYVFRNkp2ZDJjUm51VlFT?=
 =?utf-8?B?MkM2N0NMUlhDT0RCN1h0Zmx3OWhYUW1ob1RvZmcxN2YrMml4ZHgzL3dmTm9N?=
 =?utf-8?B?eE1kRGpaMW9sMzBuR01aTEg1eis4L2Q4dlVPa2llVFdjMUtBMWZoMlZFQlQy?=
 =?utf-8?B?dHRla29WSmc3RDlVNWcyaGFONmdxWW9Ba3dlQjJIb2xnaFY0eGc3Y1NqU1FV?=
 =?utf-8?B?dGc0R0tBYkppYXFzV25PS3ZObllFcS9TSlg5L2dlRk1EdnErTXJCM1BzRlBn?=
 =?utf-8?B?R2lsT1l1TlpMZDlXL25pbW8zcWFyRXNzWFpEYk9MMFhEK0hNQ25YU1Axa2Ny?=
 =?utf-8?B?WTRCTTFIVTdNdG9meVZYbC9weUd4d2NsVVlzUTU3MHlpbjIwU1dNdjVMTjhM?=
 =?utf-8?B?THRlMlRvTFptUjVoUGtSMGM4RVUxdkw2dytWUnhhUFpqZGJhM3U1ODkreDFt?=
 =?utf-8?B?enZuYnZxZ3NZYVNJY2RwcHZ5Y2FPNlZzTW90aWNMaFNVSUllUlVIYUxBWHBi?=
 =?utf-8?B?WEVhK0RXaDMraDdKSEJrNkdweGQvcWZDb1I1ZDMvU3Q5d2RmT0t1ZTNPUnpq?=
 =?utf-8?B?K2s5Mnh5WnlqRXlyZThJUTRNTEU0b3BiUG0zdFpsUi9vOTFYaGh5QWk0aUMr?=
 =?utf-8?B?c2ZIb1hjNERCNzA3U213bTArbFY1bUYvVzArNUlLTUVJZk9nbTdiWTJKejhh?=
 =?utf-8?B?N09hMkVueVVmd1ZhVnZ1WmxSbm9NQ0w3Rm5EeUQvWCtnMGhvQnBUNW1IcVNU?=
 =?utf-8?B?bEtKZzBiOWJybVk0QXIyQWZncnJuanRlYVNzdWJvaElGUG0vOUVFSWlFQ0ho?=
 =?utf-8?B?d0VOZ1RmNE93Y1cxUndjMVdQWHQ3NW9hdThEMmd4Y1lVb3QwOFFvRTN3aVFZ?=
 =?utf-8?B?T0t4cUNUSUp0VGt5VFQ1Wi9sSXp5TncvaDJPSXB4MmdqMk9KekNkRDZpNFY0?=
 =?utf-8?B?WmxmZmxWWnNRRU1IUkNsd3Vvbm11QTdQRnUrWVUxR2dKRS9MM3pGRWp5NE1B?=
 =?utf-8?B?Q0wrR3RUSHhVUEtlaEd6TkxQMTNWMzF1MDN5M0hOME4yV29SSTExNFdvQm9j?=
 =?utf-8?B?RE1XbzhFZWE1NFk4dzI0NDFMcnphOVJ5U2NsQjYwdFYwSzJUSFRCQVpXbGxp?=
 =?utf-8?B?aUtlaHhJcUZvS1Fkalp0dnN4amNRcnlZcm9GL0FkUGp3S1pMVFdjVmxmWGFu?=
 =?utf-8?B?M1JuRkttWVVmTjJ2R1V6VG5ZNTVBYWhZVHNWZDlDellUblltTUdiZzBHU3ZF?=
 =?utf-8?B?MkNIMHhCY1ZBeFdTK2tyZm9JdnBDYlYwdXl3VmpKcjIwTlAzUExpMzlBS3Y3?=
 =?utf-8?B?aDlhLzZhdDJvK3pwYjVEdEhBUkJMcmQwQ05RYzdpU0p4c21qYWVGYTBFQmZD?=
 =?utf-8?B?bzUzSFYwUC9IRUJ1MEYzUVRoNFJGanNoRFB6THdqKzdMVFF0bTRYNVlwL0Nm?=
 =?utf-8?B?T0pOb3hZOGl0ZTVoOTJOcUEzMFhWVXJoUk9QTVJreHYzalBJWVVjcFhVTGlP?=
 =?utf-8?B?NXZLelhSZXR2d2xvWkw1L085L2hiT1MvSHgyemtqOHNpT0FIempBTDNxNHZ4?=
 =?utf-8?B?QVJpRkZSd3luQ0ozN3BCKzVoRHNIWTMzQk12RnZ6aVhMQWYybUhLYU9FQm40?=
 =?utf-8?B?OElVOHhDUlNLWk5JaFpEMzJWWjZiWkszeHRlN3Zmd1lHZlVWR3lURXJJSUww?=
 =?utf-8?B?OHNjVE1ZdCtObHIrdmJVcUE1VFUwS0pSOCtESGtnaEozVkZEeE03bkprZVZm?=
 =?utf-8?Q?3WZWsPTqsk5k92+4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <658205A129375445836CE19D24577743@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: n+PGjBkR2z7zM5ft3TaXxW2KAvr3nc+RknRVr/p1553Xpr2uaeCklmcO3gcFECNTu+uEl+zJC+yfQ5io1IuBHw3pAWXmJXiNKCSK9KXvOxJwAUuhlhnK4RoTUETARDS4rpPx1/bYtk0fZrRAMqwm3ZmwMt6cIPiQurQf72aqMTEhKXTp85xcDmGUsqVdn5/y5R3OgcHwdtUeYFlqN26iokYyA40FKV6eiLkk6FBUuEzxSy1oC4G6UIRc/HM0oZ72/9jRq2MLqxk++8MDhDaN3/MvnoJ5y2TvHOXxmqfgri7wpMlx8Mx4/K4zHOzYvfMHR2xgtdHOBC4jJQZEIvpsmw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65565e73-6851-4e7e-0d20-08df569ba84d
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:57:45.2860
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yYUtPecvVOeyt3N/j6IPgQHOEf99TDg+B4lpsCx31AxuJJJPzweAdoGb+lyULDAmgjhq19lufbFn7h3Dbof50RGYOGk/4Yi0AG7KkiBRIdI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB9948
X-MTK: N

T24g5ZubLCAyMDI2LTEyLTEwIGF0IDA4OjI4ICswMTAwLCBtaWthLndlc3RlcmJlcmdAbGludXgu
aW50ZWwuY29tIHdyb3RlOg0KPiBPbiBUaHUsIERlYyAxMCwgMjAyNiBhdCAwNzoyMTozMUFNICsw
MDAwLCBDaHVuZmVuZyBZdW4gKOS6keaYpeWzsCkgd3JvdGU6DQo+ID4gT24g5LiJLCAyMDI2LTEy
LTA5IGF0IDA5OjMwICswMTAwLA0KPiA+IG1pa2Eud2VzdGVyYmVyZ0BsaW51eC5pbnRlbC5jb23C
oHdyb3RlOg0KPiA+ID4gT24gV2VkLCBEZWMgMDksIDIwMjYgYXQgMDg6MTE6NTJBTSArMDAwMCwg
Q2h1bmZlbmcgWXVuICjkupHmmKXls7ApDQo+ID4gPiB3cm90ZToNCj4gPiA+ID4gSGksDQo+ID4g
PiA+IA0KPiA+ID4gPiBPbiDkuIksIDIwMjYtMTItMDkgYXQgMDc6MDMgKzAxMDAsIE1pa2EgV2Vz
dGVyYmVyZyB3cm90ZToNCj4gPiA+ID4gPiA+IA0KPiA+ID4gPiA+ID4gDQo+ID4gPiA+ID4gPiAt
LS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L3N3aXRjaC5jDQo+ID4gPiA+ID4gPiArKysgYi9kcml2
ZXJzL3RodW5kZXJib2x0L3N3aXRjaC5jDQo+ID4gPiA+ID4gPiBAQCAtMjM5Nyw2ICsyMzk3LDIw
IEBAIGNvbnN0IHN0cnVjdCBkZXZpY2VfdHlwZQ0KPiA+ID4gPiA+ID4gdGJfc3dpdGNoX3R5cGUN
Cj4gPiA+ID4gPiA+ID0gew0KPiA+ID4gPiA+ID4gwqAJLnBtID0gJnRiX3N3aXRjaF9wbV9vcHMs
DQo+ID4gPiA+ID4gPiDCoH07DQo+ID4gPiA+ID4gPiDCoA0KPiA+ID4gPiA+ID4gKy8qKg0KPiA+
ID4gPiA+ID4gKyAqIHRiX3RvX3N3aXRjaCgpIC0gUmV0dXJuIGEgcm91dGVyIHBvaW50ZXIgZnJv
bSBhIGRldmljZQ0KPiA+ID4gPiA+ID4gKyAqIEBkZXY6IERldmljZSB0byBjaGVjaw0KPiA+ID4g
PiA+ID4gKyAqDQo+ID4gPiA+ID4gPiArICogUmV0dXJuOiBQb2ludGVyIHRvICZzdHJ1Y3QgdGJf
c3dpdGNoIGlmIEBkZXYgaXMgYQ0KPiA+ID4gPiA+ID4gcm91dGVyLA0KPiA+ID4gPiA+ID4gJU5V
TEwNCj4gPiA+ID4gPiA+IG90aGVyd2lzZS4NCj4gPiA+ID4gPiA+ICsgKi8NCj4gPiA+ID4gPiA+
ICtzdHJ1Y3QgdGJfc3dpdGNoICp0Yl90b19zd2l0Y2goY29uc3Qgc3RydWN0IGRldmljZSAqZGV2
KQ0KPiA+ID4gPiA+IA0KPiA+ID4gPiA+IFRoaXMgc2hvdWxkIGJlIHdpdGhvdXQgY29uc3QgYmVj
YXVzZSB3ZSByZXR1cm4gbm9uLWNvbnN0DQo+ID4gPiA+ID4gcG9pbnRlci4NCj4gPiA+ID4gDQo+
ID4gPiA+IFRoZXJlIGlzIGJ1aWxkIHdhcm5pbmcgd2hlbiByZW1vdmUgY29uc3Q6DQo+ID4gPiA+
IA0KPiA+ID4gPiBzd2l0Y2guYzogSW4gZnVuY3Rpb24gJ3RiX3N3aXRjaF91ZXZlbnQnOg0KPiA+
ID4gPiBzd2l0Y2guYzoyMzMxOjQ1OiB3YXJuaW5nOiBwYXNzaW5nIGFyZ3VtZW50IDEgb2YgJ3Ri
X3RvX3N3aXRjaCcNCj4gPiA+ID4gZGlzY2FyZHMgJ2NvbnN0JyBxdWFsaWZpZXIgZnJvbSBwb2lu
dGVyIHRhcmdldCB0eXBlIFstDQo+ID4gPiA+IFdkaXNjYXJkZWQtDQo+ID4gPiA+IHF1YWxpZmll
cnNdDQo+ID4gPiA+IMKgMjMzMSB8wqDCoMKgwqDCoMKgwqDCoCBzdHJ1Y3QgdGJfc3dpdGNoICpz
dyA9IHRiX3RvX3N3aXRjaChkZXYpOw0KPiA+ID4gPiDCoMKgwqDCoMKgIHzCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIF5+fg0KPiA+ID4gPiANCj4gPiA+ID4gd2lsbCBsZWF2ZSBpdCB1
bmNoYW5nZWQuDQo+ID4gPiANCj4gPiA+IE9yIEkgd291bGQgcHJlZmVyIHRvIGRvIHRoZSBjaGFu
Z2UgYW5kIHRoZW4gaW4gdGhpcyBzaW5nbGUgcGxhY2UNCj4gPiA+IHVzZQ0KPiA+ID4gY29udGFp
bmVyX29mX2NvbnN0KCk/DQo+ID4gU2VlbXMgaXRzZWxmIGFsc28gY2F1c2VzIGJ1aWxkIHdhcm5p
bmc6DQo+ID4gDQo+ID4gZHJpdmVycy90aHVuZGVyYm9sdC9zd2l0Y2guYzogSW4gZnVuY3Rpb24g
J3RiX3RvX3N3aXRjaCc6DQo+ID4gaW5jbHVkZS9saW51eC9jb250YWluZXJfb2YuaDozNjo0Mjog
d2FybmluZzogcmV0dXJuIGRpc2NhcmRzDQo+ID4gJ2NvbnN0Jw0KPiA+IHF1YWxpZmllciBmcm9t
IHBvaW50ZXIgdGFyZ2V0IHR5cGUgWy1XZGlzY2FyZGVkLXF1YWxpZmllcnNdDQo+ID4gwqDCoCAz
NiB8wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY29uc3QgdHlwZW9mKCoocHRyKSkg
KjogKChjb25zdCB0eXBlDQo+ID4gKiljb250YWluZXJfb2YocHRyLCB0eXBlLCBtZW1iZXIpKSxc
DQo+ID4gwqDCoMKgwqDCoCB8wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIA0KPiA+IH5efn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+DQo+ID4gZHJpdmVycy90aHVuZGVy
Ym9sdC9zd2l0Y2guYzoyNDE2OjI0OiBub3RlOiBpbiBleHBhbnNpb24gb2YgbWFjcm8NCj4gPiAn
Y29udGFpbmVyX29mX2NvbnN0Jw0KPiA+IMKgMjQxNiB8wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgcmV0dXJuIGNvbnRhaW5lcl9vZl9jb25zdChkZXYsIHN0cnVjdA0KPiA+IHRiX3N3
aXRjaCwgZGV2KTsNCj4gPiDCoMKgwqDCoMKgIHzCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIF5+fn5+fn5+fn5+fn5+fn5+fg0KPiANCj4gSSBtZWFuIGRvIHRo
ZSBjb250YWluZXJfb2ZfY29uc3QoKSBpbiB0Yl9zd2l0Y2hfdWV2ZW50KCkswqANCk9oLCBJIG1p
c3VuZGVyc3RhbmQgaXQuDQo+IGRvbid0IGNhbGwNCj4gdGJfdG9fc3dpdGNoX3RoZXJlKCkgdGhl
biBtYWtlIHRiX3RvX3N3aXRjaCgpIHRha2Ugbm9uLWNvbnN0IHBvaW50ZXIuDQo+IE1ha2UNCj4g
c2Vuc2U/DQpJdCB3b3Jrcywgbm8gYnVpbGRpbmcgd2FybmluZyBhbnltb3JlLg0KV2lsbCBtb2Rp
ZnkgdGhlIGNvZGUgYXMgdGhpcyB3YXkuDQoNClRoYW5rcw0KDQo=
