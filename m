Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879877;
	b=Xvy+1Ew9/Yx5qjUzeKvFDLVVVU0STFJ8N1Q2EaeCxy/iMupliLM31iRw8nAvPzSPOgZz
	 XceUBPZ2plbPqDKttYJbkOcJEb3xJYVIKFEOO6NEsvzUgM+k7jWUtEB56MqA7u0E4gbtb
	 aLbMM1s/+bNVq5MZZlA3DXYyG/8HEGTid0SWcS3QW2c0e/T+7uLLgr3LDqoaY5z4wsFJl
	 8tz5nAsoPJN1R/p3Hrgm+r24pkgoUvCwoeEV3SohDrmg43ylSXvaOHOAgUYTN2KhejeqT
	 YZEgDOn+RAE4Odb6AbNeZ4RiNhwLkfHTaiSQLk0UHpWFtgQf9GjSyXdLufUjRbalqqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879877;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HtthD29znsgd5T2aSKgQ693LKl1P8zXOvtD1/gMMsGs=;
	b=BZrUbQFqeqAzEcNAn7s98hQszdAmqAugFqyfeV7nW3PqvKzZyeCRCBTNaLf/ab6mk8+D
	 nzFVL1loJzc91k65ZolGUpJGEDzVgMeZoavUkjxGhZOvv3Tg9Ai31crupFiTzwt5VNW8t
	 kJ0vv537uaYP2dtp15bf0DFhkCG6F3Qsk7LQoBSKH+8ELPm+fz3dQaPz9L/OhqKUZfJbG
	 7cA2sfSra6HiEbjnuUBqT6gbpswjkGloYoT6mc1a4GugQmhvbCVUJjoH9XksOCRarVJHY
	 fOROOJP0oIi1AkfrxSgHieOsQfHz4zPIPP+iSWWRLx5c0tUahLqVm2Txg8TvOifSjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OK20s6N4;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C959606AB39;
	Mon, 21 Dec 2026 19:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C959606AB39
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OK20s6N4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=HtthD29znsgd5T2aSKgQ693LKl1P8zXOvtD1/gMMsGs=;
	b=OK20s6N4GlhVdSF+eUq/dQAprTm+AYy1dc8A/aak6TIY+8mV1b8syINtzdOTJ/
	4aIkgkmK52ukk/f1CeLYBXw/jegOwSDQi6G5S/9Xk6Ww3+5EQ53gC4Y5Q2ZlGJUD
	I2jWCq9IHnNkrG4wPaLoze0FSKAaadKIzvORqGC3nF2Cw=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBHPRg6eClrOaiLAA--.36537S2;
	Tue, 22 Dec 2026 03:04:26 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wD3_1s3eClriq8yAQ--.47680S2;
	Tue, 22 Dec 2026 03:04:24 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH] usb: gadget: max3420_udc: do not hold udc->lock across kthread_stop()
Date: Tue, 22 Dec 2026 03:04:23 +0800
Message-ID: <179787986387.243262.892579999336965583@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgBHPRg6eClrOaiLAA--.36537S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWkWFyfKr4xtF1UKw4xtFb_yoW8Zw4kpF
	WxG3yrJr48Zryv9a1xGw4DZr48G397WryDGFy3KayI9w15uay3JryxAF9avF40kFW3ArsF
	qF1aqrWrAr4vkFJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkIb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUnXeOtUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUEbAAAsc

max3420_remove() acquires udc->lock with spin_lock_irqsave() and calls
kthread_stop(udc->thread_task) while holding that spinlock.  Calling
kthread_stop() in atomic context is invalid because it sleeps waiting for
the kthread to exit, and it deadlocks whenever max3420_thread() attempts
to acquire udc->lock (in max3420_start(), spi_max3420_rwkup(), or when
re-enabling IRQs).

Remove the spin_lock_irqsave(&udc->lock, flags) and
spin_unlock_irqrestore(&udc->lock, flags) around kthread_stop().
usb_del_gadget_udc() has already unregistered the gadget before
kthread_stop() is called, and udc->thread_task is set once during probe
and never modified afterward.

Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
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

 drivers/usb/gadget/udc/max3420_udc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/max3420_udc.c b/drivers/usb/gadget/udc/max3420_udc.c
index 6dbea43022a7..4779d9c74d55 100644
--- a/drivers/usb/gadget/udc/max3420_udc.c
+++ b/drivers/usb/gadget/udc/max3420_udc.c
@@ -1296,15 +1296,10 @@ static int max3420_probe(struct spi_device *spi)
 static void max3420_remove(struct spi_device *spi)
 {
 	struct max3420_udc *udc = spi_get_drvdata(spi);
-	unsigned long flags;
 
 	usb_del_gadget_udc(&udc->gadget);
 
-	spin_lock_irqsave(&udc->lock, flags);
-
 	kthread_stop(udc->thread_task);
-
-	spin_unlock_irqrestore(&udc->lock, flags);
 }
 
 static const struct of_device_id max3420_udc_of_match[] = {

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

