Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489851;
	b=rFQN3Dlmus80jQPdHv3rQEzP9GafQGxFvo/3ND30JQB/cY1IgAo+ItQoDhhjI/QDtJDI
	 bPP1Mzsu8mQ1/Cpe1a7R80nfFczkIO6RmlxbG8XY9YfVoUJUaD5x1KAuZHCca196Rs9G9
	 jWHD7b4MXEkslgMHkhk2GANE3taJzZbE3Upl02GPVeHil5nwth0AoYR1zkoT8fZD6u2sE
	 G9dM+nJY+MZ9d0WXd4nYpCxhbwOD0CPpCSVtN4dOlT/h2BC/LX8HYe4vvgiQ8ojURR8Hl
	 Y1QX4lafgBzaZ70hwCW5Dp5e1cJmVovxQXukVD/eUlRl0ymBP+4krzbkPNhCzIGZv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1TgEyw2MtT7UVkaJ1XhbrlMM8JZQYcb4i75b0FGRLU=;
	b=vw0xHlZRNz9s4NUNs1iaaOif6PxRaIrLjKj1KydWieZZcAO3xRg8lCKM20CJHfG7xQri
	 reqK5ohIOJkIpKPb0F2wvFCm8xRj8NXkGBu5h74Wb5rSJNFPqmVGA7y/bD12iUD53vdL0
	 UHj0V2lwg3CKGm4B7XDJDrX/c4Szp1VgMqEIWmmQWibnBW/mZSEC9KBAEMEtaRymtGrAc
	 PUUP8Wev8jfvCNFhtkek+pzEw+jbImXFwIm9gCSlJboXadHeXtRW9S10aws2FXYAATJZt
	 9r5poDfkBKQvqlK0dwroQhIUrzaiP4EJQ8xkvsrXpnkOR7vdGMiiCZhMROYhgO+/oMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n18jSqLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B3E606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n18jSqLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455C51F00936;
	Thu, 17 Dec 2026 06:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489851;
	bh=Z1TgEyw2MtT7UVkaJ1XhbrlMM8JZQYcb4i75b0FGRLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n18jSqLz9f7yfcc3/Cz/4g5o3uHiISff60Iu+gCvKiKt2vha8vB0PNS4E7xDHkzWg
	 dumIVpb7dm+JyabwY1t/E5Bti+qOHoqTWxb/MXJUdtaM5NC6skHwcNJd1cvisdXhBy
	 RGiuEhxXuAd1TiE7NYsmdbreFNunIEUHY+Wjrq1y2cR7Leq9X7uGDkY72Zj/RcMKc8
	 aGetlvGo/eCKlS8zSKIFODibuMDtUAwJmxktZeMH2v2gNvuv/0ERJhYuBSxbz2HzYn
	 nxfpIX8mgwdxo/m5xFwhYLBgJmuoHKdIB8WyTTpiXV2U2nYqPzbyPU4sxepb1Cm0It
	 z+MrPpzDNzUkA==
Message-ID: <sashiko-outbox-274616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: avoid truncating later frames after
 isoc misses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261217063044.83593-1-tkdkei@outlook.jp>
References: <20261217063044.83593-1-tkdkei@outlook.jp>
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
Date: Thu, 17 Dec 2026 06:44:10 +0000

> When an isochronous request completes with -EXDEV, the completion path
> sets a queue-wide flag. The pump may already be encoding a later frame,
> which then gets ERR and is cut short even though its requests did not
> miss a transfer. That later buffer can still be returned to userspace
> as DONE.
>=20
> Give each queued buffer a serial number and copy it to its isochronous
> requests. Accumulate missed transfers until the final request of that
> frame completes, then return the affected buffer as ERROR. If the
> affected frame is still being encoded, add ERR and end that frame
> early. Do not truncate later frames.
>=20
> The affected frame may already be fully queued when a missed transfer
> is reported, so this change cannot always put ERR in its USB headers.
> It leaves request submission running across frame boundaries and keeps
> the existing EOF placement.
>=20
> Fixes: 0a0a2760b048 ("usb: gadget: uvc: fix sg handling in error case")
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217063044.8359=
3-1-tkdkei@outlook.jp?part=3D1
