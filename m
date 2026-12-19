Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683151;
	b=5jzpkJxPq8Uxevk5aBaquDgfW+TSq7f03+Xqjzt+HZhjUb/h58q5ClOEVjrIHb9kJGL+
	 JI2kSI7z69KPRohHWsy8t22g7oLTvehpjcsbnxfZRTyRfKRMqEwY0dPNUi0+XKUtaKNuo
	 mGQI/FTmzcNlk3cV3I2iZl3NkTk9IO+WZEZk8fA/1lo/Y9UvjVtg4qTNzoMbJ5gTzvCjo
	 JicsTkIyLTub5C99oGThN8AhnClPNDF0G++tAlTIH3CogjTRibEV/lvopyIXRFbFqoiG8
	 7+CqL0oGfYlCYpuhzjETb+rxI7neQwUnNgX/en2xP+aG/wIaxg9wruDTLC3H2qjuj1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683151;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YkaAkAR54VEF5fPHsUSuO1jKBWcs6xmAed6hjV2z1n4=;
	b=2eNur2dXdxYDUpBg26hsdAMPFhH1Dui35tiKnepv65ORGv5qi8HiZvK70CLtjV4Vs5Pa
	 TRmRi2eKoKS37z51X1AML5fZlLHjQp9l7MMXKfWMtEE5IqA02CQpZ2/90mCQj8YmAA95J
	 di4oMh/7rOwnHnz1WbQSKYuorhhDmof74nh1GEoFnkJo0vEfzuH0J9l71KKuUrzlpugCV
	 /xT8LZMT0YIDl3gHg11OpycqKC85uKUUKEX3FmPL1Nbd8oi8cc20/LX5DGsNyzLVbbP06
	 nGooPzQSBzTG8PEbtw88pkOMTYPcoIuvO/CE6LvyzBR3whX9vEDCN9tLsXURIvZe2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C0OHqF98;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 791F0606A32F;
	Sat, 19 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=C0OHqF98
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=YkaAkAR54VEF5fPHsUSuO1jKBWcs6xmAed
	6hjV2z1n4=; b=C0OHqF98ZfoiM48SnS8FUAxzSHV3axX6rrZqIwfeYMdnvFTnUm
	QcDf91SdQzGiySHYj/ttbl/VvoclpKN8Z1NHBvKNEk4vy/l33Q3/Blx7e75Fgyqi
	q1Fd6n5PjFKIvZEN61o/SPlf8uoKJApj+9moV+aiArTlDrOemRyylGtWU=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQA3Cz_JdyZrx3YCAA--.6861S2;
	Sat, 19 Dec 2026 20:25:45 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] usb: phy: twl6030-usb: disable usb3v3 before releasing it
Date: Sat, 19 Dec 2026 20:25:48 +0800
Message-ID: <179768314819.672.16318086955629464168@mail.zgclab.edu.cn>
In-Reply-To: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
References: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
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
X-CM-TRANSID:ywQGZQA3Cz_JdyZrx3YCAA--.6861S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Gw1UJw43JryftFW8uFW5GFg_yoWxuF4kpF
	WUWa1YyFW0q34xKayxCF4IyF15Crn7t34fG34xK3y5Xa4Yv3ZI934kAFyFyF48XrZ8ZrnI
	yF4avayfGF47AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWU
	AwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUY
	jL9UUUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgMGD2slsS+KYAAEs2

The VBUS and ID interrupt handlers enable usb3v3 and record the state in
twl->asleep, but both remove and the probe error path only call
regulator_put(), which warns on the still-held enable count and leaves the
LDO powered. Unbinding with a cable connected therefore leaks the enabled
rail and pollutes dmesg with the enable_count warning.

Guard regulator_enable() with !twl->asleep, set twl->asleep only after it
succeeds, and disable usb3v3 on teardown when it was enabled. Hold
twl->regulator_lock across the full handler bodies so the hardware reads,
linkstat update, musb_mailbox() notification and regulator transition are
serialized against twl6030_status_work() and the other handler, which can
otherwise invert the link and power states. Drop the redundant
twl->asleep = 0 in probe, which can clobber an enable done by an
interrupt firing between request_threaded_irq() and that assignment.
Mask the TWL6030_CHARGER_CTRL_INT_MASK interrupt in remove() to mirror
twl6030_enable_irq(), so a VBUS event latched across unbind/rebind cannot
fire the handler before the driver is set up again.

Fixes: 6dc2503b81a0 ("usb: otg: enable regulator only on cable/device connect")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Hold twl->regulator_lock across the full bodies of twl6030_usb_irq() and
  twl6030_usbotg_irq(), serializing the hardware reads, linkstat update,
  musb_mailbox() notification and regulator transition so a stale
  disconnect cannot power off usb3v3 after a concurrent reconnect (Sashiko
  AI review).
- Remove the redundant twl->asleep = 0 in probe, which could clobber an
  enable performed by an interrupt firing before the assignment (Sashiko
  AI review).
- Mask the TWL6030_CHARGER_CTRL_INT_MASK interrupt in remove() to mirror
  twl6030_enable_irq(), so a VBUS event latched across unbind/rebind cannot
  fire the handler before the driver is ready.
Changes in v3:
- Serialize the twl->asleep and usb3v3 transitions with a mutex, since
  twl6030_status_work() and the threaded IRQ handlers race on the
  check-then-act while regulator_enable()/disable() sleep across I2C
  (Sashiko AI review).
