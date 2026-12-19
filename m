Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712757;
	b=znogB3piRCxi3tVFGa+m7l7AisADfm//reV8H5XyU6xpz/gDjUS6a9knyfNTm5MBt3qR
	 3tmRTYRtU4SqoEHJPUWoc43GzFIT11FDHjSwXWIWUJLgYd5LzfeG5mAsvfStuwQC65P+A
	 I5dSqeBsxeKrAGIhMKhSfEYuaafyh0jkhb13qt0skcyPfQy1MJAY06xmySh5gCWrn5nu5
	 T8OV7TjjhcIikv1pz8WXi1J5YGXn1M6an/FMXG5OqQICt0wgDYBJFZUiqi5w05p6J0kC6
	 ELdLYJBxVMnAIUQ4mhl/8uX3h3eHukYl7lQrdF6iRDrE4TnexRGNmKxDTXgm6AsxbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x8dqHEUlESH1cLptfCT/UAa0KvxehflyNMefD19EUN4=;
	b=bbK9eBvpy6/XOVlT1zS6y982fA4RoFqAf8kT+xmv0PZO5NNfbrqGzqgFp+bOGgEiw7mM
	 r5f1r9CDwbOcaxQnsY+d53erkwxyinCsDdwO4SP1T2zZM54Dym6taeiaf1afAJOC3PSWZ
	 iuTuikaQEIegHC34IVqUtdCf0VqbeeCv8t5boDL4MZBjJlbyNuMkFgPlEX1kZFNLGC+e/
	 XY3ZylSuxfRyP7PvQXCa+5E3yhyQZN9ATgq0hDJiLeqaYc0dx1ebl+fw93gZUgi1DKvjQ
	 /qq6zp7D0l+4/tFRrDTPMAWzzTsavf9rPbcf4ecgXINbLlLRYtlgJEl7NpILVROSqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQTZr9HI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3181E606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 20:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQTZr9HI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE79C1F000DA;
	Sat, 19 Dec 2026 20:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712757;
	bh=x8dqHEUlESH1cLptfCT/UAa0KvxehflyNMefD19EUN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NQTZr9HI4XYyVyjHvdpQgHWPwkPXPSRBmVgDH+KsQrPU5V5230JdcKEZvdkNHDG4K
	 n4VCEZhyI86jhxOMS3DqD598HXX8CvXNTbldQPyO0ZB+RyA2dXDoILfpN3QcIHJCwx
	 bqYocTEHrlGeFFB+315tseEX99sTguttVCCfH70Gg2sDc4gdBLHfLortQZqFVa1hql
	 gG2F74UpjWk8nlso8vEHdjKqK0b6tt3u2Y/sjPRusvJ5nUdqbwZasjDbyt8vvCpa2E
	 UK5OYwvwUz/dcCiwImlZIPUi+LXQ7ZiJY4RCt8bUB0XmG5zt4FPjO/IBBfG9U9P+Iv
	 I6jefVMwBK4BA==
Message-ID: <sashiko-outbox-279820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci-pci: Power off Apple SD card reader across
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219202346.20176-1-oliver+list@schinagl.nl>
References: <20261219202346.20176-1-oliver+list@schinagl.nl>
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
Date: Sat, 19 Dec 2026 20:39:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: xhci-pci: unconditional SPWR(1) call in
  xhci_pci_resume()
- [Medium] usb: xhci-pci: racy pm_suspend_in_progress() check in
  xhci_pci_suspend()
- [Medium] usb: xhci-pci: SPWR(0) power-off while PORT_WKDISC_E armed
  can spuriously wake
- [Low] usb: xhci-pci: missing power-off delay between SPWR(0) and
  SPWR(1)
--

commit ca7f609d61a26f24c2322ed5a77970843538e0ee
Author: Oliver Schinagl <oliver@schinagl.nl>

usb: xhci-pci: Power off Apple SD card reader across system sleep

This commit adds an XHCI_APPLE_SDCARD_POWER quirk for Intel xHCI controllers
on x86 Apple machines that expose the ACPI SPWR method. It calls SPWR(0)
after xhci_suspend() during system suspend and SPWR(1) before xhci_resume(),
power-cycling the reader on hibernation restore.

> diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
> index e278db940a583..9684165fdf1d4 100644
> --- a/drivers/usb/host/xhci-pci.c
> +++ b/drivers/usb/host/xhci-pci.c

[ ... ]

> @@ -856,6 +882,10 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, boo=
l do_wakeup)
>  	if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
>  		xhci_ssic_port_unused_quirk(hcd, false);
> =20
> +	if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
> +	    pm_suspend_in_progress())
> +		xhci_apple_sdcard_power(pdev, false);
> +
>  	return ret;
>  }

[Severity: Medium]
Can pm_suspend_in_progress() race with a concurrent runtime suspend here?

xhci_pci_suspend() is shared with runtime PM via hcd_pci_runtime_suspend(),
which runs on the unbound, non-freezable pm_wq.  suspend_devices_and_enter()
sets pm_suspend_target_state before dpm_prepare() reaches device_prepare() =
to
block runtime suspend:

CPU0                              CPU1 (pm_wq)
suspend_devices_and_enter()
  pm_suspend_target_state =3D state
  platform_suspend_begin()
                                  hcd_pci_runtime_suspend()
                                    xhci_pci_suspend()
                                      pm_suspend_in_progress() =3D=3D true
                                      xhci_apple_sdcard_power(..., false)
                                        <-- cuts power on runtime suspend

If platform_suspend_begin() or an earlier device_prepare() then aborts
suspend, the controller stays runtime-suspended with the SD card reader
powered off, breaking card detection.  The plain unsynchronized access to
pm_suspend_target_state is also a data race.

Passing the PM event or a runtime-suspend flag from suspend_common() into
pci_suspend would avoid both the data race and the timing window.

[Severity: Medium]
Could powering off the SD card reader after xhci_suspend() trigger a spurio=
us
wakeup?

When remote wakeup is enabled on the USB3 root hub, xhci_bus_suspend() arms
PORT_WKDISC_E on connected ports.  Because usb_hcd_pci_probe() enables wake=
up
on the PCI xHCI controller by default, do_wakeup is true and
xhci_disable_hub_port_wake() leaves PORT_WKDISC_E set.

Cutting power to the USB3 SD card reader via SPWR(0) while PORT_WKDISC_E is
armed drops receiver termination and asserts PORT_CSC, which can trigger PM=
E#
and immediately wake the system from S3 or s2idle.

> @@ -895,6 +925,13 @@ static int xhci_pci_resume(struct usb_hcd *hcd, pm_m=
essage_t msg)
>  	if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
>  		xhci_pme_quirk(hcd);
> =20
> +	if (xhci->quirks & XHCI_APPLE_SDCARD_POWER) {
> +		/* Left powered across hibernation, power cycle it */
> +		if (power_lost)
> +			xhci_apple_sdcard_power(pdev, false);
> +		xhci_apple_sdcard_power(pdev, true);
> +	}
> +
>  	return xhci_resume(xhci, power_lost, is_auto_resume);
>  }

[Severity: Medium]
Should xhci_apple_sdcard_power(pdev, true) be skipped when SPWR(0) was not
called?

hcd_pci_runtime_resume() invokes xhci_pci_resume() with PM_EVENT_AUTO_RESUME
even though xhci_pci_suspend() skips SPWR(0) on runtime suspend.  Running
SPWR(1) unconditionally on every runtime resume adds unnecessary ACPICA AML
evaluation overhead and risks unintended firmware side effects on an already
powered reader.

Tracking whether SPWR(0) was called in xhci_pci_suspend() (in addition to
checking power_lost on hibernation restore) would keep suspend and resume
symmetric.

[Severity: Low]
Does power cycling the reader on hibernation restore need a discharge delay
between SPWR(0) and SPWR(1)?

Firmware normally separates SPWR(0) in _PS3 and SPWR(1) in _PS0 across the
full sleep duration, so SPWR may not enforce an internal AML delay across a=
ll
auto-detected Intel MacBooks.  Calling them back-to-back without a sleep may
not let the rail discharge below the reader's reset threshold, leaving it
wedged after restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219202346.2017=
6-1-oliver+list@schinagl.nl?part=3D1
