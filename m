Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650419;
	b=Yxv7YQcfYH0qOio3TsIqvfBVYSFJv10P10mFfuNd+OBiTsmTYz71avLbN3r3wZGwjnCp
	 7nVEpM5oJFB1gvXGGbOgfoEtJFanltb2hIVv8OLsSMrQuZt/5qE/Eesc4QQNOUzgUGLs1
	 oYJc2I1+7jcPG+MyyA1g2Z78sgQXIrEPBgQ/wVA7a9Qjl8dkoTrUhZcTq1EaCp56F+U/Q
	 AyLUQykvWc/rQTNsXdUciw/6taCOjtbdNQ8LvJMqwTfJAIv7hbf0GMHBCGQENysU59jru
	 iMju4LzZay1uU+i+rp5TORzW4qns/t44vQBNwYNWP4N37o2hzcffanZGijIeXF2vgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=Ju9zjq8GZYk3xiwTEVcWBbqQX/UKZkUgfX9y1+RbGlw=;
	b=BB2i8HSC094pjoCTwUgqush7guhO5uixx6FbTNvcxTXByzhqa5BoapV4QihWhwintnSy
	 IvtV5rX28UowWz6nT1EgLgGvnl+x8C0ISkmd3C1OBczQBnXvWMD2PfA2YGh17vzckPkkK
	 FCkM8UJTUvgV2+QRxLTASCzEF43HByIdNyk+UlHJxzXUMPXbfQG1mspZ/9pVo2IyQnUeu
	 sEgGW7zFh2kauMH31YDc8qKHJoGf7e9SIj7nDle9BrQ/+3ppuQobUTuVAHzb4OI9dlqvj
	 GOR2hmPp+9Z3JAlblNdTocSqnT6T2Wlg+FPFWEgHgZR42uExOLceRrnrS3xe3H8FhIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVdiWY7q;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7138606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7138606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVdiWY7q
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dff56e9033so875592b3a.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 05:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650418; x=1797255218; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ju9zjq8GZYk3xiwTEVcWBbqQX/UKZkUgfX9y1+RbGlw=;
        b=LVdiWY7qYHVM/fyjej+2urdcYgncBWU7E4G9BdjqpgtySFb3EdmjuwzTsx0ZHHSvdD
         R/74fKmxjc0Rm0C2H/QJuj2IvWH8IyyojxM/zrY8vV0PUslyXettyECioTzYiTLfVCZY
         uLTcQ1Wxpejrx+kuSzglKp8mxh1pHh6yOXKJp5LLrdiCo/cJsMygduLRU9nLKUSZ0FDj
         p6RGXZtWi9ka7mQXrtrpKJQE+IRd2ci2UgkEJnbVYzyJYkBfQl2LMPqA0R0gpyT224wv
         5oUiR4/T4+9nYoZpSTsFacykfiRq13KD/43SxZFUldDTyEV2eaU8btep0wXrwYVJNP8K
         vzmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650418; x=1797255218;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ju9zjq8GZYk3xiwTEVcWBbqQX/UKZkUgfX9y1+RbGlw=;
        b=RIwpyF2ABh+IJc7Re0CjgTAtLq4NQNARavgPlkQFv3f70wvtOREj7xoTO0TDFK3tAo
         n5+tFuZXbSsCe/w7spOAFGZSekmTzVbAr8r/VyHL3vF2xsXidYfZ81HjS5/4/zPRzPxT
         gXqGs5zfTkMfeKvredjTGqlRLZIXDMYCvTyo/oavCu7ibQ6+uuY2Lv8H8kHL4aBb8NOA
         SvmDSEGi8aGPc75deFLCUeJkADw3qabuLr5Jcg7Sm9w0uMIeGltu9gRr9ATpBlnwMN44
         ZNQro2ZGLsnJyrxQhoe51uhh+DqedAP8oYhTfSlCPbIyPq2a92tah0khKbfU9pR+PU0T
         P38g==
X-Forwarded-Encrypted: i=1; AL+hErGLYEv9IUOZ4tNvNtyh2iJhkUD89BO1y2wG6DCc5W8IYYwr7X/UDaUvK807tkLjeJx5Srz12nnIsh0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsKre6oM5Fh2UZrJEL55Lf4NSTAz95tvzl0oJZBBnZElBQa/XO
	c4iZg5sQq/pTrIP9ehgZFJ8Ltt8MpO0POBixoVWhy+vkLEFYS9IZjytcWEvYqVdT1Rg+
