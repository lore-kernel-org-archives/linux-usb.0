Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695112;
	b=Sv0SIjIacGYTkUogqRdkXlp1VPg/6/X+pMKGiqjWX4XjLvKy6Wh7H9RJ+DxzAbS6HlnM
	 gZtTkQ21vFdcNGWS4TOvbjuAGHMKN8G8AL6HMltd5VtuhyDpsrAGdSKCDTJwAtVx9iiDR
	 TnUg0Sxxcwc1IAxL24+WxpgE1izt+SW3PEIbNOHJtCqbTdNc0rTZL6Z67Gu+yT0GiWRF8
	 oZKGlNb4tKAfKAELzpOft3b2nArqHJG3WS2fOwQJqKnctg0XrBx6W+YCYVsATwEMLebqW
	 YVqVfemOm9mpoGIBp1sty1dLTo3D4ltE1TKIS6U63ieNZ5w27rqkwPFu4W7Jm1Hov5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WBih9OrG6e2ejD4upDKRH10lAP83QzCsMsP8pZaQj6w=;
	b=st1mxKeKQBpNqNT1zzukj4skLO9VTE2lX+FsUA1GclO9hU1lBRQpF9PirbNe2t9hl4FD
	 ppHvl4N9gQ+2TXbin4KT5ZAWNzsRsJzbmSpKTF0PhKV4OSMBJ4R2OfokPfPnnG0I6rWEm
	 A4TOlYIAZ8aJlChQ7v3Mj0jRKPoXvy8AdWOASoQ1Ag/qO+zCYlD3Ns2NbxcnTvGGDylaJ
	 fgiUqxTJxwdTYnlxBF+cfe0BCZHKn2db5BMKjIEhuM+LJZej5eyVVaDlOBmtvcGy0F0oe
	 m43Dxn+fL7q2zL1+QMm8r3yMA8Q+uU7OdK6tNpEVsqp0KH6sW/VYvuQBFTHCKsU20FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUUMA+Sb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73473606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 05:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73473606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUUMA+Sb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so9268780eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 21:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798695111; x=1799299911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WBih9OrG6e2ejD4upDKRH10lAP83QzCsMsP8pZaQj6w=;
        b=OUUMA+SbK/lyzBVUHHau+JCiOS/588CDwDqlf45UgIKloiDrz3crGZlafnfMl2885l
         HXsX14FJZm+DT7BAfugGgopmha0DzzJQryN3vCRj+8NnYvpy2VB1WVLe/L2+j9mUPXbg
         4wsl+YkfybDg1LtYJWwhBsGGs8SVcW7syl71zFdI0/iDsEY7chxQKU+HjDXUu2ixOj3Z
         M23MgLF4skNX4nkHXnRjnE3vJpsOaKvTcILJsihumGunOZ/yYgaTWtODlFhh+0kEfrSN
         Tzl8J20D1yOkJwWlq3sYO3vJfURW7Hz6uac0hE/8Dfz8u3yoBvKAd8jnGpqe3CWkS77R
         iQkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798695111; x=1799299911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WBih9OrG6e2ejD4upDKRH10lAP83QzCsMsP8pZaQj6w=;
        b=uuHdwFcjfkjU84IfohcSQhH9mEetI/GUaPMqRA/0SnoMFxjELqdAozZFYJI1PO8QVJ
         axblS8Un9jW9DlSczkJ/gOXxu7Sf0cHVHhqBCf6tw3rZMuj1jZmr5q696H9M3cQs1iTR
         lNMvhJ0HuJqFsZvQqrEp76ip9toFxwozK+B4lbID+e9qzPOlDeIFmJA356OEcWNqP3FM
         LGT1YjtQlfeaF+YJKShgEMtWmfjZnBNM7DIoytxLMJ9CA8CoYVhzLxA2YNclh5HMsSoT
         /wVelJggniu6IcgerUVV7kfVf157PaNFEGABeg9TGKZUCEeUlDYNR1FcnrjPZDT2u0ru
         gJuA==
X-Forwarded-Encrypted: i=1; AL+hErFjL2l5pEmWifvL2ZIlAJg2Qg6C8rVfckM8PVFwyissvwXGnqsloCAJ4raFGdSTZdPG8IqPjB/Z0cY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr+7IEKDUFTTGYCpRPOYTtjW/Hm60dnhSyjzWqf82I96OQvaCQ
	loAXzbuFXasdzu2xCFkPOf96Nm42N4wTCC0Z+qlpIAADAWugz8bN52Sb
