Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377066;
	b=XLXKMwZySLwBMyiX6C3y5NJ/iIm9gFu2PqMAjKyNEZfGaeKrH6GrvZPSy9htLl3OP5he
	 3t681m2t+394WBtsKpTK/UtEKvtGPj/g0V0h5gCVmiuL8qC2ywzHfu0jDLbxvZERNfjuz
	 QR54pTQDlG+0CAvnVzBr0YbqHogn51eGvTufnvI1sZcBgcDmrh1NYrhLRWlvN1grprysz
	 vXT42B6QCKU4UWJ2WCf731EeErHeQotcImqJrJlYl8u4igZ1d2JdctM29NR8iggWv4XcI
	 zveOnm3YN4A8g5gJro5CvIlJmGoumg4COQdBZzD61cfvGbcPK43QedyKKWGdr8rAXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tpOs1WiZg6KnSXcHhuGY8KFx18vZ39qQ70DkRnWpJd0=;
	b=WB6a2MpsVafZ1FUscbKOXROHNT4zf3BjfCFAyT0uKaTIeHHulPJi5XVaS3MxiA9zyO3q
	 bfK5S3Ln2gLOjXdAcEuYf4V8A/Zc3GLYqA/GvLtzxDUSbcBqmz+8+3TrU+ERz+ooD2Z04
	 kyORy4f8mcaPIbj36Z2o93eoYVFjzP+j7rIAqcCkgqiji6oAlnPKQjMBswh/pw8FgB+PL
	 xdi949DVTB+wKc5/nA6VVYoRRtrMN6lc/J6ot1L633Iv5mlhK4R58vdH5cFEPWwlQVAcX
	 uXojrHkJJ4cgdUPlhtpZLyNrBrzt+JoAlFeQmHgENyNB8u34/lXkqaLg96lMO6llRSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhdqajQ5;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357F5606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 13:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhdqajQ5
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7781217eec.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 05:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377065; x=1798981865; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpOs1WiZg6KnSXcHhuGY8KFx18vZ39qQ70DkRnWpJd0=;
        b=uhdqajQ5AQs1XervnOKy8UHJtN8fdanHbh8lldH+cQ1cRi3k+vFo3V/bqlxa3YpGFZ
         jUlh/BBEAhqzy+Ut20LberRnKh/srFiHRw+xbuexBgvRXtxTwLnsTWJyHKjscgmUFB/b
         mvV4nO4ZJl8ZqXaafLN1Zf0wn/hcfJ1S6ZAnBXt/8kX11LcKX26IO/2yEVGlRg5Ye3o/
         O9f0naKIZRL+NwykgeSELbA2KaaCxZj7ItQIP9ffMpp+6wBHFRLVfZdJ418Zy6ZwnKHq
         XpBhQ1ZfAGhxz45s0fVEFYKZF2GusjEZ2UuA37HzuzD8L549/mWKZZTOZG1p7XKDKjbk
         mPmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377065; x=1798981865;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpOs1WiZg6KnSXcHhuGY8KFx18vZ39qQ70DkRnWpJd0=;
        b=KxGgotpOaN13WKiuAUauXIIZazQBbGInI5MaKKMyrOBKXrkWJjBh0/uzoxrgrN/xwg
         OKiKuh6nhOyJ7YLChofaCV5NeepIja5YyiOGYLKsDqZyQywHOZ6B4FJi2mnfp9EvDUp/
         w0ZCS03/eT4yLv4Bty84x1AA00Q8c3em+ukxOOQXuU7raxfyipYD68+E5u59MqwT3o94
         F7kFl0DU2yePNJnnubqLETCJOvvoEjs5mcRFtpbDS6R28cAfi5+O/UlL0gP40UQ8L7NO
         Y7i9c/4MGzCxfhTrN7n0zPVEMfHRh9Haa14ppNjmxoU9SrF21QYih7Y2r3D/N8njOSpI
         ALpw==
