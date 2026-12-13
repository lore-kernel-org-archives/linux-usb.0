Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201783;
	b=dBtgzbUrdkblJ9heMPm3KxMKUwk26SLWDbdTqXV4DnVScDJD7Q4ueY+cnWfpC8BVX4Oq
	 6ZxxuCPXjnJc+eK6CUOv/jJj4VtaFXzwUECb02jBYJ89KwFvIL+5WIPVE+eTuC99lr247
	 GqS5H2apFYR086jHN6bWFuJiMmMdJw6An7A/jRDyMFNJDeq4bAlflXlOggWeb8UxY4pfw
	 UG4BOj+EGMrUkoRn76dcYRPE8Ja5SE9JdP0ZC4LMZZVaseszhmOCJl4QigA5ie0evZXiP
	 HVC012JFU5eBq2DfYHq3/ZDrj74MuW9O9DuSxmIRLz/E+b7MSo0HljhvhyumRnaWnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UPWxEEqy8E0NJWqifzO2/Cdo6ELizgCKP2Lq4E7ZPww=;
	b=nxTUJBp/8qt1IeiKp6jl6vAjpiG40FEEWSRxdQcyV5a9ThAfgUZRyIab1MEZl4bR2kcC
	 8DfqEoOZM3WOBfvc5IjiFVUFjA+oFANbOho9gWUIf3WpmNOJKn/QOnkNiK0ED/20SiQD4
	 hWc+/IvDrwV0+r0l7yZXUMEThfC9ZmR4DTq6bCGic656cG08H5VDB1q6GIvmg690VNYQf
	 bk9pHMUfly/VWAXoxbcgw0jWN3HZeHwgM4pJXkgoQzPn5k0m9Q9r/AbTZFb5yKRLwWaz3
	 gWMWUM7cu9nUmjoU/M5ikcPNj9FesZmkkVonnhmMZsV4w/Rgwgk09/itWmq4xwTCFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NisOdGg3;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEEB606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 22:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEEB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NisOdGg3
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5364042eecfso37712611cf.2
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 14:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201781; x=1797806581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPWxEEqy8E0NJWqifzO2/Cdo6ELizgCKP2Lq4E7ZPww=;
        b=NisOdGg3Dc1H3/7CpXkm570JC0efhVcSnL1YivVURiDmMM7UdluIbrz9tq+ZVt8G4O
         gfWtDPniOd+3Q0VYCd+XLRBR0EKgNAPl4E98aN1z/aUNbm8H7birYO4xlKvRyOezN4PH
         TqsM8xQNBu4BUg3cQ7uztrPGZB1SafEAklVvs6SZ57u/Eub0cz6JhJv5/K+fGtSzEDMa
         tXrfMJG9M4mvnbb3H4rMpPZvwsd6xn8d5JUSKqXEgJi4mJ/WMM1YnYh5stbh2LXDSXaB
         ZGtTyaKeMQXHLm5VOHwByKjD7hL1RZLiwKbzmhPujNY7LDnfJVFqWa+bB3fykiLzvh8Z
         GdcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201781; x=1797806581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPWxEEqy8E0NJWqifzO2/Cdo6ELizgCKP2Lq4E7ZPww=;
        b=okX4rQ+U/FH+g1GroBsaGmcxPwWROcaVli6QnIwUGdCEYiuHs4kIw+lxw3C8BjzQSy
         JIA09in2XfRpMEIyunipcpOzuT37tB60qcTSHpkA36z7R1ZlV4rK3m2sVZqXy0l8/vp1
         Hq78ceo1DBdXiGGqzhApIeTL8ftVRal/5e4LChACryJ/yaP4mYvMtULTO0aLLfTik+3m
         IoHlAFOsMOZhjHu9OWatutgMC0a5fxzUq2/ijqKMIHGhNTY0lI6+8Hz6rZ0lMQJBL8za
         EkumqpV5cl2pxPvNyMTddAca92jUzTRK0MmZCqkacPFit8Z8xBSU3QiZK3n1l13DOojr
         n9sw==
X-Gm-Message-State: APuU4Z8eNBqLFM9wXedHHsTR4LtkbCtvsx3950ENmiU4LE1KshRUlFLn
	btQN7pODLWzRIzfgFvMf1gPjPeQE0c4L+gbG0pzSMLODkrA0f4QU2HiRcbTWm8xk09s=
