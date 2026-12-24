Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094448;
	b=AHITt6rZY1G9lM7qY6hQzcooCjrHNN6mq1DMcMmAaXgpSIg1o9mt+VaQ5WmwQ/VPqyoo
	 DYeWvyaO6xXHTo3bLZETxKiO2GIgANB9S+3lHfZroqK1dsZT1+3eZnbPFnjpH+Et7k+ZG
	 gS7Zxa7/4H4UYYR7ieDjNm3uFq+ckqTGLFaIwn3U9C0ogHeG5OhbexYrnWquA2hm7oYFh
	 ZUX6+rvNJoLdlnzXy7ys5txXJyRjeMCrKJsWkHil3sWzw7kBr3Gau4ybpeCewCjrsK+U4
	 jHeMyzOWm7xHTusMH8vHiSEbaA8vRKPC1WpbfnJ5AFJsrQ8m/Iwyq3Oec/yqpjrqBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094448;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=hA3+g2/9/D+rMU2yCPl5Xwl/10FczSzzc8uIDBEzkHs=;
	b=gp/M1bzgE9W6vwF/Q+gN30Nq7WFabtsOz4XKg0j2vrp6nQMmuRR6GaWq7w2vrTdrtEgS
	 4RR84Pxw+JNXqbzbKqbdOOUod5nlE5mSTFj3cqAZvdHXjNJo1zezJgY6x4+NerQKe8h1A
	 fmTs/RiL39WIWkz8/08jCU44NRK5Awh8Zc2atZBQXAjzzCDYHjeysM5nEnOPvHCk+OZ0X
	 7YSNSeW5FK/hWd9F66Mrsu//XqLIjQqv1d3bDbnV0AgDq7MqoqSA0yTV3ibMZzKuzW5Kw
	 0VUo8GY4/N0oi0fOciM8qm0hLtslfvAIAoMwie1HNx29tPOaYdilbQFy5QlBNFNvJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b="L/j4dTrM";
	arc=none smtp.remote-ip=170.10.129.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.129.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5419A606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 06:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5419A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=L/j4dTrM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1798094445;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hA3+g2/9/D+rMU2yCPl5Xwl/10FczSzzc8uIDBEzkHs=;
	b=L/j4dTrMubH9WrX0hsTm+QFLM3fQf+RIg/kLqNHsXVUvkuk36BcnZ3bAeEp5srxAzmTIjd
	bZqoN96UoxQ5TwzuFrenvGMixGZVPWJf61SOZXvr5Hk2dzbalGO5bZTQhHCaBe1e4hEPh+
	YNYS4qg06bz5HzrI9OWEjFRRAsRDsy9wxkA7A/6zhEyz4+tuxmqxUsedk9DeiWFDHwNY00
	xLSTfa2pEug/oW6OYIBTS4ftZbCeANNVMrRr/ZR64eohAPMBU85U6+efk4g+8prxTLyx1d
	qMgYGYFDr9aeC+eeKBvmmiYzU8PvpIoAIdeZ1EZBZRMLDPxOHuEm/zxFHeMeUQ==
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-245-8V3eMBfjOfOvGqQUIioHzg-1; Thu,
 24 Dec 2026 06:40:40 +0000
X-MC-Unique: 8V3eMBfjOfOvGqQUIioHzg-1
X-Mimecast-MFC-AGG-ID: 8V3eMBfjOfOvGqQUIioHzg_1798094438
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a4::6)
 by MW5PR84MB1428.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1c2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 06:40:36 +0000
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410]) by MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 06:40:36 +0000
From: "Hu, Yuran (CW)" <yuran.hu@hp.com>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
CC: "westeri@kernel.org" <westeri@kernel.org>, "andreas.noever@gmail.com"
	<andreas.noever@gmail.com>, "YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"chunfeng.yun@mediatek.com" <chunfeng.yun@mediatek.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, "Gagniuc, Alexandru"
	<alexandru.gagniuc@hp.com>, "Yu, Zhiwei (Thin Client Linux)"
	<zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Topic: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Index: AQHdjgPC1QzS7+M2tUOms9l8mD2GqrdixSGAgASIdjWAADHkAIACrr5kgACUT4CAAQSZEg==
