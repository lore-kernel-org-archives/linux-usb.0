Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921813;
	b=4yxGXBhW0PnmZD5UyhdL98IyBDyR1uWy5qNqZmaM1WGis5KpSvTYj47E649VIRKQkXpQ
	 d2HFddQLN5grWXBKmld1nE1yCnEfJBKoH2XmofZMysZ3B7vaVSe3PpMdEHLhdNSvNJ45G
	 V5Gne3LU1dOePqsO5RvNraVa6UM9SpPxpCokJ6E9Vq/jRk/IAhWuD2xviCquSiFIajieZ
	 AWr/ljkdeN9BkxfuvVjwc6GHP4rIxZPH4HH4qQTf7GkDcSweL5I+jhrCAn2ZbR/jguVb/
	 4iX5PUZBIvUSx1aiHpu9Un9vedWkW9qTgomW1v138DMncNImJgaqBelzcLLdcSZNo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9mUfcCRcIz2zmYSQ8vKpLchnt2DiRtOOPljlYQdP1rc=;
	b=aIs1g0ljSqabb436XrJS7Y8zrGtd5SaU7Sspv8o68ojrlNkJQk1qDkgcZqzDP6eIB9ER
	 4pXR2nhTa9Lgg+o3fF1TPTvCqXWIuyluxJ2wGBNc4srHhyfQ/epQZYp3sVj2Ldvkx5pt5
	 kr6Q7j4kSxtDrBYcj9oV3R4Nz3xRsQzHOy2OlBkAXA1owsIpQNDtLEc/DLV89E7mxjPQZ
	 ekll/ODAVPNGb3YzkbjHgRWfNxldDw87LRD/BpPH45rkmGJr11hblMQ9ys9b/LEIgSrt5
	 QUSkACsUGCzh3fOLY7XJFJaRqmTSUSfIz74rrxLT752cREy8KnTkruW4z2GBQmD4MNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCuR0bE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBB1606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCuR0bE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DA781F00936;
	Thu, 10 Dec 2026 16:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921813;
	bh=9mUfcCRcIz2zmYSQ8vKpLchnt2DiRtOOPljlYQdP1rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCuR0bE1R4g0PswxJYcJIL/i0CT6FOmmpq6CQ5WzPuARMV13FOE7+0wQZ45KAzXKK
	 jbYhGfh+MSEwZeqgzPKDWLdniMN19RufDQ/XZ1IioDSB5Ak/VzL+AmbQfHNN6jh+vM
	 h1a5J8LjqF9494s3Kev54bbPSQvMCpC9JieuhWOYDd4gxVtU3qJZPrJuHsK/GNA/3w
	 axVQ0yWgHSVMGeU+vOQeGWh8lYRr74Tehq+13xqrasAlVCPR3xkVCJ18cHqYrqI4Se
	 pO0cDgQcK3xcEdIf3/VPQH3Zo65O+GxqpixyTBGwwayjnCQ1k7QN2YFF74xvYzd+IU
	 C0GuI7UdAJIUw==
Message-ID: <sashiko-outbox-261683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com>
References: <20261210-dwc3-phy-set-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com>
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
Date: Thu, 10 Dec 2026 16:56:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: dwc3: usb_add_hcd() clobbers USB_ROLE_HOST PHY submode to
  USB_ROLE_NONE
- [Medium] usb: dwc3: __dwc3_queue_mode() leaves requested_role stale on
  dwc3_set_mode()
- [Medium] usb: dwc3: extcon boot and OTG paths pass USB_ROLE_NONE to
  role-aware PHYs
- [Medium] usb: dwc3: dwc3_drd_update() passes unset or stale role via
  dwc3_set_mode()
- [Medium] usb: dwc3: dwc3_otg_update() calls phy_set_mode() instead of
  phy_set_mode_ext()
- [Low] usb: dwc3: duplicated phy_set_mode_ext() host/device loops in
  core.c
--

commit 6c3872ac1879dda1133970d594bc5e94a6d3fa6c
Author: Pankaj Dev <pankaj.dev@st.com>

usb: dwc3: cascade USB role to PHYs with phy_set_mode_ext

