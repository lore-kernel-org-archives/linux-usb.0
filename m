Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823352;
	b=NDlprLBH9k6wMigRbREOV0ARSSFNG78ZFCQ8llOtO7GwERNWMhE+xGSACJsxl36KWW+S
	 sy7TJV985q5ceMaH+febXJjh0uxwr0W52n8uCo2v3CFa4oZHJIuAu5t3bs1FeCQn9qvE+
	 r0kxIOWtkRA6uLrCAgeWw2ThlZhr+abyca7j8qhpVhOQZ4G9oLD0q9E/IPqHJe9JGQY7K
	 gUWBwMs0dbSKCVlLX2Cf02eeqhbCBaltn2k625VhOs6tJzG2iYAJnrSCTNKDHcEkP7C0X
	 fZTqt/1ST9M4yNBqDaisAKsYtuIJD7wLP04CpYMpSkw+cMipy7Z+Hus++JcwkzTsKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=foW9/OhVH1A3w5uB1hwQlyv7KCRPdYS8wBzItGvcrjo=;
	b=A8pjYcw5lq92XP8FXg9J47eEBhX/p/XUsjN4Vgn1SRg4ZqSACfkXzwV6ybDKztIiL98y
	 m5WfxMJj8y4eatFkZcn3pAJic3YESR7jwzNFbhETUfhU8MDndRxrYqQKPp+EYwm+5sqTj
	 GZFIYt9tSj97P7AUnL0jhLjXrVA21ek868xymMJz7gN+LEqKQxhcCHXEZKLuQk7ODVId+
	 Qi4CF/gbZiVZmXJrPPvqsQPYfCCrbfJyOPpVhiHBeb/+xWkL7E24GIli3cJKmZltJtACo
	 9wBC5c0rquCLHxTBmZ1ibZBIHQaayX7CXB5RlIj04kSAldjf8R5wjxeQOQfqKVHElWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIlpeaPq;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85870606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 03:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85870606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIlpeaPq
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1636399b3a.1
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 19:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823351; x=1798428151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=foW9/OhVH1A3w5uB1hwQlyv7KCRPdYS8wBzItGvcrjo=;
        b=PIlpeaPqbtU4nx5SApdm/76oMBLRpKqpf4du3f28ogyQIEM418BNC1jGcG1hSmhmsr
         Q3akzimIPpd2mvO/vD74txDTr52axStbi6qTTcqQuVkTHb3ICNsa/wbqZ+5rUrIBOPX1
         NXUDoeULA003zlsmPrSNDVFIhWIhl/N+RWIuHQ2rhzv44DIaCIOb5/kVNq6xCW2Vvzi/
         If4FGMT5mcSRw9jRpWLiiN1wg5pKftG93FSW75wi/ham7/mBH2Fn/qUmUzKe+OY8RAi9
         9LBtM48/UCGIoyWAkVw7aK9leKWkjL9DxRuLDVhM609+MyLvZ3CmSMInuRaN87ozM1tJ
         /Z9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823351; x=1798428151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=foW9/OhVH1A3w5uB1hwQlyv7KCRPdYS8wBzItGvcrjo=;
        b=rWlksRBQaui+9MiSpLMJm6iVnLhx6URDsHbzwJcWugvvzFBy7zds1FLnYP3dVGDY83
         vV/D4uc11AstuTnbv+yghNPUqfvqiWvGL9eszVvopvKKWR/pD/ae5DBcf3LaDTcwoAw3
         hHDtk25aaZTpCbyY4rRDczD8iBJ/JIaqmDwY0nxOArE+BJAAVhp3wk0KKylDOio6q9SI
         AwsFoGOi6M925yDdoLDtyU00YFyRyBbMkhy/vvuUqudYRdTKYC83Iy6qMxECvqEQpm6h
         r8oBYH3CTM9BVsJeYTzIJanS1Karypopm32QgB1FF8zAOp+HQSjiGbiaPO1TN6cBk89z
         LDHw==
