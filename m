Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688976;
	b=LhuVj/R8+syU9VzhUQX53gFcxbj4wuBDM4gRbN0KtKDvyxJkLsZXXXIBjxyzWb1vNagc
	 CUNYYNUHyWMTBjYpFySj53rfSZa+T/iI1S64v9Xez8ryOD6TkOGLDzWP3f99jNEBBlJG8
	 KB7g5V8FNJxAIy+YoZgdkpg2NaxnKd7hsmsupWpTrEZ2OoWbNDhSW8LfzrmLsZaoc2nTb
	 DM2G0QELjRJPm3lb7CTz8weFhHrrJU/h7Nfzn5sqYDdrllCmn67a54rK4/VCSFpPExpyP
	 AgCyEUguLyJ4DDj5p6+Xqm/wR5TZXWkNWXZaCyJYWdctj+yg9CRiR6hleKJq3mRHcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=7CvQLEEjOM1kSnIltl7B2CAgbiUlsryzjzRtzIjX3h4=;
	b=fSTRz80/B1erWeqQ6f1/uhE7cI8JP0zLf/BIDPihMoESfZaMYg4SPHCknEC9CFAVZXfc
	 QSYydrqxBMrsKAVTSYLDmLbXX+ROyy/lbcSVqeCwqGIhHEu0yEUh63IWHMP1I8ukSw7uw
	 D2JUfnEpWygj2lSEFft+vMZekPpq7lzrejGQ3sOuMGj1QaQlhtN3dVElQZ653PagayRaW
	 sY+UiC2d/aUpCjNBjDUV+pQx0q8xPyUXb5jJCLkDxik5UTszLLhIhkPeINIk2pygw2p5B
	 3z8Tkwv9IHzWAGl8XVDkiwVVSJU+yGw8GZ922fnC+xUrN0EG2VlRnwv2P3rNygc6Bag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDa0v0iL;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27BE606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 00:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDa0v0iL
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so210069b3a.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 16:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688975; x=1797293775; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7CvQLEEjOM1kSnIltl7B2CAgbiUlsryzjzRtzIjX3h4=;
        b=VDa0v0iL1AkvyLVU3NBljDgLBQS8TRJq1gpNQLw0lpbBNvRylg6/tSCnfKQR7Q4G8G
         wR/yeSMPNpRUoy6+VmF5enr4fzjdEKzRvDPsNjdBFpaM3RZu+39AgCPPSEPRSnWtAiYv
         55y/t5iv4EOxz+4x27LiTp71+K5gYydap47t2HCsEiShD5HwcqFUIz1EOcCX9k2ASZDo
         2Z/9sawPvgE4FwZlf07mka33xiF8QwkQVM4iH8T9UN9WGfYfS8Xaye+f8n+zWFlAl8RO
         +ZUT1xMnLKSX0C2FeyKqTJDicY3mot7+U/E43Wh0OmdVViGoXV3Zr/BBsUk/CtU/FpOg
         QN3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688975; x=1797293775;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CvQLEEjOM1kSnIltl7B2CAgbiUlsryzjzRtzIjX3h4=;
        b=CtJv4fme4qLjCSq0CCp/l2/659M/Hljgnf4vsNZDCa2ItjGimKOAMABr3Kel/9vqdC
         KdE+DYDyqBLP+zRuRLgOE4sYuNe0BFwENBVmWWF6ENjo2q9ygftH0qvt/u7109NjYHal
         QZD5oyygfzQOa+8TzqFtMNOf0xrkd65DJNlOyxCin0mavNMLCGHxKPWGDWzyAV0UUOfe
         iE9/qeuH8UikThQrDr6u8v6uEFBqea76xXgMaesOwJ0kWjLJSgtKnDriByw2pMsrRjyy
         pUR6DFzXRlP18KjMxOPFDCiqZSnBFRD67bIxL7GSMn8Q+A+djwNTn/tA3l+Qe0p1akQ+
         lLyw==
X-Forwarded-Encrypted: i=1; AL+hErGXYMBV3HsHgAfPX9ud/ZuRErl5P4gi6ppINP1iRH0Qz8x+Y1ZuHyAsZhxDhxfc0wZsic7Y7YDbP5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MUKK7VlPnfVoR5mr49NipjmhWFG1XMWEkO2K2Vpwd2LERUNoP
	X1aDVNwvw+74Eg/oLa9V8oKo1fP2XP/llL99fRzHi9nxMeZFJY1hUj8=
