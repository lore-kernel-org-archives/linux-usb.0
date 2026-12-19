Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670185;
	b=teaVt3GD2Zs3LDCTX0wj7/yTo+RVk6lJk9XYzHJNjAgVcP7BsS5hm0yR111mHgExEBpS
	 qOukT/+XwIG0SICuHvCekZh9TIyGsf2UWN4mig8K6R2XJCEP/rKX/Ler4IMmvZMTxTZ9p
	 +/xxmWlaWwYA3F6Kkoys8bGvX6tg6+fNuJgWDN2ISyJcQPT77sJ04bnQKGsu7qJ+PyPKr
	 XJQLblEIo26pkn2PzwBdk8UjMHnIVaAGf2c1LmYMGxXUerH9NCB8oDVLQko+nb5c2J06r
	 JU8rVXNj4iDE7RRM+OrU+u/aI4KwcTPe6Ozd5c6ZdAkET7SOpw+2QuzT1nlEpJo1p6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670185;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=r6zljOAB1ndUsUHetKiclmp5kHIKSw4nICFJqRiL6GA=;
	b=gIczVoyd0f8zq39PzDYbDqv3EiVH6fYODWB5mz4pfgnoe02mB/j9miUnRxSTh2+IO06P
	 Vag7ph20dn6XQaRYjYKo/JaDrWEzvnfj5rZ3p/JNxOmNzUrydytqGH4n+/flCWsrGsHYu
	 GvqmwBKOUZsD1GU5gQlS0HEfQLbOlfHkngdQBi5//2Q0KhMtKcW/CVXoo14i7R+l14WEY
	 /Wxxmha0/Obmvmun8FbuyC7iqqX/iQ8U75BDJD7lIQBwY806mG1rcIv0//C6oxZwFFs4t
	 Xqw8H6OJMHFX5pZhFFaw32jB4HzqlNSouzc5gtCvCpudPpG9VpbkQsTPrSaKwniozlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Fkus2j3V;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B60B606A331;
	Sat, 19 Dec 2026 08:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B60B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Fkus2j3V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=r6zljOAB1ndUsUHetKiclmp5kHIKSw4nIC
	FJqRiL6GA=; b=Fkus2j3VXmUvWVT7a1PjUGLU178vnvn3DLwlVyZPDPP30WMVgW
	KN2irvaMjaARo7PVY54x5mxyk0MMvKs8EiwVZTzwbD9outW8iuo+WqtLvlLZrNyN
	f6ozx5DutPBREWPzdL7MNmseK035xnthF34WW/xqBFRlL9DhWIgxRPAA4=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHkr0bRSZrGkkCAA--.6170S4;
	Sat, 19 Dec 2026 16:49:31 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] usb: dwc3: meson: g12a: disable vbus on removal
Date: Sat, 19 Dec 2026 16:49:33 +0800
Message-ID: <179767017371.10732.13735176267946686648@mail.zgclab.edu.cn>
In-Reply-To: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQAHkr0bRSZrGkkCAA--.6170S4
X-Coremail-Antispam: 1UD129KBjvJXoWxZw1DXrWDCw1fZr4xCF47CFg_yoW5Ar43pw
	47Xr95Kw18ZF92va1DCr1UuFyrJ39xKa48KFyxGwnxWw1akF1UXryIga45ZF95tFZ5ta1S
	y3y5Z3Z5ur4DXaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x
	02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFyl42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUk-tIUUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQEGD2slr-5wsQAAsX

The vbus regulator enabled by probe() is never disabled on removal, and
pm_runtime_disable() keeps the suspend callback from doing it, so VBUS
stays powered after unbind. Enable it only in host mode and disable it in
the same condition on removal, matching dwc3_meson_g12a_suspend(). This
also fixes the peripheral case, where probe() enabled the regulator even
though a device port must not drive VBUS, and avoids a second disable
because otg_mode_set() already disables it when switching to device mode.

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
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