Date: Thu, 24 Dec 2026 06:40:36 +0000
Message-ID: <MW4PR84MB136932B2B927D738355217BFEF26A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
 <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261221131824.GA11385@qnap.lan>
 <MW4PR84MB1369C866E77FF3D6073D9F6DEF27A@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261223150709.GM167635@black.igk.intel.com>
In-Reply-To: <20261223150709.GM167635@black.igk.intel.com>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1369:EE_|MW5PR84MB1428:EE_
x-ms-office365-filtering-correlation-id: fcbe0be0-9a85-4f56-a0de-08df6188d127
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|19092799006|366016|1800799024|376014|23010399003|56012099006|4143699003|11063799006|3023799007|6133799003|38070700021|22082099003|18002099003|260925021911599003|261009220027099003|260925022911599003|261026140227099003|260925021311599003|261021121427099003|261102123227099003|261022105027099003|261009223327099003|261009223027099003|261009221227099003|261009221727099003|261026121527099003|261022075727099003|261028144727099003|10067099003
x-microsoft-antispam-message-info: ma00nfsSkJc58X68/CeFmjoptB5Z7aHE3/ZVsxtNMfqAQb82L3cAgc/m0rxyU0VN+D7+sUg1afHSM2YNtqF1Mr3XXFlVdd+bt3y2f79Ox6IgnMyIOfXtf3Nyib9ojxNnDgCl17VfT8RrjaET425EhvCrcZho2/Q/U+TTZF8Giz4GZgUwcbVZ5PFfl6aUEyXUHwbcsYUNZut/Za4F4RozJUFFNV824mq0Dr9sEPs0ymDvuMBGySOadbBtlJZrHYGoEX3iSJQgjz7WaXiXuN5RPwXiJcGsJeTBwat03dpLry0Sv3Rv2azc6Dbn82dL2lZaCaBrZVHmeP7egmbM83xS8lmRK3oPA6oJSQMvinMaB3GiHKEhqwYX8Z7fur8iRvvZNBwoqTxeMtogP1/MHLeJRupkdP3mAgjtiNKT8zkquPwmTVCIMc/b+bFDdy+ryHOXE/w3FjtRMWCFGfa0hUltU8emzKIMkuGZT0L9nzzkx1Iu9BpL80JL4E8vFwLhvRV1lveLbXUyEznSpPYcIVI16wlUGbaCzdMigGd6ELQs+fsCcEfSc1SqWGc12BD1u50BB5SwX56gH1lXtzu/y5BYHCHW1bm3zSORid9rKdUShfmpWtq8s2spH5y8f9qXsMuFaOfrK1Y0ImtmvDbRCp5Klexc98q8wgEhDfoXJY3mJfo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(19092799006)(366016)(1800799024)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(3023799007)(6133799003)(38070700021)(22082099003)(18002099003)(260925021911599003)(261009220027099003)(260925022911599003)(261026140227099003)(260925021311599003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009221727099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?uoOELQqund1MJ/U03RoO13aiM5IGQLOy/albvaMdNGBOjLfNRMBGJEe133?=
 =?iso-8859-1?Q?UuMTQSvNtkQ+syAD68YD06Qgclr+slK1fj+Jl2BQm2tnvwmm4VDh5TT6Ax?=
 =?iso-8859-1?Q?4rBvF8ceVkQQw5KqI1u4Upo7CAwDZxaB50mKPX1PhDoXlk8kxe6gE1nNKx?=
 =?iso-8859-1?Q?cyOJsIcH2YJhXTu3bGoI9iOatpUX22T7aI1FB00AD+H184eruQTt0y7ojx?=
 =?iso-8859-1?Q?jM0QVsvGM9zpphKD4V53JqRpm/dhspV/uEjsAFmZzkdnWCRztFQckpA6G/?=
 =?iso-8859-1?Q?CfGecUgDx3YLqRbL9vFtE5GORShdL8PRdA3kNl6OnQPGUFU6ZDR0NnPKF3?=
 =?iso-8859-1?Q?fgSNXTDGeQ8v7FLeF0g9esOvFb6X8uxfYaIGJci8T1LlYMYNFvr8Oj3Mbo?=
 =?iso-8859-1?Q?8Wq5HmmYyy9BOmeTWIz26zKMU5hZSWkRZZeF+6mCABTevcRluWkwT4A4Bh?=
 =?iso-8859-1?Q?0jzD2i2cC0qEgRJxsFQl4Ij3AuIyB7KL4UpOx8azXQ//0pbdcwZ3PxA8WN?=
 =?iso-8859-1?Q?0B14AoRaaBvo0eNHrcasvRhxXut6e95BCwF0dSit8Sx4c8rquFTsMaSt4Y?=
 =?iso-8859-1?Q?BSOhwR9egOW7lUvBFdoeHu1WgN7oS0vXD66vo+wVqlNg2p4yCZuEXLvdkr?=
 =?iso-8859-1?Q?VMwe4cyNsNV/VfZHZ8qcd9Eruu0VfwDYcqGZ4aoo5gZ0deus2knJH2ei8J?=
 =?iso-8859-1?Q?UW8WW1fhFn8UYlUFNIOJKsg8NAJOHGTJxemu5jSqJwlk5r/UOfUDCW6HPE?=
 =?iso-8859-1?Q?TCV0oe8V5E2rtYVaFDMJ/yrl1L2eHVG+u38gqpMzSmW3oxng/q/HO1JruG?=
 =?iso-8859-1?Q?QonxgWrenm9Cfxz0F0RPAumzUedAoQdnz1WiHSdGDyZwDJFbwXfu0DVFjd?=
 =?iso-8859-1?Q?hz62O2/fbHOldnKGesYkV8dRzydi0S1//CpWzWwB9o2f30PG+ZvaHxCc8i?=
 =?iso-8859-1?Q?LMaDdBGJj/ROfZP5qkOOAF0Q+bBpot+aD7awWkMMZ8KHDneTy8P+k1yXHj?=
 =?iso-8859-1?Q?xb36/8sSX9oWVVNw5R7DkpQ4fdxZlWUKYQWHlDq1W+798q7M0HYIX7D6Ri?=
 =?iso-8859-1?Q?PiuzlUqQFWFyfRigcwvb1Vyt4IAvdxLdPLBJ8/msoYZSXpk4TtkcUa9fqV?=
 =?iso-8859-1?Q?pyMs5QVfLAQf3xI3N07imRcrUMiK5ukNPW+lyIUur6HdfGCLsSsvvKbzh5?=
 =?iso-8859-1?Q?p0W4uRvQqu+EXqgjbMasWN0wz9eRlspKp+89s1jGThU8Ut+/BBkhF9ugSY?=
 =?iso-8859-1?Q?fvtJXTWaV/w/hTT+lzTOmoZUc5Kv+ljJ+8hsrXObO6pXahSl9IR/ffAWLr?=
 =?iso-8859-1?Q?oW4bFlShmO5BFOV0rHg/19Ym2bMkP1qMBxuNibhpGZBOpTIlUZHzERNZat?=
 =?iso-8859-1?Q?lk6BB2/YmUGKck5J2aOdvAkb2ohHBEWVEDw+ZTqh9Bk1kduYZ1tSy/NwTI?=
 =?iso-8859-1?Q?Kc/QgbYTloXhyZMIWSIA+V+UJIq+souRf/elUddBW0JSrsBtEkGrKGZV5H?=
 =?iso-8859-1?Q?sDFbEnjO7n0KVZRkC5CC2ECMkjC+XaX8xjxsWW/Eg0b4Ga1V7/DHW/hOUX?=
 =?iso-8859-1?Q?xJ5ONrshDIplc/IFLqwCP5N9OW0bKnB6/0usX2WnBqi4i4M3bqMq/Ij0ma?=
 =?iso-8859-1?Q?G6XCl8OvhoJePJ3reYGg5WPGcY9WVej4mJ0OAMAJ3k4BgmdL0caFiXk6f1?=
 =?iso-8859-1?Q?fhwi+eYGaXc1neHCboXepfPAqWdrnl7s5r2/+iToawgpEvZzDpvzQRNhmG?=
 =?iso-8859-1?Q?1EIcb7LkY7QW3kyo3bywMm++o=3D?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cVkdmrhlf081wdBLfYgV5nr2Alqe2yH6aPagPIgBUq8kjCsZo/EWMmR4o4oQf2DYZKyc3gBkTMFw0QTprchED2GikD5Nudn/H8jM3UJeYLeNHGbyxoxR2/mWKKRMl1bMGT6LOeKIAO7pP45V+aBDL2GuJPj2B3iPt0JwBVM987cJrRONzv4Ss0ofB86LldpVW5RpWW9HaJqGZ51/UOsuAvrT3WHYlD30E0EzWNi10RsBDYn/gW+246HnwxJilsowRsfcek1fnlhkuTrp9QdqANYkfyjcxN+jp1F42cAKBPPjyLSI4T14ekwFqj+CsoKtLM1rJJg8wI1pHGrDBCiOvg==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fcbe0be0-9a85-4f56-a0de-08df6188d127
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:40:36.1793
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IeetyIMpeoeT6xBF9RwjdxYvhLhFhCnjK99/ExYBkE7rLDMJeHi9T+BSZSopLvl9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR84MB1428
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9FtzPmDPgUnq4mZlVdaH_xXt-iAf3VIPAHIVP-KJYxg_1798094438
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

Hi,=0A=0A> Hm, the link should train at Gen3 (20Gx2) on Intel too. If not t=
hat=0A> typically is related to the cabling (but could be also related to=
=0A> retimer firmware) on either side of the link.=0A=0AThe t660's USB4 por=
t is designed for 20 Gbps (10 Gb/s x2), so it cannot=0Atrain Gen3 by design=
. It is not a cable issue. I don't have another Intel=0Amachine with a 40 G=
bps port available at the moment, so I can't give a=0Alike-for-like Intel c=
omparison.=0A=0A> BTW, you can also enable dynamic debug via sysfs, see:=0A=
=0AThanks, I used that this time.=0A=0A> I wonder if you can test the below=
 patch with tracing enabled?=0A=0AI applied the patch unchanged and ran the=
 test as described, on the AMD=0Ahost that shows the failure (HP EliteBook =
6 G2a, Ubuntu 7.0.0-48-generic,=0AHP Thunderbolt 4 100W G6 dock, NVM 45.83)=
. The module was built on the=0Ahost from the Ubuntu-7.0.0-48.48 source for=
 drivers/thunderbolt. That=0Asource differs from upstream v7.0.14 in severa=
l files, so I used the exact=0AUbuntu one. tbtools is master e1fea4a97733.=
=0A=0AAs a control I built the same source without the patch and did one s2=
idle.=0AThe failure reproduced: nine "link is not up" samples, then "lost d=
uring=0Asuspend", and the dock's USB3 devices disconnected.=0A=0AWith the p=
atch: I unplugged the dock, swapped the module, enabled dynamic=0Adebug thr=
ough sysfs and enabled tracing. Then I plugged the dock in,=0Awaited for it=
 and both 0x1da0 retimers to enumerate, and did a single=0As2idle. The resu=
lt was the same: nine "link is not up" samples, "lost=0Aduring suspend", an=
d four USB disconnects. I only ran it once.=0A=0AThe trace (tbtrace dump -v=
v -H) is here:=0A=0A  https://www.swisstransfer.com/dl/01a2a6bc-3439-7cf5-8=
604-7494515786d3=0A=0AIt includes the kernel log, which also contains the e=
arlier control cycle=0A(marked "control-stock"). USB serial numbers are rep=
laced with [SERIAL].=0A=0ASHA-256 of trace-goat-patched-sanitized.html:=0A =
 5b0a5b5e383101140aa393cc06055ef975ed439152e77d78d452b8565f2c311d=0A=0ALet =
me know if you want more runs or different tracing.=0A=0AThanks,=0AYuran
