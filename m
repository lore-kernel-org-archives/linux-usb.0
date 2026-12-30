Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646934;
	b=fWlTX7Hi6m0Ypvi8drqSMrw4RQ5qpaRF8wE3n+q4Ji37asJvDfNFRaG6Iy4j5KkkiATJ
	 nbQzPxRwqiyzNyI4JIFqzx1JzPGdQEDrwnaFgifg8Ulohpzo9nJD++bC7bF8OUcphqvfN
	 G/pnBEbGKhYEoHWusNA0VZ8+XLOocOxWIfQCdhhquV4QUoUxet09Jbzo2TsJta5eRdunJ
	 bn8AKZs2/AKGHkTrL5S/kbonqhkAp56gsmoCe+jDaMqULWax5h35D+vIL7j2vGIHEhnhK
	 1Hfwx9rRyh1wmzLGTW25ebSrMqWpy+SjvGmyYX1BbLpx6boGpJ+f9ydCsfHmSgd+sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=okmisdwR29UMlUr2CqN6HClmszvoRnpdwRpsvUgSoWA=;
	b=NDjaFeRKJ5pJMNAeyO8xEB5r/WWXwxzlfjkMgMJ1x/GdqazZ33D+xaWlNjFyxDuK1N9G
	 u4+Co3qFbOpXuJyzeTh3u85zAJeeBHXETnIXDgEHFOHvOz08QtS5Clt71wLTg0820byKC
	 bP6pjVCqsSZlUdTD75PLzAoT70aL6U+YV8IPx2E4u33e1j14PW/ohvS/hrbZ1gWiUjlm9
	 LW/5XsBFgrX3OehpCv3Mk3yvBNyxZKU3xItIsChc9yZXKJkLi1sn3LDw9BCOW9UMkhleG
	 ZmIqXq2WIP9gFut54zsqI/WLaNTGDrTj6j48XeCOSx5qmoEt5fdZCfDWLLSWYiiq/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZwcCTYNM;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A3F606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZwcCTYNM
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7726a6457so34537545ad.2
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646933; x=1799251733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=okmisdwR29UMlUr2CqN6HClmszvoRnpdwRpsvUgSoWA=;
        b=ZwcCTYNMRdgQiGCF4uqJI6okLcBZqCntiG3ihaKclhYIt0JEu0xrEc87d6Kjn9Yd0w
         PalzOBuoN7uucX8L1beEAVfhMTKdw5JgiCU3KamnXuKSoa7q3IR3UzSInUBPSzpyYR/X
         7OsIQxtbzoDxwRzt+eO+UvG1D7/zzZbaWxNOAlXZ5sWtr2RHdxy6+E8Xf9bV10YqzdpY
         cm/aTOzubR0LdL0s2/7F9nPPToDQz+kpi873VIy/goH2VY1G7rvl5gHqRWmCAF2aZcBO
         GymddD09nYLqvPImy1FX1VCSWuF8VCSlGQM5q747ymM+PDQXtMbn14j2Yry7CQMZCYWs
         pxXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646933; x=1799251733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okmisdwR29UMlUr2CqN6HClmszvoRnpdwRpsvUgSoWA=;
        b=AiYwWGtdzWMLDyEXefpvcO/GnpdQlLB7wjuaJB57w7TZ3RkMFCrThmTLdZg7l8Vc2v
         k8yUCTaod++ZOEQ4N34Gg7WvgPspU0f8o33nu31JA58NQl65b7ntfuLSvs+gVSUefRcg
         YZCIMcmSMyPBFN9C3Md46x9ng4D9u8Q7MMVxO2RztwYEMJ0XiTHaJaEbk21wIRhNnj0c
         BJW7zo1bUnLESq2bYKAZc/H1RBdS8EwNSxH0kBJOuqbeYBhJN9ZVzoTeRp8x8wxTtRaV
         xhBpGzOLi0HOpCCyOQ9wdzR+3RFd+RWPty0vJ29p6RdIqVsamxkm5oI4K5fj0GbgsH2C
         YvGw==
X-Gm-Message-State: AB4q+uFIIumcZRgtNgyKmrT7ZztNVahtWrQtGwej91Souc5ZWZNM6/77
	3456K/oEqNlkT0EhuSjUCesMgqLFDLx/cCvKgz2/6ISC/4QVmo1cDt2MN2BZyy9VxLo=
