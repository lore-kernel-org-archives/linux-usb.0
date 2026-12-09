Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849310;
	b=HqwfHBgz+5LdMfFoJbD+b6hsn0VfM9yB2nHrDkrwiIX0n6FQtoCP33O4S/Y5aA+Ogp4x
	 vE917amIUay75cg/sBeKx0ADneDZ2hl6nrU7466hQh2ddVDyuA/tpyPS8kTCZc3rT2fgC
	 +K7eVROcizdIPurc4zoneaOd9NIj2P5tSAO9NC7qntoHlPjjhGNALdN2iZHgM3opCtRVP
	 xoopt9AVC23QWDa/ryakcSaXG4VzSRfIagHLr6QIdUj9vZGIR8ZC9q7zRGfjDXZmZkoDM
	 C5j9xtMSzAQMeqVr4aXTdQvFOE3M/8dQM8zUvKiEE95BVeA7IrO09kVO5ufm97ezUBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
	b=geONuMfY9dZ6pV9UQP2nHipFsEuaNXcegC9qZzO9EAUHGTmwM4HHw3ftHGH5pn72jJf9
	 6YyETNTa4OTxycCL5lTihd7AE1szBVC+zJFJMyfPfSywkL1wa8UmTb4SyqqNH7piJszor
	 J+bnGg3Vs7oMqmeU4enmECEg9vJeijZq7A/bB7b1OTd+LYri7AsyRu+eVVdpu1Kybcsm4
	 Vmv5H5hJx0XmCu2175UyXldU+ClWstYOXnRNgLtkPhECc30YaPzpZrAa1NXcK3qcqgqOC
	 eNsFSWSwZJvxkldPjmRowaOFOkeoEoDm9udaidF1OvGZ9ljm9roX69PqbBNuRL71BPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFLVwxRo;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9C5606A32E
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 20:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9C5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFLVwxRo
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b0d330acfso208689eaf.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 12:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849307; x=1797454107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
        b=lFLVwxRom+UV7o96FjFEo1SmZwBoCvZO1Die1chraERct134L0hj+CfFMLXWu4F9jd
         dkxn3x7Bs937DRY/St2skHdHAwudwhJvXVjvkAp34seZEGz3wzBWzZbDoaE6aOsNjGc0
         ArQShjszJVJJ8ypswqSftm/gVIbh5Sm5pVsJ+OHsY/f+FLUc4vh0yyquPUxdC0QBBoaU
         0iBMKSOtjrmmJZZOmok2NCZXCgWZQlGsTIpmv3k8JUgdwzGhXWdagaZE7GFbngMrsuXe
         x4nI+hxdzfusKRZWdY7tYujxlk2pCo7MXOGOGqiTCGn7t+Tvif7ma0o06xeTpABF/3wL
         9oWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849307; x=1797454107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EHSOlXvbFY3IM3mQIaylsCwEOOysI8tSPpEg9DKtNBk=;
        b=fhpCmmhoCEPksl8K7xNg79sszDrjANAR36LkuDsZezepgyaUG9zUGscz1aBveaDFUx
         dw0kDpUf8y1dyGJX2QpZh9aB4pujnDB2iISy79cmAj4O4jODpYZGUulsA4TND3GVgfId
         Rzfgx6HB/8NU8pS7eN1+Lav/x+MfRumbIXwyETJWfGI9VYUjnrVIxmOTMkHCbioaVP0u
         +VqeS+ovr+zT9+ozPyjV1khi4zYYZ1Cd3stlh7rRnx3h7EebRNzpVNO9DQdFI05uIRhL
         TMuTDzXFWzHeG0Goy+950ochknKmwtk5LjtX9VIBzBe6+p2UNo8GJfUmXQCf3Jd/0ARC
         w18Q==
X-Forwarded-Encrypted: i=1; AL+hErE6eZiP0oTgzy/k0B6p850pZuNu6FlX1xoN4ZMfF87PD0hLFS8hgV4aicMS5hL6CgHIgDHOmMzhznA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r3zU+z+jRNWvFRX5PyCRXn66zijTovuX9+B+yb4Cq4jD6uIrA
	QmB/Ifen3eog3KMmaP4VCbljWgwEc2+r+G/4tCH89M5OwltMjGADsZb4
