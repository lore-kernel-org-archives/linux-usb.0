Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559073;
	b=q8Qggq2FWmWtSubA/XPgdPQLTOomzJFZrRjTbn2jj0kR5bm8K8iOooIy2MOvF8sAB8xC
	 qTGb2dbrxVjBxFR4FMCl9pSKdSPcnmpPfGopSVonwWFmN4tCRLtPjwuvFV5cbR4k79gBW
	 RBOFGAR+hAfJtSVxvKd18Nee/WVjSaGr5mDRu/8ecJnNj19Lu6l8pSAji+5eiUStHj/0U
	 aDzLb98UlrhdXc8PJj9dIYAfdXd5QYYoS9FcxUpiMLFKqz/wUGflIV4iBTwsE27bOslZe
	 gZoU6bdT2j2fOl3Sm/xKWOKb3FDfBDJhgudGn2A4H0cnF9AM5tH5drZiI7eUK6YAqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
	b=l++HuMp+RxOEZHcUSr8f8bZh0SqPoxj8BvEwW1p4WoyJy7B3V8lTLjK2llXhN8ZPOv6O
	 1hMM0/wbPoAxgdacp92znB4GC4hiXwumMrirpQXqNv1Gv8Odja3TbQCmR4QwVYNPT89tH
	 d+s3EGZBjM4Yro/ePcD6iGQVZlRRQysHBoR30ZcNHibDBdLSRu98K1BzREtHWkx28IxVY
	 ggwINubulYc5pgvE9FuDBytEbGzW8z6XTaHa5FjkmTPEsueRhDa2PGekNk+RIdg5wrKv7
	 ABrP9SIzLNQlIG/4cew9Gusqlkbn27hBUMAobrV5Pu9du46lkDn50y+Mcq9ztyofPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEHkVUIm;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C730606A68F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 01:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C730606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEHkVUIm
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f3f8e00920so668625ad.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 17:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559068; x=1798163868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
        b=hEHkVUIm7v1qwJ3s7bUwKfXPCs6hchyBxL0F/gvUaiU+2e4vICA5oOhC8lay0SCDTc
         kVR0zz2ri1tLAxkL035ImmkKp81l203H/v5MUPGOKCl4zZ1N6QIhhV4XpEk7XdpQmYI4
         We+zbd3X+dcMsOrnR8JV1XVl0CL0xX38K8yZ+9pfbC3M21uZXht/KmrIeDb095csmEDA
         QrLfwrPtqODQHBQnTqqnZ5V907dWu1zeZe4th+7gYYMgZv6ZOKXLcEu3dvpW4f4JTp76
         RFy2Rg19MSA8yOcT0mj5Ol2SKlfchx+DQCznBoJu4KSvIrpsleJd4JleZ4iO8YWef3Fq
         B9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559068; x=1798163868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKpabB4qvE1q9CSfU+GDLqHT2yw0Bw95OYW7IV9gBus=;
        b=GLOgMMcUpknS55pVLHoaPnbcfUIFPddGZIaGJSfUeJ5M2dsQsflGMOwsFN3H6ITykQ
         JAxgHwnzea3061fyRxvNH4HXRhQ+cuQO5OQSDPhX2I7tEbziBA8OvMnM3JHUPUDFbstD
         w7ZEcPCEjOkjmjtoLuvwHB/BVKLD5dBKrf3W5WDrNQXxnX/U/iuNw5xTbzUwsKbPqc+w
         QTbN91V0Iw6YUlyiopbiqwlODnUpwTQZMM/MU0Sm2Q2Amvem7jqcfRJy/OS79K5Uk+xl
         73hJDIHT4JPlMPpjyWeWciDBQW4oJo4CHyvJAnQv9CsoDPrxGa+MCxub/pBj7uzRgQtO
         6lXg==
