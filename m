Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360385;
	b=HgkDH5SZXvy2kQoqEMgz5dzb4MoVZ1eHNj1kfv1mCyuLkpxfIBVThcnEbK6sJjoYqdKZ
	 Z5DV+BXdjD21x2BIYDfxCKnJNv3RTVlkSLinBKwND2NJr5F5TZ6hYy8NvrTZc+19fGp06
	 W0TqtvLPwRgStkEDZW5UUiyg8aJ61a14oNBnADf1g53TmkvErlXaBaep72ntwlIJmMOPx
	 hFNaZBIJZbSKUz5VOPLRVj5INp7L9/orxaxdPf2U1DscCSQ9q6p4vjmxsWVUBfSOCXvLj
	 3/D2XMQUD0A5aWYWLCu36zOjrYhW53yTNGqCp6LfT95Ihubii4pea4oLDrrALTGleEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360385;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=M9WF3WmS8fwtEb6Tq4eX5bcwm2/vyT1OLIXLagfpNuc=;
	b=elUZRRBYU7iPfd2GqNIV9hfeUOxQu1BzTxTuTGVOxikX5i//LpNbE/GHHB0RNJabvqfX
	 TSDrbhGoYDQD+rEOxK3mXJfL+ON6st0ybFmF653iXu6PBqQ77pVcs1hrfv3Qj5H4/BqeR
	 yzHnDS/+6P3bks9XnGsAJckwe/CcYmqOPOxW3lMDVwJxfbKEkfhRfvkUbXS9bfNDUBHrI
	 DVd34HzTSS5Fx7SRlCd6XJuG1R7nonDGkeV/v0T0qF284hc9ZpWh+tES8LCGDgnzuDp52
	 M/6swTj1b/N+qUG69JXt/aS5o1PIQpOc7oDQWsrvE8xN/t17yV/1NPJr75CPpNwLkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Q8G94acc;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F5606A31F;
	Tue, 15 Dec 2026 18:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Q8G94acc
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpmGj1gx2z8vkM;
	Tue, 15 Dec 2026 19:46:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797360381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=M9WF3WmS8fwtEb6Tq4eX5bcwm2/vyT1OLIXLagfpNuc=;
	b=Q8G94accU/OnByLPBZKNLtPkGTJdOWqjS9c2nwuYXRnu9x0U4HwFPnNRA0/e7gmLHfPOQV
	x8MjB8lkpjPoRrHABLZ5fABrfsp/R0Wh854pYtGfgIC0TA3cdGdjRaZnMrvHUAJPGr3Lb2
	Dl+Oos7UjSViyIpr46ZQfkq3tEf9pEztAdUjcVKMXx33XsVi9PU9gbJMNYI2W/imRgwX5Z
	ZaOUg8o5Z75znTm71vWKIZ6hSaXal1Zv9vv80IPBMabyqKmZG1VN8SXgkquiFjxflUezQt
	1w0KGIPtmOk4hrQgfxZcrJx+f2kKkAsKXFLstF/IEprJ6Ls643bqt8I/fzs+2w==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: linux-usb@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: dwc3-generic-plat: Assure PD enabled during probe
Date: Tue, 15 Dec 2026 19:45:38 +0100
Message-ID: <20261215184617.332050-1-marek.vasut+renesas@mailbox.org>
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
X-MBO-RS-ID: 0d9a599041d06d6d264
X-MBO-RS-META: eh7gs4w95fg4mtiy17znwihehh3wwug3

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
---
 drivers/usb/dwc3/dwc3-generic-plat.c | 63 +++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
index 506e208742782..9fe92c4cf270e 100644
--- a/drivers/usb/dwc3/dwc3-generic-plat.c
+++ b/drivers/usb/dwc3/dwc3-generic-plat.c
@@ -11,6 +11,7 @@
 #include <linux/clk.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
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
@@ -184,17 +199,27 @@ static int dwc3_generic_probe(struct platform_device *pdev)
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
+err_rpm:
+	pm_runtime_disable(dev);
+	return ret;
 }
 
 static void dwc3_generic_remove(struct platform_device *pdev)
@@ -238,17 +263,23 @@ static int dwc3_generic_resume(struct device *dev)
 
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

