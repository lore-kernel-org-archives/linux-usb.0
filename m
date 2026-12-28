Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483467;
	b=gJUDGQ9JL+5LCfg4LHuGRaxHvsCFWxJdMcHBiuY9eOWvZugh4GlNm7IgpW4jc9mc8w1j
	 di23UOGY7Acv6UAtaPbgwarw/KGFrXgLPQeZfzzvh3vH+PNSP5oodaANBBJj8bSY5kOKN
	 NJJ9Y8Oee9AXVh5Z0P0MoCGU4dUMSztLzTF22WJp6pyojHItZd/W7Ov48SbfOWP4Hg4U2
	 Qohl/mmss/LlxljqJqVkcTAM8I5lj2OZWCiCUgsIvDq2gAHJCCaE2MhEVjRHMGi+CVGU/
	 ez1N6q7wmGkxvOBuwHm3TaFC9OHFl0ce07w0L8TmeB6WvkFKBWkZGQHBqAhWoksXGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/NcPXRC3DIpVBN1Wi1w0PEiMJrUbiq8/ObA8uc0cnKA=;
	b=PA3QHSAYm8LlKmXqM9+IogiVWJltxlpfpjFD0JTxFMbFWEWRBdF6R9u7dr3hggXJMZtm
	 m3VYTQbSEYitUvPaKQCM2LMiOxDLXOMls2knS/S4UtSxpniax/NDxCsIV0CRa9/rtBLMW
	 GNO9ZG2hCqGRNNGWdwo+y80hNERkooeoZko3GjRo5epaxGZM5jOoN3ZbFGUIkDqqUEE7k
	 KDjD9zrXZ9HRZZxcUEHWa3Y+7LWCPdvw3znhKDYPBwuK7N1P2EkBhEv7bm8xBYYS5ARQs
	 rQGCCksLM9t2/fiBDKzqldfCxx7s0e0ycN4TP8Qns3CogHbwf+7hUsoDXqWe9SuIaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxLEQ935;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAC0606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QxLEQ935
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1877743a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483466; x=1799088266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/NcPXRC3DIpVBN1Wi1w0PEiMJrUbiq8/ObA8uc0cnKA=;
        b=QxLEQ935G7L38gTbAJKQ5KTxfruaohxHZuq4qixlkcJTdNTFyzXfrwMmhOveazBQNl
         ZaVsCXkcS6HTiUQZRmXlObHVLmCDqRcoSjNjl07QMTTcRzFdt7J1lrY9i/Gr9nxoP4a6
         A3G0dyPGZ+MUdWFhPFFvGqQ+V2FJNUG+JBLbeSOlCT8jW+eSXWRbtJm4dZl+ZIeBR3PM
         FFsBe0Toz6nEBKe3L7YN3bQA3iFuU11y4SZ80W41DxkrO5JpSb54SFQmVupVuiupBAFE
         Desew6luj0bp3McCAmM1TvvN/Kg/ZakymkSqSAUErXByn/QeQNfq37Gkmogwss0ivbeD
         PeKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483466; x=1799088266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/NcPXRC3DIpVBN1Wi1w0PEiMJrUbiq8/ObA8uc0cnKA=;
        b=n3eTEskzwyE72BfGZEnl1xXrF/psuxJaaGuPRK66nmOtM0ShmV1BrM+aMrAZmoM3fQ
         Zl9GevfkJwFwvM/w30t/tH6762R5iDy2MHOXK/5xJQtpFQvDxmP5b4+QfrZE8LnVxnEQ
         /WqC4Ha1F5PCf4OiLDD2gY3uM7TxJgJL+lE2fsqZa1NREMUdouvsANvznWM/Hu3D88/Y
         NqU25l9SstF/Xz3Da1oOBckH063T/DC//u6NlZQXjKO0bgzNr9NZYDr3rydwlb01nhdy
         fcAM/LKVDOwz3ECSltSCX4r1mTC4ZkVgSy5HLdU1OXzK9hDiOd467IoIqiRw1aOayA2r
         /nYw==
X-Forwarded-Encrypted: i=1; AL+hErEk4qY0vgKySc0dCnxHvbGLMzTZSnphUKibGxKUczHq+uaXr1N8f68sEJ81Yaf0su4B62d/wCGjCWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGigUtlyMHeumyiUyx34sXRqS5scRHRrOxEqvAQN+flqg2yCENE
	akKYuG81n4GCfpGIm/RCp2y77q8licA1ECSkOFwhugxZWths+MufAKP+
