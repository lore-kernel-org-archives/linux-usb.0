Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619769;
	b=ZeJBYAHl5q9PeJWZ1hRnUUSTLG68Jqafa47FthJrx8RljmlAUi41/e0kGLyE0VPoMZrm
	 s0d14A7NcPIU7my75PJP5joEAOG3QO4oVYfEo4ytSnRJfVgX54W6UrzNQ5J+bishKC0GM
	 Y0bmVrRz+BYG4fBjnl30KU/tkOmHxJZUCPdPzwW5WE0nim5j/hz/Fdl89YP1ooLZzlfrf
	 zjaBnnRnYI/oIyn7aanXuiJsPKP+Feiqf1CypMg6WOqNddBlnEH8X5/CTor9zaieYcIoJ
	 VZzf8I0GzZEHErqck0XB7wgPzA+zo/W6ZUJDkNY2rBv9D9ebA01/+ZvAPViEcOJob5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xsElifyCnXfARr3Q4LpXB4lfi0Vp6Z5tPImAY6t867M=;
	b=1YDrLJaXY6C9QkmO/yHDM8OiI/SwiONsJKaMQ3ujWLE1C6ogGO49lgpow6WypZmlEAvV
	 abnELTNdG7QdIdivBw93Ionru+kSxfmEdTdMWrO2uj+WWohqsFgFqely5higUt2Zjfs7x
	 25geCSlfgVD+aQMBdT/6PV+7WksCgd0Gq5kXxBRgJdoG4ztdO9DX64B+dPQxq8nGAzoRI
	 cDgnvPTiXZZ1luybtu0Ky0bVZGifARtj7JcXziuPlVkMyyADy3kehxcZ5y5dnWM9li1Me
	 K9T+dSHV+cP/8+03kJAYvNFQUIJaxaaxAz4D+8J9LkQ1TpSgLGyw2oGTdNfNhBF8KbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC85Vu45;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFEF606A335
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFEF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PC85Vu45
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7325b734cso7812245ad.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 00:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619767; x=1799224567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsElifyCnXfARr3Q4LpXB4lfi0Vp6Z5tPImAY6t867M=;
        b=PC85Vu45wTxR1fxvLtwP7jDsiQksfiXUcpH7sQJ/G0bX2hHCqevULRMGvxv9lFwHdY
         Jh6ZxM4UkfdfGXSUOCkbQGbNIcPY/ssUurL910zGA3c/CaeeogYE7ZPFQ0RBEn0KmEzG
         TsDgpv8P/ggGnC/Nv17jXiSWK3RpeqqkfxaJCqe2eYhgeUMZYSz4ZVQfkIkSpWFL21rY
         gz1g1+THIBOdPZRSKtFujURhHZvV7s8VWYaQ5ayf+jzhFwW04pMy1dDkh2g9UgGX7XoN
         C7NymdO58E5j2HqI7X+ztEbHMIZaEPuU1wGxqHv9O4+yZOHWbC3R5cbstgQvBE1FLApQ
         p6Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619767; x=1799224567;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsElifyCnXfARr3Q4LpXB4lfi0Vp6Z5tPImAY6t867M=;
        b=mbx0/+bw2+gt3q0YycYCSRPP3nej5+WYo/84yOwsVYDM8e3rhLQkQt0YrQ812JTO77
         63HV2dTkG9qXK/7oom6ABrxgrBehN/AOA1M8HAaoC80LX39u5izdT2YV9aiTFePIsrWJ
         KUEpRB86ySmVe7/FLT2cNLYNOSd3fnt9InaUYUT7cVq+G0byW1kUOknamgL35FEaiRHc
         cG/sxa82m9d5w+oKyynLoS/O5cJl23g4OizOxx8AVzkq8gTeMX+je+dFbJXUdK6usHcu
         3mp6wRZzlcITqNPJVSpN8sNEoQG8vW0raru8yu8QA0cWHENnlDV9aAGALBjnfA4iH4WP
         pOBw==
X-Forwarded-Encrypted: i=1; AL+hErG98KdCwsfv0Lw0zTAw2dBZcEPvlcU4pFs8GDFDVwoMr6pmNEU2GKCSzqmy3ohey7c85z3CAJEtVEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+gH4r9wLUct1jFeCiC/p+znHSh4UrbucgnYhQKumU4n8JGdkF
	IwBu26msgpd7xI1IDZar3CFkPmZHxhwdBgSFIqs22qywY/ZJ8LGyZkPF
