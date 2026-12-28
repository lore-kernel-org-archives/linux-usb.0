Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466837;
	b=i7Rrk4HxmaOz2qInBaHPMgRD1wMso58veWJwF3n6McKT/z+nGb1To76kLIperAdeNTbZ
	 MLZ2LS61zVeqzyRv8+LG51Xyc7E0OheXTioxNbNh7Gjq+ueB2A378Mn65vpbuOYZ9Tlmc
	 4KL7lDQ2MNm3ghQF5VpB1ymYcebzGD8fBnxkLgu7O0JWcAwG0al/c85hIldFdnRpzCzfJ
	 e5973J8/wEGOW5S/sXZ68ebooTCJIIYPQw3+F/vC7g5GAjmtaRCrrTH+Z2S4SjljwGuk0
	 EHJW8KlR/m0yLjoz97OVT0Pbhn/VejnWobrN6DZKL6HZECpAM5HuvgdUCUZ86OGJTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GV2uJYJ8fy9yHnHLKgAD43/zSIUzgY1UmYMaubCQCMk=;
	b=sb9Vxhx6F0n0B20TBpWffbT+pAD9uxyHnABxhksRBZQGtpGonQWr8ld+wimWCdTkWJ/I
	 AZeYcJM26ElbdfBLnwMrgglIfWBiuKaavo/RJZq0KDYy2uXYs9b+BlQWd6x8Yj0rfR9ry
	 6ZXIR0U7c654RHiVhW+pnu5+7+Es89dMIJgVoLs6ZnUWYZcprC+zFoRrGTdttSCM/lXj8
	 FZVGw+Au8rW7FAYrDo1+FF88mLnTl6cp8TWQQ284KfLNztaRMep6B++qFd/Yqk9hbR4SS
	 hVQ8ldxGYwo0v0it33fhLWHO714dVgfsZIn6wCCnG4qhD0VxXlrqlxMN9UJyqmIHs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgalCZss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A14A606A31F;
	Mon, 28 Dec 2026 14:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgalCZss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E271F000D9;
	Mon, 28 Dec 2026 14:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466837;
	bh=GV2uJYJ8fy9yHnHLKgAD43/zSIUzgY1UmYMaubCQCMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IgalCZssUerA8wK0YzUmMqhBJX44FozwSTx6m2WBHY11kOb+bT1qyL4sKxRx0l9jV
	 xTcp7vekEYxidetuDPP4N10rXMeW4EZULxHE9KHyE5xDe0odYDzd3r1DpUH9Q/gfe7
	 M6R3YT8LT8jLv7oh7cWPdEXqOgQzqRnKcEnciSHai36Cev0eAXU3b4/x8Mw6rrTAtY
	 oJFMpNoGeOHIqXOtIiASgnwPGAZH3cqRTnbPXJFTxNB8HMuHx+rb8C4YWsOOnT8CzP
	 B1USqddHzzbGRv4nhs0GyIGIfv4sYz1W6dQyeXHHrk0fNr01H3z0YSweh+YfkfHiB9
	 dsYrFcjSqwiQg==
Message-ID: <sashiko-outbox-290509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/6] usb: dwc3: qcom: Support firmware-managed
 resource states for power management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-6-faisal.hassan@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 14:07:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: dwc3: qcom: UTMI-as-PIPE clock config lost after system
  suspend reset
- [Medium] usb: dwc3: qcom: failed pm_resume leaves dev RPM_ACTIVE,
  bypassing recovery
- [Medium] usb: dwc3: qcom: early return in dwc3_qcom_remove() skips
  dwc3_core_remove()
- [Medium] usb: dwc3: qcom: fw_managed remove fallback leaves wakeup
  IRQs armed
--

commit 9f4e5782caa0d0749bf4215ccc9ecad60c602375
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

usb: dwc3: qcom: Support firmware-managed resource states for power managem=
ent

This commit adds firmware-managed power domain handling for Qualcomm DWC3
controllers such as SA8255P, replacing direct clock and interconnect
control with runtime PM votes on the power and bus domains.

> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> index a3437d44299dd..91f4d638b0b09 100644
> --- a/drivers/usb/dwc3/dwc3-qcom.c
> +++ b/drivers/usb/dwc3/dwc3-qcom.c

[ ... ]

> @@ -488,29 +740,21 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom,=
 pm_message_t msg)
>  	 * the next resume, whichever kind it is.
>  	 */
>  	if (qcom->state_lost) {
> -		ret =3D reset_control_assert(qcom->resets);
> +		ret =3D dwc3_qcom_reset(qcom);
>  		if (ret) {
> -			dev_err(qcom->dev, "failed to assert resets, err=3D%d\n", ret);
> +			if (qcom->fw_managed)
> +				dwc3_qcom_resources_disable(qcom, false);
>  			return ret;
>  		}
> +	}

[Severity: High]
Does system resume lose the QSCRATCH_GENERAL_CFG UTMI-as-PIPE clock
configuration after the controller reset?

sa8255p_dwc3_qcom_priv_data sets power_lost_in_suspend, and
Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml requires
qcom,select-utmi-as-pipe-clk on high-speed-only SA8255P controllers
without a USB3 PHY.  dwc3_qcom_probe() only reads that property into a
local variable and calls dwc3_qcom_select_utmi_clk() once at probe.

