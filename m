Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684365;
	b=PQr4sPp1bceB4tn9QoYClhk0ZBXvdH0wNRm8ayNq4yzuzAdeJJvFK4mL+hZIxIzAmtJk
	 VZDsiVPVtrPlaOoVWCAQC+lrLKDkrtKswARCxteE7UWK/SryTelbIARfhVq7AuZilnlSz
	 H7a15VFw8RuEataCwsL0YvhUsCbiuCbVe4OEpAVOr1nHvaQ+d4Wo5A7AA8uwbj7f6m1fj
	 Zm0LL62ZdT8EG5h4eW5CgC1hCb/vVGI53eH9ruDMok8LbC/JZxBdHMn7Y5cJBHBomnSdV
	 XzW60XQ+Zufjn1+o6alh3ZqR8gUh8MQ2S9lhvzQtv0bwz86uWXa2C7jdqK/nJFlo5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=kEGhArJ7L76HHDewZcUHPZ/FBtiKN4OZC2DvzHr8QjU=;
	b=kVsliOBZqdRewAJEZ5FD5UG0fJeZ1khUs3Smq3NUmS30qoXw7xDYt8ohJcMlc2MZEupF
	 9zJt878/bHsMSo0+stQcclCrNxrimCLd/Fyq+UWWdeMNadA9vKohBTDU5VPsk8Fywo3y4
	 TvNEvQHVYNG1k45djPu7utFQEIH2Yv1JqrHTNffUsJBtyUtkUZnxSZwyCrp+6Yt9GnqQr
	 5zPVJLXUJXvMiDFiiqGjjmMc6UQ0yMcTVzOGHP+w373A0MiACLc1jSnP1rz53VN1Wupnx
	 W09qipNpcecqHYWG7Sjl2J5d849S+nX1mXFbc/jnd3+iBTxiTP5WBXYvX5qac07xXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F+0I0/1j";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC43606A686
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 22:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC43606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+0I0/1j
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-89d6bd67045so187341b3a.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 14:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684362; x=1797289162; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kEGhArJ7L76HHDewZcUHPZ/FBtiKN4OZC2DvzHr8QjU=;
        b=F+0I0/1jjdTcD2kQJnWuIbtJDWgbjWeVBsxCGD8qwP84vUmZTJwvScaWg5gvjzog4a
         Dd556cbnVxVnuFe7iHZtdwu6O6fomDn9VjE1ofiUNYOnSUMmV68YUb8MZ+71nxvtdccu
         oeUEcRJYiUoZmF6nZFSHPSEn1CmTX5FGNxepDEKtCHCPCDtlfoJ8KV7CvAzI3mk+sldI
         gN1vKAQYuCgJkRugfIEL3vZ77bGn/2YX/c7YmRklM4qJdT34kEoixk4gYY3DxXgpcBOp
         x7igEOYWm7Op8NkGOfKLLBO1eJVMnAt9/KdioOP6sUZ3+dC0aJFxBQuHHub+fRSsMbRP
         cnoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684362; x=1797289162;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEGhArJ7L76HHDewZcUHPZ/FBtiKN4OZC2DvzHr8QjU=;
        b=Z2hwiOWuxgHddItwhmte01Nvcx2N7rF2D+L/wlVFgGDS6bGWxb4qsl3pxM11oHCsDh
         ylzt+2gOwnwekAXWY/ZLOYDmhXxRrRGIVUdKOO0EN7ni5GvyEsdJGAYs/07scY5OYK90
         kyB869DfgvRW5STpev9IXE5voqHsVHY+XeYKoFmU8WGCRQftLIF89P7HuMgPrOqhFwLy
         aNqGVhVBrEviuOrzJ30qQQAFUWk8lvm584S+Mvjw/8wXdsUKw1XgsFDig+dyz1ogiuQv
         h+KmSNJUn+yKdjEDH+LJ5WrKLMUXt8CKfjP+dm5hpcgxcBzLXEvUe91Tz59uHz5Ysgsg
         qIIQ==
