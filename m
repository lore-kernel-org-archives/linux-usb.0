Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256036;
	b=BSpzGqZRJ2SHUjAbHouNq+8WJrEfN2tlwbcS0ZoJNGugsHV7JcU07uXD0q23M2ZEy4uO
	 xSOxleulEY1OQOeJgfa6s3pIK0A0V26pyLcg0tufes5nt9V/ZvSGDZAmKhKAiWOON2gF+
	 svjvDzO3CB1ONcP6GT1CBsdeTvxoAiJFI0aWoFnoCJrDzJEaDJZG2QF/Ez1o+KE1fKcxV
	 ozd2jJjw9n+iO02fl2uYzhQaV1qZ6izLpkWwFc8lMBMCdp3AIcZqmpTHwFB2vl5NUBwIw
	 CgA06h8b1FkT7EZib2LiIjv/JXhtIlP3Yf0mCyPS2pubJDMbCGnKfYK+Ylepjw91wyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256036;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Content-Language:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EFMGdmTxSWfd4Y6Uvbzv4D8C9VQLj716Sp08c+Dy1nU=;
	b=A0TWxn/amgCORcS9vXKVfQ9wWIOBo7c+mR0srhi1TSTkPPXW4d1uaZcvTvJxh3v895IF
	 Q6QDHxvuYuOPVFSRoxX04/s0X5sloxl0b3eRxX48jrciEzsHm73VXVIHGz2ZDnbR+fKWI
	 AB+PwqLo9GsqkkRvXmHBt9fyLH7bTLg6Toso/Df2a+cFtCm7IAfqNNG4Q/3eIwWV8tsKK
	 K300g1Suocg02JqvC2m0McHln6RW7OkRUxgXoR/9p7hGdXrfljW6PsV7ASTp3hD3T8E69
	 hItDLayM8HKgRiTh3+/meNHFlJYTFJsUxo9IK6tn/TroAQiYKKJW0KfJ1BHjldJi7dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.at;
	spf=pass smtp.mailfrom=outlook.at;
	dkim=pass header.d=OUTLOOK.AT header.i=@OUTLOOK.AT header.a=rsa-sha256 header.s=selector1 header.b="FHMBx3/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.43
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012043.outbound.protection.outlook.com [52.103.32.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67761606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67761606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.AT header.i=@OUTLOOK.AT header.a=rsa-sha256 header.s=selector1 header.b=FHMBx3/Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E6ZKUvcGPZurHcWVDXb3fJFFx4TpvvUrMvm0XtwCxZ3FPwXUeT8uU5kjBVTO7IkOBQERKv/1mGTz4F6cNAxmIXzpI5/6h3Gez6U6YfZ4r6a8Ulfni+VOXFq+j6KLI2S70S/Vp2lQPO2eTXip67tWG4ZNbUCvw0c19W/4+GTl6tMh8PozS/nyDQmQaOEhCUsMaJ9bhIV3irscPj17eWd+UbcniBSOOB5Rw4VSosFd71VrBnhulGgauzaAOiJpUL1uf3S0N7/wWVaDbzy36uUtBqUAzk7n1ekbmiGK/kOPi2E8N7JPCdHSPuqWr3s5WyZMWfHwtlYKcO7tRAHHmjGrtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EFMGdmTxSWfd4Y6Uvbzv4D8C9VQLj716Sp08c+Dy1nU=;
 b=hs5ltxMFqndb6CYk8CYNsPaqLH8nsDzGRoHxWzGoz6/nq/v7hSrWc02OiAdbK7M67nTQkz679PTkeCAMGWgiX6ZSfmwY6b4irtXdGaqC8X9N1tMc4XrarDDAjfeCKHWyN48TzoIknF7ku4d6oQIVfyq1BvZPgLvdZKqtngLBEDCzomYIr7f3QZ6FnTMH8nuMGm+h1ZPeXWrKlT7wbSMebaPPg/G3DlLi+0nyenbiD5tq2Nf3qSKbKvXU9e2sbtrlxXqKBYtKIS64jtygjFKNJ9UQvDRM5Yu01Qh3frMzK9/N8YyUYHu5niBlPoijKVeo6AEIXECXmGFgZe/UBBrnRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.AT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EFMGdmTxSWfd4Y6Uvbzv4D8C9VQLj716Sp08c+Dy1nU=;
 b=FHMBx3/ZGubsnqNj/vu279FG+RObJ0kWE+BmOgg8OsqC8YoZJwsk2UP84ogTyrCc7NwCM8Gdjz0hZiopBbVDAa9rBYwDvsb3aTuWquMCb3wsYu0uq8FJ1M5wFTIdmhXmuRmrKZiQ8YFBPvSu3MePLY4Nii9dT2e0tPiKuhcbYS5lBz1zI7c61ltEMRJeypv6dEDkpDaKJtZ9Hba76cUfu/cH6GnR9CNxANfhVmjCepXq3pKscPzx1c2+/TGEb+mffc7lrV7rl4Nd3CkBFkt5a7VRJZ+BHNus8hAydMgAzObDj0F1Ozv0e/4ovOWZiCl32vwaAxEDggohDBm8BgME4Q==
Received: from DU0P195MB2144.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:40a::17)
 by FRWP195MB2940.EURP195.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 13:47:13 +0000
