Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153700;
	b=GYiLiFn0n6Q2Y4BbtCXs2d7qBl9tN0H3wCNLaMQvgL4eZo6awdiolrpipYHCQLZje+2h
	 X13ZtMHPb+pyFU2gzjXittZ0R8yaJWz5cQGLpZd4fuxVfbaTIdEkHVQo5smemrpUrC7i2
	 2FTZdsUdWsxKFZeCIhghFkEm/1wuzD77oj/73sK0lMX1OcJEBVllk5/1UqjN6baROxeMs
	 PfXi/hXYvlLhRwNenQan1PXRIXdg3H62mD4O6ow4E9k/pomioXJmRULLPGL/0gyejj+yb
	 EF1aO3pn8P1v3Vc/8fI5PKsjLym8qOviw7fgBFxZ72rY2rJ3SldaIXymmSzbWJ6GV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NHBXKbgYgGO+0x7wEyDYz9hZ+qNNVqQhFq+3DYhHzXw=;
	b=A89W9OZ5vLN/RbCig9/DTE5xaLEiaCelJjO9Ch8LiBbhNHvm3jEjLbEhOQ4XpWMDiZi9
	 +QGNDPtLMwWvsrgP/JEHo7mC/XtTzh2TZpCFg+czmSEEOSKDFAgITZIxuknr8PY+wXogD
	 7C67xJ4XoH8Q3+Vp2MH+BNLAoZ3qijOsB2oNOjICceZUTI20a7FeSAhit8C90+EZP3v1B
	 KTIv+WxctP9KMRlwyjw5s9yq7ADODABRlv58HYhYnav3sW1fwFJ6VgRMiwqbBtxxIPEdz
	 xt+j0NRvrjevMYaVt2c7I20pX9sEllsI8DXjDm9kZ89hfFqJ6tnESKosEG/r6ktBYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/FoWo3F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A9D606A31D;
	Sun, 13 Dec 2026 09:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/FoWo3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F5C1F00936;
	Sun, 13 Dec 2026 09:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153699;
	bh=NHBXKbgYgGO+0x7wEyDYz9hZ+qNNVqQhFq+3DYhHzXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/FoWo3FVUIbzpjzEpS2ifMpueebVzPy4gUhEcD9XWiB+s888kkmtNgIvspdT2pn4
	 PML+a546vqyK22p/if+pka6TvwW1ZLpYwufYL2yHs9+Zay2CJuZbb2YItgzReSs6bf
	 vYFvtkzwXiu+3qRP1quzSW+IJfqmVoKUgd6Oq/lq/GL8jtMb+yA26NnOm9WRI14NdA
	 99fI01jaOZA4mplkXbzRKDNibYqnXKRB0ZU763s4D8Nm20kpR0f0jL5TFyfQCWJVrg
	 E/zKQVMJ6zMgqq5a81VTHP7waRCeGts8VCRDwEWuIShwDugmWPdLJZyNehGZce2ju1
	 ETJ2WamKyqRgg==
Message-ID: <sashiko-outbox-266543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] usb: mtu3: Set the USB2 PHY mode on role switches
 on MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v1-7-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
 <20261213-aries-usb-v1-7-6760cea7bdb0@yahoo.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: mtu3: ssusb_switch_role() skips phy_set_mode() on
  NONE/DEVICE switches
- [Medium] usb: mtu3: MT6983 PHY mode unset in single-role builds and
  peripheral mode
--

commit f566de86bbd66a86a402e67d96c0588eba8a57db
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: mtu3: Set the USB2 PHY mode on role switches on MT6983

This commit adds MT6983 platform data to set the USB2 PHY mode via
phy_set_mode() inside ssusb_set_force_mode() on role switches.

> diff --git a/drivers/usb/mtu3/mtu3_dr.c b/drivers/usb/mtu3/mtu3_dr.c
> index 2a257ba4f895a..4ac237ab9479d 100644
> --- a/drivers/usb/mtu3/mtu3_dr.c
> +++ b/drivers/usb/mtu3/mtu3_dr.c

[ ... ]

> @@ -271,23 +272,36 @@ void ssusb_mode_switch(struct ssusb_mtk *ssusb, int=
 to_host)
