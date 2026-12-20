Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728073;
	b=xYRgIfnIoQpAXGCzXN7py+SQ73dq/D3GmKqewX+RreG7YAMt+2iOl+opgke4Urn5G7Ku
	 OoTWgxqh3AkRaEnct0Nzg2QvsGOR/Y+Fyju2gWdX30iQZ1BCHvcbTCPAQQ3Okqvyt+D/e
	 eFpm+s8EUtbQI8BfO8tVxdVDKbPXn9fHYhPAooVGgRh9Dp3AIk+k+FvObXX3V4zO1SyGK
	 1hAZl5pHUd2KJghvpsRI1k7d/pGRxGl9xCUhOfz4a80uhaZitlMF5bNWt3vhsx7VK8YMc
	 VYOw3gZoJvN/xtrg92bp/oc782kaP8S8qvcWCQfXers7CeJufXw2l/wDgkXWd+WwgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728073;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=z+RVT3vqMORr7qcXtB198nveKAXr0qhfT1y25HnW6JE=;
	b=MgGgtKmNL27YRNlwP/PufxBpmJqsaxeZYj+LH7onGwiV94PcUsKB6078Z5MJkhgh32r4
	 72AK4UnFVW2EmIVGUxBDfae5IJ3rpetalm48DsRDTbiIwrc+jueO9ZCHrLpMykMG2xDj9
	 vJjpTPnELfHfVfHxu/wiIIwTS7S+8tqqCoKCEU9JFo/pRTj1gtHbPIN6UI3H6vP9oaHO7
	 G7fLAao9DJbCtfoY0MeNZT+h+GNvmaykxcx9wk4CBseSoWrrGDveIowA0GHcqPFpgySej
	 V0aXkR0f2MYCIkZMSOWeEmiR87ZT3uqFP/zuj1rBqmhdCrxUM28ZN84vs2VcOgpsKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWITexZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26D606A32F;
	Sun, 20 Dec 2026 00:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kWITexZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2341F000D9;
	Sun, 20 Dec 2026 00:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728073;
	bh=z+RVT3vqMORr7qcXtB198nveKAXr0qhfT1y25HnW6JE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kWITexZlh1TBzKHiALDUSSh6FY+xtXW3DBZJn6Kbey+fjyOKYJaBb6Nk2eWxbhecw
	 pq9EnjJCViCtuajp8ot+ReOK4WuhE+7Z5Pnwa1qNs2rG9uVz1G3BseZOrDsVzI7I1n
	 WG8N++ZIxYPlIwBcUR2T1MBEvc3JlE0jpcWvG+8De7asgEnV1MKdVZN/iGxXUx5+a5
	 3GyjxpE6ebBPxSYSBp6GMaohXmq4vC0CXJ8i6nrAg2jgZiFKVz4u8vJOHFo/zK46SP
	 Cen98VTq4Z7ImDikX1QDsam+EelkyYuAcAnTuZacJb0Dog7quXcGy3o1LCcS5aK3fY
	 +wz4DM/4vR6Bw==
Subject: Re: [PATCH net-next v12 02/12] r8152: add rtl8157_unload() for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:32 +0000
Message-ID: <179772807222.3147.11704158703355373163@kernel.org>
In-Reply-To: <20261218053749.45769-3-nic_swsd@realtek.com>
References: <20261218053749.45769-3-nic_swsd@realtek.com>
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

- [Low] This patch carries two Fixes: tags but names no symptom.
- [Low] For RTL_VER_16/17, unload no longer clears
  USB_POWER_CUT.PHASE2_EN, and the commit message does not say so.

--

r8152: add rtl8157_unload() for RTL8157 and RTL8159

