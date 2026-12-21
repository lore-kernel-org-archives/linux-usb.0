Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881593;
	b=VA2AQ+1h5U2Rhx9YWYI7uff6a29DO3Kn27uM5eRj1hfqx/PLQlIxldnfXSX0dITCSUYA
	 ywhx5QmmOjnKAQADvYSttuGKNnWUdIwrT6cz2Dp7SI55ND5bfgz9zNs2v0ZKZpMmxsYTR
	 sIAoJxUnjhsYBsp7rM2jzNEzv24OQrmhVL8zpiSNK58GHtSPdFNhGfoYbsFFYKNJvMDOK
	 u+Mf1p7gdMrN9iGLFzEgzXGBzYgekxosX3QPp0pGXWCn9xXww9Fp9bDNKYBgk06gAx+6/
	 bPkVMeMubL1PSudO1KHe8g8494Ol323dLWht/faLmC03flsDoFIcFs3ZpVfC9bbYr+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bFKTs6ygQpfJnZeofZ4n4O9cHFDasaK5NoBySsoL0FA=;
	b=PkJwdC1DlCocCqnJLX0fVV4758uWXpUKAvoG0XaEpHwwAnueLClQ0yR+jniCr6i4mm2P
	 C4qSgo4xi8XYgkFbwwHwnSJXLk4KQRxnOVQQy3iwRorKdT7Lp1mTJTCv94iXQPviAhtJu
	 QgHsTkglIZvSGQqAJ05jWDx32+UV9oM92zaLCkQspXOhDUUdmN8KY2f3k5pbhCGS/oTkP
	 6etvC/y2L55d/y06bIK2Jlw0GXMBh7obfbtkUeetQIwtKhrrHzlnwzIDrZjn6h2nhDyPE
	 kOD4LbrtURLD6v1lHfB0P3TVv9DfR4gbkS/rZ+fmOkDAW5LtJNBzQ+lDbhQjnLIm29g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae1Hnjbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE18A606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae1Hnjbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883EE1F000DA;
	Mon, 21 Dec 2026 19:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881593;
	bh=bFKTs6ygQpfJnZeofZ4n4O9cHFDasaK5NoBySsoL0FA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ae1HnjbgDdpH7SNDzHNcMpbAOKAgeVGUeyrWjREGOFu3dfdTKMmLhMakF0lNXiLMC
	 5wZOzo7Qx5gqO3CkBT53dm1bOFan67vYPkYJ9/NiOud9UcgiIt8KI93yy6pemZOKu+
	 uJMagnOpFuEdb9vHc10boYDILRJr5jDI5au9VxsDc5bkm6SjC4bAW614apMIwnHXn4
	 25C7dcTx7BgZcCoiBrNR3LlqVV57gDa7IjPuQQxClRuX+cIk1Ffssx60AUpJ0BWc13
	 1MY5OI/pw4fCITuQYW9FiogK9Rp6lYdSiOenyoZPeAR+j+oKE7iL+EeDL6jEkma8aC
	 csnGClgWQhDSg==
Message-ID: <sashiko-outbox-282908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] rndis_host: enable RX aggregation for
 OnePlus Nord CE 2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-911-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-911-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:33:13 +0000

> From: Rokas Juras <asrokasjuras@gmail.com>
>=20
> [ Upstream commit f688218baa7128a1ef3f8377679fc5fcbc22fa2e ]
>=20
> USB tethering on the OnePlus Nord CE 2 (IV2201, USB ID 22d9:2766)
> running Android 13 has download speeds of approximately 2mbps
> with the default 2048-byte receive limit.
>=20
> The phone's published RNDIS code only enables packet batching
> when the computer reports a receive limit above 2048 bytes.
> Testing shows that increasing this limit to 2560 bytes
> restores normal speeds.
>=20
> Add a quirk for USB device 22d9:2766 to use and advertise a
> receive buffer of at least 16 KiB. This fits the phone code's default
> batch of ten packets at a 1500-byte MTU.
>=20
> Tested on 7.3.0-rc5 with the affected phone, including reconnecting
> USB tethering. Download speeds with the change exceed 100mpbs.
>=20
> Link: https://github.com/OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c=
1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/function/f_rndis.=
c#L538-L551
> Link: https://github.com/OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c=
1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/function/u_ether.=
c#L869-L874
> Signed-off-by: Rokas Juras <asrokasjuras@gmail.com>
> Link: https://patch.msgid.link/20261005074852.76818-1-asrokasjuras@gmail.=
com
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-911-sashal@kernel.org?part=3D1
