Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802640;
	b=KRjdYbY2BHkSCEIu4g7S3zi9fTqqjubUAj5iRgYVqCcqoAtJkjvzLwPJNoxMbP+MAk8j
	 xS2fGAOZwpPXsWPfAXOLU0UvKY9+pjH+OKUH6Mx8Bfv4cYMUJobM1puFE2jHurptLow9G
	 /LKLK4R55ULjGTm3yVH++ZVC7QDZr0WXss+dkxJ9uePFnv8/7Y3xPaFTqIg1TVUqP3BNV
	 XnFuvDSvQ3DuG5TZIWlLqwIJHKmUYMdpEplIpuMNOzxcEOJxBsFi3ARrq8nEaV0tDWLQW
	 RgRKuuKWZjXWHKy6ahns2GWw2XpUd6FIVkTl4OOAK5xC/+ZcKjGcog0c0Gsd6FSanNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fPL11TYhsHNuMkkrj3e/pOhXRuLRxKWjUdWlOVYfxgo=;
	b=LMozZnxYslSECbkhwce46ImvXfzhw+GZNJvc7Zi5XrkakUWNrA/8hXgiI0rub8rMggQ+
	 Ira+kQc7syV8eS+QxzRb20iWOaZjFRNurnAxXNOJvwjjBAEPQshVdzrlfa8e/M1vwIDu5
	 69+YW+L6wZZ1XY4RqSegdrD+3VnvESELkg9oAFIGdSNE2zYTgUj2oPYcKh0bZOt3V5jHh
	 SqXOfXvqTTbnfjkbRDiwOUNF3fy41ILe8/1FAQzTKCpZ0ZSjGEiNLteyhZRBBcVqlwRW5
	 pLw5g0hAmTsf3qZ1daLxoAdpVryV5JOUEVfJN2oTIYeLoPOP0UopnyWl1BURXJ1qJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpOI3GcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5868C606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpOI3GcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9381F0092B;
	Wed,  9 Dec 2026 07:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802640;
	bh=fPL11TYhsHNuMkkrj3e/pOhXRuLRxKWjUdWlOVYfxgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hpOI3GcHqBnSNqJ0G+6HXwZcIqfaML2e12iOedqd+/ZM2KlKJh/G1IUhmOCK1Qr+S
	 t6i7GvmFDJ51GnxKKY2ypCJfgws3LaQdM3rp90IbHBl9ybApQ58qiCfnfBJxJPT2fY
	 Wl91jJHYMRL8WZreMszB+Wl4xBlFvTmKRGWF/eaMFmO4Nc3uNYq1m5hfQDWJ/2uVe+
	 o230GSP0ZU9vEqux1uBifwYCjygleetyZjWOGCEiF+0IYHxzkCrMeMe38SrauZnU2r
	 pMchtdQWo1LXRYQBwUwfQWzYvXzEv8i92qhXDzJ9E+PhfE6Q9mMiI0rZCf44u6hOdr
	 2P/EkQpVOzolg==
Message-ID: <sashiko-outbox-258290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
 <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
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
Date: Wed, 09 Dec 2026 07:50:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: usb: ax88179: ax88179_set_multicast() leaves AX_RX_CTL_AP
  set
--

commit 64f6d99b0565f7690b75fe4a1b8d70289dfd7de8
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This commit stops setting AX_RX_CTL_DROPCRCERR on AX88179A and AX88772D
while keeping it enabled on AX88279 and older AX88179 chips.  It also
switches ax88179_set_multicast() to read-modify-write data->rxctl on
AX88179A-family devices.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..8b9fafb7139a4 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,11 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
>  	struct usbnet *dev =3D netdev_priv(net);
>  	u8 *m_filter =3D ((u8 *)dev->data);
>  	struct ax88179_data *data;
> -	u16 rxctl =3D 0;
> +	u16 rxctl;
> =20
>  	data =3D dev->driver_priv;
> =20
> -	rxctl =3D (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	if (data->chip_version >=3D AX_VERSION_AX88179A) {
> +		rxctl =3D READ_ONCE(data->rxctl);
> +		rxctl &=3D ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
> +		if (data->chip_version =3D=3D AX_VERSION_AX88279)
> +			rxctl |=3D AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl =3D (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}

[Severity: Low]
Does this read-modify-write leave AX_RX_CTL_AP permanently set on
AX88179A-family chips?

ax88179a_reset() initializes data->rxctl with AX_RX_CTL_AP set.
Previously, the first dev_set_rx_mode() call rebuilt rxctl from scratch
and cleared AX_RX_CTL_AP, as the else branch still does for legacy
AX88179.

Because AX_RX_CTL_AP is omitted from the clear mask here, the bit now
persists and lets the MAC pass non-local unicast frames hashing into
AX_MULFLTARY up to the host stack.  Should AX_RX_CTL_AP be added to the
clear mask or removed from ax88179a_reset()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fcs-v6-0-3=
73023f21361@birger-koblitz.de?part=3D1
