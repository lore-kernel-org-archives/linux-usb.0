Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065609;
	b=08IyNsxhmEQwXJR6b8LT/S87htiQQt7FlTCaFEmguGbObMJTaxJ3T3UGE1XN59q26KUi
	 Loho3SexPI1GQXsq0XGW9d+3+ZfGXtLibuUKg7EG/Ju+EtoyC5Vk4QacwIUR4YU+cbSX1
	 1gV+EkNmucbG2QtmQ80pvIPpE9jP6HXIw4nI7mU3kdRBkGCzTQr8G+l/bQRNG5rnIHehf
	 eoK/iRzua4CQf6D8VFy1jbZtE6MfMQDVbPNCO8Nk3LbOAoRFzV06ozhZoaQmImC4OZDfA
	 9TvpbCoG9Mh534JNXEPyqr9BUGL9NsJOOy0epjjrHyFjc2bc7zqwtNi+ojbft9g4cAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065609;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Cj0Ibkg+XIIEVDNI5uDpCXe2FJmcDbbCh7S/jS6NpL0=;
	b=vj4zU+T2SsMSTWJCEmlVjOVRA8oK8YDB2e9E0NVc87obq5+hss7PJt+8HGtdXOZWpt6r
	 TRxew9y4HPjQIutZ/Hb/Mv+8OfNChOGXR9jk+XitdDj7vtVvSsYugDgNfBXzZZfvuXHgi
	 8217Uu7PmMhApaY9FMh0fPkZjdvWV0lRUisA76JlyTS/utltvdUud4AivUkvFE+5lIbEG
	 TeKpt5hf39TqW1ux7u9TELfb5B1FrXmf8XZULLUjaTsheNvBM8PzhSjv3rcfk2vrOP6Q6
	 evb0+JFEs7AMEpHVaiMlok7dWSabaR4WoSpWJL+YvVQvBxaZo5uidanaZonEDC6nE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoGQl2ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF63606A699;
	Sat, 12 Dec 2026 08:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoGQl2ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925131F01567;
	Sat, 12 Dec 2026 08:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065609;
	bh=Cj0Ibkg+XIIEVDNI5uDpCXe2FJmcDbbCh7S/jS6NpL0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GoGQl2ua5lCcznxTr5bbJqqeSrU9TMmzRj3Kszv+BPGIZc1Ph1oUmpnkknXfD9vDB
	 tODVZEX1GX0zP2V3zTDCvbovLaf/SJx5Su1BfnHvm9XwxFd1Yxm48DzpuAwGkmWEY/
	 NXropu4sl7EYO9UE5Ct31fDI2CDscYwaLWcJOdMGqTqVSEfD1Hr1UHSIxzKSdt7NMs
	 QYelQBA1h7pUHNje+1cd9b6Vj4ZLv0ffaar6IHbJknFBd+5qWbCkqGq5O7R+ZmBahU
	 MT3M/KuiYG20emoFZ5pF2TfpRWb75aDywRAYQmr2apqrhryw6UxY3pYfh2LEXPLeyH
	 GYqFCqi5ttrqQ==
Subject: Re: [PATCH net-next v11 10/12] r8152: split r8157_hw_phy_cfg into
 RTL8157 and RTL8159 variants
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:28 +0000
Message-ID: <179706560808.3148.10334721380225669282@kernel.org>
In-Reply-To: <20261208072343.2411-11-nic_swsd@realtek.com>
References: <20261208072343.2411-11-nic_swsd@realtek.com>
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

- [Low] In r8159_hw_phy_cfg() (drivers/net/usb/r8152.c), the
  RTL_VER_17_QFN68/QFN100 case gains two new PHY register writes:…
- [Low] The subject 'r8152: split r8157_hw_phy_cfg into RTL8157 and
  RTL8159 variants' reads like a code reorganisation, but the commit…

--

r8152: split r8157_hw_phy_cfg into RTL8157 and RTL8159 variants

