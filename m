Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006841;
	b=aZKhTfIBpMGH/ifZw1doWvodtaO9JhltPBpkkKpdM2uhSWch0EGRJShgQ4F+ku774SdB
	 ZY99uY6N4xxAOWEMY/EN/KV4SN2xv98LbVcRHot5yzVrzLpdz4lEvNXqGhClHHfieW82N
	 5sKe8HSc8o2AzP1r/9gvFE+MarN06BG14xHNDgnoN/wY3dZcMBVgjrqu3cd0suaCBdq1w
	 NbRrPa2a9ocHz+UdVr/HAClIe6H8SLKNDjjR/VQFzA9rOPGLCFHpeiD9l+6wS5WHdNc8h
	 Eej7Qxhmwz7XDBYdSgUELcTyzme+lmKPD8Eiwn6xVmSWQxwYUMo+5KIxwfqubFCw0mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
	b=5qxf0P+Zt3UU3ZzDlUFwsDvmSPu5bw9cyMZIiPnhO0i3sA9i6RSz4km+uHUqWN0PrxWL
	 6HxBEezqeHuMHUy8FG8G5QoJNvHOJkkjcGWD24+sW4ZwEKL5PEmUNPtGDajEWhREIE8Q3
	 K8EFeERHtNDtG6/ncuc3xz6HkDLVIHyu20BcgNborFamDVRljbV641zvscdP+RIFpNbnH
	 HRGZg9WDwKs4250evjsf8mOujDeaik+bvR6gjNJEkmyRetRBZv0nOINhOOqDBKY9DlNdQ
	 XSZzQhZdV/r39Mx8sU7kE4y+SspOBWLV1twzNrcM8RvqwIso7UZ+qqOFAuEHYfKroeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtRvleZ+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4B5606A335
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB4B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtRvleZ+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso5001785e9.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006839; x=1797611639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=GtRvleZ+mCAjrUXsfYU0/Op/4sNA/RHRLt6NzosJLRb5TXwwcPsUmcZEYsc7lMjcu3
         x23X2QI9Bw+HFUA5bU3iHSJ0bSlwDklOr9vxD3I0HZc3oItOjV/MZY98ohibOiFD0j23
         KFIH/bEfRCFw0vFPWC0voVYoCAgvcGLAYSMEyTyB5YGKKST71wOcXKPNzSFSc0TDgM+x
         1zNfo4k7kBlxr0qrz6pyd92u18EBLQ9KxYjMLcbf5OP3QAQFCmVzo6tl0pIw2nINJgc7
         XpRuLXkwp9sB04z2KEkzbprIKc58cXdxteOjYn9g1XzZW4R+TRETDAoKvujlBnuAKJnW
         hJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006839; x=1797611639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=Qzm+KgHi+5ZwkSmMIJmbnv9unEAoKkg1EO18ktt1dnaXUtqyAYIehouZdBFGn1n+i6
         3iH36YsV2d3AFSbx/W1QK2uXxm3jrGzllB0fmbRV5D6NEVlN06SBgeDkOL9XL+cDclFH
         nGWWuYlzTs5gzpL8lkpCnbTNJVZgm9HDuOVhv5ORk/558uC3LhhwbHZKgTdyarywSXvr
         tnuLs0Uuf6yG18Vaj1v7K/UsVIUBIynD7rx2zMbw7YNip/nHna8ETEjoSxuoPanyJe+c
         pXkMKQ42XC7c1vcNzI+KlYnWqX3R88kqXG39F8rvJ7MmkswDQkKO0qgBatm0MiXUyFIY
         oktQ==
X-Forwarded-Encrypted: i=1; AL+hErERtG6I3dPo9ycaA/dN7lNb/i9p/y+e8EYZk7tza6wQF3U46INTc/04wYZjcLIYmaEdxYQiMXO6gGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rczv80Je30O4Dy6llHInQpuVl1PY6HJY1oTOISNXX4PwW5JrE
	Kvn69Z1W+pnll0Fj6WaJJrUnI/cE2bR6dS2jhKU0Iu0KN5zSutN2ZzQN
X-Gm-Gg: AZFdTZc1Zkt+O83v7h4Ihs6Y6aRpwtKpcG2YTooHHSDjnSdTELgl94RBf6JiZgAmcve
	p9i83BjmHWKxfPJ+5bl4DScgX862LudsEQxlw+zA6RZGoDq5c+GTHP9jAQJr9H6IJ93xap/WFd2
	vxUyJqSKCi7pi9RMGBSnogjZsU9WvZ7SUbQqzGzerxG65b6x8ZZ3K9PUzBBhQtiZFGTOEffrcgL
	J98tvWCtwy2oY8kZv+KzoOQ6eWvBohO+ZQr30imTCbkc9XZ0KbWTZXuLsg0lYPpJ0ad7Q3jZZU8
	BsE4WK2WtG+I0HSz2emc7USxL6RKgyaOdcFyoctkiAUNdHiFaTYkZG3KiQH61C2N3SmT5M0UYlV
	SsouG2cohafGjebnybApWtTqTP+9wneLzXp3D9dV3K4M69QJtu+yCyjmv7mR6N2adeaUvEKxmZV
	c9SxUHU/FDosUSPRTr6Z4rg3mHDXbs3Kp/QdXnvkrk7VatU4eELRrIBiwEUBHFIDNkXOUrChhFY
	FOvd41GMAf94gD7Q6kQoCCec/HniUbV82XPKa6nRcS+sEt3eNre1sFptyozUpIBIhtaROgsfrj4
	PXSvkmO2Is/c8Z4JdncxLdIF5hwEde0l1xNJK6zhR1My4RtSEFhN7mlm9Q6vSUpHzOqQO9V+aAL
	WsTmagjOGT57Fqr9Dr4vaPHivYgxlO+PIeAyuIZguDD4fKrEAyasmM975aFVXqk3QEaosUUd36v
	yrEAgi8f+Nk5Q6yrR26L6GeYYo2gkUT/3//ReNDjY=