X-Gm-Gg: AZFdTZc0j1CntV6hMdCzYdMozrmSi229uOBJS89LlQCyHrvHz1WWNXCiT0hGoEQNiRJ
	hQE5BeFOHTjUoU00Dt2RX56rd7t8UFraWm1swF0rmNWLSU1P+nCJkG3PSfnB5LXY/q5pMU5JLM2
	8j4Rx76A2iFuNpzNYorMUUhyT/nUBQ/5W+VVstLOAjs62rqR32WzbpMqibCMY6zBvKjh/0TEtNU
	gl+Pg+rCgE0B2TdI8jvzsMbPq7ZZKBNNrChmD+zFxUmSqoR7ktUUfTwuzDPUUk9LzZsHKlWTIpH
	3zsmScZbeJ3LAW7nja9DdyQppimglip86b8HzL/x0cTDV0TMb0ZUj5GZcZQWQcWxKK0a+4aAEp5
	t6GedukP82AoN6m2/7dhbAnPRxBPx7uEIP+0Cf8LW2GL7hiuZxf1ZbWVmGhbs6gR41ESlZlhkVY
	qKH9HI61E9P1BIU+xm1DZuR80oTvz4szobnApEKgb3b5Kg+Ux8n0h+YbXaE0aRbM+pTTaRFG/+u
	3s1CS5DmcarVWHSMClHVb4yvfIYFy1EGREwTb8/aP8T1WKG4tjfxItaBP286cXP5G6y9L6OCBb4
	PqJ6kbvf+HzWWp+6vl3gwOf9lVvcWKQ/n5CCkEkAXQejAnBA
X-Received: by 2002:ac8:598b:0:b0:55d:385e:2817 with SMTP id d75a77b69052e-55ea9d8b9demr89946811cf.37.1797201781556;
        Sun, 13 Dec 2026 14:43:01 -0800 (PST)
