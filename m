Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598358;
	b=LRQAjfQPGchXQylv94aJT3cyZMG3B8DP8SA9jZKEF4Hv6mILfT4PINTr6kVtL8X0E8CC
	 iENwOCW3RTDsyePrJ9AS2Hw8EfHRT6+T9RvRyjnVn8EowOM2Ld906QtqcOrLZ5WUGM+K7
	 I2Z3osWF4OePYReg1rpgtqyJU1koKUcgH+Uig7Rxj9YneZ0H6LDMy89bCSPKVwgbJJ5Jr
	 mGCyPLgIkRuvlRRmHtWz4bgAyCxbXpnf2dDXegASVL5EJ07q15qTwd2BfxXngMh0MrEqI
	 03PEiUQcKGH4waEJp7j1WPENxUaf96xVGGXLMbnxwlYmDhD+Tbz1yGQPCNL3BX7b9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NhfvpcuzyWF/8i2oEP+r/1Wb4uURXDJmOjDMerPBSkI=;
	b=R4yy1TINt+uOGaoJeI6HDare2wjQ+YgwE7GxGlIcILjos1AHMqnSJlXAO0oE6X+BVniY
	 yKo+MyGM5TS4FyrLhElMDFukWGcs5xKGBXqEcCAKlXu0GJUq4OOaW46B6xLB7PPD9dEiK
	 AR44quF1J8Lnjr0W0Fg2RYywRZciZHFWWAjSW8ucZoGEDBFGuBxZfqcWKUeRnqFf9q20j
	 oPx/wsxUT3BHPjkgr4LKlgYEuHgvgnDHdyZiwMbqvE6S5xMhbaZDJbEsoAJWh+utms8d7
	 ddIfqcANnxkcdgk4KO6wUNhZDKPIK9UltOnrHhFmSkMEwEAvBGkuXTQ4IPucqL+bOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIYOeehw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B61B606A6A1
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIYOeehw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF851F000D9;
	Fri, 18 Dec 2026 12:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598357;
	bh=NhfvpcuzyWF/8i2oEP+r/1Wb4uURXDJmOjDMerPBSkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gIYOeehwbZ2XFWXQuO2Wsmo8FNMkwESSjxlsTrRmJG0B4atCLWa+TaQST+tW3xNLj
	 3DkQUeln4ruptuL5NX3r4iTOwVfMuXn09flbOYvspS3nHsmKEpsfPHX6ZhA2qtbpUS
	 HKlBMy32ARnJ0Md7Jq7IOQbMV0O555nVER60zAL0SfQxcVaMWmAhxkD+MpeIyv6rJn
	 Av7CVFdGatq1VlwPxUTs/Vuf6y8Bdy6i3MxW+D6OeY8aJ4pH8SAlS/QnrLYx9SFs7r
	 WCyQDUxo4HFT0CSX4RW/dJFc6AjttMGOV1X0fwEhoX+M+csBrVfliiTT6Hqg3aCv4g
	 9UAH9uKyRVimQ==
Message-ID: <sashiko-outbox-277678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-fcs-v8-1-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
 <20261217-fcs-v8-1-ff94e9fd3421@birger-koblitz.de>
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
Date: Fri, 18 Dec 2026 12:52:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: usb: ax88179: unsynchronized rxctl RMW and AX_RX_CTL
  register writes
- [Low] net: usb: ax88179: ax88179_set_multicast() leaves AX_RX_CTL_AP
  set
--

commit e395fe47deb55027ff1708d772344ae16b7be707
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This commit makes AX_RX_CTL_DROPCRCERR conditional on chip version in
ax88179a_reset() and ax88179_set_multicast(), and converts
ax88179_set_multicast() to update data->rxctl with read-modify-write on
AX88179A-family chips.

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

[Severity: Medium]
Can this read-modify-write of data->rxctl race with ax88179a_reset() or
ax88179a_mac_link_up()?

ax88179_set_multicast() runs in softirq context holding only
net->addr_list_lock.  Because usbnet_suspend() reattaches the netdev via
netif_device_attach(), dev_mc_add() invokes ax88179_set_multicast() while
ax88179a_resume() runs ax88179a_reset() before taking rtnl_lock:

CPU0 (softirq)                     CPU1 (USB resume)
dev_mc_add()
  ax88179_set_multicast()
    rxctl =3D READ_ONCE(data->rxctl)
                                   ax88179a_resume()
                                     ax88179a_reset()
                                       WRITE_ONCE(data->rxctl, rxctl)
                                       ax88179_write_u16(..., rxctl)
    WRITE_ONCE(data->rxctl, rxctl) <-- overwrites reset rxctl
    ax88179_write_cmd_async(...)

The same race loses multicast or promiscuous updates and leaves hardware
AX_RX_CTL out of sync with data->rxctl.  ax88179_write_cmd_async() also
reads &data->rxctl with a plain load, racing with WRITE_ONCE() in
ax88179a_reset().

Similarly, ax88179a_mac_link_up() stops and restores AX_RX_CTL under
medium_status_mutex without serializing against ax88179_set_multicast(),
allowing a concurrent update to re-enable AX_RX_CTL_START
mid-reconfiguration.

> +		rxctl &=3D ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
> +		if (data->chip_version =3D=3D AX_VERSION_AX88279)
> +			rxctl |=3D AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl =3D (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}

[Severity: Low]
Should AX_RX_CTL_AP also be cleared in this mask?

ax88179a_reset() sets AX_RX_CTL_AP in data->rxctl, which the old code and
the legacy else branch cleared on the first ax88179_set_multicast() call.
Leaving AX_RX_CTL_AP set on AX88179A, AX88772D, and AX88279 lets non-local
unicast frames matching active or stale AX_MULFLTARY bits pass to the host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fcs-v8-0-f=
f94e9fd3421@birger-koblitz.de?part=3D1
