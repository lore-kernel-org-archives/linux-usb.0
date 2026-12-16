Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797398843;
	b=1FgAbE5JSB5fhnC1/zsTWHd8YGHuKaBw0Ktyl+balZcqEWdZcjm96vGwKxuRLge6or/z
	 46YP+6s9yt4xCK/5OeKIrekDjtLctq5jpSL3Q0AECHD18QCkLNn/Cgi8+LxebOjpuMVfC
	 jeb4p5RTljbwrXFjzku/GGC3synJxLyuzHBBo/It2jJLaPBHFfGKmOvcdVdBA/KVn1SM4
	 qbic+a28513pkhYch9smE7C3XMBw6gihehJFup1CSPgtwxul1B33e3e31BRPilCfAZz1s
	 RUN+pQOTv07K8i6EUVxYOkWAlqgnN1ITkP36yhTRinaDcZjB5w7HVtYIR+YR1HOBrdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398843;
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
	bh=zPpZgCVByVStyWtIrK6GeAuNgHo2xmIzc7kxBIvlkNg=;
	b=PGRBSnS6dMezEg7rSoXgLec88sHfqosh95FSiFNTVWy+SxWm0FSzzwcRIUxRwDumTgUm
	 lYZXm0F5L1JEUvQxWOWezZhp7kwbgJ/mFk801UopSY79Ei9U9zk4Tj2F9YtyzWlyI5BxH
	 wfxw5WaRPhgd8uidiTZiYaHxk2IDYerL6hgpyn1haNm1shnxWCXvkLLbol0cae942aR3V
	 5G1hNnrc7PyW7gqjTwnVqag03lIjg4eClG+KelMlHU75XMNPi0mn8YAvr1Et1+corkgli
	 90DqKbQVFtFP42UOErTU2M+rtgV5q4VM0gSwicPw1tBC7C3pazoUARDoLUHrJfbd5Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=omYPEw4q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.22
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010022.outbound.protection.outlook.com [52.103.12.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0CB606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 05:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=omYPEw4q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxgRXLXrap/KJwiAaUghd8Iyu/9DNblzfQPA5moSci9JlATke5qYD3eJJNh9out68nrEfID0XFBlwcWKodZAJv8KwSgCiuujHmYNlTkhGr3xNz8mKeCz/h9Ww6rnuArtunBnL/lZJdVBz0ctmKmDOeFrKjz4yAxwraiqyWQCM/hVpyCx48LFOHj+RC8Nd7rYeXtj8vRMs11Ve28R53xZKhdPa70Ha+x2u5KAkysydeLPf4Qg/6+x1E5b0p0weNWPhkJ9wOvIU2Dti6i8lPv4TNLdU1sLjUVSlpqoUiC0lK2m2EqTWOn66V2qrbAaDcSYQyocDwRwFwXz7PQOA8B1JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zPpZgCVByVStyWtIrK6GeAuNgHo2xmIzc7kxBIvlkNg=;
 b=BARxkZXS8YFwFqHH0PrRBrN7OwykdDDK0gnhgVeInlrhq25siTNczX0F/8dm1sBcraPO9/V9wSQRdFfjQcoG7tKQN0amMLzaTp4rAzY2wIsgQIGbnrkDFj2nc1JVQ3knojDvfiIXW8NBvUkPO0ss4YI4uIxGvVNp7jalPvsDF+DStILP1bBEMmMjiHckzwnTGR7QbA5kXUqR0FJM+/8eMw779vTnNN8lf0ryjoFaAnGN5dHdYbV5spK4GGcUj5sWSi9ubiAcQJbBqvehQxYGf0zSBMQ3pS9PumTcb51ynFlLkgVcbhJyS6gs9tuSR+i3VkvB5JG9dqdmajTtH0ZaDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zPpZgCVByVStyWtIrK6GeAuNgHo2xmIzc7kxBIvlkNg=;
 b=omYPEw4q8SkDEYk7sr7ECQDxeWPyfua8hZhH6eukOUboTW+e1ZDLeB4bqlkLwN4bU9ME80NSX7mVgMdOa5N7BGh0IGMTgEDnoO8DuXisZOem/a4bMAChO0b0LothrzA5tg39seMbnLLYgyCjuoA5cAhxSIblFDZU7ySa8I8aHelsQ4xl9gVkFCoLtGkf0akSw9VgMRZ8XvjjZeXsKDNWE0nc6xwNT0AGL6hqsGTOvltAUayj3n5I2HpDjjKdV+UstQn2TfE2AQHJoEBYIp2DsKjnIkR5B6tye05V5HfMOyc7gFMaUfBgZhX7uY89v1HutbRiY3JzQwnx20AGTuNQjA==
Received: from BL1PR20MB4636.namprd20.prod.outlook.com (2603:10b6:208:393::17)
 by DS6PR20MB530462.namprd20.prod.outlook.com (2603:10b6:8:4c5::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 05:27:21 +0000
Received: from BL1PR20MB4636.namprd20.prod.outlook.com
 ([fe80::1bbd:ead8:486b:3b4e]) by BL1PR20MB4636.namprd20.prod.outlook.com
 ([fe80::1bbd:ead8:486b:3b4e%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:27:21 +0000
From: Akari Johnson <sergey71.al-88481@hotmail.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: ejprtlgpkkc
Thread-Topic: ejprtlgpkkc
Thread-Index: AQHdjR4fNOlOV33RsUyFfzLN/eqvtw==
Date: Wed, 16 Dec 2026 05:27:21 +0000
Message-ID:
 <BL1PR20MB4636DDB8620F051F5A941D69E55E2@BL1PR20MB4636.namprd20.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR20MB4636:EE_|DS6PR20MB530462:EE_
x-ms-office365-filtering-correlation-id: 3d68e851-4963-4f48-4d5c-08df5b354234
x-microsoft-antispam:
 BCL:0;ARA:14566002|39105399006|6050399003|4140399003|31061999003|8040799003|8062599012|38102599003|8060799015|22081999006|20031999006|9112599006|24071999003|19110799012|2604031081799003|14065499006|40105399003|261005200801699003|11120399003|3430499035|3420499032|16045399007|102099032|26104999009|10035399007|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?FqRAZFyv/cRFefnk2OU+esUzYhtAIK4k7iZc9QPi8gTC41woKLm2onGH6oyO?=
 =?us-ascii?Q?hZW4iglpTI3XJwYwoSlctm4BGgO5Zq4kIprkeIyesieZtur2qJhg5jbasNV7?=
 =?us-ascii?Q?1RUh+AireoUR9kXyIrMDWXGjYzp0TT5gE3DPDlCnNrPPAdysSkZ52vpaGFNv?=
 =?us-ascii?Q?C4mVlQeM2BbM5hmk7IWBzAJ2Vzy5qW9HX5k6Fqp0fSGDwcQlPI5ndYDZOslT?=
 =?us-ascii?Q?X2XL0DzhhZrh7NlBn5Wb23pVvSD68naDQkMF71uox0FAs9+2i8j62uSFMdN6?=
 =?us-ascii?Q?0ky108Th14u6vB+j/vyKwVER80ObY3c0j+12ayB8Ei92RrWDmkeqpFWYOO5g?=
 =?us-ascii?Q?X4u0KPX22+5+uk5azL4O4GLCCdvsrl5S+XJipX44C4yjsALZ3NiTfj11DeZ8?=
 =?us-ascii?Q?Et9AeDyMqyyJgE+Jww6aCzi0v02ipIvAmFEPW5ZjMjWKsbfvzsGC9PdZYjiT?=
 =?us-ascii?Q?qs6GmmoouMO2/dpCbX9A7G95T9SgXwJTcSm7REd6pnXq5mQtxiET+zznGxt0?=
 =?us-ascii?Q?dvf+zCa0VZcfCZKFJidFdOUxPr4d9ahPVDWl1UFR+HypIF6v8hXZRAiGa8cM?=
 =?us-ascii?Q?3SvAqE6W4FfAG3ZES2sQnrxQDHQpITekmC9Oyb7SE/2YqqJJBlzorCZQwi+T?=
 =?us-ascii?Q?50ZCC2AfQN496QPhxBRALFx1Lnb0n+GiFhnOQUnEl5NbN7zvNZLfy897C2Jc?=
 =?us-ascii?Q?Kzfka50wg9I9dDUq7p9FGIM61hF6Rmh+hnnZThmGdXn+UtlK1v0va7PL8aIa?=
 =?us-ascii?Q?Ty9qEz4ujuBYT8/MnXjyZ/qu06pRC+4Av7mkOIzOCM4LHeGpomSUIq3bXY+x?=
 =?us-ascii?Q?3zQbjbAxnCWBc+g9QR9VPnlI+Ymn61e0rOa7w2+Pn300B1vKtksEGMyLkXhp?=
 =?us-ascii?Q?t7b+Vuctn/JGUfJCFdIJjXdvn3QU7FffzghsuDZDbKH+9UdnlFhlnxBF3GA7?=
 =?us-ascii?Q?4EvmBWGAajLpgsKdeE6s/kQ6qdobzCThftR9Npb2saiLqIdcLC2mWYqdqbYk?=
 =?us-ascii?Q?d1/5xJBf5yOj+q2lyjN2a4exP+Bz62x7dCW0ghXRi/pAJZBd2gDTY3iA4wc/?=
 =?us-ascii?Q?Rdc4j9qr9wxmj4Zp+UrzZLX+H6aDvpZxwRLbDZ+/U4ptrVZ3RFGURTVvZ+MV?=
 =?us-ascii?Q?52pyhgdSDESrJ+AnjYq6k0ptlC1Em7TbQw+Pdnh0Z6XpES4HHz+zPV3wszMf?=
 =?us-ascii?Q?tVhavZxc/SCZiC7O?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?JrVqEuhYudZzEZBfVsPyEtnlBzGffjvOBxW/Pl11DsYFqxmAJ/WFo29dmd1/?=
 =?us-ascii?Q?AX+3/IlXYTxiClNLAn20CyC8GmT4d05vhUb6mMzat6qYJDuwkpnCBskHfcGS?=
 =?us-ascii?Q?DIP5TacK74f9egLDSNcVj2PPTWDmYia18sZA9U1QX6Vm5k7BOiyGrcyIjQSp?=
 =?us-ascii?Q?BrBOuuMff4MfShesBMSEpO3TNx+laIoLLL7qNtMf0eb2UluEwiswJXeeGHSK?=
 =?us-ascii?Q?MMlbN9yRvlUOCvdjPGsU95jMKMGsKutOWZv5S9LmjtJgKG/n+vhoaDD6Bl0l?=
 =?us-ascii?Q?j1scWsBEEvDhR80O70miJ5+EwD2NLWOR9cM0ud30uU3l0H4MgmBm2mVAoMmn?=
 =?us-ascii?Q?qLq3LGuKDpXxoyXJxcLANsV2rgveN/ntzYq4T73ClX4Itoj9seB5dOF8ScpM?=
 =?us-ascii?Q?ZAlgVJnXvwNPf09OYzfoXnwnPvgL6rKNvc8oVybqtG/ifQ3Vq/DdpaBFlcV7?=
 =?us-ascii?Q?L62b4MNpe3hi+M0qfNaFjvHzM0McE/ctUk3/9fdy7Pe4TYmLcricUAlLvVB+?=
 =?us-ascii?Q?QQlLKayRvYAW0dpBC4nMZ6U1hOK0kjlsJuKIbboygQA8wb6oztcT0MKvL2/W?=
 =?us-ascii?Q?5unwFoeDaGoc2lTYonu67WE+XYHpGUfFnxXWZAeNSaq9YlwCnOZZd6D5qXCO?=
 =?us-ascii?Q?/dbL4Pweipbt1iGtdZ50yM6xsczY+sN8E/iWaAM+HVRYhCSXVyUQxiiizrcR?=
 =?us-ascii?Q?ng+8JMtoEiAytOQL0pQ1zv8Jo1TVyAwJo1ZDbvnH8izImgwybCs82Sm6fUJk?=
 =?us-ascii?Q?AHT3ClSPv2GmzBSFprZLLpPAaYblyrIeZU2MTjabduE3MrJPpeQjTIoWqgLB?=
 =?us-ascii?Q?7qVdfpTjgE9eQKaEN5X+SEYhGBnWghmZqV8uNd8YCTeQmpayb2GamXdhUp9c?=
 =?us-ascii?Q?7tgglZ2SN6AnV5KGsTV6fUSBxqIU8Jqqheho2DGKvA45NRpIL/mfsHHDA5Sg?=
 =?us-ascii?Q?XiPWArYARHkTS/mps/it9SBYeGsEFDfzfZ81JOmRq0EslULkwNIRAu87awrI?=
 =?us-ascii?Q?qJu0BjEfUmIx0q453mVBtKfSO/WTtepXbaJO8nR8k4kZeX2xB7XGCTR+b+JE?=
 =?us-ascii?Q?rr1xK5CBHWiRFvLW0rQbtYFF0Q+mWLwbqe6850d2x4swPeYLpI+A4N2vTSeY?=
 =?us-ascii?Q?G6nT8Tbj/HERU+15+1FzkVcWpS2JmLDiP3sIBM4aBFvlKxgTjnYuZxL/UWG2?=
 =?us-ascii?Q?9QP+SJTDhG0jLZvunNpo7TgyuHes+i5yyq5Te5i85bgoeA44KVxhuOTG0Ahh?=
 =?us-ascii?Q?K7sVX1CAhjjJb9NOcbq0ZkjLcUAmnZD9wwiXD8nHT5tPnDUc2pf5IqqRh8KQ?=
 =?us-ascii?Q?OGxhKCxee4UhT5o5aSsNQEo5vrF30ZM2n9413LO150iUlk1s1Amm+THB9G8O?=
 =?us-ascii?Q?IMJWhuYhHOHHzwSqnk3xK1PHN7/Z?=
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
X-MS-Exchange-CrossTenant-AuthSource: BL1PR20MB4636.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d68e851-4963-4f48-4d5c-08df5b354234
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:27:21.1378
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR20MB530462

npxomqjjp----OUT--->>>WORLD=0A=
http://45.77.242.92=0A=
bolzxfbsvtwk=0A=
2026/12/15~2026/12/22=0A=
----polepvvnbfn=0A=
[45].---qpnlr=0A=
[77].---ubmcexcmpo=0A=
[40].---qghsuyof=0A=
[60]---gbxprvouhccss=0A=
nlhtfazugoantmxn=0A=