X-Gm-Gg: AZFdTZdLZJM0xJyrQrSohYWepCIvHXstWXGxC/LpfCjj1bPAAi7X7r9tTZFiuxg+GyA
	Y+VNoFFGxmYCsjDHkDoGiAcPfEvlOnRnQ4ZSTk/jh8JH8lK3lz/d20juGTlwVFRK5ShygbRJujZ
	2k0t9KZ7OEvtCiQPmlZy1zQSnDHgqejZdERCYk5yQsDiqPcfQBTdqVuJDGPkFTRClBm6G8jzwAn
	LZ7CKLjTUJmxMsPdOSORkD8l9Lb9ld1pCV2s/yD6Wo7r7GFdNyd480u8KMTIHPYplrwNXhhRN53
	V1OvKdeDsELRszpQptgZj6lY56mA09kgKgXdqBHrHDoiFTX/gBvJ1AMYzPMC1q+BFs4uhqwrNAj
	Y/dmqZElwIj8C6KyvOWbPg8sRGuG4lhALPV1NNzavTVhFv11Re7/OoH/m9e4bywhzBgVsOqZR/E
	nAaLyDZP6cVXQP8c6UY79Usuv9EZxiV5+xYBJvznY0H8meLv0C/OBb+EL48SzF3LAYrIgGjDZxb
	49rrBG2FiwPN7sPDN09RrKQLCJ5rH1J77gA3LSsEapkqY371r2B+KeqPGY75ILmJ0KkVDz6R2D3
	SvYbrb9V+sdh9Px0AfIaJpXmHZP/un/4aDSbLT+0UpDeaC/q4N05hxw8PrElA5V/8FuJM7+J6db
	I6oYgCS9yIhfcuXir
X-Received: by 2002:a05:6820:188d:b0:71a:f6be:4089 with SMTP id 006d021491bc7-71c37da0631mr565077eaf.38.1796849307630;
        Wed, 09 Dec 2026 12:48:27 -0800 (PST)
Received: from [10.192.50.184] (mobile-130-126-255-142.near.illinois.edu. [130.126.255.142])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1e1214esm2701308fac.15.2026.12.09.12.48.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:48:27 -0800 (PST)
Message-ID: <810f5399-0a5b-4a65-99d5-e2ee3c140589@gmail.com>
Date: Wed, 9 Dec 2026 14:48:24 -0600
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
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: Steve Glendinning <steve.glendinning@shawell.net>,
 UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
 <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de>
Content-Language: en-US
From: Zijie Zhao <zzjas98@gmail.com>
In-Reply-To: <e1e7601ed2daed9b3bc943b3beba38e3@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 5:22 PM, Nicolai Buchwitz wrote:

> On 7.12.2026 23:12, Zijie Zhao via B4 Relay wrote:
>> From: Zijie Zhao <zzjas98@gmail.com>
>>
>> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
>> read the next status word past the received data. If the length
>> decoded from it is zero, no bytes are consumed and the loop spins
>> forever in usbnet's softirq receive path.
>>
>> Check the remaining length before each header read.
>>
>> Found by a static analysis tool.
>>
>> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet 
>> adapter driver")
>> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
>> ---
>
>> [...]
>
> Fix looks right. But IMHO real hardware can't produce such a short tail,
> so this would need a malicious or emulated device?

Yes. Each frame comes with a 4-byte status header and is padded to a
4-byte boundary, so a working LAN95xx should not leave 1-3 bytes after
the last frame. Hitting this needs a malicious or emulated USB device
(e.g. raw-gadget). If such a device does it, rx_fixup() can loop forever

in the usbnet softirq receive path and hang that CPU.


>
> Makes it probably material for net-next - but that's for the netdev 
> maintainers to decide.

Fine with me either way. If the maintainers prefer net-next, I can
resend it there.

Thanks for the review!

>
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
>
> Thanks,
> Nicolai
