Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621443;
	b=z3qMK2lPW2E6iC+Oz/BsMdwPj/Gw99nCwB30VCdBJjtvHXfQu5k2ShIDovNKUc2nkgtK
	 KbQYH897B/1WqVcVSUhBXY+UG1VIJ/Hc0FzA6VcjQoiVqgstQyS63fo95AOvyvDxYI+Ez
	 Vi/pBfMGIO3bO9B0BP6ezohMQ8mX7Lq1HPNl4VXqJjc/OHteVD7CMBrRzc1dRBIaUisdT
	 MvrNUV9m/XJymmz33ZsnJpK0f60Jo/BysCEOnqBAWqhtT6pVBAE0xIINVOiOfj09AMO+x
	 OPHopWZdkqcjdAroezpXF9AsWk9HpD1EJsIj/hkwYnGQVMZFtIt/oB/UPYz9jfvgQkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ayabHaQKmOYxD40OM6cQpD8ZY78uc7CxZ2i1yAgOFpI=;
	b=vZh0lyK2Tvy2nFnSs+cIlfMOVT9TP15IUrw42pq680OtzTNxItrc/0lTxj+GZ6qoIbkH
	 epv17tZTGOVtuwLR6JOCD1w4JjD5VqhKVxJmvcAj+PSJBcTuwjmu9BK10QWrswiicu7kN
	 5y8BJhcScDj0ag/9OZMMFGrWj76QvycjYzg5Q6iQjukZqmsBf/R4ifOcqICn4ad/LuN0Q
	 /jgx1jEUvnDa8JkwRXxhSh3MsqeoRTLDRJBzMBh8Hkl9K89rN3g5Xz2I2JUekdsWIrTO6
	 7HYP5AbNnMQPLOcFq3lT5+U56dVo9gEAmBK23uFKBESLX3Onv6YX9/yGWpZIxYltFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzVHwLJ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBF7606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 09:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzVHwLJ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6122C1F000D9;
	Wed, 30 Dec 2026 09:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621443;
	bh=ayabHaQKmOYxD40OM6cQpD8ZY78uc7CxZ2i1yAgOFpI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XzVHwLJ1E8wrt36R1470k4k3pJThRZRT08CqAL2YGy9I1QzJjdYYbFz5JAGVTdLfT
	 3pXb/yAIK6qlqj4gqhbb/QbZQ9o6CKyVDnjBsb/89/Ecpu3O5JoA0yTW5oZIVKcqMw
	 K3tHMyH5JiZaShtX70np6YqDfZKQA2gMHL4rZlsPdTSzfdp1hsrSSB5aYuWPbZKxRj
	 7YPcLIviydAyd7s2+7IvJOSY5xyxvkE4AO0Ktx803M7HCVYtjmWsX/pHTRvHLMQk/0
	 qEvzDQjjW2AZf5T5rl41iB769v0b8PskBypUvwZ3PoFX3mVnt/1ofsKIE20YYjQ58O
	 pIRLJIA8cF6Bw==
Message-ID: <sashiko-outbox-292543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: host: xhci-plat: drop USB3 root hub without a USB3
 PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Shiyan" <eagle.alexander923@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261230085506.2681481-1-eagle.alexander923@gmail.com>
References: <20261230085506.2681481-1-eagle.alexander923@gmail.com>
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
Date: Wed, 30 Dec 2026 09:04:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] xhci-plat: phy-names usb3-phy check disables USB3 on
  non-DWC3/multi-port hosts
- [Medium] xhci-plat: zeroing usb3 num_ports leaves stale rhub causing
  debugfs NULL deref
- [Medium] xhci-plat: zeroing usb3 num_ports leaves 0-port USB3 root hub
  on USB3-only xHC
--

commit 63386b8e04ba7b63185bbd7163b246bf0b7fe2ae
Author: Alexander Shiyan <eagle.alexander923@gmail.com>

usb: host: xhci-plat: drop USB3 root hub without a USB3 PHY

This commit zeros usb3_rhub.num_ports in xhci_plat_setup() when the device
has a "phys" property without a "usb3-phy" entry in "phy-names", skipping
registration of the SuperSpeed root hub.

> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 36227f038d4d6..bab177fb5befe 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -120,7 +120,25 @@ static int xhci_plat_setup(struct usb_hcd *hcd)
>  	if (ret)
>  		return ret;
> =20
> -	return xhci_gen_setup(hcd, xhci_plat_quirks);
> +	ret =3D xhci_gen_setup(hcd, xhci_plat_quirks);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The xHC counts its ports from the extended capabilities, not from
> +	 * the PHY list, so it also advertises SuperSpeed ports when only the
> +	 * USB2 lanes are wired up.  Polling such a port drives a PHY pipe
> +	 * nobody powered and nobody is clocking: the first commands time out
> +	 * (GSTS.CSR_TIMEOUT), the controller raises USBSTS.HSE and stops its
> +	 * command ring, and then no port can be enabled anymore.  Without a
> +	 * usb3-phy the SuperSpeed root hub is unusable, so do not register it.
> +	 */
> +	if (device_property_present(hcd->self.sysdev, "phys") &&
> +	    device_property_match_string(hcd->self.sysdev, "phy-names",
> +					 "usb3-phy") < 0)
> +		hcd_to_xhci(hcd)->usb3_rhub.num_ports =3D 0;
> +
> +	return 0;

[Severity: High]
Can this check disable SuperSpeed on platforms that have a working USB3 PHY
under a different name?

xhci_plat_setup() is shared by generic-xhci, Cadence cdns3/cdnsp, Renesas,
and DWC3 hosts.  Even DWC3 itself only uses "usb3-phy" on single-port
controllers, while multi-port controllers use "usb3-0", "usb3-1", etc. in
dwc3_core_get_phy() (for example Qualcomm hamoa.dtsi).  Cadence cdns3 nodes
use "cdns3,usb3-phy" (for example imx8-ss-conn.dtsi), and generic-xhci nodes
often omit phy-names altogether (for example bcm4908.dtsi).

Because xhci_plat_probe() sets allow_single_roothub, all of those platforms
will silently skip shared_hcd, dropping SuperSpeed enumeration and USB 3.x
bulk streams while leaving any USB3 PHYs powered on by
usb_phy_roothub_alloc() unused.  Passing an explicit quirk or property from
the owning glue driver to its child xhci-hcd device would avoid assuming a
single-port DWC3 phy-names convention in generic xhci-plat.

[Severity: Medium]
Does zeroing usb3_rhub.num_ports after xhci_gen_setup() leave stale
port->rhub pointers that cause a NULL pointer dereference in debugfs?

xhci_gen_setup() -> xhci_mem_init() -> xhci_add_in_port() has already set
hw_ports[i].rhub =3D &xhci->usb3_rhub for each SuperSpeed port and allocated
usb3_rhub.ports.  When xhci_plat_probe() then skips shared_hcd,
xhci->usb3_rhub.hcd stays NULL, while xhci_debugfs_create_ports() still
creates portsc and portli files for all xhci->max_ports hardware ports.

Reading portli in xhci_portli_show() or writing portsc in xhci_port_write()
sees a non-NULL port->rhub and passes port->rhub->hcd (NULL) into
hcd_to_xhci() -> usb_hcd_is_primary_hcd(), crashing the kernel.  Skipping
the USB3 ports before xhci_mem_init() (such as via a quirk checked in
xhci_add_in_port()) would leave hw_ports[i].rhub NULL and avoid allocating
usb3_rhub.ports.

[Severity: Medium]
What happens on a USB3-only controller (usb2_rhub.num_ports =3D=3D 0) when
usb3_rhub.num_ports is zeroed here?

During xhci_gen_setup(), xhci_setup_port_arrays() enforces that at least
one root hub has ports, and xhci_hcd_init_usb3_data() binds main_hcd as the
USB3 root hub because xhci_get_usb3_hcd() returns main_hcd when
usb2_rhub.num_ports is zero.

Zeroing usb3_rhub.num_ports afterward bypasses the -ENODEV check in
xhci_setup_port_arrays() and returns 0.  usb_add_hcd() then starts the
controller and registers a 0-port USB3 primary root hub, which
hub_configure() rejects with -ENODEV, while xhci_plat_probe() still
succeeds and leaves all xHCI resources allocated on a dead controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230085506.2681=
481-1-eagle.alexander923@gmail.com?part=3D1
