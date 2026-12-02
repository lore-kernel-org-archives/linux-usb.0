Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204738;
	b=pe7lausANOnTZsEGXcZPQk4WuPs1ESYfw+T93/MLSIec7o8lyUXg3+ii7GIkeAFXZZt/
	 szLTPfFwVIuYtShzJTxn8Z99GKlp/kDEeopLcyKjvP3IHSxFlYHYqfl4RNAjEulz2jlUd
	 9SjyfqveU89WR3qkBY81oTun/sFkW3FneMAOm5NPHeIiIVEAdgVoqcAqNd/t2AI1e38gk
	 a53NVZ3bWyzu7235vfKKi702Tg1t/dlrIEBZCKkRxJujFqMYd+UZvmEopypk0B5tMnQT4
	 It47VNRfQkbQzjGJqAjPqqPjTvBrUtLs0rNdop12/qegxnhz+C/dqG8Fm7kdE5WhsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QCGaPL7NRnxAjZBiVtp5rbpYcAcm2HAxrmeg7yoMk7o=;
	b=DAncsCi/+C4uWwmqknUp1qLsP0hWnZrzFadFzVP6KX12rOnZ9tghbME7U0Vm1221DoCD
	 O7loQ29Z2/dWVUjqLjQdw2MpHeDBgTeJzwLlxZVYPH5zrx0YujNxSbEmAdwnmhFEiiDoP
	 5++XPYP+N1yAeXtoNdwzR1C80R+9HIawI+McZ3iT9F2VY6fFjZhaVh8DX1sIVe5/wluwU
	 S4txTqnZr718qUgm/HCvRzCX7CuMqcTaw6wuR+46i71+RBwEDGQkvpvO6bp6iflKr+Pab
	 IvvuD3XRFuPuGvT+zSxwm7VRphr7ogc2KoJwB0HJyKPbsYMzKJ1D119MzKhiOxeJhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GlmYAcYP;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02F0606A322
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 09:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02F0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GlmYAcYP
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so132365965e9.2
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 01:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796204736; x=1796809536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCGaPL7NRnxAjZBiVtp5rbpYcAcm2HAxrmeg7yoMk7o=;
        b=GlmYAcYPXkB/D+iPsPl2TNddxYuGqAXqYNuAogBfoAvdlsZceQO6JrlFX09kinLccg
         uuTL3i1K5Ny6FwJ8WYf0gg5o0uXQTiL9KxQt2ztZeoJPPkJD/EktFugqFP2KEpuAku8H
         8R4Z+xfxl9nJcQPq/CHOOqpuTU8ZcTbLsa+bKCwilBFmK1keATYR+RJ76AeCCe+vMIeq
         K5QVT41yQVSEknb3vZgigFO06V7NUWpGrWYZJ8y6JJlri6p9aJsSocON5DPLl8uERF0O
         ihJ8WOmZLsEpE7WnRPuOrgLTh2FRRJRHND80eUudecRXwVbDKazQ3ck+kBIuy1XhSTPY
         OP+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204736; x=1796809536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCGaPL7NRnxAjZBiVtp5rbpYcAcm2HAxrmeg7yoMk7o=;
        b=wopaSBQO3iJE6/LkidmKPnlgMmZdET5rH2pSXMAAT6MarU/Bt1aV8/ExS+q5Ux/hPY
         epur4zi2Ii2PsAWfGpHhztg6fJz1aJjNvYSBVlsuZc+frPenpV9HZaMFw+WmWz0kpZ8F
         pELQBumLK5U5rQwPBvJqcuMNAB1a0JEhA1gIdI9wDQlZwcdHtCSVx5tMvzMzP0oKycfA
         vGIF3BCulIgEinsFDh69F9EhqLbYEdHciPFQA7pg3+8FBFBa13WsdJ0JGEaWMO/+hiBN
         EG6vAj7K3yAqM8n79fj2Ml35aYLJGbxaUmn7P2GY+bFC2D9A4PSJ4EJFloEQPa5vbRAD
         IknA==
X-Gm-Message-State: APuU4Z+SA8vhbHxKDguID2qPrwT/dY3DiejFaD1pTHTxyufRy73a18wQ
	Vnp8NFrmCZRqwUnngiYzGG51Z1IKY8qNuWk4t/F5NhVWABo5d9ylpqOUhdAzce73u4Hy9jgXoCu
	NsCOS
X-Gm-Gg: AZFdTZcLlac00mQW3W+TqAS/wQAc8/IeFl9A/kAP52e5BKNqRGjVxj2K8ZD9R4H8pEo
	dSRE9RCiF4PVoeSH7wUzKBLOxZzwiGlvR5JJUAn1o2bHvXgWM1iEp35cWfrDBGJivtHDnNpqoEO
	ZuUOHBM8btMjeQW3Ko+iVmUbCpmcnu6SZ/TxMuEPX+RyifTD0gOsMsHgsLNGn5S8/KZYFyNLwm7
	zAF8zkZ7YYJCQvbMFRrUOubqEdyk/q6qiEnBl9AsM92PxNFmO+mj74TwMdrMOLbzNBIkIdywoPT
	yJRdDKLM+zjtfvlDtqYDCjB5E/x2xK0mqTDvrIM0KBxYznJx5xS1f07LMK3BG3Lzim1JGgssLLq
	WQ7pJLMcz3Idv6szS8jG+nUAH5yVedCd3ojqMd9GF+7+3ZKef+88cn0xCQfurUoqjSkO8InkgSV
	GJF2sTedHmpQSoFW0jpckR39SiqcZWY4J9CV/ORe+6A6/lqZfORkHm3axk973sbw9P+aMEEFUUF
	+97F981t/AvYjP5qjhHJvfSkgyPeflyhhJflhGBRhnSsAnhHM14J5EACTNiRXhGw7e82Rfs9vTk
	dIp8PsT33mbpiz5/yBwP50KOKQUQbhyzl38k3r+lNiOp5vzr1GmofA0LIpJ613wgBjZ2ba8=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr898287945e9.8.1796204736105;
        Wed, 02 Dec 2026 01:45:36 -0800 (PST)
Received: from ?IPV6:2a02:3033:27e:6449:f0e2:6233:74e1:8263? ([2a02:3033:27e:6449:f0e2:6233:74e1:8263])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1144528325e9.2.2026.12.02.01.45.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:45:35 -0800 (PST)
Message-ID: <8a699e57-f1ce-4de3-9813-66f4848231f3@suse.com>
Date: Wed, 2 Dec 2026 10:45:33 +0100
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
Subject: Re: [PATCH 0/7] usb: xhci: command queueing cleanups
To: Niklas Neronin <niklas.neronin@linux.intel.com>,
 mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01.12.26 20:41, Niklas Neronin wrote:
> This series cleans up xHCI command construction and queueing, removes
> some command-specific special cases, and simplifies the Configure
> Endpoint / Evaluate Context paths.
> 
> The final patch removes the command ring reservation for so-called
> "must succeed" commands. There does not appear to be a documented
> requirement for reserving command ring space for these commands, and a
> full command ring already prevents further command progress. Removing
> the reservation also eliminates the stream allocation limit that
> depended on it.
UAS uses this in the block error handling path. What happens if
we reset a device with streams still active?

	Regards
		Oliver

