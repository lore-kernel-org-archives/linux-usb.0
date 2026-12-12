Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074482;
	b=uXSuo0xqkcucWumc7QWgIbEGP3/tuBJbM4c43oDpuSwUvF4rRl4K8ivprjJee0S1bjIZ
	 Nudl3VocJlU7PIXLV/rxJOva4nmWkf6EesDXKc3CMMFVhYYLUKF1dwGBN1e6giHoi/COB
	 d/EdoLk4OuUpS7nSpCcyN2MqF68qUyB1zuf3dl/ZAdQKsApWQUC8FqsJ5jaKevmUIME6Q
	 767Uxjin59voqwvJBPWvI2c4Lfau5YUpDxMnpCysrryGvidNLl6OELn//vS7Lf997Ze6L
	 go+JLrcUzx3T+LllgcV6xIiWS0T2nYcMFo92pVh3X+3RvxzDwsh4q99uyF7WB6E9FaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ai6FY4PxjbiKkVdh+oOgNndRLckfmcjX6KicqiBSHAM=;
	b=RaB/eW1qiNgYA57Q1jr001BIZJpcY9IPzZVD9CZ2ZUyhnaZukVIGf22JRAhb3LTs8dc8
	 dXEXB6LHpEzyQCwDVC/3czb1GvvMvjOZKpOarhGAnpMFAgtt6rwLBmHvZeb26bvnUSRUG
	 +S4l4bPOakwI72B6gBsx+dDi/sJTmsEzXiW6Uy3J2zJM7CVwGgU0d0I1wtEWl8GU+t2EU
	 I+NgAvxqpu2+5iB+64Cn83YASc7aUx/OImo2N2XgBztZLYUGox9IVOcJWTGkJdqoWRHit
	 a5A35SdfBqh281CmqMrlT7Buszp+BMPtFSNJI4e3piH0+0a+I7i9SlzV1ZPAPJLwiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmcrEG8Y;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA738606A32C
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA738606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmcrEG8Y
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1694856eec.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074481; x=1797679281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai6FY4PxjbiKkVdh+oOgNndRLckfmcjX6KicqiBSHAM=;
        b=kmcrEG8YnCko8jI/Hi1LncF7ychMXeXMtyjVkSEpyCHsLI455WhJHoF4krzR3r7xTO
         sz/5+AElHEtc03y1yqXApDMFMtEbdVmfuvbkPg6GrmsM3cKb8mlT8Jgl3a+QTLE4NREZ
         9XoRqaZ4UTxNT80p2JqA27FlIRIhdyKFhmvpEqBp4RJIydg/uJFyfesJvmYB/zoOxrNN
         7wj53j75wZazcuMYwtLx4ybxAoqSBb1z7t8qJYkrrdmofzqhb4V9fxGenrBS+ulO/9O2
         pjBEkuq9xZ4RdqChRdkb0LDxsD3yzeHwZhU2DdcqaYqEBV1SE87x6bdcBhE+eFgRxc1z
         8DZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074481; x=1797679281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ai6FY4PxjbiKkVdh+oOgNndRLckfmcjX6KicqiBSHAM=;
        b=wL5vhS2j5gZVbIUSKAB9ZQeoVhek7JmjgYenHwtNwq79RVhSVMIvYewLrMRZxhyZ9+
         AWm/UdBRGG5jiL5rH4I4aJqgnXB49UY13+eYuZDI7zzMChqdJT06OzzZ2mPItDYE37BI
         Tbwwq9Dz8Yi8bl6qKSpKtxS0u9xbujPdbihYy3kNBL3PjEirxgDfJg12OlSzLLQe3WtB
         xFKGkshlK/BOWoI5rf4cjchaZU0hPNaR9l+ALMhwD6WjwlREsHEddHA+Wt3ZeJJyuFPm
         nM3JBIZmTP2NHkMR3UgqJZyvjJeWZP1zjFuX43XMeQRdzLqeZojMP0q0si8ZPi7ILHWq
         jlVg==
X-Forwarded-Encrypted: i=1; AL+hErGHcmgbLRpOSdZVXi+vfa/uOQ2q6MFVSSMhzMxN4yimZMr9QSp6IFHr3jW5TLsF/FFSzZNBpfeBhfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCrjo9lam9Cufz0zElNMeEo11bGP32QiuHauQ1Xz85ZRQJmwUp
	NyQsMhJx/i1Wgw1tLdaLdhDU1lJT9QVhq3EbtL8J6RQLfm2qPloGiEYg
