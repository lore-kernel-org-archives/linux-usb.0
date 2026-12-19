Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658728;
	b=ii5V2eFJKhD9/U4RPSUE9trhfqdGXMCxAyY33sNzmG/jvFMpGsNoKSkLsVO0Opo0g7vd
	 2/HhsWsVrgDY3bO083qJs5IzXLyUFO2gS13b0Eq13eNtK/U4178iE/sn+cEt+iJbc/YoL
	 gKWK/Rbv5hfRlNtXCueyk1XEO9C3kY+OBTDM0CGcmDuVV58mzXtSJjo07Et8pOcj174VU
	 gX1lz4Lf4xWhzzUuwiHTv9hrIQE1cSa+jQGZ8C5020vzVyDxSbb1v2FVUzMZZOiFbFCUw
	 NgbMQ4IrnRiNQuUYdn3oCww9oUpj8rD/TMFvKMXEXsDVgVcomiRkhQZPsAE9RXA3Mmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tNhAmI3ynJhXVYdg+0l2Rk2SXW5dirG3GLD0gu+sqkc=;
	b=vtyIk5uQ4uG6y5EOpLbKT8u2pHgopIUGSI4xq78yWa/re3+9qPJQJtukeNZ4bZRx7f4w
	 luj8iq+Q0iZ5X9oIrKEUAzDLCpMh93YzfYQdTJk+cbOf/JugjoZQdjR1QQhD6cLRVchbF
	 pEO7i2i96qaqsRAPTn7ehJMRK1EQQDRMBG5LYWahUg6Fu2gTM+qV8zij8w9pR2qrxuZol
	 mpBa5lu2ej6x2+lwtJjUSGE6g8x5cEOAc50FcSCA05WjIVs060iht6lDKlTwq94TeiBJP
	 1kdO/buHPV2jJ5WGAqNnm8roUKEO4v+3g+63v3vio0a7wKnv6VR2wDlrZcAC5E84iMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoI42xB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E470606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoI42xB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992681F000D9;
	Sat, 19 Dec 2026 05:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658727;
	bh=tNhAmI3ynJhXVYdg+0l2Rk2SXW5dirG3GLD0gu+sqkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VoI42xB5C+VPW0XyUiULEfoxTs7zWSfZZFx4BLn0Jw5alBR/m0UzDRnGljXEtaqoy
	 xzy+QGdeCi1ITfk5LgxX3n39BPP8ONyk9/IHKvswh1kw9cauEOhGhN0QHsbWazb6v6
	 oEXI+CKO36ksd/we4tO0twPbw+cm9L1kIKIUBHgTXIl1ho7NUaGbCDm2FEIc80pJ8v
	 dqOn8JeCXOhwvGG9eiWJFTdGIhg81nAQlvaT3hRSOY1DHbWs2HnZg+gBlJB5/7Kvbf
	 NlV4qrlVF+05gua/eqLvUJt4OG8exMtvsVcBya4Rtx/9PJzD1OZvpyJNIb9eSNvc8U
	 cc4NmlOT1060Q==
Message-ID: <sashiko-outbox-279050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 04/12] r8152: fix flow control for
 RTL8156/RTL8156B/RTL8157/RTL8159
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218053749.45769-5-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
 <20261218053749.45769-5-nic_swsd@realtek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:38:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] r8152: simplify fixed pause packet limit lookup in
  rtl_fc_pause_pkt_en()
--

commit f9f06b296413d8eb181ba2282b36c017cd342015
Author: Chih Kai Hsu <hsu.chih.kai@realtek.com>

r8152: fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159

This commit consolidates flow-control pause-packet limiting into
rtl_fc_pause_pkt_en() for RTL8156, RTL8156B, RTL8157, and RTL8159, adding
the missing RTL8156A setup and programming PLA_PAUSE_LIMIT per link speed
on RTL8157 and RTL8159.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 05ff4af9e2eb8..bca9f607e0f37 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -5962,6 +5967,105 @@ static void r8152b_enter_oob(struct r8152 *tp)
>  			   RCR_APM | RCR_AM | RCR_AB);
>  }
> =20
> +static void rtl_fc_pause_pkt_en(struct r8152 *tp, u16 speed)
> +{
> +	int log2_ratio, ratio;
> +	u16 num_pause_pkts;
> +	u32 ocp_data;
> +
> +	switch (tp->version) {

[ ... ]

> +	case RTL_VER_16:
> +	case RTL_VER_17:
> +		num_pause_pkts =3D 0xa;
> +		ratio =3D 10000;
> +
> +		if (speed & _10bps) {
> +			ratio /=3D 10;
> +		} else if (speed & _100bps) {
> +			ratio /=3D 100;
> +		} else if (speed & _1000bps) {
> +			ratio /=3D 1000;
> +		} else if (speed & _2500bps) {
> +			ratio /=3D 2500;
> +		} else if (speed & _5000bps) {
> +			ratio /=3D 5000;
> +		} else if (speed & _10000bps) {
> +			ratio /=3D 10000;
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
> +
> +		log2_ratio =3D ilog2(ratio);
> +		num_pause_pkts -=3D log2_ratio;
> +
> +		/* Round ratio up to the next power of two if it is
> +		 * more than halfway there. Floating-point is avoided
> +		 * by rewriting ratio > 1.5 * 2^log2_ratio as
> +		 * 2 * ratio > 3 * 2^log2_ratio.
> +		 */
> +		if (2 * ratio > 3 * (1 << log2_ratio))
> +			num_pause_pkts--;
> +
> +		/* At most 2^num_pause_pkts pause packets would be sent.
> +		 *
> +		 *  10 Mbit/s -> 2^0
> +		 * 100 Mbit/s -> 2^3
> +		 *   1 Gbit/s -> 2^7
> +		 * 2.5 Gbit/s -> 2^8
> +		 *   5 Gbit/s -> 2^9
> +		 *  10 Gbit/s -> 2^10
> +		 */

[Severity: Low]
Can each speed branch assign num_pause_pkts directly to the fixed exponent
listed in the comment below (0, 3, 7, 8, 9, or 10)?  Since the six
supported speeds are already enumerated individually, direct assignment
produces the same PLA_PAUSE_LIMIT values while removing ratio, log2_ratio,
ilog2(), and the fixed-point rounding logic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218053749.4576=
9-1-nic_swsd@realtek.com?part=3D4
