Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797044561;
	b=3mQY8X5emelbslZ4STvXfKgSYzkRU6+cnCaphjEfkJNv0O02pCZ7B+d2xvxzgq1+NfvE
	 CZl/f+Lm2B5s9GYRzeaFw9/XEYOxWd6kC/85ZZ8sLEU0S26+3rbrqIoIdgAyaoE4cn2kt
	 VjGCRP10Ayr0DTpJ/6H1uo8wo3iGmUmg9CQXZxM/kagSXI3N1Ud8na0PXt9Usa7NH+31w
	 TUFCxoppB3KCdVzbKBVsrODbG3XTV7ZVejZfrXNfUHs4DKeCmcql3Xwfqyh4ec7La9NZT
	 7FzIubMpznDDkfVmU0MJ/vP/FFO5lAde7Z5SfA3AvhH6bEWdCRqLEmYeiEkyZ1X7OTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044561;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CgBd09s+hkcVukg/dOxxu3jjMItKa3bvIXQ5P8RxDKg=;
	b=K3RffH6egOFxGbuIOE2ApMijnElQoutG/8VjEfhNDarENd6D3VBujyg/ceLDE4cxWi+5
	 oI/bR8BPbiOPgRdu5SdC/sJ6BKmA731V46MrdW5HU7/zIEZcFYM+vsHw1HJcXb8hW+0k3
	 uBDhylFn6pPJT5cjCjefhbNWWk8ySuxnC00Q98xgrsaLSHj2wGikN94WAB7AwOTLyzkzn
	 alfb+NodTq3ATmEdDHukjyWndcfN3O9qtlRUObHmXI35Qi6DGhh0CBUvlGApj07PRcniR
	 G+S4s+7BViTjkD3J1bCHkh6yLK2nHdsDp5TRVqJLFMYfi61u6xxxIiKDOzz38g60OVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JNerCCRC;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=QnqaP5fW;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dZ4wpdfD;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C058606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C058606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=JNerCCRC;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=QnqaP5fW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dZ4wpdfD
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1TwRM2559256;
	Fri, 11 Dec 2026 19:02:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=CgBd09s+hkcVukg/dOxxu3jjMItKa3bvIXQ5P8RxDKg=; b=JNerCCRC7XDS
	ZtJGIrqWLESYuIWdPRLKUkP2ZFeLAiop54yTn05VqouQEcz79QFYZ7bcmJuR86Mw
	8gOTyQn9I4CSkLqa08dJJpouWVmfK8IbplKf6Lzsc+T483pTrRo0MUQKdUbbEN0E
	WUbkxbEuOurbtR9fs28gg7H2uc8Dh+qzlJRWD0If7tskozBjuquAxwmaSUk5f0/1
	Mb1EoBfftOqszAhG7VVz3BW9iDK9p0XjlRBsafvTRJm+N7ikfb46i0c91kE/oIy4
	/QjyoQeCi2ug+cj35fu3Fm8iJ0rKhbeSEZ3QNjBiGknfs/ihX/O4jRmIO0mhNuFa
	ktOOTeUBqw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jgartnj4s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797044555; bh=j2waQAxbB+bSyZTrSyu5sqDomkhBmwge8xu5Q6F6RzA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=QnqaP5fW34NrH63y4cEJhJhMdrwf5bTHz75G9c5YadBHJWkxS44CqW6gYGiBv5qDg
	 JnpP7yKP/XkBGYHodcxVLXuRXySs8YikGctbSOqBkDT/LX1WE2uj/DfCfYQIvdQpWM
	 ekw0QzaeTvXXTsUKL394sonY27553UuDjqmrX8INhwG/grNuOMl776/iLBUALPLZGK
	 qHJWqk2YHinB0MJgLt0hvR0QD/038kjxY+we4lz3+1fRWlT9weotfRB3Sa5IhmKFjP
	 B9n72QyMAz497bomgIwWDhaBjkViFHIf85kALrBVCjODepreAebzOnpG0K1eL7HECf
	 2SmTlIlF8qfLw==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 2E14D401DB;
	Sat, 12 Dec 2026 03:02:35 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 10D7CA0076;
	Sat, 12 Dec 2026 03:02:35 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=dZ4wpdfD;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00103.outbound.protection.outlook.com [40.93.4.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id C0EAE40135;
	Sat, 12 Dec 2026 03:02:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GxBO3jilRHuUsRutc4sL2+aNa3Bsl+7hriw0wAlqpXs0ZKJdB+tMo7bwBrTdBFfY3iFa+ZezHhgf6mGF/rhTmawYweHhzboSnNGEQd8mt9rn0B5j05vxrwDQFOGyFQlcNJrHx97MixhPjlPGGWdrHGyMqfKqD06r8XrnCIZmE4l1oyWZsflUsE9pkB4BX2sixDnrT5ldtlo0LXRWu/9TcKrSOoG8CnTVw6HAyEnAgZrBOb/xfqAD+rfk0ZZBS9Xv3fifhJYPlv0jQhq/E/rCbO9v0FadqtXNsRcW7+8jRs2CEpij7Bq46qUlfJM443K2J+lsGteBWCZTq4JD6KgZiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CgBd09s+hkcVukg/dOxxu3jjMItKa3bvIXQ5P8RxDKg=;
 b=QfuBYWJq+vkvdW0zZQJTUWZaiIvh+wuWHE1FQ8QqKPFGLOSB1ZwdA1VHzc3VynoyfesKBBCksGmtvHqd7OepQqg0j3D4Qt0QmA/Y7hq7R4LPwAJd+o6upqjUVZcRfuOb717kfHO6Iw0/R6ILjwWt9HPKEH65lkV/eT9dx82qns8W9BabyllDfQizqKaR2ecoAda9hwssdKd8ABTz+wpN3RsrE+QAt/5tZWsRwHuKVYzlVdLJoZ8ftq99pXHwRpOsma6JsACkIPMD+1cjUnbcyzAvi3lsEDBdOnuMrbQzLC6ivHvlV5gRr1sdpYW3OWXP1RiYIB+PFtW46lVB7gOc4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CgBd09s+hkcVukg/dOxxu3jjMItKa3bvIXQ5P8RxDKg=;
 b=dZ4wpdfD9R2N8pvEYg9/kQSQczbAUviFUyDre5x5/8E3ctPaVX7GuGi9DEbmVcZCtMqIIpJ+qeZqQW7vch4mNqpZuogEC0Q8QhujjGAIwq1ICxJyKNbLoYeo7uyFck+bjNL+p5ky5NNIOrw2UQfJ0xNHuNqACcVerlXpuqxBBpA=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SJ0PR12MB7081.namprd12.prod.outlook.com (2603:10b6:a03:4ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 12 Dec
 2026 03:02:27 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 03:02:27 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Peter Chen <peter.chen@oss.qualcomm.com>
Subject: [PATCH 1/2] usb: dwc3: Sync xhci wakeup setting in pm_prepare()
Thread-Topic: [PATCH 1/2] usb: dwc3: Sync xhci wakeup setting in pm_prepare()
Thread-Index: AQHdieU4Wpa/q4Z2WEm529WcOiZuFg==
Date: Sat, 12 Dec 2026 03:02:27 +0000
Message-ID:
 <06319dd1cd5a1b46b0421ccc4827dbbf6c941c47.1797044467.git.Thinh.Nguyen@synopsys.com>
References: <cover.1797044467.git.Thinh.Nguyen@synopsys.com>
In-Reply-To: <cover.1797044467.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SJ0PR12MB7081:EE_
x-ms-office365-filtering-correlation-id: a4c38ec4-9892-4d8b-4b69-08df57fc5a98
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261021121427099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 w1qyPq6+TYuBkTVyobZlwzGeNNIvlV4NVE/Z9pDqUVRbu0t4B0OV4vM6rie5F4FRCK/dTBVBKB9x9wfXUvCmulSXQvs0G0mZiK2NwrCJlJNA44+I//XRyjn8VJ4+dvUqySSAUQMNK7GLA2O9RdXYuUy4AKUujlPX0hVtt6ocOl2sUYeN8e4vulgqsoupGtVa90ifpGWYRjmc9hbJWeso6WHZx07g5vqwTM/A9hExwnVzFX4iW/TTDVQocHMc+jXX0vmImFR/B4TuXazp+VTqEJr4Vq/eSK9bzsdXtsyJiHUQd6Ov/znQ45lqzO8XaqcqYhWNM99R2vJ5pUELFaOxTf+yW4mG/cUGryXrX3G9mbwbJ4JxHjbke5R/zsRUHsF3QHk7CUIW9wBA6o97rlgcwIPhXiRXb4gdw7UwU0O0Bzq2oEaHfwdo/rYubi+m7KB/moswbD5bDA2ojYciU6EW+v1osQqIXjQKtVlgt9kA0hYWg+Br149vZ4/oq5bJdEndJ+99P2axUzExrKPGVEFdOZQS8a9ii+wlNMlIW66aQDSKHKDDsQ9oJNW8Qb/XANCpPZoDCrPN+UlJEC8vnPZUdzGTNd5tzI+UHcQaAk5iHVwvnxLaSObn1iXMMRZrZUE6yl1XWO6Ql0kRtY2vgDa6WQ6gylrZhZ676UYn9tcFm7Nv+yQKvu3srEertFD/6USV
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261021121427099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?gW4EG660/N7s0a+VaTU7W76Pcw36n/EekI3nSl50SeZ+mqFd7jYB2cla1n?=
 =?iso-8859-1?Q?Gk6FVhAhWSbg3lQbfsYuCEOkktQL5cqnfAGRadQUW5ROW+a0EPVK8QKwO0?=
 =?iso-8859-1?Q?497DBshFWRsXCugrNsCF2OaHUXL5T6EDcfh2bkBDN3xgSlP3fbkpWAlP5s?=
 =?iso-8859-1?Q?qKnzMEPzk1RLriB7tUAZ7ldzjUpIBjOQSx/ywq0SWOB/b1n4iDkzVO5m2u?=
 =?iso-8859-1?Q?eQMgd78VT+J4HvJXT5ddcWLh1QF4ApktS2idwcCwCPjgyAo4QNbJv1AdPm?=
 =?iso-8859-1?Q?n4vYRkKKYwEML5Hh4FDHF1i31TW7zZVbRuUk9mjvX9Bbbnc7wHQzQH6YLh?=
 =?iso-8859-1?Q?QfVvKe+RoExzbYyG8Ao+JCnBpymKReeYWevwRj54JJT2hVFdC4nyJ1PcwQ?=
 =?iso-8859-1?Q?YWZ6jLpkmAUVa/G5v42FGmUySCVzLemjMz18Jhlnz82ZseYsG9UWO9I1TC?=
 =?iso-8859-1?Q?DvyLVKu0Iq14Ic981auGSJ8gkQ14keBsCJFgF0bSyccbjt364OeNEN+SVR?=
 =?iso-8859-1?Q?1Bh/JtSI3zyctyg0VF1hVsP8g3n0M3Eldw7yCAzX1pDtKz96lGVgqwwy4P?=
 =?iso-8859-1?Q?UAP0UtDdTP/wubulU8CeE+7CUSx/pzN8FDkjXg3smdTcBhy4WxcR9flg3Y?=
 =?iso-8859-1?Q?/XsXHHO9ixX4sHgtQHaFvlkNdyvCmlmbbX8gnoP5znI3PlYpuQG9iLCddZ?=
 =?iso-8859-1?Q?SC+va/fLsoBXNq0km9tuXkEBcLrbZsfBinR2CI6Pn1kDslM4imVHKL2Vai?=
 =?iso-8859-1?Q?DmhIQ2M/7qnv3Fikj2f/bWdnqYCYVCvSagaCRVpo77HU8nL/Z7Yo8b+xe+?=
 =?iso-8859-1?Q?tWHqVWvMbWNOxJzvyn2X7X5SO1hu26JThuW0LNKnahERqp6zAQRZQF4xCY?=
 =?iso-8859-1?Q?JyWU+8/L69tMUK6zXuWqoox6i7c9dIE9W4KZASdJTzpoj1qod9qVmBIKty?=
 =?iso-8859-1?Q?hk8AS0kMSStWT9jg+4Jn3f0pmJdx4+39LN8/FayIthuOL9YqXtRvHXI4r5?=
 =?iso-8859-1?Q?OGMIwPkIbSNdFJ5lt1GjzLRhKbKXVZ8rZX+pyZ5lRzCdr8X5grNY9WThcj?=
 =?iso-8859-1?Q?fO4Nv0lAGIiBldqEuXm+fL1z5VQ65yFj20/z96pZvxBkgf8X/6XNERjzWm?=
 =?iso-8859-1?Q?lGJcLDs6arO3noWiuQhIhqf677NxM7pti/pOPFPi+FBqC/Ii8jcAabcJhW?=
 =?iso-8859-1?Q?XZsLwYd7V24VyKans+WtPfuDfuv3J7xDbzHEQh5db8cBOJnViIjutZj258?=
 =?iso-8859-1?Q?oQfqPp0KV7hC6BarYfv1jNHuSXhWdo+9x+TbJaHZiPdfJIkfyK8p9JYd15?=
 =?iso-8859-1?Q?faZVNYApKUGuCVbcRkhhzZSxWMxtXKEoHIFLKKg4e+AUlOVJfuexS+ggba?=
 =?iso-8859-1?Q?zbDc4wtPiOEVF/E7gM5RJBZWLhn8dYjQ0ofIjCuPNGgffphS6XM50CQHQg?=
 =?iso-8859-1?Q?VmMfZdOFA50lGl+hgQ2c9T82Vc2EmCwnZ96OrFPvyIjMJKpwqYrP9pXJKa?=
 =?iso-8859-1?Q?z4K2OkyTT+TSKbHcCDVI3iBh5B2jsSxC2Pk/njIj1hGdzAQZpma1DXaDep?=
 =?iso-8859-1?Q?l81LA9RSBzNkEN92ZHwFXItTx6S+3WEzxUIwDWTzsZRhofJCCyV/k0bXhU?=
 =?iso-8859-1?Q?q9r2iEGwwoJXOCq+kwS6fEEGi3YA8kXv/poSsWtQsMivN8Y45NKooV4pVw?=
 =?iso-8859-1?Q?VirlCEHawz/gtZUfGvhPXewo9S/21oLyElfV6cD+kALJ0ct3hS6qs8XVO1?=
 =?iso-8859-1?Q?rrtjYVXeHXHzbytcJR9JhEbNqqJyGljsJX4E48P+Gsh45JEzIucakLLkYt?=
 =?iso-8859-1?Q?ZbyXZWXBPQ=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
	JPljGE72aVN1kPzAaGjq6fWXocD6FBSH9IgUA0CNWVqmXd+E6tB97I/kG6WSKeI1gI35AkaQQ6fzyVVvVjm7YdZqkqlBam0Hg/GTh0PRwn6fZSTiJWBupMwSsiQrB0Mm9m/bGs6mSE/Ru/96c6SctCy+7j60RX811eO97coHFUPwxlPMMkhWYS30t4ppvCzHG6X4s1B2RIeMlPv7np9iSrftB2S2mSFkH1/QjXI3KOasdiuvcvet2jLv5wcykXDPbVl6v85y8SjSZfxbHaD9nT/xEEq1a4oKGFwojS5J4oXHL5D2dL+vXRhYkcFbbqNMJ1jNy8cPsR7MPTDJxJNmJA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	b2DnGhbYWYCvCNVvXaYgX3jd0lpBL8zoPZ+lqnaLUhmoH1kF+SMFWJCNqPJG/v/Eo9Qe4AWPHnKE1704nQ3n4VzB2rLAxRLC6VTOO/60EUsdlBadKsmQ1zdGKhDilhjfxRjf4HtBAaaKQZTjtNvq/URoq46I6rGki/BxboDFy3vy9GlzKndsFQaEcHdVKcGCtHmHACrPUtnqeo3j0SBwvioojkpRAG7ID+Xwww4zWdADleySuE9ecpOFgNlI/fYfkfUpIMJiy/XLiuVhETwZtqQiDbPLRHScBUjojaab82xLzqjwsiJgq/d9CCUEj0oqbzYdgO+fJlBe6edXzUcyA8vcrkhhZGO2QXRj6lo6Fe5f/T17bqPcS/O7PtOZLvt6W9sFTOVp3a7idw/XuoZsW500cdk6QHRWZo6/SVjFDmf2atWIcXND0aP5SMwz6dfXzM+CtVfCm3fGt6LnUzpfDfGt2jsHwwgZ4YLdiEyBbfuD8Gp5iqTf5TPEAHQNGAzDOZ6CYd8EHA8axgHcPZNGO4yAu7xoIUnEpG9AAzqA1U5FnChOAdMBso2KkvYosbqGPZwuMku0Eyf3WjLYpIr2As9RgSw0VvYNIXZ83COARua+cQS3hGlUWSjk49/PgbQfwrKOoNvMxyuNEcS/wHcqng==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c38ec4-9892-4d8b-4b69-08df57fc5a98
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 03:02:27.2999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uhEr3YX3D5o+NhxLYQ6LrqQvJdo4HlgWRxLX60RkAvdlEOjzzrlqTt9eHY2ltcdBVMRYdzaXEE0Mh94vB/Ypfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7081
X-Proofpoint-ORIG-GUID: WbE3cq8R-YhQZ4e_KlPUQ6acgt8E80AA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX41WObKlTC7Fl
 Iqx4gqa1+JJ5CMu5lplADDONgqfc4+2ohVob1PZhauy7QJqTjFOAvZCgaCgx8lsjyd1PFFTCVHt
 BJqI4sBiMqE7Vso4i/r5AJvm1SvW6cs=
X-Authority-Analysis: v=2.4 cv=HMlWhYtv c=1 sm=1 tr=0 ts=6b1cb94b cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=k2dYJ1p1N6uJlCVvBwEA:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX1ouZd3Gdh0/n
 zWsu7waiuaIwCi72pVSChPLhSHOo2OpkgP+b3kScaflBj0XRAPf7IpPkvr4X/nvkRoV3T+mVwgq
 8Id1/0bnXagWl4ZKDxO5ImqO7UHlxw6dc31p+0fLOc4uYo9sEgSgVm3rgVrj6tIk+cPp3iUvYy8
 RJX/pDTuMvFCRnXly3m9vIYi38ZZ6B5h+JP5naLsqf5XdkTV2dhyB36fLH/H8cmA1k/iOaZnMsT
 3AsApuk2VU3CtUl6QZq5ZAgvX1HSIeEMu3qZE+2w2VfDfczAF1in7F1rATRpKVcedQMh1pMV2DD
 ILAH6cKllE31mLzo6utt+8TeZr7NP1pTXmV163TDj41pGJ02CxEM5W1q0Ru8ZUoRcplOcmztOCL
 d9PP5FWaxlTepuKnPVbFcTX61slOHYPdH1Y4pDv8jgFIT60bLO39b5w/m+8ZjrvkkvNeZtquXap
 OScUcq8V/3pqUFLimMw==
X-Proofpoint-GUID: WbE3cq8R-YhQZ4e_KlPUQ6acgt8E80AA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 adultscore=0
 bulkscore=0 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612120011

The xhci wakeup setting is only set once, when the xhci device is
created. If the user later changes the sysdev's power/wakeup, xhci
keeps the old setting.

Sync it from the sysdev in pm_prepare() instead, which runs before the
xhci device suspends.

Reported-by: Peter Chen <peter.chen@oss.qualcomm.com>
Closes: https://lore.kernel.org/linux-usb/awZoaJ6Wlfuxvuit@hu-petche-lv.qua=
lcomm.com/
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
 drivers/usb/dwc3/core.c |  5 +++++
 drivers/usb/dwc3/host.c | 11 ++---------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 9fbdc6193e88..d52dd1b65ede 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2930,6 +2930,11 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
 {
 	struct device *dev =3D dwc->dev;
=20
+	/* Let xhci follow the controller's wakeup setting */
+	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
+		device_set_wakeup_enable(&dwc->xhci->dev,
+					 device_may_wakeup(dwc->sysdev));
+
 	/*
 	 * Indicate to the PM core that it may safely leave the device in
 	 * runtime suspend if runtime-suspended already in device mode.
diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index c47a8ed80785..64637a05eb13 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -220,14 +220,10 @@ int dwc3_host_init(struct dwc3 *dwc)
 		goto err;
 	}
=20
-	if (dwc->sys_wakeup) {
-		/* Restore wakeup setting if switched from device */
+	/* Restore wakeup setting if switched from device */
+	if (dwc->sys_wakeup)
 		device_wakeup_enable(dwc->sysdev);
=20
-		/* Pass on wakeup setting to the new xhci platform device */
-		device_init_wakeup(&xhci->dev, true);
-	}
-
 	return 0;
 err:
 	platform_device_put(xhci);
@@ -241,9 +237,6 @@ void dwc3_host_exit(struct dwc3 *dwc)
 	if (!dwc->xhci)
 		return;
=20
-	if (dwc->sys_wakeup)
-		device_init_wakeup(&dwc->xhci->dev, false);
-
 	dwc3_enable_susphy(dwc, true);
 	platform_device_unregister(dwc->xhci);
 	dwc->xhci =3D NULL;
--=20
2.53.0
