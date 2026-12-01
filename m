Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107561;
	b=SaQJAj+40tlAVgAsqCvvCtjEN84etWazFY/2c2W0LR5BX0WPZJG2uUUxtdw8N/KrTeYG
	 sSPDyGKvC1xqJw1IiZ/hiGta4yc1mxrOfxBT5Q/VZuPu0ihk/041QFrGI08sPHOom8vBC
	 bt+T1XpcQ2XCTAEeSjA9T7Ax6tRCT67ixvxKRWTaopXjyasL8SuxcX/2egtyZTgEWbOzI
	 0s8r4n2PrXKO/tUWLvees7t2SDTUB2NuLTNYv96/P3dR76OkknCpoxO7/aEOhDdtKJ/bA
	 B2r1iH12dnviTZQu3mT/ws6xjC5hIICtAMruD6SfrLf5LvevCz+oAHn59gIg7X6KK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107561;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LksaI8OQABOXQu0EvX/MT1N4REPXHQTmDjvsG5lTpL0=;
	b=SLCD4FzHJ52OaGyQv/g8WXWACVYRrnzH+GoOyT4uiRLJQV+zeUAgKWk3aPxGg0LJXCIR
	 P/CdDcTFAY/caCg8WPmPjKtiKqBNibuIuRiPrMoy4uAqIzchpznZfjvrxjGmMtPlJ/boZ
	 5SADFq7Ucq5+aywutX3CWvWpJPnYb0fUes+6kG5m+2gDlxd/uijhL+cnh4R0koOsbBcy6
	 WScjWWTKUurjgJw3LTX8z7kI0RcVi3qGRTYhYDY+EszOUW7p5POWrkYTGF94ac9TwPHZ/
	 KzJHUWnXfeaBex5NEitVhUHtD9lgXXpRfVuBdc6x/332kl7eheyy6eMlB13yarourGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZFjzv/ui";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490F7606A31A;
	Tue,  1 Dec 2026 06:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFjzv/ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981F01F00893;
	Tue,  1 Dec 2026 06:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796107560;
	bh=LksaI8OQABOXQu0EvX/MT1N4REPXHQTmDjvsG5lTpL0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZFjzv/uii6LhgrJBvu0we2kNS5XYlGeErqDBaFlNM2OhmBbEdZcMSrE2DvQTHYjFl
	 RBl6fM3q6w9nejMC1X7SoChbmbFkGPUKSSiLkZZETOjyWdCrKzQkxRVKvhupZSwjg6
	 /sphgcOdT/l0GA997E8XP8FFg9A3ys6wFL5vi+q1+wW/tlq9xr37eTt63JZhXHTMKV
	 DAL8i/XoFdgjWmaMh40vooXiLBnktEX8SISJfPhsP/lkwHrGhkmRZF6WgYrnhupODo
	 JzvyO0PtSz+8Z/a6w7mS0QWHudAw/lH9yA1hdQuxmZAZeIuIpZSRoqx0pr6Jw/eyvl
	 vSDTctu6TajLA==
Subject: Re: [PATCH net-next v10 01/12] r8152: fix
 RTL8156/RTL8156B/RTL8157/RTL8159 up and down settings
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Tue, 01 Dec 2026 06:45:59 +0000
Message-ID: <179610755909.3146.3939644612327951020@kernel.org>
In-Reply-To: <20261130063123.2408-2-nic_swsd@realtek.com>
References: <20261130063123.2408-2-nic_swsd@realtek.com>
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

- [Low] The commit message of "r8152: fix
  RTL8156/RTL8156B/RTL8157/RTL8159 up and down settings" lists register…
- [Low] One patch bundles independent register fixes for different chip
  generations, tied to three Fixes: commits years apart, plus a cleanup.

--

r8152: fix RTL8156/RTL8156B/RTL8157/RTL8159 up and down settings

