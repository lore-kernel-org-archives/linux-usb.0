Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.44.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796811522;
	b=X2Qg4B+Zvi8yJ/51gKqH6srb9Lk2c90LV9KFcRfZyFqfIdQg6JDj0D2U5yCfJY6jHkR7
	 dzIdbrOf+Xxic/YPURzzL4wJxJiEY7T607PihakXX3pOZTIKPklAa2O6QKth64aNw7G3I
	 ftZ+lnozfOe15tZM2XK3cJenwXsadTVQmia0PBprVxQePG/RK8vi7X/u4oNUtYhkFKEWN
	 54ieFsI7aWmAz5kHDXdzFv4bRSERnlMw8CtYgikskgNUx2eEgxpoTot1PJXduzDwFzCG4
	 6Dvvn8gHBpcwn8fyGkr1hzg4zUE8jHy+7htPu39rKxHbnVA8t7Z0H10ASL0JU5L0lMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811522;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DzE9Nd1AD7azHPddY13UwiFnXEYNI7Ak0IgE/JmX/oE=;
	b=o30zAswksjmpa5e7AGCSX1dbgfUlZ7+kvmwB/FkfwOSkNZ8aBInvlI7fFy6qEnyy5UKI
	 ru2KE8/xUwXub7wUdP6gDJyWTMYJsJwvxl5fBz4eG73AeBqItU26iq2H6nlRq8KO+Yflb
	 doAhhzsrgLbAF66DtQPVcmFcdd1V24quSQ9iqIV+dasH8OBKQZUy9miItcwX50Nt9rNMa
	 oYyZLNUjV0IxJy3q3NgKM0EoF4Rrv6YHxGliTPLPcQp6tUC2XMrJ1TD6FhrBrhAAG5Wv8
	 Vdu+5QJLnkokkXQb6NwbGgRLg4vsegSbTvVDqk8gYLORpcl71quuwrVEhH5HadG6Yiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qnap.com;
	spf=pass smtp.mailfrom=qnap.com;
	dkim=pass header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=sEKA2OF7;
	arc=fail smtp.remote-ip=40.107.44.143
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023143.outbound.protection.outlook.com [40.107.44.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A340C606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A340C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qnap.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qnap.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qnap.com header.i=@qnap.com header.a=rsa-sha256 header.s=selector1 header.b=sEKA2OF7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LSXGKPYKTYhqWbkAFlJefosnmh9f7MzY/Ci+keZK7WoBNqKUm82TR5X+9+onzWz4bQFsKw4V1r3a0rQi93xi0co1JE+sjlksbTUa4QqMvb7ZJzsbKMe8zDTUqvjiDVx1mrP5NlC1YkG6OeZsHJPhRKY+NZMqJNDpP2uOq3Cl1m1Wlaj9ybwB8TygCaV6m/OiOYt7r+vJ1PFy5Borm3vFC2ZXgNZTaPXK/E2RfpOjSQE3hBCMlp7gd1ZRGfREW0vXtEksaIzmzoE5L9iSTpoaSSdUGKq5/a8++Cs2m2DUo/X0JKfX2/hJNR5kL42Hiwkzl4C/cdDApvZ1AVHG4778sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DzE9Nd1AD7azHPddY13UwiFnXEYNI7Ak0IgE/JmX/oE=;
 b=dNJHZWdistuyh5KAVxFFM6BQH3tzVVzUBYHmVnDZZ0aM1CQ9VdDfIg7U/H2ajLE8om5ysOQEuPA+iHd0f1NtNDZT4LnEQiU0zTHCQtvqhyiGTFo8J0Lli4B6Vl1AEcaMXzROIMMpw+r2yAfCv6zBVxdyAuhx3VQ5iCNhU5zmvCLOUM3lLzqnalmfO6nhon4ssT3670VezBI9ha8cFfCUmqgt0cG9Qa/+7SPGWwiPJnZzTbta9xUtK+H8MWNLFXklJAGZfxgGmwN1M+NHe26iM1dWVQ9In61k91F768vjuc8RkbZQjAjceIWxlbZ7F+DEzHXc9kA8dUgkguiuLSyegg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 122.147.219.42) smtp.rcpttodomain=intel.com smtp.mailfrom=qnap.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=qnap.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qnap.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DzE9Nd1AD7azHPddY13UwiFnXEYNI7Ak0IgE/JmX/oE=;
 b=sEKA2OF73nDd7WsDh7Fn0J/uM3V/+vl5kD+ovMUHTwE7xtdu8jSOdUwi24LjBkh+yHOE+bZd4+qqMKr1d01yGbjoBbfxfhggNP45r9y63od8b9AhHw7qWyPnuLxYHOl4+iQWz2hngGYb3bkESEU6P6Qyw6OUF7f0SL/Yb/Tda8oK7Sa9w7yOh8o/S1rTXr8nrYHeOe1Qxe/AydpWEQIsfvyrCGeXcnaWBqyQyhNQKzINvK0w3A+GNZGfOuMh8pOThixQUg9CdTTbaoBdjo50PXqUaR1BAWyouCl7iseBi9Q5obVk042rk3xrMYJDJzbkhqQQe6NrSRjpT06hLaGlcg==
