Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662129;
	b=0gdsaW+QIxGwY+QdhZO/QL8HcYPxwHm0iWblKWwz9bnjqqy+aBVHT6f10IuA5DJdfL+j
	 cqVNrjn6be/HbDJCi48PBxP1DUNROriy6M5rPt/56PN3bYxsqID6La0lWUMzJ+uTHS6XD
	 u6KDb0p9O/q6iMGG1uY/CSOTQcz5jfNj6pEIaMkbyoEku31SbTAhVoHIkvnyx/FVJ3IDW
	 E+SQDImO2lJB0cUfYWnr+D+pdEI6Yo68UwS4Mxx/16NIeC/vquHbM+g0/QM+xRtQubYID
	 QSTIXEQAq+j/bRmzOhU3zcjZaWH5RmAV3dReNrAhCSm3z6suR/rh0TDFidB16blViyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cLo3JZOs8wIAsUO9PTPfqTARBrOCsv0ghIRb9f2Wm2s=;
	b=iQQ7ONqwVTBv9gvdG+TMsPraecwTsvL2uNa8GLePjZd9Xg/7ml/G7EjGlmvHzgFaMiBT
	 URTMinrsfqMJKwJfT+jJkwkFH6b0Cf8sZJ4bGOM9tkjCr9KBIpB4IbejxLPJ9EPkVx75d
	 613GVVVN/4zDezOjm0vLYmipUNUPQpg3h5p2z+jLI0oll0ai4dUfqhJNdLc2yByM7SABa
	 HWDH37+4BvuLgUeBNATMX1h/DA7zWrTEXvq3+vDk9RPlH5vwHqN5jx2m7bds1FSlPloLO
	 fDRioCMPSlFPcShHV1l4i8mSzyUu5rL/WRN3koVqQ+lx9o9y7u4W75Ut23UIFB8f+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAb2yU2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED3D606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAb2yU2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7BA1F000DA;
	Sat, 19 Dec 2026 06:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662129;
	bh=cLo3JZOs8wIAsUO9PTPfqTARBrOCsv0ghIRb9f2Wm2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAb2yU2F5iZ6lWdjmDjll1FL1zFZGRs/wIjdmBKKw1MGzePGcH0SNh6BHWRV8NAfz
	 b7jtCY6HCKfFRseipyIcfh/2vGiqo6jUrKZH5/81aapuFKk5QtzFhjoGFz3wRhxvMR
	 A0UKxHpJDRxBAQOXL6S56RaZRCdlxRuX1MHf6we09NpuXya7BALOmm2XDn/DYsAIH9
	 r3HJd06/WPEEMBQkaJ2+OvlFv1RwJKkruPH1flr3ZQ0pJ3sXCZ0xm0fS08Q8edcL41
	 OPvK5xMOxmk5uTEc/wcScyeUWZQgVgyzIwNE5eHxkAEFW5kM0oPucknqJjvgTB+MeC
	 gNEGVwFzlPs3w==
Message-ID: <sashiko-outbox-279117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] phy: google: Add USB3 API for the STAR 6887553 DWC3
 soft reset workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-15-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-15-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:35:28 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] phy: google: google_usb3_phy_init() leaves ss_rxdet_disable
  override masked
- [Medium] phy: google: missing ss_rxdet_disable override unwind on init
  error and exit
- [Medium] phy: google: exported USB3 helpers access MMIO without RPM or
  init state check
- [Medium] phy: google: lockless USB3 helpers race with
  google_usb_set_orientation()
- [Medium] phy: google: unlocked MMIO RMW in USB3 helpers races with
  phy_exit()
- [Low] phy: google: disabled stubs return -EOPNOTSUPP instead of 0 for
  NULL phy
--

commit 1b3324bab1758de7989854ba55df5757dcf15f47
Author: RD Babiera <rdbabiera@google.com>

phy: google: Add USB3 API for the STAR 6887553 DWC3 soft reset workaround

This commit maps the usb3_core register region, enables the
ss_rxdet_disable override during USB3 PHY init, and exports three
lockless helpers for the DWC3 glue to mask TCA requests and force the
MPLLA off across controller soft resets.

> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e5344..d441c4c4a985b 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c

[ ... ]

> @@ -392,6 +425,12 @@ static int google_usb3_phy_init(struct phy *_phy)
>  	set_pmgt_ref_clk_req_n(gphy, true);
>  	struct google_usb_phy *pmgt_ref_clk_req_dev __free(pmgt_ref_clk_req_n) =
=3D gphy;
> =20
> +	/*
> +	 * STAR 6887553: mask Type-C requests until the first controller soft
> +	 * reset has completed
> +	 */
> +	set_ss_rxdet_disable_override(gphy, true);

[Severity: High]
Can this leave the ss_rxdet_disable override stuck enabled and break
USB3 TCA mode switching?

At this commit, nothing in the tree clears the override, so
google_usb3_phy_power_on() and google_usb_set_orientation() run with TCA
requests permanently masked.

Even with commit "usb: dwc3: google: Add STAR 6887553 soft reset
workaround", host-mode resume runs dwc3_core_init() in host role.
dwc3_core_soft_reset() returns early without calling
dwc3_soft_reset_done(), leaving TCA masked during dwc3_phy_power_on().

Controllers where dwc3_google_needs_reset_wa() is false also never clear
the override that google_usb3_phy_init() unconditionally set.

> =20
>  	ret =3D clk_bulk_prepare_enable(inst->num_clks, inst->clks);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Should set_ss_rxdet_disable_override() be unwound on google_usb3_phy_init()
failure and in google_usb3_phy_exit()?

The other setup steps in google_usb3_phy_init() attach __free() guards and
are undone in google_usb3_phy_exit(), but CTRL_IF_OVRRD_SS_RXDET_DISABLE is
left set if clk_bulk_prepare_enable() or a later step fails, or if
google_usb3_phy_exit() runs before a soft reset clears it.

Because TCA registers are written before inst->rsts is deasserted,
asserting inst->rsts during unwind or exit does not clear the override.

[ ... ]

> @@ -472,6 +511,107 @@ static const struct phy_ops google_usb3_phy_ops =3D=
 {
>  	.power_on	=3D google_usb3_phy_power_on,
>  };
> =20
> +/**
> + * google_usb3_phy_set_ss_rxdet_disable_override - control ss_rxdet_disa=
ble override
> + * @_phy: initialized USB3 PHY
> + * @ovrd_en: true to override ss_rxdet_disable to 0, false to release it
> + *
> + * Part of the Synopsys STAR 6887553 workaround. Hold enabled across a
> + * controller soft reset to mask TCA requests.
> + *
> + * Context: Any context.
> + * Return: 0 on success or if @_phy is NULL.
> + */
> +int google_usb3_phy_set_ss_rxdet_disable_override(struct phy *_phy, bool=
 ovrd_en)
