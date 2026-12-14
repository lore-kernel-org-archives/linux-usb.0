Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209294;
	b=ERR5+CDl3BBuI1WognESrGID2rXUrDhluOEn9MjmgMYGuPbrKx7ZfjJLo+LahPqc4+EO
	 0My9hpCgRKBx+n2H9AQiuYNNeA27vgzefsHYwsHhAqQHYXO4Kc6z+xhedxjh3/UfeR43m
	 GF/g9J9bxygouTWTyVv0ukdYBLfaL7MzE80b63C4mqfRXUMpRiUO/uiFTQmti+cAV7uOP
	 IEkkmv2fwSFGfQt41OGkC7I00Qy93wU6aLoCcFEWPLcwXt2C8ugKuU6wBFNP/gFraFKZP
	 bneyzc3c0PtSIfyoSMI0oV6Ag7J6oqLnUaeRzpMbjAAJNiDwNoyPWEVvngMBkz+4BgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
	b=aVYrvw7WrMEaETBZE7aYrYTYqMCsrxFYBk9rRnfEObgEPkjRF3RLr/bC07UHq3JpaHk5
	 CD63zfS6kJEPqI3BgwKp55BEtWND5CfbEcxswGCFstEivZAopEbc1amQe5+Y71I09r7wQ
	 PYA/ALgDiPsB0MSoadADrRiC32vnOr+gjvxkUCazM5IPZOTyEcndhhx8PW5gBjpW5J5Ng
	 o9BIQyI/OWex6kyQ9hz2NsPXPcmDwlugCfc/T3GJDit078g2yHSbjogu7pgWmSvmtLHZX
	 zO/wqSplNJnroFG2frcDTK3onh7D4II912XEs6dF+LlUBlZDTE25LICRZSOFIXGx0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaV0ZP38;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9888A606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 00:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9888A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaV0ZP38
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365f9a04c5so37399811cf.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 16:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209292; x=1797814092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
        b=aaV0ZP38NUDUUH7wpeU4my0WlXs7fPhtSkK91z6J8HgmzGmwsgkc/lvtorzpwZSRb/
         SYhkRcd9NJTnjQrPINarILCRviugD0SR/3DpyMPGBRDdfcQgtdBCXlvFs/CFtsmfxVyO
         taKiAVWwX2HvoyRoG/rqmzTJiakEgeJCLGW9pxfxA2/VN3lY347SKv9PQvUlVgDk4VG1
         FuqBTh9a3nzPPebjXeoQm39Cx+a/dzqAsjRJUcmopSTu3e57ZHUzEyQXQioGF5bU3sIG
         yXuTq9CZog+ios5/zfD/yWE1JIvggHShC9SwSUaFr/B/jECQelLOuHMoNxQTIMD9FV9E
         hevQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209292; x=1797814092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPQkg42dv/MnRG6q5AxBNDXdJaq4FNYMNZ3maWLr8NY=;
        b=QsytOhRx9jD5hRRKIbLg6OQ6APgLrAm/51EnRut4Q8ot6Sza6ahnKp5/CDR8ipMOva
         WJzo7itW+3hFv51wxPX5sZVG2MSFkSG4K8zemlfJ69Jz1uCZKlS+I67TlnU8ddp0wPsE
         XHBSKlGlvS+cUIdQ+VFY4TTA66Rba0DaowqcLujkWOeHz/oDXBub7NvcXPn6gtiPtbw4
         Dfs2khgsJt9sZusV0sRtJPXbWCzGdYkr9y0+kDzYJGBXpN31hxcFsRZ/4XDUuNqxm9Ep
         dj6l10sxXLrTKqH0DryqcgyHsRUqOG4BTO4wMkKeyF6qjaRsGLBKqFTTVrJH4WIKhK30
         nc4g==
X-Gm-Message-State: APuU4Z+MPGFe00zG+z2i0U+VQ0Us7Dfzkofe9zaAWu0j2hQAgIMXD/Ap
	TcA5vebvFW+j6MYO/TPK5iNoAPvqjVlWLuEFF/4Wy/4YqRdiZQvfbh/6
