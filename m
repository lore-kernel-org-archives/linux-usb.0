Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.13.132.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652839;
	b=4DVp1KdY5jY0nzam/gnmiLb7xMXYeHp3/oizcKzCQNH5RhCC68n9n8m/M2KkLfJ6YLzu
	 xb+Zjbb9znvE6Wo5PWiXQxrpsBm2bRvOztSc5wI4llCdWlWYB5KSlOlQ4JpH0Q1LavRS9
	 zKaFRPVqSijy4ir+Q2O/3J9J/7sYj0B2JTwj1DlWQRjjnOxnw0AuQyXQs1c6Js9U9gcph
	 9ZK+SzKJw1PcnJcGONtNmFdLfwLqppKxNpFT2+TsYMm2es0twcHYLgYd4T85CJUCiU6+g
	 rHaFfKjerRQDRDKjjt4V9JJ8Tg8PYnhzPj0wqcHn1FjmtgQldAAd6/Z00GRS5JORaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652839;
	h=DMARC-Filter:DKIM-Signature:X-KAS-Sym:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spamd-Bar;
	bh=xcaaR5ESMnGlaLBl0b3S31nnnYsaTm2py4eD+olw65c=;
	b=JPuyjyDv5rrIc81LoT9wTCda7GXpC90PjkGRvy1m3smA1d4rBSGgOfLATLuWyi21GZXq
	 hw+z1wBQH+bdgOr7uTUAOL5T7MNHt7A83YbrzL/FSecHTOxIITUFgFwa3cIB78Ja4cwTP
	 EODfxol3xu3Zfn1fBdagi9OiKVnWDmsFKCFl1XS65iODjg2gCGGGDkuX71MnQx78vq1zz
	 sPnMAnI12KcS8kkn4UrNfhpo6XM+HVN59mSoV7nijPyhA8CK6Cmu/NXbf6aihF2pCwJzI
	 UbIEdjbmlewmd22AaveCQXnYRjo/LBpBS1OVddV5oHMWr0UAfuxnvdpNKs632q03jyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mg6.at;
	spf=pass smtp.mailfrom=mg6.at;
	dkim=pass header.d=mg6.at header.i=@mg6.at header.a=rsa-sha256 header.s=kas202608020110 header.b=AL3APpP2;
	arc=none smtp.remote-ip=85.13.132.232
