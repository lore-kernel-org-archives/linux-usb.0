Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.104.109.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721674;
	b=G3uulHzYSXqMDkJmyHkN4xSZwKXkOV8jMqsvuqz8YOI0t5vEJGKgRaKGwitYwbZnLy2G
	 DX6b2qpCL44xwu53M0wEfBcQS7OfpaqxoMSDmlKb37m7EW9XE7BySpWDqcENP4OtzSjZ6
	 vLwHvw2bGLJSFY/VWN+JP8/b0RB5f+cuVbytgPONR/4z5RQIgacS5hlLLwmyv/ydMSjkX
	 63nqEEUb+qW56Xp2R+mdyNNk39bKYmWWMAlWbYa6DD6/UVjjFZMA+M/Ngz6p6j2IHoxxL
	 t9hCgDhNjVeTedoVtxR5uDb6gEsYWM/PBAXq7hL0k8hDR1Y2T0KIBJfl3mqvkN3i5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721674;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=2CJqo6Pp2utRSHBAmmPYk+/a5v399h+S1oGcgpGjDY8=;
	b=bokQYoInsFiw3MkEMrltK1PlKgAMOlfwaiDj0MbeXwmg39AT99YRr/21up2SCQInA8JV
	 7Of0F3jU6YTVbeAnNQaDyS1sl81z82J3q68jwI5auoeEQn3FlyTvOb4i71i0BpcN1k59S
	 DHZrccAZnHNRXyYwj8frBIvDdrawPeuW+8A5kLnHlGhzV3in2xbDf/mnLNpmUPyIhSEPq
	 7Ke26udZ3c+yldYgqxXDaIZdZJ1fwQSW9fo60vYtdyZROrYqyBgSIuxwrpIUZ0rBTtZlR
	 JZUln4WY0JbgFYo+Xq6qDEhv1RRUuZ1C2+j9AMVdmVHdm6dcM1FoI4/RXrNzh1ZvEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toradex.com;
	spf=pass smtp.mailfrom=toradex.com;
	dkim=pass header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=lXztcPVA;
	arc=none smtp.remote-ip=194.104.109.113
