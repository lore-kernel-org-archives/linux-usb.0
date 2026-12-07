Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652211;
	b=c6FgPt9AQgUznxFYhz8iNO0uWypObxhfqwETpN6erI6kTkOrwTEe4cYAB63iL3mYC+PI
	 xuhRfMth8wNlKAy2emXM0JL7RguZxj4NuwI5GavP9KojN6Us0heRN67/qUTcHJ4SS827f
	 rm4zjcrGleV2/b3BII2mG1aUCzn7dxR/lzW9wRVWL1+DQgQQpBUakt/jwcI/DpeMGrLUR
	 8zf1GRR/Q3qlnz3QujYMVaQbHSlGQ24gmfNk/k/SPhmtsCahsuD2Izg70NlzMFTAc3cLb
	 xQIaV1jiYdZfABkZYwqeU+qqoJASb/ieZqcXsHxzb3VPcki3HHsx00vDpmVbDXjjixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g/k70gEGei5rCZCil6cy/aWpJz9MYv4awgsxA9OTFUA=;
	b=udER2hRudevbHUiRlggtCvoLqFO2x9CfFo6r7JTXd4XuJvKSyG6pEoHVcDL9N24Al7Km
	 2g5vzwFKqgquLrbY3W3ciU3Db3slmiGHBt6CMPckxkwgZpqDt9q694Su2A+N9sLN8exqQ
	 1Hb+5V0u5YEcEzITwMoCRMWpI3j8uLx5eKZP14tEO9Kc3zzmjsb/8NLiDqNJv8oZAslzW
	 T++SVbiPlNt3ghClT7jLKtAr9QAlL1OHhDtjodkuhyuZ73V7fYcbxN0RfK/UboZgHHh5M
	 cz53zY38/kXtMs+lOyd53J0B2T3LngJsFeHPcKeUPS16MXEmklwxCDP9XwEk4dqRsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti+JTCXw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624E8606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 14:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti+JTCXw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1986537f8f.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 06:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652210; x=1797257010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g/k70gEGei5rCZCil6cy/aWpJz9MYv4awgsxA9OTFUA=;
        b=ti+JTCXwy990o133TDoZWdpDFiLGcx17xGN4eof5o9rlF7ODBmPB1NP7WFLPXkyoz0
         NdB401TaRePutPgtlz6UihIwXaHfsiKoQc3LuIuparTnsesS/Pr8pWlIlMUeH08i6LRQ
         OuvLFF2Ffepy+jU2H1/4ZHHbxPPagiorz9j8F+eVsP0UzrUYFpIz3tlyQgjxTGd3nC0d
         hRXCPhalW3uHf+gHsY9omLxz/0lFP5x69wQTVBuCu+kHz3jUlwmgDEAYbHpz4gX+4ab5
         DmVvFvmOKv0Lv5Cfv40FtDe9q+0UFog/UolD9Y0RzoTj0EmmYwn9o+HCq3VU3cxQ7zfX
         w1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652210; x=1797257010;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/k70gEGei5rCZCil6cy/aWpJz9MYv4awgsxA9OTFUA=;
        b=BZVYZKbHobSEpTyRHM54qfTStpPAvpEAhvUEmYcakuDJsQ4/7bySLeEaKZvtZn+5zn
         YUKHgHSSkKD15SDlri9prGXfJfHVrqK7NNgkjyGbnHhY+0+NTkkHtzMDxe0G2PlJCux4
         liXCVAHhfY6fRQlfh8Tu1e8lBxk5ydJ9aZNQEeG+VedpEPu7grnexL2jFkRVsSdY8yh8
         LOIojSfnDVsVbY1spFD1hQoTCs/ca+xeHtxcJfGHtpStAT+/0dDCSH5bLcxfd0Wu6Qew
         KxrDq7Grk7JyMwnJrbAIbzyAjfIuAYLLXMOhtt7Z5VT427MpVCQAec4GcJrUZkrm4XXt
         Sryg==
