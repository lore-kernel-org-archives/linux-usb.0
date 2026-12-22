Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929312;
	b=klIm9exGlMTXq/Rxl+fZ1U6yrRFk3S+zDWe56Lexx5s95FllnmM0dlO1F0ScWCw61mCx
	 3l21JVynpeG+WEH5xT5j/zPujMsiPJoOy+Aw4oOVXjDp+w6e2TB59YS6fGGr7UmyCnRLJ
	 0srEDHJLrLT3bFjmFgHqzIPOrlC3xSkd9RslxV/iLWpZ/lCVYK8lNa0C6xDi3qPaAwgML
	 mII9EqI+RulDHik64Rpr5dZT/3lGrz1/ICxW2ofMKpYG7wTC0pwFV5sUCUNBr331WJbtr
	 D0RCTaXrDuDkTfgASchOZ3xow4cpknkyrY19HJ3xZT+CXQThjVtO5Mbxolf2Qh+Rl4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+y+SYo1g3D1JPb7rKEoTfWk1JB5ycqJVMMEobpncvNY=;
	b=cMm+2TJA9B7hfbBjpbgYVWS9RPDrTYLRzTyjWD/MV4rqMO0RKIEuhuhpTb00qzDjW5zb
	 zMICW7XkfU/KJp4aDHtOpFEmepif72bkZwmFhpz5NbBJI0QeCVIukY/PmrDdum54cbT1g
	 FnW3sDzRf2rZrx8dBcuGRdBazrNmKFaq9PZg1K3P2ZaLuwgd6KJHl6yd4sVT4A8PeyKCT
	 f07pBKkhnuJd3PfPc/8jU1BKOszLjnRnXpzc922tMUgcPw5V58F/PZGpvH8+Bry7vfowz
	 LfZ7xj2QcSqdq4J802ITeEI8pSnd2YRjTN2Nh2UX11R4y63o+jKZ+h79ClXWW3kxoFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o9/oWL1X";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C56A606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C56A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9/oWL1X
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2c22so3792245ad.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929311; x=1798534111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+y+SYo1g3D1JPb7rKEoTfWk1JB5ycqJVMMEobpncvNY=;
        b=o9/oWL1Xpt7/N9X9Ns3VeSTykrTgECYJzbxTL2iOYCR5Et8s+GMN5OSmuQvZ1QLidz
         b8KDDSl1qF5jXPlBqMFqB60yYk9AilZfk24EBS06G4jAT7GXo/SNCbOBuzFvPKBRfzvC
         w62/pqGKDxL1qTzd2sbz5v/b7t3gSQu0kcCBWMFGdizqBjjQ7H6RcETdMHRgn+ptVYfx
         GveQUsIic2Azw5LkxcQYJ07nDKbKvb8LnwBfM/TpicOoxLYx5DBsmZ3tIiCNJek0v52x
         4cPH8UREs/w4Cjb0r+84tG+iAU/l4a/yTMs1ErX6iURAOoQWOEVVlEJuo4cAWHXcfPaP
         4Piw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929311; x=1798534111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+y+SYo1g3D1JPb7rKEoTfWk1JB5ycqJVMMEobpncvNY=;
        b=bLCQmkV2+tsPoEDYqc7YQJjEvxZNvSZVXFfYEuVAK+d+08xdRCqueiZ2T0Gsc3fF/e
         SeuGypzYPiBkuriuqiUtxBsfgaPHxJh6FCSdQDZNh6UdmSsNFYyuLbWgYznwaqe7dyWT
         TrQxoPc2Ta7QvNg6EQNGFn8CEA8qW4qe142uoGjEefE6MR804Bgyl2YgdX5nwOZX6xsF
         cq9wjjRLb54BIfwcUVxsCs/GC27JRoq+abXayUK7qSIMwo/K9Wi2qSYTg+ugPvJjBS8/
         mbtIrvOY6nX7yNJHZX1hsGm3uqq4muQDBURe2FYeSMNT1S6tuRG12IkavoGNVtDzy+tV
         mzNA==
