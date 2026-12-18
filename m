Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632303;
	b=lmfDaQIlveEe74OmgoM6l/rHut046i0qVLWJ+F/RCwcAD66Fl69w8RnEL19/vZS2XP7+
	 SGsIRYOgXF6zRGGYhBOqTDTpG8umyeUjsFVGdAblsZYaYkab4+0/dhtc/o11VRy/J83sK
	 IRb11sandRdQx1Aih90HhEgmq35aHQ24ymZUf4VC5HydMyLFAaFwo1PIMgHg1l0q+mSa5
	 iEn/tbrWjeiohH7+e1IOghPkZx9q+8qlGXYufIBHBC6omrRe1aZ2Z2EMYZu3ZhN3sgDxr
	 SnOecPGMHc0XF53Tl0kECPrOygk7pGA0jHI9q/9J7gzK0k8oeoi+652HVl4amFyHu9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VretLHSQXQCfQg7hRMbLsreX5vDUJPOEvcF6JTWDV4E=;
	b=5slnSltHy/i4mfvNPoHdDUcBCuIXpPASmhxX/MqfdHijK/RoKFgb50X4NbGxwVq0u2rS
	 hZ+QpX1j+6u4wetbHaCeKYRITPE2T3zOGITtJbwKhE6KXG3rczxACS+KNsljv5s3IrxfZ
	 WZfEihCXv7hSerzqKhFQOK0TkwekV3CGt1PA+jPjMX9goLMpv3Rb5yncDpvOcpIOEznhY
	 tJciVENmz7cvNbXcvUC31bZqtRjXUPFuj49yK9AYWbzKdrn7fT0QgRxqIIFxbQyK+yYzR
	 Q6MtaIn2Gffry1rAvKf9i5J9sTkt9aQyGOqt6lmdw5WZZuOXdGt58ehh3s+OBv4vj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8IVK+qp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B61606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 22:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8IVK+qp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719C91F000D9;
	Fri, 18 Dec 2026 22:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632303;
	bh=VretLHSQXQCfQg7hRMbLsreX5vDUJPOEvcF6JTWDV4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e8IVK+qpHA7ajRNCpivsopn67KLHD0/HVvuQihhMzJhWED5qvUHryuiQj7lxwblrv
	 fPyE1aIxk//hDtQ9n7xT4kCOl9XBhRC3z+eVuhcVK7dhPp9sn81ejvIR5kAfeC/aZb
	 QuCpK9wavQKpfPKOMhaD+6Ltwswm0ke74+F/X4ryd0etiuLbRSopvZZujJAD0+NWx0
	 P2QkO3P7ESM2YLXMsmaY6h+2OKzgAZ1aHJ1eavzrRNdpTyt2DLU0wSOnZa2vL4ebdc
	 S5LBz9uO79V7FUUuXXAOvxp2MqFXpmSf5arAtjjUJB/ElROP5br7gz8qhVpaz9Af+9
	 ko+VElFdR9Y5A==
Message-ID: <sashiko-outbox-278725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: dwc3: dwc3-generic-plat: Assure PD enabled
 during probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
Cc: wsa+renesas@sang-engineering.com
In-Reply-To: <20261218220856.551983-1-marek.vasut+renesas@mailbox.org>
References: <20261218220856.551983-1-marek.vasut+renesas@mailbox.org>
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
Date: Fri, 18 Dec 2026 22:18:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: dwc3: asymmetric runtime PM unwind leaks ref on
  dwc3_core_probe() error
- [Medium] usb: dwc3: commit message contradicts v3 diff and omits
  core.c RPM change
- [Medium] usb: dwc3: async pm_runtime_put() race and devres inversion
  on err_pm
- [Low] usb: dwc3: missing Fixes trailer for commit e0b6dc00c701
--

commit 5a550fe5a8e205bf664761cfafcbbea3b1b4a3b8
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

[Severity: Medium]
Does this description still match the code?  dwc3_generic_probe() no
longer disables runtime PM or the power domain before calling
dwc3_core_probe(); instead, the patch leaves runtime PM enabled across
the call and modifies dwc3_core_probe() in drivers/usb/dwc3/core.c to
handle an already-enabled runtime PM state, which is not mentioned in
the commit message.

>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