X-Gm-Gg: AZFdTZcB8lW/WqtFW6IQL1dhrRTcTHc/u5LXSkuMWge26A9Eh3d4V30DF8n9OJFze5y
	uhJeQSD8mNWJZQ1bV/lZqP7jfOCRsexQQcT3yPiRW8zG9D01330ra3tCFTCwxomTpYPwNBtpsHi
	dKNX+gLBPrxZs/dUjpL6X5QUvm0Jk2tGSKftAHF0Sw3n9kz1vkBZrzWZr4TIStSNrApZPRqY+eG
	uVH4VcZq9q1hEwRvjfB18oiHhs28SJOM+oS229x1TOusqiKTNuUyHCL+p4m4VizMhKv+4b8K3RW
	86/TlV1YbMtATupQ+nepCOuJfjy0c4kTHxOoKvuhz5huyjzSEGTBIpd4VH3+5+H/fiZBYGiZwN9
	oOzygbRU0ZHKORilHKqEB8/ADFwkiwMigI0Gk7bEizWMOa8eZJmr2RgLobRCXQlNlQuYc5tudmk
	JQTFVJ033mnQJ3M0T8U2VOkTyya7301gSz79h/kL5OvWcvF0bWWjU/ve62oAWcWrZFoW/6l/DRs
	rrzi/p5sbfY/WUd3DYw5gwrXPH/dqp+3KQ3JYRFRv3GWn+KuXWvoi4rwS36LIpfCpClflxo8+kF
	YvJZlUpwGYkGIt05t6ZqJeCz6VzddZvoP++GiLW+M5E9vqN2sYz1GN+TLS83
X-Received: by 2002:a05:7300:ce85:b0:386:d466:51f1 with SMTP id 5a478bee46e88-389f4879f1bmr1489344eec.4.1797074480800;
        Sat, 12 Dec 2026 03:21:20 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm6098077eec.9.2026.12.12.03.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:20 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:21:06 -0300
Subject: [PATCH v4 2/2] usb: gadget: u_serial: Free the console request
 only once it is back
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-u-serial-console-dequeue-v4-2-c338d10433ad@gmail.com>
References: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
In-Reply-To: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
 Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797074469; l=13605;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=o5RPCyJBTKjo+jxywzpSIJH605AJhFV6Z1uTry94nPY=;
 b=E3mH+nb9huX66mgqNxPVvaWnRyAFXG3V+zcDGCLkdhUDIF7FiFqpdEIZa7bm8NTYJYgzR5Shf
 1JD/n0VrpIDDGkAjKUY2vLCSmVZsCYJskwf/QJpRt22JQjlUIf+WGzL
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

gs_console_disconnect() frees the console request right after
usb_ep_dequeue(), which is asynchronous: the controller, dwc3 here,
gives a queued request back from usb_ep_disable() in
gserial_disconnect(), after it was freed. __gs_console_push() also
queues the request with cons->lock dropped, so a disconnect in that
window frees a request still being queued. An idle request is dequeued
too, which dwc3 reports as "request ... was not queued" at each
disconnect.

Track whether the request is out in a console flag, cons->busy, under
cons->lock, instead of in req->length, which the driver may not examine
while the request is queued. Queue the request under a second lock,
cons->tx_lock, which the disconnect also takes, so that a disconnect
waits for a queue in progress; cons->lock stays dropped across
usb_ep_queue(), since the controller may print from inside it into
gs_console_write(). The controller may also complete a tty write from
inside it, and gs_write_complete() takes port_lock, so
gserial_disconnect() disconnects the console after dropping port_lock,
holding a reference on it. On disconnect, the console gives the request
up and frees it only if idle. A busy request, now orphaned, is freed by
its completion, and holds a reference on the console until then, so
that the console outlives it after gs_console_exit().
__gs_console_push() is folded into gs_console_work(), its only caller,
which holds tx_lock across the push.

The disconnect no longer dequeues: in gserial_disconnect(),
usb_ep_disable() follows and gives the request back. gs_console_exit()
drops the unsent output and, with no disconnect under way to give it
back, dequeues a request still queued itself.

Fixes: fe1ea63ad806 ("usb: gadget: u_serial: reimplement console support")
Fixes: e5990469943c ("usb: gadget: u_serial: Avoid spinlock recursion in __gs_console_push")
Cc: stable@vger.kernel.org
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/usb/gadget/function/u_serial.c | 259 +++++++++++++++++++++++----------
 1 file changed, 184 insertions(+), 75 deletions(-)

