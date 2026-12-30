Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636723;
	b=zMAQaJbai6cT2bT/xHIFj5v0XF8I/bD95ifrDfr12QPqA/HwUSFIEPWt7dS8JBDDmUvB
	 TYzD65aJSk9ltbBPiqjgDJKyNu6Hy8H9BL//WheESdvvTjhGceEEHo9zU7e5bzV4RRCkP
	 ulycbKYP+PAKukxR84tuX372xPQQw0jMfyvbetZ/sgBDDZB7xHmZWeDRA8uUA97HrLQys
	 nexNqGz03VYxchbb/ZSbx/pBUSIIirikaPdH268evcvt2Gn+cvqnw3Bb9zlp4hvgelRKY
	 Mh1eij9oFUFI8Ot3xhDi9HVMuRSdYZB7CBWBFXgKTYUVTVub75Of4c3s6Klprnupr0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636723;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WPm0cABESL3FGqd+tNKoqVaxpUDyFOKhQF7w1yn5TU=;
	b=aDIlyzdmJdM0WbaV77lyk3lRGfusjz7k8XrRwlYlNNqmrKjLWigy6K7QREDDof95Pt+W
	 ZyicCU/3GFLyEdj1YrXgUmaHdsLh2CduaYsDDAI3PXTMOyofELXgka9XneHZONXWSc4He
	 twReWxBEi8ZJ/CgdYNWQCvbXGowKvZGzvW5/IUunoWkqyLBPePu0vHE9ZIxE3ej2raqh2
	 aQchDnqboNb1FoI9+9FpJMvB/wsZ8BE+uoc5ncPAsafWDyPUq6U7qHldSPY4Nhtf9QZNW
	 3XDomDK9jUOnGIjk/NZN7lB/8vRXmSsYMDktoszwY34V0dGmVyRU/sKgRznCuvwbNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=iCWoM4An;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67CB606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 13:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=iCWoM4An
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 6DE4B22DFC0C;
	Wed, 30 Dec 2026 14:18:38 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id nwFzB-LEx95Y; Wed, 30 Dec 2026 14:18:37 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id B971622DFC09;
	Wed, 30 Dec 2026 14:18:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798636717;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NGHU1AbOYF9MNxFKZMHhOvSREPGgd9Fk1L9xcOPuBpQ=;
	b=iCWoM4AnjKY5bRHmZt89hj4WGYhvER1KAefh+qic/lrAHCOrA7eM/5peWzQHpdI7ZUV6Sw
	1kQnMDDtX0HJ73T+HW2ZkzTB8jg7csHlZ2NbgB/TOahqjGAex05ilpa+WNEjPcrwpIeYwm
	55PIhNsI4M+NqvcCl0VtXndgRRf0U0P32X3o9gaa7K45E41jNmnbW+QR7B49KEFdrSn2FE
	LmN/zkblO4pLOakwWUCvtG+O8a0a1kxfZlnZ/24rI6i949LzMGEm0Q8KVx/+ueN7uG2DkY
	klbjS9REU4hqA/m966nf6QywqkOcXJdbPr7A8dmY/cqH9Wj7A42AA6xlK9HVMw==
From: Oliver Schinagl <oliver+list@schinagl.nl>
To: sashiko-bot@kernel.org
Cc: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	oliver@schinagl.nl
Subject: Re: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across system sleep
Date: Wed, 30 Dec 2026 14:18:32 +0100
Message-ID: <20261230131832.52660-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-292778@kernel.org>
References: <sashiko-outbox-292778@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the review. Most of these are valid, two of them are bugs
introduced in v2, so please don't pick up v2 as is.

On Wed, Dec 30, 2026 at 12:10:30 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does reading pdev->dev.power.runtime_status break builds with CONFIG_PM=
=3Dn?

Yes. runtime_status only exists with CONFIG_PM, and xhci_pci_suspend()
is still compiled without it. I only built with CONFIG_PM=3Dy.

> [Severity: Medium]
> Is it safe to write PORTSC here after xhci_suspend() has already run?

No. v3 clears wake on disconnect before xhci_suspend(), and only if the
controller is still accessible.

> [Severity: Medium]
> Can powering off the reader during hibernation freeze break thaw?

Yes. v2 powered the reader off in the freeze phase as well, which v1
did not do, and it isn't needed: restore power cycles the reader
anyway. v3 leaves it powered during freeze.

> [Severity: Low]
> What happens if a wakeup races with xhci_pci_suspend() during system
> sleep?

SPWR(0) followed straight by SPWR(1) is fine on this machine: an
immediate off/on recovered the reader every time I tried. The 50 ms on
hibernation restore is only a margin. I'd rather not add a delay to
this path without a machine that needs it.

> [Severity: Low]
> Should xhci_portsc_writel() be followed by a readback to flush the post=
ed
> PCI MMIO write before SPWR(0) cuts power?

Yes, added in v3.

> [Severity: Low]
> Can this unconditional write to apple_sdcard_off data-race with readers
> of sibling bitfields in struct xhci_hcd?

Yes. v3 makes it a separate bool and only clears it when it is set.

Mathias, Greg: the first and third point come from the same thing, and
I'd like your opinion before sending v3, as the fix is bigger than this
patch. pci_suspend() can't tell system suspend, hibernation freeze and
runtime suspend apart, because it only gets do_wakeup, while
pci_resume() already gets the pm_message_t. v2 worked around that by
looking at runtime_status, which is what broke.

What I'm testing now is a two patch series. The first patch passes the
message to pci_suspend() as well:

  include/linux/usb/hcd.h:
  -	int	(*pci_suspend)(struct usb_hcd *hcd, bool do_wakeup);
  +	int	(*pci_suspend)(struct usb_hcd *hcd, pm_message_t msg,
  +			       bool do_wakeup);

  drivers/usb/core/hcd-pci.c, suspend_common():
  -		retval =3D hcd->driver->pci_suspend(hcd, do_wakeup);
  +		retval =3D hcd->driver->pci_suspend(hcd, msg, do_wakeup);

uhci-pci and xhci-pci only change their signature. ehci-pci and
ohci-pci share ehci_suspend() and ohci_suspend() with about twenty
platform drivers, so rather than touching those they get small
wrappers, like the existing ehci_pci_resume() and ohci_pci_resume():

  static int ehci_pci_suspend(struct usb_hcd *hcd, pm_message_t msg,
  			    bool do_wakeup)
  {
  	return ehci_suspend(hcd, do_wakeup);
  }

That's 6 files and about 25 lines, with no functional change. The
SD card reader patch then only needs:

  sdcard_off =3D (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
  	     msg.event =3D=3D PM_EVENT_SUSPEND;

  if (sdcard_off && HCD_HW_ACCESSIBLE(hcd))
  	xhci_apple_sdcard_disable_wake(xhci, pdev);

  ret =3D xhci_suspend(xhci, do_wakeup);
  ...
  if (!ret && sdcard_off) {
  	xhci_apple_sdcard_power(pdev, false);
  	xhci->apple_sdcard_off =3D true;
  }

PM_EVENT_SUSPEND covers system suspend and the hibernation poweroff
phase, not freeze or runtime suspend (PM_EVENT_AUTO_SUSPEND).

The alternative is to keep everything in xhci-pci.c and wrap the
runtime_status check in a CONFIG_PM helper. That fixes the build, but
it still looks at PM core internals and doesn't fix the freeze case.

Is the hcd-pci change acceptable, or would you rather see this solved
differently?

Olliver
