Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537620;
	b=P9DPxGEEKdCzznIV10DiObRCsFitj+dkIII9U/G8iKWzuNw6xzewo7Efib9J7fpg4IDC
	 vNVXPZ2mqvaYfNufxPvMu6ozhYkFReUexYQVuiMcH2k0EOmhzYjfSBRqCzIu3ji8m4JuP
	 XiDNXv+w7JRxRdok2yAyxZLadZhxz8NpvmOYP4wgkEj4D14alWk+8iZX9QtnyFlqgbdLP
	 1CEU68b2m65ECB15f2SzSumdRPe15sekJbkV+ZYOHfJGTgH4SiM5BKv9tH8XYQ61OobhY
	 toPOYnF2gqOZBbtZ9SW1IknF/lr4q+18jWHUcLXxw68c9dmE8zJutMlqN9CpKEHuA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U3AwV63L7tbSi4YTl3OTri4UZ4lflOVdp91UuwkzU+U=;
	b=XZNrkWZQf4ACQ/eG3Ke3nLOTsrY0zzAR2eyWoi7RpPhGAY+mx92o1OhXx23RZ2XvAKK8
	 435rKmDGFIIDD9UL/El+DTDUsr+if+3KyKkxa+SbJM8BjRKRdKW0m9Bl179PhborX7AI9
	 HLVlRLVTtN9qbmOYadYqVhr3ZMj2CkxHh1Tt25fr/W9EFZKmcrNpv6Vrt9AzLb8bPi4JL
	 3v2pl2dZK8Ftec+5m1Hm0UJ0fEOrfWDQGBMZ4yvWjgJjS8GBB82pxDKLHupe00nTsmqhm
	 u146Qb29/s5NdZIjY79+bEm5dHXv13+M3ZR/+KhOLmrCt5y+xXp+O4m50bAqdDBjWEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/dXaIOZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A283C606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 20:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/dXaIOZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234D71F000DB;
	Thu, 17 Dec 2026 20:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537620;
	bh=U3AwV63L7tbSi4YTl3OTri4UZ4lflOVdp91UuwkzU+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/dXaIOZV/sIK0HG2j6DFPOxK9AJTa2JoCSPBk/MwRug9k4RdtNBbVxegKp7Zd2JB
	 P5K+jYED7vDxwZUfqAXphmdXHLE074EeqIcBFGungSOX3CQCi1bZzrtoTc2sG9LJFt
	 9ieHQ4oOH5t+2rCqFKlz32O1IaFBhsA99+tsJ9LHCn+XqAYiizC68c6txcX8mSz3cw
	 pa+ycWnm1tv8F+iBAIo4NGuUNhzhdfr936QnAcHvi9yPXItA/bIEapiywoXUVRLuNg
	 R9q9nYxkuYfP97Ue4CIBs7oi6CUxV6ZSPx/SMl7fHYFIbZ9ZMOjEu1x1j1taad/6l/
	 7QRuncW0NTevw==
Message-ID: <sashiko-outbox-276104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
References: <20261217-dwc3-rockchip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com>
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
Date: Thu, 17 Dec 2026 20:00:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: rockchip: link recovery on disabled/failed PHY
  stalls IRQs
- [Medium] usb: dwc3: race on DWC3_DCTL and pullups_connected with
  run_stop
--

commit b50f9c4e35bc7c7ba1113f05a8a1045a9f0a2daf
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

usb: dwc3: rockchip: fix gadget mode connection post PHY reset

This patch adds dwc3_gadget_recover_ss_link() to move a SuperSpeed gadget
link from SS.Disabled back to Rx.Detect and invokes it from
dwc3_rockchip_phy_post_reset() after clearing DWC3_GUSB3PIPECTL_PHYSOFTRST.

> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-roc=
kchip.c
> index 25bf2794c1fc1..e7776dfedebd0 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -58,6 +58,7 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_ro=
ckchip *dwc_rk, int port)
>  {
>  	struct dwc3 *dwc =3D &dwc_rk->dwc;
>  	u32 reg;
> +	int ret;
> =20
>  	scoped_guard(spinlock_irqsave, &dwc->lock) {
>  		dwc_rk->phy_reset_active &=3D ~BIT(port);
> @@ -66,6 +67,10 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_r=
ockchip *dwc_rk, int port)
>  			reg =3D dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
>  			reg &=3D ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
>  			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +
> +			ret =3D dwc3_gadget_recover_ss_link(dwc);
> +			if (ret)
> +				dev_warn(dwc->dev, "failed to recover SS link: %d\n", ret);
>  		}
>  	}

