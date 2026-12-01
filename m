Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120526;
	b=woTCwCyEPj5PUkKVmo4BLGE7MESd63M83MQYnYGJ67lY+wVOwA6a5l6gZNsyuboXvgvF
	 TcJbWQYswtZsLDkBD+sI397ot11dv/XqdRI06jaxDQF3EUPAVabG1cnYv7FqQQcTJVSLu
	 IC5wCMZquETy89ZKD1uxUfOU5Ka58er+7ubtPSxZh8CeStlhdQocRb8Jg7J2bHH7vqJ2B
	 7PBuyXgFsN2ZrOJ/ERm7yfDRkZWtGsdwyWH62eIErVNqejKaNCpxmQo/mNGidT7znnUww
	 sLnA2OApt3mAJKOAxbr+ieLnr+tGcsktzXHRdFme62639mf1Nu5/swUxAIhst/xD1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
	b=IbYUrqfZr49n7nJ8IJaXbhCg7/Tb1MCwRtUF3XsLRrTFAGlN9eJeqIeK4alWrjz5PeyX
	 h2mX+ydkt9k9b19Fh62VgqFYXBfBp+/YvcLWdt0x5sT+Vbo4m5ra72jby8mNPQM3mAulI
	 GebP9VoYiwlDu6rYhlSLgonItnY+7UCSArRASIGPFEVoxA5kAJPEFIT4U+V9IfssNFc8r
	 B+bsEzpnLtz3hUdsL0Y0005N7y0l5izkElZmxOb59a0nJg6OcZ1CnduFpor0lt7mR+cvQ
	 /ynuwUjRJbew96mIXQSbG4Dq2kVnLDm+sW0UvsxYjciNI14uGgFfQZ0AjkqUT0lIjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1278606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 10:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1278606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso61212715e9.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 02:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796120524; x=1796725324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=bwNyPgHGJRFh3Feerxny9GaJjSfPCh7wBZZuE4uq5AX1rI1RG6sk36yOQ3JmpQOgl1
         N5o2cH+CYIes3PXzRezouIXMa6L5f5DSECp3/XdvUaE28bHjvtsTlQOJo933BBQlxor1
         2BLCvJSGMOZh+pdwsgIRUzadzgZAyo53tV6lfexOstILSwl1k+AfWnoF+7WYlbQahhMe
         1bAakA/HTg9wXQLZK2+EklQpUAfo5omFMaCrF8jOp9yrYHWWEiycLEnbo2f4Jgso1nSY
         U7Ykoz7wUbB9fcIxWeSeM1H7vs8ahpJcjoNhtvCtJknhNcYq6vQC0IF4J1qWnjQXyizt
         scew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120524; x=1796725324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=w7I0mNJnqyqKsh8/qBJWUpI/rmfd6Pa/TSepUm9u7kkswG3ysMsVS/lT6zH5QXGwS1
         jDoTdaqRqGIjS9HonfQGE4KzUfMYliUlODYhJREMJwdJxE0QMbCyd3fwa+K2B2r7Ncu+
         h3K9hlXQfTtMF7YJjHcAj1rb+r7jFtO2PlfX75IlA4KhdBcY/sDx/+JsWQzf8XQdkQUu
         jo/36NdYWGvL6pAR3HUZ7XxJuJR+SIoHXwqEFwLmX/kYTbwbAO9LERfrusrjITRsDUxF
         nCwbWz8t1baBHVpu2BEdk09/Gr6xty+L3me+J3Hu+k82a44BZJx4LpXN9UCBLmZXou0d
         tuUw==
X-Gm-Message-State: APuU4Z9Cenmm7Y+F1uNn1fI+t6sk5XXf/63XKGDeE0a1/HB9JDA0lsrP
	o0Gs8NHH3po5a13HWTZuii8fTLEYKR4wvjarABewCk6RTzoRh9wzNjSjw+AZvLjpRIk=
X-Gm-Gg: AZFdTZeP6TRJXIhCUf9TFZ61Xfb3bZC2ewrOjxd4YyQdz/fNEzLsJRhbO1JTMV6bOGR
	BrHVvuUvAuqy6SFYEFRGso+aG7mSBw8Ze8ZcoieDsNTiXfMYyCAzLM9nTKap1RB1ZjTckUdy9y5
	3xx1pd59m9nj8HeeJqecRbfeH00/F2vb3TkpDt/lRccblrCzUPknXY6MbUDGqEKpxFsbdy7gv7W
	pOF0s/6rUkX/cN/ydOTYr7QrpXcJBuxFsSpQe6Fj2rEabjjh2U4XFeGHAMG/PbPIYyerYxI50d+
	3fF1jolevGOfqnDeVGQ1rPQpRN9yee1aFtJijjxO7bmzIkscYV1GK6xxprDaPJYQuae8nDQbb3Q
	9DW5TI+PypFLOd+6X5gytfgubxMA0w+ihEb0XSAicKYEQi1b0MUM5Uw5N1whFgLMv2CFXJxRjpb
	qD9muetFBE7i4TdTQlQP4yWp4xoefNWpqKu9BupAFLLibLru1ZjPiUUpSvOa5tebUneNC4RhfGe
	gH4cyen6HssopgV2NzCKJK40HYgCohX5tS6mc8A5thgHEyMjXTdUU9iBqTGg7ZJYKrM6WIkMyU+
	YdQIhaONEKE403SuPAnm+w2L4jeq4DCXewTNGrHAuzhJnMabGC7A6YfrPeEObjFhj6w/JXE=
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr756804635e9.15.1796120524200;
        Tue, 01 Dec 2026 02:22:04 -0800 (PST)
Received: from ?IPV6:2a02:3033:283:5140:36b9:1786:9f13:ae3c? ([2a02:3033:283:5140:36b9:1786:9f13:ae3c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm342149335e9.4.2026.12.01.02.22.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:22:03 -0800 (PST)
Message-ID: <167bad89-c402-488b-af2d-24799cab1c2f@suse.com>
Date: Tue, 1 Dec 2026 11:22:02 +0100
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
Subject: Re: [PATCH v2] USB: cdc-acm: restore the line coding after a
 reset-resume
To: Piotr Kubik <piotr@kubik.pl>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Francesco Lavra <francescolavra@interfree.it>, stable@vger.kernel.org
References: <20261120171809.1494779-1-piotr@kubik.pl>
 <51674f53-673c-4115-af66-c0fae252fcd3@suse.com>
 <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 30.11.26 20:34, Piotr Kubik wrote:

> To keep the driver consistent, I can add a macro next to
> acm_set_line(), something like:
> 
> #define __acm_set_line(acm, line) \
>      __acm_ctrl_msg(acm, USB_CDC_REQ_SET_LINE_CODING, 0, line, sizeof *(line))
> 
> and use it in acm_reset_resume(). Is that fine with you?
Hi,

that is an excellent suggestion. Thank you for keeping the driver
consistent. Could you send a patch?

	Regards
		Oliver

