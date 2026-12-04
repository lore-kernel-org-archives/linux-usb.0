Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796406796;
	b=PWs3oBZet19/4gOZvk3pgDBdnNjmEZT59jNauMCQxVKdtlOGoNDZ+3FXjScqhOme1O0F
	 07omW7OexBTcdKBQDy/WLVMHmvUF4YV+/ZBZlcNgFiVO+hlC29A9bolNSK+gZFO19bAh/
	 SAZrwF+DykF4gIRhUcNGKtmBiq4iQiRf+SwhsUWbWCbPxczOt/RkJa3qdiNsgxoBOzxsV
	 D3cZWmWOHhFyynBNtjICMtjZuLPTV4hXOFvhGs8Id2YcHDQaGpy4qc9Axtv8OA3uhptLG
	 xHwkODrPk+WoEGFBpIzn0xkPa4Z1SSJc1CXkT5FQMVv9e4/qzKoGHTzCPaX/RbUu1Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406796;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VOXTAwKdyUTsOza1rnmSS1ttubVWMGzlK6PdD9YgByw=;
	b=PYiax/D1Amh/pOERzcqJGPRyI8Ah9xC33T8/qeY6rbambDj+L4XZYEB+4RYJHhmuHF+s
	 xJQjKwf8TJTKExB5rpq+MPVyxd6OO6/s7uokR3rKuSL5bXQcVGa3Ls+5uNhcn2zhF1F4N
	 b7ihEPLAbS/PKDEWOSP5sJozpLj3iuBtxPMZZz7ar+2vcx1xaK2n6goBfwSXZRRPEcvsh
	 4pVeRBRghflyaX95n2AVelf3S4YHu9rIaFYOcHpgXOzyl6ohSDufvVn5w6IpxcUFCMWLW
	 v29byL/hLahWAddgHkcuUa3yR79Uyv1a0dVxox61vEZFqb4YM2EWMuOZiFOEbm/G2YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=W2oThtEj;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=kMr5K6ce;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=BdLXxs5d;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F84606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 17:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=W2oThtEj;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=kMr5K6ce;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=BdLXxs5d
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EpRRb2698026;
	Fri, 4 Dec 2026 09:53:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=VOXTAwKdyUTsOza1rnmSS1ttubVWMGzlK6PdD9YgByw=; b=W2oThtEjsGXm
	LMFivaR0XlAkt1uhc/g5Tp+Y3Di+l+Z43Gy73fmSYonBZqVtGz8MrvrwvV2KYf5l
	ICLjd2PYKfAgeF4HTojhTpZRXyJjAv4q+Pp7e2NPYuZrs82kIJgOHcwlxCch9fnD
	d0sOUNQoaH5/B7xIoZU4lXMrJfsx9VfQgCdnPkbM99twYF7VcDIQFh3vKNZWpo8W
	s3g0tWqHHKVVBsfOhu1RhchQhydzKSKqqCajebr+ibm2O2L/Mp4u6Pwc/2tp4Y8A
	kzw0Khx/ErPMxj5fn/eRmfoZdbfBGiqIdGZPV/Ew+vMGthL80RmmGDS2ldSgGUWB
	wZwTCEOzGA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jbq9cq594-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796406789; bh=FZyG63+4DZfz1Yu8/FX3b0MjbvGZRbYNYYkxDIOz4gM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=kMr5K6ceeV+EZIUE3lqONVs3U9jY+Y4JXi4qFRxwtS0TT3E30kIc7zcmXC5ITDB7H
	 Q74YMbCOCbN0jokzLtTFZafDCxDGA/Mknes0q/QR747QxRJv/dcjaIOa1BvkEtq2t+
	 mDrNtGRyytM8wMKyIlHNjs8DM5DDniw/dXxa1PLXodKnHxZr3kVrK8TvfK75zBujmQ
	 CXH04ENxkeX1+L46TwtzE6H00rsxy0kv0J5SKLHWaEBf/QR98FV8nnNsgjS4PAoFgO
	 11sqlgC9iY4AkNbSjFyzt7TxF71t4bjQrLj1NYQDDGGzqAFC7V1kHo+NFnbUfEGLw9
	 TgfjUuvIkEeBA==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id BC14E4019C;
	Fri,  4 Dec 2026 17:53:09 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 7FCCBA0068;
	Fri,  4 Dec 2026 17:53:09 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=BdLXxs5d;
	dkim-atps=neutral
