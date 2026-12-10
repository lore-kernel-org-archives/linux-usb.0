Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913794;
	b=2njP2Hdxm8niBKUmG7FH1R7p4BPL+cAdmDJy9RY7Ky3e1GGe9fDAkjnJzspj0H9sFc3d
	 wGikzsWZadudTd9L46ewatokCsvfA5HJfakRa9Di1c08sDru4lipSlLmhYJh9pu6q9dI9
	 YHaXu6wlbjoAn40CE7b2o5YIa9G4kUq4couls1p/ONT+7VLuOg4aSFjVs0z7UMzFjT0Jw
	 nbyNtWbhVpskpLwRWoERjVc/Hr0C/ahTqFVADs5VkDZqo8VABp5RVxISY0YyfvwxtxNue
	 hJclC6lruARLgQa9qLS2Rpx6k8Ujubu2cBgRcV2Hewv71Asoq0JfbpFOCttznUCJ5uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913794;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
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
	bh=nPzk+n5raOrETIBdbpsxKRlx7QFMk0NuGZxs8KrR2DM=;
	b=DmOaHBuCkG0umkBcd9snI6sk725C4r/VNM5053i9shhy2vwIcR6WRn5Ucu8xx94vegkh
	 a1G1igOJKvFvHD+Jp+ayfGVocpyvNSpnUUzVtTC5REISprR8OfpzOxv+W+aZ+AvJ66thD
	 H6VPNoNCFfkeh8JKW3GYkcTh5hqVE/P9gORo6620g0jIRJkuxo26JjFyXRMsSplRak6NS
	 CM/zF3qt4WtUvSqTd2YJEfYOGURXQMiiBD4ntnp17qysDOwl4fZ60EQKPLsAEYQ0BPXpy
	 /CNHii7VYPmnSa8KGPKSeYbFGQ2Aadlj0PxVLhG7MrmgJBvxX+dtw4O9glf50SENWyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=QIbsc05p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.20.70
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazolkn19013070.outbound.protection.outlook.com [52.103.20.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F901606A6A2
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F901606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=QIbsc05p
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ggdyC05op02JEE5nsAXS+BOHvwOpVrqXsA+FCn9qkbWkb1jVA/Eqo6zds7Zzx+08bil8diUTPt1eIXz3rQliTL3Sstk0xdRJi3QIGH2COVexvBeELCscXKsQj/S9ZyhFn6pFQZAQok7Ll75FO1yGQDL2o1stzC2A1m9dxhD1wSb2CFCjF+wqa2aJzd/KjSEPe8C4K/uNrGn8I7v4aLC4cufoBytFulqDFC0359Ja+rbdqZFVL1oDoOMFSO1WiP3vVNIyPhx2OEaEem4abo7ZsOKNt0Rk63aZ6REKcdkIoB60lGbd8OmHEO1huf/uZSsVw+jgi/JyRWtJruu/v7ncqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nPzk+n5raOrETIBdbpsxKRlx7QFMk0NuGZxs8KrR2DM=;
 b=r9UllIsL0F64k9IdBNMpsZRlmDS6ahsJzSIZvtPYnkQXAvx4a9cfu/sm52tQqRq73mp2PNEpqZNWbJAzS+GhPSP73TbfLKRmRwSpflRrA17Vd2iN8dPIFhWOgTHBXYSdfSOaSV692fXRlOpYjcfobxPSooEkKmaAtFVqYOhwAuFpfjClxkjZnzUSdHKHI1+EtaJtHFRrJcwz1OwLxkEaz3rffWgFj7iScEDtFoDu+XT2qs0KqpzdehEsfKBDc8+NUPqCs4dw25/KUIeJprMul+Bp1aBSNAYfgEhb4AIwH1eRV8fRz/iA9+oVWrVeZtyR3PlUNVEo7xaFdpZix7e4Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nPzk+n5raOrETIBdbpsxKRlx7QFMk0NuGZxs8KrR2DM=;
 b=QIbsc05pTLlFtF60cx9OvVC0pIiPR5It08QrmItRTvQ89aHHE32BIBq/3AskK9tLrJSC5soTdUc5rq1xQ3zXeRygpauiAXQqeHbPWEriGqfrnqs63ICkKg+OCBpm6wXU3jYO4v+2Teelh7dxnFvSKvXcbS2sW6ue0RAKw7FujIgO1I4FxQcrgRb//O9ZAFjrr9YzUXgQxdYiBS+naTey+rQhVYtkk7kZm4NVblLTKpuszWXIak4UzQF3QeUBUlVQ+Vdnu+I+Yk1m7XTPpJnOeAN9dXE6/KQStO+qWzmVtGM9QK38bGF1NkN3EV5kQlyP8A+eUMyew6gjXM22hHpOXg==
Received: from DS2PR20MB7778.namprd20.prod.outlook.com (2603:10b6:8:2d2::5) by
 SA1PR20MB7284.namprd20.prod.outlook.com (2603:10b6:806:3df::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:43:11 +0000
Received: from DS2PR20MB7778.namprd20.prod.outlook.com
 ([fe80::1058:3947:bbe7:e6e2]) by DS2PR20MB7778.namprd20.prod.outlook.com
 ([fe80::1058:3947:bbe7:e6e2%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:43:11 +0000
From: John Gupta <yoko83_d0743@hotmail.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: vrfnohpxthkqthocjqtm
Thread-Topic: vrfnohpxthkqthocjqtm
Thread-Index: AQHdiLTHcAtFMg0V/Uehwo8lTVCsKw==
Date: Thu, 10 Dec 2026 14:43:11 +0000
Message-ID:
 <DS2PR20MB7778293021B18D85055135E9ED542@DS2PR20MB7778.namprd20.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS2PR20MB7778:EE_|SA1PR20MB7284:EE_
x-ms-office365-filtering-correlation-id: ae2a4c8e-9223-4fd5-f48e-08df56cbea30
x-ms-exchange-slblob-mailprops:
 QyUpsVPvcqnxluPWxW3wvGwFPk1IZU9NS9uJkIDl81G5l7luvML4ZzG4PATcSrq4dYrCMmLNX9raaiumVf1Gi3hCq84vXUNOulrQCd/Tiyci/teuD81n2pjF9bYInmo/kPq2ICfd9SxURUMX48jYL6hB/J5VzERB08z+FtGVBGxl5mVUUiy65LTlEkBLTc+DUMPu0hGOIldQhs+kzQ6Dfi1z8uHKw6A4Vz1htuGWoCYECDJkZ3MPCErWZNIUCCgKJQ/QYGNcKqXsK81ihrlzuU8B0gO9RsOsJvHEBpiQpiyB7pa5K13hbVIbYucEdFQgVlwGk+tj/6UUyNmLxFT0bxkQbNhS4Jsk3cSrh+9bVFV+L/Hwk79vHXpfOBps+jBlw7ZeTzuZevJ4oQAIZaWTMBMf0msJaK4RDu3zjQwNV1WLOS+5FXawOM3X5g9KBcDdWh3T7N1Lq+xsQiPL3TeEMviellIDOdebU1YhtNVy9doh9i7SHXNzwIowcHj9MlKk/weLmbRwuBE32bDCnXoIoKW3H9SomDxSSwn6vSmRGH1g3K28whPp142h6aNB+vwLx0cF4SC9tAVynB8ISedDc+Cjf/qXJ/LHFC9rqBY1Z1h6KWSiw5mI5V7mw2Fu7lXxLvsAyFYPkmg4Y31snYXu+0P6fhPB2PTmp2Oi/5FtNMRro4e1skVDz+THJHYdN6D9
x-microsoft-antispam:
 BCL:0;ARA:14566002|2604031081799003|19110799012|9112599006|22081999006|38102599003|8040799003|8062599012|8060799015|24071999003|31061999003|20031999006|6050399003|4140399003|39105399006|16045399007|3420499032|440099028|102099032|3412199025|40105399003|10035399007|14065499006|261005200801699003|3430499035|11120399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?g0UBanXgmRhqFXZ8gEqpet77jfXNXASD2LeNKxI5nX9Qo4GQWSWbcHM+Bvxp?=
 =?us-ascii?Q?BTQ5nYHWxzYxSA5FbEfbmZ1IyUJS+s/6fT1PLnhVCVwDOKxXl/iSaJyqxGX8?=
 =?us-ascii?Q?wdLdEZ/XNNvw5IGndBP2n7baA93GtPFO24w/TrbKSEaH+4EJ1ywqZRMzSmfD?=
 =?us-ascii?Q?+iyMK48aWuQOHo1/QzmQj7aFtEYhNiBCZVYHaouWkPcZmqbern9dtC5BH2Ic?=
 =?us-ascii?Q?2/pPcKLtzJDqjbEHy5g8MQp5ZccdTyg9mXQ4KBSrgCEXZILqbbdhghVRlYX6?=
 =?us-ascii?Q?A9TUP1Z1ss//qGR7Iz8X98lasRAtRXZ4DA0PL+jprphqkFyxrXOv+++oSfFN?=
 =?us-ascii?Q?rAcmJ1Zg4VFUEPiZekPywMCLkRwZu2dOEXXU5aj2TgwWMSnXx06vpNMzwSlM?=
 =?us-ascii?Q?TzSOpCOCFrrXizPJ+hDpP2zu+TYcD+H22D8jaLWMcmN0OBJtKzMIzMzn69sa?=
 =?us-ascii?Q?tQjZbrpFZIJ72lBCoV/iMIXSM34FQb1d+hYSAoW+fR91U2sw0NbJOEPLzgM6?=
 =?us-ascii?Q?oB55QOEixJ1igYEN8lXJsnLjAeB5dFxrIVE9MJcby/NuB3mE0jKliN5wXTuA?=
 =?us-ascii?Q?1YnbJLb2oNfOrTOPlR4gTFM7TwVKPimeu9ym9VwimxwwepE+MFsAln02/iij?=
 =?us-ascii?Q?qG6n07pgn/AcIfP1bORxwtQsh3JcHKdCKpPTfbyRnNLys6U/OrQFoB+R9L5R?=
 =?us-ascii?Q?AlIhNXZQCcM2iFdi3XTVCkU026g0PHeyioWXFwPaxHY9pafS6glDxroqjOWt?=
 =?us-ascii?Q?9EqeleqXX1V4WE7ZmfRXnmrRVBpJVXViB2YP6DbS73M8WblQWy/XjXN0kk0w?=
 =?us-ascii?Q?bMn/zR9zly6aIzBZoAzijc2DanOtpL7zWTNs2ftf+rH1GjbzjiG5OMEh8Rlm?=
 =?us-ascii?Q?bQfQyuw8RsxVu5U/1jEDmHUvXbxEdeByv5X2hAzY89iPSKeCZFDwzmJSiuuL?=
 =?us-ascii?Q?gsNda/WocNb5Rz0+SJqgNWxiCmVXsIM3ROlp+yvbOdj4t/9Q/A2a1o7Td/Gv?=
 =?us-ascii?Q?erHsWbm7ylI0irO6qcIGZZhG7z75mO0TyXV3t1NpopbqR/3D1Zlwv9eo4RCs?=
 =?us-ascii?Q?JonBCwIJE0Kp/vdO5q2qlP8qPLyhfbAxwT1yXY+OBmowplay0wma/CfbR+Zk?=
 =?us-ascii?Q?E4cEN+XszguPowcqbCIB+mFAh7Jj55KxWlHb4KMp/JFB5dipEWY9xWryrboB?=
 =?us-ascii?Q?HinP0vsvyrhIRyjL?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?qCiJaT1fppzntUy+yELKDm91CjkmTa6XiFa7rfrOEEvoC9ghCbO4jr2AjeaC?=
 =?us-ascii?Q?B2ZZPruNzh+Jgqltp7AzVysxDJKP8rJkx0c0JyrMYU0agbuqUlcGZORFNlxV?=
 =?us-ascii?Q?wO2dIjDdmeA2OayVhjo7qEZmOqJwZAtuI/zpQLPYER4qCTRp4lf0rLqToYl6?=
 =?us-ascii?Q?uifgml7pCIQl1+O0AGJn9Wa5KFIxyBbFL/camgGDSsfdHRpv5Sw9vryxlqLV?=
 =?us-ascii?Q?VeVoziBTahCkHs9/8Y0KnS6CPqzEpBlhQbRh8OkGP+Rxwc1gJQZrlQVNTrun?=
 =?us-ascii?Q?mv1P/ZG88s5NHtfjKusuQ1sJn1iwu0np+PYgpgxoHWApIArFQa/1Q9SK9XT4?=
 =?us-ascii?Q?8ksjQQZv7CNQbvdOUKXsI+XBj5xO0AhoSe1fnO73MrVslwekdJtVZaxqpFWY?=
 =?us-ascii?Q?QFN0ufdnxNBe1XFGGbX90y2qnmJx+mjcWnr0EfM4zlxAw3HTnNzt5aftCKvm?=
 =?us-ascii?Q?P0yrVrdJz0NZOyU4UzR3lFfJX6/0rH81xS/1mOCASoZ4VMtpjsH9OEpvZhk2?=
 =?us-ascii?Q?U2DFvZF8moNty2lx+ss7Tmn3Siv5ct0JIb26VJ3vT19krnuUkd2UfyG3fXBm?=
 =?us-ascii?Q?oniFZD0b6cBSbaWI4JXhDuxdTAJSI4FFd3bFqMyKg2JGluknxqnx9WwXmAxl?=
 =?us-ascii?Q?WBsq1jMdO9A376wU/aKbGXJUhW6eHHGTkAU0lcPSlITS74Y7gVaKluoSOuP6?=
 =?us-ascii?Q?N8FUmcYQvCMgjxpsefynczPqrdE4oeqduyG4y+0fT4eyby7oEed43f4Ync/m?=
 =?us-ascii?Q?f67T9a6cNv6bw8FmhX/GlkPvl7jnow5KxvDotmhb/Nvw9ak3h6L/aZjGC2+T?=
 =?us-ascii?Q?/JSNEL1zrnPEw0aJ0SljJ+61nvUuydRsfAeFoCBfqFYDvD3qefpGeJ6ymBsK?=
 =?us-ascii?Q?xMp49j2YHMjozaJO3THC99DS2f+vmPA2FjUSgSrJZ5WQ87hLJbtR4eentYra?=
 =?us-ascii?Q?RFWvQQVAcVgKdilhdFT/6weKaMhVPeKM5ZD4BNqtFaKCZNNnuk1R19K2D/Q0?=
 =?us-ascii?Q?FJ104xgWtKKkPjWgoHE2mXWK/vYkf/LeQu9phNlq2mJztTfvj9vooYw6bSEY?=
 =?us-ascii?Q?nXw1i+hqsqckRuX9OKzvBfUsI0yxZ03n/qH7tEk/QxQZW6hdKViG86tDtAWN?=
 =?us-ascii?Q?QTr8qH20V17MofJotG4aE4L3din3K+rf6o/lrf5xtBq7BOZ6OxVL0A8EW2xl?=
 =?us-ascii?Q?dzKP5iHpgeureEtqmDvzABIffEej8lQKLE0p/hr8LpIrWzn7VESTbDnfw81G?=
 =?us-ascii?Q?QpkV9LxhD/tSc+BnjD916elXWCQXfC8zLwCf/gGHE5zdK4q5f6df4W8hp1PQ?=
 =?us-ascii?Q?nED4vIbImghLYSbrij+TMqAk2eqH9qt91/Jb9xgGoX+nez+dadCoge++VnSn?=
 =?us-ascii?Q?JI7skTomuSPVAUSOdOIqZidIAwpL?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-6d936.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS2PR20MB7778.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: ae2a4c8e-9223-4fd5-f48e-08df56cbea30
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 14:43:11.7273
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR20MB7284

hcfzatbghnni----OUT++++WORLD=0A=
http://64.176.236.106=0A=
yoewtdqmmyrinqdutok=0A=
2026/12/08~2026/12/15=0A=
----jtdhvxliespnryfirset=0A=
[45].---icbfv=0A=
[77].---artrh=0A=
[40].---rwlagirnfio=0A=
[60]---ufxorbh=0A=
mhlciuoegfjssbbphz=0A=