X-Gm-Gg: AZFdTZf/UElb8LKN4Fx/FxapqJlJdKiYT0ngfgHqgTfLiqgGaROior9YRycGBCpxS6B
	x94viboHoi8ggFuohq2Iy//e0meBV540ArXhPm2XJLegs1wrLFLzlMXlS2wCCP/QrP3OL8NhLlz
	tOdOOt7aovgppI7GijlEom432yE842GpzrQhndpFG2GKXS22YD+ZOFrkE1EnzJ8vo+Hnc2zeVKa
	jMDqomfOQQZVpHu7izG3ibhCDvZmGcyQdxG4IayN/F6Bj0Fkr7Rncw8KQ7hnHBnQ7ioGfsoWbtk
	e05GXMbmiBk6QhEqOdyeL2gM5NTw294bMnKYzty01zoj6S/OoX9u/rm+TjylPwDp0yWbk0QoNTV
	/Nc6I2vxYB9QHXLK7H9RX79njl7ExExL0oduFyH+rAtmlNNfjn7BkR8ccjofcvy0LEdOFm0WbCn
	OLuLiLBi/dMPaVwt2jJUy2Ry11w8mNiPhFi0InWZRubOYo6ADRpdcukcPchmFqHoL+XtgifpGEr
	gVKO14QSb8qno7oFbtfpcqrDR1yPOpiVi2RijpvAwjm7KFVLEQrELrHxJfX55NoPnQFdHQJu0Oz
	rYrbkwELCBkgFvxRyb9nQ4laJOssCsIFgf5vK/0CoYON/b62YjJF+sEVIVuzog==
X-Received: by 2002:a05:6a20:87a8:b0:42e:2f2c:554b with SMTP id adf61e73a8af0-430d7b60db4mr26126999637.0.1798619767213;
        Wed, 30 Dec 2026 00:36:07 -0800 (PST)
