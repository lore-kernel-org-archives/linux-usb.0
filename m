Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499534;
	b=25cyh6+rj0OYku83j38UeRMC+WvmskhOMHuXQjFKL5BE+SgVsXPtRCSwVSXNWn0lNU2O
	 O+RS9N3VGu9l/1H40/kAR6AITBt3/efXunNp3kikrUgTTBMQkm+L/w0Ayf2f5Vtw6yQly
	 lV5BD28T7t5TE14rSQWBJXjD0DD3auiZ0vKAxgMsB3t2BB9nuHhoDVoXKS2AxBszRbFGe
	 GCyaf0044LSB0wRrMjDaPkvLwcU1PTw/BGntn0kBG4wneu9OwkwYmpdWo9a3PFg+sfaDS
	 wBx3EM6Q//VEQSrTcM0+3+0h8j4RfdccQje+zDbo1uKZq3Fs1qGCZQNkuI0g4+CzeCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499534;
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
	bh=FgSaFTTjgpJuZZEcsKGQG5896dI9lTRLs7NiyIThU/c=;
	b=ILbmweICHkwo3JEj9byppbFxBoj0iFY2khG5TPLBbHn4UsfR6rmUhnPaczhZ/WlSz4v1
	 4jrlYMTPS86m6VS1D2iRQOvzAuVYRzF/FfVATXBfs9nBjAw4lNnGY4LCAbsARP3Efmwlj
	 9yoq90Zemv72IQEO6AFPFr6b7bRzDzLmeePZq5K8Zi8Sq+Wa2gdh7/xMuli2SASgpWTS+
	 xZzmK2+95qeNiX6X0TvuRKE8kCqgh80dOLazhZx3MZypZWPD9tpcBqaOfLp/gotzQfPey
	 baIhXPB0Uj3yBBrl2iYIYPfaDVz+80UyacKvlG0KFKLZo3t9Jxit2OmiwLm1n+SyKzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hp.com;
	spf=pass smtp.mailfrom=hp.com;
	dkim=pass header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=CEcwyGYu;
	arc=none smtp.remote-ip=170.10.133.162
