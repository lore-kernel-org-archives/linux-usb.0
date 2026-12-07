Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636339;
	b=CgFXEwMk3XRV4L8krs2k3aIzmKxgQBYcpqLv4FeuYLADoYgBrsChM8OQW6jYz12zwZbs
	 At6s7LRCWPPKGKdAujfHZvVrYXmzLey84+Vu04eXPojCI/irf/U1l3mtQwCe7s/1HkSKq
	 pDyY540o8BQDHQA8+E+x4rL0Pw8KVQ8A+M8LaBAxy49VGQ6WOgS71cyky+2OX2GadbmQU
	 ndbfvZ5Soof0z0F+fC+2+qDFTnhw8mJ+G9a0FgT+7R4hCkYZhJHRskGDqnXFqyPV6RVks
	 kZcIzGHWEnYJB4Ve00YsZ7w4/YVuv6ImZ9S7bMmWrA1hyyCkCdMHcXfrckN5D4p4V9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X0sxWcQyFhucT8jCvANficMSAw0cKlzPrff7I/EwPbo=;
	b=DEczP8+uSzFIqzBTSfboWvC7+v4ZKQV2I36/ELFUA4DAaz8HkPa+iIHAQ9TemLDHrCDN
	 iYVEYUJmUjukEGaxIWHnatRQEGb+XUhROY1vFXWZ2ctgYybmGSfsdPIPLsuoZOV328nsH
	 2yIjZpGwz3eyUHR+wgVmCHF5C2NjEkENp4cGJIYNsNVlUKE4ciANgp14Hzsw67B2s5Jcu
	 FNgnnwEYVJb2q/QJWbrdkoIyY/qycK1wOi53HszX+HcbujoNpw3kd5DgSNC1L/fV2wyKw
	 FbCoRfl86xGsUAkaq5+hkCqBD7JqXTXjVC0qDvuGfmrLvOnSzWJQ/rOe+IAgLz2+ksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IoMRP3c0;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E77606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 09:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IoMRP3c0
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so22797455ad.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636338; x=1797241138; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0sxWcQyFhucT8jCvANficMSAw0cKlzPrff7I/EwPbo=;
        b=IoMRP3c06cImH3f0S+xs3gQGhsCs7Zl3nVipgX6LgEkab4cz3dmWct2Q1TT9iFjrL0
         UR/7blMimZ6qZfIbIVPcWDe+xeh7f1nmJOokq+AU6ScRGAI1jXhc0zQo75yaLTl9JMiz
         YBEjYMRA4Cs5sVuJsVAJzjk/FP0Cj5SgH1rpLIEWSCL/vtOGxbjzd8ra194sVppolGPB
         glObO1q+FX9t2jRDF7x8ym/0qRvCX5eKcYbqXsbR5dHHO5EBg2L8DF4V9kElHuL+09KB
         2gTr0gjXs2mPgZFCGBCL1q0sNqi0QY6QendCvV24nlM6PKjdWWMTHSJeM6zdXg7GRQ2W
         zBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636338; x=1797241138;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0sxWcQyFhucT8jCvANficMSAw0cKlzPrff7I/EwPbo=;
        b=G7eTXQSlwtX4GU3+UNUMSvJjQHvbvNu4uZmfCFcnKeeGlSeSlzooCmKRPoWHRi7j7c
         fO0i32J3J6E62xDalilXJyEGadTsR4AB7B/NPUCCM+o15shQbTMbFNFkk2iahfvZnUcs
         mvp4KoKmwyD8ocaQZxGgzUwexc1P7M4Yirc3WOa3pEVTl2bQF3SCiotMlOA2r+flpQB8
         oJgNzr5r1vBRJ1FQiINgqML4p3niMmGAIwkdPnu327UtHHkCpFCVOd2cNP/ESpOOaTXT
         iUMYl84LuvgX4sDj15UPFzDrumOkSIDlTrjfd9F6L9PuDLXDqEcOhNrP7+nhCPCE2UUh
         OwlQ==
X-Forwarded-Encrypted: i=1; AL+hErEtSGl/d6npZZEkICSuaUrAotTwQ3uuTF8k86/as/V8oBXmjH4a6YwzJLUycSxisabo7YTpqtOTuIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK/AqXIzzcbyMsH2pgDGoP8pCW7WyXoZSfrJrBXsxfTvh0ZJZg
	NCzB7XIb8ueLClFMqImSnGSaNUp7JSECnmn+3DWnZSbnwkOdkzpwUJo=
