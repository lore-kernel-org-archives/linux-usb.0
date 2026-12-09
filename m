Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777909;
	b=bx5PrDv6Zun4IKECnbuX0dqP/HP/1mypbOJ01C4vEI65/O++4WkhQ5Dd0IPAXafYXNqA
	 sea2DYmw85W1dQYfxBh3iPRfwGiBHN6pp2AShs64IG6r4bzbAodG9PGLQbre2D5jLmUfI
	 Yknm2bA+xlwHuxBFOKN/dckLpYAWL2qO51KFcuqXAoBhpDvJuNkERDVn3ZHL7sceCAzbq
	 i/I5wPp6F9uR88Od2yky56p+1dCicVlSKTAtreJq7Q9mU9WiqceuUxlGw9H8eJnWDD3Wu
	 EJGHXRqmZnTFhYu7h2i9VoxbPgpYakeFyFvPTMBpvroip8DSn0nV32+tBunbnt/uU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vhYf88/feIfhlZz94txCtobUgP9Zpm+s0iOQIFhFAPo=;
	b=j4HDOLhM00Q/eAQKjdzbAvlMC0hCcFIOvH7b4RoM2bjHtoncj4fs5whXVGBQICBvkwVb
	 xKipbLCeZIzY0sX0aw2nxom3IfDI/9/NyAf4IJ32uRpTV3IOU6yFhj0OrMO/pyBYEF9SL
	 tBMgVcGo8wRA9MbNYzO12kJQ3f/fjOn3Lmj8LbUdi3Ati6GOOyQsecHH7UQOST3M7eLJ8
	 Ek24Sx39q2OmPW8MRirpxyo8H28u1zl/GnA9zGPfoyQJRsLz2TrrTId9jSqetTBp0YRuc
	 2ssDQ4Uy8YwGWatvpPQwgZskJoDrpR97TqsJIKFUU+XVuAAVa5UmdLX8lNqnkgakzZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhSNBJHG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9C3606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 00:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhSNBJHG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124831F0092B;
	Wed,  9 Dec 2026 00:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777909;
	bh=vhYf88/feIfhlZz94txCtobUgP9Zpm+s0iOQIFhFAPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZhSNBJHGwcUQeULekeup0/lY5fFvDqzEdoPY9d6NowUQIn1mtOHcGaebsrrT2fMgR
	 7NzsCjG2jCIiNyLX8TYGY3cRaHGxejPj4UgdYgHE/lQjuj/XUg2syM798wPeT31A/0
	 w7XmtGY/kJ/nWbY6ajT+tDDYrGz3cnJkqGSzUzk43TJwLh29Hh+iDfArPq0TwS2t7a
	 lvQ2xOzpJyQ0wBlTaiwxw2jWAaVgWXzPi0PD6M/dceANc+X/6zR+MVtlxe0WSjXzaz
	 XkkvUnSTbWXYBiQ+6cYBR7bxWyahIYoUG9PM0rAoEVeFaym9qnu6Ztb7InqGqmx3XA
	 0zMSE40mLTAow==
Message-ID: <sashiko-outbox-257734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb: dwc3: unwind retained host PHY resume failures
Reply-To: sashiko-reviews@lists.linux.dev
To: geocausa@gmail.com
Cc: linux-usb@vger.kernel.org
In-Reply-To: <CA+7HbhLcPPGAiUwjTVO_z9NhO-N3NViYk26+YsdhRZ548o3Q=g@mail.gmail.com>
References: <CA+7HbhLcPPGAiUwjTVO_z9NhO-N3NViYk26+YsdhRZ548o3Q=g@mail.gmail.com>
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
Date: Wed, 09 Dec 2026 00:58:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: dwc3: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] usb: dwc3: wrong PHY put order and missing delay on resume
  error unwind
- [Low] usb: dwc3: phy->dev access and -ENOTSUPP TOCTOU in
  dwc3_phy_runtime_get()
- [Low] usb: dwc3: missing Fixes trailer referencing bcb128777af5 in
  commit message
--

commit 63a9e0f699511219b585ac2721fa628c550ec6b1
Author: geocausa@gmail.com <geocausa@gmail.com>

> usb: dwc3: unwind retained host PHY resume failures
>
> Hi Thinh,
>
> The retained host resume path ignores errors while taking runtime PM
> references for its PHYs. If a provider fails, the core can report a
> successful resume even though some PHYs are not usable.
>
> Stop at the first failure and release earlier successful PHY references
> in reverse order. The generic PHY helper already balances the failing
> get. Restore just the USB2 register bits changed by this attempt so an
> error does not leave the pre-resume low-power state partly undone.
> Preserve optional and runtime-PM-disabled PHYs and the full-reinit
> path.
>
> The DWC3 core built on ARM64 with W=3D1 and warnings treated as errors.
> An offline source-extracted fixture checked failure ordering, reference
> balance and register restoration; it did not exercise physical hardware.
>
> I also checked that the patch applies to mainline
> b83b037f934ea2bca81cc159e11e6814bb435ac7. The ARM64 build and failure
> fixture used a separate linux-next integration. Does this look like
> the right place to unwind the retained host resume?
>
> Thanks,
> George

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required
for all kernel patches.