diff --git a/drivers/usb/gadget/function/u_serial.c b/drivers/usb/gadget/function/u_serial.c
index 3f85dfb43e43..ac8785f0dbc2 100644
--- a/drivers/usb/gadget/function/u_serial.c
+++ b/drivers/usb/gadget/function/u_serial.c
@@ -14,6 +14,7 @@
 
 /* #define VERBOSE_DEBUG */
 
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/device.h>
@@ -29,6 +30,7 @@
 #include <linux/kthread.h>
 #include <linux/workqueue.h>
 #include <linux/kfifo.h>
+#include <linux/kref.h>
 #include <linux/serial.h>
 
 #include "u_serial.h"
@@ -105,14 +107,37 @@
 /* Prevents race conditions while accessing gser->ioport */
 static DEFINE_SPINLOCK(serial_port_lock);
 
-/* console info */
+/**
+ * struct gs_console - the console of a port
+ * @console: the console registered for the port
+ * @work: sends the output in @buf, gs_console_work()
+ * @tx_lock: held across usb_ep_queue() of @req, so that
+ *	gs_console_disconnect(), which takes it, waits for a queue in
+ *	progress. Taken before @lock. Never taken under port_lock: the
+ *	controller may complete a tty write from inside usb_ep_queue(), and
+ *	gs_write_complete() takes port_lock.
+ * @lock: protects @req, @busy, @buf and @missed. Not held across
+ *	usb_ep_queue(): the controller may print from inside it into
+ *	gs_console_write(), which takes it.
+ * @req: the request the output is sent in, NULL while disconnected
+ * @buf: the output not sent yet
+ * @missed: bytes of output dropped because @buf was full
+ * @kref: one reference for the port, dropped by gs_console_exit(), one for
+ *	each orphaned request, dropped by its completion, and one for a
+ *	gs_console_disconnect() in progress
+ * @busy: @req is being queued or is queued, so it is the controller's until
+ *	its completion runs
+ */
 struct gs_console {
 	struct console		console;
 	struct work_struct	work;
+	spinlock_t		tx_lock;
 	spinlock_t		lock;
 	struct usb_request	*req;
 	struct kfifo		buf;
 	size_t			missed;
+	struct kref		kref;
+	bool			busy;
 };
 
 /*
@@ -1012,92 +1037,108 @@ static struct tty_driver *gs_tty_driver;
 
 #ifdef CONFIG_U_SERIAL_CONSOLE
 
+static void gs_console_release(struct kref *kref)
+{
+	struct gs_console *cons = container_of(kref, struct gs_console, kref);
+
+	kfifo_free(&cons->buf);
+	kfree(cons);
+}
+
 static void gs_console_complete_out(struct usb_ep *ep, struct usb_request *req)
 {
 	struct gs_console *cons = req->context;
+	bool push = true;
+	bool orphaned;
 
 	switch (req->status) {
 	default:
 		pr_warn("%s: unexpected %s status %d\n",
 			__func__, ep->name, req->status);
-		fallthrough;
+		break;
 	case 0:
 		/* normal completion */
-		spin_lock(&cons->lock);
-		req->length = 0;
-		schedule_work(&cons->work);
-		spin_unlock(&cons->lock);
 		break;
 	case -ECONNRESET:
 	case -ESHUTDOWN:
 		/* disconnect */
 		pr_vdebug("%s: %s shutdown\n", __func__, ep->name);
+		push = false;
 		break;
 	}
-}
 
