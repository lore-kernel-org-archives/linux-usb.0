Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153533;
	b=iN/OEDAi1zz+2slC/Zr7TuNwsVcUcfuFZdMcUGrjAUGNaQ+Svo36IdCzcQko/JM8iG8Y
	 NzuMsiTiCEKWcZrXDox+tu+dbABRGnzrtzQ3lJ4AEyYt5g4yzL6UGamhGFZ8QRpg+BVJd
	 qJjiK927zx4T0HtMFnqi88emj1I7KOF5L+vCI9s1FkJgPfHoXrmlZbTNXFPHN/EttEdLz
	 BR21m/JzQxvnXnOIj11+sQTHvUNJjrEVvOAZCPFGLMXTv6ye/I521Mh2kWfz/bfaY9nv7
	 g8sTR87WwuxQWyv2OYpfAOwaYdAZSWE1U5HdlQjZNI/1DBCcYn1Grf9OX6sDtxlW/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OE1I1ghpS/LbOiG0WugqbPn9LXv9XWn59XwY3denkyU=;
	b=0Cl7oWNxF3WbgNXRKkr3XXsYJVA6HfpfQQHk5mSw8ZCQdANe7Jt34BSiaDYexA16k2Bc
	 8N90fvUA6UjWvBTD1eC5ZTBUqyYb9an5O6GZSjON0zPO+8chRGGFakuTBh1NotjzlIzXL
	 7MNfXQcKWklY+EKQy/pvKIx8xjb8V30/eGEsn2ZBcpZ5yaXfcAKQbixJuwOR1VTFsT1wj
	 PAIpzAag0Gwo2lA2k3VqkraerdexeFwYQ9nm5PgvytU/jOiBVl4UxGacyB9Xp0mvPtHfN
	 e7M+ozrEm+XUPpYyzDhRz0g9jpFinm0o5t+QDC2QTFJ6AJYVp79rAR0KnKWyIjnN6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN7iBpxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7898606A31D;
	Sun, 13 Dec 2026 09:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN7iBpxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CFE01F00936;
	Sun, 13 Dec 2026 09:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153532;
	bh=OE1I1ghpS/LbOiG0WugqbPn9LXv9XWn59XwY3denkyU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aN7iBpxl1q4FkFBkvaWCbYM1z5bHgp/XLSFjHxMqqkK0zh11n+I5l9Pvf/ciu0pyP
	 4ohHYefh7GYT/q2kJ80YkaXFI+p3M1pgvRZEL7zArN6emKEk6mhKhNTAEdrHYuupdz
	 cI4pOdAfg7lQF4A6jh7N2Jvj/RUGfbMOK1TnE1YJ4JgxV60e58KU1BG39yd4e1W41i
	 nKovVsH2pN7z7e5wpqwsW0O32EiDmcvVE0v+GEr+t78t82h+rjMRF89iJNyYcVlqFR
	 FeHcC8NNJq7Il4LNVJPAtuMfeeZhXCJcW2Kb9l8Rz25VVQx2xztfjL3YWjSls5HMmq
	 sqaYRTL53UPhQ==
Message-ID: <sashiko-outbox-266531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/11] iio: adc: Add MediaTek MT6375 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:18:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] iio: adc: mt6375_adc_read_channel() ignores -ETIMEDOUT and
  returns stale data
- [Medium] iio: adc: mt6375_adc_read_channel() writes idle 0 for VBATMON
  channel 0
- [Medium] iio: adc: mt6375_adc_probe() does not disable continuous ADC
  channels
- [Low] iio: adc: mt6375_adc_read_channel() clobbers MT6375_REG_ADC_CFG3
  bits 3:0
- [Low] iio: adc: mt6375_adc_probe() lacks teardown to disable ADC on
  error or unbind
- [Low] iio: adc: MT6375_ADC_FGCIC1 is dead code and missing from
  channel table
--

commit 823ef7487b0f83a83db374c7af00994e110c4167
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

iio: adc: Add MediaTek MT6375 ADC

This commit adds an IIO ADC driver for the MediaTek MT6375 SubPMIC covering
charger voltages and currents, USB Type-C pins, battery thermistor, and die
temperature.