Received: from DU0P195MB2144.EURP195.PROD.OUTLOOK.COM
 ([fe80::8237:3d73:814c:45be]) by DU0P195MB2144.EURP195.PROD.OUTLOOK.COM
 ([fe80::8237:3d73:814c:45be%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:47:12 +0000
Message-ID:
 <DU0P195MB2144F7F02443EEFB61A1FCE2E1502@DU0P195MB2144.EURP195.PROD.OUTLOOK.COM>
Date: Mon, 14 Dec 2026 14:47:02 +0100
User-Agent: Mozilla Thunderbird
From: Markus Lindner <lindner.markus@outlook.at>
Content-Language: de-AT
To: mathias.nyman@intel.com
Cc: linux-usb@vger.kernel.org, gregkh@linuxfoundation.org
Subject: [BUG] xHCI hangs in xhci_setup_device() on AMD 1022:43ee
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR09CA0136.eurprd09.prod.outlook.com
 (2603:10a6:803:12c::20) To DU0P195MB2144.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:40a::17)
X-Microsoft-Original-Message-ID:
 <f2f93718-8c61-40ca-9b0d-7e568c365e3a@outlook.at>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: DU0P195MB2144:EE_|FRWP195MB2940:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0334eb30-d778-432c-b867-72a52e2935b8
request-id: ec88078d-b1f3-494b-d845-08df59e8c0c8
X-MS-Office365-Filtering-Correlation-Id: ec88078d-b1f3-494b-d845-08df59e8c0c8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|15080799012|4140399003|25010399006|5072599009|19110799012|8060799015|6090799003|23021999003|41001999006|16041099003|25031999004|53005399003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?bGdDRCsyeGh3ZGQ4UmFQQWdjSm9VVjdUbnl1Qi9XSUgvWkwxQmw5VlJybFU0?=
 =?utf-8?B?OEpBZ3BSM3RRMmN2ZW9iTGorL0ptZndHSFNXQUttZnJFQzhGbWF5U09JWi8w?=
 =?utf-8?B?MHMzcmdJUm1xSzAzQmtFVnAvMXR2R0l2cldVcGZISHIxV0lHUXFiOUJGeU9Q?=
 =?utf-8?B?ZlRPRk95K3hTWVc2ZzloM2pQOUVESFlpa2Z5ak1waS9zYlRKLzRUdHkySXdh?=
 =?utf-8?B?ZkdoT0dHYks1NkZHemdSenF0NFhTVWlrcTdyd3pheWhNWC9ZSnpISS9mMkdu?=
 =?utf-8?B?ZmZ5RFhneVN3NGFYcys4TkJtMzdtRWFSS3R3d3JSdlBEQUlSZi8xMzc2THVi?=
 =?utf-8?B?aGhVMklsalBTUHBZUG9ub2VwQmw3UDUvV0pvdzhzR21USWRkeTRMTW9mUS94?=
 =?utf-8?B?NUlLZFYwWnF3MHdOdmNzUUhqNzJ3TXNiQ2d0VXp0SWdCSDAvSVB1RVY1aTZw?=
 =?utf-8?B?UUtZWWREdmtJVURtT0tmNzFsZTUxRnBEcG5NM2NZWEJoZlIwUkRmVWJuUktr?=
 =?utf-8?B?blZIendhY3NvWFRHc0h3OHJIaVhrdUVvTGNxMmhldHBwaHpJb2pDbUVZQXc1?=
 =?utf-8?B?YkI0L3cvK0tEcVFyNTRMbWd2RHBzaUc3a2QrWU82UVdRV2crL2RUa0tjY0FF?=
 =?utf-8?B?V01KbFhzSmVvUFpLRFRzeFVBVVhNQ1h1WGJSdHZqUnYybmF6U3Zpd2JNRVVY?=
 =?utf-8?B?RlZyQm9JV2R2VENCQUhTU1Y2Vm4vRXQxdVY5MXVHV1VWd25WTXg5TzFCaElq?=
 =?utf-8?B?TFJieUQ4dGZPbWpDalc0T1pVeFp2dXBRTm96RCtTd3hqSU9vak1ENlVFWjN6?=
 =?utf-8?B?anVoVXFkM210dUg0V2dkTHNTUm8vQkJDNDlwL3RmS3hxUXhEKzZzcDFlNVor?=
 =?utf-8?B?YW9EcVJjTWhIOGMyNmhGNzdZQmZiL3dtZUVRTGYxdnVnQzNWTDdmeHBNOVVS?=
 =?utf-8?B?Y0xFRlVmcng2cmIrR05Ia2VJdS9rUTU4RHBxZldwbHhoOHc5UEJXTUxpR0Nl?=
 =?utf-8?B?OGgyMXpvUUZZdkxoYWJZVFl6RVg4MjViMFNPTTdYcTY4WDM2ZlFwaXhNeFRq?=
 =?utf-8?B?eXE1anhGL2JlMGUvR1FhNGpYNElKU2Nuclk0cXN1VTNqak0vMXAyZFBZZ0hZ?=
 =?utf-8?B?SnF0eHZMMlhDdzhzaWYyL1ZndDZtVkk4d2F6dXRENkRZemRBbzAwaTB6N0lW?=
 =?utf-8?B?SU1IRENFYmR0OE9RdTRHVDVGTzkrM09DUnJsd0dSTnNUbnR5VWpaUlUvdU9Z?=
 =?utf-8?B?WnhtM0NEaWkrVURlSERaZ0FGT3h6dmtXbnNXL293RWtNSHNTczFMSkh1ZzdG?=
 =?utf-8?B?S3NEMVc1RDhTM3hYQ2xmdlJ5R0tGcjJFN3NiZk42S3VlV0txUnBFaFFxNzZl?=
 =?utf-8?B?UHkxK0plYk1YOVBXTlBneHl2ay9WVjZJVWg0a1FvYlZjY0FPM2l4WG5GSWFa?=
 =?utf-8?Q?KFO2r5ES?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T20wQVpRVDB2LzBjRWN2Q3pLT2FlSG91SjlOSnIyb2JuRXBqNjdNYWgyWjNt?=
 =?utf-8?B?NGZ4U1pYWG00cUxEb29YM056NUNheFN4QTZEcElQaUNSMzk0N0RKYkozQ0RM?=
 =?utf-8?B?OEs0YXZSWDhzQ2Z5ek5TMm1HaG9rcnNTZEd2RmpNMmdMbjFCdWpSZDJuTy9V?=
 =?utf-8?B?M25YOGlGWFpGWVArQTVjQmVScS9qSzhvL3ZmdDB2ZkVJcGRDVmYvZUN6Zm9p?=
 =?utf-8?B?c1NzUnBYeERhWVE2ZWxtUXJJdzMremp0V2RvZUt2dWtwSGU4SG9MYXNMcFN5?=
 =?utf-8?B?RGRLMitVZkNnNDVnOGx0YTdmeXU5YVJxYkNGNWFYRHA3QlJLdzNXYzdtRGls?=
 =?utf-8?B?L2xsTlE1SldKaUNDd1dlRThCbldiN1FwZ1dIMURuVmV6TTdoSlZKQnNvS3d0?=
 =?utf-8?B?QU1PM1IrT2krSGkzL3k3dUtkeDkzYy84VjA3bGpFWVFJTVEyZnhjWTYrK1VV?=
 =?utf-8?B?MmU1SVJoRDk3OGc5dVk5QStUNXZXUDlPL1hKSk5VclRHeUdjMnpsRi9oMGV4?=
 =?utf-8?B?Q0pYOUg3NG9xVVYzREtlZ2piTmZiS1ZvYitNekI1YlVnTlpHNVZNcTY5eVNG?=
 =?utf-8?B?ZXpuWVdhcDdPMGovLytXc2cwOVY5WEFxSDNRbExqeFdxZlcyVkwxbDI0V1R2?=
 =?utf-8?B?RVFPU2pwalA2ay9RcEdhZkN6ejY0RnMyQWgxS2FZZ1VNejF3OFd4cHpVeHlV?=
 =?utf-8?B?RjRpNWtpR3RDOEh5T3E0dTlKSTFBYzlYbllVNWhqUy9nQWU5UFU2U29qdmtU?=
 =?utf-8?B?a1krbDBQNi9VVEVZNVpnb1pkYlVsbmZ0Rk84VVJ4Q0t2cnIxWm9VQnIxeG50?=
 =?utf-8?B?WHFwbmhtZGluTzY1dithYVQwTWJsRW91K09TYVVHWFRteTJ6SlBtZHQ5cGVE?=
 =?utf-8?B?dHZOU1BsemZ3cUFIZ2J2SHpzZ2tTU2hmUlFZMmhNQVpIVEF3SU9mUzZaN3Yv?=
 =?utf-8?B?MTdTZGZxYldDU1hhQkt2cDJiRThYVUIvUXJtN05hdHAySEhDcUFGaEh5dStF?=
 =?utf-8?B?aFlYY3BrL2xKRGhoZWg1NEpuejRuYk5mbHQrOW5Sbm1RY3JNVElmQ3Z4c2Jo?=
 =?utf-8?B?UTNhc0R2WlVadG9GekpFWVhmSytFTEVWVTdUS3JacVZOS21CWnFSRjNUdWg1?=
 =?utf-8?B?aTcvTEppYThsTGozL1dhbDVDWWxpOEF4TkNaQ0Y2S0k4OHRLTzRWN1NRLzB5?=
 =?utf-8?B?SW51MVNiVmREWW9VQ1phcmZoZytkWUZINHJVVTJ3QjE0MW91c1FjdXdwcDlU?=
 =?utf-8?B?VVg0WUE4OW1pTmtlcVV6KytqaUEyc3FwNWJ4OUFkZ0pqank1S1ZRNThRMmxE?=
 =?utf-8?B?SU4vMzZ2R0ptUEdKTE90VFlmYzUvMzJTNWVMN0dZR0RNeFhvcStjazR4YmVK?=
 =?utf-8?B?N25uaVJ3MmwwRmNTTHRUdW5RbW5MMU9TT0xNeE9uZkIxWU10bnFNRTVyanJo?=
 =?utf-8?B?ZUJTMGM0bmtSeWlQZkxvSGxoSVcvbjM3dzlPQXo1T2V4VTJqYWkxcldnbkpJ?=
 =?utf-8?B?dnhHV050S21hSnRoMHFpZVIySWJnaitSakt3VmdJSVhaWlJRbXVzb0xoK1E5?=
 =?utf-8?B?VDRZVG5KRUVodko5NjIrblo3UFZ1Z29FdEhXaElNNkVHWEM2bCtucE9BSUxY?=
 =?utf-8?B?ZWFlVGpsbnJQaGdCdSt5c1JiUGdZY1kxd3hWREI4UDdCcFF1TkE5aU5WUkUz?=
 =?utf-8?B?ZWJja1hTN1RtNUdlWFBXS2FlTVI1d2h2RmVXWHBXVlB3QnlEdlkzek1VYXVt?=
 =?utf-8?B?LytpcXV3NjdZaHhLNHFnQWRTMVRxTlkxbnFjZVp1STJ1cXIrbno1Sk5vUXVy?=
 =?utf-8?B?WEIzYlhpNjB3cUZ2TU9ubzFaTVB4YUc3anY4ZlpMUGxPQmlEZTVrbW9vS0xq?=
 =?utf-8?B?TTU3MnBCS0NmNkgvTS8wMnA5bkVYSFF1cm16dXd3WE01SXFMbXRBRnFNcDN0?=
 =?utf-8?Q?MV32tusjB9Y=3D?=
X-OriginatorOrg: sct-15-20-9412-6-msonline-outlook-c31bb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: ec88078d-b1f3-494b-d845-08df59e8c0c8
X-MS-Exchange-CrossTenant-AuthSource: DU0P195MB2144.EURP195.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:47:12.3073
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP195MB2940

Hi,

My USB headset dongle occasionally disappears during operation
or fails to enumerate on boot. Replugging it usually fixes this.

Hardware:
   ASUS TUF GAMING B550M-PLUS WIFI II
   AMD xHCI controller (1022:43ee, 0000:02:00.0)
   Razer Barracuda X 2.4 (1532:0552), connected directly via USB-C

I tried working around this by setting:

     xhci_hcd.quirks=0x10000000000

With this parameter, I have encountered a hang on both
7.1.8-1~bpo13+1 and 7.3.4-1~bpo13+1 from Debian backports.

The device enumerates, but a subsequent reset fails with:

     usb 1-2: device descriptor read/64, error -71
     usb 1-2: Device not responding to setup address.
     usb 1-2: device not accepting address 5, error -71
     usb 1-2: WARN: invalid context state for evaluate context command.
     xhci_hcd 0000:02:00.0: ERROR unknown event type 2

The reset worker gets stuck in D state. Stack trace on 7.3.4:

     xhci_setup_device+0x1bb/0x610 [xhci_hcd]
     hub_port_init+0x355/0xdf0 [usbcore]
     usb_reset_and_verify_device+0x1ae/0x480 [usbcore]
     usb_reset_device+0x14a/0x2e0 [usbcore]
     __usb_queue_reset_device+0x39/0x60 [usbcore]
     process_one_work+0x1cd/0x3c0
     worker_thread+0x1af/0x320
     kthread+0xe5/0x120
     ret_from_fork+0x2bc/0x350
     ret_from_fork_asm+0x1a/0x30

On 7.1.8 the worker was still blocked after more than 20 minutes.

lsusb hangs, as does reading the product attribute of 1-2
in sysfs (in product_show()). Replugging no longer works.
Rebooting also hangs, requiring a REISUB.

I removed the quirk and rebooted into 7.3.4. The device
failed to enumerate during boot:

     [    1.976273] usb 1-2: new full-speed USB device number 2 using 
xhci_hcd
     [    2.188312] usb 1-2: device descriptor read/64, error -71
     [    2.476312] usb 1-2: device descriptor read/64, error -71
     [    2.764272] usb 1-2: new full-speed USB device number 3 using 
xhci_hcd
     [    2.976313] usb 1-2: device descriptor read/64, error -71
     [    3.264312] usb 1-2: device descriptor read/64, error -71
     [    3.824272] usb 1-2: new full-speed USB device number 4 using 
xhci_hcd
     [    3.851019] usb 1-2: Device not responding to setup address.
     [    4.079020] usb 1-2: Device not responding to setup address.
     [    4.284274] usb 1-2: device not accepting address 4, error -71
     [    4.284376] usb 1-2: WARN: invalid context state for evaluate 
context command.
     [    4.468274] usb 1-2: new full-speed USB device number 5 using 
xhci_hcd
     [    4.495022] usb 1-2: Device not responding to setup address.
     [    4.723020] usb 1-2: Device not responding to setup address.
     [    4.924274] usb 1-2: device not accepting address 5, error -71
     [    4.924373] usb 1-2: WARN: invalid context state for evaluate 
context command.

Other devices on the controller enumerated normally afterwards.
Replugging the dongle worked:

     [  189.790964] usb 1-2: new full-speed USB device number 9 using 
xhci_hcd
     [  190.014676] usb 1-2: New USB device found, idVendor=1532, 
idProduct=0552, bcdDevice= 0.01
     [  190.035671] usb 1-2: Product: Razer Barracuda X 2.4

The audio device is working again. So far I have only
encountered the hang with the quirk enabled.

I have collected full kernel logs, PCI dumps, kernel configs
and stack traces. Let me know what you need.

Regards,
Markus Lindner