X-Forwarded-Encrypted: i=1; AL+hErFUjcOAqBrMYa72+s4fbBE2/2ymXgBcVqQ6sQrkiW2xaAp+I3VvqC7fM73ABMsS1irushWrJ+B7TFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMaKRu05Pe7n8I+XNu3DGVN2YXt/YxplGu1SnbU+RPesgXPUHK
	aKe3xeLbx//XoVPvnhnSwLNnQvpzOhJ04k1VBuQlxmENSTe83L5PRDra
X-Gm-Gg: AZFdTZdRO6EDVdG67oB/tr+JSp6bIdS8s1XZ0NbqPzCxif6dIiWIR8CcEIO+i+Q6dfm
	XF8gKLtg2ZQX//o4BzuYgRV0aVJer9Izs/FdHTTWtTQk5JmRXRwXJZZIIJ/XMybojDQVgzzTHrg
	OgXChrqH8WzD0ttl7WndGeuKIMvrW6J093ZQ6ukB8z9DJ1mYDK/zpS2GMbsBXEjpX1MXsrlkXT/
	g9BvtGejy36uiPYtZ/W6xXFoAFIGIhft+CS+IPzslnMqeQ+SS3opUL+8kWSkjWDgo3oc2HBmZKW
	cfa/a0EPzIjgEZaQrvguT0VZ5sfQ30aratDzFX4w4cS7LPXROY+HRI0SeaxglOzOKhyI+8egHFB
	OiGn7wzEBJ70HSx0RFw9OecpNgvuSHPfAA7Nk6LphZ6UqT1a6OYNQNqCCeiWWb9mscCWvZQjLpk
	WL65rWdBad8UxdGY68m5hXxCz6NkJTcDb25y0QBpVAcHvhAyYzrsc5Td1hzVTnBCDQ7Ft+mRBrh
	2fON17tkreVnKT0f9EP6dLYNXp/ww6UCPbywD04JtmHOVXThnhgRsbrVhdWVT4mv9cBi1Aj3Er9
	tfBKC8hG3YaDGaHBSjSJNtqlMZSOMU+5YTt8a1RhUdUSRKV7YpLLGZBfraJIKfO/DtDl185g5vQ
	m1T8cSXlSnN/HX9701IvlAwKK8ouuNUK0L+PSrbrVRwkB4+EJ+98pb2vm03dNhQeU291c
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id d9443c01a7336-2f77210bc24mr12578005ad.3.1797929311246;
        Tue, 22 Dec 2026 00:48:31 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm49963965ad.58.2026.12.22.00.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:48:30 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Simon Schippers <simon.schippers@tu-dortmund.de>,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 2/3] net: usb: usbnet: preserve EVENT_UNPLUG across usbnet_stop()
Date: Tue, 22 Dec 2026 16:48:15 +0800
Message-Id: <20261222084816.1993819-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222084816.1993819-1-shunsheng1218@gmail.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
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

