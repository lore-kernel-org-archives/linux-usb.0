Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747520;
	b=zanhHRUHfs/FclXBvZSXvpCaxBvtgGoD95jPJYTKA7rYI9wEF/f5Leg5k+jjVZkkHKKE
	 vX8yYfxzM/bctk3AvBImlrxTlWm3DWOa/5G3wjM+wcdbbVpb8tzG+qYlbf9m1QpSavd5Z
	 YR9UP1uPbFW7MiuLyP8Hw4n088iKed+3UOC0E1rD4o7q/vZNOVZC5+/DaekrUZF2MWiW1
	 jETGZB4R79SktPcUlxyk5am7qaaezwPd48qWH+BqD3iXDvYgoGJN20WU8izfzE5F69g6e
	 /gt2BQxPe9/+UyNxUVwEA4wSocMVZHeGs+ajZXUH8+I7u1+eundeg6xgHEPuy3TDyww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747520;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2Hen7tENmLM1vvPVqEOgC9vlskgWta5i8uDkFEU4/+c=;
	b=u8LlMbv5tcA0yb9EhnylCHRnYxwvAggE5apM/o1jA0wVyxMSWn7rZ7sX2HoroLySVJjn
	 F90crKcNRD+aPzAhZf2vhny0n0mQ2tPFAVBT1O9Dfrl7FEu7jSzG7GpNDj/0BfMA/HdaF
	 ZzT0dY5krljKpisdWfo79xQFDavGbEdAdkwT01qZpqyGmfLXBV/dnSgA6SHlgUEY7SWO4
	 4b6S1OkiPL91V9bd1aWeRbhoNUs7VfSIR7cY00yFCzMhNNOgVycI567OJY2aAwIs5hX2u
	 KyAqn6fIFgf5cXsyv8+n79AJRjMoG+XKMEeg0V+4ClRNZLKAYgtvbiodGxQdMQy/y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0LhCClj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEA5606A31A;
	Sun, 20 Dec 2026 06:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0LhCClj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22A61F000D9;
	Sun, 20 Dec 2026 06:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747520;
	bh=2Hen7tENmLM1vvPVqEOgC9vlskgWta5i8uDkFEU4/+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P0LhCClj9dDf7SmVl8PY6u9NBOPQgRbKiTpGV1pYc2veQwMIAMK5AkveAEZSUsYA+
	 mV+cAbE5IHuBp69FycG3V++RJdZaueRxCbvpkkmWtx4pj6tyg9NSa7T7pIrwtBZldv
	 8W2YoZcJj67fZCCORQHz8t5pCfoSla9Qrw+AsS2oBntfslZ5jzsb9BWlBPUYuDe+Rg
	 6MgKP+nwxUa/gih3gCg3+oPVACLRwPvka0qR2h9zuPZc0wQwY/ENktJKZMxuaSuKZo
	 HyD+U8rD+ZouOZxcA5rnMG+fWQeBk7w7HNxJagHujr9/rMWu1ByRe6OKFyw/6XZoOP
	 FYL6K8S9fgctA==
Subject: Re: [PATCH net-next v7 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Sun, 20 Dec 2026 06:18:39 +0000
Message-ID: <179774751921.3147.10068664386335988781@kernel.org>
In-Reply-To: <20261216-fcs-v7-1-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-1-a6a4e379126a@birger-koblitz.de>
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

- [Medium] ax88179_set_multicast()
  (drivers/net/usb/ax88179_lib.c:359-367) is shared by both drivers: it…
- [Low] In this Fixes-tagged patch, ax88179_set_multicast()
  (drivers/net/usb/ax88179_lib.c:359-364) no longer rebuilds rxctl from…

--

net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent

This patch sets AX_RX_CTL_DROPCRCERR only on AX88279. That flag makes the
MAC leave the FCS attached to frames sent to the host. On AX88179A and
AX88772D it is no longer set, and ax88179_set_multicast() now does a
read-modify-write of the data->rxctl shadow on chips with chip_version >=
AX_VERSION_AX88179A.

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 821ee9cd8ded1..8b9fafb7139a4 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -352,11 +352,19 @@ void ax88179_set_multicast(struct net_device *net)

[ ... ]

>  	data = dev->driver_priv;
>  
> -	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	if (data->chip_version >= AX_VERSION_AX88179A) {
> +		rxctl = READ_ONCE(data->rxctl);
> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);

[Severity: Medium]
The legacy ax88179_178a.c driver also uses ax88179_set_multicast() as its
ndo_set_rx_mode. Can this branch run there on a shadow that was never
initialised?

The legacy driver never writes data->rxctl. ax88179_bind() allocates
ax179_data with kzalloc_obj(), so rxctl starts at 0. ax88179_reset() then
programs AX_RX_CTL from a local buffer:

drivers/net/usb/ax88179_178a.c:ax88179_reset() {
    ...
	*tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);
    ...
}

ax88179_bind() also stores whatever AX_CHIP_STATUS reports, without
checking it:

	ax179_data->chip_version = (ax179_data->chip_version & 0xf0) >> 4;

The legacy ID table also has a catch-all 0x0b95:0x1790 entry and some
third-party VID/PIDs.

Suppose one of those devices reports chip_version >= AX_VERSION_AX88179A.
On open the sequence would be:

usbnet_open()->ax88179_reset()          /* shadow stays 0 */
__dev_open()->dev_set_rx_mode()->ax88179_set_multicast()
    rxctl = READ_ONCE(data->rxctl);     /* 0 */
    ...
    WRITE_ONCE(data->rxctl, rxctl);     /* no START, no AB */

ax88179_deferred_multicast_write() then writes that value to AX_RX_CTL.
ax88179_link_reset() writes it again from &ax179_data->rxctl.

Would RX ever start on such a device?

I couldn't confirm that shipped hardware matching a legacy ID entry
reports such a chip_version, but nothing in ax88179_bind() rules it out.
Before this patch the helper always started from AX_RX_CTL_START |
AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR, so this could not happen. The same
chip_version check is still there after the later patch in this series.

Could the read-modify-write depend on the driver, or on whether the shadow
was initialised, rather than on chip_version?

[Severity: Low]
Is the change to AX_RX_CTL_AP intended here?

The mask clears only IPE, DROPCRCERR, PRO, AMALL and AM. START, AB and AP
are kept from the value that ax88179a_reset() stores in the shadow:

	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;

Before this patch, the first ndo_set_rx_mode call after open rebuilt
rxctl as START | AB | DROPCRCERR plus the filter bits, which cleared AP.
With this patch AP stays set for the life of the interface on AX88179A,
AX88772D and AX88279. It is also still set at the end of the series.

The commit message only says:

    Use read-modify-write for the changes to rxctrl on AX88179A/AX88279.

The FCS fix itself doesn't seem to need the read-modify-write. Starting
from START | AB and adding DROPCRCERR only on AX88279 would be enough. The
read-modify-write looks more like groundwork for the next patch, "net:
usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A".

This patch has a Fixes: tag and will likely be backported. Could the AP
change be split out, or at least described in the commit message?

> +		if (data->chip_version == AX_VERSION_AX88279)
> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> +	} else {
> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-fcs-v7-0-a6a4e379126a%40birger-koblitz.de
