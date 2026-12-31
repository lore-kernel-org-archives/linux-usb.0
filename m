Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710770;
	b=oyUS6PlK8ZJPApjM/f20ZLWV11Mxmmc0BzSkDd4alOj5zOPH5ckoBzf+BO6KUwtR4V5L
	 4iNWGHYyQQEVRcAo6kkQ1Dm51zsxlMEW27qw1a5e0kSFmKDU54qRje+7dfP3V2/9TYrae
	 wnumt9jqvxsVpBti3/zgDSX/LMg9VvgyamZljN/hqwfJAsq+JWjFdHEmFpfp4NoIFa7Xe
	 6aPLvexYsUY3x/ARNDCCdlipBZKPOJKCwDVbnOiNZpug6EUITLkytKCoYRxz+okivWw70
	 WIQaE8CeyjacBL/ItbFmDEGWDtNeEQvRSbJ+ol6uE4TXJi776d9ITOKY/kEYoHuGmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=apcK+y79g9rfJ+mse2S09MlCO1IjpHQgw+ucO2bmXcI=;
	b=0ZobGvdDOQYDjJcG9403i0dEK07MmQQtQHAP3iiXZ4a3onRp0Eq5Lj0p+XEeRK3MUxUY
	 8oRJ9g22dV45Dt1jNeQo5coT5ztFQ/FCJK+uuLqGJIIt8yqo0qcsy8cnnwVFZNheIlS3F
	 wCR/0fkpEPRZumsgeCZN9Hk9q/lRl/SDuPLWwJrFSIa6fcvTE+raqvancFibU717qtsLi
	 Asws3ow03MY9pxQYtAiI99viWXo4XpIgoPICM6VLL0fyOQJi7MTvL/uesjHraV3hOGRnW
	 xIdAInO69lY3TloxkdFOJFoxdZVQ/z3DgRojMbvqUFyZYYbUOtEhItfuQ8kO5wZKFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DDHTG0x/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559A5606A683;
	Thu, 31 Dec 2026 09:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDHTG0x/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6620D1F000DA;
	Thu, 31 Dec 2026 09:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710769;
	bh=apcK+y79g9rfJ+mse2S09MlCO1IjpHQgw+ucO2bmXcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDHTG0x/O5IJ5QAzdqgFvIad26iiGnlxQdPqwW+J7YhVr9JJ1sfbcmpcbHlG/Ge3A
	 cJuXyop4HBeIyuH71lFShUUH70KnaIyhaSSH3iUUp1g9QlO6nmIPKwmQzAHqGfjS3g
	 /fLDQsomvvqq9FLO5+s6X4rZKQcSVQVK64Selv4ihk4Q2ZUOXSpj4eRzsy1t1sR0Ly
	 AOf0PBTN5DqKaP8zJLwOM9LuS5TonDjSS4MSmdvNSg9EB9BdcsyJTg7NWNdJv86cBf
	 54myac3typZW1S3KnJikAAZ+sjb1TjELpcaOmBaBslMguf0pu2tlizAU7bg5Kd+WWd
	 pfdkWLpXMdqzQ==
Message-ID: <sashiko-outbox-293818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/13] arm64: dts: qcom: ipq5018: Add clocks required
 for USB3 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-11-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-11-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:52:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: ipq5018: missing assigned-clock-rates for
  USB aux/lfps
--

commit 0dc2c127f361747e1dfe5c7b73fa27904d256888
Author: George Moussalem <george.moussalem@outlook.com>

arm64: dts: qcom: ipq5018: Add clocks required for USB3 support

This commit adds the aux and lfps clocks to the IPQ5018 USB controller devi=
ce
tree node for USB3 SuperSpeed support.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5018.dtsi
> index 6f58e6cd5cc0a..409978aaabb79 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
> @@ -620,11 +620,15 @@ usb: usb@8a00000 {
>  			clocks =3D <&gcc GCC_USB0_MASTER_CLK>,
>  				 <&gcc GCC_SYS_NOC_USB0_AXI_CLK>,
>  				 <&gcc GCC_USB0_SLEEP_CLK>,
> -				 <&gcc GCC_USB0_MOCK_UTMI_CLK>;
> +				 <&gcc GCC_USB0_MOCK_UTMI_CLK>,
> +				 <&gcc GCC_USB0_AUX_CLK>,
> +				 <&gcc GCC_USB0_LFPS_CLK>;
>  			clock-names =3D "core",
>  				      "iface",
>  				      "sleep",
> -				      "mock_utmi";
> +				      "mock_utmi",
> +				      "aux",
> +				      "lfps";
>  			assigned-clocks =3D <&gcc GCC_USB0_MOCK_UTMI_CLK>;
>  			assigned-clock-rates =3D <24000000>;

[Severity: Medium]
Should GCC_USB0_AUX_CLK and GCC_USB0_LFPS_CLK also be added to
assigned-clocks and assigned-clock-rates?

In drivers/clk/qcom/gcc-ipq5018.c, usb0_aux_clk_src (2 MHz) and
usb0_lfps_clk_src (25 MHz) use clk_rcg2_ops, so enabling their branch clocks
never programs the RCG registers.  dwc3_qcom_probe() only bulk-enables the
clocks and never calls clk_set_rate().

If the bootloader leaves these RCGs unconfigured, both clocks remain at the=
ir
reset default (24 MHz XO bypass), which can break or destabilize USB3
SuperSpeed signaling and link operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D11
