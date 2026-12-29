Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515967;
	b=zQTA8G85YYmGI8sHV+rP+oHvXVCCfkp0OW8H74ENqDLanK8Xzu16k6VuSYaI6KdjusP3
	 kspKvdXS5mIe9pfEKjIoYtS9W062RyDLGdxUpq6SoaXisW6XtmnVrZ06nNy5NUmG7xxfk
	 ZxDgQfQG2B5aKygpW8Zp61pxnZ6Nrq8If1ZRnLdGOpZ48s15tkP6IuxL8UwSLqfTHBz5E
	 YdPcTqBZJDmWjhsDYWu0jb2jYI91dXoGJjMJ5Ysp+yokFtlW0F5AUPkdTMIY+CoMictIZ
	 7UaRblB3NgCym+ERujKEv3UqF+20X8beB0D/OGBT6AwjxTXT332BglweUCMSnRyb6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iJsgYpAGS85oyft+/r33Tc9svRXw1aVzxd6I10RbQCM=;
	b=tHnwbmpY6UvWRg7t8ANNlh51HyEifci22FlHZjW/hGBaSn9bo1Rh1Z9CsZmC5eUoMtKg
	 T/tX/Exsc8IRZWr1sq35rAdUhH8cKgkxwEYknO7pmKD2/i3ejUip9WZFcRx1xzqqqxAOw
	 0dpj6kp1DkyHWs2FNG3MPlFcbqVuk2ZVdkys+GPwTWC0I4pmcxfMtl0p2OHAqVd4o86Z7
	 eUU6LUl9lgDTpZ0+BYTNbf9B1J6By9IEoz+fp6l0dmlITuwGe2DqGuITzBOK/FdE6lA2v
	 1AT3KceMxbLEtNwqI9AMxlP8ybltDADEORfO+w6BWrPpoeC7hhDUH19WRWqXJzM0pgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjV8nKOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5BF606A31F;
	Tue, 29 Dec 2026 03:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjV8nKOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA851F000D9;
	Tue, 29 Dec 2026 03:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515967;
	bh=iJsgYpAGS85oyft+/r33Tc9svRXw1aVzxd6I10RbQCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SjV8nKOqOZZ8R45Me7AB6+LMFXwh4eEwkVjWx3oRJA9PokybIPOSelRBq6GGzRHMM
	 fkCU+pr42i/V9TIaQCA0RJvyzkQxBEjr2Jdunga6kJlM6Ei7V2MdViliydCElWFZcY
	 US4kQa6IPCjFRJ8MFTEBayXjJqouNYK47NuwFg6EcaT7HPhMeajzi4znHue5JWxZXV
	 SFaTuFa/JDcodDvHgqGQ5EtoHnoVcQuZEqA25+FO6y/j6lo6inhxS+KItxsGIvAe++
	 cvhH9Q6Xnhc6xuSa2v5DPAi6jl8Gi8oruFI8mm27bzIaXmT8wnwao4by3vSuMzqpBe
	 fpEGKJ+ni2hnw==
Message-ID: <sashiko-outbox-291133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 3/3] usb: roles: add USB High Speed connector
 multiplexer driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229032908.1239380-4-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261229032908.1239380-4-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Tue, 29 Dec 2026 03:46:06 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: roles: cached ctrl_role in usb_hs_mux_probe() drops role
  updates
- [High] usb: roles: usb_hs_mux_set_role() switches mux before
  controller teardown
- [Medium] usb: roles: usb_hs_mux_rollback() restores disconnected port
  role and seq
- [Medium] usb: roles: failed rollback mux select blocks USB_ROLE_NONE
  in usb_hs_mux
- [Medium] usb: roles: usb_hs_mux_probe() registers switches before mux
  selection
- [Low] usb: roles: name[64] truncates port suffix in usb_hs_mux_probe()
--

commit fbe958beea00863b25761c0975d9d74e33407e46
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

usb: roles: add USB High Speed connector multiplexer driver

