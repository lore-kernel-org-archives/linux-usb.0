Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643114;
	b=Fq4xtoRtedjRvmGY5iIGj+p3Zd0ekTOnrtiSSobRXxwD+YxIlhxWXEqbUy8ABEUwrjhC
	 csUwBo8Hidyw/GgwNNHZTofKvrCfbLZop5LZOWMOETY03PAwpTV/mv8k3uiRnFUnmiaQy
	 yDL554hdqV5TXbdjIj12sEI5W/+n+rV9F2bfj2YTqcr3icPL5N5MUNsrl3o2E04r2NQ6i
	 oL+a8gZIlpGLKQ1d8uJKNuBdMm2MRDl1ItzvmzIR0pJiqLbreOrigvGeGAC2WzYzEcR4e
	 PzuzitkNlivccO1gf9FWwgmyR07ReTjyrWNRd/BkE9lV5TNhRsCXowzmr+08LXt4bFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RDGMlHVB4pvBLxFGNPCYrEaRymNKT9IybCBQEQzaieU=;
	b=NC/CUs2tvvRhj5QdGn771FF+fkKOD2JwOWsnBSAS40EtN71aqGDsTTuFsruX2ETwYC0G
	 pzzarpCIhMpWzmuVBMwnpV9b46K+bepxojXGjg7OGe5Fw+ptCrlCHhg56gDrzII4i9jYY
	 1N/8xCfuPZLngNTHLNghKY8rb/d0oYHMQOewUEnPotnb1ed660nTrzkOyfdtUqHUnr+Kn
	 O2UA+jal1djydXMXOPxpAspVPVeLIzZOj0+RvplN4+imtkChUOedoLbswI4QCo89+MIOt
	 idF7RaEuSjKq1371r6l5JBOf4E502Ft0DG98ByLpc4xTv7Nv15apqB2NR76DHSZdSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MgVt/1tX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0CD606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgVt/1tX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD3A1F00936;
	Mon,  7 Dec 2026 11:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643113;
	bh=RDGMlHVB4pvBLxFGNPCYrEaRymNKT9IybCBQEQzaieU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgVt/1tXvxVhgPTBTYuMwxkWTp1xVAtmqZ9omQqQJw/Lo+qoYwqtxYvCmjTnWTyDt
	 Lj3S8IYuxm+ixChddqCzNb7JAmBkxGz7ReSeHoVMC4KG4LsRA7jLWxbcvasZq8BNuX
	 pRECQGtf9X56tt1YT37C2VTjStW6XRYBPEprN6dLMlVisd4Gdci6g0GdQUhMjUC6+9
	 YvESUnhNJhW7YbdsactGl7ht6mJ1zkBxt5lGidGWEsoD44k1oWzS3sowOVnVKsX05Z
	 NJPTYBSAszc8DM5e1iuR/GpkjMjhWSFWzvaorpCPVAn5fuFH6P64pn4UvKFd0B3cA0
	 RA/EwqQpPkYGA==
Message-ID: <sashiko-outbox-253908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/12] usb: dwc2: restore peripheral mode on
 low-level enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-10-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
 <20261207-dwc2-low-power-fixes-stm32-v7-10-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:31:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc2: runtime role-switch race when calling
  dwc2_drd_resume()
- [Medium] usb: dwc2: activate_stm_id_vb_detection clears GOTGCTL
  overrides after resume
- [Medium] usb: dwc2: dwc2_ovr_bvalid() and dwc2_ovr_avalid() skip
  overrides on -EALREADY
--

commit c2d6571bc7224bf44d6c76883ece7e0549d232fe
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: restore peripheral mode on low-level enable

This commit factors mode and role-switch session restoration into
dwc2_resume_mode(), invokes it at the end of __dwc2_lowlevel_hw_enable()
when dr_mode is USB_DR_MODE_PERIPHERAL, and skips it in dwc2_resume()
for peripheral mode.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 425d801a95e69..77aa74cab644e 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c
> @@ -91,6 +91,15 @@ static int dwc2_get_dr_mode(struct dwc2_hsotg *hsotg)
>  	return 0;
>  }
> =20
> +static void dwc2_resume_mode(struct dwc2_hsotg *hsotg)
> +{
> +	if (!hsotg->role_sw)
> +		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
> +		dwc2_force_dr_mode(hsotg);
> +	else
> +		dwc2_drd_resume(hsotg);
> +}

[Severity: Medium]
Does dwc2_drd_resume() actually restore the GOTGCTL override enable bits
after register loss when raw VBUS is already high?

In dwc2_ovr_bvalid() and dwc2_ovr_avalid(), the session bit check returns
-EALREADY before dwc2_ovr_gotgctl(gotgctl) runs:

drivers/usb/dwc2/drd.c:dwc2_ovr_bvalid() {
	...
	/* Check if B-Session is already in the right state */
	if ((valid && (gotgctl & GOTGCTL_BSESVLD)) ||
	    (!valid && !(gotgctl & GOTGCTL_BSESVLD)))
		return -EALREADY;

	/* Always enable overrides to handle the resume case */
	dwc2_ovr_gotgctl(gotgctl);
	...
}

After power-domain register loss, the override enable bits reset to 0 and
GOTGCTL_BSESVLD / GOTGCTL_ASESVLD reflect raw PHY signals.  If a host is
supplying VBUS when resuming in USB_ROLE_DEVICE, raw GOTGCTL_BSESVLD reads
1 and dwc2_ovr_bvalid(hsotg, true) returns -EALREADY, leaving the override
enable bits cleared.

When VBUS later drops on disconnect, raw GOTGCTL_BSESVLD is already 0, so
dwc2_ovr_bvalid(hsotg, false) returns -EALREADY again and
dwc2_drd_role_sw_set() skips dwc2_hsotg_core_disconnect() (leaving
DCTL_SFTDISCON cleared).  In OTG mode, direct role switches while VBUS is
high also skip dwc2_force_mode().  Checking that the override enable bits
are set before returning -EALREADY would avoid skipping the restore.

[ ... ]

> @@ -129,6 +138,15 @@ static int __dwc2_lowlevel_hw_enable(struct dwc2_hso=
tg *hsotg)
>  	if (ret)
>  		goto err_dis_clk;
> =20
> +	if (hsotg->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL) {
> +		/*
> +		 * Gadget code manages low-level hardware on its own. Restore
> +		 * the mode and role switch session after register loss while
> +		 * it was disabled.
> +		 */
> +		dwc2_resume_mode(hsotg);
> +	}

[Severity: Medium]
Can calling dwc2_drd_resume() from __dwc2_lowlevel_hw_enable() race with
concurrent role-switch updates and interrupts at runtime?

dwc2_hsotg_udc_start() calls dwc2_lowlevel_hw_enable() without holding
hsotg->lock or sw->lock.  Inside dwc2_drd_resume(),
usb_role_switch_get_role() drops sw->lock before returning, leaving a
window where a concurrent usb_role_switch_set_role() update is overwritten:

CPU0                                 CPU1
dwc2_hsotg_udc_start()
  __dwc2_lowlevel_hw_enable()
    dwc2_drd_resume()
      usb_role_switch_get_role()
        -> USB_ROLE_NONE
                                     usb_role_switch_set_role(..., DEVICE)
                                       dwc2_drd_role_sw_set()
                                         dwc2_ovr_bvalid(hsotg, true)
      dwc2_ovr_session_none(hsotg)  <-- overwrites GOTGCTL with stale role

GOTGCTL_BSESVLD then stays cleared even though sw->role is USB_ROLE_DEVICE,
so dwc2_hsotg_core_connect() never clears DCTL_SFTDISCON and the gadget
fails to connect until another role transition happens.

dwc2_drd_resume() also performs unlocked read-modify-writes on GINTMSK and
writes back all set write-1-to-clear bits of GINTSTS without hsotg->lock,
which can race with dwc2_handle_common_intr() and dwc2_hsotg_irq() once
clocks are enabled.

[ ... ]

> @@ -744,12 +762,8 @@ static int __maybe_unused dwc2_resume(struct device =
*dev)
>  		spin_unlock_irqrestore(&dwc2->lock, flags);
>  	}
> =20
> -	if (!dwc2->role_sw) {
> -		/* Need to restore FORCEDEVMODE/FORCEHOSTMODE */
> -		dwc2_force_dr_mode(dwc2);
> -	} else {
> -		dwc2_drd_resume(dwc2);
> -	}
> +	if (dwc2->dr_mode !=3D USB_DR_MODE_PERIPHERAL)
> +		dwc2_resume_mode(dwc2);

[Severity: Medium]
Will the activate_stm_id_vb_detection block wipe out the role-switch
overrides just restored by __dwc2_lowlevel_hw_enable()?

When dr_mode is USB_DR_MODE_PERIPHERAL and phy_off_for_suspend is set,
dwc2_resume() now calls __dwc2_lowlevel_hw_enable() -> dwc2_drd_resume()
before the activate_stm_id_vb_detection block clears GOTGCTL_BVALOEN,
GOTGCTL_AVALOEN, GOTGCTL_BVALOVAL, GOTGCTL_AVALOVAL, and
GOTGCTL_DBNCE_FLTR_BYPASS, and then skips dwc2_resume_mode() afterward.

On st,stm32mp15-fsotg, dwc2_set_stm32mp15_fsotg_params() unconditionally
enables activate_stm_id_vb_detection even when usb-role-switch is present,
so the restored session overrides are cleared on resume and
dwc2_hsotg_core_connect() cannot clear DCTL_SFTDISCON.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com?part=3D10
