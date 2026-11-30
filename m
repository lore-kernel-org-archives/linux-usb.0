Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034911;
	b=C0CXWzenmTcKGRZr6BtT19UmCcjpFZYdoWXUKaYIbOGwwKhf9NzZBS3nMbdBcbK/Hspf
	 +DsALfbptoUpYZTkV4xYZ5RdtDJQ/i4tIMMbGUZjPJ2dpLkhWF584k4PsE5+Rd688cySg
	 ybsJiJB1Qouey1Z/hZeBiulN9wmppapZMwsfNCZ+rH/UnNKykdDubFPV6sjc9Xt7ME3Yk
	 d3nJY6tUFtDKX1bLGrBejoJxsNmm1KehA460wsfj37QLTunwzxzA9d9ySg4Gv8A8DphEm
	 qvN+kZG+a1gvL8rG3OSIgMVYXjQuVKlf2UaOqZCrj2JVckUUN4qnhNfMlU+Nd0BbqMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+XmhnOCOVIIC92iAZ0Xeu6KfTMwscdPqO9G9i5w1fHQ=;
	b=ZdexLG2SaJ/dWcL/A5WdkcX8EpzkBpN5c6eKNWYprZ4eObYfWrwbHifSlLcnFt8remTO
	 DA0tYAzzpG4l5rHX+N9a9siV7XypMYvOWJIKkozbjRvJoRI+c4UNrqeFyDGtPa8VMzXSi
	 ULLY4W6bKPkSqiY0JQvc0PHsCn6uHRSAMIBIcmOQ3PyoC0GDRdwNokqAY1gjPs9PgfuOW
	 +Nn/HycGJYzuNnUZZ7L5SJUL577lLJLXnPhWdVLD3YOv76aBccZ7/9Cq1XqOCihXfkkya
	 eLbL3u2H7OxHtcNKRYJUdDRIU9vsJzLK8b0jDLWK+d7hFewvTxjDlFpUY0gGDX1LlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kxIqiHRX;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17FC606A325;
	Mon, 30 Nov 2026 10:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17FC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kxIqiHRX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+X
	mhnOCOVIIC92iAZ0Xeu6KfTMwscdPqO9G9i5w1fHQ=; b=kxIqiHRXGkg+cngJpf
	0v6yddZC9ufL/4RZvCn8FacMr6NbZUsBnlj4gIJb1mY41asTESiCIkEwCMXfghqh
	O++28SZnC8YKoJqN+127zQI5e448aO38nqicZylICY9EM6TtubkN6GmYrOlyDjUV
	wfM6n2rj9R977ysHzUBwvnXnQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnj55PUQ1rl6BdKg--.60330S2;
	Mon, 30 Nov 2026 18:34:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: xhci: drop xhci->lock around pm_runtime calls in test mode
Date: Mon, 30 Nov 2026 18:34:55 +0800
Message-ID: <20261130103455.1384163-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnj55PUQ1rl6BdKg--.60330S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFWDKry3Ww18Xw4UWF17KFg_yoW5GFWxpF
	4xua47KFnrJa47XF4DJFZ8uw4Sy3Z8t34DGryxJ3y3A3yDtw1jgF10vFW2kF9rXFZ7Zr1j
	vF1FgFW3Aan8J3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGeHgUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RCG1msNUVCQUQAA3L

xhci_enter_test_mode() calls pm_runtime_forbid() and xhci_exit_test_mode()
calls pm_runtime_allow() while holding the IRQ-safe spinlock xhci->lock.
Both runtime PM helpers take dev->power.lock with spin_lock_irq() and
unconditionally re-enable hard IRQs (and may sleep if the controller is
not irq-safe), triggering lockdep HARDIRQ-ON-W warnings and potential
deadlock.

Drop and reacquire xhci->lock around pm_runtime_forbid() and
pm_runtime_allow(), matching the existing lock-drop pattern in
xhci_enter_test_mode().

Found by LLM-assisted static analysis; the xhci_enter_test_mode()
HARDIRQ-ON-W lockdep warning was reproduced in QEMU with PROVE_LOCKING
and the fix was compile-tested on x86_64.

Fixes: 0f1d832ed1fb ("usb: xhci: Add port test modes support for usb2.")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/usb/host/xhci-hub.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
index 470bafe18..4d76f7857 100644
--- a/drivers/usb/host/xhci-hub.c
+++ b/drivers/usb/host/xhci-hub.c
@@ -722,14 +722,17 @@ static int xhci_enter_test_mode(struct xhci_hcd *xhci, u16 test_mode, int portnu
 	if (retval)
 		return retval;
 	/* Disable runtime PM for test mode */
+	spin_unlock_irqrestore(&xhci->lock, *flags);
 	pm_runtime_forbid(xhci_to_hcd(xhci)->self.controller);
+	spin_lock_irqsave(&xhci->lock, *flags);
 	/* Set PORTPMSC.PTC field to enter selected test mode */
 	xhci_dbg(xhci, "Enter Test Mode: %u, Port_id=%d\n", test_mode, portnum + 1);
 	xhci_port_set_test_mode(xhci, test_mode, portnum);
 	return retval;
 }
 
-static int xhci_exit_test_mode(struct xhci_hcd *xhci)
+static int xhci_exit_test_mode(struct xhci_hcd *xhci, unsigned long *flags)
+	__must_hold(&xhci->lock)
 {
 	int retval;
 
@@ -743,7 +746,9 @@ static int xhci_exit_test_mode(struct xhci_hcd *xhci)
 		if (retval)
 			return retval;
 	}
+	spin_unlock_irqrestore(&xhci->lock, *flags);
 	pm_runtime_allow(xhci_to_hcd(xhci)->self.controller);
+	spin_lock_irqsave(&xhci->lock, *flags);
 	xhci->test_mode = 0;
 	return xhci_reset(xhci, XHCI_RESET_SHORT_USEC);
 }
@@ -1584,7 +1589,7 @@ int xhci_hub_control(struct usb_hcd *hcd, u16 typeReq, u16 wValue,
 			xhci_set_port_power(xhci, port, false, &flags);
 			break;
 		case USB_PORT_FEAT_TEST:
-			retval = xhci_exit_test_mode(xhci);
+			retval = xhci_exit_test_mode(xhci, &flags);
 			break;
 		default:
 			goto error;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

