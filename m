Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745993;
	b=xNq0TX6IKRij8XOhNR467wbSWinQL3AaYFNgY+b2YHY0eUKhJqDOuKmC0ysh1Ntd6gP9
	 nArB/C4sQQxZsjNcKHJ8yJktsCDQMygQ00p7hnJhWlzlVcQobOmbtZgnpLlMSNN6oGMXx
	 asOAbF2xkad5goRiJF2QAdbu7BoSRMGC6A/0877ri6Y4ywP/lCjJURYOQCJ0DTD2ctUah
	 esD3WFiBpwPSC+8CLeLHD0VhprmtX5lKtFef66RLB6NnrnaHYNIeMdwqqLexzGwQWrb/Q
	 loQQRiAMl85gQGt8RLM4uGBzGxaJYNN5727ut/2w8yP9obMqrob3HOJmLfYdYN8Fehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
	b=n2BlW87QPpRv+fx+xjNUC+d0v2ROTPXDOUgFF8qmslhKATg9BlttgF/SkrXO6jcFrVJy
	 JqO4JCZiJkd5vZ/LfDVlGnFpsLkCgJ9lNzre3HJW9ZohWut0lxJhBFdybUt/DCHwbb6JP
	 41LeXEzH+xrZCiaSjy5CiDLollWhE8AHjDelRRulXNXTqYw5sQa4BT1wbTP96t1bXuUb2
	 fGB1iocPygOvSQ5L+0RRieTkGtT+Y+iwOoVPMFiw09zCaWzvN0dp8ENqujvZJ3KfsxLMx
	 AUYUFgrboG911T8cjjdtzxgLEpHW73G6iLPP/XQbRWMwOwXrLViCRoE88vvDrZASjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuWrWgUm;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B4606A33F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuWrWgUm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so33865295e9.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745991; x=1797350791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=IuWrWgUmCJP5xLHAES6QhJ0pMLnNyckH4S2E7BfQLUOFfcN3ZL8f/OxmP+NrbaEM5G
         SHZc2RmZf5tD/Bw9l+XLTF/3jKczotpulrUgazEzomXuu3oWT7g1p734CuiVifC+pq9M
         Hx2bX+9CQKnn+aqGj4iQJieyHqdS0mu8FUPQViuMLDPKW6MmXm7Gi8AKVFlryzFC//T8
         rGDcnc5LDxXUi/rqgdaPo96TjlYsvVX06ojU/0BHsFlSwFxZ6VRG/WS1gtnzMYHLAL57
         ESELcj5g7fJAHyDZOPPEHRlj409vTpvAA/3len9wM7lxKO0nZIH9YJuIl8UQhYG4TOjn
         QUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745991; x=1797350791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjQyFkqqBXEEUWUZ1wOgwpPZeBdzh/gAOoTd/4jN/V4=;
        b=H7X6tEquzfyUrlMzDrKLYLuJwzLdQIXuLlVBhvBElWf6SrSHLpPHQ9T7UyOadrhYYe
         vVtVDutmD5YjISmbpV80qGwcwQKWdBsuKb/e+5oCdf+Z8IXYFpVvFWBcmD5t8ItxdTfC
         +1uwZbyZnmhGNoGI+c8iKdhfh+OSDGjZ8YnVJ8L5hJkxxbGoQ7sv9O1Fz2ZDweylukMs
         599WH2iHt/k5oaJko6ztV8U9opPB3xrEy2kij33qxBhpUaPsMVmT3/XsrALQzi8pAEXA
         as3WzPMrt3PMZwr7Q6jJ0o06uVeG189J6LEcqJp5bBOlFYJ7ggI3VxR6iyipDxhl/Kqy
         yw2A==
X-Forwarded-Encrypted: i=1; AL+hErGAeUB/xFrAvjX5y0SUju8N4vSXJ0Q4qS0eNzhjoPEvK/2fsMT6ohgoCxWTcwbJsDZ6PGkjTpBimo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2lId8UYG61VzpEDBUVF6U9VdxpPxNg9bkIdbkFC+Hm7wWxEZS
	x4QTMJgHHalRU3y/mgCZk/rXH5PKjJ0d7g/y8AyPpWOH+tjJxBj48WPW