X-Forwarded-Encrypted: i=1; AL+hErGj6JDkzOgP9gxmWxatHWD0myCqndJyXCBIuMxsZwcnHU96F6GLXbgNrYUhqNOafr43+z7xCqUTYFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6rBq45y+ZrcPS61pPQ0f4GXIA2VorOMWGZyINkz293mq87RiU
	yhUC4HlUEQEOf+ZIP3qevxoUsgW1Wpoo6+Maus14jdZKGZ2DNufKorCy
X-Gm-Gg: AZFdTZcBXu5tJCDCcoZ+YdiC3bu/p5zMvoA65nnZpYqq3C9IhCb9Wa9NzvuB3iWmEbv
	BXu/FAafmmsHp/I+dA90rrbIWXiAvt/trmiwfmKqhDQavMONbKQOkna7FRDepWisJAhWNVSnBwV
	8ylFqzZVJ41iDr3HsFRxFxuhCswWOCluEit5y/HIl0JRy8OA9h7U8qvLmnGmFjDbFea2vrBJRIU
	4PMwxS1QByt6JBXPq6TraFWjxNNnxrtAUgbxeCXBF/uG1soZNrCaKCC5xhnvudFG2m6gvPyBSvC
	Y0sJoJoVnUTP5WoGgbkWNWSOuhOpCY7Nk6jnLrbR+P//tPnErAu8moipDgGts7zxcIBi2oJulTx
	a5pp5iwdr4BTMIQ7rGkHm8xPgwo0xvgzHUFmStN/3GaMcXi7cQaM24J2sVz9sfy2L29X9anFtWM
	XdQGqvVL2XQvCKCrzlGOU0Wg2bK5OG18cSeLGrWTz4NbDj0Xeu5eJWia2ady9q/QTGQv1gC7uD5
	gH3XI1/NSYosE/jbXPHnhJBWz379pEwqztFHD2jWoRS/D70LsBmUTqRe/FDgXic2uumvYB2CWzd
	7CwCoHMQ2uf6WGunqDH8mwwE82J1kLAww5QOhq674mIKFOuuUTnAKfxGvCKLNQ8cvuFyxxNKcWc
	BFUGIHXYKg5AfmPGOZ7P3wQ5WPoI9n91+1GDxt46d11UswHmczsCAlF1hu3FDxAaYWgQk
X-Received: by 2002:a05:6a00:908b:b0:8e2:70c5:683 with SMTP id d2e1a72fcca58-8f24611c8e6mr4331222b3a.45.1797823350628;
        Sun, 20 Dec 2026 19:22:30 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm4029494b3a.3.2026.12.20.19.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:30 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races
Date: Mon, 21 Dec 2026 11:22:25 +0800
Message-Id: <20261221032225.43089-1-shunsheng1218@gmail.com>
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

