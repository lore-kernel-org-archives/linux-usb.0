Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644619;
	b=YyOEXAtDNbMRXV93raULBVLv+fs0E5kkuEHQYdWYcuDkTtUDHvNooZwPzrxmMY892EQe
	 OeNqouTZICl2M7kSLHDAGRxBfP/83Imd4BBDt6eJ7iPEQ40lohaYjc5RmaKb0LydBMr6l
	 3Jym+QDpZc71kUMu1L99MZNrdY1RQG58B8I62AePyPI2/IeS6pHPpN9UEfoAM7SLy3qDW
	 I59qD6MAOY83m6GPcHNcR6/NIRZ3i3tc1TIRh4vAgDNNjvlWFT3BQSmf2SlZ0R3sAJ3oS
	 EGppA3kWPX+m668xeU9yfaAS3V9gqEpv3h1opNVNyYPqHbnEBRMQ8BysL5xUVbisO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8PsbBbQOwOHw6/WGUgk4qP4mWPPc4+dSoTFP0AT8UVc=;
	b=UN3066xLVB5NRPqxRAiy3uCwGyO6ZK6X5naIC0TfWnI4fYShcs5iZjeSEU0yVnzWvgQQ
	 6m+kx0qcNpCi46F/JeW4Y95++4RjT0yc/NkOeUPde35/Adt0AeF8MkasYI+aPXGajAVER
	 GOMRyeC51c+e8pKmMCaDNGjXDuoYvHf5AQ7DQwY45lFQOCq9Kerzx2Yac3sDC7OVOFMfn
	 AU30gtNaLzpvB9B1pZr81KVwq9QkNJW0KrE8xXePZcwfQooUt2ztj1KdpSl1x+w/ylyj3
	 Rld1W6Trad2O+hR9AvJXk38jAIWzrA34E9nJWXSG3g0BIiMqZhTXCVV3FvxplGgrG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHlEtbnE;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86B9606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHlEtbnE
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so2198689a91.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 03:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644618; x=1797249418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8PsbBbQOwOHw6/WGUgk4qP4mWPPc4+dSoTFP0AT8UVc=;
        b=hHlEtbnEy0OToeXo99vSbuS7P+2gpTvFC/tNKCWDtwaJcapxuYlZLqDzUzTwKGK9pv
         WkfOomNM7lyfGj4ISwR9OpywGDEfMZDjjLX1X2phYUqxHK1wnYwYoxv5Vr1GWNegnJiQ
         hmF/cRmH67ByCJLH2DP7JJ3tpaZ3K1ESuwf2XLVVyKPwQZHVQQFd3UWz6UB7j3525wxO
         p0hwKyIpsATosFegypcqL1gbsS5QNClQAlza5lVK00i4827GsRZfFzvKhSjlH/fZYCXO
         VlCDDdqeYi98fk95z/e1R3/gkeK3O1o25enw/nauB69zGB5/3gzb8zmZdHQORqJ5UQ4T
         5xwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644618; x=1797249418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PsbBbQOwOHw6/WGUgk4qP4mWPPc4+dSoTFP0AT8UVc=;
        b=qyImiLlCl4tyBZJ8mrDo0yyItxrHWjgcAzZA5MXSbvMVQJpnLsygGr9QPn9cJ6hKoG
         Ou1kZVOQ9rFFtzF0CwcJwmmixuLa09uePF6MiA+XfAUUhQtwqC3oN2NJDGWXSp1MIDhb
         eFuUU6nj4RfsKisstfmJd36AnkWOY4PV1UWZENcwMrl3S0BDAzA80UkfHVOSRa/gwTv8
         r3bgCXcG4AgBurVWPWK37Ii0JVDYDqrPQ8Xl2p6A26A7Q1UEOFI7OrwDyWSCVZmyy4lB
         Sx8oCtkakDk1jjneIKCBdssupWLp2/8b/LYNO4aWIbMJ1Fay4/MrddxpaWN1EYSN9fDy
         39tg==
X-Forwarded-Encrypted: i=1; AL+hErHPdVryLnaVM2D7yG1D7j3vgEpd9pFp0IjaFEhDEBlk1R31A3NSWYueOOdi8ri1ezEDrlevhUjTp+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDDA/0Udj2gigT/qQHWkxu4C0kYKox02w35+4XpkrXeAzknPwc
	9irF5YpQzbO3/Amq6wza4Culp4qWS1faZWL8RQ2UF77G4jrdOMPLsqSY+yllEtYk
X-Gm-Gg: AZFdTZejLnbGq5HXHf71xT5AzZfOIGklT5t2Dg5eeb78e1SQcbA6pObhpk2addBCt0N
	EID3vXnSxRqQ56HRFpWilMqo3B1ilYlU3reviaaHwDdW16sX0OsXq/x3F79OzXYnEt0Skf7XrdU
	ILMrp9DD7xSjVVXSDS0sY6cFJ6z450roCQvqvYF6hQPCADk9e6RFkfreUKAPsJIyrDDXptpYtcQ
	FrI2FBDwUG4hn6Fgb6V8hZhTQEqkM0D+TP3QOoB/Vp1F8KPPnyu7Yjq0/moStJhu1qec6pYQ5LF
	a9oOJvbprIDQCWGcCq+13gjsy+rmAv+/yWmkYNVH8rp7i3jGBvM+HK60+YEezlpKK+TzPbejl6Y
	58PMlkaqLD2jh+sMpeIpIxUnRE2u63vEk0M+vbGE+1xLLdbHj8/QkA/YPolXY7JvzMBy7u9vqhl
	DekltAbNE3tZxbxNWfGw5Z5EunY6P0HzD75dgfQljECSXR6FIvMn5mrN/Gx4dExtiAokuIlrVpv
	Fnwa2q62rGsIBEeUoRd0tFlRNvfP2Y0FE8rNZTr/2Dp4ktf/Mu1vj4falvzBtIUsF++XZoeuvSC
	ysJZCILgoGMnUXXd5N1WH+tku8YDwRNgexRMwuaTTpA5eTp/KiLmvCKT1Mm0v1q/DWc0PSmQN9O
	8jZW+OTa5ZuOuUwURuoDT+vm/oLJZWV4I1Y6yVkR7unAQbpJ5QdYJM5lF+oqXzvRo7X9DUMvH5g
	==
