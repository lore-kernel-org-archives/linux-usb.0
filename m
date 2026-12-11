Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977726;
	b=4JeKJEuKyISZwE3WLuR6ZQyV/7TlgMezzI6zEApRyYAN+PPKgG0fh/dS0pbTc3laEHjp
	 nQDd7ZY7F+OvhkknHTLaPeslHxIzSZB6o4/R+kmL7Tmr8bsmo4bwDZNMBsQBXqztd4YV5
	 0UMYMBOHuYUycdarfTHJC+0sX0iFcYnXuacfP0tes9zBykxAtdckFCcaqc3s0W1tdKd+e
	 bR7r9cwxtX/kpVvOIhyYOOnwvqyXG4lwBiUQ0oEK+lKKvdA8JYcMSYMggRR04vPYq4iqe
	 UwXwed5hvA2xQtoB3QyzQgJZAT4ptnCoaZ0xW+kwe2fklzRbLL7Y1b9xg30H3RRYUMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977726;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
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
	bh=BC+0TJH4fuQxIw/M+0aGw7SUILQXB4PD+i0vWrIVNWU=;
	b=U8CBGU6TQPYVmu9ZFPE5wSo8E9H8jWd8AI3s89SoFkLgskSdEnxpD18GA0vBZvOfc1hr
	 CDoLuy0vFrLmFA0mWPx8IpmDvozgTQjSLygcTpwfY1/UrFUGxO2JMHFIZaTsLUPxDpE1r
	 zY48j7bt9hlN74VMyWqJW6Z4Hss1DuuNwKvC4mQkSySn4A3TCL0s3LAij2X53Ndt6+43N
	 LQ2R9DtPli4iMW2RV6iXZ/45BmuIH1mIxs1l8BbIDqI3zulRJuTzS8oiTb2w+VsIMwj5Z
	 w1cZf+gryDSunYl/LZ2VXdFASw6ZCHn4GWcYU1J0FNAYrYWT0oXYISgMpZFUCZJZv9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=BdUnHtz6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.14
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazolkn19011014.outbound.protection.outlook.com [52.103.66.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689DB606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=BdUnHtz6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zEegvKBPgBC9dhVdYq9+3EBQqaexIAQVBbk0+5csGnZKRuujgpbLaLrGfxVFSPBDGVqULQfvm5MQWi2BkdGS8hbHKTI28Tg3FrbhnWd2FtkcjvZbastFda9WPo1fy3Q1JX7q2QgLvm3N7bXsTo2xUdt1NsVCrkzC2r4hu9fME90BcnttbcGXrxJg9wJKCwFu/KI8S7WVhVXCpaoy6O3XwPtvw6vb6W050VxwrHvUszx2zawIn1yUxklS37X+I6K49v2aF+NIJJfVmBvzzME9vwL55a8+GrYpIKtw7T1+xU6HwsKRy10+HQIFWfHsspoCaG9Xqiml/ijg8dD73qSxow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BC+0TJH4fuQxIw/M+0aGw7SUILQXB4PD+i0vWrIVNWU=;
 b=sQ7nPmOAqEYfV66GyD3DhSrv8lHaNBd+rcxr3vYGbcJNCJfIkp8dErogqQXXO3F//LlhsYUa+bPiscu6ckSDSGAzKrs6u8ALPQL9HIZsaJClVY7pnmo5jxfzGzF5ht1cRCvjh9shOP01rA4BfcqrHerAyTXV6KDdMe+XfKwSuVmv8BYFjEiMUH9pUTV8cfG7HWwdX9mBIlHDLghlFA73q4EuMlN8779GMFaE8EekYX7aZwy1oa0SR9bgOiJhBVxNSLhzEDIVYuHv3MRDaHIchyLiWNWlGXv57gWQficRf4v5XtVMzZjseDbPSo68kC6zbTlhkrThSf3Uugyb5rV9EA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BC+0TJH4fuQxIw/M+0aGw7SUILQXB4PD+i0vWrIVNWU=;
 b=BdUnHtz6s411Yq+ZBaI4QD9M/jnDwd3pPmiPWEKA/LbQ5FXUtbZ0HxT6m0+iCcOFTPVhDJrk8z26WtvBBdmivfAIznhhkZ6xpgkjtcEcy9zUq0xs43t57PE1lsOlNHxNmqBNg2hZSrn7BjMDGAY0j30hWF2UhHCVmjTVWC50FqUqPo+ZwHnANV0WZSgdhLgQE8r/53DPhT7ORUBCzu5ntD7LYcLZfX7CuTlgD/566eTIb07YoHF99EkJGAFWhcpJp1WpAe+ZuHJUWgUBlqTNJzLgW1XNbgIyImmp+wEXuzEXIMCxyayG6EQE4cAytisEUKg0KD2zgv/AfvSDRQB3Pw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB17370.jpnprd01.prod.outlook.com
 (2603:1096:604:43a::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:28:40 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:28:40 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: devnull+malcmacd.gmail.com@kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Malcolm Macdonald <malcmacd@gmail.com>,
	Keisuke Tsukuda <tkdkei@outlook.jp>
Subject: Re: [PATCH 1/2] usb: dwc2: gadget: NAK OUT endpoints that have no request queued
Date: Fri, 11 Dec 2026 17:28:22 +0900
Message-ID:
 <OS7PR01MB1436356DD4F28AA1FE344CFDDBB532@OS7PR01MB14363.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-1-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-1-1568b806b095@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DM6PR11CA0010.namprd11.prod.outlook.com
 (2603:10b6:5:190::25) To OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11)
X-Microsoft-Original-Message-ID: <20261211082823.31880-1-tkdkei@outlook.jp>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS7PR01MB14363:EE_|OS7PR01MB17370:EE_
X-MS-Office365-Filtering-Correlation-Id: 77e7a26e-129b-476e-fd39-08df5760c224
X-MS-Exchange-SLBlob-MailProps:
	Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CI1OIATughanoefIJMFNuJCi8jMRFFpc31hpQH4Hcj2ofBHCKGYUF9lFt0qD+1n7rFYMNNnRCQ/0hNXjOUKXuDE8yfm4lCfzikQ1FR8l15GLNik7vibdV83Fq6EI5edXDi8zrCVQPFBNswcfV3IWexnI51/N0YL+0hsbZo3TutwbBYjJM+FAel7apiAOlsjSiPps6GqE66391rgAMJ3mUtrIGlbnWj77zefjOx0UUc13pBZJMG9pGyL4QGtmXeWMBayQU1Y09KiL9XI15WcM0pGtU45AnuaOm+t2C3jUCMBFO+GdMPEucauWNgbBXYiul0+qnH+yYt8vut2ET5h4YgeVmnhSO0Pcsqxp+Ukxx9aG/Rptss5WdaoPSarF9SZc35ijg6uiU5ZjXXQs46sKPd+9V6GhByylAg8fkNL5c5sJWlq6LnyoagdH8lcbOYF03YaGIVzkRHD53GSTJ1L0z2CVKBTjDl2K0H7xaVEV+jwmAMvF9Lp88Z6jXYr1LmL9iKllVsc1fcU1pN6IuwNP8WB176yI04/zhGSq45OWVy8hUg2CkmTE/pwRyxNpG5Xg28XnWGSkAHCgQgIXyQFpy1dLL5cxGorxZ79JrReEsuG1SYMm0s2PODTJArh0otoaFnS4G5Z+mjEjWtz6q1goB0T2UGpGf92bfgkIKw0z8FPOLryKWF3uP3BNsI1KZwNl8CcHb0ROYJZVk2bRXMyIf1MX+EEhAxQkqPOcm/PlSZboI=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|260925184616899003|12121999013|24021099003|25031999004|23021999003|15080799012|55001999006|4140399003|19110799012|8060799015|25010399006|3412199025|440099028|26104999009|52005399003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?qHEW+3GvsBQnhDfORvd2ScsMR3LS6WH10TvIClST3iCnGBcfc+bYHaVIdzxx?=
 =?us-ascii?Q?mr12iCCw58EBXkI7DW/YVxVKJyprHnFcz/WqjDtU/VjSYjrJ5cNdcJ2LV3Ew?=
 =?us-ascii?Q?efXAL7sqjFNeevsb6pTtJ8DmBq2aoIzR+kRF9IYr11V7cf28CCAlHkUL7xAR?=
 =?us-ascii?Q?y1szGkIlhVofui2qqnGId85C7SLUOSuaP2G58xQpnX/8mrWP1pl/4gJiYkUy?=
 =?us-ascii?Q?Ip9IyYhtvNolIuZtgY/7F9Zo56plCTdByujwjl+1r9UDUHg+gPLdgVYW8Z0a?=
 =?us-ascii?Q?F+1g5PvdVaNs42C3euS9tfh5pV9g6cHliwj5K13PM5BtnZ80MPxa8hkSWRuC?=
 =?us-ascii?Q?dYozbe/jssU8ur2Qxrbzxz8YuhUhE4MnNHLfzsdckUp2Fe+95UjVpLTklVEc?=
 =?us-ascii?Q?/M5UpPBOI8deSXQJqUeFEAtfO7y6GlBtlvEmHm2R1lTL1Hi3OIfnnXgscNDc?=
 =?us-ascii?Q?B6JUYTC61cp+fiIlDt1mpM42qkVydtegwCZkN81A0sDHwkgx55TLnPtbDUmu?=
 =?us-ascii?Q?cmR2gTg/Mso4ojh8yPSaeLvV10Rg/bJtvNTwmNnmb6leXy++ydKEPK8QCq8p?=
 =?us-ascii?Q?LPGB9ozQVPwdTrsy//QBPZHZ/oA5LfpaMyrKrr5erqYualf/vKZMLXFj5vRf?=
 =?us-ascii?Q?QV61UIfCH60V4X0/MaLOyOZXbNtibp6XTIc3Hjuitgy4FQCQCHfpZfs+5yyJ?=
 =?us-ascii?Q?zKtfdYT+vaTQhcJW9era/i8yyCl4HDtdkQWPfYt0yEunsqzx3Aq4qR3W4PLw?=
 =?us-ascii?Q?F/W18HInlpLo2EGgaoMXKhpRVl7PTYY2005UHwryFS3O+EEBWtKID6u6wRaF?=
 =?us-ascii?Q?QENyfm+qru1J0TYUkpJa25QUYVms773zv4J2iQeU9t/2BqfoPAe2iVYtthc9?=
 =?us-ascii?Q?ZqjkxDGVrNu2Zq2cLg+qZXGVCVwG8jUgE5C8HUKt+vokD8DmyJMC1OVVe2VQ?=
 =?us-ascii?Q?Hzf6GvOHFkZcO3qJwsUtIcSPOnysLVeVVgqzCV38cC4nS1QfSgXWgIhIu4Bn?=
 =?us-ascii?Q?CMXmT/tottFVgnwmIudjwW7pgvvGbL8rtYct3gztTaHJxF4bgyNYy6MxWeS5?=
 =?us-ascii?Q?Mxi6pRVE?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HzCDfiL4zteXOHHZsR7yZBMV2kLWlMv9JuCqHcVBp2xv73uq/Ek7nZJLBw9J?=
 =?us-ascii?Q?QUu0ixKj3ypVfKK60bnwHvrN7Wwzi+beNtcsKe92dF8iXweWKCtZd83kTm5n?=
 =?us-ascii?Q?64CKeFJtW9NP6DKAErmo2K4NnZ2eJ6O9tXy4O9eK6xRAluGjBZVGt/VvVo3h?=
 =?us-ascii?Q?5gFtcf4juxOHthbcYJFdMa85HjXKyD9LdV4+BvoBQ6xjZ6p24FNVJ5/YsW0Z?=
 =?us-ascii?Q?YJ4Hs2rJUY0kl1KK3lKrcX9odCGek2IYEzEuZJBIwKUkVy8jZWJPPtK2J46T?=
 =?us-ascii?Q?6EPFPOLgvE15Kvi1snLoMof7SQqLTcAUU8tuoWxDopPevgSRXfeOFNsLTEtE?=
 =?us-ascii?Q?W6FvijInqw3R6gIq0yo5jHQ7x83SR5cvwqPOZb5BHrP6NCCkVkEfZXSCq7Wv?=
 =?us-ascii?Q?90Uc9CEe52zzo/MWXZ8GGMmEb8mlzeWQ7UDRRLdcRO/LEtaFlqMM+bMyzifD?=
 =?us-ascii?Q?2OLicJMzbyAj8cFiCOVjCg9WplxCLBVMmj9WSQtPhqrIx1lqBzYWMFuLk9+J?=
 =?us-ascii?Q?0tLHbqGfr2WJIXEZREhTtEIK3NXbn5ZDtLaBz0WegTQN1r0OHhC2du9Bn8Xj?=
 =?us-ascii?Q?tsIgsVD+rAnkMZqdbQ+SsfkAAbSvF0ybCwvXYYWzRljchLwa+PwjUEgOCy69?=
 =?us-ascii?Q?6pLo48mWVDXwkaruxqLDRyBugd0yFBI8TYSEGsJbl8ds+uoLgVkq0IwNYXh8?=
 =?us-ascii?Q?cQSLYORsrK2KhIFCp8NxD/wtJ3lipeo1r9QShNmwslKdkwWNjew/ZkR6LY43?=
 =?us-ascii?Q?GsdGjhHlZ0lrX2kPbnQ5XFI5ouarK0RC4wse8iOWvsLUjOlsSLI4qBLUinVe?=
 =?us-ascii?Q?6ZVjS4eYA5SxFE7XeZykzYJOklTwPIJQ6QB0PsVZZJJ/5m9w/FTSg5PPQ6ko?=
 =?us-ascii?Q?BoK8P+/q+H+HPJMyLLhA7OMciSBNSZJGlsPMzz0KKj9RtIVIMjIzR9rQ8/y3?=
 =?us-ascii?Q?WxYdTUQOLEBuOJ0m6FReRlP6PTHNh3veuulqCLT0auWs5tfMys+Dhho/nJP4?=
 =?us-ascii?Q?pa477ukLF7hoYT/zZnyDLC6gl6B6dt5zV7X8wa01vMa3brdpT8MuQxQHOVA9?=
 =?us-ascii?Q?LHxDKghLVDkoZ6nAAphzc6n/S9KvlDgs+glSaKo22mQd/VDrhoQk3BLnbJ0Z?=
 =?us-ascii?Q?ymd8Xez8K1NMDIuMP+Bpo5vw/tgu7UdN879ThkPxxWL+quw0ZXEp5zmUC5lb?=
 =?us-ascii?Q?o0B9XrrqFBT1ciiNHqI+zRo6Wno/+z1Wqf3xIo6UhffwRMChF08yRAXsDMYQ?=
 =?us-ascii?Q?Z/aqJFduftbFf+3anf0D8fxkgT8CdrPD5Eh0nhsTXNsak3ZdLLksI0znZHAx?=
 =?us-ascii?Q?Ay/t7fel1X5qgPEuI3BTbBX1rWV6J6DijYI+YMr9ZKh6xWck+25LFLAQrG0t?=
 =?us-ascii?Q?6Vjv5UV4ZVzem4rCuVKf0Bc1fm1N?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 77e7a26e-129b-476e-fd39-08df5760c224
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:28:40.1842
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17370

I tested this on a Raspberry Pi CM4 with the BCM2711 DWC2 gadget in
buffer DMA mode (g_dma=1, g_dma_desc=0) and g_cdc (ECM+ACM). The source
was Raspberry Pi's downstream rpi-6.18.y tree at 731e90c14fb8
(6.18.64-v8), not mainline or usb-next. The mailed v1 patch applies
cleanly to this tree (git apply --check).

I ran each configuration once: unpatched, patch 1/2 only, and patches
1/2 + 2/2. With /dev/ttyGS0 left unopened on the gadget, a one-byte
write attempt to the host ACM port timed out after five seconds in all
three runs. ECM ping was 5/5 before the attempt in each run. After the
attempt, it was 0/10 on the unpatched kernel, 10/10 with 1/2, and
10/10 with 1/2 + 2/2.

The CM4 reports dma_desc_enable=0, so I did not test descriptor DMA.

Tested-by: Keisuke Tsukuda <tkdkei@outlook.jp>
