Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662679;
	b=Sq0MUumnsjCIF6I5Buc8TuF7ko+hza3ocv+qZmfjG3UonVu+AjXzTsO/rYsaN4RdlS/2
	 UN2E+J1ds6M8FcuWJ/fskbG1CwxDzNKviFBuEzuKk7qMFylPb4y/aINuZS0+va5G72yAT
	 dqHTwWQxU71uuBWvl9qgE4EeeLU4bw9VFqQB9eweoYKvJYAnQOQ+PbCry23f7D+S2+d2r
	 ax+ZDPxRlC8cYYfEYLlSV/NvR07Jn+Uoh9XE+hRMxVTEKnkk0scqBH5+tUTqWC1MBYMYb
	 I/HgnGICsFTqwAfduTzkO3i8R2CEdki0fgF9PsUOVzAZp6hgizavo4bHnhSGQwviJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aIYVKREOCdXaJGe2zRMxY6Ifh51ECDuhyVpe8dvF+Z0=;
	b=0/78w2tfgMpfuEMVEt/M4vn9PYkXxQD7VmBuEvPemyO3wv2JeJxO1mVV7PMSudGpk7PR
	 Wl9ag4K7j8AivX3JwXWDmCTd3VOmL4AEwfP6ms78vTyssPWSuRr58gPkSJtPDueNvEXI+
	 ZfI0HKsuSHfTU0qiqujOXyDnIU0OYwFe0wzdxP1nuxNn7h9A/VzypMu/6uSgqOM+Tvk5z
	 rkcMuS+C42z+CfU0/d1Z0M0zL8nZfc0h55Qqfo01VRIkolN/TxFf+13muS/CH9B3znO1O
	 X3Lcc3mBjiv1vpl0LwxNNTPpbD7QACJiaMV+U+8jkyPEjKNXMcJnBR2rKi1DeELr8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMTK9HDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057E8606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMTK9HDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95EC41F000DA;
	Sat, 19 Dec 2026 06:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662678;
	bh=aIYVKREOCdXaJGe2zRMxY6Ifh51ECDuhyVpe8dvF+Z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EMTK9HDNhYWq17rDn1QY9nOs+lji5sAAji6lVCedDIEw1aEapzhZJHfQc5OHmeNkc
	 +N3HrYLdsVHKk1f7fXac1oQBnXboP6tZgphuwRu5uLzvrrQkbzawFbPawcFsChQknX
	 kUNCux7SRpKQtgELYo0+J6Eq/M6EyLH5UmcUS5V9rtc2mvn0pVELOdgzGu0rUDmQpp
	 T+yWrXtg/K4L0G1UL86GXI81+/89cpG1j/bSd3gNq9hj1b3MAHEFrSFujwFXl97IUe
	 MhPEfKdqu2E5Do8rY93tDQDRJfjBtOfI4I5cMs9ee0BcZ73dcZ7yvJ85ZwLRDoMfcP
	 SDzM2kqWKeqsg==
Message-ID: <sashiko-outbox-279135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] usb: dwc3: google: Add STAR 6887553 soft reset
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-16-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-16-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:44:38 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usb: dwc3: google: unsynchronized SUSPHY and usb3_susphy across
  soft reset
- [Medium] usb: dwc3: google: ss_rxdet_disable override left active on
  host resume
- [Medium] usb: dwc3: google: soft reset PHY overrides race
  google_usb_set_orientation()
- [Medium] usb: dwc3: google: 4-14 ms IRQ-off busy-wait in soft reset
  hooks under xhci
- [Low] usb: dwc3: google: ss_rxdet_disable stays masked on DWC31 >
  2.10a / DWC32
- [Low] usb: dwc3: google: missing NULL PHY and Kconfig guard in reset
  workaround
--

commit a8e24fa26485d1f9aa0dede13e3f654ddc426af1
Author: RD Babiera <rdbabiera@google.com>

usb: dwc3: google: Add STAR 6887553 soft reset workaround

This commit wires up the DWC3 soft reset glue ops in dwc3-google to work
around Synopsys STAR 6887553 on DWC_usb31 2.10a and earlier controllers.
It keeps the USB3 PHY out of suspend during soft reset, masks TCA requests
with the ss_rxdet_disable override, and forces the ComboPHY MPLLA off until
the reset is asserted.

