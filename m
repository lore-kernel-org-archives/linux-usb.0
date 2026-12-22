Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797931605;
	b=n9wcq0K3NTRbEK5siXVrVj6HJd9HRNMrsWRUsa5LwZDZQJRiTyVZ1t2A/tCwN1BwGmx5
	 Vvj1DiLMdUaswhvSshpewQpgWnl946OXpfXi262XdR4DfxJ4EsGRJ5kGFLd0Drqr/aYBq
	 a+2+HXrzA3qJFzOwzEyx61ae8i29yL61iwnLAyR88PYyB1Huze28K7/BxDfhrSepVUmyh
	 /pyxUHsbTkQc59lX/6+hwswf9PEuuEyNk1yoGR/Sf+EDR91JPDrRk+L/iPB7rviQGOQ7F
	 CU5byT12A26QMKZSZg4b46V9IZnhMDSWsE1rwtx0xAvkWtnQjPBRzgKYnLU6gGLvkjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931605;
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
	bh=g72/ZPmPvlTgVPsBAcF/ow/09usuXr+X990qAvDtNRA=;
	b=gTKeR+XoKUZXoQ4RsFJEf99YPsVO5BtcCszA33LTO/4v/+jPPocfjltq3fcfO/sbysA6
	 o8cgSj9eGf2pwxtaQVkqfUwDIkrZlSCXfz+3ZTSjlJ/xS/nRnX77BLKnibz6GeNchXofq
	 zkTs+2IXEaAFdnA3YNxmqHL3Tx3X7/g0UDNOyCjdVLIit1+a/YEFJQe/TBMSEEKLyjYfT
	 gyTLzccJ3MeSxDh61FhkvLRPUwG+HnK001srbRmC8qe2cnhcYJW8RtPGa4DOhkYx0+mFV
	 0PcacjzAi1MFy90BpQ7cxbLKofqjNBQTyO2K4RiL7zoBHlh2cCGNqQZ73URW4zBJt2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UY+rcUmY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010057.outbound.protection.outlook.com [52.101.56.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD126606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD126606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UY+rcUmY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ALomMWgd6ItDS7HWrAEQRwF/Ihm0U/TbKTGESmoV0xfqSffrZ3SRFEUnCXHN3fJyNayhe5TokBYxi/AHuii7TnRhGmWA6DG3MWuQZunHKzLN0SfQeVx7oVG8Rbnvf8NJveI88CCKs2wISeB6RecCgPjB7gdEkRa3CfhPsD6jDKpoO/C3QUglFot+Hs2x5X0k2HC3GwA/ys2W3eezNf6IQpNJ/TcKNWeNWv7XYy46LZOrqmNXrkTs0uprIBpif42dWrbfJIo3niGidy5nR3tD4JRzjheIucfLvWdlvZo4C5p6BnA+R83918GvVQFzeCFqeOZZzbzu6Q0iKOvycP8oNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g72/ZPmPvlTgVPsBAcF/ow/09usuXr+X990qAvDtNRA=;
 b=KkH0F5lFD1pk6r6U52IeOkJINUiE7YB85CB2DHipXSc3bWKkaauh5VFDcbXvka1aLN/tZ3Z1zCZXZDm3qxYtuCe9hfkXoAugSBtGSrf09LfjY4JcpnoGFIABxMsetgyB0vaH58ViM3/zQ6Bi/qMiXGPVHL8iLqNs03KniveFnFPJ7LVec7M8XUOkGeVdJdo7OD9Fx6asT02M2rtkkmIaLmA7zNPxrUFR2rGMBla4mmKuLEeGulgw6vH7QQJ5XCuZWkKZdRP5BrNLs4uevW/ExX9Mbe7hhzy1FNxJFqb9Q/dWj4+p1D24FTBx46MJstMv2FCStKjlI4qSqVHDCPSrdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g72/ZPmPvlTgVPsBAcF/ow/09usuXr+X990qAvDtNRA=;
 b=UY+rcUmYiDC1S9LvChmZ8eb9LwCHRtGfmwCftxx7MUjrSKMT3T3JE3NzQQiSv7D/WZGiz8kD0elYGitCLFG/ftXsnj/qlEeQqrkxz2KaltpYrwRJ5VPkfnxb7Hi26xqM7cr6ZMlJKU/1vgv5nazg/PbPhJ4eHXwA7MmoZwt0jxI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SN7PR12MB7129.namprd12.prod.outlook.com (2603:10b6:806:2a1::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:26:40 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:26:40 +0000
Message-ID: <0e7f55ac-984f-4d89-8b89-8f7b6ffad375@amd.com>
Date: Tue, 22 Dec 2026 03:26:38 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/6] thunderbolt: Resume PCIe root ports before PCIe
 tunnel setup on AMD hosts
Content-Language: en-US
To: Mika Westerberg <westeri@kernel.org>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, YehezkelShB@gmail.com, Sanath.S@amd.com,
 linux-usb@vger.kernel.org
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>
 <20261221090115.GD8451@qnap.lan>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261221090115.GD8451@qnap.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA1P222CA0167.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:3c3::15) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SN7PR12MB7129:EE_
