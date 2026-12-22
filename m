Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959178;
	b=E+yIrDOzAANOB13Qgk2ER2gNW1Oq2Np4XaheNr8T9L4gpfJSb1I7UNF4b5o8t8dcwbU+
	 EUjpxQh+Xt5+ciQ3z7XcqISsU63oop0kt+vV3gLrH9BrjFqmRipuY1ROSDhw8XhYy6po+
	 oYEWV1XBcaDSM/REspgzbdahpv+RmUqqP9quOELMcEdx7jsDGdOQrzaQmAdMzg6/HFNS6
	 9+PAtSmIZ4R6c6NP8Dy/uRw18MtPdRaAuDbMAxfUw7Ouhaj+YvtG89DU/h89lxRClynUV
	 f7MI7C6jKW4+VfaK5KKiDYNB0/W/SLD9KcLbrbsVDLqSHRYd0RpCoPl2JorjrI9h9zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959178;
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
	bh=6ubIVb4yg7VHVQpezeFeWn/HjTgCtluhcIsW5zOmcNc=;
	b=iDRiLOov0/Be3GI4psS4xEnr2HPmhzzHmTMdzuBVGR9S/moXWaIJJcBq9BWgXSvRew8V
	 /LprCA1iBheNDhPcufMN9jY2fyEkC3b+6M40h1uenbZ6AS8hHFnoCyilXPdF8bwdYpyUH
	 JmHysByAB/4QrouFg2up+rjOpioayaDEv1vKLdtvMwNkZDNj6E729TCQO9Bm4MctQRmXd
	 pZpDa7MtPlTNEha5XCQ7jBb1XPgl7sfDekv0G0k35xId8RhGQY0FiSGDWeQzom1yXCcHV
	 5Woix7HOb8m9Cbd8pZA4+nYYpBkafkQlIBwadIKlLXti8MHKQqwhfxjSwNxqwAJvatg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Cy+hhviv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.17
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013017.outbound.protection.outlook.com [40.107.201.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA64C606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA64C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Cy+hhviv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VzvLvennxtDq3HLZeXymgHJ8roljFQWYZ1ZXqMLa9aLDF7PL0HSJkBXQTLDHsrjTNIEr63o26mUCVv0U7TKjbbn9Ed9BuhcNvT3pe4mgsX1OkXOJv/PYImY+WsBiFT52UbHETEDyEqgccBnwDQUy9PiNuhqb0IHGx5Eueafbsn3g+SbbkFCMmrP6UraNBpXcvsfcdaz+YnblKO0LeLPXtaX9NRezNdMZjWWzKcBANH0VxZN7I1XhQoEMw20S66b5KO/9nI45m3QJKmB/eHdA/G9pZco2TsP8+ObN2GL+WCu2oArYq8NX4P3NpLcCwTffU0Xfu1pNOdtciYVY0SPSZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ubIVb4yg7VHVQpezeFeWn/HjTgCtluhcIsW5zOmcNc=;
 b=MuDP7b7jDyIFOfaUgS8erC9VN07gkYOe51BJAXcLvDrloPXQUh8NIfjCMOb9M9KAzKYvmgkv+TOH6bdj/wttZ4AincbGsmfkcnv1XqHnEFPr/YB7yl7XEno5Q6ZhxftM4HRXrET8dq00cwc3gfl5GzzmmKFkfuE0YNkUzliA6JmBm7VSw96dJgUHylr/Cg3eNcHuwM++pkzuKA6MbeE0wCmvoQBzwVZYnwccy9ZZbG5EdnsXCTTG/uuQuTm7VLfI/kljx3bNOGfIcfrYvRQc/IoSNzunKslcAF/P+BgJ57e3wA4p57lMOougqkz/Dd+DxrABXGHcSG5HVV4zzRwJRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ubIVb4yg7VHVQpezeFeWn/HjTgCtluhcIsW5zOmcNc=;
 b=Cy+hhvivGuHTKUIe0f49rO0cLSd+m0C7LpZqxVhKS9RCozvKak7Kv4V0HP2hS+iWsl8hngRbFNoTxhKWS7+IJi4YT4AOywbuZVxyLEyBkRshNaO3sYJW43MUac3bmVQeVQu6Ucxu5GfCKjrR7uKsJWN0WIiBTC73hidHQVtObEI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CH4PR12MB449035.namprd12.prod.outlook.com (2603:10b6:610:520::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 17:06:15 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 17:06:15 +0000
Message-ID: <3a1f7790-f664-48f9-b021-84e5d43761e1@amd.com>
Date: Tue, 22 Dec 2026 11:06:12 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/6] thunderbolt: Resume PCIe root ports before PCIe
 tunnel setup on AMD hosts
Content-Language: en-US
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 YehezkelShB@gmail.com, Sanath.S@amd.com, linux-usb@vger.kernel.org
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>
 <20261221090115.GD8451@qnap.lan>
 <0e7f55ac-984f-4d89-8b89-8f7b6ffad375@amd.com>
 <20261222094327.GJ167635@black.igk.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261222094327.GJ167635@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0791.namprd03.prod.outlook.com
 (2603:10b6:408:13f::16) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CH4PR12MB449035:EE_
X-MS-Office365-Filtering-Correlation-Id: 3aa1a1bc-0c19-43fb-3ad1-08df604de314
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|10067099003|6133799003|261021121427099003|261026121527099003|261102123227099003|56012099006|4143699003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	76iHZ3ODWWToN8Cjw1PaKyfiVKjnNkEBeSpsX/t3THQiSdAWef7rD1SKd2oJCCA+JGunywDesYGfNjimRh8EBHsPvD77gXi7QYilL6cINiQiJl8FotglIxLy74IVch7vn1FSMj+O91fAArBK+abyHx22x5jrlSYIWKj884fXZHU7oE8AEasBjsKDa1dsCN9OxpFP3wz1StU2QCAvVSx9r/3w5DX0WJr4/MyO3FkfeqY+R261L3+Z9/C/6pnR0ggBbCqMxWCMf5u0b0Ve1roAm+0aOVmTSBzePCPhGu1Ch+tmWCUPX/FlZ9S0B1ljTjEXb0N2Py3AWbi41PqEwQM5DA+Mx5nFE9/M3WimEdtucyAVGXZSdfpy0OTl8twRuDKQK7sre2BmlQw+QJKjKYi9jdD8mSiWoFDWNUvm/Z2ZhJJQcr0XUfQZ/q1QnhiBONqCRXj03pjCu7GgDWQdSAchUvdHvwhpfECSJO5z7Z/iBS7zg8X0n6ktq2ei+Z1pkZ6Q7QTa84zPn5Pkw+xpRPezhcHewFAiThQfErgtwgUGZtDsZh6IpfIornfSTaY1dw8dL8DOyM7oqzsTr+lNLsRxFvhR5XjWy1lU2oX5JL2BS4Evv5TDRKg35JaB8webJm6PbFIOc1hvRpYLndEXNnfwnTZ6q9A3/FsBqUDfoEaSc0s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(6133799003)(261021121427099003)(261026121527099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ektVaU1XUjhBKzVMZmxnd3cweTNPN1Y3SVBBd24ybmFVUGwvRENtVlhHd2xD?=
 =?utf-8?B?aHh4ZU1xa1RraEdad0pWUFliTTFFMUZ3V3I4Ykw5ak1GQ1l6NjF0bHFpY1o1?=
 =?utf-8?B?NCtkMUVZbFlOS09JVnBnWmJkSGo0aE4vclI3UjJlcEMzLzZMZ1RxbmFkZHRz?=
 =?utf-8?B?b1pZSjduL3lRY3pnTkJXVWlkc3Q2YnJpNVN2VnVOOUJuVENMK0U4dnRvdFpN?=
 =?utf-8?B?L1ZEMHY4S2dza1MrTkxtcnhYYzRUNm5rY083OGhGYkRjZ1d0U2l4VHpnZVNY?=
 =?utf-8?B?TDkwaE42c2JpK2U5YnhFK1VlcHZySEtPeEJGT2FDb0t3bUltcjhBTzUveUt2?=
 =?utf-8?B?MWRyQ2J0SENDUVE2dGF6Q0lzTXVxSXhVYkpuZUJDRGNFK2FwZ09keWlMbmla?=
 =?utf-8?B?MmJXMWZzakRGa2lXK01QSEJrcFVvSUZ2RHNucFlTQUJhY21UWmJ5TzdKVm1H?=
 =?utf-8?B?RGczOE5DdllBbW95ei9JY3JYTWkxVXN0bC96SVlKT0xaQWNkekR3VENOMHV5?=
 =?utf-8?B?bFVidTMyVC9zTklCWjZldjl2aHk1TXV5NEQ2YzVQVkhGNis5U1pidUpmdDcw?=
 =?utf-8?B?S25OQ3pSaWlRcDVlT1BMOUQrMUtHTjdnNGIyRElQVkpDbmRuZHhrUlQ5QzNC?=
 =?utf-8?B?eU1hSnlIeHEzZG9ET08ySjNva2piaE11YlI1elRlVVRnREYwRzFaSElDbUZj?=
 =?utf-8?B?OUdVYVVUZmNJNERSTjljRmh6dEd4b2dHYWZBRlJrK3pNT0hLQWw2UThYSENv?=
 =?utf-8?B?ck5IczBpNlQ4OWU5RGJORmVETjRZdDRGY2J6U21EdXRENHRXL0RwSWxkdVE0?=
 =?utf-8?B?QjA5K2JENTVvL3Y1bEJNTmpSTGM3M1RxTVQ4bXAvbm56Yjd5R2FabHJBWHRF?=
 =?utf-8?B?eE55OE5VOVQ1eW5JN01qc3JyVDhWaEdpU29DKzJvVkZlUXhNdUQwWHczQmJw?=
 =?utf-8?B?YVZUcVhkTUZhbW5rOE9zN25yVEc2b2lqYXpxRi8vNEF4Y3VmRXpMc0lkOTY1?=
 =?utf-8?B?QmhVOW9zcVovNTQzYTJzdkozVE1ST1JpWVdTQUwxaGNxS2pDaC9zdm1UTHkw?=
 =?utf-8?B?ZmRlWkpvWG1LZ3djamZNNWc5K3oycXZTbU5yOEJaMnoxdUxmdXNPU0UwcFA4?=
 =?utf-8?B?K2o3cWd4TkdmdnlnU0U4THNTbk51N2hjYlZNVlBFSUppWnRiRWxGQVIyMHhO?=
 =?utf-8?B?amVDSVdiaVcwVlFHY1prZVRmMHYxc1NHSzFGOFpOT2l6UCtMMERqYUlMamNW?=
 =?utf-8?B?VUFtTVJIb0MwZklxUmI5M2NHZWZNczQ1akhjUENaOUw2eG9Eam05OWN3TFZH?=
 =?utf-8?B?aG5wSGdkR2pPdHJRSFZqQjVEOFR4THRMT3VkcW9Pa29mUmlNY2dQaXVzQkpl?=
 =?utf-8?B?OExuWjBDd3VSSU9xbm4yQzA2MTFlYlE2K3NYK0Z1SnpnL0FZQWdmS3NIeC9i?=
 =?utf-8?B?V2xCYjlzVjRMaHhKMHNJR2hWUFYrNEk2QmExN21rQndpTG53a3FhcDRkdzdI?=
 =?utf-8?B?TkVxTHFaa0pXOGd6bzQ5L1B4Zk9JZy9mWFBaaFZNWndWcnB4QjBnNXZ0eEJr?=
 =?utf-8?B?SFkyYWQ4ZkZaMkg2RjUwVEZVSW9LQWUxdlRBZlNiUlhlZVRDajIraUZJQkVQ?=
 =?utf-8?B?aHk5bW4xK3pEdFVjUjhJanAzZ05xS2dpWUJQc3J4aWZwS2J6K1NRKzQvM2pk?=
 =?utf-8?B?ODhLY2p4Uit5bmFCYTR6R0tUOG9jYlZEQWZrdFRxUW15RXhoakRCY1lNQjhz?=
 =?utf-8?B?TFJWTStWbS9KODRNNmEreFdCdEVOL0pNNUZsNHF2U055aXNadUl0WDNLS3Rv?=
 =?utf-8?B?QStRd1lZZE1EU1NqMkk2a0doa3BNVE1TZTMyUWNHT3lMR3VXSmljb1VIZjRm?=
 =?utf-8?B?RkFrUzNWdklURzI2RXhoVGhORytGL2lRRlJtbHJNamhISUhjaFRPd3QyelY5?=
 =?utf-8?B?UDBsVE5CdFJlWlhvVmM4cjlIeElUNG9iN3hrRm9jSkZCZGc2Vk9mV3ErQ1NX?=
 =?utf-8?B?ZUhObUxhYU1jZzRTeWVlKzdVWDE0UTBRS0ViMDI1UTVjYzVsQVVCKzc0NjhC?=
 =?utf-8?B?bGI4cGM1ZXF1ellrRzBwdWxEQnpqaFVnRkZtNzZQVGltS1d1WStveXoybWNs?=
 =?utf-8?B?R0o4SkFNSkNkNGJERjRpSHN0aUoyNEFLMTdLUGJZNDM4VmZrbWtzL1lvYjNF?=
 =?utf-8?B?SFhqeUpJR0ZURk05enlUVmpyeUgyMW9DK0NoYmIybzhmNitnWFZNS25KcmZN?=
 =?utf-8?B?UDJDSjhNcS83dnJWdFI0SVFVcGhMRW5rSlB0L0VDZ1hJZlVXQWFPZjhvRklx?=
 =?utf-8?B?Z09SWDNEWmwxTVYzNHBhVTdHc1lPb21VWTVRMlhCeE5oMWhDL2hGdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aa1a1bc-0c19-43fb-3ad1-08df604de314
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:06:15.1578
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gp6xB7TstjVHZAXqtLi7msU0ZDd071dmIX90uZ5co5m1brCK57FnBhpBM6lNF9Goj15g9IZVe+GhHvR4jJUMNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB449035



On 12/22/26 03:43, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Dec 22, 2026 at 03:26:38AM -0600, Mario Limonciello wrote:
>> On 12/21/26 03:01, Mika Westerberg wrote:
>>> Hi,
>>>
>>> On Mon, Dec 21, 2026 at 02:16:29PM +0530, Basavaraj Natikar wrote:
>>>> When a device router is connected the PCIe root port the PCIe tunnel
>>>> extends may be runtime suspended. The plug event only resumes the host
>>>> interface so the root port is still in D3hot when the PCIe tunnel is
>>>> established. It is then expected to signal the hotplug event with PME to
>>>> get resumed.
>>>
>>> Yes this is really expected to work.
>>>
>>> It's the ACPI GPE that should wake up the PCIe side. If that does not
>>> work then I think the way to get this working reliably is to just
>>> prevent the PCIe side to enter D3cold in the first place for the
>>> affected systems (and they should not announce supporting this through
>>> the ACPI _DSD then either).
>>
>> As I understand it's mostly a timing problem because of events coming from
>> different sources that aren't synchronized.  The RP PME interrupt comes
>> before the tunnel is up and this means the link ends up in DPC.
> 
> Hmm, how is that possible? Only when PCIe tunnel is enabled the hotplug
> triggers and that is turned to PME if the port was in D3. IIRC this happens
> only on a subset of systems right? On others there is no problem at all? To
> me that suggest something is missing on the BIOS side of things.

 From what I can tell it's a timing problem with the PME *specifically* 
when MSI is enabled.

Based on that I'll post another series that I think will help it (quirks 
around that).
