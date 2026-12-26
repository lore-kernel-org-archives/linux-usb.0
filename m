Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308654;
	b=YNBvBpu2sjdJ6EpK43Z/g+t1ljrsGrpJxBsjlcJfoTQY7ue94XwdobtVwC3EuGJluMqL
	 JRvbvqckGxKHw7JFxEv/pfyZXV/uRdG7oxqOEk3KiqJUOIpU0O4xOCRtJDsDXP4CA0HlV
	 wWICA/X3kcQqepFgO7tFcUw1vbiDg2K5hVejq5nuy2GY62NKKRzoLhlT7Spyqxv9KxC1t
	 tXalzn0rrLyLl97szzsxnglj2RIZqR+Ej6RJ1moDY81IhRhtBTR0Nf/G7ZuWFDnkcIbq7
	 zQtXOJgRX07lx1VKUQnoCnIxxpuJWocIyn+nrJ0cnI1YkSnQNGbxTDF93Gh6lCqrTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
	b=ihqfBBSyJ1Sm6pIpm0qhixp6MAPgfAnPCwoyyMnpSNR1iOAia4QSpSkCvUGVP2iNNFTD
	 EOcUxzRTyvtw8rFhf99PeD57pUvR0qVAiQqRfuFkFOxJOma4EQowce/gDxVD0cYXUQYZg
	 e0/IBogHIFqIuWCJFYTmA2XeAM2yJ93HF+GGFgDCV5AZU8/eSmqnBDglpG0XRRPPLYPma
	 wlsdpySvi4r5aC7Qo9a3lsTZucp5Z9ZBI1DmZ22BEB3JS9fITTxENpIKAQrQVG/uHr4oh
	 B3fr+9nHEQTYThHVybbvYLV35/D36hHGST7mp0VKmEM5ysq9MUrOsAiPRePY8PWUzeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfw5rQf;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E300B606A33D
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 18:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E300B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGfw5rQf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f720af013eso26404455ad.2
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 10:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308653; x=1798913453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
        b=UGfw5rQft73ZIn4MQwGzISfjRTHM8VncOQJS9/Nlw30demW2HF8zB12TKqXZLjcx9N
         W+BCJtEzzGoe5ilBmz4bYAjvekXMpfAsUgUNw09XkN5vdeUo5wWwiS2pzP1+1Ut4Kk08
         JCKRu6edq217bhbU8JAGddTHNbAEBUYzIwnOpdG3HL+a8Yf86gBGg35rery0k0TR4C+M
         u4QGAnhr/ZvT4CyRJ9xhPABH3d4sTjZ0XlTUCd/+XLb7RinsLnYihfAp2HvkGdccETeI
         JhBiU40FDzhZis97VHbrUNylX+GqYV+Pnobf+dkJqG7P1HpMaRmsNFb6CGBmVmuvSXT1
         ccKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308653; x=1798913453;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDVNhez+2S6EHC2TDfhZKDiM/8yglpAFBFH1+mvTbpY=;
        b=ntcUxNJnCwlMAmUXbU9Vwy6cH2N1mdBtksgIzLEnvH+A1izXk62PpcPwHB76BTclcf
         EVaYe5AtwZ8Q/zySYOOk07lCySuMhuVllePhurMyLfjU9GYK9XmWaYNomX+7XTnXuGcT
         Jyd7ed5fNggWS3d4dUIVQRa/v+3yJgTUBXNu4i7ruj3B6G0Ec5XsvLaIVVm+fGEjVsJG
         uMXnNx9553SX8LAELiRqNkk9OsAPqj89MbohcY0sJqgYU6FvXRpV6+O8hAieFPGlaen2
         PhyN6X13Rkc18p4BR9jzxA3ZqW6IcmLqIP2bfItdk7hAmxrOxPctHbM37xY6xo6+sILt
         FldA==
X-Gm-Message-State: AB4q+uHYy/qgkvmhcOxz36aFC+iE6+jL4Wgh2QbEbNiPi6Qgr2H5O2VX
	kEq8s3HEZ+vY/bCEOTnHIk4AnSXh123hcs+W87k2XTf8E/G9cYDGMVk=
X-Gm-Gg: AZFdTZc8i6aV1/500J1XG9HNT3ewjihq/00Fq/Hv3jIxdDPxwK5kkXOco6uyiuT9Cec
	sasAIw16pqiov5PuMzsvf5NISITECW9mWxJbcIhgL0PJemVHSV27gqc2eMJE9Z05YdEwCWoWvYx
	Ep/TsaLqXKPK+Xxs2kaNgUclXZUMtMBI/X19Do+mhSQZWI+9KvNhd679Vgwv1Pu4YVWHttMw+oc
	TYpg456MS+eSD6xZE4t9496F4btGQ/wk4Bv4hCNvd6EhNil6SCufHvTqOfAGXVKewGNrSibkuWO
	d9LGqnLSawZrbwYeOqw1i9yMEK9JUNJwNMcPLNIhZih9V0ZkMrCOvwlFaubOx85eB4WqDCWOohg
	LekMFOCo+CONBcjTWc1aZIBmxEAfA0cHRhi2ojQjIjNLcAQf3BQva/Rfypqzg+6NIfYFdQQreV4
	k9acI4uTtzDBJgk6DzihDb3rieiqyNwxusQBZkkXlw5VmVcj1Mb4tXQcOSTae20FpM0YNVcSCxR
	9DtFwhbk1e0mFvvdsbvsvLZvE0QTVuOxU72dTLX3mO4l1kUjHBW3z23+1F2Jse4txky8Kw6Bkuj
	JvTT53RlKPd/F8UChvSLA97f9sYF583vTsu4Rv2tz7oTe1izfmBiOM+xiCv5WH19AhmhohjOeSN
	JdHBpeNTDUuBU9n43aAek+sQp0AcIwSM=
X-Received: by 2002:a17:902:d54f:b0:2f7:66ef:ed74 with SMTP id d9443c01a7336-2f772128cb7mr123555565ad.31.1798308652909;
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.6535-4@gmail.com>
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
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
 drivers/usb/gadget/function/f_printer.c | 34 ++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index d7059ef..c0397fc 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -853,12 +853,28 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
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
 
@@ -998,9 +1014,13 @@ out:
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
 
 /* Change our operational Interface. */

Runtime, on the v9 text.  Base usb-next 190437dbf86e, x86_64, gcc 11.4.0,
defconfig plus USB_GADGET, USB_CONFIGFS, USB_F_PRINTER,
USB_CONFIGFS_F_PRINTER, USB_DUMMY_HCD, KASAN, SMP, USERFAULTFD, SLUB_DEBUG,
MAGIC_SYSRQ and DETECT_HUNG_TASK, with CONFIG_DEBUG_INFO_NONE and
CONFIG_KASAN_OUTLINE so that the image links on the build host; the kernel is
not built with DWARF, so a report from it is symbolised from kallsyms.  Guest
under QEMU, dummy_hcd with a configfs gadget and usblp bound to the host side.

A live SET_INTERFACE(alt 0) was sent from the host side through usbfs with a
poller asleep in poll(2) on the device and a reader asleep in read().  The
poller was woken by the reconfiguration, re-tested after set_interface() had
stored the interface back up, and returned 0 with no revents, then went back to
sleep.  So the run does not demonstrate the window this patch closes: the
interleaving in which a poll call reads the interface as up, then finds it down
before it takes dev->lock, was not forced.  v7 reached the reader path in that
window only with mdelay(50) inserted for the test, and this run does not repeat
that instrumentation.  The second test and the wake_up_interruptible_all()
change are therefore reasoned about, not demonstrated.
