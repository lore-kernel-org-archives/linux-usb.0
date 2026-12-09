Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839689;
	b=oXVIbPb4YqK3e9ht9hKxCvpc5nTwB7xXxQXnc+HvyZAhLcvwIpJVDCzeMfR7SrX7pAjc
	 hxGUBs7fSQg7Z7RJuJQQtko2pgDcfvntLaIlmvsaCS7RsLEuZYWBVUf10WGQNzuw4OxAF
	 1sSr54TsM25gEQpVJ+Ittx/fUolbl3XEBdR409sAO0v3zNBSWSPSohrKSbh5eUMj4wUB8
	 FWIzULaYZuUfIAUSp741RQkKTaS0mcsAQm/SbNMfuUpQzApGWsJDB2h17wT6VEvjPrmrk
	 uG2Jfnu+BloZVCY9ku6NQ4t18+G9upMyBsEZB+brcV4GZrAymRPwuLdj/XL1kpYkWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839689;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Wk+ggmPVFHyGLgxVb9m0LT8LLi/aEmV9mjVirMdV+Nc=;
	b=Te2ASUrahKYfYezcIs2ar7qcV2cKutLiv+tW81Zi5xtTQEnVzLbv+allH6lg4miJQT5r
	 0n0gxY8ot93Z4q5HbLf/QayhToQUufMSGHPcAWIv17LJKgo2meVw6ifO1zrGrhnn36+Y2
	 dnB00Q/KMfbtIVizDnk2/IRBJsXiTlhvpybzwZv7vO4P4v7pJOEQOaBp2CfxvWiYdhepS
	 V0wirTyU2G9yqBF303sIweFJBuHiC1s2KTLq8K6qNBLr38JR4m91eD+7zf1jW/oHrOqaO
	 Ns1d3EU3Q/a5LjKxoaPp14eeby1ckTBNdCkTiYRKumRZPnkgzXvzYrNLuD4BH5ks35g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnzjt77H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00B4606A334;
	Wed,  9 Dec 2026 18:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnzjt77H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B923E1F0092B;
	Wed,  9 Dec 2026 18:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839689;
	bh=Wk+ggmPVFHyGLgxVb9m0LT8LLi/aEmV9mjVirMdV+Nc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lnzjt77H2igo/IIZMY1FhTQpiHDjzuYahIZUGad39zBkbMP04RteDPDNWuQbzl36E
	 E5u9Tgn8XvvcX/oen4Mc4bs5fB8cpfSGOLICRHKMb/75UqdbonNHxBsv50kpHHQex7
	 WJxdBV+pKck4SiZdeILYaHODejMaHB6cuBWnrpRDHDqwOaZ9ZBtpvx5kDuIIg9xbrx
	 ujolOGdTLejNTXffGjvYU0TqcdfA/E0oMGDSvz3fB6STwD+NXIy9T+jCVkol9t/5L2
	 tOuDZ+Ki+h4NjWGw3HlVwebvJivZ1TiRbO7aVWXuPeGVP0jPFrYJxXt8BJ8iMFK8xw
	 Ke6jxLgvt3ltw==
Subject: Re: [PATCH net-next v5 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Wed, 09 Dec 2026 18:08:08 +0000
Message-ID: <179683968830.3148.2390797177112302831@kernel.org>
In-Reply-To: <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
References: <20261206-fcs-v5-1-b84878a684f2@birger-koblitz.de>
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

- [Medium] ax88179_set_multicast() in drivers/net/usb/ax88179_lib.c now
  decides whether to read-modify-write data->rxctl from the chip…
- [Low] The switch to read-modify-write in ax88179_set_multicast()
  (drivers/net/usb/ax88179_lib.c) for chip_version >=…

--

net: usb: ax88179: Make receiving FCS on AX88179A configurable

This patch lets the NETIF_F_RXFCS and NETIF_F_RXALL features control
whether the FCS is kept on received frames on AX88179A-family chips.
AX_RX_CTL_DROPCRCERR stays set on AX88279. On AX88179A and later,
ax88179_set_multicast() now does a read-modify-write of data->rxctl.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..b57d5be56ecec 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,14 +352,23 @@ void ax88179_set_multicast(struct net_device *net)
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
Can this branch clear AX_RX_CTL_START on a device that was bound through
the legacy ax88179_178a.c path?

The condition depends on the chip revision read from hardware, but only
ax88179a_reset() stores a starting value in data->rxctl. The legacy
ax88179_bind() takes chip_version directly from AX_CHIP_STATUS and does
not check it:

    ax179_data->chip_version = (ax179_data->chip_version & 0xf0) >> 4;

The legacy ax88179_reset() writes AX_RX_CTL from a temporary, so
ax179_data->rxctl stays 0 from the allocation:

    *tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
             AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
    ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);

An AX88179A, AX88772D or AX88279 chip could bind through a legacy
driver_info. That covers any 0b95:1790 device whose bcdDevice is not
exactly 0x0200, 0x0300 or 0x0400, and the third-party VID/PID entries.

In that case, ax88179_set_multicast() reads rxctl == 0 when the
interface comes up. It then sets only IPE and PRO/AMALL/AM. START, AB
and DROPCRCERR are lost, and the result is stored and written out:

    WRITE_ONCE(data->rxctl, rxctl);
    ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
                            2, 2, &data->rxctl);

ax88179_link_reset() then writes the same value back on every link-up:

    ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2,
                      &ax179_data->rxctl);

Would reception stay disabled on such a device? Before this patch, the
legacy path always built START | AB | DROPCRCERR from scratch, whatever
the chip revision.

I could not confirm that a shipping product actually puts an
AX88179A-family chip behind one of the legacy IDs. The follow-up patch
"net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A"
keeps the same chip_version check.

Could the read-modify-write depend on the driver path instead, for
example on whether ax88179a_reset() has set data->rxctl, rather than on
the hardware revision alone?

> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);

[Severity: Low]
This mask does not include AX_RX_CTL_AP. ax88179a_reset() sets
START | AP | AMALL | AB.

Before this patch, the first ndo_set_rx_mode call rebuilt rxctl from
START | AB | DROPCRCERR, so AP was cleared during normal operation. With
the read-modify-write, AP now stays set on AX88179A, AX88772D and
AX88279 across all rx_mode updates.

Is this change in RX address filtering intended? The commit message only
says:

  "Use read-modify-write for the changes to rxctrl on AX88179A/AX88279."

Since the patch carries a Fixes tag, could the commit message mention or
explain the change in AP behaviour? The follow-up patch in the series
does not change this mask.

> +		if (data->chip_version == AX_VERSION_AX88279)
> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-fcs-v5-0-b84878a684f2%40birger-koblitz.de
