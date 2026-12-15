Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295435;
	b=Z+a35+lqysOKnasJHYX/PSSAQj8Ba6acb+thIxCMcpzObxMv7bhrzRaJA1RM6Xuvi7kR
	 xyq1axVF0MvgzdngHOF8dy6aixf3zfgSqZd1eOU/3SJf0IQ5XqdHO3U7DruQTkKh4WIKy
	 iQ/HkVUtxIUTLlTXRKDT4Mwef1UTVqkXGQfG8cimCWzaL1QublTfypRwWYdKXo3g6NsEQ
	 oCnv4fz2eA8T3l6BgmhmHdZa3zOvao412rzDSVIb2P78aowclcKTz1uNvqAO9OyGgcpN4
	 OYqWf2Alqws4MXArlQZd0SCyGfFyePWnAgmggZq13fOj2BpbU/hQF8tV08nRjE1+nVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMYgNBSH0Lj9l0N/DDVcUyd+bpqGwxqpjdwd1fBDwk4=;
	b=uuvR4jHAMGuIEiVrZHFWy9Ldki2tZAn9KMTzFnDFoTnz5Y0R+qrdVTGxjdV6ErI0EEdU
	 viD/hfWmlZb8WwFCaJAul67mwB/16osKcaMssybrHZQbIXqgSAe3ZUagC+gpyploUH44Y
	 jJqdqU0gFbMu7rNUEaNocJ/LFQc7VXhD2ZnB1ZqqAp7XzzVBZpHynGZnjcZywz4yvwOlx
	 +sJ2U7Godo3t+dIpMTiYN7nHzL+NWG76Cx9NMMSZJx+nBLt2kKzYGTjC8Bx5n1H4JaNDz
	 TKPcwsuAt175Cswzm+I76HGJqZ52jXMSpXucqBdqz8k/ipXXagdKMYwjN5v/3LeG+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz1cnwiA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF65606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 00:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz1cnwiA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76841F01568;
	Tue, 15 Dec 2026 00:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295435;
	bh=dMYgNBSH0Lj9l0N/DDVcUyd+bpqGwxqpjdwd1fBDwk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gz1cnwiAOtycDbRH/0s2ityBD2I49+b/2PMI1ANnRcQGAkscbmMqRXJvezDDEkNlf
	 Uyswtom9m+6ZEqLPH2JKiVBHGPu66+w6UZ6RIM47Dbbe4rXQ15Xniuf5kExKPHonFo
	 MHluoC0LCYYkE7Dup0uZoe6/njxkP6rP8a1zd2YCu4MfdxVWE2CLArykkqjtFmkQml
	 fHQayoQXXh40Gz/GJ/xMb1C5Fq386802ZWF17gaMhAEKwnI+jNoxEEmoOFgYmXlPu8
	 XmbA+cCwtrf3nK3THLWSaGRokr4Yw8m5HK4lLhrN5kGVvPX9oPi/AP1CsLH4PfX93Q
	 qda5hfN8cVYaA==
Message-ID: <sashiko-outbox-269720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com>
References: <20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com>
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
Date: Tue, 15 Dec 2026 00:43:54 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: dwc3: rockchip: unconditional RX_DET in
  dwc3_rockchip_phy_post_reset()
- [Medium] usb: dwc3: rockchip: skip Rx.Detect recovery in OTG-block
  device mode
- [Medium] usb: dwc3: rockchip: set link state on failed/disabled PHY
  and drop errors
- [Medium] usb: dwc3: rockchip: race on DWC3_DCTL and pullups_connected
  with run_stop
- [Low] usb: dwc3: rockchip: export raw link helper and read private
  gadget state
--

commit ec7fff60e2dc42f6e1a26baf29c5e816e8aa3fde
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

usb: dwc3: rockchip: fix gadget mode connection post PHY reset

This patch exports dwc3_gadget_set_link_state() and calls it in
dwc3_rockchip_phy_post_reset() to transition the link back to Rx.Detect
when device mode has pullups connected.

> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-roc=
kchip.c
> index 25bf2794c1fc1..2c860ca678814 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -66,6 +66,13 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_r=
ockchip *dwc_rk, int port)
>  			reg =3D dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
>  			reg &=3D ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
>  			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +
> +			if (dwc->current_dr_role !=3D DWC3_GCTL_PRTCAP_DEVICE)
> +				break;

[Severity: Medium]
Does this skip the Rx.Detect recovery when the controller operates in
hardware OTG-block device mode?

On RK3588 and RK3576 boards using dr_mode =3D "otg" without usb-role-switch
or extcon (such as rk3588-orangepi-5), dwc3_drd_init() leaves
dwc->current_dr_role as DWC3_GCTL_PRTCAP_OTG while dwc3_otg_update()
tracks device mode in dwc->current_otg_role.