X-Gm-Gg: AZFdTZfGYK3AXGV87TheQEFKH/CHbzlw1NoFElNVPqZkWXoli/k1SnnsGh+/HqZbhVe
	pwoQDBr/nF6qKyjKeh4oKJ5TDZRq9owNj/HacsIYOZxSolHsTUv7RPiVW5mJuGG7UybnWKLpHOC
	/lnAMPJ5w+NeFqEkehp9pKOrjeS0Axlyh1EMEeDDnRAp2LWh2BmrbyKAyTGIfvMEiHq7Lr0FjUi
	Hieqmgl/zjQEFrqRozQjIK+rFIMSCrZBHbzmpeM/P55kbeHa3HZ/y31+oG/Lm54sxEmECFuvOMA
	KLKGgyInNHh/DoCptNPCj6dUokLDo6ws5ihdkm6LnKf2zjfsH4ZohiD3DJ8vtqO/YV4yaFAw3Mq
	qmbw3cnN7RxkqIOUvBxPKdRmzMP/cc5AfxyxqBu1tNg/KJITsBzME4lnk3u+tLPhKtP+66YSCiC
	jlE3ZLH2eEMipQ0MONXE8SC4T1jhqU1w+fpBpvXoRV9Amfp9Oardn4X/KPZq7dvhJqpmDckxMfq
	Z9R1GPpjGUwXO+53YxrFmOi4t9gpq5TU8pckN0f5FhmYJzJ4yXmttVoLeeA4Pg+TSu7t27Z8T7/
	DAPePqiD1w9Di81fBFvc3potBAoP7LHJFMNAfLduy5SFnkrwPSnxsy1VlOBqiD8JiGWiv8cdXFr
	9KHadsCPu8MO2pYngxdF2Og0NbOoK
X-Received: by 2002:a17:90b:17d1:b0:3b4:a7b8:7d97 with SMTP id 98e67ed59e1d1-3b5e0567a99mr9771868a91.9.1796650417715;
        Mon, 07 Dec 2026 05:33:37 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-246-252-45.us-west-2.compute.amazonaws.com. [44.246.252.45])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm22286555a91.16.2026.12.07.05.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:33:37 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: nkapron@google.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Subject: [PATCH v3] usb: gadget: f_printer: close the soft reset races with
 the data paths
Date: Mon, 07 Dec 2026 15:33:36 +0200
Message-ID: <179665041689.952.4635177218870169882@gmail.com>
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
In-Reply-To: <179664282351.999.17952148785051709278@gmail.com>
References: <179663633779.1169.4044301468421337171@gmail.com>
 <179664282351.999.17952148785051709278@gmail.com>

usb: gadget: f_printer: close the soft reset races with the data paths

printer_soft_reset() runs from the control request context. It disables
both endpoints and moves requests between the free and active lists while
printer_write(), printer_read() and the completion handlers use the same
requests from the file operations and completion context.

printer_write() queued a request to the endpoint after dropping dev->lock.
A reset in that gap returned the request to tx_reqs, the write queued it
anyway, and the next write overwrote its buffer during the transfer. It now
queues first and links the request onto tx_reqs_active under dev->lock if
it is still unlinked.

The reset also drained rx_reqs_active and tx_reqs_active. usb_ep_disable()
completes queued requests but does not wait for handlers already running,
so a handler could move its request after the reset had already moved it,
and rx_complete() could then hand rx_buffers a buffer that setup_rx_reqs()
had queued for DMA again. The reset no longer drains those lists; the
handlers empty them.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---
Changes in v3:
 - commit message rewritten from scratch.
 - printer_fsync() holds lock_printer_io only for the tx_reqs_active check,
   and drops it before it sleeps.
 - printer_soft_reset() sets dev->reset_printer under dev->lock before the
   endpoints are disabled, and again after them.
 - printer_write() checks dev->interface before it looks at req->list.

Changes in v2:
 - printer_write() links the request onto tx_reqs_active after
   usb_ep_queue() returns.
 - printer_soft_reset() no longer drains rx_reqs_active or tx_reqs_active.
 - the remaining list rewiring in printer_soft_reset() is done under
   dev->lock.
 - printer_fsync() takes lock_printer_io for its in-flight check.
 - re-run on a DEBUG_LIST and KASAN kernel: 45 s, 1,283,383 writes, 128,850
   soft resets, no kernel complaint. v1 reports list_add and list_del
   corruption on the same harness at 760,614 writes and 97,543 resets.

 drivers/usb/gadget/function/f_printer.c | 63 ++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 17 deletions(-)
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -687,20 +687,29 @@
 		if (dev->interface < 0)
 			goto out_disabled;
 