Received: from SI6PR03CA0002.apcprd03.prod.outlook.com (2603:1096:4:285::13)
 by TYZPR04MB7782.apcprd04.prod.outlook.com (2603:1096:405:74::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:18:35 +0000
Received: from OSA0EPF000000CD.apcprd02.prod.outlook.com
 (2603:1096:4:285:cafe::5a) by SI6PR03CA0002.outlook.office365.com
 (2603:1096:4:285::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 10:18:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 122.147.219.42) smtp.mailfrom=qnap.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=qnap.com;
Received-SPF: Pass (protection.outlook.com: domain of qnap.com designates
 122.147.219.42 as permitted sender) receiver=protection.outlook.com;
 client-ip=122.147.219.42; helo=mail19.qnap.com; pr=C
Received: from mail19.qnap.com (122.147.219.42) by
 OSA0EPF000000CD.mail.protection.outlook.com (10.167.240.59) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 10:18:34 +0000
Received: from localhost (unknown [172.17.22.73])
	by mail19.qnap.com (Postfix) with ESMTP id 3F272124;
	Wed,  9 Dec 2026 18:18:34 +0800 (CST)
From: Henry Tseng <henrytseng@qnap.com>
To: sashiko-reviews@lists.linux.dev
Cc: Henry Tseng <henrytseng@qnap.com>,
	Mathias Nyman <mathias.nyman@intel.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xhci: skip configure endpoint when dropping endpoints of a disconnected device
Date: Wed,  9 Dec 2026 18:18:09 +0800
Message-ID: <20261209101817.17330-1-henrytseng@qnap.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-256218@kernel.org>
References: <20261208102213.14704-1-henrytseng@qnap.com> <20261208102213.14704-2-henrytseng@qnap.com> <sashiko-outbox-256218@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CD:EE_|TYZPR04MB7782:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 3f1988d7-c545-4892-60ab-08df55ddc85d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|4143699003|11063799006|6133799003|10067099003|22082099003|18002099003|55112099003|261028144727099003|261021121427099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	l4OpvYeN0ZHAwQwFk9jZG3Eo+wfREYCrF9uV+MD/AfMVUVSawGVCIqm9Mzl2PORT9b+buEzts7anqUkZmqQJmRFpxExNqaWCVec/J2bQcMlqke2r0bgAPz5JbVUHijFz8aEheGKE6h085BtoU2kgcYGC4vxoaiAMtyaHZbYopPotupGoROcAifz0XDdn4HiZf0dXh1SpSCs+Oq9k0m0JP9663i9+SvXWGCBgtxin9B1OhTP9W1Lc9RU/r8JiJ/CG/h/Py4Fs4y/jOCODspQMq7/JlHWnbFMDgeowZYgMufSVbUn0EaVAQ/TEk9xHm0Sj0+TgulUoqvOAq+G+o8u7a2PmojXlsiGvVCrx15hMciOB64efOCYaBy7eNOr04GxEMPexBT3lOXxZBtbDKtkyBJTdyIsW1foajNv7OmuNryI33oiaqdVTACVGC8zjY9EMPkiYF7PuvAspDZaKVB8H5GnnZ/72FCNIX/r3w10RfbQjcc9pxUV6GaSTJZkpPMCFDnWbgO9sZT2BZ+sT7DJO9jgf3Z9LwpMVpS1DCR3H//KWUPV4jrPYVn/EUKqPrXAoKq00dDCUgnCQspeAwW/LWFakunXVAhU+Px+anqAXLemLSBO5+lHbudvODKfnb9VtrDWnB9ZFHm1/gjSCECSyig4gjjlqjosHEDhcm7RV4mbWuuxpuuTz/nsIgNyf1YNvZhukmUyL/IV0RXPHhug74w==
X-Forefront-Antispam-Report:
	CIP:122.147.219.42;CTRY:TW;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail19.qnap.com;PTR:122-147-219-42.static.sparqnet.net;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(4143699003)(11063799006)(6133799003)(10067099003)(22082099003)(18002099003)(55112099003)(261028144727099003)(261021121427099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1VeF+cD130wGO39nA3nnQ7sBMAf19q9rxw/LiaYk852SL50lW4NUdWmVU0kOEawBirGb3taZAmt3tvRgx1CmCQyWT1tQUWRg0YmoMDaUjnNvE6tWGiGS44AoequyfzBEVtQ0JhrkEs157n3qWjIjKWxsNVpCsbTOO9mkVGmj2YjGsqZo/C5+KYjhSLo8aEYkYLWj61pgSjpa3qBFcK5ZwUk5yNfcCXMJewaZXlFkUnqpouQuYzwRj/vZ0fXduMPh3529e2Y9DQhJboqeR7rc82lNFvKA1tmdc9XBEqQg+svOimCf1b9lHQy2tYsKs53Ewqh273kwBnKzuCYsHjHPmW94q3jD9sBcSowct9OlVTRwN4zDwT9Nhjp075laMJTH4UPfO2LuZ/IPwAWCPoAdkT2SPuXMcNkrxM87yW0NzwNiwT2prtbDI+LQrqzcmrh6
X-OriginatorOrg: qnap.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:18:34.6403
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f1988d7-c545-4892-60ab-08df55ddc85d
X-MS-Exchange-CrossTenant-Id: 6eba8807-6ef0-4e31-890c-a6ecfbb98568
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=6eba8807-6ef0-4e31-890c-a6ecfbb98568;Ip=[122.147.219.42];Helo=[mail19.qnap.com]
X-MS-Exchange-CrossTenant-AuthSource:
	OSA0EPF000000CD.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR04MB7782

On Tue, 08 Dec 2026 10:42:23 +0000, sashiko-bot@kernel.org wrote:
> > xhci_check_bandwidth() already returns -ENODEV without issuing the
> > command when the host is dying or being removed. Do the same when the
> > device is in USB_STATE_NOTATTACHED, which usb_disconnect() sets on the
> > device and all its children before their endpoints are dropped. The
> > caller runs xhci_reset_bandwidth() on -ENODEV, and the rings of the
> > dropped endpoints are freed by xhci_free_virt_device() after disable
> > slot.
> 
> [Severity: Low]
> Is the commit message accurate about xhci_reset_bandwidth() running on the
> disconnect path?
> 
> usb_disconnect() calls usb_disable_device_endpoints() ->
> usb_hcd_alloc_bandwidth(dev, NULL, NULL, NULL).  In that !new_config &&
> !cur_alt branch, usb_hcd_alloc_bandwidth() ignores the return value of
> check_bandwidth() and returns 0 without calling reset_bandwidth(), so
> drop_flags stay in virt_dev->in_ctx until xhci_free_virt_device() frees
> it.
> 

Right. After reading usb_hcd_alloc_bandwidth(), the disconnect path is a
special case. When the configuration is being removed, it ignores the
return value of check_bandwidth() and does not call reset_bandwidth().
The sentence in the commit message was based on the comment above
xhci_check_bandwidth(), which doesn't hold for this path. I'll fix it in
v3.

> [Severity: High]
> Can returning -ENODEV here defer ep->stream_info teardown to
> xhci_free_dev() and call dma_free_coherent() in atomic context?
> 
> Skipping the rest of xhci_check_bandwidth() bypasses the unlocked
> xhci_check_bw_drop_ep_streams() cleanup, and xhci_reset_bandwidth() does
> not free stream_info either.  If a device with bulk streams is
> disconnected while usb_set_interface() is running, stream_info stays
> attached until xhci_free_dev():
> 

This is not specific to this patch. xhci_free_dev() already frees
stream_info under xhci->lock when it is still set at that point. On the
disconnect path that can happen without this patch, for example when
xhci_alloc_command() fails in xhci_check_bandwidth().

Should this be handled in a separate patch? I don't have a clear idea
yet of how it should be fixed.

I'll wait for further review before sending v3.

Thanks,
Henry
