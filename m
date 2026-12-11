Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006839;
	b=CJMVvb0BT88Vm+t8imlhfokMmdgRtsq+jL2Xni8CkfyN/aaxeRCgI7KKffO4+VnkwCAn
	 nm1mP5TJrvJAShNfEe+SZlZGSQxTnRqk+olhjDC08+D2UeVK/e39F+vsNQ0kkfY5lhfBU
	 odGn63KDOZk5dyu7waIuWbBEOcNV3mrTBgRp3kQusGgPcYwO9UinHQ/eiq6aHQE07O5a/
	 2aOzSwv8d6GXnul0xr50kIn7AFYzMM8cKh1DsE3QE1aWSlZ/SfsP7rQ/jqWz6Z5qk8P8y
	 il5KagxREkaIjHJTyAv2XnMjNs4w3VgHX29kWqRwg8v7DXSaDCejp3LS4hIReTE2zzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
	b=K1yuFz+ASHJnR+rgrGhQ3EAxgzKBXE4zbJG2dC6UzZxp3QV3+0Cr092kQ8fccTmLFA5b
	 gMrF1sZTbFBQbT6uA0m8RK011egOir15TIMy4tkscqQu8EeUA1Nxw5sMNlbY/tZvDtdRg
	 /uvDkOdnNjg9t/SlipwfAAfqMc3o/RgZJoNlxp6aYR/eV3vYFhK8oePHgOWWT0abkNSM0
	 95bjBf6Z+/K/A5baHsXhu2Tv4U36AVVOyjIhMTD+5bW0jK+zeS1nyNMLaK+ChLvYE/Zt7
	 6s7so6R9XlFNt21QgP4ZMNx7gFjNQ6jtZ/C5mQCq+LgGovT7tAFvv6jvYZghLAx725Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJzhlYVO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF40606A6A8
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF40606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJzhlYVO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8862985e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006837; x=1797611637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=EJzhlYVOXgIYjKreXTbze3Zt2ztafom27BWcu7Y8GuaF2ea45S7jkCOVQbBd0CzByE
         9ivE2ZrEttXG3H0K5I7jxNT/cs29ZVuZUTk7nSGOg1Z/ywEXGuznKq1sGeoTMx63/0GY
         kti7sw4k62PzMHCD5op0SB4DZBFHVqpfZ2WLEH46BVCHl5GWAAngyxBfwHaETbOfaGQX
         nSvIW3mhB9cACRQMWL4pGWSk4TvkEX9jkcGrxBKAjC5x3r8VZxcCUPzUPUuHFLYLEi5+
         SPly6kNO4K5fCuOoHCgZCn3m7U0TYslArzsYlEQRVjCf1An8cCzOBAoaCLnG3lEo7mgo
         F/MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006837; x=1797611637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=XmvqTzFfiYmGiRy85uqxB2bCnFCYBud4n4lqgNDR1EQMw00WAl0Fb+9N01bUQ31hj8
         PiSmBirwg39BQrqaJUx+Hn5EBGsytbySKRcKbzCh1dn1Fo8ihh/pcggNa+F2JT2MoGKE
         r2BEsgOWmDzjnuqxR5cmMly3Xqyr5xaLpSzDyx50b97AEGUmQ4zpRGTJUyQXrCn/OWPn
         nt15cUwKE7TaCukt4lhbRVNxo3AKvAZYQR8WJ4j5OYJGDeaKDIHzPquaCaixY5Tt6t7z
         YzbhxGwL2P+QV0UgXDekfRGnAg3qXFffsH8xDV4kA2DuOMzWBXpZLgvngPuiD5r9ulxg
         2x7Q==
X-Forwarded-Encrypted: i=1; AL+hErE6a+MmVETQurBXe2t57SgRRnnHG4Ok75CjYfKpSt7YA8kiBKMrUsQdRCboGfGuFfoJY/P33ven21w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/397/fER54lSgQ1+nKJVeEGuMRTZMwXutinImcaILspuooKUMd
	BO6qRTlxLuswWPvytWMseSZE382pxzmDkY/PBHc1Y9zdPOm4sCcgrYsBwGWBtec/PU8=
