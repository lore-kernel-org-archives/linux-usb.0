Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827447;
	b=OP8QPfKj6irpmE50nSyKQj9UJVPS09uzgakqeZoYs4DnK0mnbfGCHwLJeK1R6mzvoPWE
	 +Xg6URmb7ag5usjspmf5ZSz8CoY4Nc1e7yCe4vr+RovyT5CCQLiOsE9wdBUIkGdGUVHBt
	 WR9x2lKiuK4f8JMA5+6NmNhpBtNs9//dmapwuneM8pCsI8L29V4Q7eseIwBvBIm7UxrDJ
	 Z8njVy/C4Vayqsgt6/5kQ6TZZvr82amZ1osq055hqHkdUnDYAE8xWUUiKlr+w+38OYz1f
	 cfdo++Y9H7wk1IvPFRu7cEH8jTssV46OBJAB0RqRJA4Bs4vM+868mwLN29W5c96ULVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oOJGR1TRQXj+e1lU8JXMorysQa29iObPoEX+cTS3chQ=;
	b=QJMA44ngUGn9ghcYy4h9wykoxbMgge821cD0CWHQ1iMf/IfhmunY8o/ZALk0k+G6n4NS
	 X1QzfThZR5HBRT20K3fpYz5pmAdn4sw4/OBGDFkFl4B4CI0u3OdOeMEJblcMDDhfCVc1o
	 dBIIjccy7FAj5weWtmN7NJZ8nEbjTTmz1u/fiYf9UVIMonBaSd4pxzQtPvinsaCIgpygn
	 xbVpUf+cmO4wRNhDmbn5Z1DaWZhgaZys0L0OS1vnnL3ePXBKQOKZ6QnLvhHpLIs0wTk3x
	 OiUK+m09AlEt54O576BSFLvSSiV6UEYsysjR5qydo2BezoFObi86+UELn5LUObs1SPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fZI/6rrW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E14606A32D;
	Wed,  9 Dec 2026 14:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZI/6rrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7BE1F0092B;
	Wed,  9 Dec 2026 14:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827446;
	bh=oOJGR1TRQXj+e1lU8JXMorysQa29iObPoEX+cTS3chQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fZI/6rrWMlEb9YAL77TRrE8EIO741Ged2c4jgUAS71ZDEWIvKp9/rSu5wVA9IYiSO
	 V8BU1HLmh2uo4KMdEiBxV/wI0QK4Nrz7p7Nt1GBtmgiBepPzAf5CSC7F5voUGPDYCV
	 fzdRurtbz/8vK4yy5xr/Ilx31Ss44u1BbTiJrTPOQOh3MKvQnAKaKwMdMaBXf8c+Bh
	 OUTUajiut3R6tjQMOgxs6+k5wcPFDQ599iLoUlquzFhH89zCsS99BVQ2W2QC8ah0Ov
	 cErEeiSQ3ox8Psiu/F5OU+HR4ONWil8K9eCeaZfVXqhdwFf0LmbhJxytiRyEomvZMm
	 65nsAGItgDHGA==
Message-ID: <sashiko-outbox-258953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 14:44:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: dwc3: qcom: reset runs before disarming wakeup IRQs in
  dwc3_qcom_resume()
- [Low] usb: dwc3: qcom: dwc3_qcom_suspend() checks L2 state after PHY
  power-off
--

commit ce4f134f231343af115ba3432522ff356c378959
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Recover controller state after power loss in system suspend

This commit adds a power_lost_in_suspend flag for qcom,sa8255p-dwc3 to
pulse controller resets on system resume, request full core
reinitialization from dwc3, and prevent direct_complete in .prepare.

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index 9caf4608bf3ca..bc2549923ec5e 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

> @@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, =
pm_message_t msg)
>  	if (!qcom->is_suspended)
>  		return 0;
> =20
> +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
> +		/* Runtime suspend keeps power, so there is no state to recover */
> +		ret =3D reset_control_assert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to assert resets, err=3D%d\n", ret);
> +			return ret;
> +		}
> +
> +		usleep_range(10, 1000);
> +
> +		ret =3D reset_control_deassert(qcom->resets);
> +		if (ret) {
> +			dev_err(qcom->dev, "failed to deassert resets, err=3D%d\n", ret);
> +			return ret;
> +		}
> +	}
> +
>  	/*
>  	 * If a later step fails, the wakeup interrupts stay disarmed, as a
>  	 * level-triggered wakeup line could otherwise keep firing while the

[Severity: Medium]
Should dwc3_qcom_disable_interrupts() run before pulsing qcom->resets?

If reset_control_assert() or reset_control_deassert() fails during
host-mode system resume with wakeup enabled, dwc3_qcom_resume() returns
before disarming wakeup IRQs and dwc3_qcom_pm_resume() leaves
qcom->pm_suspended set.

While qcom->pm_suspended is true, qcom_dwc3_resume_irq() returns
IRQ_HANDLED without clearing or masking the line, so an asserted
level-triggered wakeup interrupt such as ss_phy_irq will cause a
continuous interrupt storm.

Pulsing the reset while wakeup IRQs are still enabled can also trigger
spurious wakeup interrupts on normal resume.  Moving
dwc3_qcom_disable_interrupts() before the reset block avoids both issues,
since it only disables the IRQs without touching controller registers.

[ ... ]

> @@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pd=
ev)
>  	probe_data.ignore_clocks_and_resets =3D true;
>  	probe_data.properties =3D DWC3_DEFAULT_PROPERTIES;
>  	probe_data.properties.skip_phy_init =3D true;
> +	/* Controller loses power on system suspend, even with wakeup enabled */
> +	probe_data.properties.needs_full_reinit =3D qcom->power_lost_in_suspend;
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)  {
>  		ret =3D dev_err_probe(dev, ret, "failed to register DWC3 Core\n");

[Severity: Low]
Will setting needs_full_reinit cause dwc3_qcom_suspend() to log spurious
HS-PHY L2 errors on host-mode system suspend with wakeup enabled?

When needs_full_reinit is set, dwc3_suspend_common() calls
dwc3_core_exit() on system suspend even when wakeup is enabled, skipping
the HS-PHY L2 suspend sequence and powering off and exiting the PHYs.

dwc3_qcom_suspend() still checks PWR_EVNT_LPM_IN_L2_MASK when wakeup is
enabled in host mode, which can log spurious "port-N HS-PHY not in L2"
errors.  Skipping that check when power_lost_in_suspend &&
!PMSG_IS_AUTO(msg) keeps it aligned with dwc3_suspend_common().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142152.3389=
756-1-faisal.hassan@oss.qualcomm.com?part=3D3