This commit adds rtl8157_unload() for RTL8157 and RTL8159 (RTL_VER_16/17).
It replaces rtl8153_unload() for those chips. The new function disables
power cut with r8157_power_cut_en() and always clears the interrupt
mitigation bits in 0xcf04, which rtl8153_unload() previously did only for
version >= RTL_VER_16.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 39f25ba248e2b..8f1b45120bff1 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -9699,11 +9699,6 @@ static void rtl8153_unload(struct r8152 *tp)
>  		return;
>  
>  	r8153_power_cut_en(tp, false);
> -
> -	if (tp->version >= RTL_VER_16) {
> -		/* Disable Interrupt Mitigation */
> -		ocp_byte_clr_bits(tp, MCU_TYPE_USB, 0xcf04, BIT(0) | BIT(1) | BIT(2) | BIT(7));
> -	}
>  }
>  
>  static void rtl8153b_unload(struct r8152 *tp)
> @@ -9714,6 +9709,16 @@ static void rtl8153b_unload(struct r8152 *tp)
>  	r8153b_power_cut_en(tp, false);
>  }
>  
> +static void rtl8157_unload(struct r8152 *tp)
> +{
> +	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
> +		return;
> +
> +	r8157_power_cut_en(tp, false);
> +	ocp_byte_clr_bits(tp, MCU_TYPE_USB, 0xcf04,
> +			  BIT(0) | BIT(1) | BIT(2) | BIT(7));
> +}

[Severity: Low]
What user-visible problem does this fix? The patch has two Fixes: tags,
but the commit message only says:

  "Per the datasheet they need r8157_power_cut_en()"

Here are the old and new unload paths for RTL_VER_16/17.

Old, rtl8153_unload():

  r8153_power_cut_en(tp, false)
      clears USB_POWER_CUT PWR_EN | PHASE2_EN
      clears USB_MISC_0 PCUT_STATUS
  clears 0xcf04 BIT(0) | BIT(1) | BIT(2) | BIT(7)

New, rtl8157_unload():

  r8157_power_cut_en(tp, false)
      clears USB_POWER_CUT PWR_EN
      clears USB_MISC_0 PCUT_STATUS
      clears USB_MISC_2 BIT(1)
  clears 0xcf04 BIT(0) | BIT(1) | BIT(2) | BIT(7)

Moving the 0xcf04 clear does not change behaviour. Only RTL_VER_16/17
ever met the old version >= RTL_VER_16 condition. That leaves the
USB_MISC_2 BIT(1) clear as the only new write.

The only code that sets that bit is the enable branch of
r8157_power_cut_en():

	if (enable) {
		ocp_word_set_bits(tp, MCU_TYPE_USB, USB_POWER_CUT, PWR_EN | PHASE2_EN);
		ocp_byte_set_bits(tp, MCU_TYPE_USB, USB_MISC_2, BIT(1));

Nothing calls r8157_power_cut_en(tp, true), either at this commit or at
the end of the series. r8156_init() also clears the bit at probe:

	if (tp->version >= RTL_VER_16)
		r8157_power_cut_en(tp, false);

Do firmware or hardware set USB_MISC_2 BIT(1) on their own? If so, could
the commit message say so and describe the symptom? That would let stable
maintainers tell what this fixes.

[Severity: Low]
Is it intended that unload no longer clears PHASE2_EN in USB_POWER_CUT on
RTL_VER_16/17?

r8153_power_cut_en(tp, false) cleared both bits:

		ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT,
				  PWR_EN | PHASE2_EN);

The disable branch of r8157_power_cut_en() clears only PWR_EN:

		ocp_word_clr_bits(tp, MCU_TYPE_USB, USB_POWER_CUT, PWR_EN);

At this commit, nothing in r8156_init() clears PHASE2_EN for these chips
either, since r8156_ups_en(tp, false) clears only UPS_EN | USP_PREWAKE.
A PHASE2_EN value left by power-on or firmware used to be cleared at
unload. Now it stays set.

Later in the series, "r8152: enable UPS for RTL8157 and RTL8159 QFN68"
makes r8157_ups_en(tp, true) set UPS_EN | USP_PREWAKE | PHASE2_EN on
runtime suspend. r8157_ups_en(tp, false) clears only
UPS_EN | USP_PREWAKE. So on RTL_VER_16 and RTL_VER_17_QFN68, PHASE2_EN
would be left set when the driver unbinds.

RTL8153B already works this way with r8153b_ups_en() and
rtl8153b_unload(), so this may be deliberate. Could the commit message
say that PHASE2_EN is now intentionally left set?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
