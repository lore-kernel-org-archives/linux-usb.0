Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065601;
	b=ALZYi+91OuIlfnBA78G/XxMRm+f+ODbiajrNnGnvR5q2WapL0m3L3frKBL6wZWB2UENX
	 s+iEVrneQU3JSxKxVhhpaWhL5xtIGo6zJh8i467rKwHmic4k+Wm0xTB5S2W68OtSAHb6K
	 TuQUyQW8qwlL/T1si07hOgI3khdrajn7fCKv5T+Q+fCXWgLCm/SR3fPuQm49Bi3IA8757
	 ZnbmGetyKxNizP7vHtidMDrxfyO3xcnn8IGtrjXJ7cNjQooDgyOHWgGtM4OfB+6DF53pp
	 9uEC+YuiXpMLbQc6m5S4AqV2nxZi8LcIEW6Tz/37lSOo2qSlmeJh1AYfN9qJLoU+bvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065601;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BVB1cEF4xbhR0GYYiByOxzUCLPWYpmgprvzI0DCvddM=;
	b=Z9LP5SQiwFqWLzJuugOA+oY7znXjluzZdcFF8yxQ5bRaltvciIaeHNt4N6hYCDdnShUs
	 wluLsIiQHv2wGz6aQthgYdeqX+UVBfG6gQjpuN2Gg/C3I3RG3XFQ9abUyklEMOWALaXH2
	 aspzk33niD1dbKF3AKjd541o4TcZ3ISy5FrSMKNJ2JjqXisDE275xsaNWLq/zGYRqu0Nd
	 TxUPJwYVLp8ANnoLujU9naKxWptJY9uAPRDGhaDQkuN6nubK72dtJQJh7KBYxIaPDPvUf
	 16v8Faq7UBPgAMNx7MaOKOVfbG0iBUH0UpeaicN8O4/YdO4u3sSSVpyGTPQvKlH2L9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxFNxuj9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1ED606A31D;
	Sat, 12 Dec 2026 08:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxFNxuj9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DD71F01562;
	Sat, 12 Dec 2026 08:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065600;
	bh=BVB1cEF4xbhR0GYYiByOxzUCLPWYpmgprvzI0DCvddM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oxFNxuj9m3pVuj3ha8SkzO7sEfLxdL6XxsE+A7Id1dKAvW9a3mbbfDrVahds703WR
	 4T8YaGi/WpmOIRQDuyNhsztgzdoVzppS9TfoP/pWwKHaX+fREKm+szXBopepVB/UE5
	 8S1U7OqOAf2hYIP1ZcB3Q1NIymmjo3aHlf1iM49avQpYtmglPi7WhWNVdyHd90qVEo
	 OWpUpaqSBY5EUJSHWxi3FrtGQVM8b2cBOJnQU4Jjp+Rg4PYGcZgcsyGDa11HwOfbKp
	 C371YDQqhob40AlLyqQpK69uG4f07fecEYnkfmZaP89dT5jUBdpwXJeloXGO2Thqag
	 7QXAs4Zhcj4ig==
Subject: Re: [PATCH net-next v11 01/12] r8152: fix
 RTL8156/RTL8156B/RTL8157/RTL8159 up and down settings
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:19 +0000
Message-ID: <179706559962.3148.8393300437054361508@kernel.org>
In-Reply-To: <20261208072343.2411-2-nic_swsd@realtek.com>
References: <20261208072343.2411-2-nic_swsd@realtek.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch carries three Fixes: tags (195aae321c82 from 2021,
  fd3c7d080df5 and ad2a55b63b41 from 2026), so it will be picked for…

--

r8152: fix RTL8156/RTL8156B/RTL8157/RTL8159 up and down settings

