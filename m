Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710728;
	b=oUZTI8AUuj8nNOd/fUpe6BSINkcZ7/ZQpl5cqYEc08TUbD237Rm4+6s0jLWW5tG6AdNZ
	 SlO2KOjni1CmY8X/Dsxh7y0wayl4aUJdhjNCQVA29LBMxevTH0pTM2Q9iBLik4UZ0U5qg
	 CBHr1fNzf9NrpvDylQGDrJK7XiW+LLUBswPvhsmwuxB3c7av+4it92WdoseETf/ZkzJZC
	 YVecEI2h+zAf0meSWDMPJES3BjhZ3oidpUhWrE20vbWG6xzGrQuKDSAhf3V80IaycT6vc
	 Vgs0cf4gqVNTm4C6ur/WYLUPsuXT2Qy724Qukn0hwi0/ZAegOSTvo2bKHsQ1HAlKwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NurqgyUkcajlLQCwulZ9I9BWNVvwPEt/TdB2rDGi5GA=;
	b=ePmfjKECxt7w46hiGPIn8FUceTPniDzzVkzBa9sX0URP3zL7+3BI0QonVrHoI+/JuOaI
	 9NGQxXrSIM0kiu11McvOmc6urn4r69TszuSpSLqcbEFVGbsDextvXQuPuft/e1QAfTSsi
	 O6uqYKCKFZckDwoGhPhD8vJEebvkilfMnezdhtuavy7qXugMnLLwc0abmPDrqDbxKWboq
	 jEe6QVlpEoa/xtV+TIoIhgUODaHUQ8ottT3C603NWiAkdSCV87JHbD0r82qzPuxkLFuJ3
	 ZgbeWqbnU4EX7WFZuAYps3zHJi24tNX4ZTsfEc1U0ju0DfNNYN871qrrmzHskdjQiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGGSLakw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16D4606A31F;
	Thu, 31 Dec 2026 09:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGGSLakw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17CA1F000DB;
	Thu, 31 Dec 2026 09:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710728;
	bh=NurqgyUkcajlLQCwulZ9I9BWNVvwPEt/TdB2rDGi5GA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QGGSLakwPiahN1vfRDURmmOmR5qbS2pTPxVqf+ESrw19P0mr9P4BpVXM7AVQC+wvU
	 qx3V5ct0Or57Nfot5y//ABmzNE6mCCSah3nFpr/F9yok3bPhq9YQGhODPLnLDMhEF1
	 ztfVGqC4A8vSAZWGdbJ0C8aFaGXw6NwzlSAqUhiTmgjtWXWH/ZBIG7p6Q1Nl99Ok4M
	 ESkZRR1ROPd8xNcP6jPg0aRE3AzR05/dFGEUx6KrXwo6eehxlc+m4Vsad8QCsrQC1M
	 fQbR5RONU5FO9DWmlTaERNyF8PvTh0QtsDwZu5at4qckzaKEr2sTCxjQTC6qQdLksd
	 o/pHwz7ETnVHA==
Message-ID: <sashiko-outbox-293816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/13] phy: qualcomm: qcom-uniphy-pcie-28lp: Convert
 to PCIe/USB3 combo PHY driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-2-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-2-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:52:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom: Kconfig drops COMMON_CLK and HAS_IOMEM
  dependencies
- [Low] phy: qcom: renaming Kconfig symbol breaks existing .config files
--

commit a777103fc794d12ac8c330ae1ec7cdcd30d9c22b
Author: George Moussalem <george.moussalem@outlook.com>

phy: qualcomm: qcom-uniphy-pcie-28lp: Convert to PCIe/USB3 combo PHY driver

This commit renames the Qualcomm IPQ5332/IPQ5018 28lp PCIe UNIPHY driver
and its internal symbols to prepare for adding USB3 support, and drops the
unnecessary inline qualifier from qcom_uniphy_pcie_usb3_get_resources().

> diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
> index 7885e98c904e9..adafdf8b0870f 100644
> --- a/drivers/phy/qualcomm/Kconfig
> +++ b/drivers/phy/qualcomm/Kconfig
> @@ -173,19 +173,6 @@ config PHY_QCOM_M31_USB
>  	  management. This driver is required even for peripheral only or
>  	  host only mode configurations.
> =20
> -config PHY_QCOM_UNIPHY_PCIE_28LP
> -	bool "PCIE UNIPHY 28LP PHY driver"
> -	depends on ARCH_QCOM || COMPILE_TEST
> -	depends on COMMON_CLK
> -	depends on HAS_IOMEM
> -	depends on OF
> -	select GENERIC_PHY
> -	help
> -	  Enable this to support the PCIe UNIPHY 28LP phy transceiver that
> -	  is used with PCIe controllers on Qualcomm IPQ5332 chips. It
> -	  handles PHY initialization, clock management required after
> -	  resetting the hardware and power management.
> -
>  config PHY_QCOM_M31_EUSB
>  	tristate "Qualcomm M31 eUSB2 PHY driver support"
>  	depends on USB && (ARCH_QCOM || COMPILE_TEST)
> @@ -196,6 +183,17 @@ config PHY_QCOM_M31_EUSB
>  	  up of the associated USB repeater that is paired with the eUSB2
>  	  PHY.
> =20
> +config PHY_QCOM_UNIPHY_PCIE_USB3_28LP

[Severity: Low]
Won't renaming PHY_QCOM_UNIPHY_PCIE_28LP to PHY_QCOM_UNIPHY_PCIE_USB3_28LP
silently drop the driver from existing .config files?  Upgrading an
IPQ5018 or IPQ5332 config via make olddefconfig will disable PCIe PHY
support unless the original symbol name is kept.

> +	bool "Qualcomm IPQ5332 UNIPHY PCIe USB3 28LP PHY driver"
> +	depends on OF && (ARCH_QCOM || COMPILE_TEST)
> +	select GENERIC_PHY
> +	select MFD_SYSCON

[Severity: Medium]
Does dropping the COMMON_CLK and HAS_IOMEM dependencies cause build and
link regressions under COMPILE_TEST?

With CONFIG_OF=3Dy, CONFIG_COMPILE_TEST=3Dy and CONFIG_COMMON_CLK=3Dn,
phy_pipe_clk_register() fails to link against __clk_hw_register_fixed_rate
and devm_of_clk_add_hw_provider, regressing commit be8f23cebdb9 ("phy:
qcom: uniphy-28lp: add COMMON_CLK dependency").

Without HAS_IOMEM, selecting MFD_SYSCON triggers an unmet Kconfig direct
dependency warning (since MFD_SYSCON is inside if HAS_IOMEM), and
qcom_uniphy_pcie_usb3_get_resources() calls
devm_platform_get_and_ioremap_resource(), which requires CONFIG_HAS_IOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D2
