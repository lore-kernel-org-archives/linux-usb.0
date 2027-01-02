Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900384;
	b=fc81RFvgtizeu8eaeuzgPqDHpKxOEThtCDuZ/k8EPmYSYNPwSQ34mdIde23QbDZRrRsc
	 BKOFOkfr6TEKa/o7vZt728Fv1rjlWNnbRsSBuFR66OxAHmDMygXZOBJeo2MHb9/iwe6jq
	 bEXPlLDYJW+vtVANnbWabe+gkhW9uT1MYjuwpElsygV5CeXKj2Lhvcz0UtQg5UlyDxgAW
	 d7t68J12TdaaxdjddfKbWS5/WzGMH08xsy/uCbpL9QNilyxiFUr4QUpQ4Cn/BhkBpe96p
	 Ciw9VN1h6KHbICpoi9oTFnxKIHywjrKoBiDgSvCN/+ww20c5vTNrSBdlQ/jTfsjD8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sW/8pX5zZH0bQX99MHOaxtfcg3C+D/gMWy6HSHl29Lc=;
	b=VkQHaW4SYH3hVke8/TY2deQvyit28rDDD2HNFT43c959p643ytCp5TkWjVfrdzt2Codl
	 4HibOq69Tj7EmMxkhx4S7xI7Qf1YfBtAxD+McLZN6DrAOAmCWznr/Le5280VqR512rdRq
	 nvji/GzZ1WPAEtSeKksEgc0vY76xfAtlad2yqbqMQu7CUSSA9Cf2tButrZhs579acd2nJ
	 v43t8TC8X+hfoWyVS1KsURmlYcigeUN96eZjaMBkxwXqmGgrLdV6DAVYpyofGr8qpbQWq
	 htycoIVjq9SPQ9DD/cQfgg/gBWS7Bu4AWixpCwtoZf1+tjqarkGYP/EIsOskdHp8chw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjN702Yn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D91B606A31F;
	Sat,  2 Jan 2027 14:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjN702Yn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAEC1F000C4;
	Sat,  2 Jan 2027 14:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900383;
	bh=sW/8pX5zZH0bQX99MHOaxtfcg3C+D/gMWy6HSHl29Lc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DjN702Ynfqcbr9oUcopnmhN9UH0DSZH5/ePLQnfaFs5yA1+jh6elVY13tnYXCxLvJ
	 gPU0W5y9cJNB/z6FRPtoMd3+MnPv5mofjBVBfyh43QF2HW6XNCnOGVH8a/7D+tElNX
	 FPAQAzJzK9JWsjYLKOmj9gsQlUq75MEAGofkOGm+/jZIvGdFnQayGRS/K+aUje4NjM
	 2AWTC69d2RMs5JwWIZ+7N/wWKUXstgfcbild7SbH3p2pSemNr4DXRqPjHJ1mJeN3mG
	 2oCsbGFkIbtK6vZ16lwem+3Hv6fIGWBzHuMiNFXxqc7XqoO7Wm39qE/DQw3Pnl6/Sn
	 4hUD/Gfrz255Q==
Message-ID: <sashiko-outbox-295533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/4] regulator: Add Silergy SY6862C power path
 switch driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102141828.41b43c820fdff747@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
 <20270102141828.41b43c820fdff747@lapis-mainline>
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
Date: Sat, 02 Jan 2027 14:33:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] regulator: sy6862c_enable() unconditionally opens paths on
  update failure
- [Medium] regulator: sy6862c_disable() opens sibling path on
  regmap_read() error
- [Medium] regulator: sy6862c_ops.is_enabled bypasses sy->lock and busy
  polling
- [Medium] regulator: sy6862c_enable_cc_bypass() pulses VCONN when
  CC_BPS is set
- [Medium] regulator: sy6862c_update_bits() returns before CTRL3 BUSY
  bit clears
- [Low] regulator: sy6862c_enable() lacks sibling path mutual exclusion
--

commit a831d12bedb420f37e5eb1844ce821c40aea89ab
Author: Utsav Balar <utsavbalar1231@gmail.com>

regulator: Add Silergy SY6862C power path switch driver

This commit adds a regulator driver for the Silergy SY6862C USB Type-C
power path switch, exposing the 5 V source (vbus) and charger sink (vchg)
paths as two mutually exclusive regulators over I2C.

> diff --git a/drivers/regulator/sy6862c-regulator.c b/drivers/regulator/sy=
6862c-regulator.c
> new file mode 100644
> index 0000000000000..91bb47a484c07
> --- /dev/null
> +++ b/drivers/regulator/sy6862c-regulator.c

[ ... ]

> +	ret =3D regmap_update_bits(regmap, reg, mask, val);
> +	if (ret)
> +		return ret;
> +
> +	/* A change of the path can make it busy again */
> +	err =3D read_poll_timeout(regmap_read, ret, !ret,
> +				SY6862C_BUSY_POLL_US, SY6862C_BUSY_TIMEOUT_US,
> +				false, regmap, reg, &tmp);
> +	if (err)
> +		return ret ?: err;
> +
> +	return (tmp & mask) =3D=3D val ? 0 : -EIO;
> +}

[Severity: Medium]
Can sy6862c_update_bits() return before SY6862C_CTRL3_BUSY clears?

The poll here only waits for regmap_read() to succeed, whereas
sy6862c_wait_ready() also checks !(ctrl3 & SY6862C_CTRL3_BUSY).  If the
switch acknowledges I2C reads while still busy after a path change, this
returns success before the transition finishes and exposes immediate
follow-up accesses to the busy switch.

Calling sy6862c_wait_ready() before the verification read would ensure the
busy period has ended.

