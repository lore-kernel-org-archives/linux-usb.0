Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628510;
	b=AETpC4RiR+dioPrOqI17vWQ6h0V7WfF6XPJ7OPlkpdR5VGf0k2kWXh/tQ8Jvo3AR0NTA
	 f+qW2o95EI7rSPLCUUGmkpDMoy0cBOKBR6FJeCkgSr1GqHKDet3Xh2z+ZZw2ird1aBTFN
	 SrXUR4YDK90Fw8z0YKKVRuMvx/uRPDrGF7HyuRf9nOgtcvuUUYJ3d56bTYBfoclOOl/KG
	 +8YkBXq8GOAbOR7zHyD1Hpy7hos+NR9KQhqOfagbvZX8xng0koSrVWfdKvvb+Wlq/edSd
	 WUwSv7Nivey2SCFp43Lt+Nm5YpFDIIMpBod/UOcTgcL20f9dR69Lt+vEBVDUrH3oAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ynrfImECA/FVw3NUvmjIJ2CkKU7Qyvzt/xvx2+2+K1Y=;
	b=sY13vG3fZ6e4PPRDljyRP3EyqUQc1zxBmchT9CXTYtxSOZsPs/sf3HabQv39nIk4GtQG
	 jkd5lMMnOWkXdeu43BBiqmMftE6HWMKYyKgN1r3SZIM+N1zd952NayBwPmoAfpTkWP2fl
	 PynmLgRGTXjz6pg6ihyW9ItlfcAoMd2ETOOLWe8Cr8iRURbx4df+T53SlhMqms4aSGqXo
	 p39oLqnZVwlAmRsCP3WBO+LIE8GGJGJsg9c5X5rgpTgh8KTs6APoQgxWEKktGiTDHsgv3
	 jz1+NwrAGjKVUcLQTPEMclOOtp09AePpYeIYe6uzV7nBScJDezt/2fum4uK3t0NVDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkS2wNTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA67606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 07:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkS2wNTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144F31F00936;
	Mon,  7 Dec 2026 07:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628509;
	bh=ynrfImECA/FVw3NUvmjIJ2CkKU7Qyvzt/xvx2+2+K1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KkS2wNTkHmVCL2E+ZvBpjMOG7WNSJaNqG1Tuhz6n6fpUf1ZNybvxHVh4XIKC+jHur
	 O7KOOYxq8l2sbCySHJ7ul6iO699FmjLByJm45ORxdnqT0zkTUIiFJyPfdOmJa1g7vg
	 13AhCnlss66ZK+P1z4tKfMElZt10r6S+A4jGqLctq/lFGdUGD/ds/qxBYE/g49KHPs
	 gUIzjFYk3qyQBJH45MNg1jpOc7WhtTGZytrQuzPV/ZxSYeeYN9n/lARPjwDbQChX9M
	 SgM8MdwJzy5tRum0VG9FiDEzqKNTLsjtPDJUI6+gbehGI/agPON4rElGqSqSZZXrZZ
	 4ZRADgvFEiIUw==
Message-ID: <sashiko-outbox-253491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: meson: g12a: disable vbus on removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
References: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:28:28 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: meson-g12a: vbus disable in remove() races with
  OTG IRQ thread
- [Medium] usb: dwc3: meson-g12a: vbus leaked on remove() in peripheral
  dr_mode
--

commit 63548a10f94befc8408df81bca04c83540e4cfb0
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

usb: dwc3: meson: g12a: disable vbus on removal

This commit disables priv->vbus in dwc3_meson_g12a_remove() when
priv->otg_phy_mode is PHY_MODE_USB_HOST.

> diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-m=
eson-g12a.c
> index ca07e813fd64f..1b5bd088427ae 100644
> --- a/drivers/usb/dwc3/dwc3-meson-g12a.c
> +++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
> @@ -847,6 +847,9 @@ static void dwc3_meson_g12a_remove(struct platform_de=
vice *pdev)
>  		phy_exit(priv->phys[i]);
>  	}
> =20
> +	if (priv->vbus && priv->otg_phy_mode =3D=3D PHY_MODE_USB_HOST)
> +		regulator_disable(priv->vbus);

[Severity: Medium]
Can this regulator_disable(priv->vbus) call race with
dwc3_meson_g12a_irq_thread()?

In USB_DR_MODE_OTG, dwc3_meson_g12a_otg_init() registers the IRQ with
devm_request_threaded_irq(), so it stays active until devres_release_all()
runs after remove() returns.  With no shared lock and priv->otg_phy_mode
left unchanged, an ID-change interrupt can disable priv->vbus twice:

CPU0                                CPU1
dwc3_meson_g12a_remove()
  if (priv->otg_phy_mode =3D=3D
      PHY_MODE_USB_HOST)
    regulator_disable(priv->vbus)
                                    dwc3_meson_g12a_irq_thread()
                                      otg_id =3D dwc3_meson_g12a_get_id()
                                      if (otg_id !=3D priv->otg_phy_mode)
                                        dwc3_meson_g12a_otg_mode_set(...)
                                          regulator_disable(priv->vbus)
                                            <-- unbalanced disable

This triggers the unbalanced disable warning in _regulator_disable().  In
device mode, the same window allows the IRQ thread to re-enable priv->vbus
after remove() skips the disable, leaving it powered and hitting
WARN_ON(regulator->enable_count) in _regulator_put().

Disabling or freeing the IRQ before checking priv->otg_phy_mode and
disabling priv->vbus would avoid the race.

[Severity: Medium]
Does guarding this with priv->otg_phy_mode =3D=3D PHY_MODE_USB_HOST leak
priv->vbus in USB_DR_MODE_PERIPHERAL?

dwc3_meson_g12a_probe() enables priv->vbus unconditionally before reading
dr_mode and setting priv->otg_phy_mode:

drivers/usb/dwc3/dwc3-meson-g12a.c:dwc3_meson_g12a_probe() {
    ...
	if (priv->vbus) {
		ret =3D regulator_enable(priv->vbus);
		if (ret)
			goto err_rearm;
	}

	/* Get dr_mode */
	priv->otg_mode =3D usb_get_dr_mode(dev);

	if (priv->otg_mode =3D=3D USB_DR_MODE_PERIPHERAL)
		priv->otg_phy_mode =3D PHY_MODE_USB_DEVICE;
	else
		priv->otg_phy_mode =3D PHY_MODE_USB_HOST;
    ...
}

Since dwc3_meson_g12a_otg_init() only runs dwc3_meson_g12a_otg_mode_set()
for USB_DR_MODE_OTG, peripheral dr_mode with vbus-supply stays enabled in
PHY_MODE_USB_DEVICE.  remove() then skips the disable, leaving priv->vbus
powered and hitting WARN_ON(regulator->enable_count) in _regulator_put().

Switching to host via userspace usb_role_switch also enables priv->vbus a
second time, so unbinding in host mode still leaks an enable reference.
Reading dr_mode before enabling priv->vbus in dwc3_meson_g12a_probe(), and
only enabling and unwinding it in host mode, would keep the paths balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179662776564.26756.=
1941470675185888587@mail.zgclab.edu.cn?part=3D1
