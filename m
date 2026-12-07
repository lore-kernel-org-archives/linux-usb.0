Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679031;
	b=kkW94w/U3VASQk3wZwjkaicpvN19YbCgEIDL1FeloHlydhSufIqDpMmqsaXa9Bn65DUi
	 4SkXw2ubmOKX7yTpMeBch093ZluBuvdmBw+Qo+V48jA0rA/KyEbcHWx9TwDNQINFprdiz
	 h1Mu6ai5fiJ3kei7oCMLINLodUJsPdXk6tUD9c+p/AHAVCQxUBLqYhVAfVMpjdu45YXyl
	 nwUpNunIeKH6WzL9LSfjXvt8IJsqvephY3L4STcuZbE8E2lpc7IQceqvTVao1CY46TPCT
	 e6HGFgRxJEjNSQM0yr52+otlZkonFT3Xd8uZqMZlWTufxPi6zeQhBWhwJ+XvLf8rKbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679031;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=zaY03VvgzDUYBvHlkrv4o4CS9SxOydvGR9IBaz2c1NA=;
	b=Y0WRyGujUPIEfp1WwXOkq2lgCH66nQNPJ0yq1iTcK6dE1yrI8DbLu/DbtRTHsP1d+j1J
	 cRpZ5cVe4QEKmcjkMYRrCZDWYSXUcmGTACkNKeCbtpzPiym8uvFZzaif9ghtq101i9iIH
	 4yXO1FN36mdqyi7xO1ix3+19avMdAUydN7rPp/CoVWVomDIJwk8n8iv3xyOhjAi3Vp1ah
	 IeZaPgLGi0GWmTkvLgPvwo4IFbg6sFNSJz7hrZZK25C0riptV87hXz38J1LhKc/X80mIa
	 UELqOjxS29gdG8rxfARz2OyEBy7dMZYO+f+1dN1ne1gXbggb82KQVPFwZlUfDluHVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JxJdBouw;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783D7606A32D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JxJdBouw
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261207213027euoutp02ffe9e4c58340a0b42a5848beb4c619f8~vFg5kAb_E1376913769euoutp02G
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:30:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261207213027euoutp02ffe9e4c58340a0b42a5848beb4c619f8~vFg5kAb_E1376913769euoutp02G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796679027;
	bh=zaY03VvgzDUYBvHlkrv4o4CS9SxOydvGR9IBaz2c1NA=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=JxJdBouwdjr8UeZbVvrRCtCtp4tRrfAkGgIP+XlcAYIN6j3Cd6HFcDQFX/1MN5miL
	 E0ZAyZ3E24aZjQMg6Rwse/d7YtrWnZppsJ23ZVrd+HiT+P0aSt5MZoWlGdVc8Eh42M
	 cPFAXSzV16ZG4/8eG7L9iBbfi6xhzQ7KChVulpgs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0~vFg5OQa3j2961929619eucas1p28;
	Mon,  7 Dec 2026 21:30:27 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261207213026eusmtip19f48add97ffe57fd7d6a2637d6334507~vFg4kyysH0859508595eusmtip1N;
	Mon,  7 Dec 2026 21:30:26 +0000 (GMT)
Message-ID: <97c447d3-0577-467f-bc38-7417d0909623@samsung.com>
Date: Mon, 7 Dec 2026 22:30:25 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] usb: dwc3: Resend full Data Packet for non-compliant
 USB3.1 devices
To: Konrad Dybcio <konradybcio@kernel.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	usb4-upstream@oss.qualcomm.com, Raghavendra Thoorpu
	<rthoorpu@qti.qualcomm.com>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20260915-topic-usb3_tunneling_fixup-v1-1-61264d3103cb@oss.qualcomm.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0
X-EPHeader: CA
X-CMS-RootMailID: 20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0
References: <20260915-topic-usb3_tunneling_fixup-v1-1-61264d3103cb@oss.qualcomm.com>
	<CGME20261207213027eucas1p2d05a526ee804e07f97565a3dc99772d0@eucas1p2.samsung.com>

On 15.09.2026 21:03, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Some non-compliant devices require that a full Data Packet (and not
> only the header) is resent upon LBAD. One such device is the USB3
> protocol adapter within the Qualcomm USB4 router.
>
> DWC3 has a toggle to enable that behavior within LLINKDBGCTRL, use it.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This patch landed in today's linux-next as commit 1a6a25d7e012 ("usb: dwc3:
Resend full Data Packet for non-compliant USB3.1 devices"). In my tests I
found that it triggers the following oops on Qualcomm RB5 board (SM8250):

  Unable to handle kernel paging request at virtual address ffff8000809de058
    FSC = 0x07: level 3 translation fault
  Internal error: Oops: 0000000096000007 [#1]  SMP
  Workqueue: events_unbound deferred_probe_work_func
  pc : dwc3_readl+0x30/0x198
  lr : dwc3_core_init+0xb90/0x1148
  x1 : 000000000000d058   (offset passed to dwc3_readl)
  Call trace:
   dwc3_readl+0x30/0x198 (P)
   dwc3_core_init+0xb90/0x1148
   dwc3_core_probe+0xd10/0x1764
   dwc3_probe+0x78/0xc8
   platform_probe+0x5c/0x9c
   ...

LLM pointed that on SM8250 the dwc3 node has reg = <0 0x0a600000 0 0xcd00>,
while the DWC3_LLINKDBGCTRL(0) is 0xd058, past the end of that mapping, what
causes the access faults.
This feature has to be enabled conditionally or the dt files have tp be updated
to cover that region.


> ---
>  drivers/usb/dwc3/core.c | 8 ++++++++
>  drivers/usb/dwc3/core.h | 2 ++
>  2 files changed, 10 insertions(+)
>
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index fd5c2cd36c59..d375ebee297b 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -1514,6 +1514,14 @@ int dwc3_core_init(struct dwc3 *dwc)
>  		}
>  	}
>  
> +	if (DWC3_IP_IS(DWC31) || DWC3_IP_IS(DWC32)) {
> +		for (int i = 0; i < dwc->num_usb3_ports; i++) {
> +			reg = dwc3_readl(dwc, DWC3_LLINKDBGCTRL(i));
> +			reg |= DWC3_LLINKDBGCTRL_RETRY_DP;
> +			dwc3_writel(dwc, DWC3_LLINKDBGCTRL(i), reg);
> +		}
> +	}
> +
>  	/*
>  	 * STAR 9001346572: This issue affects DWC_usb31 versions 1.80a and
>  	 * prior. When an active endpoint not currently cached in the host
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 608daeb7ef10..6af644a9672d 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -180,6 +180,8 @@
>  #define DWC3_OSTS		0xcc10
>  
>  #define DWC3_LLUCTL(n)		(0xd024 + ((n) * 0x80))
> +#define DWC3_LLINKDBGCTRL(n)	(0xd058 + ((n) * 0x80))
> +#define DWC3_LLINKDBGCTRL_RETRY_DP	BIT(31)
>  
>  /* Bit fields */
>  
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

