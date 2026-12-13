Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181727;
	b=4rPWugztcgm/sQYLW7WUQjGovs2GudEtdLvkNM5+8W2ygy/nLBikgZ+8almtAVzdfi3b
	 Pr6miZM+nyj7JgVi+u/k3sbVSjeeI5X10vzKSS9p0Lu2/GGWkFjntIxwM1+TdmOH3SV2F
	 pAFARa81ha3oLPE3xoBW2ps2+G+6K7NnAKRvMwP7ECfe4TdpyZ2C1YYpxPjlike5x85Na
	 Io+ND67MgYpWMZYQ2Cm0Sw02TRdDDuqn8yK1VimOsgAesiHzSke4vIIKdFc6OyII9aajT
	 PUZQWDcXhY3s9RaeBVBigi9zcEJhZbUfbRNn0RUNZ/JThMiCNRqEW1XKaumIAVpFpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oM/ytTPunUKlC6antoxObqXEBWVXidyVrsaNmofhxRM=;
	b=qibjt2riQc3SMHKh7sG3MYdufsUu3DAZzkq+FAxPBNNouiuaEYHdVHzBDzf+mKmEdB9s
	 p8+DFG3SSO5aMlQ+bunrT/zrFiGH3gsoQ/G9sEl1KatZ5qStNIuQeH4CYKADyf1k0voQQ
	 4g74JaK0LWaKCEiBGF8Y0BXbvHoSaxZjjC1YtrFxOG0tVEz6qm0UQL9R23Twx4vVOuzH6
	 /A9UmAA1hGf/0Asg1l7e/K0BynswqXo2IERjOW2GPaXWvwjGHQkGNdr/i3NUa+YffjF3E
	 W79Xd/FsSoKC1TALIBCpmJJGBzloRxj1aj+FXv16P6uhPqcUyzI2qD/us4pdsPu4iDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USGfEXYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87679606A31D;
	Sun, 13 Dec 2026 17:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=USGfEXYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30371F01562;
	Sun, 13 Dec 2026 17:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181727;
	bh=oM/ytTPunUKlC6antoxObqXEBWVXidyVrsaNmofhxRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=USGfEXYqDyZUcheiYWXHyt3IXJITbMf2NV8kGD1hGnXAYqUcBHCniLHC5TC+zcLIi
	 f15BsvXbUYdxpdM5LinuFNlCNn5+f1L7bf6qtNyTqqhkqynC7znVu43mr/mEZKEFZE
	 7P+ffs4gkGOI0aV0zlouyEcuU5MaFO+VPqAdNJOJe/FYvb+n05C1oTfXTf1Jm1PHyy
	 jIbKWRXMdfYBlDWGvsgNnXB+DOFhFfkteinfm7thlT7n08yn8/SpnXN2MGDL3kftX8
	 96zhBtq3Y15c1vuFzElQdc2ZI3xEFSk1PaMR7Wa8p5otJTTuQ1C6pRdJSfjBPbVc7d
	 auNBBPETXV83A==
Message-ID: <sashiko-outbox-267040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/12] power: supply: Add MediaTek MT6375 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-8-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-8-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:08:46 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] power: supply: mt6375-gauge: missing IIO_CONSUMER namespace
  import
- [Medium] power: supply: mt6375-gauge: gauge->psy publication race in
  probe
- [Medium] power: supply: mt6375-gauge: uncanceled work in
  mt6375_gauge_shutdown()
- [Medium] power: supply: mt6375-gauge: unfreezable work can access
  suspended I2C bus
- [Low] power: supply: mt6375-gauge: deprecated system_wq in
  external_power_changed
- [Low] power: supply: mt6375-gauge: regmap_update_bits() may skip
  trigger writes
--

commit 059a6d5cec6d700147c62d542d2bde5981aa9576
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

power: supply: Add MediaTek MT6375 fuel gauge

This commit adds a fuel gauge driver for the MediaTek MT6375 SubPMIC that
tracks battery state of charge via OCV estimation and coulomb counting, and
reports battery voltage, current, and temperature.

