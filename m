Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708702;
	b=TzQaAvRE338ns1/mYCFZOKTX0WR4KkD/MckwK6/AkefTn97lWGzoXHRo6ccRMK58y7X6
	 U6cc1bpu8EZGphNU3fruAb2EFyrW/UxKLHwN9/OHrPhnqJ20bP4givOffeFtm8kRy8d2j
	 bUjFgVxyxgLq6y22eV1gUfZ3iD4MsUzI8B/BZq8LrzMkOzm/1XUKyRLBrDIoCzmSu14CC
	 eEoirPqi1R2+ObidELnnXD5HfSqc12IScEdOtUf8zy+FiPS696+1L8g9MfGgIN4CrfBor
	 Gk9CyPPJUQR/mmQv7cSizVOOAdwrJ+6afwf0SCsVAxUm9arpmGgLMfs4NTFU6z1zNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fjZeFy+9LQZTTnpKfZqTHk+xKboosMuS7qg7cK5Bvuk=;
	b=H25kcl3cmGihX1Cr5O5oL3egZ6zC9vj9OfWA5dhbu3Sj2PNTOzetPZ3yTFIv7tVXit9e
	 BZOJetgHAz5rZTBRhof0dX0imwWT4brXS5gF50L7TCbpKcsIqwKcY0sdi9pJ3S95w9ClR
	 WpDRu1EL5qE3QrR/60hwEKugdyHjCOR0RjvQhPvKrVoIA1R6zREElTxhUujkieXK/F/s3
	 Yo4hXujWniqvAvVnVXsWMu1AtSNkgNjWaSFby1mVRwJ3sJ4doRDEaMSfI2JOnW/0P9BAI
	 zowt+RARaq2AZ++spkdenvG6Owi4+BiHf0Li+6jTA7w9jh34oJosKDrZqC+zdlfphPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5GjJ3ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B468606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 19:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5GjJ3ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2610A1F000D9;
	Sat, 19 Dec 2026 19:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708702;
	bh=fjZeFy+9LQZTTnpKfZqTHk+xKboosMuS7qg7cK5Bvuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5GjJ3ihBi8CTaexntcrb6qlpCYodBT2ttb4bZAePgfXbbz796JwQqL2QC0KvZ8F/
	 aS3wL6nOj3xjL0I/bZAG4sEp9FRQCUffz8PYkAHq6gyB+Fx97HzZLafYZRXpAwemfD
	 vaZIhENAYOnRwHGojZaXy4zg/oejz1MlNi0jUb5+ZPdMIdsn853ybwJSFrtRu3KVH4
	 H2Ovs66ZQdJQieL4zCX71P7iTgvzs08pMzHdUQnmUgQTB1Bf1jDlp5RI+OjSXVslzp
	 hZXJntl2HPMJs/tQOkYOC549RfzTqPhT55WBD5zzuq4FgRvbEBkVg/RXsIvn0wME8g
	 odpRY7XQk29KQ==
Message-ID: <sashiko-outbox-279790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] usb: dwc3: dwc3-generic-plat: Assure PD enabled
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261219191647.84026-1-marek.vasut+renesas@mailbox.org>
References: <20261219191647.84026-1-marek.vasut+renesas@mailbox.org>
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
Date: Sat, 19 Dec 2026 19:31:41 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: dwc3: stale drvdata runs runtime PM on failed
  dwc3_core_probe()
- [Medium] usb: dwc3: async pm_runtime_put() race and devres inversion
  on err_pm
- [Low] usb: dwc3: asymmetric undocumented RPM ownership in
  dwc3_core_probe()
- [Low] usb: dwc3: commit message omits dwc3_core_probe() runtime PM
  change
- [Low] usb: dwc3: missing Fixes trailer for commit e0b6dc00c701
--

commit 712502e0f498cc31098550e2c67336a5f430f797
Author: Marek Vasut <marek.vasut+renesas@mailbox.org>

> usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
>
> The dwc3_generic_probe() currently toggles reset with controller power
> domain and clock disabled, which means the reset has no effect on some
> SoCs. Change the dwc3_generic_probe() function in such a way, that the
> power domain in which the controller is located is powered on first,
> the clock are enabled second, and finally the reset is toggled third.
>
> Since the driver is not fully initialized when the first
> pm_runtime_resume_and_get() is called, make sure the runtime pm
> .suspend/.resume/.idle callbacks handle this partly initialized
> state simply by doing nothing. A proper runtime pm behavior is
> invoked only when the dwc3_core_probe() ran.
>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

[Severity: Low]
Should the commit message also mention the change to dwc3_core_probe() in
drivers/usb/dwc3/core.c?  The patch alters shared core probe runtime PM
handling when runtime PM is already enabled, while the message only
describes dwc3_generic_probe() and its callbacks.

[Severity: Low]
This fixes a reset, clock, and power-domain ordering bug in
dwc3_generic_probe().  Should this include:

  Fixes: e0b6dc00c701 ("usb: dwc3: add generic driver to support flattened")

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576c..05b7eca0ee331 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c

[ ... ]