This splits r8157_hw_phy_cfg() into r8157_hw_phy_cfg(), which now handles
only RTL8157 (VER_16), and a new r8159_hw_phy_cfg() for
RTL_VER_17_QFN68/QFN100. The patch also changes how RTL8159 handles EEE and
the clock divider, and adds new RTL8159 PHY tuning parameters. It adds
sram2_set_bits()/sram2_clr_bits() helpers as well.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index a16e7d0257f2a..392b7015f4925 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -8231,11 +8242,14 @@ static void r8157_hw_phy_cfg(struct r8152 *tp)
>  	ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_PHY_PWR, PFM_PWM_SWITCH);
>  
>  	/* Advanced Power Saving parameter */
> -	ocp_reg_set_bits(tp, 0xa430, BIT(0) | BIT(1));
> +	ocp_reg_set_bits(tp, OCP_POWER_CFG, EN_10M_PLLOFF | EN_ALDPS_PLLOFF);
>  
>  	/* Disable ALDPS force mode */
>  	ocp_reg_clr_bits(tp, 0xa44a, BIT(2));
>  
> +	/* Disable bypass_turn_off_clk_in_aldps */
> +	ocp_byte_clr_bits(tp, MCU_TYPE_PLA, 0xd3c8, BIT(0));
> +
>  	switch (tp->version) {
>  	case RTL_VER_16:
>  		/* XG_INRX parameter */

[Severity: Low]
Could this RTL8157 change go in its own patch? Before this patch, the
0xd3c8 BIT(0) clear ran only in the RTL_VER_17_QFN68/QFN100 case. With this
patch, RTL_VER_16 devices also get the write in r8157_hw_phy_cfg(), but the
subject line describes the patch as a split.

The patch also mixes several other hardware behaviour changes with the split
and the no-op helper conversions:

  - r8159_hw_phy_cfg() no longer calls rtl_eee_enable(tp, false) before
    reprogramming
  - r8159_hw_phy_cfg() clears EN_10M_CLKDIV and sets
    ups_info._10m_ckdiv = false
  - r8159_hw_phy_cfg() clears an extra BIT(2) of 0xa5ea
  - new RTL8159 tuning blocks
  - sram2 0x8ffe changes from 0xf450 to 0xf4ff

The commit message covers most of these. For the 0x8ffe change it only says:

  Moreover, change sram2 0x8ffe[15:0] = 0xf450 to 0xf4ff.

It gives no reason for the new value.

As things stand, none of these changes can be bisected or reverted on its
own. Could the functional changes be split out from the restructuring? It
would also help to say whether any of them fixes a problem users can see,
in which case it would need a Fixes: tag.

> @@ -8372,22 +8459,35 @@ static void r8157_hw_phy_cfg(struct r8152 *tp)

[ ... ]

> +		sram2_clr_bits(tp, 0x83ef, 0x0e00);
> +
> +		ocp_reg_w0w1(tp, 0xbf38, 0x01f0, 0x0160);
> +		ocp_reg_w0w1(tp, 0xbf3a, 0x001f, 0x0014);
> +		/* shorten CLKS latency */
> +		ocp_reg_clr_bits(tp, 0xbf28, BIT(14) | BIT(13));
> +		ocp_reg_clr_bits(tp, 0xbf2c, BIT(15) | BIT(14));
> +		/* CMP_Timer on MP_Timer=333
> +		 * GPHY OCP 0xbf28 bit[0] = 0x1
> +		 * GPHY OCP 0xbf28 bit[6:1] = 0x3
> +		 * GPHY OCP 0xbf28 bit[12:7] = 0x3
> +		 */
> +		ocp_reg_w0w1(tp, 0xbf28, 0x1fff, 0x0187);
> +		ocp_reg_w0w1(tp, 0xbf2a, 0x3f, 0x03);

[Severity: Low]
What do the 0xbf38 and 0xbf3a writes in r8159_hw_phy_cfg() do? Neither has
a comment. Neither is in the commit message's list of new RTL8159 tuning
parameters, which names only shorten CLKS latency, CMP_Timer on
MP_Timer=333, spdchg_pga1_lpf_cap and ENET PLL jitter improvement.

The 0xbf2a write has the same gap. It sits under the CMP_Timer comment, but
that comment only describes the 0xbf28 bit fields. The 0x0187 value does
match bit[0] = 1, bit[6:1] = 3 and bit[12:7] = 3, but nothing describes
0xbf2a.

Could these three register writes get comments, or be mentioned in the
changelog?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