X-Forwarded-Encrypted: i=1; AL+hErGZ8ZF7Eziq9DOSAirmwLbflnNA5D11Y8QB0svN4olhDSmI3U9aNuc+SQROtXy3WM89QSAvh2gwrfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEuNUTylK1QlRBjGXe2cUHr+OF25U8i/9dyoQf7b7DmVj1xs5u
	a3ZLLLc9rfGYl14Hc67ONqdA6nWa1mUbzIikj9ulvXIcMc4C7wrHVhi+
X-Gm-Gg: AZFdTZdyj5JUC/vf3HEtj73rbv2cpcD/6KwGvIa1Laq+DkY3lyy0iaOiJDVJpH+zYih
	FbWQbcZxX5OfckmQcQSCRrZ/d/fJreAv1fA6+LYuu/9WG3troGDrekCcLS58bQ2SHsWhR81XSMJ
	dbQo9nWKaCvUQwkIyi6b/H4ka76RcDpfTg7YZClsYRVPr5TTEDFRMNfOHctIVLgCBlmvAtf+MyY
	xVmz+7Jq2kaOWL5LUgqTYWBj5tfTx15cVdNkPTqc2Frk5RKEu2P7KMJ0Wu8koDFTKCv73sqgblW
	n1oVh+mgrl8lIWJ2lBSER+k7Fe5szWnED+YGlgkZT4Yn3lEY/CnNOscR1hjdIMen4D4poacNYCr
	a3O0mVlV40sRv4WIb68RBqxBq4LjL4zO93QzWDBIOx0K1G+acxeBOK4MI21fMYJk7Uv9oGQUr8v
	CZzOPwpm66gXFSZOGCulKrf/115ctHqRTuv7CDA3T6B0aelmoOSI61ZarbkbEzLo612MA+yH0Lg
	z72XqDUEVwFEUPGRRJlBzLQTBd1tnKvnyMh9Gx4PxUOfeKoMR9Wb9yUohUTbmMIEaibkwNYdB+f
	itixx8Y0GpUUu0vzHgQzE20q8FYcBsvPlu98bs/shkBDo238gZz9r9DezGM=
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr26544991eec.1.1798377065103;
        Sun, 27 Dec 2026 05:11:05 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm17283693eec.6.2026.12.27.05.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:04 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Subject: [PATCH v2] USB: serial: kobil_sct: serialize interrupt OUT writes
 asynchronously
Date: Sun, 27 Dec 2026 21:10:51 +0800
Message-ID: <179837705111.4844.8443341294002002759@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kobil_write() submits port->interrupt_out_urb in a loop separated only
by msleep(24) and returns immediately after submitting the final chunk,
while kobil_write_int_callback() is an empty stub. In addition,
priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
not serialized across concurrent writers.

If the previous interrupt OUT URB is still active (for example, on a
slow or NAKing device, when bInterval exceeds 24 ms, or across
consecutive writes), kobil_write() overwrites the active transfer buffer
and resubmits port->interrupt_out_urb, triggering the "URB submitted
while active" warning in usb_submit_urb().

Convert write handling to a non-sleeping delayed_work state machine
protected by port->lock:

- kobil_write() only validates state, appends to priv->buf, and
  schedules write_work once a complete APDU block is buffered, returning
  0 when a write is already in progress. It never sleeps and keeps debug
  logging outside port->lock.
- kobil_write_work() runs in process context, stops and later restarts
  port->interrupt_in_urb for half-duplex adapters (Adapter B/K), copies
  one chunk up to port->interrupt_out_size (skipping invalid <= 0 sizes),
  and submits port->interrupt_out_urb with GFP_NOIO.
- kobil_write_int_callback() advances to the next chunk after the
  existing 24 ms delay or finishes immediately on completion/error,
  aborting remaining chunks and avoiding read URB restarts on teardown
  errors (-ENOENT, -ECONNRESET, -ESHUTDOWN, -EPERM, -ENODEV,
  -EHOSTUNREACH).
- kobil_close() marks the port closed under port->lock, poisons both
  interrupt URBs, cancels write_work synchronously, resets write state,
  and unpoisons the URBs so late writers or callbacks cannot leave an
  active URB on a closed port.
