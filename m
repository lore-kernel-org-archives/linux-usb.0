Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347369;
	b=H65gKjAQEXJz6cfO1tzjf3aH5hffGNabfDtNOl5ZdtcXDofJ+ztnm+wGnvq3ArKii6kh
	 iXv4VBQyGoC95crT61W8gjJh9QINqj0CxiqIcl+bDYsaBJfzG4AJ6yxTuzS4bnFTtvTfw
	 CPYSZW4EYFnEZNgrkBiXLG3lldgd+sVgz+lZBdQPE8s8uOkmDnBkD9TuWQnYE112qyx24
	 NX9nD5EQpQE0jja3K66PY2G86loOwXONMKCqLIoCiHjry8PtmnKyCQ2fafsAi2zzdlN1T
	 MhXS0Cu899bWkT8DvimpJAjymU07VxN7lXCgMNeRITGXOgjX16Dk38LoM+l8P8iFrFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347369;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=28z9XcGLjeZphg/Lj/krHF3Vimlzn842MAk7BiP7r4c=;
	b=xUPDMP9moRnMpb3wzOggvvdtZVmtAezT0VUvrr5wgfHuybrH8x014vApaE4eqyz+/vyf
	 V3kOdSpoONkw7rdlIVDxyVESs3/mpHUIDspSKbMm/oVh2KQASQ/7XmZiN3cD+VbgbFUBR
	 hmUd2mTE5O8hdCaD/8/+teGZYmVOPvny0iIX2diO7vmed0cLWnHY9DJKjCVuKfvHE3iON
	 xkb9szOOgV08Q5anXM8kYPyxBGz10LNEgFCE6in2JD1/EDIWDV+toNuH7uW3ARX3cduNs
	 gdOyvUcDRWT7CC2jop3b4Hga9gFXOHNQaahs8xqyKnsdzmUWuBHOVx1Ixdu9JHTPt3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5UzceJPp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.40
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010040.outbound.protection.outlook.com [52.101.85.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEBD606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5UzceJPp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rDdcIRySZ0OBY7paog5wKnPP668RX6UxAnpdrOjWRD85xQmSGP0mecQxU1Kon9hxg8r6XGHSTvXwSi6yWAGXMyGrfh74z4JMSj5YbAv0RsuhRG1jWg541iHb01Ez8VRgMyHZcwhS4BWt4/Rck24FyWt7DYKTCOOZoaLgvhkpf4G2ga1PN8WdvTS96TYrUmlc8m/8KynpZvLEqMlftiKVPlQzTq6hoxIFWmi3zqOEiWsgLravSEGmh7YFv3Jp21L1rvLW4VEUd0uJRZFPAHn3IHU8EM2JI7mWdNlFTRRU+P4eRvvyL8cMBx7blH18n9KTVZOPsv1fHaGnDgOciLAlzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=28z9XcGLjeZphg/Lj/krHF3Vimlzn842MAk7BiP7r4c=;
 b=SSr6m/X4R54EKkwrCVsHz1t0aoKFRYrKI0t6SUHv6pmAKRmAcb0O7NvmpNpgvi47LFMhIRqWSG5StIFCzJf0f3DnVUuL4cnz28g79a5lZ5Eq5zRTYw+ughWfzA+SYWu4+zOMnS8bn9nMwDvdb0qEfQkixS0YH7UbmaHo6uqPERMJvdlctnMtiLQ55sqldGpSXKCM0AefGxM0uPL5A3mfFPP4nhyuR8UQWxJRHZN+nEoxIeGjLyJzgZe1WVubSl9rAlN/gKtpdHS9QxSLv+BpZcIYMBK1O+8QlFrVk/k83oHvfxYkS5q99WOsaEhhi42DKfuYIf+TTr9rS/OInerLXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=28z9XcGLjeZphg/Lj/krHF3Vimlzn842MAk7BiP7r4c=;
 b=5UzceJPpHEMdr7OuGtSyC4v4LFig1IPjIEXKEsCGGhWNLD3lVxTySZDfzIw8KcPY/1A5cf4gEqbIcgnlwEBtQs6bzSwCiAoY5jRkfc1RXS6qrr5t3CRFgqWP0ribNItTiD+6CgEVdI7bn1uqGqW71tMDjCW7A1Zq9AND5baF1jU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 CYYPR12MB8923.namprd12.prod.outlook.com (2603:10b6:930:bc::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.18; Tue, 15 Dec 2026 15:09:24 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:09:24 +0000
Message-ID: <0d2f52b7-e95f-4920-acec-5dff8bf3e7cd@amd.com>
Date: Tue, 15 Dec 2026 20:39:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] thunderbolt: Retry DP tunnel creation that was
 skipped while frozen
To: Mika Westerberg <westeri@kernel.org>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 YehezkelShB@gmail.com, Sanath.S@amd.com, mario.limonciello@amd.com,
 linux-usb@vger.kernel.org
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>
 <20261215105916.GD210128@black.igk.intel.com>
 <e13550ef-28e5-447e-b07c-e5d3042482e4@amd.com>
 <20261215134958.GD537374@thinkpad>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261215134958.GD537374@thinkpad>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0213.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b0::13) To DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|CYYPR12MB8923:EE_
