Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711848;
	b=tLdWJNwQ5oxcumeJIE2gZSCPVdyCzp3UzKZo3G0NZVgudRP5vK9nExL7i3u+yQLQwBnS
	 8fa/59OlLHJ9GZv42IFCp3QLdcP/WnXo1E7vzmzpf/fwvxF/OHbbERC1eEcEZtHA8NQv/
	 MYwsi3bcn4OqCgBxswVTPLAbOynm4cfMIf5uX9tqeV9E71B9+V1IsICi6c9SFv8CAyDZ1
	 f+CPmisKa6N/MUUrSXETEIGowvP+/Q2mxzRor+2uAZaCOn0Cmh4bwPAzLVOUk7cE6mD1p
	 2CSUZGVQ35DlKEd6mrnm+GyCP1LUSqrDA0PQIBCY9SOSFWtttxvBAZG0W54eSu9z+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711848;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXOcOe6DSqDS+XnEiJ5rOmjgXdLKoeBpUdNLUxzpTm4=;
	b=TAJz78hpUDjycyedj6bX/Lz3626o8zcrMBupFwxdRZyu3txa/ivDymemaxDrO+1tLiAY
	 l8zgXatMMTfTn1+LEqU5Tuc4paWtkZo5Flz3MjNtEmPqELys4uWDSrOzNxZvuWTiKS0wx
	 lzE3T47jCB24l9dPRmv7svWdI5DdKvozHnvXypNjmmL+zABqJpj8fM6YNcV6NnLla2B/f
	 FWAE3UklwQ3NjnONtW9AT5OfN/zZIDiYE9jHgQe8odxWkj3u0SD+gGVgHhU7yPPOQ7+UU
	 WPfYvsI6TgfIDBe2CX8XN9YiwXsTQRuPdKNGc+w/2Lk1RCGfvBLMn9BPfThf97vFu+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=tX38N0Hz;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E4A606A32F;
	Sat, 19 Dec 2026 20:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=tX38N0Hz
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 0B3CA22D4A80;
	Sat, 19 Dec 2026 21:23:58 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id bHUW4J22B5FU; Sat, 19 Dec 2026 21:23:56 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id 63F0022D4A7A;
	Sat, 19 Dec 2026 21:23:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1797711836;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BVZEwwf77FYKmJBwHA7+vrURd97WQZYCEb/pDgj9POo=;
	b=tX38N0Hzi15ZRqDEqWoD+sW+m07M0nMydEe9fJtVGz4Aj2xINgSvoHQCLFTGKpkM/Uas4A
	HL231/1tRWnGMw0IJ9DEQHI/PbwhdG5L4D87aOYWC7TtooMjgAJhGHKt30pXXLCvJ5U5O2
	7kFhCiCHy2kNBAw6lFbRyCDYDl7g1aNXJ0v+XraodzrTmX2I+lCNW+7QbpU1U+v35PHoIj
	bd8ZH1dDXiyP/0SSJVM1gguofWyGfdjHHIGxHm5C5t6kMUkLr7E6bB5jSD2Z3jJOL0elMW
	nPwC/CnBAKrFIosHO0X5JO2AIPDjO1YsgoXqUTgLPSEszyWo/lObxRGMjQ9oGg==
From: Olliver Schinagl <oliver+list@schinagl.nl>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Schinagl <oliver@schinagl.nl>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: xhci-pci: Power off Apple SD card reader across system sleep
Date: Sat, 19 Dec 2026 21:23:33 +0100
Message-ID: <20261219202346.20176-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.56.1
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

Call SPWR(0) after the controller is suspended for system sleep, and
SPWR(1) before it is resumed. The reader then resumes normally.

Restoring from hibernation has the same problem: the boot kernel leaves
the reader powered when it hands over, and it does not come back after
the restored kernel resets the controller. Power cycle it there.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---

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

 drivers/usb/host/xhci-pci.c | 37 +++++++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci.h     |  1 +
 2 files changed, 38 insertions(+)

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index e278db9..9684165 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -15,6 +15,7 @@
 #include <linux/reset.h>
 #include <linux/suspend.h>
 #include <linux/bitfield.h>
+#include <linux/platform_data/x86/apple.h>

 #include "xhci.h"
 #include "xhci-trace.h"
@@ -252,6 +253,26 @@ static int xhci_pci_reinit(struct xhci_hcd *xhci, st=
ruct pci_dev *pdev)
 	return 0;
 }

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
+#else
+static inline bool xhci_apple_has_sdcard_power(struct pci_dev *pdev) { r=
eturn false; }
+static inline void xhci_apple_sdcard_power(struct pci_dev *pdev, bool on=
) { }
+#endif
+
 static void xhci_pci_quirks(struct device *dev, struct xhci_hcd *xhci)
 {
 	struct pci_dev                  *pdev =3D to_pci_dev(dev);
@@ -372,6 +393,11 @@ static void xhci_pci_quirks(struct device *dev, stru=
ct xhci_hcd *xhci)
 		xhci->quirks |=3D XHCI_SPURIOUS_REBOOT;
 		xhci->quirks |=3D XHCI_SPURIOUS_WAKEUP;
 	}
+	/* Apple internal SD card reader wedges if left powered across S3 */
+	if (pdev->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
+	    x86_apple_machine &&
+	    xhci_apple_has_sdcard_power(pdev))
+		xhci->quirks |=3D XHCI_APPLE_SDCARD_POWER;
 	if (pdev->vendor =3D=3D PCI_VENDOR_ID_INTEL &&
 		(pdev->device =3D=3D PCI_DEVICE_ID_INTEL_SUNRISEPOINT_LP_XHCI ||
 		 pdev->device =3D=3D PCI_DEVICE_ID_INTEL_SUNRISEPOINT_H_XHCI ||
@@ -856,6 +882,10 @@ static int xhci_pci_suspend(struct usb_hcd *hcd, boo=
l do_wakeup)
 	if (ret && (xhci->quirks & XHCI_SSIC_PORT_UNUSED))
 		xhci_ssic_port_unused_quirk(hcd, false);

+	if (!ret && (xhci->quirks & XHCI_APPLE_SDCARD_POWER) &&
+	    pm_suspend_in_progress())
+		xhci_apple_sdcard_power(pdev, false);
+
 	return ret;
 }

@@ -895,6 +925,13 @@ static int xhci_pci_resume(struct usb_hcd *hcd, pm_m=
essage_t msg)
 	if (xhci->quirks & XHCI_PME_STUCK_QUIRK)
 		xhci_pme_quirk(hcd);

+	if (xhci->quirks & XHCI_APPLE_SDCARD_POWER) {
+		/* Left powered across hibernation, power cycle it */
+		if (power_lost)
+			xhci_apple_sdcard_power(pdev, false);
+		xhci_apple_sdcard_power(pdev, true);
+	}
+
 	return xhci_resume(xhci, power_lost, is_auto_resume);
 }

diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 6201b6b..68d826a 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1652,6 +1652,7 @@ struct xhci_hcd {
 #define XHCI_CDNS_SCTX_QUIRK	BIT_ULL(48)
 #define XHCI_ETRON_HOST	BIT_ULL(49)
 #define XHCI_LIMIT_ENDPOINT_INTERVAL_9 BIT_ULL(50)
+#define XHCI_APPLE_SDCARD_POWER	BIT_ULL(51)

 	unsigned int		num_active_eps;
 	unsigned int		limit_active_eps;

base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
--
2.56.1