[Severity: Low]
This fixes a probe-ordering bug where resets were toggled before the
controller power domain and clocks were enabled.  Should this include:

  Fixes: e0b6dc00c701 ("usb: dwc3: add generic driver to support flattened")

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576c..6c3e60d36e181 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2431,11 +2431,14 @@ int dwc3_core_probe(const struct dwc3_probe_data =
*data)
>  	mutex_init(&dwc->mutex);
>  	mutex_init(&dwc->connect_mutex);
> =20
> -	pm_runtime_get_noresume(dev);
> -	pm_runtime_set_active(dev);
> +	if (!pm_runtime_enabled(dev)) {
> +		pm_runtime_get_noresume(dev);
> +		pm_runtime_set_active(dev);
> +	}
>  	pm_runtime_use_autosuspend(dev);
>  	pm_runtime_set_autosuspend_delay(dev, DWC3_DEFAULT_AUTOSUSPEND_DELAY);
> -	pm_runtime_enable(dev);
> +	if (!pm_runtime_enabled(dev))
> +		pm_runtime_enable(dev);
> =20
>  	pm_runtime_forbid(dev);

[Severity: Medium]
Can an early error in dwc3_core_probe() leak the caller's runtime PM
enable state and usage reference?

dwc3_generic_probe() calls pm_runtime_enable() and
pm_runtime_resume_and_get() before calling dwc3_core_probe(), and
returns directly if dwc3_core_probe() fails.  If dwc3_core_probe()
fails before reaching this block (for example in devm_ioremap_resource()
or !dwc3_core_is_valid()), it exits without running err_allow_rpm,
leaving runtime PM enabled with usage_count at 1 and runtime_status at
RPM_ACTIVE.

Because pm_runtime_reinit() in device_unbind_cleanup() returns early
when runtime PM is still enabled, that leaked state persists across
unbind and causes an unbalanced pm_runtime_enable() warning on re-probe.

Conversely, errors after this point jump to err_allow_rpm and
unconditionally disable runtime PM and drop the usage reference, so
dwc3_generic_probe() cannot simply jump to err_pm on dwc3_core_probe()
failure without double-disabling and underflowing usage_count.  Failures
at dma_set_mask_and_coherent() or dwc3_get_num_ports() also happen after
dev_set_drvdata() while dwc->mutex is still uninitialized, so calling
pm_runtime_put() before clearing drvdata or disabling runtime PM would
let the runtime PM callbacks run on a partially initialized struct dwc3.

> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3=
-generic-plat.c
> index 506e208742782..b5dac06e6d7a0 100644
> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c

[ ... ]

> @@ -152,26 +153,40 @@ static int dwc3_generic_probe(struct platform_devic=
e *pdev)
>  	if (IS_ERR(dwc3g->resets))
>  		return dev_err_probe(dev, PTR_ERR(dwc3g->resets), "failed to get reset=
s\n");
> =20
> +	pm_runtime_enable(dev);
> +	ret =3D pm_runtime_resume_and_get(dev);
> +	if (ret < 0) {
> +		dev_err_probe(dev, ret, "failed to enable power domain\n");
> +		goto err_rpm;
> +	}
> +
> +	ret =3D devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
> +	if (ret < 0) {
> +		dev_err_probe(dev, ret, "failed to get clocks\n");
> +		goto err_pm;
> +	}
> +
> +	dwc3g->num_clocks =3D ret;

[ ... ]

> @@ -195,6 +211,12 @@ static int dwc3_generic_probe(struct platform_device=
 *pdev)
>  		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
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
Can the async pm_runtime_put() at err_pm race with pm_runtime_disable()
and also invert the power-domain/clock/reset teardown order?

On an error such as plat_config->init() returning -EPROBE_DEFER,
pm_runtime_put() queues RPM_REQ_IDLE asynchronously on pm_wq and returns
immediately:

dwc3_generic_probe()                  pm_wq
err_pm:
  pm_runtime_put(dev)
    queue RPM_REQ_IDLE
                                      pm_runtime_work()
                                        rpm_idle() -> rpm_suspend()
                                          genpd_runtime_suspend()
                                          <-- power domain off early
  pm_runtime_disable(dev)
  return ret
device_unbind_cleanup()
  devres_release_all(dev)
    dwc3_generic_reset_control_assert()  <-- power domain already off
    clk_bulk_disable_unprepare()

If pm_wq runs first, the power domain is powered off before devres
asserts the controller resets and disables clocks, inverting the
hardware ordering this patch enforces.  If pm_runtime_disable() wins
instead, __pm_runtime_barrier() cancels the queued work and skips
genpd_runtime_suspend(), leaving the device RPM_ACTIVE with runtime PM
disabled.

Replacing pm_runtime_put() with pm_runtime_put_sync() at err_pm would
still power off the power domain before devres teardown runs; managing
runtime PM teardown in LIFO order before devm_clk_bulk_get_all_enabled()
(or releasing resets and clocks synchronously before dropping runtime
PM) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220856.5519=
83-1-marek.vasut+renesas@mailbox.org?part=3D1