X-Forwarded-Encrypted: i=1; AL+hErG83XWp3YDYIuVVwLM1dj94A0d9erokMb+ni9VoN/X1Hq62CuG5bXzNzU0EATIQrdzRXy0BLxcd4hA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlp2O1AzVf/Oc987CQUSiYCg1is68yNj4dgUkGNjJ1AQWcAeI7
	PLKYTtBXgWpeSEX0dWhI77lony4epizN2G/Ut1dArKTQESo/lFvujyCP
X-Gm-Gg: AZFdTZdvotQIg2vIRTwaV3sNoTTpX2FHDmXdvvYX3rMdf1mMZeCXtkjWnlwzo+jwA2d
	XPkGkK5navs4G6s4H9WYdBaLS2Vx8dEV4oFgEpkciWn0PqSLWjaDqbYUWadocb4XUnUPH+z19JH
	fqn1Jf0inlDSuyyxZCAQyB8qM9n7xUq5dyklXrZ1jC/6zGj6LoYM16dyOXf7DU9ibFu2BuYz4GE
	s4k9MHGG6F0dFcxO/MLodoLHVOwCiBKgCdLsOAhc7hKEVKuhYh92WkMkMHuiDf2ZQ7B1Xi0CIze
	5YVKOg1+mfD2mcXPwZ2+GD+iIvO20hCZFpo5d8zclmIppdSCJ0t7MJ4nmnFss+LnDFKlEx+Jeej
	3y1TaaVo1gE6yWvdDV04q4JjMht8aLlL7uYXwSw02ZUEih90hkjSmmaCkoPqABMRSaxvbQDf2Jf
	wfJf6HMQBseX6JicIbht1Qp3OS4x2xYh8CPvComljHb0n3416xYc6v6Bb8bkUuHL5+BaboppB7x
	sfe24grfi51mM8pMyQbp+WQ5rwPEK9aWx31HyotAMjs824PaoJTfKaLauZjHFoyt2BjWQSveNtu
	M5ZU55xEyZ753/ihg6eaa7Yx36PSnH2gc7DZVbgFISITrMK9Xm3q04jPJ1497g3WdAIzuI+G6/h
	kVwwfvYdaW5QC9KTgTNcBdbAdBmF3Ms8O6iiFO+rzNfLDUJcIkoza5Dx2QhaqN2oMOrXr
X-Received: by 2002:a17:902:fc8f:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f53b163790mr37800275ad.0.1797559068162;
        Thu, 17 Dec 2026 17:57:48 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm84465715ad.52.2026.12.17.17.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:47 -0800 (PST)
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
Subject: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close disconnect teardown races
Date: Fri, 18 Dec 2026 09:57:42 +0800
Message-Id: <20261218015742.2804569-1-shunsheng1218@gmail.com>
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
work/timer cancellation sequence in usbnet_stop(), but several disconnect
gaps remain:

usbnet_stop() still does dev->flags = 0 right before cancelling work and
timers, which clears EVENT_UNPLUG set by usbnet_disconnect() and lets
concurrent callbacks re-queue kevent or bh_work. In addition,
usbnet_start_xmit() does not check usbnet_going_away() under
dev->txq.lock, intr_complete() still runs ->status() and resubmits
dev->interrupt after EVENT_UNPLUG is set, and rx_submit(), rx_complete(),
and tx_complete() can schedule bh_work or arm dev->delay while the
interface is closing or unplugging.

Teardown also misses pending URBs and work for FLAG_AVOID_UNLINK_URBS
drivers (which skip usbnet_terminate_urbs() in usbnet_stop(), or may
already be down when unplugged), and usbnet_disconnect() kills
dev->interrupt only after ->unbind(), leaving ->status() callbacks
able to race with subdriver work cancellation and private data teardown
whenever the status endpoint is not already flushed before disconnect
(such as two-interface CDC drivers unbinding the data interface first or
drivers using soft_unbind).

Preserve EVENT_UNPLUG atomically via set_mask_bits() in usbnet_stop(),
reject new opens and drop TX submissions under dev->txq.lock once
going away, bail out of intr_complete() before ->status() and before
resubmitting when going away, and gate error retries/throttling on
EVENT_DEV_OPEN and !usbnet_going_away(). On disconnect, terminate URBs in
usbnet_stop() when unplugging (or under rtnl_lock() before
unregister_netdevice() if already down), and kill dev->interrupt and
drain delay, bh_work, and kevent before invoking ->unbind().

