Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728076;
	b=LBw9K3QC0QLM1zwLsytE6UhMkOSl9zI6loUfAd2p5smMET9KwXQKwdxAhM2FpixfxDrw
	 FuzSbFulxy6/fyJ/c1IZDAhlz07WzI2p9Lv4hdTe2zBNagH0K98P0uDRdNz9f1S5smK3f
	 A0ufKGicslzG8c7hRo3BxT7vQkKlEq3TpkzkXtfi4jd3lsib4SdKu8EIDkEpYU4VzXp6S
	 E1b0+T1nO5eK2iDgnfGpLrfBxQrJHc+BlXH+UPFl8UMpgmiPtfmOrfnUIRWFWa80VfvGe
	 Vpj8pUjmGAvGMPzeVUbPtpnAR/hKyYG4yzjY+T8mazpCg8W6v4dYSPtwR23WFRpl8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728076;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UlRdoJYsJsoukSspOJNg8jPGK+BOvKuz4J6UR16QhqA=;
	b=x1AFmLPjVMGJ4LC5Na+PEcPYxLO+/62EMs37aX5M8/qF+PybjPV8OZsUYOM5IcXtlCML
	 fBe6lSQBb4z04F1lUpfonojvRmz8hZfQgKIHl4cAuT5cP9eE61nr73Y2VsEe/fF5pROm1
	 hMWJbrrJCXNTZIzCcfvoNWB9225O1mk0ipEuDvRE9IZnKPouIEWOmH5HrOWFj9w/ipjrp
	 1MmnKZyVjAhVBxQcw2ewhCKgCNfTczocBDOQV36FjDpCq2Vhya3WzMnhdzM12Ezdkx6ZE
	 eCtyjPK8dSXkQhmg2Jrcr1XjDBjqH8l+Tk5tBgXzP/nxCJbVqoH8l2gn/Fs7jSbBdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oTXK+F/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF3606A332;
	Sun, 20 Dec 2026 00:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTXK+F/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DB291F000DC;
	Sun, 20 Dec 2026 00:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728075;
	bh=UlRdoJYsJsoukSspOJNg8jPGK+BOvKuz4J6UR16QhqA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oTXK+F/oy8R7+YieoQseZPiEv8NY2cpmJN0C62MXsKa4D3FFhSVhMiznpH5Hwiaps
	 /pbAbZ5teS+q599cEbzviuKqslxpdQowLb2210De+aWtuF2hbxMTJ34QLBjdM/gg3f
	 wU69rUyDnD8D2IVMlaE0JVs18OgphbfwaZUi4F8iI9fFmZic1s1VeL1ZEzbIicSCS7
	 QMKrG7Iusn6OvvuOpClUpUDwcTI8b/k1yYpkmEyKRp9RkyIXqOII9bt8ZoocSn9Lh8
	 g2ZT5KhL3owcdO2NAvj3cMh//cfyiIqZ8mIxb2qgFtIMy2bKnQLtPewLGPYJFZOY7x
	 llfyPBdzW2yzw==
Subject: Re: [PATCH net-next v12 04/12] r8152: fix flow control for
 RTL8156/RTL8156B/RTL8157/RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:34 +0000
Message-ID: <179772807488.3147.15644956210438450509@kernel.org>
In-Reply-To: <20261218053749.45769-5-nic_swsd@realtek.com>
References: <20261218053749.45769-5-nic_swsd@realtek.com>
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

- [Low] For RTL_VER_16/17, rtl_fc_pause_pkt_en() decodes the raw
  PLA_PHYSTATUS word from rtl8152_get_speed() without checking…
- [Low] For RTL_VER_10/11 (RTL8156A), rtl_fc_pause_pkt_en() is called
  from r8156_init().
- [Low] r8152: simplify fixed pause packet limit lookup in
  rtl_fc_pause_pkt_en()

--

r8152: fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159

This commit moves the per-family flow-control setup into a new helper,
rtl_fc_pause_pkt_en(), and extends it to RTL8156A (VER_10/11). For
RTL8157/RTL8159 (VER_16/17), rtl8156_enable() now uses the negotiated
link speed to program a new PLA_PAUSE_LIMIT register. AUTO_SPEEDUP
clearing in r8156_init() is split out and still applies only to
VER_12..15.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 05ff4af9e2eb8..bca9f607e0f37 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -5962,6 +5967,105 @@ static void r8152b_enter_oob(struct r8152 *tp)
>  			   RCR_APM | RCR_AM | RCR_AB);
>  }
>  
> +static void rtl_fc_pause_pkt_en(struct r8152 *tp, u16 speed)
> +{
> +	int log2_ratio, ratio;
> +	u16 num_pause_pkts;
> +	u32 ocp_data;
> +
> +	switch (tp->version) {
> +	case RTL_VER_10:
> +	case RTL_VER_11:
> +		ocp_write_word(tp, MCU_TYPE_USB, USB_FC_TIMER,
> +			       CTRL_TIMER_EN | (1000 / 8));
> +
> +		ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_CTRL,
> +				  FLOW_CTRL_PATCH_OPT);
> +
> +		ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_TASK, FC_PATCH_TASK);
> +		break;

