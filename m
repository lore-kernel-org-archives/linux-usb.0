Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337673;
	b=K23L6v4sgGIfYMuZh67VUowri9vNSJKVMealrs91OI3nIywFoZSZrcv0BxlhO4zvz+U2
	 XZOS3BLDNFkR7/VIVE7on66jh9q45T1fqXFu5woxRmbh7C85H4xyS4gWPrR3Yk22oLKf1
	 u5hXHX03omHTpngviP8s14Odf2rdWE7vRsjO9bvi1+ryQbLftiNQ0nUoYySUeLdtu0zxO
	 JCYSksx6C8u/l2PUgkmgc9PdvCVTjJUy1zr03jEQ2V/Q1r2oNjyttw+rsfRcbHOqAY9PP
	 v/PyTp1et29ELEAa0j/6X4iXuXQH8NWf51hVjnSm9n0LOSUlo38rJ8xWDVG/wxRgYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=USNKw2k3zjQPYvjKXVJVmzxXLPTUoDOyLI5MtcRdZAU=;
	b=3cTkydq1sS3OoCeTXAVXkoOX44cLS7PJfhibpOZu28Q+ZGAcTvFoHTKy+VkQZpxafxSM
	 y6xj5FQQi2QDOZ24rUkHPupBOxhiJIOAIg398aZGv/j+3JLEiAy/pkaKWRdNV/a3o+jmg
	 uvNnL4cRCY2pY637g//jCRuW/8G6tHv+trSs8e0j5O10T0vnnNGfHiBQ80pS+o+unA+LA
	 3AzE+Tlz72d6pSEa6g/kJW154ZyGbimmGeOT2eUm8fSL8VlIBQlE535LDDG7wrPMLSmmf
	 IinzMhrJd7nIrLlcf+sxH6eHRJE5t3rAzYNX7EQMoooUZD8sgTHURC3rhPdfs0RMrcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngafuBEv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE105606A32E;
	Sun, 27 Dec 2026 02:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngafuBEv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8CA1F000DB;
	Sun, 27 Dec 2026 02:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798337673;
	bh=USNKw2k3zjQPYvjKXVJVmzxXLPTUoDOyLI5MtcRdZAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ngafuBEvSe0XjvLepW2rOycSic2RGLutF7ukkuVQbD7v0UZcSpF2/dwEyTC53HbP8
	 uZpJEWMRL645gmoRcpFUuBL3ns5v0PqVLIC4EStgTS5Z2WO+ZGh/mWO22vzuEDVcAd
	 DDcPrFqNYEKTEgzvJU6QDgGjU94BTb/PtwprONE/GMySLqPbIDcFmN+w5geDZc79ty
	 hPlAkLv/xvkn+elHNUsaFx7AJ4g+zqvchGExE6Yx6rJqWfD3nDjVmR7ia8iGtlFG96
	 p1Timz7n34wAUYwWu4ePPkT6ji8FTc1x/Yof/GdnZBbyDnlPvJ5cy3WEf8shLkPvsF
	 Wx/opBN0ppzxg==
Message-ID: <sashiko-outbox-289325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 3/3] usb: roles: add USB High Speed connector
 multiplexer driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227020050.679134-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261227020050.679134-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 27 Dec 2026 02:14:32 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] usb: roles: usb_hs_mux_set_role() ignores mux and controller
  errors
- [Medium] usb: roles: usb_hs_mux_cleanup() leaves controller in active
  USB role
- [Medium] usb: roles: premature fwnode_handle_put() on
  usb_hs_mux_probe() error
- [Medium] usb: roles: leak endpoint fwnode reference on error in
  usb_hs_mux_probe()
- [Low] usb: roles: USB_HS_MUX depends on hidden MULTIPLEXER instead of
  selecting it
- [Low] usb: roles: usb_hs_mux_probe() defers forever on disabled
  controller
- [Low] usb: roles: wrong %d format for unsigned int in
  usb_hs_mux_probe()
- [Low] usb: roles: dead code in usb-hs-mux driver
--

commit ba132f6248335804fe79faaf692510a61c87f524
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

usb: roles: add USB High Speed connector multiplexer driver

This commit adds a platform driver for a High Speed USB data-line
multiplexer that exposes one role switch per connector and forwards the
selected role to the USB controller's role switch.

