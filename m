Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802058;
	b=sOuM8v75eCmyHC6G99D7FmRAryXjYphAf7g1EQxhr9A8FUA9RYZBSzAU6TSxatUCjrfG
	 +y9Dnq5GRdGjnyIKLvkOt+0GRohr2eK7sTb6RAbeEDHTvVj10ktCh5FcEN88N4zlH5DBQ
	 jkBQDzAmXbN5bjCU/vEyR+S4b0NouscXD73sJVkbswftbTb9to+pRaPqCPU3294T1mcBU
	 ZrTnTRee3krAFm38wK5iAv1ccdCkkJ75usL0TEugj4Vh/EKZCNZo8+AkGSdRPBH7jWCm3
	 HXlxsjSTZXiByoFyJMg3ha6aqC38yE06cl0ltyxIgaBAecaaQ8HryCeSNprlhRP5akA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802058;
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
	bh=xxhu41xYfILOoU9ScteMfx4Kq7Y0XmnSfjDHfFEAxVQ=;
	b=rwNsqaWs0hxgIgkUzNF2ToFmDOXKdivfcKWYuCzqIAOXdsAsPTSM0h5fOgs6Ptpqefe9
	 OjB8c53bsY8o/PBnYSBs+NL1R4zm0rUwWq/uc7SZ0UwSu13E8QKVc0XgByBUEcT+bFZsx
	 duuRGCQrsGk5yCvyJf2CBMt2riY5yaYYqdAH7qBKZDaiTYP0EB+QLEeIDVZhAjUxZq3Y1
	 uk1XkvaDrS3k2MCSpxCt34zCMjvWs2Aah5xydkiPjc/D/GXWZMZ9MAI+1cGPZ3MZPmMo7
	 xFvsnzj8nRcIyzs1AqIrSR7MwNwT2M6I+/WoxpmIHrXYX8WkvizEbsPfbNOOyqi5fpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=g7jC32GA;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=oqS6uZPD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7215B606A31D;
	Wed,  9 Dec 2026 07:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7215B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=g7jC32GA;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=oqS6uZPD
X-UUID: d87175baf3a311f1b9cf3d4034dccee2-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=xxhu41xYfILOoU9ScteMfx4Kq7Y0XmnSfjDHfFEAxVQ=;
	b=g7jC32GAqu0UTIyAgP01QJH7Xk1T64i2zTZ3nuC10scnHBvb0u+GI/ThJbJCeOByIuOXrXFxChgi2SRJN1UjkwWK4ega9R0eytzQQ5/wKm2OvlzTCmaSCrk9SkDtPJTWFS0RNZzGLMeMzddqwjbsJAQq0+o6E9DnAHrG6J4ooXw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f1284c84-b264-4007-9382-37e563514e87,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:d8601ad4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d87175baf3a311f1b9cf3d4034dccee2-20261209
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 486731721; Wed, 09 Dec 2026 15:40:46 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:40:44 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 15:40:44 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pqsmjMWG8xNhvGMQcka/ihc6JifdRC9D1BELVDUvg/A3BNHiE5tRVMhfGppPD9ZozxB+jZD6pPCo9vjVMn7BREegn0DcQW3qz3gU2S4klGUvnpOpjvryoqdV+XcfeW4d21ZplMRzzeOGTjk0t481DQeg38U8i+HXlEKWQTJyNZJo9Xd4nxQN0SWlNQWkqNWEHBiXhjjfNUJNIPpqZHcg1o+Sp3G1/0iRzwfAGZCausrOujHssn3htj5oUsA1scqibrmqJWSX6sSFDlCDyqQXC6uCI2oI/Cr3SSLRrNfUxQZ6RDaHzeP0E0Z4jcqqYzQwB0G7/qikSTmZ/qRdBJmT1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxhu41xYfILOoU9ScteMfx4Kq7Y0XmnSfjDHfFEAxVQ=;
 b=dk1jOow22+wuXOZMBdtEgDdfETLIxgs7fcukoCB8wTgK0n5JchAKOAjEolUr3IBtxt/abmFikyYgGOfxao/VnWnRAfAhWTm64Mm7+6PlkzUSXbqJoqF6u8OJ7p9Kybt85y3hXijMwKqQm8HggB9snQQpuRAgN21weY05TWaxcXKESaH+eYbTGxRJoKI9ZCAZ5q+ENyhkYD/P8JihSBtimozO0XKCzWoci4ZqQCEQo7sNdDMQWBEwzZFNhzWjGAPR5ig4unIlE5DvqyyQ41izQAQ97jnT7+RLjp8n639vFNpd/W6SpmFHOIO3XQZvNhlspuCL4fTgWsR+WiqPSCoWJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xxhu41xYfILOoU9ScteMfx4Kq7Y0XmnSfjDHfFEAxVQ=;
 b=oqS6uZPD97Hv0zWrHP2FAH7YMk0J4BQTmY0Y59KdCPNkGh5t1AkaEGVP3baGoqBA+GuSD2DcFSeJAasmGu/ne6A+/gmTuEjxEfVfjIzjCiZuDP1kYy2U1DjSh5i/FAfaSDNLKUYeIGZpBK4wnpmvIxm4DvX7KOpiY+VTgggU2uQ=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SEZPR03MB7147.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:40:36 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:40:36 +0000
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
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Topic: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Index: AQHdhJNlLIqgd+g4T0yM/bJaKFvbIbdUPO2AgAAbEgA=
Date: Wed, 9 Dec 2026 07:40:36 +0000
Message-ID: <72303eac42b2525a7542f2f33c9c085f8e587b97.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
	 <20261209060341.GA210128@black.igk.intel.com>
