Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766199;
	b=R2q7dCSl0WFfFTq1p21GObxp+i8uMMbXqt50FzdnENDmdwCW87JXpbu8FVz8Y39RslV5
	 ScAXsvPdmqhwVzYcjcmPeKCYvE42tb4VqLeEm1o598e0BX02o26dQpGaQ4J1E2pGiC5uq
	 DBB6qCS8qsjVz/kJwXRM31dmhQJCREOYAcLbQcrSXcyj7ASf9WbNfeANbNjZb95Jkgu8h
	 dUvALNRJDfTFMCoyT1H/TTQd0ShV/FZApER1aUoRpCShJxR5VnZkRM2cT3Z8X1SMtnAMD
	 j6h6PBjn0FvDM37kAYbChV1TLA8nnB4UsT+UfMUFOjTbfe4Xla9sRAEOwhoKJuuEM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
	b=kjSmd6XHmoOIJIBwe4fLIf+b0OXlPpnXTzOT2rYOpttm3YRTLER7Ca42D6c7IXXDFItW
	 vEIPtfFnnBTHQEGTMOZcxhxK4bEkGtqeq363jsSLhctKzWsk1DJyBeAiarHOh/Up9Vz/l
	 3Yds0XbCAD0jq4t1bUohxeSoK85ApVDms/XTHrowj1BP0k1Fd/kOO8oRhmqgUv+k/hKMU
	 Sk6H5n/v8eUgPdTv38U7t8EhLMHfzd7y4suiWb6W4N7ih6dqoAhDtcwzDTehEVNRSJO7k
	 5gpkY91IUD/vw0h0JTsBTvsuJeC9/CfDW9uAxkoJ5+srutMS1D3Zj1lbXo39s4nactQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B88606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VVhpuycn
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862d919fb1cso166288a34.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 13:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796766197; x=1797370997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=VVhpuycnJftBWuH+6s0wPi2BbVwhfWezUZF077X9kp8yGRQEQ/adaA7zP4kaZSoCRV
         HdCaOOsHppiugqiwwZDNde2kmC5MXIgY5AD2NVZrvvoNltwJC5MZ7PA9tIllxhPuqbPf
         zKYYTSObEEVF6sonCz2d6mndFhLekjPQlDikY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766197; x=1797370997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNlq1uDai8QEs/bXueZVDLcwcj79UrUs6LHq1kyfjrU=;
        b=0P96/8ac9A3j+YEbHDlhqTpGti6KAN+krHw4EQVml732hQAo9HhbpuXZUS0hHjl31y
         W3yoYHOdQdhICDC/c62MrW7yTiLfOQ0e0j4YptDFTUV/lxRhPsRB1DddToNb3U5s8mTu
         udjSEd99sVmScbJJ2CX9YK0cSk6ybwLjR+Knndybsust6rEwGjrOyxquhOdUYbjThK3T
         M6vbxoyRtAiCV3JkylLiTh72luY8ktbphd8WdkqLev3NjPH2Mtw9Ns3gw0ysybxp6nbT
         cb8rGuRBoDPPjHszhv9Igd2Ihb02yK9JUgb2suNpb4RZDFLw8FQFcGLLekOi7jz/Ymox
         diOQ==
X-Forwarded-Encrypted: i=1; AL+hErHUQAVVTlCEH+dKorjVegXQH0HasylOIxghLuwIoPFJ+32UG56Efup1yFTr7uO/HNbZU6NW56EiTRc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9830CMc8rKQMGBBgh+TAkZHhw+FzUrymHKpyHXyCB0FbgfSezc
	1eaJX80RcUZoxbzfVhOqWdvqyFPQ6lwdy5s6TKcjT0PgXJ4HqGSVsld82bEeZZhqlsU=
X-Gm-Gg: AZFdTZdkN18jM/roCani3wImssAXSrpbDz+Vcz5E71HghY3qoORvqdUpYhLT/hnttwM
	7vLfcIwHXsh7bTBr9zMMhpXkd7HBhosPGj08LbTBmiO+29dP3EpEpREq2MEV/+ofrxpfOuAdi0s
	4UjBe65e6CWNNtkWmUFtCj0XY5RMmFsB9lHadzNHEziwrU01GEZ/9MhOQXzbAT35n5tOHP5jnFi
	KgNPL1n6uAGWEDglqsVYB/fJ7iW2B5NASRv/ko9UT0Qvgg5jKaGwzmb0PgvkKq7rK6Z/58sNtnP
	8di0zqmQ6ykW+RDQWYwe8/dRRD4fd1yN//0dZj/CptHLPqXUsRNxpQk7W+jx+Us3ylY78+kdVZn
	011Hz2/hSl7emlu+Mbd3hcUxnjVSQpU0AI0spBX08J1sNSoGOtNd/ZQSA0mTPGWwgI71sxPDdxi
	IgOKmwRNnCNvCqWsDkuoyVpKIJbMz/vdxedfdLkq/yEizMllfJupIPfirx/jF/NONsa9YgmgYrX
	LDgq9tXqsbLi5ZFLsAlSXsSz16ccZ0hhlMec7Kq28PAfs9f57fF12SnnbP/+cqtu1PloEKdzrW3
	yPPKQkhVPlV5LCGgz72EGH136Eoxari2HXhsfg==
X-Received: by 2002:a05:6830:3499:b0:862:8364:7962 with SMTP id 46e09a7af769-8643c46c2a9mr524137a34.23.1796766197422;
        Tue, 08 Dec 2026 13:43:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm375750a34.1.2026.12.08.13.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:43:16 -0800 (PST)
Message-ID: <21fefc4f-ce71-4363-99fe-2f1a8fb6e03e@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:43:15 -0700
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
Subject: Re: [PATCH v3 0/2] usbip: usbip_host: remove legacy rebind_store in
 favor of drivers_probe
To: Lucas Pascal <lucas.pascal@pqshield.com>
Cc: jeffinphilip14@gmail.com, gregkh@linuxfoundation.org, i@zenithal.me,
 shuah@kernel.org, valentina.manea.m@gmail.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 syzbot+af76b01c9a0f0ab60fb0@syzkaller.appspotmail.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <eeb557fb-7ae5-42f6-8167-83c3828169ef@linuxfoundation.org>
 <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261127151513.356045-1-lucas.pascal@pqshield.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 08:15, Lucas Pascal wrote:
> On 9/26/26 13:49, Shuah Khan wrote:
>> I want to know your test setup. Can you reproduce this with usbip host and
>> running bind command from the tool?
>>
>> Also send me the error messages.

> 
> Hi Shuah, Jeffin,
> 
> We hit a crash in do_rebind() on production servers, with the usbip
> tool and no fuzzing involved. In our case the pointer is not NULL but
> dangling: stub_probe() saves the usb_device in busid_priv->udev without
> a reference, and nothing clears it when the device is disconnected.
> 
> Our servers export USB debug probes with usbip, each probe connected
> through external powered USB hubs. When a probe stops responding while
> exported, closing its usbip connection makes usbip-host reset it; the
> reset fails and the hub driver disconnects it. The "usbip unbind" that
> follows writes the busid to "rebind", and do_rebind() passes the freed
> usb_device to device_attach().
> 
> Kernel log, trimmed ("usbip detach", then "usbip unbind -b 1-3.3.4"
> started at 08:24:36.9; 3-2 is the vhci_hcd side, on the same host):

I no longer have your patches in my inbox. Please resend them describing
the problem and your proposed fix in your own words. Please include how
you found the problem, how to reproduce this.

thanks,
-- Shuah
