Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065605;
	b=iceA2BWiDRvs72ley66MKeWzyXaxk4YhTB6QxO8gjxwJ36vt8F+niNg2H/wfSriJJMXK
	 ol/1XmHMGiyUgURk41PVq/mMJEeXu/qz/OCnqPaF2Og6NnlPuNRUBvVTnGtwrqsWRqYRG
	 p1D+RVIioEjdXIdqXvcknM+/ImIAhxo51EG3lm8ynx6dtLim6Ip6j5Z0882ZMGeqzQiza
	 +ZRA8pDFMi9Zr3cAL7zS8FInn3K4cQ3maClaQwkrgtHLzAaa/mrTx3jWb87K04DBxDYp0
	 x9eNuODZ0bAgB9+UrM8J8T3yZjofsYRvrEUfQe24cpIm7wgVRXTq0oZq9XYL8tdv7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065605;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tlyHbqXB0vjqOnOnzKD4EZpkF6jW84IEp9wXompGaW4=;
	b=NoO/Vi0/UDOgeZw0ElldYDKhrzkId9+3QKVVN3Y9GjmS3TJh12SR66FDV9t3XK0bnnTN
	 qaowJtkaofSdKGx1ZvcV588Dr0G9noO4CRtKSyeSG+gF/CIDLZzvNvKQyno1ZHW7PQ47i
	 hrAGfkK20J2clMl/IwhaHeX2oCX3bM0Bh/VTtSgE4AazkzbBHh+WdpxOJx+stJFCLSmgJ
	 qPTTnRj4MfOiRbHWNqtQGHasDU1adM6V3Phk1Xk7UTkjuaEdVGoS5VqdWcCs/uAL0XiOT
	 hkKR6vl8ErPraUmo0opv2plQVwMJas/hS+xg4sIyijvETrpJPC7Eim+vthXNC3fnzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YjvDu/m1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50291606A6AB;
	Sat, 12 Dec 2026 08:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjvDu/m1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF591F0156B;
	Sat, 12 Dec 2026 08:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065605;
	bh=tlyHbqXB0vjqOnOnzKD4EZpkF6jW84IEp9wXompGaW4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YjvDu/m10Wa+ADujmif9jGr4IyOPBS4E0pfIGXpLY8atnb1ruzmrn8i4FtPwElzRF
	 brl6LGDwB45GDCTvDwJ/wkPWM9CbASDV/M8nUch1IcUR2rQdN+fc03+BwekcJKrxbY
	 IbiuZUf3cLOKnhwapNrkfMCWkOykPAP44HU/1V0yp1GdLS2V8LFRsMx95Cmr6MLur7
	 SzPt1MCjmd5UamvyjPDCt+BmUGI1zq6K3iZYJFVAjMmKM7weRZAjN04Qzmu5f+rQMx
	 k+JhMsvPmWb9TLSpqTnbHm2ONoxhWyFoKWH9IVSzrH58wMJ8gmWrlLSs0Rkpi2815l
	 GqKZyW5BO/9Zg==
Subject: Re: [PATCH net-next v11 04/12] r8152: fix flow control for
 RTL8156/RTL8156B/RTL8157/RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:23 +0000
Message-ID: <179706560378.3148.14227234412715073355@kernel.org>
In-Reply-To: <20261208072343.2411-5-nic_swsd@realtek.com>
References: <20261208072343.2411-5-nic_swsd@realtek.com>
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

- [Medium] On RTL8157/RTL8159, `rtl_fc_pause_pkt_en()`
  (drivers/net/usb/r8152.c, case RTL_VER_16/RTL_VER_17) clears SLOT_EN…

--

r8152: fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159

This commit moves the per-chip flow control setup into a new helper,
rtl_fc_pause_pkt_en(). VER_10/11 now get the FC timer and
FLOW_CTRL_PATCH_OPT setup. VER_16/17 get a per-speed pause packet limit
through the new PLA_PAUSE_LIMIT register, programmed from
rtl8156_enable(), and SLOT_EN in PLA_RCR is now cleared for them as well.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 1517753f843ef..e58b010c734ad 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -5961,6 +5966,105 @@ static void r8152b_enter_oob(struct r8152 *tp)
>  			   RCR_APM | RCR_AM | RCR_AB);
>  }
>  
> +static void rtl_fc_pause_pkt_en(struct r8152 *tp, u16 speed)
> +{

[ ... ]

> +	case RTL_VER_16:
> +	case RTL_VER_17:
> +		ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_RCR, SLOT_EN);
> +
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
> +			dev_dbg(&tp->intf->dev,
> +				"No known link speed (0x%04x), pause limit disabled\n",
> +				speed);
> +			ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_PAUSE_LIMIT,
> +					  PAUSE_LIMIT_EN);
> +			break;
> +		}

[Severity: Medium]
Does this fallback branch leave the device with SLOT_EN cleared and no
pause limit?

The RTL_VER_16/RTL_VER_17 case clears SLOT_EN in PLA_RCR before the speed
decode, whatever the speed. If none of the _10bps to _10000bps bits is
set, this branch clears PAUSE_LIMIT_EN and breaks. SLOT_EN stays cleared.

The commit message says that with SLOT_EN clear "a pause frame is sent
each time the pause timer expires". If PAUSE_LIMIT_EN is off too, does
anything still cap the number of pause frames? This looks like the "keep
sending pause frames indefinitely" condition the patch is meant to fix.
Before this patch, VER_16/17 never cleared SLOT_EN. The only writer was
the VER_12..VER_15 block in r8156_init().

The commit message says this case disables the limit "rather than
programmed from a guessed speed". It doesn't mention that SLOT_EN stays
cleared.

This is the only place the VER_16/17 limit is set. rtl8156_enable() passes
the raw PLA_PHYSTATUS value and does not check LINK_STATUS or whether any
rate bit is set:

    speed = rtl8152_get_speed(tp);

    if (tp->version >= RTL_VER_16)
        rtl_fc_pause_pkt_en(tp, speed);

The callers of enable get link state from other sources. set_carrier()
reads MII_BMSR and calls enable only on a carrier-on transition:

    if (r8152_mdio_read(tp, MII_BMSR) & BMSR_LSTATUS) {
        if (!netif_carrier_ok(netdev)) {
            tp->rtl_ops.enable(tp);

rtl8152_post_reset() and the coalesce and MTU disable/enable paths only
check the cached carrier state:

    if (netif_carrier_ok(netdev)) {
        mutex_lock(&tp->control);
        tp->rtl_ops.enable(tp);

Suppose enable runs while PLA_PHYSTATUS shows no known rate bit but the
link is up, or the link is at 500 or 1250 Mbit/s. The device would then
keep SLOT_EN cleared with PAUSE_LIMIT_EN off until the next carrier
off/on transition. The same logic is still in place at the end of the
series, where rtl_fc_pause_pkt_en() is called from rtl8157_enable().

Would it be better to clear SLOT_EN only on the path that programs
PLA_PAUSE_LIMIT, or to restore SLOT_EN in this branch?

> +
> +		log2_ratio = ilog2(ratio);
> +		num_pause_pkts -= log2_ratio;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
