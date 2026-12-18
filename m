Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797552736;
	b=FuUzoqSeJpYb8OMtSO99plTkrtjzRYieRmVQ7pl2cwOBWo2ePaOxdFF5bp06kAcZPb46
	 5yVwGKRBKen8B2qxvM5R4P3s7/HqxB0FkfBIZU5Q5GyS03GRshvvE4lj3gdeyteXaKRmB
	 oGW2V8F5065s9nVtdJq7ySVeQBIhfVLS6ycWIkleItaxIsBnr0lVP1WFQeF41n+gGxGPK
	 TRwV0hZd2fc5g+KZKJM8ewRF8zsNqiWqZjHG4i8SfzQgIEpeIayMnKUQxowqw9BZQgLOO
	 1ynrIjYv1QXEAoGXkmVPn2xFZjo98C5brTiMoVY25DwdnMAwm68bh63yHj6IWon6Gqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552736;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k2ZrrOcs1DVcx59kfxOeqFRqhoK6A3RRhXLmkj69bB0=;
	b=LR9MxYXWcUXHdYiut2xr4oyN3QfheXfhMDMjju7Leb9bLUlXaZtSkKZN4yxJjgeX76nJ
	 bfKiZ99Q+XtAjC7HLNmI+24DRmYTYMagi5RdKCOvXvJjkVDmhd+RFx9jvjSZK2ywGmbDO
	 mTTq2EOJ1mcxIMECA39uBhe3tnxQNm6v5JWtj7Riv+XDw/nRwaBZNmWvwFhhHFhkiCxp+
	 L+/w6mWMjnjx3XSkmnMCfYExyo97PLWpzmHjojbs6Spg7BlZs83P1jeSeucb0n6T2y66T
	 oLqHIZUOD/bzsqGbVTFV7aOousAFfQBtdj+XOYGfodEmdJknyuuZQFpl6YMUJ+Zj4Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=LrME0Pc5;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=XZtfRwpP;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=d7OY709m;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8650606A31D;
	Fri, 18 Dec 2026 00:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8650606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=LrME0Pc5;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=XZtfRwpP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=d7OY709m
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNt43j2151719;
	Thu, 17 Dec 2026 16:12:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=k2ZrrOcs1DVcx59kfxOeqFRqhoK6A3RRhXLmkj69bB0=; b=
	LrME0Pc5+rjhwat0QMZYLJnIxloYWo2mOu46OHRaW1S+7A0LGYIKmkiJQZVV2i0T
	8doKdCPALEejbxL9LNqZNZWKbxq8BQuHeAtYp/L6maxKjNTxkUtt7gzokq+37IsM
	dF2dsHOx05Lgfjvwwz4fXpcGkImV9vSt7+zYVBXFA3keIe7TGH1O8SxXTAr54WEn
	H+qvK3XLNgW1WwNAJKTqrVuDP+wKKnHoHpcLQ5mcpsihE1V9HctCv9oA3QaXP7+E
	QR0nFek3jmSPDBHMyo7AbUqQt9F3NttTeZrA/twmo5KBjWqWizaxFqhsBEM54FV2
	FmT7INrfodChAUCF6cq5LA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmnaa9nyh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 16:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797552719; bh=k2ZrrOcs1DVcx59kfxOeqFRqhoK6A3RRhXLmkj69bB0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=XZtfRwpPgQxHpvpqiwl0xN11kbqR6Hc8GO5vba2wWKCtAVOuz2I2osT59/IcrkZ7k
	 /1yrzNeVN9jLdDcfQrpc7TsqFq3N+7tchMFI2hBbXCt9fStb64vxDCyYC3BxKlQD4+
	 5dL97dJDsO4IJ7Ilgf4D+JGBaVjwwLvkwiAwqb1XAXWZ7cOKywUmzjtUGSi2wIq6Aa
	 jtaneM6WCk0vnF1eaO38NruuMqPnJPHIwUesbes9051RYWRFesZGtefgA6fTZvJBDy
	 PJh59u7itlwiUMAwCltMylUQUfYvn7kJEOZLjh4lVL2J45nDQQ8hb3cFJYBo/H+8hS
	 OHgsRLMbfTlWg==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 7EC94401DA;
	Fri, 18 Dec 2026 00:11:58 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id F15C9A0313;
	Fri, 18 Dec 2026 00:11:57 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=d7OY709m;
	dkim-atps=neutral
