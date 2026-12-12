Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077525;
	b=ZOOWGIWYUBCjtTr/5TthkcU4jB7TtsiHgXZTfkfkNM9lCyxybt6J/8zZeY/j8b0EjyfE
	 bgiztfXb9hiUbDxKwd5FHmIKmo+Sep+qEzhvvVZ8odxpXBZxTUZf64zIkOVxommLX8MG2
	 ICzQpPFQXphpzEcN0iulYosBSFy4q9JZ1DiCOoH0MRx2nR7B0aMZ1wqeSIBMneTg6q7pr
	 72gPKUIVvfPomXf4pB5IRYMDyrbOFqhywfRcwSiOt0s8UO7aNCxRcJ5iZ2UmZisT3uuQT
	 V4k+sdiEb2gqakwISW8vNwNC8KAGJ8vS2hAuTSBQoNoOk2gwE+T8sGPpF5r4eZ6d//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077525;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MEQp8Yqi34w1p+lEvV2HcpvASwgkkTXBrbtFgVpFdx4=;
	b=kpywH/KAeaCYdt2iDkM91yF8dQdrdAwv5/GmgH4iYxX6/pjaSox4HMs7LVl3D/cq8T7v
	 sNndSDKGNG7gbBMS2P44H4zA0q9O+GsnOnizMUXDgFA1Nouo1LeusAVAOnz6drZl19SM0
	 Y+UROcV6J9Xv38e/VOUlAl0xVULEIVUCFC3HTU/fIyWA5SvigN5Ef2hG1ZYoeN+TVtgF3
	 wioYuQ6ZsMSbGcQGxl/H60qA8ANs++UHUPuJYauBAm02hm7dIawmhPBrSFyAic4KMf0nl
	 c7+PsqtToNUZQYpIB/Eqi0PLcw0qUOulsDsJcjgWGXk4AgNAEamHu5isFfRZn8A6E3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZKUSmNd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABDD606A31A;
	Sat, 12 Dec 2026 12:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZKUSmNd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2451F00936;
	Sat, 12 Dec 2026 12:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077524;
	bh=MEQp8Yqi34w1p+lEvV2HcpvASwgkkTXBrbtFgVpFdx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZKUSmNduxCLrLrtb8bSoRBJjuzfLk3dvOlkJUckl14kIu4wo8s5FFN6T7w06He1W
	 AEhxY5Cn/3UE+NEjxzs209S8RpASH3UH6nEiXBdXGkTQNU2DkjG0L2ktXK4yZw+8z3
	 9M0lFUpITsHaYywK2jKMr04CkwU9iSDwOGv7Tya2X6eApSdb1q1O2t+AIhUPhmDQBQ
	 cJWRpa/kB7tbBiaYuAQq2wosP5xgzgXUo8VmthCTvakXlr8LdFbmk7OR8tHU3pAQLF
	 vZaRVOpNJURh/vzmr2whTpuPJn7O2JjsX4U7SC/tjpg/DD5102ssXTTV5qR3nHzvNJ
	 R84mizBC39Ttg==
Message-ID: <sashiko-outbox-265512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-10-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-10-tanure@linux.com>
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
Date: Sat, 12 Dec 2026 12:12:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: meson: t7_pcie_pll_dco missing table breaks
  assigned-clock-rates
--

commit f0eb3518eaa1999ac2531e4bd4d4ac774d2be026
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: add the USB3 PHY

This commit adds the USB3/PCIe combo PHY node for the Amlogic T7 SoC and
wires it to the usb0 controller with a 100 MHz assigned clock rate on
CLKID_PCIE_PLL.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-t7.dtsi
> index 28c98ce13526d..1d18db52fbd47 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi

[ ... ]

> @@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
>  				#phy-cells =3D <0>;
>  			};
> =20
> +			usb3_pcie_phy: phy@62000 {
> +				compatible =3D "amlogic,t7-usb3-pcie-phy";
> +				reg =3D <0x0 0x62000 0x0 0x2000>,
> +				      <0x0 0x3a080 0x0 0x20>;
> +				clocks =3D <&pcie CLKID_PCIE_PLL>;
> +				clock-names =3D "ref_clk";
> +				resets =3D <&reset RESET_PCIE1_PHY>,
> +					 <&reset RESET_PCIE1_APB>;
> +				reset-names =3D "phy", "apb";
> +				assigned-clocks =3D <&pcie CLKID_PCIE_PLL>;
> +				assigned-clock-rates =3D <100000000>;

[Severity: Medium]
Can assigned-clock-rates configure CLKID_PCIE_PLL to 100 MHz when
t7_pcie_pll_dco defines neither a table nor a range?

Before probe, of_clk_set_defaults() calls clk_set_rate() on CLKID_PCIE_PLL,
propagating rate determination up to t7_pcie_pll_dco in
drivers/clk/meson/t7-pll.c.  With both pll->table and pll->range NULL,
meson_clk_get_pll_get_index() returns -EINVAL and the rate rounds to 0.

On a cold boot where the PLL starts at 0, clk_set_rate() exits early as a
no-op, leaving t7_pcie_pll_od unconfigured and CCF cached rates stale at 0;
if the bootloader leaves the PLL at a non-matching rate, clk_set_rate()
returns -EINVAL and __set_clk_rates() logs an error at boot.

Adding a single-entry pll_params_table with PLL_PARAMS(200, 1) to
t7_pcie_pll_dco, matching g12a_pcie_pll_dco in drivers/clk/meson/g12a.c,
would allow assigned-clock-rates to set the clock rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103055.1708=
62-1-tanure@linux.com?part=3D9
