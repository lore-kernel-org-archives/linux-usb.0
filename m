Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412202;
	b=rMgaLW+u6VlgKHPJXfDdIlH+a58rKaH9Nw/dSsfPpp3swHyvsNxMV5LOHWmkTkpeqgs1
	 n33oQHAfNoUkqkczpBBB173bz7sfvTHZqLeOTYKNcgeTTciyRL0K6i5nEkQZI93R95bhP
	 4mCJ2W2oz5x7HZ8hVbfd6pkG2vKBr5iSFd3wJ0zae93xlAX20egYpLbfKCkPzM5fI4VCj
	 o8srnAVvh6wasES+soRROocgP8a+7obs4aFInIFOwnGEMzCCbR8lLAnEGTXm0HlO0eBjm
	 FAOb+CZQeS/m7AydRBVLrr8DEyU+2t5noZCINyyCO4I2YulSPyARLkF1l76rLN1xL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
	b=xt8yYOJ/875sjf2cdpQ9sdKnVbtPQGmbWl3YryPHDU6Y9SeI2AgP8KJ+OXTA4u1bbs8r
	 HmICFqREGjP2+j2QDawpLDNeKMCKZog4NkiSjo4Yngd6oh/bV5B25NJ1Wc6pkQpmFKV4p
	 syVerbtEjig7bPPWBYS96sc5StxezpXVEnGHQEItpf2LGDn6R1UBfEW+nFtvmN/iIs33J
	 YJ5fpmPy90/uWaKEYalHnd5F8vMnrAaTTt1oyqPVl1BRo3IT4su7ybr9XwKaqcY+SY9dO
	 A/PdAsHxVdkUJssePrhvBArqEuHQrBb/6cMy0n50toXzDhCYcXwPDnuCa15p5ATChuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7PSExRS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2FC606A682
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2FC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7PSExRS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59f770a06so26539965ad.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 14:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412201; x=1799017001; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
        b=s7PSExRSd77M5rn9wyNXsFciQ/wHvyY2KOlrdRX6m8fjALIa1MC9E627us2/3+hGtz
         osNQ/e/83ZlS8It/dgBQ+eXc7LXZOuYVgZNlNkoI8NjLIXVZqOmixJ4Hqqvfkh5+Ixvg
         zDuwQC/SxD/7yb5MvlO3gqf5XIdX4VjFTv38+QYBMGnNSU5EB+K9Wz5n1nGv3Kn4XvUL
         Pvt8WoDj9a9FwROiiIjVXuh/x8sVbpC7b0ov1+mChcjErzRdirgCiIv4txk3KNS3tvPx
         ST0eN6KOBhQpz/P7EuHojkkDuTUDEmyy2tdy1QZxde6/nP6eY52GNNqvWx38qi/n2wc8
         cc5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412201; x=1799017001;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rra9Wtjg3Z3sSNqn6xHC7SGC7u4Sbip2VZnwnQ9O4V4=;
        b=I9cpXWXhUk/rAnwt3WtkwnjsKwuTHsXcCofaneAL6fPygz0dqXSG1iTzVmivl+gbVs
         LzUu1u499sOc9J1WYhyq7208+WYvcF2CW0wLI4QeSCSEfFXQWSNZg1NtGUMDpLccj4Je
         MeBoXeeazQwHhPs0e80FG06QQJLI9N0xrDleKNo1B3yTYVqPNAfkxCv8Rbeh5YsV2tUm
         deUq526N7Bdfa5uCMTviOBAiH9Bor3Hc+UGh8kyiC8KXbBmZmVNG7J80pE5OUaLcW680
         FRaA+fnK9V6Elpqd9R33nKPZpHUJB932rFVP9ZkpGI3LaEdf+xCcLpxhsJzKyn4Xlh0h
         FU/g==
X-Gm-Message-State: AB4q+uEdV5f4cOmOs2UXhc7zkKDmXxfkLLUbGV4zNCzqsyN9qu8FJxsK
	7N3G3e/+kN+hmOIyYSdjtpxL9n36svyfKR/qm88hluo5N1UimvxCUIEmaT/J1SJlPQWS
