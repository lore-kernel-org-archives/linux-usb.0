Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707817;
	b=klEzNQGC8uoj0pJ6nnpVA2uBYJzEKEeUnAWgCPL+imauZxNw4SalqLr5ytzG/iLChpd1
	 Fp6qwihammhF0d47C+/SVJJ6q4ti/1N5B1S2K7oNqTAwxlWhHs4cr+vc8m1ysx18T8rE4
	 0rfUmIilhvIWf6wWgEqQhBK80nOjGvPnJECizWyVt47FwMLVpBwjmrFnBuIEG4OIrhG8l
	 q4nlc+P7lWCStvO7ePZ0FUahaKddnOX6CJvpiecJBWmCtW9Dkkff283F/hsTiIwtJkjSI
	 xgrrW8WFkkVMXJTyxbYKs3fEgfb5NksSn/YSJR8JgIbAx4GQgrLiLROA33zf5duoBkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707817;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=NX35TQz3cV1WSJlFLZnhtU2CSY4SxURTLKWBVovuWig=;
	b=r0ueriGe5DR6ypRFl0yPtBMhZn+7FblHn91VACxg8mfi3Jd2KqeCHCYtvWWY2rKlU5ZT
	 U4mKEvKB9MsFUrOKHDfvL7jkH+wo0kpTJlEeQUUdzL4szHhBLHyDLHz7LMz24WT323w8d
	 O75CBQSEkDQHnJtDppveUhA/2cwzvROJnnz6O1gnCZflR8m+/FQ3RoI6qvUit+Z6KAK+H
	 wvNdkZxTg0SgtMELHPyHSLTlMV7A3w7K51PuDbEswqHAVrV9ANzq3j+3p24D6Nt7fp/Bp
	 cNXQUNG0lNcb+4BLiXFtbU9z+jv87/zCYI9U5gwsz3JFD0Ij89FQ5fc0GXHbUGHyncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ncQgzFYR;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB362606A32F;
	Sat, 19 Dec 2026 19:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB362606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ncQgzFYR
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsDm54rFSzKnBt;
	Sat, 19 Dec 2026 20:16:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797707813;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=NX35TQz3cV1WSJlFLZnhtU2CSY4SxURTLKWBVovuWig=;
	b=ncQgzFYR3FyIKrGMdWIZU3YcTv0Vu9pIKh6SWhVqSPwnesUn3OHlWNQdePcdo9LVHPehqx
	J7VtvaN95hz68vO36jQKgrJUY90aJu7ttOvGmB2QaVj9+lVdFSiRzUXVrji5uYrDRo3ddJ
	CgfWenx1S3vOO8cFeedp/b0nO0TtRNjnRjf6tHiPVqbctV/WrYyQmnM2RKpqe5qtLL3mzy
	PcXr3QIkWgbWCvgdRBG1FuYI9WQ+CYBSJPzmouqPW0M1CLM3bwSL8DLtkTBpnkWI7GuN3P
	uhBN4yN1/fZznL4rcbNw7eSZhryXdBfPnYTLi0uxKeaIIe8Qh2V5VGViScx78Q==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v4] usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
Date: Sat, 19 Dec 2026 20:16:21 +0100
Message-ID: <20261219191647.84026-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-META: q4gumyng31dr4r516jd81rtq7yfwhe85
X-MBO-RS-ID: c30187218240241fd44

The dwc3_generic_probe() currently toggles reset with controller power
domain and clock disabled, which means the reset has no effect on some
SoCs. Change the dwc3_generic_probe() function in such a way, that the
power domain in which the controller is located is powered on first,
the clock are enabled second, and finally the reset is toggled third.

Since the driver is not fully initialized when the first
pm_runtime_resume_and_get() is called, make sure the runtime pm
.suspend/.resume/.idle callbacks handle this partly initialized
state simply by doing nothing. A proper runtime pm behavior is
invoked only when the dwc3_core_probe() ran.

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
V4: - Reword commit message
    - Cache runtime PM state at the beginning of dwc3_core_probe()
      and use the state during teardown
    - Handle error return from dwc3_core_probe() and tear down runtime PM
---
 drivers/usb/dwc3/core.c              | 19 +++++---
 drivers/usb/dwc3/dwc3-generic-plat.c | 66 ++++++++++++++++++++--------
 2 files changed, 61 insertions(+), 24 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576c..05b7eca0ee331 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -2326,6 +2326,7 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 {
 	struct dwc3		*dwc = data->dwc;
 	struct device		*dev = dwc->dev;
+	bool			rpm_enabled = pm_runtime_enabled(dev);
 	struct resource		dwc_res;
 	unsigned int		hw_mode;
 	void __iomem		*regs;
@@ -2431,11 +2432,14 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 	mutex_init(&dwc->mutex);
 	mutex_init(&dwc->connect_mutex);
 
-	pm_runtime_get_noresume(dev);
-	pm_runtime_set_active(dev);
+	if (!rpm_enabled) {
+		pm_runtime_get_noresume(dev);
+		pm_runtime_set_active(dev);
+	}
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_set_autosuspend_delay(dev, DWC3_DEFAULT_AUTOSUSPEND_DELAY);
-	pm_runtime_enable(dev);
+	if (!rpm_enabled)
+		pm_runtime_enable(dev);
 
 	pm_runtime_forbid(dev);
 
@@ -2487,10 +2491,13 @@ int dwc3_core_probe(const struct dwc3_probe_data *data)
 	dwc3_free_event_buffers(dwc);
 err_allow_rpm:
 	pm_runtime_allow(dev);
-	pm_runtime_disable(dev);
+	if (!rpm_enabled)
+		pm_runtime_disable(dev);
 	pm_runtime_dont_use_autosuspend(dev);
-	pm_runtime_set_suspended(dev);
-	pm_runtime_put_noidle(dev);
+	if (!rpm_enabled) {
+		pm_runtime_set_suspended(dev);
+		pm_runtime_put_noidle(dev);
+	}
 err_disable_clks:
 	dwc3_clk_disable(dwc);
 err_assert_reset:
diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 506e208742782..438eb687d4ab5 100644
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
+		goto err_pm;
 
-	ret = devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "failed to get clocks\n");
-
-	dwc3g->num_clocks = ret;
 	dwc3g->dwc.dev = dev;
 	probe_data.dwc = &dwc3g->dwc;
 	probe_data.res = res;
@@ -184,17 +199,26 @@ static int dwc3_generic_probe(struct platform_device *pdev)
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
 	ret = dwc3_core_probe(&probe_data);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
+		goto err_pm;
+	}
 
 	return 0;
+
+err_pm:
+	pm_runtime_put(dev);
+err_rpm:
+	pm_runtime_disable(dev);
+	return ret;
 }
 
 static void dwc3_generic_remove(struct platform_device *pdev)
@@ -238,17 +262,23 @@ static int dwc3_generic_resume(struct device *dev)
 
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

