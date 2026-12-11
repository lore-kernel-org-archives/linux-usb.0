Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953906;
	b=pkjl+Fjr0lojiH1ZO2/OwMAGP5vur2HeB7vib75vXOpBXjMmOvpPR5HHiCFyb2MC+lhx
	 V+MCeuag/Ah/Ua18zaUDQajbhKdsPxoJoiljJiIqRNGe53yrQhMHy+Ap9/klYU4FE7nxu
	 1LDmBCNcZuMFRqqhsvY5gbklLlGO7YurqhFOZQxaI18etyyyhrezAyCUbNvhBYC2HCs7p
	 z2V4iyxTs5qnTnmZv68R4U3zipA6A01EX5q1K7wGBSvHaUvRxCXnrPP//+W7BHXZhvphH
	 MFpJCFR0Z2qJri67nTTuzojAyMAQ8JNuw8kzViQ4MCV53JcACQyrZo9R1jMWvaFyMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953906;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TUns6EXlLDJ16Fks0TvzNasbnEJnYFmuxK9MWTyj4eo=;
	b=3mkf2GWrNdXNEQxUNV85NT6bqBQZ8Jvm0JhlhwWFTZUhHO6LHFCsIt2lwWMyEgH3/S89
	 g6yn1UppvaKcjt8u+1bjJyEsOWM7iIDR0jyDyOfYYMJnaPCcp1uv6iOesGokdLTdjmLbP
	 IaxKCbVxV6iE+HaqA7MLHCt5IEgRKFUHd6tGZFPqIEZdAHa1Sq0IPA1SA7jCfyU5DJ0G/
	 hajZM7RUbG5OIOht1tTJRPwpwfA7OaXt19oTHcO/VaUefQ1e13rEjfWvojU52BDvgF/Ol
	 pu5/ENSfKy2V1nw7t8AjhKSwUrR+Ura40l4c/fih6zApS0+WRIPgu+Vs/euSNMQAwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WV6KDbRt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B30A606A327;
	Fri, 11 Dec 2026 01:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WV6KDbRt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736CD1F00A04;
	Fri, 11 Dec 2026 01:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953906;
	bh=TUns6EXlLDJ16Fks0TvzNasbnEJnYFmuxK9MWTyj4eo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WV6KDbRtJzIEhQJ92hfXdmL9zknEXpZvomuGGFXKko8IrMV4Kj5Ea3e2TGRRHcdrb
	 rpQowBe6v7B17+mZaiZekpwN57N/sWGXXKbTKZo+M34AfOWxVWQS5jmd+PO8sv4w1w
	 cQxHqzXc0me2g6vLlRYVqxoiP2ttUCmC+uCSfTk55rUMEInZaB31nyYpz76zigxq42
	 m+IvHkX+8WIdaKIlSdiBdWgAtVXCHrNqTtReE/incanJ9keHPga3UZs+nm8v17s9wt
	 +YxmqgbW4sgRzKKEQrff4xAfYG7ACSutQNSgLueANRk1wDXxWGS/T+3cQ6lIMO/G5U
	 76cewVReiSDKA==
Subject: Re: [PATCH net-next v6 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Fri, 11 Dec 2026 01:51:44 +0000
Message-ID: <179695390497.3148.8583000220786810342@kernel.org>
In-Reply-To: <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
References: <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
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

- [Medium] The new read-modify-write branch in ax88179_set_multicast()
  (drivers/net/usb/ax88179_lib.c:359-367) is chosen only by the chip…
- [Low] This Fixes-tagged patch includes a second behaviour change that
  the commit message does not explain.

--

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This patch stops setting AX_RX_CTL_DROPCRCERR on AX88179A/AX88772D. On
those chips the flag makes the MAC leave the FCS attached to received
frames. The flag stays set on AX88179 and AX88279.

The patch also makes ax88179_set_multicast() read-modify-write the cached
rxctl value on AX88179A-family chips.

> Use read-modify-write for the changes to rxctrl on AX88179A/AX88279.

[Severity: Low]
Could the commit message say more about why the read-modify-write is part
of this fix?

The clear mask in ax88179_set_multicast() includes AX_RX_CTL_DROPCRCERR.
So the RMW does not change FCS handling in this patch. It looks like
groundwork for the later "net: usb: ax88179: Support NETIF_F_RXFCS and
NETIF_F_RXALL on AX88179A" commit.

The RMW does change the RX filter bits, though. ax88179a_reset() sets
AX_RX_CTL_AP:

    rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;

Before this patch, the first ndo_set_rx_mode call after open cleared
AX_RX_CTL_AP. With the RMW, the bit now stays set through every rx-mode
update on AX88179A/AX88772D/AX88279. Is that intended? If so, could the
message mention it?

The message also doesn't state the user-visible symptom being fixed.
ax88179a_rx_fixup() copies pkt_len bytes and never trims an FCS. So since
7d573278f9a5, every frame on AX88179A/AX88772D has reached the stack with
4 trailing FCS bytes.

Since this carries a Fixes: tag, would stating the symptom help stable
backporters decide whether the RMW hunk belongs in the fix?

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
> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);

[Severity: Medium]
Can this branch run while data->rxctl is still 0?

ax88179_set_multicast() is also the ndo_set_rx_mode of the legacy driver
in ax88179_178a.c. Only ax88179a_reset() fills the rxctl cache.

This branch is chosen only by the chip version the hardware reports.
ax88179_bind() allocates driver_priv with kzalloc. It reads chip_version
from AX_CHIP_STATUS and does not reject AX88179A or AX88279:

drivers/net/usb/ax88179_178a.c:ax88179_bind() {
    ...
	ax179_data = kzalloc_obj(*ax179_data);
    ...
	ax179_data->chip_version = (ax179_data->chip_version & 0xf0) >> 4;
	ax179_data->is_ax88772d = 0;
	ax179_data->ip_align = 1;
    ...
}

ax88179_reset() then programs AX_RX_CTL from a local variable. It never
stores that value in ax179_data->rxctl:

drivers/net/usb/ax88179_178a.c:ax88179_reset() {
    ...
	*tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);
    ...
}

Suppose an AX88179A-family chip binds through a legacy products[] entry.
That could be a 0b95:1790 with a bcdDevice other than
0x0200/0x0300/0x0400, or a third-party ID such as Lenovo 17ef:304b.

In that case, this path builds rxctl from AX_RX_CTL_IPE plus possibly
PRO/AMALL/AM:

dev_open()->dev_set_rx_mode()->ax88179_set_multicast()

Both AX_RX_CTL_START and AX_RX_CTL_AB are cleared.

That value is cached and written to the MAC. ax88179_link_reset() writes
it again on every link change:

	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2,
			  &ax179_data->rxctl);

Wouldn't that leave RX stopped on such an adapter? Before this patch, the
function always started from START|AB|DROPCRCERR, whatever the chip
version.

It isn't clear whether shipping hardware actually enumerates through a
legacy-routed ID.

This also seems to persist to the end of the series. "net: usb: ax88179:
Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A" adds rx_ctl_lock and
the deferred work to the legacy bind, but still never sets rxctl. The
deferred work writes READ_ONCE(data->rxctl) as-is.

> +		if (data->chip_version == AX_VERSION_AX88279)
> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-fcs-v6-0-373023f21361%40birger-koblitz.de
