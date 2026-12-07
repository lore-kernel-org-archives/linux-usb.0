Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682330;
	b=dL6tNF1L1a1hpKAuXZP2U9mXEXUqZDZRycfww8Tk0MfdjMCPIU8xQ+yzrRsvMhZfzoLr
	 c9F/pPWftZKT8c1fq/URULzWHB5mfIIHgVSoDWempCX/A4UkgQtFYrsezps9TeZxSlA5u
	 DXQwHpcm5RZkhoX3MrKTANe33YgfOYz0pDIqTB0kHk1fjfGNyn5TZ9cg8jFimqVMr+qXz
	 WkaPh8GSxyq8gvMo7AQxO/1Eb1grODlq2iyO7GlSt1WJKzE2fRFhEkmTZfj9VllNzBVNZ
	 n3h60vO3Xm/XEjic/+Gi0Cd1ASWVexSEeKfle4ApW9DkoCYm6+gyTSvmWhEZeQ5J1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ofrMF1MspJP7nT06BJk3AWeqVZP2xCGo/knjky/SXgE=;
	b=3DUyIpqRv0yveGRLYdQsV0y4NfPRGwMhJoOgR8zz7NrqrS8DsjvkozNZ5vm0ojT+YqRD
	 J+4SxiMRQHDoYnQe3J3XYUiOqaKuy8u1XEo3EY3S7fDv/YRpDxTzy4MbPp7uT3wIicP58
	 VSI7x4Y+6hjktQrkH2ZaJaQ3Ot0rPoP/QZ2FKYhwi7df5s67Gl4exEgg/XDmdJPvLrBLh
	 +rJ/rCRP66qjIqCfmuFFRu7eySpebJLFzTeWsplmyhnihWyBLjwu8k33ZkM5cV/u8wFO+
	 N9RR48DIKQnWGiHjus6hf8QeDtdQ/gjAL+WPZX85Oxp44phICYa0vZCH/ATKRq62Uyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXYsIPXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89591606A686
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 22:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXYsIPXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D3A1F0093B;
	Mon,  7 Dec 2026 22:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682330;
	bh=ofrMF1MspJP7nT06BJk3AWeqVZP2xCGo/knjky/SXgE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KXYsIPXiVP0VtWBtb6FO5JqW4ZlJJDHsnwo34XfjUVVhkob7XPXdNTU9+Z05BrHoD
	 8GY7fLA5ZxTBRd5FE7kTSmFcsKmVuS/dkwXp0zoXW1LiPihlGJPLR4ghNx1qem+sD8
	 iIWstZeylplmF+smycDOrpPpGi8nDH3woHQTakNXXt4Z9/RzlR9gYmU7u10/qEL5eO
	 w1DblZASqI0SstgC7EsKU3X4ok31KwtgGm6szQpapMAB0mXhSZ9a3z+gaugLH4VSeY
	 K9491cCF9v4cwCTWUilIKgREoV4LlGDZ2luZs6CaO7iPGx4zUXzwghHqQ9ZYf7Tt/k
	 3PR7fo7HmrUCQ==
Message-ID: <sashiko-outbox-255284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each loop iteration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zijie Zhao" <zzjas98@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:25:27 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Zijie Zhao <zzjas98@gmail.com>
>=20
> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
> read the next status word past the received data. If the length
> decoded from it is zero, no bytes are consumed and the loop spins
> forever in usbnet's softirq receive path.
>=20
> Check the remaining length before each header read.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet adapte=
r driver")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kbug-l1971=
-v1-1-3881e192f2a2@gmail.com?part=3D1
