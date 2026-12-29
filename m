Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510321;
	b=J1TLWefv+7BPxo75CFIjiRvIKz6VUKrOyvqnajolVp3GTommIwABdHm7yX0CNkQ0521p
	 qh3JZGAP72s9eAlf3gVAaW3vvLon3zOjpLKjFK7pER1m1H/xuoBp3MR5AZ7fcyxqYQrX+
	 62lkP6otnyo9NRkoKo1Mazpf9HMCfvlHs1wteJ0kiw9IssEq0uJ8sYsz+lLzdUYJvSU9V
	 3z7j47M9fxMuBbdYWAe1kSD4YQ6ZB+1R48+MjupQoWB+jnhEE93pjK7ew9p4D+LykQ7QT
	 BAYzZApHylrbvcFHdywZSf4p+2p8TaYxBZraSTdT4Huloy6HdmZX/F/dpGDJTAQD6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jFAjPPXWvC5r/9jjHRSCcyAtW3DowXRhVc4wt5v0XPo=;
	b=Y3+hJevnWZUofgnwF4ujHxsc+w+1z1TuumgxrGS/NkJp8ULH0D9Foit4l/6I7w8UlEhM
	 OWfR+AKTZSvxwNu282a4V9GIcQ4Tye44FWBrEGY2g1vXAyNhsQIWBUrmuQ6MipIFqeL6a
	 5HTbPj7NE56tVqsav2BQp2ehKDPAYGq+hSi0Zy31wkUJTlhDfJwFbGhdy+sSL5tXwShOl
	 nhZ4VeELyTFiLDt7slLCAzIekk9UScM7/yPDJAt7kXoHyccqB4DpPncJTAZxj56wJJFA2
	 ms1VWEls2fYisJhLe0JLXk4QD0oLv0ChF7txdvPpyexmAYAtjUJ/Z1jtvT+/LmqC2Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQg0Ha9i;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E71606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E71606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQg0Ha9i
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7309e15a4so47886045ad.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510320; x=1799115120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFAjPPXWvC5r/9jjHRSCcyAtW3DowXRhVc4wt5v0XPo=;
        b=EQg0Ha9iNlB3dONRqf1trPj9vvnbAHZgk6/Z45+/DX65g0TkJQxYLrtcmJud91EAcn
         0cg5MARPx+GVgRXDxCtgqYygNSvPJ2sqpEJgW38D1jfUdooGjZszRHWNns0MBYP3yb3q
         jNr+f1dCXORwMldWPINNpT0IP4SuRKvaKrtmIlR/PvF0OWE3uOyL2uAH5VMB8I/Gs2+1
         zVk2HW+WB44G+JXv+fClanvQI6I0moxuSEsXChBXvB1C4IlgYxb97Cw+PV16ewVlan4p
         f+5EXQoUApW1mcJaCuntO4QGCPi1oYrqseOK0p6g3nzGyu97nMVe8jcx9NtOara2slrT
         PdoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510320; x=1799115120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFAjPPXWvC5r/9jjHRSCcyAtW3DowXRhVc4wt5v0XPo=;
        b=P2q12kQiM6CI6TWs2Aexti7SZDwhNXnagzq4nO/mg9fQGswGpXYEdEZ+iG8LPL1KA8
         uVZWWfkm4XZenTP2VVO+0pfErIJpJCK901k5zcns0whXjl7stDik87WsUuBtfoEylN7Q
         ZRQm1SokHsFqQTSlbqn+YxNuBxUXwrDaF56YcYTlHPyFhVEFwkw0KHOPiSu9InS1daQi
         5ra6u1Dk7A6ZmO/exp4avercmAK1UYBFfDrmdJ8CjwXmudYsOEX1lo+TY4ANS/xzbU2m
         V4A9sM32y3qqTDX0kfAJvA8KBov1JudlXIAMi2l7ZWSyvFEXe5pcMArpxH7onziG5GRi
         BqGw==
X-Gm-Message-State: AB4q+uG8eIR1uli8pB+++jWluFN5dV789V4v2OMyU/N8VJDWE+v2SIKq
	2jnuQjAqRtosLaZewm08KKOL+twDuym0vqdN6FAQkzbdifuNp+0ROe1JH+sL20hI4n61
X-Gm-Gg: AZFdTZdxtIL6nHULcFn7fx9aLN5RJMwrWaJ+DiTGbbJ4mVyk1EF0AmKDa7ULR5ZEupH
	kZkyuB9jZx3FRx0mDZno7dkd91DDCqPOjlm716xf9F0MPlMTrdhnQJFWEBeGWp24T0qMNPgHIYg
	2h1THRAhkFxyUpFGDXWrqHBXEyIh32KuxxUO+DpoOAMdYh2IZn+Hdez0MzF6AsDPR+gzMsvPYcl
	9sP7kVL4qq7uYdNj7qH8MG8mY6qVj/as4srNaP+hi4Poj3XVYE0zaD349RoNO84ckLvAsfDqvMF
	uW9UQkcYmGCfgpwroVXqSw/gYtvLIcvg0gsFmy9bro8Dlanw8eY1gQfeDd/+FFJBT/EGcG7DrTz
	lsbZNMoR5Qwi6ekxPUPIr1FyHzQVDEbrT1Yn3wt7OI2daQYfJL7XG0Lc5hGMYTxitrCLAK3YD+G
	6VoXb3NiHewf/yOVsSH5aT4ope1X+78fVpBmFCoPKM48DkozL6l7fCfjwbMTIrxuwn71juzTaIA
	MGSt1h2/hxXtr7bqeHfuWzWlrKpPok+EFwA9f9qMJ1gK/3MqfnCCL3Ijpo1jc4cdvrsUVpD6dbq
	mSy5W1CDWB6YeyAIou5yTRpuvwH1FSqFhy71etU/0UV/Hb/rhUdUyc/tMIqz5wh7C3kOQR/0Sbk
	tHUF/OWnWNWBPFxfypyUpiURslWuuXUt5KkeSpXx4rXBvu8w=