In-Reply-To: <20261209060341.GA210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SEZPR03MB7147:EE_
x-ms-publictraffictype: Email
client-request-id: c79eac7a-1919-4e7f-84d8-009e722a03d3
request-id: 2b1ff894-2348-4774-69aa-08df55c7b6b0
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|22082099003|261026121527099003|261022075727099003|56012099006|261102123227099003|10067099003|261102130727099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|11063799006|4143699003|18002099003|6133799003|261009223027099003|3023799007;
x-microsoft-antispam-message-info: QFtXkyi4XUhrN9U/GrAaojodysVX7bZdMuCAogryBQ9EQJKh5q426pBOLV/bVxHZTXr92+PckfNc6mQVFvnBwpADGN1WN/xoiYVq72gzweVSLDVSfq53BXzbLUPDjRdmo76lQPYsczppAzbV2dHYTZ2ILF0IjfAVn0c2qDgHIIvUPBUoVf6dhulDp4pBFQPXliJ6LqHhF4vV+ljgezLWfQGAtR7MVepw9PUHUqScgois7QNq2S8BHr8W6VMzpriOc0ftiiAysO/nmOeSLeKICZmLDMghw6PiRTau33oB8ExvmKBihgFsUYj7OKZWQaIA4daFbiDTLHqUCB6e3RayGpBndpuIliOsF657SoeacRANfoX9kDkrrqOIX7BTnBJhAyuHCbgw326Zt/JQGbJkapUUS2OmaNLRxfw5fmcn4b2CFImS2SjR+Djn1BybKwwWGfcchvIpNRWvlQqhzUBJppUl0sWi9XDS4HB7P6nBI0prsiVpNIvE/zRXAmph1Lkhxqt31prP9BwYQVPrPynbDz9VHqjru8S1aSeDF5YixDcYNSUriPqMxJdMbhkbNPMtxncRAScc3datpPw1q25kFANMX9cRq84BgkGePmB4fORhXfvoIQHdeKSaO4wQLR1WDVHbwJCrXMSDGlaoX2WhMgWGMFNIrFIL5+1UJJ00rX8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(22082099003)(261026121527099003)(261022075727099003)(56012099006)(261102123227099003)(10067099003)(261102130727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VDJ3MGJkTkIvOVVRcGFMbDEwUmVxK25GRGZHL3JvbnM4UU00cXpPY1pyYi82?=
 =?utf-8?B?cUtNVUVlRDBVakxubTByWTlWcXVLbXlkMkdVRURQeWVFWmlJKzJ6RG1MVWdT?=
 =?utf-8?B?SWx6YXFSSHNqcnh1d3RENHR0dkx5TVhDUE40bHFPQzZ0NjBKYzkyeEFVYUFW?=
 =?utf-8?B?WW13WWJwT0JtUzd4ZksrQUhoTXVEUGlldGRqOWRxSWNJQUJYR0kwZjNLOWxZ?=
 =?utf-8?B?ZlV6ck9nRU9sNUJPK1lCcTFuY2FWeHNpcm1VZlJqRUtOaWgyN3BseDhHUlE2?=
 =?utf-8?B?K0Y4QnF1Z25ITWVBVEoyNDNuUnRUaTFodHk1RlRob2hqalprQmdaaEs4anFq?=
 =?utf-8?B?ckpkQnZ4REVmam5zUDMrbWViZFd3UHNhb1dxUjM3ZmxJZGcxWXFuWE11clJW?=
 =?utf-8?B?MG1IeUVUcGVSS3ZkRGpoY2VkSE51NjZxSlVlUUVvQzNxK0NHOXIwWnp1N3ow?=
 =?utf-8?B?VGlXTndZTldLTkw2dkdxK1dYbUdFTTV4Ym1URUJlTkdnUHJjeU8yVllIVUhm?=
 =?utf-8?B?d1poaGlPSi9QU240SjVnOGlqVXVUbjh6T0tsUXExYzBYRXovU2VqVDc4WG41?=
 =?utf-8?B?SSt1M0N3aXR1d3dRM09iQ2hUL0VoKzZPNnZyYTNEMTJRTjNnK1RXSjhTQjIw?=
 =?utf-8?B?dW42VXBwS3hHRmUremZlcm1VNG1NeTcxUC9kWEs3YVUzZ0dRcHliSFlSYWRD?=
 =?utf-8?B?VUdxVHFkdUdhSW4zZ24rOEowWHB6WC9kUDNsTjhFSkxJU2FuUHo1d1JsWWpK?=
 =?utf-8?B?UVE4WkNrWGtGN2loL0JYbkErc2ZHeWU5Z0NJSmRWRnI2NlpEL0xqZGJQZko2?=
 =?utf-8?B?cmVIeVBpakNwTVVLWS9BSmpFazdPSko0NGZKYVVETGlYSXFGVDhCYTZITVNu?=
 =?utf-8?B?MUZMUVVSUmZxbDM4NEVCVDJOalBtRUE1L2picjB0RVZyRWFlMk16TjNnTGxx?=
 =?utf-8?B?NHowR2w3OFVRU2ttckdRRWdXZFAyenkxQk5tbExlbEkrbXA1bVV1bk5SRjRw?=
 =?utf-8?B?aDdmR01aWDVpTlpHNGRzRDBwVVZsYkwvTmZUVXBEVjhtVGJ0Uldhb0s0TGlX?=
 =?utf-8?B?UjYveW5WUE13a1AxWVQ0alY0cXM5Uy91aTZqNjFuQ2ZYcTF6M3UyL0txU0pI?=
 =?utf-8?B?cmE2WWNtNitjUnBpa2lXbllzemgvRkJHQnFhMHh5blRyVUVJbWdxNnNwcmJl?=
 =?utf-8?B?UFluU0k5V1Y0eHB5Skd1MFlrVGdnS2cvNWNqbEFKaWhHS1VTbkhhZGRCdjBr?=
 =?utf-8?B?RFdzKzFzSnJ4cG5Fc05FTjlhQStpRkREWk1FS1dMVERZemdSZU16bWhmZDl0?=
 =?utf-8?B?MDQydFU1YmZwNWw3L0d1ZlNScGZpSWZqUnZRbWNwRGc2Z3VLTCt6UGtrNmJB?=
 =?utf-8?B?My9kWEh3Q2hxcVp4RU8vWTR1djUzL1V4TFhMcnhrK240Ky9YcEFkcDFqMHZD?=
 =?utf-8?B?YkcyTFhYdElGWTMzV0VxOTBGekE3azBMQkNWcWhMSzBFY0REazd6RkgrT3ph?=
 =?utf-8?B?MkJTWXRoTlk5VkV5Nzl2ZmJ5bmtxNjRBRVprL0dzemhtVUtCSGljQ0Fzdzgx?=
 =?utf-8?B?OE13dEV1WTl4NHJCMU5lZTFXYnFOUktPUm9IQnVpVVJwTFNOempBUWw4R1VM?=
 =?utf-8?B?WWd2L1JCc3N0endVdHllaFRjRFd5OTJDR2liWlF0V09lekQ5cXMwaHlWSGU4?=
 =?utf-8?B?SkxkMHc1L2RlbWJadUVkOS9YRFZJdFUyS1NwY05EeElueHVFanpMeW5NUFZE?=
 =?utf-8?B?K3NmdGVrZU9JNzl4M0FXdS80Z2ViYU1wdHNDODNoQUVQaVdUc0djRHRuZkJE?=
 =?utf-8?B?ajBFdm9UY2pQNVRBUUlwSnlNd241bHNXV1k5Znl4OHpHQzBLcWZKWWd4Sy9a?=
 =?utf-8?B?WndwSHVMNDlqRThIOTBtMk03eEhQbS9RN0Z5bXN3eU4xUG5pT25tVXJBM05Z?=
 =?utf-8?B?OThMbmhJVC9jZTV3TUxwcGRDZW1jSUp1dURYcHpFbFZqVDFSZVd4R3E3VUts?=
 =?utf-8?B?bVdhbFFUT2hIeGZwKzk0Z2Z2N1daSXBXOHlGcmZMekNkekRqcmN1QjArcGlM?=
 =?utf-8?B?cmx5U2pSeTZOZlorRC9yTGZjdUtkTU9laU1VcEsreFRrdjRrU2JYdm41M2lE?=
 =?utf-8?B?aWpudUhNcmxsdDBXVlMyQWJKcUw5a0I0b1owdmpoczkxMHgrYnR2Q2hLVjVr?=
 =?utf-8?B?YzJzVElLdUJsTzJxanFwNjVsM3Rhd3Jjc1lWRW0zYkh3a0UwNlBBU3JGY0l5?=
 =?utf-8?B?MlBzSHZiYkhyakluamh0OEorUG5oNytIdHdOaVVYYllQNDhnSXJlRkRJNEkv?=
 =?utf-8?B?RHFCUW1mSE9jNGpGelRXM2w2TktXTmI0Nk94clNyZFQrZnVvNWxEbTVjWWUv?=
 =?utf-8?Q?3tCW4BSDXeostl6o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DCAD8711DAFF0941A96D3C83A4CDFA5D@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: YRX1tw7r8jezACM1+Sw0lj9Lvq5ypxIKp8nUEdP3zdrazrKEDRua8JSww9C/MeYHswnnms/jvl5I8lxCotD4qgr8Ci2iVdMtgFjN8j8wlrycqhM3p322oOBc0Nhqd0Vz9ZpVH7F6lH3Ck1RJ3dN4dZam13hZmI2awheA/JIDprebyloPCRj3acd+UIAFdIUMAGEthLofFruUl7bANfWOs3h155BjuP+sj659Tbn43i2ZEI8/6sVloryw2gciKbeHbnL2f9xGARAD32eU/nCREVtfABAySi61jYfhwSS1Iof/5Js50GzGvu1UOAqJZ+2B+90pIB5XpR/mvOeif9pcpQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b1ff894-2348-4774-69aa-08df55c7b6b0
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:40:36.0827
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b+JqTArWTkW/Dg4pNrjz9dcGyjTgtf1wfe1mgxNtygG7ggGWLpXNBi/i2s0IzqNdMF+lWMgqGiYNFaFA1uB+qMmDUWvQD4X3KwV7uZBkCxs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7147
X-MTK: N

SGksDQoNCk9uIOS4iSwgMjAyNi0xMi0wOSBhdCAwNzowMyArMDEwMCwgTWlrYSBXZXN0ZXJiZXJn
IHdyb3RlOg0KPiBIaSwNCj4gDQo+IE9uIFNhdCwgRGVjIDA1LCAyMDI2IGF0IDA0OjMzOjI5UE0g
KzA4MDAsIENodW5mZW5nIFl1biB3cm90ZToNCj4gPiBDdXJyZW50bHksIHRiX2lzX3N3aXRjaCgp
IGFuZCB0Yl90b19zd2l0Y2goKSBhcmUgaW5saW5lIGZ1bmN0aW9ucw0KPiA+IGluDQo+ID4gdGIu
aCB0aGF0IGRpcmVjdGx5IGluc3BlY3QgZGV2LT50eXBlID09ICZ0Yl9zd2l0Y2hfdHlwZS4gSW4N
Cj4gPiBhZGRpdGlvbiwNCj4gPiBwY2kuYyBoYXMgYW4gb3Blbi1jb2RlZCBjaGlsZCByb3V0ZXIg
bG9va3VwIGluDQo+ID4gaWNsX25oaV9pc19kZXZpY2VfY29ubmVjdGVkKCkgdGhhdCBjYWxscyB0
Yl9pc19zd2l0Y2goKS4NCj4gPiANCj4gPiBUaGlzIGRpcmVjdGx5IGV4cG9zZXMgdGhlIGludGVy
bmFsIHN0cnVjdCBkZXZpY2VfdHlwZQ0KPiA+IHRiX3N3aXRjaF90eXBlIHRvDQo+ID4gb3V0c2lk
ZSBmaWxlcy4gSW4gcHJlcGFyYXRpb24gZm9yIG1vZHVsYXJpemluZyBQQ0llIE5ISSBhbmQgSUNN
DQo+ID4gc3VwcG9ydA0KPiA+IGludG8gYSBzZXBhcmF0ZSBtb2R1bGUsIHRoaXMgd291bGQgcmVx
dWlyZSBleHBvcnRpbmcgdGhlIGludGVybmFsDQo+ID4gdGJfc3dpdGNoX3R5cGUgc3RydWN0dXJl
IHRvIGF2b2lkIG1vZHBvc3QgdW5kZWZpbmVkIHN5bWJvbCBlcnJvcnMuDQo+ID4gDQo+ID4gRW5j
YXBzdWxhdGUgcm91dGVyIHR5cGUgaW5zcGVjdGlvbiBlbnRpcmVseSB3aXRoaW4gc3dpdGNoLmM6
DQo+ID4gLSBNb3ZlIHRiX3RvX3N3aXRjaCgpIG91dC1vZi1saW5lIGludG8gc3dpdGNoLmMuDQo+
ID4gLSBNb3ZlIHRoZSBjaGlsZCByb3V0ZXIgY2hlY2sgZnJvbSBwY2kuYyB0byBzd2l0Y2guYyBh
cw0KPiA+IMKgIHRiX3N3aXRjaF9oYXNfY2hpbGRyZW4oKS4NCj4gPiANCj4gPiBTaWduZWQtb2Zm
LWJ5OiBDaHVuZmVuZyBZdW4gPGNodW5mZW5nLnl1bkBtZWRpYXRlay5jb20+DQo+IA0KPiBUaGlz
IGlzIGdyZWF0IHN0dWZmLiBGZXcgbWlub3IgY29tbWVudHMgYmVsb3cuDQo+IA0KPiA+IC0tLQ0K
PiA+IG5ldyBwYXRjaA0KPiA+IC0tLQ0KPiA+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9wY2kuY8Kg
wqDCoCB8IDE3ICstLS0tLS0tLS0tLS0tLS0tDQo+ID4gwqBkcml2ZXJzL3RodW5kZXJib2x0L3N3
aXRjaC5jIHwgMzMNCj4gPiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gPiDC
oGRyaXZlcnMvdGh1bmRlcmJvbHQvdGIuaMKgwqDCoMKgIHzCoCA5ICsrLS0tLS0tLQ0KPiA+IMKg
MyBmaWxlcyBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspLCAyMyBkZWxldGlvbnMoLSkNCj4gPiAN
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy90aHVuZGVyYm9sdC9wY2kuYyBiL2RyaXZlcnMvdGh1
bmRlcmJvbHQvcGNpLmMNCj4gPiBpbmRleCAxMTU0M2JjYjU2MzQuLmMxZjllZDkzYzM2NCAxMDA2
NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L3BjaS5jDQo+ID4gKysrIGIvZHJpdmVy
cy90aHVuZGVyYm9sdC9wY2kuYw0KPiA+IEBAIC0zMjQsMjEgKzMyNCw2IEBAIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgdGJfbmhpX29wcw0KPiA+IHBjaV9uaGlfZGVmYXVsdF9vcHMgPSB7DQo+ID4gwqAN
Cj4gPiDCoCNkZWZpbmUgSUNMX0xDX01BSUxCT1hfVElNRU9VVAk1MDAgLyogbXMgKi8NCj4gPiDC
oA0KPiA+IC1zdGF0aWMgaW50IGNoZWNrX2Zvcl9kZXZpY2Uoc3RydWN0IGRldmljZSAqZGV2LCB2
b2lkICpkYXRhKQ0KPiA+IC17DQo+ID4gLQlyZXR1cm4gdGJfaXNfc3dpdGNoKGRldik7DQo+ID4g
LX0NCj4gPiAtDQo+ID4gLXN0YXRpYyBib29sIGljbF9uaGlfaXNfZGV2aWNlX2Nvbm5lY3RlZChz
dHJ1Y3QgdGJfbmhpICpuaGkpDQo+ID4gLXsNCj4gPiAtCXN0cnVjdCB0YiAqdGIgPSBkZXZfZ2V0
X2RydmRhdGEobmhpLT5kZXYpOw0KPiA+IC0JaW50IHJldDsNCj4gPiAtDQo+ID4gLQlyZXQgPSBk
ZXZpY2VfZm9yX2VhY2hfY2hpbGQoJnRiLT5yb290X3N3aXRjaC0+ZGV2LCBOVUxMLA0KPiA+IC0J
CQkJwqDCoMKgIGNoZWNrX2Zvcl9kZXZpY2UpOw0KPiA+IC0JcmV0dXJuIHJldCA+IDA7DQo+ID4g
LX0NCj4gPiAtDQo+ID4gwqBzdGF0aWMgaW50IGljbF9uaGlfZm9yY2VfcG93ZXIoc3RydWN0IHRi
X25oaSAqbmhpLCBib29sIHBvd2VyKQ0KPiA+IMKgew0KPiA+IMKgCXN0cnVjdCBwY2lfZGV2ICpw
ZGV2ID0gdG9fcGNpX2RldihuaGktPmRldik7DQo+ID4gQEAgLTQzNSw3ICs0MjAsNyBAQCBzdGF0
aWMgaW50IGljbF9uaGlfc3VzcGVuZChzdHJ1Y3QgdGJfbmhpICpuaGkpDQo+ID4gwqAJc3RydWN0
IHRiICp0YiA9IGRldl9nZXRfZHJ2ZGF0YShuaGktPmRldik7DQo+ID4gwqAJaW50IHJldDsNCj4g
PiDCoA0KPiA+IC0JaWYgKGljbF9uaGlfaXNfZGV2aWNlX2Nvbm5lY3RlZChuaGkpKQ0KPiA+ICsJ
aWYgKHRiX3N3aXRjaF9oYXNfY2hpbGRyZW4odGItPnJvb3Rfc3dpdGNoKSkNCj4gPiDCoAkJcmV0
dXJuIDA7DQo+ID4gwqANCj4gPiDCoAlpZiAodGJfc3dpdGNoX2lzX2ljbSh0Yi0+cm9vdF9zd2l0
Y2gpKSB7DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvc3dpdGNoLmMNCj4g
PiBiL2RyaXZlcnMvdGh1bmRlcmJvbHQvc3dpdGNoLmMNCj4gPiBpbmRleCBkMjJkOGRiOGY4OTAu
LjAzODhjMjBjNTc0YSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L3N3aXRj
aC5jDQo+ID4gKysrIGIvZHJpdmVycy90aHVuZGVyYm9sdC9zd2l0Y2guYw0KPiA+IEBAIC0yMzk3
LDYgKzIzOTcsMjAgQEAgY29uc3Qgc3RydWN0IGRldmljZV90eXBlIHRiX3N3aXRjaF90eXBlID0g
ew0KPiA+IMKgCS5wbSA9ICZ0Yl9zd2l0Y2hfcG1fb3BzLA0KPiA+IMKgfTsNCj4gPiDCoA0KPiA+
ICsvKioNCj4gPiArICogdGJfdG9fc3dpdGNoKCkgLSBSZXR1cm4gYSByb3V0ZXIgcG9pbnRlciBm
cm9tIGEgZGV2aWNlDQo+ID4gKyAqIEBkZXY6IERldmljZSB0byBjaGVjaw0KPiA+ICsgKg0KPiA+
ICsgKiBSZXR1cm46IFBvaW50ZXIgdG8gJnN0cnVjdCB0Yl9zd2l0Y2ggaWYgQGRldiBpcyBhIHJv
dXRlciwgJU5VTEwNCj4gPiBvdGhlcndpc2UuDQo+ID4gKyAqLw0KPiA+ICtzdHJ1Y3QgdGJfc3dp
dGNoICp0Yl90b19zd2l0Y2goY29uc3Qgc3RydWN0IGRldmljZSAqZGV2KQ0KPiANCj4gVGhpcyBz
aG91bGQgYmUgd2l0aG91dCBjb25zdCBiZWNhdXNlIHdlIHJldHVybiBub24tY29uc3QgcG9pbnRl
ci4NCkFDSw0KDQo+IA0KPiA+ICt7DQo+ID4gKwlpZiAodGJfaXNfc3dpdGNoKGRldikpDQo+ID4g
KwkJcmV0dXJuIGNvbnRhaW5lcl9vZihkZXYsIHN0cnVjdCB0Yl9zd2l0Y2gsIGRldik7DQo+ID4g
Kw0KPiANCj4gRHJvcCB0aGUgZW1wdHkgbGluZSBhcyBpdCB3YXMgb3JpZ2luYWxseS4NCkFDSw0K
DQo+IA0KPiA+ICsJcmV0dXJuIE5VTEw7DQo+ID4gK30NCj4gPiArDQo+ID4gwqBzdGF0aWMgaW50
IHRiX3N3aXRjaF9nZXRfZ2VuZXJhdGlvbihzdHJ1Y3QgdGJfc3dpdGNoICpzdykNCj4gPiDCoHsN
Cj4gPiDCoAlpZiAodGJfc3dpdGNoX2lzX3VzYjQoc3cpKQ0KPiA+IEBAIC0zOTA0LDYgKzM5MTgs
MjUgQEAgc3RydWN0IHRiX3BvcnQgKnRiX3N3aXRjaF9maW5kX3BvcnQoc3RydWN0DQo+ID4gdGJf
c3dpdGNoICpzdywNCj4gPiDCoAlyZXR1cm4gTlVMTDsNCj4gPiDCoH0NCj4gPiDCoA0KPiA+ICtz
dGF0aWMgaW50IGNoZWNrX2Zvcl9kZXZpY2Uoc3RydWN0IGRldmljZSAqZGV2LCB2b2lkICpkYXRh
KQ0KPiA+ICt7DQo+ID4gKwlyZXR1cm4gdGJfaXNfc3dpdGNoKGRldik7DQo+IA0KPiBTaG91bGQg
d2UgYWxzbyBjb3VudCBmb3IgWERvbWFpbnMsIGRvZXMgdGhhdCBtYXR0ZXI/DQoNClllcywgZ29v
ZCBwb2ludC4gSWYgdHdvIGhvc3RzIGFyZSBjb25uZWN0ZWQgYmFjay10by1iYWNrIHZpYSBhDQpV
U0I0L1RodW5kZXJib2x0IGNhYmxlIGZvciBwZWVyLXRvLXBlZXIgbmV0d29ya2luZyAoWERvbWFp
biksIHRoZSBwZWVyDQppcyByZXByZXNlbnRlZCBieSBhIHN0cnVjdCB0Yl94ZG9tYWluIGNoaWxk
IHJhdGhlciB0aGFuIGEgc3RydWN0DQp0Yl9zd2l0Y2guIElmIHdlIGRvbid0IGNvdW50IFhEb21h
aW5zLCBpY2xfbmhpX3N1c3BlbmQoKSB3b3VsZA0KaW5jb3JyZWN0bHkgYXNzdW1lIG5vIGRldmlj
ZSBpcyBjb25uZWN0ZWQgYW5kIGZvcmNlLXBvd2VyIGRvd24gdGhlDQpjb250cm9sbGVyIGR1cmlu
ZyBzdXNwZW5kLCBicmVha2luZyBhY3RpdmUgWERvbWFpbiBjb25uZWN0aW9ucy4NCg0KSSdsbCB1
cGRhdGUgaXQuDQogDQo+IA0KPiA+ICt9DQo+ID4gKw0KPiA+ICsvKioNCj4gPiArICogdGJfc3dp
dGNoX2hhc19jaGlsZHJlbigpIC0gQ2hlY2sgaWYgcm91dGVyIGhhcyBhbnkgY2hpbGQNCj4gPiBy
b3V0ZXJzIGNvbm5lY3RlZA0KPiA+ICsgKiBAc3c6IFJvdXRlciB0byBjaGVjaw0KPiA+ICsgKg0K
PiA+ICsgKiBSZXR1cm46ICV0cnVlIGlmIHRoZXJlIGlzIGF0IGxlYXN0IG9uZSBjaGlsZCByb3V0
ZXIgY29ubmVjdGVkDQo+ID4gdG8gQHN3Lg0KPiA+ICsgKi8NCj4gPiArYm9vbCB0Yl9zd2l0Y2hf
aGFzX2NoaWxkcmVuKHN0cnVjdCB0Yl9zd2l0Y2ggKnN3KQ0KPiA+ICt7DQo+ID4gKwlpbnQgcmV0
Ow0KPiA+ICsNCj4gPiArCXJldCA9IGRldmljZV9mb3JfZWFjaF9jaGlsZCgmc3ctPmRldiwgTlVM
TCwNCj4gPiBjaGVja19mb3JfZGV2aWNlKTsNCj4gPiArCXJldHVybiByZXQgPiAwOw0KPiANCj4g
WW91IGNhbiBnZXQgcmlkIG9mIHJldDoNCj4gDQo+IAlyZXR1cm4gZGV2aWNlX2Zvcl9lYWNoX2No
aWxkKCZzdy0+ZGV2LCBOVUxMLA0KPiBjaGVja19mb3JfZGV2aWNlKSA+IDA7DQpPSw0KDQpUaGFu
a3MNCj4gDQo+ID4gK30NCj4gPiArDQo+ID4gwqAvKg0KPiA+IMKgICogQ2FuIGJlIHVzZWQgZm9y
IHJlYWQvd3JpdGUgYSBzcGVjaWZpZWQgUENJZSBicmlkZ2UgZm9yIGFueQ0KPiA+IFRodW5kZXJi
b2x0IDMNCj4gPiDCoCAqIGRldmljZS4gRm9yIG5vdyB1c2VkIG9ubHkgZm9yIFRpdGFuIFJpZGdl
Lg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3RodW5kZXJib2x0L3RiLmggYi9kcml2ZXJzL3Ro
dW5kZXJib2x0L3RiLmgNCj4gPiBpbmRleCBlODY4NDU3NjJlMjIuLjkxNThiOGYzNTgwZiAxMDA2
NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3RodW5kZXJib2x0L3RiLmgNCj4gPiArKysgYi9kcml2ZXJz
L3RodW5kZXJib2x0L3RiLmgNCj4gPiBAQCAtODYyLDEwICs4NjIsMTIgQEAgaW50IHRiX3N3aXRj
aF93YWl0X2Zvcl9iaXQoc3RydWN0IHRiX3N3aXRjaA0KPiA+ICpzdywgdTMyIG9mZnNldCwgdTMy
IGJpdCwNCj4gPiDCoHZvaWQgdGJfc3dfc2V0X3VucGx1Z2dlZChzdHJ1Y3QgdGJfc3dpdGNoICpz
dyk7DQo+ID4gwqBzdHJ1Y3QgdGJfcG9ydCAqdGJfc3dpdGNoX2ZpbmRfcG9ydChzdHJ1Y3QgdGJf
c3dpdGNoICpzdywNCj4gPiDCoAkJCQnCoMKgwqAgZW51bSB0Yl9wb3J0X3R5cGUgdHlwZSk7DQo+
ID4gK2Jvb2wgdGJfc3dpdGNoX2hhc19jaGlsZHJlbihzdHJ1Y3QgdGJfc3dpdGNoICpzdyk7DQo+
ID4gwqBzdHJ1Y3QgdGJfc3dpdGNoICp0Yl9zd2l0Y2hfZmluZF9ieV9saW5rX2RlcHRoKHN0cnVj
dCB0YiAqdGIsIHU4DQo+ID4gbGluaywNCj4gPiDCoAkJCQkJwqDCoMKgwqDCoMKgIHU4IGRlcHRo
KTsNCj4gPiDCoHN0cnVjdCB0Yl9zd2l0Y2ggKnRiX3N3aXRjaF9maW5kX2J5X3V1aWQoc3RydWN0
IHRiICp0YiwgY29uc3QNCj4gPiB1dWlkX3QgKnV1aWQpOw0KPiA+IMKgc3RydWN0IHRiX3N3aXRj
aCAqdGJfc3dpdGNoX2ZpbmRfYnlfcm91dGUoc3RydWN0IHRiICp0YiwgdTY0DQo+ID4gcm91dGUp
Ow0KPiA+ICtzdHJ1Y3QgdGJfc3dpdGNoICp0Yl90b19zd2l0Y2goY29uc3Qgc3RydWN0IGRldmlj
ZSAqZGV2KTsNCj4gPiDCoA0KPiA+IMKgLyoqDQo+ID4gwqAgKiB0Yl9zd2l0Y2hfZm9yX2VhY2hf
cG9ydCgpIC0gSXRlcmF0ZSBvdmVyIGVhY2ggc3dpdGNoIHBvcnQNCj4gPiBAQCAtODk1LDEzICs4
OTcsNiBAQCBzdGF0aWMgaW5saW5lIGJvb2wgdGJfaXNfc3dpdGNoKGNvbnN0IHN0cnVjdA0KPiA+
IGRldmljZSAqZGV2KQ0KPiA+IMKgCXJldHVybiBkZXYtPnR5cGUgPT0gJnRiX3N3aXRjaF90eXBl
Ow0KPiA+IMKgfQ0KPiA+IMKgDQo+ID4gLXN0YXRpYyBpbmxpbmUgc3RydWN0IHRiX3N3aXRjaCAq
dGJfdG9fc3dpdGNoKGNvbnN0IHN0cnVjdCBkZXZpY2UNCj4gPiAqZGV2KQ0KPiA+IC17DQo+ID4g
LQlpZiAodGJfaXNfc3dpdGNoKGRldikpDQo+ID4gLQkJcmV0dXJuIGNvbnRhaW5lcl9vZihkZXYs
IHN0cnVjdCB0Yl9zd2l0Y2gsIGRldik7DQo+ID4gLQlyZXR1cm4gTlVMTDsNCj4gPiAtfQ0KPiA+
IC0NCj4gPiDCoHN0YXRpYyBpbmxpbmUgc3RydWN0IHRiX3N3aXRjaCAqdGJfc3dpdGNoX3BhcmVu
dChzdHJ1Y3QgdGJfc3dpdGNoDQo+ID4gKnN3KQ0KPiA+IMKgew0KPiA+IMKgCXJldHVybiB0Yl90
b19zd2l0Y2goc3ctPmRldi5wYXJlbnQpOw0KPiA+IC0tIA0KPiA+IDIuNDUuMg0KDQo=
