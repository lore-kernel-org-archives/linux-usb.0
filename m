Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860312;
	b=XtwQ3IkQ9Qbq5noJBhy0RPlvC6JwBYBWsmV6ui8uOPajLj6EqBtpid9jd3A6SyVE+y7j
	 UoCzCdXnTRghyR+hpNVpvw+aFC541qj8pdstP7kpBHNAXKDS33zHidiWIAzczd0OrJffn
	 htdL1990bNWVfM2X1NqpLGnGupRO+aO87E42fAMPas+5zxirlaY9THQTpxNL9STUAU9G7
	 fXSqp4wSLEt/29q1sN3GpDNTsplmI4gUB257ov3Q/DAWlECl4ck4QRJ4b/KtTxpfjRojB
	 sA4wRbopLDqD/IuXjFRoKV7dTELBZ3EV5IjgmaloY47qltEKcc74H9dHAf6H9yGvG+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W29yy97/ZXKeUvR7iLTgOYGDbls4GzTyLME+GE1bTTA=;
	b=myhk2hb8GlztkDZYICs16DYNIjoBrPkISr81r/30fD+uEv7Y1exfl94HfLBexgjGbR5X
	 MiJw6oBJOy5D4Tmcsh592aONMBMe2jWJ/i0DKzqHWf9oMqxhypHRKQek/20EuwUaQ4ql7
	 Jw1DR+vfUCluTOHsPNDEjcwcuEeNRCRNJy15CXaOEccc/tcfjR3mVuEjH38Tjkq1cuHZf
	 xI42NK7xp7B5DUP1e+ma/u3yGmYUyJHmvSnJaLyiP99m+1783FELiodY7KKr22TR3lpbl
	 R7xp/O2DCCujEzHzTpGWbytU7BAtweoKJmSIfBc2keqNs/ZZOg79eZvDIEqyvptevnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPdd7HGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0558606A33B
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 13:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPdd7HGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6838D1F000D9;
	Mon, 21 Dec 2026 13:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860311;
	bh=W29yy97/ZXKeUvR7iLTgOYGDbls4GzTyLME+GE1bTTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lPdd7HGz/meef2r7ONmDJ+5TIi7lrUjNPCvQaxdhlOIQvMNOQcEru2KxD+kGQO4WH
	 UT0SFSyFe7Pk7FPysCRFIrndIYVv5BePSQb5bxxJegWharh1uCAkwzJnwNBQTJ/Vk+
	 /p7wz0xGysAr/QnXRH+ffNRpmWCgUT/CTbZw6+jZPGkkx0X2kjbrwjzxe5/qn/ftlR
	 Nw6J9R9ead5rrYfKOFZikoBnd3l0iNtgc8K9snCATGd/3lVO3x9MWR2SpMs7ByPVS8
	 cmBMbUrvSGu8d2GzuPpdPs5Uy542cD0uuiSLH0vfAgU6djTxTSEg3GWM0qZ/ULmWC2
	 7uVjcU+b5LTUw==
Message-ID: <sashiko-outbox-281720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below
 SuperSpeed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3J6eXN6dG9mIFNva2/Fgm93c2tp?= <krzysiek.sokolowski@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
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
Date: Mon, 21 Dec 2026 13:38:31 +0000

> rtl8152_open() allocates RTL8152_MAX_RX receive aggregation buffers of
> rx_buf_sz each. For the RTL8156 and RTL8156B that is 48 KiB, an order-4
> allocation, above PAGE_ALLOC_COSTLY_ORDER. On a small system with
> fragmented memory it fails quickly, open returns -ENOMEM and the link
> never comes up.
>=20
> Behind a USB 2.0 host the larger aggregation buffer brings nothing, and
> commit f91a50d8b51b ("r8152: limit the RX buffer size of RTL8153A for
> USB 2.0") already uses a smaller buffer there for the RTL8153A. Use
> 32 KiB for the RTL8156 family below SuperSpeed. That is order 3, which
> the page allocator does not treat as costly, and it still holds a
> full-size jumbo frame (the RTL8156B accepts an MTU of up to 16362).
>=20
> Found on a Powkiddy A12 (RK3128, 256 MiB, EHCI only) with an RTL8156B
> on 7.1: after a system update NetworkManager failed to bring eth0 up
> with "Cannot allocate memory", and the link stayed down until the
> adapter was replugged. Fragmenting memory from userspace triggered the
> same failure there. On 7.3 I could not trigger it that way, so the
> 32 KiB size was tested for normal operation only: link up, repeated
> down/up with memory fragmented, and traffic at MTU 16362.
>=20
> Fixes: 195aae321c82 ("r8152: support new chips")
> Signed-off-by: Krzysztof Soko=C5=82owski <krzysiek.sokolowski@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-main-v1-1-=
bf62a9f34be7@gmail.com?part=3D1
