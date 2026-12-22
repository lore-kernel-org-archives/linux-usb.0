Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962261;
	b=2BTkQDIDknEN3OECHlz65PrvJfdUFO69vibWAjFIT/ovhCXG4W5zpZAZWsC7M/13xXCL
	 sGF/28YBUFEHiK8KXVfaKAE3DzoszgEDXdXhshb23vfDvIuUSAYL7azr0sVYYJjgrCdgH
	 m+EmjEApBxrR+jT6bUM87yzeXk6qAl9BUcMfD0rP+y+zASDZgH7XfwWa9jwOay9viIpWn
	 GbarUur0xI0kIf0P0gzGw6q77XzqfI0eF83+PDkEdbbuA+1XmqpB+azNmnQSCspZrit9Z
	 R7BKoAGAcVGG9Zr0g1dAOxAs3xl6KqPmB0XoF7ZDBwoVY72+SRQTwTdjwt9gBOW1nmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
	b=xU7HwYK2DNsuSRWrKIrUIAa0rLKgdCEohm0qiD+LNj8DYborGeGA+M5X0BER4w8NUcTr
	 LrsENx4caJr5rXup0o0a7IuAO8bK/qrjCL33zOkpVq3a1KEwzd5MY1lMU1jSqP3RGqLPg
	 19Y744IbhucGliHoQtOIunMQhhxgxd1NUCZLeiFDou+iUsA85CWLiG2jnHj+CtmrAu+LS
	 RcWrmN306XV2+qjJ7BHIFl2b1E5gY0B7LJfI67qnPcAxbWrnCmoTZ9IdWN+xQzmvz9t89
	 q33iXIVCOxTVF124o2nLD6jZyMqG1BPwLJUx9wYTspYxmWAgJNsSEe1zMIJWoLHwrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0Mxj2Rc;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0E3606A6A7
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0E3606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0Mxj2Rc
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efb90d8790so682875f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962260; x=1798567060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
        b=L0Mxj2RcITZQ4SxBjK3gjSJIezxdJl7KYFJrFih+ciJQ3ufKYSy7UvtyBID3RxM0wR
         mbt+7DssXhv7ILTv3ckIbQgwgOUSL72281TnyKsjr01B8/d9K4IxjuQ/GQMl4DJZkuzM
         alufUYgj5nlx+H9mGJRRklLSCmyGiMdRrCOJ6y9tqq7WQeww8YmenTgkPBxS9I2e3tiv
         cWEX5zCOR1tlUu91/QwvPq04+hL6H6noQrd04wuAbIASvrP6YGY+2UnaTqPezM7dEE5Y
         zOOnZpZEzov13dhAQV11MD3/ZGOM04FjzREyK47Nm1K1KwbJZiqoPMZq8W6mLAw+x/fP
         GSmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962260; x=1798567060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2l0N+mrW9KlDS0covMBCw1OF8FHEyhEb7FlBLCe0/0=;
        b=aA+S0lw7CyVjJ/8GoUQ1jc5JECt1Oh3S0I3g6mg5opQcd+VWB1N3KzwusonykzDI26
         DKl7xO/oEMQD2InbhRao7aGeur/13V+iNm6Ds+9odrArbavbYvZukzV1DDv+pTtFwLQZ
         7kyeKmwtv1JwE5cBO6pUbTQPfOrWqXB1K+Hmbee97jLjRSqq87wXOgDhbwv2z0L2UhxV
         9wAT50yuo0ghnEWgyLcOAFI42J8TvmwYwAUVv9sEehl/4km30Bp1/pDZtiTDZ4mFPyQS
         hx3TJft6FJXQxdWqYE+kk77jK0xM4Kzc8kUh5g2ZIvGj1bSB5c7Ai/M3HtDMtSc4DquZ
         jMvQ==
X-Forwarded-Encrypted: i=1; AL+hErFTPLmrvVawHlPC/D/UJ2/hkRO/b4QKO7vP76zIEwspOqsDt9hVUj7T+yr1cmW5gudEYnEH7WsOzho=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+PIAeuRYQSf2WMqn03cLFkKMeucWGlpOPy01WDZJQmVWTM8v8
	HboB/BuMbhjBfbgJoXRWcU3ly55o3LaWxmJW5fGXwcrY8r1WLZ3ntD+OC6fiB+QUK3M=
