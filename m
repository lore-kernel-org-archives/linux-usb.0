Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224350;
	b=PLSGb0yV5fjsNLMW2e3CWoqLtO5czlU0+B9jJ2X3JqnMi3FX5ZzOpC1Dj3wtMzOSs0mQ
	 6NrQoWiCcYl1gwueNEeTy4MSYP6eC9lJ/jm5ZWlR/29E1MxVcJaD7iX+u5fl4gah1eg3E
	 hxIIidteD8QsuNAZj6y0J1vL7bKE6tUawg1I+PllXhRlcWNNoF9jMzFw0xsPx4aR/cR2s
	 5K5EHcyc5YOMnACyiSDhN9ucNDgkUbGChkTaOcp9+rzf43iXlXLE+/UK09Si9iV01XMUl
	 4/uDtCgzwTSW6sSjPy8/GyaQzEHPJ1QutU7w6XpTHuU0KdgbRfwKntQ/1VEfLGvQC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
	b=w3ICGcm8AxnJQ9EZkQ0B30ICsSNJt805RQcHsLguNTbNsNmkrvJYZ644XU8R62keS1sg
	 0BskF7hwfvEJ4t0OjVaRLgOGlnNKmhBENDZoZKWubSsCHXpsvOf3OEG/0Xk9zIeQjBVN6
	 2TXy5hv+L16hN5B7vMJ3BWkOhJW4t+I27w4frgW/nZpWDsRZHt4POpNlO1b9vEK1TM0y8
	 WKjY1OTFWxGGS8yZKEwM4CR4DUHg1qpfwFmKVoG3/y01bkbm2C6/kUhBn+GNF1qIbo4sJ
	 9+5qjNPXydhbwJbglUDXIVnEe6sm62wH9XdxHjxii3YCk1yNxbT31VovRGFiNL10sPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/C4zR2R";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9559E606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9559E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/C4zR2R
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b961so2373386c88.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 10:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224349; x=1798829149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
        b=h/C4zR2RqYheesbOm05Hwph25tKCJNaqysJ5l3CkZ0I03knn1KH49NgAhleMJJCLwy
         a/uj9AK33z2DXBR/xcYeCWvxod3oCW60pB6XMSb6N8QfWfhQ9fcDXeap/S/7trtHtCCg
         tlCW0q7FyuGYDQPE8ptR2zu+fWxuGiLREMLF8KmIBk0UwIKC/g3d+YPkyBXDuQJ8soFn
         L9duS65WZLp+EvS2wY/WudXfYFrVwXaSm82E0Id3Nvike51mbRMbvhmPmnfYHj3IyMG7
         Ivm48zyF2yG6Z469qE17H9jdDxQw1l6NOrwnCLJDauYSS5nj6teZBUrh6tfOqpf7k8TK
         KZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224349; x=1798829149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dT5X+crjYGzaLJ8xAALY4nXZrdGyutfiwZC/kNHL1xw=;
        b=ptkkGrky6K5AWHJeQEMKKw45npNe3d2vWYHy4Q6k0vi6aKFFXDGPSHXUz+Sd4DVKsb
         oPtDyOIQp0llhwyTW9ZC9Z1OmTx+DVc4B06+OAd5jc0QGYSOGL3hmIzwtqJugIKU40jO
         rgAOygMWGnxMFHMGeQqpwg/6sgxBPASF/LQynxJGDXfPbXXAXO7Qf/CWP4voedhmEV/c
         2W1Pu8i7C6UIQFRXUFOEpGqLWTWeDikl4XCqlHLu9juCyDJERpdhT7YYulVOYPC1+Wa7
         ItvvJzfIV44kVzhF2NliAHtd72vPeML6kf/idjIVIh3k57ZfK/Bq7BW5MGK99Jo1OJ5l
         Kr+g==
