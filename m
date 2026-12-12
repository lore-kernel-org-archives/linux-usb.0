Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099743;
	b=HGmDEPo+OewmB1x8WT/AtENc2q4swSJc4ZNwyn+I6dio4F7jvStTiPfg9AcFjWUQt0TJ
	 irmVXfuPiJx05zYu2o9UMsQsuzy1JFz/QH/SE4QqyygCXra64ARrV2HlQPX2m7no7uQOy
	 f5tqikgLReYA9cjn9oIbnidN+ONXL45EfFh+OZt/g45kPxBeTyOPSltoIb5OXLjbF09T+
	 5PKNlJkoVSGijWYWH6fpPhUpQLRC7tTEMnk0Z3pDIvPoQ+3Q8PmrQiIh4YlYlKpFxClny
	 kyaSSEdq4JGRV4bS0PA/zn+I1q20v512EROQTgmovbiOWUz2dRuBIi7Obi3hDbh09qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6iSK8jqrb7hT6GgOEs9gQ+e3QEe7AUMBm768gaaobKM=;
	b=oXQ4A+3marY8GjvlXDbJpZNVGsypRY8NoT0spQWmoLXvqdY1oavqu0VxXL9rjR1AIMIj
	 1IgCnG0BL9ZhT1SNVvdKW0uaCB1ax1HA2qHH9EHLLM+RLKT8cHdFTewf5+ejZit/ZrY7g
	 Q8x64/u0UKlYC8RlicRVGzqj5i5rDmVToyDosnbsHe3Bn0Wvjeq1rOh5SYmE0zPBok7/G
	 rXXqxM5qIoZ7+aXNKLSzB3x8PCA3my9H+Kqk8Q3PyJXgAaiFoTBFESRPEKDWFnslvs9MT
	 hPnKlv8aWAENz00GbeCnD39LnxxueM2MmOLuAQsTwJRkrMeHhKF+88Tj6PlQ3kXuw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvxmzJJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90507606A31A;
	Sat, 12 Dec 2026 18:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvxmzJJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B6D1F00936;
	Sat, 12 Dec 2026 18:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099743;
	bh=6iSK8jqrb7hT6GgOEs9gQ+e3QEe7AUMBm768gaaobKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JvxmzJJeyCf4u0VhzRmO6HlZp6PtpaUSgVF4kG37itslC4NrBn+lEWh9Sl3EejCqu
	 spJks0VJAIDFaQtanbTEoOzqOUFJILv1bS4/pXeWgEmW9rKVpJCY7/RucxH2TaQxd0
	 W0ACfBZAzlRjyfmuzVNoKSG1naD1/Ojb4jwRiBc+x3KPIJM9vpi8CnQ/1XKZp/YULK
	 v6THDBvcAwY4jHmjCNc+k3Z4SU3i+97chGj2HJkpnKhmh8zBrq/2N1GSAzVYZxdFt7
	 //zoVQuOk/C+QKTrPLdqiFX+73R711lRmXTKjiW/HYjFzlQoPWe8GNjdDIQkzuBnxz
	 HpEjq7z5jBvLQ==
Message-ID: <sashiko-outbox-265868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] usb: dwc3: dwc3-generic-plat: Add ST STM32MP2 DWC3
 xHCI USB controller glue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>, linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212180652.160145-1-marex@nabladev.com>
References: <20261212180652.160145-1-marex@nabladev.com>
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
Date: Sat, 12 Dec 2026 18:22:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc3: STM32MP25 USB3DRCR not restored in
  dwc3_generic_resume()
- [Medium] usb: dwc3: USB_DWC3_GENERIC_PLAT missing select MFD_SYSCON
  for STM32MP25
- [Low] usb: dwc3: duplicate dev_err_probe() on st,syscfg lookup failure
--

commit aa0760daf9b07e68489aeeaaa214cc0218bf011d
Author: Marek Vasut <marex@nabladev.com>

