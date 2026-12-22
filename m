Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797901307;
	b=LrPdI0ASTm9nTl8o2W4Vj4nz149nu2yGkemkGb7BNhWFDsUmLTDdsZBrJjzAwWa7qQLL
	 /YgY5Qjqy58YCa3rmHE4hbgroB+M6j8iWkK/dUqXSroFeV9sJ6P7XTAd/qsMu2kWR0LaN
	 fKyRkH2kyOx4AV0iNPpSUOI0A4HniRz0/J71WHObfrGo19QCAFVgWX2EYWNK1LJST/vSO
	 v7w/iplczXC2u5J87CO3hAfZSmtJlDjbztu/414Shch6VkHF/MudJjQGsxIphTOBAAb4p
	 mUcBTYdM+COiVAdj5yHXLBtFzMjKxxz/g3i6pLVL4eafZP/OJAVA/uIdAFH8F9NbDCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901307;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iIxQLvtYj+25/pXgjj4rsz5H/B6JZz1gYrx1uZTvMIA=;
	b=u4lChOmNedpxpLoIclf6paUhPUKvUir/qMajBmh8AqmWfEu7yht2kn2gUO3S/r0Yfz5G
	 XV5Dio88lh86guJivXX7Jj7TuNuj7nuaII2HhuOxdVh+BH3yRtqeDOp3cdSCQsasX4jSO
	 ACk48pWKhEB5Twc9elF1opFD6+lzzf9H+O+V+h5zAvq5Dq1qdpbOA9DkDqTpYC/UjH0vB
	 vW9Rxs7LX/O4KwSOXghv/iC2Y5NicA1mngwODkZUpXeqtnWyAorJdEvK7FnzRCoU9zWPr
	 7KG6gvKlHykTTB/fyTlp0UeWLDmdzZUn6SfT4tzPmXS8hCP3163HHvVIDgaYWsxyPHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vKxF1Coo;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="foU/6KWW";
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b="p/fofk6X";
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76747606A33C;
	Tue, 22 Dec 2026 01:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76747606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vKxF1Coo;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=foU/6KWW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=p/fofk6X
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0nK4o495722;
	Mon, 21 Dec 2026 17:01:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=iIxQLvtYj+25/pXgjj4rsz5H/B6JZz1gYrx1uZTvMIA=; b=
	vKxF1CooCAXUtZkGuUiURZdshdBuIfBrIXR2FZn6IeO6//eOgJfo+efUV1Z2N0D7
	DwUXrlypmE4CgqUgK9iMeA8hYjcSkY4KE0SzhxJNcGZPKbNSPhfdYJ+f5dpAUlrh
	BDMjyEj8fOJ92vkLnYgYzGFBk6QzJu7VgwDEhEDcjVLmx5kFf2jIZRQabPaCSPjy
	JZddZcKCIPP5w5e2bNeZZoEiv2QtPU4QGk+WRF0CKW55HKtImRkpqzHliDjzMGss
	TPvd1Ot42/wVqcPYLVWV+yYAB99k2pmrCOSjlkdRzLzqNEx9pEg1n3ccP2Y33arW
	hwuKRwEBdkDFa1SWdBJQMQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jq7km2qgk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797901287; bh=iIxQLvtYj+25/pXgjj4rsz5H/B6JZz1gYrx1uZTvMIA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=foU/6KWWvdbyuZMy3aUslt0oL8OMX3pBBHqim3yfgVOknRDmI7SFNg2OBGi10ZbqD
	 zmcd0Xni9wKMVymibGIDpwn6E3YOUgsxAiZaRQMhHlW7538Qfyrpjdz6UiTUR+4Wts
	 ORh5Zue1Cd6KoT2P0woAQiz1lYlKwFgpd39+tXT5BAvn4p9DeKdfZoaHTklGRRRZoc
	 FnDZpCbdr8gsAdoDfvkwsTinnpweAzLJecmn0iGtV0xUO8gaYAL965aJXRvGKjWI47
	 Fjabrks69DLlEMrDzoSwQLDIhbewpsezATLmXk6qPZNcGJ7mr60aMuwE8xCAMfrIVH
	 xXPF20MlKSf7Q==