>  void ssusb_set_force_mode(struct ssusb_mtk *ssusb,
>  			  enum mtu3_dr_force_mode mode)
>  {
> +	enum phy_mode phy_mode;
>  	u32 value;
> =20
>  	value =3D mtu3_readl(ssusb->ippc_base, SSUSB_U2_CTRL(0));
>  	switch (mode) {
>  	case MTU3_DR_FORCE_DEVICE:
>  		value |=3D SSUSB_U2_PORT_FORCE_IDDIG | SSUSB_U2_PORT_RG_IDDIG;
> +		phy_mode =3D PHY_MODE_USB_DEVICE;
>  		break;
>  	case MTU3_DR_FORCE_HOST:
>  		value |=3D SSUSB_U2_PORT_FORCE_IDDIG;
>  		value &=3D ~SSUSB_U2_PORT_RG_IDDIG;
> +		phy_mode =3D PHY_MODE_USB_HOST;
>  		break;
>  	case MTU3_DR_FORCE_NONE:
>  		value &=3D ~(SSUSB_U2_PORT_FORCE_IDDIG | SSUSB_U2_PORT_RG_IDDIG);
> +		phy_mode =3D PHY_MODE_USB_OTG;
>  		break;
>  	default:
>  		return;
>  	}
> +
> +	/* Some PHYs also need their USB2 ID signal forced. */
> +	if (ssusb->set_phy_mode && ssusb->num_phys) {
> +		int ret =3D phy_set_mode(ssusb->phys[0], phy_mode);
> +
> +		if (ret)
> +			dev_warn(ssusb->dev, "failed to set USB2 PHY mode: %d\n", ret);
> +	}
> +
>  	mtu3_writel(ssusb->ippc_base, SSUSB_U2_CTRL(0), value);
>  }

[Severity: Medium]
Can ssusb_switch_role() skip phy_set_mode() on USB_ROLE_NONE to
USB_ROLE_DEVICE transitions?

In ssusb_switch_role(), ssusb_set_force_mode(ssusb, MTU3_DR_FORCE_DEVICE)
is guarded by current_role =3D=3D USB_ROLE_HOST.  With mediatek,force-vbus
and usb-role-switch enabled, transitioning from USB_ROLE_NONE to
USB_ROLE_DEVICE bypasses phy_set_mode() before starting the gadget.

If an external BC1.2 detector sets the XS-PHY to PHY_USB_DEVICE_BC12
(from commit "phy: mediatek: xsphy: Add a BC1.2 detection submode") while
idle in USB_ROLE_NONE, P2A6_RG_BC11_SW_EN stays set and keeps D+/D-
routed away from the USB2 transceiver, breaking device mode.

USB_ROLE_DEVICE to USB_ROLE_NONE transitions also skip
ssusb_set_force_mode(), and no caller passes MTU3_DR_FORCE_NONE, leaving
the PHY_MODE_USB_OTG case unreachable.

> diff --git a/drivers/usb/mtu3/mtu3_plat.c b/drivers/usb/mtu3/mtu3_plat.c
> index cb4c9f320ae3d..70fb0a6cfdb4d 100644
> --- a/drivers/usb/mtu3/mtu3_plat.c
> +++ b/drivers/usb/mtu3/mtu3_plat.c

[ ... ]

> @@ -327,6 +328,7 @@ static int get_ssusb_rscs(struct platform_device *pde=
v, struct ssusb_mtk *ssusb)
> =20
>  static int mtu3_probe(struct platform_device *pdev)
>  {
> +	const struct mtu3_platform_data *pdata;
>  	struct device_node *node =3D pdev->dev.of_node;
>  	struct device *dev =3D &pdev->dev;
>  	struct ssusb_mtk *ssusb;
> @@ -346,6 +348,9 @@ static int mtu3_probe(struct platform_device *pdev)
>  	platform_set_drvdata(pdev, ssusb);
>  	ssusb->dev =3D dev;
> =20
> +	pdata =3D device_get_match_data(dev);
> +	ssusb->set_phy_mode =3D pdata && pdata->set_phy_mode;
> +
>  	ret =3D get_ssusb_rscs(pdev, ssusb);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does this leave the MT6983 USB2 PHY mode unset in single-role Kconfig
builds and fixed peripheral mode?

phy_set_mode() is only called from ssusb_set_force_mode() in mtu3_dr.c,
which is only built under CONFIG_USB_MTU3_DUAL_ROLE.  With
CONFIG_USB_MTU3_HOST=3Dy, ssusb_set_force_mode() in mtu3_dr.h is an empty
stub, so ssusb_host_setup() never sets PHY_MODE_USB_HOST.

Similarly, when dr_mode is USB_DR_MODE_PERIPHERAL (via device tree or
CONFIG_USB_MTU3_GADGET=3Dy), mtu3_probe() only calls ssusb_gadget_init()
and never calls ssusb_set_force_mode() or phy_set_mode(), leaving the
XS-PHY USB2 ID signal unforced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v1-0-6760cea7bdb0@yahoo.com?part=3D7
