Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347596;
	b=AiTA61ymx0LlqzmWIE7GB0SMiI9yMpeovpKaEzrxmNrbJCpEhpx4Zg8EAcbuldFknaid
	 nLPmQljiSj1mEM5jOS573KfM5jah/qTYUmSIxSg52qiisO+wbdbbhEmwrrb8jPDns/Cig
	 Lyfa34vyhbz+8+tiPt96c7JLDZMxk3fUNRUfDmybLIODYE5U57xppDr1YeIEVYGmcJYDr
	 AlXtgWTQJDRpzxSGcxaJUiToMsjorpmVezO+fAX+AAzy1g0mJZbmUNUoiq8bAaJytHF0X
	 4D9Ab1MXRIFkwjUepJk8fEjJZlkndP0GIWjizkM+m3qqRn3OfyBgki7Vrkr9V/59b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tFKkwClhcHirUFKg+Pb/4qZUMSBxs+B3/iUaHxpi2+M=;
	b=yuQZ2eiJEIBs3DPFjJGQqh7ng3HhhE7JRcQNYR4jLC2BcrBNccYQPuG4hLL+BQE3BVbP
	 zNhVlBnzrv9mfmSjU/4zRHxDDwlzpXg62z3pUzb7g3bjT80SEfA+Uig4y2iMzKLL6zg9N
	 uNu2LcI+rlrDI1ckdwEsvx0BdplivfWO60LYwb/nxOmtEOWQnej9evAfBXOpAda75O0XL
	 ooDJdKwgM3cSmfMnLdyRZtFxNmo5dy16YOty2AvV5RYd6x5U6L9lFVN/pNhaCxFeY6yCK
	 gVrWVCb7UhpJyvZ6s97SLl04kfSnlIZnrQg+ioyFt1xm97EQfyx4tibuQH+b0zy+fYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxT1XkMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90545606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxT1XkMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5A61F00936;
	Tue, 15 Dec 2026 15:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347596;
	bh=tFKkwClhcHirUFKg+Pb/4qZUMSBxs+B3/iUaHxpi2+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxT1XkMRzPE4O4pfIBbiQm5WtTnyOxULQNQinJpdjviFnqv5KYZi5t9fGkTODTR/k
	 kSHNdxymXx/U9Q0KVLHKoqK2+tA+2iM1PSLWjs9oFU0b2mDPGFZH6UqJP+MkJc3WO4
	 T08K0Ag4rOUjGaF1SUc/a78LnM2XvZc5LtbMYhGrYvedCMkIhEAX4yStVbvVnqQaX4
	 7zormbWn0xNnsH/wGR+10JyIXL6sffe7xhdshHbrmFj4z4e7wA0zF/qvlUcAIyqckB
	 W6Z9l89NfSDU8qCjYThA9UB/rqg/2X0zS/xmvODoWHpiBW3PaZAuJUDJpdTSK9z85k
	 3ZucKdpF6DqWg==
Message-ID: <sashiko-outbox-270918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
 <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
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
Date: Tue, 15 Dec 2026 15:13:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: duplicate host phy_set_mode_ext() and missing
  error rollback
- [Medium] usb: dwc3: dwc3_resume_common() fails to restore role-aware
  PHY mode
- [Medium] usb: dwc3: dwc3_otg_update() omits usb3_generic_phy role/mode
  updates
- [Low] usb: dwc3: dwc3_mode_write() queues mode 0 on invalid input,
  clobbering role
--

commit a28e2ebe366c7441cf5892181edda814a5555eac
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc3: cascade USB role to PHYs with phy_set_mode_ext

This patch passes the USB role as the submode to generic PHYs via
phy_set_mode_ext() when role_aware_phy is set, updates host-mode PHY
sequencing before dwc3_host_init(), and enables role_aware_phy for
stm32mp25.

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index d2171cc15fdf5..89557ebd102e7 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c

[ ... ]

