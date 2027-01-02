Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884146;
	b=SsGUVb17xCzsQhQIzOsGjuh7zZMG9JvNTl4CtoVRIjbjza8VLzGsau2pIco7RhiAqHLh
	 bWdpWlKMZAk+/0S7w/Mv3mPICVZCDb7D7RPiqlgC4cNK62ttxn5CEdmV0uSBAikdhcNtV
	 i5bWson4xpeZuYjxufP2ZYmfZdT2uOP3NMQYk2cvX+ioazMUkXMxg4BoDSS52YCPbE92z
	 RBNdW/FgXAcZHSbB5A1sfRKYNJLnUmycg4kNw1/pqUj3BG8f85+xxulJ6cOvE81QMTfU1
	 7hqlArPPYfnwP+IWk9/PIazqtzpz+CxCDKfbw0/gZ6urrY9edgelU5T71MLnmmwdmkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hpA5atUnsJCt0tY/cwzeHadEHiTdfweZMtwXZ590kQU=;
	b=PAfzeBZU4ExQSjmr0OZmWImdtPuGSH2rjLEQ8brRVxd/ZAnHJpsM9QWEMKYnzn5rRDP+
	 nsI6Aj7JJCHYhtZxtDxYv3JydzI3pKqrfvpL2raW112+nQt4vLpzaA0Y3VvFakOqDG+Be
	 K2xKtdNhohsJgGJevtUccc2JsbkCR52+VN289mOu8THl2RLOpCRLXkGigFGp8P7JwM5Wm
	 tCcsYjF0Yr2kfsbRPcPg030+wjfpDe1HESVE1etcVGk0P6pYKK8PLNAwgScGR+fmsPsCf
	 GRJRl2qGfG8u4X2uWZzRIbfjCT8WZDm3sE/Gi3T4YoTiY0uTVGkpp3i3iMk+JZj/0Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPaDNpG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF03606A31F;
	Sat,  2 Jan 2027 10:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPaDNpG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A76F1F000C4;
	Sat,  2 Jan 2027 10:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884145;
	bh=hpA5atUnsJCt0tY/cwzeHadEHiTdfweZMtwXZ590kQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPaDNpG8o+zW7GAJFlR4j/TM/zB1kNhPpFlvqAkbe7KjnS/BtDnccYtq3BBj0/5s5
	 2iTfO80iK95OX2HwMfK5Y10h/a+ZQsUToF4FUixlC8geW8p78+I1CL//9ttvySME7D
	 f1v/Z/PJJqNPzxgU36wV8Ls1lROe0YOAAGx2BKILXcayVquxbMpL9eVlPW7CzIbtY2
	 ABTa+SFW/A6CaLk/1E+vhwquCh1X/KhIlqOD4cyntuGIIsX4wMyyTrcujLwROLcXKo
	 dq7bUTBiHqmWMi38+rN2eTUf8R+RrkMSXKPCLuHrydc52xDJQxENdZ3+sw23o3ePIV
	 ka+MGYfkji3ng==
Message-ID: <sashiko-outbox-295296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] phy: zte: Add a zx29 USB PHY driver.
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-3-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-3-2faf7ef5fd8f@gmail.com>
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
Date: Sat, 02 Jan 2027 10:02:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: zte: unused DT binding header and decoupled priv->phy array
  size
--

commit 075c9ffee069cad74ed0d0d0c64378ffa7737c2b
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

phy: zte: Add a zx29 USB PHY driver.

This commit adds a platform PHY driver for the ZTE zx29 USB and HSIC PHYs
that handles reset sequencing and ready-bit polling via the topcrm regmap.

> diff --git a/drivers/phy/phy-zx29-usb.c b/drivers/phy/phy-zx29-usb.c
> new file mode 100644
> index 0000000000000..1ce5c79409d23
> --- /dev/null
> +++ b/drivers/phy/phy-zx29-usb.c
> @@ -0,0 +1,183 @@

[ ... ]

> +#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>

[ ... ]

> +struct phy_zx29_drv_priv {
> +	struct regmap			*regmap;
> +	struct phy_zx29_phy_priv	phy[2];
> +};
> +
> +static const struct {
> +	const char			*name;
> +	u32				resetflag;
> +	u32				waitflag;
> +} phy_data[] =3D {
> +	{"usb",		0x8, 0x2},
> +	{"hsic",	0x1, 0x1},
> +};

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(phy_data); ++i) {
> +		priv->phy[i].drv =3D priv;

[Severity: Low]
Should phy_data[] use the ZX297520V3_USB_PHY and ZX297520V3_HSIC_PHY indices
from dt-bindings/phy/zte,zx297520v3-topcrm.h, and should priv->phy be sized
from ARRAY_SIZE(phy_data)?

Right now the DT binding header is included without using its macros, and
phy_zx29_probe() iterates up to ARRAY_SIZE(phy_data) while writing into a
separately hardcoded priv->phy[2], which risks an out-of-bounds write if
another PHY entry is added later.

Moving phy_data[] before struct phy_zx29_drv_priv, using designated
initializers with the DT constants, and declaring phy[ARRAY_SIZE(phy_data)]
would tie both to a single definition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-zx29usb-v3=
-0-2faf7ef5fd8f@gmail.com?part=3D3
