Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507264;
	b=jZz17XKAHwRvhDdwJlbiNU/xJ12ch76qPLNOlwCSU9ahtz4f2J1PK3Ximuyu8B86fEjI
	 FAXuw/yacog8uB4GbNjmZ1XaI7kytFdOVcSygzZNZt7msjqnp4wUCcWJCJOmNGByuVueW
	 +TUr5Jdf/3vKHtxTiuEQEuIvF38tGaoVg5r1uKUtNuImcFCgcKC8mbkFtG7Ykf0ReWzJg
	 pNG6MaXZg0o1Mce9Cw7IX2+uc0/rQMx2L2e1KNQ5GY6itcJAhTX1MJZDU6OX6agwHrwn2
	 wdbn2BOXFbbcTwAFBgXuk+ixtOfzqAxgAH6ZXr4Er75dzOhXwUG9JFbWP0e7FMJI8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
	b=4gU1zxcn4oPMa2/LrGnusTlzDaAWhEPR0kR58v8kEgHAB2sG8+H1HVv4l22Y1KJO58dm
	 P2ghL0HaetDjrggRKQ8o8NtilJ5HL7UXvlm8RuXz+OJcJ21UYjx6PX1L6lV3pUhK9Eprc
	 tm03lcoJyKAxiutUgn0dIAw9htYLzK+C8N/wP6Cb+VArfgKQTV/RsOPQv8ifJSzT8Si3a
	 VW36H3dN1kLmiYSG8t1xB/504LcYkW9Ot0l/nTdXJbhqTQFT6/zB5LjxVOy7c0kE90fs0
	 Y94MyHE0fLA6+dxa4Vi2xVsgaHSZ3oCuEl236eYFVgZUTiB8CdJFPGjMi+ReT4dIRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrjnbPac;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CC3606A31F
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 21:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrjnbPac
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b4cc095c0bso5330847b3.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 13:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796507263; x=1797112063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=PrjnbPacNuzmi2hgTd7AANHH2UMmB7koeFgi8fTlshNjf/lGD7Ae/QshufGBO0oXQp
         7mvvXwU+j8U3kb+XKTK25lBz45iMvsao91PHOxDENtjl/AelsjjeKn2yuXj/BVfozUL8
         fwAA1uvHTo6B7ihbyMXJif6CcnAZKphj+uifkeMZWnuLos8CFkpXwdOonARghaYTVulR
         xFT10aOBTZxKqTRtC3dy5E1wnmdZ8aMgjpwH60IA7W7dTXxMPmfLSE9bZ0VEzwVULcK3
         6+ivdoFA38uBrmeFq930j6TE0Lkj5zkk5YYMJI+e0zX+f/XsdtPKfmXu4qHD/45N2Hig
         9tEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507263; x=1797112063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CiDzHcBTvhIBUXd5UNQ9F0EMFh3Q6SV+4z0KibAjz4g=;
        b=Jsp4F3CnyxtVDqDcXQefFRrR86MlPNRPxhW3467c3hIWqRJBGnm0k8pAvgQWbnfnNN
         mNYHPZw5G8ogAQlgKBIEVOKn6VoHBUkRxKWq/NZi+0wneVw+1VnVU+bfqr8gSf87I0m0
         p/o4s88TKGB6ZH6/g3Jth7mtbH735B2sIeZzXj3q6uXpULHkiDFdyyFZeeq8ONzEkrZL
         7W3UPDBYvsy9rlg4z2xJ71j9rZOAbSb/kXMl9KzdmxGd5C67awLDf6v02MFOO3JsXe7N
         iJkF8CuY13KI3CJlISHcQR1rheyrWuGL7468zHx87mGIxXYDYTy5HVEyijqk5WucoZ4g
         c55w==
X-Gm-Message-State: AB4q+uHoQpt1nOBSsoDaulYJOgUd4kJXStlxoaJe8IU4pS0yMX0GbZ0A
	tJh4z5ZMw3aH/Nve5pUUADNM5RrW++ftXWV9W00zxTjYyrKs8BSYwE21+xjCxODm
