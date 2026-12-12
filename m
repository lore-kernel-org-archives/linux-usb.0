Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797044576;
	b=dRr+kjf8DS9jID3q1oUK1mKnXDdeRqqVmWnWSi+j1getRWCRXkz/KF8Vicr3ZU3j6plB
	 jcIGAjOJUoWStD5WGgCzUWIrhDVOHNtr8almSxqdoEmIlcXmQyZZLkuiCq8agug/qODf8
	 0xJYZchFSBwu+Xbgd3Em4+nuj8RcNuIr3IjZ2n2fwzQcNT0thx3aTOMOvar/HTkXyeHO5
	 RnR+xid7faSZWd2ZdLLaxkG8z4fRXaju6hx0UUpeFZ2jG6VpcIjJSt07i2ayDCuCAgWi/
	 8e5vy6hBEYkLbnDgAUeBfaR0yXSkgOWGKEWqPup6MxpdyiNirmFZtqH8DPIiuHuaOCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044576;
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gblniAIaNEOeSZXWbRgq/ObOzvQswsbtk2hv6e80Gzg=;
	b=uVOhpeKCeZDGXOpbkdwunXlAExcFZdpt5rcoFbfHzh/5mcuR0fsbUoXKwb9xImiJHl9b
	 1RLUqPrOL+pFVTtuWeExZNN0aAhcaHXBYeUqraaw2/5KuYe77hifyPisfvN/4n0LltXkt
	 ZW0ZilYGnbSQZzNa7ydwBhRnZj+9i3rt2iqMYnqEvZjm+9s6hMmpH79xdZ5h4FiapqXNu
	 mAKsr3We5LuudebL5lz+LI0gto8IK3CG6Zl4qsFgeiDP9JjfA/tmHMZHDRJaYBNITGP8V
	 vDwtLKrM/1MF0pANsjLH6Xi9XEuqLriufYXVqsVykiNKl69BpgZ7Sl9ba72n2Oz5mLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=lUQju9F1;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ZTuwhS1g;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=crlB9Rb9;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5A0606A32D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=lUQju9F1;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=ZTuwhS1g;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=crlB9Rb9
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1UcGq3364783;
	Fri, 11 Dec 2026 19:02:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfptdkimsnps;
	 bh=gblniAIaNEOeSZXWbRgq/ObOzvQswsbtk2hv6e80Gzg=; b=lUQju9F1RcNB
	MUxx0BDQ+IBZpejWpy/PzCbB6Ernay651OVu2RqhEm4ieFQhy2sNj/PALPC50VkB
	yBb2Gy+ANqCrRy0KOp4b/Gyls8CebmUO0ABEMvt9dmkg9V97iuZvznyz27C75ndy
	gDcXjU/6lR5kZtvpmgSpYLYuD/P07jyQLNRyo2L6Y3tmQuDBRrC7Vmdpr8kJ8oV7
	N0XrCxbZmigr+gFi4sBq5UiIjanmZNCVvZm/JQNKmR/rr2/BhrhcGcaXcEOfYCbb
	01zF8eGsnc2PFsuNDAC2vIaQvhLyXdB2WvXfH0rS9+eUphupB9LyguRpMLqinl+Z
	Wu1CnrCzXQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jg3y9qgg6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797044559; bh=TYD1YhoF8VUawQefEFNu8hb5esdnL5RS3r9uNM73d2E=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=ZTuwhS1gu4Jfb4j4BmJeWPHnWJB42yIUzVHnOyTTUrXCQPx7Aio8A16sdjhMWBqfA
	 euT7/GFhnZp2WlABY7XSomBL8W3jmpptPOwMM6FY5nH3KgNUC5+zXNEaQtCp6AF9ja
	 HW9OZUAIfLTB3cYCAqYUI+O5IbpU8Cj5mPuTph7knFW8LLj/U40JiNbWeV1UZSGmwr
	 KRsBR9RvpdcpaLD0QM9puyuQ+sfO7d00/9k/jVEkzlEeiZUDa9WjC5xcWpIa2nH/F5
	 FDbjWKjrncPYcafmZKgf9hv1F2usYNkrlej1YGyOZ8tX8BiT2FPPoZKyL2a18mZXj/
	 bpgy0tLwqwieA==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 7252440117;
	Sat, 12 Dec 2026 03:02:39 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id 5BB31A00A5;
	Sat, 12 Dec 2026 03:02:39 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=crlB9Rb9;
	dkim-atps=neutral