X-Gm-Gg: AZFdTZfRiqAVnvfSEKfRwwvFJAnLBGz3iEaDA6VlGrXEpUNbhqGsOU/HuLAx/xREKcW
	woeoatGrftR6PQSH47/ovIVzsuLP/pCwCfIQe2BKp4CHPyTFWtchZw7D1KrNpLl6GXR3FLHxqii
	bLdIP6KJG7FeCGgr3m6lAKu5MDz0rkSlSRM/YQlEa4OVqeaKIFEpMT9290BQeEW+K602b1b3no4
	SBlYSmpJoUziXgWA8zKF2yyVjYKki8u9fG39HXv3gXDRwdDBlE3wXYGMaBX3bvbrAsFZe6bUnP0
	lExPcTui/JZsc46TVanDXrA2Si+EOdkKUA26T1rRAaIVwJxSHUPeRD/5Ox3ZsbVf5AXLZRE0vNv
	euseHZhwlDKsJb5KnVFm53D45XUMI3hAYNc2a1E7Xh7eB7E9m1MNOzTc3T0VKF2zXgb1iwu/v9c
	7SOMSu9iY5FzevH4nVpC9cqFJM68ogLaO/U7h1LDz2nGAdYwl9s2dBVLl5k23LwPNUczTfgY7AK
	V+I4KOyD4Yp4WnV4yTAPkQwntNQ/IAXdiDgY1UyzyUqS5+jODzSFZwjcW56oxeiu0PPUUXDS+qU
	hJnPiIHRlZb3UuZQXWNyelRUzA==
X-Received: by 2002:a05:6a00:4fce:b0:8e2:9e84:be17 with SMTP id d2e1a72fcca58-8e39f4453a9mr811165b3a.19.1796688974768;
        Mon, 07 Dec 2026 16:16:14 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.127])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm6580651b3a.45.2026.12.07.16.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:16:14 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to the
 completion handlers
Date: Tue, 08 Dec 2026 02:16:14 +0200
Message-ID: <179668897404.24219.9430274615838262356@gmail.com>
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
In-Reply-To: <2026120820-overlabor-plentiful-8e1d@gregkh>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
 <2026120820-overlabor-plentiful-8e1d@gregkh>

On Tue, Dec 08, 2026 at 08:58:21AM +0900, Greg Kroah-Hartman wrote:
> As much fun as this is, are you actually testing this with a real
> device?

No.  I do not have printer hardware.  I ran the driver against dummy_hcd in
QEMU with KASAN and DEBUG_LIST on, and it never reached the window this
change is about, so I am not presenting that as a reproduction.  The
analysis below comes from the code.

> WTF?  We don't do work on 6.12.y, we work off of the latest development
> tree.  Please fix your development process.

You are right.  This version is generated against 36727e33dc6a (master,
7.4.0-rc6) and built there.  Nothing in it comes from a stable tree.

> Using an atomic is not a good idea.  Please do this properly as this
> should all be handled under an existing lock, IF it's really needed to
> do this in a locked fashion.  Otherwise be sure to verify that this is
> doing what you think it is doing (i.e. does it need to be atomic as how
> would it ever not be?)

The atomic is gone, and the counter it protected is gone with it.  Every
access to that counter was already under dev->lock, so it bought nothing.
It existed because the previous version moved the link onto tx_reqs_active
from before the unlock to after usb_ep_queue(), and then needed a count to
cover the hole that opened in printer_fsync().  printer_write() already
links the request before it drops dev->lock, so that list cannot miss a
queued request.

What corrupts the request is printer_soft_reset().  It moves everything on
rx_reqs_active and tx_reqs_active to the free lists.  usb_ep_disable()
completes the queued requests, but it does not wait for a completion handler
that has already started, and printer_write() can be between queueing and
returning.  A request that one of them still owns ends up on a free list,
and the next read or write reuses its buffer.  This version leaves the
active lists to the handlers and takes dev->lock for the state the reset
does own.

Two small hunks follow from that: a failed usb_ep_queue() empties the active
list without waking tx_flush_wait, which parks printer_fsync(), and the fsync
wait condition now reads the list with dev->lock held instead of without it.

