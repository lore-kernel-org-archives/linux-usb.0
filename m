Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795631;
	b=LJ8ZVMzYqO8XEycBneryumFONtCRa/9FsNChZZq3OyHRi69239P2s7bO7HaNhS1NIuxt
	 kp8pryamIHivYCD0tWMJdIZlYk7kKQalGpf0DiPT8MfEAe2abYRDpWXloi3mZbVY7pNO6
	 r8sBy7ws1iaX46tj4rlDw0dv7KpjTZr/THGNd2IYKIE/7FgYEozs6cdFSMCU92FFcDtui
	 g55Ppqs/Kj2Ch+AR2+5C9amYQVp1zUrI9LnlS7r4o4n/PQKK9jr/mLVuL1991QGzPFc2r
	 Xz6kzWwR82O/OvunIkYazLYJVlVPAhtBnOH0OtXHf/i6p66IbCCXhBdPZVHDoeKIgDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=3r57bSixPF5gWbY8126DIls7+dvVlN2iPK3el5RP6Eo=;
	b=hGdaAh+gaCvwruq7YgVywPZ4E7jyLH+lshznQMXMhbjuxsooae31ow4wiOJQjo9ikSNl
	 0jWMR6zMkamjRPfg4Fj9rqYfQ5mJYe5LAsIvc/+LlOb0qrFCam1qK6m+vEe7zQJVsgKX5
	 4vWcfiAzejWDv1tbxXdj7gPrgtg3UtLexcAkXGiLzwx3yyrCMwXeZh5xKHJIKcpiwH9DX
	 euua8iLMRZ7zyWTB5ryLdguES7OCJMvnTbyDXGaFliV/K7PlXRYtUPXX9bKG3UNKmuP5C
	 fGDFkCOcVdLUr2S0iMlSyA0TK4knfwU4et0bhjJ6On56/1jQG4ZbpC8M2ncEHYBwqsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAkJqMip;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F0A606A320;
	Wed,  9 Dec 2026 05:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F0A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAkJqMip
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796795631; x=1828331631;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3r57bSixPF5gWbY8126DIls7+dvVlN2iPK3el5RP6Eo=;
  b=WAkJqMipI1TcZNmfIP1StlD9gdL8SF491hRVIMYwqzCUgaezzGd8K1EZ
   KQtP9tsNhPQgVluzJJPMrr+7BO/+rsY5jgv4y2yCINe7fSwcEbo/n5n0G
   kmJBYUVhLN3C/9RuEnzpFWviBZnnpXhWX5aAYrTMgyGBvTvEjkSfQzfx+
   20tivYYbl4BPmZcBClfmnpEbDJtprftBNEW3BxNlinYM9ARt5O0zyx/A2
   R6K974xdNha3sPDxgnX4PNEkmW9ZcOGl15euSFMQsk7MkVtQ4n8PGsUa5
   VvmcKrOsicM/9/Q8xVL/4kKalQVGe4yxZuU4N0jCgUy7bIlCqOWPSZSPG
   Q==;
