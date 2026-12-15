Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352236;
	b=G11wE5QubgYYvf/xYdgeM2hMUXLIsCocvNlMf1fMjbg04xka/RyjL4TM0rwb92MXcoQN
	 MsnBTKNLkyTBGucog9Ccw72Jv29dBD1HnKZDPN+AUuUAfMWKNJ752bRubXK0jCS5hYtha
	 f7yWppZYeOxuZtHgUAq3YQrEro71PYQUFZefhRsLaf4+or4lnYvyVpGaC8igJmjp0AinZ
	 33z8oOppWsHg39wGO3CpGGEeCs67lfqXvTWFs3r2OcJau9Uh3Z4nQD7aCzNHSvgNjk5xh
	 QOGtEVAOmcjOCXZrSR+XAS24TBYQRGz1kRxnPuI6+jRy1rW2oI1H+wcK64Y6dlAh00A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
	b=w8+D9gBJZSAXaat4kbRrCfgREaKEFYeJWp0IxWwaAS2Epf03v3169Vv19FVxDGjMHKsI
	 sNhdxzAIA/vQOqM45Bwp7n9bD835A+DPQBHww9JRl4fEtMwBMNXq2ddPTrwaTy2/XeC/M
	 weic/g66jv6smarBpP3qR3MIvfBhTRBf8VuMPR0RYTWyBnk40GBxkL7T5zAgXk5KXeVLl
	 YOZkdVPHk1eFIGNtlflToTEQeOqLMLITLl8bIuiksCms8y0RypZj+vwZfaaXa7bXYlZ/a
	 u5AQfgFNRVFB7OkDLgIyJ4UuAGfUc3+JV/QEOZflMj4rcYPBSxGlbShv0bpkw52Jvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgVd402E;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD84606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgVd402E
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so438779a91.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 08:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352235; x=1797957035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
        b=ZgVd402E/47ogHweQmy/B5RA4rMZzUHL6hsu0SnbULNz8DeT1vsp+DSf6jO213iO+T
         5UoLe7ue6wyIAa0wp1RJvP63KQmbYkmAHfiFxj8XxN2rbQfvzYCGEJMHHROmvzR6uVdK
         Hy1kVc4JN0cVmorSBmrshr/M5QoehBVoJfPQVh+dCBmSsDUf7wxxBMkE7h1UQ7h5z9ZP
         NkLQRDS9XikhrvMxuGkX1MAKBnlseW5gIPm1yEnna1sBbbM8aZlJnCAvjwdakSgiNUXJ
         aRNzZlPcPRE1bj//bG2a+hqAcqzcR02egje//2VsecuGHfJocFv+7bxL+OVbvOTWCt6I
         ryGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352235; x=1797957035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
        b=bH1aMEmPMjAF888Qn2L7EKbySrxlZ9yAKoA9dOtBF0Iq6VP4kyd2oG2njDR/GcEFsS
         //EIzMF4eX6tI/PADmmA5bUZRBKSjd4SZz3jaY6BFn/fFqAsWmeHw7L2rTPNrXzFRU0s
         BeE8xgy9+NQ5G9BhblfQ3naf1V+dxxbs1bQk3/tynmpFicpCy137dKFlqwZPLFE9UGWx
         iy51F746tUtnP+l/ZMC8MNfkWutTJUvOrck4WYT6PsVF3FMv3n2kwnMoBbftAvQe2YFG
         vpXHtf35Df6uxXabRmXUfWt2s+/d/RH5fjERVN2d+664+eA8H1YrXKY6kzBcI7xuep7n
         pAjQ==
X-Gm-Message-State: AB4q+uGt4U4v6OlZNPNhwBQL7AbfyY4sKJKQD7P7FB+2/D7HV6Tm6ciT
	KyZcFpY3Z2w6BvjeDwCFZ3Bt4dBqoaPS9KuSvj8bu8hlpIloMVz0RmgK
X-Gm-Gg: AZFdTZetZnyLl4qTPV6R7ZzXiWmJ2XltI4khtciRXfBoyFhrCX8KvG/X6g30wcMpQEm
	XDlBuIUiQGRkRBylH4fg6yOW/dN7pqBA4p/DSjhQDsztMHl0dc+xDZDQgB9OkvUrXVxEJMp8SYU
	J/5g3niEemeLQxxyXLdR34aFfaThzULZbQz5VOEtGW2+tEp+PYHbPYLqimbkJo58+ssaBLdfaEE
	Ze0kYKmGJIwCvPzvPYRQxirqBlutvT3KRe9cKvtWPIRRiSmuZmeb0MiE7EV8h0TLad/Idj+SOHm
	0Q/taLld7vl0utd1mzUB+zA2Mucf9NruL+MEl/X1aQy3AvxVHHZQHtNOeWs5znGiHiZphIkSolv
	9xcGkzyVdYF4AgL8kK3D+K4WdzHbujABLC9yRbNhG/lkBu1/VcJ97WX0TBHXBrOnSQZ883sHjBc
	awVaCyd1LbyL3jDQwfxl+MxNmLRKUfovi3v8aDsSiX/ldssbGA0u9FF4axwLzXwrm8wh+30mvv8
	raRP76bQiaE4EJSSLLJSBdZdWqDTf3D43/ehZ1J+6+P2pJVqF8XI3pqV2hF82VxOYWlLpYiuSdH
	EN//wqZVoEude8RCd2QtLMVe8PG47IDJ/8Bs7GICnj2MS2QlRtpsJA==
