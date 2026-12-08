Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719506;
	b=fs5iQ+nsEfW5KMNmPOS0XuMTkcHum77ekoDXo8EomfLDm9FC3s726UzpN3KPwajdp4gC
	 T1fvJCr7Nkr2ZuWGPxFm62BFh3upwMss6ISFS675Iwz4ckHg5NO2s3W1ryoCSB+yG6hxy
	 nT8qBIkPDSYYmCy7ozbC+YMOaRV3db0KxioWCDKAEZ7h5X4Ri212JsOsWFG9WGlGBMPob
	 kP5y+UIp8EigHYywcCdt0OQAjxju7YcpBti3n0+Q2Ala0RH/ZzsueMDkIFVpv4wcAvyHf
	 zlcoOb0+r4KIiMF/lEZkKNNqwtrgVrGCy9fEHQ9K5UFF56kQbtoQbJ/CtBbydrSjzXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719506;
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
	bh=wwSnDzHNfvygz0Cdic1BDDidt0dWCunGWy4ucvppBgM=;
	b=Pe3k9t58nQ5a61HP14G0dWSKmUIXPeLAnC3PqlVrOkXf4Wh30H1n/GgRcjPLz+itjYnx
	 ERczi/AaCoiyMs6V25uPAIO36IlCDkZWW4pjRsRwGbhMLOfza0u5Znlp5MmqUD8PRGAlw
	 e1iOrnjuPK7HeM8GbpU0z7C5OjLjhw3gEBIn+Mme90F2/JsRJehdE31bVn4hx3VZq7+cy
	 Vc8E5trXACfNr2H7yL6xwhrLSGjYJk0DeGcy3NrnB13ZaI3Bsn3W4Pw+OWkvLj9nzVrx/
	 Illew5CHjeJOGWzjy+oPSzSwp/T9LLImFU+cTJUuBY3fIdUcXxL6wO/8OnOFBbPUc9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="Lr0Q/LKY";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=vCPHgFxo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F7D606A334
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 08:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Lr0Q/LKY;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=vCPHgFxo
X-UUID: a7a45300f2e311f1a7aecdb2598be72c-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=wwSnDzHNfvygz0Cdic1BDDidt0dWCunGWy4ucvppBgM=;
	b=Lr0Q/LKY8zPk/tkcsa30LQUH1suApNHK22gtkPVCJ189A2ZrKMBqarPeDZGbaBR5K/ah8wDpWYV2hHbLhAHYWPB1HEmtR0xX45R3qeJIXxZDLCxO+PzQgvS9IitN1xyVMS9d34rNFBevBM7akyscnvi0Pcmrr0xQu8jtLsmj+S8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:060e85c0-9e7b-4728-9069-ea74076a2f1a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:48e2a83d-32e2-488d-892d-3ef201ff1f08,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a7a45300f2e311f1a7aecdb2598be72c-20261208
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1312769056; Tue, 08 Dec 2026 16:45:00 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 16:45:00 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 16:45:00 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hyuVejcOyRFHyl8+lTWBvyoPzdjEzpRY6kcn/aWjVZPVnJMHVaT/Tvij3flZj4JqVnX8+AeVanm1uvCmw7S3IOMBFtXKl0DKYMeiUZ9tqegA7BeOZJkG1b3JuxTEEz20k7rUo2P6IxAcsEzeDm1i6epT6nsGUrf2PChF5MK5om089TEDDH1nebmIqWlQRrWlrka/U30ojO+B0XYCUQ61kiIvqRH7BRnCUmNxPzT9Rc0h/S+sVdZUgNdhJDGV7GahigTVx9HYZ1NbFIrHHHRBMapBeSxUEBT9Ox7fGpvlTzqzIa+0d8/xrvH966mSvPso2dXYQqREW0b64oXVB8BARA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wwSnDzHNfvygz0Cdic1BDDidt0dWCunGWy4ucvppBgM=;
 b=g7hMwMyiHsLyUHOlV35Bxj6uW0l2q9D7yrD/AmlF//EnGwyqfpif5lYJiOJqWpab3IxKtM+7/nXlxTUbOY7NFjKfo0Tw+5RuCNHX+Onku4FcXVhHDv8TcexjeFDWB6T78wenKkdcw2cbRA6WOF+COJ4y6Xtd2pIiUFEP+mwE0Q088p+9xCrFUp4Og8JGyKLXhF5jY5DqFVH8Gz7/sg2Qw4qZ3shgdS6jedNyZ9DdurI3IE1BfQVht7Cj87l9cCaU3D2D1/7cyQlMAstQEGij0cXodJednrhcrUX0LMKWqIqvk4pYzjRLcBGbAw7SH/o/r643K9zEUeBZmIGlLHCcHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wwSnDzHNfvygz0Cdic1BDDidt0dWCunGWy4ucvppBgM=;
 b=vCPHgFxofGm52AfNAJDjf9v7hdlQlxZnBAkQPGNXF8wNdazaCLyvukfcp9+xHNqpcYAsxoLRf692eLWyT6UcnYPhYuTEHVxAtfN2fyaNgGVORUWlIuxhZbgo84k7vOjD+TlsFCCIck5cXruZFD3I6eypPvViEZQLwQGtcXZgvUQ=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by KUXPR03MB10503.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 08:44:58 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:44:58 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Topic: [PATCH v4 04/14] thunderbolt: Encapsulate router device type
 checks in switch.c