X-CSE-ConnectionGUID: 0hc808mERfWZ2UJzdfeVsQ==
X-CSE-MsgGUID: cKTx4qZXTsuUakPwo7Y0Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5776714"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5776714"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:53:44 -0800
X-CSE-ConnectionGUID: apDzlM53RqyFqMznYbyJPg==
X-CSE-MsgGUID: K+gkkv8CT/SfrOh8c18iDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15296710"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:53:43 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:53:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:53:43 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.31) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:53:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxknHu88N5IC/Kdo/3wM9awVl3lX5OfIih4F43JbhIiN0BGukFc18ybG2YJTUMxn7WN/7+qiWvCdhBUvYIHpxJNUb0Fd4R5Md5IlDjg20ix3yHywAPkNRagWn1U73+h7ijy294NIoabqF5Dd7iJbtybi3pPyO9JUvu8btDi4CJj7qBeyVkf6j42ztxBuMBoNtmEEghePyHlWyFLT9VjNiNOYYcS2s4l75enlG/8YzRjrhqJvj5HBGYrB9o29zYs4ponHffclPxh6DZP72uavA1nyHl8A9FAPIiBOehuy7mNoTtCjxwJDOTlq5fcaWBb+JBP09WavPGFw3W/JtJNOsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3r57bSixPF5gWbY8126DIls7+dvVlN2iPK3el5RP6Eo=;
 b=MhnxtFBdtWv262WB+Myej0AtJh0Jlw8DHRXtZtbNjheUdloCrgFtZ/ZNoFM7Z+De4zhm841RSiaBB/KF1aRGOU+NLeozdQLCe+q7DYnRCg1iGqZx6MR3uD6Dzl4JLevfVRwFxYkoYDBeB7E7a0AOqE3RsPhRUB6WhQb1TbAyenAhI6qtOpsT8uzXjeJnYYvIyZal/MSuAUOnPxUb/BgEIwDCj2psxAfWrKBp8RW5x+cjoIOCQLqb3cNMHig/F7W20aEfJ+l6KE1so3Toy4D4qC0F7Xzwx3b3C4ytMvZYh3mNLk5pSXof5EPGIUO21XXp8q9VFMywJtKTRstYCpHrxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH3PPF310D5CFFC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d14) by PH8PR11MB8015.namprd11.prod.outlook.com
 (2603:10b6:510:23b::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:53:39 +0000
Received: from PH3PPF310D5CFFC.namprd11.prod.outlook.com
 ([fe80::80d1:4787:eb82:3171]) by PH3PPF310D5CFFC.namprd11.prod.outlook.com
 ([fe80::80d1:4787:eb82:3171%8]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 05:53:39 +0000
From: "Gao, Jianfeng" <jianfeng.gao@intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Li, Yifan2"
	<yifan2.li@intel.com>
Subject: RE: [PATCH] usb: typec: tipd: mask interrupt across suspend to fix
 IRQ storm
Thread-Topic: [PATCH] usb: typec: tipd: mask interrupt across suspend to fix
 IRQ storm
Thread-Index: AQHdg+s71oQEPerSLk67yd+5LsXPpbdUObHg
Date: Wed, 9 Dec 2026 05:53:39 +0000
Message-ID: <PH3PPF310D5CFFC5E4CF15FE1A9A3F655F58E552@PH3PPF310D5CFFC.namprd11.prod.outlook.com>
References: <20261201084650.3697134-1-jianfeng.gao@intel.com>
 <axKyXwO8yBzy8c5M@black.igk.intel.com>
In-Reply-To: <axKyXwO8yBzy8c5M@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH3PPF310D5CFFC:EE_|PH8PR11MB8015:EE_
x-ms-office365-filtering-correlation-id: a9833664-584a-41e1-0cff-08df55b8c5d2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|10067099003|56012099006|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info: uvyl35pM5Z0nbt7pTiP0FPNaBIX+T8eSHrs99G6s9An6IfomLLls1a7Wo25pMUDV9Xk11sSPEm5Q018Arl5BauJ7koIrrv3xVcHR789ba+FCN5B8ffHUx+sxYXZbct9f+EydIvhoAY9TvGNZlRHuQmTs7R6y/1xHewS8cWDOPOJRjpWsVsF4mWaA4onC6v3O4yKV9gKYK+YHd/zp27RVgbpZMmYRifQYo+oEcznlZmcGI940oMLFT5P1DMeUH7aZ5ZfPIXsSiy43+7hYe+RBgfj1RevA+IDcjscpwcApHuDjJm/v1rsQtLMoXGuyVJMovTVT3/S40OCXPUBHTTsAmMrpjeRAQuICJxe/yebyDMkLnSus9Xu/bLEWp8h1CXNMr0Md2HLVW8n+lrrQIrthaFDVX5SIq+fRhwL6RAwBjageLPF04xDaev7IfLLyrfOyiSrOTnjxXpwMU0Anr4eOGYJtngRovHsfvOUfePLPfvUbjWsHAcHHlyCy3IbHtmwWvSa6VLNFE9X3hj9zrIyhnSM6JlGka+B6KvvmVR5mPZ/H4UTXxt38DnDkhOq6FVNCM6LcDycJLa4OdSirZeE6pPpk3B/6lYrb5gZ3fm9Dg9Vpbfo9px0gtks5PeYItq+1e1nyPS+M8LwACz8qfaPj8j6VLy0N3ZQhPx3l0Q7tfJ1/J1tLHOKH78aZUnAJEV4ZDO0ys3M+4mOauE+yipOX2voge8J+VJPAY+FtleMXrUw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF310D5CFFC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RGg4dzgzY29COG9ZTVJFeXFrQXRFVG83MWdxMVNGNkpwM0l6VjJwSzFPTGtP?=
 =?utf-8?B?OElqK3NjM3FvdVJ1N3h3b2x4Yjc0TjlTeWorWVhsaWJlYS9DOFd6M3NnVEN4?=
 =?utf-8?B?bWdZWVJoaC85QmQxYUhjSklFM2xQTzJBT2lqWkxZSFRyNGVjMEtlWXB4Yy91?=
 =?utf-8?B?bmJrcXR4c0RzalZDK2J6U0lDbWV6ZXZaWVVGRnl5TDY4cFFuS0MxWlpDRE83?=
 =?utf-8?B?aHpVeGJTR2E5eUNPY3hYbUVTWmJFdm81T3NwdmJqNmNneThjWE1uN3FHeVZm?=
 =?utf-8?B?ekRoaUU3QW0wYTd2VFdkd3ozM3ZCTDFqeXdkeVpzV2VtdWtTNmFpNUFjZXY5?=
 =?utf-8?B?WTZ5b3pPTGl3ZDZLclVqUmRXMWhsL1RKN2tpeEc4MjhNaUo2d1N3MFNtcCsv?=
 =?utf-8?B?QzNLY3Q2cmdJVCt3SXdLMVdpcFFBbHNaL3d1Q0l2UU5yT2h5Q01aU1E2TmlU?=
 =?utf-8?B?c0VueFl3ZFhNM010QmltNnViSHNBVzIxZ1pZWTNXM1VPeStBQjNIQ21tQWF1?=
 =?utf-8?B?S1E2MGJzcmhJOVVOMVRLeVJLM1ZKUFNTRng1Mmk4eUJWdjczTGlLYko1amRv?=
 =?utf-8?B?YkllL0prMmZhM1o0a0N6Q0dMSUwwcm9iNm45MmRWUy9UbUplUnduaU1xWG1m?=
 =?utf-8?B?ZFM1VnB0THQzd0R2UjlQWll6elg3S0k4cW1qSitCYzRnNzhFYS9MM2JUZjVa?=
 =?utf-8?B?TFE4TjZDaDVleGE4VDZVVkhlK2Q4UzBtV1paYXhKcFVrenVnR2V4U2k0aWcv?=
 =?utf-8?B?ME51TDVNTm9lUDUzU3ZrdHpucU1lajMyTGdLQkRXcmgrN2RFT2Mxb3VobVQ2?=
 =?utf-8?B?RUtSNTdoYkRPUHJ0VWpnaC9mM1FNWjdpaENyK0JUaVRFZWliajJ0T21lMlJz?=
 =?utf-8?B?L3VGbFlJS0xCZ25keTk2aDNTRGFpNjdTbEJiUnhncDgxZGh5N3NnOW1ZVWtp?=
 =?utf-8?B?ZHI3TWQrcGZzS2d1VU11bThkQjNtZXRDSVg3MDA1aEJQbDlpUHg1aFRYM3ZR?=
 =?utf-8?B?Y0NPY3hoVUc2SE53OTdMREI4eUpERnU2Rkd3UCtzOWV1WTZuVTFIM0VmUTRn?=
 =?utf-8?B?bjNIWTd4ODJjSXhJd1pYOTNxcGR5WVJyL05OWDd4K2hMQmQ0Q2pSMTVQSEFP?=
 =?utf-8?B?UlN4eGtTeEkvVERMNmk4eDRiZSt3N25neTg4QWpCc3Y5OEE1bFBZQlBqeWRo?=
 =?utf-8?B?RllMSXI2aFd1YUJwaVBzK1d0SnRmckUzTVBxMkp6dEZnMTRQNU5RZFp0c2ht?=
 =?utf-8?B?WktaOURMOHN1cjAyZVF3NVFTaHVuVWNPWktsTTJ0bXZKV0hZbUdIVm9kdlB2?=
 =?utf-8?B?MkNvakRHVUlBYkNudnI5RDc0aDJIeTBZTkdzQ3BkQ0V5Z0F5MXQweFZnL292?=
 =?utf-8?B?ZTVOQ1JvcjMvTXROekhIemY3U0NOUVpGZW51OXlFYVNPQlVCQ0QxaEszVUUy?=
 =?utf-8?B?c3QwSHo2VkxoRytnRkx0UXRlQThxRzAyVWdDKzZlM1NkTHR5bFJGamVRUFlO?=
 =?utf-8?B?WVI3bEFLOTRBUWNRMFFvaWUwN3BmUDdHSUtrcFRVOWlZVVZqbmVaYWRub1Nk?=
 =?utf-8?B?eW9ySllORFhVQVZyNkR2dnA2TXFIdXhzOHVLelIzejhqdmplcGxxencvVkt5?=
 =?utf-8?B?NitUTndZa2ZxTUNLMEFpTkRZLzN5RnAzQ2lzZmtsa3ladEZSY0RZQTVza2p1?=
 =?utf-8?B?SEQ5OTJIZk80ZDZBSEVRbWd2WE8zMnllZUJWMWJUUWZUUHl2UVZTRmh0alVW?=
 =?utf-8?B?WGlUZWRJZHJCbGVjczNLa2ZvcVZkV3lTQ3pPY2VaYURIdERxdVNiL0h4aWgy?=
 =?utf-8?B?amRyZmZrTmU2UFo5QkJpVGVhZTJOMWFabXQrWUFDdlAvRmdCZmMzbVJJZVhi?=
 =?utf-8?B?b1VTaFNLQlJUV0ZpZHFzcHRSM3NJUElnYmgyOHlveHJnODE0NTVQRmJHNWN3?=
 =?utf-8?B?UWJ6M2U4aWtWVUY3ZzdmN2F6c2ZadndEVU9DMzJZWHhsa0JJQkJuUU5xN2Zp?=
 =?utf-8?B?aHNhd1RwaDlMVFg1OEdWN1daU21UMzJrYUt1RDZqVWZjZkhiMHo4K1BaRHZo?=
 =?utf-8?B?NDY4ZVNmNGRISUJWY0dkTSs3MHpHS0hWL0lGNCtBeEpwT3ZlV0w0TFZFZUxz?=
 =?utf-8?B?TFpISkxSaVppSE8wVnZuVHVqTXQ0c0h0RXJTN0hmbk9MRTNHMm0yVmhGMGxL?=
 =?utf-8?B?b0lFSkNySzZKL2RJaW5ZMjA1SU9hWWtVV21YVXk5bFgxS2RUeVdCcWdNQW1D?=
 =?utf-8?B?bkJZd3FUVzdDLzByMHlHcUU2cy8xaHl2cCszb2JZSXZSYnNoWkhUY1ZLa0gw?=
 =?utf-8?B?OFYvVmhGenpzYWxUVHRLYVkrdm1jME91UGlMaFd6VmFMUVpDOXhsQT09?=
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
X-Exchange-RoutingPolicyChecked: mjkMkuquczr23thno0g5kdOntKhsVbuOxXWsI+SfMT2tp87oc0jNSRm2izo4hqr0dw94oD2FM4r+tadcIQ9qdi+MtTBpaB1b+MPQI3Rz3MuUYlOkeSbXeqM9bXHeKmudtvz1z08Z5TfTMDjy6U+HCL7eB6oymuYXCDrdI3u4gj46Gc4rNKGmTXSmJe3Y2MAaldwGY5oDncpjs/6befPRrylepYrr5+e4YDS99cZtvIbM8uj1hX6oCYc0e/0B+KVlrjK72nJ1NDoG9ZGrlRdYgQc6WWjz+oE8kXuWBRnm+u1uHLOGIKTe0JMwI0spV/J8pu9xT5SmOJzcnMDjxKw6tA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF310D5CFFC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9833664-584a-41e1-0cff-08df55b8c5d2
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 05:53:39.0882
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6/q42lNkqDkHW8E/bZuM2h9EjI1L9WpzcKEz8GECMomE//0W/HQy0Rd9Mp/bDfC5L4tJZFf5HxlWcdBEXHwFrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB8015
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIZWlra2kgS3JvZ2VydXMgPGhl
aWtraS5rcm9nZXJ1c0BsaW51eC5pbnRlbC5jb20+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIg
NCwgMjAyNiA4OjMwIFBNDQo+IFRvOiBHYW8sIEppYW5mZW5nIDxqaWFuZmVuZy5nYW9AaW50ZWwu
Y29tPg0KPiBDYzogR3JlZyBLcm9haC1IYXJ0bWFuIDxncmVna2hAbGludXhmb3VuZGF0aW9uLm9y
Zz47IGxpbnV4LQ0KPiB1c2JAdmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJuZWxAdmdlci5rZXJu
ZWwub3JnOyBMaSwgWWlmYW4yDQo+IDx5aWZhbjIubGlAaW50ZWwuY29tPg0KPiBTdWJqZWN0OiBS
ZTogW1BBVENIXSB1c2I6IHR5cGVjOiB0aXBkOiBtYXNrIGludGVycnVwdCBhY3Jvc3Mgc3VzcGVu
ZCB0byBmaXggSVJRDQo+IHN0b3JtDQo+IA0KPiBPbiBUdWUsIERlYyAwMSwgMjAyNiBhdCAwNDo0
Njo1MFBNICswODAwLCBqaWFuZmVuZy5nYW9AaW50ZWwuY29tIHdyb3RlOg0KPiA+IEZyb206IEpp
YW5GZW5nIEdhbyA8amlhbmZlbmcuZ2FvQGludGVsLmNvbT4NCj4gPg0KPiA+IFdoZW4gdHBzLT53
YWtldXAgaXMgZmFsc2UsIHRwczY1OTh4X3N1c3BlbmQoKSBsZWZ0IHRoZSBJUlEgZW5hYmxlZA0K
PiA+IGJlY2F1c2UNCj4gPiBkaXNhYmxlX2lycSgpIHdhcyBnYXRlZCBpbnNpZGUgdGhlICJpZiAo
dHBzLT53YWtldXApIiBicmFuY2guDQo+ID4NCj4gPiBEdXJpbmcgaGliZXJuYXRpb24gdGhlIHBh
cmVudCBJMkMgKGRlc2lnbndhcmUpIGFkYXB0ZXIgc3VzcGVuZHMgcmlnaHQNCj4gPiBhZnRlciB0
aGUgY2hpbGQncyBmcmVlemUgY2FsbGJhY2ssIHNvIHdpdGggdGhlIElSUSBzdGlsbCBlbmFibGVk
IGFuZA0KPiA+IHRoZSB0eXBlLUMgbGluZSBzdGlsbCBhc3NlcnRlZCwgdHBzNjU5OHhfaW50ZXJy
dXB0KCkga2VlcHMgcmUtZmlyaW5nLg0KPiA+IEl0cyByZWdpc3RlciByZWFkcyBub3cgZmFpbCB3
aXRoIC1FU0hVVERPV04sIHRoZSBoYW5kbGVyIGJhaWxzIHdpdGgNCj4gPiBldmVudDEvZXZlbnQy
ID09IDAgYW5kIHJldHVybnMgSVJRX05PTkUsIHNvIHRoZSBsaW5lIGlzIG5ldmVyIGFja2VkDQo+
ID4gYW5kIHRoZSBoYW5kbGVyIGxvb3BzLCBmbG9vZGluZyB0aGUgbG9nIHdpdGggImZhaWxlZCB0
byByZWFkIC4uLiINCj4gPiBlcnJvcnMgdW50aWwgdGhlIG5vaXJxIHBoYXNlIGZpbmFsbHkgbWFz
a3MgaW50ZXJydXB0cy4NCj4gPg0KPiA+IE1hc2sgdGhlIGludGVycnVwdCB1bmNvbmRpdGlvbmFs
bHkgaW4gc3VzcGVuZCBhbmQgcmUtZW5hYmxlIGl0IGluDQo+ID4gcmVzdW1lLCBrZWVwaW5nIGVu
YWJsZV9pcnEoKS9kaXNhYmxlX2lycSgpIGJhbGFuY2VkLiBUaGUgd2FrZS1zb3VyY2UNCj4gPiBh
cm1pbmcgc3RheXMgY29uZGl0aW9uYWwgb24gdHBzLT53YWtldXAuDQo+ID4NCj4gPiBGaXhlczog
NDgxNzM1ZDY0Nzk0ICgidXNiOiB0eXBlYzogdGlwZDogU3VwcG9ydCB3YWtldXAiKQ0KPiA+IENj
OiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+ID4gQ28tZGV2ZWxvcGVkLWJ5OiBMaSBZaWZhbiA8
eWlmYW4yLmxpQGludGVsLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBMaSBZaWZhbiA8eWlmYW4y
LmxpQGludGVsLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBKaWFuRmVuZyBHYW8gPGppYW5mZW5n
Lmdhb0BpbnRlbC5jb20+DQo+ID4gVGVzdGVkLWJ5OiBNdW5pcmFoIEl6eWFuaSBNb2hhbW1hZCBB
bWluDQo+ID4gPG11bmlyYWguaXp5YW5pLm1vaGFtbWFkLmFtaW5AaW50ZWwuY29tPg0KPiA+IEFj
a2VkLWJ5OiBIZWlra2kgS3JvZ2VydXMgPGhlaWtraS5rcm9nZXJ1c0BsaW51eC5pbnRlbC5jb20+
DQo+ID4gLS0tDQo+IA0KPiBXaGVyZSBpcyB0aGUgY2hhbmdlbG9nPyBUaGlzIHNob3VsZCBiZSB2
NiBvciB2Ny4NCj4gDQo+IFRoYW5rcywNCg0KU29ycnkgZm9yIHRoZSBjb25mdXNpb24uIE5vdGhp
bmcgY2hhbmdlZC4gSSdtIG5vdCBmYW1pbGlhciB3aXRoIHRoZSB1cHN0cmVhbSBzdGVwcyB5ZXQs
IHNvIEkgcmViYXNlZCBhbmQgdHJpZWQgaXQgYWdhaW4uDQpUaGFua3MNCg0KPiANCj4gPiAgZHJp
dmVycy91c2IvdHlwZWMvdGlwZC9jb3JlLmMgfCAxOCArKysrKysrKysrKysrKy0tLS0NCj4gPiAg
MSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pDQo+ID4NCj4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvdHlwZWMvdGlwZC9jb3JlLmMNCj4gPiBiL2RyaXZl
cnMvdXNiL3R5cGVjL3RpcGQvY29yZS5jIGluZGV4IDAyNTM5Mzc4ZmZlZC4uYWJhMDAwYTM2YTA2
DQo+ID4gMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy91c2IvdHlwZWMvdGlwZC9jb3JlLmMNCj4g
PiArKysgYi9kcml2ZXJzL3VzYi90eXBlYy90aXBkL2NvcmUuYw0KPiA+IEBAIC0xOTczLDEyICsx
OTczLDE5IEBAIHN0YXRpYyBpbnQgX19tYXliZV91bnVzZWQNCj4gdHBzNjU5OHhfc3VzcGVuZChz
dHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4gIAlzdHJ1Y3QgaTJjX2NsaWVudCAqY2xpZW50ID0gdG9f
aTJjX2NsaWVudChkZXYpOw0KPiA+ICAJc3RydWN0IHRwczY1OTh4ICp0cHMgPSBpMmNfZ2V0X2Ns
aWVudGRhdGEoY2xpZW50KTsNCj4gPg0KPiA+IC0JaWYgKHRwcy0+d2FrZXVwKSB7DQo+ID4gKwkv
Kg0KPiA+ICsJICogTWFzayB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgcGFyZW50IEkyQyBjb250
cm9sbGVyIGlzIHN1c3BlbmRlZDoNCj4gPiArCSAqIG90aGVyd2lzZSBhIHN0aWxsLWFzc2VydGVk
IGxldmVsIElSUSBrZWVwcyByZS1lbnRlcmluZyB0aGUgaGFuZGxlciwNCj4gPiArCSAqIHdob3Nl
IHJlZ2lzdGVyIHJlYWRzIHRoZW4gZmFpbCB3aXRoIC1FU0hVVERPV04sIHByb2R1Y2luZyBhbg0K
PiA+ICsJICogaW50ZXJydXB0IHN0b3JtIHVudGlsIHRoZSBub2lycSBwaGFzZSBnbG9iYWxseSBk
aXNhYmxlcyBpbnRlcnJ1cHRzLg0KPiA+ICsJICovDQo+ID4gKwlpZiAoY2xpZW50LT5pcnEpDQo+
ID4gIAkJZGlzYWJsZV9pcnEoY2xpZW50LT5pcnEpOw0KPiA+ICsNCj4gPiArCWlmICh0cHMtPndh
a2V1cCkNCj4gPiAgCQllbmFibGVfaXJxX3dha2UoY2xpZW50LT5pcnEpOw0KPiA+IC0JfSBlbHNl
IGlmICh0cHMtPnJlc2V0KSB7DQo+ID4gKwllbHNlIGlmICh0cHMtPnJlc2V0KQ0KPiA+ICAJCWdw
aW9kX3NldF92YWx1ZV9jYW5zbGVlcCh0cHMtPnJlc2V0LCAxKTsNCj4gPiAtCX0NCj4gPg0KPiA+
ICAJaWYgKCFjbGllbnQtPmlycSkNCj4gPiAgCQljYW5jZWxfZGVsYXllZF93b3JrX3N5bmMoJnRw
cy0+d3FfcG9sbCk7DQo+ID4gQEAgLTIwMDQsMTIgKzIwMTEsMTUgQEAgc3RhdGljIGludCBfX21h
eWJlX3VudXNlZA0KPiA+IHRwczY1OTh4X3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4N
Cj4gPiAgCWlmICh0cHMtPndha2V1cCkgew0KPiA+ICAJCWRpc2FibGVfaXJxX3dha2UoY2xpZW50
LT5pcnEpOw0KPiA+IC0JCWVuYWJsZV9pcnEoY2xpZW50LT5pcnEpOw0KPiA+ICAJfSBlbHNlIGlm
ICh0cHMtPnJlc2V0KSB7DQo+ID4gIAkJZ3Bpb2Rfc2V0X3ZhbHVlX2NhbnNsZWVwKHRwcy0+cmVz
ZXQsIDApOw0KPiA+ICAJCW1zbGVlcChUUFNfU0VUVVBfTVMpOw0KPiA+ICAJfQ0KPiA+DQo+ID4g
KwkvKiBCYWxhbmNlIHRoZSB1bmNvbmRpdGlvbmFsIGRpc2FibGVfaXJxKCkgaW4gdHBzNjU5OHhf
c3VzcGVuZCgpICovDQo+ID4gKwlpZiAoY2xpZW50LT5pcnEpDQo+ID4gKwkJZW5hYmxlX2lycShj
bGllbnQtPmlycSk7DQo+ID4gKw0KPiA+ICAJaWYgKCFjbGllbnQtPmlycSkNCj4gPiAgCQlxdWV1
ZV9kZWxheWVkX3dvcmsoc3lzdGVtX3Bvd2VyX2VmZmljaWVudF93cSwgJnRwcy0NCj4gPndxX3Bv
bGwsDQo+ID4gIAkJCQkgICBtc2Vjc190b19qaWZmaWVzKFBPTExfSU5URVJWQUwpKTsNCj4gPiAt
LQ0KPiA+IDIuMzQuMQ0KPiANCj4gLS0NCj4gaGVpa2tpDQo=