X-Gm-Gg: AZFdTZcdEQiir3gqcuNoBb+3y/COkmaoFOyFFJrCeMbLRhW+qAajy8w+tIhc8KFGSXP
	w6onDQn0jUuXIJXhF3co0dSY+omtVi718bg8RXn9SZcDfy9kn+LjGErAl937i8u4WCiR4hmmcrc
	02q0p++h2G+RTOITllyRuWnVRueOWWu78ERUDFmSy08DOehKYEal9G2RShOX8Dyf60Ckoa98fi8
	uxs/fcic9vjBBS0rmZIJugRhrbrdWyxR0wH5jDgb7MS2n1wuCu8QHJ/ToSLMrg//NONu6swCAdw
	eViDTMj0Q35mmn+9ahFzg7Bw8TSob9nWcVixInIh+KRhApm5rdUKlnUFYeBgyOySbA17JTRIEoa
	sUbBLxKC8O4lx+K8cmaZEQ8ciNNU8qlXLl8RXZF5dr3Lp/0N1heefIupLn6eKJqorbreddX3yQ9
	U2kbNDLe8Dy0+AGkTrMrBlKBhopWNrpDnX3DAsf0AzSW5YnrwOYkj4PNre/nWi604VMTIzIHQ8C
	YifKBKfRflIRK1jOlHPfPC2QCbTGZMriUed7At1LZszvw9WBHlnY0wSxBDSLrItLiHV8lDr1JCC
	L6rYjfJ9VdHtrP91/ilyoLEKW6si+x0Wp8EgXfQAL49rlXs=
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr127563035ad.23.1798412200935;
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:40 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject:
 [PATCH v10 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219813.1023.18292452997374925008@gmail.com>
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
 <179841219812.1023.10450969136779101254@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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

Use wake_up_interruptible_all() for the wakes as well.  The fd can be
duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.  That covers the
two wakes printer_reset_interface() does and the two the read side does
when it puts data back for another call.

Fixes: 7f2ca14d2f9b ("usb: gadget: function: printer: Interface is disabled and returns error")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
drivers/usb/gadget/function/f_printer.c | 38 +++++++++++++++++++++-----

Runtime, on this text: none.  A live SET_INTERFACE(alt 0) sent from the
host side through usbfs, with a poller asleep in poll(2) and a reader
asleep in read(), was run on the v9 text: the poller was woken by the
reconfiguration, re-tested after set_interface() had stored the interface
back up, and returned 0 with no revents, then went back to sleep.  The
window this patch closes was not forced, and it was not retried on this
text.
 drivers/usb/gadget/function/f_printer.c | 39 ++++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -639,7 +639,7 @@
 			 * The mutex is no longer held across the copy, so
 			 * another call can be asleep for this data: wake it.
 			 */
-			wake_up_interruptible(&dev->rx_wait);
+			wake_up_interruptible_all(&dev->rx_wait);
 			spin_unlock_irqrestore(&dev->lock, flags);
 			mutex_unlock(&dev->lock_printer_io);
 			kfree(kbuf);
@@ -667,7 +667,7 @@
 	dev->current_rx_req = current_rx_req;
 	dev->current_rx_bytes = current_rx_bytes;
 	dev->current_rx_buf = current_rx_buf;
-	wake_up_interruptible(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
 
 	spin_unlock_irqrestore(&dev->lock, flags);
 	mutex_unlock(&dev->lock_printer_io);
@@ -910,12 +910,27 @@
 
 	spin_lock_irqsave(&dev->lock, flags);
 
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
-
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the test above and this point,
+	 * with dev->lock dropped, so the status built here can describe a
+	 * device that is gone.  Test it again and report the disconnect the
+	 * way the test above does.  A caller that is already asleep in
+	 * poll(2) is not helped by this: the endpoint disable completes the
+	 * queued requests with -ESHUTDOWN, rx_complete() wakes the queue, and
+	 * its next call catches the disconnect at the first test.  What this
+	 * changes is the status of the call that was running when the
+	 * interface went away.
+	 */
+	if (READ_ONCE(dev->interface) < 0) {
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
 
@@ -1063,9 +1078,13 @@
 	 * run.  Wake them even when the interface was already down: a
 	 * SET_INTERFACE that could not bring it back leaves it down with a
 	 * waiter asleep, and that waiter still has to leave.
+	 *
+	 * The fd can be in more than one epoll instance registered with
+	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after
+	 * the first exclusive waiter, so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 static void printer_reset_interface(struct printer_dev *dev)

-- 
2.43.0