[Severity: Medium]
Can dwc3_gadget_recover_ss_link() busy-wait for up to 50 ms with IRQs
disabled when the USB3 PHY is disabled or fails to initialize?

rk_udphy_run_reset_handler() gates the callback on udphy->sw_mode &
UDPHY_MODE_USB rather than the active udphy->mode, so rk_udphy_power_on()
still invokes dwc3_rockchip_phy_post_reset() on 4-lane DisplayPort-only
transitions (and on rk_udphy_init() error unwinds) while the U3 port stays
disabled and USB3 resets remain asserted.

In that state the link still reads DWC3_LINK_STATE_SS_DIS, so all guards in
dwc3_gadget_recover_ss_link() pass and dwc3_gadget_set_link_state() polls
DWC3_DSTS_DCNRD with udelay(5) for up to 9,999 iterations (~50 ms) while
holding dwc->lock with interrupts disabled, stalling scheduling and other
dwc->lock contenders.

On timeout, dev_warn() is also called while still holding dwc->lock with
IRQs disabled, adding printk latency under the spinlock and logging a
spurious warning on normal 4-lane DisplayPort transitions.  Skipping
recovery when the USB3 PHY is not active and logging outside the
scoped_guard would avoid both.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a88..88188f4d29ff4 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -140,6 +140,30 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enu=
m dwc3_link_state state)
>  	return -ETIMEDOUT;
>  }
> =20
> +int dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> +{
> +	u32 reg;
> +
> +	lockdep_assert_held(&dwc->lock);
> +
> +	if (!dwc->pullups_connected)
> +		return 0;
> +
> +	reg =3D dwc3_readl(dwc, DWC3_GSTS);
> +	if (DWC3_GSTS_CURMOD(reg) !=3D DWC3_GSTS_CURMOD_DEVICE)
> +		return 0;
> +
> +	reg =3D dwc3_readl(dwc, DWC3_DCFG);
> +	if ((reg & DWC3_DCFG_SPEED_MASK) < DWC3_DCFG_SUPERSPEED)
> +		return 0;
> +
> +	if (dwc3_gadget_get_link_state(dwc) !=3D DWC3_LINK_STATE_SS_DIS)
> +		return 0;
> +
> +	return dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
> +}
> +EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);

[Severity: Medium]
Can dwc3_gadget_recover_ss_link() race with dwc3_gadget_run_stop() on
DWC3_DCTL and dwc->pullups_connected?

dwc3_gadget_recover_ss_link() relies on dwc->lock, whereas
dwc3_gadget_run_stop() updates dwc->pullups_connected and does a
read-modify-write of DWC3_DCTL without holding dwc->lock.  Asynchronous
PHY resets via rk_udphy_dp_phy_power_on() -> dwc3_rockchip_phy_post_reset()
share no lock with dwc3_gadget_run_stop():

CPU0                              CPU1
dwc3_gadget_run_stop(dwc, false)  dwc3_rockchip_phy_post_reset()
  reg =3D dwc3_readl(DWC3_DCTL)       spin_lock_irqsave(&dwc->lock)
                                    dwc3_gadget_recover_ss_link()
                                      reads pullups_connected =3D=3D true
                                      dwc3_gadget_set_link_state()
                                        reg =3D dwc3_readl(DWC3_DCTL)
  reg &=3D ~DWC3_DCTL_RUN_STOP
  dwc->pullups_connected =3D false
  dwc3_gadget_dctl_write_safe()
                                        dwc3_writel(DWC3_DCTL, reg)
                                          <-- restores RUN_STOP=3D1

When dwc3_gadget_set_link_state() writes back its stale DWC3_DCTL value,
dwc3_gadget_run_stop() times out with -ETIMEDOUT while hardware RUN_STOP
stays out of sync with dwc->pullups_connected (leaving RUN_STOP set as
__dwc3_gadget_stop() tears down the gadget, or clearing RUN_STOP during
soft-connect).

In addition, dwc->pullups_connected shares a 32-bit bitfield word in struct
dwc3 with dwc->lock-protected flags, so mutating it without dwc->lock in
dwc3_gadget_run_stop() is a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-dwc3-rockc=
hip-fix-gadget-after-reset-v3-1-c1384d38420e@collabora.com?part=3D1