> diff --git a/drivers/usb/dwc3/dwc3-google.c b/drivers/usb/dwc3/dwc3-googl=
e.c
> index 213c03048aa08..c4dcb88746c20 100644
> --- a/drivers/usb/dwc3/dwc3-google.c
> +++ b/drivers/usb/dwc3/dwc3-google.c

[ ... ]

> @@ -358,6 +362,64 @@ static void dwc3_google_program_usb2only(struct dwc3=
_google *google)
>  		     google->usbint_cfg_offset + USBCS_TOP_CTRL_CFG1_OFFSET, reg);
>  }
> =20
> +static bool dwc3_google_needs_reset_wa(struct dwc3 *dwc)
> +{
> +	struct dwc3_google *google =3D to_dwc3_google(dwc);
> +
> +	return !google->is_usb2only && DWC3_VER_IS_WITHIN(DWC31, ANY, 210A);
> +}

[Severity: Low]
Does gating the workaround on DWC_usb31 <=3D 2.10a leave the ss_rxdet_disab=
le
override permanently enabled on newer controllers?

google_usb3_phy_init() unconditionally enables the override, and
dwc3_google_soft_reset_done() is the only place that clears it.  If
phy-google-usb is paired with a controller newer than DWC_usb31 2.10a (or
DWC_usb32/DWC4), dwc3_google_soft_reset_done() returns early and TCA
orientation and mode switches remain permanently masked.  Enabling and
clearing the override should share the same revision gate.

[Severity: Low]
Should dwc3_google_needs_reset_wa() also check dwc->usb3_generic_phy[0] and
IS_ENABLED(CONFIG_PHY_GOOGLE_USB)?

google->is_usb2only only checks the DT phy-names property, so
dwc->usb3_generic_phy[0] can still be NULL when CONFIG_GENERIC_PHY=3Dn and
dwc3_core_get_phy() converts -ENOSYS to NULL.  With CONFIG_PHY_GOOGLE_USB=
=3Dn
(allowed by the new Kconfig dependency), the stub
google_usb3_phy_mplla_force_off() returns -EOPNOTSUPP, logging "failed to
force the MPLLA off: -95" on every soft reset while still toggling SUSPHY
and spinning for 4 ms across the two mdelay(2) calls.

> +static void dwc3_google_soft_reset_prepare(struct dwc3 *dwc)
> +{
> +	struct dwc3_google *google =3D to_dwc3_google(dwc);
> +	struct phy *usb3_phy =3D dwc->usb3_generic_phy[0];
> +	int ret;
> +
> +	if (!dwc3_google_needs_reset_wa(dwc))
> +		return;
> +
> +	google->usb3_susphy =3D dwc3_readl(dwc, DWC3_GUSB3PIPECTL(0)) &
> +			      DWC3_GUSB3PIPECTL_SUSPHY;
> +	dwc3_enable_usb3_susphy(dwc, false);

[Severity: High]
Can concurrent SUSPHY updates race with google->usb3_susphy and let the
USB3 PHY re-enter P3/P4 mid-reset?

google->usb3_susphy is read outside dwc->lock, and dwc3_enable_usb3_susphy()
releases dwc->lock before the PHY register accesses and soft reset complete.
In host mode, dwc3_host_exit() re-enables SUSPHY before calling
platform_device_unregister(dwc->xhci), so a concurrent xhci_reset() can
access PHY registers after SUSPHY has been turned back on:

CPU0                               CPU1
xhci_reset()                       __dwc3_set_mode()
  dwc3_google_soft_reset_prepare()   dwc3_host_exit()
    dwc3_enable_usb3_susphy(...,
                            false)
                                       dwc3_enable_susphy(dwc, true)
    google_usb3_phy_mplla_force_off()  <-- PHY may be in P3/P4

Accessing PHY MMIO while the USB3 PHY has re-entered P3/P4 risks a bus
fabric timeout, and racing across the read-modify-restore window can also
clobber google->usb3_susphy.

In device mode, dwc3_err_recovery_work() similarly runs
dwc3_core_soft_reset() without a runtime PM reference while
dwc3_suspend_common() neither acquires dwc->connect_mutex nor cancels the
work, allowing concurrent suspend to re-enable SUSPHY, launch a second soft
reset, or tear down the PHY mid-reset.

> +	google_usb3_phy_set_ss_rxdet_disable_override(usb3_phy, true);
> +
> +	/* Give the usb3 phy time to exit P3/P4 before accessing its registers =
*/
> +	mdelay(2);
> +
> +	ret =3D google_usb3_phy_mplla_force_off(usb3_phy);
> +	if (ret)
> +		dev_err(google->dev, "failed to force the MPLLA off: %d\n", ret);
> +}
> +
> +static void dwc3_google_soft_reset_asserted(struct dwc3 *dwc)
> +{
> +	if (!dwc3_google_needs_reset_wa(dwc))
> +		return;
> +
> +	/* Wait 2ms to ensure the controller completes an internal handshake */
> +	mdelay(2);
> +
> +	google_usb3_phy_mplla_override_release(dwc->usb3_generic_phy[0]);
> +}

