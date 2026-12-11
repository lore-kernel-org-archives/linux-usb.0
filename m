Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001998;
	b=38UJlKL4rQ6SpcZMmrDLl8guhEtUxddfcHdSchmANNVBwcHE4GUPdFIG6WgMcTpUfUoW
	 QPHBmxv2lquE6QzeYtMcOYNTvtQfgbiHoag9qg9MRbp+CB+t9mBVrEYfcx/ronK5U6DFx
	 9TVjsTLgnb1SewpfvbRzl689YAOJ/3lPB+uJtzZ5K3tZ0nAtFZcJXCB6J0AGrX1dD6gvj
	 911qgHraS7NKjeamdZy10zWQ3gNFqCMH96iWwvyl5ZR9URC6lHnG6yIbLkPnl0qKw1zeR
	 n286/6N4PT5lZLTR9sN/N4PnT2t9ZSZgncD7YyIwL71a6EcVwg+nnS5QULpgMw1QVmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001998;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status;
	bh=hXRJAi1Z+wdDvPZX6yzsnvjy8cWFNtb/TKmNw4u1MUU=;
	b=IvJyL83aDyIwrxI8Lg3Ar3EwnrvHugeJvi1FgzWLi5YTdywohKbDRxLiE6rYnHNTJ5Q8
	 dttmTvJKXfoQPUrrra7UdXL1y73SMDa8+K5O9+keGDfwzV/hzFOZvm3iRx/WTvEgEdeO7
	 huEgi6ULTCkBlo+YGEegXIPZSGYMHSwjGlKPAt54hGSWz4Ww5kP+WgcxK1/NahX/NHdms
	 NMoR+5+U5l5IgQWvJ2vG+KDjqdOJH3XpHbpnWTWyBVy+xqJTHE3DKKRsNST9dpMTSMuaY
	 O8rhNKT/7T4VKT4JrNP9C8GZVf1WM6IfaIAdZBUx7xPFm2DupQvMHRiNxsDXX0Rc+tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=autochips.com;
	spf=pass smtp.mailfrom=autochips.com;
	arc=none smtp.remote-ip=45.254.49.240
Received: from mail-m49240.qiye.163.com (mail-m49240.qiye.163.com [45.254.49.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F9A606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=autochips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=autochips.com
Received: from [172.25.88.24] (unknown [223.244.89.246])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709ef2e68;
	Fri, 11 Dec 2026 23:13:07 +0800 (GMT+08:00)
Message-ID: <2be7908c-064d-4f6d-b4f4-71fde65a69f7@autochips.com>
Date: Fri, 11 Dec 2026 23:13:06 +0800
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
Subject: Re: [PATCH v2] usb: cdns3: restore fast OTG timings on power-lost
 resume
To: Pawel Laszczak <pawell@cadence.com>, Peter Chen <peter.chen@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Roger Quadros <rogerq@kernel.org>, Frank Li <frank.li@nxp.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
References: <20261209054708.1878244-1-yongchao.wu@autochips.com>
 <LV5PR07MB1135427BAFB316C8D1D92046CDD532@LV5PR07MB11354.namprd07.prod.outlook.com>
Content-Language: en-US
From: Yongchao Wu <yongchao.wu@autochips.com>
In-Reply-To: <LV5PR07MB1135427BAFB316C8D1D92046CDD532@LV5PR07MB11354.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa265aa447d03a8kunm6433ff0a1faf1a
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTxkZVh0YHx5CSB4ZSUhNTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSU9PVUNCVUlPTVlXWRYaDxIVHRRZQVlPS0hVSk
	tJT09PSFVKS0tVSkJLS1kG

On 12/11/2026 1:20 PM, Pawel Laszczak wrote:
>>
>> cdns_drd_init() sets OTG_CFG_FAST_SIMS (OTG simulate bit 0) on CDNS3
>> v0/v1, which reduces OTG timings, and cdns_power_is_lost() uses the same
>> bit as a power-loss marker. After power loss the bit is never set again,
>> so role switching becomes slow and every later resume is treated as
>> power-lost.
>>
>> Set the bit again in cdns_resume() when power loss is detected, to keep
>> the controller in the same state as after cdns_drd_init(). Clear it if
>> recovery fails, so the next resume still detects the power loss.
>>
>> Fixes: 2cf2581cd229 ("usb: cdns3: add power lost support for system
>> resume")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>
> 
> Acked-by: Pawel Laszczak <pawell@cadence.com>
> 
> Looks reasonable to me. I haven't tested this on hardware myself, so
> please make sure it has been tested on the target platform.
> 
> Thanks,
> Pawel
> 
Hi Pawel,

Thanks for the review and the Acked-by.

Yes, this has been verified on hardware (CDNS3 IP4020E).

We ran into this while testing CarPlay, which is sensitive to
host-to-device role switch latency. After Suspend-to-RAM (STR) resume,
the switch time increased from ~18 ms to ~1 s. Comparing the register
states before and after STR led us to this missing bit. With this patch
applied, the role switch latency returns to normal (~18 ms) after
resume.

Thanks,
Yongchao
