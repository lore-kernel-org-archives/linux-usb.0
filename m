Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887303;
	b=Zy64TyDatw4kJU3CqRMlpy44VIBwNOOK5pMIBm/Sd/UmMUg8WcGg0NZVz7hfPC2pt8jA
	 GVQqtva/AVw0JtYFiOzN8hKGS+Rgjs0lD/DKOU1PnEksja9Mj7OD6+tYGTFmwP+x9BULW
	 1KNWsggTs2UBat3DHtPQbAtZlg9tyyda5lxxskLmQDZ2yRRoNXLXvHcaLCqvmYacvyud8
	 NUV+8lw+4xqdRbnaDoVp/vC+DYhZod5yFHOVTct2DT7CxDamumdochLYDUb86auhCsLOI
	 5IUxniS5PbhxerMrcUceTdHbUrtMDZFwQlET9Xj2LxHLQpCvZA73p62fPhDbkZ+qdsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887303;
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
	bh=8nnqPFBgBQ+6mgTrczS08DYlKpIxBYISYgnN4GmWYbM=;
	b=E5I1NHISoaH2UCxN89RPMtzjKzkdCw/y13WK7RoOmjpal2jc4+b6VUWwjJGa5K+Chsrc
	 peLECEeoVcIFXXBS4qI+a1f6zovVYKD/sOHbilNIr/W7A+YT6UwWOP+V0Z3FEhR+iEDno
	 Zsuz3IrkLg1XnPLSoahOKpPkV9qaGFtGBjW7VC0XYvymORfy/sKAU7g7k6Pi/I2pSv3g5
	 dCYJd/szAMVViZBgmfY5J/T5w7LK7VuLB7AKjVVPow2QeIP+kkyjwu/0z+bj50Qe4sSGP
	 qEmXr9pOXXPF1l3SyhCYeAAQAMhLl1OiB5EHivVzDzlu85xsb3v+QCuGO7f87WxZ3mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=u2GkQLfs;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ViaaPhSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E364C606A31A;
	Thu, 10 Dec 2026 07:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E364C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=u2GkQLfs;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ViaaPhSR
X-UUID: 56bf36caf46a11f1b9cf3d4034dccee2-20261210
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=8nnqPFBgBQ+6mgTrczS08DYlKpIxBYISYgnN4GmWYbM=;
	b=u2GkQLfslKjhBfYK6KRb1JS8yPxAg/XFCbdpYBbHaoB4lr+O2rJGURN9ivhJl0F/rPQipqvoB38BkYvi/JlmCA4nq1YX/1J2Jfh1bshCBSX7+VG0nHDVvLpiRNSqLfV5FUTG0etuCkzTBgkhzWs3J6Aa1TIynrYZCRfHYVKX1uE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:34bb61b8-283b-4c1a-ad59-76ce97a77be4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:0dad5640-93f9-4c99-9ffa-572a80d130da,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 56bf36caf46a11f1b9cf3d4034dccee2-20261210
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1983705806; Thu, 10 Dec 2026 15:21:38 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:21:37 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 10 Dec 2026 15:21:37 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/+UYbeAfXCvoLxu7ZVyBSANEUqH4Fq5N1VH7yGDFpfAylepsIT+QLcWhb+LOPHEJgsv1/L2rCARR2eDtzeIxsPJ+sScBMD1OjEcRUHM3qmWE+qttpYSnggc1zRK0D9BZj6rLR4X9dr3u8MykHKYJHTwdg2cbnQpeDxmJksep2U5vHONTWhOJBSPnAmQoxrcD7nuDg+Nl50PoMt0v9jaag2LfpO3YfuL/625ki3CJjEKvfVUZWs3aTE/06lKU45c0KZ9/Zztogn+VPbKUGAPxA9B5axGRK6oSU3QUS/XFxN9ifLhxGnyScQqYqyfDbb2okF2l/+Uvuu651kJkqDeLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nnqPFBgBQ+6mgTrczS08DYlKpIxBYISYgnN4GmWYbM=;
 b=fdQI7kDBtS82FdlZ52Jd69+LC5JiK6BaJ3twFrcShDz8TbegSi30qihIJOxEqRUp9WVm1EUCv4CnZ+ZbDxQdvWLmRvYr1+AMxgRrCrySSwrQsxq3vBHjR/Vh/uHoPgmQuZxF1KDD0Lfb+0fvbsgEda9I5XBA//v6437EbtZKUT46VchGQkE96buffvq9M6vD4zFaAvs95AekGTzc263Zs/gdIwhfXo5vBGOdyf+lpA8SWHxKKDE3l0vZFg9YCX3J4+WCDV7fKjvYOu6jEAKHZcru8vx/2yXCoMCqKk9lPH5zrd6WGpduYovPiieT2Kqo+HPv/TsHHi6bGjlrtsnTCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nnqPFBgBQ+6mgTrczS08DYlKpIxBYISYgnN4GmWYbM=;
 b=ViaaPhSRHK9wD0JwiVPCV2F2bt20NE7/DRu+zCSER6unjDv0VOfnwVCiJHmIvRgEBCEGTQRcMC4gs8ujkUUcgKDW+W95h2vbNXBcA4lIh+yNRzBRBf3bcgsLs2jhBkSKR7IKNFkz7rcbqAo22OtMsKzDeXZN04saGkaJnKs81mc=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by SE3PR03MB9356.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 07:21:31 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:21:31 +0000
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
Thread-Index: AQHdhJNlLIqgd+g4T0yM/bJaKFvbIbdUPO2AgAAjJoCAAAX8AIABfu+A
Date: Thu, 10 Dec 2026 07:21:31 +0000
Message-ID: <bc1ab802ab6ef1d9a6f394cc1f7c189d21dbcd3e.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
	 <20261209060341.GA210128@black.igk.intel.com>
	 <bd64cbecfe17d1db8440445426681edc36fd9310.camel@mediatek.com>
	 <20261209083054.GJ210128@black.igk.intel.com>
