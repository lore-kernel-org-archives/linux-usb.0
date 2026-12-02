Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216736;
	b=rTBTMq6L2PnJ6KqIqf7cP6l322CLIgfrlZqMc+BYBVv6mHn5QV8zavb19a0WeWkFiXQ+
	 QWehBQ2CkskZFNr/vdNCvKpUSL1vk5hzpr1ToA3ryVkm/neGCGnoMHuIX0QIl9yX+9i9R
	 +EcsNLGtaSYy+GEJ6X8FAaQ9XHdCSVzpN46rWcPUwFF0Mon6FwF+qSE3wA5BFb1hBpCAv
	 0C5OZ3tvXzhyut2WwTvBVQMpHuOmDMynC3SEjeduj1xo6JDECjCaw+A2o0H5lBN8y13C6
	 0I3WHTlKBNVDorCm+V88akfYgCT8Jzse5H/jg+VbzFg5ozZIsdicPzWiXSo6CVGudlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216736;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=sgN3ZbUhvRQ69ZZDOhhQOsX6uZS52j0/WzuJtnE3Xww=;
	b=GvhYRWOQDfj7fVu9bMyQzLSqR9gwHo5OCo5eax9be4LhXL3t6F2rLbpHN+C4UiLlQ9jj
	 WDcaLVMsXRtEnidiag53QbYCBhpTUtUZ4bKGjxI/8VjCVK1v8tf9A5jCSMpb9BmwRhaCO
	 2T6pQPHyjhsK3p8O+VNsinSbZhD+z+7N/wdB56NSe8OSSCvB7GszCOfDkUjCoai+Pmyr/
	 tTQLejy7NQ+cIVwv5fndYEfLTLQPFRu5qytm2mQWLg5njznTLXGL6pUKqprAvvXWRcj6O
	 tYtxSU+Ly4C25S7EwdtKPmJ/rlC2wf5cbwjlhIlY5yA57oJ4Trflp87oJa35R0amZCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J5OCI48c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.36
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012036.outbound.protection.outlook.com [52.101.43.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C01606A31A;
	Wed,  2 Dec 2026 13:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J5OCI48c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=okWnlKUQfXy9ylaaQRcJJ0spGAWkX6kod+wB40HuR8WFUkcXCrro1DbOwRDMUJp8iQL+e2naAYIoeMkjXZRSYvso6l97IgPL1mROakwo82bp30nZ3Z/W30r24gs1hqeL9gPy/AV0o9onVwPrmn6aGMJdtRCG6ruGM/ZXkW5rcRJ59Icu4RJxwM8UPk1cKkNnDP58YTVa6mTf7vbahNBcffZWot8vcSOcMN6rmuTRjeo/iZgXPrLn8oQBpLgRjpUI0epcoQ/pz9wB53BUKxuKPfiTJmjCDZ8FOV69nR4TV5Vnf7h8wI3UzL+/PPnBi7N1rd7UkqDe7W6M7PKjko4MuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sgN3ZbUhvRQ69ZZDOhhQOsX6uZS52j0/WzuJtnE3Xww=;
 b=cuveb7jiSv025M7MAK1VtQt+pfUCiHFBqdpMtfLdrjmco3IiwVdDG86/W2ejd9BEXxVuxRyOBBrv+ekj7lx3eo2Aw5vP6IWyUwa11gi5YqIvuiWjxosGIaFXw0lHMKXl1ZD+22zrDOjvS2TpxtSkwkJ5chrYwnWpmrERYHkpKWT1NfIWaAqPnsUT9s8rnq+ntlN4QxOIhESnBXlATpC18hHSZoOe77EgKU4ZByaI60s9IcrbkQN338WgPtsrzgSMzWSEjT7gAef/VHikNUTj2ZHqWTNNNUmtGEaKMrdtXzvWYJyoeero5W+84L1SSDSVWZvsUZKbRtPyZ6mnf948gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sgN3ZbUhvRQ69ZZDOhhQOsX6uZS52j0/WzuJtnE3Xww=;
 b=J5OCI48cp8itICzK0XzAbedoXBHbLUDu+FPnD8CTJzFhpaah9cvFlQIcCP6CEF7+M8USotg5q1cT09JWCbQzYC6GN6OkzmyhttrEiUWZNdV6Melu3GuA9JVMr8JwaELkvNfZGk8NcKux/ulZFyjyLMoy8KsA9wNAEAOrpJYkak8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by DS0PR12MB999103.namprd12.prod.outlook.com (2603:10b6:8:2fe::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:05:30 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:05:30 +0000
Message-ID: <b9cf46ca-80ff-4679-afd1-a765e1182b3f@amd.com>
Date: Wed, 2 Dec 2026 14:05:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: usb: microchip,usb5744: Allow
 post-init-providers
To: Rob Herring <robh@kernel.org>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "open list:USB SUBSYSTEM" <linux-usb@vger.kernel.org>
References: <cover.1795102838.git.michal.simek@amd.com>
 <3ba97695bbcf616492f2dc4aea4f72373c984ae0.1795102838.git.michal.simek@amd.com>
 <20261201201312.GA3056394-robh@kernel.org>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261201201312.GA3056394-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0058.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:337::15) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|DS0PR12MB999103:EE_
X-MS-Office365-Filtering-Correlation-Id: 38de9157-d76e-4dd4-e090-08df5074f147
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|6133799003|261009223027099003|3023799007|261021121427099003|261026121527099003|261021123027099003|56012099006|4143699003|11063799006|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	jm9sbY5sLxVFg8TLZOM7a13snscjR2Mv+gFOvoeW/2KsZWaXLfHnWm2nlrON+AkQnWqy6YCehxHG8PXNKLC6B2IP7xop6EsaTUAMSiUxYAgWsnHye9UkSW1AjybH3RqgReAbf42B0U8IRFErtAdFjPo0pZ9UgPtP5XnztUvYTLtedeHaPWxtz3f57PoeyxZIVmtuGTpNo2KlxDWcbd68Ky/KOHQam8sgoSPz+djVww9ogd/RDAuBo94avTc+Vd8ZDTH3kahiaQFOHFbvlBJooBE7/0aT6JSMPpjhvaOZ+hlhk2QrC8NKJlmUgbqnh1hXnQd0RzsSElwp8/YJH/PbufadtkLLVn1aEokVg4US04dAwOFM56401rozaCr6oJ79UB3DXjyXWvrNON1ho12CJAKruAaoesF5+0Z8Dtzw1fr0JRt6yIMhdGvCUX3QChBX3LZXGtbAKbonyKQ9OfM8frfWD1wSZ9cpdhbOb7lKkMlIpoTMaYxO13BcogFk8ibTDXG7R4A0qRtACjOD6jp/W120J9PtEK/EgZASbMLIPIo3NuEHytpLyOj0V0E+BiDrIX7NwbeFY6EzGapwvUBunNsrU257i7cpakvomSTdNbzDFUOvwxY6KZiUY0btSmbm0KX6KWXgSkR0i0Yt3hDMQO74b8q9FYBmtwu5McqXTdc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(6133799003)(261009223027099003)(3023799007)(261021121427099003)(261026121527099003)(261021123027099003)(56012099006)(4143699003)(11063799006)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGNNVXRJT3hnbG82ejEzeUVFWC9QOHVvUlRzREQxbk45SXYwckhwQW04SlUr?=
 =?utf-8?B?THh3M1N6RUZJR2YyQ3Vvd2U1ZHI4dS9sRWw3Z2UySElNbFpSZVZpNTkrQ2Zw?=
 =?utf-8?B?SjJEaWI3RVVvenNhMVJCbi9EdXI0RUQ2eExCNiswcFBMQUZtcjMxb2VwOElY?=
 =?utf-8?B?a3hTWHNML0pJU28yQ1pPVGo3SmRVcVh2UURrUHJOdStQN3VybzY2dW5RMXJt?=
 =?utf-8?B?Zm5aRlNBMk12NUpic1VDNjIrTjNnMWk1YitIU3pWOTM1cHliSFlHRExvTFNM?=
 =?utf-8?B?UEh1dFZBanNTNXpkaGFmZzNLRGpuN0JpTFR6d1h0emVBYUVYa2lEenJGTUV1?=
 =?utf-8?B?cDJwNjlYWnI4UGJQOE5uVVNiOWJiOU4ybVhUUlhSMng5SHpQM0VoZ0d3eFFV?=
 =?utf-8?B?c1g2dkg0c2wzajJ5VDhlWnFJK01KM0pJMlBxMFlQUmpZYTdkWGJMUUtHRHhn?=
 =?utf-8?B?NXRNU0tQd0hMU1FjNlN1U3N5VWVqT1Z1ODBmNjBjUE05dldOT0pzK3ZyVkN2?=
 =?utf-8?B?R2cvc3M1Tk43aXExQnBqVjZSVkpnK2ZHRERmYVFDOERZb2FJckluSnptaFlZ?=
 =?utf-8?B?MTNPS2pLaDBwcVIrZVpuNHhWc1ZENXh0ZitJOE5HSjl5ZXZ0ZFFRU1p4NEl3?=
 =?utf-8?B?M1NhTkZlaWk0ZWI3N3NVbHNIMVdMcTJaQlRyMWU0VFVEUTcwWkVjK1l2b080?=
 =?utf-8?B?dlhjTm5DZ2RMTmZ2OFhyUW10Y2R1S1MrNkpqazNDY0d2YkxWUUUwSjdNRjRl?=
 =?utf-8?B?blVlVXpWaXhSV28xWlhXb0trWWlPaHM3cWxxaGExU0lwTWRpVTIyVjBPdU9I?=
 =?utf-8?B?L0RWeVM3YzRrVm1PWTZYQTZrQWhlSWhyUy9CUDEybTBEcnp3eUxtNnhtcDUz?=
 =?utf-8?B?VWhJSkhaeHpwRFcxNHFnSnpGVjljMUtJdUdOaDZCcis3cVA1NkR0Smo3RVVH?=
 =?utf-8?B?Q0xTd1d5UzgzNUM0RUREYWo4ZmVpbnBNNEtDUnl6eGdoRzFyQk9ObTVQQ3ZD?=
 =?utf-8?B?T2o3OFJvM3BaMWRNdHpqb29naWxKUHN0cjArZEdGOFczZEJZaVBIN1N6clJ5?=
 =?utf-8?B?cU9pcXd1ekl6OW5tNW80MDh0WGcveDY0bG10L1dhYUtORzE1RWhxZUplWmRa?=
 =?utf-8?B?NFBPTlRIU0Jzd0p3cWpEL2szOXFLMEhzUTdGSjJ5eXBIK243ZzFMN1ZRdWJF?=
 =?utf-8?B?RE8vbjZDSlRHUnc3WGUvbUtLdSs3ZzVkRldOQTdadmVXeEZsdFBvRWpWcVcw?=
 =?utf-8?B?elkwb1B2OFg2ejRRQjJLWmNJaWszQkV1Um1aQnFyR3dLVHFyRHJvWWc1RzdF?=
 =?utf-8?B?ZTd2ZjlaaUlVNjM1clY4NXcwOUNsbGxEVE9MMlM5bkNwZlpHSndhS0RKcjI4?=
 =?utf-8?B?UllOcHh1dXd0bkJmVXRYOTZFdzJwNVRwd2c2NmttdHlRVzdsZ0IrUjNvVFRn?=
 =?utf-8?B?cXRhdjM2UUVSRjhsQlVpV09TOFN5N2JPWTV2UVhQYjNZUFFaT0RHeWNBZzRp?=
 =?utf-8?B?ZFNISjIvL2hjSFlWYXMxMjVPUGZzdWZDd0JBZ3pHN2wzYll5UGZQUnFkaGlV?=
 =?utf-8?B?UThWR2xJdkpvdFZ2bkJ5M0R3QVdwSTZrWWRrYXowUlhuRW1XbmNiWjh4dzV6?=
 =?utf-8?B?akFvRUFsRGxESitwTEpxbUxIbUZBK1FGalBNMHl6L3JtQ0Raa2xVM0h2WERQ?=
 =?utf-8?B?TkhuVG9acHloM08zV1VHUVdjM2tkQ3F4cVNmN2k0V203c2RkbTEyb2F0TUhp?=
 =?utf-8?B?T3RXUnRreXF2eXlQWHZMRkdDYUFsUnJTbXdzNytGQlR5MWgzK2FxWTZ3Vkkv?=
 =?utf-8?B?bit2ckJWcGN2RzVyTWZYYXhCUHNVa240Tm9qb082Z1NmUUhkdmlNakQvVWJG?=
 =?utf-8?B?N1V4d1BTUkpIVUMvVlI4aUM3bElwc29pKytwM1VZNGpZUkRjRlZnY0paWW9k?=
 =?utf-8?B?ZFhvQlk1RXA0MEdPWVUxbHkwbXMvRlBUaWgrZDU2dVB5NGpYNVNjK1JnZkpi?=
 =?utf-8?B?MVZmM0JBaTU0QmVldVVJNVhveVNmOVNYTkxSOURRY2czcTlwSjQyTFZMWmp6?=
 =?utf-8?B?djVaM1VMTmthK0pyYjVjL2txbVhEMDVxWTBubCtYbm9ndTBtdXpCTDVSQlBK?=
 =?utf-8?B?dEVWUVg2b1dGVE1jRVVrY2gxdmhsMjVPbDdVbkF6QUNCZ1E3cUloVTlwWFAr?=
 =?utf-8?B?RU1NZjB5WWtvR3JNOWtralQ4alhpYWliVWMvQ3FLNnVnR01IUXNlcHNaSzdm?=
 =?utf-8?B?Y1V4cEh0VGtjOEFPQUhSYTZsTlJKazV5NWNwMzRuTzR0Ukw5czNRT3BZdmt2?=
 =?utf-8?B?NmYwdndOTFUwUTRxRG4rVkVGVkhEMzhXZFNUYjNNVTJqZ2JSRjFrZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38de9157-d76e-4dd4-e090-08df5074f147
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:05:30.6330
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V1/3a/aoCTzBXvjfp0j/xheLTg1cf4YxNptfWZTeuWn+M9gELUgSzilFCNxorCtO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999103



On 12/1/26 21:13, Rob Herring wrote:
> On Thu, Nov 19, 2026 at 04:40:42PM +0100, Michal Simek wrote:
>> The two peer hub nodes share one reset provider. Either peer can
>> mark that provider as not required for its own initialization.
>>
>> Signed-off-by: Michal Simek <michal.simek@amd.com>
>> ---
>>
>>   Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
>> index c68c04da3399..d0f2e5e20197 100644
>> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
>> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
>> @@ -57,6 +57,7 @@ required:
>>     - reg
>>   
>>   allOf:
>> +  - $ref: /schemas/post-init-providers.yaml#
> 
> Don't need this, just add the property.
> 
> post-init-providers:
>    maxItems: ?
> 
> I'm not sure if we really need to define how many. Depends if adding or
> removing entries will cause ABI issues.
Both of these work for me

post-init-providers: true

post-init-providers:
   maxItems: 1

Thanks,
Michal