[ ... ]

> +static int sy6862c_enable_cc_bypass(struct regmap *regmap)
> +{
> +	int ret, err;
> +
> +	ret =3D regmap_set_bits(regmap, SY6862C_CTRL4, SY6862C_CTRL4_VCONN);
> +	if (!ret) {
> +		fsleep(SY6862C_VCONN_SETTLE_US);
> +		ret =3D regmap_set_bits(regmap, SY6862C_CTRL4,
> +				      SY6862C_CTRL4_CC_BPS);
> +		fsleep(SY6862C_VCONN_SETTLE_US);
> +	}
> +
> +	/* A failed write may have reached the switch, so always clear VCONN */
> +	err =3D regmap_clear_bits(regmap, SY6862C_CTRL4, SY6862C_CTRL4_VCONN);
> +
> +	return ret ?: err;
> +}

[Severity: Medium]
Should sy6862c_enable_cc_bypass() check SY6862C_CTRL4_CC_BPS before
asserting SY6862C_CTRL4_VCONN?

On a warm start or driver rebind where the board is powered over VCHG,
SY6862C_CTRL4_CC_BPS is already set.  Pulsing SY6862C_CTRL4_VCONN onto
both live CC lines for 300 us can disturb active CC/USB-PD signaling and
trigger a disconnect or hard reset.

Reading SY6862C_CTRL4 first and skipping the VCONN pulse when
SY6862C_CTRL4_CC_BPS is already set (while still clearing VCONN if set)
would avoid disrupting live ports.

> +static int sy6862c_enable(struct regulator_dev *rdev)
> +{
> +	struct sy6862c *sy =3D rdev_get_drvdata(rdev);
> +	int ret;
> +
> +	guard(mutex)(&sy->lock);
> +
> +	ret =3D sy6862c_update_bits(sy->regmap, SY6862C_CTRL1,
> +				  rdev->desc->enable_mask,
> +				  rdev->desc->enable_val);

[Severity: Low]
What happens if both vbus and vchg are enabled at the same time?

Because sy6862c_enable() overwrites SY6862C_CTRL1 without checking whether
the sibling regulator is already enabled (for example via another consumer
or a regulator-always-on constraint), it silently disconnects the sibling
in hardware while regulator core keeps its use_count non-zero.  Later
regulator_enable() calls on the displaced regulator then skip ops->enable()
and leave its path open.

> +	/* A failed write may have reached the switch */
> +	if (ret)
> +		sy6862c_open_paths(sy->regmap);
> +
> +	return ret;
> +}

[Severity: Medium]
Is it safe to call sy6862c_open_paths() on every error from
sy6862c_update_bits()?

sy6862c_update_bits() can fail before writing SY6862C_CTRL1 (in
sy6862c_wait_ready() or the SY6862C_STATUS read), or return -EIO after
readback confirmed the requested path bits were not applied.  Calling
sy6862c_open_paths() in those cases can cut off an active sibling path
such as a boot-closed vchg path.

On a timeout from sy6862c_wait_ready(), it also polls for another 400 ms
while holding sy->lock and rdev->mutex; on -EIO, it issues an extra
SY6862C_STATUS read that clears newly latched fault bits.

> +static int sy6862c_disable(struct regulator_dev *rdev)
> +{
> +	struct sy6862c *sy =3D rdev_get_drvdata(rdev);
> +	unsigned int ctrl1;
> +	int ret;
> +
> +	guard(mutex)(&sy->lock);
> +
> +	/* The other path may have been closed since, leave that one alone */
> +	ret =3D regmap_read(sy->regmap, SY6862C_CTRL1, &ctrl1);
> +	if (!ret && (ctrl1 & rdev->desc->enable_mask) !=3D rdev->desc->enable_v=
al)
> +		return 0;
> +
> +	return sy6862c_open_paths(sy->regmap);
> +}

[Severity: Medium]
If regmap_read() fails here, won't sy6862c_disable() open the sibling path?

This read does not wait for SY6862C_CTRL3_BUSY to clear, and when it fails
!ret is false, so execution falls through to sy6862c_open_paths().
sy6862c_open_paths() then polls through bus errors and sets
SY6862C_CTRL1_POWER_ENB, cutting off whichever sibling path is active and
returning 0.

Waiting for readiness and propagating ret on read failure, as
sy6862c_probe() does, would preserve the sibling guard.

[ ... ]

> +static const struct regulator_ops sy6862c_ops =3D {
> +	.enable =3D sy6862c_enable,
> +	.disable =3D sy6862c_disable,
> +	.is_enabled =3D regulator_is_enabled_regmap,
> +};

[Severity: Medium]
Can regulator_is_enabled_regmap() race with a path transition protected by
sy->lock?

vbus and vchg have separate rdev->mutex locks, and regmap->mutex is
released between polling iterations in sy6862c_update_bits().
regulator_is_enabled_regmap() does a single unretried regmap_read()
without taking sy->lock:

CPU0 (vbus)                       CPU1 (vchg)
sy6862c_enable()
  lock(&sy->lock)
  regmap_update_bits(CTRL1, ...)
  /* switch busy; polling */
                                  _regulator_enable()
                                    regulator_is_enabled_regmap()
                                      regmap_read(CTRL1) <-- I2C error
                                    /* aborts enable */

A concurrent _regulator_enable() on the sibling then aborts on the bus
error, or regulator_late_cleanup() treats an active unused path as
disabled and skips disabling it.  A custom is_enabled callback that takes
sy->lock and polls through busy-state read errors would serialize with
enable and disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102141828.7594=
e14f3b2b21b3@lapis-mainline?part=3D2