Received: from dd10932.kasserver.com (dd10932.kasserver.com [85.13.132.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB712606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 17:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB712606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mg6.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg6.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mg6.at header.i=@mg6.at header.a=rsa-sha256 header.s=kas202608020110 header.b=AL3APpP2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mg6.at;
	s=kas202608020110; t=1798652828;
	bh=xcaaR5ESMnGlaLBl0b3S31nnnYsaTm2py4eD+olw65c=;
	h=From:To:Cc:Subject:Date:From;
	b=AL3APpP2aSw809Jr/277fqtVZd79So5UXDKodRcAXGBFQXu1XCsa77VRsRDXSxo76
	 SNRo8ffIBnQU5CHJ/sKz2QavxFWE3MGmJpOe8tSxJNPr/mFDqM1Ke50PpzM1iecRme
	 TrbxUKpwlckeJ7TrnArQqnprp/VRTV9LiTyRR8uXRK/6cSyl5OEP5Ug6gBg62yubyU
	 NUPy+61u7efqnvThaifAb7V89W6dvE61ijuPBWDfnRkMdTFRYRcWFm5KFTQbMvc0Zu
	 RufspJt5rBttET6wygwEK5ZwR5TkUFCAmy2g/T15DUydX2wOSD6LBUxS6gVVjcJTYE
	 kaReOpaLPKGcA==
X-KAS-Sym: v3:f51bdf72230551df:UqnB1bRPC00tWHOnf0gnTJVvSkvZRlgTwoE0yYK3qbolY
	Y8RshE7qZWVSn3HpKW3OwuSMQv2STH+1DDVcQaamtHpcD7DRYUZM67TmWCc3mAD/hpYr++rjyCS
	E7CZAyYnTZPWh1By+UOa3CDuCbZqtjU3Rd9CxBjyZfXlY1desQExmrr1bfi/9rSGOkHpIEDuw/0
	YSEza9Eeo559ICTYs1Oub1JooTUUnUWpUXbEimxWsydUkBS9wjfS/oanrRV45VQT62TJ6qsf6KC
	qL28bATC4ZgeRBuMNB0Em9wxVjNyJjh64C2//MMYDkz8dsthRuqLlWWUGk90RoLhaBYTwrAw==:
	/V7AThylKpYRTgBl9zy1k8aDUKIdQI9tDYaeN4H299FmgmLU2qUMDwcJsQOUhNYuWQFS4hswqKt
	CoNCNSePs8JpoR8P+ym6WvEYnbOmiVFpH9GapzHKtEQoK5l2FXRRt3mWBn7jkZ3bvYU5YbPKwL8
	KLRftcq/PpcGSCyCMYtdFiJWKR/smDpx/+wGY62Gu3Mh274KKV0gEtpQHBamV+6CCaP/XuaUZc4
	R9A+xWXmpQODUWW+kGcbhT8MDZKJ++U2xdYtE7s0Fgwcb54Cy3Z1xE8eeSYzHeD2ot23vjLoi36
	QGo6N8qXmAG2mSu3Kor28pZxPxuSH4x5rXoNnXGRnuhG8/eZ9y7Cav4/j3KHkbdmOmopy7cOr2r
	ULk0ln2w15fLEv4axCFgUPpi1+ispkW+vHJAGCVeQUq33IoAUfheCXC1xtXBJUYyTo81DjYQiA4
	4hjhneIq+YhnF1/6OAKOd6UHGz9mRm1PNQvRKX4Oau1czF6q3RGZq9zuuXcPvgYbbCHGgOFsy+k
	wj0GeH/aCOpLcuF9NfHLha12oR/H6y16zqw+rGae076DGQmNyFZ+J/aWg==
Received: from localhost.localdomain (77.117.237.12.wireless.dyn.drei.com [77.117.237.12])
	by dd10932.kasserver.com (Postfix) with ESMTPA id C0DF57802207;
	Wed, 30 Dec 2026 18:47:07 +0100 (CET)
From: Filip Schauer <filip@mg6.at>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Filip Schauer <filip@mg6.at>
Subject: [PATCH] USB: cdc-acm: add NO_NOTIFICATION_EP quirk for NoronDX touch panel
Date: Wed, 30 Dec 2026 18:46:45 +0100
Message-ID: <20261230174645.864540-1-filip@mg6.at>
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
X-Spamd-Bar: /

The touch panel interface of the NoronDX arcade controller (USB ID
2e3c:5767) is a CDC ACM function whose control interface has no
notification endpoint. Its ACM functional descriptor nevertheless
advertises SET_LINE_CODING and SET_CONTROL_LINE_STATE support
(bmCapabilities 0x02), and the device works with usbser.sys on Windows,
which sets DTR and RTS through the default control endpoint.

acm_probe rejects the device with -EINVAL because of the missing
endpoint, so on Linux only the usbserial_generic driver can be bound to
it, which cannot set DTR and RTS.

Add a NO_NOTIFICATION_EP quirk that lets acm_probe accept a control
interface without endpoints. Without a notification endpoint, the
notification URB and its buffer are neither allocated nor submitted.
Line coding and control line state requests use the default control
endpoint as before.

Signed-off-by: Filip Schauer <filip@mg6.at>
---

Tested with the device passed through to a VM running this patch on top of
current master (commit f69035c81d74), with KASAN and lockdep enabled: the
device binds as ttyACM0, setting and clearing DTR and RTS succeeds, touch
data is received, and unplugging and replugging the device while the port
is open works without warnings.
Without the patch, the kernel rejects the device with -EINVAL and no
ttyACM device is created:
cdc_acm 2-1:1.0: probe with driver cdc_acm failed with error -22

 drivers/usb/class/cdc-acm.c | 70 ++++++++++++++++++++++++-------------
 drivers/usb/class/cdc-acm.h |  1 +
 2 files changed, 46 insertions(+), 25 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 86e43d322..75f1d3d42 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -160,6 +160,16 @@ static inline int acm_set_control(struct acm *acm, int control)
 #define acm_send_break(acm, ms) \
 	acm_ctrl_msg(acm, USB_CDC_REQ_SEND_BREAK, ms, NULL, 0)
 
+/* devices without a notification endpoint have no control URB */
+static int acm_submit_ctrl_urb(struct acm *acm, gfp_t mem_flags)
+{
+	if (!acm->ctrlurb)
+		return 0;
+
+	acm->ctrlurb->dev = acm->dev;
+	return usb_submit_urb(acm->ctrlurb, mem_flags);
+}
+
 static void acm_poison_urbs(struct acm *acm)
 {
 	int i;
@@ -728,8 +738,7 @@ static int acm_port_activate(struct tty_port *port, struct tty_struct *tty)
 	acm->control->needs_remote_wakeup = 1;
 
 	if (!(acm->quirks & ALWAYS_POLL_CTRL)) {
-		acm->ctrlurb->dev = acm->dev;
-		retval = usb_submit_urb(acm->ctrlurb, GFP_KERNEL);
+		retval = acm_submit_ctrl_urb(acm, GFP_KERNEL);
 		if (retval) {
 			dev_err(&acm->control->dev,
 				"%s - usb_submit_urb(ctrl irq) failed\n", __func__);
@@ -812,8 +821,7 @@ static void acm_port_shutdown(struct tty_port *port)
 	acm_unpoison_urbs(acm);
 
 	if (acm->quirks & ALWAYS_POLL_CTRL) {
-		acm->ctrlurb->dev = acm->dev;
-		if (usb_submit_urb(acm->ctrlurb, GFP_KERNEL))
+		if (acm_submit_ctrl_urb(acm, GFP_KERNEL))
 			dev_dbg(&acm->control->dev,
 				"ctrl polling restart failed after port close\n");
 		/* port_shutdown() cleared DTR/RTS; restore them */
@@ -1377,11 +1385,13 @@ static int acm_probe(struct usb_interface *intf,
 	if (!combined_interfaces && intf != control_interface)
 		return -ENODEV;
 
-	if (data_interface->cur_altsetting->desc.bNumEndpoints < 2 ||
-	    control_interface->cur_altsetting->desc.bNumEndpoints == 0)
+	if (data_interface->cur_altsetting->desc.bNumEndpoints < 2)
 		return -EINVAL;
 
-	epctrl = &control_interface->cur_altsetting->endpoint[0].desc;
+	if (control_interface->cur_altsetting->desc.bNumEndpoints)
+		epctrl = &control_interface->cur_altsetting->endpoint[0].desc;
+	else if (!(quirks & NO_NOTIFICATION_EP))
+		return -EINVAL;
 	epread = &data_interface->cur_altsetting->endpoint[0].desc;
 	epwrite = &data_interface->cur_altsetting->endpoint[1].desc;
 
@@ -1403,7 +1413,7 @@ static int acm_probe(struct usb_interface *intf,
 	tty_port_init(&acm->port);
 	acm->port.ops = &acm_port_ops;
 
-	ctrlsize = usb_endpoint_maxp(epctrl);
+	ctrlsize = epctrl ? usb_endpoint_maxp(epctrl) : 0;
 	readsize = usb_endpoint_maxp(epread) *
 				(quirks == SINGLE_RX_URB ? 1 : 2);
 	acm->combined_interfaces = combined_interfaces;
@@ -1448,17 +1458,22 @@ static int acm_probe(struct usb_interface *intf,
 	init_usb_anchor(&acm->delayed);
 	acm->quirks = quirks;
 
-	buf = usb_alloc_coherent(usb_dev, ctrlsize, GFP_KERNEL, &acm->ctrl_dma);
-	if (!buf)
-		goto err_put_port;
-	acm->ctrl_buffer = buf;
+	if (epctrl) {
+		buf = usb_alloc_coherent(usb_dev, ctrlsize, GFP_KERNEL,
+					 &acm->ctrl_dma);
+		if (!buf)
+			goto err_put_port;
+		acm->ctrl_buffer = buf;
+	}
 
 	if (acm_write_buffers_alloc(acm) < 0)
 		goto err_free_ctrl_buffer;
 
-	acm->ctrlurb = usb_alloc_urb(0, GFP_KERNEL);
-	if (!acm->ctrlurb)
-		goto err_free_write_buffers;
+	if (epctrl) {
+		acm->ctrlurb = usb_alloc_urb(0, GFP_KERNEL);
+		if (!acm->ctrlurb)
+			goto err_free_write_buffers;
+	}
 
 	for (i = 0; i < num_rx_buf; i++) {
 		struct acm_rb *rb = &(acm->read_buffers[i]);
@@ -1547,13 +1562,15 @@ static int acm_probe(struct usb_interface *intf,
 	}
 
 skip_countries:
-	usb_fill_int_urb(acm->ctrlurb, usb_dev,
-			 usb_rcvintpipe(usb_dev, epctrl->bEndpointAddress),
-			 acm->ctrl_buffer, ctrlsize, acm_ctrl_irq, acm,
-			 /* works around buggy devices */
-			 epctrl->bInterval ? epctrl->bInterval : 16);
-	acm->ctrlurb->transfer_flags |= URB_NO_TRANSFER_DMA_MAP;
-	acm->ctrlurb->transfer_dma = acm->ctrl_dma;
+	if (epctrl) {
+		usb_fill_int_urb(acm->ctrlurb, usb_dev,
+				 usb_rcvintpipe(usb_dev, epctrl->bEndpointAddress),
+				 acm->ctrl_buffer, ctrlsize, acm_ctrl_irq, acm,
+				 /* works around buggy devices */
+				 epctrl->bInterval ? epctrl->bInterval : 16);
+		acm->ctrlurb->transfer_flags |= URB_NO_TRANSFER_DMA_MAP;
+		acm->ctrlurb->transfer_dma = acm->ctrl_dma;
+	}
 	acm->notification_buffer = NULL;
 	acm->nb_index = 0;
 	acm->nb_size = 0;
@@ -1587,8 +1604,7 @@ static int acm_probe(struct usb_interface *intf,
 	dev_info(&intf->dev, "ttyACM%d: USB ACM device\n", minor);
 
 	if (acm->quirks & ALWAYS_POLL_CTRL) {
-		acm->ctrlurb->dev = acm->dev;
-		if (usb_submit_urb(acm->ctrlurb, GFP_KERNEL))
+		if (acm_submit_ctrl_urb(acm, GFP_KERNEL))
 			dev_warn(&intf->dev,
 				 "failed to start persistent ctrl polling\n");
 		if (acm_submit_read_urbs(acm, GFP_KERNEL))
@@ -1723,7 +1739,7 @@ static int acm_resume(struct usb_interface *intf)
 	acm_unpoison_urbs(acm);
 
 	if (tty_port_initialized(&acm->port) || (acm->quirks & ALWAYS_POLL_CTRL)) {
-		rv = usb_submit_urb(acm->ctrlurb, GFP_ATOMIC);
+		rv = acm_submit_ctrl_urb(acm, GFP_ATOMIC);
 
 		for (;;) {
 			urb = usb_get_from_anchor(&acm->delayed);
@@ -2121,6 +2137,10 @@ static const struct usb_device_id acm_ids[] = {
 	{ USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
 	  .driver_info = VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
 
+	/* NoronDX arcade controller touch panel, no notification endpoint */
+	{ USB_DEVICE_INTERFACE_CLASS(0x2e3c, 0x5767, USB_CLASS_COMM),
+	  .driver_info = NO_NOTIFICATION_EP },
+
 	/* control interfaces without any protocol set */
 	{ USB_INTERFACE_INFO(USB_CLASS_COMM, USB_CDC_SUBCLASS_ACM,
 		USB_CDC_PROTO_NONE) },
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60eb..8f8b3357f 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -116,3 +116,4 @@ struct acm {
 #define NO_UNION_12			BIT(9)
 #define VENDOR_CLASS_DATA_IFACE		BIT(10)  /* data interface uses vendor-specific class */
 #define ALWAYS_POLL_CTRL		BIT(11) /* keep ctrl URB active even without an open TTY */
+#define NO_NOTIFICATION_EP		BIT(12) /* control interface has no notification endpoint */

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.56.1

