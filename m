Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181507;
	b=PLGDx2qjQ3jXcYmvi3XX6GWa4LZ09vRLNxVa8pGv9OmeU+f4slZUGzhJNbsYilm8GDcZ
	 LTp4YPL9UZDkbVgnK1s9lv5mxyUBM8vCbs4BKB0JI/2FclmPV/FeBK/82oUae7RC2XsSU
	 qGcU9ay1UaUAH2/U5VUL2y+aUeIkYMOy7QceXA5lxFM7i1ux52ghRjRyLbi+wXm0t9pb5
	 cbDdp2sp8Ixx3k28M7a5D4n8vVeyMCPKAdK6vshY+1a+S/Ng6oeuFGce1UJpabnq4lY8e
	 KSAIYq2WbWFt7LvxTxlUp7jrId+JCmWR6DxFR0r42QqxBVWkRKR12WlIjkX6ERfukYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/SFDwgpS2MkEnzw4SXmTdBMNggIBIaXOBns/a2r63I8=;
	b=F+1kh6rE1Eh4xkcl273t1nW/iUciSKbTUPmBueCj9yJBuTXg+wiEfC8N0BTLdxAnC3Dx
	 v2zRjjThAy/55L//UJl55bmq9C7Xw/aeuKZ1Igz/Fd70lV8AqV8zJXJMbaFEzBfVSV/Ur
	 k7MrMqdL8JSzp8FDhH6IDCnmFW+N90qG0+49wSfA6EAyycMIrtIth0w7r2btFkWOtdMoS
	 9pVsnJTyPYsgd/9MUgcZ65T+i04fpYp4SYomLVcGazM0rny0DYxXCMnvX3JlkeV8bMSAB
	 z74QRPecbw8Ay3cOx2DyxF3X6RbInkaEi5kaKgzMI2jAGtmls2nPQLs6apgkJ8IE4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1B3Twbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC08606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 06:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1B3Twbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02F21F000DA;
	Fri, 25 Dec 2026 06:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798181506;
	bh=/SFDwgpS2MkEnzw4SXmTdBMNggIBIaXOBns/a2r63I8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y1B3Twbok9zIDSgc85L7NRg3EUnqHOxqA2YVfwJZChzqQ8xd74c2LYAUXcn6CA60n
	 fGw0j/i6vZ4hENxhJh/HN80EaAzkTYrtCTtkxgiJBGRPAqJpKkUaqkng0N2rrPeUYw
	 gwbLVscxGnHTcP0eDDyyJLvlNHcuFLKmVug/MWJqIK5H+JzPCYauWksoOibwUZrxeL
	 JP464+kZRbOKItkVMK7rJ2t/B0kdbwxMRSYmPz8h1U5a7PZ7d4ZItZl5g1JPv+rcCl
	 tpB+raXQgmOVqx395hug6XpIXeEV0yGee9Xsc1C0n8IsN3OYDgcbpkE9wDb+opdOrv
	 qQ/ZW4W8W1Y+Q==
Message-ID: <sashiko-outbox-287957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: chipidea: host: Bounce pre-mapped URBs properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-chipidea-premapped-urb-v3-1-3feb5d62db16@gmail.com>
References: <20261225-chipidea-premapped-urb-v3-1-3feb5d62db16@gmail.com>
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
Date: Fri, 25 Dec 2026 06:51:46 +0000

> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>=20
> With URB_NO_TRANSFER_DMA_MAP the controller uses urb->transfer_dma, so
> replacing urb->transfer_buffer with a bounce buffer changes nothing: the
> transfer still goes to the original buffer, and for IN the untouched
> bounce buffer is then copied over the received data.
>=20
> This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
> reports never change.
>=20
> Check the alignment of transfer_dma for these URBs and drop the flag
> while the bounce buffer is in place, so the core maps it. transfer_dma
> and the flag are restored afterwards. Pre-mapped URBs without a CPU
> address or with an sg table are left alone.
>=20
> Fixes: fc53d5279094 ("usb: chipidea: tegra: Support host mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-chipidea-p=
remapped-urb-v3-1-3feb5d62db16@gmail.com?part=3D1
