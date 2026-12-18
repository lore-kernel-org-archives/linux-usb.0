Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592618;
	b=3sOpQ+FkN8bbquSNbE8FuNTXXljNc6a0eIClmdP0xPZxgeecR0i7jf+JtjjrB8YlkePr
	 gZJt+dazyDBC7HwcnxeFwq46baQwU8OfTaKmg7dk5azC8b91CMp+J8n574VMPf3WW7cAc
	 pIPO+p6bFG4/VI8GCSUBl+mECEXLFOC8gGy+or7t/WUfouLS+JWz/Gvjrm3r4F1yyylEG
	 Ec6gLmhkjDR+D6bkJ0lIBZkPRh3/Xz5NvGUTi6vFvzkzmfuN7ALL5hU2PvI/0qnPtd2cu
	 ChoyeRR7/9+yBGBmoGgBrGiL6Tgz3G98GSE/jvFwYFxNa3zHHN49rvd9qcU8HMQf7cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IXyiJld6/sjqoxzkr6fThHKASX6Tyudk48Rob6ICfTg=;
	b=Ys/Hj2vYH+4PX6r7cFT0MMhCc7P5BmMcxFTbwm3e2yNmJ5V39c6FXqIsVb1hdXIBRMro
	 Q1C2M5OrhtzcL57xX2Aeh95mvRR3N8m0jdC2OswY43z8wTcqYWAdNQJdKg29I75yHBjLb
	 nlp7X3/6yHJq/pEg/9nW+ilQ/vsJrTuhx3EOAQRXUeqOUL4PZea1tPZ0bECbQ/8b5wlu1
	 um6KLr0Ba3e7DST2gsnoa/m1mAVsa1HceotCXx25PqLShtGbUT/5guGozAW/UN40Pw3Kb
	 CtiQKgy48JpfzOz6QZHYKJb2Fv/c19CMKA6Lqez87icW4hg98o6MC+q2AyTgfI92lCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM+UF7XP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201A5606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM+UF7XP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B651F000D9;
	Fri, 18 Dec 2026 11:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592617;
	bh=IXyiJld6/sjqoxzkr6fThHKASX6Tyudk48Rob6ICfTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AM+UF7XPi4PTxF4//uTwOxDzO9QfihInToHVYZqls2jTWy318po8dsvNVV+2fvG/p
	 +4pygathVus/CGc+OuTG3QMdyBsmvGH83fVkV24aqlspBCpxcKGzRX4/h8Zxkex+0B
	 8BVCl2gjVVsEjVhToAzVS6BeLCYPtl3VEsIEOlw4ANNLfNVAlOKA9K8Q13hk1IbhC7
	 4YZgpc7Up2OvluapFUGZCgK7QxMGHF8H68V5hFq62x7FItsS7hIpnKvdIpBdGsXSGq
	 72F27AU8i4ZSqlTgXOz016lxOJtmeewYmfur8FHVKk3wMqf684bJBqeFgjODvSFWhr
	 2BsMiEgMtD1/A==
Message-ID: <sashiko-outbox-277424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/14] usb: dwc2: keep legacy USB PHY suspend calls
 balanced
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-9-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-9-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:16:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc2: unchecked uphy resume failure before shutdown
  leaves state stale
- [Medium] usb: dwc2: unsynchronized TOCTOU race on uphy_suspended
  across IRQ and PM
--

commit 21901a3d2db510bd03cff98601870316ad9d64b6
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: keep legacy USB PHY suspend calls balanced

This commit adds a dwc2_uphy_set_suspend() helper that tracks
hsotg->uphy_suspended so only state transitions are forwarded to
usb_phy_set_suspend().  It also resumes the legacy USB PHY before
usb_phy_shutdown() in __dwc2_lowlevel_hw_disable().

