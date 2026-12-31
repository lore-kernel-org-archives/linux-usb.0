Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697096;
	b=Om0Ty8oEQJc/OeBw/PqI8gQ3tVjCd9AubFxouVT7tNV76L/y+3gSnuITwuD40YhZoP07
	 lG6mGV3dSp15Av2yiwEJ6vmcSeXTszbIkuAj1QKkT1A18l2+/fZzCqPMXmYnm7Aov1oiW
	 rGubjhsl1U4Hm2AYmbY9iADef4lk4pjyRJ+t9kf7eXtAw9U1JPTg7FMo6nSb905d7zE9D
	 Alx/EvC+xuzZzu/nV33hLVjdJ8JBeEdNrdVhy34KmnOM/4Lp5EavvJJWgYhNI7qUU8T6G
	 bBcRVodf65Sax3uFJ8ShyCpMT/85ZzuEGhaGbC6X6eSd1lGSiQnQ3me8xC110sGxzrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WMMPZ+kQL7nA8TtwtfxtzhKp+Entgelmi7bQW7wHdXo=;
	b=Go53ElvPq5n/ZsBhjzhvhRfZkFKcXph13/CCeaZ15U3VHGfy/3Qcb7NV1+oXxq0tudvk
	 EChyze5nETI1x6zt5BGxC6Ke64wOV24XwXPVFy0hId8YRNCNuNpJQP6UKisyosKooZWmi
	 5dZvzNg8BZ3l0u2kC/VNUpfJ915GfheU4y7l7SuFEJXLz+r0ftRWENCPD8DO9zZTK0cge
	 z1zKtA37lGBUL8Ws77DUkhvPfr8at5bhMatdmm18peuHlixKYRVhf34ck9QetwKtlJIx+
	 Hx3L6oI0ddCRfM5uHi1nqYL+p2dBAxGPwNzryUtGF6JCW6+6mV7LJbEn693VAkJgGYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=on7lsMb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7503D606A684
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=on7lsMb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1F51F000DA;
	Thu, 31 Dec 2026 06:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798697096;
	bh=WMMPZ+kQL7nA8TtwtfxtzhKp+Entgelmi7bQW7wHdXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=on7lsMb5iddGZbVJnAQHEJxcDbOHYouw1O/rmRf9dm600+dJECFrlDt79Jm/qZeXL
	 xCoK9/Zj87v1iIZfUfHr/qkKTI68EFct/0532V3nyfnvqtHt2kWZOt43BbzF+LPn5e
	 oudSSvsgaba7jITRg9UL1J78JcH1SYDsVkoYynvvMWqaP8E6Vi8dubmLOeikT6yCRo
	 wq5Yj83HeX1M9dnRrPA+8lhoH5s1P8aloQztZ+nbFFbZ+sxYDbJAwr06dif5tlJaZK
	 D054HyLtmcjAWDK9IUytZ9oM9oaufCYC6C2x6fc5ONUiGf8ubV32KR9sdMuDdEz95I
	 HEoRDps+5HhSw==
Message-ID: <sashiko-outbox-293620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: aspeed-vhub: free IRQ and disable clock
 outside spinlock on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231055330.2177840-1-0xbeac@gmail.com>
References: <20261231055330.2177840-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 06:04:55 +0000

> ast_vhub_remove() calls clk_disable_unprepare() and
> reset_control_assert() while holding spin_lock_irqsave(&vhub->lock,
> flags). Because clk_unprepare() acquires prepare_lock and may sleep,
> this triggers a sleeping-in-atomic-context bug on unbind or probe error
> rollback.
>=20
> ast_vhub_remove() also removes port devices (freeing d->epns), disables
> the clock, asserts reset, and frees vhub->ep0_bufs without freeing or
> synchronizing the devm-managed ast_vhub_irq() handler. ast_vhub_irq()
> checks vhub->ep0_bufs outside vhub->lock and vhub->ep0_bufs is cleared
> only after dma_free_coherent(), so an in-flight interrupt can run on
> clock-gated or reset hardware and race with buffer teardown.
>=20
> In addition, ast_vhub_probe() jumps to ast_vhub_remove() when
> devm_clk_get(), clk_prepare_enable(),
> [ ... ]
> developing and confirmed by manual code review.
>=20
> Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231055330.2177=
840-1-0xbeac@gmail.com?part=3D1
