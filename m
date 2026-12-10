Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796886512;
	b=Xy96cZH88xP7o6R/dsiW9BE0iqHpGCJHGcDEesk0dpaUFzYdrY420DfLL1p8Oi5pbNrP
	 ym5F7IdDg+sqMPxrGdFTMAdBZSvP0e6OjJbvlW3ZF/f2UYH385vj+w6SA8zS+sC046oT3
	 LSDqKkaJ44OOPg97n83HZiXvZDyU/DgPs9t7F88APeQ1MYNzEOrYdHasT5gqj9mma+2Tf
	 BR9wT7bGArcRTVOy+ffs59KxrBEpZjl+gfTfxH1jmVAUWgeO75C4DtuZY5GX5n6qVX8t5
	 vh7kMPN8FmpLwXUdvNK5+xcKqoZIbexRCQ8Uh3fAWH+XU5nuEqQ4IhIF86/3yD8A2Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886512;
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
	bh=4tGQSLi2Pr1j96HKZn6+SJE3fDTVc/UgboUe17VkIw4=;
	b=g/5WfBXOMBgK7DjvK4xlNr0ANrMXlDhHX6qU9Au9iUSJpsb4uBas94mYiGZgaZTpsOuI
	 xVEKpoO6TV7bIVFfI4dvTfWDjTtke9O1B99DuVRvHytjojbBjLpuamNUNP9/6QTxKSSbb
	 8m2/phXol3uz2BtUIjE8/vAS4RS5RrHbTBgst0fshB3tjU0zsRdp4SV0MPwbbM1oFtnFn
	 m1TuaWL6VUmwytmq2pRYm9o9PmwokuH3BiRQpVH8kVau+loTnG/pg6GgE+OqgovcBb6CP
	 MA9Ew+3hj1HXjYKBH1Vg7PlrzikMPCWf3RVsH7XCYyA3fW6tixbNQ9lrqW/iSMMoo8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="Z/i82unx";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G0IiKyj7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20758606A329;
	Thu, 10 Dec 2026 07:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20758606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Z/i82unx;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G0IiKyj7
X-UUID: 7ced7b7ef46811f1b9cf3d4034dccee2-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=4tGQSLi2Pr1j96HKZn6+SJE3fDTVc/UgboUe17VkIw4=;
	b=Z/i82unxnr3ksP0kAiJaeoWfDw+ZSBWvd1eoAZcDvRhvFpdNbIG/R26fydqH8boUrbCU4oD1AKUAM47XC2899NdHEp3ayA/ms2opmvqlynCs7/lzCtjFDNkixLU/RmxouzS6sMWSZV2PQyWMGsr2q4SPZXPh3MwZ1Yv5Gi/x7ZI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:301b8a3f-2f72-4a64-a114-8b00d7405298,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:24aad5cd-ec13-4375-b529-2a2a9a49d3a4,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7ced7b7ef46811f1b9cf3d4034dccee2-20261210
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1095411477; Thu, 10 Dec 2026 15:08:23 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:08:22 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:08:22 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EUYMw/q4l3M/ANuI70zLzhBcwe5Og4ta+h4jgNknktKCkVhr/NZerhJbY7c0/+kD/3jn9VJeHkCKpHDY+a60Xyn5i21tgkisNwOClDTcXMCLRRZt5JeN3bsqnTPaAXZ8tMQ17g9naFy7T130k2wKW6ka5SF+zsp2ioWnubTt5JdmR0gYYi7scArUWZyT/H4nU0TiixRPxb4KLNBvg5tO1NcwO6rMFwFslDDwjaadQ1mihYjIrNBeZOxKEeHWyHrF3e/skAj9PSjv1BFcSngSa9M6xQPmKXXnk9M6UuynzIsyHOokse9t+He6JoNk40DM3Cna1hVbLQZ4A63wF2W7cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4tGQSLi2Pr1j96HKZn6+SJE3fDTVc/UgboUe17VkIw4=;
 b=VOWQ3nmOERQ7Rqnubz26irFv0idc3lVuIRugo0YoHpreswLSpwGUCLiQI0vL77lcnssE5V2zzG2LBoD22awoVzCpEuodOIXYaNpiU5SML0LWleB5XRapNcvk70XQtgsQGjThz+/wNtp8q84ZSn3ChHOokH/ZRrQ+FjBcx1LPXeFs8q138L0Kk9WG9thSKR59FvCn4UmHdZENz5sihesrqITLxHOTSDjbOBd7NZuP4+ed+6nI3stma5wxzhcWSBol6aAMt4oULA0LFqO1UBvWeYJ07MYWW5XR8BhBVzkPWp+RKVMQXU+S5r9VSaEY4CrFcB6O20i4jG7uBCQFZOKCBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4tGQSLi2Pr1j96HKZn6+SJE3fDTVc/UgboUe17VkIw4=;
 b=G0IiKyj7Jc5S8zrYQkiRAjBGbt/vhA2eAazxmP5pfjEZUID98mXUulKHmk+X0KiPpu5UNzNoeKOo6qSfKWYeBknoqJQJheaTL7lpzd5OwXqVpFuFmAGBE9HSQ7E3oCcEzp++jNE2CeO1ZbZAkL/X6PQQLEscxdC6loa3PnKLgbc=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by KL1PR03MB7078.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:08:09 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:08:09 +0000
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
Subject: Re: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to icm.c
Thread-Topic: [PATCH v4 07/14] thunderbolt: Move ICM mailbox functions to
 icm.c
