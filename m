Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339596;
	b=BPm2EFg4jtojHEDA+vjbLqedDI/pfWTn53HajE5U5WgigWnhhINwCFfReQauP4lciavw
	 pNe7ChZ260zND9jrn0A4epoGzEHs2eiVCSUWgbUnsFjXxuebfywWfe8uNd+V6WY7l9Hb3
	 YGtVr3glLqVsvdcaNg+UwHWGGwtFTVMR3qfHgUOJ/o7ObaNWZhfp6qMrAGj0vDjhNu73U
	 FIu2o7VVjOcpfrW/9I9Ru+4icgfLzlUGz6qpXMcPzjhWOBpHHOD5lL9FUzWfljNJZIlUh
	 XIgZ+q4Jxyam8ZjfkJfbNFcwgwfVvvGnVZGheqU7Lx4laaNb7yebaD+69GHaX/nrUEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339596;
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
	bh=fMj/Dem29+rYBgSiowHjU/QfONod0lkXU1J1ZJbRXXo=;
	b=fw5pGctXn9Dzym9fKVKjMZ+4gQpPZAGv/30W/tQNrOEhrgLid6Nf9Vrs7rRXShD8OO+v
	 O8g8OnDk7ZVecWhmnA9g+p/YQGif9hq5etecW4JB+5eZXAHa1dCjaXDEbEoD/RbfuZURg
	 zcU8nABTmpXida2iUKPucEx3KMj5Flj3NwJWYwiDxKR5O+luv625S9Tjxm020d/Mti5rT
	 2yx6xYaVWfqCPZjhPTNhZzBOH+gle4CV6ucbfgRR1XpLMa0HrQ/Q5mmpdRm6UcJ2/fjyT
	 4Dk1BLyBdksaJJs2g5PlMtB8qBfK4LGdFWAe/SkDFA0K2SIEN1CAJSUwKcOLL14Zr2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DYpgl92F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011036.outbound.protection.outlook.com [52.101.52.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6466D606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6466D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DYpgl92F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rqdXBBisXragbkWstBubeafXQpApRS5wsBWljVxwDHsYzE3An9Sc6DoisEo1JA1+GVk8AOLHDkjmvTnxEOR0W3EpTClI1sMgKpFzKT+8ieRfBcLS6OLawJGuyCFx8QiKjBaI+Y9wGXyH9QJyyi11nZn9Nwjw81oamkAEWLZWlBEp4Os+I7XITKSOWwoiGL2PaViy5rlOIWpKJDvdneqcvE5OsaIh9D2AmetqhUbzcaTB8x0Je6oaU/5z6WkhtXVhwm/rRgCfXJQQoTnBW504xNXEKiHkv8UcHgNJ2lx9jhDFJtgh0SA5tFGuAqt3PqVnBKCkE5onDAYpTMQoZQetFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fMj/Dem29+rYBgSiowHjU/QfONod0lkXU1J1ZJbRXXo=;
 b=WFgh98FB4ym4lTxRkGJe94JzxNl5GZogzDSWFtaK7/Bi8bzYo30J0WWlxM/3vBFrxrsSRxXkYw4bPz6u4l59ED1EqF6nlmBUH2T5UnNiAh0+A0qIrsZiEBJKgDmgjb0C7MAoDHnsUDYNWah9vqS3jx6KhsWAoe/lqiatQy77OtM54ZmCTwsluiP+OQed6NHSVTX9PWnWeIeuT+ADAesn5oauJsBsQkiGYzITfujizKfiCNahWyR1jnfYS/tCm3J2dDAlhpPbjrhWcoKoIDCJ14/JevCo76akqIiIBy1CyD3siZR+l1LOelrYK7dBzf0DXrdw9eQzxzb4nl092pfTOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fMj/Dem29+rYBgSiowHjU/QfONod0lkXU1J1ZJbRXXo=;
 b=DYpgl92FevUTZxitmLinhLbJ/r3GJ23avS+PujQ3Fxi5jMxj4cbQY9vVXOrPcvMkKOuoTlENwSQUZoPpl2DnsH8ybHhY21GS8u/f8otrwNGeZTpRb3pfgbTuJp+l9pzFUm8lS35fgsHu/RNhBlguKUVi/YpLWZua/jGccoqVGnA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 BY5PR12MB4083.namprd12.prod.outlook.com (2603:10b6:a03:20d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:59:51 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:59:51 +0000
Message-ID: <e13550ef-28e5-447e-b07c-e5d3042482e4@amd.com>
Date: Tue, 15 Dec 2026 18:29:44 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] thunderbolt: Retry DP tunnel creation that was
 skipped while frozen
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
 Sanath.S@amd.com, mario.limonciello@amd.com, linux-usb@vger.kernel.org
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>
 <20261215105916.GD210128@black.igk.intel.com>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261215105916.GD210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0268.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::6) To DS0PR12MB6559.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|BY5PR12MB4083:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d7979e7-6420-400a-0b1b-08df5aab4e2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|4143699003|56012099006|11063799006|5023799004|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pUZVgWMwsq1YQvfO66L9XVIJUA9G8/6XRJnXzEHtT+2ScdtdwWvEZ8XtwcKp/qZJ2ckd/kNDdSVIh1QHKSoIzxJIywRz4wflYij+VWPHffbAyVym59h8iRBPkZT+RS7mqMx6n3pR0qQ9q1iu6QQmpwSwSamhfdxGxwhhMI3tsASVrxtqwZgiF2VByWuP55vJsMi+JzTEVlTC+9B09Ea/qMDB4yZOOKjQvYXvKOY+XE7vasSr8uZKJF/T9HLbhaHSPQnw/L3LkOEfcdDqg+H4kP/QR5iAcdzYtsFelK7GjmtU5FVWfWW6EgpteEJ9fujO7JATkRm7uDVqNyC1pTf8RrzVyEch62LHL1saKQb7r82cSw/AqfeHZwj1vLKbAe8g69LIDJrsjzJVzImLbHQHLp4EYEJQYQ4OHqG0D+imh+ocIgoN9J8Rkty0VzBeOJbd3349lP8F+mDHvP/EITS7YnVTNCfIECib4qCkNs/PwVyjKOraljjFGvNegIgJR/cwSUARFpC1Z6TTcOAA5koGkQjASYl+YrWovpoh9iE5ZviL47qz8CeoXwnwJSOsCHkJ6WaW2Q7NfDmCRO64MCoNXeM0AfcLmP9kAWKXLGp6z0aaWb72bz1LgEvyu9bdZa9tfjget0nTB6cV3JT8/9Lb/jM+RourER4KxeEKhQasLOE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(5023799004)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UWRqZUduZTY3OE0raFA0QnNHdFdTa3R3dG9QMVE1a1VMODQ5cGc1OVpxa0dC?=
 =?utf-8?B?em5HMEFjK1dzSDIrU20vOE5WY2x2b0VUWk5MM3NpU0JGZEdMZzFiMG1NT1BR?=
 =?utf-8?B?YkdYemthRjF4Wk1GbTJwZlg5UHo5Q1hnckRRVGZzN2llcnZLVDlaUTRiT0hK?=
 =?utf-8?B?b0VqaFdmbWtjRDNtdGZJeVdxQ2xTdDVjVThOMnIrRlVlT0JkSmFsdHJHZnRF?=
 =?utf-8?B?eTdRakNCVzArbDRSd1RQa3o4N1FUSjdkZXJXcXRwcHQxUWlENTk3OSsxSGVI?=
 =?utf-8?B?M0dZK2VRUm9xYlhuSkkzcnZNMyt2N2VmTlZ3dHdRa1ZuNC9nZHlia0JZZC9R?=
 =?utf-8?B?L3Nhck1INURQSUNWQld6MkE0cFFjbEhraGdQczJZanBzeXFDNktPQSt6L1Nl?=
 =?utf-8?B?YURIRCsvaW1iYm9IUFN2TGI4TC9YcHB1Tm1NYWRxN0p1WmI5MFAzZno5clh6?=
 =?utf-8?B?REhzOW1ub05DckVBZEhMUVJRY05iUmxla1RnaVlqaU5wNHJFWEhOTS9tQ1V0?=
 =?utf-8?B?NWRMQWdqVHQ4Yk44TWpqTE5aTmUveno3L2dxdzV4OGZEMUVKSk4ydnRtYnpx?=
 =?utf-8?B?Q1djcmczQVZPZEZ0UXdXakZrcXRmTEVMZ3BmcDN3clVxTTlHbzZOSW1RdW1S?=
 =?utf-8?B?ajV4dEl4NzlJbWNiL0ZJMVFicm0wandzRzQ3M1FQdm5KQkwxQ0FUZnhQdUNq?=
 =?utf-8?B?VEcvKzFlRTBTMERiaTh1MmFQa0NrODE0clNSTEFFOGpjWGtvYTlzVHRNRm5F?=
 =?utf-8?B?Y3VJRE1EM25pbE9QYTNDY2JIRkFYU0ZqMjNFUFA1UnA2Z0lwbVdHZTFvdGZk?=
 =?utf-8?B?eFdONG1QVm0wY2JCdExXNHVDY3dLZEZjczBwejVuWjBwTXVkaXhRZEdiVUh2?=
 =?utf-8?B?R3lxa1ZMYjh1eWhiK2hoMUxENlNwNnVJQ0JlVmNQMk9VWjZHTEZXVVMzLzBL?=
 =?utf-8?B?MmROMXFmNWxROGNkSjVvZW90ZEJtK0x2SlAvU2NBaGcwcElIU1dhSkllVUt4?=
 =?utf-8?B?amt3eWJZQzIyZG1TV3lBbUI1NkZweWpZYXpON1FzNjNHSkpLYURqdGdvcGJU?=
 =?utf-8?B?N1UvT0RISFdjZDZsS3JwVndoV0xNTklXaGNSQTNSTEM5NCtZRlZnSmZhYzB0?=
 =?utf-8?B?dVRXSmRKOEUrMGp1QWFiaWVucWZjTFVDeVZEOEkrbjRlT2psRHFIWGdFclE0?=
 =?utf-8?B?Sk5DSnQ4WHo0azJFL2ZhSDZZSytMVU9NdGlKbnoxSWpuTHVJd0MyaHpiMng2?=
 =?utf-8?B?WkFRdUtTVzdJVjEreEo0eVB3QVhlQmVsOWg5VFlvekgrbldvOGRISkVaOGR1?=
 =?utf-8?B?dVVLSkhBSEFCNXVLcHBjaGVXNnlvd2dKdWVZV1lJTzF0TzN0MHZuSGlLT0Za?=
 =?utf-8?B?SW1uUjJrdGFjbUZZV1l0MkFwOWZlVDlLTTIxeW1ETlU1WlRHT1ZzdFZaY0ZO?=
 =?utf-8?B?K0NBZWc3ZlpLOUtDNzlSbGNuN3ljTkwyV3B6UnlvQjg4VHMwOEw3L24wamVn?=
 =?utf-8?B?dVgrRXhLdUlDUUhHalRMWjNnN0ZVL2Q3Zlh2VmtMNytXa0wvYjcwbjNacHRm?=
 =?utf-8?B?Zm96M1RzdTN1K0F2Y1RnTndIdTQ5Q0FjMXBJY0w0eVpDT1d5d0tEckdNSnJY?=
 =?utf-8?B?UlA2Qy9wMWdmcVF5YlRJNnlQRUV6UERDWVM3bTBpSDlrczZ3SkFQcWo3a0xk?=
 =?utf-8?B?YjZUNUxyOFpzekhpdzJXTkdnOE02VjA0SWJnNlNsSnZ2Mm1zRUhRRVhCdDZ0?=
 =?utf-8?B?RlU0UDlMYjJsd01TelpkTlZjclhsYkh5VExHS1hKM3dyd21XZ2Q2YjdXdVNU?=
 =?utf-8?B?WmhXZWRyWVpsQkh4K1RoTWY5WEpLaWFWSFlHdStaNXg5M20wUFdUL3hkUllO?=
 =?utf-8?B?RkV4Z0szZ2RCdGpNMVJiNmhzaTd6QmUvOFF6WTFkZ1MrNEh4REtsUmhBbHF4?=
 =?utf-8?B?c2NPclBxUS9la2owZm53YkhGWWFHOCthaXM4cEd0R0xDNW4yTjg0YnhXSG1F?=
 =?utf-8?B?aGVVdy9JOXl4ZDVuNDREUXhWQk9hM2lJeURKR3NtRkVJL095VWZrRVF1LzFC?=
 =?utf-8?B?Ui9CMEdYR01xQkNJSzE3bHZmaEhaTE9vNVBGbklwaTVjMEpwU0hKdDBYK0tq?=
 =?utf-8?B?S1ovZ01nS1ExbitaanhZdkJxVEpXK0t1bkJnMnFSVm9pSXJqbXdmcEJWL2pl?=
 =?utf-8?B?dGM5N0pldEkvTDBHM1pWUFRHWVZ4eEVBdjB6cTFwNGZHdVdTK1RYUmNPVmEw?=
 =?utf-8?B?VkVSREpNZ1hVSUhOYklweVhSVEJyd2gvVjd0WVdldlhqclNUUFczc3dtUG5V?=
 =?utf-8?Q?SyUXP4n6fBxjTKt6bb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d7979e7-6420-400a-0b1b-08df5aab4e2b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:59:50.9548
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5wFAxvGeBiAvXCJGQ1nl6zncfyo9rjOaUwkgNnEo7F9wrALYl1wZ5F3awR2hOSEY9nDP340PW/2H/Mfk11AT1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4083