X-Forwarded-Encrypted: i=1; AL+hErEO+lTgbLAnFz5jo5AwesrPRqekN8tZX244R2/t8JbabeCWewxrFTN9dmIhaqHrCes0V6JIPeGqEDY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9D0u44wRQT/yr9ATBnn1iJW1KZVw7H78U0x4BaF40DHWcP60l
	/NXTCQrLZniJpqnFPs7TbFyniw0fJnfxEBgoP8mhnzPvB6Uq6dd5xhNLp9kcndXyFPTJ
X-Gm-Gg: AZFdTZdJYzanPhljvbuQ+vNLvG8kYnTju2WkbyLbdswfiaaO1c2ojhC+u175T+IEGv5
	yq84o1hsiFJqvPr4olhXdZiEZs1eDPf5zYJviZIM0e0X1Tz1ZhVu0cSk8aqZ7MnLKPmBCeot8BX
	RixhEcnBaPbmrznunMQ0iF42m3bzCGAWn+5Y7auQQhArXTQBsrGOJX8rYTZZhd3MfVbzYJTz3r9
	cPVRAEwNg2Yl9/pXOd9E23HVWEuxNrS01GrPW98JVLufJob1mhp7rgQXJ0DWT1C/U2dcXcm5pV+
	d5SKoFeqdqyYZQiX+C6b8QvHLI5KA0PY7R5yqhfn6B2iHDVIRLsO1mmFtUZ9k+JNr1pnLlYmaCk
	JwBupl3Y0EArvqarz1pbDgqeXaU3qX6FJmA9NFA8uapqm6eCIPDeJUGe8xXooEsMxhi3w57NkGT
	P2GM3fk6zY1keHU8SkJjVyp5+CBWV7VS1qAsfMyQfPkp8+IsrG/lRbFZo1F1LqqllToE2X1kBsX
	qZgBCQ+G7mhRzFTA9tElBGvc+Qss/tgicms4oqj6JvWiUcsO4Xp1gTH8BTmf0LY7cYqTojY6/zU
	c2C/lIpc1Fm7llZ9mbKGgWWy+5Q757mY7dlm5wRjnafCx50A7JAogsAmwLqR8V4X6RUvPO7aqMZ
	UTgIrhJLI
X-Received: by 2002:a05:6a00:4087:b0:8e2:a121:fe32 with SMTP id d2e1a72fcca58-8e39cf29b5cmr535784b3a.29.1796684362359;
        Mon, 07 Dec 2026 14:59:22 -0800 (PST)