[Severity: Medium]
Can these lockless PHY override and MPLLA helpers race with concurrent
Type-C orientation changes in google_usb_set_orientation()?

google_usb_set_orientation() relies on gphy->phy_mutex to serialize
program_tca_locked() and wait_tca_xa_ack(), whereas
google_usb3_phy_set_ss_rxdet_disable_override() and
google_usb3_phy_mplla_force_off() take no lock.  Because TCPM invokes
typec_switch_set() synchronously while usb_role_switch_set_role() schedules
dwc->drd_work asynchronously, a soft reset can overlap an active TCA switch:

CPU0                               CPU1
google_usb_set_orientation()       dwc3_google_soft_reset_prepare()
  lock(&gphy->phy_mutex)             set_ss_rxdet_disable_override(true)
  program_tca_locked()               google_usb3_phy_mplla_force_off()
    wait_tca_xa_ack()                <-- pipe_pclk stopped, TCA masked

Masking ss_rxdet_disable and stopping pipe_pclk mid-handshake (or entering
program_tca_locked() while a controller soft reset holds the override)
causes wait_tca_xa_ack() to time out and fails the TCA switch.

[Severity: Medium]
Is a 4 to 14 ms busy-wait acceptable here when xhci_reset() runs with local
interrupts disabled?

xhci_stop() and xhci_resume() both hold spin_lock_irq(&xhci->lock) across
xhci_reset().  With these callbacks, every host teardown / role switch and
power-lost host resume executes two mdelay(2) calls plus
readw_poll_timeout_atomic() for up to 10 ms in
google_usb3_phy_mplla_force_off(), stalling local hardirqs and timers on
that CPU for at least 4 ms (and up to ~14 ms if MPLLA shutdown times out).

> +static void dwc3_google_soft_reset_done(struct dwc3 *dwc)
> +{
> +	struct dwc3_google *google =3D to_dwc3_google(dwc);
> +
> +	if (!dwc3_google_needs_reset_wa(dwc))
> +		return;
> +
> +	google_usb3_phy_set_ss_rxdet_disable_override(dwc->usb3_generic_phy[0],
> +						      false);
> +	dwc3_enable_usb3_susphy(dwc, google->usb3_susphy);
> +}

[Severity: Medium]
Does host-mode non-hibernation system resume leave the ss_rxdet_disable
override active during google_usb3_phy_power_on()?

When wakeup is disabled or dwc->needs_full_reinit is set,
dwc3_resume_common() handles DWC3_GCTL_PRTCAP_HOST by calling
dwc3_core_init_for_resume() -> dwc3_core_init() before child
xhci_plat_resume() runs xhci_reset().  Inside dwc3_core_init(),
google_usb3_phy_init() re-enables the ss_rxdet_disable override, but
dwc3_core_soft_reset() returns 0 early because dwc->current_dr_role =3D=3D
DWC3_GCTL_PRTCAP_HOST, skipping dwc3_google_soft_reset_done().

dwc3_phy_power_on() -> google_usb3_phy_power_on() then immediately polls
wait_tca_xa_ack() and runs program_tca_locked() while ss_rxdet_disable is
still masked, risking a 100 ms TCA timeout that aborts
dwc3_core_init_for_resume() before xhci_reset() can execute.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D7
