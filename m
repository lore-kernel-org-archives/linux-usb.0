Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153633;
	b=vB9/My5Uv07zv1xzTQhkqlrpqP2raKsHyC0JnR4zb5Sm/UE/6ySlKi6Xvc0pSlh1HyVC
	 gvy3/b0S8M3F0CXSJwKCqcXvkDDx4fNc/TeAiM4nzlnajUyvuyQy/yGm9kRsOn/4JsGZL
	 KE/LAZXcl+fwlSQ16czOYJgFGB1qM8QLrkvr3LW4lvec+jtmMyCkLvbwXyjwhaxIk68MZ
	 o35WcoJcvhqgv7vQG6UynAujCmawSz4nFeWWLcYgnlvfhAJNbG/Kk2BKo1NaBmkp6ZGmt
	 c1DOouvhV5LGySZzmZNePlxrfiGT/i23x223umPOg/C1pKREZXcOc672hIrEEsSTIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q7EvyBmpHCJ5G0ctrffyJwClilvIs0RujNvPy4uD9oI=;
	b=iCoUP8XfDykT3EIF6oQYLSmhCfncDaMalar9QRqMdgA7NamLxfcwd1TKh21L05SQGsAA
	 R+SXdGth4TzX7/YUBID/f4sYiw2Boc6B3IRuJttDF5vvcSsR4PVHvP4x9qNADrXQUZhjI
	 JzlsvQfUwvsosOgaNpv9ojmbLftXhOZU6mbd4vkrU3YcF1myudSfW376zhMdPr5mXb1uf
	 JJyP+OQBw0AxBm24L8izO9efY/BFPNDi0LJywBdHNhxuFLdgDeYhCa302rLP01kh4jBJU
	 h5YXYm6tyrdglquOto6MsfDWn6i5l46rS0SuAXk3rtS85LGm5PgZVn6DL+yNxoL0flg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDZyBiRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6F3606A31D;
	Sun, 13 Dec 2026 09:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDZyBiRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263831F00936;
	Sun, 13 Dec 2026 09:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153632;
	bh=q7EvyBmpHCJ5G0ctrffyJwClilvIs0RujNvPy4uD9oI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RDZyBiRpS8JRsXbeDjN/POeduux/qbLJUBGSWKu4dTTkOSnnjieRIEgYwWM7Nw008
	 mzvV632R7450LtvAYVY3BeoIdXy1HkCt88HS6YhrWxA0oD2os1eQZIUDC0LRGisDfw
	 XBKQfBuTHOW2TiSX9nzkISdgSFo84X+fAlhYKUfvDWgqH37mV5mjMzLCaFuC2MWu/5
	 WlgimHbcvLKBEy0rWrl5wHsjUWdGI2dRwNiope8CJ3ycnjFIepx8Ki5Miafecdlp/L
	 nQLCqYce9gKpouUg5vdCmf5GFlMANK+UDLb3Dv3uRGgc6hRBkKvqIu1EkLXNRugLkF
	 kZTqO/FULv2NQ==
Message-ID: <sashiko-outbox-266540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/11] power: supply: Add MediaTek MT6375 fuel gauge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-8-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-8-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:20:31 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] power: supply: mt6375-gauge: premature registration races with
  probe init
- [Medium] power: supply: mt6375-gauge: hardcoded 2000 uOhm override
  breaks scaling
- [Medium] power: supply: mt6375-gauge: EOC resync and NVMEM save rely
  on sysfs reads
- [Medium] power: supply: mt6375_gauge_probe() fails when CONFIG_NVMEM
  is disabled
- [Medium] power: supply: invalid -EINVAL voltage returned in
  mt6375_gauge_get_property()
- [Medium] power: supply: 32-bit CAR rollover corrupts SoC in
  mt6375_gauge_charge_now()
- [Low] power: supply: mt6375-gauge: hardcoded technology and redundant
  battery_info
- [Low] power: supply: broken OCV table check in mt6375_gauge_probe()
- [Low] power: supply: 64-bit divisor truncated by div_s64() in
  mt6375_gauge_scale()
- [Low] power: supply: s64-to-int truncation in
  mt6375_gauge_get_property()
- [Low] power: supply: stale latch read and ignored clear error in
  mt6375_gauge_read()
