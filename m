Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832210;
	b=apYzFjGHeKxzhR1AmN5wMbTxwP5KD5Kq5IlJZYzdynmcZHc95rK8+HRvxFbkZBiyIrYW
	 4eEPQpl1x6QV/UyaNCD7g2M69WEnv0UitunyN0+rJ71cZ+CjLxN+uPpdwUv2FmWqN82KV
	 ETN5dqFoP6d4MZXroNOHK1UTMFKdJx1tTe666BOmPod7PnZCmlpzxdEOAQHKNRe6x0tBe
	 T06l5Y0rt+qA9dSHzysRKJMJIEgYNoZ37+NIfH/WfAb6zLD8oWBAu0ElrijZfQTSmZWLB
	 qUlrajdMcaWeKNFlFo7a2F/FXLZz3sp21t6Y7rwjf29jLo1sUWCTrxbaAXZ3BvZWluw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCEiNy5k3uTZbk3SS5yEAWI+a2mbKMkRTobp1drA3P8=;
	b=opvfadygZWLIaJaZGzsYuGDTaSIeSaFY1uyVcQ+SUjwelKe+2cqyeGjQK1Wtg5it4rDP
	 1peJjBnGTAoqEfMej/OGI538yRDsy0L3FaER1dPQdnKXs4r5UO4Qhypa3PoojVYGNVHkb
	 gkjPrvzsVHEZ0nbB7znjYw5KKVHQHmpn2Ka9iIJ4+FpA2nrdcd0HItG1mdBKRPZMWg4vB
	 FECaZu4dZel8UpAZo4CyuoXwWoq7l0Lhpg0UPOagkwYJKxckVTYXR9igj7F8LfhsYyW67
	 55mP287cyTHGzjWo2NKcuuGHxdpRTFDl0k7AZt/z76aKJSLSoJ5d0yhWnCdCtQZlZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3mOje0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7515E606A6A7
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 16:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3mOje0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 246EC1F0092B;
	Wed,  9 Dec 2026 16:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832210;
	bh=WCEiNy5k3uTZbk3SS5yEAWI+a2mbKMkRTobp1drA3P8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z3mOje0GxHlFmqDaiT9nYoEZTQ+iyp/NrfADyhF5sK2Rr5Nh0Oo0t/CE24Fh/BvD+
	 pBBxYXZ+33t4ex+zvWngRWYw91p9HrrQ8uuykTQwSjQ9gKNV8cCuDsJHmg3+ikDH/W
	 pDLGO9y4UK/F2cwgSR4RyjVAsSvwnidu8lddj0HJ7hgGUdx3Duigz61y3kMCuVLmqj
	 /fVbMsvq/P6teBoYRAMHfgihcp9imee78CvXkgjZjCYg9Dsit+awYxAyicKKHna2Cy
	 0lotor15I8tgNTkZxiuwb/QGwMk9vrFNXPTnlHQ0BNRvM9pPU0DXF6oHS99P07wH5y
	 wlRv1cUCEi9Uw==
Message-ID: <sashiko-outbox-259126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/14] usb: dwc2: platform: fix stm32mp15 detection
 logic power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-13-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
 <20261209-dwc2-low-power-fixes-stm32-v8-13-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 16:03:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc2: early return in __dwc2_lowlevel_hw_disable() leaks
  resources
- [Low] usb: dwc2: dwc2_stm32_hw_disable() rollback skips
  dwc2_resume_mode()
--

commit 2b3c02bf51568a53e71dd051f6f6274cf95a878c
Author: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

usb: dwc2: platform: fix stm32mp15 detection logic power management

This commit moves STM32MP15 ID/VBUS detection enable and disable handling
into dwc2_stm32_hw_enable() and dwc2_stm32_hw_disable(), called from
__dwc2_lowlevel_hw_enable() and __dwc2_lowlevel_hw_disable().  It tracks
enablement state in stm32_id_vb_detection_enabled and updates probe,
remove, suspend, and resume to use the new helpers.

> diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
> index a719dfce3adc2..e919adb03ee78 100644
> --- a/drivers/usb/dwc2/platform.c
> +++ b/drivers/usb/dwc2/platform.c

[ ... ]

> +static int dwc2_stm32_hw_disable(struct dwc2_hsotg *hsotg)
> +{

[ ... ]

> +	ret =3D regulator_disable(hsotg->usb33d);
> +	if (ret) {
> +		dwc2_stm32_hw_activate_id_vb_detection(hsotg);
> +		dwc2_force_dr_mode(hsotg);
> +		return ret;
> +	}

[Severity: Low]
Should this rollback call dwc2_resume_mode() instead of
dwc2_force_dr_mode()?

On st,stm32mp15-fsotg, activate_stm_id_vb_detection is set unconditionally,
so hsotg->role_sw can also be active.  Here, dwc2_force_dr_mode() skips
dwc2_drd_resume(), leaving the GOTGCTL overrides cleared, the active role
unrestored, and GINTSTS_CONIDSTSCHNG masked if called from dwc2_suspend().

Switching to dwc2_resume_mode() would also require dwc2_drd_exit() to set
hsotg->role_sw =3D NULL after unregistering, since dwc2_driver_remove() and
the probe error path call it before dwc2_lowlevel_hw_disable().

[ ... ]

> @@ -197,6 +300,10 @@ static int __dwc2_lowlevel_hw_disable(struct dwc2_hs=
otg *hsotg)
>  	struct platform_device *pdev =3D to_platform_device(hsotg->dev);
>  	int ret =3D 0;
> =20
> +	ret =3D dwc2_stm32_hw_disable(hsotg);
> +	if (ret)
> +		return ret;
> +
>  	if (hsotg->uphy) {
>  		usb_phy_shutdown(hsotg->uphy);
>  	} else if (hsotg->plat && hsotg->plat->phy_exit) {

[Severity: Medium]
Does returning early when dwc2_stm32_hw_disable() fails leak the PHY,
clocks, and bulk supplies?

Every caller of dwc2_lowlevel_hw_disable() ignores its return value.
Previously, regulator_disable(hsotg->usb33d) ran separately so the rest of
the hardware was still disabled on error; this early return regresses probe
error unwind and dwc2_driver_remove() by leaking those resources.

In peripheral mode, hsotg->ll_hw_enabled also stays true, causing the next
dwc2_hsotg_udc_start() to double-enable the PHY, clocks, and supplies.

Conversely, if dwc2_stm32_hw_disable() succeeds and phy_power_off() or
phy_exit() then fails, __dwc2_lowlevel_hw_disable() returns without
rolling back STM32 detection, leaving forced mode and GOTGCTL overrides
stuck active when dwc2_suspend() aborts and PM core skips dwc2_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com?part=3D13