usb: dwc3: dwc3-generic-plat: Add ST STM32MP2 DWC3 xHCI USB controller glue

This commit adds ST STM32MP2 glue support to the generic DWC3 platform
driver, configuring the SYSCFG USB3DRCR register during probe.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index ad09065825057..b32fcbf8ce211 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c

[ ... ]

> @@ -86,6 +93,39 @@ static int dwc3_spacemit_k1_init(struct dwc3_generic *=
dwc3g)
>  	return 0;
>  }
> =20
> +static int dwc3_stm32mp25_init(struct dwc3_generic *dwc3g)
> +{
> +	struct device *dev =3D dwc3g->dev;
> +	bool ovrcur_polarity_low =3D device_property_read_bool(dev, "over-curre=
nt-active-low");
> +	bool prt_pwr_ctrl =3D device_property_read_bool(dev, "st,enable-port-po=
wer-control");
> +	bool vbusen_polarity_low =3D device_property_read_bool(dev, "st,vbusen-=
active-low");
> +	bool usb2only_conf =3D false;
> +	struct regmap *regmap;
> +	u32 drcr;
> +
> +	if (device_property_match_string(dev, "phy-names", "usb3-phy") < 0)
> +		usb2only_conf =3D true;
> +
> +	regmap =3D syscon_regmap_lookup_by_phandle_args(dev->of_node, "st,syscf=
g", 1, &drcr);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap), "No st,syscfg phandle speci=
fied\n");

[Severity: Medium]
Should USB_DWC3_GENERIC_PLAT in drivers/usb/dwc3/Kconfig select
MFD_SYSCON?

Neither USB_DWC3_GENERIC_PLAT nor ARCH_STM32 selects MFD_SYSCON.  When
CONFIG_MFD_SYSCON is disabled, syscon_regmap_lookup_by_phandle_args()
returns ERR_PTR(-ENOTSUPP) from its stub, causing st,stm32mp25-dwc3 to
fail probe unconditionally with a misleading message.

[Severity: Low]
Does calling dev_err_probe() here duplicate the one in
dwc3_generic_probe()?

dwc3_generic_probe() already passes a non-zero plat_config->init()
return to dev_err_probe().  On lookup failure this emits two dev_err()
lines, and on -EPROBE_DEFER the second call overwrites the specific
deferred probe reason with "failed to init platform".

> +
> +	return regmap_update_bits(regmap, drcr,
> +				  STM32MP2_USB3DRCR_HOST_PORT_POWER_CONTROL_PRESENT |
> +				  STM32MP2_USB3DRCR_OVRCUR_POLARITY |
> +				  STM32MP2_USB3DRCR_VBUSEN_POLARITY |
> +				  STM32MP2_USB3DRCR_USB2ONLYD |
> +				  STM32MP2_USB3DRCR_USB2ONLYH,
> +				  FIELD_PREP(STM32MP2_USB3DRCR_HOST_PORT_POWER_CONTROL_PRESENT,
> +					     prt_pwr_ctrl) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_OVRCUR_POLARITY,
> +					     ovrcur_polarity_low) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_VBUSEN_POLARITY,
> +					     vbusen_polarity_low) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_USB2ONLYD, usb2only_conf) |
> +				  FIELD_PREP(STM32MP2_USB3DRCR_USB2ONLYH, usb2only_conf));
> +}

[Severity: Medium]
Will these SYSCFG USB3DRCR settings be lost across system
suspend/resume?

dwc3_generic_resume() only re-enables clocks and calls dwc3_pm_resume(),
and neither stm32mp2-syscfg nor syscon saves SYSCFG across power-loss
sleep.  After resume, USB3DRCR reverts to 0, losing USB2ONLYH/USB2ONLYD
or inverting over-current and VBUS polarity settings.

A dedicated resume or reconfigure hook (rather than re-running
plat_config->init(), which allocates devm resources on other platforms
like SpacemiT K1) could restore USB3DRCR before dwc3_pm_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180652.1601=
45-1-marex@nabladev.com?part=3D1