--

commit 6d4066088eb7ad0315e46bc11bd069f3d9c6318e
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

power: supply: Add MediaTek MT6375 fuel gauge

This commit adds a fuel gauge driver for the MediaTek MT6375 SubPMIC that
estimates initial battery capacity from OCV or an optional NVMEM cell, trac=
ks
charge via the GM30 coulomb counter, and reports NTC battery temperature.

> diff --git a/drivers/power/supply/mt6375-gauge.c b/drivers/power/supply/m=
t6375-gauge.c
> new file mode 100644
> index 0000000000000..a6de9e2a8e526
> --- /dev/null
> +++ b/drivers/power/supply/mt6375-gauge.c

[ ... ]

> +static s64 mt6375_gauge_scale(struct mt6375_gauge *gauge, s64 val)
> +{
> +	return div_s64(val * gauge->gain_uohm * gauge->cal_permille,
> +		       (s64)gauge->shunt_uohm * 1000);
> +}

[Severity: Low]
Does div_s64() truncate the 64-bit divisor here?

div_s64() takes a 32-bit signed s32 divisor, so (s64)gauge->shunt_uohm *
1000 is silently narrowed to s32.  Because mt6375_gauge_probe() accepts any
non-zero u32 for shunt-resistor-micro-ohms, values above S32_MAX / 1000
overflow s32, and multiples of 0x20000000 truncate to 0 and cause a
divide-by-zero.  mt6375_gauge_probe() also does not bound
mediatek,current-calibration-permille, allowing s64 overflow in the
numerator.  Using div64_s64() and validating both DT properties in probe
would avoid this.

[ ... ]

> +	ret =3D regmap_update_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +				 MT6375_FG_SW_READ_PRE | MT6375_FG_SW_CLEAR,
> +				 MT6375_FG_SW_READ_PRE);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read_poll_timeout(gauge->regmap, MT6375_REG_FGADC_CON2, =
st,
> +				       st & MT6375_FG_LATCHDATA_ST, 50, 1000);
> +	if (!ret)
> +		ret =3D regmap_raw_read(gauge->regmap, MT6375_REG_FGADC_CUR0,
> +				      &cur, sizeof(cur));
> +	if (!ret)
> +		ret =3D regmap_raw_read(gauge->regmap, MT6375_REG_FGADC_CAR0,
> +				      &car, sizeof(car));
> +
> +	/* Release the latch */
> +	ret2 =3D regmap_update_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +				  MT6375_FG_SW_READ_PRE | MT6375_FG_SW_CLEAR,
> +				  MT6375_FG_SW_CLEAR);
> +	if (!ret2)
> +		ret2 =3D regmap_read_poll_timeout(gauge->regmap, MT6375_REG_FGADC_CON2,
> +						st, !(st & MT6375_FG_LATCHDATA_ST),
> +						50, 1000);
> +	regmap_update_bits(gauge->regmap, MT6375_REG_FGADC_CON3,
> +			   MT6375_FG_SW_CLEAR, 0);

[Severity: Low]
Can mt6375_gauge_read() return stale CUR0 and CAR0 data if the latch is
already set?

If a previous latch release failed or timed out, or the bootloader left
MT6375_FG_SW_READ_PRE and MT6375_FG_LATCHDATA_ST asserted,
regmap_update_bits() sees the bits already match and skips the write.  The
poll then succeeds immediately and returns frozen data from the previous
cycle with status 0.

Also, the final regmap_update_bits() clearing MT6375_FG_SW_CLEAR ignores its
return value, so an I2C failure leaves MT6375_FG_SW_CLEAR asserted while
returning success.

[ ... ]

> +	/* End of charge: resync the reference to full */
> +	ret =3D mt6375_gauge_status(gauge, &status);
> +	if (!ret && status =3D=3D POWER_SUPPLY_STATUS_FULL) {
> +		gauge->ref_charge_uah =3D car;
> +		gauge->ref_capacity_uah =3D full;
> +	}

[Severity: Medium]
Can end-of-charge resyncs be missed and stale capacity remain in NVMEM
across reboots?

