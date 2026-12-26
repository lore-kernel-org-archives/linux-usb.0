Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247467;
	b=DFgeC2ASesI5jnk4ZBBmdmtMkFpHQWJ3ttlYqL01v5HGbtDtK199zXrWgMRT8xSJGoaF
	 aVJV0EHz7cMZXUe2f+/g4x9ZLGGpt5PCEK0pld0Xx5rMvccC5em6zm7bT6T+UJAcjBnRX
	 x/eFEqhUEqH1OCphUg6k+zB9jL+vnnC35fqYdR8d8809XSc/w5QwJvPi442DUIdRH/fzX
	 oun2tAsNjfhDgIaWQJ79WOUWQclHmKH30nGqZrpopgvZfhj1Q7xRooNUs4YS3GinvkL5y
	 Jldf41qETc1cKIo/MXvlSnLLxLqMK+NeMrXujwyG0pH6O+LwtyIeSNdWur5wqaJ/S1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
	b=JsK6chE+PCdLddoGU57rBo6EaSPopB5+o9S4VvKwnrL2LaJbVs2X419K4p8KEpccFOr5
	 WP33FC5J/EIYyhySpxmJbf08nm04fl8Xp0g+cE41QliIfUzcij73GQQDQaqFEYwa8aOBA
	 75EgprmTVsPiDu8u9xVUL5HzMYHQejCny3MIv8BnFefOdB849YCTU9dhUbitiJHy/B4sr
	 KJ2AjxrOuZ/wtFpdgrLfpB+9NYnxpvlSPjbHXSkO1j0QeUV9rwv0c7DVF+Wmm7ZxyKENM
	 mp0HutWRbYrTF/fVmwUsODNlstVjvZAKJ4NjQUooQ25TMPw8/U09QGIATMSbarKBoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oLDmj/rd";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C76606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLDmj/rd
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so4572573eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247466; x=1798852266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
        b=oLDmj/rdxSbpvrq2cq8QZuVW9it7al/8+nNohOGRmd6UsSsvBQ40aqSoD7meS1q2ZH
         8hHC6AlIlpE8Ku0If3OcSiYh/gRHS7mZhMWPKPoK4oUIFLE3celH64Pn6RefgnhUtnQB
         KZpc93BjeHgj5Eyqk+CUtOU87UkbA5fauvIEXxPz/7JyH6zjrBaDIJ4tbVnlTPmwHNdQ
         wb1Ed43mDLWkT4+0fFCTld2H3P3WSfRyKwoUsYCoLOAQo1e0viGisw0J3AMtYOqMndMO
         KK/yEvrUYfDekqFgeMIMgoPWAa40E4lxlUHbHj811aJgoj5lTQBryKstptrm1VqY0ByO
         +EHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247466; x=1798852266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QOWvZpeukPo39o0Sdqvwp6pd0Y6y3xKFodLuKeT+4JM=;
        b=KHbbn6TxDW5bnXLuV6WL+Zdi0sbNkQdrrQePTW+sgskfMdcpZ1iztLFiXITOfNTjBg
         SlOI2tcMGA4FDtKgx3wpXp+9YR7+jqY+omDqtGuxCKpqaTqxPk5R+HUmEZ7e+M3hmd7S
         XBgvzLjrNg8/VBX9TwjixhjrC1QrIj4IJrqXPs65iDUsm9EHFANzNNspGGvneNLEZedd
         O/2TlIBkFVKEDGTR9OCjcHrqQCt7MsJQ70zkIxNsXZchY3zWVNLC6080iYR47/bUO5PE
         rZRmEEypkC3Ors+RKWg3D0ej/KSHxr0NqDf9wLSa3r/c10is/tfGFsLvR8Lw5Xlg7xwo
         cSpA==
X-Gm-Message-State: AB4q+uF+EHKlOD4BhyCR4PUgoBUmmggkgzI+8w/zBK4y+25otqCNQJMu
	bFW9mJbd9+3Nc57B1dFSjNFZlAFw9KnL0VCvYWbwWOBf02x7MnYbGi4=
X-Gm-Gg: AZFdTZffhf5t+0TNmZl26JXs9fkAQRiepCMrYaogwKsUxxU4BQu9RSufKITB5cDV8hD
	PLekyCCVX8bJ38/PtGc+yW3lyZehIZ5IySbvFHiot64YCajIHFrYTeSfvT2eeQKIePpE4flLSB1
	bUhFEjpyVdXIr+wJXDuOQk4SSM+2HcarzvWeJFJeLnGNNQONYiinIxjinU8lquWkspcaOxB8vSE
	oGsLmzed2PAMirVcUalkxovvyxe7oB7putOyosu4BAc+xA0f9rbyF1K/zkh2p3xbMAq5WCwJXVz
	EcWrhfUrzPpfZh2BmkphD07D2KjJVfJRW1lGCK+cs/vYk0ZnQSdulcXO4GYvKrncH5fR/HYzJGv
	Ss2bBlmuvbCz1onOz3kRz+xQv3mYUzCzM2vwnkqcU2xzpmG++llpGmGmHsr910TxvcI8cBgazph
	4gnjEoUWRteaab1N5d3PdZX9OgBQHdB7pZgdBtxcIVwRa5waJCSApsV1mnna3KtqCvekvQpHxsO
	+cGqckeKY79rCT562PSfIXSVwZIJuGhZ66VKRhZlickr/CYyHCx3N1HkASHCBVg03AWvDPOL7Zr
	cPkBXFGEmoTQkFciqWjYSaxr6CQ+ugNuKncC/MZXklwNPA==
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr14550428eec.1.1798247466193;
        Fri, 25 Dec 2026 17:11:06 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm24333931eec.5.2026.12.25.17.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:11:05 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.5906-5-zeroxjacks@gmail.com>
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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
index defcff3..5be5e1b 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -806,12 +806,23 @@ printer_poll(struct file *fd, poll_table *wait)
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
 
@@ -943,9 +954,13 @@ static void printer_reset_interface(struct printer_dev *dev)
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


