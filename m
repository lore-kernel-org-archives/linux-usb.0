Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797381478;
	b=rpOdOo8pBp1tvXnE9kIrMuOLnULvRk3/OXUsgjCLUeukeyP26DQcU12q5CK57uqYceNu
	 2etvU7s4Lhv74u6QT3Wnr++82lglYrtwX06bUm4bpMzWUdvAaJapG59/4IvfMbPrNi8hJ
	 6iBCJNSWUgg/SuX4H+OfMtWqmeKsnYIR7hoBm+8GohMCFEr5XKvU/FM7W9WIdfAd5+2aG
	 gBmDNNSR2IzUynCiZcns16ikpxVTo6vf6Oztl9ZyXjsDl7RkPGCN2Oc2wEEY3fTWnOMfl
	 IyFodtWKcVqYhKq+Ky69XrAoX1rd4rsuNNbz5haoCivs4KSqsxGniflf53bzyeVFVrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381478;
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
	bh=FA1JhEJ9yfWHG2F2+/i3smF86aiImakyT+CLkmvbzCc=;
	b=eJrHf3hQV+ibwakPnB0EMKz8x1xapFbkVwQzpNTY385/+8WIyCHWdjfxIfk27+saZkX0
	 tJKdHAP86DQGcuOJ6Mm2b080iNwoYGrdpa+y2aL0Uw627KOuFZVdv1skBq/hCOtsw5cLt
	 AJSEkDa3HPyLsDMqPMJQ3sTQx3x4Og/S/EIhkk/L1OgUJ8OtqwYaN6xpCS7oB3vlasWaE
	 Jtnec4uY+AYV5Ok5pDF7pdUNVvNCimvZ6h0vvw2avBzVzL18QKATu4nw8RIvqiKaYwoJv
	 2ybzoUOKozKlg1PNjF2npLKFDhWUOI9tuqWtcFRxKRHA+MbyNv7mSTwwudVUCTgxiVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ilJwVzJZ;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=UDgzQPzs;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aNK4VwfT;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2E5606A31F;
	Wed, 16 Dec 2026 00:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=ilJwVzJZ;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=UDgzQPzs;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aNK4VwfT
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFDSJ337951;
	Tue, 15 Dec 2026 16:37:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=FA1JhEJ9yfWHG2F2+/i3smF86aiImakyT+CLkmvbzCc=; b=
	ilJwVzJZj4BkKOXIxHsyvvdPIO9OZlLl7vONW5pBFWDa8GDHP7pW+LkljMKD26hQ
	kaiV1lVblgx4sTpJjESqGPqZfn6YtYTBL3MwObPfp+mRrQ8mEfLgVcS+6bpA9Kb8
	h48IV/OOWRJ2FqwHWGxOaez66B4pP2u+SofJAosC/vw3NaUAju1T/P3ObTAMYfpb
	ZiazvjKQGtI8v05um1jNtz+oBV1s14Uk9XtEEhlUunKlvUPUED2CDJWFHjNPYG3s
	DyL5em4R8QL1rP1IuWnngB5MZ4JQrerTU4o4TVHSlzotjJzSMbfh4R00RbJzVJR4
	R7nUQhsw0PRSFu59W6myYw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jkbhg1ve1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:37:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797381473; bh=FA1JhEJ9yfWHG2F2+/i3smF86aiImakyT+CLkmvbzCc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=UDgzQPzsh4ZzRV55Rgu/ijhXvAapOT77bNDfZTkm7zpOxt6UVrK2iTBiTiy+4yUd8
	 JLqsKSwWhWWLSiFTTtPr0VsBKYUhppGLyusZT6xHBP7qnA43ly9eU8zHCdyFINlgrD
	 SDuhXwwMEvxHB0/GabCNxXFVR8LIOsmq/JUuDRk4SCyUPsIji+0GaS4MEa4Q0YTkPK
	 oSkMAKISyST9oBPMGFKPSktX3+dneRhrg2YwpxFy8W/yNMj/hFqQcl1EjJ1AMsqngY
	 vuSKE8Gvk4ludiQHABKlumLofbkHhqO1UiWEPuyaQXow1pWohvt2fuR+v/CclKQjwQ
	 h8lozOMaKRXfA==