-static void __gs_console_push(struct gs_console *cons)
-{
-	struct usb_request *req = cons->req;
-	struct usb_ep *ep;
-	size_t size;
-
-	if (!req)
-		return;	/* disconnected */
-
-	if (req->length)
-		return;	/* busy */
-
-	ep = cons->console.data;
-	size = kfifo_out(&cons->buf, req->buf, ep->maxpacket);
-	if (!size)
-		return;
-
-	if (cons->missed && ep->maxpacket >= 64) {
-		char buf[64];
-		size_t len;
-
-		len = sprintf(buf, "\n[missed %zu bytes]\n", cons->missed);
-		kfifo_in(&cons->buf, buf, len);
-		cons->missed = 0;
+	scoped_guard(spinlock, &cons->lock) {
+		orphaned = req != cons->req;
+		if (!orphaned) {
+			cons->busy = false;
+			if (push)
+				schedule_work(&cons->work);
+		}
 	}
 
-	req->length = size;
-
-	spin_unlock_irq(&cons->lock);
-	if (usb_ep_queue(ep, req, GFP_ATOMIC))
-		req->length = 0;
-	spin_lock_irq(&cons->lock);
+	/* gs_console_disconnect() gave it up while it was queued */
+	if (orphaned) {
+		gs_free_req(ep, req);
+		kref_put(&cons->kref, gs_console_release);
+	}
 }
 
 static void gs_console_work(struct work_struct *work)
 {
 	struct gs_console *cons = container_of(work, struct gs_console, work);
+	struct usb_request *req;
+	struct usb_ep *ep;
+	size_t size;
 
-	spin_lock_irq(&cons->lock);
+	guard(spinlock_irq)(&cons->tx_lock);
 
-	__gs_console_push(cons);
+	scoped_guard(spinlock, &cons->lock) {
+		req = cons->req;
+		if (!req)
+			return;	/* disconnected */
 
-	spin_unlock_irq(&cons->lock);
+		if (cons->busy)
+			return;	/* busy */
+
+		ep = cons->console.data;
+		size = kfifo_out(&cons->buf, req->buf, ep->maxpacket);
+		if (!size)
+			return;
+
+		if (cons->missed && ep->maxpacket >= 64) {
+			char buf[64];
+			size_t len;
+
+			len = sprintf(buf, "\n[missed %zu bytes]\n",
+				      cons->missed);
+			kfifo_in(&cons->buf, buf, len);
+			cons->missed = 0;
+		}
+
+		req->length = size;
+		cons->busy = true;
+	}
+
+	if (usb_ep_queue(ep, req, GFP_ATOMIC)) {
+		guard(spinlock)(&cons->lock);
+		cons->busy = false;
+	}
 }
 
 static void gs_console_write(struct console *co,
 			     const char *buf, unsigned count)
 {
 	struct gs_console *cons = container_of(co, struct gs_console, console);
-	unsigned long flags;
 	size_t n;
 
-	spin_lock_irqsave(&cons->lock, flags);
+	guard(spinlock_irqsave)(&cons->lock);
 
 	n = kfifo_in(&cons->buf, buf, count);
 	if (n < count)
 		cons->missed += count - n;
 
-	if (cons->req && !cons->req->length)
+	if (cons->req && !cons->busy)
 		schedule_work(&cons->work);
-
-	spin_unlock_irqrestore(&cons->lock, flags);
 }
 
 static struct tty_driver *gs_console_device(struct console *co, int *index)
@@ -1121,12 +1162,11 @@ static int gs_console_connect(struct gs_port *port)
 		return -ENOMEM;
 	req->complete = gs_console_complete_out;
 	req->context = cons;
-	req->length = 0;
 
-	spin_lock(&cons->lock);
-	cons->req = req;
-	cons->console.data = ep;
-	spin_unlock(&cons->lock);
+	scoped_guard(spinlock, &cons->lock) {
+		cons->req = req;
+		cons->console.data = ep;
+	}
 
 	pr_debug("ttyGS%d: console connected!\n", port->port_num);
 
@@ -1135,28 +1175,64 @@ static int gs_console_connect(struct gs_port *port)
 	return 0;
 }
 
-static void gs_console_disconnect(struct gs_port *port)
+/*
+ * Give the request up, with no queue in progress. An idle request is returned,
+ * for the caller to free.
+ */
+static struct usb_request *__gs_console_disconnect(struct gs_console *cons)
+{
+	struct usb_request *req;
+
+	guard(spinlock)(&cons->lock);
+
+	req = cons->req;
+	cons->req = NULL;
+	if (!cons->busy)
+		return req;
+
+	/*
+	 * A busy request is queued. The console gives it up here, and the
+	 * orphaned request is freed by its completion. It holds a reference
+	 * on the console until then.
+	 */
+	cons->busy = false;
+	kref_get(&cons->kref);
+
+	return NULL;
+}
+
+/*
+ * Called with port_lock held. The reference keeps the console for
+ * gs_console_disconnect(), which runs without it.
+ */
+static struct gs_console *gs_console_get(struct gs_port *port)
 {
 	struct gs_console *cons = port->console;
+
+	if (cons)
+		kref_get(&cons->kref);
+
+	return cons;
+}
+
+/*
+ * Called without port_lock, see tx_lock, and before the endpoint is disabled.
+ * Drops the reference of gs_console_get().
+ */
+static void gs_console_disconnect(struct gs_console *cons, struct usb_ep *ep)
+{
 	struct usb_request *req;
-	struct usb_ep *ep;
 
 	if (!cons)
 		return;
 
-	spin_lock(&cons->lock);
+	/* Wait for a queue in progress: after it, busy means queued */
+	scoped_guard(spinlock_irqsave, &cons->tx_lock)
+		req = __gs_console_disconnect(cons);
 
-	req = cons->req;
-	ep = cons->console.data;
-	cons->req = NULL;
-
-	spin_unlock(&cons->lock);
-
-	if (!req)
-		return;
-
-	usb_ep_dequeue(ep, req);
-	gs_free_req(ep, req);
+	if (req)
+		gs_free_req(ep, req);
+	kref_put(&cons->kref, gs_console_release);
 }
 
 static int gs_console_init(struct gs_port *port)
