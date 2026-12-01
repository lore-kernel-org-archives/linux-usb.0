Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136346;
	b=0LryDwVe7h/r87Hk+c04ZH7U7Y4y1D+g7+rcR1WOSLWP7VgyZ6Sr040C6ElExQ5IZweR
	 BPLVjY1xPTsyoawrLy3gp8r8QnqENjiRVfVskZpUOPmiA3TTcMIwpgYwgK62/rgtLY+s9
	 gfjtwKjLJREPZxARg/45pAHrHLiMtL/1PabaFbKF54+Mr5USVSmimzDcrYn1Sid9Q3H0O
	 tQujRJwFgnUgp6fc6Q/uqCGEkwyHHMV2E6KQoggrRYd48ig+KuE6smgXUGCO5sbsIWyz+
	 eVQFIE/hBLFLI0Bes9Z0kfGID/jPB8VfHOoHdpo7OymUfkulb6TyI1o1ap43hhKyCuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vMGZM3IXca8njoRUnK4jnT7mGR61ITv04X5+V0+N7a0=;
	b=e7sW9SmaALDOdwunGzAYjD79X1M19RpnMNjgwCbYmPLjNB4QBMT4wF8LCA6Obc5aENYz
	 9ho+on497OIYT6SMORKHV45Z58ETJPRhPwHtCSgwnYMbswcs07+vUVJ03top/QQO2euV3
	 m4ajHu5TrI2w1GfVvq1haJG2pd+6U/cNu39Thgs7Brz25I4kLcJaxoqUkxr8nmLf4zt7C
	 Ft4GlUJXbm8UZq2kCa7DRqiyoL7pD5ld9jg+IOpimyuA9R/JK/1SEN3hZaScopzI5ysTx
	 Tj+unmUhnnSescqOms4IiUtHJapFkshrOY/kqa1b41nZ9Jon/4bJTs+WNLbCU6bNCmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DXCVZSBo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18C6606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DXCVZSBo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386cf1041cdso11850223eec.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 06:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796136345; x=1796741145; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMGZM3IXca8njoRUnK4jnT7mGR61ITv04X5+V0+N7a0=;
        b=DXCVZSBoAPAXNNuNyO7+gdvwpujVGaPqkRIaFov5Sj0Yb/LuRLk3utvJ9S78HnKTyY
         OeuysplYbc9BFL22pzz5smZobqlvLDiEyf85aFoX1m6hg4uWWJpY+DZcY60ftL9F2NVe
         9+10JiWuOdGGf6mOG4bxCUtamQso7EpysJNVw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136345; x=1796741145;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vMGZM3IXca8njoRUnK4jnT7mGR61ITv04X5+V0+N7a0=;
        b=D8L4+NPLATVXguoIZtrmUm2CKiT8zeghGGkinms6jKs5QlKDt7nvtLdE/Q4Ez8Helv
         6BV9PGmA5Kzg1xE8rNH12OSqdAUF1Kzt3mzeSP9WSI8HUvMP+Ngtwr5djbSiItO03eMB
         5YPQjKWi+rh7FP6Cl5RzZLrFoU7r4bGT7CPRd3X7rPMmsr1+hwb+wFpbWPHHw4AP7+jQ
         YMGaZtcam+561kni3iMxtsgRXLW1Zss/noQxf27G/x7Oy2lnaddkmap0H2VavyA+KEJ7
         qQRkAsloq0YzPSSLqHvdtyWOVJnoeEhtkcS1oG4J2f9CCAWIXsFvorNS+nGOX/mSQXiR
         0wPQ==
X-Gm-Message-State: APuU4Z+FU4ke0ZNl6bnazIHvHVWFTisvh2LWczD8+7d7/WKtussAXbIA
	ysVURRkXR3L4dnDqhQJVVZIDjkBOl0p6EqrxpsBo8dfGnRC1waPLjnUv5uMjNv1yTQ==
