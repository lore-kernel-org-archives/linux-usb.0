Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797577481;
	b=YoU8bcH7t93DwvX+6OjjzNeQfvC4fCz8RDT64j/WzQ/AJYUeG9WuNjsBBLA3heZ8EimR
	 X9Eb/7eTMeNDsEyZKSfJsWnAovBUtgVlFe8LRTq9OZANogEtWEmWaj/tcZA+PWrbIoM2K
	 WOKrJ5HCjCThtUfCGf3JRc/1IanVVA1HRVi1OFGCa2dDAw2Ku2hi+tSzb6uAo3yLLT9xk
	 owO7V3reIW03mXVjIFo0xo1WncCcw0fZycLh1pEI4vUR2dYv7PAhmwKLn5zBRmsDt1RX6
	 UD4vHuvxl/TAiCQ0ktN1ER0zssJ9q7LtsSS1A9diSR0yCoxY+/AJFPokppLJiHr0Dug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577481;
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
	bh=z8rIanFTofOg5La4IcBz7Ari4tQikuI6VT0xyZbZJSo=;
	b=KKhbMUFxf2DE6IBJz9Zsq5K1+Yn/OHFR7G/Jv62vckZJtbttkaSSkILuGmVLI95c6SW6
	 1+2mbzGdHUKbJLxK+n5gdcUtB4KxHCGjdlcLNeXwasONKvkxymeyde5Kh6aLtkpYdNJ1L
	 QZeNxofMA3c9dCi2RMEY3lwIm2sRCjDWw774jcJosQGoYUy49Cm2xrj5Tyapb3DLEYret
	 GWSJqbDo8Sjz/ClCwCcFBTzhcYw2+iO/IITBDSb+WOnrxbhQnNVlV/Il/q2g0cZ4SmMIc
	 l7Wy0s2zRYcA5bK/WPG52MU1n1fqYf28gtZjGDPd6qR04nFmY2srXoZiTu5gs5YHjLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ftIVlYag;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.33
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012033.outbound.protection.outlook.com [52.101.43.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7EF606A32D;
	Fri, 18 Dec 2026 07:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ftIVlYag
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f2Y1lRHFsP93J9ga7Ria6yq6hqC5vgRmmKg70pqOXqM+3uvU/jquYNvhzQRK2SscbBriuvF4AkxXcgKXpWZ8j93b0y93aAXboc1OSjAPtpp8ATyZUSkzSa8mo23JQ7XyGfyR55yWaXX325vw/KwvPr9102GM3w9omgxmbHnMk5lEJTxilNcDTidag7ilSww9Je87MNsZy6xwRkPMt1QtIWeeC2sSQlXN6re+3f+y6DRxZeSZAz4kXJUZvSz5cVTRwI9X5KdUagOw76o2iJLBEbQ/cTRSFU4Pc+sbPG1x5+bQXq65+qSZCayR2Yc7+sZl0VJHRBqHHoAH+gHitS33dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z8rIanFTofOg5La4IcBz7Ari4tQikuI6VT0xyZbZJSo=;
 b=vzSjDqcLDcU8LynNOHD/uxgX40wS0PQCLD+t6FmIp1bZWXLG6xo4UjnO9gmHtTbaom/WsyZlG8Zb3dB1GfO2r2qNtVQZ830q8wJmD1iUDr5uD3SOzwJMcJxavip/EHHhXQdmcYsC6tZkQ5Qa7PVojPpZMUKlk9kORlLjoPeBYZMIPG3cpnY37vKIyG3yD9/uyvv39SfvOg18OdWEu5duSmMdgJFF68VpJcVrqI0/v+KV42ScJvSlb+PnHU3JAjWPQpifhwD7IKhP9Jl+m7TTDRT92cIhJg6PutfwwvETrgi0tPyp0ihy6G4eNkM0tl1O+SYmC1o+OIHNHXc10PgOkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z8rIanFTofOg5La4IcBz7Ari4tQikuI6VT0xyZbZJSo=;
 b=ftIVlYagIBeRLViqbmlcZNvHiXgXQhz14fgFUpNnhyZsljhpB1tE1MOzBcdL/fky66qxeF468FF+Li+wSFMXn7BAqYkVVp7+LYEjvk8c72zrVLJ4XyJW96toqy+pATfg0nShS4yEKfjmII+wjhApLNUOL+Inxs35Ru38+7tvxxg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by SN7PR12MB6839.namprd12.prod.outlook.com (2603:10b6:806:265::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 07:04:38 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:04:38 +0000
Message-ID: <6df1bc5b-6556-423f-8a1e-57b8a9e3b124@amd.com>
Date: Fri, 18 Dec 2026 08:04:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] USB5734 support
To: Alexander Stein <alexander.stein@ew.tq-group.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Matthias Kaehlcke <mka@chromium.org>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR07CA0011.namprd07.prod.outlook.com
 (2603:10b6:a03:414::15) To DS5PR12MB052986.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|SN7PR12MB6839:EE_
X-MS-Office365-Filtering-Correlation-Id: 7863c936-6e20-4f81-7589-08df5cd52e42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	rD0T7SRrD/dxNlrI8HtbxsFWKQkI+47fa1zWQDY9L9ibpDeKCL64t5sIetOQwiWIZsu06/0Mq+4JL2u0FW47cjLRHj2vtduLNDbAFYZDM+42xQX2Ym0QYdFdmxQFBkNokj0dpKid2dZs8uRgsQ3sNmcowah/6SASKtKPJaNWnfX/dp5qKzJzQmtsmOb+OMxbELfGIp8EWHOdIoqyEcMwsX0B/bb3hQktuaaDsrQ6YxO1tVQteD+zdYmxPKwzd5wag/7aaUZG4SQ/tDM58ZiKtznTB7DO0CqtDJZkWB2FOdUaUP31lrCe3S2pHAmzuvJPlHmGDefJjr8vHO8+dbdgFKnXf9MOoIp3od+HBO2Ha7jA8UlTNprL5x7tcC4KGjjaU2MC5yFksMfna65x5xQplIrl/xrwk0ZJ+1u0bCrNTMglA44guUo0xty3imAYm3i5Fls/9JoU+QyqdNjXLhwFdkmcwxzXUVkOQy5hpXhXZdYTTGvOWjJPFqkuwImE9drEKwKmo4+Izft1Kxb8MKOTbT0TALd+HyJae+7vKbmbDQ57vGgT8Wm9+D1RwqPOyOweo+31Jzy9N1C+z8vLnmqccxfZhLeVcQK+XnUfw33gng/6/Czfs95F+a8c49qT+v6EX4p9bECmZITdfuJ1SeeR45YYcvb3HRXGTng2nTciook=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekg1cE5GQkhxZ2I2enFRZUNjbWxrN0k2SmtEWlhzenNkSTFHN0hKOGVraXhx?=
 =?utf-8?B?UmZvSHNyQW5FQ1BrMVVJcDFVQkJxK1J4eVR0ZDFiUW9xSVNlWk1OUkcvYWlC?=
 =?utf-8?B?bVlRY3c4akV6RXpWcE9YSUtVTFNyZFFiZjdTWmNLTk5yV2VSK2Z5UzN0ZWVF?=
 =?utf-8?B?VEE5QjNQcmliUE5CdWxZMnFpQ04xcHcyRjdxNFMvN2tlWWRFZ1VPb3dOVlZB?=
 =?utf-8?B?V05UaVFwY3R0ZGprdC9GSDhrSVFqYU9jWG5LK0tCODU2cWdvZUsrUTI3NmJk?=
 =?utf-8?B?VHhBdnNkU2JIUDBzamV4MUI2RWJlTzZkZ1EzRGxNNGxPM0d2bFZ1dnY4bXNu?=
 =?utf-8?B?R0pjTFBRUy8vR1FIZmpFYlVKS1RpS1Izc0xOR3BzSmJTL2dzVERLVXBhRXBW?=
 =?utf-8?B?VUs4VkduZ1FNMXAvMGo3MDBlUDBCaUxaMlJDZW5xVWVxNzJVWmZPY1JBTEYy?=
 =?utf-8?B?RFFJbCthd2w0ZXBPU0ZubnZZOG5zOGJYRXl5eFV2a0VTcUx6NjJCZm9teUdW?=
 =?utf-8?B?dEZRZnBIbS91T1NiempQS0xrb3ZXK2tQSE9KekpNTVZtcnoxdXJEYzY0UnBB?=
 =?utf-8?B?Ymp1ME1YZ1FPc2tnYjkwUVNSbkFxVDNWNjVqWkdOSHVvdmRBOThhNDN5L2tl?=
 =?utf-8?B?emJjaEVCTnVqbGx5THkvUUpkWCtFbGhINkFwSHNiYmwzRnB2cXdUMU1uUEdw?=
 =?utf-8?B?TWU4K28wbDRXVkx3dFZubmsvSFlodVBRa0trb1pqenhXb09lUmhDREVSREhF?=
 =?utf-8?B?WWd2TFQ4NjRyNVVWbml3RjdhR1JFcXN1TTJWa2JqSHFnZ1JiWEpEVVFwdWpw?=
 =?utf-8?B?dUNWUWwvbEJGdy9QMUFFSDE1dFUyVTJudnZMVHE0ZnpRc3Z0b2FwVEhzOUM1?=
 =?utf-8?B?TjIzWUN1UUpKYkh4aGNsVlh1MDdrOVVFd09oaGdXbENncjUraXYwTjZMa09y?=
 =?utf-8?B?WFl2aURLbUZpaW43bG5jQUhQb05ncGZGQW9sNEFTYmp6NXQvOE1sc1B0OVl2?=
 =?utf-8?B?eTRBTDFOSmlQSmp3biszRTBlQnBYMk1YYWFicklVbDRiVEVabHlZTUVHMmFl?=
 =?utf-8?B?bysySDVUOGtSc0c1Tm82czJaVkl2TlV3Qk1QVks0dk9DRW05c2MxMUhkL2Er?=
 =?utf-8?B?cTFMZnF3SVU5a3ZBYThmM0dERVNLc0F2K0hjTkV4MzNoSXUzVEtaUnorZkVF?=
 =?utf-8?B?YXppMnNwWjlqZWhtMUo4SVpVTm5pVUFRZjljK1crVTgwRUc1Y0F1QUU0ZGxj?=
 =?utf-8?B?VmpRWDRrQWRKZXB4QWVuNjJsNFo4UjBqT2diL2xiOFdENjVrQW5Gb1owdkx5?=
 =?utf-8?B?aGwrWmZ3dXRNSTBnZkltbmJXNXI0NWNYc09id3hDRW93bkpka2Qxa3B4VEZU?=
 =?utf-8?B?ZnBlcWZZK3krOFZIWDF1V2RkOTg3ZExoUDM5aW1Rb2FXTjcwYW1Cd2w1QUEx?=
 =?utf-8?B?T2hQZ0lydThnTFlZSnFrb0tQdFRYL3NHdWlaVlVsUWhscndCUUZlL004RXNK?=
 =?utf-8?B?MzFKZ0pVdTkyU3RXa0JPOUZ2MmxST1RoMDM0UDU1MURXUzdBYTR0aTkyWjU4?=
 =?utf-8?B?UUNlNnByQ1JpNEZ4R2ZqRkZjeGZzTng2L3ArNVVwZ0U1M3pHQmp1SElhQjJF?=
 =?utf-8?B?bTZLSGNRRXJBWDJnd1RYSXFvNUhpc0NtdW9Xa3U1alRHTUFMYU5vNStKT3VZ?=
 =?utf-8?B?T1B0eW5GM3VWdE9PN2ZpR0lpTkJZNkR2TWJBOEUxYVdWUllVMGhUdWNwMVlJ?=
 =?utf-8?B?YmVJNW85ZDZ6UUcwcHo0YjliempxaDI0a0dGbFA5M05EL3ZKWk9La2ZDU25P?=
 =?utf-8?B?Qm5adDQrNHV3UXRCalpLK0VQbGRiY0RhWXVIZkZEaGtCbEkwZ3E3TWFzQmxz?=
 =?utf-8?B?NDhZZnJ5K0pRb2J1emY3bkVZYWhsa29IMndFN2UwWGZ0UXRNdTJQQXhwZ2FS?=
 =?utf-8?B?QlB2Q01VSVB2QnVzYzl6TXMwVXJ1VVdCeDRQbTBWWjhJNUVkT0FjT1BKTFFG?=
 =?utf-8?B?aHpTajN4Nisva1RCS3ozbHgzZWw0TzBlOU9rTDVxMDhhcTBJZmhlc29GQS9H?=
 =?utf-8?B?cFo0VGZFSWRQZ1l0YVpRSUdQUGpabjJ1Y3NmbXM5VGJMWHhVdmdyeHVINzJH?=
 =?utf-8?B?VS82SmFBVFdwWFFLY1ZSU0JMb3ZNRDFuSEs3SWNsT0J5MXVCY2d1Mm5qclhi?=
 =?utf-8?B?ekorSm5laFZnMUFISWhsK2FYbTFORFhhOWw3UDBucE1YQkpMZU4rS3l0RzZF?=
 =?utf-8?B?bFQ2U0FEYXkxeG9HKzRYK1Nnc1VobWxmV1hMay82eHBCTEJxTE85YUhPaGlL?=
 =?utf-8?B?QWRJcGVVNWpBVzNGdXI5a2hDSlJ1RjIwWUE3Ylg5MVd0UTFxWUhvZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7863c936-6e20-4f81-7589-08df5cd52e42
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:04:38.4818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J/eHEZBqdtwmS5KRJ/RnxWTI0zmx/fTgN5ylCRVP+4jfk6AupQURSjYFa3yUT6n2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6839



On 12/17/26 08:57, Alexander Stein wrote:
> Hi,
> 
> this series adds support for USB5734 which is almost identical to USB5744.
> The feature FlexConnect is hardware-defined for now.
> Also increase the reset time to 10µs as the minimum is 5µs.
> 
> I've put the changes into the corresponding patches.
> 
> Markus Niebel (3):
>    dt-bindings: usb: microchip,usb5744: add support for USB5734 hub
>    usb: misc: onboard_usb_dev: Add support for Microchip USB5734
>    usb: misc: onboard_usb_dev: USB5734/USB5744: increase reset-us time
> 
>   .../devicetree/bindings/usb/microchip,usb5744.yaml   | 12 +++++++++---
>   drivers/usb/misc/onboard_usb_dev.c                   |  6 +++++-
>   drivers/usb/misc/onboard_usb_dev.h                   |  4 +++-
>   3 files changed, 17 insertions(+), 5 deletions(-)
> 

Acked-by: Michal Simek <michal.simek@amd.com>

Thanks,
Michal