X-Gm-Gg: AZFdTZdJcoaQ2fG87qaWKmr19+k+LnpHZNXmitDbd9vvAs+2vED/30j6XteEW7J3uQ2
	BTP2iDzoVRmjNO9GDjAjs1yXyS/EGMNKFnGDLBZmmygeJgTO7FQkuhOne3RUOiEYmxZQSeM5LAx
	fasQ/7TwBJidH7T20K/Lj32o6pQwDXO5S5uIkj0Xsb5vnEmZxJ7N1ZL0tx4LkIdDnNYiT6/8yMy
	LWqI6vQahOjNaFgOoR49ypdk1VgEjVdgzsui+AiQYcuYeDwDFsi8J12+J3B0uu0fGGbmoEu6rsZ
	/dalROKLmuNzgAvOVuHBx/dGkinqWPkSP95DBKozjv4Jj3O8cLyAoLdPTqR7uHv4aiH2nr8ULqz
	CF0/FZiuiQQkmYb6Vi7Km8bJYIo33iwpdhKF+c7/+Fu4r+U6uDGryVfsx+louzY2lLLbWctpW66
	HKbCISYlcKET6xBj308MiihLHuq1jkxNKaHJFAZrSpBEjn6utn5l9v4J7kMszCvZAFMlj4SaWkx
	q6R+dKUsr1VvN1dXiGK14Kvgw4ezRgpR86WmfWtmuB9MGLsLgTiJSd/4SoVsazYFQtSHaIFz2/8
	U9cF03KCsY19VjJU2c7E6TU0RVyy8T7cmsBE1mxC1CLnjg9utQJlR7GE1RLxQdF3AF9xRSvL0i8
	VkVwnf3n6hxWgxKgF1uDEhUo1Zi4CbtQN5qznMM57ByMFPJH9zHGDexhwZO9ipr+ZTB4pn0ve9g
	7oOVfp/ganxdR4ufX+4qi24D8yAJgwqkUFbaWwKTisU4lv1Q7fwgB9G2opAGX5GA1U61lqjB4QZ
	UfazPOYYQ==
X-Received: by 2002:adf:e00d:0:10b0:4d8:d2c2:eef9 with SMTP id ffacd0b85a97d-4effb7a611dmr4226766f8f.5.1797962259907;
        Tue, 22 Dec 2026 09:57:39 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:39 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 5/7] USB: serial: allow drivers to use more read urbs
Date: Tue, 22 Dec 2026 18:57:30 +0100
Message-ID: <20261222175732.58496-6-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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
two, and registering a driver that asks for more than 32 fails with a
warning.

The free bits are set only for the allocated urbs, and the remaining
loops over the read urbs already handle unused (NULL) entries.

Note that this grows struct usb_serial_port by 480 bytes on 64-bit.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/usb-serial.c | 13 ++++++++++++-
 include/linux/usb/serial.h      | 11 +++++++++--
 2 files changed, 21 insertions(+), 3 deletions(-)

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
index 5866f19d3..413551964 100644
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
@@ -194,6 +198,8 @@ struct usb_serial_endpoints {
  * @num_bulk_out: minimum number of bulk-out endpoints
  * @num_interrupt_in: minimum number of interrupt-in endpoints
  * @num_interrupt_out: minimum number of interrupt-out endpoints
+ * @num_read_urbs: number of bulk-in urbs to allocate per port, at most
+ *	USB_SERIAL_MAX_READ_URBS (0 = 2)
  * @bulk_in_size: minimum number of bytes to allocate for bulk-in buffer
  *	(0 = end-point size)
  * @bulk_out_size: bytes to allocate for bulk-out buffer (0 = end-point size)
@@ -246,6 +252,7 @@ struct usb_serial_driver {
 	unsigned char		num_bulk_out;
 	unsigned char		num_interrupt_in;
 	unsigned char		num_interrupt_out;
+	unsigned char		num_read_urbs;
 
 	size_t			bulk_in_size;
 	size_t			bulk_out_size;
-- 
2.54.0 (Apple Git-157)

