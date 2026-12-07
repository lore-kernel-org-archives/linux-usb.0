Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672457;
	b=CghM23VLRjvTmrWB47d1kv1ce3DINTgD3Rp6v5VhSDkWtbcASD+H2LGnFNRRgfAznjvh
	 hQJwgGXge1JUSPRRTAHcFm249YKFe8kKzNKysI8MyAFEwXhK100/XI5W0wQSVej9b/S+a
	 qUIsIf4HKPyj36+lbjyyub1S2IiOs/7IVwrTtleWC3ROUP0GiDDn8zR1cJ6lTrm47bmQZ
	 4WX+89aBW+Vp69VP6WSabksbaXA4H6Q+UuVBG4r4YhNc7rhmKveDH/oy5DkXLkiak+8Wg
	 08W9nCkyFfiF6FdPyIsmabOxR6LOKQzjjahEeabYFXgApf5IfTdRm6ASLxLMZK1IRTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
	b=fhPEVOR88KxQh3lzHQYoVUvJcKiTookpotUOmU7WkWMgDceLgoXARF9P4Jgs2RP4GooW
	 jf24NY8p+7AyLiHe77K99td6mKX0sBtn0FT7PgiRXowerzPWkbmvGDVnLT+AeZW2QMoJJ
	 kZiaEqShdltlmdPIgonN40hwExa3qzumMWFv0sCswKnj5i1s0IccU4yK5d+52rqe+pfDa
	 XVns6l6C3rKDxwRf1xgwN/xyHLOwsdyRhZOpMfmL39clw/v+qaZjcIKFkRAmsXAypIBhc
	 8IvEqtCLUoGCQZo9tRrLJvN5HS0KRiozaFjL5glxBS3UCyetfUPN2y1faN6I5HltHLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSyemGku;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF153606A335
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF153606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSyemGku
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3194626f8f.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672455; x=1797277255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=gSyemGkuQStyNEPga0Vjaspo4/qSKnDNPhUS77dHymbG4dihb0n4DqmSuVwHevH93s
         Y25RPWLkxqGMmjHpiqtwveTzOTCCQjHVMapFzzpfXPYfT3qDJ+RPZpVgNJ9zwYwfYhyN
         wcBiLtF7FNkL5SP+ysoIbjS8CQ4RQLsK/PNSgkn1fbMXuOTg2IP6eTlfJkPDAcLbtBsI
         aHXS2Fg5Bf8mdRuL9Lii9o9nvmrmzwtR6/Vjhpm2Fd77CtlT8uc/F4y5K7dR1REOjbwc
         U/D6SVYa3y5tfqrdCM5H7Y494RJTPDpefUn0trzakChjoa/9TUNTt+Ch5/MuO5fEouDH
         ajMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672455; x=1797277255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F5q4UFLl62/4qvXKyn3v5I6BFW1mfp/dIpAHqxe190s=;
        b=aanTghuOrzbeO6iEVo59y7snt7IsG5lWsd1wKm7OzQf++/soFR+tCSEAVgGi6EJkxU
         RV8piMqkBoP93jk/Huy2dCC/o5S02YWTbz6aB9bLzRGKmOKlh6FuxnJ5uSyWNOOREDjg
         pF7Kv0JjEdF5b7859j3djDPPW1GLlh015GBRldxr33xKQJClNhLRySRO5vov3oRONvYo
         3suKL+GTKdAU90qOmA964i6Sn5yUCtVkI7AdNYLzJNMoEiVnga4aZ9eSbWlPYG+4SSB0
         BJrMp+QER/hygaciSZCOub2NG7q2CyOXUWNzoB9tp6zhjcQLYTy3AYzY8r7PDtV/lIn9
         7OQw==
X-Forwarded-Encrypted: i=1; AL+hErH/mBRz6o4BPP85AAfvmS3bPL3qJZpHmSIanVMRcMO3airheo1s0GsvdZ/qiQXmCs7oIBZugAnoxzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFAUEIDLo0vWB4Ur/ZJz/WzKSBMEgtC1E8u32i+yaxhD5sriqr
	1fez/XetoUmlJYGL8EqP5fRhHXiUGLaGsdkbFKOvSQ0sArLKlDyUxiTQ
X-Gm-Gg: AZFdTZeA4SUnc5r74dg9msHjdyqWKXJ0UyCGMjUgxIGdEH8seSW33iMwsUn0BATbatd
	p1vhY8pFFjP0D1JwOrVFbGtCv6G7dCUONbvug2ELI/QGbnKNd4OAF96PU2waeTC6UrWIqurepSC
	chcZtKYr3W6zXjNhyCsHJWjsCm4DzbUkPpF4W5omWt41MPstgkBgJn20neRfJM2RVbv7kzSZlAj
	kWhNH+XKTt8DXZvgokQLM243qjL1Ljg2APrf6SJ+p0Hxzz9qnVZxl9fsUf4rSVeDo3Qr2jguOsm
	wBnuZH4SYsE/E+YnLsbReSdGQXAg7qFVNHY8qM8LankrXMB+62n+PmPqfb0mm0w1LWy07eeUTJT
	DSC0LucaVWLP2FEFPtL7hvOQg6+vBmgdNanffRgMiDY96Hket0yfSrIiLACjGb6VaYGkMjgfOKv
	b5QFMFo/Hi3IXh5xrzS9UrtT/VdKL+D2gqYLElo3Tta6ZG0lmEuNMrrhj7dDgkjwvUIAtdNzFNl
	tvV9CUhXTGXervlh/soFf4hWBu6aYa/rDRSVIAqbqG1u0YkvXfyNaHbMDJBLG+yTtKLjb3DteM1
	r9dythp3HIAtpSDsrqUieSt0aZduj/bK3epDc1Ll8av43cWxvOq0E7M9CuWgj/uSkITyG1Rx5RH
	1RQQGxGvF9r1WyWhdOM4eFPo60ZVkE5Xpll5cqrQ/Jwvjf57b2ujcp5SYgqW89Fr9k5Qqx7OsWo
	ukDjIY6Lc4reaz/gPZPar0Di04VzRRYz5OVQ==
X-Received: by 2002:adf:e194:0:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4d1e89e5948mr21567386f8f.13.1796672455304;
        Mon, 07 Dec 2026 11:40:55 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:54 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v2 1/3] USB: serial: allow drivers to use more read urbs
Date: Mon,  7 Dec 2026 20:40:50 +0100
Message-ID: <20261207194052.24897-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207194052.24897-1-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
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