This commit changes the register settings in the shared rtl8156_up() and
rtl8156_down() paths for the RTL8156, RTL8156B, RTL8157 and RTL8159 chips.
It removes or changes the version gates on PLA_RCR1 BIT(3),
USB_SPEED_OPTION and PLA_MCU_SPDWN_EN, and adds Clear_SDR setup. It also
sets ALDPS_PROXY_MODE and DIS_MCU_CLROOB on OOB entry, and uses different
OOB RMS/MTPS values for RTL8157/RTL8159.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 4815235e8e730..d00cc911ae135 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -6820,8 +6820,7 @@ static void rtl8156_up(struct r8152 *tp)
>  
>  	ocp_byte_clr_bits(tp, MCU_TYPE_PLA, PLA_OOB_CTRL, NOW_IS_OOB);
>  
> -	if (tp->version >= RTL_VER_16)
> -		ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_RCR1, BIT(3));
> +	ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_RCR1, BIT(3));
>  
>  	ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_SFF_STS_7, MCU_BORW_EN);
>  

[ ... ]

> @@ -6860,6 +6860,23 @@ static void rtl8156_up(struct r8152 *tp)
>  	if (tp->version < RTL_VER_16)
>  		r8153_u2p3en(tp, true);
>  
> +	switch (tp->version) {
> +	case RTL_VER_13:
> +	case RTL_VER_15:
> +		/* Enable Clear_SDR */
> +		ocp_word_set_bits(tp, MCU_TYPE_USB, 0xd3ca, BIT(15));
> +		break;
> +	case RTL_VER_16:
> +	case RTL_VER_17:
> +		/* Enable Clear_SDR */
> +		ocp_byte_set_bits(tp, MCU_TYPE_USB, 0xd378, BIT(7));
> +		/* Clear SDR bit */
> +		ocp_word_clr_bits(tp, MCU_TYPE_USB, 0xcd06, BIT(15));
> +		break;
> +	default:
> +		break;
> +	}

[Severity: Low]
This isn't a bug, but could this patch be split up by chip generation?

The commit carries these tags, so it will be picked up for stable:

    Fixes: 195aae321c82 ("r8152: support new chips")
    Fixes: fd3c7d080df5 ("r8152: Add support for the RTL8157 hardware")
    Fixes: ad2a55b63b41 ("r8152: Add support for the RTL8159 chip")

The RTL8156/RTL8156B parts don't look like they can apply to trees older
than fd3c7d080df5. At fd3c7d080df5^:

  - RTL_VER_16 does not exist.
  - rtl8156_up() already clears USB_SPEED_OPTION RG_PWRDN_EN |
    ALL_SPEED_OFF unconditionally.
  - rtl8156_up() has no PLA_RCR1 BIT(3) clear at all.

Both gates edited here, "tp->version >= RTL_VER_16" for PLA_RCR1 and
"tp->version < RTL_VER_16" for USB_SPEED_OPTION, came in with
fd3c7d080df5.

The new switch statements in rtl8156_up() and rtl8156_down() use
case RTL_VER_16 and case RTL_VER_17 labels, so they would not compile on
those older trees.

That means the changes that matter to existing RTL8156/RTL8156B adapters
would need a manual backport:

  - the PLA_RCR1 BIT(3) clear
  - the 0xd3ca BIT(15) Clear_SDR on RTL_VER_13/15
  - ALDPS_PROXY_MODE and DIS_MCU_CLROOB on OOB entry in rtl8156_down()

The commit message also only says:

    Several settings the datasheet requires for these chips were either
    missing or gated on the wrong version range

What goes wrong without each setting? For example, does WoL/OOB wake fail,
is the link lost after ifdown/ifup, or is it a power state problem? Without
that, it's hard for backporters to judge whether the 195aae321c82 Fixes tag
is worth a backport.

This entry also reads more like a cleanup than a fix:

    - PLA_MCU_SPDWN_EN is not used by RTL8157/RTL8159, so stop managing
      it on up/down for them.

Would it work to have one RTL8156/RTL8156B patch with Fixes: 195aae321c82
and a separate RTL8157/RTL8159 patch with their own Fixes tags, each
stating the failure users would see?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
