Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024478;
	b=bt9KCgsHlWiyY/z5yLf5ACsrTTvmTjnx8kE4tStAt2OVtbXWOsaed1A1l7wa1Igw+JE7
	 LLjYSsRItr+nNAJoRGfpL7WA46QXOd1TTTFA+Xf8bgYUuZ9RcBZsB258dXKPn8WEyNgGV
	 6hRspZ2Q70VaR1LIbSXRN1N0zYUICrRjz6Cby1vorvcGnMweAg21kEQ2a2w/xh3BbkyJ+
	 t6UxHng9rCHOtVX2gLIcgUlJ7C1vA5uo6U6/Rz44eZCTiFRl1pXsr2t5/mf6soukuLj/l
	 c+jbB1yNJYb7/oXYnvdjRFY8C0R9rOVip1SFACebV86hoCpB1TBsmDfu0NWyuTpVPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qcUrn8PCPGq4JPuwcAkxwLyD0W1n4oVj9NQTIwJrrJ8=;
	b=ucKGnonusFI2blNqTSgZK8imU8wkLta0Fjz6BlDZgfUXhohSfQduhOwR6HAUq2BeOyoi
	 S31DhD7trYY7XL58g7Q9wsw2vpeMQOLwUwiHeIrez9DpiuOawsPQTemP47w1gxzd9Ir1n
	 gjS5ai+LND87k7OwO/myv3ZQ2dYPZOLr8gwEQACnWqTuRX2dMBRZvhQ9yvvlLXhj+LECN
	 P3fV6QRmSoU5L3Msj+p0RJaE1MnEzosr7KNVszyxuve+fevDeX2O+9h2wHt32vqpM23O/
	 HYLZpNBhfJ35WtbkzLO+3WN1lKHcW8GRuVJ33xP7d5f8EvfEJRUv2ykV+JDtWw4UmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlGYEMWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE58D606A32E
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 07:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlGYEMWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CA0C1F0089F;
	Mon, 30 Nov 2026 07:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024478;
	bh=qcUrn8PCPGq4JPuwcAkxwLyD0W1n4oVj9NQTIwJrrJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YlGYEMWZRPSeNoDDZPmCQ6jRXecoZNBdUopNpIdken7TINzDWvezlXU60NCk6u1RV
	 U+P24g9qSuwhl6af+bymLw1jzNyDhOUBouNKVEr30KISGkugHwxfQ84VBkElSR4zjQ
	 xGn9UKRKvcQBsA71Phr0mzvWuFoVo85ka6uqcGRMOksWIGVArF4tizBfmbSPnfqkq3
	 MyCbbqZOSEwPqnMcf3ap8kIMuI/6KM0wtMbEObRjJTmSfAa/lKUWCGITYhUcDybmkk
	 XQ/0llaIm9TkQHQOEyS6OjlC79gNgDbjTfpiAN0AEc5E+EbnIz8UJCKeUHDnjrwov6
	 SsIpmlv6+Zjqg==
Message-ID: <sashiko-outbox-240608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 1/2] net: usb: ax88179: Make receiving FCS
 on AX88179A configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129-fcs-v2-1-f60d6b105a15@birger-koblitz.de>
References: <20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de>
 <20261129-fcs-v2-1-f60d6b105a15@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:41:17 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: usb: ax88179: uninitialized data->rxctl in
  ax88179_set_multicast()
--

commit e000200e67ab77b29e1c0198583dac095b6053c5
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Make receiving FCS on AX88179A configurable

This commit updates ax88179_set_multicast() to start from data->rxctl and
only set AX_RX_CTL_DROPCRCERR on AX88179A when NETIF_F_RXFCS or
NETIF_F_RXALL is enabled.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..6a0023e6153dc 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,14 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
>  	struct usbnet *dev =3D netdev_priv(net);
>  	u8 *m_filter =3D ((u8 *)dev->data);
>  	struct ax88179_data *data;
> -	u16 rxctl =3D 0;
> +	u16 rxctl;
> =20
>  	data =3D dev->driver_priv;
> =20
> -	rxctl =3D (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	rxctl =3D READ_ONCE(data->rxctl);
> +	rxctl &=3D ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +		   AX_RX_CTL_AMALL | AX_RX_CTL_AM);

[Severity: High]
Does starting from data->rxctl break packet reception on AX88179 and
AX88178A devices by leaving AX_RX_CTL_START and AX_RX_CTL_AB cleared?

Unlike ax88179a_reset(), ax88179_reset() writes AX_RX_CTL from a local
tmp16 buffer without storing the initial value in ax179_data->rxctl:

drivers/net/usb/ax88179_178a.c:ax88179_reset() {
    ...
	/* Configure RX control register =3D> start operation */
	*tmp16 =3D AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);
    ...
}

When the interface is brought up or RX mode is updated on AX88179 or
AX88178A, data->rxctl is still 0, so ax88179_set_multicast() (and later
ax88179_link_reset()) programs AX_RX_CTL without AX_RX_CTL_START or
AX_RX_CTL_AB, disabling the MAC receiver and broadcast reception.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-fcs-v2-0-f=
60d6b105a15@birger-koblitz.de?part=3D1