Received: from gmail.com ([36.112.189.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457c28d7fsm13260917a12.7.2026.12.30.00.36.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:36:06 -0800 (PST)
From: Ziyu Zhang <ziyuzhang201@gmail.com>
To: Juergen Stuber <starblue@users.sourceforge.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: legousb-devel@lists.sourceforge.net,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com,
	Ziyu Zhang <ziyuzhang201@gmail.com>
Subject: [PATCH] USB: legousbtower: Fix disconnect deadlock with blocking reads
Date: Wed, 30 Dec 2026 16:35:58 +0800
Message-Id: <20261230083558.85512-1-ziyuzhang201@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

tower_read() holds dev->lock while looping until read_packet_length > 0.
On disconnect, poisoning the interrupt-in URB wakes the reader without
producing data, tower_check_for_read_packet() clears interrupt_in_done,
and tower_read() re-enters the wait while tower_disconnect() blocks on
dev->lock before setting dev->disconnected:

  tower_read()                     tower_disconnect()
  ------------                     ------------------
  mutex_lock(&dev->lock)
  while (!read_packet_length)
    wait_event_interruptible_timeout(
      read_wait, interrupt_in_done)
                                   usb_poison_urb(interrupt_in_urb)
                                   mutex_lock(&dev->lock) /* blocks */
  interrupt_in_done = 0
  /* loops forever if read_timeout == 0 */

Convert dev->disconnected to bool, set it with WRITE_ONCE() and wake
read/write waiters before taking dev->lock in tower_disconnect(), and
check READ_ONCE(dev->disconnected) across read, write, release, and
poll. Register wait queues via poll_wait() before checking disconnected
in tower_poll() to avoid missed wakeups, keeping the lock/unlock barrier
in tower_disconnect() to wait for ongoing file operations.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
---
 drivers/usb/misc/legousbtower.c | 48 ++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/drivers/usb/misc/legousbtower.c b/drivers/usb/misc/legousbtower.c
index b849bd0e9664..50d189e026b8 100644
--- a/drivers/usb/misc/legousbtower.c
+++ b/drivers/usb/misc/legousbtower.c
@@ -191,7 +191,7 @@ struct lego_usb_tower {
 	unsigned char		minor;		/* the starting minor number for this device */
 
 	int			open_count;	/* number of times this port has been opened */
-	unsigned long		disconnected:1;
+	bool			disconnected;
 
 	char			*read_buffer;
 	size_t			read_buffer_length; /* this much came in */
@@ -408,7 +408,7 @@ static int tower_release(struct inode *inode, struct file *file)
 
 	mutex_lock(&dev->lock);
 
-	if (dev->disconnected)
+	if (READ_ONCE(dev->disconnected))
 		goto out_unlock;
 
 	/* wait until write transfer is finished */
@@ -461,12 +461,12 @@ static __poll_t tower_poll(struct file *file, poll_table *wait)
 
 	dev = file->private_data;
 
-	if (dev->disconnected)
-		return EPOLLERR | EPOLLHUP;
-
 	poll_wait(file, &dev->read_wait, wait);
 	poll_wait(file, &dev->write_wait, wait);
 
+	if (READ_ONCE(dev->disconnected))
+		return EPOLLERR | EPOLLHUP;
+
 	tower_check_for_read_packet(dev);
 	if (dev->read_packet_length > 0)
 		mask |= EPOLLIN | EPOLLRDNORM;
@@ -506,7 +506,7 @@ static ssize_t tower_read(struct file *file, char __user *buffer, size_t count,
 	}
 
 	/* verify that the device wasn't unplugged */
-	if (dev->disconnected) {
+	if (READ_ONCE(dev->disconnected)) {
 		retval = -ENODEV;
 		goto unlock_exit;
 	}
@@ -527,10 +527,18 @@ static ssize_t tower_read(struct file *file, char __user *buffer, size_t count,
 			retval = -EAGAIN;
 			goto unlock_exit;
 		}
-		retval = wait_event_interruptible_timeout(dev->read_wait, dev->interrupt_in_done, dev->packet_timeout_jiffies);
+		retval = wait_event_interruptible_timeout(dev->read_wait,
+							  dev->interrupt_in_done ||
+							  READ_ONCE(dev->disconnected),
+							  dev->packet_timeout_jiffies);
 		if (retval < 0)
 			goto unlock_exit;
 
+		if (READ_ONCE(dev->disconnected)) {
+			retval = -ENODEV;
+			goto unlock_exit;
+		}
+
 		/* reset read timeout during read or write activity */
 		if (read_timeout
 		    && (dev->read_buffer_length || dev->interrupt_out_busy)) {
@@ -588,7 +596,7 @@ static ssize_t tower_write(struct file *file, const char __user *buffer, size_t
 	}
 
 	/* verify that the device wasn't unplugged */
-	if (dev->disconnected) {
+	if (READ_ONCE(dev->disconnected)) {
 		retval = -ENODEV;
 		goto unlock_exit;
 	}
@@ -606,9 +614,15 @@ static ssize_t tower_write(struct file *file, const char __user *buffer, size_t
 			goto unlock_exit;
 		}
 		retval = wait_event_interruptible(dev->write_wait,
-						  !dev->interrupt_out_busy);
+						  !dev->interrupt_out_busy ||
+						  READ_ONCE(dev->disconnected));
 		if (retval)
 			goto unlock_exit;
+
+		if (READ_ONCE(dev->disconnected)) {
+			retval = -ENODEV;
+			goto unlock_exit;
+		}
 	}
 
 	/* write the data into interrupt_out_buffer from userspace */
@@ -851,20 +865,18 @@ static void tower_disconnect(struct usb_interface *interface)
 	/* give back our minor and prevent further open() */
 	usb_deregister_dev(interface, &tower_class);
 
+	WRITE_ONCE(dev->disconnected, true);
+
 	/* stop I/O */
 	usb_poison_urb(dev->interrupt_in_urb);
 	usb_poison_urb(dev->interrupt_out_urb);
 
-	mutex_lock(&dev->lock);
-
-	dev->disconnected = 1;
-
-	if (dev->open_count) {
-		/* wake up pollers */
-		wake_up_interruptible_all(&dev->read_wait);
-		wake_up_interruptible_all(&dev->write_wait);
-	}
+	/* wake up waiters and pollers */
+	wake_up_interruptible_all(&dev->read_wait);
+	wake_up_interruptible_all(&dev->write_wait);
 
+	/* Wait for ongoing file operations to finish. */
+	mutex_lock(&dev->lock);
 	mutex_unlock(&dev->lock);
 
 	kref_put(&dev->kref, tower_delete);
-- 
2.34.1