Received: from [127.0.0.1] (ec2-52-37-193-198.us-west-2.compute.amazonaws.com. [52.37.193.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm6679162b3a.22.2026.12.07.14.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:59:22 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Neill Kapron <nkapron@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org
Subject: [PATCH v5] usb: gadget: f_printer: close the soft reset races with
 the data paths
Date: Tue, 08 Dec 2026 00:59:21 +0200
Message-ID: <179668436158.980.10879697130268249718@gmail.com>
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
In-Reply-To: <179665041689.952.4635177218870169882@gmail.com>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>

printer_soft_reset() disables both endpoints and moves requests between the
free and active lists.  It runs from the control request path.  printer_write(),
printer_read() and the completion handlers use the same requests from the file
operations and from completion context.

printer_write() put the request on tx_reqs_active before it dropped dev->lock
to call usb_ep_queue().  A soft reset in that window moved the request back to
tx_reqs and enabled the endpoint again.  The write queued it anyway.  The
request was then in flight and on the free list at the same time, so the next
write took it and copied user data into the buffer while the transfer was still
running.  printer_write() counts the request as in flight under dev->lock
before it drops the lock.  It links the request onto tx_reqs_active only if the
completion handler has not already returned it to tx_reqs.

printer_fsync() used the request lists to decide whether data was still in
flight.  A request that is between usb_ep_queue() and the active-list update is
on neither list, so fsync could return while the transfer was running.  It
waits on the in-flight count now.  It also stops taking lock_printer_io.
printer_read() holds that mutex while it waits for the host to send data, so an
fsync waiting for it under inode_lock() sits there for as long as the reader
waits.

printer_soft_reset() drained rx_reqs_active and tx_reqs_active itself.
usb_ep_disable() completes the requests that are still queued.  It does not
wait for a completion handler that has already started, so the reset could
move a request that the handler still owned.  rx_complete() could then put a
buffer on rx_buffers that setup_rx_reqs() had already queued for DMA again.
The reset leaves those lists to the handlers.  The RX state and the
reset_printer flag are updated under dev->lock.  The flag is set before the
endpoints are disabled and again after them.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
Changes in v5:
 - diff generated against 6.12.y.  v3 and v4 were generated against a newer
   tree and did not apply to 6.12.y.
 - printer_fsync() waits on a new in-flight count and no longer takes
   lock_printer_io, so it cannot sleep uninterruptibly behind a blocked
   reader.
 - printer_write() counts the request before it drops dev->lock, so a
   set_interface() call cannot leave a queued request out of the count.
 - commit message written from scratch.  No repeated subject line.
 - built: the patched file compiles to drivers/usb/gadget/function/f_printer.o
   in a 6.12.120 tree with CONFIG_USB_CONFIGFS_F_PRINTER=y, no warnings.  The
   file in that tree is byte-identical to the one in android16-6.12-lts
   6339582103a2 (blob 3db07d0fba89).

Changes in v4:
 - printer_fsync() reads an in-flight counter instead of the request lists and
   drops lock_printer_io.
 - printer_write() counts the request before the lock is dropped.
 - tx_complete() decrements the count and wakes tx_flush_wait at zero.

Changes in v3:
 - printer_fsync() took lock_printer_io only for the check and dropped it
   before sleeping.
 - printer_soft_reset() set reset_printer under dev->lock before and after the
   endpoints were disabled.
 - printer_write() checked dev->interface before it looked at req->list.

Changes in v2:
 - printer_write() links the request onto tx_reqs_active after usb_ep_queue()
   returns.
 - printer_soft_reset() no longer drains rx_reqs_active or tx_reqs_active.
 - the remaining list rewiring in printer_soft_reset() is done under dev->lock.
 - printer_fsync() takes lock_printer_io for its in-flight check.
 - harness run on a DEBUG_LIST and KASAN kernel: 45 s, 1,283,383 writes and
   128,850 soft resets, no report.  v1 reports list_add and list_del corruption
   on the same harness at 760,614 writes and 97,543 resets.  These numbers are
   from v2 and were not re-run against this version.

 drivers/usb/gadget/function/f_printer.c | 82 ++++++++++++++++++++++++---------
 1 file changed, 61 insertions(+), 21 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 3db07d0..c87cbbb 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -32,6 +32,7 @@
 #include <linux/ctype.h>
 #include <linux/cdev.h>
 #include <linux/kref.h>
+#include <linux/atomic.h>
 
 #include <asm/byteorder.h>
 #include <linux/io.h>
@@ -78,6 +79,8 @@ struct printer_dev {
 	wait_queue_head_t	rx_wait;
 	struct list_head	tx_reqs;	/* List of free TX structs */
 	struct list_head	tx_reqs_active; /* List of Active TX xfers */
+	/* TX requests handed to the endpoint, completion still pending. */
+	atomic_t		tx_in_flight;
 	/* Wait until there are write buffers available to use. */
 	wait_queue_head_t	tx_wait;
 	/* Wait until all write buffers have been sent. */
@@ -333,7 +336,7 @@ static void tx_complete(struct usb_ep *ep, struct usb_request *req)
 	list_del_init(&req->list);
 	list_add(&req->list, &dev->tx_reqs);
 	wake_up_interruptible(&dev->tx_wait);
-	if (likely(list_empty(&dev->tx_reqs_active)))
+	if (atomic_dec_and_test(&dev->tx_in_flight))
 		wake_up_interruptible(&dev->tx_flush_wait);
 
 	spin_unlock(&dev->lock);
@@ -687,20 +690,39 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		if (dev->interface < 0)
 			goto out_disabled;
 
-		list_add(&req->list, &dev->tx_reqs_active);
+		/*
+		 * Count the request before the lock is dropped.  Below this
+		 * point the endpoint owns it, so a reset or an unbind while
+		 * the lock is open must not be able to hide it from
+		 * printer_fsync().
+		 */
+		atomic_inc(&dev->tx_in_flight);
 
 		/* here, we unlock, and only unlock, to avoid deadlock. */
 		spin_unlock(&dev->lock);
 		value = usb_ep_queue(dev->in_ep, req, GFP_ATOMIC);
 		spin_lock(&dev->lock);
 		if (value) {
-			list_move(&req->list, &dev->tx_reqs);
+			if (atomic_dec_and_test(&dev->tx_in_flight))
+				wake_up_interruptible(&dev->tx_flush_wait);
+			list_add(&req->list, &dev->tx_reqs);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			return -EAGAIN;
 		}
+
+		/*
+		 * Check the interface first: if the gadget was unbound while
+		 * the lock was dropped, req may already have been freed with
+		 * the rest of the printer, so its list node must not be
+		 * touched.  Only a request that reached the endpoint belongs
+		 * on the active list, and it may have been completed and
+		 * returned to the free list already.
+		 */
 		if (dev->interface < 0)
 			goto out_disabled;
+		if (list_empty(&req->list))
+			list_add(&req->list, &dev->tx_reqs_active);
 	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
@@ -725,7 +747,7 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 	struct printer_dev	*dev = fd->private_data;
 	struct inode *inode = file_inode(fd);
 	unsigned long		flags;
-	int			tx_list_empty;
+	int			tx_busy;
 
 	inode_lock(inode);
 	spin_lock_irqsave(&dev->lock, flags);
@@ -736,13 +758,21 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs)));
+	tx_busy = (atomic_read(&dev->tx_in_flight) != 0);
 	spin_unlock_irqrestore(&dev->lock, flags);
 
