Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778778;
	b=MCgOVU3xA43V9VlOzs1efFaZCEwW2wCQoIrFHnla8RRW8z+Lew+jMGK4uVAox5H3PJAx
	 gLcRyXVPCuuWyZU27dEcGzK+FYaITKQ3P0Vm54d/Hj6m2fLxFRSrfwE0LEdodyiBsRlSU
	 C1TANamIH1ey/2t5CcTPn01TyK/sq2KKYG0LYO2fAr/vv4xZGJIh2iLDrPMppIkMfAg0E
	 M1u4rUK8T6UbXIDwIm4wsgEoEhNWaLx23zUgLHDGhZ6UfD6gF1DbVPfRS3pAqlMq1Ew30
	 xsAelSkX398tpxRpJt6/huoVo7Um9EMXJocP2I335NIDZBu0aowkGrYPf/hHkITGZsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778778;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eBy91NBUtxWEa6Ih+4GcGXYiMwbphQM8w2L9nSRr0BQ=;
	b=oyDuSdJAdyw0QVECJLfQEuUK8PDChH6M3e/Ur/jYpjhF63gv98nBJnGgd7fSxfbMGm7a
	 g9g0yU2fpC23m7wnSLykINVaVSd32HiVfPkVCvKtgmEq6bRJLjiI21x7dT0ep67n5G31d
	 71p2/bZ7caGFPtgvc1u9IGGKjbzOpl778++EUoYCHI7gdAVM/+14qyQiHbrYjErtqIGY3
	 qbWP2GBMAnCBXJrP4r5LW2mTE+zK/qKX3D+z+uchYv6s+dYblTVf2Zl8ULO+2DEutsLDx
	 lzPqA0nApZ3yDtJyBbeCXuBSDiQ/KcLRgopDy4W5joAsnumhfmHMhU/CJGb9yIwPXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE998606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 01:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE998606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a64b0186f36d11f19a56ed5b684f684d-20261209
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:97a08a13-83ce-448a-a5dd-c12f4e3385d7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:4ee5f8a56f8e563f9b6007a79efe1adf,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|52|99,
	EDM:-3,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a64b0186f36d11f19a56ed5b684f684d-20261209
X-User: lijiayi@kylinos.cn
Received: from [172.25.120.32] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lijiayi@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1716244051; Wed, 09 Dec 2026 09:12:49 +0800
Message-ID: <420362bd-1403-49ac-9897-df582bfd4a1b@kylinos.cn>
Date: Wed, 9 Dec 2026 09:12:46 +0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
To: =?UTF-8?Q?Achim_L=C3=B6bbert?= <aloebbert@gmx.de>,
 Srinath Janakiraman <vjsrinath@live.com>,
 Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <otU9uPY7Twu_JSFnCSiZxA@gmx.de>
From: Jiayi Li <lijiayi@kylinos.cn>
In-Reply-To: <otU9uPY7Twu_JSFnCSiZxA@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

在 2026/12/9 06:16, Achim Löbbert 写道:
> Sorry for joining your thread(s) without providing the link to mine
> with the same problem on another, 3rd, different hardware platform:
> https://lore.kernel.org/linux-usb/UCVQtIkrSxeOKGOgiChTpA@gmx.de/
>
> Thanks for your detailed reports and analysis, which helped a lot.

Thanks for the link, and no worries at all. I'm glad my report helped.