In that configuration, gadget mode stays stuck after a PHY reset.
Checking DWC3_GSTS_CURMOD(dwc3_readl(dwc, DWC3_GSTS)) =3D=3D
DWC3_GSTS_CURMOD_DEVICE, as dwc3_link_state_write() does, handles
peripheral, DRD, and OTG-block modes uniformly.

> +			if (!dwc->pullups_connected)
> +				break;
> +
> +			dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);

[Severity: Medium]
Should this check DWC3_DSTS for SuperSpeed operation and
DWC3_LINK_STATE_SS_DIS before requesting DWC3_LINK_STATE_RX_DET?

In DWC3, ULSTCHNGREQ value 5 (DWC3_LINK_STATE_RX_DET) is only valid in
SuperSpeed mode; below SuperSpeed it corresponds to Early Suspend, which
dwc3_link_state_write() rejects.

Boards such as rk3588-turing-rk1 and rk3588-coolpi-cm5-genbook set
maximum-speed =3D "high-speed" on usb_host0_xhci while leaving usbdp_phy0
with udphy->hs false, so DP power-on still invokes this callback during
active USB 2.0 gadget operation and writes an invalid link-state request.

Even in SuperSpeed mode, this requests Rx.Detect without checking that the
link is in DWC3_LINK_STATE_SS_DIS and that DWC3_DSTS_DEVCTRLHLT is clear.

[Severity: Medium]
What happens when rk_udphy_power_on() invokes this callback while the
USB3 PHY is disabled or failed?

rk_udphy_power_on() runs rk_udphy_run_reset_handler(udphy, false) both on
rk_udphy_setup()/rk_udphy_init() error unwinds (with PHY resets asserted)
and on 4-lane DisplayPort reinits where the U3 port stays disabled because
rk_udphy_run_reset_handler() checks udphy->sw_mode instead of udphy->mode.

Calling dwc3_gadget_set_link_state() against a disabled or uninitialized
USB3 PHY can busy-wait up to ~50 ms (10000 iterations of udelay(5)) with
IRQs disabled under dwc->lock while polling DWC3_DSTS_DCNRD, and any
-ETIMEDOUT return value is silently dropped.

[Severity: Medium]
Can dwc3_gadget_set_link_state() race with dwc3_gadget_run_stop() and
clobber DWC3_DCTL_RUN_STOP?

dwc3_rockchip_phy_post_reset() holds only dwc->lock and can run
asynchronously from rk_udphy_dp_phy_power_on().  dwc3_gadget_run_stop()
updates dwc->pullups_connected and modifies DWC3_DCTL without dwc->lock
(callers hold only dwc->connect_mutex, or no lock in suspend/resume):

CPU0                              CPU1
dwc3_gadget_run_stop(..., false)  rk_udphy_dp_phy_power_on()
  reg =3D dwc3_readl(DWC3_DCTL)       ...
  reg &=3D ~DWC3_DCTL_RUN_STOP        dwc3_rockchip_phy_post_reset()
                                      lock(&dwc->lock)
                                      pullups_connected is true
                                      dwc3_gadget_set_link_state()
                                        reg =3D dwc3_readl(DWC3_DCTL)
  dwc->pullups_connected =3D false
  dwc3_gadget_dctl_write_safe()
  // polls DWC3_DSTS_DEVCTRLHLT
                                        dwc3_writel(DWC3_DCTL, reg)
                                          <-- re-sets RUN_STOP

The stale write re-enables DWC3_DCTL_RUN_STOP, causing
dwc3_gadget_run_stop() to stall and return -ETIMEDOUT while
__dwc3_gadget_stop() disables IRQs and endpoints with the controller
still running.

The reverse interleaving when starting (is_on =3D=3D true) can clear RUN_ST=
OP
after dwc3_gadget_run_stop() sets it, and the unsynchronized access to the
1-bit bitfield dwc->pullups_connected is also a data race.

[ ... ]

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a88..6fe27b6540986 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -139,6 +139,7 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum=
 dwc3_link_state state)
> =20
>  	return -ETIMEDOUT;
>  }
> +EXPORT_SYMBOL_GPL(dwc3_gadget_set_link_state);

[Severity: Low]
Should this post-PHY-reset recovery be encapsulated in a documented helper
in drivers/usb/dwc3/glue.h instead of exporting
dwc3_gadget_set_link_state() directly?

All other exported DWC3 glue APIs are declared and documented with their
locking and lifecycle contracts in drivers/usb/dwc3/glue.h, whereas
dwc3_gadget_set_link_state() remains in internal core.h with only a
generic locking note.

Wrapping the recovery in a core helper would also avoid having glue code
read the private dwc->pullups_connected bitfield, which no other glue
driver accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-dwc3-rockc=
hip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com?part=3D1