Received: from BL2PR08CU001.outbound.protection.outlook.com (mail-bl2pr08cu00103.outbound.protection.outlook.com [40.93.4.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 1137540135;
	Sat, 12 Dec 2026 03:02:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sXHsObrM6Phjbdzr+PT2oU6vdOew+5jBHKMhOSpNXWxITn9SzXEH6UwAhAz9YXheIwtjakIIj7wj7mpC0cnZ95vkSiH73XdCUw1uppP3LTU/VAwnGNquElQlxlpE+KbhKVfvYCFNo5y7NghUxpJdxIg8wWzfyCPVzZTQzKbANV6uctutJ0amm07fqGB0je9J9Ows+lZ9psT1ipDAh0xMg6VQ4w8zcF8E3EbCPYYNwxuUEZoV/yebjKzsLtrXYp9qiPpYvwv/MfE3wMd5peZLodYx0EPGAgz5TMp3+kslTIwzj8qLSvgo7K1NSQlb4G86fB8T/Ze7Vw/TF6EwDBGw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gblniAIaNEOeSZXWbRgq/ObOzvQswsbtk2hv6e80Gzg=;
 b=qndQZiRSNYsYNQhT0emRZz95uJ+TFOTi6xoM7MrpHfVB+taG7XzgcLzb6CEsgCOltQ3OtvLgBve6QEzmHcHFbR05pm+dDiwPdBKE+Y26yp+3xqguqlMExaJoFbSZdW1B4SlahCfbjDP9k2J9Ob8yFbJQUONpW8VWsm2XprBU2r/A7moZmaHV7xFPfM/0fyBHW9Wr3UjQr6nxlkr2Oypa2i0RMWBKbijfcqKS1UyA/Vn8BUZ8WTISOYpAfEmvaeJ6mEn9aOmJ2eG6V7JCU7cDmxvXNcp9Xfo3u0NpjXPzDfVLqwNjZbX65uHf857u8z5fjCJkeoyULbcI507cbJMQEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gblniAIaNEOeSZXWbRgq/ObOzvQswsbtk2hv6e80Gzg=;
 b=crlB9Rb9ex+NkTPGhQpd5dnIktZwQhiRMg6kZ+RL2Rzt5+o+epASVcCaxxrMH9aV4qfLPRf/b2SEuwO7Q+GBIgRESsRwKVMCJFYllaV/P5g1bmhpQ5C/h0rH9VLtXA/GrgJnuEFWeNHtE01HvuKvBIiDfki0b5G5pD0JamYwMBc=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SJ0PR12MB7081.namprd12.prod.outlook.com (2603:10b6:a03:4ae::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 12 Dec
 2026 03:02:34 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 03:02:34 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
CC: Tejas Narendra Joglekar <Tejas.Joglekar@synopsys.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        Peter Chen <peter.chen@oss.qualcomm.com>,
        "Guilherme G.Piccoli" <gpiccoli@igalia.com>,
        Sanath S <Sanath.S@amd.com>
Subject: [PATCH 2/2] usb: dwc3: Don't overwrite the user's system wakeup
 setting
Thread-Topic: [PATCH 2/2] usb: dwc3: Don't overwrite the user's system wakeup
 setting
Thread-Index: AQHdieU8MeuVn/wahUCdLPkvTNOAxQ==
Date: Sat, 12 Dec 2026 03:02:34 +0000
Message-ID:
 <a49b172103c6a830e00ffc8fbfae0ff66cf4c1b5.1797044467.git.Thinh.Nguyen@synopsys.com>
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
x-ms-office365-filtering-correlation-id: f84275d4-05e0-40df-e73a-08df57fc5ee3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261021123027099003|22082099003|18002099003|56012099006|261102130727099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 2IvS0XLMw6F7lTW6LLh+ZUGDYqpOfQSCJwzgJeI/s4a4sFtJLGPDqJU//AOhaV14Hk7U/EzCxL4rKsXtOzy8NQYYWcNQmD5qsUFgucFFVMeBA8gyT3k+J+A/h905QuezpILA1Ak6bfEtBblqbRxh9/X8LIWQHrJfQbqHKV7o5mydxcMkayj2SBS4U67leoeG9ZAyF/3wKauLq+M1pNKPhL4AtzmhPsqXjhXbJHITWocOtd76PuDdlmoX0rZD9C3pEcZotXYylecZDvn+CgHTk7Zmv1QJImNGHLLskmwYHCm3R3XI5v77ipA27gX/VvR/pyY4vuVd7nDy/ocVQgxSZORp3W8Y7uxrG+q1pFQuL67LrH7J50fg0RJ03zBi1nxBhx2oS3l6F+O6Dgl4Um9IXpKbnavBAusVDSFZ3iuVBH6A2Qk90A97tB8cT1xwVjjPPR7LYpV0eYHlRXFNVunxY0NTq6XiVvW9F+z3lYmehNtrkstTwMbB/vfJ8sAmqAnXoPw09QmNyMQzbzDW8mSltBsco2UdNug+E9ZKBkZkp/+k7FJxwSRvPRXIp3G4ZR/gpHHdwg+qUBhHTnP3oxpYTe05pBSrB0xgjiaMSEYv7Q2vTybWd4pO4Hu1HQz8yxYcT1UpJk/uMskfCYjgPmhkj5BJOLZnKYRuLGB/RVxEcVOyo+YdzEZKmjoImfl9TjeU
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102130727099003)(261102123227099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?fHBN74zaIp28Q+I6pwniNHK+Ti8+03YX7nombyDhWYXx3Y0u9pl7dUvFe4?=
 =?iso-8859-1?Q?ckDVVy7fEjHATLCcZFonmAgmfjUYSCjL0hib+Ng2lZVCJk8CCfF76cnMt8?=
 =?iso-8859-1?Q?cQ3B6g/DMAmn7NxOeZS+izSIfaAo7YZHbl7MudQkEXjbWYENo1w8tRJltq?=
 =?iso-8859-1?Q?ToChj9/WOgSz7K3Oem/hlnObuHnac2uIm4PnBIdVaK+ARgxy81SZfApfUd?=
 =?iso-8859-1?Q?HWZrlKHnMt/9KgZ+2AfhmbAOQochSDn299N0BcV0lrn5zuzd63j8rGAdZ3?=
 =?iso-8859-1?Q?Z52Wq5LZ2NgYaEXM+zdnC3bcV4wAmzTVA53SHgPVrPWlV1lHt3shYlM4Kb?=
 =?iso-8859-1?Q?lOGTefUt8sSNEuuG9U+3Myh7miAEzMw5pRUoWfXYlwx6Hbh8g+9gdCWyav?=
 =?iso-8859-1?Q?/NHAtu23iTsKdJUUhLoC7HSYOStVSrfkz07sUM5LzFWUtN5ojEN746CW7L?=
 =?iso-8859-1?Q?qR84WYQKitMSIYQ3N+N/LqzpcNX5+WBdgQlcvWBUP+e47EFDR9bhjiBmxg?=
 =?iso-8859-1?Q?PM0SWWX27KXzl+ZExN4BjMqcXEisQ85QZ0UnY1LL/i6yvl2Rl9NRIeHliw?=
 =?iso-8859-1?Q?USm2iZ3cks3SjK/9pZp5nAp16aZkWCrbvGRU2zFUP9Gbrhy//2MXpLu4qb?=
 =?iso-8859-1?Q?G3vpOb4JFwBmO5trV3pzIVpPSonJ1XuyBNbwa9f4WfxArRg607V5Ao+HcI?=
 =?iso-8859-1?Q?pPOmyqfaUEs6+80iimzMjVuMkBT7txBw25LohMGRjKJ/sV5eGB+vP4T9mV?=
 =?iso-8859-1?Q?uTt/5V8IEiYm1U5tocnu//3t77agzXqQgVWA71os2KtWvIa1QPNLQRQGM+?=
 =?iso-8859-1?Q?PHfuTOpUA6dB/YY/aQfnLH881DwWTM00PGRqjIEa23VaEh4yQnHzof075v?=
 =?iso-8859-1?Q?CEjKVRzNw0C+FMrx1wu5s+N+4hyPKLGcwlZOv7Jcf3yh/eWMwM7jUrhsm1?=
 =?iso-8859-1?Q?DAMmPBe8cMfsoJWZDOWR4omgu66D3L9wvk0amlle/G+UMiU3LZBbSz0G/q?=
 =?iso-8859-1?Q?ZTgg9YEVc9/aox9tD6ug767/4tGMg1KrHFLyEZuVEEO//W5g+hfEftxSzi?=
 =?iso-8859-1?Q?lDwxLE/TSSLYpJKGJEDcxhWL6oywA8MbgtHaIJLxAxRe1TqiLEj14+ze3V?=
 =?iso-8859-1?Q?r1QxizRNjf/Bd2HG2x6fzo9IIYmT75J9uDf68gtgz42NT4nU910mjDbKvX?=
 =?iso-8859-1?Q?IuhGlyf2n9Jv2jinJwSSp5J/JClrPVWnjCfpLmoEBR9louNx86HSSMScKN?=
 =?iso-8859-1?Q?GDrvWhbikN+pFfSIOtu8ea7+ixbpEUE810pIHp/2gQIA8IwM1vM20Ixy/h?=
 =?iso-8859-1?Q?RR45C4ENHRiKpJP2bEBS0icq/AxYPleqWe6gltz8Rayj152fOcT0PBCskS?=
 =?iso-8859-1?Q?Hz6GgtCqDGynYeIPr5B/xjB67r4QDUMquNpAs7lQqHPXRo3YkChS6UqWaz?=
 =?iso-8859-1?Q?fbOYX/sc8N3+oKDXloXCtdbtMNyxTEB9IEArRu43K56H/Om/u2m8H2vew/?=
 =?iso-8859-1?Q?142qieNOe5F15cHj5HMgti0J8XoofM5CAAeEzPbMX/5py/55bY8ZzSs83v?=
 =?iso-8859-1?Q?tTlL8YSsvUsiSd8Tqerq9XMVatvTz6rKTb3ZFB+LF89RiH8itzrzABcrHE?=
 =?iso-8859-1?Q?lezi6lb4CE+41C9D6o8O5hDrL6q2uPD7SQDQOiwaQvj9iwrj5UQ0svMEYp?=
 =?iso-8859-1?Q?Cb2VD4xPkuh8C62NmTOkqE0A8CPz4kpDeBKXCo3/ddUY1zsOEBRZz5iIrK?=
 =?iso-8859-1?Q?0CXJEZ3QZ/nyi44FwlrNahIxeKwZ/oPytAl12uf6b+H07pn5D7w8UqO9gS?=
 =?iso-8859-1?Q?gCFez3JG5w=3D=3D?=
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
	UNzxRjTfIobwBhkQeQx/5N0PzFyOwQ5HE35ZVNMQAFmYtmU7ntdrqu+RxUw+zpKtv2sOu0nL2NKBkDe705MLEyMjsmQByg2hd0Q9+OFkLPiOyLWcodx1kxk+8R6V66LRHvQWNOwqMr1rCjoO6z9WPZ4+zRzY8F+IkAIZa37lc2HEJB2PLTQ2cxCHy8xzJYmsmjWvWTh/qmNY5vf/MrXcsarKRrcKjJUbr/LZVf4Ejj2yJdtXYl4OdA8bgMYEzHpN/LV6a5E1QoHSwzSWpjaDdSuAx7doXePjntJcyTCxr9JmL/nFdQO0wRJ/AluJddjgD0j3FThh0eQ9EXM7H3PiRQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	yGD0Uw58q/barSm8wfT7zUa2oEvDb3gs211YEDkLViqcF05I06VzkS3KAwGszOWesTlo8ZAfa8IblLseDxMhXOjPry3wtCb3D4jeHijFICIsPU1e1quOuJlKYXBXS1Bh3WBTATMhW6RFXWDYvKw11VGmFM3HVVRw1xSO8ZP1Vmr2uWFt3uFbWWNq02NN+T8NOm0LdUr0bYK9D5v96lQEncNtKTq6nLPaypDcdaqSfrjCGx3PzpxFH2MueksHklx3Wq/kOkTFst167II783mARSKCluUFKTRcYdNWbeY67wfs2JRTy9bjOjb1DvVxzbo0HL5QI1J4YCmLdCkyqJpuISIU4sZJOdmRBfUQ3yWO327DLdzYdPBBLBFy0gIIFXsOriGBr+sS7EDfvTXQ2PXDn6+zGCHMLQVA4L3RW+K6Mx98nnnm4i0NiJb2KcaJH9f328tQivjfsy0DTI6WSP6otH+IZPes3K0uxYFv40A8QBw56jMRUooDcVkm2crC/q8DCXIgSnth4yUofbdLojWbLGWeexpxZ1mc0nw5ScxEHXLVlzeRsirRFoudopq71yw1axtwv9V1QuvczVBaXXmxntWvZR9eZ9WZ25jdABj6+dy6n1HRt+nXaN3pCln6RucbZVmGVGXswb+l9zayVSrJ1g==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f84275d4-05e0-40df-e73a-08df57fc5ee3
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 03:02:34.5145
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iZgOMFiEB1PH8chYs3un+QihILugth7DB7tkga1lURFVlhlTFRwCLeh7SvK1ZY/H6PGVYxDArNJac7jRhgwpCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7081
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX3s9IvO2s0lOP
 PM2NvFPVDMAF8SCZjh0ylGH7baEwF0pNucneK1h1ELs4FWEX39v0399CLQn9HgHq4Z1xmC0RwCy
 B1CosD345e0u4vz6DSmZuw3nPFxXEVglZmoB1MFNhyZXWyR0qB95mwTWcDMAxjhOHg3b+xMtoKw
 XoeuB8cZ1cfdiipHK/PnyyqA4g74Yno9mAgjcJJmOUMvY5CjOCB3OO0SRJgAaGtMJb9MLnn9v6A
 L6RuX0kiZNe29XC/XXt470uMRYIfRJI4+YryACcu7fMOG879/lwyZVnlB/2VlPO4P1DUCg3C+iC
 Llt1QiwF+1TIkgBUrO0ysI2tBuM7jAPeyoUudpEXP7GXLi6oH+FKd7YPnyZoWy+tSWxBGmLqznI
 SRkqgySNa1f+lcevWnb2Xukpvs+EWWT3gKJbVp61Xt/aLhSUAZSFFDfrqHkLTuhdBiZQYKqwhOC
 lU1m4Fs4RcRRmqwimhQ==
X-Authority-Analysis: v=2.4 cv=QaLzLcbv c=1 sm=1 tr=0 ts=6b1cb950 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=J2aS3j5pLQUiESHj_BEA:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: UfsqFdK5px_XOpRt1oEsRmLUr5msFFYb
X-Proofpoint-GUID: UfsqFdK5px_XOpRt1oEsRmLUr5msFFYb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX+oJZDXIpy2bJ
 H1kCVA0D7xJ8BgZebKWElsP5UYjStFqRx2Cv6axZP9d24LKBTltcTJHljJDDFpPW5sLJjd8USvs
 blIiuNNXftdPHqfGunH/jOe//i1w6us=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 impostorscore=0 clxscore=1011
 phishscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612120011

To avoid unwanted wakeup when no gadget driver is bound, commit
f9aa41130ac6 ("usb: dwc3: Properly set system wakeup") toggles the
sysdev's power/wakeup on gadget bind/unbind and role switch. This
overwrites the user's setting.

Instead, only mask the wakeup during system suspend. Disable it in
pm_prepare() when in device mode with no gadget driver bound, and
restore it in pm_complete(). If the sysdev is the parent (e.g. PCI on
Steam Deck), return 0 so the parent doesn't stay runtime suspended and
sees the masked wakeup at suspend.

With this, sys_wakeup is no longer needed and is removed.

Reported-by: Peter Chen <peter.chen@oss.qualcomm.com>
Closes: https://lore.kernel.org/linux-usb/axfCYColv0KJx9YJ@hu-petche-lv.qua=
lcomm.com/
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
 drivers/usb/dwc3/core.c   | 24 ++++++++++++++++++++++--
 drivers/usb/dwc3/core.h   |  4 ++--
 drivers/usb/dwc3/gadget.c | 10 ----------
 drivers/usb/dwc3/host.c   |  4 ----
 4 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index d52dd1b65ede..a4903c0f48e2 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2384,8 +2384,6 @@ int dwc3_core_probe(const struct dwc3_probe_data *dat=
a)
 	else
 		dwc->sysdev =3D dwc->dev;
=20
-	dwc->sys_wakeup =3D device_may_wakeup(dwc->sysdev);
-
 	spin_lock_init(&dwc->lock);
=20
 	dwc3_get_usb_power_supply(dwc);
@@ -2923,6 +2921,11 @@ void dwc3_pm_complete(struct dwc3 *dwc)
 		reg |=3D DWC3_GUCTL3_SPLITDISABLE;
 		dwc3_writel(dwc, DWC3_GUCTL3, reg);
 	}
+
+	if (dwc->wakeup_masked) {
+		device_wakeup_enable(dwc->sysdev);
+		dwc->wakeup_masked =3D false;
+	}
 }
 EXPORT_SYMBOL_GPL(dwc3_pm_complete);
=20
@@ -2930,6 +2933,23 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
 {
 	struct device *dev =3D dwc->dev;
=20
+	/*
+	 * Prevent unwanted system wakeup from connection detection when no
+	 * gadget driver is bound.
+	 */
+	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_DEVICE &&
+	    !dwc->gadget_driver && device_may_wakeup(dwc->sysdev)) {
+		device_wakeup_disable(dwc->sysdev);
+		dwc->wakeup_masked =3D true;
+
+		/*
+		 * Don't let the parent sysdev (e.g. PCI) stay runtime
+		 * suspended so it sees the masked wakeup at suspend.
+		 */
+		if (dwc->sysdev !=3D dev)
+			return 0;
+	}
+
 	/* Let xhci follow the controller's wakeup setting */
 	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
 		device_set_wakeup_enable(&dwc->xhci->dev,
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..e332a8857c20 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1188,7 +1188,7 @@ struct dwc3_glue_ops {
  * @async_callbacks: if set, indicate that async callbacks will be used.
  * @enable_usb2_transceiver_delay: Set to insert a delay before the
  *			assertion of the TxValid signal during a HS Chirp.
- * @sys_wakeup: set if the device may do system wakeup.
+ * @wakeup_masked: set if system wakeup is masked during suspend.
  * @wakeup_configured: set if the device is configured for remote wakeup.
  * @suspended: set to track suspend event due to U3/L2.
  * @susphy_state: state of DWC3_GUSB2PHYCFG_SUSPHY + DWC3_GUSB3PIPECTL_SUS=
PHY
@@ -1452,7 +1452,7 @@ struct dwc3 {
 	);
 	unsigned		enable_usb2_transceiver_delay:1;
 	unsigned		async_callbacks:1;
-	unsigned		sys_wakeup:1;
+	unsigned		wakeup_masked:1;
 	unsigned		wakeup_configured:1;
 	unsigned		suspended:1;
 	unsigned		susphy_state:1;
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..9164698fffd8 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -3101,9 +3101,6 @@ static int dwc3_gadget_start(struct usb_gadget *g,
 	dwc->gadget_driver	=3D driver;
 	spin_unlock_irqrestore(&dwc->lock, flags);
=20
-	if (dwc->sys_wakeup)
-		device_wakeup_enable(dwc->sysdev);
-
 	return 0;
 }
=20
@@ -3119,9 +3116,6 @@ static int dwc3_gadget_stop(struct usb_gadget *g)
 	struct dwc3		*dwc =3D gadget_to_dwc(g);
 	unsigned long		flags;
=20
-	if (dwc->sys_wakeup)
-		device_wakeup_disable(dwc->sysdev);
-
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->gadget_driver	=3D NULL;
 	dwc->max_cfg_eps =3D 0;
@@ -4992,10 +4986,6 @@ int dwc3_gadget_init(struct dwc3 *dwc)
 	else
 		dwc3_gadget_set_speed(dwc->gadget, dwc->maximum_speed);
=20
-	/* No system wakeup if no gadget driver bound */
-	if (dwc->sys_wakeup)
-		device_wakeup_disable(dwc->sysdev);
-
 	return 0;
=20
 err5:
diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 64637a05eb13..8c38b1119198 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -220,10 +220,6 @@ int dwc3_host_init(struct dwc3 *dwc)
 		goto err;
 	}
=20
-	/* Restore wakeup setting if switched from device */
-	if (dwc->sys_wakeup)
-		device_wakeup_enable(dwc->sysdev);
-
 	return 0;
 err:
 	platform_device_put(xhci);
--=20
2.53.0
