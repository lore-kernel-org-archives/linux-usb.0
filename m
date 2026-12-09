Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801860;
	b=pPxPyO1/AcjLzKD6JEAT9yRXHaO+4YVHqvzmhddCO16ybB3TydUkpRmpi9dTF+SRi13X
	 VLwNuO9CyQN9L++Tf3ogFb+gpY0Um/Xd87P6zaajKD5wGvQEnyhHAMc01dRFh5OYyZou3
	 NwGLZ/2w4g1GH9rKiVluBhWxP/6JH/UvNEeOr9Ou/CI0BLLcpMUL5wO8yPkbLuL2RO0hx
	 4kWVE8TDqDzwkqdYlJhfts43Y9YjPySCLeP2ov3SVKtPL2hhQZVT9WT3UzeLn/tOCqu6e
	 O7jsu1opk9ejrUSGnjD5lxIr1jBtT0CGK/yp9VJgcnzp5DNGGiQDYVixVpxyRA5H69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=4lT1X59ZCTSR/OTb28npRj9uUMig800C0Yr78c/qOZY=;
	b=AYtpiejIA7IKho7xoXIwcVOQlYsIRTW5dVPcR1evDSCoia4zbk0mwp5Lun7WEx+2NwR1
	 8RABMu/kAK5VVwkuQc1i7+WE/e2eWhbZ3IE+cwci+gakcwoMLX2eqankjG1cTx1Xi+/IN
	 SYBe5nGXHjcSGkfQfWm3+oi0mPjOi6sfgttX2Zwuu1zl+hoPqapnkdEZqpfUCOocaulTL
	 s6h3HYgESyXg1MhQz0/eW/CnPVFF2pBvCNyCVpzjThfcd345JNwIEhdOUXdgss/duO9U+
	 qFoLBothwHo5ZUvUjQvGOwJt0pNMy5W8sr7f+KWD8fe4RZPGkxuXsW8aeM6OrWCSkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlOrQ5jo;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6EE606A336
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6EE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jlOrQ5jo
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso4915495ad.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801860; x=1797406660; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lT1X59ZCTSR/OTb28npRj9uUMig800C0Yr78c/qOZY=;
        b=jlOrQ5jolTfMF0VDRPBt05hwIfCQkxqZgHH10QxJ0fVuiejUAj4DWwGc6KCkXNf5VD
         MrLERjw1BX+iuH7H7WvRsDuzGA29xO54oxvhtdsDcyoMnUh2cclnKaruAcsxOyku6NSq
         eYiDropsDcc6ZKpxsDAbSIVtgainGc17CsvwZG9SOVga03aayiNDXfehdTZKVFmFf6Oo
         1PVRwY2bIuddhnC8FGWp57gMeqDgkbMYsb1alYIY6x46FVoQgrGorzA5KrbrVBZXLlZ9
         eSHmhFwyrUJHXM2jlVr42/MxTBP+QaCjg+9aWfuQ/y3l04CTi+FXGTY0N5ABdYlaipMr
         mu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801860; x=1797406660;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lT1X59ZCTSR/OTb28npRj9uUMig800C0Yr78c/qOZY=;
        b=fRD/w9HNL+ucEVejbDnCXxPhZieu7J/Xu5w9cQUlah2Jz8PQOW1tu9q1kVeUVAlySs
         N0qnMD56Z2Bobx+qtrYSg4kuAhrkbRMvbqCFOgsfcrBhDTnzTMRzCXMoLhHLIpIXpoIw
         bHnCJnF/Vm0sV03cI3E+x81qxvAz2Rqyf2lGXNpK26AbfTMw7WPi0dTylapGJhjSwnId
         Ii1TfXS/mxdus8HbKRx3euHWZSIOWKXCNPhAnA1rpKuju/iEo0Q7T3bITAJcVGbx5Pfs
         9wf6kWUvI4ZPUepNKzubflm9MtD0HexcI4fC/Ek7v90wq/CMm06/0sAVH+/qnXx0I567
         2jqA==
X-Forwarded-Encrypted: i=1; AL+hErGAhbh9BoweU2Hexh5BJ2FAstVyaHs4VLqcmBbdT/4Mi0WEukuSq8tnxMh2LamVgzyzf4ZwQazBs+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv8HCmv9qA+TmG6u0EmZHLplDL/KRiYoEM0OpOztRW1rBNPXcN
	mCmnLcCLx205mBHJoPSJ1wxmzhV+0ZWSH6ejbUndAKqx94w/BTtWTJA=
X-Gm-Gg: AZFdTZcDGlznnpSdOsyRWwGKS+EEw90+U+Y8fY1yMI42on0nw2nyKhO0Hg6GJvTDI68
	nn5BVOUs/NawjACBbHf++83KSeZvKN/gf27YPXSMOw65lhpYNgop7f8H3QT9Z/llinKiSVZ2NgG
	gILgRv+XMzlhVNzjvXa5bee+3+Izb90Vt+l1fkEF8efOtjUWO0grJkUV5Qstkdfxz3DxvgHcpGD
	TLol3ZhGfU7DZjFUttWiJuK+6Z0OouSLIPmp3q7Z/D89DMLh94WMZXG24A7lUMQsDP0E17O8JvF
	f9AJcUmcSWUUltmoaMsVvkH4lS8ijExGrcsWdafj01hSQXmiAkgukSOunNrsJ8EJD7h1R3Zie7c
	5LqbqUSrHzh2WChyDYsmstE0eDZJO20m2iAJEDBVzdN+395yG7c7swKsGfR0xEgChYiH9diqRfy
	HJRHqZ8QPbPHwdsiCPzobqEkYnJRb0huqUV82Tk4DencjsN+C0Co3Tqk9OaZJDfCGGx/87QHcJB
	qfXQYiyRakGP7twcX5GG7hEqUcKSlaHuIVRNZzczeIPXY0JexJrOf/rHMhs+m6ezby9eDtXo3hw
	PjPN7g37I2RNAE4pnVrza1qgZjoqadV/JsNGw7giiqTJl4Vl6/3MNcBBadt5ue5nuD7yKLySqJz
	vX0jKjNYs
