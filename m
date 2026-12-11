Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796957710;
	b=Rjn2y7YiHWkGaUebeLUuEPH4PBLf0oaBOTlFnXn64M64dP/h6STEK1dXaK47tfN49gQP
	 3PB+C6zP+3uzXgXGKYbd9YMsVzBUeBw3djTXlSYyOoQA0Ow7gibSp/hmowpmuxJ0UmPKw
	 D68T5UVc1adCb4DP0sdJQszlAXnQbFQuHrANxZAfyejCv1zsjZrRc2+hjrJ+KrPyK4iEl
	 d255oFrUDbb1jXGwx7fa6TdLBCa+l6bAt1+bhdmn0mg7Y5iiDaXdCol27ggexjZrykniv
	 E6kKbu8mFbz01NHyydgm6f3Ar1N66azbEp1bMPo2uRA4WBpag0uFiYkDxxbeEMYOpxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957710;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=o3zA+Q2VetnlK/6XFHYmF+KWldFRucA+1fzhlnPJ2kk=;
	b=0GKCVsWwcht2Spt2Sox2NS4eWrGbCpnpG903JLR4u7jRV4hBzsXhIaEMZS4TLDQU83BS
	 SOYuLTzd7+A+9L9f72qpAq+jgJcnvveOoNBEbl0yNVgYBDUc6kxxq662m0VcHWj4Y0wK3
	 fxG0H5vO0JFDca1h+Fwmk00WzdDfIdbfLAuGN3jxPAUL/Ud2BG3yRvQV0fyYCW4Y79jK2
	 j82qrLPz5ieb7nDfXvR6st9HPMvHeSKRGyHoww0tpfkthRRvt7ChSX3nQF9tbHM+hEwKW
	 XJCFazgAaUvPzFC2TBFuFd0QDV6ndSjEdCzLplp5JW4UO7UNatRdme+MBjUB2v1dSxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pwW6+pia;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.20
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013020.outbound.protection.outlook.com [40.107.162.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756E8606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 02:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pwW6+pia
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/KFS2X+AjVQLl63MDDB0ZSF4WIlCULRcdePfTJugokyaqff+5SyxDpLFBKvZciPi4R5xsXd6z/3DjOb+pn4YSBRv4IVnpNXDvLKeFEgYamN0AummYoqfovbs/kauVGi3LEy/ohPY+9BNsMBYqZBIXGIm9mGfFxupXkxyh7ayF2+wGM5KgSO+NsvQYVa8U5AwH13Hq9FwMkPCiDw5mHmHjtlkXMYLQNeg4BJuFBzgNjStSYIJlndtiZ8aaoFeqp+UO4oz/kxYx1TChn1JUSOEmYZV+nca44nv6w/lKQ34NzcQwxJUPxrEs55fvuFMam3hyy9Btk2SXY52PcF13fk5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o3zA+Q2VetnlK/6XFHYmF+KWldFRucA+1fzhlnPJ2kk=;
 b=FqVYXNyAT0oR/pg8TAXKUBifSZzCY5ITtZxZrf90gQVJAVZe3Vrqx0P9zwzlEDuMT3FHNuHyqymqUqw2MooVDHVgtnUpfdawtPHSW93Bu/OhPVIotC7iXlDimTKBHGbQQ2PKaNqgln+hIUrXX9Bp02aH3H7MDa+HhUnzGZ7V/25pd6sOayKwE2kuaqguf1H4iY4q5u3oXO8R8zZExPydSUHUt8MR4/O3JAq2beD4S0MSa7p1ujmu3NV/EGXZVotQdiD+LqC846qDlH5wfjK0YdaVQhuDKbZs2nds40jE/+E2Vxh60jTqlxVtmKfeK8WMaPTTo/IqMjmsTryLIaNacQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o3zA+Q2VetnlK/6XFHYmF+KWldFRucA+1fzhlnPJ2kk=;
 b=pwW6+pianV8XtqeGMDuhc8ziAIAgYU2rWS/xg5nTsFS2QEybBTLPOAP+cr1EGz5mIJDGcHmkKLN2W8hIu0EuTiuL9nfUTChjdJLu4jlcsX4E7AhyjwySqJQD7+kr7+PWyuW9oljiRgpkega5bYEYBsOhFmqAHUE42adq9n4zeDsUpcfy/I7muT9AsGuYx3gXFlwSBRyApI7k5oUnpfV6ylyxypwWWUfLh1KMW4WMbmV5+dMLNRP8zlgeIdgmWZEv2RyQDX3X9vHzezFBtBIDKxq9qWqfYy8Z8bY4HKDYYTj9dNM1H6AyjVK+yTP3Cs9A0hlxPMiqx3XskVsyZW4WVQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by BESPR04MB691271.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 02:55:06 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:55:06 +0000
Date: Fri, 11 Dec 2026 10:51:52 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Elkin Cruz <elkin@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 1/2] usb: chipidea: udc: clean up bounce buffer and
 DMA mapping on enqueue error