This commit adds a driver for a two-port USB High Speed data-line
multiplexer that exposes a USB role switch per connector and forwards
the winning connector's role to the controller's role switch.

> diff --git a/drivers/usb/roles/usb-hs-mux.c b/drivers/usb/roles/usb-hs-mu=
x.c
> new file mode 100644
> index 0000000000000..0cfe6fe301dc3
> --- /dev/null
> +++ b/drivers/usb/roles/usb-hs-mux.c

[ ... ]

> +static void usb_hs_mux_rollback(struct usb_hs_mux *mux,
> +				struct usb_hs_mux_port *port,
> +				enum usb_role old_role, u64 old_seq,
> +				int old_desired, int old_active)
> +{
> +	unsigned long flags;
> +
> +	if (mux->active_port !=3D old_active) {
> +		if (mux->active_port >=3D 0)
> +			mux_control_deselect(mux->mux);
> +		mux->active_port =3D -1;
> +		if (old_active >=3D 0 &&
> +		    !mux_control_select(mux->mux,
> +					mux->ports[old_active].state))
> +			mux->active_port =3D old_active;
> +	}

[Severity: Medium]
Can a failed rollback mux_control_select() leave mux->active_port at -1
and block later USB_ROLE_NONE teardowns?

If a fatal signal is pending (causing down_killable() in
mux_control_select_delay() to return -EINTR) or the mux bus is failing,
both the initial select and the rollback select fail.  That silently
leaves mux->active_port at -1 while restoring port->role and leaving
mux->ctrl_role active.

On a later USB_ROLE_NONE call for the active port, selected !=3D -1 still
enters the mux_control_select() path in usb_hs_mux_set_role() and aborts
before turning off mux->ctrl_sw.  A role update on the idle peer port
also fails if re-selecting the active port fails.

> +
> +	spin_lock_irqsave(&mux->state_lock, flags);
> +	port->role =3D old_role;
> +	port->seq =3D old_seq;
> +	mux->desired_port =3D old_desired;
> +	spin_unlock_irqrestore(&mux->state_lock, flags);
> +}

[Severity: Medium]
Should usb_hs_mux_rollback() restore port->role and port->seq when the
caller is reporting USB_ROLE_NONE?

If connector 0 disconnects while connector 1 is waiting, and either
mux_control_select() or usb_role_switch_set_role() fails during the
handoff, rolling back restores connector 0's old active role and earliest
sequence number.

Connector drivers such as usb_conn_detect_cable() and tcpm_reset_port()
treat USB_ROLE_NONE as a one-shot disconnect and do not retry on error.
Connector 0 then stays stuck as a phantom active port in
usb_hs_mux_pick(), starving connector 1 until connector 0 is plugged and
unplugged again.

[ ... ]

> +	/* Move the data path before the role so a new role sees its connector.=
 */
