Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584876;
	b=IB87jkQpCF1SPwQ+eOTYE6X/sbz8Vr6La5uITWThg2M91NP4CoRaTwh8kK5HXynxXStN
	 fT9UK9IcSGGHzqg6fH0840vU6+xnZUmyGqRqt/2EVw3iqqjYXXsuLCCwT2vScoFS3Elvf
	 MMBEytnbRwALz/FPfLmVsRB0jJUuSLg4fFUdz/UU4Q0Rknxy2Dw5OaHetQAuNA93tsxRM
	 cIUlUWTzFuogpRxEutO+32iCXKYZLeBeE9dFIjK0SoBQMIIWIrrv+2211h06zIlBlLgs8
	 FdVEGs34VISRrSPwIfk1sJRaPEXv310loYMJLoqsf19uKI6vkjJVFRfzOJT64msp9Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584876;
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
	bh=4LItFikYFiQprprOyjBJrPZ4WgSiVGBECcq5TDCNeu4=;
	b=lKToU0UqXGJ2q44TB8cygKvGyVbKPsYBxWTri5ZeUJ2Spm2Mf5Y/Aqe0cjZHVdsbkUY+
	 3pqM5Pd2Vx0t0N7sRi/1+OkuDPvvrpFXYTf5rLTjFqwWTPkqOG/5kBmTHldE82Ws0BJGg
	 op0NGYwOkvW1ePkNLQyhPL7khR6AkEO+Yn+GWgtFDXoP6QSFYnMAluYvLAissmgObuV63
	 OlSMQj18KrcSr96qoYWjny8txo3De7N1eFcDr5Z7TrQYYMTa7bHFzIFCCqRH7RKuiiFI0
	 F0oalbxmawXH5o+Nxa/v5VC4IP1Q9JbU37F+tDbxKfK9LQh9xvPcAcGp4hwIFMHpRwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AkTdMYTH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.26
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011026.outbound.protection.outlook.com [52.101.70.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7A5606A32D;
	Fri, 18 Dec 2026 09:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AkTdMYTH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pNTzBFxQzES4iL2OuDB0dIrBeR5SmUB7x4bLSqzj9G4/SV+uttarXGh1FoNWoJt4EB89Dx8bM6IYtr3L6aKZp8DwX4B5ZOIuPhh5VCnGZDt4/28b2iCSvdm0Eoa5zUh55Vf9xuB3rTJklWvBlV9QDL8qwPxz5HU13NdIcTQaXklOPJe7MxdSXhEH/2kBx5S5ORwfhSaMCUP3Hh0C6TBOtw4KvkhvJ28BPwGosEblLQY7aZyJfBFSRugAfD4R2xo5Tal3JmwV9qxqsEQorxvUWaPibix2JuL0+naKZWoFrtJCfOWa32isJ093ixVnrC/KmzvYAPICzwY4KsHmtxvqVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4LItFikYFiQprprOyjBJrPZ4WgSiVGBECcq5TDCNeu4=;
 b=A69JO3L58OSFIOHhNqGvAbrIjV+Nx2hqTfPkgHINi6wUM7jyxzNzSYz4KFOf0BSmXcsZz6zFWrIoKgnJwI4znwsZMCo1Ga2fJnPhPH7fix70e+A6AX7tUm9eOCXaMVxV1wUfcpplGs2z8JY13Xgf86sM2rmu2yUPSTPFBvEPkBGJpTnpKiP6c2sOVNiakKlAP6XJGgooW5qzJNnE3j6IGItfI7rbhyuP0rF3ZRs99xvWd72PbHF+CJlwwlqwuvL0TMMNl4WLx3VulcWGQJ2R2m9Os3nBbmx3AyAI73l7r4QOeAzltgOfp0qacqksS3ouKOO+XUIa1Bm1gMXFfcWhGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4LItFikYFiQprprOyjBJrPZ4WgSiVGBECcq5TDCNeu4=;
 b=AkTdMYTHy3MjKIO5zS6BO2ZqyjL9HDZeoYgns9BZOKcXHaPMVI8VTyCiE8FYwxyeE9u86GfMYtoWAokVoBAS2lsGzdPj6LfaDaGVfpJSIHgeUjKXD4ZCzW7dxgLu16F3e0IIe+QUc+bYT2PuHbfKDPITiN6KMLNn8O9ZbfBK0f9p7fWdA4y5AeZqN0ceIcwcHlAFW+33KdDdSViSmp/GwI6TSee+5TMyom85PCRVvCBr62j382SkLf3goms0TOqnKsc2aRym+BQ1P0cY9Z3gYeiYSUBo+zdilPCBx+Mh9lsBwsalLMRVj5vAaSKe9jCcLIaXElc9lyaJ7LdPiz7P8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by AM9PR04MB8748.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 09:07:52 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:07:52 +0000
Date: Fri, 18 Dec 2026 17:04:34 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 4/4] usb: chipidea: host: calibrate the PHY after
 starting the host