Commit 04e906839a05 ("usbnet: fix cyclical race on disconnect with work
queue") introduced EVENT_UNPLUG (usbnet_going_away()) and a two-pass
work/timer cancellation sequence in usbnet_stop(), but disconnect
lifetime protection remains incomplete:

1. usbnet_stop() still assigns dev->flags = 0 right before cancelling
   work and timers, wiping EVENT_UNPLUG set by usbnet_disconnect() and
   allowing concurrent callbacks to re-queue kevent or bh_work.
2. usbnet_start_xmit() does not check usbnet_going_away() under
   dev->txq.lock, usbnet_open() does not reject new opens once unplug
   begins, and rx_submit(), rx_complete(), and tx_complete() can still
   schedule bh_work or arm dev->delay while closing or unplugging.
3. For FLAG_AVOID_UNLINK_URBS drivers (which skip
   usbnet_terminate_urbs() in usbnet_stop() and may already be down when
   unplugged), bulk URBs and completed skbs on dev->done can remain
   active across disconnect.  If usbnet_stop() cancels bh_work while an
   skb is already queued on dev->done, subsequent completions will not
   hit the 0-to-1 qlen transition in defer_bh() to restart bh_work.
4. usbnet_disconnect() cancels dev->interrupt only after ->unbind(),
   leaving intr_complete() able to invoke ->status() and resubmit
   dev->interrupt concurrently with subdriver teardown when the status
   endpoint stays active entering disconnect, and does not repeat
   cancel_work_sync(&dev->bh_work) after draining dev->kevent.

Complete the disconnect teardown protection:
- Preserve EVENT_UNPLUG atomically via set_mask_bits() in usbnet_stop(),
  reject new opens and drop TX submissions under dev->txq.lock when
  going away, bail out of intr_complete() before ->status() and before
  resubmitting when going away, and gate error retries/throttling on
  EVENT_DEV_OPEN and !usbnet_going_away().
- Terminate URBs in usbnet_stop() when unplugging (even for
  FLAG_AVOID_UNLINK_URBS) and under rtnl_lock() before
  unregister_netdevice() when disconnecting an already-down interface;
  in usbnet_terminate_urbs(), queue dev->bh_work if dev->done is
  non-empty before wait_skb_queue_empty(&dev->done) so queued skbs
  always drain.
- Kill dev->interrupt and drain delay, kevent, and bh_work (repeating
  cancel_work_sync(&dev->bh_work) after each kevent cancellation) before
  ->unbind() and again before free_netdev().

Found by code inspection with AI assistance and verified in QEMU over
dummy_hcd (KASAN + lockdep + DEBUG_OBJECTS; no physical USB Ethernet
hardware tested).

Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v2:
- Kick dev->bh_work in usbnet_terminate_urbs() when dev->done is non-empty
  before wait_skb_queue_empty(&dev->done), preventing a hang under
  rtnl_lock() when unplugging (or suspending) a down FLAG_AVOID_UNLINK_URBS
  device with an orphaned dev->done skb left by usbnet_stop() (reported by
  Sashiko AI review).
- Repeat cancel_work_sync(&dev->bh_work) after each
  cancel_work_sync(&dev->kevent) in usbnet_disconnect() so a kevent
  running during disconnect cannot leave dev->bh_work pending across
  ->unbind() or free_netdev() (reported by Sashiko AI review).
- Refine commit message to focus on the upstream issues and fix; move v2
  changelog and v1 negative-control notes below the '---' line.

Link: https://lore.kernel.org/netdev/20261218015742.2804569-1-shunsheng1218@gmail.com/

Tested in QEMU over dummy_hcd with KASAN, lockdep, DEBUG_OBJECTS, and
kprobes on usb_submit_urb() and free_netdev():
- v1 negative controls reproduced both the rtnl_lock() hang on a down
  FLAG_AVOID_UNLINK_URBS device with an orphaned dev->done skb and a KASAN
  slab-use-after-free when kevent re-queues dev->bh_work during disconnect;
- v2 passed both targeted regressions, multi-threaded TX + unplug, TX
  error injection, reopen cycles, FLAG_AVOID_UNLINK_URBS down-state
  unplug, synthetic status/work/ep0-shutdown unbind tests under both
  soft_unbind=0 and soft_unbind=1, and runtime PM autosuspend/auto-resume
  (UP TX-triggered resume, DOWN with an orphaned dev->done skb, and unplug
  while autosuspended); no physical USB Ethernet or Sierra hardware tested.

 drivers/net/usb/usbnet.c | 52 ++++++++++++++++++++++++++++++++++------
 1 file changed, 45 insertions(+), 7 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87a..e6d9a1cbd6b24 100644
--- a/drivers/net/usb/usbnet.c
+++ b/drivers/net/usb/usbnet.c
@@ -20,7 +20,9 @@
 #include <linux/module.h>
 #include <linux/hex.h>
 #include <linux/init.h>
+#include <linux/bitops.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ctype.h>
 #include <linux/ethtool.h>
@@ -193,6 +195,9 @@ static void intr_complete(struct urb *urb)
 	struct usbnet	*dev = urb->context;
 	int		status = urb->status;
 
+	if (usbnet_going_away(dev))
+		return;
+
 	switch (status) {
 	/* success */
 	case 0:
@@ -214,6 +219,9 @@ static void intr_complete(struct urb *urb)
 		break;
 	}
 
+	if (usbnet_going_away(dev))
+		return;
+
 	status = usb_submit_urb(urb, GFP_ATOMIC);
 	if (status != 0)
 		netif_err(dev, timer, dev->net,
@@ -553,7 +561,9 @@ static int rx_submit(struct usbnet *dev, struct urb *urb, gfp_t flags)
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
@@ -643,7 +653,9 @@ static void rx_complete(struct urb *urb)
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
@@ -827,6 +839,8 @@ static void usbnet_terminate_urbs(struct usbnet *dev)
 	/* maybe wait for deletions to finish. */
 	wait_skb_queue_empty(&dev->rxq);
 	wait_skb_queue_empty(&dev->txq);
+	if (!skb_queue_empty_lockless(&dev->done))
+		queue_work(system_bh_wq, &dev->bh_work);
 	wait_skb_queue_empty(&dev->done);
 	netif_dbg(dev, ifdown, dev->net,
 		  "waited for %d urb completions\n", temp);
@@ -862,7 +876,7 @@ int usbnet_stop(struct net_device *net)
 				   info->description);
 	}
 
