Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797497567;
	b=A1tCHxccT73R3l+yUiZekjcp11Fvztp08F7aWv+9aZws9lmLal2myX0v/uZuNUfgnjqx
	 x2OnMbBGI8PYCFQlnSiD/pgywpbevskihoTDIAQJU184uZslzH6w+0fxJqjH+L+/HzMS/
	 7KyFhrA4dyc4npZMf4d5JQjEaTuenw6PG9cadwTfLEYFb1YEg3LZPYEnSZgD7zfvUvO0T
	 WzmMsEjzpEVQpHBBeOaYWMgtFZqESdBhajBYECzPr3dXEfAXKQxNdc1KjX9qx9dnWSQZ/
	 zNb5fGsxf8/Ql8gs/POmNUsW393S40PDtCmcKGXB3DLHmGYjgrK0XbK6tsrHkG8BAQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497567;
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
	bh=RkYZWcnGyPcJcJ8LCBFQJQIKFmQujNe0ZIneUitbe6o=;
	b=Fk0yVKfKG6hwBPLjV4aBjAynGrV7IPdUR0zfdmT+0OGEeWAYklMAwZD6zRD/+LRw4hIf
	 os2tQbK41X59wFfJA3TH9WBTwfn02IKiBArSq4Dyr8tl3HA5f8abV/9BSjoVozaQsoW5d
	 xyPxrzQqMh/0k0fnZmG9lZxYJegOz38or4RZIPHS414kzmrt0019uPet4X+T4MoKmuuSS
	 I4GS4VJk2gtlzxNodWZjo0dTRrdJKhkpIHHe/mMCnj/nCvDkhr+s19i0GlU2VFPxX2GCz
	 3hG0UE8Lqj1jZm0/UFrZ4LK1/B2xRLWsYLvI21fyD0211WiqMR89DnJOvP05QKHjb9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=moxa.com;
	spf=pass smtp.mailfrom=moxa.com;
	dkim=pass header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=aRH2XXDr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.51
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11013051.outbound.protection.outlook.com [52.101.127.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA42606A329;
	Thu, 17 Dec 2026 08:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA42606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=moxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=moxa.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=aRH2XXDr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WpVhrhFoCsWeDigIhfI429fyX6lqdsaD3ChIOY6avmQPqdT6+SWKatm5gZTXK5UaKbzO2JRdRvCK7j5SVRabuNKrdYtNGZNnkg+e6SaJIL3F+DN735Po3OA/0jmfPr2vwTGFsCxyUNSq86wNbeVlufHK3IT3WgCSn+6oFvDR2evJFxuJ5qu15xAn56TawoMLqgx3KvRrHa0hoF5v6c8/M5ODjYqaSCjN8T8h4dGsGNQJQ19MZOPF5iRVmFWLIfQBuKPNRwTPX2jjSRtBDcajKhP8mO+jnlBwQFmeX+86NMATSXUXx/Ax6LxRWXu4dcPLqmpBLFmXkvE4C7MSlWMZ7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RkYZWcnGyPcJcJ8LCBFQJQIKFmQujNe0ZIneUitbe6o=;
 b=iPsZJ7P8AeW7H/GGDMfl7nojjm5YuYrqTo3FBZ1Dvg+4gC3jCzWVkdfaIzmZ7IICLpnzngSckiPcFSYLo2vK9w/Nq6h95AQxYUUUyQIVg84jvYH8Syivlex5LZyIcFlyTEitw+Q/2dXFlKMw3Ao6JXes7lNYQv6/dnbnoSSj4kAteYJ9Fq2/cwzdj7JKrK/TT0UywDwTlFYDro0iq8f7lHkql26Mv42AAmtYGRlXuCZKA0R9dbhnCBsr/4kdeZR+QY5htjH2wPQap0Dq/fAemEwLwbHwszZgp5fJQjT/lK6CUgbxWPaSrG/OnYLrlc1BMvTlPPjjGnG/cQdXsDI5fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RkYZWcnGyPcJcJ8LCBFQJQIKFmQujNe0ZIneUitbe6o=;
 b=aRH2XXDr0nYHWmiJdaENw2ywcXTMh3s8eV3cnI8VbaYFV78ZvCUBBZT+Wab+gBUd266Z/flNJw8jLyiA83bj0BukyDQwDgXxEamRFk7x6H7M1ss8pheBi3KwCBbphW+NzXcHij2pq18LOr1UUHPCALjuDM4s6eZIKVuYpavHCmE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by SEZPR01MB5674.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 17 Dec 2026 08:52:43 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:52:43 +0000
Date: Fri, 18 Dec 2026 00:52:32 +0800
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fangping Cheng <FangpingFP.Cheng@moxa.com>,
	Epson Chiang <Epson.Chiang@moxa.com>,
	Eddie Lin <EddieSY.Lin@moxa.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/7] USB: serial: mxuport: initialize modem status on
 open
