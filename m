Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622452;
	b=nyauDBebHBj7DFMCMgjnyv4xF5L9eICPmbdtrqHGaiJe0qUxMAAy9rqtICc6Q9ozE9Th
	 BsTXmafb9EUu8mLwcy/oFZcDqBuHeeGNtWnOGJtTF9ARAHa4Z9T8vcx8gvNwqwCrcSou7
	 8yTLPi7NuRYyyihjljXRKT9ZpS9Q1/sUscegovQ8kRzDUwXIQKUDpdpP1Qof9cR7ye1at
	 jLIZ7zKoG40H8T0s57XZ2BvStLvr1sscgUYLlGcR9tc0xneWXHldFzuXKHo6s8GM2iZor
	 61G+jqKCCGDTv+ftWZwHUCbHTzB+RJYdIjG25kW3wDi2vyzstRazhzWJKebfa868FSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
	b=SXaKoHSerRAVWKDm3rksdX7KLOEBp9lsVAvpIKpb2iuMpFr0z8HCnujUn822bjQ+Ed2T
	 ZbWp+fLJeongmMJ0TTasSPA0Lp3+bfgjMYweXluBk2Ng2PQMrrHztdIpO/XofV11zAQCq
	 wdUOO7Wj1Eb6GeUN6fktglGv7KWYtlFoewdHrc01JQBTwYh4sfDvVPBcCml3ZXY3m7FpR
	 9i8t6Prd1m2k4AoU/BxgPTdxNUkie/UYgbT/BvlTYDm5LyZ5Dhh9FRYmSFa4eQShFXbCf
	 yf2z+W/8FygOZ773CMmaH9AIBGwIBwvAlTeOjr0s89pExGxkANpbSUh/LIzsPxfvlfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LLuNJm44;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B890D606A685
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B890D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LLuNJm44
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3198227f8f.3
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 01:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798622450; x=1799227250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
        b=LLuNJm44Uka91FQYU3Wb3OIg9hCDzU5K1jU3bz9UhuzI824DLTVLkv11J+twMvnFig
         pRq59Q5o/aprunZSq8LClY/1+KQEZArIPB8pBZhfsNpufwwu4XxKN/CLB9QC1E+4T5gg
         0dmORXDXTw3LJU+QCZfykyYeP0DtD8fPe8gz6F7rYuU0KXwFfY+QQ9Xehyaz+fRIzOHz
         CZoUNf3ZsP0YaYJVUFUI0DWTwM8RrguBsMNcA8hTOQ8oa9sm4aTowfpeqN2ZVDBvZEgD
         CndJ0epJUYZBdifK065b85n7w0Jh66kVx5+4qcOGrKNqylj0D7PLX3XxxGZfg7gPnlrH
         a4+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622450; x=1799227250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC3YYfZi0+/Oe3tqIoGOYGZVNGd2xgwzPgehqeQKes8=;
        b=Gmec/C8yqk9LFgOtxskZhEsbo7mGgVN6IvMmI4+PppU9BLmNNBSWn1ZSGOVy7vS3An
         fS36tCX+exBrTCISmksR/AVB/Ugvi7cs8klkIESw79xOJd/2/KofBXNbenZW6RGA/S+T
         xjMpw8N0UwadXo3IlbUXcRXTRf0C36rc0z1G+FWqZSf+bqZkaex+wGdhSvhkw38wDrpQ
         FsaPKZr+VwKOhbdjEhr6rC/UrjOb9Ea9lWwzhAAVSvEwihkTW0zfUmXNPjHy+Pp2fSov
         hTCuxfpeSk62R4xndrNzBfofnoexwx+Nt/ABdQXQHWddIVVd1G7NCZgEcg51lYQVZOBd
         uz0A==
X-Gm-Message-State: AB4q+uFRrXLQEl+xk0cgti+bexVf+5yEqjzHWHfuhkcQLwaZgFG0b6M8
	IbPHtLivSeM/2rlIu8rSMmSARYYLUzezwRLYee0aPeD+JkbyvTxsXnVqYYGXibjEyu8=
X-Gm-Gg: AZFdTZeZAqfzh+z1vXdVl/YCXapvBl0lZ3xtvWDPunSqZi90onkKy8m0yeYs2p65IOP
	Nq7F06+q3seQK8Qmo7+izOrQWZK4ZrjONtAW9OW6c5e1e6iycQ7u10pFwGDYumD6I1lw4KFo0SW
	/Ya4t9udgPtTFUMLpVkbUB6FmmxKAgglJ/sc4v8tgF3nOcvdXUDQliZJUBqb1lq0upsM2fcoVZF
	rYN7N00NImZHaDthPC6X/YYcEJy8w8MCkc3y1fuFb+iceDvKiPZKX+3m/ME9KHA5FPtOTyY40Op
	G0EpDntnJ4XCBfniEvBzc3+gI38CJK1+h5Qz0TEAuBcBIVHeMLpJnxlzsoG05lqem/c26hpO1AO
	A9p3V8hZ6qNzj+rQDlXWvrjw71cXdf/9yBsrTDUKCHhyYq3DlKbMLjwTtReqntXD4upp3I9gpDs
	u6gv5TC1/LTvF0hcuMlXGknVLLmMiw8+Unc8IGYbdzmPQiLC8mbZcu8tQz1Q61rlKmYBjVnsazq
	h9Lnal0A0Tav4/8QXrfJRlb/RTevdWDrS+VXCvQn3T7QCdp4dgiJBYZSbktu7rYJIDi17MSwfHh
	GpvK61whFtM6+lM25qt5zJvQrS2M5MpI+zY7Dv2hkvN+IvZOQyfmIAObHpOpteCeGOLZkLn/Nn6
	Wo3GxOyJZNYYbBg0=
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr167899945e9.28.1798622450022;
        Wed, 30 Dec 2026 01:20:50 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm628787795e9.10.2026.12.30.01.20.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:20:49 -0800 (PST)
Message-ID: <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>
Date: Wed, 30 Dec 2026 10:20:48 +0100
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
To: Alan Almeida <alan241093@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229170442.621087-1-alan241093@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261229170442.621087-1-alan241093@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29.12.26 18:04, Alan Almeida wrote:
> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> is a different part with its own firmware. It uses the VID and PID of the
> genuine board (2341:0043).
> 
> Its firmware passes data from the host on only after a short packet or
> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> stuck until a shorter one follows.
> 
> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> genuine firmware.
> 
> This does not help with another bug of the chip: it stops accepting data
> when a single write is longer than 1024 bytes by a full packet or more.
> 
> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> without this change until a shorter write follows.
> 
> Link: https://github.com/iwtga/uno-r3-fake-16u2
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Alan Almeida <alan241093@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
