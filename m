Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922026;
	b=VG3w2ndqW4rXmKXb+crSbRKNYp1Qq9uA52PzczhgCJHgl4MrfQCpTAa/T0Rlwlaq/oJ6
	 q3BLhZBsxGHCyIboYHA1tGfFvPjcr7Iao0U7wyW8EUV9Ipz6kWEMknaYvhaTt4hbm8Bvb
	 KYGiiEg0VWOmKQgJ4fui9gLoJ+6V2rOt8oDhGgIUquLXPIZCZq/SqZBae9bGnvuOu3UzB
	 EXqGO+13oTTgR2OGy2axBeUGFTFxtSEySY++YezEX62Wtv7EEmcqpi+x4uCZtV0NejkJq
	 oJMipGkJ0PoEhNsEWA4jH7XT0TuLnGUoYdGLdQiEN3AyS0F1KTBf6YKgB2OqUiHEjfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922026;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kQSgPzkkrIOh9d+JuCe87Wi/TUwbph4zjH4RgUblTME=;
	b=JA2qTh4YiLRCpY9dWelMvf1+51+soPC17Egdn+61vbUn02Yo01E5J7Zj1jCqGbV8XTrK
	 siRw9nNVUQjlBJ+FVxmNX74+bz2yS6rHbog6/3pR2QGIHQOvR9eBiuPipUMysHsudVMIG
	 NcQyBO36+L7oCrlPM6kNAjW40UpWIXH6CB6n2mHPo+4sIxDosx8cc0CVVu4ei24LSA8/v
	 HWu62w5+46nwgZO73q4S1HLq6kSQBs7LnG0lplsxILmqkEYA9omcb0oxl+vl6wP2gRglf
	 4NXGerJuEYwa9iug/Co1YrKdarclDA2CJ3K04LgsLGMW4x3R2M334rFceIh6no6m+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mnaoFtBT;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A149606A68A;
	Tue, 22 Dec 2026 06:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A149606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mnaoFtBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=kQSgPzkkrIOh9d+JuCe87Wi/TUwbph4zjH4RgUblTME=;
	b=mnaoFtBTnY/YcMalG34gu6YoFqTxi1TU7JQ/qlgtysf4G3e7Ds932MQWm5537a
	gMzLrLXnNic8CgaRDXSFeVLzqltEClu2j5JAG3BTj3onatsejjDcejumKIcUQHVN
	HfutT6O3A8Qo5L3n9YyyW59EFR8v2XXRwLG2N9n0lSiU8=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgD36xbgHCprt2eMAA--.54514S2;
	Tue, 22 Dec 2026 14:46:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct3eHCprn4kdAQ--.53215S2;
	Tue, 22 Dec 2026 14:46:55 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] usb: dwc2: take hsotg->lock around dwc2_gadget_exit_clock_gating()
Date: Tue, 22 Dec 2026 14:46:55 +0800
Message-ID: <179792201517.243262.12138865342699440840@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgD36xbgHCprt2eMAA--.54514S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAr1fWF1rCrWDury3Kr4fGrg_yoW5tF1fpa
	yxGFyFkw18Xr4qqw47JF4q9Fs5Ww4fX3y7ur17Ga1rZw4rZryrXFyrKFyFvr90qFyft3ZF
	kF1ktr4FkrWDA3DanT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8
	Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
	xUfeTYUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcJCGspRmUgMwABs0

dwc2_gadget_exit_clock_gating() invokes call_gadget(hsotg, resume),
which expects hsotg->lock to be held and performs spin_unlock(&hsotg->lock)
followed by spin_lock(&hsotg->lock).  Unlike dwc2_hsotg_udc_stop() and
the interrupt/DRD callers, dwc2_driver_remove() and
_dwc2_hcd_urb_enqueue() call dwc2_gadget_exit_clock_gating() without
holding hsotg->lock.

When a gadget driver with a ->resume callback is bound, calling
dwc2_gadget_exit_clock_gating() unlocked corrupts the spinlock state and
returns with hsotg->lock held.  In dwc2_driver_remove(), the subsequent
call to dwc2_hcd_remove() -> dwc2_hcd_release() -> dwc2_hcd_free() ->
cancel_work_sync(&hsotg->wf_otg) then deadlocks against
dwc2_conn_id_status_change(), which acquires hsotg->lock.  In
_dwc2_hcd_urb_enqueue(), subsequent acquisition of hsotg->lock
self-deadlocks.

Acquire and release hsotg->lock with spin_lock_irqsave/restore() around
dwc2_gadget_exit_clock_gating() in both dwc2_driver_remove() and
_dwc2_hcd_urb_enqueue(), matching dwc2_hsotg_udc_stop().

Fixes: 16c729f90bdf ("usb: dwc2: Allow exit clock gating in urb enqueue")
Fixes: 401411bbc4e6 ("usb: dwc2: Add exit clock gating before removing driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/usb/dwc2/hcd.c      | 7 +++++--
 drivers/usb/dwc2/platform.c | 9 +++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/dwc2/hcd.c b/drivers/usb/dwc2/hcd.c
index 40ab50538334..6e3061697876 100644
--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -4670,10 +4670,13 @@ static int _dwc2_hcd_urb_enqueue(struct usb_hcd *hcd, struct urb *urb,
 
 	if (hsotg->params.power_down == DWC2_POWER_DOWN_PARAM_NONE &&
 	    hsotg->bus_suspended && !hsotg->params.no_clock_gating) {
-		if (dwc2_is_device_mode(hsotg))
+		if (dwc2_is_device_mode(hsotg)) {
+			spin_lock_irqsave(&hsotg->lock, flags);
 			dwc2_gadget_exit_clock_gating(hsotg, 0);
-		else
+			spin_unlock_irqrestore(&hsotg->lock, flags);
+		} else {
 			dwc2_host_exit_clock_gating(hsotg, 0);
+		}
 	}
 
 	if (!ep)
diff --git a/drivers/usb/dwc2/platform.c b/drivers/usb/dwc2/platform.c
index 3df9b198d1b2..aecf22cd563e 100644
--- a/drivers/usb/dwc2/platform.c
+++ b/drivers/usb/dwc2/platform.c
@@ -332,10 +332,15 @@ static void dwc2_driver_remove(struct platform_device *dev)
 	/* Exit clock gating when driver is removed. */
 	if (hsotg->params.power_down == DWC2_POWER_DOWN_PARAM_NONE &&
 	    hsotg->bus_suspended && !hsotg->params.no_clock_gating) {
-		if (dwc2_is_device_mode(hsotg))
+		if (dwc2_is_device_mode(hsotg)) {
+			unsigned long flags;
+
+			spin_lock_irqsave(&hsotg->lock, flags);
 			dwc2_gadget_exit_clock_gating(hsotg, 0);
-		else
+			spin_unlock_irqrestore(&hsotg->lock, flags);
+		} else {
 			dwc2_host_exit_clock_gating(hsotg, 0);
+		}
 	}
 
 	dwc2_debugfs_exit(hsotg);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