-		list_add(&req->list, &dev->tx_reqs_active);
-
 		/* here, we unlock, and only unlock, to avoid deadlock. */
 		spin_unlock(&dev->lock);
 		value = usb_ep_queue(dev->in_ep, req, GFP_ATOMIC);
 		spin_lock(&dev->lock);
 		if (value) {
-			list_move(&req->list, &dev->tx_reqs);
+			list_add(&req->list, &dev->tx_reqs);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			return -EAGAIN;
 		}
+
+		/*
+		 * Check the interface first: if the gadget was unbound while the
+		 * lock was dropped, req may already have been freed with the rest
+		 * of the printer, so its list node must not be touched.  Only a
+		 * request that reached the endpoint belongs on the active list,
+		 * and it may have been completed and returned to the free list
+		 * already.
+		 */
 		if (dev->interface < 0)
 			goto out_disabled;
+		if (list_empty(&req->list))
+			list_add(&req->list, &dev->tx_reqs_active);
 	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
@@ -728,10 +737,12 @@
 	int			tx_list_empty;
 
 	inode_lock(inode);
+	mutex_lock(&dev->lock_printer_io);
 	spin_lock_irqsave(&dev->lock, flags);
 
 	if (dev->interface < 0) {
 		spin_unlock_irqrestore(&dev->lock, flags);
+		mutex_unlock(&dev->lock_printer_io);
 		inode_unlock(inode);
 		return -ENODEV;
 	}
@@ -739,6 +750,14 @@
 	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
 	spin_unlock_irqrestore(&dev->lock, flags);
 
+	/*
+	 * The snapshot above is complete because no writer can be inside the
+	 * queue window while we hold lock_printer_io.  Drop the mutex before
+	 * sleeping: the wait is on the completion handlers, which take only
+	 * dev->lock, so holding it would only block other I/O.
+	 */
+	mutex_unlock(&dev->lock_printer_io);
+
 	if (!tx_list_empty) {
 		/* Sleep until all data has been sent */
 		wait_event_interruptible(dev->tx_flush_wait,
@@ -918,19 +937,41 @@
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
+
+	/*
+	 * Set the flag under dev->lock before the endpoints are disabled, so a
+	 * writer that is not inside the queue window backs out, and again once
+	 * they are down, so a reader that consumed the flag while they were
+	 * being disabled cannot make the reset disappear.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->reset_printer = 1;
+	spin_unlock_irqrestore(&dev->lock, flags);
 
+	/*
+	 * usb_ep_disable() completes every request still queued to the
+	 * endpoint before it returns, so the active lists are emptied by the
+	 * completion handlers themselves.  The reset must not move those
+	 * requests: a handler that was already entered runs after this and
+	 * still owns its request, and setup_rx_reqs() or printer_write() may
+	 * have queued it again by then.
+	 */
 	if (usb_ep_disable(dev->in_ep))
 		DBG(dev, "Failed to disable USB in_ep\n");
 	if (usb_ep_disable(dev->out_ep))
 		DBG(dev, "Failed to disable USB out_ep\n");
 
+	spin_lock_irqsave(&dev->lock, flags);
+
+	dev->reset_printer = 1;
+
 	if (dev->current_rx_req != NULL) {
 		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
 		dev->current_rx_req = NULL;
 	}
 	dev->current_rx_bytes = 0;
 	dev->current_rx_buf = NULL;
-	dev->reset_printer = 1;
 
 	while (likely(!(list_empty(&dev->rx_buffers)))) {
 		req = container_of(dev->rx_buffers.next, struct usb_request,
@@ -939,19 +980,7 @@
 		list_add(&req->list, &dev->rx_reqs);
 	}
 
-	while (likely(!(list_empty(&dev->rx_reqs_active)))) {
-		req = list_first_entry(&dev->rx_reqs_active,
-				       struct usb_request, list);
-		list_del_init(&req->list);
-		list_add(&req->list, &dev->rx_reqs);
-	}
-
-	while (likely(!(list_empty(&dev->tx_reqs_active)))) {
-		req = container_of(dev->tx_reqs_active.next,
-				struct usb_request, list);
-		list_del_init(&req->list);
-		list_add(&req->list, &dev->tx_reqs);
-	}
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (usb_ep_enable(dev->in_ep))
 		DBG(dev, "Failed to enable USB in_ep\n");