Received: from us-smtp-delivery-162.mimecast.com (us-smtp-delivery-162.mimecast.com [170.10.133.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7E7606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7E7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hp.com header.i=@hp.com header.a=rsa-sha256 header.s=mimecast20250822 header.b=CEcwyGYu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hp.com; s=mimecast20250822;
	t=1797499532;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FgSaFTTjgpJuZZEcsKGQG5896dI9lTRLs7NiyIThU/c=;
	b=CEcwyGYuXGvqU++IJxB4Tp86uVZ+ei8CpH2UMrugp3QjAhSXKOW92PwYzTd5+a4Tk+wZG+
	r0CLwHxB9zneXD3mq2dvW9SuEt6GrKrQqj3LtUp1UIN3ZcMeicbJeQ39zNzGZplycBzNay
	pXVYtboJav+06TzaQ9x7W+csX4+yz9BSkdZtyrdXUj+E7kFXwT++TLq1Fe6MHQy0VEZqP+
	lcLDShiCPr/FRnfup6vGk9elZzlpZxh/anH+o4eiHVwaI2Xtk2E74bWXDV1gPnC2ZBAxOX
	Sr+YZ032dU/ptxGX598cgdLzupdnKoTM+Ey3TL9MkdpTl05q4Z98GFgYafaBgQ==
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011009.outbound.protection.outlook.com
 [40.93.194.9]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-138-kUhEvzdTPFqoIbJ5kWa2fQ-2; Thu, 17 Dec 2026 09:25:29 +0000
X-MC-Unique: kUhEvzdTPFqoIbJ5kWa2fQ-2
X-Mimecast-MFC-AGG-ID: kUhEvzdTPFqoIbJ5kWa2fQ_1797499529
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a4::6)
 by MW4PR84MB1969.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1b0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 09:25:27 +0000
Received: from MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410]) by MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::61be:7f68:c2b5:8410%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:25:26 +0000
From: "Hu, Yuran (CW)" <yuran.hu@hp.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Topic: [PATCH] thunderbolt: Allow link retraining on system resume
Thread-Index: AQHdjgPC1QzS7+M2tUOms9l8mD2Gqrdg75GAgAAEpZc=
Date: Thu, 17 Dec 2026 09:25:26 +0000
Message-ID: <MW4PR84MB136981CA134B6248BAE3A2D5EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <sashiko-outbox-274854@kernel.org>
In-Reply-To: <sashiko-outbox-274854@kernel.org>
Accept-Language: en-US, zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR84MB1369:EE_|MW4PR84MB1969:EE_
x-ms-office365-filtering-correlation-id: aee0c2c9-7b3a-40bc-32ab-08df5c1faf79
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|19092799006|22082099003|18002099003|38070700021|10067099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|6133799003|4143699003|56012099006
x-microsoft-antispam-message-info: UOv8wI890C3q9XRc4UTOkdHDu+d2xGjRmesYeOu9HFqct4Wo8IZ3KbT95UmKXsGiZTENxbw7m39RpCDVvB9H6+bdNjsUVsbIRfQ2lGCrp75kEU0KcriFRPRU3GGws8cKFhBsJXjuG3M7Qupp2KnEjPaaOemTI4hU5RAcBKdzBZxXxemQpXxuFv/keiTPq6UB80uKJIMfdFK7tEEJoLi34w5LuazemnWTzzpVDrMekJkPEzbolWtdIE1AKXc+t/qaa58AwJUBAjYhhcZaesu/8KWNwKJRjbSwxNeCg1yZ6lZbG+u/z/Mmp/Q7KZx6Junivxyc259qP3U0O6oXF9ngnMbRlmruKPdmDwYAzit3uN/Bal7JwqzTywiWKpopKGPWMuSnniQPF90/6kDiWIzutEbQLKO20Dd1hzwQt+8njK87xV2sxk+m52j2igSPYNRFmktbTyuhOxMSDEZVOTN+TQR9sFbsaq+037M812+/Gg+NVccQ3Z4t7eN7/6mHA4fzFxPGJMej/7/aC0uR47WLt0canUlYa1VX0uxboX4OMdiBeduUDoi+0qHUZCY4OC59LCIm2yg0wopBmrGM3ehiRI1jXMAzO0k/9u7RK8ESbEp3TKAvw86pEvgSuoaUa7plSFVf5fOhRd7U0mEUM5d08IS8ZBpogylg54CpQu5a5/58fBmjG0fae1MStEUeZYDc6cv2dVWNnwBncgPAxaU2b+o7yDFVpFwcbciM+Z0Frvc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(19092799006)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1101
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?S9GcSyh/+KIVvec4QG65phEdAAzCz8FAPsqeKlAklD2vg5nI2umThE9DTq?=
 =?iso-8859-1?Q?oqz5JDV5mpdpulWQ2TmuujaV2FMdg475Ep43pwGxR+q/hBkuQ3x9jS0WQT?=
 =?iso-8859-1?Q?P9VFHh5M4Cpu00H5G39wKtFUR8Iq+FdbDElhg+jTGfYHNm6Tx4Q+hqbaGx?=
 =?iso-8859-1?Q?5sffI+8Zotjy11+lfwx5op/z8rEoHzl8buFqtH1t6JeXfKdMUJS1vGhwVE?=
 =?iso-8859-1?Q?ME6lSeliQuyPOEduudqwpgsHoPLkLIQc9trwqW3G3FyRU6gmfZx3QGq+8b?=
 =?iso-8859-1?Q?DcnAicERAI/lv4TrJ6LZN8BoyO1BI7sSh/3Mz8pWHBz38HCdaijSYjtmCX?=
 =?iso-8859-1?Q?FiwkcX9nNNrDZfcUXhkenmCcOxXRKzCJMCrnFha3kpdtUE0WlBCEPruZkG?=
 =?iso-8859-1?Q?hPvl1nrfaochxlox5GfSEEu2BiZeESXcW5S2YM2S/r8Vx+BYfiP+Yyrxrr?=
 =?iso-8859-1?Q?+Rqr5nB4nOo7xdlHCMQ5SutmSsj59jiWwDMdYUllqUmw4US8CUJL5t4dVo?=
 =?iso-8859-1?Q?S3uzwOZtZ9REKFWHrrU7g72ybFbUbTyQpvx2akFzNztUk5pDI8esk62CYh?=
 =?iso-8859-1?Q?i8ldze38t4LGCiV7gPlP1LnOl9NmBvuINwG/6M8CMHLYVqrS/fV+wVe5iH?=
 =?iso-8859-1?Q?ynOSB02uNTn5Zqcv6yvcyXG5R1ijBqUbbSVn6hqsfxjmDqJlh4RrJElRC+?=
 =?iso-8859-1?Q?MHe1G6pW9TAc56DVIj35AYN5I96YsIeFdXtdsiH2RzsLmN8JfXK4XCA/b5?=
 =?iso-8859-1?Q?5D2T5T3i4VOFpnPFPoUbnUn9M7Kbr87wQWWly/Ro8qsFLm+djjOiUleY0r?=
 =?iso-8859-1?Q?z+V5XsatcSFaDNPoy4vZOAxqDTWDb8g0BZlGf2AiIoEyzD5qAk3x6dhxjq?=
 =?iso-8859-1?Q?ETeXuEwymtdbkYxawkkkNMCjnKMIVRTvl1pF6Z0hTza7/WZmky7j19g+W3?=
 =?iso-8859-1?Q?ZDIQajhQz+7pQzF9DqrQvZaq8AfoyoFUy94kieaqUCYUZDDj5QJhefXdpR?=
 =?iso-8859-1?Q?z+OFcdFRsroYuCbGk8zQcpBelOJviK6bj/mR6Xph1oyEch1BNriFFWzPQO?=
 =?iso-8859-1?Q?LrmO9AVT6vSooqGOJxmpQoMjwrwrX1zVtC03yMxvZc+62U3AmDa3psxTwz?=
 =?iso-8859-1?Q?u7AbCWw+LvSlLf5cvQWd3FIDzTSkFiNrQ/WQieh2eipUAupc73qYAqoBgV?=
 =?iso-8859-1?Q?4PUQKIp1Wrw8Lf26XfN04omxQ4ZIA84xk1UEZjKANKd+rGIVf6ybvEhFGM?=
 =?iso-8859-1?Q?gZysbjsRCb2JPScuAXiedTaDd6fgT496KYxIdmILhDo0Wg0Ht3VeOyVejh?=
 =?iso-8859-1?Q?JpA0OPDfipubODhjMDfsZjYbtAJ8YZIImnpPTbNh+KiWlNXYg8TSr35LJm?=
 =?iso-8859-1?Q?UsDGpqDLT7t15VI4LLMDF5Z+dsBwuE7x2KoPJk+PcHb9nzIYPLl810w2FK?=
 =?iso-8859-1?Q?lb2ODxov1jYtZC1QZ/z9KKFLqow8b2xtuKTYhQRDjreyP0y/foW8SgDd98?=
 =?iso-8859-1?Q?NwHXHo6o7VhxEb1GlfAv9QJGlb2a6RT2xijmypARGaE9v2Bew0RXUfOVRG?=
 =?iso-8859-1?Q?vi4aSNx5spQh74LYMGjDTyWwgdSKH3mZaV9ABVaulRzmzNQL0PJfzHmrAl?=
 =?iso-8859-1?Q?XQIL7UbUuIOUUz68GNSySxIxAIOvNfwi2KLrfa8EW+snjTz8ruA8TeXXGf?=
 =?iso-8859-1?Q?UcUEXMGt3ecV9BDOe5ICDpRqwtkLX3wA3/EizZDt20c7VYF4tJFNscNC6Y?=
 =?iso-8859-1?Q?RzKwPG9L2h4KDeRv0HDCKw/tk=3D?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QKCg1AzmUIkIRmlUarlUAUXJVB29YsgSjcPHHTyzHkhzA36XzMlzwq+aSfgwzGYFUy5zXpJWk/7qDu41xRFQ6THMCVQU9LiKDTJWE3DM1Jp8vreQkU6D5EvqBQ9PXV8t2Klw7WgZoLaVSsBbVNvZ6KrrzZZ6lzveQgtXikVDNiNimQBm1H/b0wJFgk8rgiUzQJI/iggbhDPhggOZ+fmDt8XKCZYY3dN5WdFnOX4jKcTeLRfebI6/gGHnA4Qm3Inq2NBsaI+t1EnoknSZG4DWuE4qxrnfbOkONxS985NpoEMGixvIphea0q3dv4AkbcXEjj5GGwtc/xbebTWuhZYaRw==
