Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490871;
	b=tqYRD9xayr1n5DxLhpBf8ADBSY7L77jQUnkXCTPELfS4yR0tQbXSnZzZ0xqxJC82laIk
	 wG8lCiqRIF32FEKXb2VSBk9zEGxQZjAHCcWY9wdGSLJrqeQABnSGtEdcDQcD9iFmctjtl
	 bjBh8lssMV4cXq+oCOVUm0B65r3KHHbbdC8Hs+tJe6Djs+DGJVI15cb5KP2sdOG44DGTQ
	 KYhhSZdRvr9O2tYGY7d0bJzj5Udy7nT9401mL/KfbM5JcDDuPCIP9t2wYRdy1cWNieaum
	 NWrZbqtuaQxzqAXncz5ELBOBtRypWkAYcSnh0arQiY7HWLkkHH2T8WWIAC5mLZv/HWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1jgpiTQvAw1gWPs+6gZTvham2J8xVf1xvJxcRQNTwr4=;
	b=5YqFNTMMI5dvQXPiuPu3F9CqcIM0JxdlcnwFRDtLtswyf/dwh+8VJyr44YshzbloaT5Q
	 IC5fPYUEsqGzs8TpsJWCScGekZdDKzTUG/QOfRHdNMdBnG3Wwll3LCDgAZhnpkqIqmp8N
	 L3ZbVg2xx3znJSKblZ3fsVhYIEtZae9Q0k0qL1lRwBhYTgYWvUh5ildFq4ySiKyWAzk8Y
	 qCnRAjC8TL9hm4vIw0XBxOEDHmZiw7ikm+t9l8TG0grQX9AcxAQIqXpqI4cIWZhUkF/td
	 SJDjoDsMurvHdkwrF6yHmK7XNkuWlxWGaGs2WfDboNmuqckkzEoPVM6ZWhYFpxq0Ttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="NM6/dwka";
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95B3E606A31F;
	Mon, 28 Dec 2026 20:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=NM6/dwka
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=1jgpi
	TQvAw1gWPs+6gZTvham2J8xVf1xvJxcRQNTwr4=; b=NM6/dwkacFg39fxmpoxJK
	jGJyRNDz61gNIowwT80c4PlVqgJyNXma2R3oFVlFYF4cOwhjtrLg/40ibFJmDs21
	jSbRQVOFpodONte+1pLohluqncA5BKRTNQgvEON0lOve7QZX8KltjYQx9nHrnH22
	TpI9+rAe+kkq9i+qJYY1cA=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQA3krfwyjJrCcgqAA--.20364S2;
	Tue, 29 Dec 2026 04:47:44 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: David Mosberger <davidm@egauge.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: host: max3421-hcd: Stop the SPI thread outside the spinlock
Date: Tue, 29 Dec 2026 04:47:36 +0800
Message-ID: <20261228204736.69200-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yQQGZQA3krfwyjJrCcgqAA--.20364S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr13AF4DGFWDGrWkJryxKrg_yoW8Gry8pa
	yDW34UGrW8CrWjqrn5Wa18XFy8K34kWryUWFyxGw1rZ3y5uan5Xry8Cas3ZF15WrnIga1a
	qFy7XrZ8CFsrtF7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x07jqVbkUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

max3421_remove() calls kthread_stop() with interrupts disabled and
max3421_hcd->lock held. Waiting for the thread to exit can sleep.
It can also deadlock if the thread needs the lock to finish an URB
or select another one before checking kthread_should_stop().

The locked region contains only kthread_stop(). Drop the lock
around it, as in the probe error path, and keep the existing order
of HCD removal, thread shutdown and IRQ release.

Fixes: 2d53139f3162 ("Add support for using a MAX3421E chip as a host driver.")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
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