> diff --git a/drivers/iio/adc/mt6375-adc.c b/drivers/iio/adc/mt6375-adc.c
> new file mode 100644
> index 0000000000000..acc3fe0330472
> --- /dev/null
> +++ b/drivers/iio/adc/mt6375-adc.c
> @@ -0,0 +1,272 @@

[ ... ]

> +static int mt6375_adc_read_channel(struct mt6375_adc *adc, int chan, int=
 *val)
> +{

[ ... ]

> +	if (chan !=3D MT6375_ADC_FGCIC1) {
> +		ret =3D regmap_write(adc->regmap, MT6375_REG_ADC_CFG3,
> +				   chan << MT6375_ONESHOT_SHIFT);

[Severity: Low]
Can this regmap_write() clobber bits 3:0 of MT6375_REG_ADC_CFG3?
MT6375_ONESHOT_MASK only covers bits 7:4, so regmap_update_bits() would
preserve any reset or bootloader configuration in the lower nibble.

> +		if (ret)
> +			return ret;
> +		fsleep(MT6375_ADC_CONV_US);
> +	}

[Severity: Medium]
Does reading MT6375_ADC_VBATMON (channel 0) fail to start a conversion?

With chan =3D=3D 0, this writes 0 << MT6375_ONESHOT_SHIFT to MT6375_REG_ADC=
_CFG3,
which is the idle value that the poll loop below checks for.  Reading
in_voltage0_raw sleeps 4400 us, exits the poll immediately, and returns sta=
le
or zero data from MT6375_REG_ADC_MONRPTH.

> +
> +	ret =3D regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3, regv=
al,
> +				       !(regval & MT6375_ONESHOT_MASK),
> +				       MT6375_ADC_POLL_US, MT6375_ADC_TIMEOUT_US);
> +	if (ret && ret !=3D -ETIMEDOUT)
> +		return ret;

[Severity: Medium]
Why is -ETIMEDOUT ignored here?  If a conversion does not finish before the
poll timeout, falling through reads stale report register contents and
returns IIO_VAL_INT to userspace or in-kernel consumers such as the fuel
gauge.

[ ... ]

> +static const struct iio_chan_spec mt6375_adc_channels[] =3D {

[ ... ]

> +	MT6375_ADC_CHAN(SBU1, IIO_VOLTAGE, 0),
> +	MT6375_ADC_CHAN(SBU2, IIO_VOLTAGE, 0),
> +	MT6375_ADC_CHAN(BATON, IIO_VOLTAGE, 0),
> +	MT6375_ADC_CHAN(BIF_VREF, IIO_VOLTAGE, 0),
> +};

[Severity: Low]
Should MT6375_ADC_FGCIC1 be listed in mt6375_adc_channels[], or should the
special case in mt6375_adc_read_channel() be removed?

include/dt-bindings/iio/adc/mediatek,mt6375-adc.h exposes MT6375_ADC_FGCIC1
(16), but omitting it here makes the chan !=3D MT6375_ADC_FGCIC1 branch dead
code and causes mt6375_adc_xlate() to reject DT references to channel 16
with -EINVAL.  mt6375_adc_scale() also lacks a case for it.

[ ... ]

> +static int mt6375_adc_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	/* Keep the ADC enabled, no continuous channels */
> +	ret =3D regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				 MT6375_ADCEN_MASK, MT6375_ADCEN_MASK);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does this leave continuous ADC channels enabled if reset defaults or the
bootloader turned them on?

The comment says "no continuous channels", and MT6375_REG_ADC_CHEN and
MT6375_ZCVEN_MASK are defined above, but neither is cleared here.  Active
background channels waste power and can contend with oneshot conversions in
mt6375_adc_read_channel().

> +
> +	indio_dev->name =3D "mt6375-adc";
> +	indio_dev->info =3D &mt6375_adc_info;
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +	indio_dev->channels =3D mt6375_adc_channels;
> +	indio_dev->num_channels =3D ARRAY_SIZE(mt6375_adc_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}

[Severity: Low]
Should mt6375_adc_probe() register a devm_add_action_or_reset() callback to
clear MT6375_ADCEN_MASK?

If devm_iio_device_register() fails or the driver is later unbound, the ADC
block is left enabled in MT6375_REG_ADC_CFG1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D6