X-Gm-Gg: AZFdTZf2DrtJCaXNAQ0QEjcNrPYeYwUuexT0+qSwRrtX9PSAw/LoKAO1v9WYjUBJDgB
	1fa+nX8II+DA6u3FAPzqIi98o7ycQ8uZlD3+u5lazYkzfT7ro1oCnsSkmbcJbEAMeSds7C2ftE4
	yb4QfiEWFR4SIBMn+pu7oROmH4DqioI+9iQ5+dLLkTzFicUyCQq8sE8uwFEAby5DJ2VPOAQls6s
	py13OJzF9P6GToMwfrYP3B8ScXlxU+pJdwiOQDnHWAH8KOXvSHByTfFbbkhU7QjUTU1hKMlRzRC
	nQPjSnt5ago/gWzMMNq9WKUCTVZtjLSwkra/sBDPwpLP+5jSxPNOd5yJ+Qw6xx3WbbPe8L+QGKr
	m3yAj3KUgn9rbfTZwZiRbFy17vMR63XaSbJm4KqsF/YhKvcj4AZDaP5g8ZiRjRxHKtqoe/ySiMk
	cFC158K0yw7211+0wI67PiUjFAL03fxmBtdLUvvuAUwBYP/daSBfJj30YYMsqVuoHH3S5TFKprc
	0nnebfoAuTnvK5LiBiMIY0cxfdRy+BZ8dJeEDEnl1U8IhAOv7+pLQagN7KcZEZ6/AnKF0O8Uw2N
	gFlranmIdowL0eUCzITkPThT074ZF6aLPezqA/BPPynj6uF0sLjU8r+LbZBkLYpnEn+0UY6Wwsq
	aB/apxG8=
X-Received: by 2002:a05:690e:80c:10b0:67c:1907:922c with SMTP id 956f58d0204a3-67f72438bc9mr1386467d50.44.1796507262984;
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm2653740d50.12.2026.12.05.13.47.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 13:47:42 -0800 (PST)
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH usb-next v3] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 16:47:38 -0500
Message-ID: <20261205214738.93588-1-xinsheng.zhu.ny@gmail.com>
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

req_done() explicitly disables local interrupts around
usb_gadget_giveback_request(). The completion callback may acquire
spinlocks, which become sleeping locks on PREEMPT_RT and cannot be
acquired with interrupts disabled.

Use spin_unlock() and spin_lock() around the giveback, following
the locking pattern introduced in commit 8d63c83d8eb9
("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
and commit 09bf21bf5249 ("usbip: Fix locking bug in RT-enabled kernels").
This keeps interrupts disabled during the giveback on non-RT kernels
without explicitly disabling them on PREEMPT_RT.

When the caller does not hold ep->lock, acquire it before
ep_del_request() to protect the request removal and status update.
Release the lock and restore the interrupt state before returning.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Since the caller's saved IRQ flags are no longer needed, replace
pflags with a boolean indicating whether the caller holds ep->lock.
Update the completion helpers and their kernel-doc accordingly.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v3:
- Describe the dequeue race in the commit message.
- Replace pflags with bool locked in req_done() and its wrappers.
- Update the corresponding kernel-doc and call sites.

v2: https://lore.kernel.org/r/20261205063000.75015-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 68 +++++++++++++++--------------
 1 file changed, 36 insertions(+), 32 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..219833e68165 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,22 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @locked is true, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+	bool locked)
 {
 	unsigned long	flags;
 
+	if (!locked)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,37 +677,36 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 			&req->req, status,
 			req->req.actual, req->req.length);
 
-	if (pflags)
-		spin_unlock_irqrestore(&ep->lock, *pflags);
-	local_irq_save(flags);
+	spin_unlock(&ep->lock);
 	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
-	local_irq_restore(flags);
-	if (pflags)
-		spin_lock_irqsave(&ep->lock, *pflags);
+	spin_lock(&ep->lock);
+
+	if (!locked)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint OUT request (completes usb request).
  */
 static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -710,10 +714,10 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into idle state
  */
 static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+	ep_end_out_req(ep, req, locked);
 	ep0_idle(ep->dev);
 }
 
@@ -721,24 +725,24 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
  * Ends endpoint IN request (completes usb request).
  */
 static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0, locked);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @locked: whether the caller holds ep->lock with spin_lock_irqsave()
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -746,10 +750,10 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * control endpoint into status state
  */
 static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+	bool locked)
 {
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+	ep_end_in_req(ep, req, locked);
 }
 
 /**
@@ -770,7 +774,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status, true);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1112,7 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				ep_end_in_req(ep, req, false);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1125,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req, false);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req, false);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1184,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, true);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1997,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req, false);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req, false);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2078,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req, true);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req, true);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

