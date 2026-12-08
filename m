Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742694;
	b=yuashuC746JEwYUGA684w9NdWt40D0OmR5yRt4TQwx3FWja1jYe8+GqX9oUepPEgcdsb
	 SOXHys9GQlmRA5xQkj5WCC3s2X+qplFVp1xKjMRnt+j75hzcCDI5k7rMVGZA8Eu1cZDHk
	 e5QQkW5fLih8aPR9OPzuZVn8Y9/Rcog1hTS9WRC7AUtUHWs7pvqSA6Rz4waneB0PXnwuM
	 UA5lOZxSDu9ygGjipDPxxiKK5FI5ABVYl8ovWnr7uKegW+GoKg7KKEVQtD5M7yZTKIsX2
	 9NHBlahImg9ChbJ33JdgaoPOa1b6UzKLy/PpeC8J1ckEsvApITQcl0bG0D7fQGR80WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742694;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=1ofEc/aOGpbnLyxi9Dx5FWYPosi376+FGHeeyQmS5cU=;
	b=X3Cnlk62yXwsFdsOwmJktreAK//DMK464mCGInRU2w2MMlFXrOc1Z41WBOBTdUKIg3K2
	 U8I3G1IZmrYTnx/nGP08AuK+LhOt/ju7JyUSej1oRwAmgJMNEn5mIjp+PlCX/xxck0fD2
	 tQMXSmcQjsrgdxnzXeVtDJ/DFicipLLi8MsPxABPqSYhscWGM/gMe7G1pRIixXOGpmy6r
	 LKx+M74TzMB4TnJAYG11fc2J0wmpSgeXVyMhBV5qOIto8vBSjOu5HtT55bFHjgOIDYwY4
	 cYaTlnId7V/zjUkWhYC4+cgxSyBvUjhvBtQ+zY0N44yQKKKFUeXRRzoVkNE/6zuX+Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jIDsxHNF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD24606A32F;
	Tue,  8 Dec 2026 15:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jIDsxHNF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xMjwnn53Pk2eVGWUWwUAl90fkDXNJ5Oz7LWEGfT5cWPrEBuDFXFpts6UoPaQGB3qE+XPNkOGuOz7EW3FRTVFjXz7kXsL0I1w1GD3u/7DDmNG27L+jz/Rc81Rf4V2RyQuhv/cLaIZbSuq1rPDtZfe6iNBe0RIda8l/eCk9rFIv+ef7EpzewiLjQXFpDJi+ML3JoWz8hFB9XHEa2xiiSJBPhihibCk0PqdwqDBKrkmEPaebrIHiK2gSgaLhzWCghhhgWvw7JdpR0vfbCorm0gnEe1cwI8GehJeFxkxK3uu6a96/oRqiQw3e3mtDvKt6BOeZA78q/M9sLLd3XKJM+IBdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1ofEc/aOGpbnLyxi9Dx5FWYPosi376+FGHeeyQmS5cU=;
 b=g7PYL0xghx9xylX/CfN3IBLLF23HpgKWitOYmpoHKRWfBs8C6IiBK87xajzwN0/iNRQ9O4H/ay08lvUJVjak1NTmA+YmT+56Owqnz7D46kTXXq+VRk6PA7yYcnkufCdLhilyEqrLRplLRpZsjuKU8MgzPhgG/SZvCatr6TvjaUZMIrKwgvKR6NYuBcXcAD2ljJOCCijpISQWhXJVS1Nq7rduLQlGh/n1TuyKFzdr3VJvuzAM+7IJOwmZesaPn0/3LKq5kYyzZ2ndFna/g+A5vdCGMlyn5koh940ZoUyD2A7AB156drKGoVZzQBEMMOvl071xpglc59qMqj+ud9aw8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1ofEc/aOGpbnLyxi9Dx5FWYPosi376+FGHeeyQmS5cU=;
 b=jIDsxHNFxvswp1D6lMMMaRxRyIWtwSiK2QDPGSJtUNpaJ94GMB0M85tpvYFyWupnTGSHGSoCtU3gEBF4ycGL2eJDHlTSWK7XYSaRhf4XebINr9iF70TP/r+RjkUX1xvcLnkPKsO68+mCPUbfen7gBUuUT9W36uigSJEpbMQhGt0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SA1PR12MB999253.namprd12.prod.outlook.com (2603:10b6:806:4dd::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:11:31 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:11:30 +0000
Message-ID: <6b707544-05d2-4fb2-b7dd-5e2ed9fb9c93@amd.com>
Date: Tue, 8 Dec 2026 09:11:28 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] thunderbolt: Always generate the USB4 host router UUID
Content-Language: en-US
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Andreas Noever <andreas.noever@gmail.com>,
 Mika Westerberg <westeri@kernel.org>, Yehezkel Bernat
 <YehezkelShB@gmail.com>, Sanath S <sanath.s@amd.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-thunderbolt-v3-1-bec6b6a6688e@amd.com>
 <20261208072931.GD3985361@black.igk.intel.com>
 <d52f46c6-f078-40ef-abb1-68cebeb4ab1e@amd.com>
 <20261208144214.GI3985361@black.igk.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261208144214.GI3985361@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA5PEPF0000047D.namprd11.prod.outlook.com
 (2603:10b6:80f:fc04::437) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SA1PR12MB999253:EE_
