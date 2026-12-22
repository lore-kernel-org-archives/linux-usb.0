Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965894;
	b=GI4CQ9MRK8CjEEWMuxs7xllmlxWxgH6XmzLulD/O+hm8lIMxpvA+2lHzRpe/kL7ZvDfs
	 zFGM5nswZAGmaiLT4jbIZFWjwJ96QmI05oIYP9mC/TMaO/oFOBEp8bEhvuYPnonyZihAU
	 y9dQyUQj//j+RIYJ/2bOXDCnijyj2XvBdU2nJ0I702Bx9NPd7L6nt6tfz+IjVujS4uwVa
	 fz3fBkvwmrLNOSbvgWfdSJv1s+XSQ399t1ig7+V47BvPGmdjKY/YZZDgHMz0VY1bRCH6D
	 VBDxq5Ps83Efj8v3JGdI/telVuGZd2Fa2D+siEsKGA5uvFqtq+5UNQ8381A/XSN4npA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nj9hexYPpMnBmpWJNCHDbdLbqKrMlczKcc/4e9fmpMw=;
	b=Ntb9RR2UuEoyzVjUmQVClEocVKfcFoN52pmXLW0V25IPWqUZy0vNwz9z/jPG3cT7cwFk
	 lCLqk/GIU5vZ7S6Jc6CGIN+EbcuC2vPizNt5LdsiQKcKyq7dKUv8vK3Fk0ZsVabHdRR0p
	 w1To3Q6X0SkA7mwCf7YWSi7V0hK7wRtFe7qroiZV6qFHoYGSKfmJAJLKDVm7UTiM//QjC
	 uT8vuzECJyaYJcHyjEBhRfncwW0rATRMutQ/fPCMivZbQ75QyHyzGFbprzMdxEaDHxik8
	 DFq3A4BvDM0sYTW5FUZ63hJTxN7t9uYA6gU7j4Ci16+GTEZGUxJrcAwj61ejqBVRF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KWy/GXH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56232606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWy/GXH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB571F000D9;
	Tue, 22 Dec 2026 18:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965893;
	bh=nj9hexYPpMnBmpWJNCHDbdLbqKrMlczKcc/4e9fmpMw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KWy/GXH/BMtyiFdsPYq3qratEXgY//QkMKpN9xIMHHEglOHHX5YgZf8jXmSV9W5m3
	 muQWgQz4NCMZLSn0DPMQfRcRvJyNQvZxXsJzTCyl34/YCEDzUK5w7EptM5okq1hA1q
	 0apxcr5/TxCuf7UdzQsJUi2cRSy+qGr53XEOtVPceKxp74gvgq2w8dvtCLb7e+xsYI
	 UjL4XPjxsoHS5fOe/1hbqn3MONhBylSEL9anIH0CokG38z1gzLFTb6obEwf0EDlzmh
	 5Tx9sK2jUg1povTq6ojvVdL5gN/fatdkaizdRk7F1qLQfDg243UTHsZA0hvcRbNr2A
	 ASWNRx1uHEvUw==
Message-ID: <sashiko-outbox-284859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: fsl-mph-dr-of: don't fail probe without a
 vbus-supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lefteris Koutrakis" <lefteris.koutrakis@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
References: <20261222184937.70785-1-lefteris.koutrakis@gmail.com>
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
Date: Tue, 22 Dec 2026 18:58:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: fsl-mph-dr-of: devm_regulator_get_enable() warns without
  vbus-supply
--

commit 2d0327faa6cbb22ccbaa32446be348affeb00c9e
Author: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>

usb: fsl-mph-dr-of: don't fail probe without a vbus-supply

This commit switches fsl_usb2_mph_dr_of_probe() from
devm_regulator_get_enable_optional() to devm_regulator_get_enable() so that
boards without a vbus-supply property do not fail probe with -ENODEV.

> diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-=
dr-of.c
> index 7d46586e2e212..f2bfbcde18814 100644
> --- a/drivers/usb/host/fsl-mph-dr-of.c
> +++ b/drivers/usb/host/fsl-mph-dr-of.c
> @@ -247,7 +247,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_d=
evice *ofdev)
>  		}
>  	}
> =20
> -	err =3D devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
> +	err =3D devm_regulator_get_enable(&ofdev->dev, "vbus");
>  	if (err)
>  		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n=
");

[Severity: Low]
Will devm_regulator_get_enable() emit a spurious warning on every board
without a vbus-supply property?

When no vbus-supply is present in the device tree and CONFIG_REGULATOR=3Dy,
_regulator_get_common() falls back to a dummy regulator and logs a dev_warn=
()
("supply vbus not found, using dummy regulator") for each controller, in
addition to setting up a dummy regulator consumer and device link.

Since an external vbus-supply is genuinely optional for these controllers,
keeping devm_regulator_get_enable_optional() and ignoring -ENODEV (checking
err && err !=3D -ENODEV) avoids the warning and dummy regulator overhead, as
other USB drivers such as dwc3_spacemit_k1_init() do.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222184937.7078=
5-1-lefteris.koutrakis@gmail.com?part=3D1
