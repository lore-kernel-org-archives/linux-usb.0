Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525730;
	b=KMlCaIPHNgJZtEvh0P6IoT1jJdmmtfky+glX6JcMIvNVK+KMC3GJZG7RIyP7GOP+SG+a
	 ZoaQZjLTgADGNzWJKaxtcKX11vnefttb6NqAeGUqJWCDMeuywI57ys1CsjzSSDt1UoZ84
	 pDlyoWShiXydXQmGLd8gJBvRRjZMWSVCHoYXR0nClNBi1DPG6L1GCx8LnoKxd3jLItPIn
	 bhY0LJxU7W3fjZTBwHfa7HRHQNTQ5gFfLbf8X4WFs84U1QS91p3Aq36mFV51bH6m0f44+
	 KYboPh6IsRTaOkL1/KApuuVFHj927MazqfDSIa9JxJMAvub7GCayTVOWIawhYt1Wy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbj1E8Ohnxk+cCkwdQT0tOx7tkFeZOGEmwOyM0NkDlE=;
	b=YbxDLivb2kiIvAFeRqL+x1oCjygs5BLKz5WMGlZqiPba7xrQlfQvT8lKsMAi/qQPmryB
	 jOHndcaBEIJptTOWXGpMV/jTLmlmfGZWcqORkEy8Lw6C6jq+cy2e4DLR6YFlJ9Qc3eY4/
	 iOSz5lD3wd3yIJeSR4oY0b8fTl8gA0c3YBY+HgqTy7S6i0Q0SYfyqH4hq1Qy7QMMnJe42
	 lXEjBwQZ6ZX7J0UTG6YYt26S+BRLUm9qLNLt8T2NSrZ4lYByALQG/LhidxogzHKhdIpaG
	 54V8DKfmDg+Fr0/RVzOq39gh6VB/i2OwiolJPWyBz9EyjGIlY+/BoEbjyT6zewnAKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gMCdGP/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27DA606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 16:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMCdGP/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D32A1F000DA;
	Thu, 17 Dec 2026 16:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525730;
	bh=rbj1E8Ohnxk+cCkwdQT0tOx7tkFeZOGEmwOyM0NkDlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMCdGP/eKuwrNDo6Py2PPbb7r0NDP/RKbHkC+lPZ3kNvC48rFjivz9oN0Yjo2ramY
	 Ht/1kIga0YKJ8Qy7gCHsiVml/U1gSuMDJGXWFUDzzBIqHDc0U1PZoV0ZqljlcWf1JK
	 TTIHvjLa1jO1K7um+Gu+lUM5lHmp/TLACkI0GAMJbd8oiRKf5oQo5CtBQXTnvJMxR9
	 599Gx9qp99pB/z1slJEd+skxuiTIhsUD2jPC2NLnashjjj8aGUbIApjDG2lVJdJnu9
	 jJYc+bCZyRnq+eUKrZ1/LZIS6vZfCIGxAQgKPTOE/f8TsEbb5dLC6nYyO+CW3jYsqR
	 LJ2But89n27Qg==
Message-ID: <sashiko-outbox-275682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: misc: cytherm: zero the buffers for device
 replies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217163403.320844-1-vineet789thakran@gmail.com>
References: <20261217163403.320844-1-vineet789thakran@gmail.com>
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
Date: Thu, 17 Dec 2026 16:42:10 +0000

> The temp, button, port0 and port1 sysfs attributes read a byte from the
> device with a vendor control request into an 8-byte kmalloc() buffer and
> print buffer[1], even if the request failed or the device sent a reply
> shorter than two bytes. The value printed to user space is then
> uninitialized heap memory.
>=20
> Allocate the buffers with kzalloc() instead.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217163403.3208=
44-1-vineet789thakran@gmail.com?part=3D1
