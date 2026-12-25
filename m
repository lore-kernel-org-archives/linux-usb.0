Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.205.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204205;
	b=OKJq6b0ASYRGkPH/uV2RZAqNYJcoMHaeOwAUwKSUVT0e/fGwWDfgWqhJ45VUKQvOfPQW
	 TmBJWFDMYZ70S+6URgpAiSzP6lCJ6ZlzB/1JoK5TBopvpWBqFU+kkGgKNEPzC1w/hB37r
	 9+YkVjFmkOblHQSLbBE/SYXtP9/bsy/GPLivQlegZk7gN0ODQffzV0IUGhRzUH9MxSz57
	 qImByTExWygZYm6wvBMjDI+J8Q23r0FwlAVbTM7Rhfz+9C+v725beTynRSYtsBBqVuTwc
	 +KagenGpNjIlVJa41TXsh9eDCFHW2UA6wfRuGcH3oeDX/UByeTIowh1hAtWbu+YmJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204205;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6wv4b7hI1uQWqCkXqv++LXejZ4vKTE1qflQ3HJbbg1I=;
	b=ojIsHsMITmDvRy3BcwqfMMEDM5ICgOtGn7C9nEJ4yhME5cuAtCbKM3/N/vmZMLcZon4B
	 b2NhxavyFTTWvnAfwDINg8BoX4nOCzaopqbNVBu9D8PWBDYfnVxsgMaeHGSuMymwqJrt3
	 YfbwnPuNNzOzUIcnAcEkhowM/NfP+x4Pv7ZAsziqe0f7z3ASKRzyKUG/CEaofPLEwC4E9
	 TxagP9skxJnXTXOTN/Pvo+NUkhqP4MQ1YCl3nfUwAAh7n79ZFrfSrkYmNXle9acVA5Zj9
	 c2JKYULZrF0+CpiKO+hrhScwqXHwHcVDtSWbs/LwvCccC8GBMa2cZW/Dxrsm2HmN01g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=avride.ai;
	spf=pass smtp.mailfrom=gerasiov.net;
	arc=none smtp.remote-ip=78.46.205.176
Received: from mail.gerasiov.net (gans.gerasiov.net [78.46.205.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866C1606A31A;
	Fri, 25 Dec 2026 13:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=avride.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gerasiov.net
Received: from fran.gerasiov.net (unknown [46.121.145.175])
	by mail.gerasiov.net (Postfix) with ESMTPSA id 147FF182FBB;
	Fri, 25 Dec 2026 15:09:55 +0200 (IST)
Authentication-Results: mail.gerasiov.net;
	auth=pass smtp.auth=relay-fran smtp.mailfrom=gq@fran.gerasiov.net
Received: (nullmailer pid 1325687 invoked by uid 1000);
	Fri, 25 Dec 2026 13:09:52 -0000
From: Alexander Gerasiov <gerasiov@avride.ai>
To: oneukum@suse.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, Alexander Gerasiov <gerasiov@avride.ai>
Subject: [PATCH] USB: cdc-acm: Add DISABLE_ECHO quirk for Cypress CY7C65215
Date: Fri, 25 Dec 2026 15:09:22 +0200
Message-ID: <20261225130922.1325638-1-gerasiov@avride.ai>
X-Mailer: git-send-email 2.47.3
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

The Cypress (Infineon) CY7C65215 USB-UART bridge stops transmitting when
it gets SET_LINE_CODING right after it has accepted OUT data. From then
on no bulk OUT transfer completes, while the receive direction keeps
working. Reopening the port does not help, only a reset of the bridge
does.

Opening the port with picocom is enough to trigger this if the other
side is sending, e.g. a serial console during boot:

 - the tty starts with the default termios, 9600 baud with ECHO set, so
   the received data is echoed back to the bridge;
 - picocom sets 115200 baud with TCSAFLUSH, which waits for the echo to
   be sent and then changes the line coding at once.

usbmon shows the last echoed byte complete, SET_LINE_CODING follow
within 0.1 ms, and no bulk OUT transfer complete after that.

Set DISABLE_ECHO, as for the other devices that send data right after
the port is opened. An application that writes data and changes the
speed itself, without a delay, can still hang the bridge.

The product ID depends on which of the two serial channels are
configured as CDC: 0005 is both, 0007 is the first one only. Match the
control interfaces by class, because the second channel can be
configured as a vendor-specific interface.

Tested on 04b4:0007, firmware 1.0.3.78, with 7.3.4, by opening the port
with picocom while the other side was sending. Without the quirk the
bridge hung in 10 of 13 opens, with it in none of 24. 04b4:0005 is the
same chip in the other configuration and was not tested.

The bridge was configured as a 2-pin UART without flow control, other
UART settings were not tested. 0009, where only the second channel is
CDC, was not tested either and is left out.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Alexander Gerasiov <gerasiov@avride.ai>
---
 drivers/usb/class/cdc-acm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 86e43d322ddf6..9ae153c98ed6d 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -1804,6 +1804,11 @@ static const struct usb_device_id acm_ids[] = {
 	/* quirky and broken devices */
 	{ USB_DEVICE(0x0424, 0x274e), /* Microchip Technology, Inc. (formerly SMSC) */
 	  .driver_info = DISABLE_ECHO, }, /* DISABLE ECHO in termios flag */
+	/* Cypress CY7C65215, TX hangs if line coding changes right after output */
+	{ USB_DEVICE_INTERFACE_CLASS(0x04b4, 0x0005, USB_CLASS_COMM),
+	  .driver_info = DISABLE_ECHO, },
+	{ USB_DEVICE_INTERFACE_CLASS(0x04b4, 0x0007, USB_CLASS_COMM),
+	  .driver_info = DISABLE_ECHO, },
 	{ USB_DEVICE(0x076d, 0x0006), /* Denso Cradle CU-321 */
 	.driver_info = NO_UNION_NORMAL, },/* has no union descriptor */
 	{ USB_DEVICE(0x17ef, 0x7000), /* Lenovo USB modem */
-- 
2.47.3

