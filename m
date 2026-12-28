Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477311;
	b=hEQx1sdXkBmvxsinVN1+61AacjuGunx2e+kvCYHGEDGKwRVGMSUgF102zWh2VQGLFv8G
	 Hym6vnO91jG7raTVEgFhe8n9lm6aSN4+5zGBL0yaParTLb8bleMZXSVI29D3VtDaOTlaX
	 Ng0l0d9gGH/mkKz+mhwlsvUA8fPh6uCNY32jeVRpaH4jlFCMUNKX1CZWfYJOO7KcfAxdp
	 LnGZaJ+KnimbRnK6ApEmAJr4RcvgMT8sUnoowMQQjQ9h7TSVIEBPUSF082sfVuyq0k7ri
	 3LuGwdtD5Np+jfr2ttp9fMfoAIK+xVnLVf8JjVkTQMAVVpAOjX9DVwCPSHAJ9smhcwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 Received:Received:Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
	b=CGh9LMD0WH8svys7CfM5jToS5+jIJUfPjosstCnbuA5uWS1A0Bxc6qExsJHHE6i9lc7/
	 nzzwe2Rv9FSH1AMVeFB19UF5ST203YyEP5Vz1ZsYmWEowxA2nk1T800O4d+jiipqcsNp5
	 TqJ8VWI/aFKV81eUX4ZV+0JT7VULLQwq73yN8Leav2PnFqrtr605klwpwOkbnNijdRFHY
	 W+rEUzqWdXXRrKuGRkfiAx7yBs+lt0CZHbh5j2paEuvkQTQOdzgvQW0mvEgK6mljxNmKT
	 v//pr2Ub8QdY4cE1Mm7NyPkLQTUDJJJZ7Nve27vlxxiM5spPYccthvcWoNKKbXpZ73w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C29A606A335
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 17:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C29A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmAyFLFD
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5604f82e240so76871551cf.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:01:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477310; cv=none;
        d=google.com; s=arc-20260327;
        b=OJ8tSXNa1TaijfiHMBh+OvR33eu5toRXgGa5qfJQNW9BounY4UoHlIrCGkMkTE+Vym
         Dq2U8TB3ZHlu7r+rouE+HApme35E5sUV/RyEzHetrzbdqQ1Pwmt0ubphOHi0Q/QhBqGA
         Kcqom7+1gCV7MausJoIcXCAIzMFZA/vPuI+OF9R9H1O3ZitGqQ56vLN64WOGH/NQQGGM
         Kh7xNQfL/QqmnQsJ355x3obV5T4WTvZgD3/gbu9ToPB+lfneVASQQ3lDpqME1YpARfCK
         WedwHK/v72CaEBIIMz3XUNBDHWDcpojZZ7ekNEs68VZQbwEGl3FvC0yaBqy9o+HNIn3g
         ijCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        fh=S8v3Le9gw9+sFPeAW/6/Tzl7lVc/z/MSEzDG39C2bF0=;
        b=KtaLxqDazX99JuLb0cZ11UJfmnuX1coLvsueu3Ephw35oQePMUKX/rzed7orUqo/yG
         u6X9l64y/FRL6oOegqfSpEBKNXkUHqpKthHQ2JIbutN9ax9g2JcZ18FXDWBwOtNcat1Y
         sGWYBNGENdppHF5acDmjAa8tDpzsVVgjvvRcqYGqDb5mllKppK2eMm4gyNrN4/6FW64I
         PffzBynN7MaMBlG1yT+vUDxETg+bBRkEJbOVvDEjMDfnklvxO8WNggLEk82W5Qv+LiWW
         9Zu5Yyquu4gtT76YwEXFDFesqU58sVgpgnBz1G52pZTTDq7Qb4rt2koVe8VGL+4CcMlE
         PUsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477310; x=1799082110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=QmAyFLFDmn8F1PyQ4vZB38ibzr99FxiZBEusKtyyc6Yig0uxAR6gDZLQBvt4fBKm6A
         NVadxl6JIrj9e2fDkZRgv6jbBMO9hBejO+OwtVoYBjpAZ8LqzA/Ede96HO0dKwvHEEbX
         QBRnU+RM2LPIdwtQ/odD1uJRfobasT+jOcU3dolqBq5GC+Gc9ZZ/FqYbN++jv/8BbFkD
         5iRvMHwhY0pFTKgZhXzm++IS4g2I2rtjeyi+jCeMGgZjsnQok0XyOpahnQ/Wr7rX9eOQ
         JKYYgYOQlNjZmxlepZHLpoMVrF/KqYNsucqqsyNP2zgMqnOLfjAIkebNSOmTSfH1rTkg
         k+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477310; x=1799082110;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j/emUMjprbdgP0Uf34KdAFMTHOLakmK2xBQ+4cd8OzY=;
        b=gypzVQyulZPQdFqlntuYtydWQgcN/wKeKBjbo3rP3M71HD1Btb5Df5FB1NSeinAy9s
         go8xz42i7FCPfcuVETdBJo3m9hvcpZQpANXlvKoy0g0pLffnBxTUDnNw/lXhgEZcEV53
         hO1hisnW+ZmtUz3QiFOIhpv8alKh0FOvaFtN9fX/cOVrsTsFyFHDMs6usCnchB1X8W+B
         5q/UrLdOqaVAfSm88U+ElM76JK5j2h2tBKqyZOQiOEWig4Yqwu4a6DJ6zFSKAQTm8D6g
         eWJFbg1NPlnNkuvOTpTweccbPd4k9xNT04Kg8chEseiY4gZuBGLcbsgKQL4iErdPWWT3
         9Vww==
