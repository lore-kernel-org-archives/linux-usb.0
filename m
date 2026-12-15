Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342090;
	b=sxpid6IowFjIFtjbmHplOIcXT8ga0bJzPs++ByA5Q0yseV3gKXYNUL8m/D4XfQeMfxub
	 6swwMpKOE3GVzThjvXWVWZWivXNa8zYtMSZCeSn0JQWi6cYaIUrl/BDjXJDPgt+7Kkujb
	 SekC0PvT93+Tv3T/T67bzKe/L4Imbz5hJhVbyYBOe4bIftPd5jZjunq89UZSq/XQaa6Em
	 vXbPf+maCsWxty3/SwAFZBkG6lB5fnrzBc/VCo+eOyzofD2lB6GSNXfy/MMh198PN/Fpq
	 tZiPKtsKHV9pvbwIAvkkrVVV2hR/4IAuRxLL75itOyTTijtEzjSlK4wB9DTVaW7i/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342090;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=M1XGfxVcRxcyBEC86Y8t7dBFhbxeKJP4H4sFJFBzL4Q=;
	b=LiOlOxzrJpikqR78z9JL0QLKat766//5GTuVZsGTAXyGb+Bl6iAqhQL+VDXVX25HM3IY
	 OymmpUINGDVDL8Cx49YitNxxQvKnEIPhCuAl/rWcv9hW8sZGImYMppt+5fI3WV/CRavt1
	 PbelcW+i0RDm20sxjscb2ZinCWz6Xt+TuOt/hvW8/Wo9So5a+FhgHg4czM0R9QGNVjZMs
	 5WQixl6quV8ygHh0KgpTX12JJKByqGUVclMYYP2C3zhL0IM/4f6j/3B33A9rUeVN1JrTa
	 lyJyJj4ZcJteQufonk08j6pIj9ZYf6tzn6UR/rnCpHCP3gRDI28pmlNpB/7YA3I4Z1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dBUCcC0Z;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D4B606A327;
	Tue, 15 Dec 2026 13:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D4B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dBUCcC0Z
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jpdVm69JHzMlxv;
	Tue, 15 Dec 2026 14:41:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797342080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=M1XGfxVcRxcyBEC86Y8t7dBFhbxeKJP4H4sFJFBzL4Q=;
	b=dBUCcC0ZC21ZChp/l5OPZCWS5bavi0tIlPvEOzb3vKUZOBVLyBS6TPiyERDkjwD8acAi+w
	A+voTyd3lOGgMWqqkaXvb56XlVm5gDhGfZfg5XF4yHuSbsHmkaYGptdtQfGD39e6TEjRe1
	KVxa9mi/DxDY6FmGPAeg+HAAJXjt5tRi21gkZXWd5GLknf5vAEKyRTzuPgQfHVMU1us8Hf
	JawCRXrjSPV83TPjSVA1J/dmKa77HAx+TnOMDwdWLXDRyBem/jNqK8qVPbNYwkhKkWppi+
	rGsWlNdl4DXkBmYHiGhUlmYVQaT3kBugrcqeg8SN0Tabm7htd/+rudUp/kSgkw==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
Date: Tue, 15 Dec 2026 14:40:10 +0100
Message-ID: <20261215134109.167955-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 693bb8ace9981f59c5d
X-MBO-RS-META: mqk5nxptcn9zhx3x94jcb4u49wt1ikih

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
 drivers/usb/dwc3/dwc3-generic-plat.c | 57 ++++++++++++++++++++--------
 1 file changed, 42 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index ad09065825057..0bef57c19590c 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -10,6 +10,7 @@
 #include <linux/clk.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/reset.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -111,24 +112,35 @@ static int dwc3_generic_probe(struct platform_device *pdev)
 	if (IS_ERR(dwc3g->resets))
 		return dev_err_probe(dev, PTR_ERR(dwc3g->resets), "failed to get resets\n");
 
+	pm_runtime_enable(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to enable power domain\n");
+
+	ret = devm_clk_bulk_get_all_enabled(dwc3g->dev, &dwc3g->clks);
+	if (ret < 0) {
+		dev_err_probe(dev, ret, "failed to get clocks\n");
+		goto err_pm;
+	}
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
 
 	dwc3g->num_clocks = ret;
 	dwc3g->dwc.dev = dev;
@@ -145,17 +157,26 @@ static int dwc3_generic_probe(struct platform_device *pdev)
 	probe_data.properties = plat_config->properties;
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
+	pm_runtime_put(dev);
+	pm_runtime_disable(dev);
+
 	ret = dwc3_core_probe(&probe_data);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
 
 	return 0;
+
+err_pm:
+	pm_runtime_put(dev);
+	pm_runtime_disable(dev);
+	return ret;
 }
 
 static void dwc3_generic_remove(struct platform_device *pdev)
@@ -199,17 +220,23 @@ static int dwc3_generic_resume(struct device *dev)
 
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