In-Reply-To: <20261209083054.GJ210128@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|SE3PR03MB9356:EE_
x-ms-publictraffictype: Email
client-request-id: 15a90972-2a7b-4f39-8874-39bfa67c27f1
request-id: b46c98cd-037e-4dee-9bd2-08df568e36a6
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|261028144727099003|10067099003|261026140227099003|261026121527099003;
x-microsoft-antispam-message-info: VbAFcjW8dtIK2ultf53nbJ2puhHRQjcdX2+VejWaB4eOC9GvRb1JyrH8XBYNODa2T8SwuOQLcB6ROSHAVCLIj1uq2CnZBvV5ICIs90ZCokWiIP0zTd4OPUYEwD5Q4ATTFfbM2bYo2XEaG6mm/KXrKFlHjR/8JDfsqxkTrSfJosCCBdv1xDdkXYOot0ve9RBFXkouz7OlMcQsG+0oX+WSWRsq70YldTUFzaGE3hatmyHywdQ4O4rnSDXbwMXB6O1QyxF0d+ZG71P+jjeJPUoHjMVQrN0IFuV0JLlV9Eow2Ia2L2o9nbcZaUcq11VGheARSCm5B2dwHUTCByr6zKE0zD1+RdL1/ebJvxMou1r4WrPSRU+kyCSmgENw60c3g42UgQKvqNwLRdfxiqry8dZQY6s3PRdxBnXjujLsq1BRycQTeUdtVIXRMJwuj9R2N4XsCKvJLyjiwclz/EiWulx6Eg7ZBUQneZqpqyfvnKM78lbCh/JUeEweT34XlZ5O+pcciAdjd3LqhOc3GLMYTVkkyEVnB3DK6ktW0qFOEdgjuhvM9uIRtUuTIcdPH85YlGJwzabv99Vvjtsz8tvc8f/cqfYMB7E6Prg5vNdQMKDtWi7Rd19PdvrgqtzFNo+K3PsTccBmdX3c9N9Vt03jpcZYd50Nn+G3vt2cdOjl7VqINHw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(10067099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NUJvemkvQU4vYm1sRjgzSlRXeklnRWpYQndtb3FFaVA1aC9md0VoSFZOS1p2?=
 =?utf-8?B?Nm5EVnZJVXdDd0RzZ056bHoyRUZNaUFsc1M5anh2ZTYxRUZiZmx0ZFk1VE4x?=
 =?utf-8?B?d2gyVFRhell1VkxhOVdxbitBL1VGMENTRXMrbHBDaHQrRFpFR01NVUplOXpZ?=
 =?utf-8?B?cmtvZE90WmZWbTdSZXR4QUpKdGZmUm5IYmlzVVQ1VWRCeVFaQVpvd291VUI3?=
 =?utf-8?B?ME1BOTVzZHVJTzlvd1hsTVlCNmw2NUxXVFZ2aFYxcFpEbWtDTFVkTTNRVGZN?=
 =?utf-8?B?VFVFVmlPWGZ2MWg2YldiTFEvblUrMnNhYms5YXE3Qmk1UlNBRXV2bjdOdUJE?=
 =?utf-8?B?eHNWMElubzRnWlhCbGRpcVJheDR1ZllOTzdQb1RRT080RWZ2QTVidHp3UENy?=
 =?utf-8?B?ams2Rks2VjdXR05IUVVHUy9FYXI1YXF5QjRDWFpIa29yRER3ZzlTQ1I0aDRS?=
 =?utf-8?B?ZjVsR1FoTHlNWDU4aFp5UzYvL2c5UndPMUpaWWViaFRoakNsOEZ5UmdKaVZF?=
 =?utf-8?B?ZFZWQU52YWVobU4wdzArWmpFVytYeEJneEpKSnpya0xWZXBTRWZOalpmNXhh?=
 =?utf-8?B?VnB0TitsSDIyRHM4NWYwOXMrT0VNdyt6UFZ0VFBSdGEwQTlmVTZ3RlYvV3ov?=
 =?utf-8?B?bU5hWU8rNGFsK25MQVFUampOa0s2QSsvZVJrY1pCRDd0RzNlaW5FVDlKUXZ2?=
 =?utf-8?B?cE96bUJoNS85c3U0VG5UQXgwZHRsZytYVGNpYjFrWnh5ajNRV05vZVpyTERE?=
 =?utf-8?B?NTh5YjRMb1hObm5BWGtjVEl4L2ZlMCt3ZW9oR3JKTDFCRUN3Mkh0bE9LeDBJ?=
 =?utf-8?B?RFltL1ExZGJTbnRzZHR3aTJjK1ZROVBhQ0RJUER4TWkxNmpGejRjVTVlV3ln?=
 =?utf-8?B?WlBvWEx4c01FaHpsZTlrQ20xaXFIclljanZMT2RlWk5ueEFTZUFlZ0dNVUhJ?=
 =?utf-8?B?YStnRkloMUtaYlI2akJaWmthVGZBZEtmQ3ZEMVZISGx1YlZVaEtsLzFqRGsv?=
 =?utf-8?B?ZEZDZVNyVm9BNWtxOVh4YjVMb0J3ZVA1azBJTzBSZEJSUkhFZ3ZpbkNtaW1r?=
 =?utf-8?B?Z0lPczFzOG4wcFhKdWludTdURlUzbkl3b1pVdjMyYklZSmRJcUk2SzRvTWMr?=
 =?utf-8?B?Y2NvbFlQTnF4RU1Mb0I1RDVGdmZFU2M3bVE1RUxjZERhSzBpc2YwL1pBLzY5?=
 =?utf-8?B?YnQ1T2Z5Y081Rmc2Y25aZXhQMlI5a0VJWmhnYnB0MkhJYkNidVp0ZEZmZHdR?=
 =?utf-8?B?M2ZDaSt5R3Z3M3pNbUF6c0h5dUs0TEpjUnJ0bVZKNkRmRWZvL05sZm5uOTlE?=
 =?utf-8?B?eStBSTIySWFsZFZUMzJWM01oMUE3R3UxZWcxZ3dXVWZ3VTRTTm94QXUveDM4?=
 =?utf-8?B?UlA4ZzdQK3VpNEU2VGRyZHErbnMwZ3dCNk4vVERzalNwUU1FbXk5V0ZqS3VB?=
 =?utf-8?B?VjR3ckl5eWdTYkxMQnhERGtETUd4akRUY1FPK3g4SGVMYXVVTVBNMXd6Zm4w?=
 =?utf-8?B?bi9kSXd0aXdtWDVCODlpakZpZGM0YXZyeXpvM3NoekRRaFRRRUdOTVhWeXpj?=
 =?utf-8?B?d25MY1paOXhCQXNiQ0NTMFFRd1lScEdadWpIVEZIbUE4bkV4OWxGZVBlK0xV?=
 =?utf-8?B?R2p2enBUcGE5ZEhtdjFRM1JoTkMvVzRRMEQ4TWVXSVIxM0ZnUTRIN1NvWnI2?=
 =?utf-8?B?VThhcjN1WnJzcHYzUWhpL3VCVWxmTmRKbVVHaEtaZ3JVNjRCbjJwM0NseXl4?=
 =?utf-8?B?YWxzWnBlNUphdUhNeXJnOE0zMDl0VXZTdExGRE5XN0xUYTVSaEIrOE5hcnQz?=
 =?utf-8?B?SXgrVUpSdFYwRDNYaitQRmZPb1IrR2NqZWNpa2xGOG92dDFyMFR5RVVHVDhw?=
 =?utf-8?B?RG0wWEQwQzB1dGlnNXNSeGpES04wUXdjWmVNWW1jQUMxcW1HeHNSVjdnODd6?=
 =?utf-8?B?ZW5kNzBxUHpTWnFoaFVxSC9YQkpNTjl1UDVnQll6MzBHbU9ncU5DenhPN1NQ?=
 =?utf-8?B?Y3doLzVBWGNBdzU5dS95Mk9xeHFBbG56MWk3d1lIdXZLTGhFeStsZFdzSEpJ?=
 =?utf-8?B?dGRDUE5GYTliUHBRTzQ2NVFLWVZPUE4vTGkwSm5ndUgvTkQrWjRJT1ZzQWY3?=
 =?utf-8?B?dUUyck5nM1pHbWJzN3FmQ2RJWnJZalNycGVQY2tGdzltbjA2RDlVdWhDZ2NT?=
 =?utf-8?B?OW40MWdjaDNRVTRTUEJmUjVzU2c0ZlNNNjdMdklTT1FHUXJCRWlhN3R5cmYx?=
 =?utf-8?B?bFhuT0RxWkp4WGUzMFFmck8xQml5NUFONEVjY1k3cUdWMGdhZUVkcnFBZjNE?=
 =?utf-8?B?dnB3VkFGa1F1NFBXamFJT3lYY0dTZUdBbUtmTHA1VFZ0b2xwR0hVYkc0Z1Rz?=
 =?utf-8?Q?5FJNGqFx6JHVK0Ow=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C408CF8B1F062144972F56A6EE45AA79@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: gZyXoqK7gq9fuZ0bnJO9P7IcPgTCZYCByr/+lGEyfNfKwJQGWzcOJDe0JRUn9iEnpLygYLX/Wy7VoehZFdcM/l6l2VZl5KzyqP4/SW4ekLti5P9e/CJhvFPfTnKC9UR2WLjiyOcIDZhvFxgTxt1Un6OGx6sTuWwrAgZtq1Yxj2z9CRNAlHunNfmMtKdS0CNEtBL49HAeHvI3ckyiOTlzRsBNykqP7SrP/u3oCzbakiRauIoF9s5fcSFXH4OZVkPNPF2FM2uBvyPGwzjyhQVsEsDbcdlnHrEXOmIA5cQ5mTvtYTu3K3U5M1wMQgFN44MriyyfBP15EqNNWPzpSspD2Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b46c98cd-037e-4dee-9bd2-08df568e36a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 07:21:31.1562
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M/qjjss4sx4RD7gHA2xMaD7/gBphM3aNX4IywUhTp03IHbnpzxsvKJDs7l3tSE+hK6rHauJvFCrM0tfczupSF2utwVWshdDYGeevVJ0kSFg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR03MB9356
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDA5OjMwICswMTAwLCBtaWthLndlc3RlcmJlcmdAbGludXgu
aW50ZWwuY29tIHdyb3RlOg0KPiBPbiBXZWQsIERlYyAwOSwgMjAyNiBhdCAwODoxMTo1MkFNICsw
MDAwLCBDaHVuZmVuZyBZdW4gKOS6keaYpeWzsCkgd3JvdGU6DQo+ID4gSGksDQo+ID4gDQo+ID4g
T24g5LiJLCAyMDI2LTEyLTA5IGF0IDA3OjAzICswMTAwLCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6
DQo+ID4gPiA+IA0KPiA+ID4gPiANCj4gPiA+ID4gLS0tIGEvZHJpdmVycy90aHVuZGVyYm9sdC9z
d2l0Y2guYw0KPiA+ID4gPiArKysgYi9kcml2ZXJzL3RodW5kZXJib2x0L3N3aXRjaC5jDQo+ID4g
PiA+IEBAIC0yMzk3LDYgKzIzOTcsMjAgQEAgY29uc3Qgc3RydWN0IGRldmljZV90eXBlIHRiX3N3
aXRjaF90eXBlDQo+ID4gPiA+ID0gew0KPiA+ID4gPiDCoAkucG0gPSAmdGJfc3dpdGNoX3BtX29w
cywNCj4gPiA+ID4gwqB9Ow0KPiA+ID4gPiDCoA0KPiA+ID4gPiArLyoqDQo+ID4gPiA+ICsgKiB0
Yl90b19zd2l0Y2goKSAtIFJldHVybiBhIHJvdXRlciBwb2ludGVyIGZyb20gYSBkZXZpY2UNCj4g
PiA+ID4gKyAqIEBkZXY6IERldmljZSB0byBjaGVjaw0KPiA+ID4gPiArICoNCj4gPiA+ID4gKyAq
IFJldHVybjogUG9pbnRlciB0byAmc3RydWN0IHRiX3N3aXRjaCBpZiBAZGV2IGlzIGEgcm91dGVy
LA0KPiA+ID4gPiAlTlVMTA0KPiA+ID4gPiBvdGhlcndpc2UuDQo+ID4gPiA+ICsgKi8NCj4gPiA+
ID4gK3N0cnVjdCB0Yl9zd2l0Y2ggKnRiX3RvX3N3aXRjaChjb25zdCBzdHJ1Y3QgZGV2aWNlICpk
ZXYpDQo+ID4gPiANCj4gPiA+IFRoaXMgc2hvdWxkIGJlIHdpdGhvdXQgY29uc3QgYmVjYXVzZSB3
ZSByZXR1cm4gbm9uLWNvbnN0IHBvaW50ZXIuDQo+ID4gDQo+ID4gVGhlcmUgaXMgYnVpbGQgd2Fy
bmluZyB3aGVuIHJlbW92ZSBjb25zdDoNCj4gPiANCj4gPiBzd2l0Y2guYzogSW4gZnVuY3Rpb24g
J3RiX3N3aXRjaF91ZXZlbnQnOg0KPiA+IHN3aXRjaC5jOjIzMzE6NDU6IHdhcm5pbmc6IHBhc3Np
bmcgYXJndW1lbnQgMSBvZiAndGJfdG9fc3dpdGNoJw0KPiA+IGRpc2NhcmRzICdjb25zdCcgcXVh
bGlmaWVyIGZyb20gcG9pbnRlciB0YXJnZXQgdHlwZSBbLVdkaXNjYXJkZWQtDQo+ID4gcXVhbGlm
aWVyc10NCj4gPiDCoDIzMzEgfMKgwqDCoMKgwqDCoMKgwqAgc3RydWN0IHRiX3N3aXRjaCAqc3cg
PSB0Yl90b19zd2l0Y2goZGV2KTsNCj4gPiDCoMKgwqDCoMKgIHzCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIF5+fg0KPiA+IA0KPiA+IHdpbGwgbGVhdmUgaXQgdW5jaGFuZ2VkLg0KPiAN
Cj4gT3IgSSB3b3VsZCBwcmVmZXIgdG8gZG8gdGhlIGNoYW5nZSBhbmQgdGhlbiBpbiB0aGlzIHNp
bmdsZSBwbGFjZSB1c2UNCj4gY29udGFpbmVyX29mX2NvbnN0KCk/DQpTZWVtcyBpdHNlbGYgYWxz
byBjYXVzZXMgYnVpbGQgd2FybmluZzoNCg0KZHJpdmVycy90aHVuZGVyYm9sdC9zd2l0Y2guYzog
SW4gZnVuY3Rpb24gJ3RiX3RvX3N3aXRjaCc6DQppbmNsdWRlL2xpbnV4L2NvbnRhaW5lcl9vZi5o
OjM2OjQyOiB3YXJuaW5nOiByZXR1cm4gZGlzY2FyZHMgJ2NvbnN0Jw0KcXVhbGlmaWVyIGZyb20g
cG9pbnRlciB0YXJnZXQgdHlwZSBbLVdkaXNjYXJkZWQtcXVhbGlmaWVyc10NCiAgIDM2IHwgICAg
ICAgICAgICAgICAgIGNvbnN0IHR5cGVvZigqKHB0cikpICo6ICgoY29uc3QgdHlwZQ0KKiljb250
YWluZXJfb2YocHRyLCB0eXBlLCBtZW1iZXIpKSxcDQogICAgICB8ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIA0Kfl5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn4NCmRyaXZlcnMvdGh1bmRlcmJvbHQvc3dpdGNoLmM6MjQxNjoyNDogbm90
ZTogaW4gZXhwYW5zaW9uIG9mIG1hY3JvDQonY29udGFpbmVyX29mX2NvbnN0Jw0KIDI0MTYgfCAg
ICAgICAgICAgICAgICAgcmV0dXJuIGNvbnRhaW5lcl9vZl9jb25zdChkZXYsIHN0cnVjdA0KdGJf
c3dpdGNoLCBkZXYpOw0KICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgIF5+fn5+fn5+fn5+
fn5+fn5+fg0KDQpUaGFua3MNCj4gDQo+ID4gDQo+ID4gVGhhbmtzDQo+ID4gPiANCj4gPiA+ID4g
K3sNCj4gPiA+ID4gKwlpZiAodGJfaXNfc3dpdGNoKGRldikpDQo+ID4gPiA+ICsJCXJldHVybiBj
b250YWluZXJfb2YoZGV2LCBzdHJ1Y3QgdGJfc3dpdGNoLA0KPiA+ID4gPiBkZXYpOw0KPiA+ID4g
PiArDQo+ID4gPiANCj4gPiA+IA0KDQo=
