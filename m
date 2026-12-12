Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797058005;
	b=LVh7R17zk+t4zf/eqx4JjPulyzjiCKmYzFEMMRhLtMn8IzShu1yE1h59E25Wrr2EBs97
	 /+vI8KY6oWFQd4ltxx6IaOLJoNJDeJEgcePhGp5PaR2ao2vyslw44200sWzcedNIWLcQ4
	 p2EesGSTnpMMPRAc6IqqCe/A1eUMPbiXMRUFZ/xsxlBiIJQOnfZK1LOLhmX9X/jqv9cOv
	 tl7C4RzfhOVgUkr9FaJWrLslUYIE77ocC+78pFVnVOpIfmVqQL0GLvNs4TVGI0AqKds/J
	 ocDCGySVLkoik1fCLWlV85Q75m6zQAVE3DKy7PYcQXcTYidsoMNGuJz6Nec3v6Pr7gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058005;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/x7mpJ3hd54qV+TJdHrvxT2KntPcNfcikt9GnsvlRS8=;
	b=nclYcHp0xJOKm8zQO+1w0KKjw/Evydj+r4y08FoVcHUwn4ExyA15u1WAQfNkXf+IDvOR
	 fbu5oO+ypPV1cvB1LEGOwHPn4Ln5umegZR6NI0Zp+/JYvkSWCDJbBUWHEe8qIZLjkWmti
	 xvwh0ASy4Y8aJWbEhD3O/6Pz1n4gCAip5IOOwTdNdWFy+rM+7vsKfPditm5keLXxTe/an
	 eFqDPr9RE1QzTjixVzn4/iOlD8ZtO4qQGnjbdASaGEYiXh3/RUAawCl+QALsVO72gmrXX
	 zuW5wl7GqY60DDoVKpvPNqjVf5oyUaaDWlJq1cK/sGM6Yu+ToxcbdON40yLJ+QrW2vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=U+XrdKFg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.21
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azolkn19012021.outbound.protection.outlook.com [52.103.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE41D606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE41D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=U+XrdKFg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YE86epODs8VW/lKUbmc9Vw/1TitOkri/hANQnLXxDzM0/ymp0ksClUyIvqdMhjs+TppGcM7I0WprJhp2M1Z8mIPnXrRC9cXv+f6aW7FYVRB7/RhRamENkEqxwWjG0jMQN+/xicPAtg3scNmNa7+NR+EjfbS6WQhXp5Gxomz9coxLfclSnFd1VUUQtPGkpLO/cSj+zMAzi/bODrg6+fx3PIDAD4E7roYqqhU2P4zpVd/W53D4cbqMJEGZQPJXMiQtqTRBF2//pkGelukQrCAxFUU940InpbrxDFfQDldAQmUbol1BywhRYOtNBCPQSL2/gGiLYnmSZHWLrhgY/oFRnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/x7mpJ3hd54qV+TJdHrvxT2KntPcNfcikt9GnsvlRS8=;
 b=HoYF/XQ9Nc4UzLspZlyUpck84znv+A3UcGaVWtxDT0ma3oNghNP848xll7nvqRQYTmrN7pKaOhRIA7QnQaACTzvMVkorxficXQycfSeMe1qpBc2SQzJDHIFy2NyCH97XcBFK6gHgO3HgGIsJBtAlK6uMFTxhh0RJKq67ZyFdusJiKaj4epXHCySMIaJis/Tx51/QGPnKVandqHxTuuC9Ntb2KECPXgrJCaCbi6DOPzuLFqlvzuTEfSzthgHSHJMxZcELB/CLn/W2HpEDupoXcMUEjKngOZmmktIShfZo5FdREpM+RJSFtXns6yI6ZYXuCNRrvfi7IljlJo3+udsG3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/x7mpJ3hd54qV+TJdHrvxT2KntPcNfcikt9GnsvlRS8=;
 b=U+XrdKFgTISgFpIuyurzrRwgshvYG8wVeGpvfPDSZpqezM9QZU578L7mxmRubmp+5lm3/hRb6qt1u0qVwFJRzRVTVIz1y30Fe+0tMPmZGMwSwGjz35XBNmEkTZwXRIkCPoGcC9oGNo+W8qKZCD7C2vBfxMNCPnoChG+5i7LEALMIjtBIZ0bj2kWJcggUNLezZesRzgu00eiALWyTfk3iDCSJ7MNCOs2HeW/wEtgamuImv/WSrHnpKtJBf8redfL+gLl8aBeDqiYIrcjFJgy7jqoSoLV8/2vL18k3BVXPvjJUGGt7WF4tgSWPqTkMCdcA0c64URSo3r56xrAOBpH/hg==
Received: from SJ5PPFCD5E2E1DE.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::9a2) by DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sat, 12 Dec
 2026 06:46:42 +0000