> diff --git a/drivers/power/supply/mt6375-gauge.c b/drivers/power/supply/m=
t6375-gauge.c
> new file mode 100644
> index 0000000000000..014feff3c1c54
> --- /dev/null
> +++ b/drivers/power/supply/mt6375-gauge.c
> @@ -0,0 +1,702 @@

[ ... ]

> +static int mt6375_gauge_release_latch(struct mt6375_gauge *gauge)
> +{
> +	unsigned int st;
> +	int ret, ret2;
> +
> +	ret =3D regmap_update_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +				 MT6375_FG_SW_READ_PRE | MT6375_FG_SW_CLEAR,
> +				 MT6375_FG_SW_CLEAR);
> +	if (!ret)
> +		ret =3D regmap_read_poll_timeout(gauge->regmap, MT6375_REG_FGADC_CON2,
> +					       st, !(st & MT6375_FG_LATCHDATA_ST),
> +					       50, 1000);
> +	ret2 =3D regmap_clear_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +				 MT6375_FG_SW_CLEAR);
> +
> +	return ret ?: ret2;
> +}
> +
> +/* Latch and read the current (uA) and the raw coulomb counter */
> +static int mt6375_gauge_read(struct mt6375_gauge *gauge, int *ua, u32 *r=
aw_car)
> +{
> +	unsigned int st;
> +	__le32 car;
> +	__le16 cur;
> +	int ret, ret2;
> +
> +	lockdep_assert_held(&gauge->lock);
> +
> +	/* Data still latched from an earlier failed read would be stale */
> +	ret =3D regmap_read(gauge->regmap, MT6375_REG_FGADC_CON2, &st);
> +	if (!ret && (st & MT6375_FG_LATCHDATA_ST))
> +		ret =3D mt6375_gauge_release_latch(gauge);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +				 MT6375_FG_SW_READ_PRE | MT6375_FG_SW_CLEAR,
> +				 MT6375_FG_SW_READ_PRE);

[Severity: Low]
Can regmap_update_bits() skip writing MT6375_REG_FGADC_CON3 when recovering
from a failed read or latch release?

If polling MT6375_FG_LATCHDATA_ST fails in mt6375_gauge_read() and the
subsequent regmap_update_bits() in mt6375_gauge_release_latch() also fails,
regmap_clear_bits() only clears MT6375_FG_SW_CLEAR, leaving
MT6375_FG_SW_READ_PRE set while MT6375_FG_LATCHDATA_ST is still clear.  On
the next read, regmap_update_bits() sees the register already matches the
target bits and skips the bus write.  A similar skip happens for
MT6375_FG_SW_CLEAR if mt6375_gauge_release_latch() fails both the poll and
regmap_clear_bits().

If the GM30 hardware requires a bus write to trigger latching or clearing,
subsequent gauge reads will fail to recover.  Using regmap_write_bits() and
clearing both control bits on release avoids skipping the write.

[ ... ]

> +/* Report the new charging status soon after the charger input changes */
> +static void mt6375_gauge_external_power_changed(struct power_supply *psy)
> +{
> +	struct mt6375_gauge *gauge =3D power_supply_get_drvdata(psy);
> +
> +	mod_delayed_work(system_wq, &gauge->work, MT6375_SUPPLY_SETTLE);
> +}

[Severity: Low]
Should this use system_percpu_wq instead of system_wq?

system_wq is flagged __WQ_DEPRECATED, so queueing onto it triggers a
pr_warn_once() deprecation warning in __queue_work() on the first external
power change.  It also mixes system_wq with system_percpu_wq, which
schedule_delayed_work() uses for gauge->work in mt6375_gauge_probe() and
mt6375_gauge_update().

[ ... ]

