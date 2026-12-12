Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045561;
	b=wFlpfSaDqHFIk6meBYXuvTBiRFlGb0SSrrC9QwCNNhjv527XwJ8wYo6X6P/ylPDCWFvL
	 XKLtDXetu/upNg+RLArCPVsBWvxd/qvpewqR0J+DjNRuZiePNE+0GwoFYWRDpF7Yao2/4
	 MmODY6POFhaH+WH2sSF/2tm8Epf5kmow2lIp/KFve1dH1Bv3XWeL3FoE71O66DcUnT950
	 g16gPQVFXaiwZP0SMHInWaY1RPEFNCJxPBA2G8xRcdh5NR7cE+fj2fDNGyf+1grYFJ2Ra
	 LiYfPlktPuofDcW3TgcB0Lq1GwkayeCbFpoQfNApwIJ5tkU0OoCpX2tP2DHICoy4B2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zjjRCH9DrdvQ128dD+3LkrufQLFAirvVzY/M0XVelEA=;
	b=4JRRJpRlTTSz54vGwJzjem8Egvngm1YYwwEr8BS2Xs7BJR5l0rsjNWXsXJEbs/7BcPHG
	 8DCEVqwgLkxzX6nx8t7ATxYSnC7+IpUqjcMJqQDCUn5xMr5kYjN1Pe/KzcyUnydSRA+FL
	 0VDh5Jju782jKJ1Wd0yDju2HDNEEfNINhXQdW6+7QxoXeEkyYRvsNWGOs8BtEiqcwZuB9
	 T+Cn4lo4INcgdxpH5/TrXCuiBfWIOZ2M3M5ZiNHocKLV9+XLNzwUWwU7fK+Od555nYPCo
	 vK4VxhL5qP9C6mRxBzuJe7xgTX1Ym4k8iOab2jmoYPJ7HJl6OCWrXi4J3WMynXVIsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp7yoNk2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F51606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp7yoNk2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0EBC1F00936;
	Sat, 12 Dec 2026 03:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045561;
	bh=zjjRCH9DrdvQ128dD+3LkrufQLFAirvVzY/M0XVelEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tp7yoNk2+ULacpMkSuVYZ+tdGqxg9g7UzsPzkWt/sLorCAm/wcMXUel9fzEZ1D1Zx
	 /oNZVwtyCgjdBW/R9mYt6DTDAXKUYutUrk2cvGUkgW4Y35NtHGSYZ4oXBnlt4s9E6W
	 hSZ5PmafqIKkxOQvgci/xiGIT5k4M2qxs2rqgdX2zEwgzlQA35eYGdcMQA/YqSqhLy
	 EJAX56Vt+NkCX1inReGiJhdBnUsAAWN5FUf8CSp4a7hYwOgqQodIUCUR8+2eSX7y21
	 4uZjRqB346c9TkM8HH3MuV/xkHfM6VKlWKzl4H9H2aWqcowGi+yIgoI0HnzW3z+7++
	 Z/rzZiUfeiGmw==
Message-ID: <sashiko-outbox-264929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: dwc3: Sync xhci wakeup setting in pm_prepare()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thinh Nguyen" <Thinh.Nguyen@synopsys.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <06319dd1cd5a1b46b0421ccc4827dbbf6c941c47.1797044467.git.Thinh.Nguyen@synopsys.com>
References: <cover.1797044467.git.Thinh.Nguyen@synopsys.com>
 <06319dd1cd5a1b46b0421ccc4827dbbf6c941c47.1797044467.git.Thinh.Nguyen@synopsys.com>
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
Date: Sat, 12 Dec 2026 03:19:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: dwc3: unconditional device_set_wakeup_enable() in
  dwc3_pm_prepare()
- [Medium] usb: dwc3: race on dwc->xhci between dwc3_pm_prepare() and
  __dwc3_set_mode()
- [Low] usb: dwc3: missing Fixes trailer for commit f9aa41130ac6
--

