Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483463;
	b=OBrYcTHCRasRLshP1qXtgiaRLXipC5xRN3TsSAYqYCdoEoC8LaDKrO2utjBnc7umfrJf
	 Qv0PIY9CcF/UE5Z9aWPPUHyoCQ5RDrfahMPCaiQ5a80qRX6GDZocmWL4zOC15IlTBT4IS
	 Af1oEw1w5oQC+ZwaCEJuYo8THoWXe3zxbk2sD9/WuULAVl9akntpz7Gs+tNM3MGT4+kNq
	 KWHRQXsPk7sivapCKy2xuOs0vBhxSFidISLbtfkcazEauviNrP8sETR970zHgc1y+MO61
	 FziBROe4P5plnQiA7YOkOScRmFRhzL6wdumx0HvVKQ3tEL3oBcuajeakMaVmfIb4TRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qZBU0ZJSyH61lt4LCX+ZGyTXBqoyPEYshHTVZEfARx0=;
	b=pVv04q8bHh1peO/AXZpMixRHMeNchD6CKH+yeFZLFnSNFlAzcKG52mJXfmfBr94zSzWk
	 sh1Rs1AHFFfdbQMMtpvM6YqrOc4XFoiHstIl7+DJ8wZs8ckmIUWb6OBDC+iWbzJZ+NuDr
	 DasxjVZCzKB3sWktMT2AoE+si5s3gSPC7WTNbVybIjtXozFwS3meT9hY59XHarw6kt9Qj
	 9vS2629Md0v0ghqChms7s9arFJ/yyuHLMyShG302D7MJQNqQQwm1nxFXIwOZ6qNx5HOOZ
	 t04gJvHwknF3owzrrbcgSoppWzGe+r8zsSpUkdf1QnWy69SyY0oXYiuqrd8X3mmDxbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIn0T0Ul;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A3C606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIn0T0Ul
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso1877711a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483462; x=1799088262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qZBU0ZJSyH61lt4LCX+ZGyTXBqoyPEYshHTVZEfARx0=;
        b=lIn0T0UlyT3Bpoe32DTtsidtCNTam8mCiClD6fKPoSdReSKvMx8gKmztzH8NDIJGyD
         JMDa02muXO4oCEkZzPo4ajg8rc/EGRnf6BkT7C+/hLNknJiq500C4dCSGetayVdDtp4J
         bFpsIbwVdj3Qo1u4kQ5QkaOijs4tiBRMPaoP9XR/8bCzjL+DdcY4wfoUmNnQxvxzCJr5
         XBaVaWOO40m5ZhVDLdHVBrFTMxdU7UsxDZqXqDcxp6YFDOwcyqpAvVXlKliORA7MI5Q2
         ngXCaCbdcH74l8Uu2QKDebYJ2JuAt9IkOWMA87X+fUK2qya9+48+t7Pk01ZSF4iMf6BF
         7K4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483462; x=1799088262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZBU0ZJSyH61lt4LCX+ZGyTXBqoyPEYshHTVZEfARx0=;
        b=sA04RDDzMNg5TVaWAHh1BHr4Zkl9wdQvbMv2aDuLnz4mPHW8M9v3SMInYeV9tfHqy7
         iyouE+tTC9yY+tLzjcw83F8aToc+ptHEXM0bHCsm/dj8Zqa77yqjG5Mjf03bg4reTuGx
         F3VN1Mi7ch79wDXrKEWRha0Cf8NzRALCcGiAymDET8S3gveO/xhin36VtqPEGulvnZKt
         tWErTPf8pX/n2thv58QvSygj1nsbeTeVLkjfvSljQSPcZnHDZa3gt3U2ui28ZBk4sYxL
         1LH0whKbNJ8AjCiYh0gBDBhYp66MsQeqdoDyR7N+OP/hdRXEff/QtXjFW2R3ZavZsjGp
         gkFg==
