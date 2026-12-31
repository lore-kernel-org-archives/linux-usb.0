Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691823;
	b=rGooE37M1UR2HWiXRmmY/NoIq7GzyjqFepQpNYTcR7u4Xoq9hoMwWU928256LnVe+sS0
	 qxVNusqAiogh5Ku9A3w9A5bycPqWqR2BFE7cJ7LW5PASVHc/Jixv6MlBtd5N1tHN7eGvy
	 0Tt4HQtI20cVD/kdxkFMnFlH+1DPp9DNqEXHDeTSInph1MB9FlajMmzva0TXp0zY7YuMP
	 iOvm9nKAbx8LIdDC9J+hn0IcsgGeOl7qOoGdkEqo4DUJ6tQfT0vGH/5sGDHteAh8/D0Y8
	 AUzi4aCSLsbU1jrRCRnHCF/Rd1wQb3X49+/ZTwdT/VVaiaVWVb4dt4ytx1x2yWAx/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+f/BkuvB/idVVj2lJCUNTtGiVj7GJHoe1OuY5jmdvPA=;
	b=WtLag0ffHrijYncpOG0XODZBtpd83dMJZfp21xh7J4qjqbWunQfW8/QUQWaXYLE9ayNN
	 0RKzzn4dSyK2MlN3XUnwYElYdCVTEy57JGjIe549zgUO/7aMoDfhxEJvlmFkoQuuPihOd
	 //A2beFA3WbKGiJvkyCTOLW+wVrcYcXfcfrqQ3C3WEfu8ah7DnTBLIkPzybLuFDyPeJ6O
	 meogm3MmL5agKEOnsVGtzfWeBvXjZS5YSlOfTJ53pMOHZJPLS73pax0+WDKEXxiqU2f/F
	 vgJITeZMUjmqXf+B0e8mIn2pjYKiT3/BiEqTqPM1ybbrWBwR8oNLdsuzSfMQJa0hPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FUo/+7iR";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A8B606A684
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A8B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUo/+7iR
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so4312123eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798691822; x=1799296622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+f/BkuvB/idVVj2lJCUNTtGiVj7GJHoe1OuY5jmdvPA=;
        b=FUo/+7iRZq/KKmacowN0j2umz42ZpCv2sFgG6q4Pc85KiBGJiUUeyAFo0xD+sKPjq9
         ZWG5jQEi2eFHamj6i3drlEfsQB/XYz/KrZcylN4Q0K+tOP0kBk1t0ImcQEB2AJ7HEuHC
         W93z3TKjMqIRO/MC7YCrow0s1/l+UvcBxr6O5ltbpj/L4Vyux1UWCdznGxA4oOFrTLKP
         VYDnfyc+IwrbblRoD6BOjfjishB1FddUuu/x3MkTl9oU7ZVzDFy+39oNU8YWq7oC6PJW
         iePcoocPYYvM1qHFVLOtdjq9F5iP/+VGRJhNoKQoEbsvdiiOSJ1DPQ8LtYeDVIwR0Epg
         ryGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691822; x=1799296622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+f/BkuvB/idVVj2lJCUNTtGiVj7GJHoe1OuY5jmdvPA=;
        b=m9CW8lMU94oUBvRygM1uO/Na/Z2jjseTBB9pcham+0ha9mrJpPjaRHjqBT237cBNBF
         Q8MOi52pdBDB5zoInV2LGMjKF/lCCPDRGU0Kjq+VGWzP4CrdbG8pk92cJBIB2QjQmOI5
         Vp4870AnJYR7JtjdyiVqRhPtHe3NfwDbXLfeAX1spsKQUJdLTBQvfiGmGwjXfn90VMQo
         j9s0tPW9Zp9eX53vm5Q8OqCJRWt/fkhZho8prH6BF0keRQ5oubZw2c6B4Z3mMnaFh2U+
         wDeRHyX8kNjP3Vqb+Tro8JUlQBSWOmJmdTFKGjNZHDLtNboR/xK3yrxTTa807KL+sMax
         S+5g==
X-Forwarded-Encrypted: i=1; AL+hErEjd7QpqiKu1SMHSxcR1IUoJzLK5Y4Z3u8DwUdOsGP3vA2yFfH19XfSsWUDVhX0iHUx8RU6BXq4bgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/3OJcGTdeNH3Z0b3mBHZt7b1F+337izhXFJLFft2WvAVg/24g
	8iHiDUhLphIFG+k+342YI5wDKuhAJc0lJYeMl2sUCF2LrERr5I0Ipwv+
X-Gm-Gg: AZFdTZeRLj+B2pzQyfwPwtsr9lkWojnLkfqXrdnARtXbofh2kwgh+HJC3+L+3ZTu07I
	+Pn25zTkGieYnYDjvASLTykRNWQP0SvR0wKEhgCYWuG581LsQJ2y/aGaZD2A9e6GvC0bHN4hl3Z
	7OuIRfWDa74Rh8tVpAZZW0gB/rzeV1C4sWOjGgbU2bzcqCr9UYBQHOLaC2W2vMbvZ667/SP/fPa
	uLGDpc4cqC7QdF2jucYgEsAjo+XajvM1p8uBHtGsDRUKLYIQvLXitz1/7biwWs4VDAuxuItmVws
	kTlnyRDX9jjTlTPMApW99SdEb90WZIDIbv7f1Lcy6235el2Y3pcvT41a3ZXB3H+1EQJGp+iubKl
	yPY9s7sQnZPx5SikuDqn7d1MGUYRVkPqhQM6tq8jx/bGIxj0yul3o02wmwgIK0lPadrk4huMUe4
	Pae8nJdR2a6kO3KAj3K9RdQeawRwiN70JTZnNo+97FOZQFjfv7P7ufn5U6Y5sQZGjV0qhDJkSN2
	ymAFr4h+j5kjyWRgeMKLL1ei7a5rKMxM8zT2k8G0eDwTfzsJ+j7vI+rvz7KxxXu6gSqOi2G8y/D
	UKrxSaDuobKzJQFApjFxuoPBXGGHFonhotQ7XIDJkxwfopsoKKVSB+3n36OXii2Xyj77NPML5qo
	czoAI65ns1VSwKwDvFUW2iWZAgmSMij8tiWGMRQ==
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr41492832eec.8.1798691821935;
        Wed, 30 Dec 2026 20:37:01 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm78495001eec.28.2026.12.30.20.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:37:01 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH v4] USB: serial: fix port use-after-free and probe races on tty open
