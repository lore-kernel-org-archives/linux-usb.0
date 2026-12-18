Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593499;
	b=1dGN31F46ZAiLPWNk0S9ZyZD2Hn0n2lzo9Vg2X/sfsK+6NbsI+BTiV/o0nzefFzERj0C
	 Ft65POYJ60qVPDiJV9FJ+0gdalC0Y0yyMPRRgcVX0/rVPE3qJfuQmykfBfS4ADyKGkHj6
	 hK3PJu8XebzXzF04H6G/CkPLX3H23Pg4h3EyK7+WplDbWxGM4ySp6LlIZSzle61G7u/fG
	 7lTuzStAnWqRY5vU99X80OWsMfhZ4D1PCNRkl8GTK7seleh9q1WUcvVrvwp7JIWPj6tt3
	 UFT3eyE7ZQ21jIT+uGgE8zwk6S33POvyhBeVKAgQWTbYYfpqZtgajJKQsik/Mke7Xbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A1MgqImIUKDOoo716dgHWAi3fkFLzlLQEFGETxkzbUw=;
	b=fr47OIKhPhWa0g8qgiFlXrS+Ur5ZaedV/ynVUSZgRr9pgOWz9PLZxQRfbvBoLr9/nXv7
	 x69JXbX36p3c3hz90QtlTrYCMRjQnYd2tR9DAs9KHCho6Hb1zDvqv0hmLKkjywb3xegd6
	 DsB8PhgGO+BTJQoxG/DJPkDwJtWqCZnV3kOxDk6pJ/ZihJdOnPSidSHqqxn+xvmg29FL1
	 7Idwrchp70S1MxCh2mvu4+vnC/eRGEVle1ConFZLmTj13a3cCrJH96KfUIx2GOo9hxxzl
	 M6Y06etNvkNgRdXld+9jRSkchW1Yr3xG66Q3nwF3Tu6HmdnQMbZSRbeILU8xAXiiUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frEJdhhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE840606A33C
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frEJdhhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D0C1F000DC;
	Fri, 18 Dec 2026 11:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593498;
	bh=A1MgqImIUKDOoo716dgHWAi3fkFLzlLQEFGETxkzbUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=frEJdhhclA2MwWGxI7LKqzzDi2ahB/fPFt8W1KBIeeaepCZKW2u13OhIh0U8jWBgS
	 22GTiH7jmIs+PvPOD80S1B9eFEJF3O94ryEfezrZXcZDVFVPPi3gFV/qZhRxGnMbcA
	 zogjLTYxZLzGtWDVF5pkURMLP5dBsN7EM3i4MdSXi8q/1bCUekKaxdEgIR2zOg2IHQ
	 kWjjrnosoo1yy29zhvVqxQbYZm/AwRAtB/oFnu8+gaCCxeLq8hUYJmkQtahfSRkcpk
	 pZxyhfy/GETyJeECWWVwWw/9wb1TnvAUHu2i7GhnQ/BrKZDDVdgWfZ9hZ9Iv33XjdX
	 wKOw8m6hjXkQg==
Message-ID: <sashiko-outbox-277447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/14] usb: dwc2: restore peripheral mode on
 low-level enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-12-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-12-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:31:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: missing IRQ synchronization in
  dwc2_lowlevel_hw_enable()
--

commit e64cae3b334243291452bb152efd122721acbf3e
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: restore peripheral mode on low-level enable

This commit factors mode and role-switch session restoration into
dwc2_resume_mode() and calls it from dwc2_lowlevel_hw_enable() in
peripheral mode when internal power-down is not retained.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index 974767a709c24..93e1f604dff1e 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> @@ -169,9 +178,24 @@ int dwc2_lowlevel_hw_enable(struct dwc2_hsotg *hsotg)
>  {
>  	int ret =3D __dwc2_lowlevel_hw_enable(hsotg);
> =20
> -	if (ret =3D=3D 0)
> -		hsotg->ll_hw_enabled =3D true;
> -	return ret;
> +	if (ret)
> +		return ret;
> +
> +	hsotg->ll_hw_enabled =3D true;
> +
> +	/* dr_mode is not known yet when called from probe. */
> +	if (hsotg->dr_mode =3D=3D USB_DR_MODE_PERIPHERAL &&
> +	    !dwc2_in_power_down(hsotg)) {
> +		/*
> +		 * Gadget code manages low-level hardware on its own. Restore
> +		 * the mode and role switch session after register loss while
> +		 * it was disabled.
> +		 */
> +		guard(mutex)(&hsotg->role_sw_lock);
> +		dwc2_resume_mode(hsotg);
> +	}
> +
> +	return 0;
>  }

[Severity: Medium]
Can calling dwc2_in_power_down() and dwc2_resume_mode() here without
disabling hsotg->irq race with the DWC2 hardirq handlers?

dwc2_handle_common_intr() and dwc2_hsotg_irq() are registered with
IRQF_SHARED at probe and remain enabled while no gadget is bound.  Once
__dwc2_lowlevel_hw_enable() enables clocks and power on gadget bind, a
pending or shared interrupt can run concurrently with dwc2_drd_resume():

CPU0                              CPU1 (<hardirq>)
dwc2_lowlevel_hw_enable()
  dwc2_resume_mode()
    dwc2_drd_resume()
      gintmsk =3D dwc2_readl(..., GINTMSK)
                                  dwc2_handle_common_intr()
                                    ...
                                    gintmsk =3D dwc2_readl(..., GINTMSK)
                                    gintmsk &=3D ~GINTSTS_SOF
                                    dwc2_writel(..., gintmsk, GINTMSK)
      gintmsk |=3D GINTSTS_CONIDSTSCHNG
      dwc2_writel(..., gintmsk, GINTMSK)  <-- clobbers GINTMSK update

dwc2_drd_resume() also reads GINTSTS and writes back
gintsts | GINTSTS_CONIDSTSCHNG without disabling the interrupt, which can
silently clear unrelated pending write-1-to-clear interrupt bits.

Both branches of dwc2_resume_mode() also call dwc2_force_mode(), whose
unlocked read-modify-write on GUSBCFG races with IRQ-context GUSBCFG writes
under hsotg->lock.

Checking dwc2_in_power_down() before taking role_sw_lock and without
disable_irq(hsotg->irq) likewise races with IRQ-driven power-down
transitions.

Acquiring role_sw_lock and wrapping the power-down check and
dwc2_resume_mode() with disable_irq(hsotg->irq) and enable_irq(hsotg->irq),
as dwc2_resume() does, would close these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D12