X-Gm-Gg: AZFdTZfVHLEas+q/GTkPkDz8dD8j/0/r/uu06Mziu65JX0DqiyHcYykVkLkN1o279dI
	iUSj+aQcvlV0xJoOJNsitzpz7DG8Ys9QqupT275bYNJxcqxHRy2Y2/w2ZVmM7ryv7uMU+lxD715
	XKPVsQQn/ee4Fb0CWFOu0CMHHDfi4A+t+DcZCi9f+3eT8a/SoFcxfFCJGXiPPBH9Hjnm8l/cqEY
	Umtmh7n66WWJDawaPQC8yu0COEGsVjyzwYtsND21rsQaZ/COKF4oLxW7kNKZxPvfwNLHfRfwQ2Z
	n7cDHIm7U83+dXHzLBW3YlNaczQWqqy4hP18LJxlJDdoJkGpUPYdqvcqeHz7b9o3f/4Si6qpkbW
	a0SJzCpw5a1Y6mX89g2cFrH3xMQgOTa4LbGJLtMDSgIdvCJdblzLiAiF1S8FidW8VBYeXK5hUBi
	UJGk1xTiotQOL7aZlblov+ch+DJw/vG523BAXYnkh9U2X/DHH5UB+ueFypyulwrr4RxRu8S0UjT
	dC3v3OstlXhf+K/HkXnxIpLlHS5wrQsXTU8RMhXH4YdJw5PchKylNsQVfnc1wMPDdvzyuMP/k51
	ce0uDfgr3jl8C3ghONrmDlu6aBCw1olb4oshFVy0udC9xUEJ
X-Received: by 2002:ac8:5dd2:0:b0:54f:8d78:4dae with SMTP id d75a77b69052e-55eab5e1f00mr80235821cf.61.1797209292534;
        Sun, 13 Dec 2026 16:48:12 -0800 (PST)
Received: from [192.168.1.210] ([2600:4040:5e20:f100:d5ce:3ac3:9873:c6a3])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd4968fsm28298951cf.12.2026.12.13.16.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:48:12 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	konradybcio@kernel.org,
	"Adam W. Willis" <return.of.octobot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 13 Dec 2026 19:47:03 -0500
Message-ID: <20261214004703.2160692-1-return.of.octobot@gmail.com>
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

Resume the controller and hold a runtime PM reference across the recovery.
Take connect_mutex in dwc3_gadget_suspend(), and let a successful suspend
clear the error state: the controller has just been stopped and is
initialized again on resume, which is more than a recovery does. The work
returns early once that has happened, so it also leaves a request that was
queued while it ran for the next run.

Fixes: 1ff77cbefe5a ("usb: dwc3: gadget: fix IRQ storm on invalid event buffer count")
Fixes: 61575534fb05 ("usb: dwc3: gadget: Recover from End Transfer timeout")
Cc: stable@vger.kernel.org
Assisted-by: Claude Mythos 5.2 <noreply@anthropic.com>
Signed-off-by: Adam W. Willis <return.of.octobot@gmail.com>
---
Changes in v2, all from the Sashiko review of v1 [2]:
- Resume the controller instead of skipping the recovery when it isn't
  runtime active. Skipping dropped the recovery in OTG role, after a
  refused suspend, and during system resume.
- Clear the error state only under connect_mutex, and only when a suspend
  succeeded. The -EAGAIN path is left as it was.
- Don't clear a request that was queued while the work ran.

v1: https://lore.kernel.org/linux-usb/20261213224228.2070903-1-return.of.octobot@gmail.com/

This is the suspend side of Thinh's question on Konrad's series [1]. The
mutex alone isn't enough: a work item that starts after the suspend still
touches a powered-down controller, hence the PM reference.

Tested on a Pixel 11 Pro Fold running 6.12.121 with Google's out-of-tree
dwc3-google glue; only compile-tested on usb-linus. The test toggles USB
data off and on through the role switch, with adb traffic and CPU load.
Over 150 cycles, 22 hit the End Transfer timeout, 12 of those failed to
recover, and all reconnected. Without the patch the gadget was dead after
the first failed recovery, at cycles 10 and 15 of two shorter runs.

A failed recovery still spends about 3.4 s polling DSTS.DEVCTRLHLT on a
controller whose cable is gone. Would it be better not to schedule the
recovery once the disconnect has been seen?

The analysis, the patch and the test scripts were written with an AI
assistant (Claude). I ran the tests on my own device and reviewed the
result.