Thread-Index: AQHdhJNlLIqgd+g4T0yM/bJaKFvbIbdOH8cAgAS32YA=
Date: Tue, 8 Dec 2026 08:44:58 +0000
Message-ID: <98fca4b44b15283e8190ba8544f26a364652a813.camel@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
	 <20261205083342.4009278-5-chunfeng.yun@mediatek.com>
	 <sashiko-outbox-251290@kernel.org>
In-Reply-To: <sashiko-outbox-251290@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|KUXPR03MB10503:EE_
x-ms-publictraffictype: Email
client-request-id: a64dc1de-6731-45c4-be7b-0f3c7e1ae4fe
request-id: ffb292e4-f1d5-4b34-879b-08df55078a6e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|3023799007|56012099006|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: qNO/uWhpJUlL8HdHpvFAwHhVH4f8W6K7g81/ZAneeFG2v0x9X2VXmxNoVd8BHHQ67Cc6gPTVYv9pzLLll+a/f8BZdqERQcEvDY5SCHYoABpjc8o4mUTv0lwAEdVG0JQm0wlSrn1qwn2vRk3OHOk+PttLsHpovRwB0BafvTmFid8Lvtq8+TsJpO2EOeevcRZtv54QyLq1kwkpvfY3OuBlzlfrtnCunaLHNu1r8D0u9ewkaBzx70zcJu3nvgZaERFWG/c6W5ud6f5AmNKrE9csmdHExkVq+ivoUVTuNeF/wvBN1gdJRdzfNgK36qVdsiMRUB27AIjGc/mHXXUZpPHJVzzMjcDv311WFqmlBoF8XSYXN8Sfu6eBnELNbKwgJxnkWWtTe3vkDCA11iwbQWV3Jy0Pcx03gTaebsuaXYEQtPsmU6fPk7nUg9E2LYQFYfkjulcYwvFtZo7rwHylEOojePU4v2dIE4eMIHzAIsIVogPNqo2k4y343Y7VJo0xfqrA5AlohrtJdrP/PU56cMfQijF1F2bdB7BoY6FrAlHWmCf+Bx/ZJ5qFHhIyfIt4bBp0wfPGkwGe4zC/YKZpixXwURZyrUvhlNVL/h2KQYg/W5w1ecuwj45x5SKtKY3Di3gNxz1ebngT318JcEDqmBrcCSCIO+xMQigFDg5f9asKXSA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(3023799007)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N01RMGZjczZLZXk0WXZTY216V2pxRDhRRVNzbEk2WllURllSb0IxZHB3RWtr?=
 =?utf-8?B?azBBbWlVaVNlb0ZOeFlrcTRraTZGUDNxV3dJRE0rVkl1akZaZnlXZUZNWmhs?=
 =?utf-8?B?YUtyNXIvSWdJcFJNWlA5M0pFZEJ4aTdsTktaTnRZRERCdDJsb2RHVTRjbDNp?=
 =?utf-8?B?YkhZSXF6MzRITjJCVWpKUXIxbU5mcGR6OVcwMStwcUt1a2FpQmI3Z0ZYUU1I?=
 =?utf-8?B?eUFRM1MzTHpNRmVqcHZvYnhlTkYyVEFYaitmTWtuM05Ya3o2THVuNkRIWGVr?=
 =?utf-8?B?RXRkYTdHK2ZyUCtQUVM4M2lmaTV3NTErU2YzaEpDMTRhSTBUQ2hOQ0FaY0w5?=
 =?utf-8?B?eG0wVkhGRkg1YmQ5RVVtcHVYQ2dGVjZ1L1llUjYwd0NKeTlKa2dvclZoOStw?=
 =?utf-8?B?YVhVS0pPUjNPU0kvcDF4Wk9UK0lacldKU1B3TXpMTEdjZUd5VExoUFBGOXdi?=
 =?utf-8?B?Z0JFb00zcXI5VjI2MnNidDNYTEJkYXE3MG13Q0RHQ3VaZ3NBcEFtak5XWWUv?=
 =?utf-8?B?TEtUbXhpdndIUUpPN25GaTlKNG1WSlF1Tk9FQVJnTFdUMTNiZXd2QlRMYjlT?=
 =?utf-8?B?ZGNPZHZSNFc1R0oyK2RyWlBOSy9Zb291NWJVU1ZWR3QreFE0Z0dPR3djRkk0?=
 =?utf-8?B?MytLWWR5SHkvSkJIaWpVZU9tZFBOYi96STV4TjhSMWZTbHJFcTJIOVFGUzhQ?=
 =?utf-8?B?QmMyMmhpWnEwZjEwclRYUWhEdVFEc1kzOGFNcEZIdVpSL3BIZGwwdTg5ODd5?=
 =?utf-8?B?U2hHRkE3NmdDWnZxN25sU2ZEQSt6Q1kzbFFvci8ycm5CNm92MzVRM0dwOVBm?=
 =?utf-8?B?VmFtMUVKbVNzM2VudlZvd20zQjZaMW1ZaUtIVnAwSU5YbERpdElobFUwTFVO?=
 =?utf-8?B?TW1mYmYrU0NwQ0U1d2RYTll1SjFRQy8yeC8rTGFkNU1GVXNDeGlSQXFTSWM2?=
 =?utf-8?B?MmFKeDVhektGNDhVOGE2di9FaXRYMnFXYisySWdvZHZ0TTR1WDJkT0hXYjRy?=
 =?utf-8?B?RDNVaUl4K1YxMjhZTzlSSlM2U0YvbkpnLzVUc0VtR3F2QkQ3TWMrS2pKa1Rh?=
 =?utf-8?B?WnZjU3o2ZzAzbzFLa3BhRHE4dTFvVjdXZ2dvTUdWQ0c3anBLZWhOaUZ4QmdV?=
 =?utf-8?B?UzhobTJGdytCNW1hakprOU1FaGc4elY0Z0JkUjVvbk0vVmg4U1pldHlFZERP?=
 =?utf-8?B?MEw4WXNaTmNkaStCRWNGTUhNQkRWcWNIOGtrVHpZMjNwS0FzMEZiRGpHU00x?=
 =?utf-8?B?QlZ5a216aGZHR1NCQm9sU1Q4OEtKajNTVWZkNWZrdlc4b2FQWWlLakk0b0Vz?=
 =?utf-8?B?cUJBWnU1M2NOcUkzMHVwSHYrbTRzNWJDZXlmRHBoUzJ6N0g2RVRPM0ZqVzJK?=
 =?utf-8?B?clhWdjNVZEZkTzhxKzNuVWdxQk45U2NONlJiRDcwdVFFVU1ZQ0VhTytVZFF6?=
 =?utf-8?B?R3dSemZoSWh2N2hxVXQ1ZHJqMm1sY09aNWV6RG1raWtmNHJwc3JQN0pjSFd4?=
 =?utf-8?B?L1dBSXZkdHhJdTUwMWlQOGJnMkNUZERHZGVFc3g3VkhhUmZiMGttRU95QklO?=
 =?utf-8?B?V3R6amwvMURxTGxFNnU3ZEE5bTNzQjZDN1BVQTRBY3dlYWc0Sy9nV3FPVVV2?=
 =?utf-8?B?bHpKSisyMVBlQ0NqU0dyZkk2bStkL1FGdTBudTJRdmIvbVlmOGsrcFVMUWdE?=
 =?utf-8?B?VTF0QklVZFVLV0UrOXlPUkZQMDVONWhyU3ZXbzAveTVOLzdaVnFXZWJWaGIv?=
 =?utf-8?B?ZlQ3Nkk5Q2FxUjZlQjQ4RTFtdWdydEVmam94bFRaVnNxMjUvVGpMYjkyR1VB?=
 =?utf-8?B?SDZ5emh6eHgvWVUrZ1BPVnJxd1ZMMVdEZEFaQXBYL25xSmc3MFhMQmEveXJj?=
 =?utf-8?B?WDlwMjgyL0M0a1ZISlR5QUN1L0xnN2dWQ1RhdDYwUXZ3R1RCZmUxcG5TZm1o?=
 =?utf-8?B?YjZHK3JPbCtadjlEcDArWHhubXBFbWQveHdNQndqUWRCK2kvVittQjRHRjVl?=
 =?utf-8?B?TzZaUElBRlBUc01sQTFweFRYZ3laTnY2WnpzTnVpR3ZweVRiTjArbDlaZGJC?=
 =?utf-8?B?eFhwSGJFYnZtUE44U0lnM2E0VVdwYkYvRGl1Z3BvWWt3Tk01OUlreEdpSjU3?=
 =?utf-8?B?OE5lNjZYUDlzb2ZvK0lLMnh2SWlkdTY2TXdMbWtTaHhNTm14QURmb0lORnFS?=
 =?utf-8?B?K3g4Q3Rtc0lJU2E0RTlNTVNZNUFSb2VyT1FxODE5aW5OUGJ2clBZdGhneTlF?=
 =?utf-8?B?RHlUMmVnRnhrdS8zM1V2WVlPMks4MDUzRUxrMDIrR0Z6a1ZQQzRtYTBDdXJP?=
 =?utf-8?B?ckxlcGRIaGluM2ZPa0ZiL1BXQXNBUE5qczRYdXBISnhTbjJoalFEOHY2c2VE?=
 =?utf-8?Q?0fflNTFqcNLcdGeU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <573EB33822EDDD42BE89A192F6B9AECE@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: aeEKsNKMwM6NISZ+e/Wh+utsRM9yQc+fG3PEW//lrLy/QLwHW/nMHGMpTM0k3BXw8KcRh3k2gF/fTHQp0JJeySzFE5SgVmSFGdcTUDS67Z2etU6yjAThGuTtZgmwVzPwCJpj3odxUudOM4xDzZVGbCftzR6K6XgnKZbM0tWPjMIvQDYoInmT+qbOlpZ524czKxiTzyvzmzCfH6+FVndTkwUnHgEQ6HX88isenjCNaD7+fC/dpflkWzvjUb9AApAVEzAKCwlAF8EZSd39BwprgsckCPToEJLwIiujgUjP86QrdkM5pEdHMXD3iD8pIJ1Gzd2zWA4YibIK68z7+jrehw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffb292e4-f1d5-4b34-879b-08df55078a6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:44:58.5121
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3xEfI4P2nhKo41J+TtHdFAZ9ojDzz8/AW9/2fJvwEY/ycD7tvbJwlhvAOSbmbxvInkCMPT8rXfZrZaUOATYHdoIE/AgoIKw36kBmKcK9WPA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB10503
X-MTK: N

