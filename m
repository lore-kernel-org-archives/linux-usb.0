Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218218;
	b=luOMg1PZM+P+62bIUqMnq9jeemqFBGGVGFshzxKrGH7eFZE6EpDLwM52Pk+F/I7tuPJY
	 sOljj76JxIO5ezQQ0S0qGhJ3wOS8MFEzXCos5vo5giSU3ZsdWNVEv/Z+9C4sWNZG43faN
	 WEQU49m2/CermG6t1U6g1EAr0+UxNh9xgAhK9w1AifyJWgUc9gAF93w0auR0X0cCTjAkB
	 kmz07DSqyIaP9wy/qVmPO1nwJYdntePnmxhbQtB+Vi24sCw51GERU9Ix2pGL9jFgF2ybq
	 X7n+BEPyHPieyS/dnpLbyAErjDOEP6/0Yr7TPsAVodl8l6Rgl4oNrrWpxQjiMHTwVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qOIYtcD7qTvfY2mNMJTBMaWnWuYHvK9VB0nKcEDTLXU=;
	b=RPPtDyIfCAwobB92v7HoFa4FpsI794HHU5hFPgQrOhMf4Zsn3KU5h4dnJB9In8KCdqcv
	 uZGIQer7RcRbRetJUPnUiwD+EugeKRCZtq5ueMEFcDlvqP8iCCnrjImzdFqFryydj/613
	 z3tc8PYOgkk6J0CoeEiacF2z3g8By5lECM8Wobp6vkX9pSO2cjIAO9ntIVteiR9cZqaxr
	 MlJuMKXGYtnjIle2XW+BqOixmBHn0tk+IbRhndQACShHB7kp4/eG5TIwcDfhi365gthSj
	 cVTX3D21V3n6ljlo+n/gE1T5wWtWmPNLOxXakBP/7u19CIkKS9GWgkQ7A+Xd46n80Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmE6m0BV;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058DB606A322
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmE6m0BV
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4566303eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218217; x=1798823017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOIYtcD7qTvfY2mNMJTBMaWnWuYHvK9VB0nKcEDTLXU=;
        b=RmE6m0BV0V6zYX42UlOPqB/4ONdGaVFJhggGuaXpRSUCVWdEVuc9LR36NQRiWoyPsC
         5SBp0IQ3ExXD1pusVJ2C+p+HqAIw/t3QkLTAfEMDXTiucp5rnpvcxrIqwd6S2uw/Y3wI
         +eXSreml5JCmTYwQYHlXsCbU1tNqrtO76UHQ9P/+JP3dwJF5++/l4dqslINl1MdeipyD
         vbKXVX6/0oh9MtbiGYtNlLEkAZQ7UGGil7qXFxVG/tqEAc2DH3z6IdQmGjzej19CPbPv
         QkZ0+oQydlCuRlttrzLuZv3Qi4TmiBwOUl2HuLEaPGhwUBdwfcP7D0N3gxPeQzUH+/08
         DsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218217; x=1798823017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qOIYtcD7qTvfY2mNMJTBMaWnWuYHvK9VB0nKcEDTLXU=;
        b=WpbrlcrwVdd1UKuP+9Diy82DjduzhED3pYhv/j4ISqeUCaK2EBy7lIOHqKcbItUc8B
         D0g0TU0/dTwoq5Mua/g9/hg1PjUmxL4zuqMvC/BimNJSbNJqNtevanL1HaA4uOJ74224
         OqUOQ5fECb2ipWSPt6PQMGLRckbCzgO8ux8xPi+PxyRAynLY/H7l3YbrQ2y6fzsYVILH
         wkE+MinobLolMZn6CMeHM8s1xXEmiOFiL8Mca4aR7MoPNbhuHzj+zGZqbNK6M5Imp7JQ
         CJesiBZUy5udActqxHDCMl8pxfetgRzCAh9iI/BPJ0KMjmAfJ/yfEGssMfbpUqcfv5lB
         uoyA==
X-Gm-Message-State: AB4q+uGMgF2SXHmbWkjzk/iKFAmwW36bUtWUx2aAiQNvk1wJyVrAEil+
	Zaa6m6XHKOJ6IapJCOIVG5LgZiYenrgjV0rFBtWleIl4SysvBypTbn8=
X-Gm-Gg: AZFdTZfSnkb7j+vtHa9sa7A/C+zH9IinK97aS+O3TcRbByF3op6xOdUg9fF12v1T7xI
	fN2z6eJW/RbGZ8cAMLlTUvkm/MGzN09yscL+pgat2yBzOVZDJbjYSZzskjg6jfBsn03DvlKvHMI
	aUNrRaPiO93MncBMTLovKFBP8I4RT6g/w5l1wE88njBgNWyvJQYaK8AP7b1hm2BYxHlLLoBrXgo
	RoudiNNa1xHv6swrO+29xaocelytRfPqsKpEWFRdlNCjE4FJTRmMtzZX4qjEetGA37vyGIrHEuQ
	sA7msHD0UI+RyJvURa/qpnltq9sOiR5UA3mHthEDCC2guWSOWS18qaOBtTetecoKfYL2YSJEX6M
	TvUmRF9AgdENYcsWm0mWxSPepK8QJsIxEI9RRzvSg8KoI9ZUPw/SJjJh11acsGvWH5SXGECCp2z
	HglrdN+uQyrFkP7fM53BXunlQ+OfYVOWIQPzX3THjYAERGnC9ofxozhqQR5Ic+FAi52riARr3ME
	y7fK1pPPve8JYq57eVpneoeRrieizZ3EToBlMbTAoerZWt69l3d733kbnir2OpeXl5Ht+gROaNV
	0je5ugAOKdHGf/9/XUZ/vMeSzbpjalo9oXbLM82e56DbZxsH9Dqy3C7T2ik=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr19094702eec.3.1798218216860;
        Fri, 25 Dec 2026 09:03:36 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm31302827eec.16.2026.12.25.09.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:03:36 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] usb: gadget: f_printer: keep the io requests reachable across disable