[1] https://lore.kernel.org/linux-usb/axNb5k_VJ8ZQp301@vbox/
[2] https://lore.kernel.org/linux-usb/sashiko-outbox-267396@kernel.org/

 drivers/usb/dwc3/core.h   |  4 +--
 drivers/usb/dwc3/gadget.c | 61 +++++++++++++++++++++++++++++++++++----
 2 files changed, 57 insertions(+), 8 deletions(-)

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
index c7d82a2550..b8742acc44 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4834,15 +4834,43 @@ static void dwc_gadget_release(struct device *dev)
 	kfree(gadget);
 }
 
+static bool dwc3_err_recovery_requested(struct dwc3 *dwc)
+{
+	unsigned long flags;
+	bool requested;
+
+	spin_lock_irqsave(&dwc->lock, flags);
+	requested = dwc->err_state == DWC3_ERR_RECOVERY;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	return requested;
+}
+
 static void dwc3_err_recovery_work(struct work_struct *work)
 {
 	struct dwc3 *dwc = container_of(work, struct dwc3, err_recovery_work);
 	unsigned long flags;
-	int ret;
+	int pm, ret;
 
-	/* serializes against dwc3_gadget_pullup() */
+	/* A suspend since the request has stopped the controller already */
+	if (!dwc3_err_recovery_requested(dwc))
+		return;
+
+	/*
+	 * The recovery stops and restarts the controller. Keep it powered, and
+	 * a runtime suspend away, until that is done.
+	 */
+	pm = pm_runtime_resume_and_get(dwc->dev);
+
+	/* serializes against dwc3_gadget_pullup() and dwc3_gadget_suspend() */
 	mutex_lock(&dwc->connect_mutex);
 
+	if (!dwc3_err_recovery_requested(dwc))
+		goto out;
+
+	if (pm < 0)
+		goto err_unrecoverable;
+
 	ret = dwc3_gadget_soft_disconnect(dwc);
 
 	dwc3_disconnect_gadget_sleepable(dwc);
@@ -4870,19 +4898,23 @@ static void dwc3_err_recovery_work(struct work_struct *work)
 		if (ret)
 			goto err_unrecoverable;
 	}
-	mutex_unlock(&dwc->connect_mutex);
 
+	/* A request made while the controller was restarting is for the next run */
 	spin_lock_irqsave(&dwc->lock, flags);
-	dwc->err_state = DWC3_ERR_NONE;
+	if (!work_pending(&dwc->err_recovery_work))
+		dwc->err_state = DWC3_ERR_NONE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
-	return;
+	goto out;
 
 err_unrecoverable:
 	dev_err(dwc->dev, "Unable to recover the controller\n");
-	mutex_unlock(&dwc->connect_mutex);
 	spin_lock_irqsave(&dwc->lock, flags);
 	dwc->err_state = DWC3_ERR_UNRECOVERABLE;
 	spin_unlock_irqrestore(&dwc->lock, flags);
+out:
+	mutex_unlock(&dwc->connect_mutex);
+	if (!pm)
+		pm_runtime_put(dwc->dev);
 }
 
 /**
@@ -5040,8 +5072,12 @@ EXPORT_SYMBOL_GPL(dwc3_gadget_exit);
 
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
@@ -5050,11 +5086,24 @@ int dwc3_gadget_suspend(struct dwc3 *dwc)
 	 */
 	if (ret && dwc->softconnect) {
 		dwc3_gadget_soft_connect(dwc);
+		mutex_unlock(&dwc->connect_mutex);
 		return -EAGAIN;
 	}
 
 	dwc3_disconnect_gadget_sleepable(dwc);
 
+	/*
+	 * The controller is stopped, and the resume initializes it again. That
+	 * is more than a recovery does, so drop a requested one and give a
+	 * controller that could not be recovered a new start.
+	 */
+	spin_lock_irqsave(&dwc->lock, flags);
+	dwc->err_state = DWC3_ERR_NONE;
+	dwc->err_recovery_count = 0;
+	spin_unlock_irqrestore(&dwc->lock, flags);
+
+	mutex_unlock(&dwc->connect_mutex);
+
 	return 0;
 }
 

base-commit: 31c91301ab1b102861bc7e7ee422d88fa246b483
-- 
2.53.0


