Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805682;
	b=qYM1LECVvSHa0oNnql1MOyV5FMM0YSbbE4S88eXkysCc62dqN3YqJ/zeTehatTsFHeyx
	 fzy79U6v3+zcZXnjTaQD1J0Zo6MhHOONVrcxEU6e6tF8z1cMmvZya5I6ZoOqRq0Cq7jXj
	 sqkTYl/a3kBJ9pY11IYV+WoCKi6F1CXQ20aKvSjxwLKTKtq99SL0sGKqxNfgw6AQjtWiW
	 mwuhiTa4ABU+zliFxIOlYkYyIleu3+U2SJdg66zOAtlAx/py8RbOL/J8M+HQX9sHw0HAc
	 5aTW3UTwJot/zjlDS01F/faKND5fZ+J2icyRJZZP3pPwAEbCASuixq6fZ/L0z36Gv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=w/qPg6lEBjyyzEDhXTEqFwcZtlzWAsx2Dj0VvlOA9aE=;
	b=VX9ws+s1HveZuV22dmUjgX6/mlAcjY3r08pO5GFt6pz5RzABgkX407yhimwYdcLhTOdh
	 f/A1a9gtKO2ihMULWCDos0fYPyTA+XoQOpEJejHgBHy3Es6F6MolRJlapTjaiJX9GUpYT
	 wHkao1eFjjh6ZYxveDAszWqY1u+LyHZ2G2ONTtlsa40Ahr8k+RWay2jtCkHML3zouH27w
	 p3LKfZT9A/RmlcTpixQqIcXcHJrPf5eBU2BgN3jXuYwLAg0ZmFkELHNPtYDh9I0Xi9P8B
	 u7DCHDuAvv+u3DJeom4e7tjKe6GaH+PB3xfs8bvXowPkBSNQYaV6myzjClk/eGSLDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5jDz3Nw;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935D7606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 08:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 935D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5jDz3Nw
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2f59de176so629475b3a.2
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 00:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805681; x=1797410481; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w/qPg6lEBjyyzEDhXTEqFwcZtlzWAsx2Dj0VvlOA9aE=;
        b=j5jDz3NwnInUtLO/2Jo3Ec3DsBPDSKAqEN5jUbW+Bm9ny71f9O864N8SXXrLSaTpu8
         J5Mmvz+Hh0c4N74GqM7l39olQoOmn02ulZJiqkLIs5MvrLma3c5Zi1SSXGwvdmdkfyMw
         bGaId5p8LoAUrKp1zzyG0OicYWrNRIK6aXye58jQWmMGWOVjjF62IMHGbTu9mlw/0rG2
         titi+W3IADmS4FWO/XxQvt74EIXvF59jhHTFszLMiCRVUWxxUV4LIyUB79QQyaIYfqvn
         h8NKru6Yo9+rT4MJWVoy/FkQlcFXngCNwaacswjPgyv27sz/sNz0nJh8H3HNg/Hh0ik3
         Ubug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805681; x=1797410481;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/qPg6lEBjyyzEDhXTEqFwcZtlzWAsx2Dj0VvlOA9aE=;
        b=P9rVd/fOKKMs7KBci7Dw6dmbtVXWtsM8tLJkfTf+qj/uU1hyceriiFniB5UGWQ3t3v
         dXGOWEUoHW7PPhWyIBpWkL7YEp3E1HRYfnBt390QsA6MZvDX6QtOBYfPqzyfTQT1DKnQ
         LfBBBA2s3nVRGcHwG0D4hpfBsOLKj16FlWa1z2WMqrJuhhF5vgCsI0YN+oE6kV48X/6L
         HZccl3Fi4NcDjQRHpM2L1+Wj0abtrSq4ICWKHQlfEu6NmD83p8oz6UxbroM62xrYBUpF
         sJ4CgBt2yxdNaycg7NBjzT7q2uLJRCIGxbxeMloig+Vh3c58NvqWwoa9MKpyCfH5w8QA
         lKXg==
X-Forwarded-Encrypted: i=1; AL+hErGY4BkLDy01G4aXqkSkXBmU6pKSBeJH4e2kde9YLmeNImfDSAHvGbE1GH8dYiuHVVCXJPhs8DfIR6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmWKQzBYLQbgOOrpKdRdRdEz135OF2GGW122A7TE8WZR7lxnOW
	cjk202BMNgH1PNV99ry9LUrB6jFXLZpiDq4SxfKmYAuD82mxKTDsMzad+JCF
X-Gm-Gg: AZFdTZerXQsZBqGh0Py5uqp6olRKP58DniyF0O+8Ttx0mSO7DN/xDt+cWi3ICyS14um
	uZFoAQWhDwDCWvTm5WCrmGG+xhA4mm/kWOtYkerFCjOzxbLWsxtZLlpiW5XiUcyYk4QOx8SKUUv
	HjIwePpgBvyGbUKNpAC/DfItwH79L8+/+tdm8IRg6qfLYkAqibeOorTsl3LtNn6nZSCfKTkMvfq
	stepO165DPPDqIIH2gWinNo3o/A8mcmlfKvosHbyFErN/oR9wGPJoFtnhCgKhQSRQPyyxa5kY8F
	kGrovtf8xAdd+Ey4jTTJEp+ETlAVSD35Dp5HFBS7rYfbzlwCPzBQYxyjsidmVk3FODLdZmpeO9L
	ws1viU4T+dG7w/rB/bR30ki98KAyO0yD9Lf7F7Ndlad6DzN4zAarA7gpWJXvDmKZT+jTKQk5+/A
	kShcSRlzVUgzkJYr13rLenFFRTScShL98bcK36W0+wXMtjjghkpk+WKgNIpsdpNE4/dvwToqlQK
	nIH3KkTcK9G1LB2igrmJu4rDDtYYtpBMBIi0Q+XM2J++a5PFi8b1fkwT4vf02dJAUxArnLSwVJk
	Q9TYIIStWyD+ChLr+5UaKsLP7AsuUwQ9tXaK22Lpem0VEkI0+LpzxKd+bsxA/6ni2EEM4z5913n
	V7w==