> diff --git a/drivers/usb/dwc2/core.c b/drivers/usb/dwc2/core.c
> index 7b98c3e1338a8..c6eb1bd4aacf4 100644
> --- a/drivers/usb/dwc2/core.c
> +++ b/drivers/usb/dwc2/core.c
> @@ -600,6 +600,23 @@ void dwc2_force_dr_mode(struct dwc2_hsotg *hsotg)
>  	}
>  }
> =20
> +/**
> + * dwc2_uphy_set_suspend() - Suspend or resume the legacy USB PHY
> + * @hsotg: Programming view of the DWC_otg controller
> + * @suspend: True to suspend the PHY, false to resume it
> + *
> + * Only forward state changes, as some PHY drivers don't track their sus=
pend
> + * state and would otherwise unbalance their clock and regulator referen=
ces.
> + */
> +void dwc2_uphy_set_suspend(struct dwc2_hsotg *hsotg, bool suspend)
> +{
> +	if (IS_ERR_OR_NULL(hsotg->uphy) || hsotg->uphy_suspended =3D=3D suspend)
> +		return;
> +
> +	if (!usb_phy_set_suspend(hsotg->uphy, suspend))
> +		hsotg->uphy_suspended =3D suspend;
> +}
> +
>  /*
>   * dwc2_enable_acg - enable active clock gating feature
>   */

[Severity: Medium]
Can dwc2_uphy_set_suspend() race on hsotg->uphy_suspended between hardirq
and process context?

dwc2_handle_usb_suspend_intr() calls dwc2_uphy_set_suspend() in hardirq
context under hsotg->lock, while _dwc2_hcd_suspend(), _dwc2_hcd_resume(),
and __dwc2_lowlevel_hw_disable() call it with IRQs enabled and hsotg->lock
not held.

During dwc2_suspend() in device mode, when hsotg->lx_state is not DWC2_L0
(for example DWC2_L1, where uphy_suspended is still false),
dwc2_hsotg_suspend() returns early without disconnecting the gadget, and
dwc2_suspend() calls enable_irq(dwc2->irq) before
__dwc2_lowlevel_hw_disable():

CPU0 (dwc2_suspend)               CPU1 (<hardirq>)
                                  dwc2_handle_usb_suspend_intr()
                                    dwc2_uphy_set_suspend(hsotg, true)
                                      uphy_suspended =3D=3D false
                                      usb_phy_set_suspend(uphy, true)
__dwc2_lowlevel_hw_disable()
  dwc2_uphy_set_suspend(..., false)
    uphy_suspended =3D=3D false -> skip
  usb_phy_shutdown(uphy)  <-- double-disables clock/regulator
                                      uphy_suspended =3D true  <-- stale

This double-disables the PHY clock and regulator and leaves
hsotg->uphy_suspended stuck true across shutdown and the next
usb_phy_init(), inverting future suspend/resume tracking.  The same race
also exists in the window between dwc2_uphy_set_suspend(hsotg, false) and
usb_phy_shutdown() in __dwc2_lowlevel_hw_disable().

[ ... ]

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 89777cd4c5468..41e65363bb851 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -180,6 +180,7 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hso=
tg *hsotg)
>  	int ret =3D 0;
> =20
>  	if (hsotg->uphy) {
> +		dwc2_uphy_set_suspend(hsotg, false);
>  		usb_phy_shutdown(hsotg->uphy);
>  	} else if (hsotg->plat && hsotg->plat->phy_exit) {
>  		ret =3D hsotg->plat->phy_exit(pdev, hsotg->plat->phy_type);

[Severity: Medium]
What happens here if usb_phy_set_suspend(hsotg->uphy, false) fails?

dwc2_uphy_set_suspend() discards the error and leaves hsotg->uphy_suspended
set to true.  If resuming a suspended PHY fails (for instance,
nop_set_suspend() in drivers/usb/phy/phy-generic.c failing on
regulator_enable()), __dwc2_lowlevel_hw_disable() still calls
usb_phy_shutdown(hsotg->uphy), which calls regulator_disable() on the
already-disabled regulator and underflows its enable count.

On the next __dwc2_lowlevel_hw_enable(), usb_phy_init() re-activates the
PHY without clearing hsotg->uphy_suspended, leaving the tracked state
permanently inverted so later suspends are skipped and resumes leak clock
and regulator references.  Should dwc2_uphy_set_suspend() propagate the
error from usb_phy_set_suspend() and __dwc2_lowlevel_hw_enable() reset
hsotg->uphy_suspended?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D9