Received: from mailhost.synopsys.com (us03-mailhost1.synopsys.com [10.4.17.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 4C41E401D9;
	Wed, 16 Dec 2026 00:37:53 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 9A1DFA0070;
	Wed, 16 Dec 2026 00:37:52 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=aNK4VwfT;
	dkim-atps=neutral
Received: from DS2PR08CU001.outbound.protection.outlook.com (mail-ds2pr08cu00107.outbound.protection.outlook.com [40.93.13.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 09AA540135;
	Wed, 16 Dec 2026 00:37:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u7+LIf9Yr/1OVJfqCEUQ+IPCF6gnHgonY6Q4PBjPlU1yu1fEHengQsMJkm2egUWREvTrAC0cFNbdqbs6nWn+tXDEiMfseIxhfL1mYvWMLtmhLvRTNIxUKT4EJiHE9nRA3b1wR2M3aYwH6uRPu/ybdQ4tQ1x8GnNLmuhPm+7dp/vPZtuJRDBKTmmzVxyyvNPMMz0FRTde/yaVb/XNyhNK6y1hkuxrBBRW7yTTs92ZcPcT0ZxWdbdDshwXO9NAdUTFcIqVZt1eRkxCZpU7ZMnTlEyBO+RKTREfpSuR7HNNZ42wyMXfSjE147yJfoxFqtvRgZ8o8u2zKh1ne6e6Jp88bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FA1JhEJ9yfWHG2F2+/i3smF86aiImakyT+CLkmvbzCc=;
 b=oldglvSaJq5I8aI4x47sI/iGSPQpxKg0BClDys/cYRSAKohOGXZuOMGHMhQYZjaWY9M2fxruhr9WO1raQVMSP6mbAiJm/Q6AyQLIjfhYRmK5bjsws5+VCtw/JPQvXsqvCrCO16G3E+nV6+iaQNnU2LTux0/gMy5Buc9OhFc6trCaXguOx2CHPEehCXC4p92xhWoxihnpTHmFvsEegncaf0kPSu4M48UWQWEDDjYcCB6BRyajHdV7tuy5F2pjpOTzcjgX5mYpERdT/FBLcCfRhxtUPI2tC+NPcLlg9fy4PyS1xX56RHCmkp3MgCx+YUVVVieKVY3KpHXxqfDID31Scg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FA1JhEJ9yfWHG2F2+/i3smF86aiImakyT+CLkmvbzCc=;
 b=aNK4VwfTdlr2JCDrcH6uJYjdDN3XI+xR73vHH7hj2RI7F5hipT3Vh1ZdaHpgVVAoDbfR2cg6Jr9dxPyeAr1AjCeobSEWEuuSfoICU6DH70ndSnap+m8vw9JAve3Vpc3WKl3tbeellw8JNBdN3JsFW5aweTVec3sd+PHjvJALctg=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by CYYPR12MB8870.namprd12.prod.outlook.com (2603:10b6:930:bb::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 00:37:41 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 00:37:41 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Vadim Yuzifovich <vadim@yuzi.co>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "chenyou910331@gmail.com" <chenyou910331@gmail.com>,
        "inochiama@gmail.com" <inochiama@gmail.com>,
        "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>
Subject: Re: [PATCH v4 0/2] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
Thread-Topic: [PATCH v4 0/2] usb: dwc2: gadget: descriptor DMA fixes for BNA,
 found on Sophgo SG2002
Thread-Index: AQHdhLjoivlcioVbbEyh5fu1HKLL2Lde4dyA
Date: Wed, 16 Dec 2026 00:37:41 +0000
Message-ID: <ayHbbjUHTndr_753@vbox>
References: <20261205130225.341741-1-vadim@yuzi.co>
In-Reply-To: <20261205130225.341741-1-vadim@yuzi.co>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|CYYPR12MB8870:EE_
x-ms-office365-filtering-correlation-id: 6cdd468a-ec87-40a6-ba7d-08df5b0ccae6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261022075727099003|261026121527099003|38070700021|18002099003|22082099003|56012099006|10067099003;
x-microsoft-antispam-message-info:
 BvfzZRJpC3Pxi7estqDQZmILljigOLQA1C3mgwiFRzd61FsqD47ANvX4L1HGnLGvmS3AjQ7ZcgNhtREOol+7XZXEx3NIUYozJFRju1vmJ6ByOo/1+9iKLk/O/jkYld7Yu8m306iJ3bkK6GbpIbYaZM5x2y/6lK2WYNriDrBk5VOWeTHn746PTt5u8ULAQMyAyp6NwV26xv/YGc/fPH9tkY1PmOy/Q0g+K9ZospoVPWLF1GsdWy3rWm0zaDAqX3Md8kViJ5g/3q6dX4/tCsSkVQS3n9mqyPojK3OiEy8zqMxQJ/R2qT1lIalzSci4EVdfgs7k/pWukz2lUYHZ4ZaJE13yHYNGQxIuG5SpDPl0h02A+k390F6pbp5Su77UtsJK4/yMIxL/Srv66QsnWhx6reWwqcoA7s5jmX7ddPGi4B4iKYkwgdzik/Ur1jB6vfgY0doGxyQlP2O1G54DJHcEI57jvZDHdIJifmMQkns5grhYPUy5oJuwXnQxHJifpwn9bCh31nnb6kiKXamZDRhY5J0h2Gn4YtdMf+AcR2yHgV6NmLmZJ5eYvWuhOgcpc/R5dFfg4sLlNhWfwWzxhJBLLr4LEHLKKM3XFw4eiQrrnS5rfKBTfKtwght+kLWJrQOyh007j3ozYfg6qqxgj1puJYBNlJ79lWg31CpnCckcUW/eezyouhgjySJXzXkUo3fruqehyfz6vpJI8BGXKzrcwChV2o8MhI21DYOGn50Gtyw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022075727099003)(261026121527099003)(38070700021)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VFJ4VUFGQUpTS3BzNjZ1eDF4Q2E2U3pocHJXak1TY2RiM2d5N1MrOUZ3SjVS?=
 =?utf-8?B?b1Q5dVpNNGVVenF2cjUzeDF3WElBSTBtMEliQ25KSUVwVnNsQVczTXRxdkVn?=
 =?utf-8?B?cjlHanJBWWlFckZnZUYxZGZNWXpMRlpwcXFPeTl0VE9WNDB2N3JnbUs0a21K?=
 =?utf-8?B?bzNWeE9aUnl4UUZXQm9DUFU3VG1KZ3NwdGVQN3NwdjdLcGE2ZFdLSVFNc1F2?=
 =?utf-8?B?KzdhK1BVTEpwSEVLWkpzQ2JpMEtUQXdzSFY3SEt6MEEyNVoyMFRGbW5OblI2?=
 =?utf-8?B?bEJvWFJ6UXkwK2tmS1RoVkRzZ2VZRGVuQWxIdHlpZ3JZWEd0MkFhV3huRXJw?=
 =?utf-8?B?NmgwcStacHgyS1l4WGFheExaN3JWb1ZudUpRVkJpcERJUFFtWlp3MFc1Q3Qx?=
 =?utf-8?B?b2xxQzZJSXNiWHd4VUZsdzNUN2M5ejQ5VWxXZm00a0NFSWdWcFdkTERHNDJ1?=
 =?utf-8?B?VlpGQ1pMb01iaXdoTWFuTmZHTWFZcFlvcGt4MFliOS9kT09aQWVQSUdHb1hj?=
 =?utf-8?B?bC9kS0lVOGtqU3FkdE9lVVJRUkZZaXM0bThMOTFpaXpCTnR3YStaT1BINUcy?=
 =?utf-8?B?NWNHYzBWZjB6Rk84eEdiVVQxWnFFeVNHOU83a2VGUzlkRlJkYTk1NHJ0UkE3?=
 =?utf-8?B?dHV5VklKVWs0TjJJaVB1RTdiVTE2b1lvMzg1OG5TNHJ4ZUhQRjZmTWZrSGQ1?=
 =?utf-8?B?RnRTZ3NXWWQ3YzdWRWhuQkdlUVBwQUVNMkhlelM2c1c0SW5nQkxvdE1oM3dj?=
 =?utf-8?B?MzZrRlNVR1FHZWZDQnJYQlFmTHdrODhQbEtaUm9xNXZrWUhWYlhqQzFzOXZt?=
 =?utf-8?B?NWFzdVZOOThpNWFXbVExM1pKV2hQWDJ4c0tOY29HRGFrdzV3MkFkQ3lpREpM?=
 =?utf-8?B?aVFPZmxqMmZIOFJyNkdLWGlHRGZVM0tBUDJ6YTB4Y2JpSFNsZE8vTmRlVGhp?=
 =?utf-8?B?cnBNZUN1TkE4akZlQVRVdkVQRERLbm5WczB1R0NIbzZJN0lPRWRSUTN2ejFQ?=
 =?utf-8?B?Z0RLaTNOczFhbjhpVERLVUVUOGxXcU5udkkycUdLNFJkb28zSjJMcnNEUGlV?=
 =?utf-8?B?NTFoOTAxRXAvclk1TW9sNVhRMzFCcWRDTDBrR3RKc1VmdmhQdWdwaVVQcUUx?=
 =?utf-8?B?WXBBLy8wSnNlSnhNLzd1U2x2WC9UeXR6OUVBTkgvdUQ5dERDSWlPd2t1bnVt?=
 =?utf-8?B?RkhBT1V2RkxzYkpNSFVWcjZUTTZ2ZWhxQXRXSERoem9qTk5lcFpRSU5qYXlP?=
 =?utf-8?B?WC9UdTJpbzVyQld5ajVlWlRtdDlZSlVsSEl1YmZ1bjhVNmU0U1ZrNlZtdTZJ?=
 =?utf-8?B?dFNiem9ZRTc5aHlkbFkxSUFkUG1lbXdsZHZPL3QwaGNXVjVUMi9CcVRrRXRr?=
 =?utf-8?B?eml1Ryt6akgyR1gxdXdnc05sZXVQSmEyb0QxVFpWT1JKZXVqRkJLM2QzYnVB?=
 =?utf-8?B?NlVJZkxRZVhnY05UNlNSMmQ0R1Y2bjFGWDlBc29zNVl3eHNzK0UxYlgxWU5N?=
 =?utf-8?B?TzBScW9meVVOejZwdWRjY0RNNG9leTNIY0RjTDVKYWY5YXVRRVlHLythTC9h?=
 =?utf-8?B?di9LYVpoTmNHeDhnRHJCVXc0ZXByb0hkY212TlFHRXVic0RYNldFZ0krWTB3?=
 =?utf-8?B?VTVkbHp5TllON0VCZXgrRzFQN0FLckprQm91Z1paZjZWK3BrcU9QbjVUdEI5?=
 =?utf-8?B?ZDZUWXJucEV4dG5tbXlBeDZVRnMvOVJTQk1vV09pdnJHR2FxUFcrbERTRHFl?=
 =?utf-8?B?b3o3UlhidzZ2WVFZVWUvczFhcEcxQmdxYU9wTmpVZGVwRUNCRXd3Mm53dVUy?=
 =?utf-8?B?RGdwVlRlREgzQmlKMFR6T056QVFkM3BFNXRFNkdTWStXNUhKNUR4QlIvSGFJ?=
 =?utf-8?B?ZHJmNy9tUGtSeFJKYnYwRmpnSVNZTEhIaS9Gd0lobU5tdnRUTkFJNENUVkNj?=
 =?utf-8?B?ZnV6cXoyMklOejVyUHFaaXRDeTB6NXpucUJxV2UyQVZNSXZrV1lXRTFQb2du?=
 =?utf-8?B?Q0pFc2VPK0orVzVZMWdBZ25yTm5ja0xYYldBdHlERDhkdGZtZ29RVnhKSzN1?=
 =?utf-8?B?SThWWWJtU3UyNFBUVUlycy9waWptRVdwcHlRWHRRUFRlVHVjZDJ5Mjh3dFFx?=
 =?utf-8?B?c2tKRGF6MTQ3WUtYbmdIbnhEVE5TNkN0Q1drRTFnaXc2YitwNVM5elBkcm9H?=
 =?utf-8?B?cjNFVTVyOHIrTExYWk4yQ0tXQjVtTlorWmlLT2dmOUluWTBOUW1ybXZPTkRK?=
 =?utf-8?B?VUE0RVliN2E5MU02cDhkdkZqUkNBQmhCdlNDb3BTSDJ0WlJMMDVlamJEa1Na?=
 =?utf-8?B?d2w3S2pHMkVVNlhYMmhHUHF4dFhncGdJMlU5b0NQbldTa21OU25Ndz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9264A6523AEF9844B06EEB022C6CB63A@namprd12.prod.outlook.com>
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
	NprbUrEkGtfYwv9AOV4GRsqccxmTpHEEEtzgr40UnRPKJML9QEJhc26V1XZ0aKqyQbDvZe45Ixy/h3oJUn5/srvnDei3aBlVdZaQINQVOfbS6BPX/Z6PxRUgndK8ItUwfHxjUklLVTNdVmQx3nSDYkotZ1CTwkQ1li/W4j5OyU6wPw+dcpVzLDHsIlxpvXofawTASadLsRUhD0D0Ul2o8mGZi28jSEZ7gL8v63RkGTPFbDQcGCRiuiFOUMDDLBvteim1sKsfUVmLZ3FvbAwsLdGLpj0RFQl38RtKtBN2RykydmVmw6FfG7UCy7jkkrufgd/7/53UwAIE1bay1MX7wQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	M5BigDyq8esmAIO6U42tt6zA69VsSaTkMZVIKyfBD+MLpo8aSzbJ2H8EiBW/LrdA9Q1ucwpaCDrxtJAsrisxSdr/WhpIYuP2qAA2O/x8Guqg5nKhfx0C08uKK0RfadoUWTL8FQ4WmzmM9dIBF0Tu4Sj8MI7pVhOMmChY7icQ2t28B6opXCD10kkWl5y+nES1jsBE6JQk6FN/IZYoWxvLPmtuAlcQf/vFihNSh7Yl5h68YHYGrgZH8wg34H5WLIpfoWV6j4JfS21F81KRwI40vXHJZ5HCv+27RaM4lruLa2gkJ3VYE8NHSuYbSTxEmgJzlE2TP98EQ5vFijLYH8/jVoohHluIq29+b3oKm7ZFR2LGQD6pSdr8VGXZCOfrFEdu7Ph0bw1fhJLeWO2Xut8W1UDGlGgR2HEchRVlOjcXG5IVNbtqs3GsxlcvoL5DmLFc4zJ/C5Q/IP5k51Ia5XJZEvqVuoMnbOGbeWhjLAwIL6xiSOxIy4x/76yiX+M+Q5MnGvwxoJ6hz+f0k6yTJVxOWxX3gdZedPVqcg240L6qYkHvOy/VS0vCbkub9QfgHLWk8Oc+bgTiuBCEaE234WyKIfygKfg7it7mzso3Is+KCfOV69Tt34/lbOQijf1z+sZu+xcOKUAyLCaTSk7SEOLkFg==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cdd468a-ec87-40a6-ba7d-08df5b0ccae6
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 00:37:41.1564
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0vQ26iMgAyqfKrQdOMts/VF4gpOLUhgQOsvjB++XumwezFhGDB6qDdaQVTtBivAGDaCd+HyD9H7I6vmFMEnl6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8870
X-Authority-Analysis: v=2.4 cv=DbuCOftW c=1 sm=1 tr=0 ts=6b21dd62 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=y_hVWDoZ-OzgzDOopzsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6Y+ke3s6R7nQ
 75GexX4i2iyUb/qgaMKWQgjEbJjW5LdMjIAF2v9SbTHZFa1WsbDYYaIiQPgMooiitlajT31+074
 NbqlIWs6oq08ZBdKTxEnVSppOnRxnYfaEeYIeqw2lehx6l9xVbvfxkunbCVTJR5fouQEPZ25wjE
 yqOLsClnqpAEmLO/Qk8Aw9b7V1r22zoXiDXywd7eLY73YN+KGhZvp5es3HnrY8NKsJoWXz1lD1G
 gTDJnPQD5WZvy1yXPQjJTjD7plh2jDdKVfBDMPGxDkEjZO1PlTsomSoYTH4dfFYXIIwSAGUJoWn
 Kw71ipW5k3KDkdzkLQK3jG4ucI5GhxMjQlXoiLj0x8n2O+jsjQQL74x7w4NSRwHUBqjyqZ36akQ
 Jmdl2JWxL7hVD+j1L/+FX7pJQxN0a39BSafSQWlFIC3S7sv7oh4INt9vp5o2O5oyC/3fFBDEgSp
 /BDXVz3NjdUAY2ZS3+Q==
X-Proofpoint-ORIG-GUID: duTR0Byki1eCgaYzlBLNfJCTihME4TLR
X-Proofpoint-GUID: duTR0Byki1eCgaYzlBLNfJCTihME4TLR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXxYkdQLlJw5Tl
 iuULk/9oaSg5ZlhYIo32UOGk91X1hN0n2u8+CewF2h0jKI5eiOvexqe0ClJEsFfrEcRx2O9/F4b
 MbH1eRV6lUzW0RfG/n9Tk12fgwVfaGs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1011
 spamscore=0 adultscore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612160001

T24gU2F0LCBEZWMgMDUsIDIwMjYsIFZhZGltIFl1emlmb3ZpY2ggd3JvdGU6DQo+IFRoZXNlIGFy
ZSBwYXRjaGVzIDEgYW5kIDIgb2YgdGhlIHRocmVlIG9mZmVyZWQgaW4gWzFdLCBvbiB0b3Agb2YN
Cj4gdXNiLW5leHQuIENoZW4tWXUgYXNrZWQgZm9yIHRoZW0gYXMgYSBzZXJpZXMgYW5kIGhhcyB0
ZXN0ZWQgdjIgb24gYQ0KPiBNaWxrLVYgRHVvIDI1Nk0sIHNlZSBoaXMgcmVwbHkgaW4gWzNdLiBQ
YXRjaCAzIG9mIHYzIGlzIGxlZnQgb3V0IG9mIHY0LA0KPiBzZWUgYmVsb3cuDQo+IA0KDQpUaGlz
IGNvdmVyIGxldHRlciBhbmQgdGhlIGNoYW5nZWxvZ3MgYXJlIHdheSB0b28gbG9uZyB0byByZXZp
ZXcuIFBsZWFzZQ0KdHJpbSB0aGVtIGRvd24gdG8gdGhlIHByb2JsZW0sIHRoZSBmaXgsIGFuZCB3
aHksIGFuZCBzcGxpdCBwYXRjaCAxIGFzDQp5b3Ugbm90ZWQuDQoNClBsZWFzZSBnbyB0aHJvdWdo
IFNhc2hpa28ncyByZXZpZXdzIGFuZCBhZGRyZXNzIHRoZW0uDQoNClRoYW5rcywNClRoaW5o
