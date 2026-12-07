Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642825;
	b=g8M85Sc9pGh8ZaCHiPjOysrGP7folMs9y8p0Y/SezC9WFrAmbHyyC6nNlb+VEZ5MgmKA
	 MsyQhreKUXYYeTlt3Jv2jWuElFdSPHQzkTrvC0+V1WbmxXa86ayMjeuRdIulExX9GmLiH
	 54kNlKzRERIRy4QVKeu8oV/IMH+ulYRiG5KF97PcQ08irS1OY1y+EyCTGu25VNMHgzm/e
	 7Ay7iAVDf1okcfISbhSZwGZBmjrgaPnJbWouhSElW6ZCxy37QZTziMTmRkoOWaLej5OqX
	 fXK+BS7QUwKwchvtA/oXVVCK5BFgGPSRUJPRnTxNZz1JPHXoku4tIEV2fhEP5u4YYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=ce/WaUO2sUvi1U8x0zUlQ7Wricw4IpuaTk4yj/PK28g=;
	b=yy+PDE6OC4IBRnBCBuPPem0dHSqNv72Ryvf10d3Rvvf/zTt2PaY3UOKX3CUwLHKSBPzs
	 XzViMBcIDksY/sbvrDW2eYx6DvmsB/sUeS7GZLcIp1K39+RDQTSwokkFlHxr6YzXXy6rc
	 YwCWUKLzs8Pjw9Wt4dsvwIgewKuWO8DqTqcVZ1CoXX46GmhRgfIP2rJy6/GmqSMLTmgmd
	 NU9ILIS/ng+TtNFqVIk9p1kd5F891zmic5Z60zsUAklZkcGpsLfMUqeLjYsiUwwMj2o/S
	 LVC/0zsgvSHCswhCQ0TAjEnjnQhWGGnSXslWVktuPZ54tUpeNuHAAlHIYIrENu5RSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfQqNyuS;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DED7606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DED7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfQqNyuS
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2115279b3a.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 03:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796642824; x=1797247624; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ce/WaUO2sUvi1U8x0zUlQ7Wricw4IpuaTk4yj/PK28g=;
        b=YfQqNyuSZujpLkr5al65sMhZCj5iu56B4w9dQO6Th8x7PEbwToapV1kZQrUvVVMRSn
         ORtaZOUCkNvAUrk1fmtfWckttmJQBjCWQHojeWnzf10830y4vS0yMZLmNiZJ5A6hy4os
         WUXvBU5Nr6bwWLZQuqHZ2ptdlStupSdR3ykXfZu8//m3FnPUoj5GrO7qQMDjO0wmva2x
         A2dfXjn4iYHMxe77rK0cVKtK2jLdVAUsj5gBu9HwdnRMgyHYdqq1SCF5/HCaUgHMXigK
         K6yRkOwiFujRj2fMLSUkedBHLtJr7wuvipeF5FSZ3svSlsCLosHUE6frWrdiDS2yAOS0
         WMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642824; x=1797247624;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ce/WaUO2sUvi1U8x0zUlQ7Wricw4IpuaTk4yj/PK28g=;
        b=V81WOBXxi5IAyUE7qiiKuXhvn6b2CK5JPEQST/qNDs4UgCqdBKhFO+2ZrjSwTYt1QH
         IfIqpV93cOzOHCD/sXUpJ/83CRxpbfprrjSzm3V7N3l8b+rv5B5K/EtEGZcXrw5l+fdG
         QpgPsXITWQJ8ByiVlZno0+SHv+RB0f2yas1XlfDskq1Q4uW1p5K1nXHHwgFzBAkZvy8E
         /+FMI2/YpMJhpLcBTSzlUC1t0adYMsTrWz8q9r3ZqYiOn1fpMurUZ7y29+uLGCU+lhK6
         oi0n4hXpVdCfV+hHGjC+PoaJOXwFlfhV7hTju/ATsP4nMYS6ddFsqsWYynXLksBnBLXF
         xVMQ==
