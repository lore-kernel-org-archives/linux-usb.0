Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461183;
	b=yxItOBcrFwoRf7kKPQ5AKw4UnNuwq5bES4p04L4nG8sXAOrp7zuXkH4uy3q0u+YAeIUl
	 VgykLGcb1fQ9/2L7o09UcEtHZ3OykaZEhNYC3RI+E34HcJwFk7STpcOzU4ELbazKjc5TA
	 XStex6sJuZofQyf51RQjpxplgxtiFwE7eNlhIVcBT4Lyqm7siRMX1yMMs01WaxD4qHVjf
	 eqYEjCDNl8rJ2qUBSrUXdW6cQP+68AeL2BqRd/M8l8FM3FsBwVm/6+NqcUG3Wa3N5cFdM
	 raNEFyi52eMPBBa4HX6c83XoMguDA+wNh1W/alTxaWWNkcUmcjgXxn1KgBejmBJoZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rgbouTfxeUlIk0jqCDxxe/LNKEG55bmQB+71EnX/J+Q=;
	b=iI1wXFA5q2jXhsQzsfIdmpIDrEv0wPteglU19HPquLE2AykDCSyLngvQ4l7n4iODGZne
	 vgu3l0c5Xsp0coEjeTqMu7xhcPNCy5OlTALz5WRLdxSz+Y3mzy3w7X63ios0eJMyt+D3T
	 VZlznbkHtaVjkeGkpNWId2cZWUlHqcsM8TWabhQN9ZFHHyuc11qor5gasMjD9miFfPrjj
	 EyB3AmIkOgS4Ul7EIkebqAJ5rBZcBhM/5LUU0iYs3uJ40uccFKcaxXZiHN9p35vpZsbSe
	 w8FQ5pTLyYYUiOtJ80/E20GWyVRee2H/1fjEcHnv4TExJqreeqCZzfmVx0RaAcOnrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbiwjuIT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718C4606A33C
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbiwjuIT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044FA1F00936;
	Wed, 16 Dec 2026 22:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461183;
	bh=rgbouTfxeUlIk0jqCDxxe/LNKEG55bmQB+71EnX/J+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbiwjuITXYmHfMheJeExS4bYRF9usbur1QQ+jk+cPO3s7WdkMNt/nJ58hC+E4xhZC
	 yCTybNH28WwQrdBinQoYQXkUUGX+S93+TqJWTO6Ig5DEcyrR4/SpwopEnwtLHbl7Om
	 4qxAR1WbvNVQLfSF4oS1JvQcE/YFkLfcRa9c3mPhs2tmZhlSoE2RvHvip2ooJ2d9NE
	 ifBApMGin2LswZSi+iBPZR0awgGJZ4xdXyNLWfsGwS9Jsb7gZkHrdMyXhpvAhM49Hc
	 QqD81bfkSDxpP95aVaZfC1Uc1/b0G0LYqrugZObThpySRug+CGVOX7fxXBLAbVrbXk
	 ufnN86G3Qq7cA==
Message-ID: <sashiko-outbox-274134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com>
References: <20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com>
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
Date: Wed, 16 Dec 2026 22:46:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: missing SuperSpeed check in
  dwc3_gadget_recover_ss_link()
- [Medium] usb: dwc3: rockchip: link recovery on disabled/failed PHY
  drops errors
- [Medium] usb: dwc3: race on DWC3_DCTL and pullups_connected with
  run_stop
- [Low] usb: dwc3: dwc3_gadget_recover_ss_link() declared in
  skip_core_init_mode block
--

commit 30feb9534345a230b9c46bd5d8514e71cdc6b45b
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

usb: dwc3: rockchip: fix gadget mode connection post PHY reset

This commit adds a dwc3_gadget_recover_ss_link() helper to transition a
SuperSpeed gadget link from SS.Disabled back to Rx.Detect and calls it from
dwc3_rockchip_phy_post_reset() after releasing the USB3 PHY soft reset.

[ ... ]

> diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-roc=
kchip.c
> index 25bf2794c1fc1..b0cc10d48c563 100644
> --- a/drivers/usb/dwc3/dwc3-rockchip.c
> +++ b/drivers/usb/dwc3/dwc3-rockchip.c
> @@ -66,6 +66,8 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_ro=
ckchip *dwc_rk, int port)
>  			reg =3D dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
>  			reg &=3D ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
>  			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
> +
> +			dwc3_gadget_recover_ss_link(dwc);
>  		}
>  	}
> =20

[Severity: Medium]
Can dwc3_rockchip_phy_post_reset() invoke dwc3_gadget_recover_ss_link() when
the USB3 PHY is disabled or failed to initialize?

In rk_udphy_power_on(), rk_udphy_run_reset_handler(udphy, false) is called
both during error unwind if rk_udphy_setup() or rk_udphy_init() fails and
during 4-lane DisplayPort reinit when the USB3 port remains disabled.  Beca=
use
pre-reset already asserted DWC3_GUSB3PIPECTL_PHYSOFTRST and the U3 port sta=
ys
disabled, DWC3_DSTS_USBLNKST remains in DWC3_LINK_STATE_SS_DIS, so the link
state check in dwc3_gadget_recover_ss_link() passes.