X-Received: by 2002:a17:902:ef4e:b0:2f7:2ea6:e6e2 with SMTP id d9443c01a7336-2f7723002d3mr169995155ad.15.1798510320056;
        Mon, 28 Dec 2026 18:12:00 -0800 (PST)
Received: from codespaces-14eeeb.x5gaokixv0mufkyoda4j2zltif.xx.internal.cloudapp.net ([4.155.74.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm4302195ad.71.2026.12.28.18.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:11:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org
Subject: [PATCH 1/2] usb: gadget: f_printer: queue the write request before the UDC owns it
Date: Tue, 29 Dec 2026 02:11:57 +0000
Message-ID: <20261229021158.1243-2-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229021158.1243-1-zeroxjacks@gmail.com>
References: <179841219812.1023.10450969136779101254@gmail.com>
 <20261229021158.1243-1-zeroxjacks@gmail.com>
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

printer_write() links the request onto tx_reqs_active and then drops
dev->lock to call usb_ep_queue().  A host SOFT_RESET that runs in that
window calls printer_soft_reset(), which moves the request from
tx_reqs_active back to tx_reqs; the write then queues a request that is
already on the free list, and the next writer takes the same request off
that list again.  With CONFIG_DEBUG_LIST the guest reports list_add
double add in printer_write() within seconds of the reset loop starting.

Keep the request on no list while the UDC owns it, and count it instead.
tx_in_flight is raised under dev->lock before the queue and lowered by
tx_complete(), which is now the only thing that puts the request back on
tx_reqs.  fsync() waits for the count to reach zero rather than for the
active list to empty, and the queue failure path adds the request back to
the free list instead of moving it off a list it is no longer on.

Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 29 +++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 62726eb44..800c92bc0 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -83,7 +83,7 @@ struct printer_dev {
 	/* wait until there is data to be read. */
 	wait_queue_head_t	rx_wait;
 	struct list_head	tx_reqs;	/* List of free TX structs */
-	struct list_head	tx_reqs_active; /* List of Active TX xfers */
+	unsigned int		tx_in_flight; /* TX requests the UDC has not completed */
 	/* Wait until there are write buffers available to use. */
 	wait_queue_head_t	tx_wait;
 	/* Wait until all write buffers have been sent. */
@@ -333,13 +333,14 @@ static void tx_complete(struct usb_ep *ep, struct usb_request *req)
 	}
 
 	spin_lock(&dev->lock);
-	/* Take the request struct off the active list and put it on the
-	 * free list.
+	/*
+	 * The request is on no list while the UDC owns it.  Put it back on the
+	 * free list and account for the completion; the last one wakes fsync.
 	 */
-	list_del_init(&req->list);
+	dev->tx_in_flight--;
 	list_add(&req->list, &dev->tx_reqs);
 	wake_up_interruptible(&dev->tx_wait);
-	if (likely(list_empty(&dev->tx_reqs_active)))
+	if (likely(!dev->tx_in_flight))
 		wake_up_interruptible(&dev->tx_flush_wait);
 
 	spin_unlock(&dev->lock);
@@ -815,14 +816,21 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			 */
 			req->zero = ((len % dev->in_ep->maxpacket) == 0);
 
-		list_add(&req->list, &dev->tx_reqs_active);
+		/*
+		 * The request is on no list while the UDC owns it, so a soft
+		 * reset that runs between the unlock and the queue cannot move
+		 * it to the free list under us, and the completion handler is
+		 * the only thing that returns it.
+		 */
+		dev->tx_in_flight++;
 
 		/* here, we unlock, and only unlock, to avoid deadlock. */
 		spin_unlock(&dev->lock);
 		value = usb_ep_queue(dev->in_ep, req, GFP_ATOMIC);
 		spin_lock(&dev->lock);
 		if (value) {
-			list_move(&req->list, &dev->tx_reqs);
+			dev->tx_in_flight--;
+			list_add(&req->list, &dev->tx_reqs);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			kfree(kbuf);
@@ -872,13 +880,13 @@ printer_fsync(struct file *fd, loff_t start, loff_t end, int datasync)
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
+	tx_list_empty = (likely(!dev->tx_in_flight));
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (!tx_list_empty) {
 		/* Sleep until all data has been sent */
 		wait_event_interruptible(dev->tx_flush_wait,
-				(likely(list_empty(&dev->tx_reqs_active))));
+				(likely(!dev->tx_in_flight)));
 	}
 	inode_unlock(inode);
 
@@ -1734,7 +1742,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 	cdev_del(&dev->printer_cdev);
 
 	/* we must already have been disconnected ... no i/o may be active */
-	WARN_ON(!list_empty(&dev->tx_reqs_active));
+	WARN_ON(dev->tx_in_flight);
 	WARN_ON(!list_empty(&dev->rx_reqs_active));
 
 	/*
@@ -1810,7 +1818,6 @@ static struct usb_function *gprinter_alloc(struct usb_function_instance *fi)
 	INIT_LIST_HEAD(&dev->rx_reqs);
 	INIT_LIST_HEAD(&dev->rx_buffers);
 	INIT_LIST_HEAD(&dev->rx_copy);
-	INIT_LIST_HEAD(&dev->tx_reqs_active);
 	INIT_LIST_HEAD(&dev->rx_reqs_active);
 
 	spin_lock_init(&dev->lock);
-- 
2.56.0

