Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073777;
	b=I+OHTWwmOjffV5YfvFidszOnjSFo/f1xNqjkH7+0xC92+680bM1ZHHMVi6CPoRty6Ajk
	 n89bUVUxFgBoPfN9Cmzzuyd4EewOKa+4DpwUlqNnnMF4z5h4ZIwbo9hBisttVCJsax2lT
	 /AVUwV8ttS4/nYksfTWARLZIMz5kya/8p4PabhFPWuUWoCF2Bx97M8zEXx3DWU0kfZ0m9
	 15lJni3jZvy9Ji/4HfZB3n18zLznSrJ2+0Gt6zGKs/aLKW61Qmh2i7D1WfpJfyeoE3Bem
	 JDVLmdUx0d5Hq2ieqqDGqjwawCAu8K9kKrhGtMO9PgaInKe32hrO//ZvKilnNOXb8ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z+pYJzWwgFh/V7dr85eaDx66fyQiBotW0j1EhDZ0r4s=;
	b=B27DImYskwwdBOEZd5XEnKyxBvLsw9o1L5eazQEkrGPdFVROoaJeJskMYjbTkF87LjtU
	 /B6gtXVIqjKA3af1FNXL+huzHEb4bG3EsnvXTMXQHzmAkobXrvvhe8+l44PyFvwBNxsPE
	 5+uYO9dkosWjb1VKF5fTa5+9X7re/HWBUHCCm1/28SYJeiGazQXtlPl6E6HgDgPNLZ7f3
	 oqcGbx1OladW1fGZ83cJXEXNQhbzLZ5tW2bgMbVxKpoGEkoiZ0ce/I08cBFeZOb+9JV7V
	 /tucwT1xZXnW872Nw/6bob84ScvRkG6jMzFXubCJ3mR5A61uip4JhHxXlCCwMs05TRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RxBO/HmJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB10A606A31A;
	Sat, 12 Dec 2026 11:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxBO/HmJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE5A1F01564;
	Sat, 12 Dec 2026 11:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073777;
	bh=Z+pYJzWwgFh/V7dr85eaDx66fyQiBotW0j1EhDZ0r4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxBO/HmJO+kZk4o0gCW/UocW4UcgO4eqBFQeSJrd54R9AZV1wVOXftkuq2/IQa2kP
	 RZiIWfKk40w+lQJrJGMmghN9VQYRZqPn8QJfIW2yGpQHbTbjhVU5J0mjDJRBMO1cEt
	 1mTPDS1wvtlsoPiPLOA0lU4mx679KlUJOSE+RN9ncRrrklBnTaxyIpGncvoLjJUDrJ
	 HMQCYWeNLC9rUPz4+aLqyStFDC1roMgMOv1T749PH33ao22hrOYJSN4Ve49UMfJXqj
	 jaYHsPbEhQve/cgl/umTS3meo1p5gc9Hj82xdbxxnz8oSnhULAFr5dqm7erqVcbiSK
	 SC4R+9c1ODm0A==
Message-ID: <sashiko-outbox-265466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-5-tanure@linux.com>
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
Date: Sat, 12 Dec 2026 11:09:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: xhci-plat: unconditional host-mode bind to dual-role
  amlogic,t7-usb
- [Medium] usb: host: xhci-plat: omit XHCI_RESET_ON_RESUME for
  power-gated Amlogic T7
--

commit 423d9e2adfe3fbaf5e0255e50eff7d117d61822d
Author: Lucas Tanure <tanure@linux.com>

usb: host: xhci-plat: add Amlogic T7 support

This commit adds the amlogic,t7-usb compatible string and platform quirks
with XHCI_NO_64BIT_SUPPORT to xhci-plat.

> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c168..4a5065193e390 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell=
_armada3700 =3D {
>  	.quirks =3D XHCI_RESET_ON_RESUME,
>  };
> =20
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 =3D {
> +	.quirks =3D XHCI_NO_64BIT_SUPPORT,
> +};
> +
>  static const struct xhci_plat_priv xhci_plat_brcm =3D {
>  	.quirks =3D XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
>  };

[Severity: Medium]
Should xhci_plat_amlogic_t7 also set XHCI_RESET_ON_RESUME?

T7_USB_COMB is registered with flags 0 in meson-secure-pwrc.c, so
genpd_finish_suspend() powers off the USB power domain on system suspend.
On resume, xhci_plat_resume_common() calls xhci_resume() with power_lost
and priv->power_lost both false.

Without XHCI_RESET_ON_RESUME, xhci_resume() runs the state-intact CMD_CRS
restore sequence on a power-cycled controller instead of resetting it, which
can cause resume timeouts or leave the host controller unresponsive.

Omitting XHCI_RESET_ON_RESUME also causes xhci_alloc_dev() to skip
pm_runtime_get_noresume(), letting runtime suspend power off T7_USB_COMB
while USB devices remain attached when power/control=3Dauto is enabled.

> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] =
=3D {
>  	}, {
>  		.compatible =3D "brcm,bcm7445-xhci",
>  		.data =3D &xhci_plat_brcm,
> +	}, {
> +		.compatible =3D "amlogic,t7-usb",
> +		.data =3D &xhci_plat_amlogic_t7,
>  	},
>  	{},
>  };

[Severity: Medium]
Can xhci-plat bind and drive VBUS when the device tree configures
amlogic,t7-usb with dr_mode =3D "peripheral"?

Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml defines this
compatible as a dual-role controller referencing usb-drd.yaml#, allowing
host, peripheral, or otg (default).  Neither xhci_generic_plat_probe() nor
xhci_plat_probe() checks usb_get_dr_mode() before calling usb_add_hcd().

During usb_add_hcd(), usb_phy_roothub_init() -> phy_meson_g12a_usb2_init()
-> phy_meson_t7_usb2_port_init() unconditionally sets U2P_R0_HOST_DEVICE |
U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS, forcing host mode and driving VBUS on a
peripheral port, which risks VBUS contention with an upstream host.

Validating usb_get_dr_mode() before usb_add_hcd() (priv->init_quirk runs
after PHY init) or matching amlogic,t7-usb in a dedicated DRD driver would
avoid binding host mode to unsupported roles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212103055.1708=
62-1-tanure@linux.com?part=3D4
