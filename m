Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565397;
	b=mHlPGAyrCw23frI6NFpjsKywgNHlY8l4/GreQxAXVLCj0w+VsF8QzC8EKjjeW0KRR5D9
	 2ekBwFxrWBYLhkopwBL19gDnvWuWW1YUOOYvVJJQB41EbZQ2VXDDuBG5HoDhZkRTSLTvQ
	 Ifu9UB+QYv+1uErejFd/Bb1iooxxpNBR4QIB3Ckq3NLMKvUznZpib2vGPcpBjkX+XOPkb
	 JoPWA0vcU5AWkMjVvRzBUQvnv0hF9U0UI6zOTU9xvH73Vaz9iDcwAnD7ZVYX4dJh66sFw
	 juA15Qz7kAg0s3tRTf1GfWcxgEyiaRPZ8lXg4uFwwbN8H//WuE91+GN7bMl978hcnwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565397;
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
	bh=s5YjbrvTNfaB+OkNmYwK5VtUULhP1To5jBeGxdk4LIo=;
	b=fMl5YEtqZgGpefxpxEbA6LLqT8VEM8mzyVbh3INffSFkZHybruLUDAVRSpAQzHFa9nde
	 ISh9niQS6V1Lh9Z6AZ0KrknXYYjR1hG7Fdg3Be6PnyPDLWkFSKFpLprnWIBqImwpjJyqY
	 x+Gp6LcZLQBbdHIUgfkolt5WSgF657WBWBtAmp2aqTbPqe96tFsCrOwwNTUuXlY3BCgGE
	 rRIR7KqMZDc6oBbktyxQin4sFyn8vbgjsyXQzUsLi0tgZ+6Bk21dIk1b/qLRxAheTFjCl
	 qw4xh2FzSKZED1eJbeNoeIVlQ81oKzB2IuoiqiJb4eeb/tZ/C4RCTJI8sPTl0/WKplA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=a+ffhgfW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.45
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11013045.outbound.protection.outlook.com [52.101.127.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8892606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=a+ffhgfW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lH6fd69shJiwZJgmR6UNgdA1PDTgaVsdIqxDnD3sb1dnemm//8no0O5g7mML7K+LsPKciFjY6J80jaGOjqftj3XEOJbvGnSIPUsEhKkOOwx9/ebuIPbxik7u4JzLX2qHjkhGo3M/2ShL/iJmAbODcWpHDjGVL2B+4lz/POp2tp7ypCZm68RVVuviECjyCn2J1GjhiBHBk3RPXSdbfhSKfrQTiBmlaRD80iSiO3W9SROWc6IA7W1n7HdH/l77YO/DgHxZQAH+XwH94q74gu9fZcprc2lqedSiX7h7gIupn9IDch4fZqfpao9pVummKeynd0CcFJXkETds9sKPclEfYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s5YjbrvTNfaB+OkNmYwK5VtUULhP1To5jBeGxdk4LIo=;
 b=XhAFoqr34em9H0mOr0XDVxu1n7gm1CSauThxPkrXWPfU2knNjJrS5Q/2uWMwYqazl6+5OkLJFivnHztSE5DfPTM2EC+s/5qn3tp6uVINHR93snuR/pFqK0g8Kntd5wP56oKqZcGYyciaXg9G2PpeEyusidZk0A2EBEu3ihlIY0JCilvb+C/Pv0Zykl3K9rRLxTlk5+nrrfFQcAENlj5hTqyaNGYfkHBiYT4VebCqoz4xY0boei1qG6omEkkTSFAKNEjSZj0AqrYy1wMnkKwthR4GF9XzEc/awbwigfnk1TXG7DLGqQhXjD47RoS3bjKJzGvoPhlEUtFa+/qRD2jhdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s5YjbrvTNfaB+OkNmYwK5VtUULhP1To5jBeGxdk4LIo=;
 b=a+ffhgfWs00M68LoeWAq28NNAz0nlZi/PfWO7kuuMnaA6L2otjNdmk57yaSovEDh3cDu6Fe1IgArECr2IqOH6dAIa3/ZOK3wMQADDh/oc3vo5e53QJox7pcEwpwnCbhLMwQ2SOI/DJjtm9PKcEN0nCNdhktEd1p6Y0HFfCL2hvU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by JH0PR01MB5947.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Fri, 18 Dec 2026 03:43:14 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:43:14 +0000
Date: Fri, 18 Dec 2026 19:43:03 +0800
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on
 open
Message-ID: <ayUcRyRofYaZ2yzx@moxa-ThinkCentre-M90t>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
 <sashiko-outbox-272636@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272636@kernel.org>
X-ClientProxiedBy: TPYP295CA0042.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::20) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|JH0PR01MB5947:EE_
X-MS-PublicTrafficType: Email
client-request-id: 624358e2-8aff-4f79-a5ee-81803cff7859
request-id: d5983774-4132-4c26-37b3-08df5cb90b9d
X-MS-Office365-Filtering-Correlation-Id: d5983774-4132-4c26-37b3-08df5cb90b9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|366016|23010399003|56012099006|4143699003|5023799004|22082099003|18002099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	udZBtnTE12yGFRc6nnklnpiiaI0Qjoab6tY1Ddayc2KtFxKw+raesUOtwQzQQ1F/gMF257e63PBVzrw0SnL+xNPu494rWkN+ZPYwh1GUFHBzLStv6FUJW1gzN53fxjHCecfxxFXuF4/IC9kh7PqG5bntzcHiEH2zaSwYplNi+g6uo87QyAdNlBBZHpVQXTF3UQiZTIUnPgWaTp4d667CWJLKrcoVNAQ64ugVWzO9vPkwzbQYttHXNGFzTOvofoC3MHFtUG4imgvWJ9LfcQyyvbaWI0HBTwU+/K52lwqSgDcObteznpLiNk1Z1XcsQN66fAcvQIVfyEDoGLqwhDSNhlv3QT10S77k9udtpGPx/xmf5/mzSJ+Swgm5LWB6C8oefoQxSjZUHjfDaqEiRcHukOPBt0Hk7OhBTYlh1SDFROEp/K3XjNvzG2giBe2NKzDiJEu3kGBNlfft+iQlNUFuUFyGinoW3g9Siv4gUpK+hqCObogRQpZkzo5P5G1/Q5KfLwoG9385/oKNrofznUQNY6/fWbGNVj2LrYvxWuV7WZbkyDAKH60UJlMScTHZjHvrL46/CjvdZf+v5+nDRwkicPTO550HjojVAARH8UO7czVwM7uGdBp1GLo35U2UrtihzP40KzwkSeeCPyiFTHKgw0CrQKOB7dSId3bC6gJ9e304yyo6syObDk2b+UCMFVQm+bk9KwwdDld13TxueI/iEQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(366016)(23010399003)(56012099006)(4143699003)(5023799004)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dh6BuJC1z92bD9TdV68RxpMe+roUs5hsqWHppGr/C9NY7v8yHm2sHbbPbaz5?=
 =?us-ascii?Q?MSPkunR4HqqHfoEb1RAHIElmOhth2e9J9HcIyRh5MvBpKMbhNtCkWym3T7Op?=
 =?us-ascii?Q?KGgIB9tELq3f2QQMGubP5fwm+coBN6cuMHiQlbbO/mrxIpL6TOyNtM9rZtsD?=
 =?us-ascii?Q?VIVJspWRl9bTYbMH/dKkb+IJeTT8Okios2q3V7AOZmrrJbNwjSZ7ScuhPpKt?=
 =?us-ascii?Q?IRZ6w1ZvnQIdJ+9I8e4O4fJc9admfZAAjAzcGiv0pnvdQxM4Q1jIv+T6gZGA?=
 =?us-ascii?Q?ZkGmLVNpY8Yp6xR02tc+NlszoucVft5KHOJ2Hltg/EXBKz0KJwLmMdBaBaIv?=
 =?us-ascii?Q?AWZaL5K4Lhscuk9JLnswhubnxzgaW+r9lb1NexFxSMzTmfTcsJW5OQITlBes?=
 =?us-ascii?Q?b/1NdotpY2PpVoDcLvmcwJqSmN8ed/LLM/EXzIlr9WaXKWvXb9FV/mT55EiR?=
 =?us-ascii?Q?zbK31zOP/jwP26wCe0DNixJIX33suxISDEMZHEWpPce9AuMpr4aX8I1RoZKT?=
 =?us-ascii?Q?irNvjW+pvq7bQPPMA8s9nyuA2yrfMCA4XP2i3V4n4JMBvV7AS+XnZwmtEpK5?=
 =?us-ascii?Q?+YwxQmWDPcTRlBc0nAvy12GvSq0UdgUk2gLll2eNqk2lu1YdiHIC6VI3V5kH?=
 =?us-ascii?Q?YFCBPMLAXYhCdyF9zIc//2K4JKJpw38ssjnJGb38ll6iEkD8/fdgcowBPJ5C?=
 =?us-ascii?Q?o8XWZQYEufePiQB2JnvJaG4qWnH625J2jE6l314SA0Ju4gQponRdHi402isu?=
 =?us-ascii?Q?saZyFjCf4rYTBfjKcgxhxwcL/Qi/vNgLxIWFZ72XzZVDxstBN/9VjjVf6nCq?=
 =?us-ascii?Q?35h9aFLOp6TnhCkb5BH6/fMlrj4xFhlRTLX4zKr91abODI8pO7PUoQ1oB4W6?=
 =?us-ascii?Q?D/RuRC/iGa0IqYpZX1dz2Y33LgnmzIerSFcuCMKrsHdyL9QeYgrYCckbgGUU?=
 =?us-ascii?Q?FZGCVKf7Agzh8jfrF17vYAl5Go9FPdfchdbrh3DhLJVFyXlLGCw9O2ADPMQH?=
 =?us-ascii?Q?W5ZhpSo+KEP5gd5GKT3PAHb7q9PpTnWj8tdNBITndeUzXtHKLkXJ72c1mbud?=
 =?us-ascii?Q?1sb8/jJoyUk49wSpT+6bj2/tBIpsg2aA9ghBpwOpu0p9rRqxVzC2HkngwjQE?=
 =?us-ascii?Q?mVcPiRtlDucJGF9ivJ+q5UttVhShTZ7zMJjOUbgOiDqrskGdj41VFqfqw6zS?=
 =?us-ascii?Q?7IIOQ2q7taPPm+9CiCjY5U9w7FTu8LosuC0PjOY515sCnYn+iA5KJRWjrFB3?=
 =?us-ascii?Q?otRYVsQAB8anhVBMwnXkt/iwUfTrizlVvdULmrLb0T9RBhfA+i7WK/Ln8hCS?=
 =?us-ascii?Q?u84Nm7gzuLhpWsCr/Y0fsOJEE2zZsNEPd3A2YnyI+NnQsu57pmu10nyI8txV?=
 =?us-ascii?Q?HifuF/z/0EVA69JUaG7zUnWrkYqt6iMkfH9JEsrBGWFmVahK7tcFgj6WlbAC?=
 =?us-ascii?Q?/1WRGECDMBWw9CShdnYL8mZnzZ/2IfJRg0XAn9F0pdCqx+rou6r8oWrv16iC?=
 =?us-ascii?Q?zu/1yMr/HEH0Z92SxDb0trk4qhVT6kjSmOiSWKhBcSRnXvCpyWN5BBAgBexw?=
 =?us-ascii?Q?c9+T99QjdOB9nH4QYJS/sYiik1rie9KDbcL0e9KNWcKbww27IGEMF5LHF8Yk?=
 =?us-ascii?Q?G2AZzxM6oc+ZVqNvL05kKdQ+s+XtU6/wR9/27xMUt6BXcPYUIQEfXrSszdbG?=
 =?us-ascii?Q?SXKuOE4xERyrNb2mPYzDDI7ZSs1iPE1davZ10DJtNDaozUDH49Sk87oJSpEL?=
 =?us-ascii?Q?S9VvYW2ZLbHs9OLDwd0sv7iVx0Fqgqw=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5983774-4132-4c26-37b3-08df5cb90b9d
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:43:14.5118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CG1T5VM/NSPmk7Yl8oZyGRkwv/+ZOJdi2Zq92Zc+XUaiYKppT43vbq83r8+/A8kzolmP6rISVuEXLvjRiFvz0/wyOD4U1+TlMOj/6iFp9eA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR01MB5947

