Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520020;
	b=Lbkzw+YRdYHvMFmmmoP4kxqUfYLwa/bGuLsAXx+totGMKCXV9gdpUB86UrXA5fJ4wh3S
	 YBzc+t6xYy7xYjEBUvLL7vAwlZcC5VAwTK8e3+Ii8/AyNfRprxy5BlxJPvFUM8cje6jP9
	 LWKXqfxAaJQxoRy3SRNQlApoaGTJI6rPthLcKnYHePANJFus5kkI1A4MhCeoOOkb9ZY74
	 sROsoJQtdOAr4DNZQPXy+QV0PyrB6UahAapUu8c2JpTprpAgGDK6NgNZbw2uaUAWTLFou
	 PZs8vUEulrfW9SPhDgIYhmY4H29t2lM7YMCsLGuqv4d2wor7W34fqzgpfamBzSIQpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
	b=aY/iVqrl0WXCY1XgBOnn4SlVLdzLUtJ+ivtHw5bePE8hj9DHdf0RwqpHl/uvIfPmX1fp
	 M4lNcA+b/FC9pDhUNB5/EeDmiO3WGBtenBn4blzmohGS0PKI6MEn+elf2SfWGmDCb30aX
	 uWoDc5uJhL338TE4JBDPbbyJvAwVscb9PW9HaX2yxeLAy0JtPJLrGVGIX+snnv3/1zoTk
	 dwtT0jBsIUUcEt04f2oyIil1qO9QCkoXGsGgeSTNoE8d9chEGKGSYHECnsoJINz5rl4a5
	 CQh2ywCgeax1EluP1W3jOO51dV7w/HK1uocbe6hIuk7ELJB7znHbkcKJNAkT72OQggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfJcZiaO;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCD6606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfJcZiaO
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a86637fso4967195ad.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520019; x=1798124819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
        b=RfJcZiaOjc7l0UIxb3+85H5s5qaQyIbQIm4M0BiZ9rJYi5Y/IyM2WKREzZwT6IVAgS
         CoebFHMFZYR3Yqa5w5M/xkDotLJ8VLBNS0Jrg63O1sc0lV4UhtQ+NfdGLLyTqZYzWuv/
         RLAy25+JQcJj6N/x64MYvh2xNWRSjBtWnOrMwq4kd34HrayHEptTFOzEWNWVMOI4qe1Q
         CmiMaz3tuO52G/f5y6ncFZz7TOgynHin+J9tKxB8uXUj7bMwSjim6h34YE9O8BLZ04B3
         VJSQLyw8i9BfqH0CTqy2bSXePWbpk9p89y+RHJBJWkSnXumQYWPGClE/JPjSwP9/e0QR
         h8/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520019; x=1798124819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjkZUc35gjT2Ul7YoladtVXP2hmip6c3I7zmSJsh+O8=;
        b=xvjrTGBecgv4UF/vOFWOFxbW5/cfDxQ7sw8GBbJYX4tK/MYAzTL6s13rmovSGJPyJH
         eKaMlN1me9N1Bu5RULqBALtUhaDpJ0ZjBKFXJfO/1Sf0DhWrtL6/CKDnzZlKCp6zIWTV
         AKKOh22Qxt8fdKnrUk6RdnMnWRA0IwV1bdFWmqvN1XI/73FWkgwGc4YmCXsHbfd89H6v
         lFtTlvjgnrQxT8IToXGz81fL3yf2u4XxD5q+OJ/8fvp2WKSwDJfV7xEggV3PBagvHDV3
         BfKfaj68QOjasw8J9PwifS3OZHOW0RkK49ZLNhh+vXnqFC884Oa18iIdew4xx2CTR7IE
         KxlA==
X-Gm-Message-State: AB4q+uGA+vW1KpxyA+p7ixPsw+gL2ndXsCO9VWKDRVvYiKmvnrybccpW
	G+6nmCcrhgEJM/d4/Ta5I4MA+dF/mCtYT+2ijY+NhqZaU5KbeV9Rr3z/JcJHTQ==
X-Gm-Gg: AZFdTZeZpwkPq1MGa52VIsi8tw+mRYx/t/tgkoSRV3MIS3Ev1eVR8+NFQ3+8gQJH1Mm
	Wp7WVvlCAwbl/wC8K6aSXwCeKlZbS0whRLi9VjMl/nGTEHhY3BLfRwZzyVanCpeVlzmQOjT87Sm
	OeVkWEYCODjeu5O0J2bJ/UYg/A2lRbZuFTxJTJAvpfpEsxFKpYQBuPHVKyoCZEfsOR0P/JJJRkG
	4tDi/Su/YWMxswqjHqfFhOlVQ5ZDnSo5uDGzSQNzkYymgvcj6D0I124R8zjnnN4maVZO64nQFx2
	mnFQoh+qqr1ndRmqt2J/GvKzSFwK6KsdnDg2TnGCx9bz93pqPNeV/t6WAoxoRGmePXJxvGUkgM/
	Md5wvoMo5v/4vceE/sacbY7RiV9jA2FObq7qkQSCeCU5wa0jNwNeXY8jCsU4aRSspaCyOPVa0Mv
	Lu/37Rwaqjtzw+Hm646MTJ7F9ZfcN5f/qY7BY7xx3+lh/dfnrI5PGD/CgiYkAOxvkZE3gddhfCM
	80h4HALOAhwQ7/uiCgC0xpuTwFVKhxeyPsNbyAAHhdxsMT0pjRShedRpo8l+n2vF4REdcywuq1j
	nYGDeYzsGhNjESAp83fNWEFYLqbKPKhqAXVFPs3tObb9HMlTn5niaSc9Za4cwFAE
X-Received: by 2002:a17:903:2a8e:b0:2d6:f6ba:263d with SMTP id d9443c01a7336-2f548881d13mr18362275ad.7.1797520018761;
        Thu, 17 Dec 2026 07:06:58 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm76601025ad.12.2026.12.17.07.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:06:58 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before using them
Date: Thu, 17 Dec 2026 15:06:27 +0000
Message-ID: <20261217150627.220364-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121711-reseller-clever-ee29@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com> <2026121437-giddy-blinked-79c9@gregkh> <20261217140423.171408-1-vineet789thakran@gmail.com> <2026121711-reseller-clever-ee29@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 03:08:53PM +0100, Greg KH wrote:
> I have no patch context here, sorry :(

Sorry, I trimmed too much. This is the code in question, from
port0_show(). temp, button and port1 do the same:

	buffer = kmalloc(8, GFP_KERNEL);
	if (!buffer)
		return 0;

	retval = vendor_command(cytherm->udev, READ_PORT, 0, 0, buffer, 8);
	if (retval)
		dev_dbg(&cytherm->udev->dev, "retval = %d\n", retval);

	retval = buffer[1];

> If you don't have hardware for this, then why make this patch at all?

I found the bug by reading the code, and it does not depend on what the
real device does: if the transfer fails or is too short, buffer[1] is
printed without ever being written. I could reproduce that in QEMU with
an emulated device.

> Worst case, you read a 0 value, right?

No, the buffer comes from kmalloc(), so unless init_on_alloc is enabled,
it is a byte of old heap memory. With empty replies, port0 read 229 in
one run and 25 in another.

But you are right that I can't test the new error paths on a real
device. How about a much smaller v2 that only changes the four kmalloc()
calls to kzalloc()? The worst case is then really 0, and nothing changes
for a working device. I tried that in QEMU too: empty replies read as 0,
and 2-byte and 8-byte replies still work.

Thanks,
Vineet
