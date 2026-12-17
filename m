Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484589;
	b=3Ww1qI6QwSGlIeaL08q7YGJPXgt5Vs3wQnZWZ7g3wSXsyBGEDr59RX/qmvnCPVgv1D5P
	 iqajsjx4P3gT/l72FgWooxUVSUh4jEQ0Apn9W2hI2ZIGbfHJ8s/8qu+5dv2p7aRTe9X18
	 V0ZNuZSnQrNsQunVbY0Soo4qQYXWkEbxijT7rth03oOHHjYSClaEOxr4HoHmTVEvbR5ef
	 byfe27jXOkz8d1qecOQZd1MekUcE9fIsbLk19SYvqVKX2FdUaJi+v033vGFGRRYA29eY/
	 UUZjJMbNgGabSuGY9Z3R6pwuPpVecSLEBH3Cyi8H8sPrjp4OhBNWmtK2rw/Xk1WLgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dFD14oJLphQiKWpWW3WH0x90GtVAVk3bpP0Pe73BKDU=;
	b=YCtfJ6ZbeoCRU2/T1U7UhNdD8KioKubUPTgyUTfkERXsrMuZw1m4ThZV8vlPX071XNaz
	 mCiax2m1LiLCQLPPrGDJdT5qzbzn5+S2Wc2jShn7q/P8948VPWWiuAGz8r5aEnWnGxDZc
	 bNBmFOfYAA0OSJvU6L70obBv6uHT36D6sMzrpnPT2kfVBpJjkaWLusnoqWtyY9Tnxk5rp
	 es9N1ihDiRYiUZBbgNYqwT86Mo0s6RwGLwcXHcCJNqHsZZaAb2sUJ1d1J0UpvZsOmCluS
	 ZatahhynBaNFpfWPH08GSCIu+O8pH6t5Vi1tVgwjVArm3Uhgg9Sa4CLNXc0xVB+jQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZHeV0lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A7F606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZHeV0lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E43C1F00936;
	Thu, 17 Dec 2026 05:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484588;
	bh=dFD14oJLphQiKWpWW3WH0x90GtVAVk3bpP0Pe73BKDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZHeV0lhVcZZLcr4MdzTu4gL3VI/64ixpUFMBCVI1InbISy24wLU69/jemNVprLRu
	 OJKcWRFCoLQjgJhi9iEKn1rDZcU1oeifig2Ab6TlJ+TlPjiiGQ0MJ6ei38kzl/5NoL
	 z6WaeeySjAYQHI2JxC88nvkY4A3wNFN2bXrK4ZPkV70O8vP6Zr//48Uf7yrOSQ3Yb8
	 X47GYlZFf78nJ/xc0vgG1IeOP6qYIhWjSRIy5DGVVUy6ynF6hiDjYG+hqig9LXfIel
	 kzjLAie4ib285ze7DfZ7Y8F2vxRDXMFRUD5C98BIRu9EvZl/Ap6ELE+U/kpha8k5LY
	 htRrZo7gsvKUg==
Message-ID: <sashiko-outbox-274497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-fcs-v7-1-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
 <20261216-fcs-v7-1-a6a4e379126a@birger-koblitz.de>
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
Date: Thu, 17 Dec 2026 05:16:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: usb: ax88179: unsynchronized rxctl RMW and AX_RX_CTL
  register writes
- [Low] net: usb: ax88179: ax88179_set_multicast() leaves AX_RX_CTL_AP
  set
--

commit 9afeacdc186437a55adac4a41dfbde77b49db467
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This commit restricts setting AX_RX_CTL_DROPCRCERR on AX88179A-family chips
to the AX88279 and switches ax88179_set_multicast() to a read-modify-write
update of data->rxctl on those devices.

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

[Severity: Medium]
Does this unlocked read-modify-write of data->rxctl race with other
AX_RX_CTL writers?

ax88179_set_multicast() runs in BH context holding only
net->addr_list_lock, while ax88179a_reset() runs from ax88179a_resume()
without RTNL or net->addr_list_lock.  Because usbnet_suspend() calls
netif_device_attach(), __dev_set_rx_mode() can run concurrently:

CPU0 (BH)                         CPU1 (USB PM)
ax88179_set_multicast()           ax88179a_resume()
  rxctl =3D READ_ONCE(data->rxctl)    ax88179a_reset()
                                      ax88179_write_u16(..., 0)
                                      ...
                                      WRITE_ONCE(data->rxctl, rxctl)
                                      ax88179_write_u16(..., rxctl)
  WRITE_ONCE(data->rxctl, rxctl)  <-- lost update / stale AX_RX_CTL
  ax88179_write_cmd_async(...)

The same race occurs with ax88179a_mac_link_up(), which holds only
medium_status_mutex while stopping RX and later restoring
READ_ONCE(ax179_data->rxctl).  A concurrent multicast update can either
re-enable AX_RX_CTL_START mid-reconfiguration or be overwritten.

Passing &data->rxctl instead of local &rxctl to ax88179_write_cmd_async()
also performs an unmarked load that data-races with WRITE_ONCE() in
ax88179a_reset().

[Severity: Low]
Should AX_RX_CTL_AP also be included in the clear mask here?

ax88179a_reset() initializes data->rxctl with AX_RX_CTL_AP set.  Previously,
ax88179_set_multicast() cleared it on the first call, matching the legacy
else branch.  Omitting AX_RX_CTL_AP leaves it permanently set on AX88179A,
AX88772D, and AX88279.

Because AX_MULFLTARY is not cleared when the multicast list becomes empty,
non-local unicast frames hashing into current or stale multicast filter bits
can pass hardware filtering and have to be dropped in software.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fcs-v7-0-a=
6a4e379126a@birger-koblitz.de?part=3D1