X-Received: by 2002:a17:90b:2792:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b5e064995fmr6238991a91.27.1796644617824;
        Mon, 07 Dec 2026 03:56:57 -0800 (PST)
Received: from localhost.localdomain (2001-b011-380a-1610-ed5a-b7dc-f138-bab2.dynamic-ip6.hinet.net. [2001:b011:380a:1610:ed5a:b7dc:f138:bab2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b804157d8dsm2991658a91.2.2026.12.07.03.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:56:57 -0800 (PST)
From: Charles Yeh <charlesyeh522@gmail.com>
To: gregkh@linuxfoundation.org,
	johan@kernel.org,
	linux-usb@vger.kernel.org
Cc: charles-yeh@prolific.com.tw,
	Charles Yeh <charlesyeh522@gmail.com>
Subject: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
Date: Mon,  7 Dec 2026 19:56:09 +0800
Message-Id: <20261207115609.384-1-charlesyeh522@gmail.com>
X-Mailer: git-send-email 2.32.0.windows.2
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

Prolific PL2303 HXN devices use USB 1.1 with a bulk-out packet
size of 64 bytes.

When the baud rate is configured to 1.5 Mbps, the bulk-out
transfer size needs to be limited to 60 bytes instead of the
original 64 bytes.

Add a per-port flag to identify TYPE_HXN devices operating at
1500000 baud and implement a custom prepare_write_buffer callback
to limit the bulk-out transfer size to 60 bytes.

For all other baud rates, retain the original 64-byte bulk-out
packet size. The change does not affect other PL2303 device types.

Signed-off-by: Charles Yeh <charlesyeh522@gmail.com>
---
 drivers/usb/serial/pl2303.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 mode change 100644 => 100755 drivers/usb/serial/pl2303.c

diff --git a/drivers/usb/serial/pl2303.c b/drivers/usb/serial/pl2303.c
old mode 100644
new mode 100755
index bf42a545c20f..903439d0e8bd
--- a/drivers/usb/serial/pl2303.c
+++ b/drivers/usb/serial/pl2303.c
@@ -22,6 +22,7 @@
 #include <linux/usb.h>
 #include <linux/usb/serial.h>
 #include <linux/unaligned.h>
+#include <linux/kfifo.h>
 #include "pl2303.h"
 
 
@@ -223,6 +224,8 @@ struct pl2303_private {
 	u8 line_status;
 
 	u8 line_settings[7];
+
+	bool bulk_out_60;
 };
 
 static const struct pl2303_type_data pl2303_type_data[TYPE_COUNT] = {
@@ -794,11 +797,17 @@ static void pl2303_encode_baud_rate(struct tty_struct *tty,
 {
 	struct usb_serial *serial = port->serial;
 	struct pl2303_serial_private *spriv = usb_get_serial_data(serial);
+	struct pl2303_private *priv = usb_get_serial_port_data(port);
 	speed_t	baud_sup;
 	speed_t baud;
 
 	baud = tty_get_baud_rate(tty);
 	dev_dbg(&port->dev, "baud requested = %u\n", baud);
+
+	WRITE_ONCE(priv->bulk_out_60,
+		   spriv->type == &pl2303_type_data[TYPE_HXN] &&
+		   baud == 1500000);
+
 	if (!baud)
 		return;
 
@@ -1362,6 +1371,18 @@ static void pl2303_process_read_urb(struct urb *urb)
 	tty_flip_buffer_push(&port->port);
 }
 
+/* write URB to 60 bytes for the affected HXN/1500000-baud port. */
+static int pl2303_prepare_write_buffer(struct usb_serial_port *port,
+				       void *dest, size_t size)
+{
+	struct pl2303_private *priv = usb_get_serial_port_data(port);
+
+	if (READ_ONCE(priv->bulk_out_60))
+		size = min_t(size_t, size, 60);
+
+	return kfifo_out_locked(&port->write_fifo, dest, size, &port->lock);
+}
+
 static struct usb_serial_driver pl2303_device = {
 	.driver = {
 		.name =		"pl2303",
@@ -1372,6 +1393,7 @@ static struct usb_serial_driver pl2303_device = {
 	.num_interrupt_in =	0,	/* see pl2303_calc_num_ports */
 	.bulk_in_size =		256,
 	.bulk_out_size =	256,
+	.prepare_write_buffer =	pl2303_prepare_write_buffer,
 	.open =			pl2303_open,
 	.close =		pl2303_close,
 	.dtr_rts =		pl2303_dtr_rts,
-- 
2.53.0

