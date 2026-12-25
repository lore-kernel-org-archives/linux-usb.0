Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230774;
	b=F6aZlX+Cfv1dcdyO1jCgeaqSELGrWEaw1IMnrM3Ybef1klU91XS7NOfSEWkwnr+E1E7X
	 a08exdJdsslD8s2yeSIXpLlxbjmQHQ57g8Any/zo2/fa/uS/ubbR971ovU9ZOaVSeiyuc
	 AoKzPREkkEF7RhwbPwCruW8Kf14+O9gObLyGY8dzwzfxroqj6ETrIFPVBTpEnEuEftjOV
	 +cLedYfxdeoz+AL4olfyjhEXulGRBNnMCCn93n8X3XCzie6zQhHEX2jogp37ZYy1inEr/
	 tvryHTo1La2e8lFEZ7uj3z42+EA2wDkXL4E6eO8iEew+eA20x8dCk1Iivuy+Qg7J78Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
	b=3krkRE3nYZDoX8HThuAKmd8cJaJz1AAyDwfykUjgSuictMFjHucZ79ahi5GFTOMshbMv
	 P1KidlEvClfRqhmxK1Xzq05HMHy6qfhA+zWY04W1zykL5cp7w70qyBDQM1sqos4I3XC9S
	 84Zc6wxuyJADt5K14+wSnKgED6LFgoSEGSGcvD3vwgunyaLOGgtiSOZcTBQ28aTf/QXsd
	 8Vngrp8/3BqId4LCTgtdyk3pjrBQQJM0S0j8T1fUFHKKrFEs3OffLfyc+RWUDIRPBLPvs
	 xaNOpyn+TZmSgZNTBBECVEzYUXtG2Y6B8K8VbtKW+suxF4c99hz/GL/3s+g2J6Fdasg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnj6nRG9;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96732606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96732606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnj6nRG9
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b586179dso2011924a12.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230773; x=1798835573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
        b=pnj6nRG99IJ77ZKL7rlzLVZwwCkIan0m4QrEGDQ943VQr5LJzNBBunARufP3Wl0vWi
         eVs/UVvAM8HrlJGpdMYrbwguMXE2TBrqyWQB9CRMVPu9FcfcTv0pN1yFdlpsJ8xbU6Bk
         LeHOXfDGQxHiKGmXS3dyczhMgR01y9b+HHFhWuYM2orrePk6EVuvmEW8A/wdiibdROwa
         Pg3Wc/Rc+ohee93EeMvPZZGFtuwELzCFlLx3dj1bxbliXJe1GWta5t7mtMBMQDFfZOX+
         6G7xLNgmjp+F+wO0idIvS19wHusNI4kqcYNLUa/wX3RmLPI3/JiKXbrURpcj0EjFyA9P
         UdIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230773; x=1798835573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsKo2kRh/NC1aG2km1d1ZJ/bmOnnJy7t14CBaeFB5KA=;
        b=U8Z8kmn/yrz9JelZSATmsc8qZWvDJI3D9IF8yxb39ZmskTQJQfurmQ6mkXaDcvUvBa
         ZDTCmlutXCNSeH9Vg8nfLArYQPnkSYCcZyVH8jvhxFU0wUeas4rCdyUwOoQmIU+Wfb6B
         lDwSuMxQ5AoqSxyyQl6Irz3YY08VpsXWzj4tbCGJ79vzy7RLW5AMdTifPM4hcXh0wZOA
         lhu6pFMkQRNun3Y2acDfytp1JItXbF5jVXiYgZsjmoAMWdslh6MH+2VJg0dqgd4lA8qU
         XowG5iw3GhjG3mp68TjGx6pnQeUo6QKsVIuXUJMZYT2ZlwIbYrE7+Kv7MLFpbLN7obXr
         TqKQ==
X-Gm-Message-State: AB4q+uHPYxgTI5AiARR+zJ044SUp7NJkbOJFIO461unp1ArC8ljwl/8q
	o8bdJx7LtxAJfbiJRgkowjgtjmgmxfAoBx0jyeaAGbcuRGI6UVpxDBQ=
