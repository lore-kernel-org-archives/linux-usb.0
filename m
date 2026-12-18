Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592984;
	b=dohlSnVC+aDYH8ZsVc1O7+CpPYY6JJygLQbw4/qZVh8V+ozueyDbMzW2G7xNFazxaefl
	 mWpzGc1znhyt5H1sBNxYpm3RAoc0pT4hMo3sfNoaq/kTLbBX2UTEYMLd2GKdmWpeTUK3Y
	 0I0btNkW9eEzPL84ivUldAnYt6ASky/I9M3BvFIIzPiRfW86/sc+SPlkS3Wi95CmYItel
	 yKrsHAF1DT1mn8BOuLEUl1FXDESvUv01HOtuXUacYvFYX3lRcdPv0CohwoElVXREUDuc9
	 CHcculii5MC0EuQ4zFk+OYdJpmEi64IOkcPa9JQdcwfw0LG5idPP/4KPJX55RbYNvsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O5U6/gKVg8vPk6NjX4OHn31Wey70otrDqGaWVRE/OeE=;
	b=WMaszI4ivIZFQjfOdvrLlPYXN5jjzgniUU/hjy9szyvSTWm//+GN+0PXKLYlJGmis75p
	 i1phmrAF/D4npo1lk2Gg+uNLOajWXT7a8DwZf+TuzLqL2rljuGElkRH3mVUldep+qETfP
	 pM3+uJjiiWzmTn8ZlOcHqX+HL6Oz80Fr9yicmblKWGrzn1wsOucNcgRZTUHofupzAXIUC
	 UV8axasThPRKZ1DfXRMMl5yVkUaFEx+JPWWlfwhurMvXg0c0oLahhHgEvkqb346wFPELB
	 ovjyVnFDfQlYmXIb1vD4YXWY8O55+r7rQriv8qyXOPG3QYAXTjdzInixGbXQBxbLYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6HGDQpl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC2F606A683
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6HGDQpl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 104501F000DA;
	Fri, 18 Dec 2026 11:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592984;
	bh=O5U6/gKVg8vPk6NjX4OHn31Wey70otrDqGaWVRE/OeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c6HGDQplB7tLhs6ydWCOloTeDM/GO6TOIpL+rpJ70nO45erNa4qrO+2W3pqrwmmpz
	 UemdQMJjRKae+AG/VsWlqmwXi4RKe2MrlAMmabmr2urTmec23fCDUMhjG5uv8qTsia
	 sGxZkUQ2t3q4tbkkqNHG1RGjkfzJoPeCp4urQhvrqy/Ry1kf+gmNDTQhHBapzIsPcP
	 i/4Qx0Z4whFQAQ1UteMHsfc/45ed1pzEvgw2PN/PIIneeGAP1nZ/eXTv6V7xP6dcRG
	 SHBn2dEl+zlEPalR5tjwLsfnOq1/iaFEYYrHCIFCLWyMTYfm2Dsl7zUfnxxWJywMWD
	 UmJ9RVLklK3MQ==
Message-ID: <sashiko-outbox-277436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/14] usb: dwc2: fix a possible interrupt storm on
 stm32mp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-5-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-5-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:23:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: clock-gating wakeup races HCD IRQ with unlocked
  dwc2_core_init()
--

commit 42feb7b35716ed4ec59d6f6e76ccbe32877fc9cd
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: fix a possible interrupt storm on stm32mp1

This commit sets HCD_FLAG_HW_ACCESSIBLE in dwc2_handle_wakeup_detected_intr=
()
when exiting partial power down or clock gating in host mode.

> diff --git a/drivers/usb/dwc2/core_intr.c b/drivers/usb/dwc2/core_intr.c
> index 6af790acc1a2d..1381b2a6b1e82 100644
> --- a/drivers/usb/dwc2/core_intr.c
> +++ b/drivers/usb/dwc2/core_intr.c
> @@ -463,18 +463,25 @@ static void dwc2_handle_wakeup_detected_intr(struct=
 dwc2_hsotg *hsotg)
>  		}
>  	} else {
>  		if (hsotg->lx_state =3D=3D DWC2_L2) {
> +			struct usb_hcd *hcd =3D hsotg->priv;
> +
>  			if (hsotg->in_ppd) {
>  				ret =3D dwc2_exit_partial_power_down(hsotg, 1,
>  								   true);
>  				if (ret)
>  					dev_err(hsotg->dev,
>  						"exit partial_power_down failed\n");
> +				else if (hcd)
> +					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
>  			}
> =20
>  			if (hsotg->params.power_down =3D=3D
>  			    DWC2_POWER_DOWN_PARAM_NONE && hsotg->bus_suspended &&
> -			    !hsotg->params.no_clock_gating)
> +			    !hsotg->params.no_clock_gating) {
>  				dwc2_host_exit_clock_gating(hsotg, 1);
> +				if (hcd)
> +					set_bit(HCD_FLAG_HW_ACCESSIBLE, &hcd->flags);
> +			}

[Severity: Medium]
Can setting HCD_FLAG_HW_ACCESSIBLE here let usb_hcd_irq() ->
dwc2_handle_hcd_intr() race with unlocked dwc2_core_init() in
_dwc2_hcd_resume()?

Unlike partial power down, dwc2_host_exit_clock_gating(hsotg, 1) leaves
hsotg->lx_state at DWC2_L2 and hsotg->bus_suspended set until wkp_timer
fires 71 ms later.

If _dwc2_hcd_resume() runs in that window (for example after a disconnect
during suspend), it drops hsotg->lock in the DWC2_POWER_DOWN_PARAM_NONE
path without clearing HCD_FLAG_HW_ACCESSIBLE or disabling interrupts:

CPU0                              CPU1
----                              ----
                                  <hardirq>
                                  dwc2_handle_wakeup_detected_intr()
                                    dwc2_host_exit_clock_gating(hsotg, 1)
                                    set_bit(HCD_FLAG_HW_ACCESSIBLE, ...)
_dwc2_hcd_resume()
  spin_unlock_irqrestore(...)
  dwc2_host_exit_clock_gating(hsotg, 0)
  dwc2_core_init(hsotg, false)
    dwc2_core_reset(hsotg, false)
                                  <hardirq>
                                  usb_hcd_irq()
                                    dwc2_handle_hcd_intr() <-- races reset

Previously HCD_FLAG_HW_ACCESSIBLE stayed clear until _dwc2_hcd_resume()
re-acquired hsotg->lock after dwc2_core_init().  With the flag already set,
dwc2_handle_hcd_intr() can access HPRT0, GINTSTS, and host channel registers
during the unlocked port resume and core soft reset, risking corrupted stat=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D5