X-Gm-Gg: AZFdTZfOLXIuLgjPXVDp5t+yevD5nhIlLhbjzDQqW/ETnCXI/uQJJWHDDypXFQ9CwmB
	5QT1HTgG9XHToP4elksUQzuyx6U+7TQCSY5gQnBAhd6h0yLKbGbB8XD50hOKBmTuaMxZx09X6Oy
	4tohLxKfZcnAN/ikFGNusGnxTudZHYq40J4VcTwwQr+2SspAgPRnRfqHAsAHnI5lE67KjidSR+9
	5A9c0uEMxU/7H2+0dhOXv1o71GEBwfCG5P5yz5tV5ZD21ux7LXb43sa47TDEvqnAAMp1hQ2hK+q
	+jD2sqKeejmh4Q+Q8CnJo01W6Y2LU+p7O6f5Yxf2gGTTZmNX9LCftUKLRE0/ImIvQXAM+f7ZpUB
	Cf1fmoSXLVS6BjCGf/Rgz7W80AeKJpNhemwJeajk8Rsnz5+KAI2G90d/aEMuit8w4KJDF+dVUTp
	rGbZj+oG2vYbW+sY1UijPpbkZ93FkZeh8Y1gB3/ONQvyIgXa80aA+42kdYH+Gm1B7PYXVp6+Q0V
	5iZhSSotQIr9GgNOl97gUgIdMOlCSCB3292x/VB3r32XG9eZlYzin2sSR4WHGYWTIPJ0gsIH2eP
	RW8V1WlG/BEaydplHwh0X1d3j/4tfSoFalevJPGfN4Gt16nD7lEBYMja36/mfmy/GtNRZOnh2wd
	MzMh2phEArAYK59QnL27HQyptgGA=
X-Received: by 2002:a17:902:f650:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f1ba16a284mr93369555ad.27.1796636338451;
        Mon, 07 Dec 2026 01:38:58 -0800 (PST)
Received: from [127.0.0.1] (ec2-35-94-41-109.us-west-2.compute.amazonaws.com. [35.94.41.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793fe6dsm47556845ad.44.2026.12.07.01.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:38:58 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: nkapron@google.com
Cc: gregkh@linuxfoundation.org,linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: f_printer: take dev->lock around the soft reset
 list rewiring
Date: Mon, 07 Dec 2026 11:38:57 +0200
Message-ID: <179663633779.1169.4044301468421337171@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

printer_soft_reset() re-links every request list without taking dev->lock,
while every other path that touches those lists holds it: rx_complete(),
tx_complete(), printer_read(), printer_write() and printer_poll(). The reset
runs from printer_func_setup() in the control request context.

printer_write() links a request onto tx_reqs_active under the lock, drops the
lock, and only then calls usb_ep_queue(). A SOFT_RESET that arrives in that
window drains the request back to tx_reqs, so the write queues a request that is
simultaneously on the free list and in flight. The same shape exists on the RX
side through current_rx_req and rx_reqs_active, and rx_complete() can be running
against the same list at the same time.

A host sending the standard IEEE 1284.4 SOFT_RESET class request while the
gadget's userspace writes to /dev/g_printer0 reaches it. With CONFIG_DEBUG_LIST
the kernel reports list_add corruption in printer_write() and list_del
corruption in the usb_ep_disable() called from printer_func_setup(), and the
guest eventually wedges.

Take dev->lock with irqsave around the current_rx_req handling and the three
draining loops. usb_ep_disable() and usb_ep_enable() stay outside the lock
because they call back into rx_complete() and tx_complete(), which take the same
lock.

This is a separate defect from the wrong-list read fixed by b1b2382b2df4
("usb: gadget: f_printer: use the active RX list in soft reset"). That one was a
wrong pointer in the second draining loop; this one is the missing lock, and it
is still there with that fix applied.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---
 drivers/usb/gadget/function/f_printer.c | 5 +++++
 1 file changed, 5 insertions(+)

A reproducer exists for this: a KASAN and DEBUG_LIST kernel with dummy_hcd, a
host sending SOFT_RESET while the gadget's userspace writes to /dev/g_printer0.
I can send it separately if it would help; it is left out of this mail to keep
the submission readable.

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -918,12 +918,15 @@ static int set_interface(struct printer_dev *dev, unsigned number)
 static void printer_soft_reset(struct printer_dev *dev)
 {
 	struct usb_request	*req;
+	unsigned long		flags;
 
 	if (usb_ep_disable(dev->in_ep))
 		DBG(dev, "Failed to disable USB in_ep\n");
 	if (usb_ep_disable(dev->out_ep))
 		DBG(dev, "Failed to disable USB out_ep\n");
 
+	spin_lock_irqsave(&dev->lock, flags);
+
 	if (dev->current_rx_req != NULL) {
 		list_add(&dev->current_rx_req->list, &dev->rx_reqs);
 		dev->current_rx_req = NULL;
@@ -953,6 +956,8 @@ static void printer_soft_reset(struct printer_dev *dev)
 		list_add(&req->list, &dev->tx_reqs);
 	}
 
+	spin_unlock_irqrestore(&dev->lock, flags);
+
 	if (usb_ep_enable(dev->in_ep))
 		DBG(dev, "Failed to enable USB in_ep\n");
 	if (usb_ep_enable(dev->out_ep))
-- 
2.43.0
