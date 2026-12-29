Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534753;
	b=nu/X825nSbuerFCNaemIQ+zmeQFNUS0JsTiyj1OKQ4nm1sCAP8Ln6ZKSlRjvj1hUdFqo
	 Nf18WGclVAJNKNWD7yXaRnZwY6FODKaZXGaSHFhFZPvDZR4rC2zi1ofypJ1ZVNvsg5J9J
	 /Wv9EMkES3AweIiz/q40HhJRiP0uts+n8JuVOTlfxJThoRCLN4yj+JUSHtk10idbOtDke
	 6a6xx/3fww0twDPZ91xWvJfaH8rc7ymwQ53jVB4ex9BUFd13SWfJSIQtb6I84GM7Rd8IX
	 Sr7B7GDgZSlLLOBDpuUeLwZfxN4ipVRreeXAv8ycxluEZ75AcNJIGk71ncb58ouPKyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h7VpMZZ4Gjhkd9xxOGUriF23ZMjbhZAo/0X6tXMCkhs=;
	b=w1CFSLLc4QnTWnbQgn+P3WCaIF3kAOoWQAZK9x3O3OnTw/NDmiAPqVtM01oGHhzuxl68
	 7lVVDoiBpFto1oYJ8DLML2Kh09BDtqRuJNozitxVCvFEaOvWk2sQuhMZ5CLroAfR49gMv
	 BBi0Kt/BomcR/zfZfWU9F5GzvmpJ3FnLKRs/UgDNBYOc9uMlbUdbwFISCUtuGSbP3GZoE
	 ovy29CoBxVtaQdiEKTL1zAh1xVhvhFDfcVRmlCgPOZjPSVpqpU0iJC4BmShZVY7BS/LB0
	 H5ZHHPWL08HSE/veIAafU/dbpWNVvjkfiiawdmbje/NzNan9jw5ddZPhmgyxYYRezpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGvarbC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BE3606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 08:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGvarbC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AB71F000DA;
	Tue, 29 Dec 2026 08:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534752;
	bh=h7VpMZZ4Gjhkd9xxOGUriF23ZMjbhZAo/0X6tXMCkhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGvarbC8romcoqBrKoj5FQqmU/dPwxlUWkB39CakL21UZVxKMxZGRp4AcivArEUXX
	 fNEd6XTxCmlSU96rd3S3qjB7tEOezBpoh0d8JJvQzzLziVNNY9NzCu+BM8PsPC/dy3
	 ZEeRCnhrvYMVF7dDW+Rf59EmCGzsrOKqz+oiBPsFdSbMo7/iapslid2e/8c+pRhazW
	 ckbbauGzUYX5nFNBKSH/izIyTm4ow2ygglWRbSBbPHrPNWugTYdTwmhbLWzBsh4wby
	 NpbKMO7hsBFnfmQnoUCMXySNN5xJuUxAcL0UB8qmsyZywvE6CudbG0WWF7VFqAX34z
	 ZPzXiQ7xLX45Q==
Message-ID: <sashiko-outbox-291301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: r8152: Avoid adding an empty RX fragment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maksim Kukuruza" <cyeteam@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229-r8152-empty-rx-frag-v1-1-0a07934d8b4a@proton.me>
References: <20261229-r8152-empty-rx-frag-v1-1-0a07934d8b4a@proton.me>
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
Date: Tue, 29 Dec 2026 08:59:12 +0000

> From: Maksim Kukuruza <cyeteam@proton.me>
>=20
> When an aggregate runs past the NAPI budget, rx_bottom() copies
> tp->rx_copybreak bytes into a fresh skb so the driver can queue it in
> tp->rx_queue. If a spare aggregate is available and the frame is exactly
> tp->rx_copybreak bytes long after stripping FCS, that copy consumes the
> whole frame and leaves len at zero.
>=20
> Commit 788d30daa8f9 ("r8152: use napi_gro_frags") removed the remaining
> length check before skb_add_rx_frag() and get_page(). As a result,
> rx_bottom() attaches a zero-length fragment and holds an extra page
> reference on agg->page until the skb is freed.
>=20
> Only attach the fragment and take the page reference when len is non-zero.
> Leave the strict tp->rx_copybreak > len check alone, since a frame of
> rx_copybreak bytes still belongs on the napi_gro_frags() path when NAPI
> budget is left.
>=20
> I checked the extracted branch in a host C test built with GCC and Clang
> for 255, 256, and 257 byte frames across budget and spare-buffer states,
> including allocation failure, and build-tested r8152 with GCC and Clang at
> W=3D1. This was not tested on USB hardware.
>=20
> OpenAI Codex assisted with the patch, host test, and commit message.
>=20
> Fixes: 788d30daa8f9 ("r8152: use napi_gro_frags")
> Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-r8152-empt=
y-rx-frag-v1-1-0a07934d8b4a@proton.me?part=3D1