> +{
> +	struct google_usb_phy_instance *inst;
> +	struct google_usb_phy *gphy;
> +
> +	if (!_phy)
> +		return 0;
> +
> +	inst =3D phy_get_drvdata(_phy);
> +	gphy =3D inst->parent;
> +
> +	set_ss_rxdet_disable_override(gphy, ovrd_en);
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(google_usb3_phy_set_ss_rxdet_disable_override);

[Severity: Medium]
Can the lockless USB3 helpers race with google_usb_set_orientation()?

google_usb_set_orientation() holds gphy->phy_mutex while
program_tca_locked() polls wait_tca_xa_ack() for up to 110 ms.  Because
the exported helpers do not synchronize with it, a Type-C orientation
change can interleave with a controller soft reset:

CPU0                                CPU1
dwc3_core_soft_reset()
  ..._set_ss_rxdet_disable_override(phy, true)
  google_usb3_phy_mplla_force_off()
  /* asserts DCTL.CSFTRST */
                                    google_usb_set_orientation()
                                      mutex_lock(&gphy->phy_mutex)
                                      program_tca_locked()  <-- mid-reset
  google_usb3_phy_mplla_override_release()
  ..._set_ss_rxdet_disable_override(phy, false)

The reverse interleaving can also mask ss_rxdet_disable and force MPLLA
off while program_tca_locked() is waiting for xa_ack, causing TCA
timeouts or wedging the TCA block.

> +int google_usb3_phy_mplla_force_off(struct phy *_phy)
> +{
> +	struct google_usb_phy_instance *inst;
> +	struct google_usb_phy *gphy;
> +	u16 reg;
> +	int ret;
> +
> +	if (!_phy)
> +		return 0;
> +
> +	inst =3D phy_get_drvdata(_phy);
> +	gphy =3D inst->parent;
> +
> +	reg =3D readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);

[Severity: Medium]
Can the exported helpers access usb3_core_base and usb3_tca_base while
the PHY is runtime-suspended or uninitialized?

None of the three exported helpers check gphy->phy_state or ensure
gphy->dev is runtime-active before touching MMIO.  In dwc3_core_init(),
phy_init() drops its runtime PM reference before returning, and
phy_power_on() does not take one until after dwc3_core_soft_reset().

During dwc3_core_soft_reset(), gphy->dev holds no runtime PM reference
and has no autosuspend delay.  Touching usb3_core_base or usb3_tca_base
with the PHY power domain off or clocks gated can trigger a bus fault or
hang.

[ ... ]

> +int google_usb3_phy_mplla_override_release(struct phy *_phy)
> +{
> +	struct google_usb_phy_instance *inst;
> +	struct google_usb_phy *gphy;
> +	u16 reg;
> +
> +	if (!_phy)
> +		return 0;
> +
> +	inst =3D phy_get_drvdata(_phy);
> +	gphy =3D inst->parent;
> +
> +	reg =3D readw(gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
> +	reg &=3D ~SUP_DIG_MPLLA_OVRD_IN_0_MPLLA_EN_OVRD_EN;
> +	writew(reg, gphy->usb3_core_base + SUP_DIG_MPLLA_OVRD_IN_0_OFFSET);
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(google_usb3_phy_mplla_override_release);

[Severity: Medium]
Can the unlocked MMIO read-modify-writes in these helpers race with each
other and with google_usb3_phy_exit()?

google_usb3_phy_exit() holds only gphy->phy_mutex while asserting
inst->rsts and disabling inst->clks.  Meanwhile, DWC3 error recovery is
not serialized against gadget suspend:

CPU0                                CPU1
dwc3_err_recovery_work()
  dwc3_gadget_soft_connect()
    dwc3_core_soft_reset()
      ...
                                    dwc3_suspend_common()
                                      dwc3_gadget_suspend()
                                      dwc3_core_exit()
                                        google_usb3_phy_exit()
                                          reset_control_bulk_assert()
                                          clk_bulk_disable_unprepare()
      google_usb3_phy_mplla_override_release()
        readw(usb3_core_base + ...)   <-- clocks off / reset asserted

Concurrent callers of the Any-context helpers can also lose bits during
unlocked RMWs on TCA_CTRLSYNCMODE_DBG2_OFFSET and
SUP_DIG_MPLLA_OVRD_IN_0_OFFSET.  An atomic-safe spinlock protecting the
RMWs and phy_state transitions would prevent both races.

> diff --git a/include/linux/phy/phy-google-usb.h b/include/linux/phy/phy-g=
oogle-usb.h
> new file mode 100644
> index 0000000000000..323616715f6ae
> --- /dev/null
> +++ b/include/linux/phy/phy-google-usb.h

[ ... ]

> +#else
> +static inline int google_usb3_phy_set_ss_rxdet_disable_override(struct p=
hy *phy,
> +								bool ovrd_en)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline int google_usb3_phy_mplla_force_off(struct phy *phy)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline int google_usb3_phy_mplla_override_release(struct phy *phy)
> +{
> +	return -EOPNOTSUPP;
> +}
> +#endif

[Severity: Low]
Should these stubs return 0 when phy is NULL?

The real implementations return 0 for a NULL phy, matching
include/linux/phy/phy.h stubs.  With CONFIG_PHY_GOOGLE_USB=3Dn and a NULL
usb3_phy, dwc3_google_soft_reset_prepare() in commit "usb: dwc3: google:
Add STAR 6887553 soft reset workaround" logs spurious -EOPNOTSUPP errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D6
