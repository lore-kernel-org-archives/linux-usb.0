Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246590;
	b=V00Ya4b7gFIQlpceGW36jUCq3CP6vHiwt8yZCuGLMSWlLOF8rOlI2SGa9ja+xAV3iN4o
	 +86WANTGS9FIm0JthqZqmvv6vXU00iGCx4jHHfpMRW84JJc0Q/8AW58/xoUGXw4ggdIpo
	 i7ul4CgwLJNdZlNJ6+eieIow3/kzJz0izzGd384tuJqTdsP0duTzPbT7k7dT/wpzwYWr6
	 ChHkKWLMTqEzCAyK0TiKhvltQjMuDiltZKlu+smfTGrPr7tf8M+wdCCYW6klq6Hbsa7cd
	 ZIMx5Nd2IFQT1ap6wvXHQpbIGDG+hfSkPcpT/tZJolQT+68VjKJ+dxsiiZLJLgE24qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
	b=B1QIHLuOOuPzEQPX7SiUGfp3uDeOWjiy1mBv2lm3Zsm8SUCF0CSqSvj1IEmWJ24yrsTp
	 f1lHOee8toatYMjMA4z+KXJZNQEnqWeRvhW7/UaAr2j9ZandANKh3cSQnmvQlSghcv1T6
	 1vmrq/CEeYJEADCxYvV7CaOcooNVBF4NXX4VsBmDNreF/2O3THPeRMpx/g0PK4y3ctI22
	 5cl6Io47+6R122XU+nAfaPs6b8fZz52rS3QXe9njuOeqNensZjN69Bdhxd5Jvj3Hq8F93
	 zpynzLYQzgAY/cCeW1vs2PO8ZytrEJl12HZX1cmIMlEtQGAouiWWtDmJMdVkeIUxfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZbqLZZE;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76767606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 00:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76767606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZbqLZZE
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso7266416c88.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 16:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246589; x=1798851389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
        b=XZbqLZZEfcsJwjncQrimT6NrWrvxdcd9msqCOA/UQThHAHGr8lTnYst4dy6zMpdYWl
         VLx9jR2wFLOVJcPnLME0jALPB8B38GcswvvpK3oqw0uLIxh/kB1K+OM7cdVW0Twqs3ci
         Qai6LgEhbvXPD4OH1PICuQT3ePDjFi9fNTfqLZAI+Btv0lGEEUf+WsLqdu8DAbD25/PU
         hy1jgOFcfXxnb5LFSH3UN8VpOuVKIKa/zVbu6oNaNZ8rH6xuEBa7jYpA0eQY1IFDUxRF
         JdA2BpjODmhYgsm9TBR/3pHVLTdg1vu2CCWPvdBz3MMPzkatHPVJrVwUCvRvR5X60tOd
         S0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246589; x=1798851389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lr23LLofbenJv3dGmmymCZB3DKeXXBpvIbDVhxDArQw=;
        b=YczQ9EcN6t3VQr9a5PMAst27aCtUP5tBihMP8AQ9sPq7YCnoD2ZR5bPSowluLawuv1
         GEdjSx+f+gZ9V9KAeGg5DhK/FDVrNt02bZMIXaeVyKeA/h8Wm0wV7NZy3asQviogQ9Ja
         eW9k+c/Xr2s4dPE8ulaQaHa7mr06qIWHyvX6X5KoITsF1CQAZom5xTlA59dVc1HkTrvm
         zEGNblZPF3VshIWay9SlzOUd0wpzCmE4KIJgNRkgo7i1+7ImHuoiO8gAlf4RkPQOt9C5
         xHUUTttX4J/pls2sS2opCUFiAo4blAc3H8rMYdado/cRdxbTwrkHUBLHRQaja+XYOLyo
         YlSg==
X-Gm-Message-State: AB4q+uEUfwaSfJ8iQZyIAnH/ORscz8LlpbLlh7MFmhBd0loQT6MIQ4xU
	7V9CE7UdN05F6FQlnhtsI1k0k85cjeWLRURwmBkrx7AYLQYQkW2be6o=
X-Gm-Gg: AZFdTZdj7cxlcpJdDiyr5nCQPT9bFgE3ySg+M2oRZSazCwHS5cUzuXK23pTZGAhnW8P
	6ri1f5FKyD7zfQcLnnjKwkT3ljzh7M7/oz4NlBT/D1/Ii752IE6q3gWbd3tizl8u2b0kgGG2dSg
	WI8DRlwp5snUwVBzhYnlsnIqlyJermtaA9uvlHHDiv89EBTED0M+moQ6OyFMuxq7yoJQBo7hzKB
	1pVrCbtSNcBg7vb512TwNcHqIJMRO+Bh7jQsHr/OdcXs8jOK0fpTQUx57gwSsnayuHwz0mgFNsf
	LrbFN+nS+yYXCEZjB77dze7ueGIuxmxNQeQY1js3sYdVK/3hBGKM2tB390HVTKf6h892J6MbQiR
	J9o4+crtM9v4ZXCB7nH4RWULWfOSpyGkOzU/ubauzLLqCGDX6Pq839hrYniRWor1PcMM4wZSx0Q
	N71Fd8s7b8tK+NRpHcN/iimnU+Pzmk5AZfAfBj8ZeIexmeW4GXtmkgeuWJ7Llpd+ddh7mrxvQ7F
	Gf/J+prZ8RXAtP+2231H0OXn0Nn+LEmK01eQcqa4lOefr8eAVmTuLlT8x46xXwNiQBie66aI0Wk
	WkJPt0PDHkGbmXZQBL6rcuoGLOrd7+6mpzKdJlcoqJ9IyB0=
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr14323240c88.8.1798246589502;
        Fri, 25 Dec 2026 16:56:29 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm60557138c88.9.2026.12.25.16.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:29 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 4/4] usb: gadget: f_printer: report the disconnect to pollers
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.3258-5-zeroxjacks@gmail.com>
In-Reply-To: <1798246576.2665-1-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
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
index b0f4a0b..54aa8d5 100644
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
 
@@ -933,9 +944,13 @@ static void printer_reset_interface(struct printer_dev *dev)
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


