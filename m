Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086790;
	b=CmwJdwnkSl+bwsL61zdussHPb4UGg9XM1dj23qWnoyBe3AoRm9yY2KiJ4HiCieqLfRZ6
	 wlE7ve6xoDDJ4Q+wCTjrFQmCEPeJ9XoOz2YAYTCSVUTMmFq6I4icfP9ffF3IuXz9TCMHI
	 H7KHI8GWWSSYbLoBLDviC80Eb4w3kErEIOA6bFtnRKSObu5LUWnGxt4b/JfSn3CHFAC7s
	 XvipUsA4H6Mm0ZY1rPfS4UeJDUUYXHCRbEOJ3/Vqw/ZlTOEWTxQllxrik1VsBcVY4PilE
	 GzdJ3IfzimYGA1kLN1tPzWqPIZp0Jg2nI8gN8XMw7TqbhpF5F/glyYl4oXxb88MOehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086790;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1CQ0CN2uCK/RwsWH8PLZJMwOuXzOtQvpMAKjRkaPwRQ=;
	b=F/uHRj7Zbyrkf+kzsiQfTreQm4139AoUKR36U0QTXJSAhZasMH0k0NNbJZEAJu2KOKHp
	 xak+y6Tl8gb9v/lnBjDnkKRvyNFiZaU6bLnsfTCczTesuE9ry+0YM8bNAYUfTWwf1v3Hu
	 nVlmOUOf6UW2wvN7TfZbPTliOnFNawM/cWqs0LDwgJ53idIRGumM8e0XE4iVf3lL2dHPX
	 gpS3prnoKaAkr1phZQ8O96gmY0NOWRkDWva31yz3LgbEV5fG7A1bS3IcjVGS2S7wmW6+e
	 HNMkm5+SXJD1r6yMYB6Dm4nyJGKeTVgmJ3RMbHwBwOrQeGDmJ7TXr/UFST0drOVzDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp99QfUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADC3606A31A;
	Thu, 24 Dec 2026 04:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp99QfUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B601F000D9;
	Thu, 24 Dec 2026 04:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798086790;
	bh=1CQ0CN2uCK/RwsWH8PLZJMwOuXzOtQvpMAKjRkaPwRQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cp99QfUfc17cEjW7ZinA8tjeyU4iU2fbTLnKogs7c8sXwAEUgk0BBY2Hca9N0a5ie
	 YXX1RfSZEOleAvAIBDRqOssr+yFZLoNb22SHwUvlbO7wqvqlOq44k5bL/oazctUEfG
	 yB4xaJbUzmZcDJdLio6ItLNFu8ymGhpf10ko8Ma6qy3DIYbli6rrnUHH9EuvtPBr3B
	 j36JrMvNUHE3GKt/uKuO8/id8LRhxkpC6lHClmYGvl9zAMZw4bk+wXTVmAtlkBP31p
	 4xISGJFPcB9VlHQla02vbnOSzdqb5Xg90VDNICasDrudSjueeBx58FZbfb4edQdntV
	 afsUS8OCbnXBw==
Subject:
 Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed
From: netdev-bot+sashiko@kernel.org
To: krzysiek.sokolowski@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 04:33:09 +0000
Message-ID: <179808678947.179043.17110703851828288771@kernel.org>
In-Reply-To: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch makes rx_buf_sz depend on USB speed only for
  RTL_VER_10/11 (RTL8156) and RTL_VER_12/13/15 (RTL8156B).

--

r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed

The patch changes rtl_ops_init() so that the RTL8156 (RTL_VER_10/11) and
RTL8156B (RTL_VER_12/13/15) use a 32 KiB rx aggregation buffer when the
device is attached below SuperSpeed. At SuperSpeed they keep 48 KiB. The
goal is to avoid the order-4 allocation in rtl8152_open(), which can fail
on small, fragmented systems.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf3..6409b6be9c2c8 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -9826,7 +9829,10 @@ static int rtl_ops_init(struct r8152 *tp)
>  		ops->hw_phy_cfg		= r8156b_hw_phy_cfg;
>  		ops->autosuspend_en	= rtl8156_runtime_enable;
>  		ops->change_mtu		= rtl8156_change_mtu;
> -		tp->rx_buf_sz		= 48 * 1024;
> +		if (tp->udev->speed < USB_SPEED_SUPER)
> +			tp->rx_buf_sz	= 32 * 1024;
> +		else
> +			tp->rx_buf_sz	= 48 * 1024;
>  		r8152_desc_init(tp);
>  		break;
>

[Severity: Medium]
Should the RTL_VER_17 (RTL8159) case in rtl_ops_init() get the same
treatment? It still sets 48 KiB at every USB speed:

drivers/net/usb/r8152.c:rtl_ops_init() {
    ...
	case RTL_VER_17:
	...
		ops->change_mtu		= rtl8156_change_mtu;
		tp->rx_buf_sz		= 48 * 1024;
    ...
}

RTL_VER_17 uses the same r8156 ops as the chips patched here
(r8156_init, rtl8156_enable, rtl8156_up, rtl8156_down and
rtl8156_change_mtu). RTL_VER_16 already uses 32 KiB. After this patch,
RTL_VER_17 is the only chip that still uses a 48 KiB buffer below
SuperSpeed.

Behind an EHCI-only host it still goes through this path:

rtl8152_open()->alloc_all_mem()->alloc_rx_agg()
    alloc_pages(mflags | __GFP_COMP | __GFP_NOWARN, get_order(48K))

That is an order-4 allocation. If any of the RTL8152_MAX_RX allocations
fails, alloc_all_mem() jumps to err1 and open fails with -ENOMEM. That is
the same failure the commit message describes.

The commit's reasoning seems to apply to this chip too. Its max_mtu is
also size_to_mtu(16 * 1024), and r8153_set_rx_early_size() already
handles RTL_VER_17, so a 32 KiB buffer would still give a positive early
size.

If RTL_VER_17 is left out on purpose, could the commit message say why?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-main-v1-1-bf62a9f34be7%40gmail.com
