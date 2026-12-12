Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072663;
	b=4c4tBRIDdN+RyeOUrQFNm0N3PeZy7xsaiMI5kaWwoFNthq0LCPSysc7GQjcVY9W7xDqi
	 9TM848ojIfx/4KtLZ8h/0+IHpxVPDJW7Zqjp0Lb1f4+9wYFzTnOpPV63W6CzS2P3nHRx/
	 Xtnlwi+Cuuz+TGeYrexN0e0rd0c4Q5HKlHv9zg4LChtW5b0jqtlsDzMC7krQCP6OXuNhf
	 nqlD5h/GK0iUi+9JTzk+fVPL4ELX9U2WbspoHOBs1a6h51Lrlpnnra+E58giXqLSrbdDk
	 zJNx3h+TjAsEPlaPE5i+uzKbK3qV8Xbgg1CIo74yW9aIR6nZA9fUIb31NEUP+BLoHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbV8F5zY1NFpF2SFRca65fqDZ0LA7FT9RQ9Nb9j/GEY=;
	b=PbGv3+gT+rrZgNvm0JZAc7+peqQ6Aj45sfSdbuyImv7rsWRAV8Wj0r9qDXK9WLG5jd63
	 uuZVixscKNs9CdhkYhd6pt32sblIKV8SPvpoTyk2xgR+xth9dNvw1RB89MFRMSl5Ssd+p
	 NoWct/AZbP66NWV9gYwRabAadnGEEElb0bglMncuqrzCbGQ7sVuuFcGlYQvDSf2vuG/y7
	 YFRbxcvcXueCC0TyXDRaZRoxKLeSeN/2Q+bbq9MnL4VAvjgztaLeZzsTwWwXoXhBSuWN4
	 duOQsXr7DajdmaHl9yOp57MiYOr5+/by7gDhiqie0qDCd52tKb4hjsNvDKGpKHhnWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE5TezjD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F4A606A31A;
	Sat, 12 Dec 2026 10:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE5TezjD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6F21F01562;
	Sat, 12 Dec 2026 10:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072662;
	bh=nbV8F5zY1NFpF2SFRca65fqDZ0LA7FT9RQ9Nb9j/GEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mE5TezjDp3GwFx9qp6S/z8uHMzp3/MihoP8q3nU/kYdDMAFoE5vGHkr5NkmN1TVgI
	 WPuErRYI3GDi8uFxVU1DpTzMbBoYgNFLIDkJ2d6hhLpc04BOtAZBkrdYUjCAki6pS6
	 LaNx3XV6QUkddRQLTv2aEyPFCTSSyqdFgi+LrKUrwUuJEu3OlrLT3x3YjR5MIt+cHf
	 lIuDjna2JnKGzI2S6kMBQtvvmAmtL3hcAyZ9ppDFjQ6Fh7DiQzc8Cf5e+kwSOcglEG
	 /cHIX+/ex4QUeyaB2SF6mpEKGBcaO6QQ6UeIs+D5l5ufKQV22bYMD1fW7rTIE4Ohf1
	 a5fbvEJkAbEVA==
Message-ID: <sashiko-outbox-265434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] phy: amlogic: phy-meson-g12a-usb2: add T7
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-3-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-3-tanure@linux.com>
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
Date: Sat, 12 Dec 2026 10:51:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: amlogic: 1 ms udelay() busy-wait in sleepable
  phy_meson_g12a_usb2_init()
--

commit c549bec6fdef136003218d3d05fe37142ba82d94
Author: Lucas Tanure <tanure@linux.com>

phy: amlogic: phy-meson-g12a-usb2: add T7 support

This commit adds Amlogic T7 support to the Meson G12A USB2 PHY driver,
including T7-specific tuning values, port control register initialization,
and an explicit assert/deassert reset sequence.

> diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlo=
gic/phy-meson-g12a-usb2.c
> index 5fe9d484d3499..d0ef754394938 100644
> --- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
> +++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c

[ ... ]

> @@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D reset_control_reset(priv->reset);
> +	if (priv->soc_id =3D=3D MESON_SOC_T7) {
> +		ret =3D reset_control_assert(priv->reset);
> +		if (!ret) {
> +			udelay(RESET_COMPLETE_TIME);
> +			ret =3D reset_control_deassert(priv->reset);
> +		}
> +	} else {
> +		ret =3D reset_control_reset(priv->reset);
> +	}

[Severity: Low]
Should this use fsleep(RESET_COMPLETE_TIME) or usleep_range() instead of
udelay()?

phy_meson_g12a_usb2_init() runs in sleepable context (phy_init() holds
phy->mutex and phy_meson_t7_usb2_port_init() calls usleep_range()).
Busy-waiting for 1000 us doubles the reset spin to 2 ms per PHY and causes
1 ms scheduling latency spikes on non-preemptible kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103055.1708=
62-1-tanure@linux.com?part=3D2
