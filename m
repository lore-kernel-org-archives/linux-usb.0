Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797378632;
	b=PuRfrUlCA+LokmZoYp4Ht0TpceuA3OHwd8Muifyi3tEL3ZaOT7bOqr0/8venuCKDDAYQ
	 +5/73EAlauG5RuGY2+DAZn3atqgDZ7EQ1M4ySRGm+WCd+VeGNkG2rJACRyPN0Niv8nIfm
	 7+70vQc4BfqaNzj31OoRd+hOOlMDf+RAZFiEjundKRxL6CPgBlgmIyeHWDKXf6iDMideI
	 BrCdW0kV59UX1cahteK470ijkbp0eaOLhgDrzL0gakubWKl+qlmCPd9Uy7K8hR4GVDzNy
	 zKpSCrs4IVZ4vOs478NsA4HRo1svMUFYjxKHfpQIm4ON6ZlgJJospJEFIouMuR4pSZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378632;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uX+8E6PxEnsLxl2BtB/RwpWtOar4OSxANOu2N0JvZrA=;
	b=T5Eqw9kpbBlKGfnqSC3TNxwEgW2oPUxiOOymg6PhyyRaAVs0frW656zJ9wjjird+8Dcm
	 LJu1kIR4bUDKuiy5D3z/G2oidt3lztL9ZWTUN47Ocd/10HKrMkuAN7wwhAlxY1GsIWp4t
	 ee8Q/S1UVLOyATjK9audF/k3/af5WHRJbCOAS3DX5/09ysZmfmsYvGTQzhX0yd1LWYhBm
	 vYnyKedL4VE1Xyz0v+Nl326CUeUfdFEqMAsTLxhaf9KFOq4vUqFBkKHCTo8n3Ce/FKk3L
	 KCeip/xDzeIQu2lLseeh0eHC7QFzxPUWmNk/LdeS/5I6bKo/cLvZ4ULD0Y9T9Ao1T3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=sEWk0kAb;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=YdXF1Hpq;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Wc1LaqNK;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0797606A31D;
	Tue, 15 Dec 2026 23:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0797606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=sEWk0kAb;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=YdXF1Hpq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Wc1LaqNK
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFHYr338005;
	Tue, 15 Dec 2026 15:50:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=uX+8E6PxEnsLxl2BtB/RwpWtOar4OSxANOu2N0JvZrA=; b=
	sEWk0kAbD/2QyQlm3RyZDgQ4OYsMPDr6n+x73Gg4chdLPIPQA9lQPDgTLjSJSE9A
	AOkx7oRl8jVzGfUk+onJodzPtQ8u6UAVEaUspsxzvCJxwVNC5y1IBFTXHrbguSqa
	rMJIv6lBAZlzwsmFB8QGv5wGIrSpNy5GJd9Of8KZBxUyYMHEqL7zgDJZl8gAAR2a
	tIQtS+M+oQPOFYuQdoqv5MSZIDitHy/LO5l3yx18o1u6EkoKSzC2/7FtKgbQsBYV
	wvRUOHMxdJ3k+6md4vIEI19bWVOVjxyeILblaTkMGgj6FbtMu+CNg5N9uzrlt2ll
	iGNFQMguZGF8cqY2KwUzww==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jkbhg1hay-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 15:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797378621; bh=uX+8E6PxEnsLxl2BtB/RwpWtOar4OSxANOu2N0JvZrA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=YdXF1Hpq2eoZqaYnSmV+RiXhPL3DT+k1cU6cf3czQka4YiJy3+5LzLWEDbJP1PwtT
	 +71j38iNwksMor0yffR6AWeRyTgRGgsXWyVMsaSvG5/4ksD08ZS/zdphKw4AOQMBXL
	 XoBLiHGouGYhR11lKRcQBQxSsb4GWGczEsGKQ338/n+t0zdqH8UXgpn66KWfxo2hxd
	 51KTSCp2ON+e97+ikWhLG5iOGwxQ6dKGuQOFjFEXrU4CKUitwRtJaPQ9IV+paBJriu
	 vK8JVdjK8FuTWUa4JfUKIA580q0q/wNcpC4SbZyzxO/xznSR/3FyFAhP0JKz3wU91S
	 JOnAUW2MG1STw==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 5600240114;
	Tue, 15 Dec 2026 23:50:21 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay3.synopsys.com [10.4.161.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id D2AC0A0073;
	Tue, 15 Dec 2026 23:50:20 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Wc1LaqNK;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00101.outbound.protection.outlook.com [40.93.4.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 90EA840135;
	Tue, 15 Dec 2026 23:50:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YCMBL3r5cCF8DHpiusQ4OixdaPQLQiqo7t0IrenFTlKZzkF+AWViK2pe8S8sIlqer2HZDvK3S2rJBYEn+AZcqfLVf1z732xtwL3KsLaLJcBgKpla7bAhHkkJXwgDYl1WBa+6+OzNPJTFO4mRAv8zhHIw0qLzChyAhPdnEqHECIXIIrO+jiuBoyS95uPNv15jd7CXrNLJoyPVxtyZm1IytHf42gKQVLRfM8ysBhhsaqNWOom5XKeKtsPrZ9WWbyuZGT2dae7h+okC1JuW6DnL8SaqtEOfchJa9UjTHBIdhKSV256LlW8px+xmicg981lUB78c3W1wJ3Ia2XaK3RUYXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uX+8E6PxEnsLxl2BtB/RwpWtOar4OSxANOu2N0JvZrA=;
 b=EcPAmoaGijXx/qtJ/kU8hAd6mV6ClfYt7OtxV8+m6OmM7rkMY4soYNmkaXhfCO26V+zWN4lUMzoPxRx0FJ60t6kUm9ji5CB1crsR2ueKgG46cGxwXiv00495KeyXLnP8DiV2+ZNu9hKbWQ13fZWWc3xLw3boEhUpUi2b5bI9HVuobG+m0rH+mW+5TrA3rAXSN7pesfRX2gQXNw+CRk2uVmYt9SFakXCftJJj7sDC0doUwveY/dsQFdGFa304/paRLaD9XNMIi0II9V9f715p+ENxUm/J/foEllHgEXq90xSrQht+xyMCwoyYcSUpTWIkgpSkRoD/0Jdp+d24TS2jmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uX+8E6PxEnsLxl2BtB/RwpWtOar4OSxANOu2N0JvZrA=;
 b=Wc1LaqNKtnYOMbOG25JE46Rznf2AEHjxNg1u1MMHl2t7uSVQ1nfIlQRFWmnhE0URfbal1lFGDJTT8AAdlcs+8yH004IvF4ZsMOK6uw1R4rQew2DWwePM9fsl8IMGsx1a2+D5iGW6h3aevgWA4VA6h2wFn6mhB8sF49cKpuLCmZ0=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by BY5PR12MB4227.namprd12.prod.outlook.com (2603:10b6:a03:206::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 23:50:16 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 23:50:15 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Pengpeng Hou <hppiscas@163.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: qcom: use IS_REACHABLE(CONFIG_USB) for hub
 speed lookup
Thread-Topic: [PATCH] usb: dwc3: qcom: use IS_REACHABLE(CONFIG_USB) for hub
 speed lookup
Thread-Index: AQHdg5aSixBTEPelwk+0UKOmu0kIZbde1uCA
Date: Tue, 15 Dec 2026 23:50:14 +0000
Message-ID: <ayHRbLZPnYTGSPCt@vbox>
References: <179635104069.74470.7311513117268429199@163.com>
In-Reply-To: <179635104069.74470.7311513117268429199@163.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|BY5PR12MB4227:EE_
x-ms-office365-filtering-correlation-id: 787f0d61-5d2d-4537-ceb7-08df5b062a66
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|38070700021|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 WGbphKo65Sc4EFrUukCQ1/Gr9+T+vewtWwKsW9C9qXIdjaKT9509lJkimSeAbTsDpbLlQbDQ3NAdaTH7ptGQIBP2/TV6cR8+/lcI7jU707+sxevBjDNookkc7fLXiY1WGfyAOTJs9Zguxd4EuqsvSe/EZ8KFBpPS94nauUNaJMii/1a/gzMGufLzv3x3LOahDHjGQVQx0lnKw9s8vAx9hdC05GTsl2zsaDnVcMZvUwftVal6PiPvMuNObC5wOSipGUVVRnn854YMkyzY7rm8N11s4znFhiHxgLLeeOz78XdTkSJfF9DcEnWSpF3Uc85XYePnEcX72MXyMHcORMJAe29USn7NhsrZGvH8qDBd+fsX2bgVCNuDnNH8SGXTf3VmO7zq2uYvjXiErB3o7XXhUF/ImOrlv6psZ9WYJe+hELcjdh0cyhRl+L74mmKEKH16Tzzvxn/b+xaozVYWpcXzbpOopudDnx0vRpwDpCQQ4VWaDnfdFGVLYaUEh7wciJ36bQ/XtXoyIT4/vidWfDkrO2duV9JxjZsSdbofohnTVtHl98Rb9KfNCvbtc30AZMAkFTXsNYwd25lVWoRl6penlLTZpFBhOhYHNzfdB7PXVAKDossz/A5zNltsM8hKgR/sP0HRW6fMCMCc67H/FAB4rX8A+yULI05Kkyrs6Y6cTk9Ka01hniZl4nk6NPEpaLzfD8vvnjV3Isu9bDQzEe/kO1cf4IUKqcM4Vnzz0ZJa8Iw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YXQ4THVHNXZlSmh1MnM3dVR4Q3dzdVJGbHBwUlJ6Zk0rL2V4aXFIb2hkakRI?=
 =?utf-8?B?b0lPaGZZUzNyRkVhMWEzSHNhenYrNU43bXN3MklBaWg3V3lDblg3WWF5dDYy?=
 =?utf-8?B?WkthQllPYzRNQ1VHOUxCV3BYSTFKWkJoZ0U4VGJEYWpuQ2tETk56bmNRZWxD?=
 =?utf-8?B?REwyWXlnalNnb0hlV05EWjhpNFF0RldVNVVqd1lYWEE2SllMR0taejJyaThM?=
 =?utf-8?B?aFpwMitHQUdxbkZJem4zV2hFc21Ha0pyYXpQOTNuR2cycWlYUXBFUG4vZFMz?=
 =?utf-8?B?VlZvWUg3aVExaU1EK1FmUVQwWXVJY2h0ZVRDLzhmb1hEdGJSZm5TUkZuV09I?=
 =?utf-8?B?RkxSMmxPZWpHcGx6eUV5RDNhcnN4VW0wZmQyRnROS0R4N1hLUko2dElEY1I2?=
 =?utf-8?B?Ym4vNzUzMlkwd0U5Q0xpMDVOQnFwQXA3ajdWaHo2cUZqR1AzRnR2Vlg0a1Bs?=
 =?utf-8?B?NThJdUI4K0pXSHR5TzVEODR5U3NHNmIwYzBlM05HQXVpbno3RVA1NGh6Zy92?=
 =?utf-8?B?L3ZuaVp5Q2dheXVLK1NXYTYrMHVUdXdFalFHT3VFUExQZ3dxSlVaUFVtZG45?=
 =?utf-8?B?WGdYQWNGbzNhcVp3emhiaXcrYldWUkJ1UUpORlVUWHltNDlYNW5xTm4vVHUr?=
 =?utf-8?B?Sis3NzlwNWhjUUUrbDhZZTVORHE0L0pUVHRaaS80MW8zTTJ0M0EvOGdXZlI1?=
 =?utf-8?B?Yjd4VHVOcnhiMTZ2YXZkeDVEN0JBR1NkcVF5akxqOUo4azJxWkpNaUVKdGFu?=
 =?utf-8?B?SkVIcktiWmhOaExQOGFiR0tLRTE0NmpWZGtDMXdlcS9qS285M3hacUh4MHRQ?=
 =?utf-8?B?Wks1dDZaa3MvOHVpbUx6SG4wNVRrZzY5Z2g5NEN2Wmw4THF2MjFEc1daKzFa?=
 =?utf-8?B?UFdpakZLNTZLRmxMeHlMYnp0YjZkYmxRYnR6YjIyWC9sa2xIRjNCQnlPSnVF?=
 =?utf-8?B?a1FITmZNMGFSUCtocldQczNVSXFnTFVnWWM3K0l6Z3c4MVhOcU5xSU9mNjYy?=
 =?utf-8?B?bzluaUYvYm1HM0tWTUdPZDBMTEZuWkVmSy9CZWx1UXE1OWdldWVRTWoveDQ2?=
 =?utf-8?B?VVMxa1hsYWF0VEQwNmRTYXJyRCtrTmVrK2VrYVlnbWE3UTEvK25kdWZHZk1N?=
 =?utf-8?B?cXFsb1BuREJ1SHBhbGNaM1hMT1I5Vnhsb1BSSzkzL1BuUFFwWlpiaG5RM0M4?=
 =?utf-8?B?aThxeHNmUWVNMjZrckRHbTYzMGJuNFh2WFFoRkg3ZGh3Zkk2eE15RzExck5L?=
 =?utf-8?B?NTlWRDAvVXAyY2Y1NE9OeUVWQjJqV0lEcjQ0amRocmJwMGxCRFN4ckxWM1Bv?=
 =?utf-8?B?aHhlUUZMakw1d01PSmdCVUs4Zkp2VnA4Nlhod1BsRk5NNTl6K1h3b1lWb3VJ?=
 =?utf-8?B?RDVXd2NMckxYQ1FMYkwybnhIUGJVdFR6QmZacUdJSUk4OU5RdkQvYzdRaEpa?=
 =?utf-8?B?UTl0NDR2RklYZWFudlI4K1BCRjFwY2FIQ3hIdmg3c0M3V1lWWFF3emNoQ2tn?=
 =?utf-8?B?bTI1K29DY1ZrUXVBZlhueDdiTjhDTEIzSDc1M0ZzQTNZR0ZJbk9obDlGL3h2?=
 =?utf-8?B?VVNXbGVXdUNTd214clUySHpxU3RLMEZ2UmM4a2hJeERraklGcnZ6cDA4V1NI?=
 =?utf-8?B?L290MjlXRHF2cGlEUk9WWjBvbU1WZ0h2WnB5YUVMc2crS245T3pPZ1Q1Q0JV?=
 =?utf-8?B?MFBRU0tCYmVhejJyZ1FsVVh5eDVjTWhNeW1RbGVuSzk0ckhSMHRSQXUrNHF3?=
 =?utf-8?B?bnV5d2w1ZU9DRXNkZWVoS1huSHJXRGhibGVxTms5c05yV0Fub2lTRjk2ckdk?=
 =?utf-8?B?VHhxdk9NZUhtc0hmK1ZDWFhFbmZSRDNDSmtVRHp4QXJ3b3VZcXZTNU9RclJY?=
 =?utf-8?B?STV6UHJhaDFRZ2o2Sm1xRHduYjBJM3JvQXQ1Z3VSUHVaelhCdVNNenRFRlIx?=
 =?utf-8?B?KzI2dWM4TGFSMHpvWW1sTEp6Q3BSM1hmN2QvNUtPNWdaTVZOeDhWcXJGTVpw?=
 =?utf-8?B?MDFnTEJGUWZaTlFmTitZQis3TDJ0bXhxSkJTeXVyOWZ1RE9WUExpTzNpOVBj?=
 =?utf-8?B?Tm96cWFPYUFQY1R6dVhLSkFXdWc2cURpekJZcW4vOW9RaEpBZHV0N3FkL2tD?=
 =?utf-8?B?a1U5dDRZek8xVXpPeFZRN0hITVJDSExGRzRmVGRYV3Vjb2IxZ0h1N1F3QUx2?=
 =?utf-8?B?ZzFjTFVuSDdtRUpzbDJnZEg5S0RCWXpHVitmWE5nV3hkbWVuNU9ydHRtcWtC?=
 =?utf-8?B?WG5oVi9FQnE0bG9BUURPbW8zZlFwVGIxOThyelY1OTZibkl5aTB1SnBnWDlG?=
 =?utf-8?B?UDBFRE8xb01mcWx3YmFpS1YraU1MbTNFZGhlTWNIVVdVelh3N1p4dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AFD131AF3A58504A88FDD47BCE4971DD@namprd12.prod.outlook.com>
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
	DsunBb2udoper8xsMZHfN6YP2QfIod/ydncg5nTU2eO19uQl0s8Pi3CT5KGrNxKnbO6MGowLzSNDAgh7293YhyKGPhqaxnWgLtdPcAe2lEXb11BR64TGnuVcbJ9hnCA11SCmJMqsuOb6HxDPjNiFFMftKFBZpbHDwJ6UVm3z0KesADjKLOu49U14nqAzBfznJbsBEiuekuELJYQMJvLEYPeUp1Og4zV4thVc+c+ZcRmrPbjSgmFKEpv6LYlq8L0RMlcFdC+NEv1Y3GbLTMQXFMwFjFq1xTretwkSjuMGRKP2yMYUsnp+LWvvHWhdFSi2cunhmhDjJ5HPG+o82YU1zg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1tFhU1JTehSy0PqjN8C0HtfQQfXZREewgI3IBThGjGH5gRZTURrPzODB4A7Uxs3Jrz0ge83fF0k+rcpzfM3PTGh7S27wPhLf4RUDxDxowBhXvhrQvlBzGUFACipL0sxhbQg42inha2RvPDgNunJ5RjACx/ax2MrfgPyL8sbWr/IN5wGZgDAfoYlC3oS25aRII7/DKuxjNxZCx+8F49fXL4UrXaD5ljT2B3WMsaL5eEncimvdFu+CbHNvv9Vuu/ntZpunzd8hgrr3AWX7tGNdICzEqcgFIgpcLs7ekxkqi9OJ8YhIXoDAm2Bq/UglOERnf0qNfPrxbUlBeNGEoO1ACPJrYzHbTIt+CZ8nyZXZpizK9zSZQyQ4b9X0ard8Jmh4SLPmRLkedZQ8J8QWbqvKMnPaNXk1q2fwpj+iFSwsrRNwdcuN7J7eCBuxaC54NW5q6Wo+EIDSLjsUgzl1g+zjfw+/yIvxDaq6/PPMjG/1owuTwEqYoveqA6L1yxknwGl6JFFBsgw2D4q1IJwEqDYkwATWCA4RMk06meTKFNXFeQprR/A4bU4CY5AnY74m1wuOiwNbqNGADO7oTuY/HmtFabnfJRrtopA9v94xrrBxptyvXQKBkLN/E56/nmyah05VkUBnFVkdOKPkXdncKb8rxA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 787f0d61-5d2d-4537-ceb7-08df5b062a66
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 23:50:14.8561
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pDalDorm7qXsflpoabtE3PbejdyeHRyjNnfDZmJYkoEzqRu83NH1qbVIptrOdcgmoIeNfV1t95WDhyHNU3jX5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4227
X-Authority-Analysis: v=2.4 cv=DbuCOftW c=1 sm=1 tr=0 ts=6b21d23d cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=Byx-y9mGAAAA:8 a=pL75yLpZJKV8hMKh1toA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5NSBTYWx0ZWRfX4kX5+Qksk8XR
 zb7NZ2PxvgQqoZ1iHd4SCA8V0848WtzZJIGCBAaXYAVDiTSxpaIf4OB/KY94/UiUL+5LnZvZOk0
 iqEpPQSmsyJ8k0KLwCw7cyv/GkWnuwaqwp/SfwMyzea34mWksO+1bJSSqzi3G3dNfpsAuShzF67
 bcE6K+sYENAzqXMFGb+n84d6+rKrRGSgJMmxwa4mgMOkRVrVejY2RYuAcScTh+wRwrYHxqwpZJN
 yjE8LWCqXDF1Rms/jRjA2X+AKPdq0udzC68UoT1dWxB4xSoyJZhqmbdoNQ9y8ZFp2nTx7kcnn3V
 WpwHC1st1ckzYCh/ON69UmT3cGersWhORo7TFDWFp6ug1wdMs2OdThIGXRhaYDauREsv+q33Xf8
 7qXowOmeM0WKH8Kc2QzzjZgpUcX3bIhuLWqSz+cm/VU9dpzcRYT4O8TBcekUkzojKXGvqcA8+/0
 E2/pFe98nTeCZYiJGpA==
X-Proofpoint-ORIG-GUID: pBWiLIPoXct8WnNUod8RNCHsvRxgLqNq
X-Proofpoint-GUID: pBWiLIPoXct8WnNUod8RNCHsvRxgLqNq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5NSBTYWx0ZWRfXzpD2yDM+3WG3
 TewNAOz+IRWUnz8tkzU6NE0qwk+lOSqekwgvlojUQAUsFuj8QQATWXLyLTA2sUN8mDzvTh6ZYRy
 bFN7WP16F+GY94n9NU5/bZzCEvcVWR4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 spamscore=0 adultscore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150095

T24gRnJpLCBEZWMgMDQsIDIwMjYsIFBlbmdwZW5nIEhvdSB3cm90ZToNCj4gVGhlIFF1YWxjb21t
IERXQzMgc3VzcGVuZCBwYXRoIG5lZWRzIHRoZSBhdHRhY2hlZCBVU0IyIGRldmljZSBzcGVlZCB3
aGVuDQo+IHNlbGVjdGluZyB3YWtlIHNpZ25hbHMuIFRoZSBub3JtYWwgYW5kIGxlZ2FjeSBkcml2
ZXJzIGJvdGggYnlwYXNzIHRoZQ0KPiBob3N0LXNpZGUgcXVlcnkgaWYgVVNCIGhvc3Qgc3VwcG9y
dCBpcyBtb2R1bGFyLg0KPiANCj4gVXNlIElTX1JFQUNIQUJMRSBzbyBtb2R1bGFyIGhvc3QgY29u
c3VtZXJzIGNhbiBtYWtlIHRoZSBxdWVyeSB3aXRob3V0DQo+IGludHJvZHVjaW5nIGEgYnVpbHQt
aW4gcmVmZXJlbmNlIHRvIGEgbW9kdWxlLg0KPiANCj4gVGhlIGlzc3VlIHdhcyBmb3VuZCBieSBv
dXIgc3RhdGljLWFuYWx5c2lzIHRvb2wgYW5kIG1hbnVhbGx5IHJldmlld2VkLg0KPiANCj4gRml4
ZXM6IGMwNjc5NWYxMTRhNiAoInVzYjogZHdjMzogcWNvbTogZml4IGdhZGdldC1vbmx5IGJ1aWxk
cyIpDQo+IEZpeGVzOiBiOTU4YjAzYzgyZDIgKCJ1c2I6IGR3YzM6IHFjb206IFNuYXBzaG90IGRy
aXZlciBmb3IgYmFja3dhcmRzIGNvbXBhdGliaWx0eSIpDQo+IFNpZ25lZC1vZmYtYnk6IFBlbmdw
ZW5nIEhvdSA8aHBwaXNjYXNAMTYzLmNvbT4NCj4gLS0tDQo+IFRoZSBvcmlnaW5hbCBwYXRjaCB3
YXMgcHJlcGFyZWQgd2l0aCBHZW1pbmkuIENvZGV4IGFzc2lzdGVkIHdpdGggdGhpcw0KPiByZXZp
ZXcgYW5kIHJldmlzaW9uIChBc3Npc3RlZC1ieTogZ3B0IDUpLg0KPiBCdWlsdCBib3RoIGR3YzMt
cWNvbS5vIGFuZCBkd2MzLXFjb20tbGVnYWN5Lm8gb24geDg2LTY0IHdpdGggR0NDIGFuZA0KPiBX
PTEsIFVTQj1tIGFuZCBVU0JfRFdDM19RQ09NPW0uIFdpdGggdGhlIHNhbWUgY29uZmlndXJhdGlv
biBuZWl0aGVyDQo+IG9iamVjdCByZWZlcmVuY2VkIHVzYl9odWJfZmluZF9jaGlsZCBiZWZvcmUg
dGhlIGNoYW5nZTsgYm90aCByZWZlcmVuY2VkDQo+IGl0IGFmdGVyd2FyZHMuIE5vIFVTQiBzdXNw
ZW5kIG9yIGhhcmR3YXJlIHRlc3Qgd2FzIHJ1bi4NCj4gDQo+ICBkcml2ZXJzL3VzYi9kd2MzL2R3
YzMtcWNvbS1sZWdhY3kuYyB8IDIgKy0NCj4gIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1xY29tLmMg
ICAgICAgIHwgMiArLQ0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVs
ZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20t
bGVnYWN5LmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS1sZWdhY3kuYw0KPiBpbmRleCAx
ODlmNTQ0N2FhNzg2Y2UxZTllZTg5ZGQ2ZWZhMjE1ZjNlOTU2YTVjLi40N2EwZjcxN2ZkNTNlNDll
Y2I5NjY5NDliOTEzYjdjMmZiYWVhNTliIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3VzYi9kd2Mz
L2R3YzMtcWNvbS1sZWdhY3kuYw0KPiArKysgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS1s
ZWdhY3kuYw0KPiBAQCAtMzI4LDcgKzMyOCw3IEBAIHN0YXRpYyBlbnVtIHVzYl9kZXZpY2Vfc3Bl
ZWQgZHdjM19xY29tX3JlYWRfdXNiMl9zcGVlZChzdHJ1Y3QgZHdjM19xY29tICpxY29tLCBpDQo+
ICAJICovDQo+ICAJaGNkID0gcGxhdGZvcm1fZ2V0X2RydmRhdGEoZHdjLT54aGNpKTsNCj4gIA0K
PiAtI2lmZGVmIENPTkZJR19VU0INCj4gKyNpZiBJU19SRUFDSEFCTEUoQ09ORklHX1VTQikNCj4g
IAl1ZGV2ID0gdXNiX2h1Yl9maW5kX2NoaWxkKGhjZC0+c2VsZi5yb290X2h1YiwgcG9ydF9pbmRl
eCArIDEpOw0KPiAgI2Vsc2UNCj4gIAl1ZGV2ID0gTlVMTDsNCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvdXNiL2R3YzMvZHdjMy1xY29tLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtcWNvbS5jDQo+
IGluZGV4IGEyNjA4NDE2ZTA0ZWNiOGQzNDIxNDIxMDgyZGRiZjdjYWU1ODJkZTUuLjY1MDFjMDAw
OTBjODg2YjMzMzU5OWMwZmVlNGRjOTE5YzE2ZjJiNjggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMv
dXNiL2R3YzMvZHdjMy1xY29tLmMNCj4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9kd2MzLXFjb20u
Yw0KPiBAQCAtMjQwLDcgKzI0MCw3IEBAIHN0YXRpYyBlbnVtIHVzYl9kZXZpY2Vfc3BlZWQgZHdj
M19xY29tX3JlYWRfdXNiMl9zcGVlZChzdHJ1Y3QgZHdjM19xY29tICpxY29tLCBpDQo+ICAJICov
DQo+ICAJaGNkID0gcGxhdGZvcm1fZ2V0X2RydmRhdGEoZHdjLT54aGNpKTsNCj4gIA0KPiAtI2lm
ZGVmIENPTkZJR19VU0INCj4gKyNpZiBJU19SRUFDSEFCTEUoQ09ORklHX1VTQikNCj4gIAl1ZGV2
ID0gdXNiX2h1Yl9maW5kX2NoaWxkKGhjZC0+c2VsZi5yb290X2h1YiwgcG9ydF9pbmRleCArIDEp
Ow0KPiAgI2Vsc2UNCj4gIAl1ZGV2ID0gTlVMTDsNCj4gDQo+IGJhc2UtY29tbWl0OiBkMDZjZTZm
MWViNWVlZmZkNGViY2ZkZTM0NWRjMzRhOTgxMzFkMTA2DQo+IA0KDQpQbGVhc2UgcmViYXNlIG9u
IEdyZWcncyB1c2ItdGVzdGluZyBicmFuY2ggYW5kIGFkZHJlc3MgU2FzaGlrbydzDQpyZXZpZXcu
DQoNClRoYW5rcywNClRoaW5o