On Wed, Dec 16, 2026 at 09:19:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] usb: serial: mxuport: UART_MSR_RI latched on open is never
>   cleared
> --
> 
> commit bafa4fd68a8668d46749e2a5eed46af22d09f6d9
> Author: Crescent Hsieh <crescentcy.hsieh@moxa.com>
> 
> USB: serial: mxuport: initialize modem status on open
> 
> This commit reads the initial modem status register via RQ_VENDOR_GET_MSR
> in mxuport_open() instead of clearing the cached state to zero, masking
> out the delta bits before storing it in mxport->msr_state.
> 
> > diff --git a/drivers/usb/serial/mxuport.c b/drivers/usb/serial/mxuport.c
> > index 7812f3c015d39..8191d49bde24e 100644
> > --- a/drivers/usb/serial/mxuport.c
> > +++ b/drivers/usb/serial/mxuport.c
> 
> [ ... ]
> 
> > @@ -1476,13 +1477,19 @@ static int mxuport_open(struct tty_struct *tty, struct usb_serial_port *port)
> >  	mxport->hold_reason &= ~MX_WAIT_FOR_SEND_NEXT;
> >  	spin_unlock_irqrestore(&port->lock, flags);
> >  
> > -	/*
> > -	 * TODO: use RQ_VENDOR_GET_MSR, once we know what it
> > -	 * returns.
> > -	 */
> > -	mxport->msr_state = 0;
> > +	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
> > +				port->port_number, &msr_state,
> > +				sizeof(msr_state));
> > +	if (err)
> > +		msr_state = 0;
> > +	else
> > +		msr_state &= ~UART_MSR_ANY_DELTA;
> >  
> > -	return err;
> > +	spin_lock_irqsave(&mxport->spinlock, flags);
> > +	mxport->msr_state = msr_state;
> > +	spin_unlock_irqrestore(&mxport->spinlock, flags);
> 
> [Severity: Medium]
> Can this leave UART_MSR_RI stuck set in mxport->msr_state for the entire
> open session?
> 
> Masking only ~UART_MSR_ANY_DELTA preserves UART_MSR_RI when RI is asserted
> at open time, and mxuport_tiocmget() reports it to userspace as TIOCM_RI.
> However, mxuport_msr_event() only updates UART_MSR_CTS, UART_MSR_DSR, and
> UART_MSR_DCD, so nothing ever clears UART_MSR_RI once RI deasserts.
> 
> Should mxuport_msr_event() also track UART_MSR_RI, or should mxuport_open()
> mask msr_state to UART_MSR_CTS | UART_MSR_DSR | UART_MSR_DCD?

I'll mask the GET_MSR result to CTS, DSR, and DCD, which are the signals
mxuport_msr_event() tracks. I'll leave RI handling for a separate
discussion.

---
Thanks,
Crescent Hsieh