X-Gm-Gg: AZFdTZe/Bvbf5MqKpzvbwItH9zeDNM4NiTn/IJJIXNHWI+7EABCPlETek3mVGjUXuL2
	MyYLo9GSgEcAQxhftxAdNNDdjvXM2I0QzRHzIgSEIozRLZnvpe3pC+XqI6e7EWDOWWjpmXTwzG4
	85nJ/gVsIOao5YzfggNkcQRESxWoGiFYorWqI84RMsN4fvArtQgSO+x+4A6MF2WaNYcb+IIxblJ
	r61oVU2S8hkZzT1fJyB3aog10z/ZBseQHnC7O59LzmWOGY0clHmS+Q8L+vsAf4y3pcEcVTjM8Ac
	jSB7V/Ey0bEHdxP4cokiU0R3H7IVfOly7c8S7bXIyJideWBbK+Q7nmJmsEwcdQsJd+VhCV3ag5T
	LXYTU1idCpB0v/BqBFQru9U+kmxndYUDOohZXPs5IcaDj/h8aBDOMoo37MDNdWQzhn3IBnH9eWz
	LQSXHG/iFmoYFhGxBXISxtjkWguJLY8+cbfXjIGECZbKj3B2GEJ+HrlfRZxf+6hOfsSQciT7lhY
	/SoAgl1kxFWqP5a3MRgTq3p72LZr0OnWKDgmZan8FkChe91w7eBzdGTGyGDE3ibWwb1W1m1bGlK
	+v1t9L2/UPw3TMb75CV8l0381Sg8OIi2PLzF52RntJxRc2L6CLXmGyGsj/cAymUvXVpm/LKJJ6V
	/NjTGNbLg0jCB3C5SgRWRIK8jgtht619ScAgWO/E2GqiDd0YX0W8ieHHZNj3wIyLWxgv9TB/rDm
	hXdNcePmsDBLNQH1/kbXAzI8rEPjJ9tjNTlBk89mk=
X-Received: by 2002:a05:600c:314:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0aa231damr27821025e9.3.1796745991180;
        Tue, 08 Dec 2026 08:06:31 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:30 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 3/5] USB: serial: kill and poison the read urbs together
Date: Tue,  8 Dec 2026 17:06:24 +0100
Message-ID: <20261208160626.17200-4-ms1qaz@gmail.com>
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

The read urbs are killed one at a time when a port is closed, and
poisoned one at a time when the device is suspended or disconnected.
usb_kill_urb() and usb_poison_urb() wait for the host controller to
give back each urb before the next one is cancelled. That hardly
matters with two read urbs, but the following patches let drivers use
up to 32.

Use usb_kill_urbs() and usb_poison_urbs() so that the read urbs are
given back together. usb_serial_generic_submit_read_urb() does not log
the -EPERM returned for a blocked urb.

Time in ms for a CH340 with the default two read urbs and with 32 (the
last patch of this series) stopped one at a time and together, median
and maximum. Close is the time spent in usb_serial_generic_close() over
60 closes on xHCI and 30 or 60 on OHCI, idle or while receiving
continuously at 921600 baud, and suspend that of usb_dev_suspend() for
the device over 10 suspends (s2idle) while receiving:

                         2 urbs        32, one by one  32, together
  close, xHCI (Intel)    0.42  0.63    4.9   7.2       1.2   2.4
  close, receiving       0.22  2.0     2.6   5.8       0.50  1.5
  close, OHCI (A20)      2.0   2.0     32    32        1.1   1.2
  close, receiving       1.9   1.9     32    34        1.1   1.1
  suspend, xHCI          0.19  0.49    3.5   4.3       0.25  0.51

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/generic.c    | 6 ++----
 drivers/usb/serial/usb-serial.c | 3 +--
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/serial/generic.c b/drivers/usb/serial/generic.c
index ba78635b0..2fe6131ae 100644
--- a/drivers/usb/serial/generic.c
+++ b/drivers/usb/serial/generic.c
@@ -127,10 +127,8 @@ void usb_serial_generic_close(struct usb_serial_port *port)
 		kfifo_reset_out(&port->write_fifo);
 		spin_unlock_irqrestore(&port->lock, flags);
 	}
-	if (port->bulk_in_size) {
-		for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-			usb_kill_urb(port->read_urbs[i]);
-	}
+	if (port->bulk_in_size)
+		usb_kill_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 }
 EXPORT_SYMBOL_GPL(usb_serial_generic_close);
 
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f0..60da5fc83 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -687,8 +687,7 @@ static void usb_serial_port_poison_urbs(struct usb_serial_port *port)
 {
 	int i;
 
-	for (i = 0; i < ARRAY_SIZE(port->read_urbs); ++i)
-		usb_poison_urb(port->read_urbs[i]);
+	usb_poison_urbs(port->read_urbs, ARRAY_SIZE(port->read_urbs));
 	for (i = 0; i < ARRAY_SIZE(port->write_urbs); ++i)
 		usb_poison_urb(port->write_urbs[i]);
 
-- 
2.54.0 (Apple Git-157)

