Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672409;
	b=oFFFX61TMUiMfO9FQdD8CxDwLkf4Je2MRB6Y+AzD85/2YWxHNubOuhpMpgu8E5tHNrSf
	 s0hEHFppeV9X1YhQrW9dBBMD9ieYG4GmLx0yFlPJ0JpMSnAbdRQe0uFtVM7FgLD9E04Kc
	 BXUy9+GhszM7Gpp6eViVrsE0SipFlIuKKSmqJnrxgkMqlSTTw3PfsOSEMoe10XVK6nS3R
	 93J/gt6Vi53W5zi03xCe38F9pwTOKnB+OPtfJvMAWZ68YycM7+RednKKGSvzEZbN3krxK
	 Zj0G2m88YuLwzepTg1WcZy4iX9GRP0c/fkWzLx9B6Uxx7KKZuel96GoPEH8nlxY88jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672409;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=SLHfmD7yjAXobZQvB5BURoAPYgwqKIOBlw33VZ+xF7M=;
	b=JOX5BuRzou5VJdU4I75G3DAd49lxTIa9jqdfwjfXzlroy5YWXOQpvTo/eqSBwmQPvQlm
	 oQrrZukXDAEFZJFLC9aoEPKGSn/xe9HP0knhg8wpwlAZy2Xhwt1XYAYFI6bVWPzwP8gMs
	 NXNr+W+REpyVV0qPZsupj9+GWU63vbeMGklarAqZoTKhAiqiVJ6Xbk9vGy/CE8G8Reof8
	 +T29wM9pTDr8fjhmkgaFmVTjSmTvVFkrTkxjysp+s2r2q+//dBft1arlVrsjg7j7HW2ZI
	 6Dz682ExfDka4W5iPhViONuSOgIfDNOEPcDxlLnDjAfaBfZVm5CHlihB5w8XA+Xzmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bnblCLLG;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9604A606A32F;
	Sat, 19 Dec 2026 09:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9604A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bnblCLLG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=SLHfmD7yjAXobZQvB5BURoAPYgwqKIOBlw
	33VZ+xF7M=; b=bnblCLLGCabgxWeowR9TaGrMjlAEsayfhq2IwS96PWBTbJ1PRY
	f+3GF0lz0AgXFcInRCl4gUP12f2E/hO+Guh1KsR5sMl6lSmxfTaR2iCRwzzBPNCc
	Vr/sQt642dyAb8LWAXT/l0uoanr7CNm4iI7857/3D3LjbLZmkIRwS3T4M=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQB3Sz_TTSZrtfEBAA--.5260S2;
	Sat, 19 Dec 2026 17:26:43 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: phy: twl6030-usb: disable usb3v3 before releasing it
Date: Sat, 19 Dec 2026 17:26:46 +0800
Message-ID: <179767240621.12124.2249534024608629775@mail.zgclab.edu.cn>
In-Reply-To: <1795076108884-14-6a4060a6@mail.zgclab.edu.cn>
References: <1795076108884-14-6a4060a6@mail.zgclab.edu.cn>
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
X-CM-TRANSID:ywQGZQB3Sz_TTSZrtfEBAA--.5260S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFWxAr4DGrWDtr1xGFWDtwb_yoW5tF1Dpa
	yDWanYyryvgr93K3yxCF4xt3WrCrZ7t343CFZ7G3y5X3W5Z3ZFg34kAryFvF48XF95XrnF
	yrW3uFWxGF4DGF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWU
	AwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
	LvKUUUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQMGD2slr-53EwAAsw

The VBUS and ID interrupt handlers enable usb3v3 and record the state in
twl->asleep, but both remove and the probe error path only call
regulator_put(), which warns on the still-held enable count and leaves the
LDO powered. Unbinding with a cable connected therefore leaks the enabled
rail and pollutes dmesg with the enable_count warning.

Disable usb3v3 on teardown when twl->asleep indicates it was enabled, and
make twl->asleep track the enable state accurately: only enable the
regulator when it is not already enabled, and set asleep only after
regulator_enable() succeeds. This keeps the enable count balanced when the
interrupt fires repeatedly or the enable fails.

Fixes: c33fad0c3748 ("usb: otg: Adding twl6030-usb transceiver driver for OMAP4430")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v2:
- Guard regulator_enable() with !twl->asleep and set twl->asleep only on
  success, so the teardown regulator_disable() stays balanced when the
  interrupt fires more than once or regulator_enable() fails (Sashiko AI
  review).

 drivers/usb/phy/phy-twl6030-usb.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/phy/phy-twl6030-usb.c b/drivers/usb/phy/phy-twl6030-usb.c
index 9bfcb2c1dfd0..9c8f63611ab3 100644
--- a/drivers/usb/phy/phy-twl6030-usb.c
+++ b/drivers/usb/phy/phy-twl6030-usb.c
@@ -215,11 +215,14 @@ static irqreturn_t twl6030_usb_irq(int irq, void *_twl)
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
@@ -254,11 +257,14 @@ static irqreturn_t twl6030_usbotg_irq(int irq, void *_twl)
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
@@ -403,6 +409,8 @@ static int twl6030_usb_probe(struct platform_device *pdev)
 err_free_irq1:
 	free_irq(twl->irq1, twl);
 err_put_regulator:
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);

 	return status;
@@ -419,6 +427,8 @@ static void twl6030_usb_remove(struct platform_device *pdev)
 			REG_INT_MSK_STS_C);
 	free_irq(twl->irq1, twl);
 	free_irq(twl->irq2, twl);
+	if (twl->asleep)
+		regulator_disable(twl->usb3v3);
 	regulator_put(twl->usb3v3);
 	cancel_work_sync(&twl->set_vbus_work);
 }

---

Note: this driver is a TWL6030 PMIC MFD subdevice and the leak is triggered
by physical cable (ID/VBUS) events, so it cannot be reproduced under QEMU;
the fix follows directly from the code path above. The vulnerability was
found by static analysis.