X-Gm-Gg: AZFdTZdzYZxkWAdNtAg5odb8cahjAxOUdiDURy29w35F0TbyL6YJPuMppI3XtVAZNIO
	W6y5gbNHTk7G+/z30Zk7dBjFM7IvcIC++D6tIuTu1/rV3PDv5xmF5DLK531J2iDwI/7YF0zyTQx
	M6DDnqCzh0Z9Zrtm6KtyYDJZNaVrsdFQNTeO25C/Ip/J+jBhMqmvhU66xzlB7SGYjmNVM1bD5dq
	EFhWGbzUg8eugwaPp3gRwHkVO/XuCkH/i7W9AZMdHw51WX/Z977PcKJXHBXuPW2/96zfb05JOKG
	HfHJHo/MdLQtjygNJwcNmzrSHGf1sZlqs0OWA4HKT3bYoU73MVjwxMS6baqEp9Jo/qO7WzO3xsj
	9nY9qby11i3kP83jp7fpiuc+pJMasvLQTK6UAfm4ihQ6j7FCwztyYMZ08PMVRHYMI8bHu2MbQsX
	MlipT2YB9RRqZ2lrM1EbZpZynoFKU1tArDDRiSn0UjTBlkCZonzgMVDuOiAbNaGrjp9R0qPaak6
	+0N7Op5l3CM70SaGR1E/SA0vG8kQR9COL26e6aBDUQEtAQtxbxeWJ7H9uJXpjmEsdnJ8vFQs8UG
	7W2QRsZwMIjG1aiGhMsXPtv8wmwaw/VtrZVnnygJESvLeXxQtJI3ql/n1gISevQ6ZI1mX0/pilH
	54ErlW5ZT5xtSI6ka
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr37842384eec.12.1798695111348;
        Wed, 30 Dec 2026 21:31:51 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm133002592eec.24.2026.12.30.21.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:31:51 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH v5] USB: serial: fix port use-after-free and probe races on tty open
Date: Thu, 31 Dec 2026 13:31:43 +0800
Message-ID: <20261231053143.485464-1-yuanye.ma20@gmail.com>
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

serial_install() looks up the port by minor number while holding the
parent serial structure's disc_mutex, verifies the port is not
disconnected and takes a reference on it.  It does not, however, set
tty->port, so tty_init_dev() falls back to reading
tty->driver->ports[idx], a raw pointer usb-serial installs on
registration (via tty_port_link_device()) and never clears on
disconnect.

During an unplug/replug cycle the minor number is reused: after the old
port has been released, driver->ports[idx] keeps pointing at the freed
port until a newly probed port overwrites the slot.  An open racing
that window loads the stale pointer into tty->port, and the subsequent

	tty->port->itty = tty;

in tty_init_dev() writes into released memory, as reported by KASAN.

Fix this with two changes:

1. serial_install() now uses tty_port_install(&port->port, driver,
   tty), which sets tty->port from the port whose serial reference was
   just acquired, instead of relying on the stale driver->ports[idx]
   slot.

2. The port is published to the minor table by allocate_minors()
   before its port device has even been added, and stays published
   when usb_serial_device_probe() fails, so a racing or subsequent
   open could reach the subdriver's open with private data not yet
   allocated or already freed.  allocate_minors() now reserves the
   minor with a NULL entry, and usb_serial_device_probe() publishes
   the port with usb_serial_port_publish() only after the subdriver
   probe and tty device registration have both succeeded, so
   in-flight and failed probes stay invisible to
   usb_serial_port_get_by_minor().  The usb-serial console
   registration moves along with it, so console setup runs against a
   fully functional port.

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v4 (review by Sashiko):
- publish the port after the last error path of
  usb_serial_device_probe() instead of before
  tty_port_register_device(): publishing early left a window where an
  open that had passed serial_install() raced the
  driver->port_remove() of a failed registration against the
  subdriver private data (use-after-free), and exposed the
  port->port.buf.flip_wq check-then-set to concurrent links
- drop usb_serial_port_unpublish(): with publication at the end of a
  successful probe there is nothing to undo; failed probes are never
  visible
