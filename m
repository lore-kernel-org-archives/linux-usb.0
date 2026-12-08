Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727333;
	b=e0y3oWkfVHrXx50RgEntBKUOj/V8qE8WC/6C3th5R51E4VI6dZCkj2aK4o/pmUY4WAw5
	 8dGTQ+3+cfdvTCfX2zlyy6IOMNv2PviKaQImK7alOW67nmGr2ESXkP1QPScEeKiY3s+qn
	 fkEFqkWOkRRqt63gFVJ8e9u+C0WqaLIfIXIwAT7/4jHh/hBGEyqJJ/bKpEIsXptL+Cb7N
	 qEevSnpUjpW6XCjnHfndxMZegMWbUZ0vQwNHX1s52svX6pZeOH4jn1w8QdjFl9C1eGoKP
	 BVi1lU/gl7dNKR76OuDBZetzcihfOQ4D4HpN3vYEMBS39XfuaOXaUYhsRUx58/SLSrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727333;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=wM9hsfa2kKQC4sJSO0qjzwFxJ2PrnKsEYS1cvx3YA+Y=;
	b=w5zE72Hj5CXLuQKibWRLyYK6/Cot7VJfbNlOglWhINND4Yw0yJ58oASNPpYvVc8hWrSE
	 yPT612Wf+8rLR3kV85XRrPjQhzEST9T5IDH9pJigy2JQJWqPNBuJHq3Bi3W7SacS23/Tn
	 GUJDvO7MKytWJpiRFSemfDxhbvHXM6OVq9xkcoPhjVRpgt+4UkL01accMF4kqSgvbOhws
	 XgX/pQFvOC+WJO560ALRZShw6tGF9q7++/HUQjSXj86X2hIyn0DDdY0bMJx6iK3eRNBnO
	 AcwfxIKOIQSm/A8jqXOdIFjLWaktC9Rn00ZX2wa5A2Lz3BuHZi4OW8INcZx7PdvYF6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uGNMwA7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010019.outbound.protection.outlook.com [52.101.85.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7E6606A31D;
	Tue,  8 Dec 2026 10:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uGNMwA7k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bmHSCK0xR913e+TZhu0O3WREeyWxCFuuInBHA59cQGqRqtpqFlDuNnLY8U4DH/Qk4iUTpJYw2BrY7PFg2MY/BCafUmGLl/55prywmKPORdyOYzPoJBM4XHa0pmap1+XgJLwz0bK5w6F+vsdVASUUpVPlQ75tFFcIfmifE64fmBBDB3KAiqfdbPcScKZiugV1Y+S2JgznONfVlOUs3ysMYFvVYv0UxIThNLVDZParOUmWMroc7rlY+kfTyMoTfTpSdARXByu6gA+fvPb8t1WbCXt2/6+2a04/NsZDrVDHqwsM3S5iakHQD78/TACtfu+Rz0ztyoYK8advDvQPmBYn4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wM9hsfa2kKQC4sJSO0qjzwFxJ2PrnKsEYS1cvx3YA+Y=;
 b=kjP+CfUV3uID1joblhfJjk83ogDeketYbkaGI7WrSCLIdCxG1JDTYG6mVb1jH8OWMKhykdk8Ay07zXjaXm5C6XKa5qu4S6LFrcUBS/KmrSUXp4ecd7vKDHNJtkSDPpyQYLFUGfDKf+bibHSEdEtbRHgpwt1ROXdwHydMcgCFIqK+qVmC269qzMOCl9kyd/ZY1KOttZ1Kdg/aVDJwy5FPXTXPYtoFNfg9G6SUWeOMDz5A0j1TcWBPzLYvz0WqBV8ySFclA/2SKgAV5VzGDZKKAn8aqCXMEOxyUDrIl8XMbTx1PAHsvWX4ieQNEVL3K8T5E/XR/GWv/Ts/Ff1H0jl2pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wM9hsfa2kKQC4sJSO0qjzwFxJ2PrnKsEYS1cvx3YA+Y=;
 b=uGNMwA7kihN8QVzjtufGQ0dA1SQzPiBx/dz9Q4vI5CVy99Zu2zrjD/0NJ90DQ3Nk3oSu7/gFdlADmQ6lmOc3+DNm7Z223WcZztMGpoXIlCON9YflpYO/aA1stUK4mDegV9c9sP3qIFhrcXDTgiIMBKqpGyjgm1bohD/po563B/4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by BN5PR12MB9462.namprd12.prod.outlook.com (2603:10b6:408:2ac::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:55:27 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:55:27 +0000
Message-ID: <a5e2abd5-f63c-4d0a-a563-2a19b323f037@amd.com>
Date: Tue, 8 Dec 2026 11:55:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: microchip,usb5744: add support
 for USB5734 hub
To: Alexander Stein <alexander.stein@ew.tq-group.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Matthias Kaehlcke <mka@chromium.org>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261208091821.1454137-1-alexander.stein@ew.tq-group.com>
 <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261208091821.1454137-2-alexander.stein@ew.tq-group.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR03CA0020.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::30) To DS5PR12MB052986.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|BN5PR12MB9462:EE_
X-MS-Office365-Filtering-Correlation-Id: 1142ea9c-44a9-4c29-3a95-08df5519c4ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261022105027099003|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	1sgw+HRquSYTCgVlQVfdsUUuEkS6DmYqTVeDfjjhDGRPazKwL24yyZ83P2DrlpAOfQBRgdpeCrmlff3XrCS5vbSy6Jf5iR7k63lNhHNB/bgbwO3TZEasVtTjUmDr77eWIgjNxXU80a1U7D2yhHchDa3GIe9LbBFzt+s5YDqfei76iJlAB3YpxAUWWeh7GEMDy8gE3yt177Il6TwwxOVUX5t4au+Y3YHA5l/WchZbX/3m7vogNHOyvbd0dAHr91JpOtqYYCV7hT+glEAi6vu5+Q/ENx3LZVgaBYK2mU/vvn1frBf9iZ+TK1SKblTpx1/5q3uqfghvxhWDcpBnCKaPXcmIM5hhMtgMDyq+18BTW044ulvHRWCCQ6qgQFgdVaAzgFqmL4uG3xgpWdqbVzSrByQHnSGf/y9oakKU+sSu3eOu35leM/YNJoN8DDHkvVIrCeF2jsFfyOD2nvOX0QMA32rfLh1u2DkyCoItdVYCFmFjZHWIPvQJ1oQbgFXtfRxyH5dROmQaQ79Nlqo8ieebVIi8coZCEDQeVUaJapDHByZo6vlmlWkB45TxN+dcUFJmP6PpdDcl0/UY2L3ram8HBFjU+56di0pdHr6O4mU4h1hhUTtIdgq38LEdMtv+lXom
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a0FTeThiZDdpNkM4a1ErSmZ2T2YzbWlrMlgyem5FMWZUbjAvWWNyYnFrTXI4?=
 =?utf-8?B?U3V2bXJpV0djblM5TE9IOFhYOE9XWTF6dFF5SHJOZkZFNlpUdmRzTTZlOTh3?=
 =?utf-8?B?dEZIQ0o0NjdzRGN3V0RRUmZjZ1c2V3NXdFI4N3NtWTdrRlp6N1phOTREWU91?=
 =?utf-8?B?S3pFa1krYWsxV1lQNXBWL1FlOVJlRFRQaTdFM1ZQUDBHblI2K2R3TVUrTmgx?=
 =?utf-8?B?Y3NsdCtrak1NbGNjM0tYMGMyMFRjMW94YmkvTXM5eFhsT2VacHRwU0lQWHlp?=
 =?utf-8?B?RDl6UGR5LzhNTXYwQ2pWT0J5YWljMVVtakxGNWpobTVCVVp3TkdTMDR5OEk1?=
 =?utf-8?B?eUZOTkNHekt4OW1NQUxsL3ZRN0N2SGJUR2hiYnhoZ3N4RkUyWm5oYTM3RE9Z?=
 =?utf-8?B?NTloME1GcFhMWVdjczJZQ1UxbDhFR1hwK0haalhla3VMbDRJeVNSQnNWbkh0?=
 =?utf-8?B?N2E3UjZvQnNvS3JKc0d5MS9sWWtLeU1tOHBNNEJ0ejBmMXFpaE1JVG5IWVJI?=
 =?utf-8?B?RnduS2xhQkNuNHRXcVlCRHVWY2RXRnVKSVNDaVJJR2xyWjlSOGkwczRZRVpy?=
 =?utf-8?B?b3hRRzNKbDNlcG9FRC9STWh6M1dNWDhucWJNTll6VlkxVG1tVFRKK0Mrcmo5?=
 =?utf-8?B?cU5UWXFwZ2FRZm5pL1d3SVF4RUQ3NThpU3NxY05sNVAySmpuc010V05hSnND?=
 =?utf-8?B?SVltSzYvb3JZVzhaTFVTOS9hUVVPVkluU3hIRGdxYWhPa3hMalZ6d1dNVC8x?=
 =?utf-8?B?UVhWaUVZcUV0ZVVOSTE1a2JjWmVtR2RsanAvalhvRjFFZWhFWVJzTGcxZVE4?=
 =?utf-8?B?R25lUU9KVkRSR3F6Q2NHRE1aaWNMMkxOME9HYndIWFoyNDJOemVyR05OeWd6?=
 =?utf-8?B?a09ZSmN1MEJzeWZPdlgwd3JMVUpERCtwZmZVUkE3a3VtRW5hRkpqVVFxVEhl?=
 =?utf-8?B?MURhS0V5MFBhRUc4Yk1mSitwdDFlUlU1NURnbUliQzhWSkJYZkxaQW5YWFNZ?=
 =?utf-8?B?czNNZ253aStkdHVtdTJMTFJSdmNzK0RTSjRvZkw4M1ZiWkM0RStxR2tGU2lt?=
 =?utf-8?B?Vzg4dklFMFQzdmpLU0NYd1hYdjVUbFRNeFo5b0RGa0FocCtRQnY4TWxBY25V?=
 =?utf-8?B?eDh5QUo4TXZzU2x4VUdwa3FUOWpkWk5Vem84UUZmWW53S2FCZ3Yrd2J4Y0RK?=
 =?utf-8?B?REJQcmZ2bFUzc2JWd0hZT0x5Y1lxNDNPQjhydTFLUisyREw3QUp1akF0YXoy?=
 =?utf-8?B?Qk1HWVVxcWdLUmdJVFZ0ZTh3YXN1ekxaSWNxR2NSU1QvRHVrYUMyUGE4NDI3?=
 =?utf-8?B?NXNwQ1BhdytScFhHVmw3TWRuQk5XNTZBWWYyVFNHQ0d0NDBCajkrTmRvZFVu?=
 =?utf-8?B?OGh6SEtnd0lxSm5lcjE3TUVNT0crMFNZZ3ZpUWwyK3Voa2YwVExNSUYrNW52?=
 =?utf-8?B?MkY3b2MxTEhqZTlkRlY3LzFzWHhROXF4NzhUeFMvR3FVdjhEbDZQd2xEMkpw?=
 =?utf-8?B?UXJENjhTSXZJS2V3UWErWUlUQUdjd0J0czdUdFZwQ1lDSVdYdWhwV1dDVDZ4?=
 =?utf-8?B?UDlUbWdBL29UQmlhWmgxZ28xcHRKNlJMN3JFTlZFMkwyVUhIaWZpcncwQ294?=
 =?utf-8?B?QVpvcmJzS3czMVdzZm5mdmIvOExZdnhlcUkxQkh3aGUyOTY3RU4va2dtenZz?=
 =?utf-8?B?RGxtdU5QTmh0bUVzYWdJd1dzOE82eStzdHpuYTNJcENaVVp3OUJHMkdVdWli?=
 =?utf-8?B?NkFGSGJCbmVyd01jS1Nza3lGWjlHTWNOTVVRUVYwQm1uZThobTVaWlRoZE9v?=
 =?utf-8?B?ZUN1TnpwU3U3elBZWDJOMDMwOEljaG83UUt0KzBsREk4RWl0T21mNUdVYVh4?=
 =?utf-8?B?dUt5YndibFZJekdQQlFuZlhIeldjL2dXL08vU1BKb0VlVDRacWFjcW9oK3Uz?=
 =?utf-8?B?TWZNUzlMbzI4UXlXUnFrQ0NKUUFyeXE1V2EvcXRLQkphV1NSZlRjMHBaTElv?=
 =?utf-8?B?UUhaTU5XWXo5d09NM3pyRjkwdU5iZzR1akE2WDgzeHBDUlpXeUdlVHhZVXkz?=
 =?utf-8?B?MUJKODVaY3BoVmZDVHcraW9PbytQdXltT2hUcnRkYlZISjRRd1RTaVBuWDFN?=
 =?utf-8?B?OWp5UWx4SUxxQ0J4OFp1NHJqSFVXQWxTVVpZOHpMWE8vS0RqbDBLNldQR3Bv?=
 =?utf-8?B?eXZhak5WUGQ2MXhrbWVxdWp3UEdscmFqeDdxSXc4Y1RlendtdGVPZ1JkL2Nj?=
 =?utf-8?B?cnVHTmcxMEI0MkxLT2RJUHIyait1aGh4TVIvOTVuVnoxb25VMjBLSm1SQklk?=
 =?utf-8?B?bHl4cXZYaHE4TmpSc3d6dnh0K0RrUWtlNDF3M2hJSmJmd2JZUmlKZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1142ea9c-44a9-4c29-3a95-08df5519c4ba
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:55:27.4127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 43bhCZcOyFzacKVhw42YBH9bNMU7s9iUeFc7anUv0PTSx0gBnnTZDU9/kCQK6SSG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9462



On 12/8/26 10:18, Alexander Stein wrote:
> From: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> 
> USB5734 has nearly the same features and interfaces. The main difference
> is special Mode allowing to reverse the direction of the upstream and the
> first downstream port ("Flex Connect"). This feature is accessible at power
> up time per hardware design or at runtime. Runtime support can be added later
> if needed.
> 
> Add the USB5734 as compatible.
> 
> Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
> Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
> ---
>   Documentation/devicetree/bindings/usb/microchip,usb5744.yaml | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> index c68c04da33998..6991bf5c540fd 100644
> --- a/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> +++ b/Documentation/devicetree/bindings/usb/microchip,usb5744.yaml
> @@ -4,7 +4,7 @@
>   $id: http://devicetree.org/schemas/usb/microchip,usb5744.yaml#
>   $schema: http://devicetree.org/meta-schemas/core.yaml#
>   
> -title: Microchip USB5744 4-port Hub Controller
> +title: Microchip USB5744 / USB5734 4-port Hub Controller
>   
>   description:
>     Microchip's USB5744 SmartHubTM IC is a 4 port, SuperSpeed (SS)/Hi-Speed (HS),

Don't you want to also update description here?

M
