Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632631;
	b=OeQfk3r/mwQnzVkWEZARN0XAxEMCmgwMXLy+VSkC6NIeDLHCdWZjZ9I6iQunfTsor4Ux
	 e6WM8HlVnooiTeNnVZWVLu3rf0rSik6kDxJJt8MuScZTFU/TIMGxo5dBprhS3Vu8M9nAk
	 MYFbuOrgTXcDMYSFLbxMCGXqYcdtgG7nS29Qpj7O5csp45Cb5BT1nXzmXIqIWYGqQ/+fH
	 QGUCdnRILqaq/LTX35JTtrmHuw9cYxK5xkTvpBru0NNPuKsysVg2pdFF4fI2c0Nd1jyZT
	 3rXRfYGMXKGnEj+W2PgqMK/V3mPIIdaFMSgcNrp/nRUyi5GNExVjzgMAc8v8VKvKwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fBqcb3mrpbBRU4tDZirH2VYS7uja9kZY3X9TOTDgsQQ=;
	b=tjIBmpKTVlqzt3u9R2Tl/ZL8ZvZ0Cuko2VIQ0GJ1xHJkiK3UApvJ43kkET4p2Jh9N3In
	 d5djkIJBpgo6k34zams7x952PZEz9x/byoptT68aWC2gcraSpbQgi6Yz2fGC2rx+IBJlZ
	 d4ByFjnY+iOTJAn/KHFkpHGMJOFbCX8ixa8jdo/fejMUvi8jiCiRKt89PdHKbMvq//yMo
	 Ny91SNiOkyM1j4yaXU9VzHeYvve90d5TlXIjUlfaMHndFO1FwmSdA7Gvj3vYOlv1QhKXq
	 akqVdZ5qT3/N1ToxVewycplqZS6quvwblZ8T1W/Gwd2X4aOR1DjOGDcZa/NhDkipozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE0+Zysn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AB0606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 12:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gE0+Zysn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337EA1F000D9;
	Wed, 30 Dec 2026 12:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632631;
	bh=fBqcb3mrpbBRU4tDZirH2VYS7uja9kZY3X9TOTDgsQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gE0+ZysnzCDHVW8NU953hxUne1yLZ8vKPtANFe30MJ1F22A7+C6bQ3HCPWbT2wWG2
	 BzjkGSaacAndclT5HbHa8zLnoLciOIGaX++j0v5t1enPUIY7jsHkEvoGsMBL/qEof/
	 KdKlwU96mPtNQF2mT76qfWFOuzW5UT7BcbIz77shOtw/2MafYGKrWwMlVpe14F662B
	 wCFroUB3BTLqkYDbqziisS643+tFfrZ4CpM3hxTZrK2GG9vv/IHxYdJZ/w25AfChT5
	 fy8rPkf1sPPuci625Bv3ZUoCfFJXa44LdtPKybXFYcE9b43F7WYp7BMqv9AmaULsVy
	 GPJzJFsik621w==
Message-ID: <sashiko-outbox-292778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across
 system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230115558.28863-1-oliver+list@schinagl.nl>
References: <20261219202346.20176-1-oliver+list@schinagl.nl>
 <20261230115558.28863-1-oliver+list@schinagl.nl>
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
Date: Wed, 30 Dec 2026 12:10:30 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] usb: xhci-pci: CONFIG_PM=3Dn build failure in
  xhci_pci_suspend()
- [Medium] usb: xhci-pci: PORTSC MMIO write after xhci_suspend() and
  CMD_CSS
- [Medium] usb: xhci-pci: powering off SD reader during hibernation
  freeze breaks thaw
- [Low] usb: xhci-pci: missing SPWR off-time delay on wakeup-race
  rollback
- [Low] usb: xhci-pci: missing PCI MMIO readback flush after PORTSC
  write before SPWR(0)
- [Low] usb: xhci-pci: data race on shared bitfield word in
  xhci_pci_resume()
--

commit e91f5b494766292239a70f7643e3aa2dc66ad60c
Author: Oliver Schinagl <oliver@schinagl.nl>

usb: xhci-pci: Power off Apple SD card reader across system sleep

This commit powers off the internal USB3 SD card reader on Intel-based
Apple machines via the ACPI SPWR method during system sleep and restores
power on resume (power cycling it on hibernation restore), after clearing
wake on disconnect on internal USB3 ports.

> diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
> index bd31cb9b070f1..2735703537403 100644
> --- a/drivers/usb/host/xhci-pci.c
> +++ b/drivers/usb/host/xhci-pci.c

[ ... ]

> @@ -254,6 +256,62 @@ static int xhci_pci_reinit(struct xhci_hcd *xhci, st=
ruct pci_dev *pdev)
>  	return 0;
>  }
> =20

[ ... ]

> +		spin_lock_irqsave(&xhci->lock, flags);
> +		portsc =3D xhci_portsc_readl(rhub->ports[i]);
> +		portsc =3D xhci_port_state_to_neutral(portsc);
> +		portsc &=3D ~PORT_WKDISC_E;
> +		xhci_portsc_writel(rhub->ports[i], portsc);
> +		spin_unlock_irqrestore(&xhci->lock, flags);
> +	}
> +}

