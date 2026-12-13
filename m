Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181619;
	b=sGqZWC87zmJ1uY/w8tEQVZi/X5cJZCiV2EfQN4j1bLAC9j3YEttBg9BrdUqaszCTl3nX
	 Jr+W+R6KeLiuEmZEnRPgoO3s9wIV2e/WxtYcfBsNsMXlkEh9c1HtuEVv4FR684v6V36Mb
	 xux68lmtjEnOVLO7C+QSIMrdjLcfZtB73ziNHYF8/BPdY/rNkWYESTH0z1iQ1tsiY/XcU
	 ivw9LWFXJZS1p6ORGoD5Agz0tDysckbLP4liIdSOdeucBVnS8TLW6PhulUvzQ8WTDENa/
	 dAnbzN2LgpNrBqOvqruxh0591nADbvtI3vuWdLqhKN3stTYyd5BJi028bysFI/OB78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1mgB18SvL5ILCsl6Bgu+Tsx1u7PsQG6HKd/nEQOs0qo=;
	b=PxQh+SwvFWebZ3aNWJX3y1fSiQIxpnM6mVRT34If/j34fG94+Xno93UrvDtl2lW410fP
	 2AdcI+DSawqbBnOiNDAVpipcNADI4k2g1N1OTn9LyaDm9dReXyjDhlm0/iiQ72awPaobG
	 rJt4CnSO1cRhBsM7yvyqxrygUVlaNYjaFYsQiTbjOfyV5lmX46FulCJvoFGlkYd+WxqEp
	 3B/RlhwFyUgXjNjTL6eJ6lwksBB5fD3WZ/x7iJb9IAPOY8vxE4fjBd7WfW4SvjFECncgj
	 VWRMKyWMnNh0THz6NO72Ch2ddvT7OeP+8+iL+q5Q1iVlSiYPQFtRntDuGTsj19B9u6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+BjlDZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71841606A31D;
	Sun, 13 Dec 2026 17:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+BjlDZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96EE1F00936;
	Sun, 13 Dec 2026 17:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181619;
	bh=1mgB18SvL5ILCsl6Bgu+Tsx1u7PsQG6HKd/nEQOs0qo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k+BjlDZLurBkBx/HBg0Sm+9+U+YiY7HMzZq+bsyZ45dI37jLOr9eE3+q6fI7Ku+Wn
	 C65FA4ePkvVUoVG594CAw6hJOeWk9VCWyy6i/dRHbBq/ppovDQD3qWotrAYLNruF3B
	 vUjXnzfJ2UhJNa3Ps/rsoKBLPEKlP5zd0ErQ/5bsvEQ3+RYAWU+W7S0KZO+2a2S8iG
	 Ovay+MusEV19loKPnv6isCjJeJ5yYUs3k+ls5oQbBcnB8WTck5PS6kOeQKyajsH//O
	 IYzmU5CFRtTFnYnbDXbP7AFMwWkCDa6LW8jxQOtyXB6oXCHWGO6y12m4EKLRtOCpgp
	 gjHi/eRyoIOyQ==
Message-ID: <sashiko-outbox-267034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] usb: mtu3: Set the USB2 PHY mode with the role
 on MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261213-aries-usb-v2-5-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-5-0ed499698d2f@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:06:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: mtu3: USB_ROLE_NONE with host default breaks disconnect
  and PHY mode
- [Medium] usb: mtu3: ssusb_mode_sw_work() spuriously resumes PM on
  no-op role updates
- [Medium] usb: mtu3: MT6983 USB2 PHY mode unset at probe in OTG
  host-default paths
--

commit a0ad08a62da7c4c8e3535bda756359316056c72e
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

usb: mtu3: Set the USB2 PHY mode with the role on MT6983

This patch adds a set_phy_mode platform data flag for MT6983 and calls
phy_set_mode() on the USB2 PHY during role switches in
ssusb_mode_sw_work() and during single-role probe in mtu3_probe().

> diff --git a/drivers/usb/mtu3/mtu3_dr.c b/drivers/usb/mtu3/mtu3_dr.c
> index 262922057b13b..4b6b1a1a71399 100644
> --- a/drivers/usb/mtu3/mtu3_dr.c
> +++ b/drivers/usb/mtu3/mtu3_dr.c
> @@ -136,6 +136,21 @@ static void ssusb_mode_sw_work(struct work_struct *w=
ork)
> =20
>  	current_role =3D ssusb->is_host ? USB_ROLE_HOST : USB_ROLE_DEVICE;
> =20
> +	if (pm_runtime_resume_and_get(ssusb->dev) < 0)
> +		return;