Thread-Index: AQHdhJNnd5L34bd+T0qCNZniT79cMrdUdhYAgAFrLgA=
Date: Thu, 10 Dec 2026 07:08:09 +0000
Message-ID: <e52480254ba69e1b21d9b0e46af191d7ed9233c3.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-8-chunfeng.yun@mediatek.com>
	 <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
In-Reply-To: <613809af-317d-461d-98b7-4fa4cdd2b388@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|KL1PR03MB7078:EE_
x-ms-publictraffictype: Email
client-request-id: ec40a291-64a0-4ee3-8425-6dd5ff56d9ee
request-id: 1d9df0c3-82dd-436d-ff1b-08df568c58dd
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|6133799003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: MHbVQNCpu7VA6qsEy9PdkXy+fS3Mg9nKdjLSbIZ1QJIWI5wN9eyVTX+ZaKsEuV0XiFsk5RT6PnpWOiLqYl+keHwmfYWXRxmtjyJtbhLA7h0XPbnXGI4ymc5zOkXND7hE4I4FubCRJ03EEBgQBTwF7yzjFp7bkvbsjFzoJoz1Ovd+snkSPOASgNExbjg9kYFbo5WTKd/ncCs0wpP6//Sf+CMZjxBmHzv63fpPsxhyljq4zLjs61AjXcDhEEx+BmiQzZZ81Y/tN6WF4DTNg3i/BI6ZKHJ4AMlgGlhkN/7XKoU4R0Kyu1nHNBbGVXpIAcjf2wnFyI/DBiDop3BVHBtEnRbbVgUiHe5liv1DI1L77iXduIRIIvkCphdrRzPut6kJgA6gWVV1Bp43q3zi75kGCL/Mv1lL2WkrO6d2A4N/oG24bHnG/8VzZMt3qGlsdSJXX5E0+HpI6LPn1A9Ejn5C2lu52SZEA0038ZO9hMbpLs2stEnplQrV1XiKizLp9H6rtPmQRToHi52e6klJ9kwO5JjHvyxKWhOwAai6Qch2+GTHRVcdIgXZoNShq5jEhT3UwLAnX6fwcezbgR5ETyO1kCvD+FOa9494WSS0GWUJxTbhmGC2JGehbJHrmUvniX8SVp68tsWeM6PnFUw0r8y/5ebgz5YMAbnPn1FaPT6LQ8g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(6133799003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TkM5bytrcnpTTmZQWGdUeDdBdGpaZm5wVUhrUmdnR25qNEc1dEJ4bGt0SENT?=
 =?utf-8?B?VnN5TXNuaWFCcWtOWVJhWnU3YnpSUUQ1eHI0NzFnNTQ2NHBidWZLYUlFcVhq?=
 =?utf-8?B?bmV1aEVPYTZyQURURnd5eGJ1Z3VJeEFuQ2ErQkdFZy9XRFJ2L1BXL0hzV0o4?=
 =?utf-8?B?WnBwc010Y1NBZUtPYlYvc0I2d0ZBNTV5TEtvWVgzT3RhS09CdjNWcEdNRURs?=
 =?utf-8?B?UmJMUjRycERFRHg2VVJYMUdLT2FjTFBMS1JzQzUvYm9rR0FIb1FHUnlEakMv?=
 =?utf-8?B?UFNPVnhKV084bFFqbC9ra3pNWTdiZ2t4RmF3MFpjYXlNd25VbTF0aHdaOC9B?=
 =?utf-8?B?MU5XVWpaNUl5UFF2VVAxdWNXRllURldsSTJDUnlsWEJRemQyQVVJRGl4b0NS?=
 =?utf-8?B?Q1NJQ0tYKy9xcmVNZVZKMXJOZTJaM2I5TFp3ZHZIL0h2UlNxNExvTW9RL1Zy?=
 =?utf-8?B?QW1VdXFGY2YvTVVTeEZvRW82NzVTbkVYcWczakFVMTFmMW5ERmpEMlhqZ0lP?=
 =?utf-8?B?Q3RqNEVqc3JJRm0vWWtNakFMdnYrK2FBeUVrdlBXK3NJM0NrclNvSlJva2hs?=
 =?utf-8?B?bk0vT1lCbUV3ZkdUZGEvR1NiNStPK1NjS0s3Njg1ZVJyUFFNd2JyK25BcERa?=
 =?utf-8?B?RXZ1RVE4clNGZ2NjTENzOHZWNlJWZmRZVmJBdnZQSUZ0WXJDeEpFNFBoTVBq?=
 =?utf-8?B?Wm9sUWlubzdMT2RSNy9YcEQrdnpVK0pmTS9IWTNndHJJV2tIakh0YitOUGpt?=
 =?utf-8?B?emFhajZ1aVFtMmF4SmtiSDJJWlVTR3ZsQ3Frajd0eFJHK1lxYVdTQnd3QnVv?=
 =?utf-8?B?RHhuQ1ozMTFFc1V0bVQrWnY1bzVyaTdDWVhUb2hOc0J0TTBsYkVhMzdWbnJj?=
 =?utf-8?B?WXA5MTV0d2NIWGh3cGRyYTRVanBnZFhIeDJ4bWpacGtULzRrQ0FuYVhyLzVR?=
 =?utf-8?B?ZmlzeHVMMUdZdXQxNUJzTHNQR0c2NDlpS2tIb0c4TFkrTHEwc0Z5b0ErU010?=
 =?utf-8?B?QjlmRlJIMmRmRzJQWG1ScEYwV1ZFYS9JMTQyaUErU3prMnVPdXRXRDJTbWs2?=
 =?utf-8?B?K3FmN0hlTXhUREVXd0F5T0RUS1B5dHpXMWpXSGplMXZXY1hXb3M4aUNsQjI3?=
 =?utf-8?B?NzA0NUFGdzhGTkpRblp0dENvdVBQZE1OOGtYcTc4Z2d5VG9lODFSM2puK2ds?=
 =?utf-8?B?UU5jcFZuZmlpODc2VVV6WlhJcUV0c0VENFpPVHEwbnQyVGZ3K0RoeVlucC9M?=
 =?utf-8?B?RDIwVzg2YmpFSFNtZWZraVEvRjg3c0NGR3RSVnBDbE9hakFmSklJdWx1a1NQ?=
 =?utf-8?B?TzFGVXJ3Q2wzTVhoV3ZqUmFJT1ZlY2RURlRuZjZTL0dYT0VPcXJJUWNTSVZv?=
 =?utf-8?B?L2I4aTFFU2Mra0RvdDFjbTBmRS8xbDNjQmtUUkloZHlRam5OQnlId3N5Z2lo?=
 =?utf-8?B?bElVOVZLQUlVYU9BQTF6c2JxWkVQQ09FNEJ4ZlhLYTZPeFUyRVAvM2dOMjU0?=
 =?utf-8?B?YlV6azZtZ3RkaEpIZHNQcU9HbDVmZkV5dFVtcHgrcEFORjQxbHB6V0JMVnYy?=
 =?utf-8?B?eFF2QjhUdkhEQmVrQ3N0WjhRUVhWMmorY2g3NW5KWkVRQTNOelUybGtvaFFs?=
 =?utf-8?B?bEFsRzQ3QUl4Kzd4MEFUa1VOTWU5TTF0MEtXaS9lb0hNK0h4L0w1b2pWcHR5?=
 =?utf-8?B?U2grd2hvblBKNXB2U3JPN3FSUm9ZOG9JUE40WG4wdnBaNjVtNXVlN2ZVMzZX?=
 =?utf-8?B?L2VRaHZqRDlaTDRQeUxQTWxJUUVjSHFMSTd0S3ViOStjWGRUZU9ncHV4eFB0?=
 =?utf-8?B?eVpTQWxNbWQ3c1dFbEo0emRTWXlUWGZMaDNJc0FkRzlZclg1NnozdW1xVUhU?=
 =?utf-8?B?Qmh1UXVjR1JVZFU0ME54V1N6WVUvWU9NQVJkMVlobWVHVXZMeWszLzh4Vzlj?=
 =?utf-8?B?V1RGc0MwaHZsbUZ5bEk0TDRMZzRFSXliTEIwVTJFWWx6NFVFOTNTemdGZXRr?=
 =?utf-8?B?Q3FXdncvU0d0ejdteUJvOGNZRE55UnYvN1dIY1oxNUlWMzhxSmVtR2MyREY5?=
 =?utf-8?B?YVdlaUVpRlFmZThYUlgxUXd0anoxRmJyRHZKKy9XVzR1MDc4NzlqenFaY0l2?=
 =?utf-8?B?WkhSNE91QzJjMlhDRktmbndOb2J5NmNaZWVwTlhPTVcyVks5YmRmOStYN3RX?=
 =?utf-8?B?WmlnclR4c1hycHlRbm9IRUtydzlWUUNDNlQ5azlJNmZnazc4dmhmTzFOWVBB?=
 =?utf-8?B?QUR5bGdlMTVkTzlKM0VFZDQ2YThuMWQ1cDRKemk2ZGlUY1ZWNThjYURjVDMv?=
 =?utf-8?B?eGZObm1sWE5IUm1sOU1ZT3RGd2VUc3hMWUlLTXNVT09pa3dCcGY0aEdjamFJ?=
 =?utf-8?Q?8skULs55WNGMZ4dw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <176373F41BC400429D2D0352C3B3D1E4@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: PCTJCi+CQttsNYmT/tHO+IiL9QNkeQbkaYZ8GFl2p0MnLD++bSJCCXwdxix1lPhvMUO4Nyeqv6hLQehYwwqg6CEiW+WrYCrKXO0ZcDNuDvUOOBxAcEJ0wXR6oXaWhXMG/9KkWSyThuZUsy/4jr3tU6sZKY8kWJe2tvFLQITqBxyfgAVTmmr1Uche1n45MP8+EJC9v2s0o4O/AxzhWtPhOkC6rxiwGnny6q47BavoCuqgy30dYUMmc+FAzHsYl5FQ2Or8Slk3y2nFLuanTiQKzKhROKtuUa9eJ4shzc4fuB3koJtgZx+5KqYmKx3ddfmN9dKhW5yH8ZtGZOC3MlpwjQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d9df0c3-82dd-436d-ff1b-08df568c58dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:08:09.5970
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c/E1SE2PlSmG9NBfDGx0MkxQATZTIm4vCfF0z3jvAmRRNPuJNetyptVVR7+oXzi2RwIOAgxZdqiLj7xhRsbChgL/6eFJB7lz9T2WLwP13sI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7078
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDEwOjI4ICswMTAwLCBLb25yYWQgRHliY2lvIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBPbiAxMi81LzI2IDk6MzMgQU0sIENodW5mZW5nIFl1biB3cm90
ZToNCj4gPiBJbiBwcmVwYXJhdGlvbiBmb3IgbW9kdWxhcml6aW5nIFBDSWUgTkhJIGFuZCBJQ00g
c3VwcG9ydCBhcyBhDQo+ID4gc2VwYXJhdGUNCj4gPiBkcml2ZXIsIGNsZWFuIHVwIGludGVybmFs
IGhlbHBlciBmdW5jdGlvbnMgc28gdGhhdCB0aGV5IGRvIG5vdCBuZWVkDQo+ID4gdG8NCj4gPiBi
ZSBleHBvcnRlZDoNCj4gDQo+IFsuLi5dDQo+IA0KPiA+ICsvKioNCj4gPiArICogbmhpX21haWxi
b3hfY21kKCkgLSBTZW5kIGEgY29tbWFuZCB0aHJvdWdoIE5ISSBtYWlsYm94DQo+ID4gKyAqIEBu
aGk6IFBvaW50ZXIgdG8gdGhlIE5ISSBzdHJ1Y3R1cmUNCj4gPiArICogQGNtZDogQ29tbWFuZCB0
byBzZW5kDQo+ID4gKyAqIEBkYXRhOiBEYXRhIHRvIGJlIHNlbmQgd2l0aCB0aGUgY29tbWFuZA0K
PiANCj4gTWlnaHQgYXMgd2VsbCBmaXggdGhlIHR5cG86IHNlbmQtPnNlbnQgd2hpbGUgYXQgaXQN
Cj4gDQo+IA0KPiA+ICsgKg0KPiA+ICsgKiBTZW5kcyBtYWlsYm94IGNvbW1hbmQgdG8gdGhlIGZp
cm13YXJlIHJ1bm5pbmcgb24gTkhJLg0KPiA+ICsgKg0KPiA+ICsgKiBSZXR1cm46ICUwIG9uIHN1
Y2Nlc3MsIG5lZ2F0aXZlIGVycm5vIG90aGVyd2lzZS4NCj4gPiArICovDQo+ID4gK3N0YXRpYyBp
bnQgbmhpX21haWxib3hfY21kKHN0cnVjdCB0Yl9uaGkgKm5oaSwgZW51bQ0KPiA+IG5oaV9tYWls
Ym94X2NtZCBjbWQsIHUzMiBkYXRhKQ0KPiANCj4gVGhlc2UgZnVuY3Rpb25zIGFyZSBzdGF0aWMg
dG8gaWNtLmMsIGJ1dCBwZXJoYXBzIGl0IHdvdWxkIHN0aWxsIGJlDQo+IGdvb2QgdG8gc3dhcCBv
dXQgdGhlIHByZWZpeCBmb3IgaWNtXw0KTWFrZSBzZW5zZSwgd2lsbCBtb2RpZnkgaXQuDQoNClRo
YW5rcw0KPiANCj4gb3RoZXJ3aXNlIGxndG0NCj4gDQo+IEtvbnJhZA0KDQo=
