Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286525;
	b=aQYwawX+oeOD69qVEEBXMUp3XNBb+TIVZOflQSqVK6rOJDnRNc/641J6gIKgVApK0BFg
	 0KFzh63QV28IA5y+rS8eKqDEiU2id58jUf28vGgjLVbq0IhgCgO/Ba19in6RL6QEHpi/T
	 T+vuQUrdVAXL34/Fu0YSV2wuN8IOXEZxfEJtXAHI9Hp1LHCtJrV5udFB6CTSnUf9rAmMc
	 OyEIG9EuJUBFbNGxRk417zG24k2/vAzyX9Ap/ouJV7r97cLBceNe8J2vHUIlKdvj3y1VD
	 JdIX+lG3RBK+xmdQIdbqc0gbNRaeUbvRIBJ+PiJ95CJYWLP1vX4UYWWyvYzhT80QTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
	b=XH8ZJoZ5pULK3foTUvscJNl7q18mB8341QKsfzXEySf4gJg7qrng4p747QE0030AqIJF
	 Ggfbrh1QQcpd6Y0Xs7lrQtYGZiHcCQS+n3zQDzq5ODvwCKHE2IqFxV/UX2car2gj3Rouf
	 FkfJjSO9pBkxYzwkSBbJAoOhVvwtuMwceGVcoYxR5btg9CYE2y9YoSuzjN7Va2un3O5Nv
	 Dfx17zmAVKyknw1HcYcEualgWYpRxsbM9Gx0wpOIKj0h9A06eGsF5S4SbyLZ4kCO12Ruh
	 TO1N3d8UZJkgSvQynPTo/bAeCyL5icQRC/snicef+BZi/WkPZv6Zjh8C0ZEaM9ti5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE5E606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 12:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3LGqMHw
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e785b41fso641139866b.2
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 04:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286523; x=1798891323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=f3LGqMHwsQ0syTU6XdY0MH4bzWnu7ChkzKOW0s7X14SJxX9+43OjA02XZPSxQ65Rbx
         3jdaqWNHkl31IlNFIvb1B1FP5jX8sVIKf1zM+xmC1h+WX1WVLelyVd9qPJ+vt67MzVoE
         NKvPzQgLELl883MUQ58SwJk8VFyzXgtxDiRmY/tnXSv2AQN3dNnw721/fFmlstDMr25i
         pkDf8/+M4pcm8xz9NIZk/myaxrkfVoa6pXg16LA5ROt6zRehi5zT9jZym8Bz9fB9lQii
         TdrfX0ULgRO6V1qdeXlRZv8xedSptoYhLfb38JCT2M/KSTikRr9/uyakLgIoqUS8a+/k
         qB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286523; x=1798891323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIa0+hfXVjZYABQ5JYTRRQiGZ1Km9pIIfikUC30tDZ8=;
        b=Lxt2IkPdpZcJ79/EKdj700zIyGKhf454fHJtn4JsD0d7aiBbVzEuQ/dsS3giaAuTqM
         hs9FagK6BWBKvLnP5aa6q0Vd4BvbUT0l165fB+bmDVKG/NgOa9jrSXIVM+uJk6BA+hLm
         1WrCZe3IWVsOD1z0N4/MR7LMGQHyWS/xqlROHXVLhfMzN9S+kGGRufwtMz6pdxIR6yhb
         NPz19140k2HqHGmf5W0F8LF9AyMcPubquRkd+ookzZrBdVzo8ETFkVMuplcuKe1ew0IT
         mqZzDn1S5C4p2padExAShef9bTaoPBvpXqoqSOS5Z1gdvc3OdxItjEtBuWofTtsRbR88
         Elpw==
X-Forwarded-Encrypted: i=1; AL+hErF4iz3iBifMrlF5LpaodmGOnwuyD8nMsoFuoUpUMijfZBwuSiJ7pxt8DsjyxW6FUkFzH2eXJe/bPyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZpG4d0pPb2+Bs9fcfZQatm9ghPNQp3AzvOyMdUQn/CynrN/BO
	JVHgeXsOx5RowY6R09duK64UBjSvtSM7vhIDQLnRxJMkSRQEUnY2bXdF
X-Gm-Gg: AZFdTZfNuwS7IUoPQRbCLek3AGWqvf+TYRJe9rWHI/qbfvID04XlJi2MRxaE4JPP7LX
	EM7S+g6tJZoAtncuxfRfRNg2zx0MrmjLasq8fqb6tMCCqbph2C6kwpEzkBsUziDV8d7uZwHFC38
	gGOgscc0I0ijW5QjmhCn4AKuFrWwumXqKyddjHMQDaLLAOzLdh0e3s7bY2fvzf/NcwdemZVK4Eq
	oYKKhBzTeRFS0XnZg8tCU/jZOC6ixEErOQUPMWZ/dmnCM8rH0LsTQ624OOv98bFHX8X0OtUW2vb
	yxRUusJEEnv8mObU+kWtu8tAUbAtx13y1y0bK+7EgUyF2FtXq2JjSFMDAZT3DmCbFz4GVBcupk+
	EzMYWzZhAXPIVIuB0AIu6NG0uSktZzRWp7nhfZmKmvULmLb4GIEVNeijq7JDpwVqHGy/f9jgiCj
	3//I1SeqaziuN022awUHoEt5lNRUpS9h3lrMnwPn2w/mZxPlGMAy229PvH405zRplIS0Njfkxi4
	iMs3wjnSDcP0J4fDHVvq0inn4HOu6YQSEeNelBrm//g3cNV3xqyBqMfXmgSU8W4L28/m0MJdnf/
	4G49WBaH5iFQugRRzszgKw6LxSNWD3HWOC7p4ZGXnT1eQEYJDqkPFcJfGewnyjs=
X-Received: by 2002:a17:907:d1b:b0:c56:81ef:ac40 with SMTP id a640c23a62f3a-c59ea7f881fmr788507566b.26.1798286522730;
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
Received: from aragorn.endor ([195.136.82.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm595902866b.54.2026.12.26.04.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:02:02 -0800 (PST)
From: =?UTF-8?q?Krzysztof=20Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	hayeswang@realtek.com,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed
Date: Sat, 26 Dec 2026 13:01:39 +0100
Message-ID: <20261226120158.260870-1-krzysiek.sokolowski@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <179808678947.179043.17110703851828288771@kernel.org>
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com> <179808678947.179043.17110703851828288771@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the RTL_VER_17 (RTL8159) case in rtl_ops_init() get the same
> treatment? It still sets 48 KiB at every USB speed:

I left it out on purpose. The allocation is the same, but I do not have
an RTL8159 and could not test a smaller buffer on it. Support for it was
also added much later, in commit ad2a55b63b41 ("r8152: Add support for
the RTL8159 chip"), so a change there needs its own Fixes: tag.

From reading the code, 32 KiB should work there too: RTL_VER_16 already
uses that size, with the same descriptors and the same maximum MTU. I
would keep it as a separate patch, tested on that chip.

If you prefer the reason in the commit message, I can send a v2.

Krzysztof
