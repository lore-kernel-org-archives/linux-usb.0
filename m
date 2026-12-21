Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823284;
	b=N4ySL320v9Dvii5uPiTDDgRvHNhd5CHvWB5TJNxTuRykY3fmou5belbgr9u0JNiSCP5x
	 yc2KqPRUbSBlnRJ5NLb240xDDzIjjO2LWDKMaSPpaLWKg4Y17IoCqGdVFGiG/x5FlGtDE
	 pkYROqpjzcoUZ+JeU3u4rKEqMiIUzOl0uC2XTsx4p5Yh65lG7LkElNdAFWYvJduoNJJ3W
	 e3JazA5xJdXS7hiREWhjBhKjTm3OchSMuqTjSe9aS6oFxx3MFdBqJST7pcQ+SCOTBwO8L
	 AXV5+hOm+AgQpJt/+2bBcll/bG2WJxFTEWDAVW9D2tWvao+madd57aW25mowc55rJbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823284;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=7SSVIwJf88mY4fM1PRlcrjHKshNKli8rFZR8k88N3Ac=;
	b=w9qtU2c/mboYPxzCX0UQy0qplhW4pcGsoZkXskdZufuXz3e60F+PQ6DW269IXhfLWx6c
	 FHPP5Od2TFp2Ok6GPrgIkOFsROG84QPjAIDS1csAg2+Mikg6yNGNEBS66nLpc7a/e6IYf
	 UZD47OxZnylC86uU7Y6j7tibWJn1s7KdOJc/SzxZCrfbba9l732zdR/saLWnd67Flht0O
	 uJHzwFNwbjuPnpyVP017vtoRT4mM1/mLv6bl0lLXK/mYjGnlkdlsVbLtNk8/wKv4Ot4Gg
	 HVytIk15G/ifPvzVAzmsjJA/Wus6DahNBMVuJ2ZZPEflTDN8+TgWK5YciRML6Oced4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iq3R0NU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.34
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013034.outbound.protection.outlook.com [52.101.72.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A2F606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 03:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A2F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iq3R0NU3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kkU4KWPe0ZYF08C5/hd5go88bVizVf1Oag4oHgsyBIT8eHeGFu8hrqcLTAPUbA7ppdtCtDRwJiQ3i4dGObXUjT4aOhVtLNehSDdWnbhrjUNEbI3mQXTwNH8TUYAxKiQtVam9HH0jgqsa+colbYttTPLOx5jrdlQaIrs6jzuAsD4phKSUDlOcoeRjYT8qSB3lsPkKf6WL5Rc5t/3BrSW1ASi0T3MQ8EZ7RNVmh3nqkiKFxKpePJgzqs9O+fv9cgCrb5UTNaiDw4gQ+XvMHs8hIssF2pvgB/gQdiMvmhS/DjwIKKUANlRXqSeYANwuVyPg8R0LXvsxQzGh5ch1jjaYlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7SSVIwJf88mY4fM1PRlcrjHKshNKli8rFZR8k88N3Ac=;
 b=EsQJ70Yk8bIbZg9qrPktcNcBY4SNHZ08yNPWSjWXoUi7Frv/xiBLnV9WpC5dbGZgiYdcZnt06Y2gA5IMUh3ClGx4FxsBLCV4oQw8Y4EYKzpJjhILfdX3QGYct7Fu7wbWlYm34yevC62L//xJc/76whED82l0kxqmu3rS0JPWm9LGF5OkpyrcDuAv3JXCxYyxs727WZiy6E6WLXvDiizrifanOFZza0BX7o0JGfFIuY9gsa6ZBYoWdbyB2mknqb0mpnrxvTftkhHJJonTxYuVE2RgqvzkPj4SI8A2NtTn4fkGrvRHnmdcxcsM1GJzJ9/6SmFdNvAmPzSIipmuBlZ+gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7SSVIwJf88mY4fM1PRlcrjHKshNKli8rFZR8k88N3Ac=;
 b=iq3R0NU3QudbP+9qZ1rSftaq5le75CrI9J/v5CmtUQyaySSxBy4GZWBQHAk84opDS2KUer4c/jH4FyZ02SoSukcioq1Q210yJc43dL0ahcoOePGTh+KIPVLyQr+kxmq5pu7ohnaTLDKqMOUKULjFBo3YJPJku/yV/RFSPx8UBixnSORrCwVfcPyvv53YlG2wPGTqsqDfWJNWHFsRdreh58ev7Viu3+iyX5ezrv0FevxzNZR0d645pxK9Z5llaPrviSxW/yd/n6FBKBnpOVtNC+7jHn5CrtPt7Gi+vNNz1k9l9Uk7skjpVpep4V6zctFt+Qdxf0Y9SVuVdx2EiGn94A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DU4PR04MB11792.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 03:21:20 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 03:21:19 +0000
Date: Mon, 21 Dec 2026 11:18:00 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Xu Yang <xu.yang_2@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: chipidea: udc: avoid use-after-free in
 isr_tr_complete_low()
Message-ID: <ry2rwaalfy6cytafykde5lweqxd7lv4kfif35icxkdsmqrmm5u@zocdtfgyepbq>
References: <20261218072732.3477471-1-william@wkennington.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218072732.3477471-1-william@wkennington.com>
X-ClientProxiedBy: SI2PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:194::23) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DU4PR04MB11792:EE_
X-MS-PublicTrafficType: Email
client-request-id: 93e10207-a800-4b67-aaca-9ea0a7e35252
request-id: c525b74d-286c-47b9-ca45-08df5f117b38
X-MS-Office365-Filtering-Correlation-Id: c525b74d-286c-47b9-ca45-08df5f117b38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261021135927099003|261022075727099003|261026121527099003|10067099003|27256017;
X-Microsoft-Antispam-Message-Info:
	30BluO7WBzUWAJV1mXo2Bm06t3z9apTwsz2yu8OGunuqc92JGxvVRgGwrpexWajlSu7JSuK68ySFBDpKQUHoMY6QrsZ3CUyb1gRpdXHF3GjwXAmdpXsDmwv7LvUV4d5vo6bqKqQy+hhnwAFkwIKMVWIo48ZeW4srkLFpwqZrU1eSXtWf/WUgO3DrDPd37RsZxhsYKaa9HGB+w83bP/A9dFJ/yGPQ99onx20iIpHjMCCCj453a7wcj1c5MGTndbh9iksBxW1ZuI/2PKFCsGSorXCaUDXipmpIwm3ZY4zrvNQYR/oggYFMZyBr363xTqIMQmboGXFyTDu9GCyLWPmzRK4wzgD3ZhlZ3oPc4iGf4E4MaYRlQRLRNilE6ZdB2RAWPlGbiTycseaQWXnAfAvDDoFMK+l8OE8odIkFLwDylxwbVLbq0t4bVKdAmEOL7jGfmSkAbAlsO4BR8D2ujC5PVVLmif1eNLwbr5J3Hc8+sGsioC67MhpzEfNy8WoSt8PJfnzzsmvYtbxMn3OmUJPiJqnvgdItqRCtA+95hxHzpVhazz9DLyS18ggjnY3MXxS9p00ulaSDdhaur5km6rZO8vcW5qbaWrJs6HTy/wg9U0QkycwT8CUYfxkL9Nupz19S3gJf/1QlIm0MkV4l19igyNsSgb96rWfLXb4cPxhCPkFlgEjFsfbSuMT3+usoigG2kM9UILqijdfXU4qFjK2caw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261026121527099003)(10067099003)(27256017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KFdj7JdpfRWJQpmU2QQsmRss9IRJwhKbDHYhaC+MHX3WCtljDJih5/s4R2oy?=
 =?us-ascii?Q?lsTx+i8RmqV1Aaf37g7m1TlspkreG+5qTqRDe621TaY1FfPSntSPCEzOjlXX?=
 =?us-ascii?Q?nXMP27+0OdDSSvgw+VxFtNkrRl23g/v5VzwjQrRhZt1onRLRIWDnPazprxqS?=
 =?us-ascii?Q?dghsI6WziZw2CgjnUctc+MT8bp5EbIfIuU/3Jr1aMljzK5/sWObW6M7b6Epm?=
 =?us-ascii?Q?FyoVZl5yxuwFr0IN7bo9ZkjeMf5+rZwQCHwyUAd7Npq0zBh4hY970v4/L/7B?=
 =?us-ascii?Q?/hG1NLrOjAhVtYqY+wnz2AnnsarKS2UtCw45YmO5MC2Vr+226qRVCIrN5GnP?=
 =?us-ascii?Q?oTgNQc+Kbwe+GACVTFRo7FgWtt8U2HQ+XO+ywlF++pNEWfFS+1pEqFv+pnyi?=
 =?us-ascii?Q?1+MKQzwk0XoyuU4FMAdZJtuD7sD+y43YR0Eb0N6oU/B10AFXDe6hURleO8TH?=
 =?us-ascii?Q?Psd7i3eWNbyP4h70bVNG3lRm9IP4oZ9yIcia8z3gQYprsaf/NrhbX/XDRdoG?=
 =?us-ascii?Q?kxasywSm2seOcdTufu3wHushc8iAVbTU4wb6b3G/xnIZbRTML75YKZGCdzFo?=
 =?us-ascii?Q?Bx6eleYn0XtB4BYFKB3qoleRJV6XghQzgPymlGFAl9BwhNsT9uswYfV4OF+P?=
 =?us-ascii?Q?C/A3EfgjsT2TQzcQzb0PEwx8DT45X7iHX8/6QJVMtESNhsXd7D3cy3QmjEO1?=
 =?us-ascii?Q?3GRKTh664MJ4LSszCOzyBuNFNV678fEAFdW2affTkV2oipNnZLXScyYwKI7X?=
 =?us-ascii?Q?oiJaiW9kopznS5F4bcWcQPlIvvip8rwjNCetLoZ4smSyKRH6eL6K0hCZ2jvG?=
 =?us-ascii?Q?yVcKTGNfd6P2APWo+5tW43n9EJ5bfD+iYPVXR1zXksqKcMsS5M3+lUEULqTJ?=
 =?us-ascii?Q?DqugFcmd1ywfcMVadUEaPBcADKcBIcjlUOQI4ZL88XqgEO0PWBthjC0fYiSY?=
 =?us-ascii?Q?oTJjoPCuxCYv2mmg1KlUdhE983+p+Ctn1lFDN3VG3UROQhwJ2Oy4D8GN8MS7?=
 =?us-ascii?Q?RyAHCLnJxZ1HK6wx18tO3BJOPIjTBiEpxQl/Mhj5ljx1TyIe7t7E0d/OkaTp?=
 =?us-ascii?Q?zKf6w8keeH4i+SydkO1cX6UvaDNoEDvURTvnolkjsR0UDWWKWanJ9iCUvIsf?=
 =?us-ascii?Q?8+DGBzGIUNd7CFbilbVovzQHWmM/3zGVr33Q2+Ox9qLvWQJ49yM0lkaDuFlG?=
 =?us-ascii?Q?yixYhM+InDKQ3Ra9pSeY3bE9jjnmY8R7tKfYD+Ri5RG/qzYL8sOajneBI303?=
 =?us-ascii?Q?u/WT2z57O3Tl1kHN6hItjMcTpJlKAuyws73f56+z+nFmfBCwwaFD60x1xNi0?=
 =?us-ascii?Q?3CGS2/dOC8Czp60oxCtL/Za4ZN5Sqj2/41bhCvpNuQGfppxdPex4uno3GZ1w?=
 =?us-ascii?Q?e+sXtS0tCskZWVmbU0XNCoaTaQQVUiuH2TEAkA09bmgtNuWbbVwW/Brrspv1?=
 =?us-ascii?Q?WrqLZENRavI2akG9hrfLEPEvp4xLslq9o6DT98t+vR+P07o53gnHr0LWe6Wc?=
 =?us-ascii?Q?LF55bq1qDhwRB6Z9rjEPmQGtsuDk2N5IOMC6Nhf5z0pIjTJwoWkQ8TMT3TDA?=
 =?us-ascii?Q?9tH6+faJro4KoLzW7PNMEwYsp91W3KLCt67QkyLJ6Hyq4UZNXIlv869it2My?=
 =?us-ascii?Q?q9fHUoB5Y95ycYDBNOZsKNVB9TvndHssSXO/43l9yCzhBy4+E4RH4/V3PDXB?=
 =?us-ascii?Q?26Kh3u+qZZrr5MgLWt5FxMahDcnR/HuS7uJiMtBf/IaGNfEhg3rKPlF0Muyn?=
 =?us-ascii?Q?DphuZKM4EUP4Oq0cYErEvNuYhHCJ/Iv9FbQBWKs1Xf22Bqb5lK/Z?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c525b74d-286c-47b9-ca45-08df5f117b38
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:21:19.8469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uH845/m2PbMWNN5xIz3j1xPMYl3EwIK76ZEqEbeMA4bHpTJvA6bWC9+JCTiLr3smZ3mrssPkZoGmKXPLtbk3f0wVvlyXPdacRM5yORO+rmndQptz8H93IJ61Y7e7sjTi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11792

On Fri, Dec 18, 2026 at 07:27:32AM +0000, William A. Kennington III wrote:
> isr_tr_complete_low() walks hwep->qh.queue with list_for_each_entry_safe(),
> which caches the next request pointer (hwreqtemp) before releasing
> hwep->lock around usb_gadget_giveback_request().
> 
> While hwep->lock is dropped, a concurrent ep_disable() (for example from
> driver->disconnect() during gadget_unbind_driver(), which runs before
> synchronize_irq()), ep_dequeue(), or the completion callback itself can
> unlink and free hwreqtemp. Once hwep->lock is reacquired, the next
> iteration dereferences the freed request in list_for_each_entry_safe() and
> _hardware_dequeue().
> 
> Re-read the head of hwep->qh.queue on each iteration with
> while (!list_empty(&hwep->qh.queue)) and list_first_entry(), matching
> _ep_nuke(). Every completed request is unlinked via list_del_init() before
> dropping hwep->lock, and incomplete or failed requests break out on a
> negative _hardware_dequeue() return. Also reset hweptemp to hwep on each
> iteration so a zero-length control request cannot reuse ep0in from a prior
> iteration.
> 
> Fixes: 0e6ca1998e4c ("USB: gadget: Implement hardware queuing in ci13xxx_udc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Acked-by: Xu Yang <xu.yang_2@nxp.com>

> ---
> Notes:
> - Target tree: gregkh/usb.git usb-linus (currently at v7.4-rc7,
>   base-commit below).
> - Runtime testing: tested on an ARMv7 NPCM7xx board running v7.4-rc7 with
>   ci_hdrc.0 connected over high-speed USB to an x86_64 Linux host under
>   both f_eem (host cdc_eem) and f_ncm (host cdc_ncm): bidirectional IPv6
>   ping, 16 MiB bidirectional TCP transfers, 300-packet 64B/1400B rapid
>   ping bursts (0% loss), and 30 UDC unbind/rebind cycles (15 EEM + 15 NCM)
>   while traffic was active on both ends, with zero kernel warnings,
>   oopses, or UDC errors. (The v7.4-rc7 hardware run also included a
>   1-line indentation change on hwreq->req.length that was reverted here.)
> - Not exercised: a deterministic fault-injected race forcing ep_disable()
>   or ep_dequeue() strictly inside the unlocked giveback window of
>   isr_tr_complete_low(), and a zero-length control request queued right
>   after a non-zero-length control transfer. The UAF itself was identified
>   by auditing isr_tr_complete_low() after observing a UDC-unbind panic on
>   a downstream driver.
> - Build testing: compiled drivers/usb/chipidea/udc.o on v7.4-rc7 with
>   ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
>   (0 warnings), and cross-compiled/booted for ARMv7 (NPCM7xx, GCC 15.1.0)
>   on v7.4-rc7 prior to reverting the whitespace-only line. Not compiled
>   for ARCH=x86_64 or ARCH=arm64.
> - Tool-assisted preparation: Gemini assisted in auditing
>   isr_tr_complete_low(), drafting the commit message, and running
>   checkpatch.pl and the ARCH=i386 W=1 compile checks.
> 
>  drivers/usb/chipidea/udc.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> index 9afffd22d697..60f82c53ec39 100644
> --- a/drivers/usb/chipidea/udc.c
> +++ b/drivers/usb/chipidea/udc.c
> @@ -1278,12 +1278,14 @@ static int isr_tr_complete_low(struct ci_hw_ep *hwep)
>  __releases(hwep->lock)
>  __acquires(hwep->lock)
>  {
> -	struct ci_hw_req *hwreq, *hwreqtemp;
> -	struct ci_hw_ep *hweptemp = hwep;
> +	struct ci_hw_req *hwreq;
>  	int retval = 0;
>  
> -	list_for_each_entry_safe(hwreq, hwreqtemp, &hwep->qh.queue,
> -			queue) {
> +	while (!list_empty(&hwep->qh.queue)) {
> +		struct ci_hw_ep *hweptemp = hwep;
> +
> +		hwreq = list_first_entry(&hwep->qh.queue, struct ci_hw_req,
> +					 queue);
>  		retval = _hardware_dequeue(hwep, hwreq);
>  		if (retval < 0)
>  			break;
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