Found by code inspection with AI assistance and verified in QEMU.

Fixes: 04e906839a05 ("usbnet: fix cyclical race on disconnect with work queue")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Tested in QEMU over dummy_hcd with KASAN, lockdep, DEBUG_OBJECTS, and a
full-disconnect-tail usb_submit_urb() kprobe across multi-threaded TX +
unplug, TX error injection, reopen cycles, FLAG_AVOID_UNLINK_URBS
down-state unplug, and a synthetic status/work/ep0-shutdown unbind test
using USB_CDC_NOTIFY_RESPONSE_AVAILABLE under both soft_unbind=0 and
soft_unbind=1 (upstream sierra_net does not set soft_unbind=1; no
physical USB Ethernet or Sierra hardware tested).

 drivers/net/usb/usbnet.c | 48 ++++++++++++++++++++++++++++++++++------
 1 file changed, 41 insertions(+), 7 deletions(-)

diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
index 5f39e54cca87a..6036e7973fd8c 100644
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
@@ -862,7 +874,7 @@ int usbnet_stop(struct net_device *net)
 				   info->description);
 	}
 
-	if (!(info->flags & FLAG_AVOID_UNLINK_URBS))
+	if (!(info->flags & FLAG_AVOID_UNLINK_URBS) || usbnet_going_away(dev))
 		usbnet_terminate_urbs(dev);
 
 	usbnet_status_stop(dev);
@@ -872,7 +884,7 @@ int usbnet_stop(struct net_device *net)
 	mpn = !test_and_clear_bit(EVENT_NO_RUNTIME_PM, &dev->flags);
 
 	/* deferred work (timer, softirq, task) must also stop */
-	dev->flags = 0;
+	set_mask_bits(&dev->flags, ~BIT(EVENT_UNPLUG), 0);
 	timer_delete_sync(&dev->delay);
 	cancel_work_sync(&dev->bh_work);
 	cancel_work_sync(&dev->kevent);
@@ -911,6 +923,9 @@ int usbnet_open(struct net_device *net)
 	int			retval;
 	const struct driver_info *info = dev->driver_info;
 
+	if (usbnet_going_away(dev))
+		return -ENODEV;
+
 	if ((retval = usb_autopm_get_interface(dev->intf)) < 0) {
 		netif_info(dev, ifup, dev->net,
 			   "resumption fail (%d) usbnet usb-%s-%s, %s\n",
@@ -1343,7 +1358,9 @@ static void tx_complete(struct urb *urb)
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
@@ -1493,6 +1510,10 @@ netdev_tx_t usbnet_start_xmit(struct sk_buff *skb, struct net_device *net)
 	}
 
 	spin_lock_irqsave(&dev->txq.lock, flags);
+	if (usbnet_going_away(dev)) {
+		spin_unlock_irqrestore(&dev->txq.lock, flags);
+		goto drop;
+	}
 	retval = usb_autopm_get_interface_async(dev->intf);
 	if (retval < 0) {
 		spin_unlock_irqrestore(&dev->txq.lock, flags);
@@ -1696,8 +1717,18 @@ void usbnet_disconnect(struct usb_interface *intf)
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
 
 	while ((urb = usb_get_from_anchor(&dev->deferred))) {
@@ -1706,10 +1737,13 @@ void usbnet_disconnect(struct usb_interface *intf)
 		usb_free_urb(urb);
 	}
 
+	usbnet_purge_paused_rxq(dev);
+
 	if (dev->driver_info->unbind)
 		dev->driver_info->unbind(dev, intf);
 
-	usb_kill_urb(dev->interrupt);
+	cancel_work_sync(&dev->kevent);
+
 	usb_free_urb(dev->interrupt);
 	kfree(dev->padding_pkt);
 
-- 
2.34.1

