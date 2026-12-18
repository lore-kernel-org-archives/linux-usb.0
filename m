Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631745;
	b=pwp6aM+DiAqSJ0tFY3l2czTKqxbwOWaY8uKZKrbmPnjm/eYeoOew0AJ+e80rNLuop1mD
	 4oG16FlySCEwRJyhLCeyfK5LrEdocS59HlE2DdPMcwZSRY8Db9XajQyKxJllFvW6ZuhYe
	 QpkeG6UPxXaUJ45cLg4GDwNz3Bd7R/9lpFB+dt78MAqjAAoMs3DGg2RaCZJozryQuX7i9
	 Fv5WvBkKWGbIYVReP9HW0ofIGK3rg+U7pIkoTbknm7nZdP4zYazlusOXqyAQT14YpJr4H
	 aHAoDTN7AGF8hL46yfKYfRDn3S6u1bNtIiBHCNVmlsCtdCxHNAoF+C/70Nov7rGxRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631745;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=pewOkQzokqljYlT0sr+sC3b89sbwzMNj1+CgLy1MO5k=;
	b=iGfp8Wp8Kpx4Cu4BsVqzUPy0TxrAihNEXWyudmW694DU5TIVut/DNP0bKBLg1Bw4PCbh
	 q1+Do0a9BhgfBxqubmC7mkhRpv3IcLksrojDsl57RyekEUAluC8gq7fhF4nqhT8Gt5qtg
	 gMIl1FKnFfWhqE6n4BrUfdujQUoD6Hp7OZxoSTgfuvvTlniQhWKSvKifgYNz3mitjx+ZR
	 2g03W0CpWfUhLEAfMETMwjaTLvkKfngonOtQWdiTl6yyLGXkV1E3f5o+UCBVx3d2oTFOO
	 Mk5YrKPnW1txJ8Qnu1+NztWgfUFw2JW1+NOdZJ0tNhOLuzwRxoeHrSoT2Ygkia0dJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="BSB3G/wf";
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E52606A32D;
	Fri, 18 Dec 2026 22:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=BSB3G/wf
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jrhd92F3xzKqW3;
	Fri, 18 Dec 2026 23:09:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797631741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pewOkQzokqljYlT0sr+sC3b89sbwzMNj1+CgLy1MO5k=;
	b=BSB3G/wfqwWJcjTCQx4Ojed1/nY+K8ErX9G4SM/F9h34VxP999ryMYYpCcOiSiapArxk2K
	5DG2Es7XTGz8sRDGkU4YHEX4CANqSJoMktb59DR1PHtfgbhTMqigBKAiUBVgMMIJnn84b0
	xrfXxRn/Hpy5r4MHQcmVcxxaXWTwDncUZk37qxe489YLqdaxQxCV55/L6atXLfhHtXv+7d
	UgXazpYAlIYMrxrrpLkflQNFhoXjB8+pLLrvSnRIftFCFIJoAcQZVHZqL4K3gPpTpzMawI
	qM2ep66y4dAAB+jwkAxj5VXvKBUHWMmK+emlRoy719/qf7X1zqmeyWsQmJfqcQ==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v3] usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
Date: Fri, 18 Dec 2026 23:08:33 +0100
Message-ID: <20261218220856.551983-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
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
X-MBO-RS-ID: 88af5dce30f76d67b08
X-MBO-RS-META: ni39jn6hpfhffkmgebrx5897t4ecodmr

The dwc3_generic_probe() currently toggles reset with controller power
domain and clock disabled, which means the reset has no effect on some
SoCs. Change the dwc3_generic_probe() function in such a way, that the
power domain in which the controller is located is powered on first, the
clock are enabled second, and finally the reset is toggled third. Since
the dwc3_core_probe() does its own power domain handling, disable the
power domain again before calling dwc3_core_probe(). Since the driver
is not fully initialized when the first pm_runtime_resume_and_get() is
called, make sure the runtime pm .suspend/.resume/.idle callbacks handle
this partly initialized state simply by doing nothing. A proper runtime
pm behavior is invoked only when the dwc3_core_probe() ran.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: linux-usb@vger.kernel.org
---
V2: - Disable runtime PM if pm_runtime_resume_and_get() fails
    - Move dwc3g->num_clocks = ret below devm_clk_bulk_get_all_enabled()