T24g5YWtLCAyMDI2LTEyLTA1IGF0IDA4OjQxICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbTG93XSB0
aHVuZGVyYm9sdDogdGJfaXNfc3dpdGNoKCkgYW5kIHRiX3N3aXRjaF90eXBlIHJlbWFpbiBleHBv
c2VkDQo+IGluDQo+IMKgIHRiLmgNCj4gLS0NCj4gDQo+IGNvbW1pdCA4ZGFlZTI0ODI3ZGRiZjNk
ODg4NDgyMTYwZjg3NmI4OTI0Yjk5Yzg0DQo+IEF1dGhvcjogQ2h1bmZlbmcgWXVuIDxjaHVuZmVu
Zy55dW5AbWVkaWF0ZWsuY29tPg0KPiANCj4gdGh1bmRlcmJvbHQ6IEVuY2Fwc3VsYXRlIHJvdXRl
ciBkZXZpY2UgdHlwZSBjaGVja3MgaW4gc3dpdGNoLmMNCj4gDQo+IFRoaXMgY29tbWl0IG1vdmVz
IHRiX3RvX3N3aXRjaCgpIG91dC1vZi1saW5lIGludG8gc3dpdGNoLmMgYW5kDQo+IHJlcGxhY2Vz
DQo+IGljbF9uaGlfaXNfZGV2aWNlX2Nvbm5lY3RlZCgpIGluIHBjaS5jIHdpdGggYSBuZXcNCj4g
dGJfc3dpdGNoX2hhc19jaGlsZHJlbigpDQo+IGhlbHBlciBpbiBzd2l0Y2guYy4NCj4gDQo+ID4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGh1bmRlcmJvbHQvdGIuaCBiL2RyaXZlcnMvdGh1bmRlcmJv
bHQvdGIuaA0KPiA+IGluZGV4IDhlZDM3M2U5NGI2NTIuLjVhNWJhNjg4ZWYzMmYgMTAwNjQ0DQo+
ID4gLS0tIGEvZHJpdmVycy90aHVuZGVyYm9sdC90Yi5oDQo+ID4gKysrIGIvZHJpdmVycy90aHVu
ZGVyYm9sdC90Yi5oDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC04OTcsMTMgKzg5OSw2IEBA
IHN0YXRpYyBpbmxpbmUgYm9vbCB0Yl9pc19zd2l0Y2goY29uc3Qgc3RydWN0DQo+ID4gZGV2aWNl
ICpkZXYpDQo+ID4gwqAJcmV0dXJuIGRldi0+dHlwZSA9PSAmdGJfc3dpdGNoX3R5cGU7DQo+ID4g
wqB9DQo+ID4gwqANCj4gPiAtc3RhdGljIGlubGluZSBzdHJ1Y3QgdGJfc3dpdGNoICp0Yl90b19z
d2l0Y2goY29uc3Qgc3RydWN0IGRldmljZQ0KPiA+ICpkZXYpDQo+ID4gLXsNCj4gPiAtCWlmICh0
Yl9pc19zd2l0Y2goZGV2KSkNCj4gPiAtCQlyZXR1cm4gY29udGFpbmVyX29mKGRldiwgc3RydWN0
IHRiX3N3aXRjaCwgZGV2KTsNCj4gPiAtCXJldHVybiBOVUxMOw0KPiA+IC19DQo+IA0KPiBbU2V2
ZXJpdHk6IExvd10NCj4gU2hvdWxkIHRiX2lzX3N3aXRjaCgpIGFuZCB0Yl9zd2l0Y2hfdHlwZSBh
bHNvIGJlIGVuY2Fwc3VsYXRlZCBpbg0KPiBzd2l0Y2guYz8NCj4gDQo+IFRoZSBjb21taXQgbWVz
c2FnZSBzdGF0ZXMgdGhhdCByb3V0ZXIgdHlwZSBpbnNwZWN0aW9uIGlzIGVuY2Fwc3VsYXRlZA0K
PiBlbnRpcmVseSB3aXRoaW4gc3dpdGNoLmMsIHlldCB0Yl9pc19zd2l0Y2goKSByZW1haW5zIGlu
bGluZSBoZXJlIGFuZA0KPiB0Yl9zd2l0Y2hfdHlwZSBzdGF5cyBleHRlcm4gaW4gdGIuaCBhbmQg
bm9uLXN0YXRpYyBpbiBzd2l0Y2guYy4NCj4gDQo+IEFueSBmdXR1cmUgdGJfaXNfc3dpdGNoKCkg
Y2FsbGVyIGluIGEgc2VwYXJhdGUgbW9kdWxlIGluY2x1ZGluZyB0Yi5oDQo+IHdvdWxkIGhpdCBh
IG1vZHBvc3QgdW5kZWZpbmVkIHN5bWJvbCBlcnJvciBmb3IgdGJfc3dpdGNoX3R5cGUuDQo+IA0K
PiBDb21wYXJpbmcgZGV2LT50eXBlID09ICZ0Yl9zd2l0Y2hfdHlwZSBkaXJlY3RseSBpbiB0Yl90
b19zd2l0Y2goKSBhbmQNCj4gbW92aW5nIHRiX2lzX3N3aXRjaCgpIHRvIHN3aXRjaC5jIChvciBj
YWxsaW5nIHRiX3RvX3N3aXRjaCgpIGZyb20gaXQpDQo+IHdvdWxkIGFsbG93IG1ha2luZyB0Yl9z
d2l0Y2hfdHlwZSBzdGF0aWMgYW5kIHJlbW92aW5nIGl0IGZyb20gdGIuaC4NCkFDSw0KDQo+IA0K
DQo=