X-MS-Office365-Filtering-Correlation-Id: 4262800b-6fed-44e0-6489-08df5abd678d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|261009223027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sq2rpkVQfGSlSrV6jBLUyfMtTknk8gz+2dqB34c+iHybLo2R33IoN/QbHDU+hnIdZGuwZYzpV0GNxNb4UynNgNCpcaSsDlBkdAlgxhE6zKS21iYj+67vcv2lPIdN7vi0E+r1e8OTcFbn1IBXj5oDFCS1xvT2I7jK4fh+y/xLOCiPV9mh3/+H/rNXA59K2u9z3vmKnr5+0Vs+2y3x+rt56o2lqyY5DDzUvSxYKSbeDK/H2jye1FYV5CKnhrr33DG9khhfvh7fMFZdKTRPBgj2WFeyP8Mr3x7YtYq3ykq+cmgqr/b2Y2+Y3rBuTngiQ9ubMTlE72dMhe97fd5kDIQ5ujdXDB5x/fg5yBsj+WUJeyc53QwV6k4lNDw77GWPkgPJmydOvQc2/yQ/2QccLFbwh+3pUgI1EU+d42liwIo3GwE2mYZHlayB+jqcQp2Zo0SACWo2Pco5YqtCI3QvuPmUABNhTYvmqvFrVmtvbvOtusbWO82k2mv+nsyuPDJ8Qmjza+86B7VKrDJpkuY6au4v48L5DErU7Ona7PHIbZ/dkWdUZjndmBtitBLW8shP3pRnryAokV1m9R9JeRqlWFvJoWqzBuu8Je8UAwVErzEcQv8pCvSC0M2axLucARAIo5+yNgS2YQla+toogHDiLDdodbmJV3hu6tZs+XZ368WQap4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUFFdmdEdHpDL2haeWxYazI4NUlRYkJhQUVtU3Y4OVUrY3FJY1JyR1NhTHJB?=
 =?utf-8?B?ZWFYUUFMR3Nyelh0Nll3REJYL2pWK0xEN2diendvN1ZKc0QycWl3U29Kalpw?=
 =?utf-8?B?MmlUSEdlOUx6eFU4VkRSNlcySFFFa1k0WllySDJ0cWxGM3lveXZEQVVSQWV1?=
 =?utf-8?B?VVF3TXlCN3N2NkFRWFpGZGI0d1pvYlRCVThldE80RlA4Q1N3RFNrcUsvOVhY?=
 =?utf-8?B?NVRsUXplRWYra1k4Uzlvcmd1Skg5TmhMcHJ4d29Bby9MU0FOWjJibTdwUW0x?=
 =?utf-8?B?dmk5S3pnc2VndERtZXdLeU1zWHFRZVIvc2ZJR21oZXRMd1lnRm5PdVYydlZF?=
 =?utf-8?B?bFBNNHg5TDhGdjcyeGFMUDlZT3M0K25KbXVRdE91cWxYc1IycEVuL0tvTmk3?=
 =?utf-8?B?d1EzVWRGajhXc0NhZkxKY21DMGpEV3hSRzZteVR3OFNQK21USGthNzNjOXJF?=
 =?utf-8?B?NmV1Y2JuTHJTc3pwN1pwaTVlMWptai9RUFhSNTZMWWJtRzUyKzkzTE1BRTlJ?=
 =?utf-8?B?STVaR3k0ayt6ZVBWbk5CRis0MjJpNFFEb3RubFhka0JYR0tJUHp2OXpYUGcw?=
 =?utf-8?B?N2hzSDJsRkQzRE9NdTlhb2krMGxHZjgyQ01XbzBOMlM0NEFVQWRPZDlVNEln?=
 =?utf-8?B?c2FnNVI1UnhyVGh3bWhLQ2VZN3VabmdoODVNOHBNUFVzS2JHVURwSlVYQ1JB?=
 =?utf-8?B?cm5PdVh5a1hPcjVOUERFYi9naGo3MHlGd1lDME5CaExBeWpBd0RONThMUzhu?=
 =?utf-8?B?T0VsTG8rcEtZMWcxa1pOQXlpVWlybFk4UGFzUkM2SkdVc1p1R3gwK1AwV0R5?=
 =?utf-8?B?ZkxKOEVObm5vUWt4WXcxVUVsTHNwKzd0YkYxSDJnaVd4cVRnamdRUUI0dGVa?=
 =?utf-8?B?eXMyd0lHR2NnK3hXQkVFVjBXQkZBMmpaaVFmb0M1VHlkaTNnQlZHenBRc0VI?=
 =?utf-8?B?aDlKUHdwMWcwMC9hTkIxNlhxRHRSdjZrZ3lSaEhvTHprR0JUWGV5eDYxQjZJ?=
 =?utf-8?B?UkVrbDJJbk8yRkRTQVY2cHRTVHhucElHQ0w0aVZFN0xIM3dhRlNsOGQweDBr?=
 =?utf-8?B?bXNUTmF5ZTdvRThaeFEzdzRJM2pNMTN4akkvdExwNFpIb0ZJNzN5QjhROFIw?=
 =?utf-8?B?UEFnMkZoeXhYc3VJWjlWM2pWM2VDYUliUnRXanhJR1dTVUVneENvM1ovTXZ6?=
 =?utf-8?B?MlUrNmlCUitoVERIWVBrdWI3ZnNzN3U2YVd0bEdhWGRyMnNGV0lvM2Q1ckVX?=
 =?utf-8?B?OG1jZlI1UE9ya3I1SW1SZEhsaHFDNEhiNS9MRDk2bEwyU0xrMTlBU0dvM2cx?=
 =?utf-8?B?ZXJmOXVHZ1BoelgyUUpxZlFoeXFHZ0JUc2RMLytWQ3NIVEUwVk9jU0YxdkNp?=
 =?utf-8?B?bzh2NXR2dXZ5OWFQUzRIYU1Hdm4wSmU2elJiYlBhcVNxQm9CYlJyeUZFbUNE?=
 =?utf-8?B?ZGplbkNySXVsV3FkWEJ2enFra0pxdHJpZXFMU2x1dWs4c3RNazNDbWROS2Mv?=
 =?utf-8?B?Z1RJN2VDNTdxdE5LbldsWkhmc01hSUdiMmp5ejBEQUhyaUFwV243a29qU3pT?=
 =?utf-8?B?emtPZGlzQnpiVGUzWUxsNFV4RTF1TUt6c3hnNnc3TFF3Y3BWeXdaMExUejFw?=
 =?utf-8?B?UGpZMERkUk95TmJXaXYyMTVCTHhPakRKKytnRVM5VXM2U2gyUDFELzNaQ0ZH?=
 =?utf-8?B?VzJvbEVjQVJmTmRBeVdnZDdhSWx1bE5qalQ4TngreEFVTll4Y1VIWEJzSlV0?=
 =?utf-8?B?anIwL1lPajV3V3ZWS1JNSVh6YmEzT21KMmcyaVlTK01xZVZkbjhvOEloL3ZF?=
 =?utf-8?B?WENGU1NNMk0wSEpaQmowci9mSENGSm9hR1I2SjhZN1d2NWlVVHVQOG1oYUQ0?=
 =?utf-8?B?RVRPU1MvRkJrazNQcGhvZW5LSXN4ZXIvVkEyRVljNWN6UCtaWFZ4U2dtVGtt?=
 =?utf-8?B?WmpqWUZmOHByUDdQSnJkSWQ1Z3dTQkUwRTdhMmNMYzNXRTJKWU83Nlg3bkt5?=
 =?utf-8?B?RzhXRFFYZW9OTEY2MktoeGxDR3FZY05uenhick4xaGU1Q3dWbW84RVY3UFJ3?=
 =?utf-8?B?SEt0VEdxbFNObC9KOUpJZXEzc2drdzZLQTU0UlFGN1dJSkZQdzlnR1FyeDNj?=
 =?utf-8?B?Q2Z5YkVGS2lDR2M0ejZvQzZSRUQ2bWVvdU4vM3V4ZHl2SEYwaXdGL2E5VEFT?=
 =?utf-8?B?aWVZenNoc3UrRklKVU15NStzWXQ0ZEFBU2pRTTBKa0pxeWdYWSsvWHhPSUZ3?=
 =?utf-8?B?WkVOSVp1WUp2bjBDQXdRYnRhb1ZsUDJ3WXEyaHpjVzdQQnlwK0d3NS9rWnRk?=
 =?utf-8?Q?uNDU3wu3VVr2n4EOyJ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4262800b-6fed-44e0-6489-08df5abd678d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:09:24.4703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V03OVQDxpEs/rBqpPQm36IisVXFriwFThTy0NoelUtVl2pgqDTHHfvsb+FsS2zf98gvZRArn69K733ETDnKHCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8923