X-Gm-Gg: AZFdTZdjursM1hTusCI1CveS6aR8yE7ugaZxlj0C315aagZoz8FWkQoBTGd4UVEFFDq
	xooHL8wQi9Tb8iHCnVFZOL0QHvXXG6J5WoPHp1zxyBkt8oS2386TUSdHiD2Lc19CxvfM8FzOKTz
	tDDNAzeAY4mtAf25sYUDUmbERVV6CSt1aQkvI37DC1H/iyW+tVjURu1vS4GNpwBJqQBMorhdZrv
	yncy8ca1eGZlWJNQLjcYvmFW0VY3Z4Ffwl72HAOazvKRdxPBwMnuQ30q8HGQd7E3bLZBTcQMlbT
	WCHGWhbLY1RUUJuuBsnbGmt1TnvvVj+DwuuWMyCUXI/oah4tK/KtEMOOZhWM3xaS7diBS/Q8/4n
	BiQ9kiSWR2mVWNuomTApiWUV/slEibL0D54pRu62zJWv+AhbjAA7VGN9ZigURCw2xScHS40Xp5Y
	Dy47IFNS48+HhizNlfHrVyx0iBgQSYOIMwzHMXm1Is6l82cSMojHYHwmQLCcGrQnWm9bFHVWrpU
	t31R6nZQrlQ5EeCdMrYYv3xPTtVTthVsOzs1jN8sDHxjLSy87Jvhk5stYG6JqHD/AywhnI108Hh
	fyIC8LGzEqRY22MHInHLeEdB9mCQULl+zQUHc8WQvsWCLCGn/uONQl0w2yphVYHPyVN70Ztcvn6
	C9vbZHDQqboQ2wI/lZYWpYBCb/OUOby/MTWE=
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr15907409a91.35.1798483465700;
        Mon, 28 Dec 2026 10:44:25 -0800 (PST)