X-MS-Office365-Filtering-Correlation-Id: 352b44ce-e9ca-4acc-34f9-08df553d89b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	0gMa2IhQMuL/t5AFuxto++4lOQFqmnKzuxW+rvWTJAo+dQJM8/awXwbuWTr704v7liMth+aCPHTPs/V6pkAteh+oGbqi1mbzLXQTLAjrseIyeS6WVOvJSaxPAGWxwchinhz8V2jdutVklrsY82Yt4zwehFOyIPBEierY4fTOf10HnPJHP2L9he3UDkyxPX1KIpYOcdvcAi/q4Leelyh6XxcTd+2m6sGBSl1bMnrPVMNYTyIsUXHvs9t0rc/hzDYvZJm/u5p/0WXfezeXtl6PXzorHp+kSmA9CWplHo3N5XA1XlR6WZGDZKF2F01lMu970OvR6V0raauh4H0uzId1/iIRz5Ee4LMGJv/tx6iPNnrS4cIDCUK9L9jG/qBDJbhzdkpUbSsXUtABqBV4UEUWu0Tfwp3s0+pRoC1VSkD26txjvjSgSzPKh6H/QptDujvXQXkRC/6Kr1+ROc5Bz7IyG5eZ1h2mQJVZGvIy6mGBCShmSk17DH40FU1c7CrpNc+utHAWIsY3uSWm1qQTWnDYMmPxLC8o/fq0Lg5WLSrUy30puCZUiNMfCBQFwyyEXxBQO90Dt+QZFM8oRym+LZuoxDRC5jvdrMVs09BJWbhd9Ok4QJx74XM5Rro/UfPgo6TM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUVaL2pTWmQ4ZXpFdExxZFNlY0lEQ3dNamZ4TmpabnBtRGs0RUlmSi9WbFN3?=
 =?utf-8?B?WWpQL1NxTkYvRGtsLzN2bzhWc1dUSDMwT2ZzRDI3L3BkQjlSRFVXbTNqZ1pW?=
 =?utf-8?B?bHhOeTI3UEVSby9BM1pScUZWcFE4RnZNZDdQY0dNcmoyOFJ2VEJ3RVdlNE9k?=
 =?utf-8?B?UDVNdVV6Q2Z0SnRKMlltTGRmMUpNTXdHbW9ycHpZTUtUZjlac0NWS1BYMjFW?=
 =?utf-8?B?SCtUZWtjSXUrajR2M1V6M2dxZzZCQTRLbzF0Z3FDZURRRU5TRklsSXN5OW1N?=
 =?utf-8?B?VUFCdlZVak9DbjZuM0tGeXJnczBYa29PMnpudHdSY0lmQ1QzRGZDSUN1M29t?=
 =?utf-8?B?MExMZ3BEK3ZXOEZYczdSc3N3eFErazgwNnBORXlGNlk4cW1MTDgrR2ZtMnI0?=
 =?utf-8?B?d0pIazRxN3dacW0xWW9nT2VwS1F3Z25FNlVGU1REdjNXeWE2RTV0QktwNHNz?=
 =?utf-8?B?YzRHdTJJM1hBVURIYm9Danp0b3pCREZtN0FoYW1WWGQ2b3BLY0xMcGZzTXNW?=
 =?utf-8?B?d1orZTVxN2FwcFpjT2dsNU5SMGt3SWZFNUQ0WUxiVlpGYjlVM3lIaWFtZEk5?=
 =?utf-8?B?K2RJM3VRbmZmTXU4TThWNDhCSWFESldBODUwaVFwUlZJZlRpOUFnSVgySkdP?=
 =?utf-8?B?d2FrVXRoT3B0bGQ2R2M5UnNHUzNiSUxPUFdXZzJ1clc5SXg0MkJiS01CTi9I?=
 =?utf-8?B?MWIwSWpad3VMSC9jY0ZGQmZPeThnWlROQUNITm5pUC9zL1lNN3pMdGFNQVJh?=
 =?utf-8?B?WkRlMWNCNmkvS0w1RFBGRUtkMXBqL3ZUUnE4ZjRxSHo0cnBWb0hvTmVRenlE?=
 =?utf-8?B?SXIwbHlqTnQwNGkvLzkyNlRmcUZGaFZXNkl5THFhQ01WQ1EzbVdSYmpWM0tJ?=
 =?utf-8?B?TjhWYytwUWZJVnNaenZaV0wzVTNWSmw5eVBwYmQ5RzBBT3RIalF2ckZndVRa?=
 =?utf-8?B?aXh1a1FtSm04UW5HcDFNR0FSdmUxZHNaakNBeW9hTGRpa293ZGJDN0xPL0Y5?=
 =?utf-8?B?MHF3cjl2cTRhSDdEZVNJZWsxWnRFc0RnaXBjUzhUOUM0Z1o5TS9iU3I1ME9I?=
 =?utf-8?B?R0RGbHJhaHhrbXhobm4zVjFVaENhRGZqa1dZT09pdHA3ZmFITWhuUldEejVG?=
 =?utf-8?B?SmZqNWh1a0VXR2ZqNDAwUnE3aitacXVqMU5JZUFKRUNMMUNreG9jWE1ONzFU?=
 =?utf-8?B?NDVBUC9KY09JRmFyU3BtZmh2Q09saVRMMVF3QXhxUHRIZkRaWmFDY0tWaVZZ?=
 =?utf-8?B?WjZYRWJ4QUYyaUVsNWQ3am9RMVZOTTJUWGw5STRUdENlMHpWQnh3UE53MUdz?=
 =?utf-8?B?OE1wWE9XYUJCVGQzUlMrcXF1ZjNvMFhrVnBZTEFEWnZzSXRGZW5rUFpURFpu?=
 =?utf-8?B?R2YvcVlaclp0eFRBMGxFOGVVdDJDWUdrMTlhVi9tNk5DSWVac2xwbmFpWmFR?=
 =?utf-8?B?WEF3djQ5YlRzSXl4M2YvOWNKeWVKOFBGSVZDb1NtWitnM3pkYzZPaDI1RlQ1?=
 =?utf-8?B?V3cvaXFYV2kzY3B2d1lQano5c1lPTXBqVEd5eHowS09JOTBMOU1uSVJhZ2xL?=
 =?utf-8?B?L2xxR1JlU0s4UDRSM2ZWZERaaXdQTkxYbnJXdHNnK25wbkNPOE4yVU1IdEFU?=
 =?utf-8?B?S1QzVUhiS0dpZlRzcnpvNTducGIxVUZLeXRlYk8weXM5NVFyNnNoRXpYQUlr?=
 =?utf-8?B?dHZiZm10WDRjSXJNR3VSeDl2K2c0YWY1S1V1VUhZY2ROT0xCU014QmFIajJJ?=
 =?utf-8?B?d2EwcEYzSFd2dlZ1N1dwckRyVmlQMHp3cE1JUGxISVRCN3dOSEM0L1BXWUFh?=
 =?utf-8?B?S3RFbE12Q2VZQnJmOHc0SnJNUC9SaGQyYXBnTnA3cTdNSUo0ZUQrSzhlNy9L?=
 =?utf-8?B?REtIYzJpSk5FVzVDRHNNeTBCak9UaXdGaDBrbjRVRU5ab1JwSEVHRGt3Z2NK?=
 =?utf-8?B?Mm5Cc0QvV0dkTjBoWEVHWW1ydmVVS2xUY2YwYUlQVlNHYStSellpWndVQ29s?=
 =?utf-8?B?dFBDV29vc2F3N2g1ZGVpc2E4VktNUUVXNnk4dzRSNE5ITWVmTitSSkt2UnBD?=
 =?utf-8?B?cWtGOStCd2IxTkpQZmgyZlRVdXdlN0RwWUwzaDExamdNMThURU4ycm5SVStt?=
 =?utf-8?B?K3o0VC90S29WYUpJQjJSakh5d0hRa0FmbEl6RXM4R2hOQzVmeFFjZ0lORFpY?=
 =?utf-8?B?c0lQdDZzLzhsb3c5Q20xZFhHdTFESCs4YVJvTVFUdUVha0RtMERVaGJDSVZr?=
 =?utf-8?B?YWpORlFkYTBIYzRIOEg4ZDl0ak9XNU1hZWZ4VkswQTE1cFhHamx3Y2NHcmpl?=
 =?utf-8?B?dHNSZUc1S3hRS0NPS1ZLTHNiL1V1SDRUamV2Lzc5Q1ZKN2J4dEZkZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 352b44ce-e9ca-4acc-34f9-08df553d89b5
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:11:30.3232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uvtag/Tn1SVTw7DdmBbBJTYGc0dDOk0qUrRhElov4xmyAcUIXQAvqiSOTqGLf+1qSFrtxJS7RlJGxpSp0Bn04g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999253