Received: from de-smtp-delivery-113.mimecast.com (de-smtp-delivery-113.mimecast.com [194.104.109.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA4B606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=toradex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toradex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=lXztcPVA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com; s=toradex-com;
	t=1796721666;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2CJqo6Pp2utRSHBAmmPYk+/a5v399h+S1oGcgpGjDY8=;
	b=lXztcPVA8sGrsJ8FtOvr5zrjLvRxfSK1ujy7Qr6kfE+6BN5MLwuu4XoHyc2MZuAFyY3Kjx
	73TlblHvr3zbytWC3WVj6qElYeyv4j+r9ldj2xOVOu2i7wrV4hDJ8Gxcrt05xjJDkBp0EP
	cJOzq/uNCWkyeOnCoHASJsMdtMvTHog=
X-MC-Rep: binary re single
Received: from GVAP278CU002.outbound.protection.outlook.com
 (mail-switzerlandwestazon11020083.outbound.protection.outlook.com
 [52.101.188.83]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-37-5hsG66fSOO2fWuTG_7KVyw-1; Tue, 8 Dec 2026 09:21:02 +0000
X-MC-Unique: 5hsG66fSOO2fWuTG_7KVyw-1
X-Mimecast-MFC-AGG-ID: 5hsG66fSOO2fWuTG_7KVyw_1796721662
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 ZR0P278MB0058.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:19::16) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 09:20:45 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:20:45 +0000
Date: Tue, 8 Dec 2026 10:20:41 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Stefan Eichenberger <stefan.eichenberger@toradex.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/3] usb: misc: onboard_usb_dev: USB5734/USB5744:
 increase reset-us time
Message-ID: <axfL6fn9Y61Rc42-@francesco-nb>
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
In-Reply-To: <20261208091821.1454137-4-alexander.stein@ew.tq-group.com>
X-ClientProxiedBy: ZR1PEPF000077CC.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:918::473) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|ZR0P278MB0058:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c3c1dfa-58c1-491b-e119-08df550c8a1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|10067099003|56012099006|261009223027099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|18002099003|22082099003|4143699003|6133799003
X-Microsoft-Antispam-Message-Info: o1oSE+MVOBruAzfBz1WpT4PXjhdCKhAuSmjUGxtzi1un3LZiyBgY607yPL1igE+b4OnABkMpzRE8c0PiLGNeJB/58c+SFFCyykttC6hUBjPqo2Hne8oV0LsE7dlx6FoGHYFlXJRn+SCFHylkykXK5hO+hgo69phipXQOUuWr8glr862c98+doTGXx9YtgjmS0KBnVhz7nTe3u34YGygW1rw9EPlAhqYSz28bFlrwIwZddLxu3uWwYEpB9J8w8xeWib4IwO8pPmBDt/66ewu2fGlVrtLNJ5cNCfxxWXkluA+vs7DRMcUd5hoq3AqwnTTtyP2asqLZ9haLi9O9Ga1vTqqz7LoHZDzqsCmC4Gts4fuIuBedgLgbWRE8NETKuZO+P71DPP20Snhgm4zEKnEN07DoQXxTtjP2buqJWg9qsG4i7eB2sCIqk7mA/oRx81K2G0hzt1spw2ANY580+oKmyt/dNtMDxQn/A699pRMV5WpT7EHdLNkarNag2UT8LmTZRptznAXYkXvbWXH7rEYZE1JfUoQgV2UdxFP6n5S1ROwOqECpEkBfozVrYkIrefDfOi4BW/a7elBb40ouxFJSDlHNC3IT1lKCCzvMlnyHXIahxbCNHkgNmIdPbPiPuP9N
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?az4xnIySdi1BblhhNJCPiCi4+6rpd8D3oRx9cwxOIyTAsuIXEe0LXXMln0Ah?=
 =?us-ascii?Q?PhsFxcO+XbdByRtiNHSVG57bpk/gcC9qClSLUvZEokN/BMdcOSKiRgKdkC5m?=
 =?us-ascii?Q?aqlR3GvdArgUKblCzTWfYVdd+f1DAnHlOuOKzvVLdXi4evVpdi4EEGVS1Fij?=
 =?us-ascii?Q?uMzuuGIDPBWwgs0GXC4d241/Bd0d59uYOjul/6KdOagG5cyzZKg2BLH5GJra?=
 =?us-ascii?Q?st7qiT+962pQyaKgoJiHPnSCK1lJCfQ7HYwGRBSIeFSWSBn5/D1sbfgdcVIk?=
 =?us-ascii?Q?nGsuczkKLS/uwFsGts9n2U3YWBJirLrZjqAqxBYXE1131BWLD1AcEqTdD5nY?=
 =?us-ascii?Q?exkCJ+e7mCKBhxJQtdHDSQWq3F8MU1DszD0c5fpmg/AgvN7as6slzstl0arT?=
 =?us-ascii?Q?KYiapbAY4FSiEjvDSfHBGW5Q0QwMRHkpBzxzQTbHHiSPhqPL5kyk84vOAvMF?=
 =?us-ascii?Q?bXb+uP2EpjKniTQeGx8X+90xSMwKQOqF+ULxIwScCRBili8SCZ/y4oejWtx/?=
 =?us-ascii?Q?YltVWHPGBp6IRsNP2t68pAil9JaULD96h8jY6FZWTIQ7Po5+qp45HnJtjvfg?=
 =?us-ascii?Q?4Ov3V2wOQecE3Yuu6EuKjO6SI0iCT5dUONOXMcSx0KxnUZDuYwK23MFOrlsN?=
 =?us-ascii?Q?FONEfZ0QzBR6l1OeNpYChFRh/kIsglT5MbmfJ8uRwkJfN12LejyjLgVj8c26?=
 =?us-ascii?Q?Bpvlgmm+C9npc3HyVmK2OZpUY3Knr9/XDdUeIRgt9Dxwl7AnFF0SVgIdeBeF?=
 =?us-ascii?Q?jaIjpeBMpcFLA4rhiALtOACaZ/wBBKIIhnct3UXDXfiN2B+I4udLhe1m03BL?=
 =?us-ascii?Q?Fvp5vSao0pDuRn8Ti9cFn/Cr7kK+b9uulYO60P2IRNttLLzRBEh5horVjGAF?=
 =?us-ascii?Q?8j4uzL2e5Yxk/qCAB4cWAz3eDGy/JSKqyQfAUb+1ma8sQumV8kXefDuuPMjS?=
 =?us-ascii?Q?kh1rAKacKhR9HW+Sp/Kgb17UzzQ5fqYQH1rSRYcJFwD2iq0SVYOzdnsrbJ7R?=
 =?us-ascii?Q?PKzHuTeT5WPkbKa1mo9U6KfnBnXy+xLIOQ2SvSrYV5pMyT3mWXOdYVolCJPu?=
 =?us-ascii?Q?eTcr0w3KQ3DsAW4FJiT9HgSnI+cLlPgjQ2YyxFvIi9KpP7WCaoGMId11WCuA?=
 =?us-ascii?Q?wyu44z1BcZisL5tpkWJIcFZvxySv0/XEyDYgcmkfIOtqsBL6cP9YmakbE6pA?=
 =?us-ascii?Q?xjhNyWq2AGgtuVm+K4OWSUyRBWUoDM/2IsNFv8Qffvsrkegth84xNEinVm6x?=
 =?us-ascii?Q?kPci72PquarzecWLzcJJHIhmwUEH56mZjbY6Wgjhp87Yq85kh1lTbo5NdH41?=
 =?us-ascii?Q?JyN3r64xtWykSBcBpI2mw1BiHp8vOZC0Z6sXxUpeAg7+7lc129QlVvIKbDCO?=
 =?us-ascii?Q?dN60mowMCZTtaM3V5V6kZq2r2AloBdKFvpr9UfgQa8jEo9Hs8iDe/14Fcp8j?=
 =?us-ascii?Q?RTVAIluWkOm9dg5IGwQc+rSpYtYXBoGvWmjwebtnFpEyUEqHi7ov1+gxnbQh?=
 =?us-ascii?Q?OrcADl72i9TfYc+cfWt3UXKdvVwiw00BllgUkWleb8IxXcQyUrV+tQuRn1Up?=
 =?us-ascii?Q?YSxgzYkjHU70OU54u2SCis5xhcd4Y3AgRGbJg8x1j3jYGSTw01BSWc9Kmm2G?=
 =?us-ascii?Q?jzCnQ4EVlRUNc75AlVeeFE53HvvoMxyeLpZrRtH7MwO8XpXgrJOVNY/PWyFu?=
 =?us-ascii?Q?Zrpw1VjgA7ALj8eonBBTE59eXfBgvIPHi+YWI6za3nFxRk4RXvMOwxVyXTDT?=
 =?us-ascii?Q?3/HUdsZg8q0FsdweA6KEUsxdLMG9KlI=3D?=
