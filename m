Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797920938;
	b=LchqxVgGBm1KZiFRwud9q7L4eR0vwnJ7mVIIStfNA5qgl2hQWHFpUCu/ltoe7XUi2a8V
	 UISBUt7t4r6nPKAdGzJyHr6U9twrqQ8M33sgP5JQwpXxB+Cs3dnVfnRcfV2JPnKOM/EqN
	 x8XHLEF1lomHHl4WTD54wt4WN8ChlrBevBrwFuM/0BfXMo7RF8ysmyRtaKFZnEXk5M0C9
	 3Uhw50c5lE+io7Oj2IDRa4y4bBRe17IcuMZBYyuJ5x2j3CZhfcTivV2C//aFTLRE/+6fz
	 ZeAK6CeQwbvAAAKfef3FMTjgfwoOeTgN8Pk9IdhAuuUMF4vII2peUSdtRe9AsIS/Cow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920938;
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
	bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
	b=4BXrSkPj1Bsu6hSmTlJ1Io3TK4JdAMJKfVabt+/9Y7UuKtLb2EJc6zc7XwnEf1IZ41OF
	 d0YA75W1CBdb3ZqU3yo7LrS/lbfi+VAITx7KbkRuKA85L63pY5ki1onfsPThLSOCG5rbP
	 Phh80NPbKVrv+ReMCdhlcJXcDLj8HTfQktOXN1bmH5FJ1rJY/Vwsn24aHwHsdG14TDLem
	 czyuSfxVaCrBI+rxCNojkXIP/PRnT75hAhtfGqzVE9Q8XCjrs7qAE+XOfVfzTSIE7Eght
	 1cValUa/Q7cr6uDvV05ukBbTgX/vlY8HRf4rQ5z92xlzBuj9iw8w4H57n1/WDf6Wh4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PCuo9TzP;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=tbLvvZpM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2A9606A31A;
	Tue, 22 Dec 2026 06:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PCuo9TzP;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=tbLvvZpM
X-UUID: f6341d0afdd011f1a7aecdb2598be72c-20261222
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
	b=PCuo9TzPduIdT8jBpbS0aHXOjr04SI3tuuwOmeJX+2L0MWgCemQ1RJsGOxsK+5CJ94SyLm+SEG9TLFMPSK0rdHb5DDqSmDzhz4J438HMlnFI12TD7rhQ0ASYhkyH7AYBY0n8533+b4zagNpcJIl8sgmaidPNkbFDSXCj5+pruOs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2695230c-bdaf-47b5-bfbe-c4bb39c4e242,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ec87b028-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f6341d0afdd011f1a7aecdb2598be72c-20261222
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 554908088; Tue, 22 Dec 2026 14:28:55 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 14:28:53 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 14:28:53 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BdkdaqtCHQCetLC3YfphKNG810nXuNbfIIUr9TIh2onMtQ70XB4UFAPrk870IuO1KKeREga7oYCNDDfxjYQSXNXFTCqGYAnFY+VAC9a6HPKzqOEQV3JOHKwbfvpRJ+JEjvUvoOtHuLFl3Br+V7fvM2PYLKUc+5s3bediwlj3qlq2kkYvkA1BSouj16tlOc3/U+M/ycLUpKcXdiqQ1UgAJdS7M+a7mYratbJFrXdRGOLTvcdexYHtEBCo2lOpBCKnfU61N0Yh6AnfMMpgBpjCldXt1F5KpF5QQN5Y7tIQWl4OumnlzSjC8JGDuJ7ptK59E2UrEKsFtrxmByBOuW2FFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
 b=XvtYM4xPuhE/wqearW/ZV1x/u/uoc1Cn40B+aAT9DtK9iGOI8Q07zYkLlWSXbhXEYmllgtNejq/2hLMS2HoHFXCg97wc/N+SX/ycROlBQMjR+84H/VmBVk3/5syi4jcq/Hd46OyPx87JgxcvOPfo7otChXpEqA8TXq37JnE8ykbvCL7PzRDcbKRwkr2d5IPmvjx6B5AM2WFdzbrGy27ecCuZEsBgpmr8uJavWplvkMkG/Wsc127jZ4V/rWlwx2RuRKZEIGCY5FHj83/h9061GsiZpbIZeRym16jlVyJD357apL7tVr/YbJhnrlh7r1vSW+EVNbywuqb7IJeaSOkI0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tKyp0LMpsUTZR5OjAxaB39x+vW0+ULTTOcK/Sn+j/uc=;
 b=tbLvvZpMBKU52MPyu+ufIRoc3B4SOyIu4ekWcWeqVbQml0E74FD9jpL3Ehjb6MiFiIfD5fNrYCMXSq7E5/P11hzsc2yI8UgRRbuKTu4+atHpOsMKcWanGUWH8Qp77Yj9dKXf2hRQ3eKU5mlDj50esMwq0EqSzAFHFFSFfsmfKDY=
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com (2603:1096:604:471::11)
 by TY0PR03MB6882.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:28:50 +0000
