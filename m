Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072826;
	b=sOMH2zqd+IDnMHqcTK8uFMwJjKeun4i74IwJ32dWz5CEzhAdODklNQDho0z7eXPHrBdZ
	 exDl+WJ36ObcaS2sYIQxfS5Zw11kODt3mjuOcXRaWOgGNpRnTCAumXzHeuihKsHjV9Qhm
	 w4YJE9x9bK/Xikd024PrtlUD5Z7BOQJ8EOGrVJ5qkhpQCONEQIjovqQXdx5x26UVs6SfV
	 S70A6QiPTV8iRf13jXFX4jDs+9kmf7RPPLT5EXJ9iEUMTqOlEKPjNwiTX+V62TajPOoxx
	 phz14K7z2oxMGRU7TV+YYIYEtUSSSypUhLrhQ4Q6/KZ0fyJcILloYKh3g7lZV1kUxRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072826;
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
	bh=M9ubesfJZWX8YP60NOpQ0VqJAy29smW5NJwBsb8xniI=;
	b=WqVy12j6PeOfKGtHl9FxVfQdLED4WeSEf9+Gjus6lMB3OaDXAVdq9kpzZ5BltdN3qP9l
	 oKP0k5zAzac/QB8IBgW/w/di9zPRXvUo/Vy6PH4qbeiJmtKxbTQ+/DwcBOo+NUTVspZ50
	 aqOqBfas2lffaOi2qqda/PJhVf4hhwyrf/ZF68dkmYPi7zstEnMXtClSW8f6lG9RXAnH2
	 QsAuZaJ4kWy7aEBSSXBXGQfBkhk4AUuLICF+Fu4HlnM7y8AYMWS5HeNtpLugg60Unx0Dn
	 Il+4Wui9vPZU6v6xstdbTs7yzgAI0whWh8598lY3RAOGmpqjb/LFYjiFK145jOjlKnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqwqVjuB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.1
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013001.outbound.protection.outlook.com [40.93.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E25606A32D;
	Mon, 30 Nov 2026 21:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zqwqVjuB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OAkgnPP/0+/GeXJ/IlwOeu6GMKXHxSUC2l0nW3PHG3HJVQCKj3Nb78U0dQeEEG+0zwfqvViffFdAxjSs+akZaLzPLKYuc3GGdvD/xG4lFBWy3pdzS1g/7VA+cz6w3OOOw+WYrIhgsxN9NqI7aqkQCOlRiKU8dVqicE414rcfteVc87bqlVkdggiN+j1okMPgYSBxRItQFm2RM7tw7v39Ymj+zSki20G9jzUcV4jhwJp/ihhJ7ax9PlX6EcSBpb3I13gRYL8QMs37cBgHRBPPtDHtomVqxjG/H+LbpFyp+I85mFwzbWCxqlJJZE1qobvHgClQMZcYp5Xtcdn4BhidiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M9ubesfJZWX8YP60NOpQ0VqJAy29smW5NJwBsb8xniI=;
 b=euKoZ3VRoue5dvrUGgtmxoR45l2r8LerxyUlvZJUBUQTKFOzsHzWqoWHI3CkeXRSRidb3KwIO5qBSscZYgZirTO+bEv5BS5b1Nc/HzPiGdlO/E+vbVhxFQrWACXo2RIh13uYu+j+wuVRifpw6+fiHytdSSTnpp8+0gNN7WzJPivJIdBLzDUSpAWh9ISPJ7QMEOE3EoBCZm0an+YYqzH+OjWC7XTo/wtalfTKOdsjAYJdE+WdC7zwHJBRUYIAY1DHHCXjuHUNu5iTh6JX+S3jEPTqF9r/oTNw7LdqUh8fRwm388VasMX5KobG4W7tDxfsh7A+cLozUbAPN87/wRxTsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M9ubesfJZWX8YP60NOpQ0VqJAy29smW5NJwBsb8xniI=;
 b=zqwqVjuBC6dX9pVhO8hUppqDG+c0jWHFa6mDRZaNBmx4AOl2sZzXQRHZmLEMj7hfW1nfy381wyX9+61+Zt7WZZMcIbT9JvffiSWbuffpe+MCiZ/Nk9lM62qUfO17KM0ZU1MRoR+K1mor6GmVyEXAJ5KD2lQgZPH/vz637GT2N1I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by LV1PR12MB863539.namprd12.prod.outlook.com (2603:10b6:408:515::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:07:03 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:07:03 +0000
Message-ID: <61c472de-b94a-4d7e-84d9-f15165d40f28@amd.com>
Date: Mon, 30 Nov 2026 15:07:00 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: thunderbolt_net: packets with IP total length 227-230 are dropped
 (rx_crc_errors) on host-to-host USB4 links
Content-Language: en-US
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Karl Fussmann CFO <k.fussmann@physiothierbach.de>
Cc: Mika Westerberg <westeri@kernel.org>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, Andreas Noever <andreas.noever@gmail.com>,
 Sanath S <Sanath.S@amd.com>, Basavaraj Natikar <Basavaraj.Natikar@amd.com>
References: <b7f5d722-00bf-4d09-8905-b0070df96469@physiothierbach.de>
 <20261130124602.GK953667@black.igk.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261130124602.GK953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS1PR04CA0017.namprd04.prod.outlook.com
 (2603:10b6:8:243::19) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|LV1PR12MB863539:EE_
X-MS-Office365-Filtering-Correlation-Id: bfc84b9b-6bfb-4913-b722-08df4f25e202
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|260925022911599003|260925021311599003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	zVkU4gRebf+ej0oZXOUNsecw8Vrz6IRKeqmkHoHMU5bDqfKT3hTRQgcKVcy3IDWOMfqHQ/+Han4lWVpIRvk+ZqxaX2UgzSV0bbMPV2Q6wFoXQXls/uqd8uyabvBpw2jsnVo9dkIJgLLmhz3UqNCP0g+C02KcC7AHWECDlI482mlPVVf3l+1hRSU8S1/jkY7SqJHR25EDUn0IHtuWQAfcl42aDrdorMUrGWY0PQ6jrySyK60LwYznJY1e2Dmz27AMqxfDhM1yZkTvdTSt2ub93zM/nxYP7UdpGGj21zSyQgJwufsU2usSeeN/q5bEt7ihfrIWwIRmyKw2jXshFm627cz/saJAUQxcAsngDskwIYVouNUj/LC99VnmhGpaRgh6HWE2B2t5INTQU7rtrY/J7zOWcDKmwdgEgt+Nq1t4l1CT/Xre/WX1fqTXt+MAz4p+gY6KT3AGO6wb1HFX6fRaCNBoGVcT3CSAVXvtCf0bQk3DW6rinZKbyLwu7leZFexIXxT/Arc4XFv3nIMA/ycDStE5P6rXcz8/KHluEQkIN809k9DM2ZAYsHgvJqs0F2NSlJkenu2+AnqUMeyOeFIfSkXTeo6LQZYSRFjjjkWTjIPKk8mNzRJR+FwoSLqxqTaBNXiEfb5jAU0LPJFg5/UPJJ0cbLmYmGjly295UyVUoAE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?clR5bE1IdU52YngrSWFlL0grUWdua1NrSm5kcS80UUR5TDBRWlk1VGd2eTYw?=
 =?utf-8?B?SlkzY2FLTk54cE1QcC9QRjUwYnM2NTh1dGl0UWxkRG13YnBEUEFHNmVVY1VO?=
 =?utf-8?B?Y3JjSXQ5YS9DdDFYbXluaU5sc1dyQk41S1IxVzUxcnRPVWxRbzF0WU9CK1hE?=
 =?utf-8?B?UWhaVnJsdVJ0NXppTk0xa0xVYU5zek9IL0U4YThPUEUwcE1KTlJGM0JITEw2?=
 =?utf-8?B?bjVXd28yclJ4U25RUktCZ3JCald4L0N6NTNBbWJ2UDR3ZUJ5Z3NHWmxLUTc1?=
 =?utf-8?B?Zzlma3NCVjlXVXFMd3N5eURHZnlPa3pnQm85d0c1dlRTSVlZSHJsSUVHRzlR?=
 =?utf-8?B?WmxqL213VytOK0tId1NIYWdnclJjS25ESlZIQlNodGU3STdLdzBwQkZ6eXJl?=
 =?utf-8?B?cWVKVHY0d0V3T2svQ0xDbVZTQ0xsY0ZOdC9xeWx5a2xxWHQ2REM0bDhCaEZL?=
 =?utf-8?B?NGMvcXNiYzQxRGc4UEhHem1FbTNpdGh0c3ltanBtYWp1THNzSDVqVkVTdnNh?=
 =?utf-8?B?YkFSN0tJVndKeVpINE1VTjZGYUNFUEFqcE9xN2tKV0d5UnRmeGo2K2RXOTBs?=
 =?utf-8?B?RXlaeGxtNnNZeTU4SnhoUkprN3YrWVdzenRBQk5ES3B5elZ3b1VnV3k1N2dU?=
 =?utf-8?B?Q1VSaENXTHhSWUczeHhWWHNxN0JwWFNRMThiMzFhUlIvWFcrRnVFTzZIcEJZ?=
 =?utf-8?B?d0E4SGticXFmdjlaTVlPR2Y1bXRiVlE2VXJMWjVHdnVHWlppc0o3OTg1UG9E?=
 =?utf-8?B?Z1hqYWRRK2pDaGFmUVdYTXBJZmY4UUFkNkVvcjltU25GZmZraUxmZjQ0QjEx?=
 =?utf-8?B?RGZNTnJ5YzN5SW5qbDF2YkhDUWdGdHltM2JMZWRLa3Z4NXdVRWJvMDQ0QmRs?=
 =?utf-8?B?WFJoemRqY2c0T2VVYjZ4dDB2NmpiUEU1VDdBYnNRb2NIZEZyK2FRRy9SSDZN?=
 =?utf-8?B?eDgyT1VOdzVhTFZab1ZPZ01qOE15ZDRucGpEaVdTQXZNVEU1VXkvU3dHbFpi?=
 =?utf-8?B?dFJRNXpzakcySnpaMnNTVnluVW5nSk5rQStTMWZEbE5Vc2E1YVdXdGI3WU01?=
 =?utf-8?B?OFZ0d0MyL1NmbTU4OUtGcUxjOTJRbmJ0a1NMckNOdWJCN3RNTmg1aitYWlhR?=
 =?utf-8?B?TWZJWlpMdkt2MERrd200WElNREhERk4yQ0ZROWI1MW9QRU1KTjFCWFJqcUpa?=
 =?utf-8?B?emYycXNaSThRRk9mNllkRHhkWHFHYzZMOWFDSHpodWR0NlowVVFjK2cwZXRy?=
 =?utf-8?B?d0tZVWg5ZGt2SE9BMzJPdWFVbDVnUGZxUm80Z0hzbnhGaGJaYW1UNENxbmRG?=
 =?utf-8?B?TklvaVJsUFV1MmxKWVdCZXVZSXZETmNPYTBCcVJLalh2NmY0Y3VWTlN1eHVP?=
 =?utf-8?B?SDY2eTlobkRyYVpBeGhFSjAwek95ZEN1UjhUMEZXL25nQmEvRzZCRTZRd1pB?=
 =?utf-8?B?cCt3TldJbEpFbXhnSzlCQmI4QTNQbS9SVGZMQUVhRU43aEMzcEd2ZWFlYUpT?=
 =?utf-8?B?cW9pZHFDcE1VUVBsRUFxQzlrbVhEUzJjQ1JMa1RWR1JMQXAwaWJtdTV4ZWpZ?=
 =?utf-8?B?YmttQ21HOGhaWGViMklnNjIwR0RDTnBGY1ZEWnNUUmJjR0FOV2d0SEc5bHJt?=
 =?utf-8?B?MTFEUkFPUVEyWlgrQm56WHZwZld1N25sbjJnSXBHUmx0MnlkU2pGS2lRSXo3?=
 =?utf-8?B?SUkxbG5wSG9YMnNYdmVZakQ0Z2MwZmY5U1RNTGhXQ0RydkNaSTVzaGpnaDlr?=
 =?utf-8?B?WEwzQWN6eGFHWTI5dXRZcGZhaHBKU0RybTkxRzNjMEVpbjIxMHRHd2dtTmhI?=
 =?utf-8?B?dzRXZHBzVGtnR0QzT1BJcWxkMG9xSFh6aDd2eHFZWmxtczFqU05IZkYxc0ZU?=
 =?utf-8?B?ZjZ4TDYxMDRmWjJORkpmZzVGYTFxNVZJY0txRUNiRHJrUUZvbGxVMU0yMita?=
 =?utf-8?B?enR1RklES2FQS0kwYm1KNkdkUUU5ZFVOcFQ0Z0dDTytVcFhqSmxLRjhSU3Vm?=
 =?utf-8?B?Q2dHNm5kdk5nUEhCblN2a1I0emloL3VqK3BZTW9YRWpKN0FEbnJvWXEvK1dC?=
 =?utf-8?B?b3RtdG92QWhvdURxWlpBdytnQXpKa3V4WTBIN2wzSFpWM2hyR1ZiY2lUVC9P?=
 =?utf-8?B?Ti96Ny82MWlmM1VTSnBuQVlEYkVhMHVlTk9xcnBLa2hyWUxRWm5Ydjg2Y1Rh?=
 =?utf-8?B?SjhxVXRBQTR5YVg5YlhJUnZ6cTZ3akFCdkVJL1paeFFvelJ6VDdFRjlLT28y?=
 =?utf-8?B?MzE1UWhHK3lDV1VuTmk5LzhEbk9qUEhLa05kTGk0SUNkZGtYOUFockY5aDdT?=
 =?utf-8?B?bVlMYkhEaFFlL0ZtQytPdWc3YzJNWGJhMEorRFNZY2NmNFJXMnlxQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfc84b9b-6bfb-4913-b722-08df4f25e202
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:07:03.5735
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3n3U6DC6QYTaSgXi1kZKvs7PaVl9cRb5oSqX7k/HriTQjOEEXc1BT8U/geHsbdW90beVhYAo8oYFSUYjKCR6PA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB863539



On 11/30/26 06:46, Mika Westerberg wrote:
> Hi,
> 
> On Mon, Nov 30, 2026 at 11:48:19AM +0100, Karl Fussmann CFO wrote:
>> Hi,
>>
>> on thunderbolt_net host-to-host (XDomain) links we see packets with an
>> IP total length of 227 to 230 bytes being dropped. All other lengths
>> we tested are delivered without loss. TCP, UDP and ICMP are affected
>> alike. The drops show up as rx_crc_errors on the receiving interface;
>> the kernel log stays silent.
>>
>> It is easy to reproduce with ping between two directly connected
>> hosts:
>>
>>    for s in $(seq 194 206); do
>>        ping -n -q -c 400 -i 0.01 -W 1 -M do -s $s <peer> | tail -2
>>    done
>>
>> Result on one link, both directions, 400 echoes per size and run:
>>
>>    ping -s    IP length   7.3.6 (1st)   7.0.14-30     7.3.6 (2nd)
>>    194-198    222-226     0 lost        0 lost        0 lost
>>    199-202    227-230     1599/1600,    1600/1600,    1599/1600,
>>                           1598/1600     1600/1600     1599/1600
>>    203-206    231-234     0 lost        0 lost        0 lost
>>
>> For 7.0.14-30 both ends of the link were booted into that kernel, so
>> this does not look like a regression between 7.0 and 7.3. The two
>> kernels also come from different bases (see Setup): the 7.0 kernel is
>> Ubuntu-based, the 7.3 kernel is built from the upstream stable
>> branch.
>>
>> The practical impact: TCP segments of these lengths need
>> retransmissions, and a lost segment is often lost again on
>> retransmit, so connections stall for seconds to minutes while the RTO
>> backs off. In our case this breaks the Ceph monitor quorum, because
>> the monitors regularly exchange 176-byte TCP payloads (IP length 228).
>>
>> Setup
>> -----
>> - 7 identical hosts: GMKtec NucBox K11, AMD Ryzen 9 8945HS,
>>    BIOS 1.04 (2026-05-14).
>> - Both USB4 host routers per host are used: AMD "Pink Sardine"
>>    USB4/Thunderbolt NHI #1/#2 [1022:1668] and [1022:1669] (PCI c9:00.5,
>>    c9:00.6), generation 4, retimer 0x7fea:0x1032.
>> - The hosts are cabled as a ring of 7 host-to-host USB4 links
>>    (thunderbolt_net, MTU 65520, IPv4 forwarding, OSPF via FRR).
>> - Kernels: Proxmox VE 7.3.6-1-pve (also seen on 7.3.5-1-pve), which
>>    according to Proxmox is built directly from the upstream stable
>>    branch on kernel.org rather than from the Ubuntu kernel, and
>>    7.0.14-30-pve, which is still Ubuntu-based. We have not tested a
>>    plain kernel.org build or current mainline ourselves.
>> - Module parameters are the defaults: thunderbolt asym_threshold=45000,
>>    bw_alloc_mode=Y, clx=Y, dma_credits=14, dprx_timeout=12000,
>>    host_reset=Y, start_icm=N, xdomain=Y; thunderbolt_net e2e=Y.
>> - Default qdisc fq_codel, no tc filters.
>>
>> Single-segment test
>> -------------------
>> We also used a small test tool (Python, standard library only; we can
>> send it): a TCP client with TCP_NODELAY sends one message of N bytes
>> and waits for a 1-byte reply before the next one, and records per
>> message whether tcpi_total_retrans increased. A UDP sender with DF
>> sends datagrams that the receiver verifies. Packet captures confirmed
>> one segment per message with the intended length. Results on 7.3.6-1,
>> 6 paths (4 direct links in both directions, 2 forwarded via one
>> intermediate host), 100 messages per size, payload pattern
>> (random/fixed) and path:
>>
>>    TCP payload   IP length          affected (retransmit or no
>>                                     reply within 3 s)
>>    168-174       220-226            0 / 8400
>>    175           227                116 / 1200
>>    176           228                150 / 1200
>>    177           229                158 / 1200
>>    178           230                152 / 1200
>>    179-184, 96, 512                 0 / 9600
>>
>>    UDP, IP length 227-230: 254 of 4800 datagrams lost (5.3 %)
>>    UDP, IP length 222-226 and 231-234: 0 of 10800 lost
>>    No datagram arrived corrupted.
>>
>> 281 of the 576 affected TCP messages got no reply within 3 s; the
>> capture shows up to 10 transmissions of the same segment.
>>
>> With both ends on 7.0.14-30 the same test on one link gave, for IP
>> length 227-230: TCP 116/800 and 104/800 affected (7.3.6: 66/800 and
>> 80/800), UDP 19/800 and 34/800 lost (7.3.6: 37/800 and 38/800);
>> all other lengths 0.
>>
>> An earlier UDP sweep over IP total lengths 44-9028 bytes (one
>> datagram per size, 14 link directions) showed losses only at 227 and
>> 229. We found no second affected length range up to about 9000 bytes.
>>
>> Observations
>> ------------
>> - All links and both directions are affected, on both host routers.
>> - Random and fixed payload behave the same in the single-segment test
>>    (274/2400 vs. 302/2400 affected TCP messages).
>> - Echoes of the same size sent back to back (ping) are lost almost
>>    every time. Datagrams of the affected sizes interleaved with other
>>    sizes at 5 ms spacing are lost in about 5 % of cases, and an
>>    already lost TCP segment is lost again much more often than a first
>>    transmission. So the sequence of frames seems to matter, not only
>>    the length. We do not know why.
>> - On 5 of 6 paths the loss times of the affected UDP datagrams cluster
>>    with a period of about 200 ms.
>> - Disabling TSO, GSO, tx-checksumming and scatter-gather at runtime on
>>    all interfaces did not change the loss (52-minute A/B/A run).
>> - CLx should not be involved, since tb_port_clx_supported() returns
>>    false for XDomain ports.
>> - With the 14-byte Ethernet header and the 12-byte thunderbolt_net
>>    frame header the affected frames are 253 to 256 bytes long. We do
>>    not know whether this is related to 256-byte boundaries in the
>>    USB4 transport; we only mention it as an observation.
>>
>> We are happy to run more tests: a current mainline kernel, e2e=N,
>> debug options, or patches.
> 
> I tried to reproduce on my Intel hardware following your steps on v7.4-rc5
> but no packets were dropped. This suggest to me that it may be related to
> AMD hardware so I'm adding the AMD experts here to comment.

That hardware has been stable a while, and you're the first person I've 
heard about this. My initial thought would be hardware issue.  And not 
necessarily a single system issue (since you said same thing across 7 
identical systems - GMKtec NucBox K11, AMD Ryzen 9 8945HS).

Are these high quality USB4 cables you're using?  Or could they be 
cheapo ones?  Is the retimer firmware up to date with what the OEM provides?