> +	/* The supply may report changes as soon as it is registered */
> +	gauge->last_capacity =3D -1;
> +	INIT_DELAYED_WORK(&gauge->work, mt6375_gauge_update);
> +
> +	gauge->psy =3D devm_power_supply_register(dev, &gauge->desc, &cfg);
> +	if (IS_ERR(gauge->psy))
> +		return dev_err_probe(dev, PTR_ERR(gauge->psy),
> +				     "Failed to register the battery\n");
> +
> +	/* Stopped before the supply goes away, and kept from being requeued */
> +	ret =3D devm_add_action_or_reset(dev, mt6375_gauge_stop_update, gauge);
> +	if (ret)
> +		return ret;
> +	schedule_delayed_work(&gauge->work, MT6375_UPDATE_PERIOD);

[Severity: Medium]
Can mt6375_gauge_update() pass a NULL gauge->psy to power_supply_changed()
during probe?

__power_supply_register() increments psy->use_cnt and enables supplier
notifications before returning psy to mt6375_gauge_probe():

CPU0                            CPU1
mt6375_gauge_probe()
  devm_power_supply_register()
    __power_supply_register()
      mt6375_gauge_init(psy)
      device_add()
      atomic_inc(&psy->use_cnt)
                                power_supply_changed(charger_psy)
                                  ...
                                  mt6375_gauge_external_power_changed()
                                    mod_delayed_work(..., &gauge->work, ...)
  ...                           mt6375_gauge_update()
                                  power_supply_changed(gauge->psy)
                                    <-- NULL pointer dereference
  gauge->psy =3D psy;

Because gauge->last_capacity starts at -1, the first update always calls
power_supply_changed(gauge->psy).  Once gauge->work is queued by
mt6375_gauge_external_power_changed(), the later schedule_delayed_work() is
a no-op and provides no ordering with the plain store to gauge->psy.
Assigning gauge->psy =3D psy inside mt6375_gauge_init() before device_add()
eliminates the race.

[ ... ]

> +/* Keep the latest capacity for the next boot */
> +static void mt6375_gauge_shutdown(struct platform_device *pdev)
> +{
> +	struct mt6375_gauge *gauge =3D platform_get_drvdata(pdev);
> +	int uah;
> +
> +	if (gauge)
> +		mt6375_gauge_charge_now(gauge, &uah);
> +}

[Severity: Medium]
Should mt6375_gauge_shutdown() stop gauge->work before returning?

device_shutdown() only invokes driver .shutdown callbacks and does not run
devm release actions, so mt6375_gauge_stop_update() never runs on reboot or
poweroff.  Without calling disable_delayed_work_sync(&gauge->work) first,
gauge->work can fire or be re-armed by mt6375_gauge_external_power_changed()
and issue regmap/I2C transfers or NVMEM writes after parent devices have
already shut down.

[ ... ]

> +static struct platform_driver mt6375_gauge_driver =3D {
> +	.driver =3D {
> +		.name =3D "mt6375-gauge",
> +		.of_match_table =3D mt6375_gauge_of_match,
> +	},
> +	.probe =3D mt6375_gauge_probe,
> +	.shutdown =3D mt6375_gauge_shutdown,
> +};

[Severity: Medium]
Can gauge->work run while the parent I2C bus is suspended?

mt6375_gauge_driver has no dev_pm_ops to stop gauge->work across suspend,
and the work is queued on unfreezable workqueues (system_percpu_wq and
system_wq).  If the periodic or supply-settle timer fires after
mtk_i2c_suspend_noirq() marks the parent I2C adapter suspended,
mt6375_gauge_update() attempts an I2C transfer via regmap_read(), triggering
a "Transfer while suspended" dev_WARN() in __i2c_check_suspended() and
failing with -ESHUTDOWN.

[ ... ]

> +MODULE_DESCRIPTION("MediaTek MT6375 fuel gauge driver");
> +MODULE_LICENSE("GPL");

[Severity: High]
Is MODULE_IMPORT_NS("IIO_CONSUMER") missing here?

devm_iio_channel_get() and iio_read_channel_processed_scale() are exported
in the IIO_CONSUMER namespace, so building CONFIG_BATTERY_MT6375=3Dm fails =
at
modpost without it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D8