Date: Thu, 31 Dec 2026 12:36:53 +0800
Message-ID: <20261231043653.471134-1-yuanye.ma20@gmail.com>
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

Fix this in two steps:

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
   the port with usb_serial_port_publish() before registering the tty
   device (and unpublishes it if registration fails), so the device
   node only becomes visible to opens once the port is fully
   functional, and in-flight and failed probes stay invisible to
   usb_serial_port_get_by_minor().

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v3 (review by Sashiko):
- hold table_lock in usb_serial_port_publish(): idr_replace() on the
  shared minor tree must be serialized against allocate_minors() and
  release_minors(), and a failure return is now warned about instead
  of being ignored
- publish the port before tty_port_register_device() and unpublish it
  if registration fails, so opens triggered by the KOBJ_ADD uevent
  always find a fully functional port instead of failing with
  spurious -ENODEV
- drop the inaccurate flip workqueue claim from the commit message
  (per-driver flip workqueues postdate 79ef51894a8d, and the link is
  already done by tty_port_register_device_attr())

 drivers/usb/serial/bus.c        |  8 +++++++
 drivers/usb/serial/usb-serial.c | 40 +++++++++++++++++++++++++++++++--
 include/linux/usb/serial.h      |  2 ++
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
index ea1fe5d1e449..ee4f306c77d0 100644
--- a/drivers/usb/serial/bus.c
+++ b/drivers/usb/serial/bus.c
@@ -50,9 +50,17 @@ static int usb_serial_device_probe(struct device *dev)
 	}
 
 	minor = port->minor;
+
+	/* Publish the port before creating the tty device node so that
+	 * opens triggered by the KOBJ_ADD uevent find a fully functional
+	 * port, and hide it again if registration fails (before
+	 * port_remove() runs) so racing opens cannot reach it.
+	 */
+	usb_serial_port_publish(port);
 	tty_dev = tty_port_register_device(&port->port, usb_serial_tty_driver,
 					   minor, dev);
 	if (IS_ERR(tty_dev)) {
+		usb_serial_port_unpublish(port);
 		retval = PTR_ERR(tty_dev);
 		goto err_port_remove;
 	}
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..201feed6d6d1 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -89,7 +89,13 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
 	mutex_lock(&table_lock);
 	for (i = 0; i < num_ports; ++i) {
 		port = serial->port[i];
-		minor = idr_alloc(&serial_minors, port, 0,
+		/* Reserve the minor with a NULL entry: the port is only
+		 * published (usb_serial_port_publish()) once its port
+		 * device has been fully probed and registered with the
+		 * tty layer, so failed and in-flight probes stay
+		 * invisible to usb_serial_port_get_by_minor().
+		 */
+		minor = idr_alloc(&serial_minors, NULL, 0,
 					USB_SERIAL_TTY_MINORS, GFP_KERNEL);
 		if (minor < 0)
 			goto error;
@@ -107,6 +113,31 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
 	return minor;
 }
 
+/**
+ * usb_serial_port_publish - expose a port to usb_serial_port_get_by_minor()
+ * @port: port to publish
+ *
+ * The port's minor table entry is reserved with a NULL value by
+ * allocate_minors() and is only linked to the port here, once the port
+ * device has been fully probed and registered with the tty layer by
+ * usb_serial_device_probe().  In-flight and failed probes therefore stay
+ * invisible to opens.
+ */
+void usb_serial_port_publish(struct usb_serial_port *port)
+{
+	mutex_lock(&table_lock);
+	if (WARN_ON(IS_ERR(idr_replace(&serial_minors, port, port->minor))))
+		pr_warn("usb-serial: failed to publish minor %u\n", port->minor);
+	mutex_unlock(&table_lock);
+}
+
+void usb_serial_port_unpublish(struct usb_serial_port *port)
+{
+	mutex_lock(&table_lock);
+	idr_replace(&serial_minors, NULL, port->minor);
+	mutex_unlock(&table_lock);
+}
+
 static void release_minors(struct usb_serial *serial)
 {
 	int i;
@@ -226,7 +257,12 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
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
 
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 85003b847794..dd0d732865b0 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -395,6 +395,8 @@ void usb_serial_bus_remove_new_id(struct usb_serial_driver *driver);
 
 extern const struct bus_type usb_serial_bus_type;
 extern struct tty_driver *usb_serial_tty_driver;
+void usb_serial_port_publish(struct usb_serial_port *port);
+void usb_serial_port_unpublish(struct usb_serial_port *port);
 
 static inline void usb_serial_debug_data(struct device *dev,
 					 const char *function, int size,
-- 
2.98.0