X-Forwarded-Encrypted: i=1; AL+hErHJ2GNCQMYn8vkg3YrMhAwjHOTu1TnwWlVeCswGcEU0x+aOAwbiFD99fgI/RCblOVK+CC3fvzcZ5Bk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pv2rqR8NjwjEJG2S+rZDi3lxFk+GRdJ8dtJsHBEI59UH+Vzn6
	nnoddFTT9MxhR6+D0IjDR0t2a4SPOaFIQK6HlUqQfUbVIGVmXwn/P7wF
X-Gm-Gg: AZFdTZd3ULQZCTf5xNNmrTVVSZYUy6ldRll2fExXv1ByuBxa2Wh4KBfzWPEJb2S8qss
	yzgRv4SaoyqgtbIuttWTDcpSrBU4RBq4Rg9UXMK1kJJ160tdGEw4kZu4FoFELY+AwxV8ARCjl/m
	01D+qS2EHfQyQxt7vMvbbUe9+k4MohntxWPsLO/cT4DTPSqwNjQvep89O7GDoMqwMK9ZT9xaXzP
	252L2VrmaKoVHVfrztpCSj+ZOhjWwfnR6uQHWWu2WxbJztU938sco6vMgajzYf3+qeMhIEjho6A
	NzdB6UJB7aE5FzUycUIEzS3qGp44nAvjIPc+JOwQ3fmA7Vifl4EUk32/Nmf5ncaZUTW9IAVeqkm
	uIjFYDeFJGiylimh3YdoOpVA8gmLOKnzq3lKJ6RCJlSlI79GSGZF6diwsiS7p52ZCs4oLjA8acJ
	O00BWcW4vOxtgK93hJ6+KM5s8EzZ4ib2MM6DS2sLiq3+wkytEwX0tohiF+C3DVMQBAma1Og9+ox
	msyl4zn6ATXQsuHep5H1xxpsj+1nibrrEYz0bY/gQ8OLx5cheJwbpuVdvN5W5EULtHRGCkExV2n
	+hEOtupWM/xg3JYGCIAzy9akXGIsvW+yHPx42BU=
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbeb6fbf6fmr216958215e9.4.1796652209495;
        Mon, 07 Dec 2026 06:03:29 -0800 (PST)
Received: from foxbook (bfk173.neoplus.adsl.tpnet.pl. [83.28.48.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm164729345e9.1.2026.12.07.06.03.28
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 07 Dec 2026 06:03:29 -0800 (PST)
Date: Mon, 7 Dec 2026 15:03:30 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Niklas Neronin <niklas.neronin@linux.intel.com>
Cc: mathias.nyman@linux.intel.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 02/12] usb: xhci: rework Port Speed macros
Message-ID: <20261207150330.712bfb4f.michal.pecio@gmail.com>
In-Reply-To: <20261203144244.1680587-3-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
	<20261203144244.1680587-3-niklas.neronin@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu,  3 Dec 2026 15:42:34 +0100, Niklas Neronin wrote:
> @@ -362,9 +363,17 @@ struct xhci_slot_ctx {
>  /* dev_info bitmasks */
>  /* Route String - 0:19 */
>  #define ROUTE_STRING_MASK	(0xfffff)
> -/* Device speed - values defined by PORTSC Device Speed field - 20:23 */
> +/*
> + * bits 23:20 - Device speed, values defined by PORTSC Speed field
> + * xHCI version 1.2 onwards these bits are Reserved
> + */

Hi,

xHCI 1.2c changed this from "deprecated and Reserved" to
"not applicable to USB3 Gen X", whatever that means.

Not sure what SW is supposed to do, should this field still
be filled for USB2 devices but not USB3?

Currently, it seems that xhci_setup_addressable_virt_dev()
writes XDEV_SSP (Gen2 x1) for anything faster than 5gbps.
Could be a source of compatibility problems.

Regards,
Michal