[Severity: Low]
The commit message describes this as "the FC timer +
FLOW_CTRL_PATCH_OPT sequence that RTL8153B (VER_09) already runs from
its pre_fw/post_fw hooks, applied directly instead."

On RTL8153B, r8153b_post_firmware_1() sets FLOW_CTRL_PATCH_OPT and
FC_PATCH_TASK, so this only happens after the USB firmware has loaded:

r8153b_post_firmware_1() {
    ...
	ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_CTRL, FLOW_CTRL_PATCH_OPT);

	ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_TASK, FC_PATCH_TASK);
    ...
}

Here, r8156_init() sets the same bits through rtl_fc_pause_pkt_en(tp, 0).
That runs before hw_phy_work calls rtl8152_apply_firmware(). RTL_VER_10
has no fw_name in rtl_fw_init(), and RTL_VER_11 loads FIRMWARE_8156A_2.

Does the FC patch task on RTL8156A depend on code in the downloaded USB
firmware? If so, the VER_10 part of this fix would have no effect. On
VER_11, the task would also be armed while rtl8152_fw_mac_apply() clears
the USB breakpoints and rewrites patch RAM.

This may well be fine. Before this patch, rtl8156_enable() already
toggled FC_PATCH_TASK on every link-up for VER_10..15, VER_10 included.
r8156_init() also already armed it for VER_12, which has no firmware,
and for VER_13/15 before their firmware loaded.

Could the commit message say that this task does not need downloaded
firmware on the RTL8156 family?

[ ... ]

> +	case RTL_VER_16:
> +	case RTL_VER_17:
> +		num_pause_pkts = 0xa;
> +		ratio = 10000;
> +
> +		if (speed & _10bps) {
> +			ratio /= 10;
> +		} else if (speed & _100bps) {
> +			ratio /= 100;
> +		} else if (speed & _1000bps) {
> +			ratio /= 1000;
> +		} else if (speed & _2500bps) {
> +			ratio /= 2500;
> +		} else if (speed & _5000bps) {
> +			ratio /= 5000;
> +		} else if (speed & _10000bps) {
> +			ratio /= 10000;
> +		} else {
> +			/* Link down, or a rate the driver does not advertise
> +			 * (500 or 1250 Mbit/s). Disable the limit; the next
> +			 * link up programs it again.
> +			 */

[Severity: Low]
For VER_16/17 the if/else chain already decodes each supported rate
one by one. The comment further down lists the six results (2^0,
2^3, 2^7, 2^8, 2^9, 2^10).

The code still reaches them indirectly. It starts from
num_pause_pkts = 0xa and ratio = 10000, and divides ratio by the
speed in each branch. It then subtracts ilog2(ratio) and applies the
2 * ratio > 3 * (1 << log2_ratio) rounding step.

Working it through, this does give 0, 3, 7, 8, 9 and 10, so
PLA_PAUSE_LIMIT gets the right value. But a reader has to redo that
arithmetic to confirm that the rounding matches the datasheet. The
ratio and log2_ratio locals, the divisions and the ilog2() call only
exist to recompute constants.

The commit message says the datasheet gives a fixed count per link
speed. Could each branch assign num_pause_pkts directly, for example
num_pause_pkts = 7 for _1000bps? The existing comment would then be
the only explanation needed, and the fixed-point rounding would go
away.

Is there a reason to keep the formula, such as future rates that are
expected to follow it?

[Severity: Low]
For VER_16/17, speed is the raw PLA_PHYSTATUS value that
rtl8152_get_speed() returns, and this code never checks LINK_STATUS.
The comment and the commit message assume link down means no rate bit
is set.

Can the rate bits stay set while LINK_STATUS is clear? The
is_speed_*() helpers mask with LINK_STATUS for that reason:

#define is_speed_2500(_speed)	(((_speed) & (_2500bps | LINK_STATUS)) == (_2500bps | LINK_STATUS))

As far as I can tell, every caller of rtl8156_enable() is gated on
link-up. set_carrier() checks BMSR_LSTATUS, and rtl8152_post_reset(),
rtl8152_set_coalesce() and rtl8152_change_mtu() check
netif_carrier_ok().

That leaves only a link drop between the BMSR read and the PHYSTATUS
read. The next link-up reprograms PLA_PAUSE_LIMIT anyway.

The decode also assumes only one rate bit is set, since it checks from
the lowest rate up. That matches how rtl_set_ifg() and the rest of
rtl8156_enable() test these bits.

Would it make sense to check speed & LINK_STATUS first, so that the
disable branch also covers this case? It would only be a defensive
change.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