Build: Build: x86_64_defconfig with CONFIG_USB_CONFIGFS_F_PRINTER=y, f_printer.o clean at W=1.

From: Ibrahim Zain <zeroxjacks@gmail.com>
Subject: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to the completion handlers

printer_soft_reset() runs from the control request path.  It disables both
endpoints and then moves every request on rx_reqs_active and tx_reqs_active
back to the free lists.

usb_ep_disable() completes the requests that are still queued, with
-ESHUTDOWN, and the completion handlers put them back on the free lists
under dev->lock.  It does not wait for a completion handler that has already
started running.  A request that such a handler still owns, or that
printer_write() is between queueing and returning, is moved to a free list
while it is still in use.  The next read or write takes it and reuses the
buffer.

Leave the active lists to the completion handlers.  The state the reset does
own, the reader's current buffer and the completed buffers that no one has
read yet, is moved back under dev->lock, and reset_printer is set under the
same lock before the endpoints are disabled.

printer_write() puts a request back on the free list when usb_ep_queue()
fails.  Wake tx_flush_wait when that empties the active list, so a waiting
printer_fsync() does not sleep until some later transfer completes.

printer_fsync() now evaluates its wait condition with dev->lock held instead
of reading the list without it.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
Changes in v6:
 - generated against 36727e33dc6a (master, 7.4.0-rc6) and built there.
 - dropped the in-flight counter and its atomic.  Every access was already
   under dev->lock.  The counter only existed because v5 linked the request
   onto tx_reqs_active after usb_ep_queue() instead of before it.
 - printer_soft_reset() no longer moves requests off rx_reqs_active or
   tx_reqs_active.  usb_ep_disable() completes them and the handlers return
   them to the free lists.
 - printer_write() wakes tx_flush_wait when a failed queue empties the
   active list.
 - printer_fsync() checks its wait condition under dev->lock.
 - not tested on real hardware.  The dummy_hcd harness does not reach this
   window, so it is not evidence either way.

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..7fb8d34 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -695,6 +695,8 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		spin_lock(&dev->lock);
 		if (value) {
 			list_move(&req->list, &dev->tx_reqs);
+			if (list_empty(&dev->tx_reqs_active))
+				wake_up_interruptible(&dev->tx_flush_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			return -EAGAIN;
@@ -725,7 +727,6 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 	struct printer_dev	*dev = fd->private_data;
 	struct inode *inode = file_inode(fd);
 	unsigned long		flags;
-	int			tx_list_empty;
 
 	inode_lock(inode);
 	spin_lock_irqsave(&dev->lock, flags);
@@ -736,14 +737,11 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
-	spin_unlock_irqrestore(&dev->lock, flags);
+	/* Sleep until all data has been sent */
+	wait_event_interruptible_lock_irq(dev->tx_flush_wait,
+			list_empty(&dev->tx_reqs_active), dev->lock);
 
-	if (!tx_list_empty) {
-		/* Sleep until all data has been sent */
-		wait_event_interruptible(dev->tx_flush_wait,
-				(likely(list_empty(&dev->tx_reqs_active))));
-	}
+	spin_unlock_irqrestore(&dev->lock, flags);
 	inode_unlock(inode);
 
 	return 0;
@@ -918,19 +916,39 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
+
+	/*
+	 * Set the flag before the endpoints are disabled, so a reader or a
+	 * writer that is between two locked sections gives up instead of
+	 * carrying on with a buffer that the reset is about to reclaim.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->reset_printer = 1;
+	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (usb_ep_disable(dev->in_ep))
 		DBG(dev, "Failed to disable USB in_ep\n");
 	if (usb_ep_disable(dev->out_ep))
 		DBG(dev, "Failed to disable USB out_ep\n");
 
+	/*
+	 * usb_ep_disable() completes the requests that are still queued, and
+	 * the completion handlers return them to the free lists under
+	 * dev->lock.  It does not wait for a completion handler that has
+	 * already started, so the active lists are left alone here: a request
+	 * on one of them may still be owned by the endpoint or by a handler
+	 * that has not returned yet, and moving it to a free list would let
+	 * the next read or write reuse a buffer that is still in use.
+	 */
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
@@ -939,19 +957,7 @@ static void printer_soft_reset(struct printer_dev *dev)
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