Received: from CY3PR08CU001.outbound.protection.outlook.com (mail-cy3pr08cu00101.outbound.protection.outlook.com [40.93.6.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 10E3D4015C;
	Fri,  4 Dec 2026 17:53:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bVL1275XImXDEtBIvVDYQjPBsq2vrYfF3C3TJhtAIiYBdsPsU4iL5hG15ejXsQTQWDJsl7/xSdC3s+yr7obSgZetVVF/Va/XEe94WXUOmYoyDPOS0ZdwoXpjiazQ4QB4dgIy11DGqC4FUR7UrI/Djje4FHd6q/HjixqBavBx2ZPqW8ExKtO93Zq/EnfEynxu2wIkRKzXDBoYQxGqt7aYEu0WnXA/x6uOpXvh7JBkjEmCl/4jQY5TS8joZHecu8w5ZVTQi+PYX8JxFOk7VjDn7aGhzUG3/Rjd999/h+y4AWEBj7CyR6hy/2tvqrDy7pt9KJ2FvFtD4XbTFpMoVEcRHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VOXTAwKdyUTsOza1rnmSS1ttubVWMGzlK6PdD9YgByw=;
 b=EG+MOyfJCZp0Ts6BQSSLb1+ZFyZ0FqLL3FkRLv31GIiZcLKdWcp+3eL79nLkOUs6ZwFrB7a+3WfaVS5l/7AQglt17F8LGCXCmoSo//gjkhCUDTK2PBCFBYFaI/iQltFdNP41azut5wuP7Emwjo3QzaXsFi5fwit8tHn1iYj2EiL8JJwLHItOh3pb/+X4N6ipDDE+G6JTL/JopfbSpsl+1Z5gP3nP8UkYV9KbF9aDJMHDBPQVgHPMzPRVoyTc0J4DXNgwthVMV9AKocClFy63SjZmZRXQpBX9gqNYqIO8vEYSekLq/o/8PWjligjeDww6dBGaZ8xKu7HKKZJOyxJpkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VOXTAwKdyUTsOza1rnmSS1ttubVWMGzlK6PdD9YgByw=;
 b=BdLXxs5d1QYJ3tzDj6N3esoLjnIzTl2ywY4or0le0NuSqgL9s6jbIpquMUkpkPatTqo9jFkcDLflFWpmbfSOY1fgPiF+vYK1/e+Zg7rYbf1d+H08pNoIbiXgd49aNZAt4uWg9ZVQMVT5xrjJphNLs5sgihoT2qNmkElDlHGuE1s=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH0PR12MB5647.namprd12.prod.outlook.com (2603:10b6:510:144::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:53:02 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:53:02 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v2 2/3] usb: dwc3: Move sysdev selection and clamp out of
 dwc3_get_properties()
Thread-Topic: [PATCH v2 2/3] usb: dwc3: Move sysdev selection and clamp out of
 dwc3_get_properties()
Thread-Index: AQHdhBhOFtFwBujIk0mna8JLd/eEtQ==
Date: Fri, 4 Dec 2026 17:53:01 +0000
Message-ID:
 <fc64f34276f11335ae310270455f948fcff1fdf0.1796406074.git.Thinh.Nguyen@synopsys.com>
References: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
In-Reply-To: <cover.1796406074.git.Thinh.Nguyen@synopsys.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH0PR12MB5647:EE_
x-ms-office365-filtering-correlation-id: 23d40771-cbc0-457d-4035-08df522f70e2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 xFH2EudfujS9FGuO3nxkuNLn61MD0Ujm5qhuT55gm0AnrSFiuZVu7KmpqZ8dTCgtGRHc4TUUBjkzOLjCThTNOEdXXocvEX302lmTG+283GoOoGQYCFWbKB/tLKIeUm4UlYC6/oiDEXvLm8pOiZ47TOypilKsd7SXxlN95ho91qdqUrAtemRoohW2nfedsLiy7TGVIPeyzZuH01UidlDnBCslbnMKIQNBuGeb4MLIzDURflSLDTCj3GfznLz+99YCmPyrk53IIxZWceYrtzI0whxWkDvjrQEWsFzkQgkpTtJaF5/f/hJQnCgnmONNic6hatQwVmJS/hJvi1pBZQDAAxFQK6EXHDo+NqCtx1ZjF3/Sa3THxBsNi01WlThr1SMS48pRiDz0VRxtg2KHnExZsubQRrJTHNee7FmM2ey/pvR8uPlLrYyIfnMTMl6bEQ3u6y2RCPdF1SsWDPSORdYYgmXI3XLg2tFifwIRjJiBLKhbyIrbuLVOFWfR8hplN0XjhKJcZQWg3wNDBdlvy8ZIvSu9UrXytANJm/0NHxltwYqoJsCM34InGmeMb3KUdnJ/zMbzeWV+iNymqpDb3e/HCrYn4cIZXaoaxocP6tpsTCIDkD17yQTSXEZSWenwSH2gW7JsfYAmexTdrIfttvpKgV9ORZGg52qScAvWSGAFCv5yBe2xFpUOY0tgIJ+FSL/HUh5XI+O3b7gm8sn+WigrcQbCgSn9uuzlpeY9a/JRLv0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?HKldmMGZ2/0GTp4yJ8LRLjlwto/yEiL0Cyo+Su4vSbGHKQwYCKIYr7CJz/?=
 =?iso-8859-1?Q?ZQSsox1T/GPAXYdvVzHl8oA36CbFXOEqq7YbC1S9eSE2AS5xmt97qDd4xC?=
 =?iso-8859-1?Q?yr8M35gGzOXhdhvo46v9+uUkvNEcoAYq3a+ft9CSBJ7xtjyfWS+i0iXpVJ?=
 =?iso-8859-1?Q?DUMKnqCziRvBw4BoAvnzrS8OacMxQUy7/85PPzBs2fqsgDHlH/9bKJmFyJ?=
 =?iso-8859-1?Q?Z7yc3JRGOo6t9XtIHxx/hPWTi/O+amzwBC2+fChOScBT6kwRdDqCSJJTVM?=
 =?iso-8859-1?Q?bCviSIvGVFZUl32ibvt90pVvRw3REKBDaagxHv7gVf7WH4f7zfy721YnkY?=
 =?iso-8859-1?Q?kiDx/9vycvI+Yz8+2iKydYKndcLs28mNKLi2i14Wcil2lhdZQ4LO6ymTyh?=
 =?iso-8859-1?Q?ICzFWYGrjR8x+K3Fs61pQZ7r0JonpW39TGgb+fFze16tnDMTS+0ju6Ppd4?=
 =?iso-8859-1?Q?c8PzSYv7RJlljYFqDjloxj493b1MhkSpJ9BMF/ZhnLKn9USL/tuy0cGrUK?=
 =?iso-8859-1?Q?BnDRZeW7dU784hTfhzDv4RcY4r4KF+IeBkwkWcNH6mrV7vSz1HvonNcaRB?=
 =?iso-8859-1?Q?Zg57nwBr1j79kTi2vlgM4g3YSCb54y0wv2ltSt/9R31n21msOfc+572Ls1?=
 =?iso-8859-1?Q?ntg8EZkaVZq2CLbeFTrLZIR1I9hNJZM8DeJVeF4a5QoTe4/J5bTXdmyBV4?=
 =?iso-8859-1?Q?0HiBSWgjGQTLJxim3GCuy+PtigE1DhaVafA5/pbe+4JsT0oUAZamYUG7/q?=
 =?iso-8859-1?Q?mQOdgibg8FCHPHHMzofjUEUWvKA/YyZyRGgEbIQGA1ttnaZ5iii2zkpSCQ?=
 =?iso-8859-1?Q?Widl5f/Gqg+NIVsRcjEgcYv6aUURZtV6xY986KuiReKsCo+kFtoo7Mgmvm?=
 =?iso-8859-1?Q?SdeEZE7RqKbI6+o9srm7EwyW+ctX8LIIUGoQimwforNIr27UavbjZaEj05?=
 =?iso-8859-1?Q?VgeA3O3o1X2/44ikFe8fiz7IfcVgFk5JEb0OwQigVhvsNNXS9u7J7d+tHn?=
 =?iso-8859-1?Q?q9goMfdoQEvcxX99Px3Qwbj+Riksu+U2CaOERDsvr47EAPN28ZDiWzBkfn?=
 =?iso-8859-1?Q?uxariRLq7211fR1D+JthnRvHfCgzepYZhBPoeUW7EUwXOiboXC6o2x4G1/?=
 =?iso-8859-1?Q?IEv4eCAEDxICKviLAC+WUiOf2EH/oXFmXeerJKnmxom9ydQM0/XBt9KIPo?=
 =?iso-8859-1?Q?CwS4D1lxfko7sp2TSw4h7eExL4E8S8aqXVtljPPLpNzEcEVm3XvjxPyGEk?=
 =?iso-8859-1?Q?0+Fh8Q50i6JtRENWhWVgAjhX8nSjJSurjo+i2PVEzccCmMFlKT06CL28Gw?=
 =?iso-8859-1?Q?VwK5JmtrF9aywGRhxHmlpXX26mQZu48mF6cRTqFe9qmpukXQ+Pinug0wan?=
 =?iso-8859-1?Q?8IRvTc+bY/N+NIYVgsfWC6kajV4tBVA1DEx6xLnDCyEnw4CyWvT9+HmpR3?=
 =?iso-8859-1?Q?dT5gHqG8+0DiBM5dY3tzzfh5X8Cv3h0AYUhfC7VVodMMEdm5UZNARapkqJ?=
 =?iso-8859-1?Q?hhAtgddXFYxvN1feusvF6sI88dhcnUOc2SUS8hhEWhpatIRhw0LaDG+Y6C?=
 =?iso-8859-1?Q?+CnbXqjVqftiqa608+uf2eprumKwxne+j4kh89uwDgDYBsnwajt1Lg3Krq?=
 =?iso-8859-1?Q?iYO8jHMW7/FqVRt+PXzIQ8LKpWYhqLKrhmrupMTsxesvnOY8b9w8Lf8DRd?=
 =?iso-8859-1?Q?BSFW2mAPsZSycJXFbCx7QJQJyYNDlMYTc494lbPwW+fuyfXAfd3EjSUwx8?=
 =?iso-8859-1?Q?WhKSR3UNFOOHmJC84OE/cLHOgT+HkQaWcAzOVEx326yYls/lMqnaeQbiDO?=
 =?iso-8859-1?Q?y+8daxGtBQ=3D=3D?=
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
	beUVWlBZ7l1y2wo9Fh9tK76jVvt06c25dDHCBC08FWoPgMptdasaVe+/cr0aV3c6BgiGhCb679T8mq/pROXi5+NjqDmiUxfrD7/PvXgD+QV1M/5wr0cU/1NbhWvtbtPELZQgr3l6NCCJ4e7kvZET/8MVVueL8Gp5Cv6+MJwiD32O300api1E6j2gjCCKR3nSDE9SSUoDryoueiLO587uCf0OAdgXMiepl3WdcbuYpMTZC4KhM8mWOJ3vDeOVjsfCxvnGmTlYZq4D5rII1emWC+qJSOABuUDBnm7dfLY1DQD+MkFpjs8OA4QIVtVmx4ljk2tirNAVv8GpYUhd+hQI7Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	otFqqHs1buSA3bSufXmSI5Y7FKMATQWSth84afxSYp4XBmcZpbeG/wMtyFiWyYLZJ1uxCYjhWVYdTFRo7GSlg+WKOmYtzBuqCUnDGSjyeR+S8U3ntGqM03x/bJLbrfcQVR6Lc3n10R69+oB1Y2iQeMIF3yyLqssgaDI4suWGMhydXGRVkiXCQeJIxm7nXB0hn8VpDLPVaRWRfJNXqFQ/UFKcvvsUJBb5iNDvXFaNGSNiPDpaYJecCzNXiGBU+k19F3brWco9XMR8UFSjAw+aU4vtgMTwjtFzpe1aH5IbKjHtKyyLJkPOC3wzNSQM8DfZHmPBQ568hnMwLQQ+PjNiOng83xjt31qBySi7cgoeL0mQUbEmEdYBUSODfntKXiOZmGrONFaLFRVlIyuL8DYonCI00tdK1zTAWUmCJ7QD56c+gxmaAJGFtGcpoV+XVSGXRNpvcuIcVfI58Cek2nzPjCjFxbgfRP+zj75sP3TRpSRrUlZ4Url2Uz6U7vnX+n8kkdifuDjiJ7RWSsFSxdI2fWrnBS2ZnAKwYm2IXuErpKNHuE4c1zEn91LOOWlO43uWL4j96r9SHwbj9JXO7K31q3XC69cRJCzKNS2ZahSuqyR5v2CarqIBPRJ4BB/VcLOzUgn4f6osjTYiJqhg98hiQQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23d40771-cbc0-457d-4035-08df522f70e2
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:53:02.0112
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h5V/5Lpv1zhkOSdqPZOteV4QFRYHC1GMCyn32G1QBFsLspzWXn6waCcYiX0hx+RLOoTrZ5P2phfqKwthESPDxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5647
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX+jDoI4ldFbSZ
 dIVovXx4zR0oUI+msDiC8Fmg4WZ/LHjFFlf8Aj0MUe80vKDfrC/3Ln9RH9Fdmh6lffj364eTHDK
 6kY88C656o9LiSIVOaUUuoZpNnhl5hk=
X-Proofpoint-ORIG-GUID: 8kAgtAJxx-_QHZPtbaNqb4BHGiSXbHZr
X-Authority-Analysis: v=2.4 cv=Ss8Fe/O0 c=1 sm=1 tr=0 ts=6b12fe06 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=jIQo8A4GAAAA:8 a=8AirrxEcAAAA:8 a=itXGO6_W1Kxxb84g26oA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=wPNLvfGTeEIA:10 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: 8kAgtAJxx-_QHZPtbaNqb4BHGiSXbHZr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX88n1wAiZsHbU
 OHSCfewZ9KnxHuWqFhG+dIVKBidr9t7NearyTEdWC2nqUpC136DWJplXbc8QM0dVryuAnSnAcwC
 p+x0aPWP1gtttBDyodG/GMVnJkCibdG4sCw6sQbpl62Wh1OMfE67vyK+PpzLJaiKkUB5s7/NDW9
 quzopp8XcFuxPUxXjBCsx1qhDhep76CU/gQkxySYC0xh6ARsjec/MI0y9N7FHqe4/GgAYtQvQSU
 nfqxP/pOH2Pef/TxvyUgprgvR/s1OYurFcTtdANoubpHlW48fr8/ZLPsWXy6enUNWZ88tPbbEQR
 wo2+1aSkW0J98kBKlJeJ2iGsrCBh7wDMsN6JZ/A70pdnqgYyxtc1QYkEcH17cSSKa/HRHUNGPje
 8ohFWkekp1f10tWKBU4wiJUCAAORgv0XKTiBve1jlwq+FRaeM2H0PR76sPp2NQaNwCJrxI2hIdq
 qw/5YTo8ubngqo/Pe9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 spamscore=0 bulkscore=0
 phishscore=0 adultscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040071

Select the sysdev and clamp num_hc_interrupters after all properties
are read, so they can follow values overridden by glue drivers in a
following change. Move the clamp to dwc3_check_params().

No functional change.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 Changes in v2:
 - Collect tag

 drivers/usb/dwc3/core.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index c061f31d4c55..8901ca3a6d19 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1795,12 +1795,6 @@ static void dwc3_get_properties(struct dwc3 *dwc)
=20
 	dwc->sysdev_is_parent =3D device_property_read_bool(dev,
 				"linux,sysdev_is_parent");
-	if (dwc->sysdev_is_parent)
-		dwc->sysdev =3D dwc->dev->parent;
-	else
-		dwc->sysdev =3D dwc->dev;
-
-	dwc->sys_wakeup =3D device_may_wakeup(dwc->sysdev);
=20
 	dwc->has_lpm_erratum =3D device_property_read_bool(dev,
 				"snps,has-lpm-erratum");
@@ -1836,9 +1830,6 @@ static void dwc3_get_properties(struct dwc3 *dwc)
 				&tx_max_burst_prd);
 	device_property_read_u16(dev, "num-hc-interrupters",
 				 &num_hc_interrupters);
-	/* DWC3 core allowed to have a max of 8 interrupters */
-	if (num_hc_interrupters > 8)
-		num_hc_interrupters =3D 8;
=20
 	dwc->do_fifo_resize =3D device_property_read_bool(dev,
 							"tx-fifo-resize");
@@ -2035,6 +2026,10 @@ static void dwc3_check_params(struct dwc3 *dwc)
 			break;
 		}
 	}
+
+	/* DWC3 core allowed to have a max of 8 interrupters */
+	if (dwc->num_hc_interrupters > 8)
+		dwc->num_hc_interrupters =3D 8;
 }
=20
 static struct extcon_dev *dwc3_get_extcon(struct dwc3 *dwc)
@@ -2349,9 +2344,15 @@ int dwc3_core_probe(const struct dwc3_probe_data *da=
ta)
 	dwc->regs_size	=3D resource_size(&dwc_res);
=20
 	dwc3_get_properties(dwc);
-
 	dwc3_get_software_properties(dwc, &data->properties);
=20
+	if (dwc->sysdev_is_parent)
+		dwc->sysdev =3D dwc->dev->parent;
+	else
+		dwc->sysdev =3D dwc->dev;
+
+	dwc->sys_wakeup =3D device_may_wakeup(dwc->sysdev);
+
 	spin_lock_init(&dwc->lock);
=20
 	dwc3_get_usb_power_supply(dwc);
--=20
2.53.0
