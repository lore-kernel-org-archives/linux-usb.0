Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592708;
	b=Ubs3HCvIpHMAO08EMmSdv69vJM31sPcUpC6eNVOYxiCYhMNzRzLQfsHUXlWGW5Lrnidv
	 MCSRKl7My1YDEYd9S2NuGQqdVgEXSDU7FWRR5RIcGY4QE5mZ30x2/iqPiwhyyRmmIAoLG
	 wwIaPpcW//Gh/GB5Yu9ji4GWUDr9xu6Zuul39+5KLrTNxM9P4lf6lGPJqpIhXJ3LdaBdJ
	 LXj0BqMwE2wGTaLD+2lzi9LsIYTVxaSzcFGzf8p7awkLSMYsnFu6RT8OEvbCvdjIh3p0B
	 hkAyxxke2b+rggM5dgieq1YFztFfttPbIZB3ZfqtU68ZGyS9B4D7umg8X9GKw2tzjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MUP7+yCalbSW5CyQa/PxJbl1l/rCCFiGZB0P9UNXG74=;
	b=se2oqpcCqFGIdiTfbShvaH6EPdHErR8BO0Qx5/ctxB1rsC+8e5LjGsA+XfnoZPwLARow
	 vZ4pRR843ir7vA+dnumP1j1AL4N6KmB1zd9ULBNwqbtFfxTncyoTt+geCssaX5jIJkS5u
	 bcIN3+mBUbgmAaTIybEdo1Yum0nORGA83YsmYxtScV61mqqPNZU/klmyhBr4+L7xMdMVK
	 nA39bhCGwn8ZhdU/xsFWoBOwy3gWHtnLM+sy+0zvA2eCpHvsXT2RqxXn9vUJHcWUn8ISM
	 LXxdGf7e1fcC1tcGY6hzynNhELdR+urEzq/+PaE9AOHL35eKfIeUtdTRJrlk2MK541g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHwXDaM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C4E606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHwXDaM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96711F000D9;
	Fri, 18 Dec 2026 11:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592708;
	bh=MUP7+yCalbSW5CyQa/PxJbl1l/rCCFiGZB0P9UNXG74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHwXDaM+TiI1bOfEV3spE8D8e/ibF3+qLZJxtQsUcpcyNlCryldaDow0lh3jaLGy7
	 8hNTAKsZxbJUMEfY/YdOZ4NgQG59r8ydsgaZN8laQB6flTiIqBtt5bYUiDHODEKcr/
	 ulzq3CrS/FH/+XbjFxhoF7tDirpSpP8rBwy6UREjnw7Z5Y27cdVgQzA6xx9IiZ/qCh
	 9Po6VPjpDBBlghciwkGU7kc7JXaF7InMq/uzw9Jx6fz4bEBJ0wARFa8Mysu2IccG1W
	 5qDUwdt/AXZe4CfRpXolRlaC0ogZPo1hnuXsFp7C6XrDbgUN7sKcudZV2P4RIGgwoh
	 UvwPANYwB2nww==
Message-ID: <sashiko-outbox-277427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/14] usb: dwc2: hcd: fix possible successive vbus
 supply enables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-dwc2-low-power-fixes-stm32-v9-3-3569e5ea52a0@foss.st.com>
References: <20261218-dwc2-low-power-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com>
 <20261218-dwc2-low-power-fixes-stm32-v9-3-3569e5ea52a0@foss.st.com>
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
Date: Fri, 18 Dec 2026 11:18:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc2: unlocked stale HPRT0 write after msleep in
  dwc2_hcd_hub_control()
--

commit d9e2a9c0f96a87fc0f65f505cd309eca2a3ffde6
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: hcd: fix possible successive vbus supply enables

This commit adds a mutex-protected vbus_supply_enabled flag to track the
external VBUS regulator state and holds vbus_supply_lock across HPRT0_PWR
updates and the corresponding VBUS supply calls.

> diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
> index e01011c172753..9c30f14620833 100644
> --- a/drivers/usb/dwc2/hcd.c
> +++ b/drivers/usb/dwc2/hcd.c

[ ... ]

> @@ -3694,6 +3715,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *=
hsotg, u16 typereq,
>  			/* ??? Original driver does this */
>  			dwc2_writel(hsotg, 0, PCGCTL);
> =20
> +			mutex_lock(&hsotg->vbus_supply_lock);
>  			hprt0 =3D dwc2_read_hprt0(hsotg);
>  			pwr =3D hprt0 & HPRT0_PWR;
>  			/* Clear suspend bit if resetting from suspend state */
> @@ -3712,6 +3734,7 @@ static int dwc2_hcd_hub_control(struct dwc2_hsotg *=
hsotg, u16 typereq,
>  				if (!pwr)
>  					dwc2_vbus_supply_init(hsotg);
>  			}
> +			mutex_unlock(&hsotg->vbus_supply_lock);
> =20
>  			/* Clear reset bit in 10ms (FS/LS) or 50ms (HS) */
>  			msleep(50);

[Severity: Medium]
Can the unlocked HPRT0 write after msleep(50) restore HPRT0_PWR while VBUS
is off?

After dropping vbus_supply_lock and sleeping, this path clears HPRT0_RST on
the stale local hprt0 and writes it back unlocked.  During msleep(50), usbfs
do_proc_control() unlocks the root hub before submitting control URBs, so a
concurrent ClearPortFeature(USB_PORT_FEAT_POWER) can turn VBUS off:

CPU0                                CPU1
dwc2_hcd_hub_control(FEAT_RESET)
  mutex_lock(&vbus_supply_lock)
  hprt0 =3D dwc2_read_hprt0()
  hprt0 |=3D HPRT0_PWR | HPRT0_RST
  dwc2_writel(hprt0, HPRT0)
  dwc2_vbus_supply_init()
  mutex_unlock(&vbus_supply_lock)
  msleep(50)
                                    dwc2_hcd_hub_control(Clear FEAT_POWER)
                                      mutex_lock(&vbus_supply_lock)
                                      hprt0 &=3D ~HPRT0_PWR
                                      dwc2_writel(hprt0, HPRT0)
                                      dwc2_vbus_supply_exit()
                                      mutex_unlock(&vbus_supply_lock)
  hprt0 &=3D ~HPRT0_RST
  dwc2_writel(hprt0, HPRT0)         <-- restores HPRT0_PWR while VBUS is off

Because SetPortFeature(USB_PORT_FEAT_POWER) and USB_PORT_FEAT_RESET still
guard dwc2_vbus_supply_init() with if (!pwr), later power-on or reset
requests see HPRT0_PWR set and leave external VBUS stuck off until HPRT0_PWR
is cleared again.

Re-acquiring vbus_supply_lock and re-reading HPRT0 before clearing HPRT0_RST
would avoid restoring a cleared HPRT0_PWR bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dwc2-low-p=
ower-fixes-stm32-v9-0-3569e5ea52a0@foss.st.com?part=3D3