Both this 100% resync and mt6375_gauge_save_capacity() only run inside
mt6375_gauge_charge_now(), which is only invoked on CHARGE_NOW or CAPACITY
reads.  If the charger reaches CHG_STAT_DONE while suspended or between
polls and is then unplugged, the 100% resync is permanently missed.

Similarly, because mt6375_gauge_driver registers no shutdown or PM suspend
callback to flush soc_cell, a reboot without a recent sysfs read leaves
stale capacity in NVMEM that mt6375_gauge_init_capacity() will prefer over
the OCV estimate when within 15%.  Because power_supply_changed() is also
never called, userspace power managers receive no uevents on status or
capacity changes.

> +	now =3D gauge->ref_capacity_uah + car - gauge->ref_charge_uah;
> +	/* Clamp, and move the reference so it does not run away */
> +	if (now > full || now < 0) {
> +		now =3D clamp_t(s64, now, 0, full);
> +		gauge->ref_charge_uah =3D car;
> +		gauge->ref_capacity_uah =3D now;
> +	}
> +
> +	*uah =3D now;
> +	mt6375_gauge_save_capacity(gauge, DIV_ROUND_CLOSEST_ULL((u64)now * 100,=
 full));

[Severity: Medium]
Will 32-bit rollover of FGADC_CAR corrupt the tracked state of charge here?

mt6375_gauge_read() sign-extends and scales the 32-bit hardware counter to
s64 uAh before the delta is computed, and the driver never resets FGADC_CAR.
When the counter wraps by 1 LSB across 0x7fffffff and 0x80000000, car -
gauge->ref_charge_uah jumps by roughly 365 Ah (scaled), clamping now to 0 or
full, resetting the reference to that boundary, and persisting 0% or 100% to
soc_cell.  Computing the modular 32-bit tick difference
(s32)(raw_car - ref_raw_car) before scaling would preserve wraparound.

[ ... ]

> +	case POWER_SUPPLY_PROP_TECHNOLOGY:
> +		val->intval =3D POWER_SUPPLY_TECHNOLOGY_LION;
> +		return 0;

[Severity: Low]
Should POWER_SUPPLY_PROP_TECHNOLOGY come from monitored-battery instead of
being hardcoded to POWER_SUPPLY_TECHNOLOGY_LION?

Hardcoding this ignores device-chemistry from the monitored-battery DT node.
More generally, __power_supply_register() already populates psy->battery_in=
fo
and serves TECHNOLOGY, CHARGE_FULL_DESIGN, VOLTAGE_MIN_DESIGN, and
VOLTAGE_MAX_DESIGN automatically when omitted from desc->properties, so the
second power_supply_get_battery_info() call in mt6375_gauge_probe() also
creates a redundant copy.

[ ... ]

> +	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
> +		scoped_guard(mutex, &gauge->lock)
> +			ret =3D mt6375_gauge_read(gauge, NULL, &car);
> +		if (ret)
> +			return ret;
> +		val->intval =3D car;
> +		return 0;

[Severity: Low]
Can assigning s64 car to int val->intval silently wrap?

With valid parameters such as gain_uohm =3D 5000, shunt_uohm =3D 500, and
cal_permille =3D 1500, the scaled 32-bit coulomb counter reaches about
2.74e9 uAh, exceeding INT_MAX and wrapping negative in
POWER_SUPPLY_PROP_CHARGE_COUNTER.  Similarly, mt6375_gauge_read() assigns
the s64 result of mt6375_gauge_scale() to int *ua without clamping.

[ ... ]

> +	case POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN:
> +		val->intval =3D gauge->info->voltage_max_design_uv;
> +		return 0;
> +	case POWER_SUPPLY_PROP_VOLTAGE_MIN_DESIGN:
> +		val->intval =3D gauge->info->voltage_min_design_uv;
> +		return 0;

[Severity: Medium]
Can these cases return -22 (-EINVAL) as a valid microvolt reading?

power_supply_get_battery_info() initializes voltage_max_design_uv and
voltage_min_design_uv to -EINVAL when those optional properties are omitted
from monitored-battery, and mt6375_gauge_probe() does not check them.
Omitting these properties from mt6375_gauge_props[] lets power_supply_core
expose them from psy->battery_info only when present and valid.

[ ... ]

