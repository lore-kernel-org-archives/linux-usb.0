Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647571;
	b=HOn67UdfB69GrRacYcediTAlasA1fV9K4KKXF6jQBUFI4ZtsIdBwWtlZzlN8OrJBTXKR
	 cMnaP1YS4AwMtnMC6t+JcFNfkTFZYoe5B9XziFfnWNnUDd4B8w4TQL6SdJeIMIPG93fbg
	 +pgGgwrw/w19PLRJztc8LNdo/jLgHSoGEZYZIPM4B/IXXFAAiQ1ATSUZVsxKhvwxjfd/F
	 8lecCzOpq5BMjkJMjWjOuGIb8WznD5XO9etLPSOyf3MAMTr6jZI6uTURNishy3F9VQqne
	 GQAlwwwzHjU8XnxFWmpmaxkOuGOQnnd7kM41GoAZD2RT2+XcWdUysCBbAq4v8Oqr5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
	b=K5Bax/5/xH2a30xCKLbqA1N9mOGZNbwHJVh1ZOmQJ6eFLif40zoWF7jesDx3EAZZFxQg
	 4Vl9+xT193XoZV88CFYyJ+U++xwnzB+G/ow6pgdtX2fKK8/53kQyBHrlB4GOCrjHMvljW
	 9ibAOnd+gRwAPPO+0Z4m2X0Crij630uN7KhYUGwCUfdtf3RsXQzUxnnG2yqBHz9Y03znV
	 c//ccH0deOf3Vu7MAcvDqKFhYempjadaxbM6kl9FZ/8ga5Tvc7S5rUsFGdlv2Z8jCyCRd
	 mBzF7Nh8r7IryzeUxRXFKYpPB41+jKEvpZB/y8rR0Czn+bgZ0tmn7FKmTkfICISS7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a95VmpGh;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA69606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA69606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a95VmpGh
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3397601f8f.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798647569; x=1799252369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
        b=a95VmpGhYTELBL4KKb/clSbu0YZ09p80DbUs9PBn596o1PHkAdx4RDJ/HGafaNW9D0
         PP3dlXJIgkIy5My64EXqWytAJOGA+fsRXm0adLtEgV7HvXr4dCr877nquyEFM5FJCdch
         bM85x972xYrxP8bWcKRCS0UEVTLFu2bFmnxUgh8TcgYLExCosDqkzNyvu61rhtjcqqDN
         jQVxwx0IDhnp6FUpRFB7QvThtMK2vMOCfU7aUdUCT04IallABlMb7929rmRr65C0tdyS
         ZHAHdDfOW3p2TFojtzgTwnbObwKZLj/9+qnTXk0X5U1xs9jjxUl/vQFUdmv2xIWWn6Vk
         FgOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647569; x=1799252369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma+yviCnE7D1Cdz0tzstT2X/lr5wTEmobXx+ahDtrQk=;
        b=CfKn+ViKnMVtFCmtI7YKaNCjnqqCAUm9Wr91zW+fHwSeqP75NGkTUpi55pcH+FRFqW
         NcoHbNxS/UDZRgUhMhnzOJeAJFDaAGni27VeYwg3FjWwXNYumi2dEW6Mrn/Gg4IjmXr5
         /5HhUev2pHWxx1gHN8iovP2fIOf9czGXn6k1c8hXdIvCHgyicVjoMDmblfv6D8J3/K6E
         TphJftiMDbnKY5J9yMd3/iQy/sKImjOpuv7lSVyVT1JCJDIKtFOtvd0mNAJ0Gyafa6vk
         lqG5h74AWMPH3EpVcAlNhM7+A9PrCUPQkwFyl00DFB/ZkRM7Dn+/r4M5oaD842DL/Ljo
         38Mw==
X-Forwarded-Encrypted: i=1; AL+hErHfYhF570V6DEA3xk3u2F/PAU9pbZWjQT0sW4J+SSg5nQc5ilA5NsfRos9xFATCSsl1JWFE3zxELDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy1gjkQGJJM5YquwqXgoWlLBKrll/JHn62ugF4hx/b5lFqITxm
	YFzvUA0e/s/GlkKv6PGQaT5kOWvfgSlnB0wZHpTVmMuQe7XTIEOY15tvrrUaozIH06E=
X-Gm-Gg: AZFdTZc1RqOgArJGc/47vy4sY9NiFucaWzNX9LyGKKTPX1CS11MxHagamRayrkRA9xZ
	iq95Bi1ii26faRVcpJx2pY+R9jE7IOmFKVxDcX/ej+/cgUWJsobku9/IMkL1GxwSIoWKMl4va9z
	Gm7AIcZ8yroJgAnX2dLc2C4Ybs7c/tNQ8+f/zX9ql0+fZy6k5ulIbPC4vE4e/rVNy4MEuyS+V3a
	tWjAjdQsOSK1uGUpmpCF+NNhKeMU3NdVj/BayOOmEj43Yuz7xO70W29ghqKROUgOucY5bU5hNQb
	Rq89KbdWhDIuA7RvLkAV0CmqsfA2oYi6yxwUFGfGY3U1ZSYQs0zaK/mZm35vqJleM11CI8hkGEL
	0LCYkMZJG1AMC+nKyVeXkbqmYuaaGZ7ayvDtpRPeIMKsdqXLQPbQjNb/s9RDCH7mDHbOaj7kVLI
	pt1jspNCO/AWKJ/xjNE+smlU1+VdHYWahHe8pIInxEujBfIiG07nrNXceeObYyqd842Rcc4UMTk
	OlvEmnTc48rMS93GoPztw30amrukEXuk4i4Qs0wvQ2gWzn+OTw221ZmxLzgN6LXBYSpzMPrIaTm
	cf0knj5j5KDR4cE+F8aPgstYCfDDk9x5lCIf4WcjdVwFNn4ZvEkUKS6U3twqvW9T1vMX9+etPuj
	VXmM/RGkv1ZXXsq7MfUuG0ruw0EHY7HEnvL96
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr43245118f8f.19.1798647568787;
        Wed, 30 Dec 2026 08:19:28 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17c8b435asm4675702f8f.53.2026.12.30.08.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:19:28 -0800 (PST)
Message-ID: <4690023c-1909-4f54-88ff-4583b0f1d1ec@suse.com>
Date: Wed, 30 Dec 2026 17:19:27 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Almeida <alan241093@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261229170442.621087-1-alan241093@gmail.com>
 <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>
 <2026123026-overstate-maximize-341c@gregkh>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <2026123026-overstate-maximize-341c@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.12.26 10:39, Greg Kroah-Hartman wrote:
> On Wed, Dec 30, 2026 at 10:20:48AM +0100, Oliver Neukum wrote:
>>
>>
>> On 29.12.26 18:04, Alan Almeida wrote:
>>> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
>>> is a different part with its own firmware. It uses the VID and PID of the
>>> genuine board (2341:0043).
>>>
>>> Its firmware passes data from the host on only after a short packet or
>>> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
>>> stuck until a shorter one follows.
>>>
>>> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
>>> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
>>> genuine firmware.
>>>
>>> This does not help with another bug of the chip: it stops accepting data
>>> when a single write is longer than 1024 bytes by a full packet or more.
>>>
>>> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
>>> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
>>> without this change until a shorter write follows.
>>>
>>> Link: https://github.com/iwtga/uno-r3-fake-16u2
>>> Assisted-by: Claude:claude-opus-5-6
>>> Signed-off-by: Alan Almeida <alan241093@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
>>
> 
> Something went wrong here again :(

Thank you.
It seems like I have to make a bug report against Thunderbird.

	Regards
		Oliver