This commit switches DWC3 generic PHY mode updates in core.c to
phy_set_mode_ext() so role-aware PHYs receive the enum usb_role submode,
including on same-mode role switches.  It also updates debugfs mode
writes and role-switch default setup to call dwc3_set_role() when a host
or device role applies.

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index c061f31d4c555..7265398dbfa18 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -192,8 +192,31 @@ static void __dwc3_set_mode(struct work_struct *work)
>  	if (!desired_dr_role)
>  		goto out;
> =20
> -	if (desired_dr_role =3D=3D dwc->current_dr_role)
> +	if (desired_dr_role =3D=3D dwc->current_dr_role) {
> +		/*
> +		 * Update role-aware PHYs state on each role-switch event, including U=
SB_ROLE_NONE
> +		 * when the controller mode itself does not change.
> +		 */
> +		switch (dwc->current_dr_role) {
> +		case DWC3_GCTL_PRTCAP_HOST:
> +			for (i =3D 0; i < dwc->num_usb2_ports; i++)
> +				phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
> +						 requested_role);
> +			for (i =3D 0; i < dwc->num_usb3_ports; i++)
> +				phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
> +						 requested_role);
> +			break;
> +		case DWC3_GCTL_PRTCAP_DEVICE:
> +			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 requested_role);
> +			phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 requested_role);
> +			break;
> +		default:
> +			break;
> +		}
>  		goto out;
> +	}

[Severity: Low]
This isn't a bug, but this switch repeats the same USB2 and USB3
phy_set_mode_ext() host/device logic that appears further down in
__dwc3_set_mode() and again in dwc3_core_init_mode().  Extracting a small
static helper in core.c would avoid maintaining three copies.

[ ... ]

> @@ -1672,9 +1697,11 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>  		if (dwc->usb2_phy)
>  			otg_set_vbus(dwc->usb2_phy->otg, true);
>  		for (i =3D 0; i < dwc->num_usb2_ports; i++)
> -			phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
> +			phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
> +					 USB_ROLE_HOST);
>  		for (i =3D 0; i < dwc->num_usb3_ports; i++)
> -			phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
> +			phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
> +					 USB_ROLE_HOST);
> =20
>  		ret =3D dwc3_host_init(dwc);
>  		if (ret)

[Severity: High]
Can usb_add_hcd() immediately overwrite USB_ROLE_HOST back to
USB_ROLE_NONE on the generic PHYs here?

dwc3_core_init_mode() calls phy_set_mode_ext() with USB_ROLE_HOST before
dwc3_host_init().  On platforms that do not set dwc->skip_phy_init (most
glue drivers outside dwc3-qcom, dwc3-imx, and dwc3-imx8mp),
dwc3_host_init() registers xhci-hcd without xhci-skip-phy-init-quirk, so
xhci_generic_plat_probe() -> usb_add_hcd() acquires the same PHYs from
dwc->dev and calls usb_phy_roothub_set_mode().

usb_phy_roothub_set_mode() calls phy_set_mode(), which expands to
phy_set_mode_ext(..., 0) and collides with USB_ROLE_NONE, clobbering
host PHY configuration on host-only controllers.  The same overwrite can
also happen in __dwc3_set_mode() when xhci-plat binds asynchronously or
as a loadable module after dwc3_host_init() returns.

> diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
> index 01ebd73198e03..252d81cdab1a1 100644
> --- a/drivers/usb/dwc3/debugfs.c
> +++ b/drivers/usb/dwc3/debugfs.c

[ ... ]

> @@ -440,16 +441,20 @@ static ssize_t dwc3_mode_write(struct file *file,
>  	if (dwc->dr_mode !=3D USB_DR_MODE_OTG)
>  		return count;
> =20
> -	if (!strncmp(buf, "host", 4))
> +	if (!strncmp(buf, "host", 4)) {
>  		mode =3D DWC3_GCTL_PRTCAP_HOST;
> -
> -	if (!strncmp(buf, "device", 6))
> +		role =3D USB_ROLE_HOST;
> +	} else if (!strncmp(buf, "device", 6)) {
>  		mode =3D DWC3_GCTL_PRTCAP_DEVICE;
> -
> -	if (!strncmp(buf, "otg", 3))
> +		role =3D USB_ROLE_DEVICE;
> +	} else if (!strncmp(buf, "otg", 3)) {
>  		mode =3D DWC3_GCTL_PRTCAP_OTG;
> +	}
> =20
> -	dwc3_set_mode(dwc, mode);
> +	if (role =3D=3D USB_ROLE_NONE)
> +		dwc3_set_mode(dwc, mode);
> +	else
> +		dwc3_set_role(dwc, mode, role);
> =20
>  	return count;
>  }

[Severity: Medium]
Does calling dwc3_set_mode() here leave dwc->requested_role stale and
dwc->requested_role_pending set?

__dwc3_set_mode() now passes dwc->requested_role to phy_set_mode_ext()
unconditionally, even when notify_glue is false, but __dwc3_queue_mode()
skips updating requested_role when called through dwc3_set_mode():

drivers/usb/dwc3/core.c:__dwc3_queue_mode() {
	...
	dwc->desired_dr_role =3D mode;
	if (notify_glue) {
		dwc->requested_role =3D role;
		dwc->requested_role_pending =3D true;
	}
	...
}

