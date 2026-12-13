Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153700;
	b=bU8gvEmRUkqyuAv+15vDc/IkYe7J2rAj9HYOKfcHem5nVkbYm95X+6hKExy65JcDz5S9
	 IIEf/7ziVcZbZc+VECGRrUCSmO9fNG1W5sbYqRcQKqQ9gwWR3ovN0wWHI/L0DoCWGJ1qZ
	 Tjh/wRxSJP73RJ/saSkSpSTuyvG+uIgg9zJp234aVtKrHmL7q4XC41ZpBsFGYrC5CYa7m
	 XfOnUAk9kVFFTmPC2e0fXItZOFhZaKroPRLVHij2qZwvtnX3tOP7lda2C+R+q+ySm37Lj
	 16JN8IzjOkmP/ZkXD1S779+vANUMjdmI/6Xz0G0JMRY7zZUglmeV2xqvl3rgNjSh0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4jRHgI2XWtKTF31Q2yQ3jZa1Ooqlvh6WFHMcQAZ65ME=;
	b=K6yHMSdtxDfzZ9NdxT9GtsXU1UUU/xjMXMOxEbFb1b5ijbb/hUmeM4umGKlqfxx67NEi
	 /Oqeq+KPfbrznyUIW4SshaG9roZCfJrl2oZelm9vS1RnlNqncFwfnfFzl/lS6iPmWyk+F
	 W4DoCk0qEz2qQpHnbvEHStEiE4+edAojOc5LQtg8qg5exfBPvoQWv5cndzrXiulpaYMtA
	 vDDWOZ5riCMjzerLCSpHdqCW297vmO7X/rtynWeBpGktP1wc3eduQYt4IYnj1pUdnwcTP
	 RerdRRhMMpuy1WcZdXxORsgoO+b9BOq9q1uJAfOsWKSqBhk5Ygllgh7RlQv6awecdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq8H8l+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15C6606A334;
	Sun, 13 Dec 2026 09:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq8H8l+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396C91F00936;
	Sun, 13 Dec 2026 09:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153700;
	bh=4jRHgI2XWtKTF31Q2yQ3jZa1Ooqlvh6WFHMcQAZ65ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rq8H8l+I+zlyyILTFzCxE8eW4yGKbWoMFeodml/npqaGof9TveRIYXB/dgIaGFD+o
	 VP8YUd3nWQGA0NLkd3Q6boh2jd2+zag61pCzOZSYOHdv10xigLbweLZ9V5PACH+obp
	 OsUxkCPU621vKJ5cHTMEHQIDxzdRU0o6aYby3TTeKgOCCexiZ7pgpgmGN5L6LGQd3X
	 z7N7AT01GgzT/o1Z/IIUKrnxTdRsIZs0mKKUi741Dx5v60J+3FkEahuSiHkJ2xPhvE
	 ca1g9ZUE3LUPMTx0NfHYjlp7LM5JLHju1bEPEtpjBBN1Z3ZerYCXpgZdl3Wpw4hm4O
	 dP+GeagGm55Mw==
Message-ID: <sashiko-outbox-266544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] power: supply: Add MediaTek MT6375 charger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-7-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-7-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:21:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] power: supply: mt6375-charger: validate monitored-battery
  limits
- [Medium] power: supply: mt6375-charger: miss initial TCPM input
  current limit
- [Medium] power: supply: mt6375-charger: ignore battery info errors in
  probe
- [Medium] power: supply: mt6375-charger: premature psy registration
  races limit init
- [Low] power: supply: mt6375-charger: missing
  power_supply_put_battery_info()
- [Low] power: supply: mt6375: OTG enable TOCTOU race in
  mt6375_chg_get_property()
--

commit f859d618e71b71de08191d41ebba5f50b66c4f78
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

power: supply: Add MediaTek MT6375 charger

This commit adds a battery charger driver for the MediaTek MT6375 SubPMIC,
reporting charger input status, applying battery and Type-C current/voltage
limits, and providing the USB OTG VBUS boost regulator.

> diff --git a/drivers/power/supply/mt6375-charger.c b/drivers/power/supply=
/mt6375-charger.c
> new file mode 100644
> index 0000000000000..c0d8fe2f0097b
> --- /dev/null
> +++ b/drivers/power/supply/mt6375-charger.c

[ ... ]

