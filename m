Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181359;
	b=NCc9xvVN0APClTRpc0VIZphRs6A3csT8W4WUwfIUkJZ2XCWyeJ7g8Fz300Ol8DWNJXcM
	 KTG2tA3Ha20JCxraZNirnATwPwCdW3GlXMdC7C5191OUupV2tQBU1C4B+AhhdPQetcUie
	 KVhsJG9Bf/cwIX5z4hcx5NdXuyCqz2ogowf8EiAhXTeNdemyontjfcVv3453peamuGj9y
	 w7SrvSqpjeGpdxUW9Ff60zFR7YlFKBAl/yPLTOh8Ts+g2b6uijzBcv4Z//951t34DkGxh
	 UNf2K8NnvW8KNWTcLu6WIgnHhVMXsnMiXzCoDHqrDK5Js1J3urOvSIMRL5mqjOKeQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lzIECHpQLOjTzd9QZ5yngFAWnhs72UkvDiE/87uK2Gc=;
	b=K6c1CH4KP+8xdmhhsuq6JXVugU8YBkV5fZFQ1IUsp7BdJ7u0k0wJ3UoWRDWPo5ZZwczz
	 nbYiV+s/b0eaVfLJ7QfqZtRxhZOVhPjwxrCx7T0gXulXhUSSMIhq9Dhu+L+wAnU0oaOm9
	 ocj2ab24ehhMWgsxWXvMPX+NKmxOv0vTwQOMYyO28rUi7ZiAIQTwbvx25thKINiy62vA7
	 e5dCIE46hEuXBLkObaxQB4IT7yRaCIdTnorVRdftm95UmBUyIP9ptgCwWuzfsuggvfts1
	 wcXNMIoe7afZBGnG+4PcghPC8rThCWBs0jEp8iljKnfgOyyzJ6znL1dwB4Z2p0LQRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/F9EQqO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B067A606A31D;
	Sun, 13 Dec 2026 17:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/F9EQqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A8A1F01562;
	Sun, 13 Dec 2026 17:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181359;
	bh=lzIECHpQLOjTzd9QZ5yngFAWnhs72UkvDiE/87uK2Gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P/F9EQqO0lZFfE3BeB7nJwnvSvOD+B55ctj0RESyt/PqVTsnhq5q+8Vb4tXQZHlMh
	 TB96ifNIUwePGFTMHAWcxH7LLw0CLfJ7BwD5CpQB52GEpPqe7OyW8DgaLbPo25SwpG
	 LaMJaooeoOJY4CYkyJtMvQa//hW5jyaNb67S4oG6S/RU7lqi0A7oZzZxBN/1KZuFvb
	 AS4SJ2pYbaEmaDsCoHjVGT4IF8SW6rQSusM32fb9zCvcI1nGKWODDqrGaeRJocth6C
	 dRd2dslCUZp+dhAJ8d7iWd71CGpgSW6OIsuqV7/Ww1We7cxjFtrYdv4M+ojdQXALMU
	 RBTOsegPoU2Kg==
Message-ID: <sashiko-outbox-267020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/12] iio: adc: Add MediaTek MT6375 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:02:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] iio: adc: mt6375-adc: regmap_update_bits() can skip one-shot
  trigger write
- [Low] iio: adc: mt6375-adc: ADC left enabled if CHEN write fails in
  probe()
- [Low] iio: adc: mt6375-adc: mt6375_adc_xlate() accepts invalid nargs
  counts
- [Low] iio: adc: keep MEDIATEK_MT6375_ADC sorted alphabetically in
  Kconfig
--

commit 7874cad90a78be19fc574c515e51b02a41169883
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

iio: adc: Add MediaTek MT6375 ADC

This commit adds an IIO ADC driver for the MediaTek MT6375 SubPMIC covering
charger, Type-C, battery thermistor, and die temperature channels.

> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> index 560f7c16d84f7..160d947dd28a5 100644
> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1312,6 +1312,15 @@ config MEDIATEK_MT6360_ADC
>  	  is used in smartphones and tablets and supports a 11 channel
>  	  general purpose ADC.
> =20
> +config MEDIATEK_MT6375_ADC
> +	tristate "MediaTek MT6375 SubPMIC ADC"
> +	depends on MFD_MT6375
> +	help
> +	  Say Y or M here to support the ADC of the MediaTek MT6375 SubPMIC,
> +	  which measures the charger input, battery and system voltages, the
> +	  input and battery currents, the USB Type-C pin voltages and the
> +	  battery and die temperatures.
> +
>  config MEDIATEK_MT6370_ADC
>  	tristate "MediaTek MT6370 ADC driver"
>  	depends on MFD_MT6370

[Severity: Low]
Should MEDIATEK_MT6375_ADC be placed after MEDIATEK_MT6370_ADC to keep
drivers/iio/adc/Kconfig sorted alphabetically? The MediaTek entries here
and in drivers/iio/adc/Makefile follow alphabetical order.

> diff --git a/drivers/iio/adc/mt6375-adc.c b/drivers/iio/adc/mt6375-adc.c
> new file mode 100644
> index 0000000000000..732a755189981
> --- /dev/null
> +++ b/drivers/iio/adc/mt6375-adc.c

[ ... ]

> +	} else {
> +		ret =3D regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG3,
> +					 MT6375_ONESHOT_MASK,
> +					 FIELD_PREP(MT6375_ONESHOT_MASK, chan));
> +		if (ret)
> +			return ret;
> +		fsleep(MT6375_ADC_CONV_US);
> +
> +		ret =3D regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3,
> +					       regval,
> +					       !(regval & MT6375_ONESHOT_MASK),
> +					       MT6375_ADC_POLL_US,
> +					       MT6375_ADC_TIMEOUT_US);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can regmap_update_bits() skip the one-shot trigger write here?

If a previous conversion times out in regmap_read_poll_timeout(),
MT6375_ONESHOT_MASK stays set to chan. Because regmap_update_bits() uses
force =3D false, a subsequent read of the same channel skips the I2C write
and keeps returning -ETIMEDOUT until another channel is read.

Using regmap_write_bits() to start the conversion and clearing
MT6375_ONESHOT_MASK on poll timeout avoids skipped trigger writes.

[ ... ]

> +static int mt6375_adc_xlate(struct iio_dev *indio_dev,
> +			    const struct fwnode_reference_args *iiospec)
> +{
> +	if (!iiospec->nargs)
> +		return 0;
> +
> +	for (unsigned int i =3D 0; i < indio_dev->num_channels; i++)
> +		if (indio_dev->channels[i].channel =3D=3D iiospec->args[0])
> +			return i;
> +
> +	return -EINVAL;
> +}

[Severity: Low]
Should mt6375_adc_xlate() reject specifier counts other than 1?

The mediatek,mt6375.yaml binding fixes #io-channel-cells to 1, but
returning 0 when !iiospec->nargs silently binds a 0-cell specifier to
channel 0 (MT6375_ADC_VBATMON) and extra cells are ignored. Checking
iiospec->nargs !=3D 1 and returning -EINVAL enforces the binding.

[ ... ]

> +	/* Enable the ADC with only one-shot conversions */
> +	ret =3D regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				 MT6375_ADCEN_MASK | MT6375_ZCVEN_MASK |
> +				 MT6375_VBATMON_EN_MASK, MT6375_ADCEN_MASK);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_raw_write(adc->regmap, MT6375_REG_ADC_CHEN,
> +			       &(__le16){ 0 }, sizeof(__le16));
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(dev, mt6375_adc_disable, adc);
> +	if (ret)
> +		return ret;

[Severity: Low]
Does this leave MT6375_ADCEN_MASK enabled in hardware if the
MT6375_REG_ADC_CHEN write fails?

mt6375_adc_probe() returns before devm_add_action_or_reset() registers
mt6375_adc_disable(). Registering the devm action right after enabling
MT6375_ADCEN_MASK, or clearing MT6375_REG_ADC_CHEN beforehand, keeps
teardown balanced on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D6
