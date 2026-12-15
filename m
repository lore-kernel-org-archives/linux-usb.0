Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360926;
	b=HjvlGW4fZ8XBE0B28CGnNys7I9BVVwP9cKyZfTXHolLoHCuQow1wUZ66e45XCuv6Ku6o
	 FD4bjfvVKaDA8FiblnxF0Jgj8fRvXiuStJMh+dtMT/ry59hjaK219dPL3Pnvnq6sTwwSI
	 7O0lKaYHS7WnEqdPj8LUyH1uZTYyWnAPKu0qmSjMojI4Rn0uNV9kZSHMDpTle8QelAdqi
	 VC9d6qs3RqdedbYtvZ7ECv6pPQFUsMLTGFzBXdTjhumyOR9+Pdva3JLrMdRIBssr/rHwu
	 GYlqVLe58uuht2yK93SCg6pxe+F47fJjPZroEXu7fo8HKbAYKVYwyarr+J5l1qDZz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oBAsNcfJ60ryGXA8sP+J+60XKn3WHcsDfth2Z+fCZts=;
	b=US6POdKwO42bCd8XnWxmSH5yRZEW3KCxtRu8DLe46+e5ySoJ08DrB7ENlROPMIdaPibA
	 plDD4SbYh4e/xwFCxipfW7Bd/nU55yA9tllTjFNM1NYAzVxvtZt2VXVOJV2O9eWasgjIh
	 Amw/cO4b5Ke1tbQmRF1A+WjwjNFI78PsBvawOrLc2W25K0sjwLstVmzKSD7nlO6vjrqOe
	 9tMfQPv6hdXuEQhi52VY/TADUqkvSe8AvkTa3dhjU9LLEm/N01ZkdMU2QofMiAIhlQLFX
	 WKaEM3ACsnTubFy6qOYatleRRrs1t7PvVqCTcX5v+ygbHwaEOx4+sYDoklG1mQk5AMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng1m+RBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244AF606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng1m+RBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF251F00936;
	Tue, 15 Dec 2026 18:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360925;
	bh=oBAsNcfJ60ryGXA8sP+J+60XKn3WHcsDfth2Z+fCZts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ng1m+RBboghxZiNXgUedtlf7yHrZAPFIZt44s1U99qm4XbuNugDoSjuH5AQ5bUFtp
	 ekpjUgR4hMi4AZAD1c+2Ba1sJIsgKqtjmiSFqi2db0toCAj82jbqYLOl80X/CqHSOH
	 eViu9RhOvMUGEASDmftSC0Y9JEYigOIUDBwEuz6sr+Yvg4AMTUKhX39zIeTCtU+vy7
	 hMaHWBzZuDxIkxtPQdMi+XrNv3hZsFGwKcHz/6SRf5d8xlHD7u0ilrCepv204wwz9Z
	 rrR/W7Mukn8RYI1nuJrsFGUdLZXS0g+CT29FkmzpLaEKj9rijKWJG+hF+DZV4NwjGJ
	 ElPm8RAC5ZnHw==
Message-ID: <sashiko-outbox-271288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: dwc3: dwc3-generic-plat: Assure PD enabled
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
References: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 18:55:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usb: dwc3: async pm_runtime_put() before dwc3_core_probe()
  powers off genpd
- [Medium] usb: dwc3: async pm_runtime_put() race and devm teardown
  inversion on err_pm
- [Low] usb: dwc3: unused linux/pm_domain.h included instead of
  linux/pm_runtime.h
- [Low] usb: dwc3: missing Fixes trailer for commit e0b6dc00c701
--

commit 504b795d67df49cb8741a3a83d2220fabc1b3ecc
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

> usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
>
> The dwc3_generic_probe() currently toggles reset with controller power
> domain and clock disabled, which means the reset has no effect on some
> SoCs. Change the dwc3_generic_probe() function in such a way, that the
> power domain in which the controller is located is powered on first, the
> clock are enabled second, and finally the reset is toggled third. Since
> the dwc3_core_probe() does its own power domain handling, disable the
> power domain again before calling dwc3_core_probe(). Since the driver
> is not fully initialized when the first pm_runtime_resume_and_get() is
> called, make sure the runtime pm .suspend/.resume/.idle callbacks handle
> this partly initialized state simply by doing nothing. A proper runtime
> pm behavior is invoked only when the dwc3_core_probe() ran.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

