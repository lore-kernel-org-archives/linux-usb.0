Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796783280;
	b=GZZHUamF8aLYaBOEp7slF54kZbAcvAi8+Try2H+iS1oudOJ/DalKr6v/BfgpEmbgWBbH
	 bcAHaH07KNrtjAnl1DLOAtX67JTAmbhpBcgrqlW+o9noioCANBUlSQ2bTTxxUvpz2tcoI
	 7LeM3BZ6+X/NnYBJ2o49Hbt7wc9wh3xj5hH4Dm8qhdbAMc6TcUUQN9Vt8h+76N8ZT2+Kf
	 ZfsERvIcLsTe/YO9wf0Nf9GDDTWmTSd7VPsf+DsxdXIy6HBGn+z1yxu5Xm0a0T3gATT5z
	 9A09TZOWTMXqLUdh3w+EsPUSgWj9VpBR446kngRbpyJQGcAPoEp1Flwt2RBjfX2UeCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z9A2TiwEBREukyFE78M2fOLmjV489DUCGTUl2ROrQVM=;
	b=Vy868st6QGg3ux8D7/XW2eB5IzuA4qGxD/AJLLOzKidmDX17gIs5SC5vmRydN7WFhQ6K
	 ULu2WFUYedvjIaqgeSauhAq+s3DG8MYHgf/ub51TvK7gCLkziflf5PlammVfp1YJxsnMs
	 1kOh3UbbFel6KfZVfSplNvd8CDA1GJHXz8NHUoZ4TqwucDo/feptC8QFUbgIzmL5HIgGF
	 Da7UjKEk9MCX4Qgwfig7uaDxa2QNH07NsIrkXkkvZ6OEda3b+zHPeP2d2i1aDytkTCk1y
	 r1WrI+xANQ8GF2oe0RMc9GUJ9z92lFbOLfIcqjNuxH0Xp/5kUQzKMT1AY33BgF66ZRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=YAuwVXKR;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=MjFeipBt;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=v7dwpQkT;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53845606A320
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 02:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53845606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=YAuwVXKR;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=MjFeipBt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=v7dwpQkT
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B92NbVN2872965;
	Tue, 8 Dec 2026 18:27:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=Z9A2TiwEBREukyFE78M2fOLmjV489DUCGTUl2ROrQVM=; b=
	YAuwVXKRDrWvb6QaZv0bzEIZM5t7faiVLNSKPpxUuiBT9Dchr6nEdEhRcG9wE548
	KhY0zJ2nkB9TsTLeoimehLEht9/BJXDKcV7IF8bUyAYy9gl5bOk2IhSLlpyK/w3j
	o05CoYYpmmCLKE6J5h7Od+ioDvb53V2mfQ+OwFfBvUYjb4bSJuW1QxzWbAtTI+/2
	G5jolaOGlKwgLBjBG3TAK2x8Eakf2X/WR8TzUO7oQsUUZGG3wDORlNutuLZzAeR+
	wiVSr08N0dVYVbbVkyzx0rq65g8tj3+rTKp1zmJpNfCbRiNsCDbc1lY5efgjhHJx
	ULBlK1wxUQWMvS1BzkCDzw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jet9hh6pg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796783271; bh=Z9A2TiwEBREukyFE78M2fOLmjV489DUCGTUl2ROrQVM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=MjFeipBt4+gx9vxoHZ4f6WOZTDxLOnkZvPaKbyU51CVP+EvGrnXO2ERDiorI2TEgh
	 7SIz08UVDLYwRSTGluzZr/iCReGiqfvicyrGPTor4GPMiBVQAb0eIPklf1rtTygoTc
	 YzqG+9RQt2Djrs6vLmjVn4Byu43XVZcK/dUv+cj/G6Ud+VjKt2pUPQUTibRfuR6LW5
	 xZPKQTc1oeYNfEX8UKFfY5Q3F1smQ+oTMgz5o4WraQE63QQh7T1lUJkCIRMVP9YGcx
	 rDhKf1cEp8DGgnYbe4kBPgFXwDNtSW1axd5poVR598WGTqsZI89gRCIc46RXC4mwJc
	 RSETMA181+h6A==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id B04C240226;
	Wed,  9 Dec 2026 02:27:50 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay1.synopsys.com [10.202.1.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 24C3EA035F;
	Wed,  9 Dec 2026 02:27:50 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=v7dwpQkT;
	dkim-atps=neutral
Received: from CO1PR07CU001.outbound.protection.outlook.com (mail-co1pr07cu00102.outbound.protection.outlook.com [40.93.10.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id D2ECE40142;
	Wed,  9 Dec 2026 02:27:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OtaQnhxz76MeLK29fnDCbCqIyJUyUtvO1CCFS0OqFYtLr/7Dvy9SttMs7Skglh7xoDqyjCEuNK1SGChAl6RdlOO9BA0al4Ly0byNHpyjKOqhPvX0uXBJ3nHW0aXL7Mlbww9aE4cPvL7O40hwMk76/EXTOBe/4pqlnZraQT6Mb3KjyypXU6lImUFCImKxfBP2wr9hvYWlxX+aNj+rY43RlyUdF2dngkeiZ4rzLTV3M5/hlBiGZ+iTScOZP5cpcGjDs/ahFxHld0UU+p0/LMJnSPFLkikSx3HGS2pIGRqq3QrVkoCSewpKGT4pocZT6WdJ8VA3suO+6ysPTk2K5JmLsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z9A2TiwEBREukyFE78M2fOLmjV489DUCGTUl2ROrQVM=;
 b=fiGBJG+krZFISaT/nVMUmpnxUPBsiJRCEe8nyUNEBCgWCH/AyRKsdftZKwOQCAz2FxUsDK6jm9Re8X2Hw0tF9JfH03yhzJsCqWoh6upIjG/UROEPrGngaj1GcxCSLG8dzSDfzYH6F89YywuT2C693aOE2pdDmAGHTnVI0ktYcXem+R2El/xtAd+KXZuzhq3d6o7C+rxjzDSZ6M2wmBRG3OX/qgr6QFCb0Y+p0X3Jj57JwyLHD8vQS22uw2jdJlXO09riyL8mTy5O6eL2RLnOFNADDvDo6LnTJJkSCq3tVMImeJTbzMWaYo09EuHHCTV0tgQJ/2oXhWDNNiYUimmm5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z9A2TiwEBREukyFE78M2fOLmjV489DUCGTUl2ROrQVM=;
 b=v7dwpQkTqLUbK4TdyA/nfrwbdcrJ4B6yDFnEUVyL4KrcI4dBcRVf1Uz4JSYNMY21MxMj/H7HzSXeR1cWwemjc6P4Nd6FdTzv+IFm1Pg5nykehYYtJH8WnZMzt5hooC1ulGmyac5D3PVdIqXY5CeUcd0RkdCLV8I+UuEfgYaKh+w=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by MN0PR12MB6079.namprd12.prod.outlook.com (2603:10b6:208:3c9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:27:45 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 02:27:44 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] Revert "usb: dwc3: Resend full Data Packet for
 non-compliant USB3.1 devices"
Thread-Topic: [PATCH] Revert "usb: dwc3: Resend full Data Packet for
 non-compliant USB3.1 devices"
Thread-Index: AQHdhvjtXqqla8IaaEKXTF348kyUgrdT+8GA
Date: Wed, 9 Dec 2026 02:27:44 +0000
Message-ID: <axi8ixGjVvNrNAw6@vbox>
References:
 <CGME20261208094540eucas1p13631b530277964bfb9c47c8b38ed8ba5@eucas1p1.samsung.com>
 <20261208094516.1347828-1-m.szyprowski@samsung.com>
In-Reply-To: <20261208094516.1347828-1-m.szyprowski@samsung.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|MN0PR12MB6079:EE_
x-ms-office365-filtering-correlation-id: a5a33b56-4e77-4389-268d-08df559c0216
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|261009223027099003|4133799003|18002099003|22082099003|260925022911599003|260925021311599003|260925021911599003|56012099006|261102123227099003|261022075727099003|261022105027099003|261021135927099003|261022115727099003|261021130227099003|261022113327099003|261021123027099003|261026121527099003|261021133027099003|261021121427099003|261028144727099003|261026140227099003|261026135527099003|261026130827099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 nIm9XRoQrguzXuR8K3ujBKomzVKYJxFcOOAOcEvaOnPD1VPoe1Rmgd/YebtMuF+DxCDXzFMBJti19hBFMbz5ziLVRcqBj2CStnhgsEL3oG2eTIgxPjOFZDJ1vfihkhwaRHnOgUq6zqrk/qGHdrbx3TJKEJBmge0fkSd480Sm2vVBkemLiDSPGbxlMiT15Z01kumRmSYDxGLS37ch/zfRa/MyiKarAdO3OWFCLEqwkQKfVmpNNCLSORUowl89hJQT90LfiEcV6DNmxBmyBGMwjTDTIkmSnc3MrsXsJY5Lq8Z93uKuvoBgmAk/1x8E8JI+9Ci5zVn20wALSXHjfKpKbotTcSQmP96tBO9RUIXw2TH7qMwRU05CsrSj/Od4IgiCf/8eEaX14nIhLEUe6TE81lq2ZdYwj4fsx/nERf6UurptqvuW6sC0Vu7Dx6m5KgCAQaZMV9Gc4io5Oijfx/hUUzwMj3k7Pi3wSrrSBk5ajhpBGeC0whhyMj7e/fnGN6bfiKKOlYHlEILEDLgeQ852rQFVBesB/BtJqbB2UM+XR1ph9yvaDicMPQ3pczsXYld+G9mSFBPQQmzta70FF5aYAXRjPQFaxRDeNQs0Elc+QlS7IVkxS5hCYkD5cjiOZGere6yzvxUEvcHfTw/5JUE7sgjEee5UR9tYXNWucfoGbY0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(261009223027099003)(4133799003)(18002099003)(22082099003)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261021135927099003)(261022115727099003)(261021130227099003)(261022113327099003)(261021123027099003)(261026121527099003)(261021133027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026135527099003)(261026130827099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TWdBLzZMUDlEVmxyaWZHNWdPcDg3dFM5SEFaU2V6L0hyRHZXamluem1yNEha?=
 =?utf-8?B?SHNmRDhyemh4SWl5K1hlZGlaWHBRd0MzakZEaTREK0NGVmpCTDdmODVGUG83?=
 =?utf-8?B?WXdjSkh0Q25qbkdpSXlKeDU5SWJtWUIyb1hjY3h4bHpPVGxPQjluV0VGUllk?=
 =?utf-8?B?L0tGdk1ERGpkQmZCcm1hM0JpckE5UW9KT2ExNkx6WEllL0dpWXBYVm9oVDFu?=
 =?utf-8?B?VlN5dllvQ05mTjVlUEVvdUxWN2pibHQ1cHNpT2VYM3o1R3ViL0F2ZUU4VnVm?=
 =?utf-8?B?V2swM2lGZy9Ecng3dEIxR2RFbEN5V0pyZ29ZYUd5b2tNUG9RWkhHWDdhNXNL?=
 =?utf-8?B?NmNxdWgxUUwxNmV0OE5CU2p6OS9TaTgrQmVMMkpHV3FzOFMzT2JDMWRFQ25Y?=
 =?utf-8?B?SzdIQUhGNUlKVWhLUDFTS0F1b0hEWmtLMWMzRE1aUVFzaDFmSWpKcU5FcHhF?=
 =?utf-8?B?dDZuSUUwYjl3aWdYeDRtbkZRZDdGZ1preFZabWF4SFZOTkttaUFSNi85b2dB?=
 =?utf-8?B?Sk9QTXJ4dlNUdlJKbDYxRC9UTUdldldueFRjMzJoZWhUbW41VXBFSTd5Ukhr?=
 =?utf-8?B?RTBESXJHQUsycllNbC9kZFJWUisyemlJVkUrdTVFcjE0Q3dHMU9BaXNKRUoz?=
 =?utf-8?B?OXltTllDZWVuT1hob1FkcnliazlvUWhsN2VDdDhHQUtYWDhGUGlNbFkzeC9l?=
 =?utf-8?B?ZW12OGZ3bWpKTEovbGNRREZwT1BqUjR0ancvZURiRHdidVJEcXlsV1FlL1Rx?=
 =?utf-8?B?NXJsTysvL1c3dWNWdWlmZWVXejhRbkZUTzBYVHN0enNYSXIvdkdGenZqam5T?=
 =?utf-8?B?L1VrWG5WUFBvbzM5UzI4ZHB4M2xCd2x4WnVrMjBTTE51cWYwdzU2TEt0L3Rh?=
 =?utf-8?B?T1J6TW9NbGhQSmUyYmxnRjBndUd6dVJPZ2VETXBva0xsZWoyakxZWHYwRmdu?=
 =?utf-8?B?RGRUcWcreEltWmgwRTQrRnlnSmNZK1IrTndIeDUySnp1VmwrM3A0VGc3L1ox?=
 =?utf-8?B?NzYrM2kzNWhHTnByU1doWDdiQ2x4cHR2djJrYU9hY2krc3VWOXM0NTZGMHVu?=
 =?utf-8?B?a1d3SE1yckYrNURoM0swWC9DSEVPQzFuZU1sa2hOTWJ6Tlg5eEVEaVZ6NmJX?=
 =?utf-8?B?aXR4LzZWNVVuSlFCWDhPYlBVeG9FMFIrYmRmRndqcTdxaHlGWEVndEhVWWQ5?=
 =?utf-8?B?eCtockYxYkowdENCVWlNd1N6UW50dDl4My9JQjVremU3TmF2SHZjMWlaRjZV?=
 =?utf-8?B?VDRCemZSYWRTTGpQSEpNYkVpU3ZlYmZySGdIbTVUblpVZmdoalNYbUp3ZlU4?=
 =?utf-8?B?dzZFYWFvM0t1Sm54VXQvb2dmOTFrQlprZ3pmcTlkR1NIRGwwUXMrTVZZalpG?=
 =?utf-8?B?ZWJmUjJNdGE5ZWxwa2FLaHhDWi9KYzMvVDV5R1F5Uy9YTUdIZ1ZkVDk0N3Rp?=
 =?utf-8?B?bC9wRHlybExFK3gvYnRtQU9ua1U1a0FrdS82TGp1VEdKc2NDanFETjJnVXlY?=
 =?utf-8?B?WTQ0Nk94b2hldjVzMVpDd05RWG1OVlhKSW9EUGV0bk82Vkt4dDB5U3FBRU8v?=
 =?utf-8?B?RHFmS2U2OVdOOHpDUStubmdRMEh1Nkg3VkFBSVpqdFdQb0hPS2xmWjNxYzJl?=
 =?utf-8?B?d0FTU1NRUWdzVkF3djl3UXRCUHgzUm93VkRrUWFqWndTSEJBcjBEUCtHWm02?=
 =?utf-8?B?dm1NTnlqREtSWnZLbHo0UVYwaDgyUUJkZFlZM201a2dzYksxYVYzZXk3WFN5?=
 =?utf-8?B?SFMvNW5ORHI4YktEYVhrOVNDUUFoSWU4NUlzK2tzbTdSZ1lzbmxIejZ6UDlE?=
 =?utf-8?B?bko3d3M1UFFmWG5yOGwrWUZoeVp0Z215OURyaDRXdGtNU3hZU3ltbmJxUGJM?=
 =?utf-8?B?SWkvcURaUmJzRkxpOWZYSXZCeFZvZTY5RENjR0dra3U1OVJ1Ykp0RXo4SXNG?=
 =?utf-8?B?MEN1aVNsL3NmS0ZyVkcrSzB3eHgwZ2lFM1VyS0NxVENpYkxqNlNMSUpYakNG?=
 =?utf-8?B?L2NNVFBGYmVCR2pUYUJVM1NnbFR3bzU0UlNRdGU4cVpYQmdqc2YvMVAvVUp6?=
 =?utf-8?B?Umdmd3lBakZxbFh0VWtqbGFUT1U4RXhrUmkwRnpmMkRka1B4UVpWdjFBM0dX?=
 =?utf-8?B?TUxlR0hTYXd6dmRZZUdYdlQ0aHRVNXZoc0dHU1NUYjlVYUNiOEo3NW1qVzFs?=
 =?utf-8?B?ZGorak93aGJpVXMvN1ozaWNXVE9vSUl4NkNTbkNaVUtlYkFTSjQyQ3RKZWhx?=
 =?utf-8?B?cGdLaXQwNXk5VkorSW05Q0V6c1hQc1ZYVjJscDFPZmtGd3p2NTdad29rMUtU?=
 =?utf-8?B?a0UreWFzK1JkRG5aS0tOazFmUGxSL1dFMWtFUmtvaW41YWJlTlVmdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <92A87A34ADBF434FB061A3A0ECDFAAD6@namprd12.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked:
	jg9UNb762KYY4TpVEX0veQRIPU9mL98NeeMPEXB9f4oYF+pSgoEdGkS10y0/nOcAALFwQn9DrDhHhhZN4NoL/1jcFq5CfkXyD6TzM5+1eL5bNFiiIgPxf7/GAaxTf5IS4jbfp/V5yQ9PC+75nH7eOIEvOuhxhCcZU99YsBgF74wWa0U523pVeEN7OYgOvdby4r+BPaIg3QKustCSw3RD53yn6iFdlpuDk62AJN0KQQsedgAO+PGLHwMVR4VrBKHs7XjEzy2xp6NHPlsFHbUaHFtfiCDXZiMM330UAsUT61/WzpjMHQgSMjAFARUXtMRslQvCrea1/qiDCx8qZJriTA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	w+vk1pYuhvpTNR/3WKVDGlA9J6oeAHj5X38ORzoUOvT99RX7eXBRWi2opsicGb4ev+EMy4FmKVZMZWapr9IyFX4SQq06xvfh8s61WBposotdiuEC06JjFrHleD00KxSbeKCKI0RZUSr1en99zDxYwcV6YAozlQzVd4hEAQUJg0Fod5RbfUFtWr9sfaoTwxvExd8MOx9pU5K9+C3vi9DC0Gt6mfq8zRvvfC1DxRrrgoPBLQ74zlyfuMqxsQ8EXyDI2Z4OqMDXm4bmQpQtPeT193iKjRgKgFJY28g40M3V/L1Y/udrFJm2HA7IcXeiXSOLgzlTZXvXdtn3jJWhpm+3D9B5+Me+1xQiFVcxpuFJV8RxSvrrGJjmyKN+1pJCwGYgW4jmd7IdbeeBeNokJ5NavJpBLWM2P0KmE2Pv6mqMhvH6HypA/pDeqBn0rRk6uGkXkOdyLCIlYBlN7Zt9Js/i4icc0Cf7CiDS+yqIZXkOUQKMW6EKY1KdvAxNU5F0f+Vu8FEhBxhPXg9fEUmfwjHhPCMADB5/TWwdVyHyp4+aEXJNGgXoG+lZnCZtyY/Qzo4HUnm8IVkV0eS6V0swo3bmYmBUn0ATBouUtyGKfThZce6sYW1BcJX7X/kKAzsoAzpC/Y+m6CAJ5G6VSE+UshukkA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5a33b56-4e77-4389-268d-08df559c0216
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 02:27:44.8130
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /qVXiAtPQ9Mz+rZ4lZgVkmfdaEbpn31u6+V84iEbHYDW+I8alAy1XhvCbXgxzEh/SvQZJ4KBf3GLFrC5RrnC7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6079
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX/DPVrO0MH7r4
 0ZW0scle3jLhr+Y9asQX+YemM/9cBw5hSeQdfw2L63rig942cVw2fqyXR3Ub4ozGvoDl5zMikH4
 qnGs5HkEjInRiZdn44d42bRGs0d+XxDMmEkp9XPueDLP7DXzz7kyD17LB6mF0AZuaCcnb7GSKe7
 627MN6KYRYUTdUpHubkAk5Wp5FO60t++iYhnTvYLGbTGabkKiEwJ2D23gFmpcBRHeMIOAi1j1G3
 pon9q4aOhaaBmkBk5RmdtzVXmiRk8978t4smr7PH9t3QgXPe08l3mGTx6tluADyvmIiOmrryHrH
 0AIWk6NYillqOMcgpLKYt8A57mb/2F2TmJHfZwCjsrRJ7Nf5XqmvMJD0rRHonAy+J9V8f0ZMkPS
 +nmkfG0giGSq4hyCe+WvCWdXB2NMZATrPLSPgKIXpw0Mkpt0fKJEIJn7Dy3TJCZ1uQidRaR/nRq
 SSdIIw331CZcQFZ0ldQ==
X-Authority-Analysis: v=2.4 cv=ZamIpcVA c=1 sm=1 tr=0 ts=6b18bca7 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22
 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8 a=jIQo8A4GAAAA:8 a=VxD1tlJmzav_dhSkvHcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Ap9ULBi4mQ5Sj3YuQWxKj-oAsBxbI3fS
X-Proofpoint-GUID: Ap9ULBi4mQ5Sj3YuQWxKj-oAsBxbI3fS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX8TYe13BPi1ED
 NByDwDNfwgbBQS6we0yG+XLCAwt2ed2e85Ie6pvujyOD1bq37VfX+OI+7YRrh3f1UbSqaypUeP0
 /Plsn01MPvNB+25BIdU8FSuIK7FGSRI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 phishscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612090006

T24gVHVlLCBEZWMgMDgsIDIwMjYsIE1hcmVrIFN6eXByb3dza2kgd3JvdGU6DQo+IE9uIFNNODI1
MCB0aGUgRFdDMyBub2RlIGhhcyByZWcgPSA8MCAweDBhNjAwMDAwIDAgMHhjZDAwPiwgd2hpbGUg
dGhlDQo+IERXQzNfTExJTktEQkdDVFJMKDApIGlzIDB4ZDA1OCwgcGFzdCB0aGUgZW5kIG9mIHRo
YXQgbWFwcGluZywgd2hhdA0KPiBjYXVzZXMgdGhlIGZvbGxvd2luZyBhY2Nlc3MgZmF1bHQgb24g
UXVhbGNvbW0gUkI1IGJvYXJkOg0KPiANCj4gICBVbmFibGUgdG8gaGFuZGxlIGtlcm5lbCBwYWdp
bmcgcmVxdWVzdCBhdCB2aXJ0dWFsIGFkZHJlc3MgZmZmZjgwMDA4MDlkZTA1OA0KPiAgICAgRlND
ID0gMHgwNzogbGV2ZWwgMyB0cmFuc2xhdGlvbiBmYXVsdA0KPiAgIEludGVybmFsIGVycm9yOiBP
b3BzOiAwMDAwMDAwMDk2MDAwMDA3IFsjMV0gIFNNUA0KPiAgIFdvcmtxdWV1ZTogZXZlbnRzX3Vu
Ym91bmQgZGVmZXJyZWRfcHJvYmVfd29ya19mdW5jDQo+ICAgcGMgOiBkd2MzX3JlYWRsKzB4MzAv
MHgxOTgNCj4gICBsciA6IGR3YzNfY29yZV9pbml0KzB4YjkwLzB4MTE0OA0KPiAgIHgxIDogMDAw
MDAwMDAwMDAwZDA1OCAgIChvZmZzZXQgcGFzc2VkIHRvIGR3YzNfcmVhZGwpDQo+ICAgQ2FsbCB0
cmFjZToNCj4gICAgZHdjM19yZWFkbCsweDMwLzB4MTk4IChQKQ0KPiAgICBkd2MzX2NvcmVfaW5p
dCsweGI5MC8weDExNDgNCj4gICAgZHdjM19jb3JlX3Byb2JlKzB4ZDEwLzB4MTc2NA0KPiAgICBk
d2MzX3Byb2JlKzB4NzgvMHhjOA0KPiAgICBwbGF0Zm9ybV9wcm9iZSsweDVjLzB4OWMNCj4gICAg
Li4uDQo+IA0KPiBUaGlzIHJldmVydHMgY29tbWl0IDFhNmEyNWQ3ZTAxMjFkNjExYzUzNjI3NjAz
NGM4MTA3MzI0NWMyNTguDQo+IA0KPiBGaXhlczogMWE2YTI1ZDdlMDEyICgidXNiOiBkd2MzOiBS
ZXNlbmQgZnVsbCBEYXRhIFBhY2tldCBmb3Igbm9uLWNvbXBsaWFudCBVU0IzLjEgZGV2aWNlcyIp
DQo+IENsb3NlczogaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2FsbC85N2M0NDdkMy0wNTc3LTQ2N2YtYmMzOC03NDE3ZDA5MDk2MjNAc2Ftc3VuZy5j
b20vX187ISFBNEYyUjlHX3BnIWFMMUhldUxYdmNnaWJ3YTRlMzhLUXQyWC10VEdpaGJYNWdKeEdB
cE9jWldtRW15TkhQRHoxNkFaaDBubFJ3SEJ6Vzd1VDVfM29kYkVTTTRKNkJIWVd3eGhMSWJxJCAN
Cj4gU2lnbmVkLW9mZi1ieTogTWFyZWsgU3p5cHJvd3NraSA8bS5zenlwcm93c2tpQHNhbXN1bmcu
Y29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzMvY29yZS5jIHwgOCAtLS0tLS0tLQ0KPiAg
ZHJpdmVycy91c2IvZHdjMy9jb3JlLmggfCAyIC0tDQo+ICAyIGZpbGVzIGNoYW5nZWQsIDEwIGRl
bGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jIGIv
ZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCj4gaW5kZXggYzA2MWYzMWQ0YzU1Li5hYzNkOTM2YzEw
OGUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvY29yZS5jDQo+ICsrKyBiL2RyaXZl
cnMvdXNiL2R3YzMvY29yZS5jDQo+IEBAIC0xNTM3LDE0ICsxNTM3LDYgQEAgaW50IGR3YzNfY29y
ZV9pbml0KHN0cnVjdCBkd2MzICpkd2MpDQo+ICAJCX0NCj4gIAl9DQo+ICANCj4gLQlpZiAoRFdD
M19JUF9JUyhEV0MzMSkgfHwgRFdDM19JUF9JUyhEV0MzMikpIHsNCj4gLQkJZm9yIChpbnQgaSA9
IDA7IGkgPCBkd2MtPm51bV91c2IzX3BvcnRzOyBpKyspIHsNCj4gLQkJCXJlZyA9IGR3YzNfcmVh
ZGwoZHdjLCBEV0MzX0xMSU5LREJHQ1RSTChpKSk7DQo+IC0JCQlyZWcgfD0gRFdDM19MTElOS0RC
R0NUUkxfUkVUUllfRFA7DQo+IC0JCQlkd2MzX3dyaXRlbChkd2MsIERXQzNfTExJTktEQkdDVFJM
KGkpLCByZWcpOw0KPiAtCQl9DQo+IC0JfQ0KPiAtDQo+ICAJLyoNCj4gIAkgKiBTVEFSIDkwMDEz
NDY1NzI6IFRoaXMgaXNzdWUgYWZmZWN0cyBEV0NfdXNiMzEgdmVyc2lvbnMgMS44MGEgYW5kDQo+
ICAJICogcHJpb3IuIFdoZW4gYW4gYWN0aXZlIGVuZHBvaW50IG5vdCBjdXJyZW50bHkgY2FjaGVk
IGluIHRoZSBob3N0DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaCBiL2Ry
aXZlcnMvdXNiL2R3YzMvY29yZS5oDQo+IGluZGV4IDI5NGQyNzM2Y2QyOC4uNWNiZmJiNWNhZWFj
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3VzYi9kd2MzL2NvcmUuaA0KPiArKysgYi9kcml2ZXJz
L3VzYi9kd2MzL2NvcmUuaA0KPiBAQCAtMTgxLDggKzE4MSw2IEBADQo+ICAjZGVmaW5lIERXQzNf
T1NUUwkJMHhjYzEwDQo+ICANCj4gICNkZWZpbmUgRFdDM19MTFVDVEwobikJCSgweGQwMjQgKyAo
KG4pICogMHg4MCkpDQo+IC0jZGVmaW5lIERXQzNfTExJTktEQkdDVFJMKG4pCSgweGQwNTggKyAo
KG4pICogMHg4MCkpDQo+IC0jZGVmaW5lIERXQzNfTExJTktEQkdDVFJMX1JFVFJZX0RQCUJJVCgz
MSkNCj4gIA0KPiAgLyogQml0IGZpZWxkcyAqLw0KPiAgDQo+IC0tIA0KPiAyLjQzLjANCj4gDQoN
CkFja2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+DQoNClRo
YW5rcywNClRoaW5o
