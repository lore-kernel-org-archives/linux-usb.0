Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153828;
	b=K8ajDKelqVIhxv2huczUc1IGWnixfuawH6OD1htuoxik07rbeJsPybAUkxxjgGblHjtG
	 9P4xd8cH5cG1yGKMFASlm7J70kwrZRjuXbI0CpQg1X57QWWeUGqKfyDTZnOiLRPhb6bBt
	 E/I3qQtNBTKNVLTEwrWY1kwJS2tQh7xGkWd3p52mzE4Nm8KYGUXULMYZuAjVa3w8DM1fK
	 ecojFpGiZSx7i4bZFHUfgqhupxQutp/T5BXPla0rBy4TIvPEn3E4hhPa7ULQ7feTzNdqs
	 KF3+iax3+0ju7Od0WxDyh8k4nwpkMUWuqpZtroKTHHXJfcw1l8wOUZ0oV6dpsDK0RZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10y/WVhw15DDiJSCLIkkPULgcwbQJzF2vXKsyg2RfnA=;
	b=PePLAya9+RWQiqlTI/u5UinFGrH/n5s8EZo6slaGTNoKleTrDh6Dj218BjZeYh+R4ws6
	 VTZw8jpD3RXSdvaDQWopIpqmWUD+v6JW2qNdr/idmvHelCZSkhsjD1VrEbDIJrTPmGPt2
	 EQLAMB1g+ML0xq+ZNLFT5fuwztTkmsKJsQzKJy9DiX7LbAdTtZUdLbbaFxhVQBAuLn+nC
	 fKpcVeqBz+9NpVJvgr+TjX4sCH/NtY4WnHxBRswsQ5ddDVamKRcGFy/Lfu178UBHDWXUm
	 wttisbud0RK1hDQL2jwYfsxhnzjnRG1UXBurOQpHS/kxBZ24aZ8JABnH1pNxSW4Jzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIGlrqeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD0D606A31D;
	Sun, 13 Dec 2026 09:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIGlrqeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF18D1F00936;
	Sun, 13 Dec 2026 09:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153828;
	bh=10y/WVhw15DDiJSCLIkkPULgcwbQJzF2vXKsyg2RfnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TIGlrqeWCgXl5LXa7K0CoT7QhyfYIYCND7ABgsyVJTMuiLkEQlPC6jF5fu6Secuba
	 jekVJ2e0URQ2gWwvgjjIkciGKFTeimkVmXRWNRmquvca3HqP3XhINi3MQ9jt2bAbBa
	 ZKvowPaUBLuIj/cUo0pqaYpsczp3mC4yYt4eKgQSiP+X1UNHiybJ+X2Vh5GeR9cf92
	 YH2wVhp3vdgcgqcDUXRBVY59lyHTQ/fOySpFp0Yu5aDqeAFTpFbBeLWqhqysugDUtr
	 Q/uzYI8k+mWt3VrUBMehrmtm8ux8CLJ0wMbIuWdoQpkZ3vrJjJrZV7X88MrLI8JtC3
	 vmlEKXgtoV9og==
Message-ID: <sashiko-outbox-266550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] phy: mediatek: xsphy: Add a BC1.2 detection submode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:23:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: mediatek: xsphy: BC1.2 mode skips IDDIG and repeater
  updates
--

commit ece5c4e9e03e280a2437894ce95824258f70f798
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

phy: mediatek: xsphy: Add a BC1.2 detection submode

This commit adds the PHY_USB_DEVICE_BC12 submode for PHY_MODE_USB_DEVICE
and handles it in the MediaTek XS-PHY driver by enabling P2A6_RG_BC11_SW_EN
on USB2 ports, clearing it on other mode changes.

> diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/=
phy-mtk-xsphy.c
> index 4c2db497a8f80..091d25c89d0d5 100644
> --- a/drivers/phy/mediatek/phy-mtk-xsphy.c
> +++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
> @@ -471,6 +471,15 @@ static int mtk_phy_set_mode(struct phy *phy, enum ph=
y_mode mode, int submode)
>  	struct mtk_xsphy *xsphy =3D dev_get_drvdata(phy->dev.parent);
>  	int ret;
> =20
> +	if (mode =3D=3D PHY_MODE_USB_DEVICE && submode =3D=3D PHY_USB_DEVICE_BC=
12) {
> +		if (inst->type !=3D PHY_TYPE_USB2)
> +			return -EINVAL;
> +
> +		mtk_phy_set_bits(inst->port_base + XSP_USBPHYACR6,
> +				 P2A6_RG_BC11_SW_EN);
> +		return 0;
> +	}

[Severity: Medium]
Does this early return leave XSP_U2PHYDTM1 and inst->repeater out of sync
with phy->attrs.mode?

On a 0 return, phy_set_mode_ext() sets phy->attrs.mode to
PHY_MODE_USB_DEVICE.  Skipping phy_set_mode_ext(inst->repeater, ...) and
u2_phy_instance_set_mode() means entering PHY_USB_DEVICE_BC12 from
PHY_MODE_USB_HOST leaves the old IDDIG and repeater state intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v1-0-6760cea7bdb0@yahoo.com?part=3D4