- kobil_port_remove() clears driver data and marks the port closed under
  port->lock before cancelling write_work and freeing priv, preventing
  use-after-free when concurrent ldisc writers race with disconnect.
- kobil_write_room() reports remaining buffer space only while open and
  idle.

Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org/T/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Replace the per-port mutex and wait_for_completion_timeout() with a
  non-sleeping delayed_work state machine protected by port->lock so
  kobil_write() never sleeps in atomic or console contexts and does not
  stall uninterruptibly per chunk.
- Clear port drvdata and priv->open under port->lock before calling
  cancel_delayed_work_sync() and kfree(priv) in kobil_port_remove(),
  avoiding mutex destruction and use-after-free on disconnect races.
- Poison both interrupt URBs and cancel write_work in kobil_close(),
  and expand the teardown error filter (-EPERM, -ENODEV, -EHOSTUNREACH)
  so late writers or callbacks cannot restart interrupt_in_urb on a
  closed port.
- Move debug logging outside port->lock and update kobil_write_room()
  to reflect buffer availability while idle.

AI assistance: Antigravity/Gemini assisted with root-cause analysis,
addressing the Sashiko v1 review findings, reproducing the active-URB
warning and testing v2 under KASAN and lockdep in QEMU x86_64 with
dummy_hcd and raw_gadget, writing the fix and changelog, and running
verification checks.

 drivers/usb/serial/kobil_sct.c | 299 ++++++++++++++++++++++++++-------
 1 file changed, 239 insertions(+), 60 deletions(-)

diff --git a/drivers/usb/serial/kobil_sct.c b/drivers/usb/serial/kobil_sct.c
index 4a622cf8e..1cb6a1a36 100644
--- a/drivers/usb/serial/kobil_sct.c
+++ b/drivers/usb/serial/kobil_sct.c
@@ -21,6 +21,7 @@
 
 #include <linux/kernel.h>
 #include <linux/errno.h>
+#include <linux/jiffies.h>
 #include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
@@ -28,6 +29,7 @@
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 #include <linux/usb/serial.h>
+#include <linux/workqueue.h>
 #include <linux/ioctl.h>
 #include "kobil_sct.h"
 
@@ -101,12 +103,23 @@ static struct usb_serial_driver * const serial_drivers[] = {
 };
 
 struct kobil_private {
+	struct usb_serial_port *port;
+	struct delayed_work write_work;
 	unsigned char buf[KOBIL_BUF_LENGTH]; /* buffer for the APDU to send */
 	int filled;  /* index of the last char in buf */
 	int cur_pos; /* index of the next char to send in buf */
+	bool open;
+	bool write_busy;
+	bool read_paused;
 	__u16 device_type;
 };
 
