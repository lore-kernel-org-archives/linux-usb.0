Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679946;
	b=LosaDK94HBuN9LfvzRgfrlzjXCFVvokmIzJ2UT8TBk8t+bSJGxMkbkudmmcJWBNll6wB
	 Dcm6bHlVxk+VRwTWScVMBI1VjUGVbzkLOOdTPzhT5Ow400qayzi6vZ+VLiTe4x28XtErS
	 hobhMQYjTWp3+NIK6RLbl8hg/ydc6pU92Fe2IdlHDuwHMBYMrI7pD/943S9cwcFL6HRVf
	 bLoREQYtgvPBIzII+qnQkjbzYSv/x5gwGIh4iYcTW+qNuw4IojVO6HfnWqQ5O4tA98eHC
	 muALwOkLq8ZhxzvlLXu9PR9OoR6zFgXSL6blRSyTzarXu3GP33fPEduRTsjiyfdPDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679946;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RxZAggfN/wh6KwWUqBNzrQkU/tseF7KU2XNlKd4iFHA=;
	b=xu6yiuWtwCsiZC0gAo9UuTbqNNs4+KrNtkgjv0mLFKd7OH9UnNnbw5i5mLecJJgcLprD
	 GBE5hgqWCD1fHppYgwTI7RWDLAn090Q6HR/ulm+lQWcJBhJnWccWIktMKB5It4eUJNXrS
	 e2iqrcDUigiFPdkxWCXY8ME88eH5S1Mhga6PGbSEkzzMsaLS2kvAt2gFtSz8/md0fE7fZ
	 d/zAC3cotleEyW9lxyo8A5animdOFGWQ+GmuLWIKFEGIvhJEo2Q3KKzK/8TU244fZEE/t
	 paxCYbbLltECy6hGhny2UqLqq62LrDLEKIW1nC9QneXTTXRtXHN/8bYlkSPYMvmVXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EIbZoFn0;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A8FF606A333;
	Sat, 19 Dec 2026 11:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EIbZoFn0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=RxZAggfN/wh6KwWUqBNzrQkU/tseF7KU2X
	NlKd4iFHA=; b=EIbZoFn0rRcyIxBKHz63qj2R+NdzQObAeV1DXH/C8Ucrj2al3+
	rHCiPYqZ7/kHooP9dvdWR7VvOZ9qS6n1r0S0ix7XlOnnpOiQB4Xy2NJLEPhKRts/
	NaRUo6Y5V4FjDEVwiFEcmwiJ912jJgg4nh6c+0QJm1g64vzhmOiTG6SZA=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQCHEb1DayZrR9QCAA--.7485S2;
	Sat, 19 Dec 2026 19:32:19 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] usb: phy: twl6030-usb: disable usb3v3 before releasing it
Date: Sat, 19 Dec 2026 19:32:22 +0800
Message-ID: <179767994211.20068.17367957203254547627@mail.zgclab.edu.cn>
In-Reply-To: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
References: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQCHEb1DayZrR9QCAA--.7485S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFWxAr4kZF15Cw45Kr4kJFb_yoW7JF4xpr
	Z8Wa90yFWvgryfKa9rCF4IyFn8Crykt343Ar97Gay5Xa45Z3ZFg34kJryFvF10qrZ5Zrn8
	tFW3uF4rGF4UZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWU
	AwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
	Hmh3UUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgMGD2slsS+KYAABsz

The VBUS and ID interrupt handlers enable usb3v3 and record the state in
twl->asleep, but both remove and the probe error path only call
regulator_put(), which warns on the still-held enable count and leaves the
LDO powered. Unbinding with a cable connected therefore leaks the enabled
rail and pollutes dmesg with the enable_count warning.

Make twl->asleep track the enable state accurately and disable usb3v3 on
teardown when it was enabled. Guard the enable with !twl->asleep, set
twl->asleep only after regulator_enable() succeeds, and serialize the
asleep and usb3v3 transitions with a mutex, since twl6030_status_work()
and the threaded IRQ handlers can run concurrently while
regulator_enable() and regulator_disable() sleep across I2C.

Fixes: 6dc2503b81a0 ("usb: otg: enable regulator only on cable/device connect")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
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

 drivers/usb/phy/phy-twl6030-usb.c | 35 +++++++++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6030-usb.c
index 9bfcb2c1dfd0..66497b3cfc26 100644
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
+	struct mutex		regulator_lock; /* serializes asleep and usb3v3 */
 	bool			vbus_enable;
 };
 
@@ -215,11 +217,16 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
 						CONTROLLER_STAT1);
 	if (!(hw_state & STS_USB_ID)) {
 		if (vbus_state & VBUS_DET) {
-			ret = regulator_enable(twl->usb3v3);
-			if (ret)
-				dev_err(twl->dev, "Failed to enable usb3v3\n");
+			mutex_lock(&twl->regulator_lock);
+			if (!twl->asleep) {
+				ret = regulator_enable(twl->usb3v3);
+				if (ret)
+					dev_err(twl->dev, "Failed to enable usb3v3\n");
+				else
+					twl->asleep = 1;
+			}
+			mutex_unlock(&twl->regulator_lock);
 
-			twl->asleep = 1;
 			status = MUSB_VBUS_VALID;
 			twl->linkstat = status;
 			ret = musb_mailbox(status);
@@ -232,10 +239,12 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
 				ret = musb_mailbox(status);
 				if (ret)
 					twl->linkstat = MUSB_UNKNOWN;
+				mutex_lock(&twl->regulator_lock);
 				if (twl->asleep) {
 					regulator_disable(twl->usb3v3);
 					twl->asleep = 0;
 				}
+				mutex_unlock(&twl->regulator_lock);
 			}
 		}
 	}
@@ -254,11 +263,16 @@ static irqreturn_t twl6030_usbotg_irq(int irq, void *_twl)
 	hw_state = twl6030_readb(twl, TWL6030_MODULE_ID0, STS_HW_CONDITIONS);
 
 	if (hw_state & STS_USB_ID) {
-		ret = regulator_enable(twl->usb3v3);
-		if (ret)
-			dev_err(twl->dev, "Failed to enable usb3v3\n");
+		mutex_lock(&twl->regulator_lock);
+		if (!twl->asleep) {
+			ret = regulator_enable(twl->usb3v3);
+			if (ret)
+				dev_err(twl->dev, "Failed to enable usb3v3\n");
+			else
+				twl->asleep = 1;
+		}
+		mutex_unlock(&twl->regulator_lock);
 
-		twl->asleep = 1;
 		twl6030_writeb(twl, TWL_MODULE_USB, 0x1, USB_ID_INT_EN_HI_CLR);
 		twl6030_writeb(twl, TWL_MODULE_USB, 0x10, USB_ID_INT_EN_HI_SET);
 		status = MUSB_ID_GROUND;
@@ -363,6 +377,7 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 
 	/* init spinlock for workqueue */
 	spin_lock_init(&twl->lock);
+	mutex_init(&twl->regulator_lock);
 
 	err = twl6030_usb_ldo_init(twl);
 	if (err) {
@@ -403,6 +418,8 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 err_free_irq1:
 	free_irq(twl->irq1, twl);
 err_put_regulator:
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);
 
 	return status;
@@ -419,6 +436,8 @@ static void twl6030_usb_remove(struct platform_device *pdev)
 			REG_INT_MSK_STS_C);
 	free_irq(twl->irq1, twl);
 	free_irq(twl->irq2, twl);
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);
 	cancel_work_sync(&twl->set_vbus_work);
 }