X-Gm-Gg: AZFdTZe/v9KuMYkyVgUanE3CjtkO6hLgjElBnEwluXBPrD76lJK+e69CNvEwXwwL1pd
	XJzi7k2Ft9WFBEysSbyzAXZJCHCxEZOw1Yo6Gn6abBtu/2hCo0xsUlFMr78T6Q8eF8uUpwrVkb3
	PGuEWTac/LZMkprECCWZzA4z5nWqHvE2hXkRSVK/7h89YMTaoh9hrCDPdXDu2arbcvtlgtHNILz
	2vsLkFhcVaFjbEhNmSFJtVMHipvo+gdHWV+5r0xFr1DlG2cKQESvwFrBHavxCvbBdgYLxjCi4BV
	mwOOKSINmdmt2//nIsy1vLxXQaDrISvPF8U8iPFc9Y0BnmvCPBoJp7/qnX/qC74XqPYpWbWJx3J
	fBxqrbKkifXgkRLce/1P6kXcv4nQCi7ZwN1Lq5Xk4iqidG8RRy/P61Wk7MNjASVWk06zCo5qNEb
	MHnUQN6RGRybG9Z2vdgo8vDJj8yWQtF9o/zRisww8rhSD3Blw7iCuq587kD6BJEVXw+6Q6zVs60
	vbWljb3JmMZARVqLvwAo3Xy9bnCwGyM0obn0HXrHNy+t0o6aSMaYHD2Bs3batgBWM9Q+kkH+UiF
	ciGMPO75b76PDaXFM3DfspkTRlignXzfBSz/evKFIyQKDEw=
X-Received: by 2002:a17:90b:1e53:b0:3bb:9c32:1b14 with SMTP id 98e67ed59e1d1-3bbada2780dmr8229222a91.14.1798230772900;
        Fri, 25 Dec 2026 12:32:52 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm15304441b3a.32.2026.12.25.12.32.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:52 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.4384-5-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_poll() tests dev->interface before it registers with poll_wait(),
and the status it returns after that is built from the lists alone.  If
the interface goes away in between, with dev->lock dropped, this call
returns EPOLLOUT or EPOLLIN for a device that is gone, and the write or
read that follows fails with -ENODEV.  Test dev->interface again under
dev->lock before returning the status, so that this call reports the
disconnect the way the first test does.

This does not change what a caller that is already asleep in poll(2)
sees.  The endpoint disable completes the queued requests with
-ESHUTDOWN, rx_complete() wakes the queue, and the next call to
printer_poll() catches the disconnect at its first test.  What changes
is the status of the call that was running when the interface went away.

Use wake_up_interruptible_all() for the two wakes as well.  The fd can
be duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.

Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabled and returns error")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 32 ++++++++++++++++++-------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index df9b862..4a62a11 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -808,12 +808,25 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away after the check above, with dev->lock
+	 * dropped, and printer_reset_interface() wakes both queues to bring
+	 * a caller that is asleep in poll(2) back here.  Test dev->interface
+	 * again before returning the status, and report the disconnect the
+	 * way the check above does instead of the readiness of a device that
+	 * can no longer be written to.
+	 */
+	if (dev->interface < 0) {
+		status = EPOLLERR | EPOLLHUP;
+	} else {
+		if (likely(!list_empty(&dev->tx_reqs)))
+			status |= EPOLLOUT | EPOLLWRNORM;
+
+		if (likely(dev->current_rx_bytes) ||
+				likely(!list_empty(&dev->rx_buffers)))
+			status |= EPOLLIN | EPOLLRDNORM;
+	}
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 
@@ -938,11 +951,14 @@ static void printer_reset_interface(struct printer_dev *dev, bool gone)
 	 *
 	 * A reader or a writer that is waiting for the interface to come
 	 * back has to see it go for good, and printer_func_unbind() waits
-	 * for the file operations to finish.
+	 * for the file operations to finish.  The fd can be in more than
+	 * one epoll instance registered with EPOLLEXCLUSIVE, and a plain
+	 * wake_up_interruptible() stops after the first exclusive waiter,
+	 * so wake every waiter.
 	 */
 	WRITE_ONCE(dev->interface_gone, true);
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


