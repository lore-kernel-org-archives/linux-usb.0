Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242805;
	b=MqAO4Q5M7+h4qrziklhUP29JOVQ5ivWbfnFrzn5CMloqQ3frBh7nhp1qewG5mOiPM3LO
	 fu5oJZPJeasAHl5B6Spoc92h0OAYQvLkdSp8RGw7zHPhDnmM0LemWS8kEGGyxlXKbQcvC
	 EcA63YS+PWAviS9t3FogXmuGSyMsO/Zs3TojEYxl993cRWPHOH4NftQUVsYc/UNw1Pmar
	 ANNJny4FsAPIh6G5FZuB8vVVQbLBdjTIQ5eYoCXozOKLp2oV40C+qzlPcNDCA4L4oiw+H
	 nAhnMl6/LvOu7StVEaYITmpfPab+e02Uy7F39MajRbZvj97XyX92COjU5VUJLhP4+RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242805;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HGOATce0YS5hNLV1euCEpNu5ZKjvx1WNU1XowepmOJU=;
	b=MQWcrvk+U6Xj1zap3i3l2WPxkU6F8oNaI08ylOud5iCCoAHqGoBgDY6ViqecZKTelzCz
	 0y086uIx0QMPwwbBWZx70w1a8ovY/XoYoV06BvTeY4kLRR1V3V/bMZQPebLffiwuPw0kP
	 8il6qh2fMJ5TklAckAm0eUfxPUXGUN0etSASOU2hAYvaxHLoh+66yjAbkRCXMf4JTJzTn
	 QYbdYrIbClez3I5rTpobaCtN8kNHwO2utfJkEFUM+dINL6Kw9V7lTCQ3oVoUxzLY38TDI
	 vkLq4VT3nCedV8N+m4q+vBTE0UhXylbJJrgKQFdPT+aJMJMomANdub8GfuFL9SKazZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.126
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2126.outbound.protection.partner.outlook.cn [139.219.17.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D14606A31D;
	Mon, 14 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PXIW0neQUSlKp8NQT1n0q7BJPfAxlB68lmT9lnzBvavaKc5Dv092jTT9T3brkL2SiMcyVClTmuqiFhpyqu0+PxXhBBlt3HqU6GYEdHpgRKpOt2d2f8VBG1LZX02uzlKixbqOeyQ0kZpEy+3A3gTfvCEom8wAS7x0HVYkG5WgdzBa+tHUzcBqojC6Mu/jpYZJwmhOAyKWsQldZfAUrt9RV11h05wb62zuM9k/DR+q7r9nByz6xZS4sygaLeY2mpckSH3ObBb282Rw8vtRaE+soD8amESyxSNuq07hBh3hoYPE9zbaenhPEMNaimckOfrauiHyqHINt1Rm8fl0GEjzkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HGOATce0YS5hNLV1euCEpNu5ZKjvx1WNU1XowepmOJU=;
 b=crkiw7X/SuIpGHwqvZdHplVAA3wkU/02ydCBVBtUPmrs+hFaN3Qub4jKFg63JNUuvUc08EatsvhUZg1yVpTwOcMYVh2+oEh2K1h1PGJvVSvIy1l/OzwIYMlMQifXH/64xIrFZFMVIqsUCkfPXWZeZs1NnLfPBOgZCcAWwdilP5HJgORF23tn8HiZ4p70PoDYNhvcvPt8lARpzCFcGsHGG+qnLduUHQLm+P37fY5yLQH33peyJZxqVLgJEwViw4O6MP7JjXXY9J/fqmRMEEXaF4fCWaEihQEmBLleYUILjrfb2A97B9vm/y+A0PYAUCwJfNc9HpehsZHRv9Kx7CLXSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:e::7) by ZQ0PR01MB1063.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:d::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 10:06:29 +0000
Received: from ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
 ([fe80::d777:e23a:d111:5fa1]) by
 ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn ([fe80::d777:e23a:d111:5fa1%4])
 with mapi id 15.21.0688.013; Mon, 14 Dec 2026 10:06:28 +0000
From: Minda Chen <minda.chen@starfivetech.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Rob Herring <robh+dt@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor@kernel.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device adapter
 port enable quirk
Thread-Topic: [PATCH v4 3/3] usb: dwc3: starfive: Add JHB100 USB device
 adapter port enable quirk