[Severity: Low]
This fixes the unchecked phy_pm_runtime_get_sync() calls in
dwc3_resume_common().  Should this include:

  Fixes: bcb128777af5 ("usb: dwc3: core: Suspend PHYs on runtime suspend in=
 host mode")

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index c061f31d4c555..f82c7115c0c91 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2655,11 +2655,96 @@ static int dwc3_suspend_common(struct dwc3 *dwc, =
pm_message_t msg)
>  	return 0;
>  }
> =20
> +static int dwc3_phy_runtime_get(struct phy *phy)
> +{
> +	int ret;
> +
> +	if (!phy || !pm_runtime_enabled(&phy->dev))
> +		return 0;
> +
> +	ret =3D phy_pm_runtime_get_sync(phy);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Distinguish an acquired reference from a PHY without runtime PM. */
> +	return 1;
> +}

[Severity: Low]
Can dwc3_phy_runtime_get() avoid reaching into &phy->dev and instead
handle -ENOTSUPP from phy_pm_runtime_get_sync()?

Outside drivers/phy/phy-core.c, callers rely on phy_pm_runtime_get_sync()
returning -ENOTSUPP when runtime PM is disabled rather than checking
pm_runtime_enabled(&phy->dev) directly.  Because pm_runtime_enabled() is
unlocked, unbinding the PHY provider concurrently can still trigger
-ENOTSUPP:

CPU0                                    CPU1
dwc3_phy_runtime_get()
  pm_runtime_enabled(&phy->dev) -> true
                                        phy_destroy()
                                          pm_runtime_disable(&phy->dev)
  phy_pm_runtime_get_sync(phy)
    returns -ENOTSUPP  <-- fails resume

Calling phy_pm_runtime_get_sync() directly and returning 0 on -ENOTSUPP
avoids accessing struct phy internals and closes this window.

[ ... ]

> +put_refs:
> +	/* The failing get is already balanced by phy_pm_runtime_get_sync(). */
> +	for (i =3D dwc->num_usb3_ports; i > 0; i--)
> +		if (usb3_refs & BIT(i - 1))
> +			phy_pm_runtime_put(dwc->usb3_generic_phy[i - 1]);
> +	for (i =3D dwc->num_usb2_ports; i > 0; i--)
> +		if (usb2_refs & BIT(i - 1))
> +			phy_pm_runtime_put(dwc->usb2_generic_phy[i - 1]);
> +
> +	return ret;
> +}
> +
> +static int dwc3_host_runtime_resume(struct dwc3 *dwc)
> +{
> +	u32 saved[DWC3_USB2_MAX_PORTS];
> +	u32 mask =3D 0;
> +	u32 reg;
> +	int ret, i;
> +
> +	if (dwc->dis_u2_susphy_quirk)
> +		mask |=3D DWC3_GUSB2PHYCFG_SUSPHY;
> +	if (dwc->dis_enblslpm_quirk)
> +		mask |=3D DWC3_GUSB2PHYCFG_ENBLSLPM;
> +
> +	/* Restore the bits that suspend changed before getting the PHYs. */
> +	for (i =3D 0; i < dwc->num_usb2_ports; i++) {
> +		reg =3D dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
> +		saved[i] =3D reg & mask;
> +		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg & ~mask);
> +	}
> +
> +	ret =3D dwc3_host_phy_runtime_resume(dwc);
> +	if (!ret || !mask)
> +		return ret;
> +
> +	/* On failure restore only the bits this attempt could have changed. */
> +	for (i =3D dwc->num_usb2_ports; i > 0; i--) {
> +		reg =3D dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i - 1));
> +		reg =3D (reg & ~mask) | saved[i - 1];
> +		dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i - 1), reg);
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
Does this error unwind violate the HSPHY suspend ordering required by
dwc3_suspend_common()?

In dwc3_suspend_common(), when dis_u2_susphy_quirk or dis_enblslpm_quirk
is set, the controller sets DWC3_GUSB2PHYCFG_SUSPHY and
DWC3_GUSB2PHYCFG_ENBLSLPM and waits usleep_range(5000, 6000) before
calling phy_pm_runtime_put_sync().  Here, if an earlier USB2 PHY resumes
and a later PHY fails, dwc3_host_phy_runtime_resume() calls
phy_pm_runtime_put() before dwc3_host_runtime_resume() restores the
GUSB2PHYCFG bits and without the settle delay.

Because &phy->dev has pm_runtime_no_callbacks(), phy_pm_runtime_put()
immediately queues the PHY provider's runtime suspend on pm_wq, so the
USB2 PHY can suspend while the GUSB2PHYCFG bits are still cleared or
before the HSPHY has settled.

Using asynchronous phy_pm_runtime_put() instead of
phy_pm_runtime_put_sync() also lets dwc3_host_runtime_resume() return
failure while the unwound PHYs are still suspending.  Restoring the
GUSB2PHYCFG bits and waiting the 5-6ms delay before calling
phy_pm_runtime_put_sync() would match dwc3_suspend_common().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CA+7HbhLcPPGAiUwjTV=
O_z9NhO-N3NViYk26+YsdhRZ548o3Q=3Dg@mail.gmail.com?part=3D1
