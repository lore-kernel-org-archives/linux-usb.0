Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700618;
	b=r3n0lRBxpPBxwUMirfo9U1emVp2Sb5Turxg+IexoRkaYbWzfDnU2kbxIINwHTOyFrHIQ
	 TjGFCrkDLFZgXY8s70qs3eufbx9BuEb9ft7RwPbk9iZMJxdgIiIn7af4uvrPKZYxzY6wd
	 3BkWQDWLqbO8+kKcdx/s55KEKnXPwJ0b5kxUY/6FxuWdGQfaqM8zjM66YMy2/rCEm25Ze
	 FZe1nftqGpFK/zCjjXCWBSa8v2mqDt2icKHD2QpiRqMpclStpcsIpJYEvZRZ8J+FITzjq
	 stSBVA54fIVizUncZFReyt6KwtFCQoDZfHQYZmvreJZ1/OnPyiqeAFagc450nadCdyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lVb6q5M7km+Nu8oHm29dotQAoSlfMuZ/77c+5IpymGg=;
	b=n8Qf+YzXoLZq+mDCUhqDRdLxRztFV3o9zrjoQ3ExvBOz3KNrKmRY2cwfdtinVI0LNBjd
	 RsDR13aeKCZ1//ogCly97ct56y2rBsaCSeyq6k/Ue5WRAj1FkdVNsonUimgRkPllI8yi7
	 u4LrNYbZQSRKkwG5nP2JVfQIm23bEsPZadugz0qjvTEkW0ij43q7Xk95bxoA3Mw/aFzqo
	 16kOWAFBZZiwfrjw5dcOlksg9jwvAFAKyJmkSrRwUAUt1FXY5qTJ2ByHy8jtH4xPSPfyL
	 x/JVS5KVefLj0OBZBsRfcCeuc7VqNh/CUV5jmvbQxRkYiDhqAlF+oJENJPpF45y1jlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq0Y51KL;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF01E606A683
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF01E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq0Y51KL
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13339395eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 23:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700617; x=1799305417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVb6q5M7km+Nu8oHm29dotQAoSlfMuZ/77c+5IpymGg=;
        b=mq0Y51KLKFhgb0NZ+ABeR2DO4WkEJN6aKvDDAZeWIealhL7YjsDhPR5vgohuKpZAzm
         9W9546b63/vT8qBA9lhenS0gAwKP/EN4PWjXfJwHpAGjmHvA8/Rlw565rtHyHiPEezk5
         4ej8C0pP8IHJZ8LR6ncjqCXutmTy5+V7de+9aDoZ/PSHW0ATtkhMsmbOB/0dyNs/9bkL
         SSU6b/1qheZkShnxLDY2d41PWGhzhAZA35z5XzbNLg6tlZgoSxTytzAcSjPiaBSKwSLo
         sljoQpbHK2iiXw2ZIhJmIpOkAdGwgNwbqMZYzvAaWF7UovfWabOH3eOAHhfcUeDNBTxv
         BNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700617; x=1799305417;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVb6q5M7km+Nu8oHm29dotQAoSlfMuZ/77c+5IpymGg=;
        b=X2kcmJkVOWYcxiiSVzTJh/mqqD8ix/aYD7CEsNKButR/q3/i8DRAWM2xDgbkzYLBa2
         k69+LUbt91Km++4ZeeDAaCw6yy0VyKNfMmeBJVMY/CMpDwrP5VnXgEvdg1Ee8yYoRVRb
         h6sx9ZXR22fUEs6IkcXE1E0aiev2+ByYvDBjGfPJK1xytjTbCOGXPFOuYwvpF87rEJWg
         q2fOvb0M+0EQslxkFdQJuqlpxe4FFwCTK1HYd9wuKu5rQ3zQltiWet//WA7dQPyvh1kf
         hfFRp3FLCP5IlrZZq+foahrj7UMeN4ou2XZE292r3s+IY3OxIhcS/Pq4KKh/S+x5w1Qc
         brCw==
X-Forwarded-Encrypted: i=1; AL+hErFsrAZ5k5ZTuMp/57J6bl4KPekpfjAxNLqGY0+c3YQrMN6Dy4E5a9yXX1664uNXyrLByCxV+H8CMD8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwtgkFLNY93WYngQjKTlszXp6Z1V8VoPJgA7928VMpyg2cw5dC
	5f+e6yOYjWUGFpgvC8TUXkV2hXnuP64qibFxZuSQHZKBbVoioUDO+LkK