X-Received: by 2002:a17:90b:3bc5:b0:3b5:dd3e:91d4 with SMTP id 98e67ed59e1d1-3b86f38ca86mr2581247a91.30.1796805680760;
        Wed, 09 Dec 2026 00:41:20 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-80-38-66.us-west-2.compute.amazonaws.com. [35.80.38.66])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cbd5dsm1150463a91.5.2026.12.09.00.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:41:20 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: [PATCH v8] usb: gadget: f_printer: leave in-flight requests to the
 completion handlers
Date: Wed, 09 Dec 2026 10:41:19 +0200
Message-ID: <179680567992.1004.14262150868155534676@gmail.com>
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
In-Reply-To: <179680185898.1194.13769482070931973403@gmail.com>
References: <179668897404.24219.9430274615838262356@gmail.com>
 <2026120849-revered-scooter-2c67@gregkh>
 <2026120812-confess-perfected-e348@gregkh> <sashiko-outbox-255471@kernel.org>
 <179670987917.958.10145658306122598159@gmail.com>
 <179680185898.1194.13769482070931973403@gmail.com>

This is v8, generated against 36727e33dc6a (master, 7.4.0-rc6).

The reset change is as in v7.  printer_soft_reset() no longer moves requests
off rx_reqs_active or tx_reqs_active.  usb_ep_disable() completes the requests
that are still queued, and the completion handlers return them to the free
lists under dev->lock, so the reset only fixes up the state it owns, and it
does that with dev->lock held.  reset_printer is stored where it was before.

v7 had a hole, found in review.  With the drain gone, the reset's wakeup on
tx_wait can fire while tx_reqs is still empty.  If printer_write() then puts
its request back on tx_reqs after a failed usb_ep_queue(), it woke only
tx_flush_wait.  A poller that had registered on tx_wait, seen tx_reqs empty
and gone to sleep was never woken, and no tx_complete() could run to wake it,
because the request never queued.  With q_len 1, it waits for EPOLLOUT with
nothing left to wake it.

v8 wakes tx_wait wherever printer_write() puts a request back on tx_reqs:
after the failed usb_ep_queue(), and in the copy_from_user() failure and
dev->reset_printer return paths.  The first is the hole v7 opened.  The other
two predate this series and are included because the same missing wake can
hang a poller there; the call is the one tx_complete() already makes.

Reproduction.  The race does not need printer hardware.  A dummy_hcd harness
drives a writer, fsync and the printer class SOFT_RESET at the same time, on
a kernel built with KASAN and DEBUG_LIST.  On the 6.12 tree at 6339582103a2
that harness reports list_add corruption from printer_write() and list_del
corruption from usb_ep_disable() in printer_func_setup() without the change.
With the earlier revisions of this series applied it reported nothing over
about 1.2 million writes and 120,000 resets.  The functions involved are
identical in that tree and in mainline at 36727e33dc6a apart from the rx
drain list fix, so the same window is present in mainline.  On mainline
built here, the unpatched kernel ran 56,903 resets and 546,829 writes with no
report, and v7 ran 65,095 resets and 649,311 writes with no report.  One
limit of that harness: the gadget's receive path is not exercised after a
soft reset, because printer_soft_reset() does not re-arm it.

Those harness numbers were measured on v7.  v8 differs from v7 only by the
three wakeups above, and that harness does not exercise them, so v8 was not
run through it.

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
fails, when copy_from_user() fails, and when a reset is in progress.  Wake
tx_wait when it does, as tx_complete() does, so a poller that slept while the
free list was empty is woken when a request returns to it.  Wake tx_flush_wait
as well when the failed queue empties the active list, so a waiting
printer_fsync() does not sleep until some later transfer completes.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
Changes in v8:
 - printer_write() wakes tx_wait when it returns a request to tx_reqs: the
   failed usb_ep_queue() path, which v7 left waking only tx_flush_wait, and
   the copy_from_user() failure and dev->reset_printer paths, which predate
   this series and carry the same missing wake.
 - no other change.  The reset change is exactly as v7 has it.

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..18dfcb7 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -666,6 +666,7 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 
 		if (copy_from_user(req->buf, buf, size)) {
 			list_add(&req->list, &dev->tx_reqs);
+			wake_up_interruptible(&dev->tx_wait);
 			mutex_unlock(&dev->lock_printer_io);
 			return bytes_copied;
 		}
@@ -679,6 +680,7 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		/* We've disconnected or reset so free the req and buffer */
 		if (dev->reset_printer) {
 			list_add(&req->list, &dev->tx_reqs);
+			wake_up_interruptible(&dev->tx_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			return -EAGAIN;
@@ -695,6 +697,9 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		spin_lock(&dev->lock);
 		if (value) {
 			list_move(&req->list, &dev->tx_reqs);
+			wake_up_interruptible(&dev->tx_wait);
+			if (list_empty(&dev->tx_reqs_active))
+				wake_up_interruptible(&dev->tx_flush_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			return -EAGAIN;
@@ -918,12 +923,24 @@ static int set_interface(struct printer_dev *dev, unsigned number)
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
@@ -939,19 +956,7 @@ static void printer_soft_reset(struct printer_dev *dev)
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