[Severity: Medium]
Does moving pm_runtime_resume_and_get() before the current_role =3D=3D
desired_role check cause spurious runtime PM resume/suspend cycles on
non-MT6983 SoCs?

On platforms where ssusb->set_phy_mode is false, ssusb_set_phy_mode() is a
no-op.  Because usb_role_switch_set_role() does not filter redundant role
updates, a no-op notification when runtime PM is allowed will now wake the
controller, run clocks and PHYs up, and immediately suspend again.  Checking
!ssusb->set_phy_mode && current_role =3D=3D desired_role before resuming wo=
uld
preserve the previous behavior.

> +
> +	/*
> +	 * Without a role, put the PHY back in OTG mode. A PHY whose VBUS input
> +	 * isn't wired then reports the end of the session, which the device MAC
> +	 * sees as VBUS dropping.
> +	 */
> +	if (desired_role =3D=3D USB_ROLE_NONE)
> +		ssusb_set_phy_mode(ssusb, PHY_MODE_USB_OTG);
> +	else if (desired_role =3D=3D USB_ROLE_HOST)
> +		ssusb_set_phy_mode(ssusb, PHY_MODE_USB_HOST);
> +	else
> +		ssusb_set_phy_mode(ssusb, PHY_MODE_USB_DEVICE);
> +
>  	if (desired_role =3D=3D USB_ROLE_NONE) {
>  		/* the default mode is host as probe does */
>  		desired_role =3D USB_ROLE_HOST;

[Severity: High]
When otg_sx->default_role is USB_ROLE_HOST (the default in
ssusb_role_sw_register()), does a USB_ROLE_DEVICE to USB_ROLE_NONE
transition both suppress the disconnect interrupt and leave the PHY in the
wrong mode?

After setting PHY_MODE_USB_OTG, desired_role is immediately remapped to
USB_ROLE_HOST and execution enters case USB_ROLE_HOST, calling mtu3_stop().
mtu3_stop() disables and clears MAC interrupts and powers down the device
IP before the threaded mtu3_irq -> mtu3_link_isr() can run.  Since
mtu3_link_isr() is the only place that clears mtu->connected, calls
mtu3_gadget_disconnect(), and drops the pm_runtime_get(mtu->dev) taken on
connect, each connected detach skips driver->disconnect() and leaks a
runtime PM reference on mtu->dev.

In addition, case USB_ROLE_HOST then switches the controller to host mode
and enables VBUS while the USB2 PHY remains in PHY_MODE_USB_OTG with ID
unforced and session end asserted.

> diff --git a/drivers/usb/mtu3/mtu3_plat.c b/drivers/usb/mtu3/mtu3_plat.c
> index 3e8fc6064610d..22d95e32c5657 100644
> --- a/drivers/usb/mtu3/mtu3_plat.c
> +++ b/drivers/usb/mtu3/mtu3_plat.c

[ ... ]

> @@ -399,6 +417,7 @@ static int mtu3_probe(struct platform_device *pdev)
>  		}
>  		break;
>  	case USB_DR_MODE_HOST:
> +		ssusb_set_phy_mode(ssusb, PHY_MODE_USB_HOST);
>  		ret =3D ssusb_host_init(ssusb, node);
>  		if (ret) {
>  			dev_err(dev, "failed to initialize host\n");

[Severity: Medium]
Should the USB_DR_MODE_OTG branch in mtu3_probe() also set the USB2 PHY to
PHY_MODE_USB_HOST?

In USB_DR_MODE_OTG, mtu3_probe() initializes the controller in host mode via
ssusb_host_init() -> ssusb_host_setup(), while phy-mtk-xsphy leaves the PHY
in PHY_MODE_USB_OTG.  With enable-manual-drd (or extcon when EXTCON_USB_HOST
is already active at boot, or OTG with no switch configured),
ssusb_otg_switch_init() never calls ssusb_set_mode(), so initial USB2 host
mode stays broken with ID unforced and, under mediatek,force-vbus,
P2D_RG_SESSEND asserted.  In manual DRD mode, writing "host" to debugfs is
also rejected with -EINVAL because ssusb->is_host is already true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v2-0-0ed499698d2f@yahoo.com?part=3D5
