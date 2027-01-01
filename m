Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800433;
	b=Cz1rKwn2ihFVV8wspmRZzC0CucfYW/U6QXVB3VDA6ReflDJiBvbHFz9U56eY5VkFsfZm
	 +fisgTlY5Fpi/ZIXsVztP65acLGnxWMffRLWiZ9c3pskqquUeV87uwYAlFJP93TaCBSUt
	 9MmcRNjk4QvcvxlHyl6hbkTCvrNKAzbv8Y5jltVXxWjpJOT/7SggJuY25uCWcyVm5Xss3
	 slH71d8nu9XWwMRe2ikO3OdaKX5nFiFR4XpyIyHteU6f6JPhahIkZevTiqAh6YhhszLaW
	 xv35nQR4Ar52tpMB/AGklz6xSWcjxyy5c5DetVf+Nyecfr4rtD8mYI+bRzu3yK9ipRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800433;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3b3QGLQmsOs/xrk33I27U3QAS15aj38vy5t8bX8nc5g=;
	b=IjFeRKSc69xqzOSVNGQLmRTrTCRrnl3SKxXAtU9uoPoeHcC5saoLTFiVSPpfDUHG3Qsq
	 JoFaJctpNIOl0WB7EthqJ8nVWtgiC7UO3RQYIZAeRIEDC45hep7Evc4EK3T0WfHyNeuOo
	 wfH+zZD4TJjpHQOLW6mO73HHSm9+MVlczNzPoxvI9wT27xzuonGECAm2DyyZ5pHTNx/uo
	 TPkixa1rLiFaxTC1Zh2/Qawa7oA0kwtcdE8g7x4zXIBd6wjv0IgkxRiskzz9kN/KXbZXM
	 4UueXBxKk4BTSncl+LqPVTOi7Vl3ZFIhtgFHwYLUO9EFlvzAS+C5y9y5CcuSVnmIsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=XT3yRQw+;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F688606A687;
	Fri,  1 Jan 2027 10:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F688606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=XT3yRQw+
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 00CD922E1AD2;
	Fri,  1 Jan 2027 11:47:11 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id 5RA72vtEp6sN; Fri,  1 Jan 2027 11:47:09 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id D684422E1ACC;
	Fri,  1 Jan 2027 11:47:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798800428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TYgGKId6UPMOa+TBC+i2HTzJe2Zk7XY+I9F0kENQODM=;
	b=XT3yRQw+8dXjL0yQ57OT75gIYspTSFZRNszVYI7etR0oWdvy9zTgTQPhsTNP3A55Hvk4mh
	fT32Rhn+VdwbzOdg1DlNMc6c23QtqQeqH9jk5LifxFEkJca0WiphpUq+msHshGvkZi6j4R
	jfCW9i++sGZO1BfyKpedPH30YZAEytr3it2nM+k0rs5hJQf6SNOjGW3WgspSgEH6o1H7uW
	/dSU7xB6N3mWNGH99YAZFQDkTcGvltlYqBwN3uyJeYTaLhmqC3UnDdav3TjRPb9059vCxi
	aUZZMREL59mGNnVWWFBs7lDrOcpeyY2sUICPrrPfSe+oZjl6FpDfRWIQBpzgdA==
From: Oliver Schinagl <oliver+list@schinagl.nl>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: oliver@schinagl.nl,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] usb: hcd-pci: Pass the PM message to pci_suspend
Date: Fri,  1 Jan 2027 11:46:58 +0100
Message-ID: <62349b32b49e8eea1d425b78330054b7a4a8b7f6.1798759649.git.oliver@schinagl.nl>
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

pci_resume() gets the pm_message_t of the transition, but pci_suspend()
only gets do_wakeup, so a host controller driver cannot tell system
suspend, hibernation freeze and runtime suspend apart when suspending.

Pass the message to pci_suspend() as well. EHCI and OHCI share their
suspend functions with platform drivers, so give them small PCI
wrappers, like the existing resume ones. No functional change.

Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
---
 drivers/usb/core/hcd-pci.c  |  2 +-
 drivers/usb/host/ehci-pci.c | 10 ++++++++--
 drivers/usb/host/ohci-pci.c |  8 +++++++-
 drivers/usb/host/uhci-pci.c |  3 ++-
 drivers/usb/host/xhci-pci.c |  3 ++-
 include/linux/usb/hcd.h     |  3 ++-
 6 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/core/hcd-pci.c b/drivers/usb/core/hcd-pci.c
index ae5175f..b86985b 100644
--- a/drivers/usb/core/hcd-pci.c
+++ b/drivers/usb/core/hcd-pci.c
@@ -453,7 +453,7 @@ static int suspend_common(struct device *dev, pm_mess=
age_t msg)
 		if (do_wakeup && hcd->shared_hcd &&
 				HCD_WAKEUP_PENDING(hcd->shared_hcd))
 			return -EBUSY;
-		retval =3D hcd->driver->pci_suspend(hcd, do_wakeup);
+		retval =3D hcd->driver->pci_suspend(hcd, msg, do_wakeup);
 		suspend_report_result(dev, hcd->driver->pci_suspend, retval);
=20
 		/* Check again in case wakeup raced with pci_suspend */