X-Gm-Gg: AZFdTZfoBedYtqyhLpvyMCaVJ0LQedYMmFQzd9sz9G5gQIDQ2n1JDPiJmC25w/ViEQm
	sZoTdf29D/tkb83AAgrMJ/VvE2WSHtKus4Uoa//EFgSDky8Wq2etYB2r5kQOkCNb3PXjO3W6TWt
	B9ly5/HrgYc7StJMxAdx0Iig3s8RfUQ+MMKiAhyByfjK+vT+OuLIwyLWipGrI5ArdhDw3fJcWgB
	HaaZIRMmERQ51M6xiwvJJlQJ6OTdynl4RQFxrIv+RSlUdOcs7RPbwmzzlZTxrG50jBIRJUR4snZ
	78jJGNpMPgbY3Llrhi1SDSLQnnBYvVGdOMmJzHuHZqGpIU2cJfWXqUCeQcgKb1BOsNkrcnyuAfL
	mILC1Zo1JdgZn8WMRmrWaPAxy/UqwTPnL9hRDHQ69mMG3LYd9Gyxtfg1KFqhre6ceOZ1n5VcQ42
	RVhZhuCEMNSDR4vMwWXBxwvRAZ2xWqX/7pvY7eMLgFs+WlwZsbEHP0krf3Cy7pBueV604TxsH0/
	+AppRAuehWNyczQK9buNfW0NNiuiJUDwTReZJOmQJV61M/qaDHlNIgPQsp20VVXbUd2/u4BsGQz
	ayHxx2bJ1O5pItPwNT7nkjjb+oyBwHdgV13aENJhgGhIhlvXx/WyQMT1wkdGVcThCWk0RNbbDd4
	m2Q3NFzHGIi5sMkae
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr42548565eec.18.1798700616801;
        Wed, 30 Dec 2026 23:03:36 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm90818854eec.3.2026.12.30.23.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:03:36 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH v6] USB: serial: fix port use-after-free and probe races on tty open
Date: Thu, 31 Dec 2026 15:03:28 +0800
Message-ID: <20261231070328.508403-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231031655.448757-1-yuanye.ma20@gmail.com>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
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

serial_install() looks up the port by minor number and takes a
reference on its serial structure, but does not set tty->port.
tty_init_dev() therefore falls back to tty->driver->ports[idx], a raw
pointer that is installed on registration but never cleared on
disconnect.

When a device is unplugged and replugged the minor number is reused
and driver->ports[idx] can still point to the released port until the
newly probed port overwrites the slot. An open racing that window
loads the stale pointer into tty->port and the subsequent

	tty->port->itty = tty;

writes into freed memory, as reported by KASAN.

Use tty_port_install() in serial_install() so that tty->port is taken
from the port whose serial reference we hold instead of the
driver->ports[] slot.

Also make usb_serial_port_get_by_minor() refuse ports whose port device
probe has not completed, as the minor is allocated before the port
device is added and a failed probe leaves it published. This prevents
opens from reaching the subdriver open with private data not yet
allocated or already freed. Use a per-port flag set after a successful
usb_serial_device_probe() and cleared before its remove callback tears
the port down.

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v5:
- drop the deferred idr publication, which broke console setup for
  minors > 0 and raced console init against disconnect under async
  probing; keep the original publication and gate opens on a per-port
  flag instead
- clear the flag in usb_serial_device_remove() before port_remove()

 drivers/usb/serial/bus.c        |  6 ++++++
 drivers/usb/serial/usb-serial.c | 12 +++++++++++-
 include/linux/usb/serial.h      |  1 +
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
index ea1fe5d1e449..050e12c023c5 100644
--- a/drivers/usb/serial/bus.c
+++ b/drivers/usb/serial/bus.c
@@ -57,6 +57,9 @@ static int usb_serial_device_probe(struct device *dev)
 		goto err_port_remove;
 	}
 
+	/* Pairs with the smp_load_acquire() in usb_serial_port_get_by_minor(). */
+	smp_store_release(&port->tty_registered, true);
+
 	usb_autopm_put_interface(port->serial->interface);
 
 	dev_info(&port->serial->dev->dev,
@@ -89,6 +92,9 @@ static void usb_serial_device_remove(struct device *dev)
 	 */
 	autopm_err = usb_autopm_get_interface(port->serial->interface);
 
+	/* Hide the port before port_remove() frees its private data. */
+	smp_store_release(&port->tty_registered, false);
+
 	minor = port->minor;
 	tty_unregister_device(usb_serial_tty_driver, minor);
 
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..54cbe68cbe89 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -65,6 +65,16 @@ struct usb_serial_port *usb_serial_port_get_by_minor(unsigned minor)
 	if (!port)
 		goto exit;
 
+	/*
+	 * Refuse ports whose port device probe has not completed (or
+	 * failed); pairs with the smp_store_release() in
+	 * usb_serial_device_probe().
+	 */
+	if (!smp_load_acquire(&port->tty_registered)) {
+		port = NULL;
+		goto exit;
+	}
+
 	serial = port->serial;
 	mutex_lock(&serial->disc_mutex);
 	if (serial->disconnected) {
@@ -226,7 +236,7 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
 	init_termios = (driver->termios[idx] == NULL);
 
-	retval = tty_standard_install(driver, tty);
+	retval = tty_port_install(&port->port, driver, tty);
 	if (retval)
 		goto err_put_module;
 
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 85003b847794..41b797d39d51 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -70,6 +70,7 @@ struct usb_serial_port {
 	spinlock_t		lock;
 	u32			minor;
 	u8			port_number;
+	bool			tty_registered;
 
 	unsigned char		*interrupt_in_buffer;
 	struct urb		*interrupt_in_urb;
-- 
2.98.0

