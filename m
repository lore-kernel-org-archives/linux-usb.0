Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765270;
	b=DhMneFj4FnqAdt4E1sWsOEwTwo3mjS96OXF4BqymyvJDYXHACeQW66j7CuQh7Hkp8/pF
	 CbFVQVcSdIus1nedCeFjxa8mb5SU2N/XanzR6UDsi9UZwHj1FnTFj2AuDk71KCvQqFjAI
	 gXjsat3Uu8E7X0OpGAnsvW6MQE38tCULPIcaJdwS3IvVrc8ondJOAqkAf3vBGg+12HN4b
	 Lp2guLlZQILuR4mm9A4+0gtzwHs0fWsrC2YHe097rcz+ls2lgcYLn7Q1BJ0XpDUnwqF0r
	 RYHf4vFIvkxafGFilgfSmoOMsLkLPgmEyCYmTy3h2UjAV0rS2WoLwD1AMHbCjRR5vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q8q/QXC50SMKKYUer0xfTn1IAPhTMoka3T4EY7pim3M=;
	b=3nEL/vJkKwpv0UQtc0vHVvVFAfC5DDgSRXb25hx0b1m6v7X6lJDexQdqM3MEzBlCItjs
	 Xx15/N0QI1Iuqyfh6hIc9d5p0k6hGEnalrXEbi+J1NJaNuBTsGYgYSex5RUavS+V/9Tv9
	 MqNcsUj/MNZM6mqtK1Bg0GDE6dI7U6tl2l/AuIf8lao3F8SOisgjtk2vtrBSA1FnQgutl
	 s0mBhs7MsXP4JxNFGHTJ+4z7E/D+Znqw2StzeDBDc5xyexmjrqFbzG1eP4V/P9obrHsOv
	 JkxQ+2qYg3dPgAMD7qwh++G16c2GWaCbaSszPxQhy96FMdDfk69TbHXAguDhMb6LXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0kup0+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E55F606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 01:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0kup0+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088051F000C4;
	Fri,  1 Jan 2027 01:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798765270;
	bh=Q8q/QXC50SMKKYUer0xfTn1IAPhTMoka3T4EY7pim3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D0kup0+mXXUozN0Ev25c7rr02ybmpC3luG6BzXTdv9NghVsrSP6baG+R3CowdRY45
	 fUBsZZJjlORVI0h/G5shCGoOtYTYl+idtvh25fDPYP/0L0o4vMI/CMEwz/UF6TzWZw
	 Da4ipQ+6sCCMhp+w6coJQh8T9AifsVHeoIqR1BTvkwQ175EfOADEXi64DQ/7xnQ4SU
	 XuK+HZ0bnQdOsWAURnfmyYKf3cOzTlsqNSnFt88oxcv4YU5O+hy9+ZZD6tX6bzcFvQ
	 b6mWP8MdhSR/Rs2/rky5W74Y1v5tRHFL/kAxY3LAZydFah23gM4x6V7NCcYBgaF+Dw
	 gYAdJuptOhsxA==
Message-ID: <sashiko-outbox-294407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: chipidea: udc: check the endpoint number of
 ENDPOINT_HALT requests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101-chipidea-windex-ep-v1-1-a5f7c1229bcd@gmail.com>
References: <20270101-chipidea-windex-ep-v1-1-a5f7c1229bcd@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 01:01:09 +0000

> The SET_FEATURE and CLEAR_FEATURE(ENDPOINT_HALT) handlers in
> isr_setup_packet_handler() take the endpoint number from wIndex and,
> for IN endpoints, add hw_ep_max / 2 to index ci_hw_ep[]. Only the first
> hw_ep_max entries are set up by init_eps(); the rest of the ENDPT_MAX
> array stays zeroed. On a controller with fewer than 16 endpoints per
> direction, a CLEAR_FEATURE for an IN endpoint number of hw_ep_max / 2 or
> above makes usb_ep_clear_halt() dereference a NULL ep->ops, so a USB
> host can crash the gadget with a single control request. An OUT
> endpoint number in that range selects an IN endpoint instead.
>=20
> Ignore requests for endpoint numbers the controller does not have, so
> that they are stalled like other invalid requests.
>=20
> Fixes: 4c5212b76889 ("USB: gadget: Fix bug in endpoint feature request pr=
ocessing in ci13xxx_udc")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-chipidea-w=
index-ep-v1-1-a5f7c1229bcd@gmail.com?part=3D1
