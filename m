Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342590;
	b=QKG5PMomLZ65AeKIKSxnpedA2XEUwXNc4nGT44FRHw7rrZy19HldnNed7DoHsFg2jiKQ
	 SS96ohgvWZ3GjryF35d9LWVXECNREg5Tv0Q2rB7pxhO9vV8yTei4YdR8V0E/gSZQQu7a3
	 WOAEthkaB6fMRHMVj3pOOLwgfKdo2EkSJg/Hi75VhpaZewkO8nDr1p8buOv2S53/gtOAV
	 vyfuVsv+cYNI2OYeJ0E8vR6iwQ8cVfxYUkAuY+vpDR4reuhiF5NbITY6Yb9SkR5Lk4BSr
	 Me0UqVR56kSZAQSRWowjq4Z9qZxsfpnrs7Qf7gkbUpyTx2ruYI3HfswEFW3b7SgGcYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TCviDMlpdEQvl+BburQ0pOfwTbbAOFqpTdTjZFDAxLc=;
	b=xCSjkTuZsZDmoknddawb921GSF40hq238iREkLVIimLvR6C8MSAJWRjD9eOUbucT1xUb
	 825pkJ/as/FqSYkLVJCPqH0BS4oxzZrBqHt6ZgAvjPVdsDcS/Wejf1CMLEx6i93n1zRS5
	 If/l//6qnUAJ4Qb8pLx/vpwAEz0L5lXlbzcZgdk6tqtACr4EDzsAk1a8SJmgddVZmr6GM
	 hqNy075kYD5db9+KQm0NiWYXRM4Z9TcLSt0sLVUhLyDikcxe9roiQi8QPc3BP+RSnQ7X+
	 I3bYhxJ+bmeoEczVh8I+YcpmgdejoCRDuPX+9aLX4uq4ld75TDnR3IiW+IS/23nnBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLiQiZCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13331606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLiQiZCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4531F00936;
	Tue, 15 Dec 2026 13:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342589;
	bh=TCviDMlpdEQvl+BburQ0pOfwTbbAOFqpTdTjZFDAxLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CLiQiZCc/m2kDo5k7txdZ1LfsTE76bZzLActNzwEUIFwAEGEE8mdeJxcmBPeLx2G6
	 KTttjUTcEjQ2VNUVB1U5s7BCI1RDwPA09iFhIdWGWeH/IH8EmX4MIUY4a1KQ9uQPZm
	 WXbPDikBKUd3RSFZ4WUZJUoq9Tp/YGLmHTywpdaPL+B7/kqyMxTDJ1my9suqcFdtqh
	 3zGMLTm7uEuSFA0f2m+MamaB/z9HKQSYWu4Bo9aHyaJxfrPpNRE/UGM+oSPRZrLVP2
	 X+y8sh2z2CKy+hg6MSKUgGxfkWgrfVbQur2dboHMlUn00RXjoU8+5Oe5KWfJHxfm7A
	 UUA8rt4qYHgmw==
Message-ID: <sashiko-outbox-270720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: dwc3-generic-plat: Assure PD enabled during
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261215134109.167955-1-marek.vasut+renesas@mailbox.org>
References: <20261215134109.167955-1-marek.vasut+renesas@mailbox.org>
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
Date: Tue, 15 Dec 2026 13:49:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] usb: dwc3: async pm_runtime_put() before dwc3_core_probe()
  powers off genpd
- [High] usb: dwc3: dwc3g->num_clocks is always 0 after moving clock
  setup
- [Medium] usb: dwc3: missing pm_runtime_disable() on
  pm_runtime_resume_and_get() error
- [Low] usb: dwc3: unused linux/pm_domain.h included instead of
  linux/pm_runtime.h
- [Low] usb: dwc3: missing Fixes trailer for commit e0b6dc00c701
--

commit 295dfbd2a3fdb7dff148d6ceebb6f59535a4d9fe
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
This fixes the probe initialization order introduced when the driver was
added.  Should this include:

  Fixes: e0b6dc00c701 ("usb: dwc3: add generic driver to support flattened")

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index ad09065825057..0bef57c19590c 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
> @@ -10,6 +10,7 @@
>  #include <linux/clk.h>
>  #include <linux/of.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/reset.h>

[Severity: Low]
Does this file use anything from linux/pm_domain.h?  The newly added
pm_runtime_*() calls are declared in linux/pm_runtime.h, so replacing this
with #include <linux/pm_runtime.h> would avoid relying on transitive
inclusion.

[ ... ]

