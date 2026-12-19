Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718987;
	b=NMcp3RXCRV7JSovni42p0djuzIrzSqs2OwvI/31mTfsIph7ftZXbf/zAizZRapUWPpsC
	 /s63DkcbmyW+Oopf/JvNniFloem1tkfO56SU2XffO826nHhpymPwjMUWfGMf857nWrvaJ
	 3hA7u9IiyrpgOYMLsEvdy2Y1VC9TQDiRhkzVhOp0+fxoTtsL/ndvnLSxC9hVuvlFMA2f3
	 otg0sOIqYtiAeOueo3ERu2PDhcx2tBHg/lxCky01uweOg4SorQ775yFzoVl4q/PPqhQdS
	 OZQaGxQycgDuSS8ahr59e3PQH4FLcEHft15KTZVI9juLEnIuA0Rn0e6SIaqzc3mH4GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718987;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=wfjfVPO+zVXBmwsfW/M1mbiTfxGOZVlxHTegrW3InYo=;
	b=0cHnDYsPDuaS69MShgDNll3UB6ADOXrfEyaZG2sk0BG1lnbiwD/4tCbJxoMm/JRxyxiS
	 8mWZNyDAGLCTAVzox5EY3bjw2Ao591CkalEZEhZ6WuA7mneeXe69AQp3bx2TYyOz6YrHr
	 cKIwVzoV+E77kdzUOkisqmdalTup5ZUt5HjqQosy4IW0+2AyKCidS+XpWAfIFAVdHnoe7
	 eETCu/dVF6i4RwkGDDSOgbCHzi61DE0arM9/tQslZXqYgjM1RSPLC461aTpA1gSFUEiV5
	 Z7IBnhSa+eAl9RqK7604fFF1yrAHL8gaXV5ZszZRWEO0xi6NzVgWGaYDR4Ujt8yqa0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EKLEL6e0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.21
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010021.outbound.protection.outlook.com [52.103.32.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF0606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 22:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=EKLEL6e0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTI9Y11V22eWhLkdxf0W80S/CcAMSyyK9RkqYdvAy1Imn3KNT4af1MXFujYlTngIeUPhGfdTrEcexq/dQo2Po1GuIiHJuTw98iyEmczM9ZB2YjdxUyVgFAHKLbBfwlboKlWsQbWqtXITIkJBWObNmAy2cf3E/5TAzjtuCoR+Wr6/sPKSVEmSQoa15fEn9tJzCU0xEkmSd4i2tWIZIJQQ+Eao3eluSAmDtHt/wsfMiFjGNUVOKdAlG2D1yAklkv0kxNOYoOmBRH71hFBo0rt9TWHy7p74svoVZLfGWlTuh5wGNRjB28wSAxk1GpS3UiUEogT6N4UM+CR1Ax2zvRCC7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wfjfVPO+zVXBmwsfW/M1mbiTfxGOZVlxHTegrW3InYo=;
 b=uvHxpyM6h0UXBVMMjDKhc1wqJIP2lODHGqyfhrd4h6heqiQhXkHcqJf8TfoOuaZKAj2+LzNfAamo63ryksdRZ7X3qBe3+gHpp8IqRgq0pfnTUNoLtuKLRfwz9dE0VLeJSaEZJbMSkZ7rEMakFs+/QSwyNJu0wraHCkm6SXrlqpe6ov81RRUnVTTCUR3ZSwuLmN6e8mFvDp9xhJrz1/yBBRbYB7qMEZCMmjxNKSkuMSEtQBfD6vRCh6FrXyR11284HoOP19OfhwtoTz82fNjRlotzrv6IEFUQKQI5dn93vDrLvHcytCbtuRkxAaNbEa5jnabmaESip24mK4H4BisIkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wfjfVPO+zVXBmwsfW/M1mbiTfxGOZVlxHTegrW3InYo=;
 b=EKLEL6e0uZp6e2ebMqHltwcG9quh6lxtFxDP30plTKHi848/7kK8+PxPtl3ThOjXJUaw+gMUim94/Sdjsltqb6IGuoPi8bFWT8FdHDaTemt2i7SqHR320G7QXwiVhlrzmsm49msNj4h8HVhX0dUUoKpeJ13Hncj5kQ8BRG1GdHtGymaZ/lEPFhLgDJfS8yqsns6BndqzCwE2fcupZXgLcpdFHTYFmlgqJ4W64cpIjlfS8pgRmimzzDsNbe+22Xz16PQ7LqvjVrd87gYAVE8TpCiq3u+37BDUzN7PU3GoHL2L+keRERGjmXA7SrIJuEFFiEKeqEq/iR2AH/AUCgJSzA==
Received: from AM8P193MB1172.EURP193.PROD.OUTLOOK.COM (2603:10a6:20b:367::11)
 by AM9P193MB1412.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 19 Dec 2026
 22:23:05 +0000
Received: from AM8P193MB1172.EURP193.PROD.OUTLOOK.COM
 ([fe80::7840:be64:c481:9dec]) by AM8P193MB1172.EURP193.PROD.OUTLOOK.COM
 ([fe80::7840:be64:c481:9dec%3]) with mapi id 15.21.0755.011; Sat, 19 Dec 2026
 22:23:05 +0000
From: Clora Selman <CloraSelman2840@hotmail.com>
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: dpbjtpzibujighmuvl
Thread-Topic: dpbjtpzibujighmuvl
Thread-Index: AQHdkAeEK3JJ6hpEu0K0gCZR8kJGRA==
Date: Sat, 19 Dec 2026 22:23:05 +0000
Message-ID:
 <AM8P193MB1172FC31CA58B4CE9C0858BCAA5B2@AM8P193MB1172.EURP193.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: AM8P193MB1172:EE_|AM9P193MB1412:EE_
x-ms-publictraffictype: Email
client-request-id: ec2cef54-2efa-4a0b-b22d-31dff72e0990
request-id: c2b4702f-3065-41f3-02f6-08df5e1ea6e1
x-ms-office365-filtering-correlation-id: c2b4702f-3065-41f3-02f6-08df5e1ea6e1
x-microsoft-antispam:
 BCL:0;ARA:14566002|39105399006|6050399003|4140399003|19110799012|8060799015|8062599012|37102599003|20031999006|31061999003|38102599003|15080799012|45011099003|14065499006|40105399003|10035399007|261005200801699003|261007181701699018|11120399003|3430499035|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?OW2rUPymh4N2TH53VB5ddQV1U2zhCMDLzqJsvw/KI7l4bJgFCqGJZ2qynTvD?=
 =?us-ascii?Q?jH7XpVKvvR7yFrfbGtVW/IoqpqQXUbZ6hRcEMxazgNc+10ywN09ruzkOVncu?=
 =?us-ascii?Q?mD20UUPlU1W4Jj6PD55xQ1jvgwnkTJtNwd7K3Pl7F0SEuWM+UBdTR8OXTQ1O?=
 =?us-ascii?Q?h8oLfMNZ/JGFOvnax8KbIM2wxJISIzoHWy/KL+xOR26grDNXaLwkiwhNoigP?=
 =?us-ascii?Q?amKjcL7ndTyvC5rt4trx7KOLNgHA8MSAX0HvgIFi5Fambu2VFAnWU3cePyUE?=
 =?us-ascii?Q?6rrmTCl1IeL3HXV77FG1EtSbam7AT9Z1FY+HZNWcea0RVYzimlDC/60LeZqA?=
 =?us-ascii?Q?9bTu6VeMWv5DkcwcVsHmLELtJ8hOIA8n6uo76GqA5q2WIdxYQtCG8dORziVo?=
 =?us-ascii?Q?feZtABzETwq00UImkE6ya6n0zUGb/ONts67JwQZ2D6YYFCZ3UGNlHZKQUBks?=
 =?us-ascii?Q?ViwGizdhWmCa2P1K/IJRs8nuLRbcwe8ldqYO+2BK743ZQhQxaUEOekQm0hXV?=
 =?us-ascii?Q?lVh1zr+zitSry8ORIXnfclEqvqIRdV0hCL+CZUrnT1AHXn/CZ1gxAJ4vLnpD?=
 =?us-ascii?Q?tsWCwobBAy+SYqJYtVgsrttcodfw9v3KCJ0ebxTAduL+lFDZwXIXW6f2zPur?=
 =?us-ascii?Q?HLVz4s7EqKPw8wCqIrE/qQjRZC4i38zoXQZREhYTnLvKoam/Fj3abas6700B?=
 =?us-ascii?Q?D8FbuzclJ+6r2TjLxwpekbeWQ+8QEQTMiVf1KAQq1PeXY+HeR/BEDBf68lWg?=
 =?us-ascii?Q?Thk/0fv3tBBJCxqYi5iAHd+XAjlrAL5pgmGPCIlaQhn+a+oS3VjShoUfZjzq?=
 =?us-ascii?Q?9RMdCmBwN/0gGtaeFB/yzR3pHozibJb72SQXWia09HrfsonFcGghH+dTa0Vc?=
 =?us-ascii?Q?PLZX9M5N3mWCOfisk0Pdi4r6KIa9xJzaOHoshys5y+WS4HxtaNiAywafrGy8?=
 =?us-ascii?Q?h05Fcus/xYgCBPBqL+thRAYKZAI1Oxj6ba7j/Vst8TBeomKtSaip5WjWNlYT?=
 =?us-ascii?Q?jJYy29sRCKdvUnXO0Hpc9WczDSVky4LJvOyWBvHj7l9Z4yutghf0maf0aFET?=
 =?us-ascii?Q?pPnLblGmBUMsHjnAHSQo09o6NI1W5Q=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?iw+rggsZfi+feanZq3HfcJ76N3HrUgi1VbDr1QWt/5KAiunLU1XmAD/6bOpe?=
 =?us-ascii?Q?9MrfHWUngm1Yu7KADUdk3Wvi0//pyy/PchBYduav3saykZzRxz/zuWQ3Qf7Y?=
 =?us-ascii?Q?+SXAxgmUPf7Gxih12oKjMhXfD9Q+ZfaqNKqHKVzqE9464CJPfWxRg3yB/5eg?=
 =?us-ascii?Q?2YHtgNC/xsqiXrgdwsOWoH+RfbItlDeZ/8tGKHPkx63+Z/DafMcUUtOaLIUs?=
 =?us-ascii?Q?EYpMHrARt8PeIqb2aUDh1OOT/kHL9kJ1XKkZfXntn6RXprBUA0oNHrrgWij1?=
 =?us-ascii?Q?SpLfYuAak1RJVexGZeeU5VhRdcXbZWLlN4gxp4bWkmQV57Ran2L0li7dVVuZ?=
 =?us-ascii?Q?GINJnFlBFxZwldFAS2C5mxsj7UrEPMUgnewqFBZQeIkjlBBFIkOsH21lSKB/?=
 =?us-ascii?Q?bTfZb7Z4CN2MaZBvt43ZQfX3AYG4lspzOwORx05FG9EwhYXd3bTQwMqSIadd?=
 =?us-ascii?Q?oQsMEWZKOHNiyMA5B2qAreFePF45SNOlRUzAU82oTHMr+oPfNmI+GLqSbAXu?=
 =?us-ascii?Q?BDMkB4L/Zd2Fik6qr98p+bzV98kXStfMzKQif2Fh1FfP8F2tr25Sd+00KyIe?=
 =?us-ascii?Q?zosZxW27qkLzolfx7cIioQy7Etmp4YaellqoY0BatOWnF4ZHOuRp7kwAdwB/?=
 =?us-ascii?Q?xh4FuFreXztKC97S6SM9IpaPvAtCA2oRh15knqFLEEb77pVLoyBoqqY2wFCL?=
 =?us-ascii?Q?5C5pSfaScyJ8J8/qvbv2KPJdU1pT5vyvHjvcBaw797WrnQb9y3abnt102puW?=
 =?us-ascii?Q?pIZEkFEl2S1m2660MI/NUooSyMugq5PDmFu1AKla7oOulIU68CMUYZJHxKdQ?=
 =?us-ascii?Q?dZUI05OWlGAdNgMhvPmprO9ttdYD8ByvjtXE9Tk0/2fsI+OHWrRtgCpctVEk?=
 =?us-ascii?Q?CJ0WSsxUl9V8UfYHdLLPjVvNRbv8XpLcf2jroYizHZTF81sy7No1v2DMw5YL?=
 =?us-ascii?Q?KBXldGjYuacuuIaeoa/j41vIz/PnfQHD8UmHGuQHFo8CiyS/c46m0bE8RyIa?=
 =?us-ascii?Q?KdCNFfz7DUlXCzrGib1hsoujSFHbS8jOkAQxwi9QEtYYjWZTTO4uPGNT4V+2?=
 =?us-ascii?Q?JdvTp66yvLnocOB8ZL2TOpg3TVmtUo8wjHPpvsMtEcQXazQfQI0PprfJPGSN?=
 =?us-ascii?Q?NJEf1v+FkrQGcnTtjbdTWgAXadEEI5fjlGt22soTrUppxUZg4H7PFTOko6xm?=
 =?us-ascii?Q?1wx8RaXHN+nxIemKJBhKgFSGmebCSxghxdOOq5hG4doloAGZYtWx0olSWFyJ?=
 =?us-ascii?Q?d5RYiPhamocVgmZSG3UaWvHsy+1dHRWH2a/vjwo7b7r2PDDjO4EkUZhVGPnL?=
 =?us-ascii?Q?nHwE+Ur2kVUl0+quiqlnST9dBlJiy4DJScHxWK5kCb9D4eT7qFU+63qVvEM4?=
 =?us-ascii?Q?RgYMbBvn9bWSy+JTsmseLFaSZYJO?=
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-b2714.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM8P193MB1172.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: c2b4702f-3065-41f3-02f6-08df5e1ea6e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 22:23:05.1388
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P193MB1412

uwhdvnjisxihoojrfzqi----OUT+++>>>WORLD=0A=
http://198.13.41.184=0A=
npzjdvratjc=0A=
2026/12/18~2026/12/25=0A=
----lrjdiqmghjskfn=0A=
[45].---swwopvpbffy=0A=
[77].---wavveoqlqniq=0A=
[40].---jwmncvyfeakdxt=0A=
[60]---jmxogypznsgims=0A=
bcmsmouyqkbffa=0A=