X-Forwarded-Encrypted: i=1; AL+hErH68jePpxZGYo3s0Pl5wjn2E5dDH9jGP5643jDRgbKNiseoNJO5FQ+Qh6wT4mofjCLzWmOeYP7umwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc5twjmOC19X7+M+11K26/pHRmf7rLocSAJ3J+y0bJE052V4cW
	o9plltgJv0mt1AkBy2WnXl/16ca2pAV/XeXM2dIbSidBPYKifCn8Iw42
X-Gm-Gg: AZFdTZd1Tl1wDCRj+s6gpYS9lFFrojtuRE35VsF2skZR+It9vasAhvO1ivUSPDiK0q9
	SbPBm1jvoc4sbvnty/VNTjhAxFwf30ajcyKi0Wzlw6ItI6syYz9Fnd3BHJwRgZjyF85Ju9C41Ad
	CebX7L+TYA4MGpKdR4w8pNomSYmfCeRC4ji7kuvsYi3Lh7nf+RBOT3fsE6wmugC4LCPigaaXcD3
	FcJqzCEC94AqWAQsQ33O3/RsPQ0ebVep95k6ZOWlqGiH64PgWEkyxBmSxM0vyjQclIcWsGvt4rX
	yGJy/g7ZjPPQfzv9nnzcCao6HzmAbi7pUFKtQLNQOPr2GuSccDJX9hGo6wFkpufHZcJMbcp927T
	jeVuUA+yMENrgrpxZHM0vWFYyagWeI8oRSph+N4TjH0b0SoB3Jmu0hC4XNSmeiTdHquooc6g7gr
	ubZnKs/EJfgkJDZE5c200v3NnD77eXBj59F0hC4FCb26a9PAUlh1iCjq1MFaEq0Nt681td+DJdb
	7Ff6pgdD9fAm26dZFLWvLPXjLMQRFVXYLD2pfp6Cby95haqs5xoXM9RFyHTPLF9Wtq1u6Xj75Cu
	xBf5RpKInY9i7b3ZkMrQAIeFLjZLzpEXPoyJ9GflIwmMNwyHxB9tY4sJqUgxqhQvhG76LSjAOG8
	9zTJgLyBq1wO/W6DoKvJlDJr4av4OE9okddg=
X-Received: by 2002:a17:90b:2ccd:b0:3bb:aacb:d5d0 with SMTP id 98e67ed59e1d1-3bbbb487c57mr13781696a91.17.1798483461764;
        Mon, 28 Dec 2026 10:44:21 -0800 (PST)
Received: from jarvis.. ([240e:368:c003:9471:aab8:e0ff:fe03:522e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm39110117a91.4.2026.12.28.10.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:44:19 -0800 (PST)
From: "Roxy.li" <lee.lockhey@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH 1/2] USB: serial: xr: cache UART settings for reset-resume
Date: Tue, 29 Dec 2026 02:40:30 +0800
Message-Id: <20261228184031.1527560-2-lee.lockhey@gmail.com>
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

A USB reset can cause the UART configuration to be lost. The termios
settings alone do not indicate the state of manually controlled RTS
and DTR lines or whether a break is asserted.

Cache the line settings, flow control, GPIO mode, modem outputs and
break state so that the UART can be reconfigured after a reset without
having to look up the tty.

Serialise changes to the modem control lines and update the cached
state after each successful register write. Asserting one line while
deasserting the other requires two writes. Attempt both and return the
first error so that a successful second write cannot mask it.

Signed-off-by: Roxy.li <liluoxi.llx@alibaba-inc.com>
---
 drivers/usb/serial/xr_serial.c | 207 +++++++++++++++++++++++++----------------
 1 file changed, 128 insertions(+), 79 deletions(-)

diff --git a/drivers/usb/serial/xr_serial.c b/drivers/usb/serial/xr_serial.c
index c08f4aa14a3d..1d5fc72ff1fe 100644
--- a/drivers/usb/serial/xr_serial.c
+++ b/drivers/usb/serial/xr_serial.c
@@ -14,6 +14,7 @@
 
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/uaccess.h>
@@ -240,6 +241,18 @@ struct xr_data {
 	const struct xr_type *type;
 	u8 channel;			/* zero-based index or interface number */
 	struct serial_rs485 rs485;
+
+	/* A USB reset loses the UART state, including manual modem outputs. */
+	struct mutex mctrl_mutex;	/* serialise GPIO writes and cached outputs */
+	unsigned int mctrl;
+	u32 baudrate;
+	u16 tx_break;
+	u16 gpio_mode;
+	u8 flow;
+	u8 xon;
+	u8 xoff;
+	u8 format;
+	struct usb_cdc_line_coding line;
 };
 
 static int xr_set_reg(struct usb_serial_port *port, u8 channel, u16 reg, u16 val)
@@ -461,14 +474,16 @@ static int xr_tiocmget(struct tty_struct *tty)
 	return ret;
 }
 
