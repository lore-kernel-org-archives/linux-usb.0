Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631767;
	b=dGj535uTSqbPUR0VH0gpAw/3i7qxY9Vbpm56LkmZXcoi5/W7w4PyRFoEVB39IWZzwq46
	 WMKtdDOqvBG5qy293fZW7n0c71AsPn/r5/4bGwHAkvejs9k2HDjyXUwmWLpfHhtPYAZXA
	 LXdU9TTggoVI3ig18TsHt2mrYV42NEehO1c0SlYVtV5+OUUS4H1KnqTzbWHNBPKsKZLWr
	 UNFiKgDuI0GNGpw07L5kK2shHLJWWBFTBuFjjnh2wZASjJp4nG5Qwk/ONin7bxMYz9LDy
	 yhbpN7gwEJYYvTATkmR7kk6CL5CDlHOTTUlFN89rQwOWWkQu8a+c8n3GdNWil6H3/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631767;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fLdudbyZXErduNm/JMrI1RBWb3RDTFipEYAimPlnq74=;
	b=bVkPgNTCtPrlc9EEPWwgNPXlYWtEdRrt2U6/wUd418j83oHehbdt5aSzbNFMGy5fiKHN
	 vBmEuh1NXBofhIlFdo5EktemIPKUcYUHrT/f6YMEKqFvFr8b5rR05/pOQTG6diKHf7y87
	 qxyXVmER4EI6/S7KmUM3QRpzwzeO+re0SSW9KbegdjtiO+bPgUU3IxwhPnYb3+o7pkCIl
	 wKLG46OHEBZ20e4BmndrdQ3qgHhAot9D4SVoHqUgQfu9d19l7EPSCBLZpiRWW3jKkPBTy
	 kVzpyMz9w70/FEon0j0a4TDjVS5Bx1SAIfd+CqkMOvA+Js/e+ifVHzNJyce6W6nIWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=LX0rE6iu;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57599606A31F;
	Wed, 30 Dec 2026 11:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57599606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=LX0rE6iu
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 8F4A422DFA59;
	Wed, 30 Dec 2026 12:56:04 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id 5wny2puxsVu7; Wed, 30 Dec 2026 12:56:02 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 60BD722DFA56;
	Wed, 30 Dec 2026 12:56:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798631762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lPGU2CC6UXVE4FlJWAxqQQe9Rbu6l+9mD+d4SnQ80j8=;
	b=LX0rE6iufDrg8ALXyA1Tqp7Hbj+natz2n6QSLmv+V32oRA+4c9cfw6sgVOIh5xC+JPwsEU
	WPhKQgRtMEseqHm8nyqTu4pK6H3fbY8A5MqJLiz+bVy37t3O22qJOnJl0FR98GXEmfv7zs
	jQcG64bw+prYJhbtLh/tY3tm25MdblJX69slM/HfoWeS9qBjugfJPu9PfJ0LpZUTiIaxts
	oy0/mNrw4Lx5yjFG66teTEk5iPQVBGuz5YdBbTVRQzwLWOrW6ESCJ5vmrgJ8+km0MIYtzc
	4ylDu4EiLpzF/1GR77BAf+2K2WsD59vBq3axUpqQMOy2719MpwP5Xi+9nQ529A==
From: Olliver Schinagl <oliver+list@schinagl.nl>
To: Olliver Schinagl <oliver@schinagl.nl>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: xhci-pci: Power off Apple SD card reader across system sleep
Date: Wed, 30 Dec 2026 12:55:58 +0100
Message-ID: <20261230115558.28863-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261219202346.20176-1-oliver+list@schinagl.nl>
References: <20261219202346.20176-1-oliver+list@schinagl.nl>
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

From: Oliver Schinagl <oliver@schinagl.nl>

The internal USB3 SD card reader (05ac:8406) of Broadwell-era MacBooks
(tested on a MacBookPro12,1) does not survive S3 if it stays powered:
its root port enters Compliance Mode on resume, a warm reset retrains
it back into Compliance, and the reader is gone until a power cycle.

The firmware switches the reader's power through the vendor ACPI
method SPWR on the xHCI device, but only calls it from _PS3/_PS0 when
_OSI("Darwin") is false. Linux answers _OSI("Darwin") on all Apple
hardware, so the reader is never powered off.