X-Received: by 2002:a05:600c:4f45:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc2c80dd18mr41878485e9.6.1797006839061;
        Fri, 11 Dec 2026 08:33:59 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:58 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 5/6] USB: serial: allow drivers to use more read urbs
Date: Fri, 11 Dec 2026 17:33:50 +0100
Message-ID: <20261211163351.63686-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

The generic read implementation uses two bulk-in urbs per port. For
devices with small bulk endpoints this means that only two packets can
be in flight, which at higher line speeds leaves little margin for
completion latency on the host before the device runs out of buffer
space and starts dropping characters.

Add a num_read_urbs field to struct usb_serial_driver so that drivers
can request more read urbs (up to 32, the number of bits in the
read_urbs_free bitmap on 32-bit architectures). The default remains
two.

The remaining loops over the read urbs already handle unused (NULL)
entries.

Note that this grows struct usb_serial_port by 480 bytes on 64-bit.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 13 ++++++++++++-
 include/linux/usb/serial.h      | 10 ++++++++--
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 60da5fc83..91ea2eae4 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -888,19 +888,25 @@ static void find_endpoints(struct usb_serial *serial,
 	}
 }
 
+/* There is a bit for each read urb in read_urbs_free. */
+static_assert(USB_SERIAL_MAX_READ_URBS <= BITS_PER_LONG);
+
 static int setup_port_bulk_in(struct usb_serial_port *port,
 					struct usb_endpoint_descriptor *epd)
 {
 	struct usb_serial_driver *type = port->serial->type;
 	struct usb_device *udev = port->serial->dev;
 	int buffer_size;
+	int num_urbs;
 	int i;
 
 	buffer_size = max_t(int, type->bulk_in_size, usb_endpoint_maxp(epd));
 	port->bulk_in_size = buffer_size;
 	port->bulk_in_endpointAddress = epd->bEndpointAddress;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i) {
+	num_urbs = type->num_read_urbs ?: USB_SERIAL_DEFAULT_READ_URBS;
+
+	for (i = 0; i < num_urbs; ++i) {
 		set_bit(i, &port->read_urbs_free);
 		port->read_urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
 		if (!port->read_urbs[i])
@@ -1475,6 +1481,11 @@ static int usb_serial_register(struct usb_serial_driver *driver)
 				driver->description);
 		return -EINVAL;
 	}
+	if (driver->num_read_urbs > USB_SERIAL_MAX_READ_URBS) {
+		WARN(1, "Serial driver %s requests too many read urbs\n",
+				driver->description);
+		return -EINVAL;
+	}
 
 	/* Prevent individual ports from being unbound. */
 	driver->driver.suppress_bind_attrs = true;
diff --git a/include/linux/usb/serial.h b/include/linux/usb/serial.h
index 5866f19d3..7df729a44 100644
--- a/include/linux/usb/serial.h
+++ b/include/linux/usb/serial.h
@@ -18,6 +18,10 @@
 /* The maximum number of ports one device can grab at once */
 #define MAX_NUM_PORTS		16
 
+/* The default and maximum number of bulk-in urbs per port */
+#define USB_SERIAL_DEFAULT_READ_URBS	2
+#define USB_SERIAL_MAX_READ_URBS	32
+
 /* USB serial flags */
 #define USB_SERIAL_WRITE_BUSY	0
 #define USB_SERIAL_THROTTLED	1
@@ -85,8 +89,8 @@ struct usb_serial_port {
 	struct urb		*read_urb;
 	__u8			bulk_in_endpointAddress;
 
-	unsigned char		*bulk_in_buffers[2];
-	struct urb		*read_urbs[2];
+	unsigned char		*bulk_in_buffers[USB_SERIAL_MAX_READ_URBS];
+	struct urb		*read_urbs[USB_SERIAL_MAX_READ_URBS];
 	unsigned long		read_urbs_free;
 
 	unsigned char		*bulk_out_buffer;
@@ -194,6 +198,7 @@ struct usb_serial_endpoints {
  * @num_bulk_out: minimum number of bulk-out endpoints
  * @num_interrupt_in: minimum number of interrupt-in endpoints
  * @num_interrupt_out: minimum number of interrupt-out endpoints
+ * @num_read_urbs: number of bulk-in urbs to allocate per port (0 = 2)
  * @bulk_in_size: minimum number of bytes to allocate for bulk-in buffer
  *	(0 = end-point size)
  * @bulk_out_size: bytes to allocate for bulk-out buffer (0 = end-point size)
@@ -246,6 +251,7 @@ struct usb_serial_driver {
 	unsigned char		num_bulk_out;
 	unsigned char		num_interrupt_in;
 	unsigned char		num_interrupt_out;
+	unsigned char		num_read_urbs;
 
 	size_t			bulk_in_size;
 	size_t			bulk_out_size;
-- 
2.54.0 (Apple Git-157)

