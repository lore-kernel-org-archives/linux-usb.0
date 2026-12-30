Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624952;
	b=G+pDUXXjlMXGre/vaXqEoDoap3Oeuu39Ltln9BB9NlbTZcFo+IflCIvwMTEhPLNY7hgW
	 cVZU17O0IOB5u4NYXNg13mG8h7TMaf7IHEm7QVmvGlrbQyeLwdmWyg6FLg7Fdl1fsSOa7
	 N9hQSVFF9mJ3/gwy6T5OOaahHlGytm+o1NPB180UAg6x19/x5Nz7rNUKg2Q9fGlufLajG
	 Z/RioRA2JdWIBiCY8P1OwDjm5e6RPtbrb02/RvIHJmDH4puj68Dp+Hm2G9sCwKpq2aDwD
	 mXCz7owzwa40wS4Hj+/MQ5AqCHjZ3r/mby5q2fswxVmk38RLn5Yy3TsR7uOpmmVXUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
	b=QSrrCH79SwDXCiDgRe1dEBKMRVetgxlJTt1vpQeP89+QSlmJl2FnkcuVjBnUJ2eVWZU1
	 sNb2I5ZTat9LPJCZ7Sg2B0zHtceoAShsDxGSfq5G0gkeQQiFP7TE0oXA27BCMpa09OnWv
	 6NYgX+RmEhj7j/8s7MuPKGDE1ZyyeuUZlyf0ONQMoSR/SQ8TLbXWRU2GuLN7dx2B5e9K+
	 87P0+em4fzPhWN3RIeB+V1uTC4FIOer+sLNO34U1tb5cbT4boQvH/g6+5U3hO4eF0QcXA
	 2X/qPVxHp3vcIqTgQWT/jSwy2XWzdx7T0GLF9/Ujw8uYmlaiiJ04KDxb4nE6+7RWvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B85606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B85606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CIkEFIea
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so62960125e9.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 02:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798624950; x=1799229750; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=CIkEFIean6JGXs7TzzGgt9/2fFi+B4smCTtR130lHYGnzP0wBOG+lIuNxr5h3DPuDg
         qtOxajtJcOdTKJHYGsW7o0xDF5PYvx76XYsVQUNuktykq66RAj2198lkPM5jXDpo0Avd
         NJzLJOeoJFAmmuQVt/h4Rj9IwfK0p3XX+uC8dNycKMnkYWA7mVWDt+ct+c350IlP81nj
         8BE0gUkKP5N8YLf+LWmiJjHGOgV6Q3K6NcXRGsA//75j0t8l6qLUiiEiLC4f88RmPrz5
         6dSuDVDb3h0wz6TSVRgV6q+05bzwAAv+mlDA8paLtey/ckGgqB5lCqm4zQ6gz5Soh0R4
         aB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624950; x=1799229750;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiwY39cXkQ8TCxy2UO+LN3GIml4UVqX8JZlBeYNKUcI=;
        b=czytXPvRwUZqgIdducEofM4u9Kx+b5SegXULPyu7HNPJ5+/vmlpJhNM30heeDenonQ
         Buy8bYZwK+uRChBjCYdBa4iLfXkQZRQoMXpJnBNce+ed+GeTdEfX0K5nElQBPQTWVXLo
         51jbtY7+UbbPSvSoDuDXU8cQssRQV8Tbu68Dgm6j9kHtcRyVcmLiM1wRDFqRb9xVKUFy
         BJ9iKfTT9j0HpCrslUEVdbvSBTB8LgBGk1dj9f9AViE3oli+/4yrFioF/Rn7YXIxLuDA
         KDaG0FC78OOS3tv0HYHbiMY1is7sJEwZXjnrmTYOH24gYs4SuJCorNGYIOfIPJbdqCXq
         6SWw==
X-Forwarded-Encrypted: i=1; AL+hErE7ZRGggTVwSKdC2Vd/IeAQE7ADbgP6mGAgwzVm+1zmD+FuxA3eIfrQxuWI+gtLjECq6JPOHl41m9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4YT+es/mRH3ndL7NgQ6raISiq4GHKywPF2yfh7vr6IHOJjFh+
	p3cJ/NUor8VxMUpnn91+ivmequ6+MpCb6V5d+H2N2IiedyVJu0al8zDIFP+5HDO19XA=
X-Gm-Gg: AZFdTZeb4SayP6Hss7E42z72PQTDZd1qgTxJO4PUJ7JfJVwuOOoEuIWtW1P6p21P2jW
	JTI1WSwed11Yql+A9N2iQBtqlatEu2bWLUmA/VjUWuEqE1/S8VmZJ0gmmS13EKNOdKVYguDAToh
	j8EZ4KM59Fxdb6BPetpAl6CTtbAX4fHC5cxuSVjfypplQisjfqWvRgaizesTSooAmfv20/aS1UU
	T9K/a/SGG74tvqss2SFnDXoz9XeLe3iWFq4PRh850ZX3qD+OgH4Kyo7GPQ6T1vM+0Mu+pyWDQ1P
	pXNGM+wrVPSmLgA0fZG6Dp7F4N3FNDDiKKR8GdRJSF3Hfk2M2fDGic3ti5eCuYXTkA71mXNiQl6
	aMO32FVUkz4xpmxfU1xJs9qInJYeHIOY3st2AAome9c8toQVNFf69ktRTVgc3aEJo7gRY6fq99u
	YQeZQqk6LgNyFGfFMwv9JIGmwA9LPcct4dBCl+lSqypCrsJygSunvg6RibfKlakwFCfNfKzpPag
	mLrI6VjQwdTCVcIY1ifhKxmx91vJzsiq6TdeFcHCv9LxP0qJzc0snOR7PStMaGu6YlBMk01ecKG
	0aWfY0LLdHIkiats2O6ETCuAeyJYO5J8i9+6QfGna5BM9BodqihZC3gGt7lr9C5EEAx17HlpNaR
	MIvrRa48L2PZaSAA=
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr420373635e9.5.1798624950412;
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm534857915e9.10.2026.12.30.02.02.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:02:30 -0800 (PST)
Message-ID: <97d0ffe6-a9b1-4e1d-9428-2ab5d4aebc4c@suse.com>
Date: Wed, 30 Dec 2026 11:02:27 +0100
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
Subject: Re: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across
 usbnet_stop()
To: Yaohan Li <shunsheng1218@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
 <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261222084816.1993819-3-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22.12.26 09:48, Yaohan Li wrote:

> In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
> usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
> before submitting or anchoring a TX URB, intr_complete() does not check
> usbnet_going_away() before invoking ->status() or resubmitting
> dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
> well as the rx_submit() error-retry branch) can arm dev->delay or queue
> bh_work while the interface is closing or unplugging.
Hi,

thank you for checking this.
usbnet is written under the assumption that unregister_netdev()
would make further calls to open() impossible.

I am sorry, but is this assumption wrong, or are we talking
only about drivers like acq111?
I am afraid that is a basic distinction we have to be clear
about and also mention in the commit log.

	Regards
		Oliver

