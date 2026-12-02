Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224338;
	b=fiHUWaybDYD0jDcNC3U6NPzUBUSHlmiaWE6f7aUbJIIRevDYSJT1s5TFdhP/XdeO8Nlb
	 7NA91AlJmq5kDHXm5RQhlmPbJ+I5zKT3XaYBs9DnV+oFLO9dFbrwDSvaO9uHawFcynuS4
	 eLKLdDyL92jKGFic5KjaQSVQJGRa8vqZrfZeH9Du+XPChk+gHcaUm0rBvNJRQpR8obGA9
	 fVntUl0ZFg6aOsAIuGbZV1SiwBJS9GxehjcIH6gDbc7slFK3VycktE6Jn7myULOXx7NYZ
	 kHWnwg/m8stx70Pw5u9s33Zsw3is5fjj6KP6+dFNWQQW0K6I8bYHHWq1PGqlvdo/jEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224338;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=86UntKuCnPZ84FC9uQgjKdkmSzfvrtmo0xXtw2XfUlA=;
	b=RUKwTalsWp1Ww1KX1mMXEQZhbKgWRbxu6r/6oERbW45O6MvKZhW2Q2m1cIYhR/fhAElQ
	 eIGAQkjHfwDYt8AVBt9ph9rYXXuQ4E6+3TMrkycb1BILi43VrqIz7wt9oSxXaylStsz0D
	 t0Xyury7qkEDuZJbDK27RV0ihvAH0YxwsrIJ2fKXqn/8HDf9uiWktbm0qtgog1qINUtqd
	 Tzm7LPo3EAqHD5lU5tK1zGlCo7sBmM8o4xacQ4Oymr4rOxa+cLyMWHf2r0G6AQhP1CGQ9
	 oLrgTQBslKPNwufV6dqFZwoCCkqg7VGLMPecwwaLKkO3BmgOy4Ztmf1eiwbc5B7rWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XyssoNCg;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBD0606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 15:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XyssoNCg
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3gTu3QWd7WX9BowLAgfQkkM2oaR1Ctti9NsNG6rr1qY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796224335; v=1; x=1796829135;
 b=XyssoNCgvVoP5nH/0+JZgnAqZj1pvB2J+vfnR3ezll1jDPiuPlvrQolYICjNQOJvkL+VUSgO
 TgzSeui8QbY+jRjaJKALSFzhTLxwr6tI/jjaPie6gsXMQv3/iGyAhxB7BJNM90U/Vc6u1JIIzIo
 lPphHgD6tFe4ldJr5nnNZhmc=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 26ae7c5928ea3ff1;
	Wed, 02 Dec 2026 15:12:15 +0000
X-Mizu-Trace-ID: 26ae7c5928ea3ff1
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb25c3d9-a352-4afa-ac21-415554a6bffe@linux.dev>
Date: Wed, 2 Dec 2026 15:12:10 +0000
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
Subject: Re: [PATCH net-next 3/3] net: usb: ax88179: Enable PTP
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-3-8148c402beaf@birger-koblitz.de>
 <b0be6f63-f8c1-4d6f-99a1-bf709e70dfd1@lunn.ch>
 <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <74970c25-597f-4a33-871e-f46db5606acb@birger-koblitz.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 29/11/2026 17:24, Birger Koblitz wrote:
> Thanks Andrew for reviewing this!
> 
> On 29/11/2026 4:48 pm, Andrew Lunn wrote:
>>> +static bool ptp_enable;
>>> +module_param(ptp_enable, bool, 0);
>>> +MODULE_PARM_DESC(ptp_enable, "Enable PTP hardware timestamping");
>>> +
>>
>> Module parameters are not liked. Is this needed? Why not always enable
>> it?
> I was not aware of that. I will enable PTP by default. That it disables 
> NETIF_F_SG and NETIF_F_TSO is probably a small price for users of the 
> AX88179A for the extra PTP functionality, and on the AX88279 no impact 
> on the rest of the features whatsoever. PTP also does not cost any 
> resources when not in use.

Is it possible to dynamically disable NETIF_F_SG and NETIF_F_TSO when HW
timestamps are requested?

> 
>>
>>> @@ -182,6 +190,7 @@ static int ax88179a_suspend(struct usb_interface 
>>> *intf, pm_message_t message)
>>>       }
>>>       ax88179_set_pm_mode(dev, false);
>>> +
>>>       return 0;
>>
>> Stray white space change.
> Oops, will fix.
> 
> Birger
> 

