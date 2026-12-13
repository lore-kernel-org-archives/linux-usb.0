Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181396;
	b=y9PWMUXK6JQlarde/IUvYJGkid52fM04HzPXEXwHFHpGwxO0ho9sD9zR3rXKiCXI2BxF
	 BP8g3tewDnCjO8HsmUIcmPyweuO599A3n7Dokr0VeWUAhCZ27DDGn12CzEJibdXHYMziG
	 nLmGmn0vopwKH/J8txvTixK7GbCbAOjeeBlHS+UZJDKf+ryQnqlHkmg6T7L0yVVyX4zYM
	 EZenO8wfI/TwebptAhEDRbFRxmda9jGy4hZTMqwGTI0P9T5n2ICUXZbyF60IEGKX0ASmN
	 8TaoB8byPyg1e0nXR6vvhGFMgQnG+qtvujNIpWpeBf4EtkrrGvEzeUoa0sbN7T5N3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UjMM/a2GinnQdvMDIMZk0U2jsmQuTmZ3yYgSnWO/uA4=;
	b=GsOe2YJgtxdocdDxy5S/AnRT/YKSxEeK3flx0C/6jiJP8GfP4ePFWL4tTPbAFxUmNbRz
	 Ftdhn+s0qdoDevp3WQYeyAkhKZjhbeqFEBY3dJ3iKNWpO8XdLRjFlLM/qjoBbQIiSQ2fY
	 Pz1Icp7xdDKm26DZXpjqXQgatTODipQQugpHdcv/pdhSAIqPxtBaLY8qdPgQkr5lm+se7
	 bEFgKDukcSot2Nywj8jeeWGESR4kkxXw87Ln5qSPB2F4TFkwPaXgKmnnSQQ9n65JcrFCl
	 BJGT8U+JKJTRAXxWvOtH2BHtDY+CR6FTNkPVPpyiXcOgAwLq1hVmxt5fOvze0NgVYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7JX9a8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE7F606A330;
	Sun, 13 Dec 2026 17:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7JX9a8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0907F1F01562;
	Sun, 13 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181396;
	bh=UjMM/a2GinnQdvMDIMZk0U2jsmQuTmZ3yYgSnWO/uA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c7JX9a8sq+b6ZXP2XMIeMEoxZUKIC1MjYCu15guFu1MiTBSX7UqDBTJPa39ANFqdW
	 lhKCx0UAO2HmNp4MdkMKnYTzvGQIJj9dhZjIkS1qf9nBVikwjgJmJQldEOuGqiOopl
	 qwd7vPFhFRGySRZCwLOKVGNTieJwYUNQFAZifjZEzjJQL+z6owRGDvxDjM6aqBmhfx
	 2k9avoSmaNzP93wAEGXYTMlBpuK1kdjJ3zHOSIUH3sTQSodwLTJoxkxNJMKKJFhWUr
	 PESoo5vpWqBO+LRwDmQsyQo4mbLuNmqrO15xfqwoqOqVkRZsHqscWGF7ctrtQVT6Nz
	 pzhqzvZMPVRrA==
Message-ID: <sashiko-outbox-267022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:03:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: mt6375: missing readable_reg/writeable_reg filtering for
  unmapped banks
--

commit 7052786d18063a43a599f1a785985b2638256d77
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mfd: mt6375: Add MediaTek MT6375 SubPMIC

This commit adds the core MFD driver for the MediaTek MT6375 SubPMIC,
providing a shared multi-bank I2C regmap, a regmap IRQ chip, and child
MFD cells for its ADC, charger, Type-C controller, and fuel gauge.

> diff --git a/drivers/mfd/mt6375.c b/drivers/mfd/mt6375.c
> new file mode 100644
> index 0000000000000..f8fd878b25dd6
> --- /dev/null
> +++ b/drivers/mfd/mt6375.c
> @@ -0,0 +1,279 @@

[ ... ]

> +static const struct regmap_config mt6375_regmap_config =3D {
> +	.reg_bits =3D 16,
> +	.val_bits =3D 8,
> +	.reg_format_endian =3D REGMAP_ENDIAN_BIG,
> +	.max_register =3D MT6375_REG_MAX,
> +};

[Severity: Low]
Should mt6375_regmap_config define readable_reg and writeable_reg
callbacks (or rd_table and wr_table) to exclude the unmapped banks?

mt6375_bank_client() only maps banks 0x00..0x05 and 0xf2, returning NULL
for banks 0x06..0xf1.  With max_register set to MT6375_REG_MAX (0xf2ff)
and no register access filtering, regmap treats all 60,416 addresses in
0x0600..0xf1ff as readable and writeable.

Reading the regmap debugfs registers file then iterates through every
address in that gap via regmap_next_readable_reg(), calling
mt6375_regmap_read() 60,416 times only to fail with -EINVAL and flood the
output with placeholder entries instead of skipping the unmapped range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-mt63=
75-v2-0-622da5156ad6@yahoo.com?part=3D5