commit 63275af8ad445b6f90a5221e217b380cbaaf24ad
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

> usb: dwc3: Sync xhci wakeup setting in pm_prepare()
>
> The xhci wakeup setting is only set once, when the xhci device is
> created. If the user later changes the sysdev's power/wakeup, xhci
> keeps the old setting.
>
> Sync it from the sysdev in pm_prepare() instead, which runs before the
> xhci device suspends.
>
> Reported-by: Peter Chen <peter.chen@oss.qualcomm.com>
> Closes: https://lore.kernel.org/linux-usb/awZoaJ6Wlfuxvuit@hu-petche-lv.q=
ualcomm.com/
> Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

[Severity: Low]
This fixes the one-time xhci wakeup setup from commit f9aa41130ac6
("usb: dwc3: Properly set system wakeup").  Should this include:

  Fixes: f9aa41130ac6 ("usb: dwc3: Properly set system wakeup")

> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 9fbdc6193e889..d52dd1b65ede7 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2930,6 +2930,11 @@ int dwc3_pm_prepare(struct dwc3 *dwc)
>  {
>  	struct device *dev =3D dwc->dev;
> =20
> +	/* Let xhci follow the controller's wakeup setting */
> +	if (dwc->current_dr_role =3D=3D DWC3_GCTL_PRTCAP_HOST && dwc->xhci)
> +		device_set_wakeup_enable(&dwc->xhci->dev,
> +					 device_may_wakeup(dwc->sysdev));
> +
>  	/*
>  	 * Indicate to the PM core that it may safely leave the device in
>  	 * runtime suspend if runtime-suspended already in device mode.

[Severity: Medium]
Does calling device_set_wakeup_enable() unconditionally here violate PM core
wakeup transition rules and stall every suspend with synchronize_srcu()?

dpm_prepare() runs serially while pm_sleep_transition_in_progress() is true.
When device_may_wakeup(dwc->sysdev) is true, device_wakeup_enable() logs a
suspicious-transition message and does not short-circuit if dev->power.wake=
up
is already attached.

Instead, it registers a duplicate wakeup_source (creating a transient sysfs
wakeup device while userspace is frozen), gets -EEXIST from
device_wakeup_attach(), and tears it down via wakeup_source_unregister() ->
wakeup_source_remove(), which blocks on synchronize_srcu(&wakeup_srcu).

In addition, ignoring the return value silently leaves xhci wakeup disabled
on -ENOMEM, and removing device_init_wakeup(&xhci->dev, true) from
dwc3_host_init() leaves xhci's power/wakeup reporting disabled until the
first suspend.

[Severity: Medium]
Can this dereference a freed dwc->xhci if a role switch runs concurrently?

During hibernation, hibernation_snapshot() runs dpm_prepare(PMSG_FREEZE)
before freeze_kernel_threads(), so system_freezable_wq is still active.
dwc3_pm_prepare() reads dwc->xhci without dwc->mutex or a device reference,
while __dwc3_set_mode() tears it down without device_lock(dwc->dev):

CPU0                                CPU1
dwc3_pm_prepare()                   __dwc3_set_mode() [system_freezable_wq]
  device_set_wakeup_enable(           mutex_lock(&dwc->mutex)
    &dwc->xhci->dev, ...)             dwc3_host_exit()
                                        platform_device_unregister(dwc->xhc=
i)
                                          ... -> platform_device_release()
                                        dwc->xhci =3D NULL
    dev->power.can_wakeup  <-- use-after-free

Because dwc->xhci is read twice without locking, clearing it between the
check and &dwc->xhci->dev can also cause a near-NULL pointer dereference.
If device_set_wakeup_enable() runs after device_pm_remove() during
device_del(), the newly attached wakeup_source is leaked permanently.

Holding dwc->mutex around the dwc->xhci access in dwc3_pm_prepare() would
serialize it with __dwc3_set_mode().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797044467.gi=
t.Thinh.Nguyen@synopsys.com?part=3D1
