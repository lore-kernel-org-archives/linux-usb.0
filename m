Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516330;
	b=HuOkOmWaFep5WDm2AbKgL0cJoSBrqd4/quewm3tddWtmQQVdMjk/bXt4/5q1+bHwlqj7
	 D37fXI0k0TLlpOTpnPdJsavqmy34O++05CSkGrC47CYa+qZ4oNMe4+ROmvtC07RHhpF3y
	 sQpO3KW/eWI9IdLn4jjRWZWflswumcE7y9T4SJt5w3c9SBPeMcprobFsJmsjx4gEj4Sdv
	 Vs7UyiICeKX05bqMRhwaFMiTgL4a4cgOhv6aKc8otOqNTZRN1PGmfV1MWgJ7tGGKobQwD
	 izcsWN+zDbMpg9NtNX6g/nwkIZsyJ2TEShOFz+QrOuLQ1tdsa33owSYwZaE4IgeqwxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
	b=QNNvTby/3DFZSfi/S2rh9aZ35P4qbHqwNH+TApoXV2pCy8G/38ZBkrqR5IaWPdzRh5Sn
	 Ag2c1YaspwD+XeDXcD3V4U2j6AOZS0Spr7KJsXwoM8/WTzrsyiz97oLOqkuHuZAarnUvi
	 cM3hy7UoG4NPYNx5vieZW1KTFkZT+yJaw5/VwWooro9xMke2w4BGtMdzsRHeF23iqkYUH
	 yQ1suGs9oTgXtzXDAB8d62NPkxWEy176nHL+hYavpohuva77h7NPJEf9FoiJ5pOOPy6MD
	 u2oPUvwCgHDjPAQxFHAmo9vtavdSmppS27KLkBfmX6IYyelD99mu1DOAjCHvu/BU8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyBZ0wBs;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25621606A336
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 00:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25621606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyBZ0wBs
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5127124a12.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 16:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796516328; x=1797121128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=IyBZ0wBslE8cKpI6n+jQGzHPw4erRg9RIPaCtC6qwPdxyYwUq6p4bRkhWzUXxRthGB
         sgJBEiTMDqkvP0vV4PYPDgkKiSoerPGkKPK9R0Yz9cllzzb19/LeOGMhJkoPb6M3hFj4
         DuSOA4boW+17/he9wZ3DeN9kdkqeSAXWwrh9enAyeSWTzRjG5jD+zFSVlnJgpaon9Lew
         dDrDRH40oheSPHFq2Orv2tS4KEBWxDMjnUO9gd1giZQeui37kueBoelqhR7q2Rwx58ho
         ytIPFm5Xtm1db+zS+XnjHlNhQ7SXYyWhwEmLjjKHsXCgK8zfKk5mQkgJhAB8C/g3EiFY
         +sJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796516328; x=1797121128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=ZK+1dHBvPvBl+1mwJMBGhbTjLNXxeikWPd1POid1jn14GACwfba6W3RYJ+oGhczEea
         s6YxtKaHojXtvONLQisTcB0U9VVGw/PB8TjltCN81GJXm92VUuMOFCB+e1YMHLPOAjj5
         hEvZD4QV9C/Y2/93D5Sq/IiHX/uRdVQ98BbR5RiYpVrAQFMjEknBzvx1KLQFaaX3lUgp
         dJr1OHZo0Ym3LQzzRSPxCrrmhawitX9Y0Eve5MqQ+WnWtORSp93mOLTQj6KX/mO9IU3+
         xifStbLtkolQkKKpElMF/Gqmo7GWbB81wrR7+iAxJk8OT8CmOefAIIG1Qwb7AHPbM77L
         m7kA==
X-Forwarded-Encrypted: i=1; AL+hErHDXAAqVZ9W0b9nJsMbNDqrzo+y2V9KN7oF/vvEVslGmX5xzW+7fOTKyIHCSAVk306PGQFwuVQ3KFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3eY0D2rKWFg80ICG0QvSurikuRqNlqMCLqkXU524NvR/1weeD
	DhPTZ/K/2sUjyCFfOlDl2LBEMv2AubXTqWjCZBXvoqzTLJshTnp+ErAg
X-Gm-Gg: AZFdTZfhEHfTZ0iAomH+7wgrcawRXFl4RBavZr9m+UXDJqN+3Ce7AjvPLPKmsYo3aYd
	CJlp21sxwlHPzjLIjdL+jgrzOAi5ysaHvbJ8i7Pd4OCue+vGS7sg1QgvPYEVix+H1CXCTT8CQxR
	XN7f/YDrE2LMxNrsNQoJt8RW+Xkg1xrAFhS+uMmN0K+NFouhrdT++HiKRaOvcCQTBBPBHzh/SqC
	VpHrRwW/EhV5TyD5P/GcdExIvl8xG0RLQ+t1kHFF79Qsx1WX2TRQI773FL19iJfCR7ZzT3qhfHl
	VrsLea8leccHm+8b/FcBdNyLqgop3zYWo6NitGCM7c9MTBxEA092m6JfP6KusG8YJb8JwTLqhCF
	9YGRXOEMlOHghU8V8wuxNLydoxvTFyZm9KhRIG+vfLCjWglrksCjJ0BJThe0rBQ8lBGFXklo2+9
	crarF7po+Yniu1WmDjN3nmKFYAleDSHHBCnTBL3vI5mPgIBKAOjjObK0n0YR6ZeJ59sbs7X+ScU
	Z797HumEqoq1A5Rg5wM7p9QfchOYyHsRtxaSZnezzGtjlkN5qm6/G8zhtv6PPznd7DT6Q4YfRTX
	FGfAahMCGJyYgfJRsvQ6RN3ck6boZjENCf7sgKyg0cqqyiPzYDjq9XbU1klgurr5+0IvQzBdiIE
	YXU6GhjN04KgnEBXryzZiAVUfrpoNUlpXwg85rw6dil8AVH+Jmmzilt6sC5n8VuGERQWCEYNheA
	+6HUY/YaND/MzEbYX/Xtjxf4QkepwurDUwavOIYghmQ1Db
X-Received: by 2002:a17:906:9f87:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c5262203fb1mr415489166b.12.1796516328479;
        Sat, 05 Dec 2026 16:18:48 -0800 (PST)
Received: from Mac.localdomain ([188.146.22.246])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm290077766b.42.2026.12.05.16.18.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 16:18:48 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH 1/2] USB: serial: allow drivers to use more read urbs
Date: Sun,  6 Dec 2026 01:18:43 +0100
Message-ID: <20261206001844.14858-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206001844.14858-1-ms1qaz@gmail.com>
References: <20261206001844.14858-1-ms1qaz@gmail.com>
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
index 4a19621f0..6de1823e1 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -889,19 +889,25 @@ static void find_endpoints(struct usb_serial *serial,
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
@@ -1476,6 +1482,11 @@ static int usb_serial_register(struct usb_serial_driver *driver)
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

