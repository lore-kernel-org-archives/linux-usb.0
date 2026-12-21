Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883888;
	b=39Knx+tuwRlEmQPwqH98TOycAAvJJgIH9dhNCYBBGrxchSWEX0lJbwl3gJMTK06jR/rk
	 K6L1VnTxto5aYQtlK7Plc+b1zGnsa763l1SOzg07nOue371WC85s90UOwt8jOIfoxRYyv
	 /UjApl6Pez9wZNSvXOKc5uJibJCWd37ABSjuv2GCANYfsajIMwjxBNNLiBESWyC6p0oIb
	 7KkZYtYoahXGOS9hH57t2EhSH/O5rnI1D+H8DckUfOg0l1nRpJ+dF6jSfEkb4Aazq2nUD
	 W+gQQFWS4/9/fWFoSuRzQIE+Bi6eEVuHua6Tkecp5tdf7Ia6zgMjko551yXMv28y4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=igJ7zXzmgamCALfj5ZzMHXoL6UeDM2tgpXAVrTbXpS0=;
	b=oCZQClAejEKfvLntcQgeG/iDtlLSHmpcg1+Zoc/xBHOkXjVoe/JeBH+9T6rmoryTmuYh
	 qPvGmR8wfYz/LYpRKkwuzDPREubIUfEuWZHFRpKXDKdWufGkceUfMd0Pft4ztzudxP2ez
	 T23IMZ9dZPAEVGRQZT+5WwfDz4lgR9SUrMnoSwZEYVc8IP7IAU3x1YqROZPgU6x3yl9l1
	 YWMIjMfqrRi2uYszJHZrvTlIOcBjcQeiOPv1FSi0ImawjKyhcPF8Qyq1s+VYAV0yvJBds
	 hhzF09peMY5NIE7vG+mbepvIoJQV9G8c90/nJZPbwgBj6jVnJeHAXZZVr8oYRyttkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg2WMIK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD796606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 20:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg2WMIK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7690B1F000D9;
	Mon, 21 Dec 2026 20:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883888;
	bh=igJ7zXzmgamCALfj5ZzMHXoL6UeDM2tgpXAVrTbXpS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg2WMIK5/t5+9o3jxvmSkAH9Z08o+cAg2y0zCEKKpOvMw/npzWmOtvuGdAby5luz7
	 sqbnoHE1IZ2v5ER/JLH1X7uoeDCvog1/WBiBHqL0thcHA6eggJg/eoEZS4YYPwOrUv
	 nrTtQ9JHIr+mu6XYYNyhkMxCayPzwWwq/uGZqOPxFJpIyOmEtagj6OExhUokU96fpM
	 yNVzbpSPYCwYhsyhAvtGTAu/W5HjMcL2ngjcOIhVvUmMvu0OxYOpkTJro72H5TqPn7
	 SWZZP7Q8/3GfjvsG/Jqah1aLFQ2SHbftDSSqIGC4S/8+Jze8u/boAEwQW4Tk8dY1Wi
	 mADB9wT+zDJWA==
Message-ID: <sashiko-outbox-283197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] usbip: tools: Match the vhci_hcd platform driver
 exactly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexey Rybenko" <rawpublic@ya.ru>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1>
References: <88251797877705@6d76219b-f457-4b7a-9453-c83b90f0bbb1>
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
Date: Mon, 21 Dec 2026 20:11:24 +0000

> From: Alexey Rybenko <rawpublic@ya.ru>
>=20
> Both "usbip list -l" and "usbip bind" look for "vhci_hcd" anywhere
> in the device path to avoid exporting devices imported over USB/IP.
> This also matches a local USB device on a different controller, e.g.
>=20
> /devices/platform/usb_vhci_hcd.1/usb10/10-1
>=20
> As a result, list hides the device and bind reports a bind loop even
> though the device has never been imported.
>=20
> Look up the platform parent with libudev and compare its driver name
> with USBIP_VHCI_DRV_NAME. Use the same check in both commands and
> release the device reference after checking its borrowed parent.
>=20
> Tested both commands with two mock USB devices under usb_vhci_hcd
> and vhci_hcd. Only the former appears in the list and reaches the
> mock usbip-host bind attribute. The latter still triggers the loop
> diagnostic.
>=20
> An AI coding assistant helped identify the substring match, write
> the fix and this description, and build and test both versions.
>=20
> Fixes: ef54cf0c600f ("usbip: prevent bind loops on devices attached to vh=
ci_hcd")
> Fixes: ef824501f508 ("usbip: list: don't list devices attached to vhci_hc=
d")
> Signed-off-by: Alexey Rybenko <rawpublic@ya.ru>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/88251797877705@6d76=
219b-f457-4b7a-9453-c83b90f0bbb1?part=3D1