X-Gm-Gg: AZFdTZfdnkJYXv0y7hkkI5uNWWfU/9Imgy+tctvOESunGxNbec25s8xIHBklknKS7wK
	0vZcB1Mflpjlt2z0ELpBHqC9b8+mtd0DvICJ6yeqjKSj17el3VmJCqUJT9XuKpwmcRZMqwOgGbo
	2c0V8+2rMtQ5D5J9uwwcMYjaPR++vG3pWJtMSsKVS+tSqS76CRuygEBwPy/cGttNVyMFBzvSoC6
	NbXQEKVBEcv/ZOrrE6M/YZ2y4SLlF9mNEQkIW7wq8YzeW2uGqPcBx4vYTJBBynIqRkh+9beaXBr
	+6rW8auxbrAP1LZVW/dSFCIJLHrZ3txlZmSv3TkELzdR/JEJ3IMP1n8ONS4t02rF7FQuY58v1ey
	rOeajY/QZds7Ai/M0CkOUIKjNwcDfv2PaYvEtF8dZhVug6FZCmiBQL5yNe9K1OEZe1pI+BRl9Sb
	/n6frE1kQVdWDeRy9W5QEbV2NMF91efX9ZoMQR53XjvPgnptGnc82VxigZIbgD8T9FYrPjT/BRX
	MceAIkbWUupxEHo7/04IjfOXDbk670df2tkIYdqQNwi3qRbXjc7UWINyARqzbi3DiX6nZuADT8E
	/xF3xxuO1h2q5Yc1+xLrlhkxXP9orXQNo+LEUlFbdqVpVQ4FwQvoVXEOqGQOGxHmD0cgSmfvZra
	svun29vcBZotNc2I=
X-Received: by 2002:a05:693c:87d1:20b0:386:a816:ca16 with SMTP id 5a478bee46e88-386a816ce29mr25508960eec.15.1796136344698;
        Tue, 01 Dec 2026 06:45:44 -0800 (PST)
Received: from yuanhsinte.c.googlers.com (55.239.81.34.bc.googleusercontent.com. [34.81.239.55])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71009234eec.17.2026.12.01.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:45:44 -0800 (PST)
From: Hsin-Te Yuan <yuanhsinte@chromium.org>
Date: Tue, 01 Dec 2026 14:45:10 +0000
Subject: [PATCH net v2] r8152: do not (un)register the PM notifier under
 RTNL
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-r8152-pm-notifier-rtnl-v2-1-38bae73975dc@chromium.org>
X-B4-Tracking: v=1; b=H4sIAHXdDmsC/4WNQQqDMBBFryKz7hQnomm78h7FheioA5rIJIQW8
 e4NXqDL9z///QMCq3CAV3GAcpIg3mUwtwKGpXczo4yZwZSmITIV6oNqg/uGzkeZhBU1uhVt87R
 1z7aZ7Ah5vCtP8rnEb3AcocvhIiF6/V5nia7qnzcRElbEJVFvmGtqZ+/nle+D36A7z/MHEA0Z1
 MIAAAA=
X-Change-ID: 20261123-r8152-pm-notifier-rtnl-76975ae76f7d
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 hayeswang <hayeswang@realtek.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org, 
 Hsin-Te Yuan <yuanhsinte@chromium.org>
X-Mailer: b4 0.14.3

If an r8152 Ethernet adapter is plugged or unplugged as a device goes to
sleep, the suspend attempt and every task waiting on RTNL can deadlock,
leaving the device unable to wake up.

In commit 5ee3c60c8d3b ("r8152: fix the wake event"),
register_pm_notifier() and unregister_pm_notifier() were added to
rtl8152_open() and rtl8152_close(), the .ndo_open and .ndo_stop handlers,
which run under RTNL and take the PM notifier chain rwsem
(pm_chain_head.rwsem) for writing. During suspend or hibernation, the PM
core holds that rwsem for reading while calling wg_pm_notification()
(registered in wg_device_init()), which takes rtnl_lock() unless
CONFIG_PM_AUTOSLEEP or CONFIG_PM_USERSPACE_AUTOSLEEP is enabled:

  Task A (open or close)            Task B (suspend or hibernate)
  rtnl_lock()                       down_read(&pm_chain_head.rwsem)
  rtl8152_open() / rtl8152_close()  wg_pm_notification()
    (un)register_pm_notifier()        rtnl_lock()
      down_write(&pm_chain_head.rwsem)

Register the notifier in rtl8152_probe_once(), and unregister it in
rtl8152_disconnect() and in the probe error path, outside RTNL.