> @@ -111,24 +112,35 @@ static int dwc3_generic_probe(struct platform_devic=
e *pdev)
>  	if (IS_ERR(dwc3g->resets))
>  		return dev_err_probe(dev, PTR_ERR(dwc3g->resets), "failed to get reset=
s\n");
> =20
> +	pm_runtime_enable(dev);
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to enable power domain\n");

[Severity: Medium]
Does this error path leave runtime PM enabled?

When pm_runtime_resume_and_get() fails, it drops the usage count but does
not disable runtime PM.  Returning directly leaves runtime PM enabled on
the unbound device, skipping pm_runtime_reinit() cleanup and triggering an
unbalanced pm_runtime_enable() warning on a later probe retry or rebind.

Calling pm_runtime_disable(dev) before returning here (without
pm_runtime_put(), since the usage count was already dropped) would keep
the runtime PM state balanced.

> =20
> +	ret =3D devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
> +	if (ret < 0) {
> +		dev_err_probe(dev, ret, "failed to get clocks\n");
> +		goto err_pm;
> +	}
> +
>  	ret =3D reset_control_assert(dwc3g->resets);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "failed to assert resets\n");
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to assert resets\n");
> +		goto err_pm;
> +	}
> =20
>  	/* Not strict timing, just for safety */
>  	udelay(2);
> =20
>  	ret =3D reset_control_deassert(dwc3g->resets);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "failed to deassert resets\n");
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to deassert resets\n");
> +		goto err_pm;
> +	}
> =20
>  	ret =3D devm_add_action_or_reset(dev, dwc3_generic_reset_control_assert=
, dwc3g->resets);
>  	if (ret)
> -		return ret;
> -
> -	ret =3D devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
> -	if (ret < 0)
> -		return dev_err_probe(dev, ret, "failed to get clocks\n");
> +		goto err_pm;
> =20
>  	dwc3g->num_clocks =3D ret;

[Severity: High]
Is dwc3g->num_clocks now always set to 0?

Moving devm_clk_bulk_get_all_enabled() above the reset calls means ret is
overwritten with 0 by reset_control_assert(), reset_control_deassert(),
and devm_add_action_or_reset() before this assignment.

As a result, dwc3_generic_suspend() and dwc3_generic_resume() pass 0 to
clk_bulk_disable_unprepare() and clk_bulk_prepare_enable(), leaving
controller clocks enabled across system suspend.

Saving dwc3g->num_clocks =3D ret right after devm_clk_bulk_get_all_enabled()
succeeds would fix this.

[ ... ]

>  core_probe:
> +	pm_runtime_put(dev);
> +	pm_runtime_disable(dev);
> +
>  	ret =3D dwc3_core_probe(&probe_data);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> =20
>  	return 0;
> +
> +err_pm:
> +	pm_runtime_put(dev);
> +	pm_runtime_disable(dev);
> +	return ret;
>  }

[Severity: High]
Can pm_runtime_put() followed by pm_runtime_disable() power off the genpd
before dwc3_core_probe() accesses DWC3 registers?

pm_runtime_put() queues an asynchronous idle request on pm_wq, which races
with __pm_runtime_barrier() inside pm_runtime_disable():

CPU0 (probe)                      kworker (pm_wq)
dwc3_generic_probe()
  pm_runtime_put(dev)               /* queues RPM_REQ_IDLE */
  pm_runtime_disable(dev)
    __pm_runtime_barrier(dev)
                                  pm_runtime_work()
                                    rpm_idle()
                                      dwc3_generic_runtime_idle() -> 0
                                      rpm_suspend()
                                        genpd_runtime_suspend()
                                          genpd_stop_dev()
                                          genpd_power_off()
    /* waits for suspend */
  dwc3_core_probe()
    dwc3_core_is_valid()          <-- MMIO read with genpd off

dwc3_core_probe() reads DWC3 registers in dwc3_core_is_valid() and
dwc3_cache_hwparams() before touching runtime PM, then calls
pm_runtime_set_active(), which updates runtime_status without resuming
genpd.

If pm_wq wins the race, those MMIO reads run with the power domain off
(risking bus aborts or -ENODEV) and leave runtime PM active while genpd
is powered off.

On the err_pm path, the opposite race outcome cancels the queued work via
__pm_runtime_barrier(), so the device is not synchronously suspended on
probe failure.

Using pm_runtime_put_noidle() before pm_runtime_disable() at core_probe
keeps the domain active across dwc3_core_probe(), while
pm_runtime_put_sync_suspend() on err_pm suspends synchronously on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215134109.1679=
55-1-marek.vasut+renesas@mailbox.org?part=3D1