X-Received: by 2002:a17:903:acd:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f42c56e6cemr13426185ad.23.1796801859649;
        Tue, 08 Dec 2026 23:37:39 -0800 (PST)
Received: from [127.0.0.1] (ec2-54-184-168-44.us-west-2.compute.amazonaws.com. [54.184.168.44])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5819sm10151425ad.31.2026.12.08.23.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:37:39 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: [PATCH v7] usb: gadget: f_printer: leave in-flight requests to the
 completion handlers
Date: Wed, 09 Dec 2026 09:37:38 +0200
Message-ID: <179680185898.1194.13769482070931973403@gmail.com>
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
In-Reply-To: <179670987917.958.10145658306122598159@gmail.com>
References: <179668897404.24219.9430274615838262356@gmail.com>
 <2026120849-revered-scooter-2c67@gregkh>
 <2026120812-confess-perfected-e348@gregkh> <sashiko-outbox-255471@kernel.org>
 <179670987917.958.10145658306122598159@gmail.com>

This is v7, generated against 36727e33dc6a (master, 7.4.0-rc6).

printer_soft_reset() no longer moves requests off rx_reqs_active or
tx_reqs_active.  usb_ep_disable() completes the requests that are still
queued, and the completion handlers return them to the free lists under
dev->lock, so the reset only fixes up the state it owns, and it does that
with dev->lock held.  reset_printer is stored where it was before.

printer_write() wakes tx_flush_wait when a failed usb_ep_queue() empties the
active list, so a waiting printer_fsync() does not sleep until some later
transfer completes.

Reproduction.  The race does not need printer hardware.  A dummy_hcd harness
drives a writer, fsync and the printer class SOFT_RESET at the same time, on
a kernel built with KASAN and DEBUG_LIST.  On the 6.12 tree at 6339582103a2
that harness reports list_add corruption from printer_write() and list_del
corruption from usb_ep_disable() in printer_func_setup() without the change.
With the earlier revisions of this series applied it reported nothing over
about 1.2 million writes and 120,000 resets.  The functions involved are
identical in that tree and in mainline at 36727e33dc6a apart from the rx
drain list fix, so the same window is present in mainline.  On mainline
built here, the unpatched kernel ran 56,903 resets and 546,829 writes with
no report, and this version ran 65,095 resets and 649,311 writes with no
report.  One limit of that harness: the gadget's receive path is not
exercised after a soft reset, because printer_soft_reset() does not re-arm
it.

Build: x86_64_defconfig with USB_GADGET, USB_CONFIGFS,
USB_CONFIGFS_F_PRINTER and USB_DUMMY_HCD enabled, make -j1 exits 0: 3,179
objects, 12 modules, vmlinux 54,214,192 bytes, bzImage 15,087,104 bytes,
no warnings and no errors.  f_printer.o is also clean at W=1.

Not tested on real hardware.

-- >8 --
usb: gadget: f_printer: leave in-flight requests to the completion handlers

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
read yet, is moved back under dev->lock.

printer_write() puts a request back on the free list when usb_ep_queue()
fails.  Wake tx_flush_wait when that empties the active list, so a waiting
printer_fsync() does not sleep until some later transfer completes.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
Changes in v7:
 - dropped the separate locked store of reset_printer that was in v6.  The
   flag is stored inside the section the reset holds dev->lock across, after
   the endpoints are disabled, which is where it was before.
 - everything else is unchanged from v6: no counter, no atomic, and
   printer_write() wakes tx_flush_wait when a failed queue empties the
   active list.

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..f687e72 100644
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
@@ -918,12 +920,24 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
 
 	if (usb_ep_disable(dev->in_ep))
 		DBG(dev, "Failed to disable USB in_ep\n");
 	if (usb_ep_disable(dev->out_ep))
 		DBG(dev, "Failed to disable USB out_ep\n");
 
+	/*
+	 * usb_ep_disable() completes the requests that are still queued, and
+	 * the completion handlers return them to the free lists under
+	 * dev->lock.  It does not wait for a handler that has already started,
+	 * so the active lists are left alone here: a request on one of them
+	 * may still be owned by the endpoint or by a handler that has not
+	 * returned, and moving it to a free list would let the next read or
+	 * write reuse a buffer that is still in use.
+	 */
+	spin_lock_irqsave(&dev->lock, flags);
+
 	if (dev->current_rx_req != NULL) {
 		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
 		dev->current_rx_req = NULL;
@@ -939,19 +953,7 @@ static void printer_soft_reset(struct printer_dev *dev)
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
