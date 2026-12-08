Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724799;
	b=cQ9xffJw/JjIVjWC8NfRbJAGv0vqosMRPCSEUi3U//CZgqAwe6KOm8p47XOKDwtMjIQN
	 DEtc2XWCJTEsEFpafAJPhQwJVgIXRpF5EwQiCkpVS0t5tzM125Kb30yypZLLCS4PLqtAa
	 ScDO7aDpIddWVVX93e2iLPhkBvfm0gvAn4aatkCC/PD7oHLJTTMD4ec7tzCmAhaI8Z5JZ
	 awA4Z/3f2jVqzLy3XIEYtdFfs7B8vHUveo7AGJwwQFIB6Ex34hG13pAIDeSGcEasncFCu
	 BvIxXOlHtaJuEjmxK/D5p+/CFlGAnJ0einh2mMwI++fu4G16gwJMUP7okcZZpz+fnBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
	b=y0uIQIdYAxASSv0xfHTATSOMnlVEqr3tJP5gPFNbdWzLqRMS72OpBqvDbPD5okDtAJ/h
	 31V1h3xkUC77jvuBqwuhfhbDfhkWVihGcxXrCiqYW303l6OeMKAi0TeNnqaTNyOnul6SZ
	 NC4Jzw9tWAbVFsW+TAFcUr7IMO6ueJxxNPLw5xcYa0y7AFDDqr8M+Lo/CXoqr7Krj75F9
	 fytuCZ0S05H8RfiK2AJBbwMGOG0avzMtoCfu5x0wWQjSHNoWNn7ZyzU0HPtnM/Vpil2td
	 q8hfEBeF8DLnutL6lnsW5A+GicL5fdsap4AMntRKfjCaRPlo8uhqoHTDG8eGo+4klhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WVZrI3QX;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EB7606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78EB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WVZrI3QX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6230035e9.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 02:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796724797; x=1797329597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=WVZrI3QXh+w7qPuRVMpfvspJ6CSvviKN6bS00sNZuUqQF1WOToguMNTYZ6euDeW4Ab
         Q+nOjUYFTZEdL0tKpOf3am3UiIfOKHZBpusVNEi/D3G2rqbtO2ICPWCy0xRLSGT2vy7q
         H6LQkUjNJUPey7moe0omlkdKEFq1zI8jScYhGQBb9mxrLFbAExVHDE61RWWCRMCedFCg
         hSeKmbEALK62z79pD+gzWRtm3/306SWo6JaBYBF1Wvt/MOA1UfCVViB7/jsboMpsG2gK
         cGogaMgs1ytGCVSX+eZ3P2tjGuqK12TzUyo3HNu5qf5w91YRPsHfkZeSjWqUiSD0tCHU
         FiIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724797; x=1797329597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q60f6aRIQEurB9koOFHE+WTEV6m4U4AOxgYuYCYcNXk=;
        b=UH4PIW26ru7AtDx8HSSDeTlAfn7exI2j84nHI8QHotkBa161+saA9xJkjekfbzeGfQ
         MdBMnhId+6LLUBSIhZUrOPo8uFJlT5mmZ42opO7L6X9vIDKzy4EZAm3QbXYzYt65wSS0
         zUA0LTLkpzLBv1AKIAf7i2gntBC2XTxNxWHnCQzDE29qsmIuw7Us/Dg6jHuohLlrAKwQ
         8d/M7dPkRZ+fSAmIn/4sKuNIH0csQq1nbT6uBaeUt4N8rDThX6LZQZJbdBryoqLxRHig
         POP/oiPvXDzLwhG6/MBgkcV+pknKrdgQzxUfbCm+U1ng8Sq949WR/ELy3H1GkzrHolMG
         vkDw==
X-Gm-Message-State: APuU4Z+wD6qoRhsktMFmFRx4zTMWDcHCiJQU3wIXAQj07k0uiw6KZuJA
	8Cja31V235G3FeqSfkw2mlNymScHZm24ZP+T2FZUcTzz3W89mTekh3GIrd6w4eFw8NA=
X-Gm-Gg: AZFdTZfFPT1keaA1sG+6vayFWhAy2231lXPRnWatMa/AusXXuElecAVE81be3A/XHcw
	ZPJwZ+D6f5o49dSl94NQdU4OVzjLRbx/FAKseJmoQmR5K3dSyoPEJFK4pxhDWEncjhUW8pzps59
	cds8vgjvOFPn+gQtbQwrOvF99auejq+YbB10OQN8xWxCYEfE3xjPcSB1jPTD7V6N3+XExsJ7q/s
	HcxZR6ceO+Z6oKaqrv4qYUf4BknQ48AmBEnO6eYS0xXv/J+7wQ5+amlkbhOvioC36jYQ5sEc6SS
	Bn47DpwLBFCPUXLLP0eNZ9pt+5GHa1TOdLkymzZyC9sN3v0VSo8vV45x0qJOFT4VJJ/nmnfB7GY
	y/hiZo2QTm7aYv1oULuzRC1htS1hk6I4e5qrU8FbbwRqz4bnqyna2QajzY+BvRjbFPbjOo34Kyt
	+rcM6SYr0BisHwNK7iBJcXx8G07hET7FKeQa0EOJXd1cJTemg0b7Z1u13cGA6R/p3MMy4k46KX4
	VJRSJNUbrij70nTgMGKHUQg/iYrKrcAzhNB0fcnwtHl3AQHLqLcbM2Q9pa/+HN0fdqV4ldFdPDh
	n6jQ1sOw4siQtr6yrFu17soIOq47+I24t+epRkytNkf3QZrG5iyJuJr3pit3+HIyEDkBaLByd4a
	8R7xofyI5f4PKXg==
X-Received: by 2002:a05:600c:6612:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bc06bc3956mr42698645e9.12.1796724796894;
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba19desm50285115e9.3.2026.12.08.02.13.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:13:16 -0800 (PST)
Message-ID: <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
Date: Tue, 8 Dec 2026 11:13:16 +0100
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
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Mateusz Sikora <ms1qaz@gmail.com>, sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 06.12.26 11:23, Mateusz Sikora wrote:

> I haven't measured EHCI or OHCI yet. I'll see if I can get an older
> board with both running and check the 64 ms estimate there. cdc-acm
> poisons its 16 read urbs one at a time in the same way on close and
> suspend.

Yes, and that is inefficient. At the time that was written,
the modern methods were not as readily available.

> The last row is usb_serial_generic_close() calling usb_unlink_urb() on
> every read urb before the usb_kill_urb() loop. If you think it's worth
> it, I can add that as a separate patch in v2 and do the same before
> the usb_poison_urb() loop used on suspend.
If you really want to do this efficiently, use three passes

1. usb_block_urb() on everything
2. usb_unlink_urb() on everything
3. usb_kill_urb() on everything

I would very much welcome if you could centralize this
in usbcore so that we can share the code.

	Regards
		Oliver

