Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884351;
	b=ZtTFzJdChZzcP60kFamTaFhjU1BJ2ss9Ewa3HQFWQJLm8oftKdrqMN3tk9mIkKuHxXiA
	 nWa9PZ+X8B4cYB+jPKmuDFyYdrk06zO0jfzAfTqTD+cx9D7fYuLZG8ykWPnwV3Hfvl1zI
	 cN9otbliFnOVzVlbYgedmm8uzsgPKrIIhcsUZLZW2cK3L4s0WV0dfx8l0sKaY80+s/41d
	 6cy6unTl/RRGUJZAXYNA3yk8Zu2xklevCtA3cgEHEwQeVASAaAGpP8tr0mSgUGNJfFt+4
	 ZuNvTNAFdSEYwsAjLWhdra5pH2Z/bCe35oDFusJRlHqLdaxT13FVbpTF64m4vXs32+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884351;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CkaGO/kBE6DI2skNndIwkiRc0nZDtSYEAVoApvCkSxw=;
	b=GgzMmQw4Yh4FOZ/ZzCeAeXP3T6v0aiC3x7rIbxlOtVv3MxyCtuAb90ams1t1VjqOsZ4p
	 F6BcaZIju8v/rwH8SLK+gGcwd3AFJInY2SlaSggAxt1EF9SofuxmH+vOyXV9QRwmvLtgz
	 u132jJICSguCjL3p4YGNQUl9DxsuID6IJRIfHWdu/6oQRt1cveoFKkbaMCp3Q4WnHzLFU
	 EnTobl18vev4mFtIaPWEHXE00FrIgNUp5W4sMvilPd2Rfl/Y7T7/6P/cVTB6BwH+GZTyk
	 KI9koRFBMB0MnJoz4TakEhiv/hHrhhT8f0R4e/78mXTYmM22I42tw4vEL6hmnUfwFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qClqqfFT;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06DEC606A31A;
	Mon, 21 Dec 2026 20:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qClqqfFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=CkaGO/kBE6DI2skNndIwkiRc0nZDtSYEAVoApvCkSxw=;
	b=qClqqfFTg5EovZJUp7q0UzSP56pQyqQjdB3OalvkmzVFE1HmVzvv/6tMwwKeCI
	SSm+O43xkCQFtJcYkLhnjQvKphwquhiRR1gJRABAZ7cXCq/4XAaZ//eefsPmj5bv
	UuMGNrVymTWBjxEIOWCyz4KeC7ZvwY4yy1U5Jxtds8H80=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXjRi6iSlrWrqLAA--.36663S2;
	Tue, 22 Dec 2026 04:19:06 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHpaG4iSlr_eEyAQ--.17475S2;
	Tue, 22 Dec 2026 04:19:06 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] usb: host: max3421-hcd: do not hold hcd lock across kthread_stop()
Date: Tue, 22 Dec 2026 04:19:05 +0800
Message-ID: <179788434501.243262.15742925596320888846@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXjRi6iSlrWrqLAA--.36663S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uw47Gr4fKw47Aw4DtFyfXrb_yoW8uF43pa
	9rW34rGr18Cry09r18Wa18XFW8K34kWryUWFyfG34xZw43ua15XryxAasavF45GFnxX3WY
	yF17XrWrCrsFkF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUFbQAAsc

max3421_remove() acquires max3421_hcd->lock with spin_lock_irqsave()
and calls kthread_stop(max3421_hcd->spi_thread) while holding that
spinlock.  Calling kthread_stop() in atomic context is invalid because
it sleeps waiting for the kthread to exit, and it deadlocks whenever
max3421_spi_thread() attempts to acquire max3421_hcd->lock (such as in
max3421_handle_irqs(), max3421_detect_conn(), or max3421_urb_done()).

Remove the spin_lock_irqsave(&max3421_hcd->lock, flags) and
spin_unlock_irqrestore(&max3421_hcd->lock, flags) around kthread_stop().
usb_remove_hcd() has already torn down the host controller before
kthread_stop() is called, and max3421_hcd->spi_thread is set once during
probe and never modified afterward.

Fixes: 2d53139f3162 ("Add support for using a MAX3421E chip as a host driver.")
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

 drivers/usb/host/max3421-hcd.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/host/max3421-hcd.c b/drivers/usb/host/max3421-hcd.c
index 11c0d0e1f48d..dd9109dee289 100644
--- a/drivers/usb/host/max3421-hcd.c
+++ b/drivers/usb/host/max3421-hcd.c
@@ -1936,19 +1936,14 @@ max3421_remove(struct spi_device *spi)
 {
 	struct max3421_hcd *max3421_hcd;
 	struct usb_hcd *hcd;
-	unsigned long flags;
 
 	max3421_hcd = spi_get_drvdata(spi);
 	hcd = max3421_to_hcd(max3421_hcd);
 
 	usb_remove_hcd(hcd);
 
-	spin_lock_irqsave(&max3421_hcd->lock, flags);
-
 	kthread_stop(max3421_hcd->spi_thread);
 
-	spin_unlock_irqrestore(&max3421_hcd->lock, flags);
-
 	free_irq(spi->irq, hcd);
 
 	usb_put_hcd(hcd);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