X-Forwarded-Encrypted: i=1; AL+hErFXTc4Me7M3t/5vfCSM/vHG1TB/JoXbE8xK8IiKOzracrUimWxCRl9WxryOpfAIg4PIiLF/JLKdcg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL9NqtbsFB6ZFJJCy6RpodV3lfBR6WUhcHeJvBo0Az+ZAumcr+
	HOsw39FD57/a5ilRKQYuyQEoxeIvTYE0cwiakoXLuqN4hOTqozsF1fDXX8YhYDn5/iM1
X-Gm-Gg: AZFdTZeDjGJGKBebUGD7R5Ffxh2kAxe8GgNhMUnlHuHmWsLbyGjR8dPBTXaAZsQvEjr
	H8lXfCAnqu6enBRNaCP3404FAyK3l/vP+lGjMvSq2Sb8PXGWEaqYw2LgK7t9OcQUxmdramCKqlh
	WXqeLAxEk3ztcKV4Vb/jwsHGlaNDmxNKYPwpqC5+scM6Gj7JdZ2asqwdpSek+aNLqiRevJ/qVJl
	QSPHG+p5o/OeqEM7mD+En09zBDV/8EauP7FwBxwaeC8AHYHsh9ujnd4dlKsh/1yOv9Ayi0hAYcg
	5qAXx7kJvHcno3+/Hv3Ubdx01YugL96wXWKU/MrmUpS5l6S9itXbL7LtdQXvYXiypgSgv4T9uHq
	zy6coWN9oVl+Ngq1wcVVQv99m1f71WgWcJXumwfhEqApY1feSUqc6nLByzgcoFbncncgEHvo3NF
	+a4gO6PNXfE/tlGicbXbsI/yRtjJwmbpFoVz0EmE4Sfp4DIubTcnsBQZqnEQapcuW+5tQ+Wu6gb
	8GemqH2AfhVa7mgbLG2iquTpWACPVwM6DiDA+c2rxTNaU15uEbAjAtf7eGn40Wz12Cx/SX3qIQN
	MVsZCvFT897G3cXFdxY0LCAwIcy3j0nh0sg003zs9QMEI+CKDulcH95kWiJAQGxxKOfDIrppup5
	cVTs=