X-Forwarded-Encrypted: i=1; AL+hErEq+lhL/BKdfcFcQTu9yAi/sqTAlN3GLSHu7MLDW7CNHCYAh66DRWOpQNdV5QGJetLdHO51k86jSgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlzfdrnC3bhTQ/Wr1oJ/w+CBSnaUDRbDUBiMjO9rkgl831/CMz
	U9by8M4Vx0hK+AzSHpoCjxINbG/nrN2KOijowAKe8MSaA5t3q4may3Wmn328AO5ZxXy/WOU3di5
	VRfDYHIIFYIDMDDEwepoCkNwPA0VrWto=
X-Gm-Gg: AZFdTZe7fiLRA8c6nePGqGUnI1x2559YxyhrizCLRZGjK7ULL+rjthUpkezYhsxobKM
	r2bW4HLoqrJuae/s/XciyMN7zVohM6iVgTMKDBf+0ED8PBBqWi1o81+DGUNtBA3IO7LyNcrtEP+
	zsoE3U9/msYDwhYinF9xXBCCVQRHxYo7hdHpkS/wDz58b/2nrU8WmObZveMvfOB4nY0LrtFObYm
	gxGMsea05t6phT9JTL6xDGxs8ERa34Sk7mB6fOboUCUAXTsUjLsrqR6z6+023r23Sr44qwiuAt6
	rgLCh1xCTIFLau6OZ6SSU7py4C+Deef5W8Hj2YA2ajjrgrBLrxQHZ5GLSlMHyZeE1p7i+OIs+VI
	9ng1B8UkEeQ6Enq42VNwpbih4F9eVOeKm6prfTiSozpf9kehBATkdYAk4AHvDA412U8h+anAIx2
	gck6Y=
X-Received: by 2002:a05:620a:c43:b0:958:d361:defd with SMTP id
 af79cd13be357-958d361e5aamr2554553485a.80.1798477309335; Mon, 28 Dec 2026
 09:01:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:18 -0500
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:42:26 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:41:07 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:39:02 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:18:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:35 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:45 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:55:42 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Uq_ng7uMHkxgJqP_rkNfXpjoLeNsjeSHdKx6WtA-cTEkVg02CwVl22ERGFY2HdwBtKAOUnxDbrMyBseRuuaRZjjPnySCwi4B9rab6PT_hUhwRam0veOs_hbDnLWPUP5fgL0DUKyQh405heopaS8fD2MBSgbF-MTJeLx4s_BZDqq5mRNKwS2hTgHuTjaP9LRYhyvgxzGZjdl1pJ8KkXyMjU6YhxANCeQKJIyWStkgz94mLe51tdF5yRbI-S8W9ojRw
Date: Mon, 28 Dec 2026 12:01:47 -0500
X-Gm-Features: Aa3M54oJLE65C3-F0s9E0dgwbzE8EmZeFEgyYL5s5owkmztKDh0RdfVQ2glaQQs
Message-ID: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
Subject: [PATCH 6.1.y] net: usb: ipheth: fix carrier_work UAF on disconnect
To: stable@vger.kernel.org
Cc: doruk@0sec.ai, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Doruk Tan Ozturk <doruk@0sec.ai>

[ Upstream commit fde39b8a521780391fb4e5bda2c0aa4928947f12 ]

ipheth_sndbulk_callback() re-arms the carrier-check work on any
non-zero URB status:

	else
		schedule_delayed_work(&dev->carrier_work, 0);

Nothing ties that to the interface being up, so the work can be armed
again after ipheth_close() has already drained it, and stay armed
until the netdev whose private area embeds it is freed.

On unplug with a TX URB in flight, ipheth_disconnect() drains the work
through unregister_netdev() -> ipheth_close() ->
cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
ipheth_sndbulk_callback() runs after the drain and re-arms
carrier_work.