Commit 04e906839a05 ("usbnet: fix cyclical race on disconnect with work
queue") introduced EVENT_UNPLUG (usbnet_going_away()) to stop deferred work
from re-queueing during disconnect, but usbnet_stop() still clears the
entire bitmask with dev->flags = 0 right before cancelling timers and work.
When unregister_netdev() invokes usbnet_stop() during disconnect, wiping
EVENT_UNPLUG lets concurrent callbacks (such as usbnet_defer_kevent() or
usbnet_deferred_kevent()) treat the device as active again.

In addition, usbnet_open() does not reject opens once EVENT_UNPLUG is set,
usbnet_start_xmit() does not check usbnet_going_away() under dev->txq.lock
before submitting or anchoring a TX URB, intr_complete() does not check
usbnet_going_away() before invoking ->status() or resubmitting
dev->interrupt, and error-throttling in rx_complete()/tx_complete() (as
well as the rx_submit() error-retry branch) can arm dev->delay or queue
bh_work while the interface is closing or unplugging.

Preserve EVENT_UNPLUG atomically via set_mask_bits() in usbnet_stop(),
reject new opens and drop TX submissions under dev->txq.lock when going
away, bail out of intr_complete() before ->status() and before
resubmitting when going away, and skip error-throttle timer arming in
rx_complete()/tx_complete() and the rx_submit() error retry once closing
or unplugging.

Note that defer_bh() still queues dev->bh_work for completing URBs and
other paths such as usbnet_resume_rx()/usbnet_tx_timeout() can queue
bh_work; full teardown synchronization relies on terminating URBs and the
work/timer cancellation order in usbnet_stop() and usbnet_disconnect().

Found by code inspection with AI assistance and verified in QEMU over
dummy_hcd (KASAN + lockdep + DEBUG_OBJECTS; no physical USB Ethernet
hardware tested).

Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/usb/usbnet.c | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index c5ad05b801..8b862e9913 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/hex.h>
 #include <linux/init.h>
+#include <linux/bitops.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
 #include <linux/ctype.h>
@@ -193,6 +194,9 @@ static void intr_complete(struct urb *urb)
 	struct usbnet	*dev = urb->context;
 	int		status = urb->status;
 
+	if (usbnet_going_away(dev))
+		return;
+
 	switch (status) {
 	/* success */
 	case 0:
@@ -214,6 +218,9 @@ static void intr_complete(struct urb *urb)
 		break;
 	}
 
+	if (usbnet_going_away(dev))
+		return;
+
 	status = usb_submit_urb(urb, GFP_ATOMIC);
 	if (status != 0)
 		netif_err(dev, timer, dev->net,
@@ -553,7 +560,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
 		default:
 			netif_dbg(dev, rx_err, dev->net,
 				  "rx submit, %d\n", retval);
-			queue_work(system_bh_wq, &dev->bh_work);
+			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+			    !usbnet_going_away(dev))
+				queue_work(system_bh_wq, &dev->bh_work);
 			break;
 		case 0:
 			__usbnet_queue_skb(&dev->rxq, skb, rx_start);
@@ -643,7 +652,9 @@ static void rx_complete(struct urb *urb)
 	case -ETIME:
 	case -EILSEQ:
 		dev->net->stats.rx_errors++;
-		if (!timer_pending(&dev->delay)) {
+		if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+		    !usbnet_going_away(dev) &&
+		    !timer_pending(&dev->delay)) {
 			mod_timer(&dev->delay, jiffies + THROTTLE_JIFFIES);
 			netif_dbg(dev, link, dev->net,
 				  "rx throttle %d\n", urb_status);
@@ -874,7 +885,7 @@ int usbnet_stop(struct net_device *net)
 	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
 
 	/* deferred work (timer, softirq, task) must also stop */
-	dev->flags = 0;
+	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
 	timer_delete_sync(&dev->delay);
 	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
@@ -914,6 +925,9 @@ int usbnet_open(struct net_device *net)
 	int			retval;
 	const struct driver_info *info = dev->driver_info;
 
+	if (usbnet_going_away(dev))
+		return -ENODEV;
+
 	if ((retval = usb_autopm_get_interface(dev->intf)) < 0) {
 		netif_info(dev, ifup, dev->net,
 			   "resumption fail (%d) usbnet usb-%s-%s, %s\n",
@@ -1347,7 +1361,9 @@ static void tx_complete(struct urb *urb)
 		case -ETIME:
 		case -EILSEQ:
 			usb_mark_last_busy(dev->udev);
-			if (!timer_pending(&dev->delay)) {
+			if (test_bit(EVENT_DEV_OPEN, &dev->flags) &&
+			    !usbnet_going_away(dev) &&
+			    !timer_pending(&dev->delay)) {
 				mod_timer(&dev->delay,
 					  jiffies + THROTTLE_JIFFIES);
 				netif_dbg(dev, link, dev->net,
@@ -1497,6 +1513,10 @@ netdev_tx_t usbnet_start_xmit(struct sk_buff *skb, struct net_device *net)
 	}
 
 	spin_lock_irqsave(&dev->txq.lock, flags);
+	if (usbnet_going_away(dev)) {
+		spin_unlock_irqrestore(&dev->txq.lock, flags);
+		goto drop;
+	}
 	retval = usb_autopm_get_interface_async(dev->intf);
 	if (retval < 0) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
-- 
2.43.0