Message-ID: <ayQTUCHXE2gMggYp@moxa-ThinkCentre-M90t>
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-3-crescentcy.hsieh@moxa.com>
 <b9d4aaf4-571d-4344-ba9d-b6fc327eaf72@suse.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b9d4aaf4-571d-4344-ba9d-b6fc327eaf72@suse.com>
X-ClientProxiedBy: TP0P295CA0055.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::11) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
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
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|SEZPR01MB5674:EE_
X-MS-PublicTrafficType: Email
client-request-id: 42bce4e6-e7e9-4081-b277-2bc6a37bf912
request-id: f2a39d33-65b5-4f4a-c6bd-08df5c1b1d2d
X-MS-Office365-Filtering-Correlation-Id: f2a39d33-65b5-4f4a-c6bd-08df5c1b1d2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|4143699003|22082099003|18002099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	yaJfj/zv8ZEPbyX+1z3kd4kEnm7UNcznUuX662btDLyCKQHd2mB2lGsZ6WxrW7EzzIXqATC8dDeZPiXNcYtOcFs/6BPgu757kaRZAeOkN3PPnWHDGDuPJoEXLITZsXqdJxznnibxUvt8u8ORoP0uIIKDwFpXWBUnz6WA2TGUuWQoEsypMDQ6nkjn5QNwlm0HVDjkP203PzlatYHH2y7BsARZtv3D82k+r4CeVessyO+r9KgKowOvDAE8YsakUwAUwZyKF8tjsLUhaTdbZw9cKGswaEV51VvQCWNzu7Iiv/ARzDhAyfKs96spgveaKNxJCH0JLvMJrPKRHZmKc+WLn6SdjRcXr80OZ9zpAxHMt7UvbhgGrlcSpKLg2w0QFnXQzdzuDwg/Bufp2isC0HouzrcCN5fqaW19W7Kcm9qFvZRIeNdaZrVPTSerOKA6XiUGIx4qqOOlhctTLCPuYX4g51BMyG3pE4D4SMJdhjXKaWXnUvMlOdXcqKbk0jikJNd+18vTz2znQ8IMlLgfdO64bt/LZ/+64sVlwQ6xrMlNDjdUV8klZtvoUMbB39FHuITHWG1GGYkrRYmUKfgY3SgGO6U8wv+ym9euTJCjMq06fkdGHl//ll1bsx8mxqTN8CIi5sOpA+IJHH1Xymy/RFPXENrXo8eNOkkj7jAxx557JFz8Hc8OajU+FOqVieMxVyC7fk+06YpAahLAQ3Nuta3M/A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6EuNPfbuAXtL9MCv12wcCTpPe9TPbmxqtD+AXz+pmjY0wFI3ZvAz2z+pOFF5?=
 =?us-ascii?Q?5Ci1VIS6pyC8vTbfyRxNFi7O59fm6U5uoSs5Y/nMYUMKld8052O/ZI/c2h4k?=
 =?us-ascii?Q?2A4ZACJDTx6PTjUXqVGkAeTzS3Ar+eQ5YPc+30Yv80l7cQ1zc4OWkFPKhomQ?=
 =?us-ascii?Q?/rVkZk572mdJNp/J2k7YsV1DVkqsuOabkGWw0i2WoZF7h+bEkjfzaLwZ07a8?=
 =?us-ascii?Q?2+O+nw7CNDoBud0EU7DIdLj7XZOIwacf1XgxMr8jGrMSzodTKe+U1RDRm8RJ?=
 =?us-ascii?Q?iXYJPrj4gOTJIgaw8Qmq8d+3v3/2gaM0ecevj604oF5VIrK9dVVaQG+umrEE?=
 =?us-ascii?Q?i+p5EEJtdlM/eyTtolrc2JVPSAvnMUrU20d6MNx1IJGnS3bubrDZAboAAZ7e?=
 =?us-ascii?Q?Kvd46wRncVCVpo4mMHMtNjNbtmylgfPBx2fqWL3xGC/b/zoxOq9T3vgUIu1c?=
 =?us-ascii?Q?gRdO1qH1PqMwr/b0v0pLcADjm/RqiGA+utgfqAdMwrucLZMt6GWJzXLv+rHq?=
 =?us-ascii?Q?FPF/NuI9IbxqaxyOtr16Sqv7wJxrn3ml2OpT+WE5BKhQ6hRqayGnHdyLPUCL?=
 =?us-ascii?Q?P+mXfoLjOjfzt0yAPaIkjSMPsONYQlpyQPYm9kd46zoboUXLOOBmeJY01nam?=
 =?us-ascii?Q?wTaMWR4mQc0YPSVEjIdJzyjYgm6d5ljBTJKSD4/ASX37WQtzGL7Ar0MPYliF?=
 =?us-ascii?Q?pkY0sNC3pypVFqD4nXGZjhQlD74X7IHmhi2AoQ4YSVb8NKUyxSajIDZpqB0g?=
 =?us-ascii?Q?cQBJ4GhzctFrVquVqttUTDLskne6YoX1PUaWRAfOHWFQVR9IX+yyJLvozTL7?=
 =?us-ascii?Q?8yoSeljMe6Y2rnw0M6KDI+fZLJe85anY2HB/RnpdXSyaKvrGCBWeBuTj0CdL?=
 =?us-ascii?Q?0QKXcjr//aDPQQyEz68QmLvM8gmmgDnVRP/lEpaqHS5VWYUHwUrjrTbtUhJt?=
 =?us-ascii?Q?i6iGnLLNqtVIbrkzxKTQAE1tEc/dwC25BTB3a5APCYtG1A175BxlaYp57xud?=
 =?us-ascii?Q?xk0paIiFBYiplo62/vzf7QKXcGgQVCrDatt+nQ6dQWy14955CYIEfn31SqU/?=
 =?us-ascii?Q?EivIdWPj+8+sv+V7uVTZxmTvHMdrBulX3PH+Lv4QO5ofAHmm/mdYeg3G6iVB?=
 =?us-ascii?Q?1UOo7OanPiAS0vazAV/DhSKWIYMp/JG7n7i9lBINmmMqlQs/bp27LG8DG22V?=
 =?us-ascii?Q?hbZVEZYhEXeEFW4HY7q6PUzfNWwpW01QdkrqX6sOBkUztBaBcYfnOMeLmly9?=
 =?us-ascii?Q?LBGAjYw7iO9Y+LQRnf6loR6wLcB9YHYIGVNgh8/L/odFReknuPBQJcxWRhCt?=
 =?us-ascii?Q?UOFzoS6ccM6ieaRzeOMNRrEPKkqx4qnNRPM9PRWBxK3GRCbp5YjWPlf5sDTM?=
 =?us-ascii?Q?Szb+onzcPmAIASDW3wvCOzBMMkdkAwDeAQrVPARa2kcJvp8PWabIzS0Ffj62?=
 =?us-ascii?Q?06tqkIMzLjTjcdH3Q5tyixDv+IR8uNn1bEwwHeovJx2RDRqUTQulYxQjsZ++?=
 =?us-ascii?Q?1ge1QcIZrI345SSDip2rBNcfTMCeBasirDTmlJep+EID59JBxVKKTYdScpq7?=
 =?us-ascii?Q?2IYzRwTnUaGesrVXCx5Fc/n3b0AvXmzNQ70OryY3i+nBEn/GErTnyNCHynsE?=
 =?us-ascii?Q?YClQeWq8nr9K7TFhm1gmBd34RT6wrMvQTJSIilmOoU7/vuv6oY8/PeFEtUyM?=
 =?us-ascii?Q?5Khr97sFGGdiO9Jy5U5l8c6KGdUDgMxeHnHifSxFDaje/Q5yAP20V+wkIthF?=
 =?us-ascii?Q?TquDChLmTNP/d/OdPqVgSFKCUiBs1LE=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f2a39d33-65b5-4f4a-c6bd-08df5c1b1d2d
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:52:43.4920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7imYWV/tWkLgkM423+zHGrkC0YKYrvUINbzMMv81JPcezaCtfE6yXJ/Cl8Cu7pI2sskNgKZ7SWlOvw3nSH+gQlgo0dn4QU3Y2GKqVby0/M0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR01MB5674

On Wed, Dec 16, 2026 at 01:21:26PM +0100, Oliver Neukum wrote:
> On 16.12.26 18:00, Crescent Hsieh wrote:
> 
> > +	err = mxuport_recv_ctrl(serial, RQ_VENDOR_GET_MSR, 0,
> > +				port->port_number, &msr_state,
> > +				sizeof(msr_state));
> > +	if (err)
> > +		msr_state = 0;
> > +	else
> > +		msr_state &= ~UART_MSR_ANY_DELTA;
> > -	return err;
> > +	spin_lock_irqsave(&mxport->spinlock, flags);
> > +	mxport->msr_state = msr_state;
> 
> Do you really want to overwrite an old state with the reaction
> to an IO error?

You're right, I'll leave the cached modem status unchanged if GET_MSR
fails.

---
Sincerely,
Crescent Hsieh