@@ -1178,7 +1254,9 @@ static int gs_console_init(struct gs_port *port)
 	cons->console.index = port->port_num;
 
 	INIT_WORK(&cons->work, gs_console_work);
+	spin_lock_init(&cons->tx_lock);
 	spin_lock_init(&cons->lock);
+	kref_init(&cons->kref);
 
 	err = kfifo_alloc(&cons->buf, GS_CONSOLE_BUF_SIZE, GFP_KERNEL);
 	if (err) {
@@ -1189,11 +1267,11 @@ static int gs_console_init(struct gs_port *port)
 
 	register_console(&cons->console);
 
-	spin_lock_irq(&port->port_lock);
+	guard(spinlock_irq)(&port->port_lock);
+
 	port->console = cons;
 	if (port->port_usb)
 		gs_console_connect(port);
-	spin_unlock_irq(&port->port_lock);
 
 	return 0;
 }
@@ -1201,21 +1279,44 @@ static int gs_console_init(struct gs_port *port)
 static void gs_console_exit(struct gs_port *port)
 {
 	struct gs_console *cons = port->console;
+	struct usb_request *req;
+	struct usb_ep *ep;
 
 	if (!cons)
 		return;
 
 	unregister_console(&cons->console);
 
-	spin_lock_irq(&port->port_lock);
-	if (cons->req)
-		gs_console_disconnect(port);
-	port->console = NULL;
-	spin_unlock_irq(&port->port_lock);
+	/*
+	 * Drop the unsent output and wait for a push in progress, so that the
+	 * request is busy below only if it is queued.
+	 */
+	scoped_guard(spinlock_irq, &cons->lock)
+		kfifo_reset(&cons->buf);
+	cancel_work_sync(&cons->work);
+
+	scoped_guard(spinlock_irq, &port->port_lock) {
+		/*
+		 * Nothing gives a queued request back here, so cancel it. With
+		 * port_usb set, no gserial_disconnect() is under way to orphan
+		 * it, so it cannot be freed under usb_ep_dequeue(). Otherwise
+		 * the disconnect gives it back.
+		 */
+		scoped_guard(spinlock, &cons->lock) {
+			req = cons->busy ? cons->req : NULL;
+			ep = cons->console.data;
+		}
+		if (req && port->port_usb)
+			usb_ep_dequeue(ep, req);
+
+		req = __gs_console_disconnect(cons);
+		if (req)
+			gs_free_req(ep, req);
+		port->console = NULL;
+	}
 
 	cancel_work_sync(&cons->work);
-	kfifo_free(&cons->buf);
-	kfree(cons);
+	kref_put(&cons->kref, gs_console_release);
 }
 
 ssize_t gserial_set_console(unsigned char port_num, const char *page, size_t count)
@@ -1273,7 +1374,12 @@ static int gs_console_connect(struct gs_port *port)
 	return 0;
 }
 
-static void gs_console_disconnect(struct gs_port *port)
+static struct gs_console *gs_console_get(struct gs_port *port)
+{
+	return NULL;
+}
+
+static void gs_console_disconnect(struct gs_console *cons, struct usb_ep *ep)
 {
 }
 
@@ -1556,6 +1662,7 @@ EXPORT_SYMBOL_GPL(gserial_connect);
 void gserial_disconnect(struct gserial *gser)
 {
 	struct gs_port	*port = gser->ioport;
+	struct gs_console *cons;
 	unsigned long	flags;
 
 	if (!port)
@@ -1566,7 +1673,7 @@ void gserial_disconnect(struct gserial *gser)
 	/* tell the TTY glue not to do I/O here any more */
 	spin_lock(&port->port_lock);
 
-	gs_console_disconnect(port);
+	cons = gs_console_get(port);
 
 	/* REVISIT as above: how best to track this? */
 	port->port_line_coding = gser->port_line_coding;
@@ -1582,6 +1689,8 @@ void gserial_disconnect(struct gserial *gser)
 	spin_unlock(&port->port_lock);
 	spin_unlock_irqrestore(&serial_port_lock, flags);
 
+	gs_console_disconnect(cons, gser->in);
+
 	/* disable endpoints, aborting down any active I/O */
 	usb_ep_disable(gser->out);
 	usb_ep_disable(gser->in);

-- 
2.56.1

