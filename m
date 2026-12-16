Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411672;
	b=4iE41gY+EfLItX2UeiXtnF1BXGpfSqpD96A7DPlr5SmyAQFPmI+JwOp1z/EWPZsUOO6S
	 n9YFFODnQAHipnUcVd0j3voyL8jboQzJHZ3FPf3FfE6wwhNzmv8J2yzproHzV9lsYEzK+
	 akgacGRcS3PVxYOTiYQKkPNQXLgkulrqht+vGG9P7O9aorq5fy7GiAqDPUAd4/VIKt181
	 2RoSS4U52VANYkQy69ZzdGrCdwdDddehzIscwY7wj3L1TCfS0x5ctfRdGsaqMIE8GF6h3
	 UMaD0/mp/jaB1VYWTBgTTyOC2tsZ+vNMFUvbwGRYVm/H7DvIqg1ztEMECN72SsHOEKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411672;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=raliRO62MwHg8oiyKV3xmwlT+ECwGAevDA8f9SorO14=;
	b=fSRFiiyE+U68JxoG8Ba3oxS50JnOihrHZ1wPAdSa723KnhHFHNu839OIojBDMa2WmYbs
	 S1PwCEz1dhKlxQKh52pvKNJcduAFnm5Vd59cLNkrJCJL124MnmVBsg6sGssSZWfBHUqEt
	 tUJfUtPgjlu0rXNaIYBuP4/Ol1R8Ezn3DpPPhjKn1PfGIssXtVNzaEI77P8ksxsoXDWji
	 IUN8VffnPMAY1jv2EXwaW7yyPEiXDBjDjFlouI6TpNqJfy2I5ymoJZ4ntMghlea28mVTQ
	 5+/Mgkd7rTdq5PkRfg9c6ilHyf88PFi8jxC4IOHQp12qQb5o0P4uE+BmrQdu2jGmjgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=IslP50IE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.42
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11012042.outbound.protection.outlook.com [52.101.126.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12EB606A321;
	Wed, 16 Dec 2026 09:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B12EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=IslP50IE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZlOOgndxC7GJ4XnkeKH7xwQklF7oHu0FnGetETvTacpWu7U5NA3ROtLlwD8k0qwsikuE3xxbyaOqjH/ivQxrkcbcwe3fQaZMupzgM4X2aHeXL8e4P7xdz+4yErS7CEov1nROq1SzKhRqIgveThSaCi+xQcK96NlbUhq7JXnIP2yu31pCVB4P/XfA6mumA7QgzknKt/YJ7tSTUZncKGlkVCX7QUb0sVMaxOqSmw7mmwLyOSKkRP+c319zmOy/fUtQc2nOwYeSXyXDJkVCRfMB+z2F6c84seTFrkMwzdl4QZcwDwy7LLf76aV4LraxdyogeJQ9d5RQ5sOMHwWRdzNriA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=raliRO62MwHg8oiyKV3xmwlT+ECwGAevDA8f9SorO14=;
 b=gXvNS1ZPsoS+1DbQPvC+fYPZccx71mswtHuQkZzJXacY5Ln3pSHFhz39u0B+qTstc8yVzbvU3wCpW0D2Ameos4JL5sPEBC1GZCsiD/waMxMuutR+jpk5TBzwK5nSbvoFvAdqAjG8YxBQqVw9jBdge7qeCq7yL+OGHE/nV1pEWO4uZl13NujXEUwhynIVqglTTd7He5QTf8Sxr0qjbT6c/XtQJ5Z8AuhcU/TnSnG9lnITUFf4/IelZJviFltd+a02+wdEPH9UAKFvUCwM3YRPnQ9+nKbTNIwsj+nDX6DNBSfQgK846H8qv/rn7fwl80bOTulTBffHFWu70UYW5m9eng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=raliRO62MwHg8oiyKV3xmwlT+ECwGAevDA8f9SorO14=;
 b=IslP50IEpsyBfXohrR4YN7PVObq16BIOSxWwN8RmbXVyRyqf2/Ea89b4CUhGEo9wmP6+qVNxbtVbpcbWsANcR+onZ4Iapgv2x8VpJaBOmdIHaglBcn4ukXMmxdE6TQ3z4tmGnqAslo3f52gw2dbQ+Vw0XqaSvkHauiSH5oRFz6o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by TYZPR01MB4824.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:01:08 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 09:01:07 +0000
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>
Subject: [PATCH v2 0/7] USB: serial: mxuport: improve tty operation support
Date: Thu, 17 Dec 2026 01:00:06 +0800
Message-ID: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0048.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::14) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|TYZPR01MB4824:EE_
X-MS-PublicTrafficType: Email
client-request-id: db0bd1e1-a7a7-4c0b-a5a0-342518f0cd2c
request-id: 1b58d41f-3c48-439e-2eb0-08df5b531edf
X-MS-Office365-Filtering-Correlation-Id: 1b58d41f-3c48-439e-2eb0-08df5b531edf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|18002099003|38350700014|261021121427099003|10067099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	fHqNZ08x06LhZIC6dHHmAHA8w/ey+k5j+aMf0geA6OUYQ7MuYD4DRl59XG5sE+t0a9VMgyeTdmrkfuuOv5XbFKuR+FuIL0UO+ruhwCsfzDKpi3U70HQVjdqe9W7wZf77tocu4032skdfPje/k1w7hTQ2jNFvzi/3Pail6tUhkBr0p6s9faD0SNqXDtyLFaWMC7lDymF/Xa5Ilqxpq7LHCXVrUzJCxWmYsAbeK6nx1qFEqGrdpYRKiVKgOlHBqORAh3quO3Djn+sfathgYKerdwI4j0coVHopWiQJ29Cer14dAx4qC12wttgKRroE8xnFGYjukoGmrlw34Fa8s+zzIjlo7gytFGhi9si3jMizsaFodvPUFNuej5aXPpl1GXX813PKz6oRbEYU1B34TBPpcBjiqbU3t6YorIkxDeB2AeDb+oe8wNTEMlxwPIdbL1/2RCJh6/YGqFX4Dt4Ve2nZ946AqPREMZ9VrqNBmrN/2HoKPkttrM/MW8nQFCT9pxdoRET1XiekGx5BKqobK3jqAdUA2wViMCQYsXAtZSlmI8lSzkf3xtdBzrbmoWwj1sUhRmBna6FBYy5t2FC5gi8yFouMiPSJQCi+31ZDpB0g/ZnOGsrM0qlps1oBT4Ot7U2erKvM67wEi/Rlg5IQ6IkcRW297uqMccx/D4sUVV37aMw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(18002099003)(38350700014)(261021121427099003)(10067099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pRNIuqDgCv3Muj3/dfbv9EHGoOxIwm8cgXfJOhWoDWkT1YVpQRJEXrbI/lLN?=
 =?us-ascii?Q?pOeRNDzV4qzhUOkDO2yRkiNQYX89IRCRTwVe5zhrJJy/ATUkWXxSH526PQ2g?=
 =?us-ascii?Q?0WncLh32a2cqIMMNYkb0K2+N0TpubMB7KfHy+/oZk9wekDnWvG2Yyy+Ru/b8?=
 =?us-ascii?Q?bhyX1THqbGNQqC//nDWb0MisFgcG4Hox+PhdVJ3wCMy/wpn5hyKXFspuQB9c?=
 =?us-ascii?Q?lYyFwDUuoAOe0kFMMga5RY9MLAYcQqfycMxdCyf4zbhokfTHicz4rCzcXjvD?=
 =?us-ascii?Q?2qeWIAtyuJKYmk+wlWTdX7naZWgQ8Ci2BWZ7gDf/1vhKP833NHVUbcd0mSsh?=
 =?us-ascii?Q?BWxR1hOKgtXqvFRKDn+VScZGi9c2IGpiSOlqFTCg7wDWD1QD3quUl/RdgY0e?=
 =?us-ascii?Q?qof051UiDzOE8u4nFGhwdGXZHHJ351mg7OijQiToVwR5E2I092cM8lgi6XPC?=
 =?us-ascii?Q?bdIKogmfwVKF+TgayCW3Sm0aWqPutHv8GlbXgns2gVImD4dopSyEyjO27yfJ?=
 =?us-ascii?Q?eagZy+T3/3xnrH580mFuRMmdl0D3wqwd+2QFWv3IAUoK4GKRpDGU60z7QaB+?=
 =?us-ascii?Q?nTLmxuE6pKgEES3nB/Pb/UhEKjwD9w0iRAz2EDdlOSqAz3x06CXn2kKws66C?=
 =?us-ascii?Q?7di5rxR764ydUnI7MEQuQoc/apxl5olATx/ujgV5VBsnk3+tC9vDs5jd9Q5W?=
 =?us-ascii?Q?UaLES0Ygt7R1k/evucS97Z6g3QVpwrZgTKhLiga7hfBmnZr/4GJRUp0ca9KI?=
 =?us-ascii?Q?U+V4h+jhcMpogDPg8lRb/QkaMCF5ClNJdkxvEyX+fyLm5qyBZn6zVeiTqRZw?=
 =?us-ascii?Q?vHjCrCTS+bSQVtvSW5UBfZUaztsPOWRLYdsAbD4AoeJCu2ElQ2CHdEA2+C+Q?=
 =?us-ascii?Q?WOEKrU9k06bx786C6S0QO7cZ8Rzfrl4ITpR3bmOneJNvK6DEGqDOPjcdTzka?=
 =?us-ascii?Q?EWPGpnM9LLsuvfd1On2B9cyLZmwJdfuHQUdIGFXnLNxlzelN0lDuEvhCVKdJ?=
 =?us-ascii?Q?i4KOKPmcXPuANgWrjUi5IPWNFejfx7zm+kPiVkoBmMRwFhkNEESrzjc2BCub?=
 =?us-ascii?Q?AArnJZ+EDdk6C+dNjMgNI2j7/RTqJn5UYl/8b+By4FAz5Pf9oepJuSRL8vSn?=
 =?us-ascii?Q?Id8Ix3HBSzvSjVNC/HqdLxissrf8sRvOh+h+LhEeU1zkjq5dxNf6eopgh8l6?=
 =?us-ascii?Q?vjyDotM/nXNQCCtoLLNslUAQuooiI525acunpv7JrtssLmSuOnU/ZpEEbPQU?=
 =?us-ascii?Q?MDYQ8NBasGHkB8rOA1ROkcEx+xd5qaWclB5k3X91qS5cZ+zroAY12Ry44DhG?=
 =?us-ascii?Q?88rQ3jSLcNC/rb03B2zFAEUvgG+C0wYiz56he9oheRQACKbQymFkvn+Hfy98?=
 =?us-ascii?Q?YPPkDqlm99V6/ArtHJduBDy8HP5jVNm6Jei1c/djhQo7VwmWX/EM7KX+SPr+?=
 =?us-ascii?Q?VFXf9n/tXSBLaX5uQxO5CtLRJBL7nSx/tX7rifzErMzh7q/xKsoETCM97Rxo?=
 =?us-ascii?Q?WSKnHxZyYB5iXD78rWdGLhb5RgBsU5ogN+uv7ZTwfeLUfXSvkQkm01vScQv8?=
 =?us-ascii?Q?FvW62Qg2vy4SJOmXDU3WW4ocZAaIeG1zU36ArZiqtGeGNJcETe0mdAEiynfn?=
 =?us-ascii?Q?8bXHqyfn1ISAKCbY5I/B+7WP9qkDG88y6TTf8+yOe6yrmibnjcGGEmvuWtmO?=
 =?us-ascii?Q?koOri03avArAPNzObYntheN/XckuzHqSvrIuuEwpDuFq7OxmdjjsoV+OLylG?=
 =?us-ascii?Q?+qELSbs9dicc9aBqBd9AQPdUBKujvGw=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b58d41f-3c48-439e-2eb0-08df5b531edf
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:01:07.4130
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ubsmEniaFpuWcm3InSj0uR/oLkI843LHaF21VWH1I7IWu9qx4y9UvMIIpt0DgDdBz1pHtUm5T6CmNU8yM6BlPgamQ07ax42J5FX5c7vU/60=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB4824

This series initializes modem status at open and adds support for tty
output flow control, output flushing and transmit drain in mxuport.

The first patch converts the driver's control reads to
usb_control_msg_recv(). The second uses this helper to read and cache
the current modem-line state at open.

Patches 3 and 4 add optional stop and start callbacks to the USB
serial core and use them in mxuport to pause and resume write URB
submissions in response to tty output flow control.

Patches 5 and 6 add an optional flush_buffer() callback to the USB
serial core and use it in mxuport to discard pending output on both
the host and the device.

The final patch adds a wait_until_sent() callback so that transmit
drain accounts for data still in the UART after the reported output
queue becomes empty.

---
Changes in v2:
  - [PATCH v2 5/7] and [PATCH v2 6/7] replace [PATCH 5/6] from v1.
    Route TCOFLUSH through flush_buffer() and limit device purge to TX.
    Block new TX submissions and wait for the active writer before
    cancelling outstanding write URBs and purging the device.
  - [PATCH v2 7/7] updates [PATCH 6/6] from v1.
    Skip the extra drain wait on a pending signal or tty I/O error.
    Use a single jiffies snapshot for the timeout calculation.

v1: https://lore.kernel.org/r/20261016100351.681390-1-crescentcy.hsieh@moxa.com/

Crescent Hsieh (7):
  USB: serial: mxuport: use usb_control_msg_recv()
  USB: serial: mxuport: initialize modem status on open
  USB: serial: add stop and start callbacks
  USB: serial: mxuport: handle output flow control
  USB: serial: add an output flush callback
  USB: serial: mxuport: purge the transmit buffer on output flush
  USB: serial: mxuport: wait for UART transmit completion

 drivers/usb/serial/generic.c    |  20 ++-
 drivers/usb/serial/mxuport.c    | 277 +++++++++++++++++++++++---------
 drivers/usb/serial/usb-serial.c |  35 ++++
 include/linux/usb/serial.h      |   3 +
 4 files changed, 252 insertions(+), 83 deletions(-)

-- 
2.53.0

