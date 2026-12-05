Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452212;
	b=H2VyD0b2HL0mQaMxvoJPOFGUC+bqQLuZ52eJUomIVvfoTuyJ0G7ul93V/js+OmqOojYT
	 JUihhsXevJCvr4Sv+KxVfd7h5M+R1YW4jUXqczXp6lHf9OiNvsbW9lxM31TKo0f1gNQgA
	 lytC1cep/g8Filhkex+qh6V4PaQUJD+ovCsqUJaxqgiApqH0TLHc7ojl74L4aCsA/2Try
	 qmqz/Wt+/RKCBY42CaO2XMzFNP8DCKQCzOCHw28RWEoLR77ybgtjC2I00ybo4ijZXMoKt
	 9OtuEc7amC9uRtwguN+jO02V7+vNMLHDZb02cckEUk1id1RH4DnePwtegZmQpJvv5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
	b=h5970drMNx+rWZV09i/x6Tqv2i276DfhCWkWsBocVMHImZpdt52ekvXZy+I/vHcziLpb
	 T7P0Z2/rO32DHsrqtvuDzJhKam7q6kvbfD4nkXMPfAUuyRmKb1sIykInGChi/tcO0P+gA
	 hT+TDi//IIqSiio/A9J1ovs3seOjOyEMugIhoCC4Uo82iho/8e2t8CmOjRs5VJKw13bnW
	 D/BvjI/RCSU2qfN+bJcqkbofDh4xufm4L8eMdfu358xT7sT/QFbFx71BZYGt+CAZ64Z3l
	 QpDSUMxJT4Ka1ZCC80t2WVjgwa/7MFngRLicKUxGJhGFWBfjcYml/QhbfchSx9C7nQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECoBT48q;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCE5606A336
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 06:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCE5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECoBT48q
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso628563d50.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 22:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452211; x=1797057011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=ECoBT48qmjxhnXW1BzWqgu06gcd6U6QEnXxdoc0a5csupxY16D8aImFCvv32fwDVAs
         od+FZ6pMTwKaXyHSyL22a39cmKoLMUsxfPsWqERKhOB1j9sKGhOgPf+uIHyKrIuaupW8
         3cs419vxpXIQv47OI26cVZEzYapTKK9NOo2yX4fkFrj97wXzv550Q9Xy+eTCcUXeEm4Z
         eeuogPKrw9b9sbkLGAhC+qnmhLJuyfFp120QAMJiw0ddQ7CW+vFH2fI5AYJNEhwVnr9V
         v3bjrRCHHABeE9QG0ke/1eDmxGZwOM849gfWcKV5CmPFt/vA8jMuE0ffKDJJS6gJfOqa
         tQlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452211; x=1797057011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOYkCZqSs4wzWNsibPvCsyJUGYjpo8QdjSGkbEP6H1U=;
        b=MVOeL4kf0FeTvCAOkPMKE3NnkT3yQ+0smlxnJMbgOcbRpPtL9KBWP3MwLKv4sqYwLY
         3dfvl65kY2aw4ufYDnxpYCaUyMUUBEWCM0uhJgtPJ2HgUkJ6NETCB5oiUyYUpbLS2nXJ
         G/+H8G02SIrodYpcTxwCSx9h2kRQnIaoIQkh3O7r9BQ/ewCPc9MGWOuahaClX8xWX7DP
         4qXaAo338z1PCeLFBHK/5+Pib5ZC9ZZX4fU6MzKPAwHfCfSAHQItk+xFnoLxW5nk5sXv
         HPXSok5mpPz5HuirEhW1Nu+7fVVRA9EN90Sv+u6mkKjkDSxXsEjw/vnO8GpKxNaWONOI
         OUkQ==
X-Gm-Message-State: AB4q+uGRJTxu1v9x06xzP3I4haKuCyBxMdNEKhlyA6YK9PVVeJ1A9Xgd
	lfxAwK/DeqqkKdnFQ8M+94taV/mrOwhU/r+FQkNwmkwj/FvctYAg6ItB1udZbzH6