-static int xr_tiocmset_port(struct usb_serial_port *port,
-			    unsigned int set, unsigned int clear)
+static int xr_set_mctrl(struct usb_serial_port *port, unsigned int set, unsigned int clear)
 {
 	struct xr_data *data = usb_get_serial_port_data(port);
 	const struct xr_type *type = data->type;
 	u16 gpio_set = 0;
 	u16 gpio_clr = 0;
 	int ret = 0;
+	int err;
+
+	lockdep_assert_held(&data->mctrl_mutex);
 
 	/* Modem control pins are active low, so set & clr are swapped */
 	if (set & TIOCM_RTS)
@@ -480,16 +495,33 @@ static int xr_tiocmset_port(struct usb_serial_port *port,
 	if (clear & TIOCM_DTR)
 		gpio_set |= XR_GPIO_DTR;
 
-	/* Writing '0' to gpio_{set/clr} bits has no effect, so no need to do */
-	if (gpio_clr)
+	/* Writing '0' to gpio_{set/clr} bits has no effect. */
+	if (gpio_clr) {
 		ret = xr_set_reg_uart(port, type->gpio_clear, gpio_clr);
+		if (!ret)
+			data->mctrl |= set & (TIOCM_DTR | TIOCM_RTS);
+	}
 
-	if (gpio_set)
-		ret = xr_set_reg_uart(port, type->gpio_set, gpio_set);
+	if (gpio_set) {
+		err = xr_set_reg_uart(port, type->gpio_set, gpio_set);
+		if (!err)
+			data->mctrl &= ~clear;
+		if (!ret)
+			ret = err;
+	}
 
 	return ret;
 }
 
+static int xr_tiocmset_port(struct usb_serial_port *port,
+			    unsigned int set, unsigned int clear)
+{
+	struct xr_data *data = usb_get_serial_port_data(port);
+
+	guard(mutex)(&data->mctrl_mutex);
+	return xr_set_mctrl(port, set, clear);
+}
+
 static int xr_tiocmset(struct tty_struct *tty,
 		       unsigned int set, unsigned int clear)
 {
@@ -512,6 +544,7 @@ static int xr_break_ctl(struct tty_struct *tty, int break_state)
 	struct xr_data *data = usb_get_serial_port_data(port);
 	const struct xr_type *type = data->type;
 	u16 state;
+	int ret;
 
 	if (break_state == 0)
 		state = 0;
@@ -520,7 +553,11 @@ static int xr_break_ctl(struct tty_struct *tty, int break_state)
 
 	dev_dbg(&port->dev, "Turning break %s\n", state == 0 ? "off" : "on");
 
-	return xr_set_reg_uart(port, type->tx_break, state);
+	ret = xr_set_reg_uart(port, type->tx_break, state);
+	if (!ret)
+		data->tx_break = state;
+
+	return ret;
 }
 
 /* Tx and Rx clock mask values obtained from section 3.3.4 of datasheet */
@@ -559,17 +596,15 @@ static const struct xr_txrx_clk_mask xr21v141x_txrx_clk_masks[] = {
 	{ 0xfff, 0xffe, 0xffd },
 };
 
-static int xr21v141x_set_baudrate(struct tty_struct *tty, struct usb_serial_port *port)
+static int xr21v141x_set_baudrate(struct usb_serial_port *port, u32 baud)
 {
-	u32 divisor, baud, idx;
+	u32 divisor, idx;
 	u16 tx_mask, rx_mask;
 	int ret;
 
-	baud = tty->termios.c_ospeed;
 	if (!baud)
 		return 0;
 
-	baud = clamp(baud, XR21V141X_MIN_SPEED, XR21V141X_MAX_SPEED);
 	divisor = XR_INT_OSC_HZ / baud;
 	idx = ((32 * XR_INT_OSC_HZ) / baud) & 0x1f;
 	tx_mask = xr21v141x_txrx_clk_masks[idx].tx;
@@ -620,18 +655,39 @@ static int xr21v141x_set_baudrate(struct tty_struct *tty, struct usb_serial_port
 	if (ret)
 		return ret;
 
-	tty_encode_baud_rate(tty, baud, baud);
-
 	return 0;
 }
 
+static int xr_write_flow_mode(struct usb_serial_port *port)
+{
+	struct xr_data *data = usb_get_serial_port_data(port);
+	const struct xr_type *type = data->type;
+	int ret = 0;
+	int err;
+
+	/* Keep programming the remaining registers but report the first error. */
+	if (data->flow == XR_UART_FLOW_MODE_SW) {
+		ret = xr_set_reg_uart(port, type->xon_char, data->xon);
+		err = xr_set_reg_uart(port, type->xoff_char, data->xoff);
+		if (!ret)
+			ret = err;
+	}
+
+	err = xr_set_reg_uart(port, type->flow_control, data->flow);
+	if (!ret)
+		ret = err;
+
+	err = xr_set_reg_uart(port, type->gpio_mode, data->gpio_mode);
+	return ret ?: err;
+}
+
 static void xr_set_flow_mode(struct tty_struct *tty,
 		             struct usb_serial_port *port,
 		             const struct ktermios *old_termios)
 {
 	struct xr_data *data = usb_get_serial_port_data(port);
 	const struct xr_type *type = data->type;
-	u16 flow, gpio_mode;
+	u16 gpio_mode;
 	bool rs485_enabled;
 	int ret;
 
@@ -662,23 +718,19 @@ static void xr_set_flow_mode(struct tty_struct *tty,
 	if (C_CRTSCTS(tty) && C_BAUD(tty) != B0 && !rs485_enabled) {
 		dev_dbg(&port->dev, "Enabling hardware flow ctrl\n");
 		gpio_mode |= XR_GPIO_MODE_SEL_RTS_CTS;
-		flow = XR_UART_FLOW_MODE_HW;
+		data->flow = XR_UART_FLOW_MODE_HW;
 	} else if (I_IXON(tty)) {
-		u8 start_char = START_CHAR(tty);
-		u8 stop_char = STOP_CHAR(tty);
-
 		dev_dbg(&port->dev, "Enabling sw flow ctrl\n");
-		flow = XR_UART_FLOW_MODE_SW;
-
-		xr_set_reg_uart(port, type->xon_char, start_char);
-		xr_set_reg_uart(port, type->xoff_char, stop_char);
+		data->flow = XR_UART_FLOW_MODE_SW;
+		data->xon = START_CHAR(tty);
+		data->xoff = STOP_CHAR(tty);
 	} else {
 		dev_dbg(&port->dev, "Disabling flow ctrl\n");
-		flow = XR_UART_FLOW_MODE_NONE;
+		data->flow = XR_UART_FLOW_MODE_NONE;
 	}
 
-	xr_set_reg_uart(port, type->flow_control, flow);
-	xr_set_reg_uart(port, type->gpio_mode, gpio_mode);
+	data->gpio_mode = gpio_mode;
+	xr_write_flow_mode(port);
 
 	xr_uart_enable(port);
 
@@ -692,12 +744,17 @@ static void xr21v141x_set_line_settings(struct tty_struct *tty,
 				        struct usb_serial_port *port,
 				        const struct ktermios *old_termios)
 {
+	struct xr_data *data = usb_get_serial_port_data(port);
 	struct ktermios *termios = &tty->termios;
+	u32 baud = termios->c_ospeed;
 	u8 bits = 0;
-	int ret;
 
-	if (!old_termios || (tty->termios.c_ospeed != old_termios->c_ospeed))
-		xr21v141x_set_baudrate(tty, port);
+	if (baud && (!old_termios || baud != old_termios->c_ospeed)) {
+		baud = clamp(baud, XR21V141X_MIN_SPEED, XR21V141X_MAX_SPEED);
+		data->baudrate = baud;
+		if (!xr21v141x_set_baudrate(port, baud))
+			tty_encode_baud_rate(tty, baud, baud);
+	}
 
 	switch (C_CSIZE(tty)) {
 	case CS5:
@@ -742,9 +799,24 @@ static void xr21v141x_set_line_settings(struct tty_struct *tty,
 	else
 		bits |= XR_UART_STOP_1;
 
-	ret = xr_set_reg_uart(port, XR21V141X_REG_FORMAT, bits);
+	data->format = bits;
+	xr_set_reg_uart(port, XR21V141X_REG_FORMAT, bits);
+}
+
+static int xr_cdc_write_line_coding(struct usb_serial_port *port)
+{
+	struct xr_data *data = usb_get_serial_port_data(port);
+	struct usb_host_interface *alt = port->serial->interface->cur_altsetting;
+	int ret;
+
+	ret = usb_control_msg_send(port->serial->dev, 0, USB_CDC_REQ_SET_LINE_CODING,
+				   USB_TYPE_CLASS | USB_RECIP_INTERFACE, 0,
+				   alt->desc.bInterfaceNumber, &data->line,
+				   sizeof(data->line), USB_CTRL_SET_TIMEOUT, GFP_NOIO);
 	if (ret)
-		return;
+		dev_err(&port->dev, "Failed to set line coding: %d\n", ret);
+
+	return ret;
 }
 
 static void xr_cdc_set_line_coding(struct tty_struct *tty,
@@ -752,14 +824,7 @@ static void xr_cdc_set_line_coding(struct tty_struct *tty,
 				   const struct ktermios *old_termios)
 {
 	struct xr_data *data = usb_get_serial_port_data(port);
-	struct usb_host_interface *alt = port->serial->interface->cur_altsetting;
-	struct usb_device *udev = port->serial->dev;
-	struct usb_cdc_line_coding *lc;
-	int ret;
-
-	lc = kzalloc_obj(*lc);
-	if (!lc)
-		return;
+	struct usb_cdc_line_coding *lc = &data->line;
 
 	if (tty->termios.c_ospeed)
 		lc->dwDTERate = cpu_to_le32(tty->termios.c_ospeed);
@@ -812,15 +877,7 @@ static void xr_cdc_set_line_coding(struct tty_struct *tty,
 		break;
 	}
 
-	ret = usb_control_msg(udev, usb_sndctrlpipe(udev, 0),
-			USB_CDC_REQ_SET_LINE_CODING,
-			USB_TYPE_CLASS | USB_RECIP_INTERFACE,
-			0, alt->desc.bInterfaceNumber,
-			lc, sizeof(*lc), USB_CTRL_SET_TIMEOUT);
-	if (ret < 0)
-		dev_err(&port->dev, "Failed to set line coding: %d\n", ret);
-
-	kfree(lc);
+	xr_cdc_write_line_coding(port);
 }
 
 static void xr_sanitize_serial_rs485(struct serial_rs485 *rs485)
@@ -939,9 +996,12 @@ static int xr_open(struct tty_struct *tty, struct usb_serial_port *port)
 
 static void xr_close(struct usb_serial_port *port)
 {
+	struct xr_data *data = usb_get_serial_port_data(port);
+
 	usb_serial_generic_close(port);
 
 	xr_uart_disable(port);
+	data->tx_break = 0;
 }
 
 static int xr_probe(struct usb_serial *serial, const struct usb_device_id *id)
@@ -974,36 +1034,31 @@ static int xr_probe(struct usb_serial *serial, const struct usb_device_id *id)
 	return 0;
 }
 
-static int xr_gpio_init(struct usb_serial_port *port, const struct xr_type *type)
+static int xr_port_init(struct usb_serial_port *port)
 {
-	u16 mask, mode;
+	struct xr_data *data = usb_get_serial_port_data(port);
+	const struct xr_type *type = data->type;
+	u16 mask;
 	int ret;
 
-	/*
-	 * Configure all pins as GPIO except for Receive and Transmit Toggle.
-	 */
-	mode = 0;
-	if (type->have_xmit_toggle)
-		mode |= XR_GPIO_MODE_RX_TOGGLE | XR_GPIO_MODE_TX_TOGGLE;
+	if (type->custom_driver) {
+		ret = xr_set_reg_uart(port, type->custom_driver, XR_CUSTOM_DRIVER_ACTIVE);
+		if (ret)
+			return ret;
+	}
 
-	ret = xr_set_reg_uart(port, type->gpio_mode, mode);
+	ret = xr_set_reg_uart(port, type->gpio_mode, data->gpio_mode);
 	if (ret)
 		return ret;
 
-	/*
-	 * Configure DTR and RTS as outputs and make sure they are deasserted
-	 * (active low), and configure RI, CD, DSR and CTS as inputs.
-	 */
+	/* Only DTR and RTS are outputs. Both start deasserted at probe. */
 	mask = XR_GPIO_DTR | XR_GPIO_RTS;
 	ret = xr_set_reg_uart(port, type->gpio_direction, mask);
 	if (ret)
 		return ret;
 
-	ret = xr_set_reg_uart(port, type->gpio_set, mask);
-	if (ret)
-		return ret;
-
-	return 0;
+	guard(mutex)(&data->mctrl_mutex);
+	return xr_set_mctrl(port, data->mctrl, ~data->mctrl);
 }
 
 static int xr_port_probe(struct usb_serial_port *port)
@@ -1022,6 +1077,9 @@ static int xr_port_probe(struct usb_serial_port *port)
 		return -ENOMEM;
 
 	data->type = type;
+	mutex_init(&data->mctrl_mutex);
+	if (type->have_xmit_toggle)
+		data->gpio_mode = XR_GPIO_MODE_RX_TOGGLE | XR_GPIO_MODE_TX_TOGGLE;
 
 	desc = &port->serial->interface->cur_altsetting->desc;
 	if (type_id == XR21V141X)
@@ -1031,22 +1089,12 @@ static int xr_port_probe(struct usb_serial_port *port)
 
 	usb_set_serial_port_data(port, data);
 
-	if (type->custom_driver) {
-		ret = xr_set_reg_uart(port, type->custom_driver,
-				XR_CUSTOM_DRIVER_ACTIVE);
-		if (ret)
-			goto err_free;
+	ret = xr_port_init(port);
+	if (ret) {
+		usb_set_serial_port_data(port, NULL);
+		kfree(data);
 	}
 
-	ret = xr_gpio_init(port, type);
-	if (ret)
-		goto err_free;
-
-	return 0;
-
-err_free:
-	kfree(data);
-
 	return ret;
 }
 
@@ -1054,6 +1102,7 @@ static void xr_port_remove(struct usb_serial_port *port)
 {
 	struct xr_data *data = usb_get_serial_port_data(port);
 
+	usb_set_serial_port_data(port, NULL);
 	kfree(data);
 }
 
-- 
2.34.1