> +	old_active =3D mux->active_port;
> +	if (selected !=3D mux->active_port) {
> +		if (mux->active_port >=3D 0)
> +			mux_control_deselect(mux->mux);
> +		mux->active_port =3D -1;
> +
> +		ret =3D mux_control_select(mux->mux, mux->ports[selected].state);
> +		if (ret) {
> +			dev_err_ratelimited(mux->dev,
> +					    "failed to select connector %d: %d\n",
> +					    selected, ret);
> +			usb_hs_mux_rollback(mux, port, old_role, old_seq,
> +					    old_desired, old_active);
> +			mutex_unlock(&mux->lock);
> +			return ret;
> +		}
> +		mux->active_port =3D selected;
> +	}
> +
> +	/* A same-role move only flips the mux, not the controller. */
> +	if (selected_role !=3D mux->ctrl_role) {
> +		ret =3D usb_role_switch_set_role(mux->ctrl_sw, selected_role);

[Severity: High]
Does switching the mux before tearing down the controller bridge a live
controller onto the other connector?

When the active connector disconnects and the other is waiting in the
opposite role, mux_control_select() routes D+/D- to the peer before
mux->ctrl_sw is notified.  Controllers such as dwc3 queue mode changes
asynchronously with a 100 ms soft-reset delay, leaving a live host or
gadget bridged onto the peer connector in the wrong role.

On a same-role handoff, skipping usb_role_switch_set_role() altogether
means UDC drivers like dwc2 and dwc3-qcom never see USB_ROLE_NONE to
drop VBUS override or assert soft-disconnect, hot-switching the first
host's gadget session onto the second host.  In host mode with a default
MUX_IDLE_AS_IS gpio-mux, the lines flip without an SE0 disconnect period.

When switching away from an active connector, transitioning mux->ctrl_sw
to USB_ROLE_NONE first before flipping the mux and applying the new role
avoids both problems.

[ ... ]

> +	/* Match the role the controller is already running. */
> +	mux->ctrl_role =3D usb_role_switch_get_role(mux->ctrl_sw);

[Severity: High]
Can caching mux->ctrl_role at probe drop required role notifications on
first attach?

dwc3_setup_role_switch() initializes its default mode without running
glue notifiers, while dwc3_usb_role_switch_get() already returns
USB_ROLE_DEVICE or USB_ROLE_HOST.  On the first attach in that role,
selected_role =3D=3D mux->ctrl_role skips usb_role_switch_set_role(), so
glue callbacks such as dwc3_qcom_vbus_override_enable() or
dwc3_imx_pre_set_role() never run and enumeration fails.

Controllers that omit .get and initialize hardware after registration,
such as dwc2, report USB_ROLE_NONE at probe, causing later USB_ROLE_NONE
teardowns to be skipped.  Sysfs role changes on ctrl_sw also leave
mux->ctrl_role stale and drop matching connector updates.

In addition, selecting connector 0 unconditionally during probe severs
D+/D- if the controller was already active on connector 1 from early
boot.

> +
> +	/* Hold the lock so a found switch cannot call in before both are ready=
. */
> +	mutex_lock(&mux->lock);
> +
> +	for (i =3D 0; i < USB_HS_MUX_PORTS; i++) {
> +		snprintf(name, sizeof(name), "%s-port%d", dev_name(dev), i);

[Severity: Low]
Can the 64-byte stack buffer name[] truncate the "-port%d" suffix?

Because usb-hs-mux DT nodes have no reg property, of_device_make_bus_id()
concatenates parent node names with ':'.  When dev_name(dev) is 58 bytes
or longer, both ports truncate to the same name and registering port 1
fails with -EEXIST.  Allocating the name with kasprintf() avoids this.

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
> +
> +	/* Mux state cannot be read back, so start on connector 0. */
> +	ret =3D mux_control_select(mux->mux, 0);
> +	if (ret) {
> +		mutex_unlock(&mux->lock);
> +		return dev_err_probe(dev, ret,
> +				     "failed to select initial connector\n");
> +	}

[Severity: Medium]
Can a connector driver acquire a published role switch here before
mux_control_select() fails and unregisters it?

Holding mux->lock only delays usb_hs_mux_set_role(); it does not block
usb_role_switch_get() from finding the switch in role_class and pinning
sw->module:

CPU0                              CPU1
usb_hs_mux_probe()
  mutex_lock(&mux->lock)
  usb_role_switch_register(...)
  mux_control_select(mux, 0)
    ... (sleeps)                  usb_conn_probe()
                                    usb_role_switch_get()
                                    (succeeds, pins module)
    -> returns error
  mutex_unlock(&mux->lock)
  usb_hs_mux_cleanup()
    usb_role_switch_unregister()
                                  usb_conn_detect_cable()
                                    usb_role_switch_set_role()
                                      -> -EOPNOTSUPP  <-- stranded

The consumer is left bound to an unregistered switch whose role updates
all fail with -EOPNOTSUPP, while pinning the usb-hs-mux module despite
probe failure.  Selecting connector 0 before registering the role switches
avoids publishing them prematurely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229032908.1239=
380-1-xiaqinghuan@mail.ustc.edu.cn?part=3D3