> +static int mt6375_chg_get_property(struct power_supply *psy,
> +				   enum power_supply_property psp,
> +				   union power_supply_propval *val)
> +{
> +	struct mt6375_chg *chg =3D power_supply_get_drvdata(psy);
> +	unsigned int stat0;
> +	int ret;
> +
> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_ONLINE:
> +		ret =3D regmap_test_bits(chg->regmap, MT6375_REG_CHG_TOP1,
> +				       MT6375_OTG_EN_MASK);
> +		if (ret < 0)
> +			return ret;
> +		if (ret) {
> +			val->intval =3D 0;
> +			return 0;
> +		}
> +
> +		ret =3D regmap_read(chg->regmap, MT6375_REG_CHG_STAT0, &stat0);
> +		if (ret)
> +			return ret;
> +		val->intval =3D !!(stat0 & MT6375_PWR_RDY_MASK);
> +		return 0;

[Severity: Low]
Can POWER_SUPPLY_PROP_ONLINE transiently report 1 when OTG boost is enabled
concurrently?

mt6375_otg_enable() sets MT6375_OTG_EN_MASK under chg->lock, while
mt6375_chg_get_property() checks MT6375_OTG_EN_MASK and reads
MT6375_REG_CHG_STAT0 without holding chg->lock:

CPU0                              CPU1
mt6375_chg_get_property()
  regmap_test_bits(CHG_TOP1, ...)
  /* OTG_EN =3D=3D 0 */
                                  mt6375_otg_enable()
                                    guard(mutex)(&chg->lock)
                                    mt6375_chg_set_boost(chg, true)
                                    regulator_enable_regmap(rdev)
                                    /* VBUS ramps, PWR_RDY asserts */
  regmap_read(CHG_STAT0, &stat0)
  /* returns online =3D 1 */        <-- OTG boost reported as online

Taking chg->lock around the POWER_SUPPLY_PROP_ONLINE check would serialize
it with OTG boost transitions.

[ ... ]

> +	psy_cfg.drv_data =3D chg;
> +	psy_cfg.fwnode =3D dev_fwnode(dev);
> +	chg->psy =3D devm_power_supply_register(dev, &mt6375_chg_desc, &psy_cfg=
);
> +	if (IS_ERR(chg->psy))
> +		return dev_err_probe(dev, PTR_ERR(chg->psy),
> +				     "Failed to register the power supply\n");

[Severity: Medium]
Can sysfs reads and writes race with the initialization of chg->ichg_max_ua,
chg->cv_max_uv, and the hardware charge limits after
devm_power_supply_register() publishes chg->psy?

Once devm_power_supply_register() returns, sysfs callbacks are live while
probe is still setting temporary defaults (2 A / 4.45 V), reading
monitored-battery, and programming CV/ICHG without chg->lock:

CPU0                              CPU1
mt6375_chg_probe()
  devm_power_supply_register()
  /* psy is live; limits are 0 */
  chg->cv_max_uv =3D 4450000
  power_supply_get_battery_info()
                                  mt6375_chg_set_property()
                                    guard(mutex)(&chg->lock)
                                    mt6375_chg_set_cv(..., cv_max_uv)
                                    /* clamps to 4.45 V */  <-- data race
  chg->cv_max_uv =3D info->...
  mt6375_chg_set_cv(...)

Concurrent mt6375_chg_get_property() calls can also observe 0 or the
transient defaults.  Moving battery info parsing and initial CV/ICHG setup
into mt6375_chg_desc.init would complete initialization before device_add()
exposes the supply.

> +
> +	/* Charge settings from the monitored battery (as the vendor ones) */
> +	chg->ichg_max_ua =3D 2000000;
> +	chg->cv_max_uv =3D 4450000;
> +	ret =3D power_supply_get_battery_info(chg->psy, &info);
> +	if (!ret) {

[Severity: Medium]
Should mt6375_chg_probe() propagate errors from
power_supply_get_battery_info() instead of falling back to 4.45 V / 2.0 A?

monitored-battery is a required property in the DT binding.  If
power_supply_get_battery_info() fails (for example with -ENOMEM or -EINVAL
on malformed battery tables), probe silently programs 4.45 V and 2.0 A into
hardware, which can overcharge a 4.20 V or 4.35 V cell.

> +		if (info->constant_charge_current_max_ua > 0)
> +			chg->ichg_max_ua =3D info->constant_charge_current_max_ua;
> +		if (info->constant_charge_voltage_max_uv > 0)
> +			chg->cv_max_uv =3D info->constant_charge_voltage_max_uv;
> +	}

[Severity: Low]
Should power_supply_put_battery_info(chg->psy, info) be called once the two
limit values are copied?

info is never used again after this block, so omitting the put keeps
struct power_supply_battery_info and any parsed OCV/resistance tables
allocated for the lifetime of the power supply.

> +	ret =3D mt6375_chg_set_cv(chg, chg->cv_max_uv);
> +	if (!ret)
> +		ret =3D mt6375_chg_set_ichg(chg, chg->ichg_max_ua);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to set charge parameters\n");

[Severity: Medium]
Should chg->ichg_max_ua and chg->cv_max_uv be validated against the MT6375
hardware bounds (300..3150 mA and 3.90..4.71 V) before storing and
programming them?

If monitored-battery specifies a limit below the hardware minimum (such as
3.65 V for a LiFePO4 cell), mt6375_chg_set_cv() silently clamps it upward
to 3.90 V, exceeding the battery rating.  Conversely, limits above the
hardware maximum are clamped in hardware while
POWER_SUPPLY_PROP_CONSTANT_CHARGE_*_MAX still reports the unclamped DT
value.  Rejecting battery maxima below hardware minima and clamping values
above hardware maxima would keep hardware and sysfs consistent.

> +
> +	chg->psy_nb.notifier_call =3D mt6375_chg_psy_notifier;
> +	ret =3D power_supply_reg_notifier(&chg->psy_nb);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does registering only the notifier miss the initial input current limit if
the sibling tcpm-source-psy-* supply is already active?

otg-vbus-supply is optional in the MT6375 TCPC binding and both drivers are
tristate, so TCPM can probe and emit its initial PSY_EVENT_PROP_CHANGED
before power_supply_reg_notifier() runs (or in the window after
devm_regulator_register() unblocks a deferred TCPM probe).  In that case
AICR remains stuck at the 500 mA default until a later replug or contract
change.  Scanning existing supplies (e.g. via power_supply_for_each_psy())
after registering the notifier would pick up the active limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D7
