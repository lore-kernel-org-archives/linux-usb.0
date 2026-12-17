Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797497691;
	b=dF+tTxn/Aw8XokGBwaeBLmREgK6OV81zPR900EyIzrW7xvsq5H4kaR6mSzvfMozgHhU5
	 EQZBLw6Sb6juwW2Tz3k6ZrQnbLCQQ8ameqgIT+Ff64HgeC3QesqrzIiILW0NI8lDJi7dC
	 YMz7pJAwYxHrgeV8krjiT2KEJOg7MTvdf3o0aeguN9MzVyjKWQgrRKbVhyBzowgZvwtF6
	 qp0IPWPYIwvkT+gqBKtmtxkf6QlVERCg2sJpTGlSwHUiC/5mwDNgD2KTmKS4SutAr4AUJ
	 GupUFB74Zc0XZ6ufNfziZwamk4Q91GvULUFLNjWVaQKRHZmJrfTBdUcvo7vkfjNhXMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497691;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=ZqiwdtyabbYX7DwdsXEJCPUV8cueXXHgLty10jm21IQ=;
	b=nnENRwFfznTIP2KmDao4+8z+D6Upt3syUv43CezWm8aF1JSpXajLHq6GK/XN64km21qx
	 UoDsfR7kB/78WiK7gxXHEi0aopEYt80IDnjP8MxOjOILq5DtIblqFJMpmbfKAYcz8Fgsg
	 SsTJKXhgsNY0Fxa+NgUbW9R9ANhrSoKyznpFTEqgo3wlcPcpqJQ/N6IwGx4OYPMwUp6ff
	 u3woDjz7BazJ/tjTXNb50JcL6KwV+UvRxSYNwVnj5yTbBUNrs4+yAe+JccBNFH/oHWbDJ
	 XhI+3h2Bfo4AcjTQ+R0vMLCTM1Y7k85nuNmzADpdOJA/L34U6s4t0qco/3HDnYLx0PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=V6CY6JMN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.70
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11012070.outbound.protection.outlook.com [40.107.75.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90544606A680;
	Thu, 17 Dec 2026 08:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90544606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=V6CY6JMN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IdYQwOp3G8Dg6aaRAIVn/4+Q5iUt88sTZyuT6uct6NiGb7RahRRtKANlMJX8RQ/uYAra6vhxODWt5cPQylpCTMnqxZZD9zFtnxlJ06WJt+49vJqyLpg0lVRmkuukarOvisdl3yYODRD54XmyCej2vtBhBOW1CZXRLU5A/YpCoCJJiCr4v+GHBg7SJ7zaGW7LWRW66fbdaIdWh6ToVNaQSfgS+m9wdLpUqp73h00kfHBMPfUsfselHDKQ6ShT8TfBHyfQ8hjxyemePnMSkLi2A3xui28zXF0sF+nbUTPXYxXk431MjiyereuxswKD3dbUOYy35Pw4+Xox4ykyTm523g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZqiwdtyabbYX7DwdsXEJCPUV8cueXXHgLty10jm21IQ=;
 b=uNkp90TcEZQYTAk8lijAtiP0r7a5wgmE61NVTccrIado8rhGMK/BkAiVzTr2KQIj0PK14Z/uGpHB3DEy8CIgDhig8DKwpNyX+lBcdFQaPYk7g6EU++HpIQIAFNQnUKi911ZeJfhFqyCiA0RqZyZuRUEpnn31zAc7t5GQEcm7qQrN90LERyGxdyJyf2dbzCOyp81mIE8bD4QnlUj6Nx44M+Y0bb5KJf/2ufUDGImwiw7kFm9sNk4rhHJs9OzfnX2C575h2s24myvP3pJAHUBUT7+D4VzndB7GKSu1ry+kkxE/f/Z+1r47Cfyv1Ox/aX+dntO7UrrTHS3ZkCySi96jOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZqiwdtyabbYX7DwdsXEJCPUV8cueXXHgLty10jm21IQ=;
 b=V6CY6JMNM9ZGYp846vbXH9yYa8PUvXMVOCAsAk/ilRq2GaNV8Us+sXf4xQKRdYKkv74nAfzXE47C2J9ZIPaObnCDrTOAprkZyqR+zJ7dO8QUV2UpGpfdONq0k5NJVATc46Jx7lHEWfi0fbPyw6zl7qqVVLp77zL7xWy0VCsfZ3M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by TYZPR01MB4428.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 17 Dec 2026 08:54:45 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:54:45 +0000
Date: Fri, 18 Dec 2026 00:54:35 +0800
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
Message-ID: <ayQTy4qdLm1VtWVY@moxa-ThinkCentre-M90t>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
 <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
X-ClientProxiedBy: TPYP295CA0034.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::14) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|TYZPR01MB4428:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6e2bda31-e040-4eea-8176-6ebeb30ac5fa
request-id: a9f3c417-ab1c-4f29-b2ed-08df5c1b65bf
X-MS-Office365-Filtering-Correlation-Id: a9f3c417-ab1c-4f29-b2ed-08df5c1b65bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|52116014|10067099003|38350700014|4143699003|56012099006|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	i7vvMWw4BtqBlCsPZaQlifacYhz8n3D711CCuk5RfbygGTdf/eD2sjGMa8Y3re3yqFkKeo6MMIeyqdo08Wkj+GdhKTUqIsmxHsUDB6tylOaHsHNrcyuj2Gz9XYd/sGCrqOTLxLMz5LLcAeSf1Ns34SkdySKZnjRyAtEnLTkVd0LplAYoEhi2pawAXUv1bjD364XVpP44a4+5/iHb2Q1FlKnvRSIvbdPD20dV1SSr+5aEY2W2X6tORvF4YocngHNMUxtlTOjE6ZaPs3Qa2FS4lCSQY6TOad6ilahUneCHnq02DyNbPCi4RaJGwjmrJjRoOf062LfieWQnS8hSgruKFUPFsTaQsv35afbgsEenr3ysUihl4HjvWP97S34+vx6wvEbqkIXh7JyRNSX2QBjlVoYV/ez1TxCiZzVGFa/b5S2b+l35no3Ar+ZUAwlL2lELgxD9YnKj8j0EFmS/aFZ1WaGP+7pOx5La4KJi/vbpVJUfsXadou+rHZcM4kV6XMNg/v92YPmWTRMpjPTyV8eMyGeYeV0u++LekoryJcYxR87S4Nft0V+cwTJnyUmFM+rA7ZNO1At0NQPr3gklNZLKUrAWKUWGFslt73/7jXBLbMaCDTJKRq5IHqOp+4RLZ6IZoS1z13BobEL99AS1RkkgYcstVrwow3kmquCJflch7WwSexD2Q4NVFlrj/0MIWjLaWgYAFzq8gdSyeCc2ah9cAgecW183AQ8hj3kMSpZ0zgQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(10067099003)(38350700014)(4143699003)(56012099006)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y0O9WOF1MCPFd0pN1lFlGTDgujAfhJmATApqxxCG/RwHHFzw9lc5yZ0IX/iL?=
 =?us-ascii?Q?hGlIzZI3Zne+QTMQHm3QMAYJv5rprIo4Y6g7YJGqJFU7m4j3ojn+WaQX6ZDe?=
 =?us-ascii?Q?b1T9BvtyM0OFPhiBzI+hFYJ485GjBrmuAjvEX3dQh/AJGCXsSPku05rXeXdx?=
 =?us-ascii?Q?ycUXoFyiKji2ItXxg3DXNztM1uV5UeapxXlugXllyFlZ7gP1xA04fVSOMO+8?=
 =?us-ascii?Q?Wi5MgFC0ACqf8sf7oCuy5TNuz/4I7E064K8uULqaSU7GWpn1cJdMsrhAT0wq?=
 =?us-ascii?Q?Fs9SSc1BRc+gT/NE8kuF+uXfmQnDfN5iqNXz4WFVLdBG/Q6DcRz5HEHQ7+QA?=
 =?us-ascii?Q?Etxe7PcQw0RItm6N1ZWzI4JjDVPedtkIyBlvDgT4ayb0fhMQBcNyjOn4+6KN?=
 =?us-ascii?Q?itgEIQKanDmPdJRWQBh415Mf/hOwD46B66u2EDCsRIR6TWT2Lxvu8ZlF1alU?=
 =?us-ascii?Q?2Gyt37p2u/4UY078fmowOCtbuxOVBpcHWaM2yISj5SZGwi1Ao21cAuU3Qps3?=
 =?us-ascii?Q?aYL0Gn8xX1INJgT/ktu653tQS9AigTPQlPT3aBSs5YkJgyMGJWdPzgJLJu9/?=
 =?us-ascii?Q?2FdtQres4rBKe8SfCeIsnnwIs+o6g45hMzRCYxEJl/4n2extXLH5ZnSGrdcO?=
 =?us-ascii?Q?yoBb/JLyWpy7a2NtsX/ySD5iCWOVRqG5PUHn9m/GvrxUR31A46rRVDXd5HWH?=
 =?us-ascii?Q?9J1ApeRiig9dKtQTVSJqQ9dFMGCYE1VjRnv/YnRU8BrTi5492UjSngkdVKd0?=
 =?us-ascii?Q?yy16nMXR/9BoCHpnd7NyNdiGLXIRVaZOFGwCbHSoflRwZ69SgMKHk8CFTFI8?=
 =?us-ascii?Q?o++qzP0bkMBPqWLPhKM1QLrsT/6QVJzhbVp68Jqewcf0/pi1FhRo1W4+S46T?=
 =?us-ascii?Q?yCMWi/Jo1kuYfEMRhgBRpgmv6rpCxNNOb/FT6AoNWvhCZ6CdgX23M7SuSz4F?=
 =?us-ascii?Q?FEg65QzOU8b+P9bl/tOgxMxsIqF17T9O/EGStF94ATyRc8I/5cki3gZXPMrv?=
 =?us-ascii?Q?1hG/yPGKwRimWd93OrabHXZ67Jgt6ZEgP42GUjqxqeYPonNsAx42ITrULibK?=
 =?us-ascii?Q?jZYlEiOgTan/VxnhxVIF65nj6DffW/eEiuehvS1WmiFKHcpWrdfoG2XUj9ht?=
 =?us-ascii?Q?hfHVZTrSe7GSQunDbj57ONHBTGKGen8HKPMjq5A7pSR0xIQ6s3Ud1Mqnb6ju?=
 =?us-ascii?Q?tjzguLGbLaKEX1cPLBsDNrTczWhF0WPZjuK62QyLM9CVf4adywwRQBhjLjIu?=
 =?us-ascii?Q?HbLem9m14P7gcWNjp14cAuAY4qTfiKGHX2/ACRo8rTp4h3irsDA3UIGxv4lU?=
 =?us-ascii?Q?F5ufrs+n4ke0ekrkdOFdb7YIJRyFAU/8BT4kJ1ZW6Fx0Lf/wbcEZeLhXrRAf?=
 =?us-ascii?Q?Xf9i1fdHL2svVw3X6V3WEab31zlaFFxEjcZwUR9s8ZIY8II34V2gfvd8WjA/?=
 =?us-ascii?Q?FqHI4LupI0Dwzw8vAeMj8gv5CSp/IN4ZQfUvY+Qk9JIfLq6kCoxb4/2671Ik?=
 =?us-ascii?Q?eAsXYmLecoFy7EqxPf2+RXZDyfsH0O/UpWsgomHJrOtC9p2J2zkjKahkH2K2?=
 =?us-ascii?Q?KQoEAiKYLkAi/u17TyG+1E1/V1uc24U59F9ydsKI44/51bXsJEZOoEkScOOy?=
 =?us-ascii?Q?pdFjZDXlisFahUhiDGGEIdZYkV4asAOGMQ+oEZKVqLKw+rYdEg1uTaHXzN/B?=
 =?us-ascii?Q?/AvbYNbVAepWVqJEa6mKGTg5KqFY7aGZW7IpL5V7pYpzE0SmOcRR57H/4XEn?=
 =?us-ascii?Q?8y9bEe3Keun5K9+aoiiMUHn596TJ7LE=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9f3c417-ab1c-4f29-b2ed-08df5c1b65bf
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:54:45.1995
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rur3ya1llEo2D9Xd5s1CImSyNtQgFGOarmEQwLXlJlPMp0VBKkmxDMVJROJRekPUroYguCTiWoGnm/XI8fcg18m6IaNpej0C3EDGvhCHmk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB4428

On Wed, Dec 16, 2026 at 01:17:27PM +0100, Oliver Neukum wrote:
> On 16.12.26 18:00, Crescent Hsieh wrote:
> 
> > @@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
> >   static bool mxuport_tx_empty(struct usb_serial_port *port)
> >   {
> >   	struct usb_serial *serial = port->serial;
> > -	bool is_empty = true;
> > +	u8 buf[sizeof(u32)];
> 
> Hi,
> 
> I am sorry, but this is ridiculous. Just use an u32.
> Sometimes a simple cast where you need it is the correct solution.

Thanks for pointing that out, I'll use __be32 since the firmware sends
the value in big-endian order.

---
Sincerely,
Crescent Hsieh