X-Received: by 2002:a17:90b:53ce:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5e05490a2mr6437862a91.4.1796642824300;
        Mon, 07 Dec 2026 03:27:04 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-88-5-137.us-west-2.compute.amazonaws.com. [35.88.5.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm7424665a91.2.2026.12.07.03.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:27:03 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Neill Kapron <nkapron@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_printer: close the soft reset races with
 the data paths
Date: Mon, 07 Dec 2026 13:27:03 +0200
Message-ID: <179664282351.999.17952148785051709278@gmail.com>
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
In-Reply-To: <179663633779.1169.4044301468421337171@gmail.com>
References: <179663633779.1169.4044301468421337171@gmail.com>

usb: gadget: f_printer: close the soft reset races with the data paths

printer_soft_reset() rewires the request lists and re-arms the endpoints from
the control request context, while printer_write(), printer_read(),
printer_fsync(), rx_complete() and tx_complete() work on the same requests from
the file operations and from completion context. Nothing serialised the two,
and the reset moved requests that were still in flight.

Two windows followed from that.

printer_write() put the request on tx_reqs_active under dev->lock, dropped the
lock to call usb_ep_queue(), and only then submitted. A SOFT_RESET landing in
that window drained the request back to tx_reqs and re-enabled the endpoint,
and the write queued it anyway: the request was then both in flight and on the
free list, and the next write took it from tx_reqs and overwrote its DMA buffer
with copy_from_user() while the transfer was still running.

The reset also drained rx_reqs_active and tx_reqs_active itself.
usb_ep_disable() completes every request still queued to the endpoint before it
returns, but it does not wait for completion handlers that have already been
entered. Such a handler runs after the reset has moved its request back to the
free list, and rx_complete() then moves it on to rx_buffers, where
printer_read() can copy from a buffer that setup_rx_reqs() has already queued
for DMA again.

Fix both by keeping the reset out of the requests it does not own:

  - printer_write() submits first and links the request onto tx_reqs_active
    afterwards, under dev->lock, only if it is still unlinked. That is the
    order setup_rx_reqs() already uses, and it means a request is on the
    active list only once it has reached the endpoint.

  - printer_soft_reset() no longer drains the two active lists.
    usb_ep_disable() already completes everything in flight, so the completion
    handlers empty those lists themselves, and a request must not be moved
    while the handler that owns it may still be running. The remaining
    rewiring, current_rx_req and rx_buffers, is done under dev->lock.

  - printer_fsync() takes lock_printer_io. It uses tx_reqs_active as its
    in-flight indicator, and with the request linked only after usb_ep_queue()
    returns, a concurrent write could sit inside that call while fsync() looked
    at an empty list. printer_poll() already takes the same mutex for the same
    reason.

reset_printer is set before the endpoints are disabled, so a writer that is not
inside the queue window still backs out as before.

This is a change of request ownership rather than a lock around the reset: a
lock alone cannot close either window, because the requests have to leave
dev->lock for usb_ep_queue() and because completion handlers run outside it.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---
Changes in v2:
 - printer_write() links the request onto tx_reqs_active after usb_ep_queue()
   returns instead of before it, so a soft reset can no longer drain a request
   that has not been submitted yet and have the write queue it afterwards.
 - printer_soft_reset() no longer drains rx_reqs_active or tx_reqs_active.
   usb_ep_disable() already completes every request in flight, and moving them
   here raced with completion handlers that had been entered but not yet run.
 - the remaining list rewiring in printer_soft_reset() is done under dev->lock.
 - printer_fsync() takes lock_printer_io so its in-flight check cannot miss a
   write that is inside usb_ep_queue().
 - the commit message says plainly that this is an ownership change, not just a
   lock, because a lock alone does not close either window.
 - re-run against a DEBUG_LIST and KASAN kernel: 45 s, 1,283,383 writes and
   128,850 soft resets, no kernel complaint of any kind. v1 reports list_add
   and list_del corruption on the same harness at 760,614 writes and 97,543
   resets, so the window the review pointed at is exercised and stays quiet.

Both points from the review hold, and neither could be closed with the lock
alone. What changed, in the order the review raised them:

 1. printer_write() now submits first and links the request onto
    tx_reqs_active afterwards, under dev->lock, and only if it is still
    unlinked. That is the order setup_rx_reqs() already uses. A request is on
    the active list only after it has reached the endpoint, so the reset can no
    longer drain a request that has not been submitted yet and have the write
    queue it anyway.

 2. printer_soft_reset() no longer drains rx_reqs_active or tx_reqs_active.
    usb_ep_disable() completes every request still queued to the endpoint
    before it returns, so the completion handlers empty those lists
    themselves. Moving the requests inside the reset was what let it take a
    request away from a completion handler that had already been entered. The
    rest of the rewiring, current_rx_req and rx_buffers, is done under
    dev->lock.

 3. fsync() had to follow: it uses tx_reqs_active to decide whether anything is
    still in flight, so it now holds lock_printer_io like printer_poll() does.

 drivers/usb/gadget/function/f_printer.c | 43 ++++++++++++++++++++++++++-----------------
 1 file changed, 26 insertions(+), 17 deletions(-)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -687,18 +687,24 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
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
+		 * Only a request that reached the endpoint belongs on the
+		 * active list, and the request may already have been completed
+		 * and returned to the free list while the lock was dropped.
+		 */
+		if (list_empty(&req->list))
+			list_add(&req->list, &dev->tx_reqs_active);
 		if (dev->interface < 0)
 			goto out_disabled;
 	}
@@ -728,10 +734,12 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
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
@@ -744,6 +752,7 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 		wait_event_interruptible(dev->tx_flush_wait,
 				(likely(list_empty(&dev->tx_reqs_active))));
 	}
+	mutex_unlock(&dev->lock_printer_io);
 	inode_unlock(inode);
 
 	return 0;
@@ -918,19 +927,31 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
+
+	dev->reset_printer = 1;
 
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
 	if (dev->current_rx_req != NULL) {
 		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
 		dev->current_rx_req = NULL;
 	}
 	dev->current_rx_bytes = 0;
 	dev->current_rx_buf = NULL;
-	dev->reset_printer = 1;
 
 	while (likely(!(list_empty(&dev->rx_buffers)))) {
 		req = container_of(dev->rx_buffers.next, struct usb_request,
@@ -939,19 +960,7 @@ static void printer_soft_reset(struct printer_dev *dev)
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
-- 
2.43.0