On 12/8/26 08:42, Mika Westerberg wrote:
> On Tue, Dec 08, 2026 at 08:30:30AM -0600, Mario Limonciello wrote:
>>
>>
>> On 12/8/26 01:29, Mika Westerberg wrote:
>>> Hi Mario,
>>>
>>> On Mon, Dec 07, 2026 at 09:01:52AM -0600, Mario Limonciello wrote:
>>>> The software connection manager derives the UUID of a USB4 host router
>>>> from its UID. The USB4 spec however requires the Domain UUID used in
>>>> inter-domain communication to be generated according to ISO/IEC 9834-8,
>>>> and the host router UID is not guaranteed to be unique.
>>>>
>>>> If the IDs are not unique then when two of these hosts are connected
>>>> together each side sees its own UUID in the inter-domain UUID response,
>>>> treats the link as a loop and never bonds the lanes, which caps the
>>>> host-to-host link at a single lane.
>>>>
>>>> Generate a random UUID for USB4 host routers not managed by ICM instead.
>>>> ICM-managed routers and device routers keep their existing UUID so it
>>>> stays stable and matches what ICM reports.
>>>>
>>>> As a side effect the host router unique_id in sysfs and the MAC address
>>>> generated by thunderbolt-net now change every time the domain is probed.
>>>> Update the ABI documentation accordingly.
>>>>
>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>>> ---
>>>> Changes in v3:
>>>> - Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
>>>> - Shorten comment, commit message and ABI text
>>>> - Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com
>>>>
>>>> Changes in v2:
>>>> - Only randomize the UUID of USB4 host routers. ICM-managed and other
>>>>     non-USB4 host routers keep their existing UUID (Sashiko)
>>>> - Document in the sysfs ABI that the USB4 host router unique_id is
>>>>     random and changes every time the domain is probed (Sashiko)
>>>> - Note in the commit message that the thunderbolt-net MAC address of
>>>>     USB4 hosts now changes on every probe
>>>> - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
>>>> ---
>>>>    Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
>>>>    drivers/thunderbolt/switch.c                    | 13 +++++++++----
>>>>    2 files changed, 12 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
>>>> index 4c954cb6b5e41..fdbe903ac9c4b 100644
>>>> --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
>>>> +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
>>>> @@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
>>>>    		newer hardware) or based on UID from the device DROM.
>>>>    		Can be used to uniquely identify particular device.
>>>> +		For USB4 host routers not managed by ICM this is a random
>>>> +		Domain UUID that changes every time the domain is probed.
>>>> +
>>>>    What:		/sys/bus/thunderbolt/devices/.../nvm_version
>>>>    Date:		Sep 2017
>>>>    KernelVersion:	4.13
>>>> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
>>>> index 8899fea713ac2..ccc263016164c 100644
>>>> --- a/drivers/thunderbolt/switch.c
>>>> +++ b/drivers/thunderbolt/switch.c
>>>> @@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
>>>>    		return 0;
>>>>    	if (tb_switch_is_usb4(sw)) {
>>>> -		ret = usb4_switch_read_uid(sw, &sw->uid);
>>>> -		if (ret)
>>>> -			return ret;
>>>> -		uid = true;
>>>> +		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
>>>> +			/* The USB4 spec requires a random Domain UUID */
>>>
>>> No need to resend for this, I can change it while applying but the spec
>>> does not really require it to be random. It only says it need to be unique
>>> unless I'm missing something?
>>
>> Spec indicates it should be generated using ISO/IEC 9834-8:2014 spec.
>> So using generate_random_uuid() is a proxy for that.
> 
> I cannot read "random" there anywhere. Anyways are you ok if I change it to:
> 
> 	/*
> 	 * USB4 spec requires unique domain UUID so we generate random one
> 	 * here.
> 	 */
> 
> ?

Yeah; that's good.
