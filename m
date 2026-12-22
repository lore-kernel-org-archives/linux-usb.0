Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929408;
	b=Qy4c5r9maiS0OtWd27dJIZV9FB8/zzusdeI10eKlFXGCYavVeJY7FwAW5GzSFI2LsASQ
	 ik9tkVyjM1omU866Po//lhKg5jDk6ku6mTRDGua4xPjJL+9PNaBq2wZ8gt8Ay5amaAl/Y
	 H+fO4atiBX8VnMzYsRz95QoZu6kNPc6+Sg4eoaM8nFnfV0FB6V4f3VrWWWRhVdreNLyo3
	 6KcmZ3GEQp63wjHfDSp2N3FkO5nkGkctx0/lg5ozNyyi9ah17sqJlawvSqNPi0vkFmKWl
	 46oPfbBG/Lt4+lHrRHu9MNXDYdJo4DojInLdA4tvIusp/Abv2fIy9Wan9c7lHX0o0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J9cRevF86NloZMjBPapIH+FhwsCjgeuNDXMgQr5EGZA=;
	b=Q9V42w9FuTe03tJZ16gslqR0tz6pgkQnq2hxJVQJYbgVB+ldpa/7l/oEZGkIy+FfN0L5
	 QDSkudsMA7aZM1uXhtFq0IiDXEw07BP4PHQ9En2jOQfXIonyRXWASo/aZ2FpXi8oGEE1v
	 sSGOFE22ex+GHshC47i0PonENCF4JUEdspn71GTh3hmLz59VtPS6wVmpUjG36LLgvmnAY
	 umrABASZFA4hzoPH0PvA5sPKEvxp04iIzyxX9T1VN1eJWmUqE0Qf3OcjRYj5RsWEJi9tV
	 jfhdPi05ayAgRM1uTpqbTfMY0szBs4bSgZR6rlivXTW2Z4H2apCU7as4HjFz/3uzRfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0OGWBjX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2339606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0OGWBjX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7164C1F000D9;
	Tue, 22 Dec 2026 08:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929407;
	bh=J9cRevF86NloZMjBPapIH+FhwsCjgeuNDXMgQr5EGZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0OGWBjX1IfQaA9RRTNIn0J6ARylNAIZ3K3jpmYV/QEgsG4AgcHUsq0dQitOAMgcT
	 TxEa2BgJhCij07VYuv7iReFylg8C1kXOuhgXakpeG009kX8hOWr22oJMcZolnEdBJJ
	 cksoMAvWIiJOCblo5Zv6B3KtXl7xjnJD9Fp7NK3iPP8+m4WQ4GKjd4wJcod1392800
	 NkBVfcHi5MPG8QER0LfQpoezjyvopyWCGk2dF2PQBan2rcvvrmyjVs5gVqsMYH52bX
	 zbRE7KFl6TthLqWfwk0o1FGAUdz6zU+Qv0nuk1KEZU7oA/EYBl3mkqkEi7LfcYvA1w
	 4mL24C9tQwGfQ==
Message-ID: <sashiko-outbox-284022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_hid: use hidg->dev instead of
 func.config->cdev in file operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222084016.399-1-luob87709@gmail.com>
References: <20261222084016.399-1-luob87709@gmail.com>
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
Date: Tue, 22 Dec 2026 08:50:07 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> Since commit 89ff3dfac604 ("usb: gadget: f_hid: fix f_hidg lifetime vs
> cdev"), struct f_hidg is reference-counted via hidg->dev and intentionally
> outlives hidg_unbind() and hidg_free() while userspace holds /dev/hidgN
> open.
>=20
> However, the character device file operations still dereference
> hidg->func.config->cdev (and through ERROR(), cdev->gadget->dev):
>=20
> 1. f_hidg_get_report() unconditionally loads
>    cdev =3D hidg->func.config->cdev on entry, and passes it to ERROR() wh=
en
>    copy_from_user() fails.
> 2. f_hidg_write() passes hidg->func.config->cdev to ERROR() on its error
>    paths (NULL req, copy_from_user() failure, disabled in_ep).
> [ ... ]
>=20
> Fixes: 89ff3dfac604 ("usb: gadget: f_hid: fix f_hidg lifetime vs cdev")
> Fixes: a139c98f760e ("USB: gadget: f_hid: Add GET_REPORT via userspace IO=
CTL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222084016.399-=
1-luob87709@gmail.com?part=3D1
