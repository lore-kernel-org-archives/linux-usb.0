Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153653;
	b=GNZH8AKyDRrztWrj1K1MuOVVgfCphand7C3ZKBtVbuxnTYx5PjF+mQumBlGXDUDhpWTg
	 oLcK1aZTjUb7ZAnDaNqjNkHPhbuL1ZmRreJ9dpk9Bhb0/Vsat/j1xS9cZE4LGQCCS5zoV
	 rRExT4JMgDtEgVvQY5gTNH9XFHvUM9k2ObJi9pq+9oYJ+H2iEKeWfvBgadvkHg7ZCnCPp
	 shRc9o9dnGt9xCL2JPacfYnFnixi4/J3QrdQftaTaK7gDnSVzIt4OvNBJeREckSSSWRAA
	 VM3xroprFPwuy2XY5p4gAZu/5XFKNrthfaBaLJguQ5qHF3ddOnrxMqlLdaha5BQF7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fJn7fd4Bx0iYsSkjrx6UmVzb3t9Zy4jlZ+kWeYz2Tcw=;
	b=BYQG5o8+MqCqTdQ4BI+GOEpBSoaktFAv0lNUOs5CKG+Nun4yKJ+A3VvIS63Ifhd+kD/e
	 aJhn+m9EqnlWOZWDhaUlUeiCRZSmpteuLqCGbI6bq9WbLqFLvOkQLNPz8VrHZHD2jGudZ
	 hmhbQcbyDvgUZbleY1u6FVaOhU5w4fl0t7CHD49w70Y2UTAI+zCf5QUL+g3AcgX1PS8ve
	 fmz5iWqykpm0OkdkA70E8uN070lO7+W6NC67HTMnF2B2RMFZ9RdHeUrf4Sfjinu71bPb8
	 VMQQ2/fXdTVKTksbpp1gZwqCMXr1hznFAyAkDdePxKtGMQU39DL884Q9QD2RWlZHZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STIJgmBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C87606A31D;
	Sun, 13 Dec 2026 09:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STIJgmBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016351F01562;
	Sun, 13 Dec 2026 09:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153653;
	bh=fJn7fd4Bx0iYsSkjrx6UmVzb3t9Zy4jlZ+kWeYz2Tcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STIJgmBsGQVr+zAvsVsF57yjE7gEyQiLlkjtlimYd1g4+VMXx6ps0Wjn62oC/+Xj9
	 kMIrsy1XaIfxc1uEOMTtkiJsKHgRGc/rlYP3DkQy9W9Ago+os6tVmLYnJ5fHEIw8Yy
	 mBO2sV7bQKsT/wfeTKUnaXlKKtye0WlZgfaVHPudxjml9J7xLaHOgfZWo/4m7r14Np
	 qbnh80/O5Ci7nrngpet9Ngb4G8nM97bj5lW2fYMtgY0IBquLx9ivvd0tdTp97u1kDQ
	 4fTfScH5nhf0FAc4jq276NH0j7EdeBQ19asQTBH2DliGEtlPAxfTsugRPEnetiL64C
	 4Xl5YqqISomNg==
Message-ID: <sashiko-outbox-266541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/11] mfd: Add MediaTek MT6375 SubPMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:20:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mfd: mt6375: irq_base -1 leaks sparse IRQ descriptors with
  dangling pointers
- [Medium] mfd: mt6375: mt6375_irq_chip omits init_ack_masked for W1C
  IRQ registers
- [Low] mfd: commit subject omits required mt6375 driver prefix
- [Low] mfd: mt6375: generic mt6375_info and info names violate MFD
  naming convention
--

commit c36a91e08b360cdc4a825f194f11e1b25026c812
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mfd: Add MediaTek MT6375 SubPMIC

This commit adds the core MFD driver for the MediaTek MT6375 SubPMIC,
providing a banked I2C regmap, a regmap-irq chip, and child MFD cells
for the ADC, charger, Type-C port controller, and fuel gauge.

> mfd: Add MediaTek MT6375 SubPMIC

[Severity: Low]
This isn't a bug, but the MFD subsystem convention for commit subjects is
"mfd: <driver>: <Capitalized description>", so this should be
"mfd: mt6375: Add MediaTek MT6375 SubPMIC".

> diff --git a/drivers/mfd/mt6375.c b/drivers/mfd/mt6375.c
> new file mode 100644
> index 0000000000000..067a65f67c364
> --- /dev/null
> +++ b/drivers/mfd/mt6375.c
> @@ -0,0 +1,259 @@

[ ... ]

> +struct mt6375_info {
> +	struct i2c_client *i2c[MT6375_NUM_BANKS];
> +	struct regmap_irq_chip_data *irq_data;
> +};

[Severity: Low]
This isn't a bug, but MFD drivers conventionally name the private data
struct after the device (struct mt6375 or struct mt6375_ddata) and call
the instance variable ddata rather than info (here and in
mt6375_bank_client(), mt6375_regmap_read/write(), and mt6375_probe()).

[ ... ]

> +static const struct regmap_irq_chip mt6375_irq_chip =3D {
> +	.name =3D "mt6375-irqs",
> +	.status_base =3D MT6375_REG_CHG_IRQ0,
> +	.ack_base =3D MT6375_REG_CHG_IRQ0,
> +	.mask_base =3D MT6375_REG_CHG_MSK0,
> +	.num_regs =3D MT6375_NUM_IRQ_REGS,
> +	.irqs =3D mt6375_irqs,
> +	.num_irqs =3D MT6375_NUM_IRQ_REGS * 8,
> +};

[Severity: Medium]
Should mt6375_irq_chip set .init_ack_masked =3D true?

MT6375 uses write-1-to-clear status registers (MT6375_REG_CHG_IRQ0) with
status_base equal to ack_base, like mt6360-core.c.  Without
init_ack_masked, regmap_add_irq_chip_fwnode() and
regmap_irq_sync_unlock() skip acknowledging pre-probe and masked bits.

Child drivers can then receive stale interrupts left latched from the
bootloader or while masked.

[ ... ]

> +	ret =3D devm_regmap_add_irq_chip(dev, regmap, i2c->irq, IRQF_ONESHOT, -=
1,
> +				       &mt6375_irq_chip, &info->irq_data);

[Severity: High]
Does passing irq_base =3D -1 leak 85 IRQ descriptors with dangling pointers
on unbind or probe failure?

mt6375_irqs[] has 128 entries (MT6375_NUM_IRQ_REGS * 8), with 43
populated and 85 zero-mask holes.  With a non-zero irq_base,
regmap_add_irq_chip_fwnode() eagerly allocates and associates all 128
descriptors, setting domain, chip, and chip_data on the holes too.

On teardown, regmap_del_irq_chip() skips entries with mask =3D=3D 0 before
freeing d->domain and d:

drivers/base/regmap/regmap-irq.c:regmap_del_irq_chip() {
    ...
	for (hwirq =3D 0; hwirq < d->chip->num_irqs; hwirq++) {
		/* Ignore hwirq if holes in the IRQ list */
		if (!d->chip->irqs[hwirq].mask)
			continue;

		virq =3D irq_find_mapping(d->domain, hwirq);
		if (virq)
			irq_dispose_mapping(virq);
	}

	irq_domain_remove(d->domain);
    ...
}

Those 85 live descriptors are left with dangling pointers to the freed
domain and chip, causing a use-after-free when later inspected (for
example via /sys/kernel/irq/<N>/chip_name).  Passing irq_base =3D 0 avoids
eagerly allocating and associating the sparse holes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v1-0-ec9d2d66f980@yahoo.com?part=3D5
