Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228711;
	b=DNStiySAMrDb886CIE4TQoxkjQjqsvXkhauz3SN0wdVgXnBzz8e6n0dFbCJpcwIHXsvT
	 AqqW6fm4E51k49w4ICQiJ5z7dndm4MOnk/TEOL8wxD6D1nKIG3yu6kyzxPYy7DH6Pmzm+
	 P+7sfz3KBt7iwfYiW4gAITlbmRuEhZyL0ma3+7CwuVbnAXbU1A1gON4b6cgoMdMK8YDBK
	 PxajhIxSjEUaLzYRH/0CcJM7O+mxxv2Vrt82qeDJ8Yublf+Cp/2LsfXOIcvDKNLuoLhZI
	 Mof7JmCcVZxhKclKXRWkALmKuJBsDFx5VODKWXdLOxrg3H8GuwWdlRqKNw1/PZZLAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
	b=uXqOPW+4VEb8NBzK7hB8YkP7LSvVhQHwTcct/EqDHgQsanWoIdq4uLp9kQw4DQaT1AYi
	 w2vNI00lgEUj/rhEbah3VXAroFi9RdnusSK4AHqKEvYmNoZt4WnYKkVpvGqdXKiXzZlCm
	 MG9xFx3M3K/QY1AGOD0tswgWzVG9Q2c79JRepClBvQLWyHoxR4ecvqDigx1m2WeXY96/t
	 OXhiiVimhCgnvEXQlvE9KcEgQPpXg8G2/oQuzidf4sW1HIpY5OvxDiwxb9McbNRV37+2D
	 o29JQJJOn9skLHp7kHvuc5TBoBK6o6qNd34foW4kpOQLRfRkj9x8eKNvkE4TMRJxRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmJlDdAd;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574D5606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmJlDdAd
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1446843a12.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 11:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228711; x=1798833511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
        b=ZmJlDdAdtBcUgyn2lEYjp+/gQLJX59HAEOmT5Bb+7w8Ar26AMFmIuRqptYiinojLGe
         wjbmGupd0/+3Wt0w+URXGZUmq719DqxrGe54CJpneqTTs0HV5gmLZ4CgQISRAbdMdbDb
         Xpdp/bN/ITEfYkfp9F+mMnRhDKHa0vIKJnKczv5BeUxPoGlVV5xBTAJKCoHyXX3i4Skx
         6vNINeIlg7nHCzswY7+eZoBatgft7YK5w98/eICRkox6/nmL4zTUifJrQ7WaKypPVvqU
         JUzn96AVvWWkmxLEFRqtvKwHZGzzbF/0/lf4Z540wfkImv3e47VTc0WIojGvJ1iHGmJ0
         m7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228711; x=1798833511;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqgwapPPF0uHa2HrBkZ6rrhY4ucwqdGGp02jNB6gdlg=;
        b=JuGU9T/azwYLdhBYJY44oMFBhxSa3m05iSi1j+IcGURdQR91En6JcvagJ+FZcnhVbC
         cdyrN0RZ90VODraaEUgVKDKmchOsf6kFTVNroBzjsULO4Cy1LHwePdthxSNDWdSUf07j
         FKNQakbI9Sp8IHsHsfz8LpTXcPzI6yVSjIOnIqHkh/1tNfDW0IsB3QMiWZ/y0aZdfXwm
         HZ1kQLzl+qWhyQkc7S9YRk2xanzLw939J9y9pgAa1me6v1lPTIH5XZkL3rAaXR36lry1
         nB/3sn31Yi1JCDwnqAIs5AxkxNNAAoWfelWTzkcon80HwH8SB7s4gc49U7dMIatADV9C
         rXgg==
X-Gm-Message-State: AB4q+uFwvBosNbVUd8b151gkuXFRaZ4gqPexYUD7Xw+0WCEUENzeB144
	3u2qRn9Qm1GsKSh9ZN+KrjaFEzY7nFnZEZg9wtiqo1om91qFFbqlhrE=
X-Gm-Gg: AZFdTZdwrYvlZSPhwosjIfGm24Kgonbue9lRSmaWrjZSoSsO5rz7OrcJ/tuEEyFj0gD
	mBGc3bjr96tppxXx/PxUZGwA7vvkZ/alHmKPmN1fxDttvQLJGxYbpsSj5rdzTX8XJCVMg/X1SJR
	I9ZiH9syI8Yzeer6dnPdVlRFtbfRUDF9pE8cAQ3bZERu7a715y060rLURt4I1ImgtmNmGcqPowP
	3vh0wehUA4U4yQJtJmNGgbBUuBRuyoD7rRU2lg/IoUMI01TgthuEePZ9fe23Eib4002oIeJ5vin
	kIJTorAoEQbPP/UpzrEntACgB/g5f4zGBXGDv11AexpvzktC8a1ESETx+GzIGa+TbUHaXzDNCdd
	oaqKPxqD9r4s7jpzcpVfHZi62EwVjUkNOeYI72uU1q98tsdqKY8gKUrqLigyfuIL1PPuBny52O+
	7AUVpqnPEV3212TM7R/9k258GyUKFrPOi533t7U4Y7aiGHx7DkOnh+vJDhjajPpG3C87QMs2wsO
	aGkiXgtCvcNTfgxeFQ0l5i+4tc/KT+qFiHwZ/36QiGg5MbJjWt4IehxPxJTxGRzB8WBtT3i2rbn
	/HG7bXlY58itndJKVMpN1SWB1I4UdHMOqaD35OWHiFZZ/8P9X6Dt17ZID90eW1hFUFCayzNeASB
	IYooQB3henYM+8uS5m8mdQXWb3w+ujpNj
X-Received: by 2002:a05:6a20:7f8f:b0:41c:35da:cd4 with SMTP id adf61e73a8af0-430dda1962bmr11421190637.60.1798228710601;
        Fri, 25 Dec 2026 11:58:30 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm15506990a12.11.2026.12.25.11.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:30 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.4490-5-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com> <1798228699.3530-1-zeroxjacks@gmail.com>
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
and the status it returns after that is built from the lists alone.  The
interface can go away in between, with dev->lock dropped, so this call
can report a device that can no longer be written to as writable, and
the write that follows fails with -ENODEV.  The registration is also
what brings a caller that is asleep in poll(2) back to this function
when the queue is woken, and printer_reset_interface() now wakes both
queues, so the second test is where that caller learns that the
interface is gone.  Test dev->interface under dev->lock before returning
the status, and report the disconnect the way the early test does.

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
index f8735eb..02d5560 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -805,12 +805,25 @@ printer_poll(struct file *fd, poll_table *wait)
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
 
@@ -929,10 +942,13 @@ static void printer_reset_interface(struct printer_dev *dev)
 	/*
 	 * A reader or a writer that is waiting for the interface to come
 	 * back has to see it go, and printer_func_unbind() waits for the
-	 * file operations to finish.
+	 * file operations to finish.  The fd can be in more than one epoll
+	 * instance registered with EPOLLEXCLUSIVE, and a plain
+	 * wake_up_interruptible() stops after the first exclusive waiter,
+	 * so wake every waiter.
 	 */
-	wake_up_interruptible(&dev->rx_wait);
-	wake_up_interruptible(&dev->tx_wait);
+	wake_up_interruptible_all(&dev->rx_wait);
+	wake_up_interruptible_all(&dev->tx_wait);
 }
 
 /* Change our operational Interface. */
-- 
2.34.1