> +	/*
> +	 * 2 mOhm boards: the vendor driver takes the LSBs as they are whatever
> +	 * the gain selection reads (aries reads the 5 mOhm one), and a charger
> +	 * input step confirms it.
> +	 */
> +	if (gauge->shunt_uohm =3D=3D 2000)
> +		gauge->gain_uohm =3D 2000;

[Severity: Medium]
Does overriding gauge->gain_uohm on exact equality with 2000 break scaling
for calibrated values and other boards?

Setting shunt-resistor-micro-ohms to 2000 forces gain_uohm to 2000 (scale
1.0), whereas a slightly calibrated value like 1999 or 2001 uOhm keeps 5000
uOhm from FGADC_ANA_ELR4 (a 2.5x jump), contradicting the file header comme=
nt
that calibration is included in shunt-resistor-micro-ohms.  It also
mis-scales any other 2 mOhm board whose bootloader genuinely configured
FGADC_ANA_ELR4 for a different sense resistor.

[ ... ]

> +	gauge->soc_cell =3D devm_nvmem_cell_get(dev, "state-of-charge");
> +	if (IS_ERR(gauge->soc_cell)) {
> +		ret =3D PTR_ERR(gauge->soc_cell);
> +		if (ret !=3D -ENOENT)
> +			return dev_err_probe(dev, ret, "Failed to get the capacity storage\n"=
);
> +		gauge->soc_cell =3D NULL;
> +	}

[Severity: Medium]
Will mt6375_gauge_probe() fail when CONFIG_NVMEM is disabled?

BATTERY_MT6375 only depends on MFD_MT6375 and IIO, so it can be built with
CONFIG_NVMEM=3Dn, where devm_nvmem_cell_get() returns ERR_PTR(-EOPNOTSUPP).
Because only -ENOENT is ignored, probe fails even though the state-of-charge
NVMEM cell is optional.  Ignoring -EOPNOTSUPP as well avoids breaking this
configuration.

[ ... ]

> +	gauge->psy =3D devm_power_supply_register(dev, &gauge->desc, &cfg);
> +	if (IS_ERR(gauge->psy))
> +		return dev_err_probe(dev, PTR_ERR(gauge->psy),
> +				     "Failed to register the battery\n");
> +
> +	ret =3D power_supply_get_battery_info(gauge->psy, &gauge->info);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "No monitored-battery\n");

[Severity: High]
Can sysfs readers race with probe initialization after
devm_power_supply_register() publishes the device?

devm_power_supply_register() exposes world-readable sysfs attributes and
activates get_property() callbacks while gauge->info is still NULL and
ref_charge_uah, ref_capacity_uah, and saved_capacity are still zero:

CPU0                              CPU1
mt6375_gauge_probe()
  devm_power_supply_register()
    device_add()
    atomic_inc(&psy->use_cnt)
                                  sysfs read (e.g. charge_full)
                                    power_supply_get_property()
                                      mt6375_gauge_get_property()
                                        gauge->info->charge_full_design_uah
                                        <-- NULL pointer dereference
  power_supply_get_battery_info()

In the subsequent window before mt6375_gauge_init_capacity() acquires
gauge->lock, a concurrent CAPACITY or CHARGE_NOW read can also divide by an
unvalidated charge_full_design_uah <=3D 0 or overwrite soc_cell with a bogus
percentage computed from zeroed reference state before the stored SOC is
read.  Validating psy->battery_info and calling mt6375_gauge_init_capacity()
from a desc->init callback avoids this, since __power_supply_register() runs
it before publishing the device.

> +	if (!gauge->info->ocv_table_size[0])
> +		return dev_err_probe(dev, -EINVAL, "Battery has no OCV table\n");

[Severity: Low]
Is this missing-OCV-table check ever triggered for simple-battery nodes?

power_supply_get_battery_info() initializes ocv_table_size[] to -EINVAL
rather than 0, so !gauge->info->ocv_table_size[0] is false when no OCV table
is defined.  Probe then performs unnecessary gauge and ADC reads before
failing in mt6375_gauge_init_capacity() with a misleading error.  Checking
gauge->info->ocv_table_size[0] <=3D 0 or !gauge->info->ocv_table[0] would c=
atch
this here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D8