> @@ -290,6 +307,10 @@ static void __dwc3_set_mode(struct work_struct *work)
> =20
>  	switch (desired_dr_role) {
>  	case DWC3_GCTL_PRTCAP_HOST:
> +		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_hos=
t_init */
> +		if (dwc->role_aware_phy)
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
> +
>  		ret =3D dwc3_host_init(dwc);
>  		if (ret) {
>  			dev_err(dwc->dev, "failed to initialize host\n");
> @@ -297,7 +318,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>  			if (dwc->usb2_phy)
>  				otg_set_vbus(dwc->usb2_phy->otg, true);
> =20
> -			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
> =20
>  			if (dwc->dis_split_quirk) {
>  				reg =3D dwc3_readl(dwc, DWC3_GUCTL3);

[Severity: Medium]
When dwc->role_aware_phy is set, should the post-dwc3_host_init() call to
dwc3_phy_set_mode() be skipped?

phy_set_mode_ext() does not deduplicate identical calls, so
phy->ops->set_mode() runs twice on every host switch, the second time after
xHCI is active and dwc3_xhci_plat_start() has enabled SUSPHY.  This can
glitch an active host port or leak per-transition state in the PHY driver.

Also, if dwc3_host_init() fails, the PHY is left in host role without
rolling back to USB_ROLE_NONE.  dwc3_otg_update() in
drivers/usb/dwc3/drd.c has the same duplicate call and missing rollback.

[ ... ]

> diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
> index 01ebd73198e03..e66d3f9c4cccc 100644
> --- a/drivers/usb/dwc3/debugfs.c
> +++ b/drivers/usb/dwc3/debugfs.c
> @@ -432,6 +432,7 @@ static ssize_t dwc3_mode_write(struct file *file,
>  	struct seq_file		*s =3D file->private_data;
>  	struct dwc3		*dwc =3D s->private;
>  	u32			mode =3D 0;
> +	enum usb_role		role =3D USB_ROLE_NONE;
>  	char			buf[32];
> =20
>  	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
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
> +	if (role =3D=3D USB_ROLE_NONE || !dwc->role_aware_phy)
> +		dwc3_set_mode(dwc, mode);
> +	else
> +		dwc3_set_role(dwc, mode, role);
> =20
>  	return count;
>  }

[Severity: Low]
Can an unrecognized write here clobber a pending role-switch event?

When buf matches none of "host", "device", or "otg", mode stays 0 and this
still calls dwc3_set_mode(dwc, 0).  On role_aware_phy platforms,
__dwc3_queue_mode() now resets dwc->requested_role to USB_ROLE_NONE and
clears dwc->requested_role_pending, silently dropping a queued pre_set_role=
().

Returning -EINVAL on unrecognized input would avoid touching drd_work state.

> diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
> index 55036466ec7aa..25a35cd34b3a2 100644
> --- a/drivers/usb/dwc3/drd.c
> +++ b/drivers/usb/dwc3/drd.c
> @@ -382,6 +382,12 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_i=
dstatus)
>  		dwc3_otg_host_init(dwc);
>  		spin_unlock_irqrestore(&dwc->lock, flags);
>  		dwc3_pre_set_role(dwc, USB_ROLE_HOST);
> +		/* For role-aware PHYs, turn the PHY into HOST before calling dwc3_hos=
t_init */
> +		if (dwc->role_aware_phy) {
> +			for (i =3D 0; i < dwc->num_usb2_ports; i++)
> +				phy_set_mode_ext(dwc->usb2_generic_phy[i],
> +						 PHY_MODE_USB_HOST, USB_ROLE_HOST);
> +		}
>  		ret =3D dwc3_host_init(dwc);
>  		if (ret) {
>  			dev_err(dwc->dev, "failed to initialize host\n");
> @@ -390,8 +396,10 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_i=
dstatus)
>  				otg_set_vbus(dwc->usb2_phy->otg, true);
>  			for (i =3D 0; i < dwc->num_usb2_ports; i++) {
>  				if (dwc->usb2_generic_phy[i]) {
> -					phy_set_mode(dwc->usb2_generic_phy[i],
> -						     PHY_MODE_USB_HOST);
> +					phy_set_mode_ext(dwc->usb2_generic_phy[i],
> +							 PHY_MODE_USB_HOST,
> +							 dwc->role_aware_phy ?
> +							 USB_ROLE_HOST : USB_ROLE_NONE);
>  				}
>  			}
>  		}
> @@ -406,7 +414,9 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_id=
status)
>  		if (dwc->usb2_phy)
>  			otg_set_vbus(dwc->usb2_phy->otg, false);
>  		if (dwc->usb2_generic_phy[0])
> -			phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> +			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 dwc->role_aware_phy ?
> +					 USB_ROLE_DEVICE : USB_ROLE_NONE);
>  		dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
>  		ret =3D dwc3_gadget_init(dwc);
>  		if (ret)

[Severity: Medium]
Should dwc3_otg_update() also update dwc->usb3_generic_phy[] here?

Both the host and device branches only call phy_set_mode_ext() on
dwc->usb2_generic_phy[].  Because role_aware_phy sets skip_phy_init, xHCI
no longer configures the USB3 PHY either, so a role-aware USB3 PHY would
never receive host or device role updates in native OTG mode.

Exposing dwc3_phy_set_mode() in core.h and reusing it here would keep USB2
and USB3 PHYs consistent and drop the duplicated loops.

[ ... ]

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index 506e208742782..2ae4df13f8813 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -275,8 +275,15 @@ static const struct dwc3_generic_config eic7700_dwc3=
 =3D  {
>  	.init =3D dwc3_eic7700_init,
>  };
> =20
> +static void dwc3_stm32mp25_fixup_properties(struct dwc3 *dwc,
> +					    struct dwc3_properties *props)
> +{
> +	props->role_aware_phy =3D true; /* Implies skip_phy_init */
> +}
> +
>  static const struct dwc3_generic_config stm32mp25_dwc3 =3D  {
>  	.init =3D dwc3_stm32mp25_init,
> +	.fixup_properties =3D dwc3_stm32mp25_fixup_properties,
>  };

[Severity: Medium]
Does dwc3_resume_common() lose the role-aware PHY mode and USB role across
suspend/resume?

dwc3-generic-plat calls dwc3_suspend_common() and dwc3_resume_common() for
runtime and system PM.  On device runtime suspend or system suspend,
dwc3_core_exit() tears down the PHYs, and dwc3_resume_common() reinitializes
them via dwc3_core_init_for_resume() without calling dwc3_phy_set_mode().

PHY core neither stores submode nor replays set_mode() in phy_init(), and
skip_phy_init keeps xHCI from touching the PHYs.  A role-aware PHY that
resets across phy_exit()/phy_init() will lose its USB role until the next
role-switch event, or permanently in fixed host or peripheral mode.

Note also that dwc3_core_init_mode() does not save USB_ROLE_DEVICE or
USB_ROLE_HOST in dwc->requested_role for static peripheral/host modes, so
restoring the PHY role on resume will need to account for static dr_mode
and current_otg_role as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dwc3-phy-s=
et-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com?part=3D3
