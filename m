Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342652;
	b=BZLqqR4bMy/hdO92OU1afRMYwS4WxNBEl9hcb8jLY56pXYwoQAcpWep1LWNyDZLYnwIe
	 6aNmAqy+sq6vL9IiHfW60C9T8crTo1/isjS0FbRfEdiSiQm8+Bn3NrDMUKJq12V588aLq
	 TYyd+HQebG2X0YMvwjCouDRnkH74QCz4zSmAxk3PWwJ6XTH45hNeL+SwMfyki5EDpWhUc
	 5OSpIi8bfxLolbRkgS6zSeJSeI7UCsU0ouHhisaiPjq2ombpvh/0rgG4/zuwcKgngHPhm
	 DoIWJSjtL77LkLLNCaqyrk7zwB8uEmSQuxRQ0I4GzinI7hL+tUSQSKJzOwyVGwzgmCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
	b=B6dOsRHIm3L96X0uE4AT9TSBbw8MR4gaYYcWzObVAN+dZq3FKE+Vu38WPXS+ay5D3D7w
	 JUrP2HOIprWHKLEWvnmEtYS0Yc1Zx+e7pXhSg0dvxUdmPhIVOkKzRcj69PoPTaf8k8LkY
	 h0QhUwP0wuvDaSny67ved2U+iCme3qtABAEEOsOqdyKF8lf4uYqkKDpp/00qDM0Apyp97
	 1jBKdX/lx4IoKGdaU8q7nBJ/c7BFBGa5pFYp33PZ40DUcPrVyhkWjB1rmIhF2U2+bZkte
	 I5iLMix+ovxTpkqFZDA5K53W2zvwoPNDcU7ZxVtpDiOE5kNy90Uviq3Ij6gKpvywizA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0A5606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O2V9qkeD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so4772195e9.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797342650; x=1797947450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=O2V9qkeDyJEuOHi0bL1W8EwaFesn0TjXcE3FFkY2TuiHT+wTlYGIGfVErX8G81TSPa
         sFtcCRg2LSJ9WIyG+bAWGNGMfDOy2Hs5jg4CcoOmKWhxTLh2WLhnrir2LpZ3V0wVgm6W
         Oif4DRkj2cJTb05ST9FGj7949Hgi/ExeAeknxbwJV7Igb9xjuihi/EN5PwtnJTYKkUIp
         9RtPhObZtYqsIquxUpoOgruQAUsM2kHbAAjyJUNhifFt4f854RlhA9NEGX4P6lF4kR6n
         tz3VfSh8nJ0rKKzBvilUvIDEG06DTpe96DYof0CWGiCCgbNW0b6kG9oeJKKq4duqK0rm
         HlLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342650; x=1797947450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqTSEgYrCAfRzarCneHfD6WlDbjEMMY03jr+4UpAGT4=;
        b=sCskvLUQUHjsxxIMUfWBv96qsWtATEvmmaBTh31QnpVe7jTKw86bn1MyWoiBinA5lT
         zYClHX7yaaqW4EgIvPJh0kE5QFBp+2+tzT9LhI3NPKhbbjccVzoiQeVhKVY7zxIEclQ2
         e/5B+D4M7d78eFEGv8kX8Ps8Zs6Z+FGI8MNq/5qIDWygts0S1Eu0Dknocl6FS69q88An
         ig2bOP7JOo6BP4x/KvBFcbo38l5KL1sQTynQmkiVV7lGUts1rhzaJVjGMsWud/g7lv60
         f3g0XvXmEu00jEAbqJ39kJtT3hJXIuQPaI12qG71sHz1uw0zrQ2r2o8c7F949onAu3dJ
         khng==
X-Forwarded-Encrypted: i=1; AL+hErE1k50TfRTnPzYCuJZpj3GqzuQtG+FkqnLlldSl0MtgKnBm2KPgQ1SrhaGLgeOjJN5YPtOjjs+0C9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtlq1GScqEAywO6L3TQTgUL1yfOxGYzgeyG4KIApJnq/i0V99T
	lQ8r1AC7NfMX3FfCbOF1WMuZzVOqHHP7kzHd+O4M/uVIfCsCLSL7NJQkxy5R4h7U+mM=
X-Gm-Gg: AZFdTZfKA1qm5U5L1FxX4rps9IhjywIgd7xVxGf/IM0zTy9aM4T1koS3tzA7kLS1M/J
	yJLGqSwaxrUFe6oKNXLNNyCoXlzU8vvKluQppt+X5vwqP/kjYDGCgLrLfUHyOUoxBW3Z8Uy2/n7
	FtRmONQ8NJYVCID3U3JMZBbEX613467AHv7bTPSlXdc0w2Pezqk0Paodjn8BZHfziUDSSEjpS8g
	pRGWmzOYyjeVtYE3WzCeTSkO1Vmcug4tJSJmfyexqoots8v9KEQUs1esJeHiMkJhiu5ejJHoFXp
	/EqJDQX6FS11a8ikWrietW8c3skP4lApHEvfSkid9MeA4CPyqHxF/izzcA58Wqhi9Nwszo0HI3G
	MXmZbbVj7r/Jh/1jRrle9QURMUqBCdN6fekSvlqzQBj8aHjBWkD+ly8LS8SEptMoo0VH3cyqD2n
	mNOK4eXTFaw3mLwGloS/8+uY5xuT2II2WslyM77xNtlomy5I3a66+YiHaHceCuuVO3wWOIyBjti
	TAHhij5imfNlmpDGQZe8iYz+7Q2wEgT0XOr6EkDpgMY49hSKjwPT96KnQ0RCAi/sfWpj0YXtdJu
	/cf4gVXsP41C0PlRE47RlWzvzDJornkjhwmUkWPXkcGffvb/rGAdb8owts65gpdVKWFXzQ==
X-Received: by 2002:a05:600d:8:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd8c196d1emr31791925e9.9.1797342649782;
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Received: from ?IPV6:2001:a61:13e1:c401:a828:8c66:1cc:dd18? ([2001:a61:13e1:c401:a828:8c66:1cc:dd18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm65590575e9.5.2026.12.15.05.50.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:50:49 -0800 (PST)
Message-ID: <3b0b3796-5c35-4d26-b853-52eecdaf2574@suse.com>
Date: Tue, 15 Dec 2026 14:50:49 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
To: Chinmay Singhania <chinmay.singhania@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210164524.16269-1-chinmay.singhania@gmail.com>
 <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
 <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261211160432.89872-1-chinmay.singhania@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11.12.26 17:04, Chinmay Singhania wrote:
> 2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
>     mirrors acm->transmitting for the window between autosuspend_check()
>     and acm_suspend().  Because RPM_REQ_RESUME is already queued on
>     acm->control in that race, removing that check from acm_suspend() and
>     relying solely on the PM reference works too.
> 
> Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
> acm_suspend(), or keeping v3 as-is?

Hi,

please remove the check. We really must be clear on which races
can happen and which cannot.

	Sorry
		Oliver