On 12/15/2026 7:19 PM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 06:29:44PM +0530, Basavaraj Natikar wrote:
>>
>>
>> On 12/15/2026 4:29 PM, Mika Westerberg wrote:
>>> Hi,
>>>
>>> On Tue, Dec 15, 2026 at 04:07:27PM +0530, Basavaraj Natikar wrote:
>>>> tb_dp_resource_unavailable() queues tunnel_dp_work to pair the remaining
>>>> DP IN and DP OUT adapters once the tunnel has released its HopIDs. If
>>>> the domain is frozen before the work runs, tb_tunnel_dp_work() finds
>>>> hotplug_active cleared and does nothing, and nobody queues the work
>>>> again when the domain is thawed. The adapters are then left unpaired
>>>> until the next plug event.
>>>
>>> Hm, when we put the DPRX work to hold during freeze it will keep re-queuing
>>> the work as long as the control channel is stopped, no?
>>
>> Yes - for the tunnels whose DPRX work is held, the completion and the
>> tunnel_dp_work it queues happen after thaw, so those are fine.
>>
>> Two narrow cases remain:
>> 1. Thunderbolt 1, where the DPRX work is not held (tb_dp_dprx_poll()
>>    returns early), so tb_dp_tunnel_active() can still run while frozen.
> 
> TB1 should be fine, the tunnel is already established and there is no
> polling going on that needs the control channel.
> 
>> 2. tunnel_dp_work queued just before the freeze, e.g. after an unplug.
>>    tb_freeze_noirq() only clears hotplug_active and does not cancel it,
>>    and tb->wq is not WQ_FREEZABLE, so the work still runs in the frozen
>>    window, sees hotplug_active cleared and does nothing.
> 
> And this one, I'm not really sure it's worth the added lines and the
> variable. Users never hit this. I would just drop it for now.


Sure, I'll drop this patch in v4.

Thanks,
--
Basavaraj
