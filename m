Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690402;
	b=tqkTezReKl45yw5a4StEsgMNuPDkL5B3q/sn2bhtEtxW7Fmw9L9shZTGu1XOaFrF/OfT
	 OIdBCjgzVZI5RTfewLhcIh2X4vIbwbA+tLTjq0JrwAjRZMjjDMX/dQjKqjFu3aW7n2zwo
	 YWzgPma7v5pYLzrwKvcI7Dm2MuDR2LFrHIaPjB2vTIJBW+efw5M4GFBf7h9IotFDlCMel
	 n2C1peodOom5O+YWT2tEs+kJDoL81KfDxOj5Xe+FM/BNs0YrmwuDw2Tmmg6ZbDdRd/Ef6
	 MycLJA9KOQVGQysSgrf3vjkuCck3i4MptW/zEnxboPtSgB8HfoxZWb+cXUk4O7AMQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zoSACRncb+E61FY1Gcujd+pF8unra9y9cIro7Ix5E2k=;
	b=jZ6hGoMS9Lj6p/EwOw2CTRsh0/jov7pWpcFawmpUnN90U9Tr8icQQOd7ILYYhAYaS9iw
	 exOcA4JjGLcoSK8O6PSl4qf2T+3iZQ6UhSMafSjFMRG2UydEUWFXfO2Ge1DPnEYTRjXtD
	 Ug2qQ4ffhPWsolm/7yTnOOWaAVQVVW3iVCV//nz7BXYYzPV6LglnXwdp3PHIVvSlvzmt2
	 HR4T+Oai7JO3ieC39+J5akH8RenpDAVjc3hUnXNZ5ak5kddNH5SepWYh7vkU7KPpKrM24
	 Z7AAJcT+EQ+OUcUhleJdDqSjuVte2ecuP8muvWIoQOvPMwMtfmYiXg60S6PMPaTIAeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSuTSLjn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54C0606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 04:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSuTSLjn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so10322258eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 20:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690401; x=1799295201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoSACRncb+E61FY1Gcujd+pF8unra9y9cIro7Ix5E2k=;
        b=SSuTSLjnk0q61BhZjhCf7dODAf8R4/yqSR6Q1wywSHCUcG/8tQKBwRY8kBj6J9XTTW
         E1K6/Jv5rIyS0zbgWTmkuRHALayw9T5XFYhWXXI2NWJLTtERRivDGRKrGsgT3LEcyf4i
         9xWqwUo7kyzx3LJJfntIH+CsNYDyOcOfirwTzcqnV6TGPMgebeR/gVa4QXwwjqT2pvhp
         UlRukcwQx97tb4PplOXZOkex8LzXcOI0Q7RZrgmQ7S0bpU6HWkoBPflEvv+jcx1wUE4D
         0YpVFRo008LRRzjDqSCsYctGr/7ZasSfhrrq/i8j6kWJcMoukSqDyPJRGe5ryAKqo0Ze
         FQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690401; x=1799295201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoSACRncb+E61FY1Gcujd+pF8unra9y9cIro7Ix5E2k=;
        b=JN4DIi/Qz6cbtdnboG284JoSv2gargle/GJMdBTm/MYhVetCc57dWmduRCXjZjHLho
         2/go03Qw32SUM/xrP/GSkM5pWYxCkzwj2l4R7C9q/dz8BTN/EAX6g/99RdNZxKoD2ap0
         0dAV7ADKoLtrPvYGBRGNBvsT58QLLMudeG3b38clyRWc0iMQGtcK7GHq04Ksn+yUBsLm
         pqB7fQqwwBx1+IL6a+CagjilLTk8eGEfJqfFqJtBTLQg8vk/mNHzrPy+TMBWSlW54Cam
         MhwtjwMLEGKwT9cbe9I9toiB2NgijtBt7jrvNC5hNz7WOel57BORFYhXgMnGWiSyWe1s
         lj3g==
X-Forwarded-Encrypted: i=1; AL+hErFOzKplDgObSpzh/dr5Bjd+8r+eyeuyXyyqAQwtdhpPR/68rETdrDG8H5dg0R9xtuHqi72AXjuoxoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUN9I4Evyhf7/tdsLqLXdHHTH9Dii1Y2dJAIjXG438tZsUsoOb
	ubJ4C5HZc1sZvsavpvMJoxAN78aLaU4mybzG6bKKys4n+3kyJMkCuGaBYyI8PKpRH08=