diff --git a/drivers/usb/host/ehci-pci.c b/drivers/usb/host/ehci-pci.c
index 183002e..3efe978 100644
--- a/drivers/usb/host/ehci-pci.c
+++ b/drivers/usb/host/ehci-pci.c
@@ -373,6 +373,12 @@ done:
  * Also they depend on separate root hub suspend/resume.
  */
=20
+static int ehci_pci_suspend(struct usb_hcd *hcd, pm_message_t msg,
+			    bool do_wakeup)
+{
+	return ehci_suspend(hcd, do_wakeup);
+}
+
 static int ehci_pci_resume(struct usb_hcd *hcd, pm_message_t msg)
 {
 	struct ehci_hcd		*ehci =3D hcd_to_ehci(hcd);
@@ -386,7 +392,7 @@ static int ehci_pci_resume(struct usb_hcd *hcd, pm_me=
ssage_t msg)
=20
 #else
=20
-#define ehci_suspend		NULL
+#define ehci_pci_suspend	NULL
 #define ehci_pci_resume		NULL
 #endif	/* CONFIG_PM */
=20
@@ -447,7 +453,7 @@ static int __init ehci_pci_init(void)
 	ehci_init_driver(&ehci_pci_hc_driver, &pci_overrides);
=20
 	/* Entries for the PCI suspend/resume callbacks are special */
-	ehci_pci_hc_driver.pci_suspend =3D ehci_suspend;
+	ehci_pci_hc_driver.pci_suspend =3D ehci_pci_suspend;
 	ehci_pci_hc_driver.pci_resume =3D ehci_pci_resume;
=20
 	return pci_register_driver(&ehci_pci_driver);
diff --git a/drivers/usb/host/ohci-pci.c b/drivers/usb/host/ohci-pci.c
index 9f0a6b2..bbccfc4 100644
--- a/drivers/usb/host/ohci-pci.c
+++ b/drivers/usb/host/ohci-pci.c
@@ -325,6 +325,12 @@ static struct pci_driver ohci_pci_driver =3D {
 };
=20
 #ifdef CONFIG_PM
+static int ohci_pci_suspend(struct usb_hcd *hcd, pm_message_t msg,
+			    bool do_wakeup)
+{
+	return ohci_suspend(hcd, do_wakeup);
+}
+
 static int ohci_pci_resume(struct usb_hcd *hcd, pm_message_t msg)
 {
 	return ohci_resume(hcd, msg.event =3D=3D PM_EVENT_RESTORE);
@@ -339,7 +345,7 @@ static int __init ohci_pci_init(void)
=20
 #ifdef	CONFIG_PM
 	/* Entries for the PCI suspend/resume callbacks are special */
-	ohci_pci_hc_driver.pci_suspend =3D ohci_suspend;
+	ohci_pci_hc_driver.pci_suspend =3D ohci_pci_suspend;
 	ohci_pci_hc_driver.pci_resume =3D ohci_pci_resume;
 #endif
=20
diff --git a/drivers/usb/host/uhci-pci.c b/drivers/usb/host/uhci-pci.c
index 5edf6a0..d9b8be3 100644
--- a/drivers/usb/host/uhci-pci.c
+++ b/drivers/usb/host/uhci-pci.c
@@ -171,7 +171,8 @@ static void uhci_shutdown(struct pci_dev *pdev)
=20
 static int uhci_pci_resume(struct usb_hcd *hcd, pm_message_t state);
=20
-static int uhci_pci_suspend(struct usb_hcd *hcd, bool do_wakeup)
+static int uhci_pci_suspend(struct usb_hcd *hcd, pm_message_t msg,
+			    bool do_wakeup)
 {
 	struct uhci_hcd *uhci =3D hcd_to_uhci(hcd);
 	struct pci_dev *pdev =3D to_pci_dev(uhci_dev(uhci));
diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index bd31cb9..d28be95 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -865,7 +865,8 @@ static void xhci_sparse_control_quirk(struct usb_hcd =
*hcd)
 	writel(reg, hcd->regs + SPARSE_CNTL_ENABLE);
 }
=20
-static int xhci_pci_suspend(struct usb_hcd *hcd, bool do_wakeup)
+static int xhci_pci_suspend(struct usb_hcd *hcd, pm_message_t msg,
+			    bool do_wakeup)
 {
 	struct xhci_hcd	*xhci =3D hcd_to_xhci(hcd);
 	struct pci_dev		*pdev =3D to_pci_dev(hcd->self.controller);
diff --git a/include/linux/usb/hcd.h b/include/linux/usb/hcd.h
index 181db04..2bbd6f1 100644
--- a/include/linux/usb/hcd.h
+++ b/include/linux/usb/hcd.h
@@ -262,7 +262,8 @@ struct hc_driver {
 	 * a whole, not just the root hub; they're for PCI bus glue.
 	 */
 	/* called after suspending the hub, before entering D3 etc */
-	int	(*pci_suspend)(struct usb_hcd *hcd, bool do_wakeup);
+	int	(*pci_suspend)(struct usb_hcd *hcd, pm_message_t msg,
+			       bool do_wakeup);
=20
 	/* called after entering D0 (etc), before resuming the hub */
 	int	(*pci_resume)(struct usb_hcd *hcd, pm_message_t state);
--=20
2.98.0

