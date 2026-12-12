Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797044561;
	b=AmUO3lDdqYsLLyHVNyJc899bChuRLkvgWF0UMPgpGsZSk2qHCcL/uO1/kjgU5KZrFrxy
	 W0ydv8tAc3jHfJcvMtDOlMWmluwy1GH57f4nZq6nDVL60NG0kL5wwvjE/Np00Rd4Jv14g
	 7oOpkzeFK1MisCjYa3y5Cxhh8i5PkRRQRxmVlhL6t4ZaybUJV7B2kisIrIgaWFraJkZLy
	 fWKmQyua98OLo2F64NxcUYO2e4vnnxt/6QvAJJBW1DiEl8DCO/EkVjVhI9ydFJjkq2G58
	 GVBTb4OS3KlND7J+0RKk5iOfb8gXaTVDcRQ+7sF9mzTTK1f+N6jwdahgc5ADZU0qLIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ziWuJ/lrZKs5R8gdIkDCPCTQC8n0MufAuh5Cgsaz8Ps=;
	b=5i4K2nSeEG2UgwMHRaUlrpKkscuXoZf5LIon5mJOPsIDDt6yKb8FspmPVDZQ78O5HqCA
	 85mhuchIU8CnxwKYyAfbD8a/a3DIVxUSqj0MJR9uren+Svkh5KvwzsFwOFnBYQTdcP9iw
	 FLn0V+0uLCiaJsaqR7tcsIVMoNtraamxCRoJTr3iGuyth0f/dFqcYxLZInsJQqmapVnLM
	 Ip1k/gllVWxgLO22LSpNHegJIMrfZW8sWrQPzFoTotOEri3oeUzCqqhqBYHW54uZux85R
	 E89SkfBWcdAoc4JWjesupl3u1fo5+ncSrMVuNlr8ibXAQCIdW/nGMd7btxVNrR9Ok7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=fkE5kIVM;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JiCNuRsz;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=tyrCg9ie;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1E1606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1E1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=fkE5kIVM;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JiCNuRsz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=tyrCg9ie
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1UDhW2099880;
	Fri, 11 Dec 2026 19:02:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfptdkimsnps; bh=ziWuJ/lrZKs5R8gdIkD
	CPCTQC8n0MufAuh5Cgsaz8Ps=; b=fkE5kIVM4DWz25/8ecRvrqrXTFKzMera/Xs
	WhdZTNQ0GSTV5fiFfP8f7958Lr9y4o3lXgETwLpZg/ym03r59wgr97fs9qTxYAF7
	Se1sVsvotVyVE/Vfp69iBwH9Dx3jWtebxYq2Rl6CUqMWijPm+tJ10Ghdmo1XQ0mx
	bJwiRHNY+7T8dHGO/y7FzhwaagcmTOSJqxq+HCNbWXTU81PQImYWasXx+0uGws7n
	In+kIQu4G1NLFEIeY8ni8/COz53qj/1+dsmfXZlUUc30MPWR/ZgzXwcKau0MvT8D
	KSfgXuP9dD+0JwcnJkRf9JSAwzRsncY/ZnwsXqIlYOnRanJpqwg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jg4xvq37x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797044553; bh=byOxtqgGpJ21FyNTvt+zZMTulyD2Y5jpLvMrQjemxlw=;
	h=From:To:CC:Subject:Date:From;
	b=JiCNuRszG52mo8g882iv8aLflWz6F6WhjMZvWuUmAfDT7Ue//c0cPLdVL4KjyZAhG
	 vBOQqy8mGy7b51TKPCVLsTsFst3Y0nbgkqI9Mh5+E3VvLCf1dSle/6dv6sjrcopLCh
	 NEZTksoY4Jcp9vGPNs7DIWdyjudQYdPo4OXtwgP9LhRwuTgYlLDPKBMjuU7lFQoVoY
	 ykZTaUX3tMHWQhdCVRxdWAtf02wBxJk2d3pVatVCpZWew3JWBuh3xH9z24z/cQtIH6
	 F9tvUzlGpFmctFT9+kGMuZaTqJuylZFO49lm43dX60HlwJ5/XptOxf9vL+novgXczq
	 z42knXcPgjqzQ==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id A941340134;
	Sat, 12 Dec 2026 03:02:32 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 07ACBA00A5;
	Sat, 12 Dec 2026 03:02:31 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=tyrCg9ie;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00103.outbound.protection.outlook.com [40.93.4.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id E5AE240135;
	Sat, 12 Dec 2026 03:02:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TicQ5IA+K/zqznkxxiOAE+XGNq9qNR79AwMcsxmovDkCCSLOoeKbTvZEwhcu5HQ+B9ACvaKWeOGfHovzOvrmq8F2axvyQyOziL4r8Aed/m4MG5scodcWtnBTwmsrkdc6YaykLN1FV+/Ra8ArG7ajW+l4zeO0F6VOnWFNF35/QjYYHd6qUM+9DI+u0mOhoYsfWJZPm++4MkIIXOZV9goWbMtNinO3YF3cTuht+kz8l17ISf5WlxvM/jeULKst9Anfn+LlrNFqqBDNcyKD8l4z2Xs9dwJCI4eBjNmJvpuvteDpSagA+86PJ2QfQXpAsG+mmRMjwTvIDnEs79lSCpM/0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ziWuJ/lrZKs5R8gdIkDCPCTQC8n0MufAuh5Cgsaz8Ps=;
 b=mWgY1fRF9QzhcJ5apYYLrynW/kBMWINqh1BmqrnVc9w4k4nAoAQ3mHJD7Gki65J2GtkJAHnyZEWWut5iw6JQ7h+5leL2KNt9kS6DU8dNyG2EFYZPUccLH2cM9rHojeiUveV8Ri/S7KGIcwRAOGMi+HokInMxNSdAjkUF1hI8dW1ZGefHh83Lp4VXOuQPj2FKPPedgLrd1EIAWz5Z7dJP85tWzDhhjjSoXmrMerxDLzloVLxxep/EsnSV/WrzYezv0xj8Yzv0mWhhLGikw+EzuUAAJRJRTpN/Zl6kOM+pHyBygwkEMB+F4ChZjdrZK+ZqqT101a2DddVd7A8NfDaHpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ziWuJ/lrZKs5R8gdIkDCPCTQC8n0MufAuh5Cgsaz8Ps=;
 b=tyrCg9iexQBu8OMvCoABerN6Cv0aJNgZDLW1gtUw9WIz72h/eIsNjTdrEL+exD4Vd3El7/eCgz0RyGrUrRWK6vG6bGyklqd/0BuZFtXgUZU/u4WRxRYPtUKjKp2ViMAfPmIwdPrlmDF8WK95Uq+nl5JSERerXLv2AFzMEIX6BEs=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SJ0PR12MB7081.namprd12.prod.outlook.com (2603:10b6:a03:4ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 12 Dec
 2026 03:02:19 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 03:02:18 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        "Guilherme G.Piccoli" <gpiccoli@igalia.com>,
        Sanath S <Sanath.S@amd.com>
Subject: [PATCH 0/2] usb: dwc3: Rework system wakeup handling
Thread-Topic: [PATCH 0/2] usb: dwc3: Rework system wakeup handling
Thread-Index: AQHdieUzw12WZlkjdkyicOje01xikg==
Date: Sat, 12 Dec 2026 03:02:18 +0000
Message-ID: <cover.1797044467.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SJ0PR12MB7081:EE_
x-ms-office365-filtering-correlation-id: cf80af62-d75a-4e33-c654-08df57fc558d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261021123027099003|18002099003|56012099006|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 SB/zy5piIePGRN9fA8U9/2GieY/Ny+yEr+wxefz9BLZRPqqhUB6xL3VHghndWj3zcxMZ1jnNYrxfAJ2f7flX6rqR9PQNm0jbj8Rhkc+expRZiWqT48AMvtgzPpejXP7w1lAp2FJmZw6O0t6KJw13KyTWTNDPPcYYwTMPF2ob97qhNNXzBZI1/oIrO9e/fuah5zdnV8qyGrmSgAb4f+H5CXaym2UweaUnKGLDhodyO7Qef0fHISA7+kaqLA6p80n4HWf4Hh/wsY/KHbJRHjLVVaqVIlFokEq8W4pID8cwmh+IkA1R5Is2pjeEK1hvNvfiLC/v7rnCADGyH466egcHhOraX6LX65YPBxHZnzxpHnXB5oDluiSAAcO3vo5cuaRmm0gPOK94N0b56zgIgrXc7Lg+XiRZ1tMQnMTxPojazTVKeoXZ1ItpHJAhVXhOCilCEwUL3Eit2QmGDw+SBjVHEN/gB8JzErjKAs0PxqYJk3pGisIfaMG7rI1U4v1s291spCQ2GaV3c+9+ojfoiqgfQQS4Ln99rsfJriuM+bM+7ZW8IEdVpbjplnCp502FbEhVi6xeO6HwDMWWUgr/N3L0wmDpK1MRjZqtEdEUPZByvF0JY5pj6NnAgUc6zFI93dwjJ/fbuW1y3I1Czj3e2nY1LylDTcdvSV+7IxrUSM45DHLCsQIzj2k/U8FkeKUX9Bm8
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021123027099003)(18002099003)(56012099006)(261102123227099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?/8fmAAmzlNlJ2P23uzhr2QxVJB6iBoXJcrR0FGNGjlHH5/nX5Eo+dtyVAy?=
 =?iso-8859-1?Q?0vY71Fu/9IszanOz9I07Cv4AoyGv8hVITrZeYER9qd7W+sf5AofkPWusuR?=
 =?iso-8859-1?Q?XNUj291YVfQXhPlJEAiXG4sjhXVRnaZx5uzUvA0MmIwnKublrd6uOSLkwL?=
 =?iso-8859-1?Q?PFAvjki/YwrNz6kiBcWRUvBXRcjzAemqbKhzdDimz6Ax7roeIc4kANcdbG?=
 =?iso-8859-1?Q?Oq+sA82uViAls49qmaae3NCXyZi7L/V2n4uOi27Lec5eWfrpC4ZtitPP5J?=
 =?iso-8859-1?Q?u5sktv1IJrWbT4dDHM9vtN+QQseZazYYHdSKvWNo93T9sxgaXVKLCDCZjz?=
 =?iso-8859-1?Q?fiX6STEM8JRut4OcIA3VbY0KNTvodmXX96xUBXyyByrA6J+pKVg1U/6C2P?=
 =?iso-8859-1?Q?eUnK+rCfXlKqi63cmw5zxREZoeAzGuMVjWUT6GerCX+cDvRFPPjIP/z8Zh?=
 =?iso-8859-1?Q?sHEomHv0DcR5BiRcbWaJtZuC1fDVr4HpzWZVSR47R2A6pDMCRXWONxUuRK?=
 =?iso-8859-1?Q?wEA4Il9lFR9fJww/KoFpy9ybHporSwuCbNp5lVyhZGmz5B+Lt3od1+6RD7?=
 =?iso-8859-1?Q?3HGhgLJiy4OehXXF16irU9OW8YkaA6ZUGIoUY+4maugL6IYDhlTj9UtPBw?=
 =?iso-8859-1?Q?j6e18gehOCwuvL5AoGZlfqfw0x5J8xA5/iH7t40N9QJTS4eFGYiZLALqxo?=
 =?iso-8859-1?Q?otay2BHmtZ+JVmBNCp+VBgH3cO7qly27ZOLuiqHFqAszqXIL/FonwZ6Scc?=
 =?iso-8859-1?Q?Sn1YUJzD2wBROCPze7n7eYMPisW2azngawFFFxSery+ZtyGK2wFJq+asgx?=
 =?iso-8859-1?Q?toZiWqvD2ZoQqEUWRsEBJVr9W4vIOJFbRfw/LRkcgST2ObpPFBxP6Ww8lp?=
 =?iso-8859-1?Q?W4y5QR437j0iFVdYPxRL6V7SPlcuYhzqBwbdUJefHx/W5ibH5OUkZ9NOoP?=
 =?iso-8859-1?Q?MTFMEBFR4tRGKVaKTQg3CQnz/G5UlIy8tCMlSJ5qS9Ji7IbISGfGJP8rfT?=
 =?iso-8859-1?Q?M6+/j0pMAm31jerVQ6SoNTHluxwJbOSZjKb+ZEtdhfFdMWTY3DgpvYWH4b?=
 =?iso-8859-1?Q?vbAUd2qz5LhsQd78Y19pIzVwqzJrjth0ZKwpzDOzItf7YAPn52fYgl83P6?=
 =?iso-8859-1?Q?wSpmOx8DFHEWp9YaGYbx9d4G1ukx3HG7wmu2pOl4gBBMzMfS9c+7Q5NeuL?=
 =?iso-8859-1?Q?EheBpNQ3dwKg1GDz4nZHB/zVTSoX0SFBPkA9ecPZcpaOAGbSYL1RdgS6Sf?=
 =?iso-8859-1?Q?G02Ay3GFtfX6xHKF2un0ZP85qt7mEGuugWCov/2fonsz9QRhYE7LKGG3V4?=
 =?iso-8859-1?Q?AcPk47PyRlQ3udnq5BlfNzDrJSXn3fKeEaGBTehGoGnIo9fWwuGfjbBHdm?=
 =?iso-8859-1?Q?bGIX4CI1UhAVHhPDcR97jkW6ki8/azTUV6f3VS/tFhgsRFxgHFe+5+Ph4W?=
 =?iso-8859-1?Q?+MQ58UMl5vH94T/cMfgyD2Ul7nOkHJUjwI64yGl8IGiggGq2eeRQoRdCy8?=
 =?iso-8859-1?Q?+mwjtjxB8X1Xo+dTLNv5KRRAx/OEkmcCrqN/Xsu7roH9jttTqhtvSpsxSs?=
 =?iso-8859-1?Q?xuEe7ZYsZLzIRgVe6kqxu/gZowYRhdwyBFybI5sGXfUZ2evLwDITPkav7p?=
 =?iso-8859-1?Q?L+fzQYfeq3owwUzkaF10i95CkI71anpySu9jT6WisWaMqEvQhTTRSdFrf0?=
 =?iso-8859-1?Q?aGXqGcITRjZs4DeRI4jEw7hSBSV6rZUzr2Hn4KUuT27RcCTA4TwYpfGK5l?=
 =?iso-8859-1?Q?VW319KZWz+KCDvEzm+QthAix637U3FuLrPqe52ROWozCV+nVmhljcG/us6?=
 =?iso-8859-1?Q?6xUafdd3Nw=3D=3D?=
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
	TqzXE7U04hZZhsoirKj7ZD9B5Db5HduZ/IP/LY4yiNnHs2Bu6lA507JrId/9ioOIPEsPz0a2q96pHURdSxdPmuQdUWZrBXWvgxuEQkjHC3eO369b8pBYpvPLx42QwijsJVTvz1zmMjlCv2M51EmZe1KCicRYN07LoJ1ruenlPhXwHB4TtaGvDphcZzZMZpvW4oH17YvzUEqDJf/I/7/82fcT9WqjmyIbUS8PJHL8x5Rfio+4PEGWI7mJq0oLlrjaX4I/pK6XAgQ1VZJ4Vxbrq1PyuwC1HFIxRSPKMAr6Rw3BL0cTJsd5kP4YbMspms63zD+JfJsDvwa74wYKYH+VNg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yqS/rgmWEavlmbdlk6s/jQPN+FfGRzqd6/AXNPLmZaHKDDRelN0eO+gOiE1Mq6OO63BqBlfAK8kiHo4eYV9ucudbUEC7zrUYWikcNArYFwGHrmPFW1//IRXRIBa3sE4j0CknF2XgjkL6qj5YHVUSXWovKSE2/MpUS94Kv1HHr9th6G7WF3NeEPpXPp8d2dOzODbK8mUpyqpOC2Ecb9yI7SbeRMtm57SfRhILQ8He0ag07XlH93dgIF5vSMgmsKBE9EyAlczTGEZbFHwWHGNOdwjbdsj/5vASI4iVchUJlSqq/FRoBacmx4+IVhM95o9mAXNoo2K9AdgrH9g6CTCLZcFHP1NWWepiZyWJK76alsWM86OsENBhyjob0kqRNWOTzd5PAN5eq9f0ccF8xN2WUBoROZ/xpJWt7PDQaQQhA5iBZLgfjLW26wk9Kn3Jg8By841Hh/yCqn0IMXyb7UNSFV2/gD+JfG3cYtU7GXqfg0rb60v27z5HhUGhIwNcGrM/f+7YU9CFgtXCpc4rleeedRcUSvsigC4wGnMtOhs865gagiZzn1tSPhCJNbHcCQXG75zjPp96ITyzLXcUV+bmDjRVupQb0Jd05dBV4/DXOiJ66ePPoqUV4iqhMzeKZXTyqyXk6TGfIrxI2aMpeVgp7g==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf80af62-d75a-4e33-c654-08df57fc558d
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 03:02:18.8448
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EWghCUWqlRBetGRKKCreMOS2Eu0t2eqXzUoqJmWjskVVjKpNV2Yvjdb3bNxPeigkK+5oUcM56MFy93BrrOVTOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7081
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX1uMnIv9E5dEN
 yR3ixHJ3r0HnoA4o/8FVjF7XsCA+RkoNm6HikCHynpsxPp6rBzGSXYALI3UBR1JcQ2TBMjS4PQr
 LKoOUdLmtCpwDctgQg3+sk/9X4SgvjMUWjJ2/jQ4lRW7qYMdImw9LEVSvm6M1VeI9Bnb2Lo7bKB
 lTy+UW+gh6CD3CoptVQQccrij6iaOieEMWneWpdS/KeJ/g/3ATawaTgmPp9mArOytwiZb0CHOzw
 XbLFoPhNsZ22WQNssn7qGr/L+25ZqQKtAxUddk72oGj1DEvgSadF0ifRuOgJ9DVtAevJgpUWECB
 RyghXa2wo0WclJxHE+IMvHduoxjpgpdSr1HqySGPK7XOGXAxad6Lpe/e8yG8h4nt0ejYIilsj5b
 NVXQuP8hYAUZR01K6iC9mC7hxINo/wAyRB3+ruE/L0ih6o336JbAJLTX4KDPNcpCHKmI5Phl79/
 VKTqYrvjYIIf3trU0dQ==
X-Authority-Analysis: v=2.4 cv=aYf0Dhot c=1 sm=1 tr=0 ts=6b1cb949 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vlXmOmoORtNGZCKSbU4A:9 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX7DzfkQrHSEgK
 DcKO9bUnoQYSj5h6KjkThR2TrO5h2aKAlN9TbWORhOlhKv5BYif58O627Pz8nR9EoBWTycm4koY
 Qa2zFzcQLrdH0dd+GGJvKQIHnGBTZfU=
X-Proofpoint-GUID: HwRTJ_xPI7mpNy_uOS9i8y0wl2kmWZaB
X-Proofpoint-ORIG-GUID: HwRTJ_xPI7mpNy_uOS9i8y0wl2kmWZaB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1011 spamscore=0
 adultscore=0 impostorscore=0 suspectscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612120011

dwc3 overwrites the user's power/wakeup setting, and xhci only picks up
the wakeup setting when it's created. Sync the xhci wakeup at suspend,
and only mask wakeup during system suspend when in device mode with no
gadget driver bound.

Link: https://lore.kernel.org/linux-usb/axtLiLLXTp3zLQNp@hu-petche-lv.qualc=
omm.com/

Thinh Nguyen (2):
  usb: dwc3: Sync xhci wakeup setting in pm_prepare()
  usb: dwc3: Don't overwrite the user's system wakeup setting

 drivers/usb/dwc3/core.c   | 29 +++++++++++++++++++++++++++--
 drivers/usb/dwc3/core.h   |  4 ++--
 drivers/usb/dwc3/gadget.c | 10 ----------
 drivers/usb/dwc3/host.c   | 11 -----------
 4 files changed, 29 insertions(+), 25 deletions(-)


base-commit: 07c25043b233834ee0c407f41875161f4fea1bb6
--=20
2.53.0
