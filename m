Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800433;
	b=mYJUP/my/4Q2QoQZBgJjRQuEOAvAQllAYgHj3PRfz1wPi1I+mesp2bwaNtMw0uJS8Mve
	 f/RRyhxvyHeMvsh+/HMEKgdmesAwV4gc2pPT5LJRYKsgck75KPb8dd/yI7nknAVtHpfip
	 MeJA3IOTkDhml+yU+eTg5H4y3FzhiDD6yWj/lobVGMQ3zh7013h+hn+nt7hx6g+NCwLi7
	 uQ03nuH5/8iu0jRRS44Ul3SUG5RVNeVWQhpRJMfKm7YSgJZDCu7LpnLURbegklR/duA0Q
	 MwQLuCp2YAPnUYtDsOvKFs4vnNACXgVcohdUcddycG2EVELJ6LJVMkK/UFsMmpabNew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800433;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2qPzCTpKf8Fa3XvY1UrK8hCpxnbRZmqjMiXmiZy1gtQ=;
	b=uT68KCGDONYFzR2JMWTq6zs8hjiBuk2csv6FOK0PCx3ymdbvmmy63mFBNpyMb9YNhG39
	 y31KKAN0OAMOHGfG9OUoDpXiyZS6X0rZaXp3zMm6BuB1WCqFSNdWATYNFr82mHNjeKJP1
	 UgeBUGDtutA4QGUJ9MdxWkK/yUM+/fHZl7O9hUJVaM8bbFuwlFPDQy37bMk5bsoh2okUd
	 Dng/IhQCsFECAq50+rSn9mQsbYAwxVIpjplKmmBUMK2E51Suw2/MILdfRy9ARSKdueKg+
	 ut9T2ikCPkn58QM0Qv0tvmILKRbOJS5sj0AbwuHQFyj+pwzOPL628/TfVx14bw0ceYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=seyARyoh;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EA2606A68F;
	Fri,  1 Jan 2027 10:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EA2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=seyARyoh
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 9BB7322E1AD4;
	Fri,  1 Jan 2027 11:47:11 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id E1xggoI2nJ-H; Fri,  1 Jan 2027 11:47:09 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id AEF7522E1ACD;
	Fri,  1 Jan 2027 11:47:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798800429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=feUvLcND957wLBkA7j3XwD5PsovGLKogJfYNKChwqoA=;
	b=seyARyohJSW/tAuxWYXJ/OZl0/MagrSZAEEZPYRKXLidk427eV1+GJ7Ilm3o5q8UG26Grs
	5VqNTifNE4Cs0PvFY7y5CQCCWtxUtv3N8fCvMMF3kHbmy0f8QCEUvzydlZm2dUdn0agG89
	glRnRGG49VyKhabEr05QLpkEZaojVYjTLGb8NWy/inS9Gd7dyJ8nXd+GAQ9DMzdrCTRFQa
	z0bvvUnGTcZ9BPEu2nOqTC3PtnTjKl1X+fLi1UmgrTbgQlmEqvEx9BVv6jNiAE3WfAWDU9
	gmU+wLs8B4a5k3Is5bM5KKzVt4pdhaVnu3jGpwcPOH9Eij5qXCGHwdpu/FZjSw==
From: Oliver Schinagl <oliver+list@schinagl.nl>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: oliver@schinagl.nl,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] usb: xhci-pci: Power off Apple SD card reader across system sleep
Date: Fri,  1 Jan 2027 11:46:59 +0100
Message-ID: <6d711c113bc1d138719bf2f70e86b1317a0d51b5.1798759649.git.oliver@schinagl.nl>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798759649.git.oliver@schinagl.nl>
References: <cover.1798759649.git.oliver@schinagl.nl>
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

Call SPWR(0) after the controller is suspended for system suspend and
for the hibernation poweroff phase, and SPWR(1) before it is resumed,
only if it was switched off. The reader then resumes normally. Runtime
suspend leaves the reader powered so card insertion is still detected,
and so does hibernation freeze, so the reader is not disturbed while
the image is created.

With wakeup enabled, the root hub arms wake on disconnect on connected
ports, and switching the reader off then wakes the system right away.
Clear wake on disconnect on built-in USB3 ports, those that ACPI _PLD
marks as not user visible, before suspending the controller. This also
covers a reader whose USB device was removed while the port is still
connected.

Restoring from hibernation has the same problem: the boot kernel leaves
the reader powered when it hands over, and it does not come back after
the restored kernel resets the controller. Power cycle it there. SPWR
only toggles a GPIO; an immediate off/on was enough in testing, a short
delay is added as a margin.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---
 drivers/usb/host/xhci-pci.c | 89 +++++++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci.h     |  3 ++
 2 files changed, 92 insertions(+)

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index d28be95..f50accd 100644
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
@@ -254,6 +256,63 @@ static int xhci_pci_reinit(struct xhci_hcd *xhci, st=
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
+		xhci_portsc_readl(rhub->ports[i]);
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
@@ -374,6 +433,11 @@ static void xhci_pci_quirks(struct device *dev, stru=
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
@@ -870,8 +934,13 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, pm_=
message_t msg,
 {
 	struct xhci_hcd	*xhci =3D hcd_to_xhci(hcd);
 	struct pci_dev		*pdev =3D to_pci_dev(hcd->self.controller);
+	bool			sdcard_off;
 	int			ret;
=20
+	/* Runtime suspend and freeze leave the reader powered */
+	sdcard_off =3D (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
+		     msg.event =3D=3D PM_EVENT_SUSPEND;
+
 	/*
 	 * Systems with the TI redriver that loses port status change events
 	 * need to have the registers polled during D3, so avoid D3cold.
@@ -895,6 +964,9 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, pm_m=
essage_t msg,
 	if (xhci->quirks & XHCI_DISABLE_SPARSE)
 		xhci_sparse_control_quirk(hcd);
=20
+	if (sdcard_off && HCD_HW_ACCESSIBLE(hcd))
+		xhci_apple_sdcard_disable_wake(xhci, pdev);
+
 	ret =3D xhci_suspend(xhci, do_wakeup);
=20
 	/* synchronize irq when using MSI-X */
@@ -903,6 +975,11 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, pm_=
message_t msg,
 	if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
 		xhci_ssic_port_unused_quirk(hcd, false);
=20
+	if (!ret && sdcard_off) {
+		xhci_apple_sdcard_power(pdev, false);
+		xhci->apple_sdcard_off =3D true;
+	}
+
 	return ret;
 }
=20
@@ -942,6 +1019,18 @@ static int xhci_pci_resume(struct usb_hcd *hcd, pm_=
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
+		if (power_lost || xhci->apple_sdcard_off) {
+			xhci_apple_sdcard_power(pdev, true);
+			xhci->apple_sdcard_off =3D false;
+		}
+	}
+
 	return xhci_resume(xhci, power_lost, is_auto_resume);
 }
=20
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 09fb487..810ac0c 100644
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
+	bool			apple_sdcard_off;
 	/* cached extended protocol port capabilities */
 	struct xhci_port_cap	*port_caps;
 	unsigned int		num_port_caps;
--=20
2.98.0