X-Gm-Gg: AZFdTZf6ZGCU/4s6eDalxFHX1beBKpZRGvxCXSKeQXjSEOjwInaSipPM0QomAVPIVno
	aFRse25G52HP8lgq5R0U0l39Fhc+gR26Bi+BPoOjOPNMpSWeQKSjo0TYeN3DIdv2b51o7C9GHcY
	IZ2t2gAQYwNsbEL8Kh19W9ycGpVztuyz4ocHoCgOo/fmqqmxmjYJTI8JotmHHILgzpbFH0LKodI
	+6szotrtGXM5SaagwScQE30Gj3y2qWfqLFn2R3Gf/FkV5Z8lCmiDb1kvk8FbU32wmhkHhZmID0e
	vKaCa0cOIjKHv12Qzqhve56snx8Zsk6wFYbx35hRgzRSnIwGKt9V/mzAXj03kTzDkhxc9oSZPJ0
	UiOlmUEzS58yRkWVdmDl6n9PLV0rcC8TEIt4KrFm6tjj4CLFUoQHAQt1rU4aW7zLNjpsa1t55jZ
	6E29xu/yLik/DR+V2jT5c9F4aSmEvSRXLN6gyUoWeMLqPoGYOeB5hFrYY0+yv74wpsJDUwfPEAM
	RE7MwWrHt1znYkydqRm7qVsXbHb+Ya6h/Fz9eTfDmewgprHBJDhJ8mmJOE0tQ62hp9UgKi1hdgu
	ozAuEJVGsz4sERlp7MioNXU9hiw7OQ2EoLfaMG9KfNe7XBy0kkMoDcc2axte/dvUWgAoIOd4ZaC
	vGSvLLVguIMM9iLXz+uiiyW7KPjQGg21+OsV6h+bSxoRZlUTCb6FCML+GdzVu3jqUawn4tkF795
	6hpir2sTQb3vxgeu4/gZTRn5LW/wn4EmniVBSV+qU=
X-Received: by 2002:a05:600c:1d88:b0:4bc:3129:2508 with SMTP id 5b1f17b1804b1-4bc312925afmr3889215e9.6.1797006837084;
        Fri, 11 Dec 2026 08:33:57 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:56 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 3/6] USB: cdc-acm: poison the read urbs together
Date: Fri, 11 Dec 2026 17:33:48 +0100
Message-ID: <20261211163351.63686-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

The 16 read urbs are poisoned one at a time when the port is closed
and when the device is suspended or disconnected, and each
usb_poison_urb() waits for the host controller to give the urb back.

Use usb_poison_urbs() so that the read urbs are given back together.
acm_submit_read_urb() does not log the -EPERM returned for a blocked
urb.

Time in ms spent in acm_poison_urbs() when closing the port of an
ESP32-C3's USB-Serial/JTAG (60 closes), and in usb_dev_suspend() for
the device during s2idle with the port open (10 suspends before, 20
after), median and maximum:

                         before        after
  close, xHCI (Intel)    1.6   2.5     0.37  0.45
  close, OHCI (A20)      17.0  17.9    2.0   2.1
  suspend, xHCI          1.5   3.1     0.25  0.42

On OHCI each urb waits for a 1 ms frame; what is left after the change
is the control urb and the read urbs given back together.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 666969ffd..f076de825 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -155,8 +155,7 @@ static void acm_poison_urbs(struct acm *acm)
 	usb_poison_urb(acm->ctrlurb);
 	for (i = 0; i < ACM_NW; i++)
 		usb_poison_urb(acm->wb[i].urb);
-	for (i = 0; i < acm->rx_buflimit; i++)
-		usb_poison_urb(acm->read_urbs[i]);
+	usb_poison_urbs(acm->read_urbs, acm->rx_buflimit);
 }
 
 static void acm_unpoison_urbs(struct acm *acm)
-- 
2.54.0 (Apple Git-157)