X-Gm-Gg: AZFdTZdcvXbKYQ3lDIalipX9ZIxcNdude6HhSM6JZp1lcWPrEoYaoSzO1Um7baxOM6k
	R/wSUMgdm+shrnT5M/k/V+cQwTSfe9tGnPNI6k/X4bM2kJr8HJV2VhB593Bcsr6VHux7+zAzLXg
	C+oVmSTIFsbG2HSsW7kdLUJeRfOqCTZ1PQdceyaeBsY4m+nJAAqLL9gzmYe3nyfHon/jNHLKks3
	hgVTebWXtADGUkOqd4pCqV/q3ta+fywcjgGXBKCq4Kx1uW8Izuaiee5+z9EeUCHU8z2Dq0rPWzH
	4gN0T6GDk43xYwQCEkEqUILx4bQOCV8tvqu4ZU2VHVil5y7IYiIVVarcOJbyyPbQUiS3Yvg6yqN
	EjgHU1z77EQul1hCH7Boi3bk9JfdGtDUC5C2n1tJlmdOBHJmhaEyh8P0/dWm1Q/4v46SHk4lr8O
	K+b7HGGPER2QrhdR81a965FGW4Q2DjfQz18KvXl55ZpjthcSu1o8lUt60yT4z/LnmiLdhez96FY
	/G1EM6X4GvLIH/XTx8sizhpKU8hskqE0fAI1AQeRa5T1txwz/Ys2EClzK+QxfnPr4JDjOVwCFSM
	sYDaJxCq3KguXlz+ZOcaaC1CpEp/PNaATpRZoiP/tnoQ3fu+h6QaXAlyTqKD+ksj7scLE/1dEr+
	rlH545Pb1m/FWC0tt
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr42967993eec.17.1798690400676;
        Wed, 30 Dec 2026 20:13:20 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm45861864eec.19.2026.12.30.20.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:13:20 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Subject: [PATCH v3] USB: serial: fix port use-after-free and probe races on tty open
Date: Thu, 31 Dec 2026 12:13:12 +0800
Message-ID: <20261231041312.463943-1-yuanye.ma20@gmail.com>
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
   minor with a NULL entry and usb_serial_device_probe() publishes the
   port with usb_serial_port_publish() only after the subdriver probe
   and tty device registration have succeeded, so in-flight and failed
   probes stay invisible to usb_serial_port_get_by_minor().

Reported-by: syzbot+0888f44b321fa5de2e05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0888f44b321fa5de2e05
Fixes: 79ef51894a8d ("USB: serial: use tty_port_register_device()")
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
Changes since v2 (review by Sashiko):
- drop the driver->ports[minor] comparison gate: its failure path
  returned a port without holding the kref or disc_mutex, the pointer
  compare could match an unprobed port after slab reuse, and the read
  was not synchronized with tty_port_link_device()
- defer idr publication to usb_serial_device_probe() instead, and drop
  the inaccurate flip workqueue claim from the commit message

 drivers/usb/serial/bus.c        |  2 ++
 drivers/usb/serial/usb-serial.c | 30 ++++++++++++++++++++++++++++--
 include/linux/usb/serial.h      |  1 +
 3 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/serial/bus.c b/drivers/usb/serial/bus.c
index ea1fe5d1e449..a956e9ebdd09 100644
--- a/drivers/usb/serial/bus.c
+++ b/drivers/usb/serial/bus.c
@@ -57,6 +57,8 @@ static int usb_serial_device_probe(struct device *dev)
 		goto err_port_remove;
 	}
 
+	usb_serial_port_publish(port);
+
 	usb_autopm_put_interface(port->serial->interface);
 
 	dev_info(&port->serial->dev->dev,
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 8d5c98f37b70..3bb145d248d5 100644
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
@@ -107,6 +113,21 @@ static int allocate_minors(struct usb_serial *serial, int num_ports)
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
+	idr_replace(&serial_minors, port, port->minor);
+}
+
 static void release_minors(struct usb_serial *serial)
 {
 	int i;
@@ -226,7 +247,12 @@ static int serial_install(struct tty_driver *driver, struct tty_struct *tty)
 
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