Received: from mailhost.synopsys.com (badc-mailhost3.synopsys.com [10.192.0.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id E62B3401A0;
	Tue, 22 Dec 2026 01:01:26 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 678B0A00A9;
	Tue, 22 Dec 2026 01:01:26 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=p/fofk6X;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00306.outbound.protection.outlook.com [40.93.13.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 6C9E54010D;
	Tue, 22 Dec 2026 01:01:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jOllixu4fUQ/PtDg4LEpjBJPMzifdVbM5JClgePYuL4UCRRqv3yK7SVmlaqQWJUZ0jJhmti/Crciglbu1txLW+0TFd5PNGIt8CuOepyNWgFdGlvK+Inve0FgDNFQCIYshRFREMdphokqGA4jrq1M6siKldxGB+EC64iGb4kVmDkrUuqtrzdQBDWmk2uJvsQ6H/uxtv9TBC3GC4sDdU51waU+zlth95iUlYRe0MnE8mNGZPeW+sa/9z85QN8NavGXilps8vGzY8pBB6fNjPreI77zM8KV/mQB9+9MkyPrixPSZZl9rGhS9u0EL7w27pMz/PLrDV6rp+tQpnsPpIObiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iIxQLvtYj+25/pXgjj4rsz5H/B6JZz1gYrx1uZTvMIA=;
 b=JyODkXBIqueaeYrU6rxMB43nD1xSHWQaWUL8hhiksAs/yEjhLziVrJnqX47AnAfh1rZwt+zIlvp+uRWPNJlu8Rav0yjzHcCYL5QYbfzxgnLYN9mKgkfmoJfumTzZ7PCdlLU0naNxMPxsx5ZiHtQi+X74mNHKung3NLRnpvVysTY81yraX5mOS9PveQwTLAzUp6CK2RRCiq9T+5Orb/IZ37qmR6seK/FiFqminfcQLrfw9JKwVUbuvJLsGiAGdbseTiyaFZ9r2a6C20p/Mjh1zCGDZG1UcG6VfhzTgTiY7ZnX4RDOLjTzTl5DHzrH/xYWOJRCUugOTwCLTy6GV/Gz8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iIxQLvtYj+25/pXgjj4rsz5H/B6JZz1gYrx1uZTvMIA=;
 b=p/fofk6XDHXGr0AzA22xM4IJA+mN8pcXaZ6aus8fLB3iBfhHdrB0arBxjSDDVkRp7iu5v2qaiC/NgTUIKWfQUpIfmR3ySy98KabeHX6DW8xD7w6Au6dSbtJGZbcDiDlvVwxDHHtjjixN/VVxP6goc/sNmYD0zkT/gr7qrghxTuI=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by DM4PR12MB7504.namprd12.prod.outlook.com (2603:10b6:8:110::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 01:01:15 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 01:01:15 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: "Adam W. Willis" <return.of.octobot@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "konradybcio@kernel.org" <konradybcio@kernel.org>,
        "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with
 suspend
Thread-Topic: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with
 suspend
Thread-Index: AQHdi2TRCcPVFLCGwEqidk6QGO46tbdbtxEAgAAE6wCAB9cZgIACjDMAgAIpz4A=
Date: Tue, 22 Dec 2026 01:01:15 +0000
Message-ID: <aynHbYC_dRdC8vL6@vbox>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com>
 <sashiko-outbox-267555@kernel.org>
 <20261214012104.2171729-1-return.of.octobot@gmail.com>
 <ayXH88Zg_cQZXG-z@vbox> <20261220155904.546259-1-return.of.octobot@gmail.com>
In-Reply-To: <20261220155904.546259-1-return.of.octobot@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|DM4PR12MB7504:EE_
x-ms-office365-filtering-correlation-id: afc89d2e-c8ef-4615-4304-08df5fc7143b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|38070700021|261028144727099003|261022075727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 mQcbP2gHBLYtCt92r3grgHjn06EWPgXNGE9v0ZpP7IOBRV5ZbT7xNALeHBX0qwz3JM8a9ZoQ/PEivbN3PsTMLBnK4WG/Ws2sfuLn1xG02TVYX8FTqLlUmVYR854BxXSUh3YwRR2IRjorICfR3X1aDW9KpszTEwGtL8WxMM/jDHMa8Osce03E861R+mETx4SSm/PJlG71BTNoiWALRTS4TtpbQBa/53J8Qd2A6S7pSvXFqHnvIRkxudQPHEAXNTvynPaK2ALA9UKSgwXxPEh3iDAteVJNDxEldzmrxSlB46SMLIQSrobukjLEvn2itwqHxkp6gUxQlEic/whooTUaPT3B5yWEN3/mqkg2hx5WRmGexSW02rj5X5qWm9uvJMjDD7T54a+jWWitE4YQDOy53LcnbEbzckjmoH8ckvmbIuCadi+0lpgwK7tonbcmcgks4J8/pH+EBKrfve1w4FaSCiz5+OQUXTt3H7VeYcXFjOv5lST/evK1UdnqAabsLTQ1ghOqfS/nxQays4ByrB74J7lziKGDWU+R83wr+9Ti+yiHb/AE1FLG1Oxpxqn6PtNQA3vv+9zl+Csg+msdvQoPMhIwXlpFh8UVoLwbNJAEilCXbvykgXK9gZXXztywBQxARxKeRrMaVAvNOsamx11e2TDiPlD1k8yzotYSdmg1kRRaTnUgYgfZCHBg18ArZrYKTRIe7RuYMVYXrdMjN0yOH/clvTQXXLl7kTGw2YIbEl8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(38070700021)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WC9OOVE2UkUvNk9LWnhHMGt2VG9yRWhoSmxaWVlMODlUYkJoVnlJMVZMeExu?=
 =?utf-8?B?L2NWN3d1NzRtSElWbFRGeFl3RnY5Rmd5NDVzUHRhSE1kbFRqT1lKQ21kNGNu?=
 =?utf-8?B?ajRtRWlFV0NxRklVNThKVzZHaGlUdDV2bVQvdWlqOGFZRDJrblp4dUdqNTcw?=
 =?utf-8?B?UFU5TTlrc0VmNURTcG9NbVlhUG1NNEVFK1RvOHN4R1JQRkZNb0hqeFVzVjJ0?=
 =?utf-8?B?dGpHQjZNUU9WYVJydjZ3cnBRenJzSStQY0ROSG1KbGg0TEE3N3laNEFFc2ox?=
 =?utf-8?B?Z2ZnQllnbkpSTk5TRG8rb2hLSWFVWTVSODNmWHdYZHRJTVVxV21TcXRoZ1ds?=
 =?utf-8?B?ZGVHV3NtMUI5VEFEeEoyMWt0NkVrMDdGMG9sRTExNUcyY3ZGTzBpd0NibnBK?=
 =?utf-8?B?MVoyanZreldJdTdwQmJWR09xMVBsL044NjNBQUtsM0Z1NEdXZW9ielQvejFO?=
 =?utf-8?B?MFhRT0czM2VkNDZzQ2JveHpUMUFvdGNxTmpoUDZTZGE3Q21vbFJUaGQ2SU50?=
 =?utf-8?B?dERsR2Q1YjdvM1J6eXEwcFdlQTBIa0JIWnJYZVJYSG9SV291dFpZbnRyZXE5?=
 =?utf-8?B?U3JZRnRnaDlHQmkyVkt2RDg1ODFaYXkyNE9tYW8rT1haby83eTZKTktRUEN0?=
 =?utf-8?B?TFFyUXU4NW5FTjUzT01Zc09uY3Q1WVREbmhrckRXT2x3eTl6VklTVWY0bnNE?=
 =?utf-8?B?M1pYMzRYUVhPemIveCtnOTJFemVUNm1rc2haUm9Pa3ozeVVPYmNqdTd4L0tS?=
 =?utf-8?B?eElrQUxTL1FvNnBNVWp3Y3pzdzgrN0FEQ28vWWJablRZN2liaTltWmk0SGRw?=
 =?utf-8?B?Um1sNWJvQi8weFo1TXVKalNuc294NGwwNE9veVdyaWFaMmVNaG1ZOXArSE9o?=
 =?utf-8?B?QXFlb3FSMTM5RENCQXhOVW9hMWNobDhsR2RjdFFhaklLMFFRYUdSWEI2SjhO?=
 =?utf-8?B?Q2l5MDN5MTBBNG9QMFkyM3FaMFhHQnFKMkVjYmVjR2VPcTQvZ0t5enh6VW8v?=
 =?utf-8?B?eVVlUXcxdDh1Qnk2eUpQQ2ZYRk96TVcrSVplWkUwcEczYXhLYVZvOFgwSTIw?=
 =?utf-8?B?eE1GVklndkQ0b3pYczd5YU85NTFFMDV6WWRRcE5WZ2FnZStDTThON1NEcUFB?=
 =?utf-8?B?SnROQTVMMzErWVlrZ2xncWpXMzlEd0tEWXFIc2JUSGRDb2w1M0lDZ3phWGZQ?=
 =?utf-8?B?OXkzUVJ1U1BJb1NkSElRYy9JZUpLczB1SG93VUxDSXNLeC9nd1Jod09mUUJJ?=
 =?utf-8?B?bkVZbVNaQy9RTi8zM1lEY3A3VkNqd2txTGs0Z1RVZDBzaFNSTVgvdUVwSGgv?=
 =?utf-8?B?MW9mYzAreG1oTUtjRlpNNFJHakxVUzJjWkxPNEQvQnNwZG12TXBMaEpPVXBE?=
 =?utf-8?B?Q3ZnbFdnQzdBcnErZnVQNkdJUVRtOU9HSjBYNGxRL1pUdTZpQTlodVlvdlYr?=
 =?utf-8?B?QmJaWVVwVy9NaE9sajFWdk5hTys0K0lrRU5teTRFVGE2Q2IzbDVmMXFKLzhh?=
 =?utf-8?B?bWhsZGpRVTRHcGY4VjY0M3VTNURJUndLQWRYZ3V4cng0Q3pQcHVHUkhVaFhZ?=
 =?utf-8?B?UmRMOUF6cC8wT2dqNXB6c21ZcGFWejhEVVAxeUJNNmVmZnU1NUdNbFIva0FJ?=
 =?utf-8?B?ZWNxanlERjhKOWtCUUxFZC9ZWFlBbTlvYXIzakg5dUZidW02VnVMZ2FUai9x?=
 =?utf-8?B?emlEM1dTVGF0QjR2YzB5bWJaSU1TdHhxQVBUK090UStGQ3lzSTJ5RTNPZFMy?=
 =?utf-8?B?YlRrQnBnaG9zVFM5cUtzRERaRHB3emE5VEUyVGNoWWNIM1FVWkMzUURFaDRs?=
 =?utf-8?B?YU9KSFdLdGlCeHR6TTJhVnQva09xbXRETmZmNkRsenBnVC8vWHJEeGRYZEFR?=
 =?utf-8?B?ejMxaTYyNWJnZEFIVDJnN1Q2R3BYc0VTN0RCM0JJd2Jua1RLbWVoajN6cVFo?=
 =?utf-8?B?WGQyVXNnUXNrcnB6R1pTS1JmZHZXZ05FNGlNZ21tcnBheGVING0wNGJ2dHVh?=
 =?utf-8?B?RXIzV0FSUHlyT0F1MGkyRDU3aVNjTEJpZ0h2MjNRcnE3T0l5U1hQSHV6K1ow?=
 =?utf-8?B?NWU1aTJwY3h1SkhhU2RtNkJYOXJqdUFySkUrazA3WDNydEZwNXh3SEU2VE83?=
 =?utf-8?B?L2lGcFpOd1BaY21RdUp1U2JYaHpSNmVrbmpySTlnMHFqejNIZUorRlM4TXZ2?=
 =?utf-8?B?UWE3Ty9Ud2g4RFdjSDVTKzAzeUEreGlTblVScXYyYkNRMEVvVUcvcUl1ZEpZ?=
 =?utf-8?B?ZVE1em1ib1FnZURVczNKdnRKVmJrVDEweDdYTlAxb2Fxd1VYcnhRaG5HY1RG?=
 =?utf-8?B?UGlnMVRySWF6ZFBmQWVSM0hVMlc0TjNMWGZEUThRV2k4TWNOKzZGQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5C9179224927C54EB2422677F6871CB3@namprd12.prod.outlook.com>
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
	LQOPmf0ciIXItR6Yx/elHznqMOna+dr4BTQ8QIjU1PiHaAXJUZvmdCLfBpJfFDnsNTrMTDgvI0/kaEPatRQ6oE40r52iNv8tVM+JTpAj9CqLHUyP4w31MHijFzZE+Qg4UTIGF/zEriRL0Aptj0k7b+zLquXuuLwrWhIYawVDd7Sdf1+byK//FswVnEvk/V2pf6QUZvUYIvOBhbjELIUYnwEYJ7equ71ligTmo8EIw57U1ROtSCFZlZ1bM0Gc6f73EkyGV/rGLIfNls/OlrmGGu/Ko44TntVeqfMyYRd3pu8tJ9KOPOzcFqvTKUkmff2ex3t0Lz2D17DrdopylThDhA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	MoJzzyM6g9P+hCuRKBbmLbqbS1HKAk6es/h4G5IDA5fmWtZ0JWXVGkIXGg3pAmPHfGnOvlGK31Ae2s1cNxQVVc8i8NXUyNcEjoOdSWfvK2JIsqrhb+RBqd6DanpDGZ5FyBt+wRERejK4vjhVK7rl2n4Ha5h36CP6326ELnoVqwnJgD3+zYygPrz58z9it9ZpQF3qyyF4x1qRK/4ARSFwMPaveppB40JEdpMAKeKHIhP9+LvOU5EGX/IQ38YFEQYorRSl/vlB/bnew6asJOZ1SHF/BatBMy7r+FVzjHhwnrUGc39nauk3v1NDfmrc2toPFXzdfzLJSgTsyk9dBnTonCbay7qLbwh0b5aF74es7A4PiMd/I8uT3gHLCQwoF5lIxpGeDJeVVW34kEranQt4GTzyUkiK5KXSAxYKHfL6CIRboKE1BcwburnVi7sl6NlCsFg4zEYFqaqFL0XkuteOMTeAW7AK8gezr9gr6PZ3iasvVPVPDu+B++41Zgu72Nri7/9zliq91VssjjaQjA8EQ1VwPahxoNx/8hOkeVmAEt+ZIQrik8mR3WgB+nsJ/FebL3E+vnnKFrmgqMzKz07DhEznQORU7laKvNFjzuQhUp7ekljb9qaPXufQ3Hjs1Dxnnj6g3IrnjLsuBfC7uHc9Bw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afc89d2e-c8ef-4615-4304-08df5fc7143b
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 01:01:15.1985
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tsf0JoU15RrP39KCGg7mNdoETETfSrirFMZ4ZQvlXFHfIsZzpNjmSeMgBIYtHOYl8SZWjP2lp095kq5+LuqDlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7504
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMyBTYWx0ZWRfX3gGrvtc8xsTa
 rdFhvpoqD6M/LA5MlBQ2qcrYp/DkpJLZ9CkOZFPlmiPqB3irK20SAAzx4gF2+iLAX02Yvr9pIwC
 HWOFmeI2JZdJuT+5twMieNGYkO8Sc2nnQQkYkFGCF/Ql7ZSiDV9TgVgByKwmXmvF+WvjTY9pGXS
 V4CI3+aWkWSosWUQ1tipugITMvMJ25gwBouu3MKG4oGome7rtpo1ZWPZlw+WlODST1EeYIXYJkw
 s4hNjwgKg6FnNgQiOt4hkU2FqyvOXtEuL+OrE9y7F9JwrGhoUnl+vFYEC8ExCobzMmu5SWbWTYb
 06WC3yyN2vNfb40mxO2+MM6I/FqWK6TODsjvg/oja5G+gTiYlYaJCiJQ5ILLeUbvSMnmT4zcUIe
 v0d+IEwT2wqHhXdvkip2LQHzG+C/CvEoh0K7dAeBlWkTx9jWUqTx2RxIPPM0FRO8065g5FQ+ko/
 PW4QUKHiwUlYKBUtbqw==
X-Authority-Analysis: v=2.4 cv=PMSaavqC c=1 sm=1 tr=0 ts=6b29cbe8 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22
 a=10RK1w_mJJ3GxfgSNwIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: JNaNDWAufxrfI1twp0_D60nxIgkDsFW-
X-Proofpoint-ORIG-GUID: JNaNDWAufxrfI1twp0_D60nxIgkDsFW-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMyBTYWx0ZWRfX/fJbXhvTfEar
 IFAQmvQQNW5K2TaVwo8NLhD0B93khpDAGkq+8zS2OGoJNUN5yAxicV2lKEF/eSA0XZjxN3jaXSu
 a+2LeCqeCeSTKZaNmx9B4OZYa+esI4s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 clxscore=1015 lowpriorityscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612220003

T24gU3VuLCBEZWMgMjAsIDIwMjYsIEFkYW0gVy4gV2lsbGlzIHdyb3RlOg0KPiBPbiBTYXQsIERl
YyAxOSwgMjAyNiBhdCAwMTowNDo0N0FNICswMDAwLCBUaGluaCBOZ3V5ZW4gd3JvdGU6DQo+ID4g
UGxlYXNlIGhvbGQgb2ZmIG9uIHYzLiBJIHRoaW5rIHRoZSB3aG9sZSByZWNvdmVyeSBmbG93IG5l
ZWRzIHJld29yaw0KPiA+IHJhdGhlciB0aGFuIG1vcmUgbG9ja2luZy4gQ291bGQgeW91IGdpdmUg
dGhlIGRpZmYgYmVsb3cgYSB0cnkgd2l0aCB5b3VyDQo+ID4gc2V0dXAgb24gdG9wIG9mIEdyZWcn
cyB1c2ItdGVzdGluZz8NCj4gDQo+IFRlc3RlZCwgd2l0aCBvbmUgY2F2ZWF0OiB0aGUgcGhvbmUg
Y2FuJ3QgYm9vdCB1c2ItdGVzdGluZywgc28gSSBwb3J0ZWQgdGhlDQo+IGRpZmYgdG8gaXRzIDYu
MTIuMTIyIGtlcm5lbCAod2l0aCBHb29nbGUncyBvdXQtb2YtdHJlZSBkd2MzLWdvb2dsZSBnbHVl
KSBpbg0KPiBwbGFjZSBvZiBteSBwYXRjaC4gVHdvIGh1bmtzIG5lZWRlZCB0aGVpciBjb250ZXh0
IGFkanVzdGVkOyB0aGUgY2hhbmdlZA0KPiBsaW5lcyBhcmUgeW91cnMuDQo+IA0KPiBTYW1lIHRl
c3QgYXMgYmVmb3JlOiBVU0IgZGF0YSB0b2dnbGVkIG9mZiBhbmQgb24gdGhyb3VnaCB0aGUgcm9s
ZSBzd2l0Y2gsDQo+IHdpdGggYWRiIHRyYWZmaWMgYm90aCB3YXlzIGFuZCBDUFUgbG9hZC4gNzUg
Y3ljbGVzLCAxMCBvZiB3aGljaCBoaXQgdGhlIEVuZA0KPiBUcmFuc2ZlciB0aW1lb3V0LiBObyBy
ZXNldCwgYW5kIHRoZSBnYWRnZXQgZW51bWVyYXRlZCBub3JtYWxseSBhZnRlciBldmVyeQ0KPiBv
bmUgb2YgdGhlbS4gQWxsIHRlbiBsb29rIGxpa2UgdGhpczoNCj4gDQo+ICAgWyA3MTc5Ljg4MzIz
N10gZHdjMy1nb29nbGUgYTIwMDAwMC51c2IzOiBfZHdjM19nb29nbGVfc2V0X3JvbGUgbm9uZQ0K
PiAgIFsgNzE3OS44ODU0OTZdIGR3YzMgYTIxMDAwMC5kd2MzOiBlbmQgdHJhbnNmZXIgZmFpbGVk
OiAtMTEwDQo+ICAgWyA3MTc5Ljg4ODY0OV0gZHdjMyBhMjEwMDAwLmR3YzM6IGVuZCB0cmFuc2Zl
ciBmYWlsZWQ6IC0xMTANCj4gICBbIDcxODMuMjQxNDYwXSBkd2MzIGEyMTAwMDAuZHdjMzogVW5h
YmxlIHRvIHJlY292ZXIgdGhlIGNvbnRyb2xsZXINCj4gICBbIDcxODMuMjg4OTMwXSBnb29nbGVf
dXNiX3BoeSBhMWJhMDAwLnVzYl9waHk6IEdvb2dsZSBQSFkgdGVhcmRvd24NCj4gICBbIDcxODMu
Mjg5NzQwXSBkd2MzLWdvb2dsZSBhMjAwMDAwLnVzYjM6IERpc2FibGluZyBVU0IgdG9wIHBvd2Vy
DQo+IA0KPiBTbyB0aGUgY29udHJvbGxlciBzdGF5cyBwb3dlcmVkIHVudGlsIHRoZSB3b3JrIGlz
IGRvbmUsIGFuZCBhIGZhaWxlZA0KPiByZWNvdmVyeSBubyBsb25nZXIgbGVhdmVzIHRoZSBnYWRn
ZXQgZGVhZC4gVGhhdCBjb3ZlcnMgYm90aCBmYWlsdXJlcyBJDQo+IHJlcG9ydGVkLg0KPiANCj4g
VHdvIG9ic2VydmF0aW9uczoNCj4gDQo+IC0gVGhlIHdvcmsgcmFuIGluIGFsbCB0ZW4gY2FzZXMs
IHNvIG9uIHRoaXMgcGF0aCB0aGUgdGltZW91dCBpcyByYWlzZWQNCj4gICBvdXRzaWRlIHRoZSB3
aW5kb3cgd2hlcmUgc3RvcHBpbmcgaXMgc2V0LiBFYWNoIG9uZSBzdGlsbCBzcGVuZHMgYWJvdXQN
Cj4gICAzLjM1IHMgcG9sbGluZyBEU1RTLkRFVkNUUkxITFQgd2l0aCB0aGUgaG9zdCBnb25lIGJl
Zm9yZSBpdCBnaXZlcyB1cC4NCj4gDQo+IC0gVGhlIHBob25lJ3Mgc2NyZWVuIHdhcyBvZmYgdGhp
cyB0aW1lLCBzbyBpdCBhbHNvIGVudGVyZWQgc3lzdGVtIHN1c3BlbmQNCj4gICBpbiBtYW55IG9m
IHRoZSBkYXRhLW9mZiB3aW5kb3dzLCBvbmNlIDIuOCBzIGFmdGVyIGEgdGltZW91dCB3aGlsZSB0
aGUNCj4gICByZWNvdmVyeSB3YXMgc3RpbGwgcnVubmluZy4gTm8gcHJvYmxlbXMgdGhlcmUuIEl0
IGlzIGFsc28gd2h5IHRoZSBydW4NCj4gICBlbmRlZCBhdCA3NSBvZiB0aGUgcGxhbm5lZCAxNTAg
Y3ljbGVzOiBteSB0ZXN0IGxvb3Agc3RhbGxzIHdoaWxlIHRoZQ0KPiAgIHBob25lIGlzIHN1c3Bl
bmRlZCwgYW5kIHRoZSBob3N0IHNpZGUgZ2F2ZSB1cCB3YWl0aW5nLg0KPiANCj4gSSBjYW4gcmVy
dW4gdGhpcyBvciB0ZXN0IGEgZm9sbG93LXVwIGlmIHRoYXQgaGVscHMuDQo+IA0KDQpUaGFua3Mg
Zm9yIHRlc3RpbmcuIEdvb2QgdG8gaGVhciB0aGF0IHRoZSByZXNldCBpcyBnb25lIGFuZCB0aGUg
Z2FkZ2V0DQpjb21lcyBiYWNrLiBUaGUga2VybmVsIHlvdSB1c2UgaXMgcXVpdGUgb2xkLiBOb3Qg
c3VyZSBpZiBhbGwgdGhlIEVuZA0KVHJhbnNmZXIgZml4ZXMgbWF5IGJlIGJhY2twb3J0ZWQuIENh
biB5b3UgY2hlY2sgaWYgdGhlIGZvbGxvd2luZyBjaGFuZ2VzDQphcmUgaW4geW91ciBrZXJuZWwg
YW5kIGJhY2twb3J0IGFueSB0aGF0IGFyZSBtaXNzaW5nPw0KDQo1ZWIxMWIxNjQ3YjAgKCJ1c2I6
IGR3YzM6IGdhZGdldDogUmVqZWN0IHJlcXVlc3RzIHRvIGEgZGlzYWJsZWQgZW5kcG9pbnQiKQ0K
YWY5MWM2MzIyZTYzICgidXNiOiBkd2MzOiBnYWRnZXQ6IFRyYWNrIGEgdGltZWQgb3V0IEVuZCBU
cmFuc2ZlciIpDQpmMmJkMjBmOTJhN2QgKCJ1c2I6IGR3YzM6IGdhZGdldDogQ2xlYXIgZGVsYXll
ZCBzdG9wIG9uIEVuZCBUcmFuc2ZlciBjb21wbGV0aW9uIikNCmU2MTZkOTFlMDI4OCAoInVzYjog
ZHdjMzogZ2FkZ2V0OiBJc3N1ZSBuby1vcCBTdGFydCBUcmFuc2ZlciBvbmx5IGZvciBzdHJlYW0g
ZW5kcG9pbnRzIikNCjEzMzg0MTBjMjFhNSAoInVzYjogZHdjMzogZ2FkZ2V0OiBXYWl0IGZvciBF
bmQgVHJhbnNmZXIgY29tcGxldGlvbiBvbiBlcCBkaXNhYmxlIikNCjdjOWJjMTM0ZTViMyAoInVz
YjogZHdjMzogZ2FkZ2V0OiBSZXNldCBlbmRwb2ludCBmbGFncyBvbiBjb250cm9sbGVyIHN0YXJ0
IikNCmI1OGU2MjAwNDUwZCAoInVzYjogZHdjMzogY2xlYXIgZm9yY2VSTSB3aGVuIGlzc3Vpbmcg
RW5kVHJhbnNmZXIiKQ0KMDEwMzgyOTM3ZmI2ICgidXNiOiBkd2MzOiBydW4gZ2FkZ2V0IGRpc2Nv
bm5lY3QgZnJvbSBzbGVlcGFibGUgc3VzcGVuZCBjb250ZXh0IikNCjU4NTc3MTE4Y2M3YyAoInVz
YjogZHdjMzogSWdub3JlIGxhdGUgeGZlck5vdFJlYWR5IGV2ZW50IHRvIHByZXZlbnQgaGFsdCB0
aW1lb3V0IikNCmQzYThjMjg0MjZmYyAoInVzYjogZHdjMzogRml4IHRpbWVvdXQgaXNzdWUgZHVy
aW5nIGNvbnRyb2xsZXIgZW50ZXIvZXhpdCBmcm9tIGhhbHQgc3RhdGUiKQ0KDQpUaGVuIHBsZWFz
ZSByZXJ1biB0aGUgc2FtZSB0ZXN0LiBJZiB0aGUgRW5kIFRyYW5zZmVyIHRpbWVvdXQgc3RpbGwg
c2hvd3MNCnVwLCBwbGVhc2UgY2FwdHVyZSB0aGUgZHdjMyB0cmFjZXBvaW50cyBhcm91bmQgaXQg
YW5kIGxldCBtZSBrbm93IHRoZQ0KY29udHJvbGxlciB2ZXJzaW9uIChEV0MzX0dTTlBTSUQsIERX
QzNfVkVSX05VTUJFUiwgRFdDM19WRVJfVFlQRSkuDQoNClRoYW5rcywNClRoaW5oDQoNCnBzLiBJ
J2xsIGJlIG9mZiBmb3IgdGhlIGhvbGlkYXlzIGFuZCBiYWNrIG9uIEphbiA0LiBJJ2xsIGZvbGxv
dyB1cCB0aGVuLg==
