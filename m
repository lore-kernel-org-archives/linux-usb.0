Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491167;
	b=A4Li9tCfCsgfrjO8FXBhRWxWL8eguCWQ8OUkzJr2pFtwzfO0CY888bdApSAwAWIqHDIJ
	 QdQA6qGYIDE3v62VA4u+vG/z+q/reC84u74LM9ZmjLJbyf9NwY3TP+r9A5krTziaV0QfS
	 ZUGOIJ92KP/7ACNchJ2wyFCmkQwyiM6hNJGmtYufkvPloOfjikCvRC57c8Y2v28EPX6FE
	 r611QJhxCoKSovuAWEVHdsj6dC/BSYPoExkmgxhQIogZGHeRAdG6tURwWY0w5w8UnF1qx
	 ZjsugwOtA51E0Y2+0VWAWkTYn/35e9NYVpbgdpQxxn4/Wccku69hXViLuFwIDHcWhhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491167;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MMAyQU6n/RGO3furpo1OVFwXjvVgzbb+9GmLrDlVaHE=;
	b=Q4t2HbDmrw8w6i6q7KUautD4oYHyJUoCOA0B3H7W5qa9Nfr4PAo7QMu5Mix+Fcvr8219
	 rOvh83oxoakKNZ9lIyGg9J/d2FvYdGP1jCpPbEbpNr1kM1UVZKBTxGDkE0blkupSha/Yv
	 u4v3WQBJsUJlzhcpqWq1GK3SST6PYk/l5F5Yyy+7mxFaaZslSOjWsfATLmrXz0mHgkzTA
	 iEVtnrLFakTx+t6FLA4dZ3+1CvLUTg+KOU8zl3Ij1B4thUjZKkKCQ/E7zpFwchPP53o/c
	 GU9Pia2Wx/3/adgCzP7UdDdiCM2oVVupT2iisDrVY3ckhMuEXRF18JJj75aaE5MxqWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b="p2F/mqns";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A6C606A31F;
	Mon, 28 Dec 2026 20:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=p2F/mqns
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=MMAyQ
	U6n/RGO3furpo1OVFwXjvVgzbb+9GmLrDlVaHE=; b=p2F/mqnsmH9c+eoI965Wm
	KwgCdfUtAHmPJD74k/3xLtJSPhgkJBc9I0DZBJQLfkZX+J7cqswo9n3UvSzvKhvq
	f1bgv+q16IV02uPBoW3r6JzGXbm19zowIPsHrF4pi2yjZ/Xx/DLK8h+EB5WbQPnl
	aF4eqlL0eZYLeSl1dIzUbI=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQA3w74ZzDJrGRBTAA--.7724S2;
	Tue, 29 Dec 2026 04:52:41 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: max3420_udc: Stop the controller thread without udc->lock
Date: Tue, 29 Dec 2026 04:52:39 +0800
Message-ID: <20261228205239.69640-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQA3w74ZzDJrGRBTAA--.7724S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFW7XFy7Gr1ftw4xuFyfJFb_yoW8JFWfpF
	WUWFW5Jr47Zw1qva18Jw1DXF4UJa97Wryqgry2kayj93Z5WayUXryxGFyvgF18CFyfCF42
	qFnFqryfAF4qkFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtV
	WrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAK
	I48JMxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW7MxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jqVbkUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

max3420_remove() holds udc->lock across kthread_stop(), which can
sleep while waiting for the thread to exit. The thread itself takes
udc->lock when checking whether to re-enable interrupts before it
sleeps. If removal gets the lock first, the thread cannot reach its
next stop check.

Drop the spinlock around kthread_stop() after unregistering the
gadget. No other operation is protected by this critical section.

Fixes: 48ba02b2e2b1 ("usb: gadget: add udc driver for max3420")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 drivers/usb/gadget/udc/max3420_udc.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/max3420_udc.c b/drivers/usb/gadget/udc/max3420_udc.c
index 6dbea43022a7..4779d9c74d55 100644
--- a/drivers/usb/gadget/udc/max3420_udc.c
+++ b/drivers/usb/gadget/udc/max3420_udc.c
@@ -1296,15 +1296,10 @@ del_gadget:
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