- move usb_serial_console_init() from usb_serial_probe() into
  usb_serial_device_probe(): under asynchronous probing the old call
  site ran before the port was published and console setup failed
  with -ENODEV; it now runs against a fully functional port
- align the usb_serial_port_publish() and allocate_minors() comments
  with the actual ordering

 drivers/usb/serial/bus.c        | 10 +++++++++
 drivers/usb/serial/usb-serial.c | 39 ++++++++++++++++++++++++++++-----
 include/linux/usb/serial.h      |  1 +
 3 files changed, 45 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
index ea1fe5d1e449..def4087c66ec 100644
--- a/drivers/usb/serial/bus.c
+++ b/drivers/usb/serial/bus.c
@@ -57,6 +57,16 @@ static int usb_serial_device_probe(struct device *dev)
 		goto err_port_remove;
 	}
 
+	/*
+	 * The port is published to usb_serial_port_get_by_minor() only
+	 * once the subdriver probe and the tty device registration have
+	 * both succeeded, so opens cannot reach a port whose private
+	 * data is missing or being torn down.  The console also sets up
+	 * against the fully functional port.
+	 */
+	usb_serial_port_publish(port);
+	usb_serial_console_init(minor);
+
 	usb_autopm_put_interface(port->serial->interface);
 
 	dev_info(&port->serial->dev->dev,
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..97c1523f5c5c 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -89,8 +89,14 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
 	mutex_lock(&table_lock);
 	for (i = 0; i < num_ports; ++i) {
 		port = serial->port[i];
-		minor = idr_alloc(&serial_minors, port, 0,
-					USB_SERIAL_TTY_MINORS, GFP_KERNEL);
+		/* Reserve the minor with a NULL entry: the port is only
+		 * published (usb_serial_port_publish()) once its port
+		 * device has been fully probed and registered with the
+		 * tty layer, so failed and in-flight probes stay
+		 * invisible to usb_serial_port_get_by_minor().
+		 */
+		minor = idr_alloc(&serial_minors, NULL, 0, USB_SERIAL_TTY_MINORS,
+				  GFP_KERNEL);
 		if (minor < 0)
 			goto error;
 		port->minor = minor;
@@ -107,6 +113,26 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
 	return minor;
 }
 
+/**
+ * usb_serial_port_publish - expose a port to usb_serial_port_get_by_minor()
+ * @port: port to publish
+ *
+ * The port's minor table entry is reserved with a NULL value by
+ * allocate_minors() and is only linked to the port here, once the
+ * subdriver port_probe() and the tty device registration have both
+ * succeeded in usb_serial_device_probe().  In-flight and failed probes
+ * therefore stay invisible to usb_serial_port_get_by_minor().
+ */
+void usb_serial_port_publish(struct usb_serial_port *port)
+{
+	void *old;
+
+	mutex_lock(&table_lock);
+	old = idr_replace(&serial_minors, port, port->minor);
+	mutex_unlock(&table_lock);
+	WARN_ON(IS_ERR(old));
+}
+
 static void release_minors(struct usb_serial *serial)
 {
 	int i;
@@ -226,7 +252,12 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
 	init_termios = (driver->termios[idx] == NULL);
 
-	retval = tty_standard_install(driver, tty);
+	/*
+	 * tty_port_install() sets tty->port to the port whose serial
+	 * reference we hold above and links the driver's flip workqueue.
+	 * Neither rely on the stale driver->ports[] slot.
+	 */
+	retval = tty_port_install(&port->port, driver, tty);
 	if (retval)
 		goto err_put_module;
 
@@ -1203,8 +1234,6 @@ static int usb_serial_probe(struct usb_interface *interface,
 			dev_err(ddev, "Error registering port device, continuing\n");
 	}
 
-	if (num_ports > 0)
-		usb_serial_console_init(serial->port[0]->minor);
 exit:
 	kfree(epds);
 	module_put(type->driver.owner);
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 85003b847794..079e1038bf62 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -395,6 +395,7 @@ void usb_serial_bus_remove_new_id(struct usb_serial_driver *driver);
 
 extern const struct bus_type usb_serial_bus_type;
 extern struct tty_driver *usb_serial_tty_driver;
+void usb_serial_port_publish(struct usb_serial_port *port);
 
 static inline void usb_serial_debug_data(struct device *dev,
 					 const char *function, int size,
-- 
2.98.0