X-MS-Office365-Filtering-Correlation-Id: 5872462e-1f1d-4178-fc52-08df600daf43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vC/lWGaUz1t3CTM4hJVg2ce+jE4dHl2+2vSlGiuRywMuLdKjIZmWEiFpQMyM2S4NQfmf1YQ77h2ECu/qmhh0ryp+RwosDa8/ck1rQ4zGJdwsVooyfsw/YULAEyJIUMAZQuTctLnEbxYcWcQ0SO8/DspSkdcLD2dG5l8g4477NmvLioVF7h8EQQwidff8fLXG6NBrHkKjtBoBY33tgmATNucnRqO/qNFfQhyXiWa+oHfGOo4V6qcFwdVyiLK9WnACWNNG2BzrkZOa2E53jrS+20ZYAP6iDAP1dzM/JNqBvILV97i58+xb8V/V9v/m7oH1ADA1aRTHjbeTptoGICFoq2nG7pR2ZBqAGYy2rTWYx9zGdQhmBHGUdsQiolcs+1uCSAUsgamBQ1V8ARYFzSM0di9wHqXdXYGSFsGTVhUB0CFaqWfyWiXyGSF3Vp6bySYQBLRqBQCp7Nl2Vj9oRzQv+u15DrvKvO86pX2JsvvaFCC3jTwnDHVPh//iAwi4+g1gmNlX9Q1CovmvGrW4OxNHDfCSHvK2tDDur4juMdAV9YZMWnoZ+vTfR7nd7UyzszYFZ+bnKna89DqajCcawDqfYbeeN1cybGdjgrrvyUBqzX9UE4Y+LEcSgCwrzlCwkLhP0rGIkSLcdR/+79UVTd7HzOQCLIqEm6Y2HT6RMXO3BMA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TFRTc3dDK1FKR0Yzc2x2ZThON0RQQWgvTTIvMitkRlY2RUtCYUdSOE1rMkIy?=
 =?utf-8?B?SFBGRVNDSlhjN3oyT0l1ZHNmbW5wRldzcmtDZkNSQVVjbXNiMFl3U1MzeUJo?=
 =?utf-8?B?UGNqYVVqanhENmNBTDRRN1hkSjhCOThyNGZWR0ZWSWpoSlRQMXBaVWNzY0V5?=
 =?utf-8?B?eW9DM2hqZitWN0J1bnNPZHlKYUd0TVNxWG5Ua3NyY2prd0NjaFJNUURZNkxh?=
 =?utf-8?B?Y2ptKzhIS3lxb2RCMXM0eElrVzg4K3IxckY0UnpuemwzR3dwWDB5RlZqaHd6?=
 =?utf-8?B?b2FYZmhLdWxRaDZuS1M2aDRHVTE4UU5vbmRpdXYvTStIRGRaOTQzNWNabHBr?=
 =?utf-8?B?OW9TbGNHU3hYU1RlSlBhQkFsV1puZ3d6WmVZWFRPQVpld0NEcmozVjdYOTc0?=
 =?utf-8?B?ekJYU2N4a3FyUkJjM1lBYlBoRVNqM0o5VUZZcWZ5MFQwVmxFOGdvdFZNWEJQ?=
 =?utf-8?B?MzJWQzdYblVSdW9QcVRkeVMxNFRabFlRQnFrak9TMUN3MzJBYlJva1VubjNs?=
 =?utf-8?B?S0F4UXUvYnRqUW5QV2srSnUwY3paYmRnaFhHeXYvWDFpQUhCTE9lL3Uvc1V1?=
 =?utf-8?B?VWM1SHdqeExWVnNySkYwKzRna3dUdUcxak1haUdvSkJKYUcwc2JnYlllaXRh?=
 =?utf-8?B?SGRqMHpMall5Q2xUbFJhSDdIYytDYU5aUTVOWlA2VkdKbzRJd2dLenVxNG41?=
 =?utf-8?B?akgzdmhwZVlkR09jQ2JxNkZFNHlpRnI4QXVwWVNONGV5OXFuN29YREF3cGh4?=
 =?utf-8?B?QVY3WEIxSmVWYldMWlhFbE44dlpPREpWZm00ODRIODNEd09aMGEzWFlsRDgw?=
 =?utf-8?B?ZWZBWkdLQkVFNFUyVEt0aVVCbm1seTdsNEF2bjdFbEo5a3Z3eS9JVXZiTjlt?=
 =?utf-8?B?cWVHcFNnL3Z5Q2ZPK2ZCY2g2QW55U3hDNGY5NWZibWU1SHlVNm9icXBueEhE?=
 =?utf-8?B?SEY5QWpBRWZvVEMrWThsRThJS3RKQVdmT0Fqc2g2QXQxOXpBRlRRYlBzdHJl?=
 =?utf-8?B?WDhtMjlDY3FNUHduTks5bVlrQldsSEcxZ2toRWEwaGdJYS9pRms2anZyelNW?=
 =?utf-8?B?Vi9lQlVKaExYL3M2M0N6cVpnQUtrSVREL2NOS2wzZTRsdGtxM212L0t0bGdr?=
 =?utf-8?B?QlR3Wnhvc2FIT2RJTVhRRkVFVWRjcklDOE8rQmpBWTdnMmovcWR3MWJIYkVh?=
 =?utf-8?B?eHNnZ1lpdEJ6MmpCYmRUNWYyV2Z2Tktwa3luZ0hacytKZ3RWcWJmc016eU1k?=
 =?utf-8?B?bThLSG9RUWUwdEJBRDc4WXdka3BkdGN3RitzbDM4MDFISkFqVDZIOXU5UC9R?=
 =?utf-8?B?OFExaENuTzR0dDIvZXNsdktOSnBBTW4weEl5OWlUV0JJcTZjbXVGcFJyNnQ2?=
 =?utf-8?B?L25PbzRidEsrRzZXM292WXc4aEFmUUduNlo2SXpsejgzUXQwQ2hYRkhlK1Rn?=
 =?utf-8?B?TzhEY28rd1N5aDBtZDd4dGZORHBkcFBUM1VCSERHM1hUVWw4aTBxNjFab1Fj?=
 =?utf-8?B?T0diMjRmZkkzTlNubUNUSndYSHhIbENmRTlPWDhDcUlwYzlnVndweFFDOGxH?=
 =?utf-8?B?OWJWbmNBNWV2RTFpWnJwS05tTmtHQXRwVzRhZ2RxVFlzZmhWWVpoUFFwUGNl?=
 =?utf-8?B?emtIYkkxVytpSGV2TENHcUxtWXNVWnhaMGVXUzFaaWxwQU5HTkpFSXNJMzNN?=
 =?utf-8?B?dDBGdFkrNEt5bFBoL3ZKaHI5cDlnbU5pRlFpZkJCbnlwbDJiZkJpcFpMYW1E?=
 =?utf-8?B?NlBISlEvcG1RdjBKSGZGWDZqUFo4UmREcHFkTlpYbjR6ZyswMjFaVE9WR3Zz?=
 =?utf-8?B?MlBIYnZoeDVqNklhZHZIeWRQd09xZ0ZkTk5GQzZjNEJoWHpWU21RcTJHWDJT?=
 =?utf-8?B?ZEJ6Q2ZESTFUMGc1V01VU2lINXRvNVN0RnpoK29qdGJnZTYybi85Y3ZvaVVa?=
 =?utf-8?B?VDl1dXdvVlJyVFRTVHVPT2daSUZVQS9vN0lEQm1RaG5UWTVFeWN4VGFGeWkr?=
 =?utf-8?B?SGRacldjTU9ZTzNuOEkvVGpxRElPMDRIb2pleEZJdWxUZXdCR2JBeWt2alBH?=
 =?utf-8?B?OXl6VTJxQTJidjZlbHNkVFI1TzlwMjV2UTZLalp4RnlHMmhmemhxZ3RaT3VM?=
 =?utf-8?B?TWVyZjZDZWdUZ1BFNmVQSVlQRHhQVFl5QjJCVjRlazg0SHdNWjNWcTYwVUdX?=
 =?utf-8?B?QTlWUlY1d25aUVROV2tjbjVlWnR4R3Z5eWxaTXkyc2RVb3RLUTJscWRlOHEy?=
 =?utf-8?B?dlhobnpreE1rNnhhQ21jRGY0OGNyQ3RtUElyMW4reFcxMExpcnBoWG1tTlVu?=
 =?utf-8?Q?li9UD3ipP79PicTMKv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5872462e-1f1d-4178-fc52-08df600daf43
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:26:40.2835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OWe6RkNsWfuftqhROA6uCkaWqINe3zxsrZyPc68EEfzbBkBHJZeKsCTh80bd8s6LpGo+efbBFtvOovbUnj9SGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7129



On 12/21/26 03:01, Mika Westerberg wrote:
> Hi,
> 
> On Mon, Dec 21, 2026 at 02:16:29PM +0530, Basavaraj Natikar wrote:
>> When a device router is connected the PCIe root port the PCIe tunnel
>> extends may be runtime suspended. The plug event only resumes the host
>> interface so the root port is still in D3hot when the PCIe tunnel is
>> established. It is then expected to signal the hotplug event with PME to
>> get resumed.
> 
> Yes this is really expected to work.
> 
> It's the ACPI GPE that should wake up the PCIe side. If that does not
> work then I think the way to get this working reliably is to just
> prevent the PCIe side to enter D3cold in the first place for the
> affected systems (and they should not announce supporting this through
> the ACPI _DSD then either).

As I understand it's mostly a timing problem because of events coming 
from different sources that aren't synchronized.  The RP PME interrupt 
comes before the tunnel is up and this means the link ends up in DPC.

That's why the suggestion is here to keep them synchronized.