If a write of "host" queues dwc3_set_role() and a subsequent write of
"otg" or an unrecognized string calls dwc3_set_mode() before drd_work
runs, __dwc3_set_mode() still invokes dwc3_pre_set_role() with the stale
USB_ROLE_HOST, and a later dwc3_set_mode() transition can pass a
mismatched pair such as (PHY_MODE_USB_DEVICE, USB_ROLE_HOST) to
phy_set_mode_ext().  Updating dwc->requested_role unconditionally and
clearing dwc->requested_role_pending when !notify_glue would keep mode
and role in sync.

> diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
> index 55036466ec7aa..e9253542edcab 100644
> --- a/drivers/usb/dwc3/drd.c
> +++ b/drivers/usb/dwc3/drd.c
> @@ -503,15 +503,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
>  {
>  	struct usb_role_switch_desc dwc3_role_switch =3D {NULL};
>  	u32 mode;
> +	enum usb_role role =3D USB_ROLE_NONE;
> =20
>  	dwc->role_switch_default_mode =3D usb_get_role_switch_default_mode(dwc-=
>dev);
>  	if (dwc->role_switch_default_mode =3D=3D USB_DR_MODE_HOST) {
>  		mode =3D DWC3_GCTL_PRTCAP_HOST;
> +		role =3D USB_ROLE_HOST;
>  	} else {
> +		if (dwc->role_switch_default_mode =3D=3D USB_DR_MODE_PERIPHERAL)
> +			role =3D USB_ROLE_DEVICE;
>  		dwc->role_switch_default_mode =3D USB_DR_MODE_PERIPHERAL;
>  		mode =3D DWC3_GCTL_PRTCAP_DEVICE;
>  	}
> -	dwc3_set_mode(dwc, mode);
> +
> +	if (role =3D=3D USB_ROLE_NONE)
> +		dwc3_set_mode(dwc, mode);
> +	else
> +		dwc3_set_role(dwc, mode, role);
> =20
>  	dwc3_role_switch.fwnode =3D dev_fwnode(dwc->dev);
>  	dwc3_role_switch.set =3D dwc3_usb_role_switch_set;

[Severity: Medium]
Should the other dual-role paths in drd.c also pass the active USB role
to role-aware PHYs?

dwc3_drd_update() still calls dwc3_set_mode() for initial extcon setup,
and dwc3_otg_update() still calls phy_set_mode() instead of
phy_set_mode_ext() on native OTG host and device transitions.  Both pass
submode 0 (USB_ROLE_NONE), leaving role-aware PHY pull-up and Vbus-valid
state unconfigured on extcon boot and native OTG switches.

[Severity: Medium]
Can dwc3_drd_update() pass an unset or stale role to phy_set_mode_ext()
during extcon initialization?

dwc3_drd_init() registers dwc3_drd_notifier() (which calls
dwc3_set_role()) before calling dwc3_drd_update() (which calls
dwc3_set_mode()).  At boot dwc->requested_role stays USB_ROLE_NONE, and
an extcon notification racing ahead of dwc3_drd_update() can produce a
mismatched mode and role:

CPU0                              CPU1
dwc3_drd_init()
  extcon_register_notifier(...)
                                  dwc3_drd_notifier()
                                    dwc3_set_role(dwc, HOST,
                                                  USB_ROLE_HOST)
  dwc3_drd_update()
    dwc3_set_mode(dwc, DEVICE)    <-- desired_dr_role=3DDEVICE,
                                      requested_role stays USB_ROLE_HOST

__dwc3_set_mode() then calls phy_set_mode_ext() with
(PHY_MODE_USB_DEVICE, USB_ROLE_HOST).  Calling dwc3_set_role() from
dwc3_drd_update() would match dwc3_drd_notifier() and avoid both the
boot-time USB_ROLE_NONE and the stale role.

[Severity: Medium]
In dwc3_otg_update(), do the native OTG transitions need
phy_set_mode_ext() with USB_ROLE_HOST and USB_ROLE_DEVICE?

dwc3_otg_update() already passes USB_ROLE_HOST and USB_ROLE_DEVICE to
dwc3_pre_set_role(), but its generic PHY calls still use phy_set_mode():

drivers/usb/dwc3/drd.c:dwc3_otg_update() {
	...
	phy_set_mode(dwc->usb2_generic_phy[i],
		     PHY_MODE_USB_HOST);
	...
	if (dwc->usb2_generic_phy[0])
		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
	dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
	...
}

Because phy_set_mode() passes submode 0 (USB_ROLE_NONE), every native
OTG host or device switch sends USB_ROLE_NONE to role-aware PHYs instead
of the active role.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-dwc3-phy-s=
et-mode-ext-v2-v2-1-77df75f6a15d@foss.st.com?part=3D1
