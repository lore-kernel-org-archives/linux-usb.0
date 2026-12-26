Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284059;
	b=u3yDYy0tS6rjiK5MhW5ji6PUvP4bDIN7aS8+wpd3Anbhe0/ZRSBzMil6T/EdBQVqi++b
	 Vv0tfp6YimCSqN/yjrQDjzuGEUyo1x1vpgZUkNtnroJj6+PhDyZ1VVS7qcZRhE/r/wvGy
	 V7DUe49IazrW4o1EWStTMNhL/uVuQzS3DpOPI9zFRomCxQzK3uwVlIvIW11eSHhK129aa
	 lbaH4bOyXVfXOw1jkZb2v6wV319/ufLBmLuJDM98bQ5Lahrva/+R9mY6wtSxUVJCKSms3
	 e6RnLvjrdufD+i1AR/TpLtic+z8OouDez0rBUvWu7EJHPs/LfUhh3yWuIcoxlRhlZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
	b=y74H7zDcR8AzpC74Y/Kz+OTrXoqcA9OwUWC5QvksKTDeTmVnglsVvaKeNPxumUEZ50rD
	 Fyw1NV1mKr5VO+WaGHqVZrTy8lvt3ueiG1TyxILMMX+t2GKBtA1JEemA/GJz7+aIdaQqw
	 p5fel7Ri+M9j2PyC9KRC/sWHwJqCxn7ov3NTcrMDQP2jPnrEQPGD/tWLV4m3k2CyOctxd
	 VNI4iH2qcvNILdGUxIQZCtwYp+tXz98khc8vUxpZw2UX+JQisx1sDpHCbyx2owBFjvpkK
	 iYHRjjJKUJXmLQHqB/Vx+tkffAxJgYchAsfrpW+voA36v1CSyVEveHCW8Ws35meNCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCr7FSjo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28559606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28559606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCr7FSjo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso6594546eec.0
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 03:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284058; x=1798888858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
        b=zCr7FSjoRHjfXemciFbeYj+MJ0QSoDVZVFXn7Va3D2zK1KfMbZdpfREnATlh4HkqAI
         8i2SW3qRT+NHjM0P6VP9BmlP6ckO60wpN8uJ8xr2R3TcepJ0nCtbesXggOlBPWWz07N+
         mEDs8LGZv9VIAYfW1Er7Y1BgODmZx1R8ceF53N5usCSEF5CouferEZljkjd09Iv+8lfO
         HsNy9BE7HqhhnbSYFzRhNHmQE8Z/A+7EkwoWQbFtDkjBuuQuQZhvRjTmSC9JkjXqhsTF
         sMz7xOnZUktZJ3jNL/0pi1voKcDDiAh/s7ZDfmEmLHNh4ab7/qa2paYTWmyVsIeNbaRb
         78GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284058; x=1798888858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5e5HMSVuwaBm4EcQoTYKR/w7MlXyi2LpmuKwiv9wm9A=;
        b=fs/k17+MOrn7P1K3iUPKpM6aL5rDZQx67YiMIIanqShWPvVkPFqs7Uc0xFC7Ig2hXd
         MUDsemB2M95fr0OsdWjyKTxNHAZCH/WflEWJ5Tmggut3zoaACa6dgy4miQfh0wY43ng1
         ErgWznYElPu8P3jIqaI9baAzRV60AhI/lGel8vUE2Buh5lDeB04O9jHtAGaXI7352lTw
         d6iCU8KR7a/yFsbXlMmCtvaIDCOaThMvBUPdZj5q2Udhiapd6I4mhRjcca/bXCcRuFXN
         d746PnJHUl8uIEfGUsz3PMbAYQgEX1AxRP0JYTydvtM3kV8yrcRNTovmqkTHQT6lGuHx
         3zZA==
X-Gm-Message-State: AB4q+uFWs5HPTq3MTGQd6meicPK5mG/0AcDiaWtTlk/FMFdoFM5U92MJ
	jzsn1//WXLxMjgr9Na9VOvTg8Nb121Q+IkVQ8n6E2YNSIjeMIzZoxi99RVZdsIgY5UPy
X-Gm-Gg: AZFdTZdPPmGyFr9/ApK48SYA5HNlDHh/Ukasoj9hGMQBiaFiMx2io0ByB0jXPkLy79I
	Z8vqz4P8SVHvtHS28d/Gxw7YbgSKMmO7GdFoddpHSgYRrS+uhK4HjFCDjeAuh/dluEcnNDFLeBd
	86aTrAe5zpJhT3++M+dvo2B064gRZftwQOCKWmhy0R+nZdZZ+1O44VvVgqmKelc2RG80oU/2Kg/
	GctFaXBNj8YrGfcEbtfWRAoeO6W64pNTWcjVuDMPzWsWoemfCp+kxaVFsb8JKwedM/BSBOQYVlQ
	GXu7c8WQnJOZlI67TygGlTDov+W/5sqJiDExJj/cEt6sSrYez3s6KTkUerZbIjRZLNCJbH1rEWh
	i4QRnLhJVx631zDb7f2LkLKr9umT3atsLHMDPE0xvMWDyuNgUV4BzwkevtS4ZNRPIllfLE/nZtO
	/Q3D/pIAc1pbNO1Joklol+yXF/5BQlCCKv2+2m9c44aHLDzj7zyW4ULb6eJm9ew1RISjoCkpknk
	hyc/JGV9zubyEataEtt2PKRYjR7TeuOT8leiYKhP5byxzDIHGZQ761DO3Q1ieWJFubcVvTYvFyw
	NmNLnYV025R4ZV66s5NBw6NIvz0Ye+BiTj6cUSd0VBay/g==
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38b1835871emr21008721eec.15.1798284058089;
        Sat, 26 Dec 2026 03:20:58 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm28724359eec.5.2026.12.26.03.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:57 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.6424-5-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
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
 drivers/usb/gadget/function/f_printer.c | 29 +++++++++++++++++++------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 5278cc5..302f846 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -827,12 +827,23 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the check above and this point,
+	 * with dev->lock dropped, so the status built here can describe a
+	 * device that is gone.  Test dev->interface again before returning
+	 * it, and report the disconnect the way the check above does.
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
 
@@ -971,9 +982,13 @@ out:
 	 * run.  Wake them even when the interface was already down: a
 	 * SET_INTERFACE that could not bring it back leaves it down with a
 	 * waiter asleep, and that waiter still has to leave.
+	 *
+	 * The fd can be in more than one epoll instance registered with
+	 * EPOLLEXCLUSIVE, and a plain wake_up_interruptible() stops after the
+	 * first exclusive waiter, so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