Message-ID: <wg6cg2olqmmvz3r7jhflvoqulmb2wpnlgghjlbx657rxriu5mw@5qqfmgns2trt>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
 <20261215-msm8974-hsic-chipidea-v2-4-0e15b4f3ce6c@oss.qualcomm.com>
 <sashiko-outbox-271280@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-271280@kernel.org>
X-ClientProxiedBy: AM9P193CA0018.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::23) To PAXPR04MB9422.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|AM9PR04MB8748:EE_
X-MS-PublicTrafficType: Email
client-request-id: de19a908-3878-4d0b-a9ce-35b3d7de3384
request-id: 974b6c8a-91a0-4537-77d5-08df5ce66529
X-MS-Office365-Filtering-Correlation-Id: 974b6c8a-91a0-4537-77d5-08df5ce66529
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|5023799004|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	FjJLWyUDrH2N/Igag0gTmx0zBm+cDIGI9L6pPt5nqTbcmoiZXdi4Svmvqs8w8y228jrG7XpQf9FDKZzwSCAEnTapcM8+AUrJBrOXmP2UAf6PP7fVDsqFFhH28Z5WZENeSIRquTqegrXtxYDuOfoMbJaozw/9XgET+gLUQw92kGCBFRWcPBYKzdQyvLgPFYwkzL4yuPjLXVvqj0yGRqtku6ynXoP6isafRBqG+sbz7JIJoEsok9SqcW3aWZnoPXRq9UJc/6/RwMX3597zxoKgIuNxdPRfsz7GgXfrMuDc+IzX8LpIqv9XOZiz+OTt+Hz3eEbC4v+9xc5o3006ZRZ+gBSQ5PB5FA28Gk1+wWY8ux46QQ5vPyMWgs376po71pBBYg1voNkBeNAZSuVRgqIhToA1eQtTSNNltolcm+T5PABQ1JN18x7c4mksJDrakYYMCeyZOI/auEUtefxaOe3UWM9zihQm7TbsnKx8eeBqOylaFVP1IhCEGKBZLv069Jah3aO79f37wbncm7P9uBD8kBrjc2yQPx7I1Jj5ucIHmQmvizpCQCCEsSIS55RDZEYMj22OHqN+OgTpO+fKyRGVyxaWz6KczZTKuXswCpWjIjM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1dCT0lIUkg2TzVYK1ZhRS94bEphQ3h4NEhSWjBaekpPT1J5dXF3SW0wQklW?=
 =?utf-8?B?Y0RDNlJHTTkvUHJ3L1JrMXdHQzZ5L1FFZmk2bnhhSHR4dUZqVXIyU3dMQ2Zs?=
 =?utf-8?B?bld1ZFhCTjhRLzkrcERVS3lHNUpmOHJIVUxnamU4bVJJL0xrNkxDSkZHQnk2?=
 =?utf-8?B?NlB5c0Z4OTJBZjR0cDV0emNqWHB3RFdHREs0RU9IenhUWmZEa08zVGdEUHJX?=
 =?utf-8?B?TDV4Q29XbmZoaE1mK0YrREZuTlFWVEVZYmpiaDVEUURvMU50YWFGZjY3ZDRI?=
 =?utf-8?B?WlpjWjZTdllHaitBak00ZlM0M1hCUnNZTUhQMWRGeXB2b2RkQTlyZ29nWEhq?=
 =?utf-8?B?ejNNcGVyckFTdXRyUEVkNEVQdnRiUWpqa2IzcFdSeDhVTGdSU2RiMEtIZUVC?=
 =?utf-8?B?dm5yT1JWTHZNZFlGeUN0STlrK3N1V2liMXl0YVJ0VHBTeEpObjBGNjEwb2FJ?=
 =?utf-8?B?YW12OW9JOHIwUnNZS1dYcVUwaExrK3Y2aGV4RTQrYllxOG9xYmpQKzh0QmIr?=
 =?utf-8?B?NWdtV2FjcGEzOHMxL1lGbC9seFRaK0FjbTZmNjVaZk4vVk5NYnlwNFVVTHBn?=
 =?utf-8?B?VWdGRGs3S1RjUFk2bWNHZFlpTnQ2RGdCSzBHZTNLcGFjODBsRnYrR0pOZU4w?=
 =?utf-8?B?Qngyb0ZQVXJEUlBqeWh3VUpySCt3OEZ2bzNUd3REN251Z3lNQ2pBd1ZlYXpL?=
 =?utf-8?B?Q2hLODRFMUQyYTR4U2ptMVpuWXJSWnoxTVJ1enJaTmMrYTVPV1l3NDduTzkv?=
 =?utf-8?B?SjNOaStYZFY3Z2dZQVpSNXloZDVYOUQ5bThlakwwSEVUQ3ZyaXAyT3JFSjVx?=
 =?utf-8?B?ZEF5QkwreTgxMHNJY3hxdy93NGNUYjhHMVNER1hyY3M3bjVmWXBrUFc1ak04?=
 =?utf-8?B?Z3YxOE9rTzhMalpReDFVakV2aVZpQ0MrRGtES2FPUFVGR2NFenhMVVk2TVc2?=
 =?utf-8?B?dFUyYjRlUWpubGFEamJ1OWpNT0c0K0ZqNEJ3OGQvU1lXZ0liUm9DNzVGV240?=
 =?utf-8?B?M0dNMm9Tdm9JcExOZ052VXI4dzVmeFdFSFJHRTdXOWdiU3h1QU9LWmxaOENm?=
 =?utf-8?B?UXp2T21CWUZCMEh5YXZXYWU0a0kwa1N0VUpXazdiTmxLeHgreHdKVFovdDF6?=
 =?utf-8?B?M0RxSU15d1B3dVpQV3FuTm9LeVZkYnJLdWFGZnZyaWlJclVxL3Q0VzJHaklS?=
 =?utf-8?B?MGo2ZVBRKzhDSk10UEFJWnBXTGxUT3Q0NVhGWnBpOFVLc2VFTXhhUEJFdXJF?=
 =?utf-8?B?VDBiaDB2eWUrYTljSzVhNjB4NFlDQ2hVTHdGVWtPOWxhN21vemFGbThkZUsx?=
 =?utf-8?B?M3RmTkRmUG8rUml0SDREbEVNSjErQ0FJanU5TWx6NFRYSURPd2FjRjF5Wllx?=
 =?utf-8?B?MEdXUDNZMDlhUmcxaVQ1aFkrYWJaenpmaVJYWndCQTlZaUNabDg4ZE8xaDFN?=
 =?utf-8?B?NmJnT1ViSUt6S2hRb1p5Vm1haDF1TEx5OGZiakdrQ1pxTWRBVFRZT21CWm5h?=
 =?utf-8?B?UkQ3QmVzUnRUTVdaVDN1RUdPbE9wT1RXRG8rUzFhRnRFR2Q5MkdmdW1hNHhY?=
 =?utf-8?B?bkFYdEd4V3Zta2c4MTMydURRRU53S2VxbjNrRGZ5WGVQR2YweXVrTFd3cm5p?=
 =?utf-8?B?elZLWit1TDcwb2lET3VubjU1RytxMFR0Y0lDOFBwM01RS3NEaWxjbUFsSlU2?=
 =?utf-8?B?S1p2RjJ4MFYvSnl2KzY2MllmdzEzOTRBY2tNOFBxWko0MmpseGRWMkRTNFhl?=
 =?utf-8?B?UlNPMzNTemczaGpTWG1jaXVMUmxrMEpXbGthR0g1NGNxc041OXpieXNsU3lB?=
 =?utf-8?B?bVhMUmYzZlBHQ201RjRVZnhEMTU2ZG9PSmJ2RFRweGUveHhVT0ExditZZWNL?=
 =?utf-8?B?UXdqODFQRitLR1pDbnFvaTljcVJ1d0pYc0luS1hqNTM2ZWEyS01JK2lkQ0ow?=
 =?utf-8?B?RG1xNGJ1VWE2K0xXdGovRzZRS1liTWI5ck1yS1ZzSkxrYnJ6KzBjdXRoTTAz?=
 =?utf-8?B?YlRsR2JBNGc2SnNzMisvWE9KVmFYaUo1dFlBRHJJUXRraVgzN1ZJZ2NPeFBT?=
 =?utf-8?B?TGZqQlJaWlAyMlBiNGtEdVdidUdMSGpBNlhSSE4yZmI0MVRQYko4TGtIbWdx?=
 =?utf-8?B?MW5xNWxhMFg5eDJnTlpxTkIyUzhJSnRNK2dhSml5S0tHUUIxVmM4YWkvaWto?=
 =?utf-8?B?WGx4YjdOZWFkc2tqZEorOWl4QlVUZkwwdCtxYmptZEhDYVllSHN2TFE4WVEr?=
 =?utf-8?B?anhKSUNUMzZxNDl4ckZhNmtaK01oZnhPWWtlU1BYclk1ZTdqQkYrNm50ZGds?=
 =?utf-8?B?SVhuZ0NmdUp5RFhYV2xvUXhwcWRJL0dYdEdKT3ZYQTN1a2RuZlFFcjlwdGQw?=
 =?utf-8?Q?Xp7Q9lgCP9U0Jnjt1WMWrk6G9F0HJQokvu7hu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 974b6c8a-91a0-4537-77d5-08df5ce66529
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:07:52.2768
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ESnRWgZf6ZcqOsf4Fogy/a/KaZWzcIEdS9rT5IaBhowHxyyBiNnV3QXm9Y2bhMBgKg38jvGJpbuotmflAi9ZdAdGg13r2Vfp2NozYa/y1zRNqzQsHKmV3cKZ5sMAHIpa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8748