> @@ -2431,11 +2432,14 @@ int dwc3_core_probe(const struct dwc3_probe_data =
*data)
>  	mutex_init(&dwc->mutex);
>  	mutex_init(&dwc->connect_mutex);
> =20
> -	pm_runtime_get_noresume(dev);
> -	pm_runtime_set_active(dev);
> +	if (!rpm_enabled) {
> +		pm_runtime_get_noresume(dev);
> +		pm_runtime_set_active(dev);
> +	}
>  	pm_runtime_use_autosuspend(dev);
>  	pm_runtime_set_autosuspend_delay(dev, DWC3_DEFAULT_AUTOSUSPEND_DELAY);
> -	pm_runtime_enable(dev);
> +	if (!rpm_enabled)
> +		pm_runtime_enable(dev);
> =20
>  	pm_runtime_forbid(dev);

[Severity: Low]
Does skipping pm_runtime_get_noresume() and pm_runtime_enable() here leave
an undocumented cross-layer runtime PM ownership transfer?

When rpm_enabled is true, dwc3_core_probe() still calls pm_runtime_put(dev)
unconditionally on success (consuming the caller's usage reference), and
dwc3_core_remove() unconditionally disables runtime PM.  Neither
drivers/usb/dwc3/glue.h nor dwc3_core_probe() documents that callers
pre-enabling runtime PM must hand off both the reference on success and
teardown on remove.  Keeping get/put balanced locally in each layer, or
documenting this contract in glue.h, would make the exported API clearer.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index 506e208742782..438eb687d4ab5 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c

[ ... ]

> @@ -184,17 +199,26 @@ static int dwc3_generic_probe(struct platform_devic=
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
>  	ret =3D dwc3_core_probe(&probe_data);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> +		goto err_pm;
> +	}
> =20
>  	return 0;
> +
> +err_pm:
> +	pm_runtime_put(dev);
> +err_rpm:
> +	pm_runtime_disable(dev);
> +	return ret;
>  }

[Severity: Medium]
Can the err_pm path either skip suspending the power domain or power it off
before devres asserts resets and disables clocks?

pm_runtime_put() queues an asynchronous RPM_REQ_IDLE request, which the
immediately following pm_runtime_disable() -> __pm_runtime_barrier() cancels
if it acquires dev->power.lock first, leaving runtime_status at RPM_ACTIVE
without running genpd_runtime_suspend().

If pm_wq runs first (or if pm_runtime_put_sync() is used here), the power
domain is powered off before dwc3_generic_probe() returns and
device_unbind_cleanup() runs devres_release_all() to assert resets via
dwc3_generic_reset_control_assert() and disable dwc3g->clks, inverting the
teardown order on SoCs that require power and clocks for reset.  Registering
runtime PM teardown via devm before devm_clk_bulk_get_all_enabled() would
preserve LIFO ordering and avoid the race.

[ ... ]

> @@ -238,17 +262,23 @@ static int dwc3_generic_resume(struct device *dev)
> =20
>  static int dwc3_generic_runtime_suspend(struct device *dev)
>  {
> -	return dwc3_runtime_suspend(dev_get_drvdata(dev));
> +	struct dwc3 *dwc =3D dev_get_drvdata(dev);
> +
> +	return dwc ? dwc3_runtime_suspend(dwc) : 0;
>  }
> =20
>  static int dwc3_generic_runtime_resume(struct device *dev)
>  {
> -	return dwc3_runtime_resume(dev_get_drvdata(dev));
> +	struct dwc3 *dwc =3D dev_get_drvdata(dev);
> +
> +	return dwc ? dwc3_runtime_resume(dwc) : 0;
>  }
> =20
>  static int dwc3_generic_runtime_idle(struct device *dev)
>  {
> -	return dwc3_runtime_idle(dev_get_drvdata(dev));
> +	struct dwc3 *dwc =3D dev_get_drvdata(dev);
> +
> +	return dwc ? dwc3_runtime_idle(dwc) : 0;
>  }

[Severity: Medium]
Can a failed dwc3_core_probe() leave drvdata set and let runtime PM suspend
an already torn-down dwc3 instance?

dwc3_core_probe() publishes dwc via dev_set_drvdata(dev, dwc) mid-probe and
never clears it on error.  When rpm_enabled is true, err_allow_rpm leaves
runtime PM enabled and allowed, so pm_runtime_put(dev) at err_pm can race
with pm_runtime_disable(dev):

CPU0                              kworker (pm_wq)
dwc3_core_probe()
  dev_set_drvdata(dev, dwc)
  dwc3_core_init_mode() fails
  dwc3_phy_power_off() / exit()
  /* returns err, drvdata set */
dwc3_generic_probe() (err_pm)
  pm_runtime_put(dev)
                                  rpm_idle()
                                    dwc3_generic_runtime_idle()
                                      ...
                                        dwc3_generic_runtime_suspend()
                                          dwc3_suspend_common(dwc)
                                            dwc3_core_exit(dwc)
                                              <-- double PHY teardown
  pm_runtime_disable(dev)

If dwc3_core_init_mode() fails after dwc3_set_prtcap() sets
dwc->current_dr_role to DWC3_GCTL_PRTCAP_DEVICE, dwc3_suspend_common() calls
synchronize_irq(dwc->irq_gadget) and runs dwc3_core_exit() a second time,
underflowing PHY power/init refcounts and regulator enables.  Clearing
dev_set_drvdata(dev, NULL) on dwc3_core_probe() error paths (matching
dwc3_core_remove()) would prevent the callbacks from touching failed state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219191647.8402=
6-1-marek.vasut+renesas@mailbox.org?part=3D1