-	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
+	if (!(info->flags & FLAG_AVOID_UNLINK_URBS) || usbnet_going_away(dev))
 		usbnet_terminate_urbs(dev);
 
 	usbnet_status_stop(dev);
@@ -872,7 +886,7 @@ int usbnet_stop(struct net_device *net)
 	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
 
 	/* deferred work (timer, softirq, task) must also stop */
-	dev->flags = 0;
+	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
 	timer_delete_sync(&dev->delay);
 	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
@@ -911,6 +925,9 @@ int usbnet_open(struct net_device *net)
 	int			retval;
 	const struct driver_info *info = dev->driver_info;
 
+	if (usbnet_going_away(dev))
+		return -ENODEV;
+
 	if ((retval = usb_autopm_get_interface(dev->intf)) < 0) {
 		netif_info(dev, ifup, dev->net,
 			   "resumption fail (%d) usbnet usb-%s-%s, %s\n",
@@ -1343,7 +1360,9 @@ static void tx_complete(struct urb *urb)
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
@@ -1493,6 +1512,10 @@ netdev_tx_t usbnet_start_xmit(struct sk_buff *skb, struct net_device *net)
 	}
 
 	spin_lock_irqsave(&dev->txq.lock, flags);
+	if (usbnet_going_away(dev)) {
+		spin_unlock_irqrestore(&dev->txq.lock, flags);
+		goto drop;
+	}
 	retval = usb_autopm_get_interface_async(dev->intf);
 	if (retval < 0) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
@@ -1696,9 +1719,20 @@ void usbnet_disconnect(struct usb_interface *intf)
 		   dev->driver_info->description);
 
 	net = dev->net;
-	unregister_netdev(net);
 
+	rtnl_lock();
+	netif_device_detach(net);
+	if (!netif_running(net))
+		usbnet_terminate_urbs(dev);
+	unregister_netdevice(net);
+	rtnl_unlock();
+
+	usb_kill_urb(dev->interrupt);
+
+	timer_delete_sync(&dev->delay);
+	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
+	cancel_work_sync(&dev->bh_work);
 
 	while ((urb = usb_get_from_anchor(&dev->deferred))) {
 		dev_kfree_skb(urb->context);
@@ -1706,10 +1740,14 @@ void usbnet_disconnect(struct usb_interface *intf)
 		usb_free_urb(urb);
 	}
 
+	usbnet_purge_paused_rxq(dev);
+
 	if (dev->driver_info->unbind)
 		dev->driver_info->unbind(dev, intf);
 
-	usb_kill_urb(dev->interrupt);
+	cancel_work_sync(&dev->kevent);
+	cancel_work_sync(&dev->bh_work);
+
 	usb_free_urb(dev->interrupt);
 	kfree(dev->padding_pkt);
 
-- 
2.34.1