X-Gm-Gg: AZFdTZdJkMnwvsenjMce1BMwbt5HSUVrhltadjHs2Ms2UMVDY2srP9yuATlmJBb+Idz
	27k3StxR0Ao6/wHQWs57WEGZOTECiksZD1kVcd8V8l+GTuoHPZ6d5bNz+3/F2DjSTbBwx7yH2pW
	NxLvHH5vEjQbiBJme4CNDYuZcfjLuMQEwfmxTYK/JBPngHuYbyXRg5N4A5DFIqfWtgEwj9rsvwe
	xZEkVtX2SfBNuMZ7Pq/e0dduCtZVCaS+0fogJGEF+g5ZPdEuwu1W0iO/AOUpmCmmLWdX1cz6JXN
	5k840Zm0sj30G2eAjbIET4tHqu4ib9RpPajJ9xk6q9zkd/dsRHJ3bxw3a/gpPaxg6uWCSpo30S2
	ZmtLiYgOvHK030tv+mWeCG8JrsTNRgnvmh0oUudTmpzooe1jR2OZ/SAiiISCR1I5cvF5k7pdrWR
	/ra3mR29jb+you49bHBlkGyKvAlNRAINEnTQKrLkhqvZ74sAgrNOGtOw1ZZSDqz2chYoYWyr1sq
	ysxoIDEgt/5nKBAYI42XJVAxLuhqwUYOUu77lG3s6D7gg9UyV9mPmhHf4+sOZnsXKI0AnNB+syx
	S8Ko1bskcc6JqiXtBnfF+CiJ9S9dPLEkymTrrITzcH7VAmg/w9fPjPQ=
X-Received: by 2002:a17:903:1c9:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f7722c9bdamr235983525ad.28.1798646933202;
        Wed, 30 Dec 2026 08:08:53 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm224298575ad.72.2026.12.30.08.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:08:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: khtsai@google.com,
	nkapron@google.com
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: u_ether: Do not read port_usb after dropping the lock
Date: Thu, 31 Dec 2026 00:08:46 +0800
Message-Id: <20261230160846.624714-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

eth_start_xmit() reads dev->port_usb several times after it has dropped
dev->lock. gether_disconnect() clears the pointer under the lock, meaning
that the dev->port_usb can go away as soon as the lock drop.

  CPU0 eth_start_xmit()             CPU1 gether_disconnect()
  if (dev->port_usb && dev->port_usb->is_suspend)
    spin_unlock_irqrestore(&dev->lock)
                                    dev->port_usb = NULL
    ether_wakeup_host(dev->port_usb)    -> NULL pointer dereference

This patch first holds what the port_usb while the lock it held, making the
subsequent reads local.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 5c1168dbc508 ("usb: gadget: u_ether: prepare for NCM")
Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Fixes: 0a1af6dfa077 ("usb: gadget: f_ecm: Add suspend/resume and remote wakeup support")
---
 drivers/usb/gadget/function/u_ether.c | 35 ++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/function/u_ether.c b/drivers/usb/gadget/function/u_ether.c
--- a/drivers/usb/gadget/function/u_ether.c
+++ b/drivers/usb/gadget/function/u_ether.c
@@ -462,23 +462,29 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 	int			retval;
 	struct usb_request	*req = NULL;
 	unsigned long		flags;
-	struct usb_ep		*in;
-	u16			cdc_filter;
-
+	struct usb_ep		*in = NULL;
+	struct gether		*port;
+	u16			cdc_filter = 0;
+	u32			fixed_in_len = 0;
+	bool			is_fixed = false;
+	bool			multi_frame = false;
+
+	/* port_usb can go away as soon as the lock is dropped */
 	spin_lock_irqsave(&dev->lock, flags);
-	if (dev->port_usb) {
-		in = dev->port_usb->in_ep;
-		cdc_filter = dev->port_usb->cdc_filter;
-	} else {
-		in = NULL;
-		cdc_filter = 0;
+	port = dev->port_usb;
+	if (port) {
+		in = port->in_ep;
+		cdc_filter = port->cdc_filter;
+		is_fixed = port->is_fixed;
+		fixed_in_len = port->fixed_in_len;
+		multi_frame = port->supports_multi_frame;
 	}

-	if (dev->port_usb && dev->port_usb->is_suspend) {
+	if (port && port->is_suspend) {
 		DBG(dev, "Port suspended. Triggering wakeup\n");
 		netif_stop_queue(net);
 		spin_unlock_irqrestore(&dev->lock, flags);
-		ether_wakeup_host(dev->port_usb);
+		ether_wakeup_host(port);
 		return NETDEV_TX_BUSY;
 	}

@@ -546,8 +552,7 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 			/* Multi frame CDC protocols may store the frame for
 			 * later which is not a dropped frame.
 			 */
-			if (dev->port_usb &&
-					dev->port_usb->supports_multi_frame)
+			if (multi_frame)
 				goto multiframe;
 			goto drop;
 		}
@@ -559,9 +564,7 @@ static netdev_tx_t eth_start_xmit(struct sk_buff *skb,
 	req->complete = tx_complete;

 	/* NCM requires no zlp if transfer is dwNtbInMaxSize */
-	if (dev->port_usb &&
-	    dev->port_usb->is_fixed &&
-	    length == dev->port_usb->fixed_in_len &&
+	if (is_fixed && length == fixed_in_len &&
 	    (length % in->maxpacket) == 0)
 		req->zero = 0;
 	else
--
2.46.0