Received: from jarvis.. ([240e:368:c003:9471:aab8:e0ff:fe03:522e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm39110117a91.4.2026.12.28.10.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:44:23 -0800 (PST)
From: "Roxy.li" <lee.lockhey@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH 2/2] USB: serial: xr: add reset-resume support
Date: Tue, 29 Dec 2026 02:40:31 +0800
Message-Id: <20261228184031.1527560-3-lee.lockhey@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228184031.1527560-1-lee.lockhey@gmail.com>
References: <20261228184031.1527560-1-lee.lockhey@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Roxy.li <liluoxi.llx@alibaba-inc.com>

When a device is reset during system resume, USB core unbinds and
reprobes its interfaces if the driver lacks a reset_resume() callback.
This hangs up open ttys and can change the port numbers as the old
minors remain allocated while the original ttys are still referenced.

On an OK8MP with an XR21V1414, keeping all four ports open across
suspend resulted in ttyUSB0-3 being replaced by ttyUSB4-7. Queries on
the original file descriptors failed with EIO.

Implement reset_resume() to reinitialise each port and restore the
cached UART settings of open ports before restarting I/O.

Use vendor-specific requests to restore the line settings on
XR21V141X devices as a CDC line coding request would cause them to
switch to CDC mode.

Request a rebind of the control interface if an open port cannot be
restored, as returning an error from reset_resume() alone does not
trigger a reprobe. If initialisation of a closed port fails, retry
it in xr_open().

Signed-off-by: Roxy.li <liluoxi.llx@alibaba-inc.com>
---
 drivers/usb/serial/xr_serial.c | 89 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/drivers/usb/serial/xr_serial.c b/drivers/usb/serial/xr_serial.c
index 1d5fc72ff1fe..d58e2312e592 100644
--- a/drivers/usb/serial/xr_serial.c
+++ b/drivers/usb/serial/xr_serial.c
@@ -106,6 +106,7 @@ struct xr_txrx_clk_mask {
 static int xr21v141x_uart_enable(struct usb_serial_port *port);
 static int xr21v141x_uart_disable(struct usb_serial_port *port);
 static int xr21v141x_fifo_reset(struct usb_serial_port *port);
+static int xr_port_init(struct usb_serial_port *port);
 static void xr21v141x_set_line_settings(struct tty_struct *tty,
 					struct usb_serial_port *port,
 					const struct ktermios *old_termios);
@@ -240,6 +241,7 @@ static const struct xr_type xr_types[] = {
 struct xr_data {
 	const struct xr_type *type;
 	u8 channel;			/* zero-based index or interface number */
+	bool needs_init;
 	struct serial_rs485 rs485;
 
 	/* A USB reset loses the UART state, including manual modem outputs. */
@@ -969,8 +971,16 @@ static void xr_set_termios(struct tty_struct *tty,
 
 static int xr_open(struct tty_struct *tty, struct usb_serial_port *port)
 {
+	struct xr_data *data = usb_get_serial_port_data(port);
 	int ret;
 
+	if (data->needs_init) {
+		ret = xr_port_init(port);
+		if (ret)
+			return ret;
+		data->needs_init = false;
+	}
+
 	ret = xr_fifo_reset(port);
 	if (ret)
 		return ret;
@@ -1047,6 +1057,12 @@ static int xr_port_init(struct usb_serial_port *port)
 			return ret;
 	}
 
+	if (tty_port_initialized(&port->port)) {
+		ret = xr_uart_disable(port);
+		if (ret)
+			return ret;
+	}
+
 	ret = xr_set_reg_uart(port, type->gpio_mode, data->gpio_mode);
 	if (ret)
 		return ret;
@@ -1106,6 +1122,78 @@ static void xr_port_remove(struct usb_serial_port *port)
 	kfree(data);
 }
 
+static int xr_restore_uart(struct usb_serial_port *port)
+{
+	struct xr_data *data = usb_get_serial_port_data(port);
+	int ret;
+
+	ret = xr_fifo_reset(port);
+	if (ret)
+		return ret;
+
+	/* XR21V141X would switch to CDC mode on a line coding request. */
+	if (data->type == &xr_types[XR21V141X]) {
+		ret = xr21v141x_set_baudrate(port, data->baudrate);
+		if (ret)
+			return ret;
+		ret = xr_set_reg_uart(port, XR21V141X_REG_FORMAT, data->format);
+	} else {
+		ret = xr_cdc_write_line_coding(port);
+	}
+	if (ret)
+		return ret;
+
+	ret = xr_write_flow_mode(port);
+	if (ret)
+		return ret;
+
+	if (data->tx_break) {
+		ret = xr_set_reg_uart(port, data->type->tx_break, data->tx_break);
+		if (ret)
+			return ret;
+	}
+
+	return xr_uart_enable(port);
+}
+
+static int xr_reset_resume(struct usb_serial *serial)
+{
+	struct usb_serial_port *port = serial->port[0];
+	struct xr_data *data = usb_get_serial_port_data(port);
+	int ret;
+
+	if (!data)
+		return 0;
+
+	ret = xr_port_init(port);
+	/*
+	 * First open may itself trigger runtime resume. In that case there
+	 * is no system PM completion to rebind a failed interface.
+	 */
+	if (!tty_port_initialized(&port->port)) {
+		data->needs_init = ret != 0;
+		return ret;
+	}
+	if (ret)
+		goto err_rebind;
+
+	ret = xr_restore_uart(port);
+	if (!ret)
+		ret = usb_serial_generic_resume(serial);
+	if (!ret)
+		return 0;
+
+	xr_uart_disable(port);
+err_rebind:
+	/*
+	 * Returning an error alone does not trigger a reprobe. Rebind the
+	 * control interface, which owns the data interface, so that an open
+	 * tty is hung up if the UART cannot be restored.
+	 */
+	serial->interface->needs_binding = 1;
+	return ret;
+}
+
 #define XR_DEVICE(vid, pid, type)					\
 	USB_DEVICE_INTERFACE_CLASS((vid), (pid), USB_CLASS_COMM),	\
 	.driver_info = (type)
@@ -1135,6 +1223,7 @@ static struct usb_serial_driver xr_device = {
 	.probe			= xr_probe,
 	.port_probe		= xr_port_probe,
 	.port_remove		= xr_port_remove,
+	.reset_resume		= xr_reset_resume,
 	.open			= xr_open,
 	.close			= xr_close,
 	.break_ctl		= xr_break_ctl,
-- 
2.34.1

