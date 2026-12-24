Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099276;
	b=lTzdYuUykGcEsXD7Uf2lehGAuV34x55mDGAbWI/nbX0Mcs4hOdN2iodlExH8MK4DYnZC
	 zKzHqYulQNuVf3G9hcZNCqUXQNIv+q3yJ2gg2apj/CPdeci1w8n5HCs6+E+9cownw8gug
	 Wd/A+kzKzEZFvgD3IdaJArr14AyNY3HQKD+swjxOlDKR6xUAUjxJL1R1SuarS0mYZj5PP
	 lSPKipishLL9n9c8mPGzDouUQ1qNDSENRqCbhV8wnckO9pHHIYUjVndFrmFKSjGj9qCFy
	 temhnULVt7vN4mTu7T8VuGSeOIIpOEdrZMTTScDdUEXTsHOBlVccP/cV8e5tyUWBV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZNX3yDaN9iO+FS2lW8h13vi24y6NtHpXNywKfHn0vI=;
	b=L7QOiiv2XtzxxoRkJKJbKR2d/fa3wA3tco3zLKBAT8z+X10xRdHuVEylNWrVOwTWEsHW
	 cgrj1wuNBjL2iB6xwRW5+DWW/N/jfPzWW8C2QjgvYh95ep1NpqvvmEJydVe7oCS3J6uZ6
	 327PynQenI24BDQucFaGmLjWy1+wi457ZwgLrY8S50H/OuHmlVAOU07udUD3uP2XHlUq/
	 jfktxv4ThzM2D8hm+RfD4pK0LZk6j4K9QaRGSRtvXS7mNhRd5KUzveZ/jj0wRkM59d5rx
	 kzLL4nb9QHUwxaL/VnTUrxlXXn90+MQ449ExBzP0iqyTaH2yxAlqfmH8X0WWGuzR7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNtGB90C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E979C606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 08:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNtGB90C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB0F1F000D9;
	Thu, 24 Dec 2026 08:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099275;
	bh=BZNX3yDaN9iO+FS2lW8h13vi24y6NtHpXNywKfHn0vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNtGB90CKzQL9M1lP0yYlogPhV26MaG8bnnbPG34Ft4cP4ui6TmkJUppA1R3OmdRa
	 990vsPvBxEB4EJkYB3aWwbF9Afp4v5tl9wp+DCzA2u7O8DmksBu+ywzI8v7TZ4ZOzO
	 ixSCIdMJMXVQnXo6pk0XySZzEr4mzq2IFy5njY12ItsBdYq9k25X+5Om6UJlsKcCNO
	 NdQd201W5Sp5MFh0/DrLLoISd3zBqV9pRSD+WTURyFiGbaxdZGT1CGhaQFfE+WUOuz
	 yU68HEF0izDEYkAbv6nVrxQUMsUVcnQcGvQ3Bl1x+yFkHeVgMyp7b/7Nmb+e90jq5C
	 f6TlGgJA7xGfA==
Message-ID: <sashiko-outbox-287044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: cdns3: fix the wrong mult value for HS isoc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179809860491.3835015.6063333525004404164@gmail.com>
References: <179809860491.3835015.6063333525004404164@gmail.com>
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
Date: Thu, 24 Dec 2026 08:01:14 +0000

> cdns3_gadget_match_ep() takes the mult of a high-bandwidth endpoint from
> USB_EP_MAXP_MULT(usb_endpoint_maxp(desc)). usb_endpoint_maxp() only
> returns bits 10:0 of wMaxPacketSize, so bits 12:11 are already masked
> off and priv_ep->mult is always 0 unless a SuperSpeed companion
> descriptor is passed.
>=20
> This matters when a function autoconfigures an isochronous endpoint with
> a high-speed descriptor, e.g. f_uvc on a controller limited to high-speed
> with the "maximum-speed" property. cdns3_ep_config() then programs
> EP_CFG_MULT(0) and reserves on-chip buffering for one packet only, and
> cdns3_gadget_check_config() underestimates the memory needed.
>=20
> Use usb_endpoint_maxp_mult() for isochronous endpoints, limited to
> EP_CFG_MULT_MAX because the descriptor can hold the reserved value 3.
> Keep mult at 0 for the other endpoint types: cdns3_ep_config() uses a
> fixed packet size of 512 for them at high speed and does not size their
> buffers by mult.
>=20
> The descriptor is chosen before the bus speed is known. There are no
> high-bandwidth endpoints at full speed, so use mult 0 in
> cdns3_ep_config() when the gadget is connected at that speed.
>=20
> Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not=
 zero")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179809860491.383501=
5.6063333525004404164@gmail.com?part=3D1
