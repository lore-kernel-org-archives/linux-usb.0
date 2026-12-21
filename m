Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875990;
	b=ldUKZGt5teYmib8sN0nlpjcjXgytQIsNPIKACNTG/Wc3AoetjfdNq50ggWWKTvWnIHRg
	 pj/pip8jvP/ZdTmTb8Qjk1hLpVIoXOjd2Y2SQihMk1QXQkF4ILNSUtz1n/Sh9mkJSZu/u
	 TdW5VrXHUl1z+1I1wNea0kZKjjokmuKE5l/mxIv9SdaFmk59+acQscmnKDyi/UWiwPm2z
	 UHPlyIItcbyTTEr8tfEkpuHYD9HjcWTuwuV6wvJAAjbNT75cK6Pumq51bgqF26v1AjdPc
	 EqZQKbz7DDm+yZWw/UX64NpSJWSBpPerfHsdm3dfdLZ1VLVo9/gUBOYZTJ9kfL+9SVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=542O3MTjj859VSYWpmL1XR4MKzpu6Ey9hLcwXKr3YrQ=;
	b=xh3FMfrMBEqRVvWDiJ7eeQLJZIBY1hBRo24mTTDKEBI2pFNlg/2wbZHbRPcHN+a8KLKD
	 Ny6YjvPYX5FVbJbRVLVLuWT0ZFK4tN8sP+KMnV8HHMQFeSwqav7oewbfx1P5pdPXyyhlt
	 hHaW9YLrw0c7W8zhKXwXY8WmscMlS7mT94ddhHYIp2ppc1q37qtvicw4W1QFseRd4EdSe
	 J7+JI2RLi0FocTlX6wwpC2U5l6Bi++AG/kDTjfHUd+zpNZGc3IQovLBu+yf8X95FLiXlm
	 pCucWQ5SfiE14QRKpD89L3SkCJufuvCcEmfEmEa+MjgCniQdx4GzuB7DgfG1bIG1RxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO8UWiHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD81606DA4C
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO8UWiHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD53C1F000D9;
	Mon, 21 Dec 2026 17:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875989;
	bh=542O3MTjj859VSYWpmL1XR4MKzpu6Ey9hLcwXKr3YrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eO8UWiHvWSDRTpzPDk+DSraiKmQMomqwsaVqNqJFAYiQwhdPtTJ+F9B5Q+/NwPpUG
	 MzjSYkW+qkI+dWJvSxMS+65OEsWS5yYAAcD0DS5wc4wgDvn1cBXPVqijWhy3bikXF6
	 TmwQAh0xaWdLHjYl47MNpqOXMA24F8CfEk/Nw6MOCIuHsVIq0TbL56CrKUPq7YAvCV
	 hslWSloPfjxrMQABqxzPgHsefodlpWuKGwelFceCXcc9MiF2r6ROR95JM6jNPIddJ8
	 mrv3bhpc+Sd1UWN/TYoMDEeH4TJJ1wLRU7c9OqLcyQa0/Pg+PkAgTkRJgHeVfKvpHl
	 LnwHUXv4BcVWg==
Message-ID: <sashiko-outbox-282229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] thunderbolt: Require complete DROM
 entry headers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-223-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-223-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:59:48 +0000

> From: Pengpeng Hou <pengpeng@iscas.ac.cn>
>=20
> [ Upstream commit b946f490be576691c4c47998cf1d4e41d637fbfb ]
>=20
> tb_drom_parse_entries() checks for one byte remaining before reading a
> DROM entry header, but the header occupies two bytes. It also accepts a
> declared length of one byte.
>=20
> A one-byte tail consequently makes the parser read entry->len outside
> the DROM. A one-byte generic string entry reaches the subtype parser and
> underflows its payload-length calculation.
>=20
> Require a complete entry header before reading it and require the
> declared entry length to cover that header. Use subtraction-based bounds
> checks so the firmware-provided length cannot overflow the DROM extent
> calculation.
>=20
> While at it, use the actual const type instead of void * to make it
> clear we only read these.
>=20
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-223-sashal@kernel.org?part=3D1
