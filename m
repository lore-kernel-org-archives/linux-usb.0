Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512972;
	b=jn4nVYVJMewcBmosy7WF1gyqByARwGsaADuxIr2Njx4vkTiGXza1Yvi5NJYMIAHq718D
	 kR8LKZsClpfC3TxsU9jReYyKOfXyhhyWNXilxd+YXCU0ZqdGglKq0cIvnzeGn4j1f+N1J
	 Ch8ssTYPuLzMbvESiOEz3sHA0wqLENAeUxvJLZUtMPy+gZLfJVKgjPiVbVPR/eFlfDKI0
	 XBcdQisxWNEmAUUoMnOcYayDmx6QmGk0vu9JBJnb2qvjl7JnYAMzEMXynUFSVlDWWVNa3
	 DS2qxsngaE9qm27zfJlz1wC59Td0XKgXDky7L/HObMhtTgng1dbyGhGCENAy8nBbrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
	b=u1RbqJZPwstWmGu6wyAQD7gFIClTZ/1N8zJA0As/qqYTIKVKeriiRUnr7nn7sjxyjKFq
	 zjJuxyoE7XsDr/3v1L+4DyR8tmVhRb2Td+iinElFVyZjsOrpGj1tDGxkLoGYk5iOw/HVV
	 hQA84VbQ7SVtQbnU0voxZseQo6t8vQKS0SwoR1cpYT72OGJxNC4ZJPZFWgxokSe3rKHYj
	 iDpS6lEdGq+GCUKEoGuz3jnapmqNl0DT3HNgNjqtRiGJrIZTWqZu/5ys/ahpxGn1g4cuX
	 xozi8KHfVKJrV68MmsqRsgqZE2c4n7G/6AUHGgktWhK0P0L9mV++ZEHZtKqLne7lohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDt5WKbF;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF3D606A31F
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 23:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDt5WKbF
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b536ef1456so3766857b3.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796512970; x=1797117770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=DDt5WKbFJ/rIbICtLPMi8AMgQZIq2fC+IzUcme8eOElnj/yvNj31KIthDaxq+lIHqM
         uq0QzdBV4q5GAwCjBHcCiOFR0uX2qU+wGeXjwnGxwrUIzVZryoqg5LAgyRX2J6W0RTaR
         pSMLoHHenb/c/mD6HCrd4HRh28TOcdbBgdnHk1mLXNbx9sDNsyFT1bwrRHXGl9hmxl7z
         CxkpRQKZXl/8HRB8Z0Sm0nmOULIx33PEBrLqwZLJhEdFN0o2YqRD1ixsqcAl7B3j1+Zh
         vZNvPQBx7hQA0ZPzjyqX+Y/a3B1ZZOMOVTalt2agpID5YC1aPHhhsrT6JjlnVJeV5eMa
         5LpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512970; x=1797117770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HdHt5f3dwudRYRQ6VqkklGnm+n+lMzGNdyW8kQc71o=;
        b=DGeF/Tg7BIIfz2nrz6CUF1Pky/W4TNWARFZImgCTyx/gpogI72eJ4OrxVkcJgbsnwR
         dQoFjRFm+/K+Aqt6Y/Qy4FjqwatuO5fL0lwGs/KSYTVYWhr0xK9Wxg305qCSh+eiCdFR
         PsQgk70WkWVFV9GYOuESmOwd2PgIN0pOmAXnmgqYZyE2dw/e2zoP5XdoyVsNyQBVrsb8
         Mfxl0FWhVWzFNLQpS9ItZgOWhPP1wzNAYdjpfVeli5gDJBS0BF57Se8SBrs7zLQonAry
         NL5SdtrxxeRWOaJP44Gh7HV/1JtgY37w/4O8E5vx7B/GYk4+JGLyXDBzuoDm2FcmSf4X
         6BOw==
X-Gm-Message-State: AB4q+uHDzbka3rpOuYI78/CJOtwrKpWJxG/+a9Qcvxt+b17y2651wJMT
	TA+1nkTanQsOeb4qmQaUcVX/BXIwPk0lf6s6takVwfYWi00EnP7mHRthNrjY5VHN
X-Gm-Gg: AZFdTZfOAnPzyPg9DdYwSCnwWe1/uv9P9yAe5/fNRpouz5d93PR+p0OFGcNUNB8vzSW
	ttDQz+DMsfPT7LjilbAdtMd6xzg4yRPJ2Kip+yularrJeVoaWPvttO3kz7YrsswS6dae8Y59Dux
	EoaGczYqA6UNQ7YY2fW+qHw0xL2vrjy9cqXPc6JVgLl6J+vlEAvOxgvmofJFBxIJdniGj2jD09Z
	mP8Ccuh8Q/gSHxlM+b4MavzSYkYx9EWrnTvnmqVxSmBvujeOUX+sjRTwgV0hqyRemSRNBmFMcZQ
	ddWgPO3FPWtQpS/PBsdGKqdCifhRz6cQGfCl70WvVWWhm1npd4o13DoPEJsEY64oOn+RcCYqpOO
	j9A4LyrRtzqYBtA4TeY7WRXAArpBGAA9ZtvK9XpZCnTewlvBvHFl98mt+OtkeAhARdYi9i3eypc
	HQyUO83gTMFOyVP2fLswYRu4xC31I6nE3m/tdJLuv1Nq0JMT9b+6ruGkEjTklluIamhtLBTKsfW
	whVR/VWikicMoZ7kc3r6LcvSBjXJfQuVbuO9njjpTtf6kANLD2W9bSeZNSv2Gp/yliMRN/SWweN
	sdlDq0Cvpz58Zi+MUNlQTjl0PxOw6YLSXmDyeOxMqz8kXAXZvxXBR++pPZYYIk+zJuTHIIEDeTj
	EUfxTkxA=