X-Gm-Gg: AZFdTZdJeBJVHESJ5mTKNs6SsM3NFC++IKejE5qrJ4n50wqktNrR5+oRasTFo1RbifO
	XWPpGwR2WNxHkF+c2vUkAeX6gG6wJLAUa5XJd3yfeTItVYKY0/YadFfCeIawIsiS9KKHt7wl1b+
	uXajYuAsM5DCJAU2i+0GM3jSD6ncWX1Ju11dg4dBFL+sejF0k40uBXLhsulFuqb+q+QNDgQLCRp
	OPQUyXiQQTBK29Yd1b8P1sl0wHUYrrg+M+my5xkzP9y/FkBBjhHz3sE9mZ57cLdo60LFDpgZ93x
	pcj/+iiecubca9uMkPh1U5P8TvCmIdGKCCecX3vhgPnzMljZy47UD2Exc/FKH1hTnyyHcftXbOn
	AnvH+Ennu+K9YnwmKz/uq0+cmS1FVoC1oAUip/+hzMvQMqaVoEXuUn+hXWYA/UMA9CauJ4FV+ZD
	c1zXntZSOCrXonDQZA9nem6/LnKNI/XDfSQvY5/DBZs3aPuSO7Tv5K6NRv/hLpjyZaswVAcLA6B
	DYRZVlk/ht7+ImpYNVU9COgH27Vffych2N8xeyFgKdXaQV0xAGVb5BZUy7h7LETtq+OWZYLXMjU
	GwXBV3C3mrUN5bAWZxl/udMo9fIQizwaIT5iLmP2fqj+VzUUDpX9LDhqkRnxHhqSYJbmxn8mv3m
	0aDRSbke0EfT5k9VELT3SPiKI9pzW
X-Received: by 2002:a05:690c:3510:b0:8b5:5e99:b04f with SMTP id 00721157ae682-8b660d4b699mr17510257b3.37.1796452211007;
        Fri, 04 Dec 2026 22:30:11 -0800 (PST)
Received: from Xinshengs-MBP.attlocal.net ([2600:1702:7d20:7d20:9cee:247c:b219:2f5e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6608668f9sm19557057b3.9.2026.12.04.22.30.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 22:30:10 -0800 (PST)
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
Subject: [PATCH usb-next v2] usb: gadget: pxa27x_udc: fix locking in req_done() on PREEMPT_RT
Date: Sat,  5 Dec 2026 01:30:00 -0500
Message-ID: <20261205063000.75015-1-xinsheng.zhu.ny@gmail.com>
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

When pflags is NULL, acquire ep->lock before ep_del_request() to
protect the request removal and status update. Release the lock
and restore the interrupt state before returning.

Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
---
Changes in v2:
- Acquire ep->lock before ep_del_request().
- Keep ep->lock held across request lookup and removal in
  pxa_ep_dequeue().
- Update the kernel-doc for pflags in req_done() and its wrappers.

v1: https://lore.kernel.org/r/20261205031306.25065-1-xinsheng.zhu.ny@gmail.com

 drivers/usb/gadget/udc/pxa27x_udc.c | 39 ++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
index 9fd079cb65c6..2c4e46533999 100644
--- a/drivers/usb/gadget/udc/pxa27x_udc.c
+++ b/drivers/usb/gadget/udc/pxa27x_udc.c
@@ -650,17 +650,23 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
  * @ep: pxa physical endpoint
  * @req: pxa request
  * @status: usb request status sent to gadget API
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
- * Context: ep->lock held if flags not NULL, else ep->lock released
+ * Context: ep->lock held if @pflags is non-NULL, otherwise unlocked.
  *
- * Retire a pxa27x usb request. Endpoint must be locked.
+ * Retire a pxa27x usb request. Acquire the endpoint lock if needed
+ * and temporarily release it around the completion callback.
+ * Return with the original lock state restored.
  */
 static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
 	unsigned long *pflags)
 {
 	unsigned long	flags;
 
+	if (!pflags)
+		spin_lock_irqsave(&ep->lock, flags);
+
 	ep_del_request(ep, req);
 	if (likely(req->req.status == -EINPROGRESS))
 		req->req.status = status;
@@ -672,20 +678,20 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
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
+	if (!pflags)
+		spin_unlock_irqrestore(&ep->lock, flags);
 }
 
 /**
  * ep_end_out_req - Ends endpoint OUT request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -702,7 +708,8 @@ static void ep_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_out_req - Ends control endpoint OUT request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -721,7 +728,8 @@ static void ep0_end_out_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep_end_in_req - Ends endpoint IN request
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -738,7 +746,8 @@ static void ep_end_in_req(struct pxa_ep *ep, struct pxa27x_request *req,
  * ep0_end_in_req - Ends control endpoint IN request (ends data stage)
  * @ep: physical endpoint
  * @req: pxa request
- * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
+ * @pflags: non-NULL if the caller holds ep->lock with spin_lock_irqsave(),
+ *          NULL otherwise
  *
  * Context: ep->lock held or released (see req_done())
  *
@@ -1180,9 +1189,9 @@ static int pxa_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 		break;
 	}
 
-	spin_unlock_irqrestore(&ep->lock, flags);
 	if (!rc)
-		req_done(ep, req, -ECONNRESET, NULL);
+		req_done(ep, req, -ECONNRESET, &flags);
+	spin_unlock_irqrestore(&ep->lock, flags);
 	return rc;
 }
 

base-commit: 9357829ac604c28510b71b154cb6630af81226ff
-- 
2.54.0 (Apple Git-157)