- Point the Fixes: trailer at 6dc2503b81a0 ("usb: otg: enable regulator
  only on cable/device connect"), the commit that moved the regulator
  enable into the interrupt handlers and removed the remove-side disable
  (Sashiko AI review).
Changes in v2:
- Guard regulator_enable() with !twl->asleep and set twl->asleep only on
  success, so the teardown regulator_disable() stays balanced when the
  interrupt fires more than once or regulator_enable() fails (Sashiko AI
  review).

 drivers/usb/phy/phy-twl6030-usb.c | 44 +++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6030-usb.c
index 9bfcb2c1dfd0..2219d4de0a59 100644
--- a/drivers/usb/phy/phy-twl6030-usb.c
+++ b/drivers/usb/phy/phy-twl6030-usb.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/io.h>
 #include <linux/usb/musb.h>
@@ -94,6 +95,7 @@ struct twl6030_usb {
 	int			irq2;
 	enum musb_vbus_id_status linkstat;
 	u8			asleep;
+	struct mutex		regulator_lock; /* serializes asleep, linkstat and usb3v3 */
 	bool			vbus_enable;
 };
 
@@ -209,17 +211,22 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
 	u8 vbus_state, hw_state;
 	int ret;
 
+	mutex_lock(&twl->regulator_lock);
+
 	hw_state = twl6030_readb(twl, TWL6030_MODULE_ID0, STS_HW_CONDITIONS);
 
 	vbus_state = twl6030_readb(twl, TWL_MODULE_MAIN_CHARGE,
 						CONTROLLER_STAT1);
 	if (!(hw_state & STS_USB_ID)) {
 		if (vbus_state & VBUS_DET) {
-			ret = regulator_enable(twl->usb3v3);
-			if (ret)
-				dev_err(twl->dev, "Failed to enable usb3v3\n");
+			if (!twl->asleep) {
+				ret = regulator_enable(twl->usb3v3);
+				if (ret)
+					dev_err(twl->dev, "Failed to enable usb3v3\n");
+				else
+					twl->asleep = 1;
+			}
 
-			twl->asleep = 1;
 			status = MUSB_VBUS_VALID;
 			twl->linkstat = status;
 			ret = musb_mailbox(status);
@@ -232,6 +239,7 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
 				ret = musb_mailbox(status);
 				if (ret)
 					twl->linkstat = MUSB_UNKNOWN;
+
 				if (twl->asleep) {
 					regulator_disable(twl->usb3v3);
 					twl->asleep = 0;
@@ -239,6 +247,9 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
 			}
 		}
 	}
+
+	mutex_unlock(&twl->regulator_lock);
+
 	sysfs_notify(&twl->dev->kobj, NULL, "vbus");
 
 	return IRQ_HANDLED;
@@ -251,14 +262,19 @@ static irqreturn_t twl6030_usbotg_irq(int irq, void *_twl)
 	u8 hw_state;
 	int ret;
 
+	mutex_lock(&twl->regulator_lock);
+
 	hw_state = twl6030_readb(twl, TWL6030_MODULE_ID0, STS_HW_CONDITIONS);
 
 	if (hw_state & STS_USB_ID) {
-		ret = regulator_enable(twl->usb3v3);
-		if (ret)
-			dev_err(twl->dev, "Failed to enable usb3v3\n");
+		if (!twl->asleep) {
+			ret = regulator_enable(twl->usb3v3);
+			if (ret)
+				dev_err(twl->dev, "Failed to enable usb3v3\n");
+			else
+				twl->asleep = 1;
+		}
 
-		twl->asleep = 1;
 		twl6030_writeb(twl, TWL_MODULE_USB, 0x1, USB_ID_INT_EN_HI_CLR);
 		twl6030_writeb(twl, TWL_MODULE_USB, 0x10, USB_ID_INT_EN_HI_SET);
 		status = MUSB_ID_GROUND;
@@ -272,6 +288,8 @@ static irqreturn_t twl6030_usbotg_irq(int irq, void *_twl)
 	}
 	twl6030_writeb(twl, TWL_MODULE_USB, status, USB_ID_INT_LATCH_CLR);
 
+	mutex_unlock(&twl->regulator_lock);
+
 	return IRQ_HANDLED;
 }
 
@@ -363,6 +381,7 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 
 	/* init spinlock for workqueue */
 	spin_lock_init(&twl->lock);
+	mutex_init(&twl->regulator_lock);
 
 	err = twl6030_usb_ldo_init(twl);
 	if (err) {
@@ -393,7 +412,6 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 		goto err_free_irq1;
 	}
 
-	twl->asleep = 0;
 	twl6030_enable_irq(twl);
 	schedule_delayed_work(&twl->get_status_work, HZ);
 	dev_info(&pdev->dev, "Initialized TWL6030 USB module\n");
@@ -403,6 +421,8 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 err_free_irq1:
 	free_irq(twl->irq1, twl);
 err_put_regulator:
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);
 
 	return status;
@@ -417,8 +437,14 @@ static void twl6030_usb_remove(struct platform_device *pdev)
 		REG_INT_MSK_LINE_C);
 	twl6030_interrupt_mask(TWL6030_USBOTG_INT_MASK,
 			REG_INT_MSK_STS_C);
+	twl6030_interrupt_mask(TWL6030_CHARGER_CTRL_INT_MASK,
+			       REG_INT_MSK_LINE_C);
+	twl6030_interrupt_mask(TWL6030_CHARGER_CTRL_INT_MASK,
+			       REG_INT_MSK_STS_C);
 	free_irq(twl->irq1, twl);
 	free_irq(twl->irq2, twl);
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);
 	cancel_work_sync(&twl->set_vbus_work);
 }

