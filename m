Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727463;
	b=cSOeDp9faRoTmE/IRqPbtdoxaj1+sNaDZXw2xQqi512EJyqFZc2e/OYO/rmJwns46921
	 yq3+hpC7Bbz8AbFPKFKgCqWfMgG8g1hB0yF5QKEdetEF7iRXS7Njy2Gc6NJHpnQLULpHY
	 ZkZG40ReKrmyT/3/fSU4J7BzZUcDuNfcSBVuu65FVVPlshzMV1fG+axXw+wGvghSV/jo2
	 awdsqV1N2gNUtVQrAN1w7P5fAErlzDJCGcXu6yxTAgCiq5LjAPAeFWIlDXMOtFJVmcElz
	 fRNSTXHU/CpwmAtc2Z/FZkjiExkfNYVk6JHli7C1KV5DT0Fm7UmmjCZRSXyAuVdZv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E/Y4KbU/9KKD0EJ0Nl/hhAraIK5jvxQAumni/AZ7sRI=;
	b=nCl9lVC3BYxYIKiaf3SYZOTCCossvhBtekTwkypagqvViqpcXhu8ZtpuEN8ePlNQdp9g
	 8L5yHAOvjd0YCuKnH56N5349N8ukbw+xtQ34CrTtVrroM6kdldd3EjfxfxX97LTrN/MR1
	 kB+e0GURpc8oowF+FF3Riea/ynzXGFZ6gmC/YlC5L3YociIENPnKlSm7l3MEfmOd+YXAG
	 RxC+xpitTPRktiHDRsE6z8//J7rX82RIEA2mwhq7qxvgAD/zWoog1UJn0uzmVrpzeNvkb
	 POIixBaStVxHykQZr5thVTo+FA+GsKEjKfNa71FaDAVIDGIr610vGXJLXyyFMW9wYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjyMKNe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCE7606A339;
	Sun, 20 Dec 2026 00:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjyMKNe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157C81F000D9;
	Sun, 20 Dec 2026 00:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727463;
	bh=E/Y4KbU/9KKD0EJ0Nl/hhAraIK5jvxQAumni/AZ7sRI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XjyMKNe05A8qvDKUZ+QnFfNyKW48G+zvraUfDCil3mQKUoU6B7U6t37y/aZyMx8mm
	 BNcKMQOlnQtR2qr0+zUDG6ubgcj7EK8Ql81ClH6Z9IoDgpJ8ffsdtEVULRGI2gRZpY
	 SSTSs1ZSurMgsR7oaIbaMFsF9KXgg7knmwioVHA6crXVsotADfeAGEVVIee3JmvJRa
	 UAf5BOKZup7ZoJHxxUtCDHnxaCrj+Db/OmrFwuiQqXROX9a7NAKzHStMqYtPvUKVHc
	 8IRRk6mWiObhFdc+USDhlNej0tUmE+SG+P/sGu6bdzduyJgxBQH5hJRhwflYiNsUa4
	 0UCIU9V1EfjLA==
Subject: Re: [PATCH net-next v8 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Sun, 20 Dec 2026 00:44:22 +0000
Message-ID: <179772746260.3147.4810448920064337632@kernel.org>
In-Reply-To: <20261217-fcs-v8-1-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-1-ff94e9fd3421@birger-koblitz.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ax88179_set_multicast() in drivers/net/usb/ax88179_lib.c is
  shared by both drivers.
- [Low] The commit message says only "Use read-modify-write for the
  changes to rxctrl on AX88179A/AX88279".

--

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This commit sets AX_RX_CTL_DROPCRCERR only for AX88279 in ax88179a_reset().
For AX88179A-class chips, ax88179_set_multicast() now does a
read-modify-write of the cached data->rxctl value instead of rebuilding it.
The older AX88179 keeps its previous behaviour.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..8b9fafb7139a4 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,11 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
>  	struct usbnet *dev = netdev_priv(net);
>  	u8 *m_filter = ((u8 *)dev->data);
>  	struct ax88179_data *data;
> -	u16 rxctl = 0;
> +	u16 rxctl;
>  
>  	data = dev->driver_priv;
>  
> -	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	if (data->chip_version >= AX_VERSION_AX88179A) {
> +		rxctl = READ_ONCE(data->rxctl);

[Severity: Medium]
Could this leave the receiver stopped if AX88179A-class silicon gets bound by
the legacy ax88179_178a.c driver?

ax88179_set_multicast() is the .ndo_set_rx_mode for both ax88179_178a.c and
ax88179a_devices.c. The new branch is chosen by chip_version, not by which
driver owns the device. Only ax88179a_reset() puts START/AB/AP into
data->rxctl.

In the legacy driver, ax88179_bind() allocates ax179_data with
kzalloc_obj(), so rxctl starts at 0. It also reads chip_version from the
hardware without rejecting AX88179A-class values:

drivers/net/usb/ax88179_178a.c:ax88179_bind() {
    ...
	ax179_data->chip_version = (ax179_data->chip_version & 0xf0) >> 4;
    ...
}

The legacy ax88179_reset() then writes AX_RX_CTL from a local variable and
never updates the cache:

	*tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);

So after usbnet_open()->ax88179_reset(), the call
__dev_open()->dev_set_rx_mode()->ax88179_set_multicast() would build rxctl
from 0. It would end up with only IPE (ip_align is 1 in the legacy bind)
plus the PRO/AMALL/AM bits, and without AX_RX_CTL_START or AX_RX_CTL_AB.
ax88179_write_cmd_async() then writes that value to AX_RX_CTL.

ax88179_link_reset() then writes the same cache back on every link change:

		ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2,
				  &ax179_data->rxctl);

The catch-all USB_DEVICE_AND_INTERFACE_INFO(0x0b95, 0x1790, 0xff, 0xff, 0)
entry and the OEM VID/PID entries in products[] all go to the legacy
ax88179_bind() without a silicon check. It isn't clear whether such
hardware exists. Before this patch, though, the function always started
from AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR, whatever the
chip version.

The later patch in the series ("net: usb: ax88179: Support NETIF_F_RXFCS
and NETIF_F_RXALL on AX88179A") keeps the chip_version-keyed branch. It
also does not set rxctl in the legacy reset, and the deferred
ax88179_deferred_multicast_write() writes the same cached value. So this
still looks reachable at the end of the series.

Would it be safer to key the read-modify-write on the driver, or on a flag
set by ax88179a_bind()? Another option is to have the legacy
ax88179_reset() fill in ax179_data->rxctl.

> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);

[Severity: Low]
This isn't a bug, but the commit message only says:

    Use read-modify-write for the changes to rxctrl on AX88179A/AX88279.

That line doesn't mention that the programmed RX filter changes on these
chips.

Before this patch, the first ndo_set_rx_mode call rebuilt rxctl from
START | AB | DROPCRCERR. That cleared the AX_RX_CTL_AP bit that
ax88179a_reset() sets:

	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;

With this mask, AX_RX_CTL_AP, and any other bit ax88179a_reset() leaves in
the cache, now stays set across every ax88179_set_multicast() call.

At this point in the series DROPCRCERR is masked out and added back only for
AX88279. So the main effect of the read-modify-write here is to keep
START/AB/AP.

Since this patch carries a Fixes: tag and may be backported to stable, could
the commit message mention that AX_RX_CTL_AP is now kept, and why?

> +		if (data->chip_version == AX_VERSION_AX88279)
> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}
>  	if (data->ip_align)
>  		rxctl |= AX_RX_CTL_IPE;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-fcs-v8-0-ff94e9fd3421%40birger-koblitz.de