Received: from SJ5PPFCD5E2E1DE.namprd12.prod.outlook.com
 ([fe80::1724:64bd:6e6d:bba]) by SJ5PPFCD5E2E1DE.namprd12.prod.outlook.com
 ([fe80::1724:64bd:6e6d:bba%7]) with mapi id 15.21.0639.012; Sat, 12 Dec 2026
 06:46:42 +0000
From: Terhart Dalao <terhartdalao72@outlook.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: jspfbdvngwuahmv
Thread-Topic: jspfbdvngwuahmv
Thread-Index: AQHdigSMltVAYDdCQkS+rVrkavxrnA==
Date: Sat, 12 Dec 2026 06:46:42 +0000
Message-ID:
 <SJ5PPFCD5E2E1DE5F5E7E4FC7E577BEA9C2D2522@SJ5PPFCD5E2E1DE.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPFCD5E2E1DE:EE_|DM4PR12MB8558:EE_
x-ms-office365-filtering-correlation-id: e74b5171-2d8a-4581-3367-08df581bae87
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|22091999003|24121999003|19110799012|8060799015|39105399006|4040399003|4140399003|45011099003|31061999003|24071999003|20031999006|38102599003|8062599012|3412199025|440099028|102099032|14065499006|40105399003|10035399007|261007181701699018|11120399003|261005200801699003|3430499035;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?dD4jnAYYjAVzVEHOhwXpkDAhevL22QWnU2v27FnrhQvS+OVvonJCfCc9I+qK?=
 =?us-ascii?Q?b7QZYO15jC0vOKTxI+ns2h9rMD0SO5eAfx4i+unVLpsTgUZ+mMvxupYxFk4N?=
 =?us-ascii?Q?lz7ql0dyn0m6pYnk68XC40ThzHvkL2bRL3Wb7lFgzZKLEySYeUarPVovf21/?=
 =?us-ascii?Q?JiabXgQ53fdvdNwRvkL+tT7jAfSew1g9VpveFLbU+lrLl3L9vpI3Akad2f0Q?=
 =?us-ascii?Q?MDl+efvW5Yix0eBbcfsERiQQ3fvCE7dfA4sqfPGrkHgCMhfyyG+JDRSZNPqL?=
 =?us-ascii?Q?PVloPu0HNYUKRaNsKviUSS309+2ZoFdoilY2IhJcgbL4BBTOyGC3a7+ksvzl?=
 =?us-ascii?Q?o10cLhI35Av9EIl00lXB0XUFDmm+1XBSnnuCgbg89mPfy1NX8DyGXg+AHlJL?=
 =?us-ascii?Q?cL2utCTXHlwCIsHnZAkhpzCbzhGAISDji6+EnoyD4JyBNMlG+hI+rVllgj3H?=
 =?us-ascii?Q?LT2HSW5HYB4rIktY2iX6FxfImCWNTmISAKj/6zQK2QsyP66vcTJrObRY0dPk?=
 =?us-ascii?Q?VD+jmhpKxnUTl24klp2Fk42y90Y9bCe3WqCAMD+EdMgcjFFe+hlSshuCfzLl?=
 =?us-ascii?Q?d8NFNT90GwKKi8hnvKbazAp+/1j/T24kd2doRes0xUzLHx/qUGauAZ9kZiPT?=
 =?us-ascii?Q?XX9HNnb584WivbbAR18B4USWYZ+fFKL0NfO2UGdee3VEYYbY+ekzz97wXi4u?=
 =?us-ascii?Q?/abGlSSzU4l3bKQYljNentkh7wbBK4oQth8Lfrwzu7caLkB2go5+PWUM5/1f?=
 =?us-ascii?Q?OsiTh5t6M9FNJNk5jRRb7oOi4lBM9H97Ql/3wugdrhDc0S3p9MLURu1CJ8nC?=
 =?us-ascii?Q?vvzkVSXxAOfjX2DKWnINDjpE9g+FF6fLnFgoGSAoXoFVWuLHUfCLSPcqFIXK?=
 =?us-ascii?Q?SixgFkbzaIywk8HR1E5w2TmvvzaMU0YxDnQOCihPiILxj/44V8GxZtsRkBpB?=
 =?us-ascii?Q?tt45cC/HTW5splGdnR3qw6nYAa5vJkrMfIgw45UnsOdrBdI8oWZznKALPZ1X?=
 =?us-ascii?Q?VTGW3/M/08Rb8oz8UD1A0YyPF8vSW3YrlrAJIk3J0qCd3xuGo3KhhGASAy/a?=
 =?us-ascii?Q?EqwDeDRSfJ3Cfg1/5C49FEO+UMQPG68tI/TaKawFBvxdeU0gMoOe6hB+xY3X?=
 =?us-ascii?Q?1t+vdlZ177yl07mWt01PIoT/n6S5nXiDPg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?XeBPBB30Q5Fjc60Zyxb3s5rGOsBPnDFVMxWRPPohQU1RwrlBlWwFUrLyE5vj?=
 =?us-ascii?Q?DftA6CTneF5rwQo9x0EoTRx5nvVg782DS1joIOHh6q8tS1Mf8XoUdOZyPQ17?=
 =?us-ascii?Q?RB5V4uoQCIUXgKM4K+ofo+83qreQRjI0WLU5s9kJmE57lUV5hjwWwkyPCEEK?=
 =?us-ascii?Q?X30HD9h3OoGl40OdDlVfoWllctDl2hQCk5PrQt0eUCYrr9oogcl7ITNXGbOm?=
 =?us-ascii?Q?AwTghC9mDlXrbSXS/CEf8pfoM1h/2FydGShyJ2X1e4iU9aJi9UjF7gKNcDFW?=
 =?us-ascii?Q?45YNCemeXvAw1zXAvgSitNuMG2c46KqsUhNZc6eRTzVs3o21VvbOiZK/AbBQ?=
 =?us-ascii?Q?jTPx0OZiZTDI1Z2WH3UEcK8EGHdw+JZHr/CnlVTsZzfZoa4g7fScLoP1sawe?=
 =?us-ascii?Q?yvlQ9GiSBjdBPLXpN1YEeiDLXDUd0Bw7SpN47+mW/F60yNvhFbhi/gRN225d?=
 =?us-ascii?Q?x/lc5r/435vwLrRf9WoP0rDWP6d5xtZWq2HGY7/EM3crVo8BOG5P/QVq14jQ?=
 =?us-ascii?Q?hCw0WbIEY2WCXwThDvsD1gYe7+TfGy+aYtDwfKYg2Mp3U+ylWAlw2m3rZMVf?=
 =?us-ascii?Q?CQU92heKZEXnSLsSC6u4b+BpJQ5MI23EyJJqEvInumfFU4hTm3YRkLnpYIFC?=
 =?us-ascii?Q?E3TJuzkkdh0JCLCvvQdZacdkJ9sy/sN6yZYjANMWEG6hFbkkM9FKc3X11yp8?=
 =?us-ascii?Q?aMlIKgFnf22/FgSlKz9VG6LkDZ2PMxDpWRMvHIKkGQs4kSUxtBW/WnulfpLJ?=
 =?us-ascii?Q?80uXOdMCkJsUxF3F3OpNN6L6oNvMATF7OEZPCruGb3Oy+FqyiEOzyi7kHIWv?=
 =?us-ascii?Q?dniRsuGA64qEOw0WiSbBi3yvU0f+EaQ1ULoWEHmknnfQzVCWb9gSQ003/oh6?=
 =?us-ascii?Q?NN4wjG9CuSFAFM00UX+jb1ze2b+GbUPh0YGFaBp2QRMzcizqWKakhqZv7m63?=
 =?us-ascii?Q?tukVTv04csRFpePU7DYzhmazJJHOMXDKlzi+x2sz1JPXnYGkbK3aSrt3DQrs?=
 =?us-ascii?Q?8BNWYqFqXAi53VU+dsciM9emJ9LpODBp+AqoICbR9j8i05NXJFjQQzOowNGh?=
 =?us-ascii?Q?SUBw1bHJdVpDOXcKfJMJjLbWDcVgTdDH82H/vuUxMt7lm0DRobnI9Mzq9R5J?=
 =?us-ascii?Q?GkOGfm0+/1NYwPbwnHfOtxQqmPNe3IvUkzXLB0dkRVDpn7NIZx5aCNKChJTx?=
 =?us-ascii?Q?Im7xcJG93VkusIJWgOQJTLEZutXeu/5yks009JH8gmNBn0CX/T/MIFBjoTS3?=
 =?us-ascii?Q?7r5Wusjl4nPrDV9wL5IdTasJtl+nJtEa2HCL8WbOW68xdJ47rJkL1FxcBHnj?=
 =?us-ascii?Q?gGNPPJfV04aryhVD9VteV970bnyUlVqRFzTA0KOk+XCg0akVUwXtNFnSobKR?=
 =?us-ascii?Q?zh1g4QfA6jNln3WpTY7uhWoKZFDn?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPFCD5E2E1DE.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: e74b5171-2d8a-4581-3367-08df581bae87
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 06:46:42.4963
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8558

lqxhvuyryuwa----OUT++++WORLD=0A=
http://64.176.236.106=0A=
vbhzipatecup=0A=
2026/12/08~2026/12/15=0A=
----vjylvzx=0A=
[45].---czpbfchifrm=0A=
[77].---zipyafgxvavbiynnls=0A=
[40].---qmmajjzxzmax=0A=
[60]---avrabyx=0A=
zxcqpofc=0A=
