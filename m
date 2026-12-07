Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645338;
	b=qFtciavLBrmdM+mzKBDyhE8OxjMyyOYTZ1kLTSvulUQNKMGRpf3yyfMdSgf80sLeAZKP
	 Oza6JpbLLLuXtGomoCJZ8b5tr+SrN8OBu1z6fS0C6HoFtwZXODmoM1zt4IlxcAzMh1HFe
	 vbVVXocsGVlCcimQnAFdGG1IIt51Q37J0mNHiZOFaCPeQq7A2kSdAlFUkayKl1C/CiOM4
	 UefFm9j//E1KLshsCiYfyUBj7hz1HtvBIpqs921ERWmmFPSOzkT/XnApdxy98CL+IPoFc
	 gBB+kNQzJMtkGq/syXzFgfvsixZ9+/XRADLxhfzpwsebmsZH9XS+/+4GeK7A/+WmpJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qzYztTb74N9kzyfdiFyuNr4+aH5eBZLRRUYjl6JFfyo=;
	b=GY84uRy0wz5gk8H7C5YDLy0POG0scixBlrObfeZh+PfATfhaXAtLgID5vFSwmRMd0Dic
	 FlMgql/qOnhJ4JiDCQFEJdUdWx/3kzDYeJIkQGW0+qgsUfxim4510HvOXMC7wkLIApV+S
	 qDi4ZPYvs3/DERugc4Tee/MseDtr80WRPRMt77sI/vRKoF+BfzPYoGDs8d81VoeESYsGa
	 vvsc7PMyicNR5O9h0Ir6c+DPfmllyQO2/2f9cAJCL5aJerHAtxHlK5IDHMUpnyS4R9UaJ
	 VNa27kTUJtdqCa38QtNP2Daoj+6HeSqSBvl2xI6uM9VPXQoLYZ5uBlT7IgsjG5IBcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeoV676r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B560606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeoV676r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345F31F00A10;
	Mon,  7 Dec 2026 12:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645338;
	bh=qzYztTb74N9kzyfdiFyuNr4+aH5eBZLRRUYjl6JFfyo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BeoV676rqAWawC8YW7jLLE17qhxFA2EWteUK4qdXNkczsgW3Ams666ZMwZlhLOLDa
	 g2kZZEmHjRTZqXhOoq2gvOJyP+bDVZpwaROFKJsBMLmG9rUMZv3eYdFdaLsEZG0CgK
	 s4er3MNKd0Sku/QpR9AtmmPocHoR9mV7I14TRALgHKFqK7swfTqW3fyo2NfPO3AJxK
	 Gq1eNRz7XxII13pK+nDH3xkMkA4Q5z3+uXc0nlgbmi32wPMCSVXLt3Pby444RV5IkI
	 2bJaYUBgwH3h2cippxcHxz56LeAEo9RRTB0U/YKwi8znYxTmYilHH5fk7e3zwd/TR5
	 8jD8Ffgruiebg==
Message-ID: <sashiko-outbox-253986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 1/2] net: usb: ax88179: Make receiving FCS
 on AX88179A configurable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
References: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
 <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:08:57 +0000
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
- [Medium] net: usb: ax88179: unlocked rxctl RMW and races in
  ax88179_set_multicast()
--

commit 861d1e3a56c2d3ef79e644da498901acc075fce3
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Make receiving FCS on AX88179A configurable

This commit stops unconditionally setting AX_RX_CTL_DROPCRCERR on
AX88179A/AX88772D chips so that FCS retention is controlled by
NETIF_F_RXFCS and NETIF_F_RXALL, while switching ax88179_set_multicast()
to a read-modify-write of data->rxctl on AX88179A and newer chips.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..b57d5be56ecec 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,14 +352,23 @@ void ax88179_set_multicast(struct net_device *net)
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
>  	if (data->ip_align)
>  		rxctl |=3D AX_RX_CTL_IPE;
> -
> +	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +		rxctl |=3D AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
>  	if (net->flags & IFF_PROMISC) {
>  		rxctl |=3D AX_RX_CTL_PRO;
>  	} else if (net->flags & IFF_ALLMULTI ||

[Severity: Medium]
Can this unlocked read-modify-write of data->rxctl race with feature
updates, resume, and link-up?

ax88179_set_multicast() runs via ndo_set_rx_mode in atomic BH context
holding only netif_addr_lock_bh(), without RTNL.  In
__netdev_update_features(), ndo_set_features() runs before dev->features
is updated:

CPU0 (ethtool -K, RTNL)           CPU1 (dev_mc_add, addr_lock_bh)
__netdev_update_features()
  ndo_set_features(dev, features)
    write AX_RX_CTL_DROPCRCERR
                                  ax88179_set_multicast()
                                    reads stale net->features
                                    recomputes AX_RX_CTL_DROPCRCERR
                                    ax88179_write_cmd_async(AX_RX_CTL)
                                      <-- overwrites new FCS setting
  dev->features =3D features

With commit "net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL
on AX88179A", this leaves hardware AX_RX_CTL_DROPCRCERR out of sync with
net->features, so ax88179a_rx_fixup() strips 4 payload bytes or leaves 4
trailing FCS bytes attached until the next RX mode or feature update.
That follow-up commit does not resolve this race.

ax88179a_reset() (called from ax88179a_resume() while the interface is up)
and ax88179a_mac_link_up() also update data->rxctl and AX_RX_CTL without
taking netif_addr_lock_bh(), so a concurrent ax88179_set_multicast() can
lose RMW updates or re-enable AX_RX_CTL_START while RX is stopped for
reconfiguration.

Passing &data->rxctl to ax88179_write_cmd_async() also performs a plain
*((u16 *)data) load that data-races with WRITE_ONCE(ax179_data->rxctl,
rxctl) in ax88179a_reset().

Serializing both data->rxctl and hardware AX_RX_CTL writes (for example
via a common lock in a deferred work item) and avoiding unlocked reads of
net->features in ax88179_set_multicast() would prevent these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fcs-v5-0-b=
84878a684f2@birger-koblitz.de?part=3D1