+static bool kobil_is_half_duplex(u16 device_type)
+{
+	return device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
+	       device_type == KOBIL_ADAPTER_K_PRODUCT_ID;
+}
+
 static int kobil_ctrl_send(struct usb_serial_port *port, u8 req, u16 val)
 {
 	return usb_control_msg(port->serial->dev,
@@ -123,17 +136,19 @@ static int kobil_ctrl_recv(struct usb_serial_port *port, u8 req, u16 val, void *
 			val, 0, buf, size, KOBIL_TIMEOUT);
 }
 
+static void kobil_write_work(struct work_struct *work);
+
 static int kobil_port_probe(struct usb_serial_port *port)
 {
 	struct usb_serial *serial = port->serial;
 	struct kobil_private *priv;
 
-	priv = kmalloc_obj(struct kobil_private);
+	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
 
-	priv->filled = 0;
-	priv->cur_pos = 0;
+	priv->port = port;
+	INIT_DELAYED_WORK(&priv->write_work, kobil_write_work);
 	priv->device_type = le16_to_cpu(serial->dev->descriptor.idProduct);
 
 	switch (priv->device_type) {
@@ -159,9 +174,19 @@ static int kobil_port_probe(struct usb_serial_port *port)
 static void kobil_port_remove(struct usb_serial_port *port)
 {
 	struct kobil_private *priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&port->lock, flags);
 	priv = usb_get_serial_port_data(port);
-	kfree(priv);
+	usb_set_serial_port_data(port, NULL);
+	if (priv)
+		priv->open = false;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	if (priv) {
+		cancel_delayed_work_sync(&priv->write_work);
+		kfree(priv);
+	}
 }
 
 static void kobil_init_termios(struct tty_struct *tty)
@@ -217,6 +242,14 @@ static int kobil_open(struct tty_struct *tty, struct usb_serial_port *port)
 		result = kobil_ctrl_send(port, SUSBCRequest_Misc, SUSBCR_MSC_ResetAllQueues);
 		dev_dbg(dev, "%s - Send reset_all_queues URB returns: %i\n", __func__, result);
 	}
+	spin_lock_irq(&port->lock);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->write_busy = false;
+	priv->read_paused = false;
+	priv->open = true;
+	spin_unlock_irq(&port->lock);
+
 	if (priv->device_type == KOBIL_USBTWIN_PRODUCT_ID ||
 			priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
 			priv->device_type == KOBIL_KAAN_SIM_PRODUCT_ID) {
@@ -232,18 +265,43 @@ static int kobil_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 static void kobil_close(struct usb_serial_port *port)
 {
+	struct kobil_private *priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->lock, flags);
+	priv = usb_get_serial_port_data(port);
+	if (priv)
+		priv->open = false;
+	spin_unlock_irqrestore(&port->lock, flags);
+
 	/* FIXME: Add rts/dtr methods */
-	usb_kill_urb(port->interrupt_out_urb);
-	usb_kill_urb(port->interrupt_in_urb);
+	usb_poison_urb(port->interrupt_out_urb);
+	usb_poison_urb(port->interrupt_in_urb);
+
+	if (priv) {
+		cancel_delayed_work_sync(&priv->write_work);
+		spin_lock_irqsave(&port->lock, flags);
+		priv->filled = 0;
+		priv->cur_pos = 0;
+		priv->write_busy = false;
+		priv->read_paused = false;
+		spin_unlock_irqrestore(&port->lock, flags);
+	}
+
+	usb_unpoison_urb(port->interrupt_in_urb);
+	usb_unpoison_urb(port->interrupt_out_urb);
 }
 
 
 static void kobil_read_int_callback(struct urb *urb)
 {
-	int result;
 	struct usb_serial_port *port = urb->context;
 	unsigned char *data = urb->transfer_buffer;
+	struct kobil_private *priv;
+	unsigned long flags;
 	int status = urb->status;
+	bool resubmit;
+	int result;
 
 	if (status) {
 		dev_dbg(&port->dev, "%s - Read int status not zero: %d\n", __func__, status);
@@ -252,93 +310,214 @@ static void kobil_read_int_callback(struct urb *urb)
 
 	if (urb->actual_length) {
 		usb_serial_debug_data(&port->dev, __func__, urb->actual_length,
-									data);
+				      data);
 		tty_insert_flip_string(&port->port, data, urb->actual_length);
 		tty_flip_buffer_push(&port->port);
 	}
 
+	spin_lock_irqsave(&port->lock, flags);
+	priv = usb_get_serial_port_data(port);
+	resubmit = priv && priv->open && !priv->read_paused;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	if (!resubmit)
+		return;
+
 	result = usb_submit_urb(port->interrupt_in_urb, GFP_ATOMIC);
 	dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
 }
 
 
-static void kobil_write_int_callback(struct urb *urb)
+static void kobil_finish_write(struct usb_serial_port *port,
+			       struct kobil_private *priv, bool restart_read)
 {
+	unsigned long flags;
+	int result;
+
+	if (restart_read) {
+		result = usb_submit_urb(port->interrupt_in_urb, GFP_NOIO);
+		dev_dbg(&port->dev, "%s - Send read URB returns: %i\n",
+			__func__, result);
+	}
+
+	spin_lock_irqsave(&port->lock, flags);
+	priv->filled = 0;
+	priv->cur_pos = 0;
+	priv->write_busy = false;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	usb_serial_port_softint(port);
 }
 
+static void kobil_write_work(struct work_struct *work)
+{
+	struct kobil_private *priv = container_of(work, struct kobil_private,
+						  write_work.work);
+	struct usb_serial_port *port = priv->port;
+	bool stop_read = false;
+	bool restart_read = false;
+	unsigned long flags;
+	int length, result;
+
+	spin_lock_irqsave(&port->lock, flags);
+	if (!priv->open || !priv->write_busy) {
+		spin_unlock_irqrestore(&port->lock, flags);
+		return;
+	}
+
+	if (priv->cur_pos >= priv->filled) {
+		restart_read = priv->read_paused;
+		priv->read_paused = false;
+		spin_unlock_irqrestore(&port->lock, flags);
+		kobil_finish_write(port, priv, restart_read);
+		return;
+	}
+
+	if (priv->cur_pos == 0 && kobil_is_half_duplex(priv->device_type) &&
+	    !priv->read_paused) {
+		priv->read_paused = true;
+		stop_read = true;
+	}
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	if (stop_read)
+		usb_kill_urb(port->interrupt_in_urb);
+
+	spin_lock_irqsave(&port->lock, flags);
+	if (!priv->open || !priv->write_busy) {
+		spin_unlock_irqrestore(&port->lock, flags);
+		return;
+	}
+	if (port->interrupt_out_size <= 0) {
+		restart_read = priv->read_paused;
+		priv->read_paused = false;
+		spin_unlock_irqrestore(&port->lock, flags);
+		kobil_finish_write(port, priv, restart_read);
+		return;
+	}
+
+	/* max endpoint size bytes in one urb */
+	length = min(priv->filled - priv->cur_pos, port->interrupt_out_size);
+	memcpy(port->interrupt_out_buffer, priv->buf + priv->cur_pos, length);
+	port->interrupt_out_urb->transfer_buffer_length = length;
+	priv->cur_pos += length;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	result = usb_submit_urb(port->interrupt_out_urb, GFP_NOIO);
+	dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, result);
+	if (result) {
+		spin_lock_irqsave(&port->lock, flags);
+		restart_read = priv->open && priv->read_paused &&
+			result != -EPERM && result != -ENODEV &&
+			result != -ESHUTDOWN && result != -EHOSTUNREACH;
+		priv->read_paused = false;
+		spin_unlock_irqrestore(&port->lock, flags);
+		kobil_finish_write(port, priv, restart_read);
+	}
+}
+
+static void kobil_write_int_callback(struct urb *urb)
+{
+	struct usb_serial_port *port = urb->context;
+	struct kobil_private *priv;
+	unsigned long flags;
+	unsigned long delay;
+	int status = urb->status;
+
+	spin_lock_irqsave(&port->lock, flags);
+	priv = usb_get_serial_port_data(port);
+	if (!priv || !priv->open || !priv->write_busy) {
+		spin_unlock_irqrestore(&port->lock, flags);
+		return;
+	}
+
+	if (status) {
+		priv->cur_pos = priv->filled;
+		if (status == -ENOENT || status == -ECONNRESET ||
+		    status == -ESHUTDOWN || status == -EPERM ||
+		    status == -ENODEV || status == -EHOSTUNREACH)
+			priv->read_paused = false;
+		delay = 0;
+	} else if (priv->cur_pos < priv->filled) {
+		delay = msecs_to_jiffies(24);
+	} else {
+		delay = 0;
+	}
+
+	schedule_delayed_work(&priv->write_work, delay);
+	spin_unlock_irqrestore(&port->lock, flags);
+}
 
 static int kobil_write(struct tty_struct *tty, struct usb_serial_port *port,
 			const unsigned char *buf, int count)
 {
 	struct kobil_private *priv;
-	int length, todo, result;
+	unsigned long flags;
+	bool too_big = false;
 
 	if (count == 0) {
 		dev_dbg(&port->dev, "%s - write request of 0 bytes\n", __func__);
 		return 0;
 	}
 
+	spin_lock_irqsave(&port->lock, flags);
 	priv = usb_get_serial_port_data(port);
-
+	if (!priv || !priv->open) {
+		spin_unlock_irqrestore(&port->lock, flags);
+		return -ENODEV;
+	}
+	if (priv->write_busy) {
+		spin_unlock_irqrestore(&port->lock, flags);
+		return 0;
+	}
 	if (count > (KOBIL_BUF_LENGTH - priv->filled)) {
+		too_big = true;
+		spin_unlock_irqrestore(&port->lock, flags);
+	} else {
+		/* Copy data to buffer */
+		memcpy(priv->buf + priv->filled, buf, count);
+		priv->filled += count;
+
+		/*
+		 * only send complete block. TWIN, KAAN SIM and adapter K
+		 * use the same protocol.
+		 */
+		if ((priv->device_type != KOBIL_ADAPTER_B_PRODUCT_ID &&
+		     priv->filled > 2 &&
+		     priv->filled >= priv->buf[1] + 3) ||
+		    (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID &&
+		     priv->filled > 3 &&
+		     priv->filled >= priv->buf[2] + 4)) {
+			priv->cur_pos = 0;
+			priv->write_busy = true;
+			schedule_delayed_work(&priv->write_work, 0);
+		}
+		spin_unlock_irqrestore(&port->lock, flags);
+	}
+
+	if (too_big) {
 		dev_dbg(&port->dev, "%s - Error: write request bigger than buffer size\n", __func__);
 		return -ENOMEM;
 	}
 
-	/* Copy data to buffer */
-	memcpy(priv->buf + priv->filled, buf, count);
-	usb_serial_debug_data(&port->dev, __func__, count, priv->buf + priv->filled);
-	priv->filled = priv->filled + count;
-
-	/* only send complete block. TWIN, KAAN SIM and adapter K
-	   use the same protocol. */
-	if (((priv->device_type != KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 2) && (priv->filled >= (priv->buf[1] + 3))) ||
-	     ((priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID) && (priv->filled > 3) && (priv->filled >= (priv->buf[2] + 4)))) {
-		/* stop reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
-			usb_kill_urb(port->interrupt_in_urb);
-		}
-
-		todo = priv->filled - priv->cur_pos;
-
-		while (todo > 0) {
-			/* max 8 byte in one urb (endpoint size) */
-			length = min(todo, port->interrupt_out_size);
-			/* copy data to transfer buffer */
-			memcpy(port->interrupt_out_buffer,
-					priv->buf + priv->cur_pos, length);
-			port->interrupt_out_urb->transfer_buffer_length = length;
-
-			priv->cur_pos = priv->cur_pos + length;
-			result = usb_submit_urb(port->interrupt_out_urb,
-					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send write URB returns: %i\n", __func__, result);
-			todo = priv->filled - priv->cur_pos;
-
-			if (todo > 0)
-				msleep(24);
-		}
-
-		priv->filled = 0;
-		priv->cur_pos = 0;
-
-		/* start reading (except TWIN and KAAN SIM) */
-		if (priv->device_type == KOBIL_ADAPTER_B_PRODUCT_ID ||
-				priv->device_type == KOBIL_ADAPTER_K_PRODUCT_ID) {
-			result = usb_submit_urb(port->interrupt_in_urb,
-					GFP_ATOMIC);
-			dev_dbg(&port->dev, "%s - Send read URB returns: %i\n", __func__, result);
-		}
-	}
+	usb_serial_debug_data(&port->dev, __func__, count, buf);
 	return count;
 }
 
-
 static unsigned int kobil_write_room(struct tty_struct *tty)
 {
-	/* FIXME */
-	return 8;
+	struct usb_serial_port *port = tty->driver_data;
+	struct kobil_private *priv;
+	unsigned long flags;
+	unsigned int room = 0;
+
+	spin_lock_irqsave(&port->lock, flags);
+	priv = usb_get_serial_port_data(port);
+	if (priv && priv->open && !priv->write_busy)
+		room = KOBIL_BUF_LENGTH - priv->filled;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	return room;
 }
 
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