Received: from SN1PR07CU001.outbound.protection.outlook.com (mail-sn1pr07cu00103.outbound.protection.outlook.com [40.93.14.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 5599E401EE;
	Fri, 18 Dec 2026 00:11:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w8jARl+XUqnvbiGkT5D4L1oxP+kK5EapyuGxhC8A0rd5M0833RRAMyi4+/S3uU8DKcQR4DpeRZOjgJz7+ZTZz+G69yQbtf0cyVUftqtYrR3Ve1XdOvx8V2s5vODnNXaRe+NsZGvP/bmfp2IcrUN9iIn90JEVsOCwuRCZFrWWaFwVJOp66nQNnuHXRY2E0yC0QWo0e4Rd6hn9UX0Sfbnf87UNKKR0lHN9DuDg0H2N/owft4/rRHa0QcDX5NG6XoSAG3dNPYtI+1VUYCvfwJxRrDxilK+z39M0/yGp8pep7TYtlG4Cr3patLHmsE55zRTYX11cbzKfc/S/l+XaiyJTpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k2ZrrOcs1DVcx59kfxOeqFRqhoK6A3RRhXLmkj69bB0=;
 b=qUIZQf/PaYiM/riqa6svxIp2KA1kjCSyTnFVquE7nqm/rQW1BEj1v3AcgoYtS2PoDpkmrDUBCrAPJLbvzjMLfc+CY7jB90WyLir+1e2hnU2vqJKxoGwkFvx7nIpyE3y8CD2ECFKS+1JidJVrzn6wT3UyWf8qe4yAjiG3ged0Up3RM2n7XDEjeQB/jkyORw3W99KY44UVqWBrSb41D+2cglbK0GpVE6hxmImLI66xnBLJAyYQo6JSQLGz+p1QGvLTLcdkaR6OP4t+HT9cad4lN9JhuipxbGXSTA2y31oJ1yIpxNxqYbx4tnMH5DloelvTXY3+1+nrZp56veAeAN/DPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k2ZrrOcs1DVcx59kfxOeqFRqhoK6A3RRhXLmkj69bB0=;
 b=d7OY709mmzLTk+wdSQ225Z14/6TcRK98NjRGxdDQeA0weBsUCLvZ1hL0QpEZPoxeuv9IqMhMHvOAAkWgOXT9HsrzU881C8wyUT2jpxcj5ScV9GF+hvYJGcAtV5nwRSWy8+XgNJNjXDT712T9fJC7PpxIlozYjm3ZBPmbyF9VLoU=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM4PR12MB6615.namprd12.prod.outlook.com (2603:10b6:8:8d::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Fri, 18 Dec 2026 00:11:47 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 00:11:47 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: Re: [PATCH v2] usb: dwc3: dwc3-generic-plat: Assure PD enabled during
 probe
Thread-Topic: [PATCH v2] usb: dwc3: dwc3-generic-plat: Assure PD enabled
 during probe
Thread-Index: AQHdjMScBdYChTyFQ0SYnzF9rXw8w7dh7zEA
Date: Fri, 18 Dec 2026 00:11:46 +0000
Message-ID: <ayR5X2YQTiL_x8uO@vbox>
References: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM4PR12MB6615:EE_
x-ms-office365-filtering-correlation-id: 04c74423-ea84-48ec-bcc4-08df5c9b8166
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|38070700021|261026140227099003|10067099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261028144727099003|5023799004|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info:
 S2q9pn2DUa0pjaApAEc6lQU9xAteUnWl1ZQAqjqEncdmM3DTpMWb9wx1oV5fJs/MwmZPG6xLfYSmVbcdi+BYICdFvt18Ywxw152yeR6hH/KoCSk9/wKglbsPOyS87n8nr3WznJfP2g64k+TAJCVEuK3uZ2ofUaaC1aaPN+WVMySSRaIcJ9sN9iD6jp4g5OrCfn0cNLEZYdfg9LhHMwMe5m4NQh9Izi+i+G5YsdrEBK622/2kaU2he3PiI/DncbtkB5nYmHNTo/3WZDf1gXNzmDM0t9DbbXg11kW5Mo0ZSUd5J6B1lOsgmyFbU+ptgre7B1+yKeWFsB/irAjUmzRaOSgaoz/rHvdFCpcCNNsgcWcNBk7KeOa6n4SzAsChJd7kfL/OgyyvSeMIrWPKEJfwyskEC8Yw/16qaLVKFJrZKvv0+1pCiqZD/BWjiTaYrYMTxmRwgZoUsQjpz8A21fVRuwVQhOIE5uScutZFsHL06QdfKRZJOcT4Qcw7rC655j7+5MKojWO3+vO1DCzHOoKi/qzBBg5F/hVkVVSjd8ZyPqEtLnsPThubG+IWwEUrk82XOzCSE7mmtRkPAAFyP3oF20E+Msme76Pw+cN+fPjKNfIRjve1DRgW0dSd6QycdOC5YUwKKfImcVtkP3Af8cWtEdAgIPMViMzyhlgcZBwSZn6tpWzhJRkfK7FCe4F1ljEGTh8yjbDxIUVQ0bdl8pgffgU8OYm3HTEqJlCLe6mZy9c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261028144727099003)(5023799004)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cDErQ3AydnVrdHh6R1pIN1o2T2RpREpWZFcwU3NyRUZ3NCtQdTBONm5xSW52?=
 =?utf-8?B?V29sT2JiU3F6M2RNMEFKcUNpcWJ2bjV5c2VwaTJkZXFnMzMzU3RJRFpBUDU5?=
 =?utf-8?B?RUN2QlNCRDBKNU5VS29saUVwdkh2MGJEKzYrckN1R0VyN1hyVzkyNGN5UTVG?=
 =?utf-8?B?MlJuaEYweEpjSXlSY0M1WmhNNTZ1MStJZlUrbXh4VC9mUmQ1R1NzMVJCRG9h?=
 =?utf-8?B?SGtOYi9Wb1MzUmwwVWYrTjdaRmtCSWVzbHpxbUIvbWM4ZkdDZzZ6K0VtSWps?=
 =?utf-8?B?WDNBSEVsSk5JN1VLRDdlSUhPZG0zTUkwVWZKZjBzNUpMZzh4U0Z1VUVjdjhF?=
 =?utf-8?B?NzhibU94OVUwNExMRDZSUWFPQWdnMURvb2tXb0NSQWRJNm1jYS9DdERNM0sz?=
 =?utf-8?B?UUNCQVZaVGl3Z1lYdExXS1Q0LzY1dFIwY2dvOW1KcXI3elRLdnRHZy9Ha3lI?=
 =?utf-8?B?ZVRtMGxaUm0yNGRTMjVCaDFyRGU1MUNnSVVMLytMQm1oeW44T1EyM01BSGl3?=
 =?utf-8?B?MXFxKzJrM0dteXNkcEh4dzdtVm9sUGZBVk9aR09FeUdNVmJPc094b1N0WkhJ?=
 =?utf-8?B?d01rcWtQNUY5dUxsVEZDSEpNT2EvaURkR3ZEWHJpVDB5TWc4dDFMNDI0Yklp?=
 =?utf-8?B?dEdLWjVQUWdma2sxSUlnVjZpSTFqekhOdDM3U3dUZERMazdLeWQ2a1kzOEps?=
 =?utf-8?B?RjduTmlaeVZHWlpaV1BKNzk1bzIydWhqa2pTOW9CSE5BS3ZlRnQwQ2YzeFNj?=
 =?utf-8?B?WWdPOHE0VGpKK1lLdksxZnJjdTQ0RURvSWUzMGhpeUNiUkxPWHhWLzVlMnpF?=
 =?utf-8?B?blJRL01CYjNrcGFhYzhlQXlMbStTMHdGWUNQeWw2dHRWMytyUTRWTGRjbUxQ?=
 =?utf-8?B?MmM5dTYrbFU4dEJhQmthZDJLYjJ5VDc0V28xZHhpNHM2Q0U5MVF1Y3ZUY0xH?=
 =?utf-8?B?TmdFd1BZdTlhOWpja2tya0RURVJ6aFRjV0dibzFqNm1lMkZjN2VOSWFJYTYz?=
 =?utf-8?B?QmdDZ0t3Zk9jbGsvWU1MYzlPNWFwQVBML2FVZktWaEZpVHVVVVpPdGhNdW01?=
 =?utf-8?B?RUxmNGdyT01zb2o1VjFaMUo3NzRvdVlYQUlSYXk1Z1BhWGFiV1BSeVFIRXhM?=
 =?utf-8?B?MUtORXY5UVprK0lVNDdmci9vLzl4aHdtZEFhQnB5STlHMU82TUMvbFNBNkgz?=
 =?utf-8?B?UWdOVi8waU1QTkxmRktvYy9ud3RvSHI2RGRhdjlNM2pYbGVDU2l5SnFTRFlO?=
 =?utf-8?B?UUVjc0hsQ3ZZMTdnK3dUSXJHb05OTHFmUFVLa2tYNm9HcThpanhjamxvSGFP?=
 =?utf-8?B?SVUzdEFUbHBNdTVaZzZWM1JkdmxJaUszTkkwK1VTSlZOQnNYY2czZ3B5eFdN?=
 =?utf-8?B?akNudjNrakxTZ3h6UkdScTVWVEQxOXVNYkE4ZU9TQmNkb2RCei9yNWhTaisz?=
 =?utf-8?B?M0VrMkRDVTZOWWJFdWlKaXZSWlVGdjRYcldJSnR5TzM2WXhIUDJJb2cvU1lY?=
 =?utf-8?B?aHdYSCs1dXBNWlZpNlVBb0F1VFVTUytTSHQxSjNvSlV3bFJmSmdVTXA2SFV1?=
 =?utf-8?B?VDJ4UXdocHdwVkgvYzF0VmkwRTZIRGVtUG1uV3Q1TW1yUzk2QlRjdG13eVF1?=
 =?utf-8?B?aFQ4VTQ1V0NTSnhlV05TbkpZbnFVbDFVcnMxSDNHUU9vQVlKWFgvU3RmS2tt?=
 =?utf-8?B?NHIzRS9nTkx6UElGQnNPR1RYMlNVQnVQd3BvTVJzTzJndWducmJvWFYvMHFJ?=
 =?utf-8?B?bnJwNkNFWG1iUTlmNmZIYkJ6NGN5Y1U0aGJTWGxTVDRsSG5zOHBnbFhMMEZp?=
 =?utf-8?B?TndaQUxMYlFhOE1MT3V5TEdCTW8wWWF4NHErS3ZBYkMwZnVPcHFYMlhvc1Rs?=
 =?utf-8?B?dmNNZnZ4ViswUzFGbHNQOGFvRmd4SkRmQU1nNHRvR0MxaDkvQnpuRDA5Nm9X?=
 =?utf-8?B?eU5GTHRRT3ZGRWtwNGpUZEhKWmx5M1BwSGNDeGEwcVNjNWFVcXh6S3lJSnJ1?=
 =?utf-8?B?a0ZJVWMrZzVZN3BzbVA2dU1maVBVWk1POG4yQ1pTUkpaek9mOUhab0FLTmRQ?=
 =?utf-8?B?M1JRWFZQSnBlRW5IUlRSVVUweDNlNVRxVHZUNkhSQzBNd212aFJPYk5wYWJm?=
 =?utf-8?B?QUxaMTVweEh0WlA5elpVUlJLdmtTRlhybEMybHRMQnNGR3U3bVJnYWdieDEx?=
 =?utf-8?B?b0VGY2JWM3RBTHZJM05mMFoxS0srYkFBWEo2UzFyMC9Wa0JEODJQNkl4RklG?=
 =?utf-8?B?cTloRmF2emVsWlQ5VUxqUitFUGVSMnFibmZOWTlsOC9WTUd4a3RZV1M1ak1s?=
 =?utf-8?B?Mk92MEdGQjdNdVd6V0lZOUVMNFZKZkZUd1Mzd29PSUlLSGVDc3dOZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F47E063B57130A40B2EC01D435316239@namprd12.prod.outlook.com>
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
	VSUsecX0v/PyDa2Vs+4eysoYbxRe6yZGgK2Irjg2NfdxYdJF6zhDMmMvgeFlw52ObdsOkiELj8UezPCxTjPRtaF00I3rVE9uiNPU+ID4wsEeu9hOl1nAYsOOZxXo3M3KwaksgTOoF+azG0wO9H2QcYEC2vA3oM+y4H34ZtJJ940dZijfDuE+i/W8ZFW6eB4du18ch4TrMyPvijtQE9Gs7abmvBuofDbiVZ0HpML5/to4PKh+lRodfTpiT8ACZGwMx27SjIOa+0zj5E00zBFyLe1yBfvLAJnm3OnFX32QA8IUwH7G8nBYTK5HONMHlJxZesHKaFnkF3oTRQuMZ4CesA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	fX0Xf1if4DczCJesBADYDYFlRUhasUhWZHJvh/Kt8W7Ib12ifP7BWqXAMh7KjIgTd9Eg0ODgwQvXVMCeEKXM8tPJ/7ibfCI0fvb4a95C0AbeFgjYnt1HnyT+Kt+K4KhGuvYmhXtIgDfx+ya/zgp6uI39JVnLWJQxhqdjSpMPlTGemLnMEdmuB97mwNA612DdliIuNiTO8qt/h5gWj5SxiLyYc75DIIrc5nSUKaxvGYcQpHzqL0uNJ0aMH1cojaDkd3ykqV4D2CXfjZGtlMQHf50/as20jO1BwuEHZ3v5AfwPPXptEWFw4+miWh1XKGv/X+FDpSKmzkdbasZQHKSDOfcBf0seJVSTW93Jl71fORTaMncHpOO3UJ/W+Qc/oOH4E3NQ/KtB1L08FRK9zkpE+NUJ63K/8QLEugx4GnhRXJv0irl69c5wOIelxEuvRr4nB4DUf9GgSDg5lCKuBl1qLCl2y0MJ//D9wrrOqlhQSEij4hgiFVFKSSCz0da+ME0IF6l1o+mm3ZxXqvL83zeRWoFN5vzfPJ446KV4qmey4SynbdbEQYrKOtwPpcZw91+2HJ1MDZbZyRJcmE1MsrnsiRqTOpGHCBYAfdP8v8ClsxlEZcWmxG8sIQhcqsTJu+HQQvEiMSa8NW51uQKmyiKAhw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c74423-ea84-48ec-bcc4-08df5c9b8166
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 00:11:47.0269
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1/J487o/y1AtwGXZBC5vLWWjUYjwX6IkX7TnDjRwaoje7x72jcdK1dMf0QRai7wbRMrolKMvkqSNtv4bI/Wivg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6615
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwMCBTYWx0ZWRfXzb+N7JEk0wVg
 DBdS2uNmw9KN3o54AKVH1q9lGIBwhpeqJMaNNzS6M8QKqOnFd2VXwrmgOqGQwuyFD1AslY4Ao9M
 tRBI2cpGs/bwS2uiB1h9252pwiF+v6w=
X-Proofpoint-GUID: 2mLKgSfT_etwlBhkDsZFS3Q_jS-xvlLk
X-Proofpoint-ORIG-GUID: 2mLKgSfT_etwlBhkDsZFS3Q_jS-xvlLk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwMCBTYWx0ZWRfX09DenWM6Yfd5
 qYEcGigJtAmh/oWK7Uu9n41BmSttCBeBDv84cC/1wPA103RdPjfD1kfl4PHuQR1zl8Ks5fnNsvG
 g4OB/9zMzDPhuzF0LifmsXgjPiJBNcUUOlld0KKYnKoolEDH3cvlxm7DJUEvVAAzXg733yDj0hk
 jASRKM4tlmve/H+DiWnikCvkvvPCIIgQsEfu+CFjGhfMxrw8AjzQLwRxszqAWoo0yMKHBmHDZD2
 tMoHbfMl8pCNXz9bnm6feGKRnxFUnrlnZQnrLC0ci7W36EbkF5ZO0eJBxNS0ODv0Q/r2SdhSuqV
 jm7Go1AkeLVZUdVLVA5yV7W8yjH7v0NQdxxBNu44PfHojpPNtNs4Ah6a7MAcONYOEnoLh35cDlx
 q1fEDAHah8cTLPI6ExigF+sEASIXb08asWqJWqMsmFo7Nms9jJ5NdyPwRtEfD5YaU3gFyzRJq2L
 d1rqkYU5udhMcdicgFg==
X-Authority-Analysis: v=2.4 cv=OcoNnRTY c=1 sm=1 tr=0 ts=6b247a50 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=b3CbU_ItAAAA:8 a=ag1SF4gXAAAA:8 a=jIQo8A4GAAAA:8 a=VwQbUJbxAAAA:8
 a=2tgwJCi2Cff-5F0H6B0A:9 a=QEXdDO2ut3YA:10 a=Rv2g8BkzVjQTVhhssdqe:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 bulkscore=0 clxscore=1011 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180000

T24gVHVlLCBEZWMgMTUsIDIwMjYsIE1hcmVrIFZhc3V0IHdyb3RlOg0KPiBUaGUgZHdjM19nZW5l
cmljX3Byb2JlKCkgY3VycmVudGx5IHRvZ2dsZXMgcmVzZXQgd2l0aCBjb250cm9sbGVyIHBvd2Vy
DQo+IGRvbWFpbiBhbmQgY2xvY2sgZGlzYWJsZWQsIHdoaWNoIG1lYW5zIHRoZSByZXNldCBoYXMg
bm8gZWZmZWN0IG9uIHNvbWUNCj4gU29Dcy4gQ2hhbmdlIHRoZSBkd2MzX2dlbmVyaWNfcHJvYmUo
KSBmdW5jdGlvbiBpbiBzdWNoIGEgd2F5LCB0aGF0IHRoZQ0KPiBwb3dlciBkb21haW4gaW4gd2hp
Y2ggdGhlIGNvbnRyb2xsZXIgaXMgbG9jYXRlZCBpcyBwb3dlcmVkIG9uIGZpcnN0LCB0aGUNCj4g
Y2xvY2sgYXJlIGVuYWJsZWQgc2Vjb25kLCBhbmQgZmluYWxseSB0aGUgcmVzZXQgaXMgdG9nZ2xl
ZCB0aGlyZC4gU2luY2UNCj4gdGhlIGR3YzNfY29yZV9wcm9iZSgpIGRvZXMgaXRzIG93biBwb3dl
ciBkb21haW4gaGFuZGxpbmcsIGRpc2FibGUgdGhlDQo+IHBvd2VyIGRvbWFpbiBhZ2FpbiBiZWZv
cmUgY2FsbGluZyBkd2MzX2NvcmVfcHJvYmUoKS4gU2luY2UgdGhlIGRyaXZlcg0KPiBpcyBub3Qg
ZnVsbHkgaW5pdGlhbGl6ZWQgd2hlbiB0aGUgZmlyc3QgcG1fcnVudGltZV9yZXN1bWVfYW5kX2dl
dCgpIGlzDQo+IGNhbGxlZCwgbWFrZSBzdXJlIHRoZSBydW50aW1lIHBtIC5zdXNwZW5kLy5yZXN1
bWUvLmlkbGUgY2FsbGJhY2tzIGhhbmRsZQ0KPiB0aGlzIHBhcnRseSBpbml0aWFsaXplZCBzdGF0
ZSBzaW1wbHkgYnkgZG9pbmcgbm90aGluZy4gQSBwcm9wZXIgcnVudGltZQ0KPiBwbSBiZWhhdmlv
ciBpcyBpbnZva2VkIG9ubHkgd2hlbiB0aGUgZHdjM19jb3JlX3Byb2JlKCkgcmFuLg0KPiANCj4g
U2lnbmVkLW9mZi1ieTogTWFyZWsgVmFzdXQgPG1hcmVrLnZhc3V0K3JlbmVzYXNAbWFpbGJveC5v
cmc+DQo+IC0tLQ0KPiBDYzogR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydCtyZW5lc2FzQGdsaWRl
ci5iZT4NCj4gQ2M6IEdyZWcgS3JvYWgtSGFydG1hbiA8Z3JlZ2toQGxpbnV4Zm91bmRhdGlvbi5v
cmc+DQo+IENjOiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+DQo+IENj
OiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnDQo+IENjOiBsaW51eC1yZW5lc2FzLXNvY0B2
Z2VyLmtlcm5lbC5vcmcNCj4gQ2M6IGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmcNCj4gLS0tDQo+
IFYyOiAtIERpc2FibGUgcnVudGltZSBQTSBpZiBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0KCkg
ZmFpbHMNCj4gICAgIC0gTW92ZSBkd2MzZy0+bnVtX2Nsb2NrcyA9IHJldCBiZWxvdyBkZXZtX2Ns
a19idWxrX2dldF9hbGxfZW5hYmxlZCgpDQo+IC0tLQ0KDQpDYW4geW91IGFkZHJlc3MgU2FzaGlr
bydzIHJldmlldz8gVGhleSBzZWVtIHZhbGlkLg0KDQpUaGFua3MsDQpUaGluaA==