V3: - Patch dwc3 core and handle potentially already enabled runtime PM
    - Include pm_runtime.h
---
 drivers/usb/dwc3/core.c              |  9 +++--
 drivers/usb/dwc3/dwc3-generic-plat.c | 60 ++++++++++++++++++++--------
 2 files changed, 50 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576c..6c3e60d36e181 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2431,11 +2431,14 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 	mutex_init(&dwc->mutex);
 	mutex_init(&dwc->connect_mutex);
 
-	pm_runtime_get_noresume(dev);
-	pm_runtime_set_active(dev);
+	if (!pm_runtime_enabled(dev)) {
+		pm_runtime_get_noresume(dev);
+		pm_runtime_set_active(dev);
+	}
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_autosuspend_delay(dev, DWC3_DEFAULT_AUTOSUSPEND_DELAY);
-	pm_runtime_enable(dev);
+	if (!pm_runtime_enabled(dev))
+		pm_runtime_enable(dev);
 
 	pm_runtime_forbid(dev);
 
diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 506e208742782..b5dac06e6d7a0 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -11,6 +11,7 @@
 #include <linux/clk.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/reset.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -152,26 +153,40 @@ static int dwc3_generic_probe(struct platform_device *pdev)
 	if (IS_ERR(dwc3g->resets))
 		return dev_err_probe(dev, PTR_ERR(dwc3g->resets), "failed to get resets\n");
 
+	pm_runtime_enable(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to enable power domain\n");
+		goto err_rpm;
+	}
+
+	ret = devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to get clocks\n");
+		goto err_pm;
+	}
+
+	dwc3g->num_clocks = ret;
+
 	ret = reset_control_assert(dwc3g->resets);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to assert resets\n");
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to assert resets\n");
+		goto err_pm;
+	}
 
 	/* Not strict timing, just for safety */
 	udelay(2);
 
 	ret = reset_control_deassert(dwc3g->resets);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to deassert resets\n");
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to deassert resets\n");
+		goto err_pm;
+	}
 
 	ret = devm_add_action_or_reset(dev, dwc3_generic_reset_control_assert, dwc3g->resets);
 	if (ret)
-		return ret;
-
-	ret = devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "failed to get clocks\n");
+		goto err_pm;
 
-	dwc3g->num_clocks = ret;
 	dwc3g->dwc.dev = dev;
 	probe_data.dwc = &dwc3g->dwc;
 	probe_data.res = res;
@@ -184,9 +199,10 @@ static int dwc3_generic_probe(struct platform_device *pdev)
 	probe_data.fixup_properties = plat_config->fixup_properties;
 	if (plat_config->init) {
 		ret = plat_config->init(dwc3g);
-		if (ret)
-			return dev_err_probe(dev, ret,
-					     "failed to init platform\n");
+		if (ret) {
+			dev_err_probe(dev, ret, "failed to init platform\n");
+			goto err_pm;
+		}
 	}
 
 core_probe:
@@ -195,6 +211,12 @@ static int dwc3_generic_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
 
 	return 0;
+
+err_pm:
+	pm_runtime_put(dev);
+err_rpm:
+	pm_runtime_disable(dev);
+	return ret;
 }
 
 static void dwc3_generic_remove(struct platform_device *pdev)
@@ -238,17 +260,23 @@ static int dwc3_generic_resume(struct device *dev)
 
 static int dwc3_generic_runtime_suspend(struct device *dev)
 {
-	return dwc3_runtime_suspend(dev_get_drvdata(dev));
+	struct dwc3 *dwc = dev_get_drvdata(dev);
+
+	return dwc ? dwc3_runtime_suspend(dwc) : 0;
 }
 
 static int dwc3_generic_runtime_resume(struct device *dev)
 {
-	return dwc3_runtime_resume(dev_get_drvdata(dev));
+	struct dwc3 *dwc = dev_get_drvdata(dev);
+
+	return dwc ? dwc3_runtime_resume(dwc) : 0;
 }
 
 static int dwc3_generic_runtime_idle(struct device *dev)
 {
-	return dwc3_runtime_idle(dev_get_drvdata(dev));
+	struct dwc3 *dwc = dev_get_drvdata(dev);
+
+	return dwc ? dwc3_runtime_idle(dwc) : 0;
 }
 
 static const struct dev_pm_ops dwc3_generic_dev_pm_ops = {
-- 
2.53.0