rtl8152_close() previously relied on unregister_pm_notifier() to wait
for a runtime resume started by rtl_notifier(). Without that barrier, a
concurrent runtime resume can race with the teardown in rtl8152_close()
once it passes the netif_running() check in rtl8152_runtime_resume():

  Task A (close)                   Task B (runtime resume)
  __dev_close_many()               rtl8152_runtime_resume()
                                     netif_running() == true
    clear __LINK_STATE_START
    rtl8152_close()                  autosuspend_en(tp, false)
      clear WORK_ENABLE / kill URB
      napi_disable(&tp->napi)
                                     napi_disable(&tp->napi) /* spins */
      usb_autopm_get_interface()   /* waits for Task B */

If Task A disables NAPI first, Task B spins forever in napi_disable()
while Task A blocks in usb_autopm_get_interface() waiting for the resume
to finish under RTNL. Conversely, if Task B runs set_bit(WORK_ENABLE)
and usb_submit_urb(tp->intr_urb) after Task A's usb_kill_urb(), Task A
later frees tp->intr_buff in free_all_mem() while the interrupt URB is
still active.

Call usb_autopm_get_interface() at the start of rtl8152_close() instead
of in the middle of it, as usbnet_stop() does, so that any runtime
resume or suspend in progress completes before teardown begins and none
starts until the reference is dropped.

Count the runtime PM references that rtl_notifier() takes, drop one at
a post event only if one is held, and drop what is left right after
unregister_pm_notifier(). Otherwise an adapter probed or removed between
the prepare and post events would drop a reference it never took or
never drop one it took. It is a counter rather than a flag because
PM_SUSPEND_PREPARE can arrive between PM_HIBERNATION_PREPARE and
PM_POST_HIBERNATION while /dev/snapshot is open. System suspend now
also resumes an autosuspended adapter whose interface is down, which
rtl8152_runtime_resume() handles.

Fixes: 5ee3c60c8d3b ("r8152: fix the wake event")
Signed-off-by: Hsin-Te Yuan <yuanhsinte@chromium.org>
---
The deadlock was hit during suspend-to-idle testing on arm64 devices
running a 6.12-based kernel, when unplugging a USB-C monitor whose hub
carries an r8152 Ethernet adapter (RTL8153) left the device unable to
wake up.

v2 was tested on the same 6.12-based arm64 hardware with an RTL8153
without the patch and passed with v2, along with driver unbind/bind,
closing an autosuspended interface during suspend, nested suspend with
/dev/snapshot open, and suspend-to-idle with USB hub disconnect.

adapter: racing pm_test=freezer suspend against eth0 down/up deadlocked
---
Changes in v2:
- Call usb_autopm_get_interface() before the teardown in
  rtl8152_close(), so that the runtime resume started by rtl_notifier()
  cannot race with it (Sashiko).
- Count the references held by rtl_notifier() instead of using a flag,
  which lost one if a suspend started while /dev/snapshot was open.
- Say how the issue was found and tested (netdev-bot).
- Use the chromium.org address for both the author and the Signed-off-by
  so that they match.
