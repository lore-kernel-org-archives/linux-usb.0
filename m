Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710650;
	b=loXJrLEQ8OGpMR4DqoXJFnDh5J4VP5geMwz+8hw7zjGnaTXLPmJwjWusQkWtfaiXc6wZ
	 F1ifI8PZcA8RyV04rMqXy/hS5IrxLeSsArDVqbOrcC95lcXA8oHSywjNiQp+wgCwWhGre
	 zAB0jL5jt9b9+3I1YVWfBZvS2doR2WN6MR1WoXp4S/qDAX0ZdkN14O3I8WHwb8b87YbPn
	 8uE/okcIO2wvp5BrnVzo2PGDfJ60pRky5sLil+gK04bz/7m3nWqUXsO7PmJDGj6bVrmKk
	 e30iKbxtmBD3OUR0HnsDwPswIfLGOW7T8AR3a3V+qQekWBIsdNyqG1k2WZT4rU4Jt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+dwZWNZTBI2BUM+rwHCjoKt9HwiTIwusKF/IgGF+mc=;
	b=ABYwrEu1DC37W9o/+3S0Fe/5/KkzGAIwvw/fH7VSGNaBPuBT4hLjjDXrF+JgxQlY96pB
	 INHjZ7MMQnAxamqndIba7F7oBTA//QH5PTqxx8AyHVp2dOL+pZUO9qX4d2odnB92rIAK+
	 P2OJ1itP48AkuphVb/oKLlc/cQZ9D8K7ab3Cxjo+lz8Xo+t0/eP4PzeTCydkfo82sXAgI
	 RFlo671zHUm1zepk2rXe1MixZTiy5jsaCps9gfr5UbFftBWFxh7xJlZky4Iq4RCQf7kjB
	 20VkpTwWJDVWxDU0Pdc5GV+iRq3FnNs5ROS57FEzFa/lHfaNA7N5kBjVitBj4Y4/89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XGBxbs/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E81606A683;
	Thu, 31 Dec 2026 09:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBxbs/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28D551F000DA;
	Thu, 31 Dec 2026 09:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710649;
	bh=s+dwZWNZTBI2BUM+rwHCjoKt9HwiTIwusKF/IgGF+mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XGBxbs/ox2/MM2e7AXK1UKIuVEIYPjsRHwIpiVfL08YXxVDHhMoBSrPgGaRDQQXqB
	 1UuCNnXTG5P2P23dG8uFNaK6AkrOAMaG+yAcEApXwmpbay/DneehuoRJQ7sttdTVBD
	 UH2pCcJh2WYzDyd/inBSeV4woYMP09ro/Vm2OApH1Qd6ItCQxvcaSLx89w3Potxg/L
	 cwOk/dJpfKswouE/mcHL6ixii2aTgkzM0AVKfSM9AEgByRAn6MVtnrr2eVA2ydkCNw
	 95zQJMjxg07epNoKUI/dvkmG0JmOQJGuWh10K55ll8jyDWs593ur65GYJ2FqHNX4u6
	 0Ep9ai9NX38hw==
Message-ID: <sashiko-outbox-293812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add
 support for USB3 PHY on IPQ5018
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-8-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:50:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom: qcom_uniphy_usb_mux_select() called after PHY
  registration
--

commit dc4c314f7f32414e278a63778a6cec045c301505
Author: George Moussalem <george.moussalem@outlook.com>

phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add support for USB3 PHY on IPQ5=
018

This commit adds IPQ5018 USB3 PHY support to the Qualcomm 28nm LP UNIPHY
driver, including the USB3 register initialization sequence, power on/off
ops, regulator and TCSR USB mux handling, and a 250MHz PIPE clock. It also
replaces the local qcom_uniphy_type enum with standard PHY_TYPE_* macros.

> diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/driv=
ers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
> index 49cfc8fbfa67f..a5e750430dafa 100644
> --- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c

[ ... ]

> @@ -305,6 +428,18 @@ static int qcom_uniphy_pcie_usb3_probe(struct platfo=
rm_device *pdev)
>  	if (IS_ERR(phy_provider))
>  		return PTR_ERR(phy_provider);
> =20
> +	/*
> +	 * Select USB mux before the controller comes out of reset. Selecting it
> +	 * later in .power_on leaves the SuperSpeed pads muxed away while the
> +	 * controller resets, and the SS link training remains in Rx.Detect
> +	 */
> +	if (PHY_IS_USB3(phy)) {
> +		ret =3D qcom_uniphy_usb_mux_select(phy, true);
> +		if (ret)
> +			return dev_err_probe(&pdev->dev, ret,
> +					     "failed to select usb mux\n");
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Should qcom_uniphy_usb_mux_select() run before phy_pipe_clk_register() and
devm_of_phy_provider_register()?

Publishing the pipe clock and PHY providers before setting TCSR_USB_MUX_SEL
lets a concurrently probing consumer such as dwc3_qcom_probe() resolve them
and deassert controller reset while the SuperSpeed pads are still muxed
away, leaving SS link training stuck in Rx.Detect.

In addition, if a consumer acquires generic_phy in that window and
qcom_uniphy_usb_mux_select() fails, probe teardown frees struct qcom_uniphy
without waiting for consumer references to drop, since phy_get() only holds
a reference on generic_phy->dev and a stateless device link:

CPU0                                    CPU1
qcom_uniphy_pcie_usb3_probe()
  devm_of_phy_provider_register(...)
                                        dwc3_qcom_probe()
                                          phy_get(...)
  qcom_uniphy_usb_mux_select(...) fails
  devres_release_all()
    phy_destroy(generic_phy)
    kfree(phy)
                                        phy_power_on(generic_phy)
                                          qcom_uniphy_usb3_power_on()
                                            regulator_enable(phy->vreg)
                                              <-- use-after-free

Moving qcom_uniphy_usb_mux_select() ahead of phy_pipe_clk_register() and
devm_of_phy_provider_register() avoids both the mux race and the
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D8