X-Exchange-RoutingPolicyChecked: VKx2pJJPcLE6ZKIau6hXwxE6Fs8lUPlj47RNpt9Atc0PKsZdM23GTqvwMBPhy1WFO/QV86MzAJp82ThMBoF0qJ7eypZ+qGpbpIjhxitgGT/uGmqUGN7b1ZMG+95tbvaYhLlYYh3FVJm73zd8+n1QCfewDn0Xf23fSFLramPIGrAxLuFbKrZO0lQA3gbo4/B8a/g4gRkA9dudeIUJrEc13Ho4em633j9TZzqeN1AG71N0iyn91GJDVK45x1Cn0F0EymnTBmYCeFKSRuBvwcJk43jOLVyacjyk3w8/wJM1P5JwuswjyFrQXNHr39eZoxdOkT0dYhtfT6iOHvsA+dYVGg==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c3c1dfa-58c1-491b-e119-08df550c8a1f
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:20:45.6284
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yyXpfCnJqHwFIsNITHEYMoVWUd7Ttf1H6kJExTrUptss8gii+1jmQTGfXYCffwfUg04+svsThwlFFDYX+tmS+/VMktY521IOvniIwiH6ATQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB0058
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uOMFc0yqKHk9AASiNt4hVMDq4BROMP9E4mGKkLI5b1s_1796721662
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello,

On Tue, Dec 08, 2026 at 10:18:19AM +0100, Alexander Stein wrote:
> From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
>=20
> While there is no requirement for a delay between
> power on and reset the reset pulse shall be at least 5 usec per RM
> if handled after powering up. Increase the reset-us time to
> 10 usec.
>=20
> The value is documented in the RM for both types:
>=20
> https://ww1.microchip.com/downloads/en/DeviceDoc/USB5744-Data-Sheet-DS000=
01855G.pdf
> Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING
> https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDoc=
uments/DataSheets/USB5734-Data-Sheet-DS00001854H.pdf
> Section 10.6.3 RESET AND CONFIGURATION STRAP TIMING
>=20
> Fixes: 6972b38ca052 ("usb: misc: onboard-hub: add support for Microchip U=
SB5744")
>=20

No empty line in-betweens the tags.

> Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>

Francesco