The same completion also re-arms the work if the interface is only
brought down while a TX URB is in flight, and
ipheth_carrier_check_work() then keeps re-queueing itself once a
second. unregister_netdev() does not call ipheth_close() for an
already-down interface, so nothing drains it on the later unplug
either.

In both cases free_netdev() frees the netdev while carrier_work is
still pending, and ipheth_carrier_check_work() dereferences freed
memory.

Tie the work to the interface state instead of chasing the completion:
disable it in ipheth_close() and enable it in ipheth_open(), so a
schedule_delayed_work() from the URB completion is a no-op whenever
the interface is not up. disable_delayed_work_sync() also waits for a
running instance, so it fully replaces the cancel_delayed_work_sync()
it takes the place of. The work starts out disabled in ipheth_probe()
so the enable/disable counts balance from the first open.

Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
raw-gadget standing in for the device, driving the second path above (the
interface is already down, so unregister_netdev() does not call
ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
__run_timers(), freed by ipheth_disconnect() and re-armed from
ipheth_sndbulk_callback() via queue_delayed_work_on(). The
same trigger on a kernel differing only by this patch reports 0 of 15,
and the carrier check still functions across open/close cycles.

The reproducer needs an attached USB device that stops draining bulk OUT,
plus a link down and unplug, driven as root. It is not a privilege
boundary crossing and no exploit primitive was developed.

Found by 0sec (https://0sec.ai).

Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when
device not ready")
Cc: stable@vger.kernel.org
Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
[ jiawen: Apply 6.6.y commit 4a3f0b22d947 to 6.1. Its lock and
  state flag replace disable_delayed_work_sync() on this branch. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 dummy_hcd/raw-gadget QEMU test reproduced
ODEBUG: free active before the fix; the warning disappeared afterwards.
The test did not observe a later use-after-free read.

 drivers/net/usb/ipheth.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/ipheth.c b/drivers/net/usb/ipheth.c
index 17844c07305c..38bffe69aafe 100644
--- a/drivers/net/usb/ipheth.c
+++ b/drivers/net/usb/ipheth.c
@@ -96,6 +96,8 @@ struct ipheth_device {
 	u8 bulk_in;
 	u8 bulk_out;
 	struct delayed_work carrier_work;
+	spinlock_t carrier_lock; /* protects carrier_work_enabled */
+	bool carrier_work_enabled;
 	bool confirmed_pairing;
 };

@@ -216,6 +218,7 @@ static void ipheth_rcvbulk_callback(struct urb *urb)
 static void ipheth_sndbulk_callback(struct urb *urb)
 {
 	struct ipheth_device *dev;
+	unsigned long flags;
 	int status = urb->status;

 	dev = urb->context;
@@ -229,11 +232,14 @@ static void ipheth_sndbulk_callback(struct urb *urb)
 		dev_err(&dev->intf->dev, "%s: urb status: %d\n",
 		__func__, status);

-	if (status == 0)
+	if (status == 0) {
 		netif_wake_queue(dev->net);
-	else
-		// on URB error, trigger immediate poll
-		schedule_delayed_work(&dev->carrier_work, 0);
+	} else {
+		spin_lock_irqsave(&dev->carrier_lock, flags);
+		if (dev->carrier_work_enabled)
+			schedule_delayed_work(&dev->carrier_work, 0);
+		spin_unlock_irqrestore(&dev->carrier_lock, flags);
+	}
 }

 static int ipheth_carrier_set(struct ipheth_device *dev)
@@ -334,6 +340,7 @@ static int ipheth_open(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
 	struct usb_device *udev = dev->udev;
+	unsigned long flags;
 	int retval = 0;

 	usb_set_interface(udev, IPHETH_INTFNUM, IPHETH_ALT_INTFNUM);
@@ -346,6 +353,9 @@ static int ipheth_open(struct net_device *net)
 	if (retval)
 		return retval;

+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = true;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	schedule_delayed_work(&dev->carrier_work, IPHETH_CARRIER_CHECK_TIMEOUT);
 	return retval;
 }
@@ -353,8 +363,12 @@ static int ipheth_open(struct net_device *net)
 static int ipheth_close(struct net_device *net)
 {
 	struct ipheth_device *dev = netdev_priv(net);
+	unsigned long flags;

 	netif_stop_queue(net);
+	spin_lock_irqsave(&dev->carrier_lock, flags);
+	dev->carrier_work_enabled = false;
+	spin_unlock_irqrestore(&dev->carrier_lock, flags);
 	cancel_delayed_work_sync(&dev->carrier_work);
 	return 0;
 }
@@ -482,6 +496,7 @@ static int ipheth_probe(struct usb_interface *intf,
 	if (retval)
 		goto err_get_macaddr;

+	spin_lock_init(&dev->carrier_lock);
 	INIT_DELAYED_WORK(&dev->carrier_work, ipheth_carrier_check_work);

 	retval = ipheth_alloc_urbs(dev);