X-Received: by 2002:a17:90b:3ecd:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b94603328fmr40171a91.40.1797352234919;
        Tue, 15 Dec 2026 08:30:34 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm5011082a91.11.2026.12.15.08.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:34 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Subject: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Date: Tue, 15 Dec 2026 22:00:11 +0530
Message-ID: <20261215163011.271141-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Move the USB2 speed lookup out of the Qualcomm glue drivers and into the DWC3 host layer, avoiding direct access to xHCI HCD internals.

Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
---
 drivers/usb/dwc3/core.h             |  5 +++++
 drivers/usb/dwc3/dwc3-qcom-legacy.c | 17 ++---------------
 drivers/usb/dwc3/dwc3-qcom.c        | 20 +-------------------
 drivers/usb/dwc3/host.c             | 22 ++++++++++++++++++++++
 4 files changed, 30 insertions(+), 34 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 267c922ca11b..1ad2d4c5cb19 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1678,11 +1678,16 @@ static inline void dwc3_pre_run_stop(struct dwc3 *dwc, bool is_on)
 #if IS_ENABLED(CONFIG_USB_DWC3_HOST) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
 int dwc3_host_init(struct dwc3 *dwc);
 void dwc3_host_exit(struct dwc3 *dwc);
+enum usb_device_speed dwc3_host_get_usb2_speed(struct dwc3 *dwc,
+					       unsigned int port_index);
 #else
 static inline int dwc3_host_init(struct dwc3 *dwc)
 { return 0; }
 static inline void dwc3_host_exit(struct dwc3 *dwc)
 { }
+static inline enum usb_device_speed
+dwc3_host_get_usb2_speed(struct dwc3 *dwc, unsigned int port_index)
+{ return USB_SPEED_UNKNOWN; }
 #endif
 
 #if IS_ENABLED(CONFIG_USB_DWC3_GADGET) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
diff --git a/drivers/usb/dwc3/dwc3-qcom-legacy.c b/drivers/usb/dwc3/dwc3-qcom-legacy.c
index 189f5447aa78..accb5e394a50 100644
--- a/drivers/usb/dwc3/dwc3-qcom-legacy.c
+++ b/drivers/usb/dwc3/dwc3-qcom-legacy.c
@@ -20,7 +20,6 @@
 #include <linux/usb/of.h>
 #include <linux/reset.h>
 #include <linux/iopoll.h>
-#include <linux/usb/hcd.h>
 #include <linux/usb.h>
 #include "core.h"
 
@@ -320,23 +319,11 @@ static bool dwc3_qcom_is_host(struct dwc3_qcom *qcom)
 static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, int port_index)
 {
 	struct dwc3 *dwc = platform_get_drvdata(qcom->dwc3);
-	struct usb_device *udev;
-	struct usb_hcd __maybe_unused *hcd;
 
-	/*
-	 * FIXME: Fix this layering violation.
-	 */
-	hcd = platform_get_drvdata(dwc->xhci);
-
-#ifdef CONFIG_USB
-	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
-#else
-	udev = NULL;
-#endif
-	if (!udev)
+	if (!dwc)
 		return USB_SPEED_UNKNOWN;
 
-	return udev->speed;
+	return dwc3_host_get_usb2_speed(dwc, port_index);
 }
 
 static void dwc3_qcom_enable_wakeup_irq(int irq, unsigned int polarity)
diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index a2608416e04e..ff62ac0a1733 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -17,7 +17,6 @@
 #include <linux/usb/of.h>
 #include <linux/reset.h>
 #include <linux/iopoll.h>
-#include <linux/usb/hcd.h>
 #include <linux/usb.h>
 #include "core.h"
 #include "glue.h"
@@ -231,24 +230,7 @@ static bool dwc3_qcom_is_host(struct dwc3_qcom *qcom)
 
 static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, int port_index)
 {
-	struct usb_device *udev;
-	struct usb_hcd __maybe_unused *hcd;
-	struct dwc3 *dwc = &qcom->dwc;
-
-	/*
-	 * FIXME: Fix this layering violation.
-	 */
-	hcd = platform_get_drvdata(dwc->xhci);
-
-#ifdef CONFIG_USB
-	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
-#else
-	udev = NULL;
-#endif
-	if (!udev)
-		return USB_SPEED_UNKNOWN;
-
-	return udev->speed;
+	return dwc3_host_get_usb2_speed(&qcom->dwc, port_index);
 }
 
 static void dwc3_qcom_enable_wakeup_irq(int irq, unsigned int polarity)
diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index cd1e5204ac3a..dcf326b1125a 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -82,6 +82,28 @@ static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.plat_start = dwc3_xhci_plat_start,
 };
 
+enum usb_device_speed dwc3_host_get_usb2_speed(struct dwc3 *dwc,
+					       unsigned int port_index)
+{
+#ifdef CONFIG_USB
+	struct usb_device *udev;
+	struct usb_hcd *hcd;
+
+	if (!dwc->xhci)
+		return USB_SPEED_UNKNOWN;
+
+	hcd = platform_get_drvdata(dwc->xhci);
+	if (!hcd || !hcd->self.root_hub)
+		return USB_SPEED_UNKNOWN;
+
+	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
+	return udev ? udev->speed : USB_SPEED_UNKNOWN;
+#else
+	return USB_SPEED_UNKNOWN;
+#endif
+}
+EXPORT_SYMBOL_GPL(dwc3_host_get_usb2_speed);
+
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
 					int irq, char *name)
 {
-- 
2.47.3