X-Gm-Message-State: AB4q+uGvfxZZ7LfVs4mMS4Tun/aXIkS4HccUQh9H7FVnbx1bG/wkjlBq
	IA33NndwsYzRrcqBUmV39Mok4YHrlxMkNlKNUAjoul8Ne1ij1nyGmrcYsLOsCvXAg2DA
X-Gm-Gg: AZFdTZdBfN6LwawedAO5z2c2JVbNY13MtIfxb0trBVqykp/3EcuEwSDyHXcvORzC8qP
	e1oE4whSuPlSgCAdbYtrnnfsMPv2IUJ9XAHlxtJmSHDl/GPS7H0vbGS9wH4wNdYYDUzKdTJpdrq
	hQ9XjL+kdDIAuBawG1RQICDjZXf6QcSJ9N5TMRFCAyBPok2fWKzb/GtVwnsX7Z4WvrOZD+60Yp1
	xN04w2gmQT+YMO/1y6N/X9K+3rPTZVY6jnrfFQWeaiBsmwOrEdtm2qeGknqdRSIacBQA2/o7V/t
	8wFu43POvmuajYDaLUAhM/uyf61kvVpJqcmtTmhHInIQrOtURaGmn63s54HWYyAe9wdRWp4kTiw
	oSNiDvEgP+9bd20B3y4edtZ75Rdojb+/qno5eLKvh3W+UCTPfiK5LTZsxnMLMc3PYiBJ1eveq3r
	Bqi+Owlglj4vg7qj37MvZxeIOug7tzoUmoO657CVOlY3SXpJhl/20y014J4OAqbMOjV2/zST87x
	0tPw7BktFrUz0C+pSQqRL9vlf4AixmOGtPmRRT3QAK4g36iqDGuFwOw39yhWD/wmm7tqHcUXTUS
	9UndQNGHJKB8/HHcWVLUdV4jmytwYBJ2s+z3lOXpZvIa39JO
X-Received: by 2002:a05:701a:cc48:20b0:1c4:35ab:579 with SMTP id a92af1059eb24-1c9b89465f8mr11655943c88.24.1798224348748;
        Fri, 25 Dec 2026 10:45:48 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm58555039c88.15.2026.12.25.10.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:48 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.6797-5-zeroxjacks@gmail.com>
In-Reply-To: <1798224336.9820-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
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

printer_poll() tests dev->interface before it registers with
poll_wait(), and after it sleeps it looks only at the lists.  A poller
that was already asleep when the interface went away is woken by
printer_reset_interface(), finds the free list full of requests that
can no longer be sent, and returns EPOLLOUT; the write that follows
fails with -ENODEV.  Test dev->interface under dev->lock after the wait
and report the disconnect the way the early test does.

Use wake_up_interruptible_all() for the two wakes as well.  The fd can
be duplicated and added to more than one epoll instance with
EPOLLEXCLUSIVE, and wake_up_interruptible() passes nr_exclusive = 1, so
__wake_up_common() stops after the first exclusive waiter and leaves the
other epoll instances asleep on a device that is gone.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 31 ++++++++++++++++++-------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 96ffcd8..6cca304 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -805,12 +805,24 @@ printer_poll(struct file *fd, poll_table *wait)
 	poll_wait(fd, &dev->tx_wait, wait);
 
 	spin_lock_irqsave(&dev->lock, flags);
-	if (likely(!list_empty(&dev->tx_reqs)))
-		status |= EPOLLOUT | EPOLLWRNORM;
 
-	if (likely(dev->current_rx_bytes) ||
-			likely(!list_empty(&dev->rx_buffers)))
-		status |= EPOLLIN | EPOLLRDNORM;
+	/*
+	 * The interface can go away between the check above and the wait,
+	 * and printer_reset_interface() wakes both queues so that a poller
+	 * that was already asleep comes back here.  Report the disconnect
+	 * the way the check above does instead of the readiness of a device
+	 * that can no longer be written to.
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
 
@@ -929,10 +941,13 @@ static void printer_reset_interface(struct printer_dev *dev)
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


