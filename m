Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.86.201.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796966481;
	b=vw/SITcEJN4ihyE3x0nA19sd48RfhkoagQe8p/iY0iOgXjza/5YbmVUADDj4sMWyVrlc
	 uqtRR8EjP9oV8NLfaatt9ktDJaRVXJCVsHogjJgJxbI3kG22QYFK62ZjrobNRJqjm49je
	 8hEv2rPPWhFCHK+aztWt6+Z/bgxBJm831m0PzEcMNjtpeTMybnSV3T62lJuoq5O3gekmx
	 K3ouLzwML/IJwHupdjaWh4CuN1WDWQGfankIT8n1S0E4yA4XbXzgXkCcr8/uRScGjZg3f
	 QUJKTiU2F474cloGeU2eAmRJirky/Jv7vUwsff3ka5j8lr1BDzDlKx7iLQi42Un7hcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966481;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-dg-rorf:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9zoHPg98JovMxjFPtTUZj7butJ43IB5HgZlcrcCfA7I=;
	b=dVUSypoebnHyBEcQ8tjeMZatkLSHL8v4PDEVgI88xjfC0i9yIjBm/r9Gd7MeJRIsklcf
	 a7Wo/NdELDgFS15pm7oOXd6wwAngUf+N7FU6QBejeX6EjL1HUqn4OQ3DgvS1JA1G8HEMX
	 uuB136LUXopYrwdPpZ6Jks/9vTkUIxqBt5tlAdoW5j9+LnVq51K22qtMyIc79u2EJFnw6
	 pm1dSAzFmj1HO1/cjfN9AK2yq2jzCkF5JacZZM9ki0lbBT/6MArSfXCHy24Su0QvGtGGN
	 vR9bB3n5cnM9uaKCJ/TymZnuXNfyTYJx7ZigaNaAPOmCFzj5gobWdaeS9SgwWrrHhVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=kfuHRDjL;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b="BFr/Nu4F";
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.86.201.193
Received: from mx0a-0014ca01.pphosted.com (mx0b-0014ca01.pphosted.com [208.86.201.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3987F606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3987F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=kfuHRDjL;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=BFr/Nu4F
Received: from pps.filterd (m0042333.ppops.net [127.0.0.1])
	by mx0b-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uFLq355799;
	Thu, 10 Dec 2026 21:20:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=9zoHPg98JovMxjFPtTUZj7butJ43IB5HgZlcrcCfA7I=; b=kfuHRDjLWnSC
	NzYIX/T72xeVX7nk3M3x4wYO+N/uxvsAaHF2a/xqyTq/ssaq1H8KXXTFYlauZmIF
	RP4ZXWeyrxEwNx0xHp4oE2qc2WJNtgumIBOszeIZByHJsXVX6VmEe4mrSc2w1IK7
	RcMESwFSNz2XZNKv85bpLJVh8ZA+moK0lJdHqIGnZmW5bTY46thEYi3mfVXmbX4/
	B29tvufrWuPVx3m0PE0uO3NpK1a8LNmuRqAL/Iv5qLfwVnyk5G7MmJiMKaiMSA37
	VNz+6CxZA8mfGJwCeY8ontXmxw13X41MnmQ7KsRk9vpx2WYKfVO2T0wXN2EhpIAn
	lTcDRKDInw==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010021.outbound.protection.outlook.com [40.93.198.21])
	by mx0b-0014ca01.pphosted.com (PPS) with ESMTPS id 4jfdp7b80n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 21:20:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=st9Em4MXT8hhwZqFJzTJfexIYGDQnE8slgamil3kMfLcdYHz7WJVtkhQuNqao63mndfGaO/IyxZckaEkKvcjJMwTkrr3nRlNuG2ekrWBpFOfGxOIgrak6qg70XmNs1vbxO138I1Bh5Ps/OBcbqmHf3Rr9tpa+vqB440Eb4Ax+sqtb32flBIR0i3130FQz+8+psxaNORsO/z5jcivNVgPBMWaiPqULfcOovV3IvKE86UPQhOB+QazR3udOuYjvg25piotrDTWN4mxhCMM4pGuaBhr347L8/THsjdoy8b/JGi1Wsn4edKKoKmSajBg23Fr0uNjIvd6M3YJXMkPMQBwwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zoHPg98JovMxjFPtTUZj7butJ43IB5HgZlcrcCfA7I=;
 b=a2r9qMEF5vtMQuT/VWn7gaib9FWpxyj+ZzdJZWt/I1RV/6rx6iF/WrvpbDT70OJ7q+bbUsnMAQ3h2TBCMpEfX3aBhyKvvQE15jA9SYgAxCUA9P2we4Fj1n5HZjaBLAAAM6AOOksvfa9KhdDaf6JHMuWiBxa/uz7cUt6B8WhnVlc6XxCFGJzBeI3gsxtuqjkVL4N5U2FGuhxQnPw9nGtWXfB3FgAEOnffUvVmnjHEdURjDr0vL0DiLYS305BfrTRcwvryF14ZOx1oXPlUoSDdqko19ZdxsvPUboibPioJRV0fwFoeTMLNFSk3SUHq381eKlguGwNqqr9+5Dq3QucI8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zoHPg98JovMxjFPtTUZj7butJ43IB5HgZlcrcCfA7I=;
 b=BFr/Nu4FLAVCyIbitrMZmaMsfWBzQtFxz3Bh79/+pmEgqEKDY6D6xq4Sn02V10LByS/cgpeOCVWNcI0GR3fO6BHR69BSMVVhzqoC84z9qTyn93b8kRIAtTLWgNOGpQzUEsWZOM/ulZTQjJBy2/1+Ijz6prp8vFiWJGDg4afNSUSJMrpsznUbWU8ebVEZKp0qtnfUxCOYnKW0MBcRHADhcjyI7JaiD2ng4aKwiXnMuKtQsIwxxFdlekg2qVLNE/oeMCk9TVBP0RiFUlf+0kz3+jMybG/8aKWLQhq458qod0iAmQdGRMuABz0J6NS9X4UrdTv+ZLJUI1IBP0NHsWK4NQ==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by DS2PR07MB11446.namprd07.prod.outlook.com
 (2603:10b6:8:2af::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 05:20:53 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:20:52 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Yongchao Wu <yongchao.wu@autochips.com>,
        Peter Chen
	<peter.chen@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Roger Quadros <rogerq@kernel.org>, Frank Li <frank.li@nxp.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: RE: [PATCH v2] usb: cdns3: restore fast OTG timings on power-lost
 resume
Thread-Topic: [PATCH v2] usb: cdns3: restore fast OTG timings on power-lost
 resume
Thread-Index: AQHdh6DDbcrt4Ka/EkKk0Bga6mx1MLdXTuag
Date: Fri, 11 Dec 2026 05:20:52 +0000
Message-ID:
 <LV5PR07MB1135427BAFB316C8D1D92046CDD532@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261209054708.1878244-1-yongchao.wu@autochips.com>
In-Reply-To: <20261209054708.1878244-1-yongchao.wu@autochips.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|DS2PR07MB11446:EE_
x-ms-office365-filtering-correlation-id: e794089c-38da-4cae-6e91-08df574686b5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|11063799006|56012099006|22082099003|38070700021|261022075727099003|261028144727099003|10067099003|261026140227099003|261022105027099003|18002099003;
x-microsoft-antispam-message-info:
 sLHTZ9mEJJmOl7AB/qsAu7bZqm8kAt6KJQY0hQ2ghKblioc2Q+a8EJNnCHNjH2DzmvOa3X4ZcStL7XzzKne4ngLSE0sP0CgS7CHRvzaeghDaatoAwizD2M2dDQd60d0gKvGxkiMQMBaT25Vab+/+j/fDPpEwWSkYv4lSA5BEopEI+OOv4xcRgpScQ8/G7CDerhLCh5dLzYUHoGNxij4rFXA7tFP1BV2av55MpJ2buSxII5LvpJZM/G5BzUKc0hJ0Nc8iohDHx66HSVev5foXAMo3fRJtX1sJYU5fHojfnPoThaQMrm0BSiMvujsIfvdl2NolgkO1k0MC2PoV5NZx1wpyepK/qQ22o+6Nkgazhfn7Wu4pfIp2Bg5US2eBHvrBWm9LyG8Yk/BpG+EzYRMiU1zkWzZjlVgSW2cDAIuLeSZCYjEQMo5l82i+0qH9FlM8f58ZG8uam0/UDi1GoF0JMsldZtcPCWPv9h781+AaifIkDsOD2M2wU7LNRzQtvG8+d79aHd9eUOExHgnuCtCqdt8J4aF3dK58v4G4Y+lGUazLlKdHL4/TABDbsTEg8SNU/8JDjFasDcjLXBSGtGEuaBxrnfncy1tMih1T5M5iPVFe9s+qe6tWFbvcYyDxFGeVzpztkXssYsFn88A/EyW0Zjy3pvYrnBxTsL5iCAC3CbIhUK8LINqMj3wx+tFodZbSH8hVkinpn2388K988GPS8MgMByp5yJzyz39euMATx6M=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(11063799006)(56012099006)(22082099003)(38070700021)(261022075727099003)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z1F6bFBhb1o2K1pZVEFDdEc3VThqaDgwY1ZqWnErTkt0ZzdhY1V4RXlQSWI3?=
 =?utf-8?B?dEIrS3NhNnZ6UXBZUzhXL1pTWlFla1pmdU1uWGMrUk9yWldtSmh1MExWWldU?=
 =?utf-8?B?eHIzcXJqWE4xK0NmcVV0aWRMcjNqL2svNjlhbnBTQ1BKa1B2dmdSRlV1ZW9W?=
 =?utf-8?B?SzlJbytsNktLZXFteEh2NVFJRFFwbXdUUDRzcHRacVlpYm8zVXMzdXRGYjZo?=
 =?utf-8?B?WG5hc3pkby82ZnorMjMwdHhQR0YvSzM4cnN5NnFaVW5YYmFUVHJYcmJyV0li?=
 =?utf-8?B?WG1EVkd4VTdIRGk3MnEyeTdCSnVoL1R1RTkwUStINzhUVWdvVjFPZWt2YkFy?=
 =?utf-8?B?MUhzY0dOOGVoTU1zR3JweXVNQkVBdWVvWjhIejB2YTNkTW45ZnBaMWpialE3?=
 =?utf-8?B?bDhBdDZNak5VMXk1R0YydW0rcUdMaDZMVGppb0J3cU9wMnBSZ3RDbGpvMmtz?=
 =?utf-8?B?UFB4T0JDTjJrc1VES1hhQzVwc0JXOVk2U09saTRiZG4yV04rVjF6WDF5SnFr?=
 =?utf-8?B?MmRJSkJQTExudHZvemFVcXYwSzh0eG93a3ByZ3pTUE5zZGo5SmszZXl4TEk2?=
 =?utf-8?B?N0ozSkozYkthbldOWkY5ME8xclk4MDlqL2RyZmdZREtRSVNtNUx0M3FWZEJR?=
 =?utf-8?B?bWRKY1g2OG8vQnZOc01qQnk3NFh0bk5vL1l0MmRwVkdRcnQrYTQzVGlvZ0tQ?=
 =?utf-8?B?UStzU29TaEFIOS9uY1JFVkJCaitVeFJvU3hWRTNnN0Fsei9ET0l3REZJaHQv?=
 =?utf-8?B?bG1yWjgxNy9RdzNqOFYxNmg1WW45dEJRN2UvYU82V09CUnlBV08wbXlTOFpS?=
 =?utf-8?B?R3ZUR1hKOVYxZlpEVVc1RTdzOHE0dkkyWW95dEZlcWVRV2ZzMFA3UHYrcnpV?=
 =?utf-8?B?SkFMTXJrcDNabitEM1FMVUFBNXVnNC9pNGlXWFBVVlBhdG5DN0NQWFBZQTh5?=
 =?utf-8?B?SWlpRGlDdE1DdGxrM0pQUnFVOUNuNTdTQVZLTndDQ0JnMTlWWVpDL01XM1F0?=
 =?utf-8?B?dlRZMmNPblRBRFoyNHR4K2tiSUViSllCa1ovUVR4Y25BRkVoREdJL3pkVHVP?=
 =?utf-8?B?TnN4L3JMMVIrd1d2NVU5MHJNYWtwNlRDTVUvMjJlVTVVOWpGTW5BT1NqZ3lj?=
 =?utf-8?B?Qm1nQm02dmNzaDRZRUE5MU9TRGtwWnB0SThMYnE3bW1ZaWpEWjdzWHNsMnRv?=
 =?utf-8?B?cythY1hIODhROHB4bE10ZTl1aUNxNEQ3TUJQbENqdEtVRTFISzBPY0xJWSt6?=
 =?utf-8?B?aHNaczJzT0pmVGlta0NXMGMvK2VjRkV3V3BvOHdudll2TFJ5RWRxbnNnYUcx?=
 =?utf-8?B?ekMzM1BOczV1NFhVclh2Rm45ZndnOEdTQzR3UzUxMWtMUTFLZVI0aXZqZDFV?=
 =?utf-8?B?bkI5djBHVkV6Smp2Z0pldHRWQjlWZ2VvbForZzNHZXc5NS9FL1JoV2lsSWFm?=
 =?utf-8?B?Q1hMR2tGNnhrYjZiK2sxTWIwa2pYZFhYZnBHeGpuWUZocldObXZWUFhRelVi?=
 =?utf-8?B?YjVpMW8vQlBubDRZOWR3OGpiQnhha3U3TkVBaHRldjRYTklIOXFSd1ZIRzNG?=
 =?utf-8?B?SDdkQ3luSUlIQnhIZnI1eDZ3a3ZtcDVQVUdLMXpxZzF0MEl5dEYwODhTbmda?=
 =?utf-8?B?aTAzcTZnUlZSNWFjUGY1eU42MmN4dWNZQmkzU29CVWZoanhGeWdKVW1RNGFR?=
 =?utf-8?B?SkxoU3luRCtjcTc0T01ZVnNxWWtBZmNma2xpaXBwRFBHSmE4NWRZbTlZZ2ZZ?=
 =?utf-8?B?U2F3bjAvYXFUMmQ3emFKMmNKYTdJTHJGQTlaMkE0QTVRRFdGRmR2Ui80Z09l?=
 =?utf-8?B?VzRFVDdBRWs5S2QwdS9QQUNVQkF6LzZPZUZOL2xJQXllR3pGWDNJZVJoTU1J?=
 =?utf-8?B?RE5aQnYrMWpFNWZYcU42WjQrR2pKcE92RTZDN2pUaGdKSGdITkx4eXdRZ2FP?=
 =?utf-8?B?ZFUvS0xWRmVBL1RCMXRIY0VjNjJiSnQxNzRzSmJkK2l3VVJycDl5VHF5N085?=
 =?utf-8?B?bHZGbkRpOTUrQitGNTBlS0syUkU2d1pSTFRQYUdFcEtlMFZGR1hPdktUSXI5?=
 =?utf-8?B?eTY2YmpPZG5UTkd0eTc3bTJjS0hSUzUxVEhmT0lPWm84VnlaWWlsMDV0ZmpZ?=
 =?utf-8?B?VzZkQlZnVVJBajZocXFPSTZpL1hJSGxDS2p4Z1RnQmxkQkpaYlRqTjl1eTVE?=
 =?utf-8?B?N2ExTlMzNzlFZnVUYTBRUTcxUjE3OExHTXV6MzdWdTl4ZmZtZDRYYW1Kb2dw?=
 =?utf-8?B?WWd3aWpBZzhaQWRRdWs5VXFUbmdpdERkVmxndlJMcDJiRVRrZmhlTjBxekdE?=
 =?utf-8?B?VUNLYytwcW1IdSt1eXVaNHl3MmwyckYxK25aOE1hZVhqMG52M0dGZz09?=
Content-Type: text/plain; charset="utf-8"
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
	owBPhX3hSnGSvWDd2vv275mx3q9CHwl3b1dliJoalUS43Gdt20yqxapl1M3fHdD+P4rDnDSLi6IJJYVCP/A7T0EdhAL149Yv4Zcv1a8ivEY2bikrSwE0MObQXOpRPEvZjzFbsKk0oG/lSvnifiaaA+p9pTG+ZGLN2Th21hoOHC1mN9d5tncrX026cdQOkC7hoDBV/SLNg7PUCqx+GxaNIAkBok6RerUud4/Tx5YoHdIvgbxfV8pzMOwwFuBPgKbThr1sCjNDYOSvAl4zXeDZNbLKHenel9NbTDxvDa7zM+tXKAcz82Q4bXT9VfUMboGPVCpUho1aajePzWUYL6I5+Q==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e794089c-38da-4cae-6e91-08df574686b5
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:20:52.6889
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MIGhJORAq2AzpuF7zNTRvD8YWAOrfm7fsiG08v1lIbgJGnqoKXA/VVdX7Fe9dZXIOKq3tImdcp7GMHzw1hoaQu8zs1ZsAAu+qyW80fu4KPU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR07MB11446
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX/c5bG0GvSyVG
 rTSySNudK9nocv4pVbuS459m961pwOxMDQhQzwBr1yjJ1O0LY5J4FV1vZQP6Pn04vmYboL3GtO4
 qckJhaUCF/twEIZYmMtG5TFl0zJgMt9OYwVvJbUNYF1xdD+QOlm8
X-Proofpoint-ORIG-GUID: mqchGpwGO3TsPvtDcI6AwyJD1hCkxT4u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX+qWSnhah5NaB
 Ce9Jh3RZ5nJPdWsArvCpGEujP/nomhzYPJbhThGHOnG0G/Ss+xkj4W9i1YgKpjFeWZHH4moIkfG
 58LzkP3dU6EUwmMu2U4VQMYjX5QHAMZObaxzAGjRMU59vPhK2dXMH1p/9nj3C7Q6d1EicVpDYz9
 rHMans/7zC1+lfQZKPp2boooV+ID3EuVGGYVCG5H1x2y89kQGSsXYVHPDQSBe2Hs5isG/9iddjd
 0qpOPCI9xrhkILU+HptxD//JKk4Bjk82PE54iZRQlyc0r1vXnXB0p/Ge35p/esl8w6x3Sx6YMVJ
 gX54byf0YNTSqVyIi6uGZMiiKk1Nac645EioRV4alsFNBhQTn9j7z8oCX0CXJZ5b/M4rNJpvGtd
 yc4HoWymvOaj8rOSYp6y6LJaH0dLGycb+t4zKkjvBL+/LI8V7ffuFf+Uk0QVGadTN5DWcCd/q7L
 T/cFoFw1r+NbgTfi9QQ==
X-Authority-Analysis: v=2.4 cv=PKGaavqC c=1 sm=1 tr=0 ts=6b1b8839 cx=c_pps
 a=4YE3MzgntgO4dypjGrF/tw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=tuMieXAyK57eGGFK7xkD:22 a=VwQbUJbxAAAA:8
 a=qu68bWSyAAAA:8 a=Br2UW1UjAAAA:8 a=Hz55qj1LX3I8jTM0aS0A:9 a=QEXdDO2ut3YA:10
 a=rzdfeMbXz1BmwJd4iowZ:22 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-GUID: mqchGpwGO3TsPvtDcI6AwyJD1hCkxT4u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 adultscore=0 clxscore=1011 suspectscore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110021

PiANCj4gY2Ruc19kcmRfaW5pdCgpIHNldHMgT1RHX0NGR19GQVNUX1NJTVMgKE9URyBzaW11bGF0
ZSBiaXQgMCkgb24gQ0ROUzMNCj4gdjAvdjEsIHdoaWNoIHJlZHVjZXMgT1RHIHRpbWluZ3MsIGFu
ZCBjZG5zX3Bvd2VyX2lzX2xvc3QoKSB1c2VzIHRoZSBzYW1lDQo+IGJpdCBhcyBhIHBvd2VyLWxv
c3MgbWFya2VyLiBBZnRlciBwb3dlciBsb3NzIHRoZSBiaXQgaXMgbmV2ZXIgc2V0IGFnYWluLA0K
PiBzbyByb2xlIHN3aXRjaGluZyBiZWNvbWVzIHNsb3cgYW5kIGV2ZXJ5IGxhdGVyIHJlc3VtZSBp
cyB0cmVhdGVkIGFzDQo+IHBvd2VyLWxvc3QuDQo+IA0KPiBTZXQgdGhlIGJpdCBhZ2FpbiBpbiBj
ZG5zX3Jlc3VtZSgpIHdoZW4gcG93ZXIgbG9zcyBpcyBkZXRlY3RlZCwgdG8ga2VlcA0KPiB0aGUg
Y29udHJvbGxlciBpbiB0aGUgc2FtZSBzdGF0ZSBhcyBhZnRlciBjZG5zX2RyZF9pbml0KCkuIENs
ZWFyIGl0IGlmDQo+IHJlY292ZXJ5IGZhaWxzLCBzbyB0aGUgbmV4dCByZXN1bWUgc3RpbGwgZGV0
ZWN0cyB0aGUgcG93ZXIgbG9zcy4NCj4gDQo+IEZpeGVzOiAyY2YyNTgxY2QyMjkgKCJ1c2I6IGNk
bnMzOiBhZGQgcG93ZXIgbG9zdCBzdXBwb3J0IGZvciBzeXN0ZW0NCj4gcmVzdW1lIikNCj4gQ2M6
IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogWW9uZ2NoYW8gV3UgPHlv
bmdjaGFvLnd1QGF1dG9jaGlwcy5jb20+DQoNCkFja2VkLWJ5OiBQYXdlbCBMYXN6Y3phayA8cGF3
ZWxsQGNhZGVuY2UuY29tPg0KDQpMb29rcyByZWFzb25hYmxlIHRvIG1lLiBJIGhhdmVuJ3QgdGVz
dGVkIHRoaXMgb24gaGFyZHdhcmUgbXlzZWxmLCBzbw0KcGxlYXNlIG1ha2Ugc3VyZSBpdCBoYXMg
YmVlbiB0ZXN0ZWQgb24gdGhlIHRhcmdldCBwbGF0Zm9ybS4NCg0KVGhhbmtzLA0KUGF3ZWwNCg0K