-	if (!tx_list_empty) {
+	/*
+	 * The count covers a request from the moment the writer commits to
+	 * queueing it, so it cannot miss a write that is between
+	 * usb_ep_queue() and the active-list update.  lock_printer_io is not
+	 * taken here on purpose: a reader holds it across an unbounded wait
+	 * for host data, and waiting for it under inode_lock() would park
+	 * every other operation on the inode behind that reader.
+	 */
+	if (tx_busy) {
 		/* Sleep until all data has been sent */
 		wait_event_interruptible(dev->tx_flush_wait,
-				(likely(list_empty(&dev->tx_reqs_active))));
+				(atomic_read(&dev->tx_in_flight) == 0));
 	}
 	inode_unlock(inode);
 
@@ -918,19 +948,41 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
 
+	/*
+	 * Set the flag under dev->lock before the endpoints are disabled, so
+	 * a writer that is not inside the queue window backs out, and again
+	 * once they are down, so a reader that consumed the flag while they
+	 * were being disabled cannot make the reset disappear.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+	dev->reset_printer = 1;
+	spin_unlock_irqrestore(&dev->lock, flags);
+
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
@@ -939,19 +991,7 @@ static void printer_soft_reset(struct printer_dev *dev)
 		list_add(&req->list, &dev->rx_reqs);
 	}
 
-	while (likely(!(list_empty(&dev->rx_reqs_active)))) {
-		req = container_of(dev->rx_buffers.next, struct usb_request,
-				list);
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