Received: from OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02]) by OSNPR03MB9677.apcprd03.prod.outlook.com
 ([fe80::5af1:6974:a8f7:dc02%4]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 06:28:50 +0000
From: =?utf-8?B?Q2h1bmZlbmcgWXVuICjkupHmmKXls7Ap?= <Chunfeng.Yun@mediatek.com>
To: "westeri@kernel.org" <westeri@kernel.org>
CC: "konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, "YehezkelShB@gmail.com"
	<YehezkelShB@gmail.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v5 00/11] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Topic: [PATCH v5 00/11] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Thread-Index: AQHdjrcFrV4Cp2PlrU+EAEMrhAZFkrdonfqA
Date: Tue, 22 Dec 2026 06:28:50 +0000
Message-ID: <6f5d2da33b7e0b7e76bf42298e44c21318aafe59.camel@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
In-Reply-To: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: OSNPR03MB9677:EE_|TY0PR03MB6882:EE_
x-ms-publictraffictype: Email
client-request-id: 6ac04088-51d0-4a3c-bc87-8314edfb766c
request-id: 8f987478-0755-4d96-07dc-08df5ff4d7d5
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|10067099003|6133799003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|261102123227099003|11063799006|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: B+030pieXvdAkpdmm1NQgOoDAFNl0DdLHO+UEZnnG9bL+leec6xUmRXkkHG6rd2wuTpLEM8ptZLrppt1A3b7o3/7DNtGbooTA2VaPK+2P2njzghH/lgimIE9mG4+z8J1u5iQFLh9/swTnQyYOkv0SZeWCrI6xCYc8VcqhvNRqWP/aA5YCr8sE/JsiU5WIqjDBxr7ApMeTiMqPhTV3unP+bCF4YB+HQKp2ZMLOX84LJbiL0RkMwvzW3LYq1tphZGi0HtDPYg0gWjYzL8+eBuQd6ZHRVk19KDqi50YGcFEmJ/nnItD8e6GWM5THI2BXwzqVH4gG6Oa5zLRsCQKBK2EYEbAz8+wm4nzWgmlhjdlhwONFqwa7+eO/3uIuTzqdJm2OEMK8uPuNaWfNG9r0OUfAm2g8FcJmvN4Ga8ovX/Wfq14jL2LdQ8mbnNV2NRjGGe6q75L6VsHh08K1T1CiU2FIyPBZC2ebfga5BYfDeGTrntEGC6yGXwlcVcdsvS3a82kMkbJPw4VBqEC4bE8yo2aAryi6oEWuSqnlFmKFBka1DTXBNNbftpxTMXMFMMWKaifwATyZ8GpaQPg/QLtzkY/Mwv4DP0cDI96xF70dp3oAGjsoYn0sjpmt/wHW5pFFG7WmNAr3o3h2U6J0SPM3lM8S7kQHcAKmHftnFSvXzRDoyU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(10067099003)(6133799003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anZkR1cwS3R3ZjJYclZFNDAyQzNaOUxlQjVNN2Q0WFlWd2k1TWtmYU04dFRH?=
 =?utf-8?B?V2hTaXdzbUJ6Nkx3MGY0aDB1Q3JqYWFmWDFXbUpXSXg0WHNtbVV0dUxJSlph?=
 =?utf-8?B?L01tQmltZ1hNZGErOE4vdkVya1ZnM1grWVhGUEE0d0RKSjRsMHhZZHdjTldm?=
 =?utf-8?B?M3piS3EzZXI3OHZPcjk0cmI4eXBPWVB6M2FtNjE0N2hHN2FGb1IvaXFmVlpH?=
 =?utf-8?B?WWFlVkEvNkVWbXhrN2xwNkxta1h2Z3VrOTZOditLbW9YNjZGcjBlRTV4YjRR?=
 =?utf-8?B?aWk3SVlhRllRd1hCQkNvSnRCT0t3RlViVDBXeDl3NXJ3cm8wUDVzMEt1VXNT?=
 =?utf-8?B?aHpYQUxsSWR3QitBM1dTRUtpaXkvZzJtbG1Qa2VQeDNYQjJKZXVpTlQvamdI?=
 =?utf-8?B?aUZtK3k0Q0Jkc2F4QXNrdnVzRTRtdExadEVEU3VqUjR1R095NHdwTE5kWjgv?=
 =?utf-8?B?VUJqOUJVajJ3VlA5WmxBMU83T2k3ZjZ2N0RmK3IrdkVnVjYwckxYVG1QOWNC?=
 =?utf-8?B?VWZuQXkxOERWTFdnaXNBTm9PZlIvMzl1d2JUUXkxVTAxK1M2MjVlLzZLRjJu?=
 =?utf-8?B?K1JLSkkxK3hDU05ESFZNL0k2WXRWMHorV2ZCSFloZGRWdzFlUG85WFJyV2NF?=
 =?utf-8?B?eHNGZWY1U1h4M25uUE5Qb1E4L0VNQ1R2aEVKUXBnQlZUejlMMklMZGpMaUJ3?=
 =?utf-8?B?NHp3M2NiYkdCVGtDMlUrRXl1VytDN1luTVIvOEtENXFTTjI5TlgyaysyRy92?=
 =?utf-8?B?eDRmaWtCb0hVSmFXVFUrYUdOUUNtUWxkRmowd3ppRWJiNU1rcmRhVlhweVU4?=
 =?utf-8?B?RUJ3K2RLRXArK0hCSFBVMHd3V1crZzM2V1FtblRKWndqd1laMEFEZlV2b3JL?=
 =?utf-8?B?c1FFU0dVSW5BWlIybE9BUnB2czdUSkFhcDgxQVhzaExaODJrOTYzclU1aHpo?=
 =?utf-8?B?Rnh0MGNiK3d1cWtwWk5HVU5LaTlES2I4VldRLzMyckl5b0tTV2thL0lhdU96?=
 =?utf-8?B?YWcvZFA4OGJOQUJEZ21xaVJ4LzBpcG14WTJyL3BudEVYZGk5TEd0NWJGUUtG?=
 =?utf-8?B?UVRWVlZKVG44NStFTmtXTEZMVDIvVm1PNnUvSnpFeTl1Zjl0OEtPN3B1Q0NZ?=
 =?utf-8?B?dHpUYXZNTkVmZjRCb2UyUHV4ekhGQTExSEdvM0xieFIyb3g1YkxvbU1GYWs2?=
 =?utf-8?B?a05WR0FHZHUrMGROMG96R1NjNzdISlFxbXpBRmNwZkhISm5JZ2owa0dNeXg0?=
 =?utf-8?B?a1dNS2FObGtlejdiVUxJdzYwdkRXNWtFdDBOTXNySEtFcHpPcHkxVSs3Nmha?=
 =?utf-8?B?L2szUGw4b08raFBZamlXNkdFVnQ5VTkzNTJ0dmpnUzZ0NFBlZVZidkEvSWpF?=
 =?utf-8?B?QzhJRzcxZm9pNGFnR1JrblFTT2Y1NDJidko3NmVyUVpyUXMveXhFZGhaRXZ3?=
 =?utf-8?B?Z0Z1UlZLT2NZbHpjOExpZU9nV0VETFlZYUp3NGNZQ0ZEZkUrUEROZVBMQ3M1?=
 =?utf-8?B?RXU1aDJXN2UyWk9nM01hZmxCeFZPWngvM3g2bng2SmYrK0Z2VjlheFBzSlN2?=
 =?utf-8?B?eHQyM0h1bUsrRXhrL09EWGE2VlNkNWRKbjNIZC83bHBDSVlBVVR5N01rWmFV?=
 =?utf-8?B?V3g2Q0xsRU9Idnp2aXlFdnNBK3JaalViTmFKOTFQeWJ2czJZMjBpb3UwaS9B?=
 =?utf-8?B?VVZFcGk1dVVTSXR2dmJKcjFVRXAzZjRGYWRndUJyZmlKc2NvUHNzOXZRU3Mz?=
 =?utf-8?B?KytmSkR3VVVNdklWd0wvcWNGeVpFR2dRU1FGUC9hTlRNdW5hYTlxb3EzWExn?=
 =?utf-8?B?bnZJQnl5YmRUZ3RGdmE4Y0x4SFdMdmM4Ym5lMDNpTXZRN2lsZjNoWng1NzZG?=
 =?utf-8?B?RDNGV0dSdjFwTitkSlY5OFVyUWIzRlk4ZWFUbmJydm9KOXZMdXRuTmlLL0VI?=
 =?utf-8?B?YXJQTkV1RXlxRkhlK3I5bjgyUkNOaStSa3Z2TjJpdDZSUk0yTEg4REM4RTZ0?=
 =?utf-8?B?NElSWTVKUWxRbC9CSmxKRlpUblZsclBYd1RTSzY1WFlkRjBaVTBpTDVvcGJF?=
 =?utf-8?B?S0MzRXc0Y2lPU2M0enl2Y3BYY0FDZElWTkRCVXJIbTNxRFU1UHZrbXVWZ0ZY?=
 =?utf-8?B?Slhoc251ZG1ZMzJSL2dkNWRWamFUVHdOc1ZwQ3Aya3c2S0ZFamxUQ0FVZjBu?=
 =?utf-8?B?ZEg1NTMyc3RLK1ZIYVU4TktJb0xsd1R1N3ZMWlhMdmxPQnNZcGZVZnhVNUs4?=
 =?utf-8?B?QlZtS2ZFUEpHUjFHRXJUeTVERkxMTGdRY1FLVHpvUzI1TXdEaFFObThwWmtU?=
 =?utf-8?B?MThYY3NDOWpzM3lsbFp6RENFd2hMWm1yVk1MZ0Iva2R6RGZlNFNuZUpIY3Zs?=
 =?utf-8?Q?6HijkmCLLPCljXLM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E0D50AE97A62F243A4802890FEB5D0FE@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: d3xjzsLppsXgFhyb7JfLgg4xtUYwlf4E3gGyKzFbciNRH+ZtyDqt8ydnCiX1CbIazn6tT5d4pVnI/S8VMGH8PLxwZARjuxARx6jAdDhI8fSjXfxQGrOskM33UIwA24WAKDRJLQ4deV5wIIeFwGChFOy0+hGu6geuK83sZkWTlVNIE+Kyrd8G8u51ARWOIbf28fs+0vQ11c93lmXAR29/p3iQ7+Xzfal8+wHsjfkyihMK0V8kmAK5mIPtX/ru+Yv0y5ew3Sp9dj5eNbv4+ZB1NNQKeHgu5NOaAf5Mxyo6rvvwbMoEvll2jEwubhXzfyeiO5sgtROYMNMBge4qqaZbJg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSNPR03MB9677.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f987478-0755-4d96-07dc-08df5ff4d7d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:28:50.7238
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bMr0YbTbtynFvMcE3K08nVF5dzWJk4pA9lE8cL1yBDw+2RrutLFNlLCYd9NxDUSWdf9DbPAMMIHfeDJ0N7DFN3eSLzxvvbfTfc72Yh+5Eys=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB6882
X-MTK: N

aGksDQpPbiDkupQsIDIwMjYtMTItMTggYXQgMTQ6MTMgKzA4MDAsIENodW5mZW5nIFl1biB3cm90
ZToNCj4gSGlzdG9yaWNhbGx5LCB0aGUgVVNCNCAvIFRodW5kZXJib2x0IHN1YnN5c3RlbSBoYXMg
aGFkIGEgaGFyZA0KPiBkZXBlbmRlbmN5DQo+IG9uIFBDSSwgYnVuZGxpbmcgdGhlIGNvcmUgZnJh
bWV3b3JrLCB0aGUgUENJZS1hdHRhY2hlZCBOYXRpdmUgSG9zdA0KPiBJbnRlcmZhY2UgKE5ISSkg
ZHJpdmVyIChwY2kuYyksIGFuZCB0aGUgSW50ZWwgQ29ubmVjdGlvbiBNYW5hZ2VyDQo+IChpY20u
YykNCj4gaW50byBhIHNpbmdsZSBtb2R1bGUgKHRodW5kZXJib2x0LmtvKS4NCj4gLi4uDQo+IA0K
PiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQvS2NvbmZpZ8KgwqDCoCB8wqAgMjIgKysrLQ0KPiDCoGRy
aXZlcnMvdGh1bmRlcmJvbHQvTWFrZWZpbGXCoMKgIHzCoCAxMCArLQ0KPiDCoGRyaXZlcnMvdGh1
bmRlcmJvbHQvY3RsLmPCoMKgwqDCoMKgIHzCoMKgIDcgKy0NCj4gwqBkcml2ZXJzL3RodW5kZXJi
b2x0L2RvbWFpbi5jwqDCoCB8wqAgMTYgKystDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9pY20u
Y8KgwqDCoMKgwqAgfCAxMTMgKysrKysrKysrKysrKysrKystLS0tDQo+IMKgZHJpdmVycy90aHVu
ZGVyYm9sdC9uaGkuY8KgwqDCoMKgwqAgfCAxNzcgKysrKysrKysrKysrKystLS0tLS0tLS0tLS0t
LS0tLQ0KPiAtLQ0KPiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQvbmhpLmjCoMKgwqDCoMKgIHzCoCAz
NiArKy0tLS0tDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9wY2kuY8KgwqDCoMKgwqAgfCAxMjgg
KysrKysrKystLS0tLS0tLS0tLS0tLS0tDQo+IMKgZHJpdmVycy90aHVuZGVyYm9sdC9wbGF0Zm9y
bS5jIHwgMTU0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gwqBkcml2ZXJzL3RodW5k
ZXJib2x0L3N3aXRjaC5jwqDCoCB8wqAgNTUgKysrKysrKysrLQ0KPiDCoGRyaXZlcnMvdGh1bmRl
cmJvbHQvdGIuaMKgwqDCoMKgwqDCoCB8wqAgMTkgKy0tLQ0KPiDCoGRyaXZlcnMvdGh1bmRlcmJv
bHQvdHVubmVsLmPCoMKgIHzCoMKgIDIgKw0KPiDCoGRyaXZlcnMvdGh1bmRlcmJvbHQveGRvbWFp
bi5jwqAgfMKgwqAgNiArKw0KPiDCoGluY2x1ZGUvbGludXgvdGh1bmRlcmJvbHQuaMKgwqDCoCB8
wqDCoCA4ICstDQo+IMKgMTQgZmlsZXMgY2hhbmdlZCwgNDg3IGluc2VydGlvbnMoKyksIDI2NiBk
ZWxldGlvbnMoLSkNCj4gwqBjcmVhdGUgbW9kZSAxMDA2NDQgZHJpdmVycy90aHVuZGVyYm9sdC9w
bGF0Zm9ybS5jDQo+IA0KSXQgbG9va3MgbGlrZSBzYXNoaWtvLWJvdCB3YXNuJ3QgdHJpZ2dlcmVk
IGJlY2F1c2UgdGhlIHNlcmllcyBmYWlsZWQgdG8NCmFwcGx5LiBJIHdpbGwgaW5jbHVkZSAtLWJh
c2UgaW4gdGhlIG5leHQgdmVyc2lvbi4NCg0KVGhhbmtzDQo=
