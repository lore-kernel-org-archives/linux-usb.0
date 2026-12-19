Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671889;
	b=mIUl9ewlRBvL24Ftjbh2HzciByZaWgRnv3/uPc9fV2J/zKkFGnsNw/j9usjbpIdq31Wi
	 srcAz3n8VPfxCfioR4cWiKx32fInHGfbYH+klOu4paShkgRSbxC9gNjn3PYF2fi2vnwR1
	 uVLsfQKa1IEmZwNVIRlgdTwdr6e3PKspS3kKHHpjf9cPOU6IB7cvDuew6mmLePSwzrnR7
	 eykY2spxzjquES/znmy9tIx1iMww/7ahKcK6IuAolXG+L5M2OMLrSjrvXSAh9qT+GxasQ
	 BHIrPtOyB4TJ/FKwcHVCYuA1tDN7pVIu3eNzlz8O8nSsOOqTeS0ZNHlzH0kc24M2qlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671889;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hM1SYCfOMw7C+SSAKwnQZHFvg40lf0knldSyAfhi/88=;
	b=0VxjH8ZcRkNw4RAulXsGDcfob6v0gIXZlPynAcr1dZA0qcBpYmhEYHzejomFAWkhnXkq
	 3ATCpHnX5Soc8dAf1nC/9Vj+uD1EUUQ7wwftUwlBlWryof8fOFKKqd3kj26/6qRZWMpfy
	 nYc3jwyFSSM7innye5ppT9tH4pR0fX1Qdz8RSXyMhX9HpMMpiX6PAj7tDyAeNLkUTvaxh
	 A1ZdwbI7GcEHRczgJJ4UL9xuK+wyDnBZlgdF4EBuGDfUk7q5MeFC7s1qNxES9w07ilCwh
	 rQerM2G1UNzy/qCimWCV2ecOTxGYCe/v8fRWolfiaO/PCn7ZFPC9OiossdHPA+jJtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SajKPQz8;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92664606A336;
	Sat, 19 Dec 2026 09:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92664606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SajKPQz8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=hM1SYCfOMw7C+SSAKwnQZHFvg40lf0knld
	SyAfhi/88=; b=SajKPQz88gxHPW2cnPcCtUgJLo2AWIkYVv6PKjdwVk0GdQEVRV
	Wf04W8bz5KEkKkN+UYStQgtVhoHVOlTGYWw0E7EWqgL3LD1JV/KUUHIU8srnxRx5
	azBwJyLsIiL9R0f/CxemxCkzkxsrKCkWmUjIDiVs23Img3REPzwHoTNAo=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAnsr3ESyZr5WQCAA--.6525S4;
	Sat, 19 Dec 2026 17:17:57 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] usb: dwc3: meson: g12a: disable vbus on removal
Date: Sat, 19 Dec 2026 17:17:59 +0800
Message-ID: <179767187946.6360.8025759292900973377@mail.zgclab.edu.cn>
In-Reply-To: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
References: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQAnsr3ESyZr5WQCAA--.6525S4
X-Coremail-Antispam: 1UD129KBjvJXoWxZFWUuFyfWF1ftF4UGw4rKrg_yoW5CFyDp3
	y7Xr95Kw1kZF92va1DCr1UuFyrJwsxKa48KFyxGwn3Ww1akF1UXryIga45ZF95JrZ5t3Wa
	y390v3Z5Zr4DXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x
	02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUkvztDUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIGD2slsS91xAAAso

The vbus regulator enabled by probe() is never disabled on removal, so
VBUS stays powered after unbind. Enable it only in host mode and disable it
in the same condition on removal, matching dwc3_meson_g12a_suspend(). This
also fixes the peripheral case, where probe() enabled the regulator even
though a device port must not drive VBUS, and avoids a second disable
because otg_mode_set() already disables it when switching to device mode.

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Drop the inaccurate pm_runtime_disable() claim from the commit message.
  dwc3_meson_g12a_suspend() is a system-sleep callback never invoked on
  removal, and the runtime-suspend path disables only the clocks (Sashiko
  AI review).
Changes in v3:
- Enable vbus only in host mode, so the peripheral (USB_DR_MODE_PERIPHERAL)
  dr_mode case no longer enables it and the remove path's disable matches
  (Sashiko AI review).
- Ordered after the free-irq patch, which removes the race between the
  vbus disable and the OTG ID interrupt handler (Sashiko AI review).
Changes in v2:
- Guard the disable with priv->otg_phy_mode == PHY_MODE_USB_HOST, matching
  dwc3_meson_g12a_suspend(), so remove() does not disable vbus a second
  time after dwc3_meson_g12a_otg_mode_set() already did when switching to
  device mode (Sashiko AI review).
Changes in v1:
- Disable the vbus regulator unconditionally in the remove path.

 drivers/usb/dwc3/dwc3-meson-g12a.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index b30c3478e82c..b983b4af7492 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -755,12 +755,6 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_rearm;
 
-	if (priv->vbus) {
-		ret = regulator_enable(priv->vbus);
-		if (ret)
-			goto err_rearm;
-	}
-
 	/* Get dr_mode */
 	priv->otg_mode = usb_get_dr_mode(dev);
 
@@ -769,6 +763,12 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 	else
 		priv->otg_phy_mode = PHY_MODE_USB_HOST;
 
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST) {
+		ret = regulator_enable(priv->vbus);
+		if (ret)
+			goto err_rearm;
+	}
+
 	ret = priv->drvdata->usb_init(priv);
 	if (ret)
 		goto err_disable_regulator;
@@ -819,7 +819,7 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 
 err_disable_regulator:
-	if (priv->vbus)
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
 		regulator_disable(priv->vbus);
 
 err_rearm:
@@ -858,6 +858,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 	}
 
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
+		regulator_disable(priv->vbus);
+
 	pm_runtime_disable(dev);
 	pm_runtime_put_noidle(dev);
 	pm_runtime_set_suspended(dev);