X-OriginatorOrg: hp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: aee0c2c9-7b3a-40bc-32ab-08df5c1faf79
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 09:25:26.7178
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ca7981a2-785a-463d-b82a-3db87dfc3ce6
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 66rYQmLsphnW63JI/BfhswWj7r4AwkA/BbKT284aFo/q71ShABpvvOi9xt8NTQQn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR84MB1969
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TGElv-NFfyw5prJlomxGML5QL8g_j-WtDbncn0FWt0o_1797499529
X-Mimecast-Originator: hp.com
Content-Language: en-US
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable

> Can this miss a port that has already dropped into its transient=0A> TB_P=
ORT_UNPLUGGED interval before polling starts?=0A=0AYes. In all three record=
ed slow resumes, samples 12 through 21 were=0AUNPLUGGED, and the link reach=
ed UP at sample 41. If polling had started=0Aat sample 12, v1 would have ti=
med out after ten polls without seeing=0ACONNECTING. This is based on the r=
ecorded traces; I haven't reproduced=0Athe late-polling case on a multi-doc=
k setup.=0A=0A> Does latching max_polls to 60 on a single TB_PORT_CONNECTIN=
G sample risk=0A> long serial stalls in nhi_resume_noirq()?=0A=0AYes. The s=
ix seconds are counted from the start of polling that port,=0Anot from the =
CONNECTING sample. If training starts but the link never=0Acomes up, the po=
rt can use the full budget. Those waits can add up=0Aacross ports because t=
here is no shared deadline.=0A=0AIn the physical-unplug test, every sample =
was UNPLUGGED, so the port=0Atimed out after about one second, with or with=
out the patch. That test=0Adid not cover a link that starts training and th=
en fails, or several=0Asuch links resuming together.=0A=0A> Will passing !r=
untime here skip the 60-poll budget on direct_complete=0A> system resume as=
 well as runtime resume from USB4 sleep?=0A=0AYes. When nhi_complete() call=
s pm_runtime_resume(), tb_runtime_resume()=0Apasses runtime=3Dtrue to tb_sw=
itch_resume(), so the ten-poll limit still=0Aapplies. Keeping ordinary runt=
ime resume unchanged was intentional, but=0Av1 does not distinguish it from=
 a runtime resume triggered by system=0Awake. I haven't verified whether th=
e dock disconnects on that path.=0A=0AThanks,=0AYuran=0A
