Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745994;
	b=a/PsCyVfKHHFqoqWRUNbHNgFnDsCIpVh/2UCJWWv4GE9x0kSl2nllV/w31J8JuOpemQh
	 5KXG5Dm7VPO8dbFfj4r8hPcbyRr4zzLwl5R/j8I2nxXuSdlGFsoQ1oyktOgwvanbB74Hn
	 /MFQjCgkrNkW2UMRcz04MX8P5KqyEA3w/b700n7eYT4GoNdgz8WFKSY0/Tfk84gjIvzb/
	 2ByEnWoq6XY0XQhOWI/KCrU2aAGU8CVxVBBnLbeYVVRJW4XonE63iFQI1EmZcOxBSrSY3
	 Jhh0UqSWQGVj1dleuAH/42uUOpfzKi+sW15qb5Khku7u8w3rnpDX2LIoQRplS5Guglw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
	b=dJWXPe0pLd/wDpz57MzZ/TZq28cgss4tIs2gFvzs7Ne3yfhmNmRPyS1Rv+if1DJw2PCf
	 cHVjKFJRIG6JKQ6uaRxqG06OThTL+mZ6C79NiVTQSiXp21Q8qxHOlT18swBn5DUJS/BE7
	 imoggfFPHQ+vP0gOgJekRE94bSD1FHvpGQO4dqxbYiABK9CKDvDw6D2zJP5G5uGqcwq5A
	 pl7uHgRKKrxE/bh27DH3cgzyxZM6H9htcJs4hom+JnB826/Gx9SRGZOC3SHJR44cCldUJ
	 m+PYWD5defykCxl8rTL4emGIrJiF4vQUVDPkqL5zGV3ImwJsblJianXoQ2pyWu0Q/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWElUowE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F7A60A2603
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F7A60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWElUowE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3694415f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745992; x=1797350792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=iWElUowEAxG+xF/EaS9f9vUAebyc2/AqfsLYOmVRiW0Va3Agm4VdJYQmmM2G1uiD53
         uV08USKeMsiFoVrimwDmZaCxw/4eCKy2V+omzIaqDWCoAGjfhH9beUt8Ozfa4Dpx0rfe
         4ey09dVtFNLpcFclfzt4pE6IiiFsordFWeMkT0f3EDen+QAT115eIvBM0Z9PTwarQIxd
         w6DSdy6hgNSx6EFqmZxWLuzBIRUM6xNd14j4+fb0M5mGBywLknzaQ2lKl19aDqZDYvFS
         6IlIit+PgoRg5oG+07gp7DWZiGhjfx7Z7weNcG/Ew92xHZag3XcnKYe8y1LLET69DOhs
         /PsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745992; x=1797350792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlSPA/yPUDiEICTP6xcKxmwI6A2Yz9jtUIgp+GSizfo=;
        b=iOzwHs34JHool8hR0IGfd9c+8BZ28SiFhpHhKWaKfAKqbr516pksXEdL6Cbxsm7k6a
         GnhRbWI1bX5GFPPnlzje+OGDvbAm8HbT26DKoLy1PnZxtCYcabzNgu/wckABauRDtO7g
         NeF/bQ7VTrsbG7nvJTy24qHe7qHPNx4l0a6VOtXma8fNNIELHLJHENGGoyU9crdUFdbK
         mtz8fQh0iX4KhMrFDmT6lBG3OtLLjXvcHQLGGSvvJ7+FV/SDrb1VP8CMEijOYYmC6Y/t
         IPsQ2TUww5B9yPcRjjOLqyZIf1fiKf0Fq4SScUN8wLJC4qhhix4wBpo7FOGiKxBGaUFt
         lJLg==
X-Forwarded-Encrypted: i=1; AL+hErHnry9Kcp0VMRLwI19NZMnSq2xUKFG+jxf4rSvSHuWPesRFUB5TUbFrWYUIzbWDsLJovmasAmXD564=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUhDymLSYGnlM1kcxoTTynuDZIGejyZ68GA5JQLqxblSrVienf
	T8MC2nVw8b87GuoVmg+IWQO/euDf5BUjZ0vHAUuZBCqGF7bU1yfRSSMe
X-Gm-Gg: AZFdTZfduJf1k343N2A+WT2oRBQpZCHZ9eI+5W6uDr7FxEU7/ijt9VNygoDNWm614XX
	mHztWvM841+TpgRZqsFj/EKJjmiNtDztOUrt795Pm0EbFUxVgOCLymRrMP1xAsSq5cFY3pQhWFH
	qSf7GBPlMMIkodom+fsc8rFQvv7HrJgzhv4Zz/r6UstMXIsQ+/me/RksIqUXT1w7ZdgC3matGdp
	hS5RWKE6Qm1ZJ+yTK5IxvNdqkphs1Fgau13OCJwLWv3K2+QwehItLSzfyHzqodkaej6oPlwQ228
	JWJRyuiyAMa9YzbdSkgQk4R77VZTC6O2Ipz4yvgm5X0d/nsacg+BcGh3XS6wO4VI1sW1JCIZAgj
	dH9JTGuaL5clLhbqXni0mhTzRUhL8Lc+xMypRDxs3a6M98LdscQyzvbMLAPphsT4w2+GVwQoNIC
	5Thga7RtmvWLE5X4BckbywalckvNnjh8wXXnHLkV72fLXOi6pzP6m2HZdyq+XGPTjyDk3Nw2yye
	2UjW4wrUYymCpF8X/7K4Nhis8paFvZhC4YtiSf1NFLVdje1Qo8V7LPc5dJVKRI2wDDaQrqpqW8n
	7s5uIOlBYA8r65yJwHCTfQLrzu91DC5cLY+miuwKZ4u38GbzvgSvt/FQYP8G3MxUxalj6frVFmt
	8axZ90hEnXesUVi00lEVQWLs1o69glqVpgWRhXqxHn+8XfgC2rWx/nGYXBUqg9/MZOWpDV2usv/
	p8ZFU/bhkjvnaGwdRjm/RPmw/yp6R1wRv6xQFF9L8=
X-Received: by 2002:a5d:6f13:0:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4d1ebe8a7bfmr26052835f8f.46.1796745992199;
        Tue, 08 Dec 2026 08:06:32 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:31 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 4/5] USB: serial: allow drivers to use more read urbs
Date: Tue,  8 Dec 2026 17:06:25 +0100
Message-ID: <20261208160626.17200-5-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