> diff --git a/drivers/usb/roles/Kconfig b/drivers/usb/roles/Kconfig
> index f8b31aa67526b..bf60bec4dd0ad 100644
> --- a/drivers/usb/roles/Kconfig
> +++ b/drivers/usb/roles/Kconfig
> @@ -26,4 +26,13 @@ config USB_ROLES_INTEL_XHCI
>  	  To compile the driver as a module, choose M here: the module will
>  	  be called intel-xhci-usb-role-switch.
> =20
> +config USB_HS_MUX
> +	tristate "USB High Speed connector multiplexer"
> +	depends on USB_ROLE_SWITCH && MULTIPLEXER

[Severity: Low]
Should this select MULTIPLEXER instead of depending on it?

MULTIPLEXER is a promptless symbol in drivers/mux/Kconfig intended to be
selected by consumer drivers, so depending on it hides USB_HS_MUX in
menuconfig and drops it in olddefconfig unless MUX_CORE or another mux
consumer is enabled.  The dependency on USB_ROLE_SWITCH is also redundant
here since USB_HS_MUX is already inside the if USB_ROLE_SWITCH block.

> diff --git a/drivers/usb/roles/usb-hs-mux.c b/drivers/usb/roles/usb-hs-mu=
x.c
> new file mode 100644
> index 0000000000000..32e90bb2a5b7f
> --- /dev/null
> +++ b/drivers/usb/roles/usb-hs-mux.c

[ ... ]

> +	if (selected >=3D 0 && selected !=3D mux->active_port) {
> +		if (mux->active_port >=3D 0)
> +			mux_control_deselect(mux->mux);
> +
> +		ret =3D mux_control_select(mux->mux, mux->ports[selected].state);
> +		if (ret) {
> +			dev_err_ratelimited(mux->dev,
> +					    "failed to select connector %d: %d\n",
> +					    selected, ret);
> +			mux->ports[selected].errors++;
> +			mux->active_port =3D -1;
> +		} else {
> +			mux->active_port =3D selected;
> +		}
> +	}
> +
> +	/*
> +	 * The controller's role switch is asynchronous but idempotent for an
> +	 * unchanged role: a same-role move of the data path only flips the mux
> +	 * and does not reinitialise the controller.
> +	 */
> +	ret =3D usb_role_switch_set_role(mux->ctrl_sw, selected_role);
> +	if (ret)
> +		dev_err_ratelimited(mux->dev, "controller role switch failed: %d\n",
> +				    ret);
> +
> +	mutex_unlock(&mux->lock);
> +
> +	return 0;

[Severity: Medium]
Should usb_hs_mux_set_role() abort and propagate the error when
mux_control_select() or usb_role_switch_set_role() fails?

With the default MUX_IDLE_AS_IS idle state, mux_control_deselect() leaves
the data lines routed to the old connector.  Falling through to
usb_role_switch_set_role(mux->ctrl_sw, selected_role) after
mux_control_select() fails drives the controller into the new role while
the physical lines are still on the other port.

Returning 0 on either failure also leaves port->role and mux->desired_port
diverged from hardware and causes the role-switch core to update sw->role
and emit KOBJ_CHANGE as if the switch succeeded.  Additionally, when an
inactive port updates and neither selected nor selected_role changes,
forwarding to mux->ctrl_sw still triggers unnecessary callbacks and
KOBJ_CHANGE uevents.

[ ... ]

> +	if (mux->ctrl_sw) {
> +		usb_role_switch_put(mux->ctrl_sw);
> +		mux->ctrl_sw =3D NULL;
> +	}
> +
> +	if (mux->active_port >=3D 0) {
> +		mux_control_deselect(mux->mux);
> +		mux->active_port =3D -1;
> +	}

[Severity: Medium]
Does usb_hs_mux_cleanup() leave the USB controller stuck in an active role
if the driver is unbound while a connector is in USB_ROLE_HOST or
USB_ROLE_DEVICE?

Once both port role switches are unregistered, connector drivers can no
longer clear the role through them, and a later rebind selects connector 0
while the controller is still running the previous role.  Resetting
mux->ctrl_sw to USB_ROLE_NONE when a non-NONE role was forwarded would
avoid leaving stale controller state without disturbing probe-failure
unwind.

[ ... ]

