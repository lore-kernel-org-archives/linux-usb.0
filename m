Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740241;
	b=TvpIE6n5JIdGLTitWBS8WemUBgM4+t72iAVHMjjn1bLCILehtXixS0bvB4tJlLveM7vM
	 rrykVP+ZUaHNb2sifxDdu2d6Y+rNoLdp0VtbUqxicBC+yHlwwv8YszBbh7nElMjH0AKCG
	 A84MUfY7Zvap54BzW6spl1J3iI23ldLKz6HDk96pTiJwpuicu+H9gy6QGye7dnH47ncXy
	 hptYC2Jvq9StkPbgnseZG91D0UAYzTGwDV2H0JnLEvBaahmXPUY4lzNz8Jv0nAPy1ZXcF
	 PNiUjOdRJzF7Ctn/7Zd+465P3/g8mblgb3XpBB8peFGMjDtAeSMA6uOKA/scIxUJaFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740241;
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
	bh=nnoVLNdH4yd9BLEj6UsmCtiPNdorO1s4C2JOQ/MvXqg=;
	b=GXxu4JFGq1qj9OvZIo8sHkFPNBvd/Fm3/lXE1oSMlUtV7nk4d12yIKuLFEgWUW5JUX3H
	 uIenEsiWTSwYWADxAnSbkslbIUfJVXAkQQzzTEAEpQUahXBxOcvk2LvydeV7bUpGHpWbL
	 M+S3me4XHB+29jneQy8REHb+ACg83comklINFvJUfJqAwRty/KfeHJTvJHR9tqhbwVOlM
	 kMJAsu1qbW/6ne99uPB13FwTRdIIIkG4+3pEU61dKY/BJ9Kl/0fSrSsOl4uPu/fRM3PxJ
	 u2qjG03waR2jlsf9vBCkcNI14c5I4qzReNCVt1KBbzTj8SKWwY5jYuHwbmGWmrie5NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aHJBX22Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.8
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010008.outbound.protection.outlook.com [52.101.193.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B1F606A338;
	Tue,  8 Dec 2026 14:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B1F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aHJBX22Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U8aAozvezhVZqzyYnzV+gNVGICcnToywUQWfrZXw636udFv0TWNSGsisI3fdg5xSgl5ATwSZEKYlllTDuYT6tNEtZhhrF8Cm20fApwELY5Wr4BO7tx0RDIwVDEzuJS7oO1x2TTcLaWjBR6tuwbS7/9xm7Skjdff+59VW5oEJXVmreqlIkmLGe7OrRImx/zQVyGBZTZRujxfu5OBcVYxEX8bb4wznJdMKsY/aWBBISoX0qUM9lxBgp7HJmEidPJ2XBkppKbMaMroPtIGJNB8oLhwmMcnyZtr2JFByzV0AXzGbpHmMxXh1rLUzO6wnxMzvY/sntG0T2nVxKAyBCix8ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nnoVLNdH4yd9BLEj6UsmCtiPNdorO1s4C2JOQ/MvXqg=;
 b=zODjBFpQ2VxrnjWZ/TQptVD3h+YjE7cEEVm4AvFth27ZWftGsrcPOr4dxXlXSK39yEeP25H+BvpECimFafoLtX2TBbvf04d362PnJvF/j9UZkqLugXpprw9ULhmHtsJfO1YmgL0o2Qc3I2jyJqWtjcGcBBAE+BR8/UejKzgYHPlx6BxYPDutAnLIIMrGLSE0hm+Hi9Gu3YNFzfGqXaa2kxzyBSctQ5XI5n0hF5Ful1r8Pltu967fw9mJqBxs9PKx9fo+foF05Y0FIr5gnXIGtULmgg1bLNpSZX9JyHO+d5Fm4ZMOA7nK6/vF9Vv8E6D03zo6Cm1jWSy+QqBi7FnayA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nnoVLNdH4yd9BLEj6UsmCtiPNdorO1s4C2JOQ/MvXqg=;
 b=aHJBX22YRsu6jfWCPc4YnUzIuHYz92t+kyS/gd4xEhd0t9u5Z0zRiwifD+j5eDFksJJZr0IBcEfVvtVyt7nQRbgrS6Th3QU2QqwxQ+pdg+ks9GVN9PIk0b2g3K16JGaUB0m4aYBRor3O72IVJu3bFyKz5m86YsMZpkMAPHMwpk8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 BY5PR12MB4178.namprd12.prod.outlook.com (2603:10b6:a03:20e::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 14:30:33 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 14:30:33 +0000
Message-ID: <d52f46c6-f078-40ef-abb1-68cebeb4ab1e@amd.com>
Date: Tue, 8 Dec 2026 08:30:30 -0600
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
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261208072931.GD3985361@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN7PR04CA0236.namprd04.prod.outlook.com
 (2603:10b6:806:127::31) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|BY5PR12MB4178:EE_
X-MS-Office365-Filtering-Correlation-Id: 35fd3c60-68a1-4616-6d99-08df5537d089
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	thDJurWmuGhbXtp2cC+IcbNTof3Sv5/TVaw7tfJl2egGKdtrN50J09XuYocZB3k6W+oH2uLJgq8ncqtHyFXLSGkFOauNXWNiR1DBR+3YadmRsEzszAPIC1KkPCHIiOlbSCv2K1YCUD2/46goEe/Y8g2ifuI6odUYVTDNzHGXDeKL9OVxXHH4Ps/AUlG9WbG+LyHGwL48ovB8lEuUJxxss4B6fq3rpYo+Ec/yjF1FxAzPdu9Dg60hX5aSJyps+KitXr9if7x7R8yYY+HCV2YdEzzMyJdrKzck8n3A0GUgDSHFWylISXgRPBZREAUMbQuhAA4aItS1OUBYBWCzG8bdDojRM9cZJdJJh6iWDN99F1uspARgNs4oAT7o8D9QVql4plbzPQErJIcVCPgRoA3cJIXYDlb8mtcklrBblyVwKTr1akPEiIhA7E9wEKCFtB73YiyAyXKmnemTLs9ecE7xKFWvdr4+dvEc3d1h2MwmdS0vtl5Lukp04tSnwEn6G84ivN7RKTs8207DMvWb/jDfunDJoIQFpe0cqdpGf6pFHe2jNrp4dr63gs+gGvKggoh5WUxzhXDvPoX3K6qmHrJrV0+28yqs2VrjshWMvonaJ+eK4gyy7N2fEUAA4+sppofU
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDBMQnNLZjhXalNIMXdDbHBobUF4eUtCczhJbm9JQ0dVamVkcjdXTk15TVdK?=
 =?utf-8?B?bEtuN3FnM3Zmb2NtdW5pRFhiWmJLYlVLeCtRamI3TEpQVVJlNzhUSkRlZUhK?=
 =?utf-8?B?TFJobGIyY1RpSEpQSVkxNDFPcWNNcitHSCtSQ29pUVlTeWEyNVNtbGlHYnNE?=
 =?utf-8?B?QVpUTHE3T0JPcDJxQzRyVzhmNE0zT2ZnaHFuQlN1bURnQUxQMVFWRW9hd3Nh?=
 =?utf-8?B?SDFCWWM5VTUwY3I5TENWd1gwOHJJam9aU0JLMHJBTmF3S05FRUhzOE9qRkpX?=
 =?utf-8?B?bk0yMzhoeUJpN3Fteks5ZXVSdWZGTWtCM3hPSy8ycUhVRTlZU2R6WEZDY0lY?=
 =?utf-8?B?RTVMVUZmemFiTXJUamJ1ZXVQVGh4WFFHMGUrRW9jQWpXQzc2b3VXUC9VSWJl?=
 =?utf-8?B?LzdYS0hJUHhuNTBEaDlQMXRDRzhSQmpab1ljWVVGdm1JbUVacFNPMjRsQ29r?=
 =?utf-8?B?elRiWHliMnNqUkRCS3ZxcExYczlkNk5YcWxLejJjbng1MSswRUphVXdlNkNh?=
 =?utf-8?B?Qkhhbk84V2FTQzFLazJzeFJBT1c0TFVFUnp3MEs0enB1RUJSYkQwMHhJbG9a?=
 =?utf-8?B?Qng1NlRaQlJWT0h3dmIzMm1aVmtTd2dOTFRUbEJ1N2F5Q0NScXZROVltUllk?=
 =?utf-8?B?WGpvWUt5MThZbno4UFM1THA0WE41WGJvMGtiTmVEaTNnQXJJNzBKK3c0Vy94?=
 =?utf-8?B?U2cxQVI3NU9sWHI4aXNHT0NqNjU4UTJkejZMOEJHU0tKS3hqc3hpWVFMOWM3?=
 =?utf-8?B?Z2VIN3F2bnRVcUtYRW1IV0ZMV2h1b1Y4V2RNYXh4NlFaaENoaVREQUdhTVZS?=
 =?utf-8?B?eHBkbzJMYWJOek9MOFRyMHRNK04wNUVZSEVSQXdUVFcxR1lOOGVqbkhyYnJa?=
 =?utf-8?B?eExodUZoazlVTyt5ZW1obW1lS2w4bUhJY21GZWJKb25EbEFEbEtZQUVXYito?=
 =?utf-8?B?MWhac3dNcUJ4bU9uQ24zc3ptQU9ISGx6ZGtTZXpVdGQ2QnlaT0xucUJPYTYr?=
 =?utf-8?B?NkkwdEwvRCtXUVJhZXRvUjI2TVc3SVNCbE5RT3kvcWM1M0tNNVZTSUt5ODlj?=
 =?utf-8?B?ZTV5OUY2eWxLNTBuUHBMWjNkYzdYbXV5a09UcDBpK25wbnprWjV1UUtYTXQy?=
 =?utf-8?B?U0FyVXJpZXB3M2QzcEt0bkp5Wk9RcmxQMk5zblJwRE9FK3daM3Vxc0dzc3h1?=
 =?utf-8?B?UGhiZm15VCtwUS9ZMnQ1YXo5S1VhMXpyZjZ4TkQ0Y05YN00xY0FCVmR2RFJx?=
 =?utf-8?B?eXpSTHF2cEhQTURISkpPVlFXenIwOVJ4OTlwcDBMYzllOWoxVVA2VjlBMHZ3?=
 =?utf-8?B?N3M4VnhENGYzcFF4VlU5QUplU3c0MDNBY0J1czBRRTFUaEkwWEI5VjNHSGJu?=
 =?utf-8?B?clVUTnVYR2dybU1LRDJDNGtGaU90cVVYMlJrTTVlVWNKaFIxSFZxTFNSSDc4?=
 =?utf-8?B?LzVyTkh6VzBrYThNWTdXU0M0UTlGcWM2MkVhVHRRZlVlNCt5TFhpQ1c4WVVC?=
 =?utf-8?B?ekVFb0ZaT1JScTlqbEdUNldIajh2NmRQRlVKdXhEby9CRWcyWm4wU0wrTzkx?=
 =?utf-8?B?MkozTGtvUXo3b2ZtQlFFUHJENjJPVzNLLzdqUjVXY1FmRndEbXVxbWdCdzN0?=
 =?utf-8?B?WHIrWjl3S25kdWI2dnNXNzJkS2xGS0xMRU8wcEpuRExlK2I4YmxDcjY4NGJZ?=
 =?utf-8?B?QnRYRkYxUmI1dXFxbnl5dUdaRU9EZG9waW9ibDVIS0szYXVVTmk2alpPc3hF?=
 =?utf-8?B?djhKbzhNRDVhQUpkV3Q3RDVOamtJb1l0TWdNTTNhbWJaempJL2VNUUcrQUZV?=
 =?utf-8?B?VWxFdnVhMWdvT21Qa2w3WGl3bWtibVRvWHd5V2tseHY3WTRvWnhFaXRuR2Jq?=
 =?utf-8?B?YWU3K0lHQnc3RTgvUjV3UExSUzlxMVdUbU43WnRuNFdobU9QSmNDTHMydnI1?=
 =?utf-8?B?SGlmYW4zeFhnVDYzS1JZc2VWY1l0UmF3akJnWStPRzAvbGtsRklNZFk3clZW?=
 =?utf-8?B?U2hhdURTcjh6MnNOUHJ6My9FYUhralVNZm5INmk3K2EzZGUrWmQvSXdxV1Jx?=
 =?utf-8?B?MXlNU0k3ajBNdWp5b1AwZG9vVnRTTWJMZm9oUzZBemY1c1VnWW1sbTU4ZllJ?=
 =?utf-8?B?aXl6dUVpc1NZSFhRWlYrdm84L0lCd3ZTdjhxdFRjK1R5T3pkM3ZlUkZzZHRv?=
 =?utf-8?B?QVlmNjFpVW1pS2o3MVlQRUd4R2hKT1Bvcmg4YW5pRkc3RlFKWWE4L2VaOGg4?=
 =?utf-8?B?T2lENGNuUGZrT0lZYzZlYk1ISmk3RnVkQXVpb0syRk5Xckl2TnYrM1FNYU4r?=
 =?utf-8?B?b3NCcXMvMy9yaHFMSlJYOXQzZ1VJZWtRTlRxc01RMjQxUGx6czdudz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35fd3c60-68a1-4616-6d99-08df5537d089
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:30:32.7796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 50ueSxddo1yxR+084fW4Tky98M3FIUxt5i1mj9KmKwwJZdXXLjs5VuP60cKAaD9lLYSzojn8Ntzt4eDrE4c5Ow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4178



On 12/8/26 01:29, Mika Westerberg wrote:
> Hi Mario,
> 
> On Mon, Dec 07, 2026 at 09:01:52AM -0600, Mario Limonciello wrote:
>> The software connection manager derives the UUID of a USB4 host router
>> from its UID. The USB4 spec however requires the Domain UUID used in
>> inter-domain communication to be generated according to ISO/IEC 9834-8,
>> and the host router UID is not guaranteed to be unique.
>>
>> If the IDs are not unique then when two of these hosts are connected
>> together each side sees its own UUID in the inter-domain UUID response,
>> treats the link as a loop and never bonds the lanes, which caps the
>> host-to-host link at a single lane.
>>
>> Generate a random UUID for USB4 host routers not managed by ICM instead.
>> ICM-managed routers and device routers keep their existing UUID so it
>> stays stable and matches what ICM reports.
>>
>> As a side effect the host router unique_id in sysfs and the MAC address
>> generated by thunderbolt-net now change every time the domain is probed.
>> Update the ABI documentation accordingly.
>>
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>> Changes in v3:
>> - Skip the random UUID for ICM-managed USB4 host routers (Sashiko)
>> - Shorten comment, commit message and ABI text
>> - Link to v2: https://patch.msgid.link/20261204-thunderbolt-v2-1-fc467b34c03c@amd.com
>>
>> Changes in v2:
>> - Only randomize the UUID of USB4 host routers. ICM-managed and other
>>    non-USB4 host routers keep their existing UUID (Sashiko)
>> - Document in the sysfs ABI that the USB4 host router unique_id is
>>    random and changes every time the domain is probed (Sashiko)
>> - Note in the commit message that the thunderbolt-net MAC address of
>>    USB4 hosts now changes on every probe
>> - Link to v1: https://patch.msgid.link/20261203-thunderbolt-v1-1-347b359ad963@amd.com
>> ---
>>   Documentation/ABI/testing/sysfs-bus-thunderbolt |  3 +++
>>   drivers/thunderbolt/switch.c                    | 13 +++++++++----
>>   2 files changed, 12 insertions(+), 4 deletions(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-thunderbolt b/Documentation/ABI/testing/sysfs-bus-thunderbolt
>> index 4c954cb6b5e41..fdbe903ac9c4b 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-thunderbolt
>> +++ b/Documentation/ABI/testing/sysfs-bus-thunderbolt
>> @@ -192,6 +192,9 @@ Description:	This attribute contains unique_id string of this device.
>>   		newer hardware) or based on UID from the device DROM.
>>   		Can be used to uniquely identify particular device.
>>   
>> +		For USB4 host routers not managed by ICM this is a random
>> +		Domain UUID that changes every time the domain is probed.
>> +
>>   What:		/sys/bus/thunderbolt/devices/.../nvm_version
>>   Date:		Sep 2017
>>   KernelVersion:	4.13
>> diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
>> index 8899fea713ac2..ccc263016164c 100644
>> --- a/drivers/thunderbolt/switch.c
>> +++ b/drivers/thunderbolt/switch.c
>> @@ -2873,10 +2873,15 @@ static int tb_switch_set_uuid(struct tb_switch *sw)
>>   		return 0;
>>   
>>   	if (tb_switch_is_usb4(sw)) {
>> -		ret = usb4_switch_read_uid(sw, &sw->uid);
>> -		if (ret)
>> -			return ret;
>> -		uid = true;
>> +		if (!tb_route(sw) && !tb_switch_is_icm(sw)) {
>> +			/* The USB4 spec requires a random Domain UUID */
> 
> No need to resend for this, I can change it while applying but the spec
> does not really require it to be random. It only says it need to be unique
> unless I'm missing something?

Spec indicates it should be generated using ISO/IEC 9834-8:2014 spec.
So using generate_random_uuid() is a proxy for that.

> 
>> +			generate_random_uuid((u8 *)uuid);
>> +		} else {
>> +			ret = usb4_switch_read_uid(sw, &sw->uid);
>> +			if (ret)
>> +				return ret;
>> +			uid = true;
>> +		}
>>   	} else {
>>   		/*
>>   		 * The newer controllers include fused UUID as part of
>>
>> ---
>> base-commit: b8a56745a38d34f9db9723f7d0ef8ab10c0eabc5
>> change-id: 20261203-thunderbolt-fb97fb283a60
>>
>> Best regards,
>> --
>> Mario Limonciello <mario.limonciello@amd.com>