Date: Fri, 25 Dec 2026 19:03:34 +0200
Message-Id: <20261225170335.1019-2-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225170335.1019-1-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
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

printer_write() takes a request off tx_reqs, drops dev->lock and copies
the data into it.  If the interface goes away during that copy,
printer_reset_interface() sets dev->interface to -1, and the writer
returns -ENODEV through out_disabled with the request on neither
tx_reqs nor tx_reqs_active.  tx_complete() only returns requests that
were queued, and printer_func_unbind() frees only the requests it finds
on a list, so the request and its buffer are lost.  After q_len of them
tx_reqs stays empty and a blocking write sleeps in tx_wait with nothing
left to wake it.

Put the request back on tx_reqs before returning, and wake tx_wait so a
poller that saw the free list empty is not left asleep.

That alone is not enough.  printer_func_unbind() walks and frees
tx_reqs without taking any lock, so the requeue can land inside the
drain and write through a request the drain has already freed.  If it
lands after the drain, the request stays on the list of a printer_dev
that configfs keeps across an unbind, and the next bind to another UDC
adds its own requests around it; the old UDC's usb_request is then
passed to the new UDC's endpoint.  Take lock_printer_io in
printer_func_unbind() for the whole teardown.  That is the mutex that
printer_write(), printer_read() and printer_poll() already hold while
they use these lists, and printer_write() takes it before dev->lock, so
the lock order does not change.  Unbind can then wait for a writer or a
reader that is inside a copy; such a copy is a single chunk of at most
USB_BUFSIZE bytes, so the wait is short unless the user page being
copied to or from never faults in, and a page like that already stops
every other operation on the device, because they all take the same
mutex.  printer_func_disable() has already set dev->interface to -1, so
a write that starts after the drain returns -ENODEV at its first check
instead of taking a request, and the free list is empty when the next
bind allocates from it.

Waiting in teardown means the file operations must not wait for
something only the interface could deliver.  printer_read() sleeps on
rx_wait until rx_buffers is non-empty, with lock_printer_io held, and a
disable puts nothing there: rx_complete() sees -ESHUTDOWN and returns
the request to rx_reqs, so the reader wakes, finds its condition still
false and sleeps again, and the teardown would wait for it forever.
printer_write() waits on tx_wait the same way.  Test dev->interface in
both conditions, and wake both queues from printer_reset_interface(),
so that losing the interface ends the wait instead of extending it.

The same window exists on the read side: printer_read() drops a request
that it took off rx_buffers when it sees dev->interface < 0.  That
loses the request, and enough of them drain the receive pool the same
way; it corrupts no list, and it is left for a separate change.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 32 ++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 0fa632d..cafad1d 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -492,7 +492,8 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 
 		/* Sleep until data is available */
 		wait_event_interruptible(dev->rx_wait,
-				(likely(!list_empty(&dev->rx_buffers))));
+				(likely(!list_empty(&dev->rx_buffers)) ||
+				 unlikely(dev->interface < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -631,7 +632,8 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 
 		/* Sleep until a write buffer is available */
 		wait_event_interruptible(dev->tx_wait,
-				(likely(!list_empty(&dev->tx_reqs))));
+				(likely(!list_empty(&dev->tx_reqs)) ||
+				 unlikely(dev->interface < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
 		if (dev->interface < 0)
 			goto out_disabled;
@@ -685,8 +687,17 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy.  Hand the request back so that unbind, which holds
+		 * lock_printer_io while it drains the list, frees it, and
+		 * wake a poller that saw the free list empty.
+		 */
+		if (dev->interface < 0) {
+			list_add(&req->list, &dev->tx_reqs);
+			wake_up_interruptible(&dev->tx_wait);
 			goto out_disabled;
+		}
 
 		list_add(&req->list, &dev->tx_reqs_active);
 
@@ -894,6 +905,10 @@ static void printer_reset_interface(struct printer_dev *dev)
 	dev->out_ep->desc = NULL;
 	dev->interface = -1;
 	spin_unlock_irqrestore(&dev->lock, flags);
+
+	/* release a reader or a writer that is waiting on the interface */
+	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
@@ -1452,6 +1467,15 @@ static void printer_func_unbind(struct usb_configuration *c,
 
 	dev = func_to_printer(f);
 
+	/*
+	 * printer_write() can hold one of these requests off the free
+	 * list, with dev->lock dropped, for as long as copy_from_user()
+	 * takes.  It puts the request back before it drops
+	 * lock_printer_io, so wait for that here and keep new writers
+	 * out until the requests are gone.
+	 */
+	mutex_lock(&dev->lock_printer_io);
+
 	device_destroy(&usb_gadget_class, MKDEV(major, dev->minor));
 
 	/* Remove Character Device */
@@ -1486,6 +1510,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->out_ep, req);
 	}
 	usb_free_all_descriptors(f);
+
+	mutex_unlock(&dev->lock_printer_io);
 }
 
 static struct usb_function *gprinter_alloc(struct usb_function_instance *fi)
-- 
2.34.1