[Severity: Low]
Should xhci_portsc_writel() be followed by a readback to flush the posted
PCI MMIO write before SPWR(0) cuts power?

PCI MMIO writes are not ordered relative to accesses targeting another
device such as the PCH GPIO toggled by SPWR(0).  If the write clearing
PORT_WKDISC_E has not reached the controller before power is removed, the
disconnect could still trigger a wake event and abort system sleep.
Other quirks in this file (xhci_ssic_port_unused_quirk() and
xhci_pme_quirk()) issue a readl() after writel() to flush the write.

[ ... ]

> @@ -902,6 +965,14 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, boo=
l do_wakeup)
>  	if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
>  		xhci_ssic_port_unused_quirk(hcd, false);
> =20
> +	/* Runtime suspend leaves the reader powered for card detection */
> +	if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
> +	    pdev->dev.power.runtime_status !=3D RPM_SUSPENDING) {

[Severity: Medium]
Does reading pdev->dev.power.runtime_status break builds with CONFIG_PM=3Dn?

xhci_pci_init() wires up xhci_pci_suspend() via pm_ptr(), so its body is
still compiled when CONFIG_PM is disabled, while struct dev_pm_info only
declares runtime_status under CONFIG_PM.  Reading runtime_status also
reaches into PM-core internal state when suspend_common() in
drivers/usb/core/hcd-pci.c already knows the transition type via
PMSG_IS_AUTO(msg); passing the pm_message_t or an auto-suspend flag into
pci_suspend() would avoid both issues.

> +		xhci_apple_sdcard_disable_wake(xhci, pdev);

[Severity: Medium]
Is it safe to write PORTSC here after xhci_suspend() has already run?

xhci_suspend() clears HCD_FLAG_HW_ACCESSIBLE, halts the controller, saves
registers, and executes CMD_CSS, so clearing PORT_WKDISC_E afterward
modifies operational registers after Controller Save State has already
completed with PORT_WKDISC_E set.  xhci_suspend() also returns 0 early
when !hcd->state or !HCD_HW_ACCESSIBLE(hcd), in which case this path
still performs PORTSC MMIO reads and writes.  Because
xhci_disable_hub_port_wake() never enables PORT_WKDISC_E, clearing it
before xhci_suspend() while the controller is accessible avoids both
problems.

> +		xhci_apple_sdcard_power(pdev, false);
> +		xhci->apple_sdcard_off =3D 1;
> +	}

[Severity: Medium]
Can powering off the reader during hibernation freeze break thaw?

hcd_pci_freeze() routes PMSG_FREEZE through suspend_common() into
xhci_pci_suspend() while runtime_status is RPM_ACTIVE, so SPWR(0) runs
before the hibernation image is created.  On thaw, check_port_resume_type()
sees the port is no longer enabled and, when USB persist is disabled,
returns -ENODEV and logically disconnects the reader before the image is
written; even with persist enabled, it forces an unnecessary reset-resume.

[ ... ]

> @@ -941,6 +1012,17 @@ static int xhci_pci_resume(struct usb_hcd *hcd, pm_=
message_t msg)
>  	if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
>  		xhci_pme_quirk(hcd);
> =20
> +	if (xhci->quirks & XHCI_APPLE_SDCARD_POWER) {
> +		/* Left powered by the boot kernel: power cycle the reader */
> +		if (power_lost) {
> +			xhci_apple_sdcard_power(pdev, false);
> +			msleep(50);
> +		}
> +		if (power_lost || xhci->apple_sdcard_off)
> +			xhci_apple_sdcard_power(pdev, true);

[Severity: Low]
What happens if a wakeup races with xhci_pci_suspend() during system
sleep?

When HCD_WAKEUP_PENDING is set after pci_suspend() returns 0,
suspend_common() immediately calls xhci_pci_resume() with msg set to
PMSG_SUSPEND.  Because power_lost is false, the 50 ms delay is skipped
while apple_sdcard_off is set, toggling SPWR(1) immediately after
SPWR(0) with no off-time discharge margin.

> +		xhci->apple_sdcard_off =3D 0;
> +	}

[Severity: Low]
Can this unconditional write to apple_sdcard_off data-race with readers
of sibling bitfields in struct xhci_hcd?

apple_sdcard_off shares an unsigned bitfield storage unit with
hw_lpm_support.  On runtime resume, userspace is not frozen and this
line performs an unlocked read-modify-write of that word even when
apple_sdcard_off is already 0, which can race with a root sysfs write to
power/usb2_hardware_lpm reading hw_lpm_support before taking xhci->lock:

CPU0                                 CPU1
hcd_pci_runtime_resume()             usb2_hardware_lpm_store()
  xhci_pci_resume(...,                 usb_enable_usb2_hardware_lpm()
                  PMSG_AUTO_RESUME)      xhci_set_usb2_hardware_lpm()
    xhci->apple_sdcard_off =3D 0;            if (!xhci->hw_lpm_support)
      <-- data race on shared bitfield word

Only clearing apple_sdcard_off when it is set, or making it a separate
bool field, avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230115558.2886=
3-1-oliver+list@schinagl.nl?part=3D1