On Tue, Dec 15, 2026 at 06:53:41PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] usb: chipidea: host: missing phy_calibrate() on
>   suspend/resume and bus resume
> - [Medium] usb: chipidea: host: ignored phy_calibrate() return value in
>   host_start()
> - [Low] usb: chipidea: commit message inaccurately claims dwc3 calls
>   phy_calibrate()

It seems the reported issues are valid as well.

Thanks,
Xu Yang

> --
> 
> commit 62b0824060f64accbee5bfedf5efb8bc56d527bc
> Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> usb: chipidea: host: calibrate the PHY after starting the host
> 
> This commit calls phy_calibrate() on ci->phy in host_start() after
> usb_add_hcd() succeeds so PHYs that require post-init programming after the
> host controller is running can perform it.
> 
> > ... The generic PHY framework
> > provides phy_calibrate() for exactly this kind of post-init fixup and
> > dwc3 already calls it; the chipidea host does not, leaving no place
> > for such PHY work.
> 
> [Severity: Low]
> Is the reference to dwc3 calling phy_calibrate() still accurate?
> 
> Commit a0a465569b45 ("usb: dwc3: remove generic PHY calibrate() calls")
> removed direct phy_calibrate() calls from dwc3 and moved generic host PHY
> calibration into USB HCD core via usb_phy_roothub_calibrate().
> 
> ChipIdea bypasses that path because host_start() sets
> hcd->skip_phy_initialization = 1 when ci->phy or ci->usb_phy is present,
> leaving hcd->phy_roothub NULL.
> 
> > diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
> > index 3862aebccb231..6b75f90709ebc 100644
> > --- a/drivers/usb/chipidea/host.c
> > +++ b/drivers/usb/chipidea/host.c
> 
> [ ... ]
> 
> > @@ -192,6 +193,8 @@ static int host_start(struct ci_hdrc *ci)
> >  			(ci->platdata->flags & CI_HDRC_IMX_IS_HSIC))
> >  			ci->platdata->notify_event
> >  				(ci, CI_HDRC_IMX_HSIC_ACTIVE_EVENT);
> > +
> > +		phy_calibrate(ci->phy);
> >  	}
> >  
> >  	return ret;
> 
> [Severity: Medium]
> Does ci->phy also need to be recalibrated on system resume and root-hub
> bus resume?
> 
> Because host_start() sets hcd->skip_phy_initialization = 1,
> hcd->phy_roothub stays NULL and hcd_bus_resume()'s call to
> usb_phy_roothub_calibrate() is a no-op.
> 
> On system resume with power loss, ci_resume() tears down and re-initializes
> the PHY via ci_usb_phy_exit() and ci_usb_phy_init(), then calls
> ci_hdrc_host_resume() -> ehci_resume() without re-running host_start() or
> phy_calibrate().  ci_ehci_hc_driver also does not override bus_resume.
> 
> Any PHY relying on phy_calibrate() will lose its calibrated state across
> suspend/resume, leaving attached devices undetected until a full host
> restart.  Calling phy_calibrate(ci->phy) in ci_hdrc_host_resume() and a
> bus_resume override would match what HCD core does for managed PHYs.
> 
> [Severity: Medium]
> Should host_start() check the return value of phy_calibrate(ci->phy)?
> 
> If phy->ops->calibrate() fails (for example, a ULPI viewport timeout in
> ci_ulpi_write()), host_start() logs nothing, returns 0, and leaves the HCD
> registered and early VBUS enabled against an uncalibrated PHY.
> 
> Checking the error and unwinding usb_add_hcd() via usb_remove_hcd() and the
> existing cleanup path would match usb_add_hcd()'s handling of
> usb_phy_roothub_calibrate().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com?part=4