Message-ID: <q5xdstozunnnh3fw5tym4ghezqqx7pyg33mjkkun6rcaz5dgdq@mapz7uqroalr>
References: <20261208231741.1857255-1-elkin@google.com>
 <20261208231741.1857255-2-elkin@google.com>
 <sashiko-outbox-257672@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257672@kernel.org>
X-ClientProxiedBy: AM0PR02CA0181.eurprd02.prod.outlook.com
 (2603:10a6:20b:28e::18) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|BESPR04MB691271:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2f236af7-fee2-45ae-ae0d-c0bcc94fd84a
request-id: a8dbe06f-64fb-4b57-d0bb-08df57322902
X-MS-Office365-Filtering-Correlation-Id: a8dbe06f-64fb-4b57-d0bb-08df57322902
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|19092799006|56012099006|261022105027099003|10067099003|261009223027099003|261026140227099003|261028144727099003|261021123027099003|261026121527099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	abokTzN+PQEhqSJCXDUknJapaTdJ7DLfUTdmRdIC+8VuVhGYCqEIR7jrTDJ9i+6EYGyq9b57d7e8TJRlGMIgzfyqtH1eZTcSpHx30itjsoh7euNEgjFn+QwMZgiMO3vtYNXM0Fvn6DHz4/57Of0w4qRDJXMegmGtCnHaH6hB6CE/J3h7PMw8bGFSK04U8OIrY9yjoXZqcSqwfg+FVo9J1GthnP3K2zA6BPjC8BZTKsP4O2a5/pouvK0pX+om1r/9ph3yD9Qdh4deVB7+hxO/0UUjS1oEQp63vOWrX/cTA3rnfZiw9trQCpL5rKfkJBAxt0LSJN43/9Q1oXG4b0VP5LntrS8it10eL+w5TSPq7ZIbpvuT8avmC/IZ3JhIplFXkJ9T+Iolnbma3z59oWA7ZQ9y/0wbsZRW/YsHNDD5tikS1jJJzmhsn2/fyA76mTsQ+s5JAzxCqgoRH8g9BN243IKZOEqxaV3WZ8eDPu72FNdfFasFyFDfxnmopYjR9VZHU4AgDHzuVZ1lQY2rshPCQlCm8WRPmjM8btXU5HlBZs83dFFH5b+5jQKjWitCN6kO4YicozxLHM6iP2TgJl2e+Pdk9hXKT7h3909oP7xV4d8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(19092799006)(56012099006)(261022105027099003)(10067099003)(261009223027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261026121527099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d2N6RVR6SnhqK1B5VFFHTzFoei9tSU1jVFJNclVjTkRhQnZkUUZ3bDlxSDJj?=
 =?utf-8?B?Uks2a1NmZU1HS1U1MmtzUEdtdzhCUXBMeU9XWUZqNnZVaHlJdzhuRFJVbjlp?=
 =?utf-8?B?akhiN09abXk4cTNtQTNwMDBzOGhNd1UrV2JiODhxZjBWNE9aWmw3bE84TzdJ?=
 =?utf-8?B?eHVSY0NMaUtUVFh2SW5uUWdBMHpGTUZVc0IvUFVSZ3pLelFOMjhTZTJDaHBQ?=
 =?utf-8?B?OTNwRWl6U1QzMkFpTC9UOGVocTdtamZBMjNoSGdIS3dWbUJoQ0wrQzk2WDRk?=
 =?utf-8?B?TDBWampXRExCRjJjQ2hiQzFyQzFFT3NPRnV6Vnd2V3pyTU0zZEdLNVlkcUJu?=
 =?utf-8?B?eVljV0hGc0xmY1A5NEtNdnVTWjhTeXowMEU1SXk0OFA0RytnbFNpelI1ZEk3?=
 =?utf-8?B?NjhScHRLb2pKZ2xlc3puTE53bmRsRnVOR2FncXp3ZzBxMFMxMXdTR1hqRjcw?=
 =?utf-8?B?cXZRLzlDWVltalo4dEhDdTd0R09JaW9qVjdVWCtkdUdVNktVQjcrcVNiUzNX?=
 =?utf-8?B?NWV5ZTZBTVhMS3JNSEp1U3JwTWdwL1RGMTZlM0xkQkthNGZQRWszdHVMVFdC?=
 =?utf-8?B?UlJtb0lRSWdhK2J0WUY0cHlQdHNoY1VGOWVVZWJIQTMrQ2N0eFFtZGxUUlA1?=
 =?utf-8?B?UlB5M1gwQWwyZE5pQWdkT01WWXkxSlNMRVYvRWpqZE9oczI5KzQvSGVzVnBF?=
 =?utf-8?B?YU1wVVR3QnI3Wk8rR09nYXh2QmNMZ2xXNnNXYXZqVFNGWk9EQXRuaTd1bm5N?=
 =?utf-8?B?cElZSHZCVm1xeDlZazNuZFdjV1dmTGhxekxtVmdFVVZrbkl5cDQrZEFKUVRj?=
 =?utf-8?B?T3JiMHh1NVhpZkRsWFUycG5pNWgwem5CTDd2WnhML1lwZldsMDlIT3RGa3l5?=
 =?utf-8?B?VzdtUE92QTVNbFRpV3MxUDdxNnlzTFFuOGg1OWZDRnVqQUc4ckZrckw2Z0Ns?=
 =?utf-8?B?eDFuMVpQMjdoMWd4ZDc0Nmhuc0pNRjBPZ0FqMjdPd0N0VUFGNVZRU3Z5a3dh?=
 =?utf-8?B?ZWlZWVdoaGNaY0RDd2pCeHRacEFORGpVMHJaekhycUl1aU9TYXBCZTkzUGpF?=
 =?utf-8?B?aGN1WEU4UFY1ejh4SkZjcjhGMFpoK3dmUnZpVi9BbnVLZDlJZ0R5d1cxcmYx?=
 =?utf-8?B?bHI5YmtPMWlGck1zbkc1WWlnRVRyUVk0Ym04dUY2dThPYktLVmZlOTJwZHR2?=
 =?utf-8?B?eHZBb25lNWxQTlhSaWZlUUh3MkRpQzRmUURGZzBscitmUWlIZ25OdmpvdVJs?=
 =?utf-8?B?YThHdVp1YnZZLzNySkNFUGtjL0RENGd4VnBHZFF6TXFyTVM5a1VPWmcya0FL?=
 =?utf-8?B?WksxM3d4dUt1WjRybTNTcU93cUJ3NkNnMzJ0MUVEb21DQ0xZd2pDVGMwZU53?=
 =?utf-8?B?UVVqS0M1V042ckdHR1V5Vms4Qno0SXc1Vk8zMUFPenZ2K05ZdC9vMm9SMlZo?=
 =?utf-8?B?d090VXF0djEyd29KZG4yL0taV0R1bTBONzNiajBydHZQK1cvQ1AyZzMvOENz?=
 =?utf-8?B?aUo4WlA5Q3d0ckpFK1Jha09NazlNSTl2bXRjOTNCOTZXbW5qZWRKcis0Sjl3?=
 =?utf-8?B?VTRSSnNsWFJOWkJsRWFHNjNWUmFZTXhKSjJ1V2p5YzdaOU51aDRpbFRvUDk5?=
 =?utf-8?B?bmEwaXNXbG9aQkp0SkVrTlJ1MWsrVEovZmxrZGZFZXcyQzMzMi9Gb3pNOXpX?=
 =?utf-8?B?cjU5WjN5R2hoOHFpZndGVVFaNmlXazhIaHYrKzFEWUc3dGVyc29qQ0RwU3or?=
 =?utf-8?B?eCtSQ09jTTVrV3hsL2Uza3dTb1RnOUpSdjVKUzhheW9oV2tPeWVpQ25OMXZt?=
 =?utf-8?B?MGRmZDVsZkVPbENIWHBMeCtHUDJxTS8vSlkyTGZ1Uk53a0xhMVZBUEQ3VWtY?=
 =?utf-8?B?U0lCRzJVdHk3Q2RYN04vSmlaNkZGTm5adHBodWh1dkJqZ2Q1Mm9Ba09xYk12?=
 =?utf-8?B?cjg3enB4dElEUW5adXZ5K2JpUWprTVIzUTVKQmxORU9GRWg5ZS9zcGNMSUhr?=
 =?utf-8?B?UnN5b0dBWG1pUlhwc1ZRSzZXV0RRRThrdTZJbTd5WktaNjl0RmRBSWM5eXhY?=
 =?utf-8?B?YWJQeDlnTDRucHJ3YndsZlZ2WlgxZFl4WVF0WEp2clZGTHdLZ1V4OUI3eitv?=
 =?utf-8?B?bFpIZlk3R1RKOElLbEdxYlFpUkxhcUFKakRIOUpoZHExNUo3TlUyV1JMODdz?=
 =?utf-8?B?SlljVG95RHFvZlQ5MWxpUktkZktOU085TWIrMGZaMzBzSTZoZDNDQnptbjlV?=
 =?utf-8?B?UmI5STFhWm5KRlBOYUhCbGhpdjRIK1dmbFZTRW5oeWt4WDBGOVNQU0g1MnBy?=
 =?utf-8?B?ZEltVW84N2hQWU52SWNvVVZRNW9zSzhVN1dhOUhib3d4dUlYczdpNWVaQWZw?=
 =?utf-8?Q?+F7rWum8wo4V+wlkijhrqQtlIXKELRcpvuMDl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8dbe06f-64fb-4b57-d0bb-08df57322902
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 02:55:06.1588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SCYhM5Xuai9/+J3j7j42/c/lz5LXSh6c+v3W8G8XY8gkvYmsKYdt0ePOeXfsshJureRoDjsxmnspozNNaoerS+ou1zNx3XesxsSR/s8iccE5LjDvfpEhqYb2p5DIfuvm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR04MB691271

On Tue, Dec 08, 2026 at 11:37:04PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] usb: chipidea: DMA UAF on hw_ep_prime() error in
>   _hardware_enqueue()
> --
> 
> commit 1171623fc10dbdf23b90317429b5b20c5e14a9d5
> Author: Elkin Cruz <elkin@google.com>
> 
> usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue error
> 
> This commit adds error-path cleanup in _hardware_enqueue() to free
> allocated TD nodes, unmap DMA buffers, and release the scatterlist bounce
> buffer when mapping, TD preparation, or hw_ep_prime() fails.
> 
> > diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
> > index 98658b65b9362..91caaf83eea77 100644
> > --- a/drivers/usb/chipidea/udc.c
> > +++ b/drivers/usb/chipidea/udc.c
> 
> [ ... ]
> 
> > @@ -790,7 +790,23 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
> >  
> >  	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
> >  			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
> > +	if (ret)
> > +		goto err_unmap;
> >  done:
> > +	return 0;
> > +
> > +err_unmap:
> > +	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
> > +		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
> > +		list_del_init(&firstnode->td);
> > +		firstnode->ptr = NULL;
> > +		kfree(firstnode);
> > +	}
> > +	usb_gadget_unmap_request_by_dev(ci->dev->parent,
> > +					&hwreq->req, hwep->dir);
> > +err_debounce:
> > +	if (hwreq->sgt.sgl)
> > +		sglist_do_debounce(hwreq, false);
> >  	return ret;
> >  }
> 
> [Severity: High]
> Can this cause a DMA use-after-free on the primed dTDs and request buffers
> when hw_ep_prime() returns -EAGAIN?
> 
> When a SETUP packet arrives on EP0 RX after OP_ENDPTPRIME is written,
> hw_ep_prime() waits for the hardware to finish priming before checking
> OP_ENDPTSETUPSTAT and returning -EAGAIN:
> 
> drivers/usb/chipidea/udc.c:hw_ep_prime() {
>     ...
> 	hw_write(ci, OP_ENDPTPRIME, ~0, BIT(n));
> 
> 	while (hw_read(ci, OP_ENDPTPRIME, BIT(n)))
> 		cpu_relax();
> 	if (is_ctrl && dir == RX && hw_read(ci, OP_ENDPTSETUPSTAT, BIT(num)))
> 		return -EAGAIN;
>     ...
> }
> 
> Because hw_device_reset() sets USBMODE_SLOM on HW >= 2.3, the SETUP packet
> does not automatically flush EP0 RX.  Jumping straight to err_unmap returns
> the active dTDs to the shared td_pool, unmaps the DMA buffers, and frees
> any bounce buffer while the controller still holds DMA references to them.
> 
> Should the hw_ep_prime() error path call hw_ep_flush(ci, hwep->num,
> hwep->dir) before freeing the dTDs and unmapping the request?

The reported issue may happen for control EP. I ignored this case.
Please add hw_ep_flush() back. It doesn't need to reset TD_TERMINATE
as it's already initialized before priming dTD.

Thanks,
Xu Yang

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208231741.1857255-1-elkin@google.com?part=1