> +	if (mux_control_states(mux->mux) < USB_HS_MUX_PORTS)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "mux controller has %d states, need %d\n",
> +				     mux_control_states(mux->mux),
> +				     USB_HS_MUX_PORTS);

[Severity: Low]
mux_control_states() returns unsigned int, so the first format specifier
should be %u rather than %d.

> +	ctrl =3D fwnode_find_reference(dev_fwnode(dev), "usb-controller", 0);
> +	if (IS_ERR(ctrl))
> +		return dev_err_probe(dev, PTR_ERR(ctrl),
> +				     "failed to find USB controller\n");
> +
> +	mux->ctrl_sw =3D usb_role_switch_find_by_fwnode(ctrl);
> +	fwnode_handle_put(ctrl);
> +	if (!mux->ctrl_sw)
> +		return -EPROBE_DEFER;

[Severity: Low]
Can this defer probe indefinitely if the referenced usb-controller node is
disabled?

fwnode_find_reference() returns disabled DT nodes, which never probe or
register a role switch, so checking fwnode_device_is_available(ctrl) and
returning -ENODEV avoids permanent deferral for both this driver and
connectors waiting on it.  Using dev_err_probe(dev, -EPROBE_DEFER, ...) on
the deferral path would also record the deferral reason in debugfs.

[ ... ]

> +	fwnode_graph_for_each_endpoint(dev_fwnode(dev), ep) {
> +		if (!fwnode_property_present(ep, "usb-role-switch"))
> +			continue;
> +
> +		ret =3D fwnode_property_read_u32(ep, "mux-state", &state);
> +		if (ret || state >=3D USB_HS_MUX_PORTS) {
> +			ret =3D -EINVAL;
> +			goto err;
> +		}
> +		if (mux->ports[state].fwnode) {
> +			ret =3D -EINVAL;
> +			goto err;
> +		}

[Severity: Medium]
Do these error paths leak the fwnode reference held by ep?

fwnode_graph_for_each_endpoint() holds a reference on the current endpoint
until the next iteration, so exiting the loop early via goto err skips
fwnode_handle_put(ep) before ep is stored in mux->ports[state].fwnode.

[ ... ]

> +	for (i =3D 0; i < USB_HS_MUX_PORTS; i++) {
> +		snprintf(name, sizeof(name), "%s-port%u", dev_name(dev), i);
> +		desc.name =3D name;
> +		desc.fwnode =3D mux->ports[i].fwnode;
> +		desc.set =3D usb_hs_mux_set_role;
> +		desc.get =3D usb_hs_mux_get_role;
> +		desc.driver_data =3D &mux->ports[i];
> +		mux->ports[i].sw =3D usb_role_switch_register(dev, &desc);
> +		if (IS_ERR(mux->ports[i].sw)) {
> +			ret =3D PTR_ERR(mux->ports[i].sw);
> +			mux->ports[i].sw =3D NULL;
> +			mutex_unlock(&mux->lock);
> +			goto err;
> +		}
> +	}

[ ... ]

> +err:
> +	for (i =3D 0; i < USB_HS_MUX_PORTS; i++) {
> +		if (mux->ports[i].fwnode)
> +			fwnode_handle_put(mux->ports[i].fwnode);
> +		mux->ports[i].fwnode =3D NULL;
> +	}
> +	return ret;

[Severity: Medium]
Does jumping to err: drop mux->ports[0].fwnode while mux->ports[0].sw is
still registered?

usb_role_switch_register() stores desc->fwnode in sw->dev.fwnode without
taking a reference.  If registering port 1 fails, the err: loop puts
mux->ports[0].fwnode before devm runs usb_hs_mux_cleanup() to call
usb_role_switch_unregister(mux->ports[0].sw), which dereferences
sw->dev.fwnode in component_del() and device_del().  Removing the fwnode
put loop at err: and letting usb_hs_mux_cleanup() handle teardown keeps the
reference alive until after unregistration.

> +static void usb_hs_mux_remove(struct platform_device *pdev)
> +{
> +	/* cleanup runs through the devm action registered in probe */
> +}

[Severity: Low]
Can usb_hs_mux_remove() be omitted since platform_driver.remove is optional
when all cleanup runs via devm?  Similarly, platform_set_drvdata(pdev, mux)
in usb_hs_mux_probe() and the errors counter in struct usb_hs_mux_port are
never read anywhere in the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020050.6791=
34-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