Call SPWR(0) after the controller is suspended for system sleep,
including the hibernation freeze and poweroff phases, and SPWR(1)
only if it was switched off, before the controller is resumed. The
reader then resumes normally. Runtime suspend leaves the reader powered
so card insertion is still detected.

With wakeup enabled, the root hub arms wake on disconnect on connected
ports, and switching the reader off then wakes the system right away.
Clear wake on disconnect on built-in USB3 ports, those that ACPI _PLD
marks as not user visible, before switching it off. This also covers a
reader whose USB device was removed while the port is still connected.

Restoring from hibernation has the same problem: the boot kernel leaves
the reader powered when it hands over, and it does not come back after
the restored kernel resets the controller. Power cycle it there. SPWR
only toggles a GPIO; an immediate off/on was enough in testing, a short
delay is added as a margin.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---
Changes in v2:
- Power the reader off for every system sleep transition except runtime
  suspend, instead of checking pm_suspend_in_progress(), which could
  race with a runtime suspend.
- Only power the reader back on if it was powered off, except on
  hibernation restore, where it is always power cycled.
- Wait 50 ms between power off and on when power cycling.
- Clear wake on disconnect on built-in USB3 ports before powering the
  reader off, so it does not wake the system.
- Link to v1: https://lore.kernel.org/linux-usb/20261219202346.20176-1-ol=
iver+list@schinagl.nl/

For years I was frustrated having to power cycle my MacBook just to get
the card reader working again. With the help of an AI assistant I was
finally able to fix this annoyance. The AI assistant fixed it in about
10 minutes, and in about two days we got further than I would have in
weeks of research on my own.

I've tested this with various combinations of suspend and hibernate,
with and without an SD card inserted, and all was well. I haven't tested
it yet on other MacBooks that suffer from the same, but from what I
gather this should be more or less auto-detected.

If there's anything else that needs doing, please keep me in CC as I
don't follow the mailing lists.

Olliver

 drivers/usb/host/xhci-pci.c | 82 +++++++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci.h     |  3 ++
 2 files changed, 85 insertions(+)

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index bd31cb9..4511f07 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -12,9 +12,11 @@
 #include <linux/slab.h>
 #include <linux/module.h>
 #include <linux/acpi.h>
+#include <linux/delay.h>
 #include <linux/reset.h>
 #include <linux/suspend.h>
 #include <linux/bitfield.h>
+#include <linux/platform_data/x86/apple.h>
=20
 #include "xhci.h"
 #include "xhci-trace.h"
@@ -254,6 +256,62 @@ static int xhci_pci_reinit(struct xhci_hcd *xhci, st=
ruct pci_dev *pdev)
 	return 0;
 }
=20
+#ifdef CONFIG_ACPI
+static bool xhci_apple_has_sdcard_power(struct pci_dev *pdev)
+{
+	return acpi_has_method(ACPI_HANDLE(&pdev->dev), "SPWR");
+}
+
+static void xhci_apple_sdcard_power(struct pci_dev *pdev, bool on)
+{
+	acpi_status status;
+
+	status =3D acpi_execute_simple_method(ACPI_HANDLE(&pdev->dev), "SPWR", =
on);
+	if (ACPI_FAILURE(status))
+		dev_warn(&pdev->dev, "failed to switch SD card reader %s\n",
+			 on ? "on" : "off");
+}
+
+/* Powering off the SD card reader triggers wake on disconnect */
+static void xhci_apple_sdcard_disable_wake(struct xhci_hcd *xhci,
+					   struct pci_dev *pdev)
+{
+	struct xhci_hub *rhub =3D &xhci->usb3_rhub;
+	struct acpi_device *rh, *adev;
+	struct acpi_pld_info *pld;
+	unsigned long flags;
+	bool visible;
+	u32 portsc;
+
+	rh =3D acpi_find_child_device(ACPI_COMPANION(&pdev->dev), 0, false);
+	if (!rh)
+		return;
+
+	for (int i =3D 0; i < rhub->num_ports; i++) {
+		adev =3D acpi_find_child_by_adr(rh, rhub->ports[i]->hw_portnum + 1);
+		if (!adev ||
+		    !acpi_get_physical_device_location(adev->handle, &pld))
+			continue;
+		visible =3D pld->user_visible;
+		ACPI_FREE(pld);
+		if (visible)
+			continue;
+
+		spin_lock_irqsave(&xhci->lock, flags);
+		portsc =3D xhci_portsc_readl(rhub->ports[i]);
+		portsc =3D xhci_port_state_to_neutral(portsc);
+		portsc &=3D ~PORT_WKDISC_E;
+		xhci_portsc_writel(rhub->ports[i], portsc);
+		spin_unlock_irqrestore(&xhci->lock, flags);
+	}
+}
+#else
+static inline bool xhci_apple_has_sdcard_power(struct pci_dev *pdev) { r=
eturn false; }
+static inline void xhci_apple_sdcard_power(struct pci_dev *pdev, bool on=
) { }
+static inline void xhci_apple_sdcard_disable_wake(struct xhci_hcd *xhci,
+						  struct pci_dev *pdev) { }
+#endif
+
 static void xhci_pci_quirks(struct device *dev, struct xhci_hcd *xhci)
 {
 	struct pci_dev                  *pdev =3D to_pci_dev(dev);
@@ -374,6 +432,11 @@ static void xhci_pci_quirks(struct device *dev, stru=
ct xhci_hcd *xhci)
 		xhci->quirks |=3D XHCI_SPURIOUS_REBOOT;
 		xhci->quirks |=3D XHCI_SPURIOUS_WAKEUP;
 	}