[Severity: Low]
This fixes a probe-ordering bug where resets were toggled before enabling
clocks and the power domain.  Should this include:

  Fixes: e0b6dc00c701 ("usb: dwc3: add generic driver to support flattened")

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index 506e208742782..9fe92c4cf270e 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -11,6 +11,7 @@
>  #include <linux/clk.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/reset.h>
>  #include <linux/regmap.h>
>  #include <linux/mfd/syscon.h>

[Severity: Low]
Nothing in this file uses symbols from linux/pm_domain.h, while the new
pm_runtime_*() calls come from linux/pm_runtime.h (currently pulled in only
transitively).  Should this include linux/pm_runtime.h instead?

[ ... ]

> @@ -184,17 +199,27 @@ static int dwc3_generic_probe(struct platform_devic=
e *pdev)
>  	probe_data.fixup_properties =3D plat_config->fixup_properties;
>  	if (plat_config->init) {
>  		ret =3D plat_config->init(dwc3g);
> -		if (ret)
> -			return dev_err_probe(dev, ret,
> -					     "failed to init platform\n");
> +		if (ret) {
> +			dev_err_probe(dev, ret, "failed to init platform\n");
> +			goto err_pm;
> +		}
>  	}
> =20
>  core_probe:
> +	pm_runtime_put(dev);
> +	pm_runtime_disable(dev);
> +
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> =20
>  	return 0;

[Severity: High]
Can this asynchronous pm_runtime_put() race with pm_runtime_disable() and
power off the controller power domain before dwc3_core_probe() runs?

pm_runtime_put() queues RPM_REQ_IDLE on pm_wq.  Because dev_get_drvdata() is
still NULL until dwc3_core_probe(), dwc3_generic_runtime_idle() returns 0 a=
nd
rpm_idle() immediately suspends the device if pm_wq starts before
pm_runtime_disable() cancels the work:

CPU0 (probe)                      kworker (pm_wq)
dwc3_generic_probe()
  pm_runtime_put(dev)
    queue RPM_REQ_IDLE
                                  pm_runtime_work()
                                    rpm_idle()
                                      dwc3_generic_runtime_idle() -> 0
                                      rpm_suspend()
                                        genpd_runtime_suspend()
                                          genpd_stop_dev()
                                          genpd_power_off()
  pm_runtime_disable(dev)
    __pm_runtime_barrier()
      waits for suspend
  dwc3_core_probe()
    dwc3_core_is_valid()  <-- MMIO read with genpd off
    pm_runtime_set_active()

Contrary to the commit message, dwc3_core_probe() does not power on the
domain.  It reads DWC3 registers in dwc3_core_is_valid() before touching
runtime PM, and pm_runtime_set_active() only updates runtime_status without
calling genpd_runtime_resume().  When the worker wins the race, those MMIO
accesses hit a powered-off, clock-gated controller (risking bus aborts,
hangs, or -ENODEV), and runtime PM is left out of sync with the powered-off
genpd.

If pm_runtime_disable() cancels the work first instead, genpd stays on,
making the power state entering dwc3_core_probe() timing-dependent.  Since
dwc3_core_probe() expects the hardware to remain powered on when it takes
over runtime PM, should core_probe call pm_runtime_disable(dev) followed by
pm_runtime_put_noidle(dev)?

> +
> +err_pm:
> +	pm_runtime_put(dev);
> +err_rpm:
> +	pm_runtime_disable(dev);
> +	return ret;
>  }

[Severity: Medium]
Does the same pm_runtime_put() vs pm_runtime_disable() race invert teardown
order or skip genpd_stop_dev() on probe errors?

If plat_config->init() fails (for example with -EPROBE_DEFER), the clock
disable and reset assertion registered via devm_clk_bulk_get_all_enabled()
and devm_add_action_or_reset() only run in devres_release_all() after
dwc3_generic_probe() returns.  If pm_wq runs before pm_runtime_disable()
cancels it, genpd_runtime_suspend() powers off the domain while clocks are
still enabled and before resets are asserted.

Conversely, if pm_runtime_disable() cancels the work first,
genpd_runtime_suspend() never runs at all, leaving genpd_start_dev() from
pm_runtime_resume_and_get() unpaired with genpd_stop_dev() when
device_unbind_cleanup() detaches the PM domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184617.3320=
50-1-marek.vasut+renesas@mailbox.org?part=3D1