- Rebase on net/main.
- Link to v1: https://lore.kernel.org/r/20261123-r8152-pm-notifier-rtnl-v1-1-31e011a2ee51@google.com
---
 drivers/net/usb/r8152.c | 46 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c9bf..d34afb5a85ce 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -932,6 +932,7 @@ struct r8152 {
 	struct mutex control;	/* use for hw setting */
 #ifdef CONFIG_PM_SLEEP
 	struct notifier_block pm_notifier;
+	atomic_t pm_notifier_refs;
 #endif
 	struct tasklet_struct tx_tl;
 
@@ -7077,12 +7078,19 @@ static int rtl_notifier(struct notifier_block *nb, unsigned long action,
 	switch (action) {
 	case PM_HIBERNATION_PREPARE:
 	case PM_SUSPEND_PREPARE:
-		usb_autopm_get_interface(tp->intf);
+		/*
+		 * Count the references taken. The device may be probed or
+		 * removed before the matching PM_POST_* event, and a suspend
+		 * may start while /dev/snapshot is open for hibernation.
+		 */
+		if (!usb_autopm_get_interface(tp->intf))
+			atomic_inc(&tp->pm_notifier_refs);
 		break;
 
 	case PM_POST_HIBERNATION:
 	case PM_POST_SUSPEND:
-		usb_autopm_put_interface(tp->intf);
+		if (atomic_add_unless(&tp->pm_notifier_refs, -1, 0))
+			usb_autopm_put_interface(tp->intf);
 		break;
 
 	case PM_POST_RESTORE:
@@ -7135,10 +7143,6 @@ static int rtl8152_open(struct net_device *netdev)
 	mutex_unlock(&tp->control);
 
 	usb_autopm_put_interface(tp->intf);
-#ifdef CONFIG_PM_SLEEP
-	tp->pm_notifier.notifier_call = rtl_notifier;
-	register_pm_notifier(&tp->pm_notifier);
-#endif
 	return 0;
 
 out_unlock:
@@ -7153,11 +7157,11 @@ static int rtl8152_open(struct net_device *netdev)
 static int rtl8152_close(struct net_device *netdev)
 {
 	struct r8152 *tp = netdev_priv(netdev);
-	int res = 0;
+	int res;
+
+	/* Keep a runtime resume or suspend from racing with the teardown */
+	res = usb_autopm_get_interface(tp->intf);
 
-#ifdef CONFIG_PM_SLEEP
-	unregister_pm_notifier(&tp->pm_notifier);
-#endif
 	tasklet_disable(&tp->tx_tl);
 	clear_bit(WORK_ENABLE, &tp->flags);
 	usb_kill_urb(tp->intr_urb);
@@ -7165,7 +7169,6 @@ static int rtl8152_close(struct net_device *netdev)
 	napi_disable(&tp->napi);
 	netif_stop_queue(netdev);
 
-	res = usb_autopm_get_interface(tp->intf);
 	if (res < 0 || test_bit(RTL8152_INACCESSIBLE, &tp->flags)) {
 		rtl_drop_queued_tx(tp);
 		rtl_stop_rx(tp);
@@ -10283,6 +10286,15 @@ static int rtl8152_probe_once(struct usb_interface *intf,
 
 	netif_napi_add(netdev, &tp->napi, r8152_poll);
 
+#ifdef CONFIG_PM_SLEEP
+	/*
+	 * Not in ndo_open(): this takes the PM notifier chain lock, which
+	 * must not be taken under RTNL.
+	 */
+	tp->pm_notifier.notifier_call = rtl_notifier;
+	register_pm_notifier(&tp->pm_notifier);
+#endif
+
 	ret = register_netdev(netdev);
 	if (ret != 0) {
 		dev_err(&intf->dev, "couldn't register the device\n");
@@ -10308,6 +10320,12 @@ static int rtl8152_probe_once(struct usb_interface *intf,
 	unregister_netdev(netdev);
 
 out1:
+#ifdef CONFIG_PM_SLEEP
+	unregister_pm_notifier(&tp->pm_notifier);
+	/* No PM_POST_* event is going to be delivered anymore. */
+	while (atomic_add_unless(&tp->pm_notifier_refs, -1, 0))
+		usb_autopm_put_interface(tp->intf);
+#endif
 	tasklet_kill(&tp->tx_tl);
 	cancel_delayed_work_sync(&tp->hw_phy_work);
 	if (tp->rtl_ops.unload)
@@ -10364,6 +10382,12 @@ static void rtl8152_disconnect(struct usb_interface *intf)
 		rtl_set_unplug(tp);
 
 		unregister_netdev(tp->netdev);
+#ifdef CONFIG_PM_SLEEP
+		unregister_pm_notifier(&tp->pm_notifier);
+		/* No PM_POST_* event is going to be delivered anymore. */
+		while (atomic_add_unless(&tp->pm_notifier_refs, -1, 0))
+			usb_autopm_put_interface(tp->intf);
+#endif
 		tasklet_kill(&tp->tx_tl);
 		cancel_delayed_work_sync(&tp->hw_phy_work);
 		if (tp->rtl_ops.unload)

---
base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
change-id: 20261123-r8152-pm-notifier-rtnl-76975ae76f7d

Best regards,
-- 
Hsin-Te Yuan <yuanhsinte@chromium.org>