Calling dwc3_gadget_set_link_state() against a disabled or uninitialized PHY
under spinlock_irqsave(&dwc->lock) can busy-wait up to ~50 ms with interrup=
ts
disabled if DWC3_DSTS_DCNRD stays asserted, and the -ETIMEDOUT return value=
 is
silently discarded.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 702cbc8475a88..0168fe3b8ff5d 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -140,6 +140,26 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enu=
m dwc3_link_state state)
>  	return -ETIMEDOUT;
>  }
> =20
> +void dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
> +{
> +	u32 reg;
> +
> +	lockdep_assert_held(&dwc->lock);
> +
> +	if (!dwc->pullups_connected)
> +		return;

[Severity: Medium]
Can dwc3_gadget_recover_ss_link() race with dwc3_gadget_run_stop() on
DWC3_DCTL and dwc->pullups_connected?

dwc3_rockchip_phy_post_reset() can run asynchronously from DisplayPort
power-on (rk_udphy_dp_phy_power_on() -> rk_udphy_power_on()) holding only
dwc->lock, whereas dwc3_gadget_run_stop() updates dwc->pullups_connected and
performs a read-modify-write of DWC3_DCTL without holding dwc->lock:

CPU0                              CPU1
dwc3_gadget_run_stop(dwc, false)
                                  dwc3_rockchip_phy_post_reset()
                                    spin_lock_irqsave(&dwc->lock)
                                    dwc3_gadget_recover_ss_link()
                                      sees pullups_connected =3D=3D true
                                      reg =3D dwc3_readl(dwc, DWC3_DCTL)
  dwc->pullups_connected =3D false
  dwc3_gadget_dctl_write_safe()
    writes RUN_STOP =3D 0
                                      dwc3_writel(dwc, DWC3_DCTL, reg)
                                        <-- restores stale RUN_STOP =3D 1
  polls DWC3_DSTS_DEVCTRLHLT
    <-- stalls 2-4 s, -ETIMEDOUT

This leaves hardware RUN_STOP out of sync with software state (and the reve=
rse
race during soft-connect can clear RUN_STOP while pullups_connected stays
true).  In addition, dwc->pullups_connected shares a 32-bit bitfield word in
struct dwc3 with dwc->lock-protected flags such as connected and
pending_events, making the unlocked update in dwc3_gadget_run_stop() a data
race.

> +
> +	reg =3D dwc3_readl(dwc, DWC3_GSTS);
> +	if (DWC3_GSTS_CURMOD(reg) !=3D DWC3_GSTS_CURMOD_DEVICE)
> +		return;
> +
> +	if (dwc3_gadget_get_link_state(dwc) !=3D DWC3_LINK_STATE_SS_DIS)
> +		return;
> +
> +	dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
> +}
> +EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);

[Severity: Medium]
Should dwc3_gadget_recover_ss_link() verify that the controller is configur=
ed
for SuperSpeed before matching DWC3_LINK_STATE_SS_DIS?

In USB 2.0 High-Speed or Full-Speed mode, DWC3_DSTS_USBLNKST value 0x04 mea=
ns
Disconnected rather than SS.Disabled, and requesting DWC3_LINK_STATE_RX_DET
(0x05, Early Suspend in HS/FS) is invalid below SuperSpeed, as enforced by
dwc3_link_state_write() in debugfs.c.  This path is reachable on boards such
as rk3588-turing-rk1.dtsi where usb_host0_xhci sets
maximum-speed =3D "high-speed" while usbdp_phy0 still invokes
dwc3_rockchip_phy_post_reset() on DisplayPort power-on.

Checking DWC3_DCFG for SuperSpeed would prevent issuing an invalid link sta=
te
transition in USB 2.0 mode.  Also, as an exported generic helper, this does
not clear DWC3_DCTL_ULSTCHNGREQ_MASK back to 0 on DWC3 revisions prior to
1.94a, unlike __dwc3_gadget_wakeup().

> diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
> index 6c27cedadf669..c2809bce223ad 100644
> --- a/drivers/usb/dwc3/glue.h
> +++ b/drivers/usb/dwc3/glue.h
> @@ -151,6 +151,20 @@ int dwc3_gadget_init(struct dwc3 *dwc);
>   */
>  void dwc3_gadget_exit(struct dwc3 *dwc);
> =20
> +/**
> + * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
> + * @dwc: Pointer to DWC3 controller context
> + *
> + * Moves the link from SS.Disabled back to Rx.Detect, if the controller
> + * operates in device mode with the pull-ups connected. Otherwise this is
> + * a no-op. Glue drivers can use this to recover the link after the USB3
> + * PHY has been reset externally, which may leave the link in SS.Disabled
> + * without the controller ever leaving that state on its own.
> + *
> + * Must be called with dwc->lock held.
> + */
> +void dwc3_gadget_recover_ss_link(struct dwc3 *dwc);

[Severity: Low]
Should dwc3_gadget_recover_ss_link() be declared outside the
skip_core_init_mode-only section of glue.h?

Earlier in glue.h, a section comment states that all following functions mu=
st
only be used with skip_core_init_mode, which contradicts both this helper's
contract and its only caller in dwc3-rockchip.c.  Since the dwc3 core itself
never calls dwc3_gadget_recover_ss_link(), moving the declaration and its
non-gadget stub above that section in glue.h would also avoid duplicating t=
he
prototype in core.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dwc3-rockc=
hip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com?part=3D1