Thread-Index: AQHdhtl+AZuNb5UYFUCNP3uMYyionrdcV95Q
Date: Mon, 14 Dec 2026 10:06:28 +0000
Message-ID:
 <ZQ0PR01MB1111ACA8CBB2E7555F04020CE6502@ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn>
References: <20261208060048.53286-1-minda.chen@starfivetech.com>
 <20261208060048.53286-4-minda.chen@starfivetech.com>
In-Reply-To: <20261208060048.53286-4-minda.chen@starfivetech.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ0PR01MB1111:EE_|ZQ0PR01MB1063:EE_
x-ms-office365-filtering-correlation-id: 9d098f5c-801d-483e-93ea-08df59c9ebc2
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|261009223027099003|3023799007|38070700021|22082099003|18002099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|56012099006|10067099003;
x-microsoft-antispam-message-info:
 OQVZ0C6zbSaESV+Nu1qBKObf0BYyegrRn42Zc/lonzEGIz08ABqbtlHpg0e41T55HyxtccKS/ChgOnZ93krd4wpbS8LpwiqQzrvSQb/HAn2BczjZ9vbJABFmDTISvgYUCsmluQ4qIEvWRcIxjxCfX90CYi4rRTZLBZQzHm2D/1MPbMMKol8grTsxmdhGLWC/lMa8QJkH5qX+vCvhzhKcaZNMyQWKOsPY+OSMviTxvEjgu/jWap7hqly1MEQgyTFkUlG/RJJph2XHgqx8UcOOCxtnyJrL/0Eyvn894ongjQjwEzSbJYDA6F3/vpjD4mInPsMa8NvtbjSvPVc8xOVmM4217ZTeCrDqznU/WpB6LI4S+OVKG8TP96wYDKP6uZkoLMepB0yyVUGlPRPChwD79qoThDhS3BaE7ZcVUYaRQFNUt/ReTcuqapPvecnV/IZGADXYzprb0CuOXwhfSTWF837AAMvHB1SS1p34/La8puRAPdmEMvCZ0vpbjJSJd2aVFCR8CNbHFdNDBPYjTinoa2qKXnNVSuSoG/C3YzzbUB/1wwmDCw0FTAKAAtLqtBxa
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?GoqwspzFsZ4CuIdiPgBVbJoSm2szqIzUczsy6cjbWOeigt1o5TRUryNawSTU?=
 =?us-ascii?Q?8yBO/1UUEx5BGuqEstdCT9w76QpOOqhRZ8nRqIoP4CUDLyPkUaRqz//snifD?=
 =?us-ascii?Q?531bxtkVAarITk79aZaBJ+wBE8X9Prz96b5KUa8KmHfgIRuNLcswKBt1OQNw?=
 =?us-ascii?Q?jhoU4cmDmqUbSeqQjluoFu/i8DoIqhA+J0BQLyi7wZmDRF1Yqrk/iBoRhxz0?=
 =?us-ascii?Q?Gs4lGqMwrw99BSTgOPxYu0S/6+7/OqKOe1iy4tL9q0hKyQJwgakcLv4nDd8r?=
 =?us-ascii?Q?pv7KrWUP5VdHF3A0t+jjEdn83y8du9EXR+ebXfX6Vlt+pZjEf/WXIx1J7pwO?=
 =?us-ascii?Q?9PMEgELCQx57gQswtOlVOB2lblM5+GKoHDQbWDoAO3RGA4Eu2O7vwco/G8Ud?=
 =?us-ascii?Q?RDJrwpPJD/F7yuuwDWVUlfnxYiJpLHB9BVYCGQBfNZad9Sg2dDpW1nVlyxpf?=
 =?us-ascii?Q?XsO/gXRNR/38sCCPSKAb+YDz98aONRuw8PIZTM5ecW6be+XQzgWX5ckbRQIb?=
 =?us-ascii?Q?JsKcCm2y6JADa/TmkF9HOgJr31ywUG6heAHBINCYRIh6dvTLmJWTySxwIqBO?=
 =?us-ascii?Q?vC6X7r1PA0rF2OCXMaVva8X5VqqrxY5Q3Di4e0uZBO16y7VTJH9yQzg222M8?=
 =?us-ascii?Q?Y4RT1ZheB88goqGOaXycgoRvKLRoto5Ms9fWx139r6UWIP+LXOBQkOsTxLNe?=
 =?us-ascii?Q?DkmW+A4fyke60k/lZF6hVzxthxW6VfJs4VfBQvNPAQqjrWdztVnSGqlCi7Jn?=
 =?us-ascii?Q?r+w+SqTLojxQl050PEQp+QR3QphegA67I6Xdos8Fwt5123nNPTtKfc5cxbOR?=
 =?us-ascii?Q?RTCnqdv3whDTLCGgjAbAUqurm7kXomNbwWjfJG4srKag78TgL6qyLfmr5LZT?=
 =?us-ascii?Q?8KSolEhpIGGm9Xpg3P+POkXyZ1FsqyTYeaMjpGRBT5fnvfMJqwZgTPXKzMzG?=
 =?us-ascii?Q?1WkWJDl2g1JOiu8Gen9egVimeL8YVcBp9c3Ruj1TqFu3z8mOx1EhubxTq1qO?=
 =?us-ascii?Q?hnDzwGbz7thgSYZwzYGAeAtERjLMr4k2cJpXUbqOZ1ezcUab9GVH0hpmYMwI?=
 =?us-ascii?Q?ree+/31gYmYJ6STo3rnr5srRK2PdCMN+TIDpZHaOf5kce9j3I4goPcaPs7gt?=
 =?us-ascii?Q?qQN/+C1bI4Vk3TAi0eP4WmbS19+RUKfaq2sdHNXpqt8xau/Oef70xsVHefec?=
 =?us-ascii?Q?p2E6TMzbJB8k7V2L0Fkp1Mh6M81Pz4GpkoAveVZ2I3/cjKz9o5U3Gl86AIEx?=
 =?us-ascii?Q?l44rd6/88C8mX4hUi9dIlzp+grmfStDZTbLEm+XfJr8+PLzTg52ltgpXu5T6?=
 =?us-ascii?Q?+PzBL7T0QefM01OC9I5iLBVv3wg+BFwrZ02hYyAGp8OcEFwqPac+SOZ/MK0G?=
 =?us-ascii?Q?U9nHH+qNFjbE7vkW75+lRGC7woJnZ79I7RW++MIrZDdtSwHgrDgulDmbhfBP?=
 =?us-ascii?Q?Ms/zARzKXkJmG2D+2UKlnvMSVgn4+Hpjj1bqSrFcfCwe0m8H08XEE3CR8x+S?=
 =?us-ascii?Q?sRl29kImU6JOQ8jY0rO+jDAZXLqgolLg4Y4IubQwJevIvMOdQpRZeeojiAjh?=
 =?us-ascii?Q?BFNYWUN58njvZ2IogZH/8tJIjF6xljzKMO/3kylj2B36mvQImlBwYEbOdoZB?=
 =?us-ascii?Q?vfMpBLcHdYOy0oHP57djE/Z1dQAnD6UBw4vtN1s9altevXqKuMrPxZUulfHK?=
 =?us-ascii?Q?mI6IRcljldeehW0+qSEkFQIz2Ov4PPwA7IghLfDHkaZOceqpU4UzynuhzeEj?=
 =?us-ascii?Q?DA56gd9HyA=3D=3D?=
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1111.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d098f5c-801d-483e-93ea-08df59c9ebc2
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:06:28.7860
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sf9ozLDj1Qtu4MrKAy95jHL4TBCzIN1CYavlTXp0Azl0DEqrQbTNeYP/jQ6l8CjbnKdYgLw1v5Fl5v3lpecqC5LT1G37ujNLA9uaIxc48fw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1063


>=20
> On the JHB100 BMC SoC, each DWC3 device controller is connected to a port=
 of
> the xHCI controller that is exported to the server host over PCIe, throug=
h a PHY
> adapter. Setting the adapter USB 2.0 port enable bit asserts the connect =
status
> in the xHCI PORTSC register, so it must only be set once the gadget is re=
ady to be
> enumerated, otherwise the host fails to enumerate the device.
>=20
> Map the optional "adapter" register region from the JHB100 init callback,=
 and
> set or clear the port enable bit from the pre_run_stop glue callback.
>=20
> Signed-off-by: Minda Chen <minda.chen@starfivetech.com>
> ---
>  drivers/usb/dwc3/dwc3-generic-plat.c | 48 +++++++++++++++++++++++++++-
>  1 file changed, 47 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c
> b/drivers/usb/dwc3/dwc3-generic-plat.c
> index ca69ac0eb07c..ebcd43442fc4 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c

Hi Thinh
  Could you review this patch? Thanks. Is it okay to accepted?