+	/* Apple internal SD card reader hangs if left powered across S3 */
+	if (pdev->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
+	    x86_apple_machine &&
+	    xhci_apple_has_sdcard_power(pdev))
+		xhci->quirks |=3D XHCI_APPLE_SDCARD_POWER;
 	if (pdev->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
 		(pdev->device =3D=3D PCI_DEVICE_ID_INTEL_SUNRISEPOINT_LP_XHCI ||
 		 pdev->device =3D=3D PCI_DEVICE_ID_INTEL_SUNRISEPOINT_H_XHCI ||
@@ -902,6 +965,14 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, boo=
l do_wakeup)
 	if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
 		xhci_ssic_port_unused_quirk(hcd, false);
=20
+	/* Runtime suspend leaves the reader powered for card detection */
+	if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
+	    pdev->dev.power.runtime_status !=3D RPM_SUSPENDING) {
+		xhci_apple_sdcard_disable_wake(xhci, pdev);
+		xhci_apple_sdcard_power(pdev, false);
+		xhci->apple_sdcard_off =3D 1;
+	}
+
 	return ret;
 }
=20
@@ -941,6 +1012,17 @@ static int xhci_pci_resume(struct usb_hcd *hcd, pm_=
message_t msg)
 	if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
 		xhci_pme_quirk(hcd);
=20
+	if (xhci->quirks & XHCI_APPLE_SDCARD_POWER) {
+		/* Left powered by the boot kernel: power cycle the reader */
+		if (power_lost) {
+			xhci_apple_sdcard_power(pdev, false);
+			msleep(50);
+		}
+		if (power_lost || xhci->apple_sdcard_off)
+			xhci_apple_sdcard_power(pdev, true);
+		xhci->apple_sdcard_off =3D 0;
+	}
+
 	return xhci_resume(xhci, power_lost, is_auto_resume);
 }
=20
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 09fb487..20acede 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1652,6 +1652,7 @@ struct xhci_hcd {
 #define XHCI_CDNS_SCTX_QUIRK	BIT_ULL(48)
 #define XHCI_ETRON_HOST	BIT_ULL(49)
 #define XHCI_LIMIT_ENDPOINT_INTERVAL_9 BIT_ULL(50)
+#define XHCI_APPLE_SDCARD_POWER	BIT_ULL(51)
=20
 	unsigned int		num_active_eps;
 	unsigned int		limit_active_eps;
@@ -1665,6 +1666,8 @@ struct xhci_hcd {
 	/* Indicates that omitting hcd is supported if root hub has no ports */
 	unsigned		allow_single_roothub:1;
 	unsigned		portsc_tunnel_reporting:1;
+	/* Apple SD card reader powered off by xhci_pci_suspend() */
+	unsigned		apple_sdcard_off:1;
 	/* cached extended protocol port capabilities */
 	struct xhci_port_cap	*port_caps;
 	unsigned int		num_port_caps;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
--=20
2.98.0