Received: from [192.168.1.210] ([2600:4040:5e20:f100:d5ce:3ac3:9873:c6a3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd43804sm25708551cf.10.2026.12.13.14.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:43:01 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	konradybcio@kernel.org,
	"Adam W. Willis" <return.of.octobot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 13 Dec 2026 17:42:28 -0500
Message-ID: <20261213224228.2070903-1-return.of.octobot@gmail.com>
X-Mailer: git-send-email 2.53.0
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

dwc3_err_recovery_work() stops and restarts the controller without holding
a runtime PM reference, and dwc3_gadget_suspend() doesn't take
connect_mutex. A runtime suspend can power the controller down while the
work is still accessing it.

An End Transfer timeout during a disconnect is enough to get there: the
timeout schedules the work, and the disconnect is followed by a runtime
suspend. On a Pixel 11 Pro Fold, where the glue driver's runtime suspend
resets and powers off the controller, this hard-reset the SoC twice.

When the work finishes first, the phone survives, but the recovery fails
and leaves DWC3_ERR_UNRECOVERABLE set. The gadget then refuses every
request until reboot:

  dwc3 a210000.dwc3: end transfer failed: -110
  dwc3 a210000.dwc3: end transfer failed: -110
  dwc3 a210000.dwc3: Unable to recover the controller

Hold a runtime PM reference across the recovery, and skip it when the
controller is suspended or suspending. Take connect_mutex in
dwc3_gadget_suspend() and clear the error state there: the controller has
just been stopped and is initialized again on resume, which is all a
recovery would do.

Fixes: 1ff77cbefe5a ("usb: dwc3: gadget: fix IRQ storm on invalid event buffer count")
Fixes: 61575534fb05 ("usb: dwc3: gadget: Recover from End Transfer timeout")
Cc: stable@vger.kernel.org
Assisted-by: Claude Mythos 5.2 <noreply@anthropic.com>
Signed-off-by: Adam W. Willis <return.of.octobot@gmail.com>
---
This is the suspend side of Thinh's question on Konrad's series [1]. The
mutex alone isn't enough: a work item that starts after the suspend still
touches a powered-down controller, hence the PM reference. It applies on
its own and doesn't conflict with that series.

Tested on a Pixel 11 Pro Fold running 6.12.121 with Google's out-of-tree
dwc3-google glue; only compile-tested on usb-linus. The test toggles USB
data off and on through the role switch, with adb traffic and CPU load.
Over 150 cycles, 27 hit the End Transfer timeout, 13 of those failed to
recover, and all reconnected. Without the patch the gadget was dead after
the first failed recovery, at cycles 10 and 15 of two shorter runs.

A failed recovery still spends about 3.4 s polling DSTS.DEVCTRLHLT on a
controller whose cable is gone. Would it be better not to schedule the
recovery once the disconnect has been seen?

The analysis, the patch and the test scripts were written with an AI
assistant (Claude). I ran the tests on my own device and reviewed the
result.

[1] https://lore.kernel.org/linux-usb/axNb5k_VJ8ZQp301@vbox/

 drivers/usb/dwc3/core.h   |  4 +--
 drivers/usb/dwc3/gadget.c | 63 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 58 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 267c922ca1..456b32e45a 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1022,7 +1022,7 @@ struct dwc3_glue_ops {
  * @ep0_in_setup: one control transfer is completed and enter setup phase
  * @lock: for synchronizing
  * @mutex: for mode switching
- * @connect_mutex: for the pull-up and err_recovery_work
+ * @connect_mutex: for the pull-up, the suspend and err_recovery_work
  * @dev: pointer to our struct device
  * @sysdev: pointer to the DMA-capable device
  * @xhci: pointer to our xHCI child
@@ -1217,7 +1217,7 @@ struct dwc3 {
 	/* mode switching lock */
 	struct mutex		mutex;
 
-	/* serializes pull-up run/stop vs error recovery */
+	/* serializes pull-up run/stop and suspend vs error recovery */
 	struct mutex		connect_mutex;
 
 	struct device		*dev;
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550..c431e1650c 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4838,11 +4838,36 @@ static void dwc3_err_recovery_work(struct work_struct *work)
 {
 	struct dwc3 *dwc = container_of(work, struct dwc3, err_recovery_work);
 	unsigned long flags;
+	bool stale;
 	int ret;
 
-	/* serializes against dwc3_gadget_pullup() */
+	/*
+	 * The recovery stops and restarts the controller, so the controller
+	 * must stay powered for all of it. Leave a controller that is
+	 * suspended, or on its way there, alone: the suspend stops it and the
+	 * resume initializes it again.
+	 */
+	if (IS_ENABLED(CONFIG_PM) && pm_runtime_get_if_active(dwc->dev) <= 0) {
+		spin_lock_irqsave(&dwc->lock, flags);
+		if (dwc->err_state == DWC3_ERR_RECOVERY)
+			dwc->err_state = DWC3_ERR_NONE;
+		spin_unlock_irqrestore(&dwc->lock, flags);
+		return;
+	}
+
+	/* serializes against dwc3_gadget_pullup() and dwc3_gadget_suspend() */
 	mutex_lock(&dwc->connect_mutex);
 
+	/* A suspend since the error has already stopped the controller */
+	spin_lock_irqsave(&dwc->lock, flags);
+	stale = dwc->err_state != DWC3_ERR_RECOVERY;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+	if (stale) {
+		mutex_unlock(&dwc->connect_mutex);
+		pm_runtime_put(dwc->dev);
+		return;
+	}
+
 	ret = dwc3_gadget_soft_disconnect(dwc);
 
 	dwc3_disconnect_gadget_sleepable(dwc);
@@ -4870,19 +4895,20 @@ static void dwc3_err_recovery_work(struct work_struct *work)
 		if (ret)
 			goto err_unrecoverable;
 	}
-	mutex_unlock(&dwc->connect_mutex);
-
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->err_state = DWC3_ERR_NONE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
+	mutex_unlock(&dwc->connect_mutex);
+	pm_runtime_put(dwc->dev);
 	return;
 
 err_unrecoverable:
 	dev_err(dwc->dev, "Unable to recover the controller\n");
-	mutex_unlock(&dwc->connect_mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->err_state = DWC3_ERR_UNRECOVERABLE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
+	mutex_unlock(&dwc->connect_mutex);
+	pm_runtime_put(dwc->dev);
 }
 
 /**
@@ -5040,8 +5066,12 @@ EXPORT_SYMBOL_GPL(dwc3_gadget_exit);
 
 int dwc3_gadget_suspend(struct dwc3 *dwc)
 {
+	unsigned long flags;
 	int ret;
 
+	/* Serialize against dwc3_err_recovery_work() */
+	mutex_lock(&dwc->connect_mutex);
+
 	ret = dwc3_gadget_soft_disconnect(dwc);
 	/*
 	 * Attempt to reset the controller's state. Likely no
@@ -5050,12 +5080,31 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
 	 */
 	if (ret && dwc->softconnect) {
 		dwc3_gadget_soft_connect(dwc);
-		return -EAGAIN;
+		ret = -EAGAIN;
+	} else {
+		dwc3_disconnect_gadget_sleepable(dwc);
+		ret = 0;
 	}
 
-	dwc3_disconnect_gadget_sleepable(dwc);
+	/*
+	 * The controller was stopped above, and it is reset before it runs
+	 * again: just now if the suspend is refused, by the resume otherwise.
+	 * That is all an error recovery does, so a pending one has nothing
+	 * left to do. The resume also initializes the core again, which gives
+	 * a controller that could not be recovered a new start.
+	 */
+	spin_lock_irqsave(&dwc->lock, flags);
+	if (!ret) {
+		dwc->err_state = DWC3_ERR_NONE;
+		dwc->err_recovery_count = 0;
+	} else if (dwc->err_state == DWC3_ERR_RECOVERY) {
+		dwc->err_state = DWC3_ERR_NONE;
+	}
+	spin_unlock_irqrestore(&dwc->lock, flags);
 
-	return 0;
+	mutex_unlock(&dwc->connect_mutex);
+
+	return ret;
 }
 
 int dwc3_gadget_resume(struct dwc3 *dwc)

base-commit: 31c91301ab1b102861bc7e7ee422d88fa246b483
-- 
2.53.0