This patch changes the shared rtl8156_up() and rtl8156_down() paths to
apply several register settings from the datasheet to RTL8156, RTL8156B,
RTL8157 and RTL8159. It changes the version gating for PLA_RCR1,
USB_SPEED_OPTION and PLA_MCU_SPDWN_EN, and adds Clear_SDR setup. It also
sets ALDPS_PROXY_MODE and DIS_MCU_CLROOB on OOB entry and uses different
PLA_RMS/PLA_MTPS values for RTL8157/RTL8159.

> Several settings the datasheet requires for these chips were either
> missing or gated on the wrong version range in the shared
> rtl8156_up()/rtl8156_down():
>
> - PLA_RCR1 BIT(3) must be cleared on up for all of them. It was
>   cleared only for RTL_VER_16 and later, so RTL8156/RTL8156B never
>   reached it.

[ ... ]

> - Entering OOB needs PLA_BDC_CR's ALDPS_PROXY_MODE and PLA_OOB_CTRL's
>   DIS_MCU_CLROOB. Only r8152b_enter_oob() and r8153_enter_oob() set
>   them; the RTL8156 family down path set NOW_IS_OOB alone.

[ ... ]

> Fixes: 195aae321c82 ("r8152: support new chips")
> Fixes: fd3c7d080df5 ("r8152: Add support for the RTL8157 hardware")
> Fixes: ad2a55b63b41 ("r8152: Add support for the RTL8159 chip")

[Severity: Low]
This isn't a bug, but could the commit message say what users see when
these settings are missing?

Each bullet names a register bit or value that the datasheet requires.
None of them describes a failure, for example:

  - RX not working
  - WoL or OOB wake failing
  - the wrong link or USB speed after ifdown/ifup or suspend
  - a power-state problem

Because of the Fixes: 195aae321c82 tag, this patch will go to stable trees
back to 2021. It also changes behaviour on RTL8156/RTL8156B, which have
shipped for years:

  rtl8156_up() now clears PLA_RCR1 BIT(3) for RTL_VER_10 through
  RTL_VER_15.

  rtl8156_down() now sets ALDPS_PROXY_MODE and DIS_MCU_CLROOB on close
  and on system suspend, for every chip that uses this path.

Without a description of the symptom, how can maintainers and stable
backporters judge how urgent this is, or check that the fix works?

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 4815235e8e730..d00cc911ae135 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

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
Would it make sense to split this into one patch per chip generation?

This switch puts two fixes side by side:

  - the RTL8156B Clear_SDR setting (RTL_VER_13/RTL_VER_15), which goes
    back to 195aae321c82 from 2021
  - the RTL8157/RTL8159 setting (RTL_VER_16/RTL_VER_17), which goes back
    to fd3c7d080df5 and ad2a55b63b41 from 2026

RTL_VER_16 and RTL_VER_17 do not exist at 195aae321c82. The Fixes:
195aae321c82 tag sends this patch to exactly those older stable trees,
where it would not apply or build as is.

rtl8156_down() has the same mix. There, the new PLA_RMS 1526 and PLA_MTPS
10K values apply only to RTL_VER_16/RTL_VER_17.

The PLA_MCU_SPDWN_EN change in rtl8156_up() and rtl8156_down() has only
this justification:

  "PLA_MCU_SPDWN_EN is not used by RTL8157/RTL8159, so stop managing
  it on up/down for them."

No harm is stated, so it reads as a cleanup inside a fix tagged for
stable.

With one RTL8156/RTL8156B fix (Fixes: 195aae321c82) and one
RTL8157/RTL8159 fix (Fixes: fd3c7d080df5 and ad2a55b63b41), each could go
to the right trees and be bisected or reverted on its own.

A split would not remove all backport work. The baseline also uses the
ocp_word_set_bits()/ocp_word_clr_bits() style helpers from d16133f177fea6,
so an RTL8156-only fix would still need some manual backporting. The
conflicts would be smaller, though.

These Fixes-tagged changes also sit in a series with net-next feature work
such as UPS enablement and function splits.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130063123.2408-1-nic_swsd%40realtek.com