On 12/15/2026 4:29 PM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:07:27PM +0530, Basavaraj Natikar wrote:
>> tb_dp_resource_unavailable() queues tunnel_dp_work to pair the remaining
>> DP IN and DP OUT adapters once the tunnel has released its HopIDs. If
>> the domain is frozen before the work runs, tb_tunnel_dp_work() finds
>> hotplug_active cleared and does nothing, and nobody queues the work
>> again when the domain is thawed. The adapters are then left unpaired
>> until the next plug event.
> 
> Hm, when we put the DPRX work to hold during freeze it will keep re-queuing
> the work as long as the control channel is stopped, no?

Yes - for the tunnels whose DPRX work is held, the completion and the
tunnel_dp_work it queues happen after thaw, so those are fine.

Two narrow cases remain:
1. Thunderbolt 1, where the DPRX work is not held (tb_dp_dprx_poll()
   returns early), so tb_dp_tunnel_active() can still run while frozen.
2. tunnel_dp_work queued just before the freeze, e.g. after an unplug.
   tb_freeze_noirq() only clears hotplug_active and does not cancel it,
   and tb->wq is not WQ_FREEZABLE, so the work still runs in the frozen
   window, sees hotplug_active cleared and does nothing.
In both cases the DP IN adapters stay unpaired until the next plug event.
It only matters if the system keeps running after thaw, e.g. when
hibernation fails after the snapshot - which is what this patch handles by
re-queuing from tb_complete().

Thanks,
--
Basavaraj