X-Received: by 2002:a05:690c:60c6:b0:8b3:38f3:8644 with SMTP id 00721157ae682-8b659da7a0emr22870407b3.11.1796512970476;
        Sat, 05 Dec 2026 15:22:50 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm2681699d50.5.2026.12.05.15.22.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:22:49 -0800 (PST)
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
Subject: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request completion locking on PREEMPT_RT
Date: Sat,  5 Dec 2026 18:22:47 -0500
Message-ID: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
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

Require ep->lock to be held when calling req_done(),
ep_end_in_req() and ep_end_out_req(). Acquire the lock in the
previously unlocked EP0 completion paths to protect both request
removal and endpoint statistics updates.

pxa_ep_dequeue() drops ep->lock after finding the request but
before removing it from the queue. A concurrent completion may
retire and free the request in this window. Keep ep->lock held
across the request lookup and removal.

Remove the now unnecessary pflags parameter from the completion
helpers, update their kernel-doc and add lockdep_assert_held()
to req_done() to check its locking contract.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v4:
- Require ep->lock to be held on entry to req_done(),
  ep_end_in_req() and ep_end_out_req().
- Move lock acquisition to the previously unlocked EP0 completion
  paths to also protect endpoint statistics updates.
- Remove the locked parameter from the completion helpers.
- Add lockdep_assert_held() to req_done().
- Update the corresponding kernel-doc and call sites.

v3: https://lore.kernel.org/r/20261205214738.93588-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 84 ++++++++++++++---------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..32285d66393e 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,16 +650,15 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held with spin_lock_irqsave().
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Temporarily release the endpoint
+ * lock around the completion callback and return with it held.
  */
-static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
-	unsigned long *pflags)
+static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)
 {
-	unsigned long	flags;
+	lockdep_assert_held(&ep->lock);
 
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
@@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint OUT request (completes usb request).
  */
-static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, !USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint OUT request (completes usb request), and puts
  * control endpoint into idle state
  */
-static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, OUT_STATUS_STAGE);
-	ep_end_out_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_out_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
+
 	ep0_idle(ep->dev);
 }
 
@@ -721,35 +718,36 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock held with spin_lock_irqsave().
  *
  * Ends endpoint IN request (completes usb request).
  */
-static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
 	inc_ep_stats_reqs(ep, USB_DIR_IN);
-	req_done(ep, req, 0, pflags);
+	req_done(ep, req, 0);
 }
 
 /**
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
  *
- * Context: ep->lock held or released (see req_done())
+ * Context: ep->lock not held.
  *
  * Ends control endpoint IN request (completes usb request), and puts
  * control endpoint into status state
  */
-static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
-	unsigned long *pflags)
+static void ep0_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req)
 {
+	unsigned long flags;
+
 	set_ep0state(ep->dev, IN_STATUS_STAGE);
-	ep_end_in_req(ep, req, pflags);
+
+	spin_lock_irqsave(&ep->lock, flags);
+	ep_end_in_req(ep, req);
+	spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
@@ -770,7 +768,7 @@ static void nuke(struct pxa_ep *ep, int status)
 	spin_lock_irqsave(&ep->lock, flags);
 	while (!list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct pxa27x_request, queue);
-		req_done(ep, req, status, &flags);
+		req_done(ep, req, status);
 	}
 	spin_unlock_irqrestore(&ep->lock, flags);
 }
@@ -1108,7 +1106,9 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		switch (dev->ep0state) {
 		case WAIT_ACK_SET_CONF_INTERF:
 			if (length == 0) {
-				ep_end_in_req(ep, req, NULL);
+				spin_lock_irqsave(&ep->lock, flags);
+				ep_end_in_req(ep, req);
+				spin_unlock_irqrestore(&ep->lock, flags);
 			} else {
 				ep_err(ep, "got a request of %d bytes while"
 					"in state WAIT_ACK_SET_CONF_INTERF\n",
@@ -1121,12 +1121,12 @@ static int pxa_ep_queue(struct usb_ep *_ep, struct usb_request *_req,
 		case IN_DATA_STAGE:
 			if (!ep_is_full(ep))
 				if (write_ep0_fifo(ep, req))
-					ep0_end_in_req(ep, req, NULL);
+					ep0_end_in_req(ep, req);
 			break;
 		case OUT_DATA_STAGE:
 			if ((length == 0) || !epout_has_pkt(ep))
 				if (read_ep0_fifo(ep, req))
-					ep0_end_out_req(ep, req, NULL);
+					ep0_end_out_req(ep, req);
 			break;
 		default:
 			ep_err(ep, "odd state %s to send me a request\n",
@@ -1180,9 +1180,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 
@@ -1993,13 +1993,13 @@ static void handle_ep0(struct pxa_udc *udc, int fifo_irq, int opc_irq)
 		if (req && !ep_is_full(ep))
 			completed = write_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_in_req(ep, req, NULL);
+			ep0_end_in_req(ep, req);
 		break;
 	case OUT_DATA_STAGE:			/* SET_DESCRIPTOR */
 		if (epout_has_pkt(ep) && req)
 			completed = read_ep0_fifo(ep, req);
 		if (completed)
-			ep0_end_out_req(ep, req, NULL);
+			ep0_end_out_req(ep, req);
 		break;
 	case STALL:
 		ep_write_UDCCSR(ep, UDCCSR0_FST);
@@ -2074,9 +2074,9 @@ static void handle_ep(struct pxa_ep *ep)
 
 		if (completed) {
 			if (is_in)
-				ep_end_in_req(ep, req, &flags);
+				ep_end_in_req(ep, req);
 			else
-				ep_end_out_req(ep, req, &flags);
+				ep_end_out_req(ep, req);
 		}
 	} while (completed);
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