After power loss and dwc3_qcom_reset(), Qscratch returns to power-on
defaults, and dwc3_qcom_resume() restores VBUS override but not
QSCRATCH_GENERAL_CFG.  Without PIPE_UTMI_CLK_SEL and PIPE3_PHYSTATUS_SW
restored, dwc3_pm_resume() -> dwc3_core_init() -> dwc3_core_soft_reset()
can fail or hang when no PIPE3 clock is present.

The !held recovery reset in dwc3_qcom_remove() has the same omission
before calling dwc3_core_remove().  Saving ignore_pipe_clk in struct
dwc3_qcom and re-running dwc3_qcom_select_utmi_clk() after
dwc3_qcom_reset() would avoid this.

[ ... ]

> @@ -923,15 +1189,43 @@ static void dwc3_qcom_remove(struct platform_devic=
e *pdev)
>  {
>  	struct dwc3 *dwc =3D platform_get_drvdata(pdev);
>  	struct dwc3_qcom *qcom =3D to_dwc3_qcom(dwc);
> +	bool held;
> +	int ret;
> =20
> -	if (pm_runtime_resume_and_get(qcom->dev) < 0)
> -		return;
> +	held =3D pm_runtime_resume_and_get(qcom->dev) >=3D 0;
> +	if (!held) {
> +		if (!qcom->fw_managed)
> +			return;
> +
> +		/*
> +		 * Bring the domains back up by hand and tear down anyway,
> +		 * rather than leave the children registered with the
> +		 * controller powered off.
> +		 */
> +		scoped_guard(mutex, &qcom->pm_lock) {
> +			ret =3D dwc3_qcom_domains_get(qcom);
> +			if (!ret && qcom->state_lost) {
> +				/* Finish the reset a failed system resume left undone */
> +				ret =3D dwc3_qcom_reset(qcom);
> +				if (!ret) {
> +					qcom->state_lost =3D false;
> +					qcom->is_suspended =3D false;
> +				}
> +			}
> +			if (ret) {
> +				dwc3_qcom_resources_disable(qcom, false);
> +				return;
> +			}

[Severity: Medium]
Can this early return leave dangling registrations pointing to freed
qcom->dwc memory?

Platform .remove returns void and cannot abort unbind, so
device_unbind_cleanup() -> devres_release_all() still frees the
devm-allocated struct dwc3_qcom right after dwc3_qcom_remove() returns.

Skipping dwc3_core_remove() leaves non-devm objects registered by
dwc3_core_probe() (such as dwc->role_sw and power_supply/extcon
notifiers) referencing freed memory, causing a use-after-free on later
sysfs reads or notifier callbacks.

> +		}
> +	}
> =20
>  	dwc3_core_remove(&qcom->dwc);

[Severity: Medium]
Does the !held fallback enter dwc3_core_remove() while host wakeup IRQs
are still armed?

If pm_runtime_resume_and_get() fails before dwc3_qcom_runtime_resume()
runs, the wakeup IRQs armed by dwc3_qcom_runtime_suspend() remain
enabled, and the fallback neither disables nor synchronizes them before
unregistering xHCI:

CPU0                              CPU1
dwc3_qcom_remove()
  dwc3_core_remove()
    dwc3_host_exit()
      platform_device_unregister(dwc->xhci)
                                  qcom_dwc3_resume_irq()
                                    if (dwc3_qcom_is_host(qcom))
                                      pm_runtime_resume(&dwc->xhci->dev)
                                        <-- use-after-free
      dwc->xhci =3D NULL

Because dwc3_qcom_remove() is also wired to .shutdown, where devres
cleanup does not run, armed wakeup IRQs are also left enabled after
shutdown powers off the controller.

[ ... ]

> @@ -963,13 +1257,9 @@ static int dwc3_qcom_pm_resume(struct device *dev)
>  	if (ret)
>  		return ret;
> =20
> -	qcom->pm_suspended =3D false;
> -
> -	ret =3D dwc3_pm_resume(&qcom->dwc);
> -	if (ret)
> -		return ret;
> +	WRITE_ONCE(qcom->pm_suspended, false);
> =20
> -	return 0;
> +	return dwc3_pm_resume(&qcom->dwc);
>  }

[Severity: Medium]
Does this early return leave qcom->dev in RPM_ACTIVE after a failed
system resume, bypassing the recovery path in dwc3_qcom_remove()?

On qcom,sa8255p-dwc3, dwc3_qcom_prepare() runtime-resumes dev before
system suspend because power_lost_in_suspend is set, so qcom->dev enters
suspend as RPM_ACTIVE.  If dwc3_qcom_resume() fails in
dwc3_qcom_domains_get() or dwc3_qcom_reset(), returning here skips
dwc3_pm_resume() without calling pm_runtime_set_suspended(dev), leaving
qcom->dev RPM_ACTIVE while both domains are off and state_lost is true.

When dwc3_qcom_remove() later runs, pm_runtime_resume_and_get(qcom->dev)
sees RPM_ACTIVE and returns 0 (held =3D true), bypassing the !held
recovery block and calling dwc3_core_remove() with the controller
powered off and unreset.  Synchronizing runtime status to RPM_SUSPENDED
on resume failure, as dwc3_pm_resume() does, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228135115.2721=
732-1-faisal.hassan@oss.qualcomm.com?part=3D5
